// Generated from mesh_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: a88bb8ed20de3120
// glsl-fnv1a64: cb0126831d9ecb2b

diagnostic(off, derivative_uniformity);

struct type_24 {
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

struct type_39 {
    member: array<u32>,
}

struct type_44 {
    member: array<vec4<u32>>,
}

struct type_52 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_58 {
    member: array<vec4<f32>, 1024>,
}

struct type_61 {
    member: array<vec4<u32>, 1024>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(0) @binding(0) 
var<uniform> global: type_24;
@group(1) @binding(1) 
var global_1: sampler_comparison;
@group(1) @binding(0) 
var global_2: texture_depth_2d;
var<private> global_3: vec4<f32>;
@group(2) @binding(26) 
var<storage> global_4: type_39;
@group(2) @binding(25) 
var<storage> global_5: type_44;
@group(2) @binding(14) 
var global_6: texture_2d<f32>;
@group(2) @binding(17) 
var global_7: sampler;
@group(2) @binding(15) 
var global_8: texture_2d<f32>;
@group(2) @binding(23) 
var global_9: sampler;
@group(2) @binding(2) 
var<uniform> global_10: type_52;
var<private> global_11: vec3<f32>;
var<private> global_12: vec4<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
var<private> global_16: vec3<f32>;
@group(2) @binding(11) 
var global_17: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_18: type_58;
var<private> global_19: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_20: type_58;
@group(2) @binding(5) 
var<uniform> global_21: type_58;
@group(2) @binding(6) 
var<uniform> global_22: type_61;
@group(2) @binding(7) 
var<uniform> global_23: type_61;
@group(2) @binding(12) 
var global_24: texture_2d<f32>;
var<private> global_25: vec2<f32>;
@group(2) @binding(9) 
var global_26: texture_2d<f32>;
var<private> global_27: vec4<f32>;
var<private> global_28: bool;
var<private> global_29: vec4<f32>;
@group(2) @binding(10) 
var global_30: texture_2d<f32>;
@group(2) @binding(13) 
var global_31: texture_2d<f32>;
var<private> global_32: vec4<f32>;
var<private> global_33: vec2<f32>;
var<private> global_34: vec4<f32>;
var<private> global_35: vec4<f32>;

fn function_() {
    var local: array<f32, 9>;
    var local_1: array<vec2<f32>, 3>;
    var local_2: array<vec2<f32>, 3>;
    var local_3: array<vec2<f32>, 3>;
    var local_4: array<vec2<f32>, 3>;
    var local_5: array<vec3<f32>, 6>;
    var local_6: array<vec3<f32>, 6>;
    var local_7: array<vec3<i32>, 6>;
    var local_8: array<vec3<i32>, 6>;
    var local_9: array<vec4<i32>, 6>;
    var local_10: array<vec4<i32>, 6>;
    var local_11: array<vec4<i32>, 6>;
    var local_12: array<vec4<i32>, 6>;
    var local_13: array<f32, 9>;
    var local_14: array<vec2<f32>, 3>;
    var local_15: array<vec2<f32>, 3>;
    var local_16: array<vec2<f32>, 3>;
    var local_17: array<vec2<f32>, 3>;
    var local_18: array<vec3<f32>, 6>;
    var local_19: array<vec3<f32>, 6>;
    var local_20: array<f32, 9>;
    var local_21: array<f32, 9>;
    var local_22: array<vec2<f32>, 3>;
    var local_23: array<vec2<f32>, 3>;
    var local_24: array<vec2<f32>, 3>;
    var local_25: array<vec2<f32>, 3>;
    var local_26: array<vec3<f32>, 4>;
    var local_27: array<vec3<f32>, 4>;
    var phi_24386_: vec2<f32>;
    var phi_24387_: vec2<f32>;
    var phi_24388_: vec2<f32>;
    var phi_24389_: vec2<f32>;
    var phi_24390_: vec2<f32>;
    var phi_24391_: vec2<f32>;
    var phi_24392_: vec2<f32>;
    var phi_24393_: vec2<f32>;
    var phi_24394_: vec2<f32>;
    var phi_24395_: vec4<f32>;
    var phi_24396_: vec4<f32>;
    var phi_24397_: vec4<f32>;
    var phi_24568_: vec4<f32>;
    var phi_24546_: vec2<f32>;
    var phi_24519_: vec4<f32>;
    var phi_24499_: vec2<f32>;
    var phi_24474_: vec4<f32>;
    var phi_24455_: vec2<f32>;
    var phi_24436_: vec3<f32>;
    var phi_24416_: vec3<f32>;
    var phi_24398_: vec4<f32>;
    var phi_24401_: vec3<f32>;
    var phi_24399_: f32;
    var local_28: vec3<f32>;
    var phi_25436_: vec2<f32>;
    var phi_25362_: f32;
    var phi_24773_: vec3<f32>;
    var phi_24404_: vec3<f32>;
    var phi_24431_: vec3<f32>;
    var phi_25245_: vec4<f32>;
    var phi_24413_: vec3<f32>;
    var phi_24405_: vec3<f32>;
    var phi_24486_: vec2<f32>;
    var phi_24487_: vec3<f32>;
    var phi_24537_: vec3<f32>;
    var phi_24530_: vec2<f32>;
    var phi_24531_: vec3<f32>;
    var phi_24586_: vec3<f32>;
    var phi_24579_: vec2<f32>;
    var phi_24580_: vec3<f32>;
    var phi_24587_: vec3<f32>;
    var phi_24407_: vec2<f32>;
    var phi_24408_: vec3<f32>;
    var phi_24593_: vec3<f32>;
    var phi_24592_: vec3<f32>;
    var phi_24591_: vec3<f32>;
    var phi_24588_: f32;
    var phi_4763_: bool;
    var phi_24703_: vec3<f32>;
    var phi_24594_: i32;
    var phi_7436_: bool;
    var local_29: i32;
    var local_30: i32;
    var phi_24596_: f32;
    var local_31: i32;
    var local_32: i32;
    var phi_7626_: bool;
    var phi_7633_: bool;
    var phi_7640_: bool;
    var local_33: i32;
    var local_34: i32;
    var local_35: i32;
    var local_36: f32;
    var phi_24613_: vec2<f32>;
    var phi_24611_: f32;
    var phi_24610_: f32;
    var phi_24609_: i32;
    var local_37: f32;
    var local_38: f32;
    var phi_24601_: f32;
    var phi_24598_: i32;
    var phi_24607_: f32;
    var phi_24604_: i32;
    var local_39: f32;
    var phi_24608_: f32;
    var phi_24612_: f32;
    var phi_24614_: f32;
    var local_40: i32;
    var local_41: i32;
    var local_42: i32;
    var local_43: bool;
    var phi_24625_: f32;
    var phi_8112_: bool;
    var phi_8119_: bool;
    var phi_8126_: bool;
    var local_44: f32;
    var phi_24643_: vec2<f32>;
    var phi_24641_: f32;
    var phi_24640_: f32;
    var phi_24639_: i32;
    var local_45: f32;
    var local_46: f32;
    var phi_24631_: f32;
    var phi_24628_: i32;
    var phi_24637_: f32;
    var phi_24634_: i32;
    var local_47: f32;
    var phi_24638_: f32;
    var phi_24642_: f32;
    var phi_24644_: f32;
    var phi_24670_: f32;
    var phi_24667_: vec3<f32>;
    var phi_24669_: f32;
    var phi_24666_: vec3<f32>;
    var phi_24672_: vec3<f32>;
    var phi_24671_: f32;
    var local_48: f32;
    var local_49: f32;
    var phi_24732_: f32;
    var phi_24731_: f32;
    var phi_24730_: f32;
    var phi_24729_: i32;
    var phi_24739_: f32;
    var phi_24747_: f32;
    var phi_24743_: f32;
    var phi_24738_: f32;
    var phi_24734_: i32;
    var phi_26539_: f32;
    var phi_8615_: bool;
    var phi_8623_: bool;
    var local_50: f32;
    var phi_26543_: f32;
    var phi_26551_: f32;
    var phi_26550_: f32;
    var phi_26548_: f32;
    var phi_26540_: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var phi_24733_: f32;
    var phi_24752_: f32;
    var phi_25556_: f32;
    var phi_25555_: f32;
    var phi_25503_: vec3<f32>;
    var phi_25085_: vec4<f32>;
    var phi_25189_: vec4<f32>;
    var phi_25190_: vec4<f32>;
    var phi_25191_: vec4<f32>;
    var phi_25192_: f32;
    var phi_25217_: vec4<f32>;
    var phi_25229_: vec4<f32>;
    var phi_25230_: vec4<f32>;
    var phi_25231_: vec4<f32>;
    var phi_25299_: f32;
    var phi_25658_: f32;
    var phi_26215_: vec3<f32>;
    var phi_26214_: i32;
    var local_55: vec3<f32>;
    var phi_26216_: vec3<f32>;
    var phi_26226_: vec3<f32>;
    var phi_26225_: i32;
    var local_56: vec3<f32>;
    var phi_26227_: vec3<f32>;
    var phi_26233_: vec3<f32>;
    var phi_26232_: i32;
    var phi_26532_: f32;
    var phi_26583_: vec3<f32>;
    var phi_26582_: vec3<f32>;
    var local_57: vec3<f32>;
    var phi_26243_: vec3<f32>;
    var phi_26244_: vec3<f32>;
    var phi_26240_: u32;
    var phi_12137_: bool;
    var phi_12144_: bool;
    var phi_12151_: bool;
    var phi_12158_: bool;
    var phi_26425_: vec2<f32>;
    var phi_26423_: f32;
    var phi_26422_: f32;
    var phi_26421_: i32;
    var local_58: f32;
    var local_59: f32;
    var phi_26413_: f32;
    var phi_26410_: i32;
    var phi_26419_: f32;
    var phi_26416_: i32;
    var local_60: f32;
    var phi_26420_: f32;
    var phi_26424_: f32;
    var phi_12230_: bool;
    var phi_26393_: i32;
    var phi_26392_: i32;
    var phi_26390_: f32;
    var phi_26409_: vec2<f32>;
    var phi_26407_: f32;
    var phi_26406_: f32;
    var phi_26405_: i32;
    var local_61: f32;
    var local_62: f32;
    var phi_26397_: f32;
    var phi_26394_: i32;
    var phi_26403_: f32;
    var phi_26400_: i32;
    var local_63: f32;
    var phi_26404_: f32;
    var phi_26408_: f32;
    var phi_26426_: f32;
    var phi_26489_: vec3<f32>;
    var phi_26242_: vec3<f32>;
    var phi_25329_: vec4<f32>;
    var phi_25343_: vec4<f32>;
    var phi_25344_: vec4<f32>;
    var phi_25345_: vec4<f32>;
    var phi_25512_: f32;
    var phi_25494_: f32;
    var phi_25540_: vec3<f32>;
    var phi_25539_: vec3<f32>;
    var phi_25544_: f32;
    var phi_25543_: f32;
    var phi_25672_: vec3<f32>;
    var phi_25576_: vec3<f32>;
    var phi_25575_: i32;
    var local_64: vec3<f32>;
    var phi_25579_: i32;
    var phi_25580_: i32;
    var phi_25586_: i32;
    var phi_25587_: i32;
    var phi_25630_: vec3<f32>;
    var phi_25618_: vec2<f32>;
    var phi_25594_: vec3<f32>;
    var phi_5325_: bool;
    var phi_25614_: f32;
    var phi_25613_: vec3<f32>;
    var phi_25612_: i32;
    var local_65: vec3<f32>;
    var local_66: f32;
    var phi_25615_: vec3<f32>;
    var phi_25639_: vec3<f32>;
    var phi_25679_: vec3<f32>;
    var phi_25678_: i32;
    var phi_26209_: f32;
    var phi_26553_: vec3<f32>;
    var phi_26552_: vec3<f32>;
    var phi_25680_: vec3<f32>;
    var phi_25703_: i32;
    var phi_25704_: i32;
    var phi_25710_: i32;
    var phi_25711_: i32;
    var phi_25717_: vec3<f32>;
    var phi_25799_: vec3<f32>;
    var phi_25733_: f32;
    var phi_25732_: i32;
    var phi_25734_: f32;
    var phi_25735_: vec3<f32>;
    var phi_25736_: vec3<f32>;
    var phi_25737_: i32;
    var phi_25738_: i32;
    var phi_25744_: vec2<u32>;
    var phi_25746_: vec2<u32>;
    var phi_25749_: vec2<u32>;
    var phi_25750_: vec2<u32>;
    var phi_25751_: i32;
    var phi_25752_: i32;
    var phi_25758_: vec2<u32>;
    var phi_25760_: vec2<u32>;
    var phi_25763_: vec2<u32>;
    var phi_25764_: vec2<u32>;
    var phi_26567_: vec3<f32>;
    var phi_26566_: f32;
    var local_67: f32;
    var local_68: vec3<f32>;
    var phi_5443_: bool;
    var phi_25874_: f32;
    var phi_25873_: vec3<f32>;
    var phi_25872_: i32;
    var local_69: vec3<f32>;
    var local_70: f32;
    var phi_25875_: vec3<f32>;
    var phi_25909_: vec3<f32>;
    var phi_25908_: vec3<f32>;
    var phi_26167_: vec3<f32>;
    var phi_26166_: vec3<f32>;
    var phi_26010_: u32;
    var phi_18481_: bool;
    var phi_18488_: bool;
    var phi_18495_: bool;
    var phi_18502_: bool;
    var phi_26046_: vec2<f32>;
    var phi_26044_: f32;
    var phi_26043_: f32;
    var phi_26042_: i32;
    var local_71: f32;
    var local_72: f32;
    var phi_26034_: f32;
    var phi_26031_: i32;
    var phi_26040_: f32;
    var phi_26037_: i32;
    var local_73: f32;
    var phi_26041_: f32;
    var phi_26045_: f32;
    var phi_18574_: bool;
    var phi_26014_: i32;
    var phi_26013_: i32;
    var phi_26011_: f32;
    var phi_26030_: vec2<f32>;
    var phi_26028_: f32;
    var phi_26027_: f32;
    var phi_26026_: i32;
    var local_74: f32;
    var local_75: f32;
    var phi_26018_: f32;
    var phi_26015_: i32;
    var phi_26024_: f32;
    var phi_26021_: i32;
    var local_76: f32;
    var phi_26025_: f32;
    var phi_26029_: f32;
    var phi_26047_: f32;
    var phi_26164_: vec3<f32>;
    var phi_26245_: vec3<f32>;
    var phi_26241_: vec3<f32>;
    var phi_26328_: f32;
    var phi_26331_: f32;
    var phi_26341_: vec3<f32>;
    var phi_26340_: i32;
    var local_77: vec3<f32>;
    var phi_26342_: vec3<f32>;
    var phi_26346_: vec3<f32>;
    var phi_26345_: i32;
    var phi_26385_: f32;
    var phi_26597_: vec3<f32>;
    var phi_26596_: vec3<f32>;
    var phi_26347_: vec3<f32>;
    var phi_26382_: vec3<f32>;
    var phi_26383_: vec3<f32>;
    var phi_26384_: vec2<f32>;
    var local_78: vec2<f32>;
    var local_79: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: f32;
    var local_83: f32;
    var local_84: f32;
    var local_85: vec3<f32>;
    var local_86: f32;
    var local_87: f32;
    var local_88: vec3<f32>;
    var local_89: vec3<f32>;
    var local_90: vec3<f32>;
    var local_91: f32;
    var local_92: f32;
    var local_93: vec3<f32>;
    var local_94: vec3<f32>;

    let _e292 = global_10.member_2;
    let _e294 = global_25;
    let _e298 = global_10.member_2[2u];
    let _e301 = global_10.member_3;
    let _e306 = global_10.member_3[2u];
    let _e308 = vec2<f32>((dot(_e292.xy, _e294) + _e298), (dot(_e301.xy, _e294) + _e306));
    let _e311 = global_10.member_7[0u];
    let _e312 = (_e311 > 0f);
    if _e312 {
        let _e315 = global_10.member_7[1u];
        let _e316 = global_14;
        let _e317 = global_15;
        let _e318 = global_16;
        let _e321 = global_11;
        let _e324 = normalize((transpose(mat3x3<f32>(_e316, _e317, _e318)) * normalize(_e321)));
        let _e327 = max((abs(_e324) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e328 = (_e327 * _e327);
        let _e336 = (_e328 / vec3(max(((_e328.x + _e328.y) + _e328.z), 0.00000001f)));
        let _e337 = global_13;
        let _e338 = (_e337 * _e311);
        let _e339 = dpdx(_e337);
        let _e340 = (_e339 * _e311);
        let _e341 = dpdy(_e337);
        let _e342 = (_e341 * _e311);
        let _e344 = global_10.member_7;
        let _e345 = _e344.zw;
        let _e348 = ((_e315 > 0.5f) && (_e315 < 1.5f));
        if _e348 {
            phi_24386_ = _e338.yz;
        } else {
            phi_24386_ = vec2<f32>(_e338.z, -(_e338.y));
        }
        let _e355 = phi_24386_;
        let _e356 = (_e355 + _e345);
        let _e357 = (_e315 > 1.5f);
        if _e357 {
            phi_24387_ = _e338.zx;
        } else {
            phi_24387_ = _e338.xz;
        }
        let _e361 = phi_24387_;
        let _e362 = (_e361 + _e345);
        if _e348 {
            phi_24388_ = _e338.yx;
        } else {
            phi_24388_ = vec2<f32>(_e338.x, -(_e338.y));
        }
        let _e369 = phi_24388_;
        let _e370 = (_e369 + _e345);
        if _e348 {
            phi_24389_ = _e340.yz;
        } else {
            phi_24389_ = vec2<f32>(_e340.z, -(_e340.y));
        }
        let _e377 = phi_24389_;
        if _e348 {
            phi_24390_ = _e342.yz;
        } else {
            phi_24390_ = vec2<f32>(_e342.z, -(_e342.y));
        }
        let _e384 = phi_24390_;
        let _e389 = vec4<f32>(_e377.x, _e377.y, _e384.x, _e384.y);
        if _e357 {
            phi_24391_ = _e340.zx;
        } else {
            phi_24391_ = _e340.xz;
        }
        let _e393 = phi_24391_;
        if _e357 {
            phi_24392_ = _e342.zx;
        } else {
            phi_24392_ = _e342.xz;
        }
        let _e397 = phi_24392_;
        let _e402 = vec4<f32>(_e393.x, _e393.y, _e397.x, _e397.y);
        if _e348 {
            phi_24393_ = _e340.yx;
        } else {
            phi_24393_ = vec2<f32>(_e340.x, -(_e340.y));
        }
        let _e409 = phi_24393_;
        if _e348 {
            phi_24394_ = _e342.yx;
        } else {
            phi_24394_ = vec2<f32>(_e342.x, -(_e342.y));
        }
        let _e416 = phi_24394_;
        let _e421 = vec4<f32>(_e409.x, _e409.y, _e416.x, _e416.y);
        phi_24395_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e336.x > 0f) {
            let _e426 = textureSampleGrad(global_26, global_7, _e356, _e389.xy, _e389.zw);
            phi_24395_ = (_e426 * _e336.x);
        }
        let _e429 = phi_24395_;
        phi_24396_ = _e429;
        if (_e336.y > 0f) {
            let _e434 = textureSampleGrad(global_26, global_7, _e362, _e402.xy, _e402.zw);
            phi_24396_ = (_e429 + (_e434 * _e336.y));
        }
        let _e438 = phi_24396_;
        phi_24397_ = _e438;
        if (_e336.z > 0f) {
            let _e443 = textureSampleGrad(global_26, global_7, _e370, _e421.xy, _e421.zw);
            phi_24397_ = (_e438 + (_e443 * _e336.z));
        }
        let _e447 = phi_24397_;
        phi_24568_ = _e421;
        phi_24546_ = _e370;
        phi_24519_ = _e402;
        phi_24499_ = _e362;
        phi_24474_ = _e389;
        phi_24455_ = _e356;
        phi_24436_ = _e336;
        phi_24416_ = _e324;
        phi_24398_ = _e447;
    } else {
        let _e448 = textureSample(global_26, global_7, _e308);
        phi_24568_ = vec4<f32>();
        phi_24546_ = vec2<f32>();
        phi_24519_ = vec4<f32>();
        phi_24499_ = vec2<f32>();
        phi_24474_ = vec4<f32>();
        phi_24455_ = vec2<f32>();
        phi_24436_ = vec3<f32>();
        phi_24416_ = vec3<f32>();
        phi_24398_ = _e448;
    }
    let _e450 = phi_24568_;
    let _e452 = phi_24546_;
    let _e454 = phi_24519_;
    let _e456 = phi_24499_;
    let _e458 = phi_24474_;
    let _e460 = phi_24455_;
    let _e462 = phi_24436_;
    let _e464 = phi_24416_;
    let _e466 = phi_24398_;
    let _e467 = global_27;
    let _e468 = _e467.xyz;
    let _e470 = global_10.member;
    let _e473 = _e466.xyz;
    let _e474 = ((_e468 * _e470.xyz) * _e473);
    let _e476 = global_27[3u];
    let _e479 = global_10.member[3u];
    let _e485 = global_10.member_1[0u];
    phi_24401_ = _e474;
    if (_e485 > 0.5f) {
        let _e487 = global_19;
        let _e490 = floor((_e487.xz * vec2<f32>(0.5f, 0.5f)));
        let _e494 = abs((_e490.x + _e490.y));
        phi_24401_ = (_e474 * select(0.75f, 1f, ((_e494 - (floor((_e494 / 2f)) * 2f)) < 0.5f)));
    }
    let _e503 = phi_24401_;
    let _e506 = global_10.member_3[3u];
    phi_25436_ = vec2<f32>(0f, 0f);
    phi_25362_ = 0f;
    phi_24773_ = _e503;
    if (_e506 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e511 = global_10.member_2[3u];
                let _e513 = vec4<f32>(_e511, _e506, 0f, 0f).xyy;
                let _e515 = floor((_e513 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e517 = (_e513 - (_e515 * 65536f));
                let _e519 = floor((_e517 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e521 = (_e517 - (_e519 * 256f));
                let _e533 = (_e515.y - 128f);
                let _e540 = (floor((_e533 * 0.03125f)) * 0.33333334f);
                let _e544 = global_11;
                let _e545 = normalize(_e544);
                let _e546 = global_12;
                let _e547 = _e546.xyz;
                let _e548 = dot(_e545, _e547);
                let _e554 = ((_e548 / max(length((_e547 - (_e545 * _e548))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e521.x, _e519.x, _e515.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_78 = (vec2<f32>(_e521.y, _e519.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e554) < -2f) {
                    phi_24399_ = 0f;
                    break;
                }
                let _e557 = global_13;
                let _e558 = (_e557 * (4f * exp2(((_e533 - (floor((_e533 / 32f)) * 32f)) * 0.33333334f))));
                let _e559 = floor(_e558);
                let _e560 = (_e558 - _e559);
                let _e564 = ((_e560 * _e560) * (vec3<f32>(3f, 3f, 3f) - (_e560 * 2f)));
                let _e566 = bitcast<vec3<u32>>(vec3<i32>(_e559));
                let _e575 = ((((_e566.x * 1597334677u) ^ (_e566.y * 3812015801u)) ^ (_e566.z * 2798796415u)) * 1597334677u);
                let _e584 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(1f, 0f, 0f))));
                let _e593 = ((((_e584.x * 1597334677u) ^ (_e584.y * 3812015801u)) ^ (_e584.z * 2798796415u)) * 1597334677u);
                let _e604 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(0f, 1f, 0f))));
                let _e613 = ((((_e604.x * 1597334677u) ^ (_e604.y * 3812015801u)) ^ (_e604.z * 2798796415u)) * 1597334677u);
                let _e622 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(1f, 1f, 0f))));
                let _e631 = ((((_e622.x * 1597334677u) ^ (_e622.y * 3812015801u)) ^ (_e622.z * 2798796415u)) * 1597334677u);
                let _e643 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(0f, 0f, 1f))));
                let _e652 = ((((_e643.x * 1597334677u) ^ (_e643.y * 3812015801u)) ^ (_e643.z * 2798796415u)) * 1597334677u);
                let _e661 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(1f, 0f, 1f))));
                let _e670 = ((((_e661.x * 1597334677u) ^ (_e661.y * 3812015801u)) ^ (_e661.z * 2798796415u)) * 1597334677u);
                let _e680 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(0f, 1f, 1f))));
                let _e689 = ((((_e680.x * 1597334677u) ^ (_e680.y * 3812015801u)) ^ (_e680.z * 2798796415u)) * 1597334677u);
                let _e698 = bitcast<vec3<u32>>(vec3<i32>((_e559 + vec3<f32>(1f, 1f, 1f))));
                let _e707 = ((((_e698.x * 1597334677u) ^ (_e698.y * 3812015801u)) ^ (_e698.z * 2798796415u)) * 1597334677u);
                let _e720 = ((_e558 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e721 = floor(_e720);
                let _e722 = (_e720 - _e721);
                let _e726 = ((_e722 * _e722) * (vec3<f32>(3f, 3f, 3f) - (_e722 * 2f)));
                let _e728 = bitcast<vec3<u32>>(vec3<i32>(_e721));
                let _e737 = ((((_e728.x * 1597334677u) ^ (_e728.y * 3812015801u)) ^ (_e728.z * 2798796415u)) * 1597334677u);
                let _e746 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(1f, 0f, 0f))));
                let _e755 = ((((_e746.x * 1597334677u) ^ (_e746.y * 3812015801u)) ^ (_e746.z * 2798796415u)) * 1597334677u);
                let _e766 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(0f, 1f, 0f))));
                let _e775 = ((((_e766.x * 1597334677u) ^ (_e766.y * 3812015801u)) ^ (_e766.z * 2798796415u)) * 1597334677u);
                let _e784 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(1f, 1f, 0f))));
                let _e793 = ((((_e784.x * 1597334677u) ^ (_e784.y * 3812015801u)) ^ (_e784.z * 2798796415u)) * 1597334677u);
                let _e805 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(0f, 0f, 1f))));
                let _e814 = ((((_e805.x * 1597334677u) ^ (_e805.y * 3812015801u)) ^ (_e805.z * 2798796415u)) * 1597334677u);
                let _e823 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(1f, 0f, 1f))));
                let _e832 = ((((_e823.x * 1597334677u) ^ (_e823.y * 3812015801u)) ^ (_e823.z * 2798796415u)) * 1597334677u);
                let _e842 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(0f, 1f, 1f))));
                let _e851 = ((((_e842.x * 1597334677u) ^ (_e842.y * 3812015801u)) ^ (_e842.z * 2798796415u)) * 1597334677u);
                let _e860 = bitcast<vec3<u32>>(vec3<i32>((_e721 + vec3<f32>(1f, 1f, 1f))));
                let _e869 = ((((_e860.x * 1597334677u) ^ (_e860.y * 3812015801u)) ^ (_e860.z * 2798796415u)) * 1597334677u);
                let _e882 = mix(0.45f, 0.05f, _e540);
                phi_24399_ = smoothstep(-(_e882), _e882, ((_e554 + -24.45f) + ((((mix(mix(mix((f32(((_e575 ^ (_e575 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e593 ^ (_e593 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e564.x), mix((f32(((_e613 ^ (_e613 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e631 ^ (_e631 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e564.x), _e564.y), mix(mix((f32(((_e652 ^ (_e652 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e670 ^ (_e670 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e564.x), mix((f32(((_e689 ^ (_e689 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e707 ^ (_e707 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e564.x), _e564.y), _e564.z) * 0.65f) + (mix(mix(mix((f32(((_e737 ^ (_e737 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e755 ^ (_e755 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e726.x), mix((f32(((_e775 ^ (_e775 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e793 ^ (_e793 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e726.x), _e726.y), mix(mix((f32(((_e814 ^ (_e814 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e832 ^ (_e832 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e726.x), mix((f32(((_e851 ^ (_e851 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e869 ^ (_e869 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e726.x), _e726.y), _e726.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e540))));
                break;
            }
        }
        let _e891 = phi_24399_;
        let _e893 = local_28;
        let _e8981 = local_78;
        phi_25436_ = _e8981;
        phi_25362_ = _e891;
        phi_24773_ = mix(_e503, ((_e468 * _e893) * mix(vec3<f32>(1f, 1f, 1f), (_e473 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e891));
    }
    let _e901 = phi_25436_;
    let _e903 = phi_25362_;
    let _e905 = phi_24773_;
    let _e906 = global_11;
    let _e907 = normalize(_e906);
    let _e910 = global_10.member_6[3u];
    let _e911 = (_e910 < -0.5f);
    phi_25245_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_24413_ = _e464;
    phi_24405_ = _e907;
    if _e911 {
        let _e912 = textureSample(global_24, global_7, _e294);
        let _e913 = global_12;
        let _e914 = _e913.xyz;
        let _e917 = (_e914 - (_e907 * dot(_e907, _e914)));
        phi_24404_ = _e907;
        if (dot(_e917, _e917) > 0.000000000001f) {
            let _e920 = normalize(_e917);
            let _e923 = global_12[3u];
            phi_24404_ = normalize((((_e920 * ((_e912.x * 2f) - 1f)) + ((cross(_e907, _e920) * select(1f, -1f, (_e923 < 0f))) * ((_e912.y * 2f) - 1f))) + (_e907 * ((_e912.z * 2f) - 1f))));
        }
        let _e943 = phi_24404_;
        phi_24431_ = _e464;
        if _e312 {
            let _e944 = global_14;
            let _e945 = global_15;
            let _e946 = global_16;
            phi_24431_ = normalize((transpose(mat3x3<f32>(_e944, _e945, _e946)) * _e943));
        }
        let _e952 = phi_24431_;
        phi_25245_ = _e912;
        phi_24413_ = _e952;
        phi_24405_ = _e943;
    }
    let _e954 = phi_25245_;
    let _e956 = phi_24413_;
    let _e958 = phi_24405_;
    let _e961 = global_10.member_6[1u];
    let _e962 = (_e961 > 0.5f);
    if (_e962 && _e312) {
        let _e966 = global_10.member_7[1u];
        let _e969 = ((_e966 > 0.5f) && (_e966 < 1.5f));
        let _e971 = sign((_e956 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24537_ = vec3<f32>(0f, 0f, 0f);
        if (_e462.x > 0f) {
            let _e974 = vec3(_e969);
            let _e975 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e974);
            let _e976 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e974);
            let _e978 = vec3<f32>(_e971.x, 0f, 0f);
            let _e981 = textureSampleGrad(global_17, global_7, _e460, _e458.xy, _e458.zw);
            let _e984 = global_10.member_6[2u];
            if (_e984 > 0.5f) {
                if (_e984 > 1.5f) {
                    phi_24486_ = _e981.xw;
                } else {
                    phi_24486_ = _e981.xy;
                }
                let _e990 = phi_24486_;
                let _e992 = ((_e990 * 2f) - vec2<f32>(1f, 1f));
                phi_24487_ = vec3<f32>(_e992.x, _e992.y, sqrt(clamp((1f - dot(_e992, _e992)), 0f, 1f)));
            } else {
                phi_24487_ = ((_e981.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1004 = phi_24487_;
            let _e1007 = global_10.member_4[2u];
            let _e1009 = (_e1004.xy * _e1007);
            let _e1014 = vec3<f32>(_e1009.x, _e1004.y, _e1004.z);
            let _e1024 = (vec3<f32>(dot(_e956, _e975), dot(_e956, _e976), dot(_e956, _e978)) + vec3<f32>(0f, 0f, 1f));
            let _e1025 = (vec3<f32>(_e1014.x, _e1009.y, _e1014.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1031 = (((_e1024 * dot(_e1024, _e1025)) / vec3(_e1024.z)) - _e1025);
            phi_24537_ = ((((_e975 * _e1031.x) + (_e976 * _e1031.y)) + (_e978 * _e1031.z)) * _e462.x);
        }
        let _e1042 = phi_24537_;
        phi_24586_ = _e1042;
        if (_e462.y > 0f) {
            let _e1046 = vec3((_e966 > 1.5f));
            let _e1047 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1046);
            let _e1048 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1046);
            let _e1050 = vec3<f32>(0f, _e971.y, 0f);
            let _e1053 = textureSampleGrad(global_17, global_7, _e456, _e454.xy, _e454.zw);
            let _e1056 = global_10.member_6[2u];
            if (_e1056 > 0.5f) {
                if (_e1056 > 1.5f) {
                    phi_24530_ = _e1053.xw;
                } else {
                    phi_24530_ = _e1053.xy;
                }
                let _e1062 = phi_24530_;
                let _e1064 = ((_e1062 * 2f) - vec2<f32>(1f, 1f));
                phi_24531_ = vec3<f32>(_e1064.x, _e1064.y, sqrt(clamp((1f - dot(_e1064, _e1064)), 0f, 1f)));
            } else {
                phi_24531_ = ((_e1053.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1076 = phi_24531_;
            let _e1079 = global_10.member_4[2u];
            let _e1081 = (_e1076.xy * _e1079);
            let _e1086 = vec3<f32>(_e1081.x, _e1076.y, _e1076.z);
            let _e1096 = (vec3<f32>(dot(_e956, _e1047), dot(_e956, _e1048), dot(_e956, _e1050)) + vec3<f32>(0f, 0f, 1f));
            let _e1097 = (vec3<f32>(_e1086.x, _e1081.y, _e1086.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1103 = (((_e1096 * dot(_e1096, _e1097)) / vec3(_e1096.z)) - _e1097);
            phi_24586_ = (_e1042 + ((((_e1047 * _e1103.x) + (_e1048 * _e1103.y)) + (_e1050 * _e1103.z)) * _e462.y));
        }
        let _e1115 = phi_24586_;
        phi_24587_ = _e1115;
        if (_e462.z > 0f) {
            let _e1118 = vec3(_e969);
            let _e1119 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1118);
            let _e1120 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1118);
            let _e1122 = vec3<f32>(0f, 0f, _e971.z);
            let _e1125 = textureSampleGrad(global_17, global_7, _e452, _e450.xy, _e450.zw);
            let _e1128 = global_10.member_6[2u];
            if (_e1128 > 0.5f) {
                if (_e1128 > 1.5f) {
                    phi_24579_ = _e1125.xw;
                } else {
                    phi_24579_ = _e1125.xy;
                }
                let _e1134 = phi_24579_;
                let _e1136 = ((_e1134 * 2f) - vec2<f32>(1f, 1f));
                phi_24580_ = vec3<f32>(_e1136.x, _e1136.y, sqrt(clamp((1f - dot(_e1136, _e1136)), 0f, 1f)));
            } else {
                phi_24580_ = ((_e1125.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1148 = phi_24580_;
            let _e1151 = global_10.member_4[2u];
            let _e1153 = (_e1148.xy * _e1151);
            let _e1158 = vec3<f32>(_e1153.x, _e1148.y, _e1148.z);
            let _e1168 = (vec3<f32>(dot(_e956, _e1119), dot(_e956, _e1120), dot(_e956, _e1122)) + vec3<f32>(0f, 0f, 1f));
            let _e1169 = (vec3<f32>(_e1158.x, _e1153.y, _e1158.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1175 = (((_e1168 * dot(_e1168, _e1169)) / vec3(_e1168.z)) - _e1169);
            phi_24587_ = (_e1115 + ((((_e1119 * _e1175.x) + (_e1120 * _e1175.y)) + (_e1122 * _e1175.z)) * _e462.z));
        }
        let _e1187 = phi_24587_;
        let _e1188 = global_14;
        let _e1189 = global_15;
        let _e1190 = global_16;
        let _e1193 = cross(_e1188, _e1189);
        phi_24591_ = normalize(((mat3x3<f32>(cross(_e1189, _e1190), cross(_e1190, _e1188), _e1193) * _e1187) * select(1f, -1f, (dot(_e1193, _e1190) < 0f))));
    } else {
        phi_24592_ = _e958;
        if _e962 {
            let _e1201 = global_12;
            let _e1202 = _e1201.xyz;
            let _e1205 = (_e1202 - (_e958 * dot(_e958, _e1202)));
            phi_24593_ = _e958;
            if (dot(_e1205, _e1205) > 0.000000000001f) {
                let _e1208 = normalize(_e1205);
                let _e1211 = global_12[3u];
                let _e1215 = textureSample(global_17, global_7, _e308);
                let _e1218 = global_10.member_6[2u];
                if (_e1218 > 0.5f) {
                    if (_e1218 > 1.5f) {
                        phi_24407_ = _e1215.xw;
                    } else {
                        phi_24407_ = _e1215.xy;
                    }
                    let _e1224 = phi_24407_;
                    let _e1226 = ((_e1224 * 2f) - vec2<f32>(1f, 1f));
                    phi_24408_ = vec3<f32>(_e1226.x, _e1226.y, sqrt(clamp((1f - dot(_e1226, _e1226)), 0f, 1f)));
                } else {
                    phi_24408_ = ((_e1215.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1238 = phi_24408_;
                let _e1241 = global_10.member_4[2u];
                let _e1243 = (_e1238.xy * _e1241);
                phi_24593_ = normalize((((_e1208 * _e1243.x) + ((cross(_e958, _e1208) * select(1f, -1f, (_e1211 < 0f))) * _e1243.y)) + (_e958 * _e1238.z)));
            }
            let _e1254 = phi_24593_;
            phi_24592_ = _e1254;
        }
        let _e1256 = phi_24592_;
        phi_24591_ = _e1256;
    }
    let _e1258 = phi_24591_;
    let _e1261 = global_10.member_5[3u];
    let _e1262 = (_e1261 > 0.5f);
    if _e1262 {
        let _e1265 = global_10.member_1[2u];
        phi_24588_ = clamp(_e1265, 0f, 1f);
    } else {
        phi_24588_ = 0f;
    }
    let _e1268 = phi_24588_;
    phi_4763_ = _e1262;
    if _e1262 {
        let _e1269 = global_28;
        phi_4763_ = !(_e1269);
    }
    let _e1272 = phi_4763_;
    phi_24703_ = _e1258;
    if (_e1272 && (_e1268 <= 0f)) {
        phi_24703_ = -(_e1258);
    }
    let _e1277 = phi_24703_;
    let _e1279 = global.member_4;
    let _e1281 = normalize(_e1279.xyz);
    let _e1283 = global.member_6;
    let _e1284 = _e1283.xyz;
    let _e1285 = global_19;
    let _e1286 = (_e1284 - _e1285);
    let _e1287 = normalize(_e1286);
    let _e1289 = normalize((_e1281 + _e1287));
    let _e1290 = global_28;
    let _e1292 = (_e907 * select(-1f, 1f, _e1290));
    let _e1294 = global_29[0u];
    let _e1295 = (_e1294 > 0.5f);
    let _e1298 = global.member_5[3u];
    phi_25555_ = 1f;
    phi_25503_ = _e905;
    if ((_e1298 > 0.5f) && _e1295) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1304 = global.member_21[0u];
                let _e1305 = i32(_e1304);
                let _e1307 = global.member_20;
                let _e1312 = global.member_20[3u];
                let _e1313 = (dot(_e1307.xyz, _e1285) + _e1312);
                phi_24594_ = 0i;
                local_48 = _e1313;
                local_49 = _e1313;
                local_50 = _e1313;
                loop {
                    let _e1315 = phi_24594_;
                    local_29 = _e1315;
                    local_30 = _e1315;
                    local_31 = _e1315;
                    local_32 = _e1315;
                    local_33 = _e1315;
                    local_34 = _e1315;
                    local_35 = _e1315;
                    local_40 = _e1315;
                    local_41 = _e1315;
                    local_42 = _e1315;
                    let _e1317 = (_e1315 < (_e1305 - 1i));
                    phi_7436_ = _e1317;
                    if _e1317 {
                        let _e1320 = global.member_16[_e1315];
                        phi_7436_ = (_e1313 > _e1320);
                    }
                    let _e1323 = phi_7436_;
                    if _e1323 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24594_ = (_e1315 + 1i);
                    }
                }
                let _e1327 = local_29;
                let _e1329 = global.member_16[_e1327];
                if (_e1313 > _e1329) {
                    phi_24672_ = vec3<f32>(1f, 1f, 1f);
                    phi_24671_ = 1f;
                    break;
                }
                let _e1331 = dot(_e1292, _e1281);
                let _e1335 = sqrt(max((1f - (_e1331 * _e1331)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1339 = global.member_25[2u];
                        let _e1340 = (_e1339 <= 0f);
                        local_36 = _e1339;
                        local_43 = _e1340;
                        local_44 = _e1339;
                        if _e1340 {
                            let _e1343 = global.member_22[2u];
                            phi_24596_ = _e1343;
                            break;
                        }
                        let _e1346 = global.member_14[0i];
                        let _e1349 = local_30;
                        let _e1351 = global.member_14[_e1349];
                        let _e1371 = global.member_25[3u];
                        phi_24596_ = max((_e1371 * (length(vec3<f32>(_e1351[0].x, _e1351[1].x, _e1351[2].x)) / length(vec3<f32>(_e1346[0].x, _e1346[1].x, _e1346[2].x)))), min(_e1371, 1f));
                        break;
                    }
                }
                let _e1376 = phi_24596_;
                let _e1379 = local_31;
                let _e1381 = global.member_18[_e1379];
                let _e1386 = (_e1285 + (_e1292 * (_e1381 * (1f + (_e1376 * _e1335)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1390 = local_32;
                        let _e1392 = global.member_14[_e1390];
                        let _e1397 = (_e1392 * vec4<f32>(_e1386.x, _e1386.y, _e1386.z, 1f));
                        let _e1399 = (_e1397.x < 0f);
                        phi_7626_ = _e1399;
                        if !(_e1399) {
                            phi_7626_ = (_e1397.x > 1f);
                        }
                        let _e1403 = phi_7626_;
                        phi_7633_ = _e1403;
                        if !(_e1403) {
                            phi_7633_ = (_e1397.y < 0f);
                        }
                        let _e1408 = phi_7633_;
                        phi_7640_ = _e1408;
                        if !(_e1408) {
                            phi_7640_ = (_e1397.y > 1f);
                        }
                        let _e1413 = phi_7640_;
                        if _e1413 {
                            phi_24614_ = 1f;
                            break;
                        }
                        let _e1415 = local_33;
                        let _e1419 = local_34;
                        let _e1425 = global.member_23;
                        let _e1426 = _e1425.xy;
                        let _e1427 = (vec2<f32>(f32((_e1415 & 1i)), f32((_e1419 >> bitcast<u32>(1i)))) * _e1426);
                        let _e1432 = local_35;
                        let _e1434 = global.member_19[_e1432];
                        let _e1435 = (min(_e1397.z, 1f) - _e1434);
                        let _e1438 = (_e1427 + (_e1397.xy * _e1426));
                        let _e1440 = global.member_22;
                        let _e1441 = _e1440.xy;
                        let _e1442 = (_e1441 * 0.5f);
                        let _e1443 = (_e1427 + _e1442);
                        let _e1445 = ((_e1427 + _e1426) - _e1442);
                        let _e1450 = vec4<f32>(_e1443.x, _e1443.y, _e1445.x, _e1445.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1453 = local_36;
                                let _e1454 = i32(_e1453);
                                if (_e1454 > 0i) {
                                    let _e1457 = global_3;
                                    let _e1461 = global.member_10[3u];
                                    let _e1469 = (fract((52.982918f * fract(dot((_e1457.xy + vec2((5.588238f * _e1461))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24613_ = vec2<f32>(cos(_e1469), sin(_e1469));
                                    phi_24611_ = 0f;
                                    phi_24610_ = 0f;
                                    phi_24609_ = 0i;
                                    loop {
                                        let _e1476 = phi_24613_;
                                        let _e1478 = phi_24611_;
                                        let _e1480 = phi_24610_;
                                        let _e1482 = phi_24609_;
                                        local_37 = _e1480;
                                        local_38 = _e1478;
                                        if (_e1482 < _e1454) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1486 = ((f32(_e1482) + 0.5f) * (1f / f32(_e1454)));
                                            let _e1490 = (1f - (0.5f * _e1486));
                                            let _e1495 = clamp((_e1438 + ((_e1476 * sqrt(_e1486)) * (_e1441 * _e1376))), _e1450.xy, _e1450.zw);
                                            let _e1500 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1495.x, _e1495.y, _e1435).xy, _e1435);
                                            phi_24613_ = vec2<f32>(((_e1476.x * -0.7373688f) - (_e1476.y * 0.6754903f)), ((_e1476.x * 0.6754903f) + (_e1476.y * -0.7373688f)));
                                            phi_24611_ = (_e1478 + _e1490);
                                            phi_24610_ = (_e1480 + (_e1490 * _e1500));
                                            phi_24609_ = (_e1482 + 1i);
                                        }
                                    }
                                    let _e1515 = local_37;
                                    let _e1517 = local_38;
                                    phi_24612_ = (_e1515 / _e1517);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1522 = global.member_22[2u];
                                        let _e1523 = i32(_e1522);
                                        if (_e1523 <= 0i) {
                                            let _e1527 = clamp(_e1438, _e1450.xy, _e1450.zw);
                                            let _e1532 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1527.x, _e1527.y, _e1435).xy, _e1435);
                                            phi_24608_ = _e1532;
                                            break;
                                        }
                                        let _e1534 = ((_e1438 / _e1441) + vec2<f32>(0.5f, 0.5f));
                                        let _e1535 = floor(_e1534);
                                        let _e1536 = (_e1534 - _e1535);
                                        let _e1538 = (_e1523 == 1i);
                                        if _e1538 {
                                            let _e1539 = (_e1536 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e1539);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e1539);
                                            let _e1545 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e1536) / _e1545) - vec2<f32>(1f, 1f));
                                            let _e1549 = local_24[1i];
                                            local_25[1i] = ((_e1536 / _e1549) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1553 = (_e1536 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e1553);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e1553);
                                            let _e1561 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1536 * 2f)) / _e1561) - vec2<f32>(2f, 2f));
                                            let _e1566 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e1536) / _e1566);
                                            let _e1569 = local_24[2i];
                                            local_25[2i] = ((_e1536 / _e1569) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1574 = select(3i, 2i, _e1538);
                                        phi_24601_ = 0f;
                                        phi_24598_ = 0i;
                                        loop {
                                            let _e1576 = phi_24601_;
                                            let _e1578 = phi_24598_;
                                            local_39 = _e1576;
                                            if (_e1578 < _e1574) {
                                                phi_24607_ = _e1576;
                                                phi_24604_ = 0i;
                                                loop {
                                                    let _e1581 = phi_24607_;
                                                    let _e1583 = phi_24604_;
                                                    local_79 = _e1581;
                                                    if (_e1583 < _e1574) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1587 = local_25[_e1583][0u];
                                                        let _e1590 = local_25[_e1578][1u];
                                                        let _e1596 = clamp((_e1441 * ((_e1535 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1587, _e1590))), _e1450.xy, _e1450.zw);
                                                        let _e1599 = local_24[_e1583][0u];
                                                        let _e1602 = local_24[_e1578][1u];
                                                        let _e1608 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1596.x, _e1596.y, _e1435).xy, _e1435);
                                                        phi_24607_ = (_e1581 + ((_e1599 * _e1602) * _e1608));
                                                        phi_24604_ = (_e1583 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9028 = local_79;
                                                phi_24601_ = _e9028;
                                                phi_24598_ = (_e1578 + 1i);
                                            }
                                        }
                                        let _e1614 = local_39;
                                        phi_24608_ = (_e1614 * select(0.0069444445f, 0.0625f, _e1538));
                                        break;
                                    }
                                }
                                let _e1617 = phi_24608_;
                                phi_24612_ = _e1617;
                                break;
                            }
                        }
                        let _e1619 = phi_24612_;
                        phi_24614_ = _e1619;
                        break;
                    }
                }
                let _e1621 = phi_24614_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1623 = local_40;
                let _e1625 = local_26[_e1623];
                let _e1628 = local_41;
                let _e1630 = global.member_17[_e1628];
                phi_24669_ = _e1621;
                phi_24666_ = _e1625;
                if (_e1313 > _e1630) {
                    let _e1634 = ((_e1313 - _e1630) / (_e1329 - _e1630));
                    let _e1636 = local_42;
                    let _e1637 = (_e1636 + 1i);
                    if (_e1637 < _e1305) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1641 = local_43;
                                if _e1641 {
                                    let _e1644 = global.member_22[2u];
                                    phi_24625_ = _e1644;
                                    break;
                                }
                                let _e1647 = global.member_14[0i];
                                let _e1650 = global.member_14[_e1637];
                                let _e1670 = global.member_25[3u];
                                phi_24625_ = max((_e1670 * (length(vec3<f32>(_e1650[0].x, _e1650[1].x, _e1650[2].x)) / length(vec3<f32>(_e1647[0].x, _e1647[1].x, _e1647[2].x)))), min(_e1670, 1f));
                                break;
                            }
                        }
                        let _e1675 = phi_24625_;
                        let _e1678 = global.member_18[_e1637];
                        let _e1683 = (_e1285 + (_e1292 * (_e1678 * (1f + (_e1675 * _e1335)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1687 = global.member_14[_e1637];
                                let _e1692 = (_e1687 * vec4<f32>(_e1683.x, _e1683.y, _e1683.z, 1f));
                                let _e1694 = (_e1692.x < 0f);
                                phi_8112_ = _e1694;
                                if !(_e1694) {
                                    phi_8112_ = (_e1692.x > 1f);
                                }
                                let _e1698 = phi_8112_;
                                phi_8119_ = _e1698;
                                if !(_e1698) {
                                    phi_8119_ = (_e1692.y < 0f);
                                }
                                let _e1703 = phi_8119_;
                                phi_8126_ = _e1703;
                                if !(_e1703) {
                                    phi_8126_ = (_e1692.y > 1f);
                                }
                                let _e1708 = phi_8126_;
                                if _e1708 {
                                    phi_24644_ = 1f;
                                    break;
                                }
                                let _e1716 = global.member_23;
                                let _e1717 = _e1716.xy;
                                let _e1718 = (vec2<f32>(f32((_e1637 & 1i)), f32((_e1637 >> bitcast<u32>(1i)))) * _e1717);
                                let _e1723 = global.member_19[_e1637];
                                let _e1724 = (min(_e1692.z, 1f) - _e1723);
                                let _e1727 = (_e1718 + (_e1692.xy * _e1717));
                                let _e1729 = global.member_22;
                                let _e1730 = _e1729.xy;
                                let _e1731 = (_e1730 * 0.5f);
                                let _e1732 = (_e1718 + _e1731);
                                let _e1734 = ((_e1718 + _e1717) - _e1731);
                                let _e1739 = vec4<f32>(_e1732.x, _e1732.y, _e1734.x, _e1734.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1742 = local_44;
                                        let _e1743 = i32(_e1742);
                                        if (_e1743 > 0i) {
                                            let _e1746 = global_3;
                                            let _e1750 = global.member_10[3u];
                                            let _e1758 = (fract((52.982918f * fract(dot((_e1746.xy + vec2((5.588238f * _e1750))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24643_ = vec2<f32>(cos(_e1758), sin(_e1758));
                                            phi_24641_ = 0f;
                                            phi_24640_ = 0f;
                                            phi_24639_ = 0i;
                                            loop {
                                                let _e1765 = phi_24643_;
                                                let _e1767 = phi_24641_;
                                                let _e1769 = phi_24640_;
                                                let _e1771 = phi_24639_;
                                                local_45 = _e1769;
                                                local_46 = _e1767;
                                                if (_e1771 < _e1743) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1775 = ((f32(_e1771) + 0.5f) * (1f / f32(_e1743)));
                                                    let _e1779 = (1f - (0.5f * _e1775));
                                                    let _e1784 = clamp((_e1727 + ((_e1765 * sqrt(_e1775)) * (_e1730 * _e1675))), _e1739.xy, _e1739.zw);
                                                    let _e1789 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1784.x, _e1784.y, _e1724).xy, _e1724);
                                                    phi_24643_ = vec2<f32>(((_e1765.x * -0.7373688f) - (_e1765.y * 0.6754903f)), ((_e1765.x * 0.6754903f) + (_e1765.y * -0.7373688f)));
                                                    phi_24641_ = (_e1767 + _e1779);
                                                    phi_24640_ = (_e1769 + (_e1779 * _e1789));
                                                    phi_24639_ = (_e1771 + 1i);
                                                }
                                            }
                                            let _e1804 = local_45;
                                            let _e1806 = local_46;
                                            phi_24642_ = (_e1804 / _e1806);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1811 = global.member_22[2u];
                                                let _e1812 = i32(_e1811);
                                                if (_e1812 <= 0i) {
                                                    let _e1816 = clamp(_e1727, _e1739.xy, _e1739.zw);
                                                    let _e1821 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1816.x, _e1816.y, _e1724).xy, _e1724);
                                                    phi_24638_ = _e1821;
                                                    break;
                                                }
                                                let _e1823 = ((_e1727 / _e1730) + vec2<f32>(0.5f, 0.5f));
                                                let _e1824 = floor(_e1823);
                                                let _e1825 = (_e1823 - _e1824);
                                                let _e1827 = (_e1812 == 1i);
                                                if _e1827 {
                                                    let _e1828 = (_e1825 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e1828);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e1828);
                                                    let _e1834 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e1825) / _e1834) - vec2<f32>(1f, 1f));
                                                    let _e1838 = local_22[1i];
                                                    local_23[1i] = ((_e1825 / _e1838) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1842 = (_e1825 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e1842);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e1842);
                                                    let _e1850 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1825 * 2f)) / _e1850) - vec2<f32>(2f, 2f));
                                                    let _e1855 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e1825) / _e1855);
                                                    let _e1858 = local_22[2i];
                                                    local_23[2i] = ((_e1825 / _e1858) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1863 = select(3i, 2i, _e1827);
                                                phi_24631_ = 0f;
                                                phi_24628_ = 0i;
                                                loop {
                                                    let _e1865 = phi_24631_;
                                                    let _e1867 = phi_24628_;
                                                    local_47 = _e1865;
                                                    if (_e1867 < _e1863) {
                                                        phi_24637_ = _e1865;
                                                        phi_24634_ = 0i;
                                                        loop {
                                                            let _e1870 = phi_24637_;
                                                            let _e1872 = phi_24634_;
                                                            local_80 = _e1870;
                                                            if (_e1872 < _e1863) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1876 = local_23[_e1872][0u];
                                                                let _e1879 = local_23[_e1867][1u];
                                                                let _e1885 = clamp((_e1730 * ((_e1824 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1876, _e1879))), _e1739.xy, _e1739.zw);
                                                                let _e1888 = local_22[_e1872][0u];
                                                                let _e1891 = local_22[_e1867][1u];
                                                                let _e1897 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1885.x, _e1885.y, _e1724).xy, _e1724);
                                                                phi_24637_ = (_e1870 + ((_e1888 * _e1891) * _e1897));
                                                                phi_24634_ = (_e1872 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9053 = local_80;
                                                        phi_24631_ = _e9053;
                                                        phi_24628_ = (_e1867 + 1i);
                                                    }
                                                }
                                                let _e1903 = local_47;
                                                phi_24638_ = (_e1903 * select(0.0069444445f, 0.0625f, _e1827));
                                                break;
                                            }
                                        }
                                        let _e1906 = phi_24638_;
                                        phi_24642_ = _e1906;
                                        break;
                                    }
                                }
                                let _e1908 = phi_24642_;
                                phi_24644_ = _e1908;
                                break;
                            }
                        }
                        let _e1910 = phi_24644_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1913 = local_27[_e1637];
                        phi_24670_ = mix(_e1621, _e1910, _e1634);
                        phi_24667_ = mix(_e1625, _e1913, vec3(_e1634));
                    } else {
                        phi_24670_ = mix(_e1621, 1f, _e1634);
                        phi_24667_ = _e1625;
                    }
                    let _e1918 = phi_24670_;
                    let _e1920 = phi_24667_;
                    phi_24669_ = _e1918;
                    phi_24666_ = _e1920;
                }
                let _e1922 = phi_24669_;
                let _e1924 = phi_24666_;
                let _e1927 = global.member_22[3u];
                phi_24672_ = select(vec3<f32>(1f, 1f, 1f), _e1924, vec3((_e1927 > 0.5f)));
                phi_24671_ = _e1922;
                break;
            }
        }
        let _e1932 = phi_24672_;
        let _e1934 = phi_24671_;
        phi_25556_ = _e1934;
        if (_e1934 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1938 = smoothstep(0f, 0.05f, dot(_e1277, _e1281));
                    let _e1941 = global.member_21[1u];
                    if ((_e1941 < 0.5f) || (_e1938 <= 0f)) {
                        phi_24752_ = 1f;
                        break;
                    }
                    let _e1947 = global.member_24[3u];
                    let _e1948 = i32(_e1947);
                    let _e1949 = global_3;
                    let _e1951 = vec2<i32>(_e1949.xy);
                    let _e1961 = i32(_e1941);
                    let _e1963 = local_48;
                    let _e1967 = local_49;
                    phi_24732_ = 0f;
                    phi_24731_ = 255f;
                    phi_24730_ = 0f;
                    phi_24729_ = -1i;
                    phi_24739_ = (0.1f * _e1967);
                    loop {
                        let _e1970 = phi_24732_;
                        let _e1972 = phi_24731_;
                        let _e1974 = phi_24730_;
                        let _e1976 = phi_24729_;
                        let _e1978 = phi_24739_;
                        local_51 = _e1974;
                        local_52 = _e1974;
                        local_53 = _e1970;
                        local_54 = _e1972;
                        if (_e1976 <= 1i) {
                            phi_24747_ = _e1974;
                            phi_24743_ = _e1970;
                            phi_24738_ = _e1978;
                            phi_24734_ = -1i;
                            phi_26539_ = _e1972;
                            loop {
                                let _e1981 = phi_24747_;
                                let _e1983 = phi_24743_;
                                let _e1985 = phi_24738_;
                                let _e1987 = phi_24734_;
                                let _e1989 = phi_26539_;
                                local_81 = _e1983;
                                local_82 = _e1989;
                                local_83 = _e1981;
                                local_84 = _e1985;
                                if (_e1987 <= 1i) {
                                    let _e1992 = ((_e1951 >> bitcast<vec2<u32>>(vec2(_e1948))) + vec2<i32>(_e1987, _e1976));
                                    let _e1994 = (_e1992.x < 0i);
                                    phi_8615_ = _e1994;
                                    if !(_e1994) {
                                        phi_8615_ = (_e1992.y < 0i);
                                    }
                                    let _e1999 = phi_8615_;
                                    phi_8623_ = _e1999;
                                    if !(_e1999) {
                                        phi_8623_ = (_e1992.x >= _e1961);
                                    }
                                    let _e2003 = phi_8623_;
                                    if _e2003 {
                                        phi_26551_ = _e1981;
                                        phi_26550_ = _e1983;
                                        phi_26548_ = _e1985;
                                        phi_26540_ = _e1989;
                                        continue;
                                    }
                                    let _e2008 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1951) / vec2(f32((1i << bitcast<u32>(_e1948))))) - vec2<f32>(_e1992)))), vec2<f32>(0f, 0f));
                                    let _e2011 = (_e2008.x * _e2008.y);
                                    let _e2017 = global_4.member[((_e1992.y * _e1961) + _e1992.x)];
                                    let _e2021 = local_50;
                                    let _e2023 = abs((bitcast<f32>((_e2017 & 4294967040u)) - _e2021));
                                    let _e2024 = (_e2023 < _e1985);
                                    phi_26543_ = _e1989;
                                    if _e2024 {
                                        phi_26543_ = f32((_e2017 & 255u));
                                    }
                                    let _e2028 = phi_26543_;
                                    let _e2029 = select(_e1985, _e2023, _e2024);
                                    if ((_e2011 <= 0f) || (_e2023 > ((0.005f * _e1963) + 0.001f))) {
                                        phi_26551_ = _e1981;
                                        phi_26550_ = _e1983;
                                        phi_26548_ = _e2029;
                                        phi_26540_ = _e2028;
                                        continue;
                                    }
                                    phi_26551_ = (_e1981 + _e2011);
                                    phi_26550_ = (_e1983 + (_e2011 * f32((_e2017 & 255u))));
                                    phi_26548_ = _e2029;
                                    phi_26540_ = _e2028;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2039 = phi_26551_;
                                    let _e2041 = phi_26550_;
                                    let _e2043 = phi_26548_;
                                    let _e2045 = phi_26540_;
                                    phi_24747_ = _e2039;
                                    phi_24743_ = _e2041;
                                    phi_24738_ = _e2043;
                                    phi_24734_ = (_e1987 + 1i);
                                    phi_26539_ = _e2045;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9071 = local_81;
                            phi_24732_ = _e9071;
                            let _e9074 = local_82;
                            phi_24731_ = _e9074;
                            let _e9077 = local_83;
                            phi_24730_ = _e9077;
                            phi_24729_ = (_e1976 + 1i);
                            let _e9081 = local_84;
                            phi_24739_ = _e9081;
                        }
                    }
                    let _e2049 = local_51;
                    if (_e2049 > 0f) {
                        let _e2052 = local_52;
                        let _e2055 = local_53;
                        phi_24733_ = (_e2055 / (255f * _e2052));
                    } else {
                        let _e2058 = local_54;
                        phi_24733_ = (_e2058 * 0.003921569f);
                    }
                    let _e2061 = phi_24733_;
                    phi_24752_ = mix(1f, _e2061, _e1938);
                    break;
                }
            }
            let _e2064 = phi_24752_;
            phi_25556_ = (_e1934 * _e2064);
        }
        let _e2067 = phi_25556_;
        phi_25555_ = _e2067;
        phi_25503_ = (_e905 * _e1932);
    }
    let _e2070 = phi_25555_;
    let _e2072 = phi_25503_;
    let _e2074 = global.member_5;
    let _e2078 = global.member_4[3u];
    let _e2079 = (_e2074.xyz * _e2078);
    let _e2080 = (_e910 > 0.5f);
    if _e2080 {
        phi_25192_ = 1f;
    } else {
        let _e2083 = global_10.member_4[3u];
        if _e312 {
            phi_25085_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e462.x > 0f) {
                let _e2088 = textureSampleGrad(global_24, global_7, _e460, _e458.xy, _e458.zw);
                phi_25085_ = (_e2088 * _e462.x);
            }
            let _e2091 = phi_25085_;
            phi_25189_ = _e2091;
            if (_e462.y > 0f) {
                let _e2096 = textureSampleGrad(global_24, global_7, _e456, _e454.xy, _e454.zw);
                phi_25189_ = (_e2091 + (_e2096 * _e462.y));
            }
            let _e2100 = phi_25189_;
            phi_25190_ = _e2100;
            if (_e462.z > 0f) {
                let _e2105 = textureSampleGrad(global_24, global_7, _e452, _e450.xy, _e450.zw);
                phi_25190_ = (_e2100 + (_e2105 * _e462.z));
            }
            let _e2109 = phi_25190_;
            phi_25191_ = _e2109;
        } else {
            let _e2110 = textureSample(global_24, global_7, _e308);
            phi_25191_ = _e2110;
        }
        let _e2112 = phi_25191_;
        phi_25192_ = (1f + (_e2083 * (_e2112.x - 1f)));
    }
    let _e2118 = phi_25192_;
    phi_25299_ = _e2118;
    if _e911 {
        let _e2121 = global_10.member_4[3u];
        if _e312 {
            phi_25217_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e462.x > 0f) {
                let _e2126 = textureSampleGrad(global_30, global_7, _e460, _e458.xy, _e458.zw);
                phi_25217_ = (_e2126 * _e462.x);
            }
            let _e2129 = phi_25217_;
            phi_25229_ = _e2129;
            if (_e462.y > 0f) {
                let _e2134 = textureSampleGrad(global_30, global_7, _e456, _e454.xy, _e454.zw);
                phi_25229_ = (_e2129 + (_e2134 * _e462.y));
            }
            let _e2138 = phi_25229_;
            phi_25230_ = _e2138;
            if (_e462.z > 0f) {
                let _e2143 = textureSampleGrad(global_30, global_7, _e452, _e450.xy, _e450.zw);
                phi_25230_ = (_e2138 + (_e2143 * _e462.z));
            }
            let _e2147 = phi_25230_;
            phi_25231_ = _e2147;
        } else {
            let _e2148 = textureSample(global_30, global_7, _e308);
            phi_25231_ = _e2148;
        }
        let _e2150 = phi_25231_;
        phi_25299_ = ((1f + (_e2121 * (_e2150.x - 1f))) * _e954.w);
    }
    let _e2158 = phi_25299_;
    let _e2160 = global_12[3u];
    let _e2161 = abs(_e2160);
    phi_25658_ = _e2158;
    if (_e2161 > 0f) {
        phi_25658_ = (_e2158 * min(_e2161, 1f));
    }
    let _e2166 = phi_25658_;
    if !(_e1262) {
        let _e2168 = dot(_e1277, _e1281);
        let _e2175 = global_10.member_1[3u];
        let _e2179 = global_10.member_1[2u];
        let _e2186 = global.member_29[0u];
        let _e2187 = (_e2186 > 0.5f);
        if _e2187 {
            let _e2189 = global.member_29;
            let _e2196 = ((_e2189.z * _e1277.x) - (_e2189.w * _e1277.z));
            let _e2200 = ((_e2189.w * _e1277.x) + (_e2189.z * _e1277.z));
            let _e2204 = (1.092548f * _e2196);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1277.y), (0.488603f * _e2200), (0.488603f * _e2196), (_e2204 * _e1277.y), ((1.092548f * _e1277.y) * _e2200), (0.315392f * (((3f * _e2200) * _e2200) - 1f)), (_e2204 * _e2200), (0.546274f * ((_e2196 * _e2196) - (_e1277.y * _e1277.y))));
            phi_26215_ = vec3<f32>(0f, 0f, 0f);
            phi_26214_ = 0i;
            loop {
                let _e2219 = phi_26215_;
                let _e2221 = phi_26214_;
                local_55 = _e2219;
                if (_e2221 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2225 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2221, 0i)), 0i);
                    let _e2228 = local_21[_e2221];
                    phi_26215_ = (_e2219 + (_e2225.xyz * _e2228));
                    phi_26214_ = (_e2221 + 1i);
                }
            }
            let _e2233 = local_55;
            let _e2237 = global.member_29[1u];
            phi_26216_ = (max(_e2233, vec3<f32>(0f, 0f, 0f)) * _e2237);
        } else {
            let _e2240 = global.member_9;
            let _e2243 = global.member_8;
            let _e2252 = global.member_8[3u];
            phi_26216_ = (mix(_e2240.xyz, _e2243.xyz, vec3(((_e1277.y * 0.5f) + 0.5f))) * _e2252);
        }
        let _e2255 = phi_26216_;
        let _e2261 = ((_e2072 * ((_e2255 * _e2166) + ((_e2079 * max(_e2168, 0f)) * _e2070))) + ((_e2079 * ((pow(max(dot(_e1277, _e1289), 0f), _e2175) * _e2179) * step(0f, _e2168))) * _e2070));
        let _e2264 = global.member_34[1u];
        phi_26243_ = _e2261;
        if (_e2264 > 0.5f) {
            if _e2187 {
                let _e2267 = global.member_29;
                let _e2274 = ((_e2267.z * _e1277.x) - (_e2267.w * _e1277.z));
                let _e2278 = ((_e2267.w * _e1277.x) + (_e2267.z * _e1277.z));
                let _e2282 = (1.092548f * _e2274);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1277.y), (0.488603f * _e2278), (0.488603f * _e2274), (_e2282 * _e1277.y), ((1.092548f * _e1277.y) * _e2278), (0.315392f * (((3f * _e2278) * _e2278) - 1f)), (_e2282 * _e2278), (0.546274f * ((_e2274 * _e2274) - (_e1277.y * _e1277.y))));
                phi_26226_ = vec3<f32>(0f, 0f, 0f);
                phi_26225_ = 0i;
                loop {
                    let _e2297 = phi_26226_;
                    let _e2299 = phi_26225_;
                    local_56 = _e2297;
                    if (_e2299 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2303 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2299, 0i)), 0i);
                        let _e2306 = local_20[_e2299];
                        phi_26226_ = (_e2297 + (_e2303.xyz * _e2306));
                        phi_26225_ = (_e2299 + 1i);
                    }
                }
                let _e2311 = local_56;
                let _e2315 = global.member_29[1u];
                phi_26227_ = (max(_e2311, vec3<f32>(0f, 0f, 0f)) * _e2315);
            } else {
                let _e2318 = global.member_9;
                let _e2321 = global.member_8;
                let _e2330 = global.member_8[3u];
                phi_26227_ = (mix(_e2318.xyz, _e2321.xyz, vec3(((_e1277.y * 0.5f) + 0.5f))) * _e2330);
            }
            let _e2333 = phi_26227_;
            let _e2337 = global.member_34[0u];
            phi_26233_ = _e2333;
            phi_26232_ = 0i;
            loop {
                let _e2340 = phi_26233_;
                let _e2342 = phi_26232_;
                local_57 = _e2340;
                if (_e2342 < i32(_e2264)) {
                    let _e2345 = (8i * (i32(_e2337) + _e2342));
                    let _e2349 = global_5.member[(_e2345 + 3i)];
                    let _e2350 = bitcast<vec4<f32>>(_e2349);
                    let _e2353 = global_5.member[_e2345];
                    let _e2354 = bitcast<vec4<f32>>(_e2353);
                    let _e2358 = global_5.member[(_e2345 + 1i)];
                    let _e2359 = bitcast<vec4<f32>>(_e2358);
                    let _e2363 = global_5.member[(_e2345 + 2i)];
                    let _e2364 = bitcast<vec4<f32>>(_e2363);
                    let _e2365 = _e2354.xyz;
                    let _e2369 = _e2359.xyz;
                    let _e2373 = _e2364.xyz;
                    let _e2377 = vec3<f32>((dot(_e2365, _e1285) + _e2354.w), (dot(_e2369, _e1285) + _e2359.w), (dot(_e2373, _e1285) + _e2364.w));
                    let _e2378 = _e2350.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2382 = (_e2378 - abs(_e2377));
                            let _e2387 = min(_e2382.x, min(_e2382.y, _e2382.z));
                            if (_e2387 <= 0f) {
                                phi_26532_ = 0f;
                                break;
                            }
                            if (_e2350.w <= 0f) {
                                phi_26532_ = 1f;
                                break;
                            }
                            let _e2391 = min((_e2387 / _e2350.w), 1f);
                            phi_26532_ = ((_e2391 * _e2391) * (3f - (2f * _e2391)));
                            break;
                        }
                    }
                    let _e2397 = phi_26532_;
                    if (_e2397 <= 0f) {
                        phi_26582_ = _e2340;
                        continue;
                    }
                    let _e2402 = global_5.member[(_e2345 + 4i)];
                    let _e2404 = bitcast<vec4<f32>>(_e2402).xyz;
                    let _e2408 = global_5.member[(_e2345 + 5i)];
                    let _e2409 = bitcast<vec4<f32>>(_e2408);
                    let _e2414 = global_5.member[(_e2345 + 6i)][0u];
                    let _e2415 = bitcast<i32>(_e2414);
                    let _e2416 = dot(_e2365, _e1277);
                    let _e2417 = dot(_e2369, _e1277);
                    let _e2418 = dot(_e2373, _e1277);
                    let _e2419 = vec3<f32>(_e2416, _e2417, _e2418);
                    let _e2425 = ((_e1285 + (_e1277 * _e2409.x)) + (_e1287 * _e2409.y));
                    let _e2440 = clamp(((((vec3<f32>((dot(_e2365, _e2425) + _e2354.w), (dot(_e2369, _e2425) + _e2359.w), (dot(_e2373, _e2425) + _e2364.w)) + _e2378) / max((_e2378 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2404) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2404 - vec3<f32>(1f, 1f, 1f)));
                    let _e2441 = vec3<i32>(_e2404);
                    let _e2445 = min(vec3<i32>(_e2440), max((_e2441 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2447 = (_e2440 - vec3<f32>(_e2445));
                    let _e2448 = (0.488603f * _e2417);
                    let _e2449 = (0.488603f * _e2418);
                    let _e2450 = (0.488603f * _e2416);
                    let _e2451 = (1.092548f * _e2416);
                    let _e2452 = (_e2451 * _e2417);
                    let _e2454 = ((1.092548f * _e2417) * _e2418);
                    let _e2458 = (0.315392f * (((3f * _e2418) * _e2418) - 1f));
                    let _e2459 = (_e2451 * _e2418);
                    let _e2463 = (0.546274f * ((_e2416 * _e2416) - (_e2417 * _e2417)));
                    let _e2464 = (_e2441 - vec3<i32>(1i, 1i, 1i));
                    let _e2465 = min(_e2445, _e2464);
                    let _e2476 = (_e2415 + ((_e2465.x + (_e2441.x * (_e2465.y + (_e2441.y * _e2465.z)))) * 4i));
                    let _e2477 = (vec3<f32>(1f, 1f, 1f) - _e2447);
                    let _e2484 = ((((((vec3<f32>(_e2465) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2404) * _e2378) * 2f) - _e2378) - _e2377);
                    let _e2490 = (dot((_e2484 * inverseSqrt(max(dot(_e2484, _e2484), 0.0000000001f))), _e2419) + 1f);
                    let _e2493 = (_e2477.x * _e2477.y);
                    let _e2500 = (_e2476 + 3i);
                    let _e2504 = global_5.member[_e2500][1u];
                    let _e2509 = (((_e2493 * _e2477.z) * ((0.25f * (_e2490 * _e2490)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2504).y > 0.5f)));
                    let _e2512 = global_5.member[_e2476];
                    let _e2516 = global_5.member[(_e2476 + 1i)];
                    let _e2520 = global_5.member[(_e2476 + 2i)];
                    let _e2523 = global_5.member[_e2500];
                    let _e2525 = unpack2x16float(_e2512.x);
                    let _e2527 = unpack2x16float(_e2512.y);
                    let _e2529 = unpack2x16float(_e2512.z);
                    let _e2531 = unpack2x16float(_e2512.w);
                    let _e2533 = unpack2x16float(_e2516.x);
                    let _e2535 = unpack2x16float(_e2516.y);
                    let _e2537 = unpack2x16float(_e2516.z);
                    let _e2539 = unpack2x16float(_e2516.w);
                    let _e2541 = unpack2x16float(_e2520.x);
                    let _e2543 = unpack2x16float(_e2520.y);
                    let _e2545 = unpack2x16float(_e2520.z);
                    let _e2547 = unpack2x16float(_e2520.w);
                    let _e2549 = unpack2x16float(_e2523.x);
                    let _e2605 = ((((((((((vec3<f32>(_e2525.x, _e2525.y, _e2527.x) * 0.282095f) + (vec3<f32>(_e2527.y, _e2529.x, _e2529.y) * _e2448)) + (vec3<f32>(_e2531.x, _e2531.y, _e2533.x) * _e2449)) + (vec3<f32>(_e2533.y, _e2535.x, _e2535.y) * _e2450)) + (vec3<f32>(_e2537.x, _e2537.y, _e2539.x) * _e2452)) + (vec3<f32>(_e2539.y, _e2541.x, _e2541.y) * _e2454)) + (vec3<f32>(_e2543.x, _e2543.y, _e2545.x) * _e2458)) + (vec3<f32>(_e2545.y, _e2547.x, _e2547.y) * _e2459)) + (vec3<f32>(_e2549.x, _e2549.y, unpack2x16float(_e2523.y).x) * _e2463)) * _e2509);
                    let _e2611 = min((_e2445 + vec3<i32>(1i, 0i, 0i)), _e2464);
                    let _e2620 = (_e2415 + ((_e2611.x + (_e2441.x * (_e2611.y + (_e2441.y * _e2611.z)))) * 4i));
                    let _e2627 = ((((((vec3<f32>(_e2611) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2404) * _e2378) * 2f) - _e2378) - _e2377);
                    let _e2633 = (dot((_e2627 * inverseSqrt(max(dot(_e2627, _e2627), 0.0000000001f))), _e2419) + 1f);
                    let _e2635 = (_e2447.x * _e2477.y);
                    let _e2641 = (_e2620 + 3i);
                    let _e2645 = global_5.member[_e2641][1u];
                    let _e2650 = (((_e2635 * _e2477.z) * ((0.25f * (_e2633 * _e2633)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2645).y > 0.5f)));
                    let _e2653 = global_5.member[_e2620];
                    let _e2657 = global_5.member[(_e2620 + 1i)];
                    let _e2661 = global_5.member[(_e2620 + 2i)];
                    let _e2664 = global_5.member[_e2641];
                    let _e2666 = unpack2x16float(_e2653.x);
                    let _e2668 = unpack2x16float(_e2653.y);
                    let _e2670 = unpack2x16float(_e2653.z);
                    let _e2672 = unpack2x16float(_e2653.w);
                    let _e2674 = unpack2x16float(_e2657.x);
                    let _e2676 = unpack2x16float(_e2657.y);
                    let _e2678 = unpack2x16float(_e2657.z);
                    let _e2680 = unpack2x16float(_e2657.w);
                    let _e2682 = unpack2x16float(_e2661.x);
                    let _e2684 = unpack2x16float(_e2661.y);
                    let _e2686 = unpack2x16float(_e2661.z);
                    let _e2688 = unpack2x16float(_e2661.w);
                    let _e2690 = unpack2x16float(_e2664.x);
                    let _e2746 = ((((((((((vec3<f32>(_e2666.x, _e2666.y, _e2668.x) * 0.282095f) + (vec3<f32>(_e2668.y, _e2670.x, _e2670.y) * _e2448)) + (vec3<f32>(_e2672.x, _e2672.y, _e2674.x) * _e2449)) + (vec3<f32>(_e2674.y, _e2676.x, _e2676.y) * _e2450)) + (vec3<f32>(_e2678.x, _e2678.y, _e2680.x) * _e2452)) + (vec3<f32>(_e2680.y, _e2682.x, _e2682.y) * _e2454)) + (vec3<f32>(_e2684.x, _e2684.y, _e2686.x) * _e2458)) + (vec3<f32>(_e2686.y, _e2688.x, _e2688.y) * _e2459)) + (vec3<f32>(_e2690.x, _e2690.y, unpack2x16float(_e2664.y).x) * _e2463)) * _e2650);
                    let _e2753 = min((_e2445 + vec3<i32>(0i, 1i, 0i)), _e2464);
                    let _e2762 = (_e2415 + ((_e2753.x + (_e2441.x * (_e2753.y + (_e2441.y * _e2753.z)))) * 4i));
                    let _e2769 = ((((((vec3<f32>(_e2753) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2404) * _e2378) * 2f) - _e2378) - _e2377);
                    let _e2775 = (dot((_e2769 * inverseSqrt(max(dot(_e2769, _e2769), 0.0000000001f))), _e2419) + 1f);
                    let _e2777 = (_e2477.x * _e2447.y);
                    let _e2783 = (_e2762 + 3i);
                    let _e2787 = global_5.member[_e2783][1u];
                    let _e2792 = (((_e2777 * _e2477.z) * ((0.25f * (_e2775 * _e2775)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2787).y > 0.5f)));
                    let _e2795 = global_5.member[_e2762];
                    let _e2799 = global_5.member[(_e2762 + 1i)];
                    let _e2803 = global_5.member[(_e2762 + 2i)];
                    let _e2806 = global_5.member[_e2783];
                    let _e2808 = unpack2x16float(_e2795.x);
                    let _e2810 = unpack2x16float(_e2795.y);
                    let _e2812 = unpack2x16float(_e2795.z);
                    let _e2814 = unpack2x16float(_e2795.w);
                    let _e2816 = unpack2x16float(_e2799.x);
                    let _e2818 = unpack2x16float(_e2799.y);
                    let _e2820 = unpack2x16float(_e2799.z);
                    let _e2822 = unpack2x16float(_e2799.w);
                    let _e2824 = unpack2x16float(_e2803.x);
                    let _e2826 = unpack2x16float(_e2803.y);
                    let _e2828 = unpack2x16float(_e2803.z);
                    let _e2830 = unpack2x16float(_e2803.w);
                    let _e2832 = unpack2x16float(_e2806.x);
                    let _e2888 = ((((((((((vec3<f32>(_e2808.x, _e2808.y, _e2810.x) * 0.282095f) + (vec3<f32>(_e2810.y, _e2812.x, _e2812.y) * _e2448)) + (vec3<f32>(_e2814.x, _e2814.y, _e2816.x) * _e2449)) + (vec3<f32>(_e2816.y, _e2818.x, _e2818.y) * _e2450)) + (vec3<f32>(_e2820.x, _e2820.y, _e2822.x) * _e2452)) + (vec3<f32>(_e2822.y, _e2824.x, _e2824.y) * _e2454)) + (vec3<f32>(_e2826.x, _e2826.y, _e2828.x) * _e2458)) + (vec3<f32>(_e2828.y, _e2830.x, _e2830.y) * _e2459)) + (vec3<f32>(_e2832.x, _e2832.y, unpack2x16float(_e2806.y).x) * _e2463)) * _e2792);
                    let _e2895 = min((_e2445 + vec3<i32>(1i, 1i, 0i)), _e2464);
                    let _e2904 = (_e2415 + ((_e2895.x + (_e2441.x * (_e2895.y + (_e2441.y * _e2895.z)))) * 4i));
                    let _e2911 = ((((((vec3<f32>(_e2895) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2404) * _e2378) * 2f) - _e2378) - _e2377);
                    let _e2917 = (dot((_e2911 * inverseSqrt(max(dot(_e2911, _e2911), 0.0000000001f))), _e2419) + 1f);
                    let _e2918 = (_e2447.x * _e2447.y);
                    let _e2924 = (_e2904 + 3i);
                    let _e2928 = global_5.member[_e2924][1u];
                    let _e2933 = (((_e2918 * _e2477.z) * ((0.25f * (_e2917 * _e2917)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2928).y > 0.5f)));
                    let _e2936 = global_5.member[_e2904];
                    let _e2940 = global_5.member[(_e2904 + 1i)];
                    let _e2944 = global_5.member[(_e2904 + 2i)];
                    let _e2947 = global_5.member[_e2924];
                    let _e2949 = unpack2x16float(_e2936.x);
                    let _e2951 = unpack2x16float(_e2936.y);
                    let _e2953 = unpack2x16float(_e2936.z);
                    let _e2955 = unpack2x16float(_e2936.w);
                    let _e2957 = unpack2x16float(_e2940.x);
                    let _e2959 = unpack2x16float(_e2940.y);
                    let _e2961 = unpack2x16float(_e2940.z);
                    let _e2963 = unpack2x16float(_e2940.w);
                    let _e2965 = unpack2x16float(_e2944.x);
                    let _e2967 = unpack2x16float(_e2944.y);
                    let _e2969 = unpack2x16float(_e2944.z);
                    let _e2971 = unpack2x16float(_e2944.w);
                    let _e2973 = unpack2x16float(_e2947.x);
                    let _e3029 = ((((((((((vec3<f32>(_e2949.x, _e2949.y, _e2951.x) * 0.282095f) + (vec3<f32>(_e2951.y, _e2953.x, _e2953.y) * _e2448)) + (vec3<f32>(_e2955.x, _e2955.y, _e2957.x) * _e2449)) + (vec3<f32>(_e2957.y, _e2959.x, _e2959.y) * _e2450)) + (vec3<f32>(_e2961.x, _e2961.y, _e2963.x) * _e2452)) + (vec3<f32>(_e2963.y, _e2965.x, _e2965.y) * _e2454)) + (vec3<f32>(_e2967.x, _e2967.y, _e2969.x) * _e2458)) + (vec3<f32>(_e2969.y, _e2971.x, _e2971.y) * _e2459)) + (vec3<f32>(_e2973.x, _e2973.y, unpack2x16float(_e2947.y).x) * _e2463)) * _e2933);
                    let _e3036 = min((_e2445 + vec3<i32>(0i, 0i, 1i)), _e2464);
                    let _e3045 = (_e2415 + ((_e3036.x + (_e2441.x * (_e3036.y + (_e2441.y * _e3036.z)))) * 4i));
                    let _e3052 = ((((((vec3<f32>(_e3036) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2404) * _e2378) * 2f) - _e2378) - _e2377);
                    let _e3058 = (dot((_e3052 * inverseSqrt(max(dot(_e3052, _e3052), 0.0000000001f))), _e2419) + 1f);
                    let _e3065 = (_e3045 + 3i);
                    let _e3069 = global_5.member[_e3065][1u];
                    let _e3074 = (((_e2493 * _e2447.z) * ((0.25f * (_e3058 * _e3058)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3069).y > 0.5f)));
                    let _e3077 = global_5.member[_e3045];
                    let _e3081 = global_5.member[(_e3045 + 1i)];
                    let _e3085 = global_5.member[(_e3045 + 2i)];
                    let _e3088 = global_5.member[_e3065];
                    let _e3090 = unpack2x16float(_e3077.x);
                    let _e3092 = unpack2x16float(_e3077.y);
                    let _e3094 = unpack2x16float(_e3077.z);
                    let _e3096 = unpack2x16float(_e3077.w);
                    let _e3098 = unpack2x16float(_e3081.x);
                    let _e3100 = unpack2x16float(_e3081.y);
                    let _e3102 = unpack2x16float(_e3081.z);
                    let _e3104 = unpack2x16float(_e3081.w);
                    let _e3106 = unpack2x16float(_e3085.x);
                    let _e3108 = unpack2x16float(_e3085.y);
                    let _e3110 = unpack2x16float(_e3085.z);
                    let _e3112 = unpack2x16float(_e3085.w);
                    let _e3114 = unpack2x16float(_e3088.x);
                    let _e3170 = ((((((((((vec3<f32>(_e3090.x, _e3090.y, _e3092.x) * 0.282095f) + (vec3<f32>(_e3092.y, _e3094.x, _e3094.y) * _e2448)) + (vec3<f32>(_e3096.x, _e3096.y, _e3098.x) * _e2449)) + (vec3<f32>(_e3098.y, _e3100.x, _e3100.y) * _e2450)) + (vec3<f32>(_e3102.x, _e3102.y, _e3104.x) * _e2452)) + (vec3<f32>(_e3104.y, _e3106.x, _e3106.y) * _e2454)) + (vec3<f32>(_e3108.x, _e3108.y, _e3110.x) * _e2458)) + (vec3<f32>(_e3110.y, _e3112.x, _e3112.y) * _e2459)) + (vec3<f32>(_e3114.x, _e3114.y, unpack2x16float(_e3088.y).x) * _e2463)) * _e3074);
                    let _e3177 = min((_e2445 + vec3<i32>(1i, 0i, 1i)), _e2464);
                    let _e3186 = (_e2415 + ((_e3177.x + (_e2441.x * (_e3177.y + (_e2441.y * _e3177.z)))) * 4i));
                    let _e3193 = ((((((vec3<f32>(_e3177) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2404) * _e2378) * 2f) - _e2378) - _e2377);
                    let _e3199 = (dot((_e3193 * inverseSqrt(max(dot(_e3193, _e3193), 0.0000000001f))), _e2419) + 1f);
                    let _e3205 = (_e3186 + 3i);
                    let _e3209 = global_5.member[_e3205][1u];
                    let _e3214 = (((_e2635 * _e2447.z) * ((0.25f * (_e3199 * _e3199)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3209).y > 0.5f)));
                    let _e3217 = global_5.member[_e3186];
                    let _e3221 = global_5.member[(_e3186 + 1i)];
                    let _e3225 = global_5.member[(_e3186 + 2i)];
                    let _e3228 = global_5.member[_e3205];
                    let _e3230 = unpack2x16float(_e3217.x);
                    let _e3232 = unpack2x16float(_e3217.y);
                    let _e3234 = unpack2x16float(_e3217.z);
                    let _e3236 = unpack2x16float(_e3217.w);
                    let _e3238 = unpack2x16float(_e3221.x);
                    let _e3240 = unpack2x16float(_e3221.y);
                    let _e3242 = unpack2x16float(_e3221.z);
                    let _e3244 = unpack2x16float(_e3221.w);
                    let _e3246 = unpack2x16float(_e3225.x);
                    let _e3248 = unpack2x16float(_e3225.y);
                    let _e3250 = unpack2x16float(_e3225.z);
                    let _e3252 = unpack2x16float(_e3225.w);
                    let _e3254 = unpack2x16float(_e3228.x);
                    let _e3310 = ((((((((((vec3<f32>(_e3230.x, _e3230.y, _e3232.x) * 0.282095f) + (vec3<f32>(_e3232.y, _e3234.x, _e3234.y) * _e2448)) + (vec3<f32>(_e3236.x, _e3236.y, _e3238.x) * _e2449)) + (vec3<f32>(_e3238.y, _e3240.x, _e3240.y) * _e2450)) + (vec3<f32>(_e3242.x, _e3242.y, _e3244.x) * _e2452)) + (vec3<f32>(_e3244.y, _e3246.x, _e3246.y) * _e2454)) + (vec3<f32>(_e3248.x, _e3248.y, _e3250.x) * _e2458)) + (vec3<f32>(_e3250.y, _e3252.x, _e3252.y) * _e2459)) + (vec3<f32>(_e3254.x, _e3254.y, unpack2x16float(_e3228.y).x) * _e2463)) * _e3214);
                    let _e3317 = min((_e2445 + vec3<i32>(0i, 1i, 1i)), _e2464);
                    let _e3326 = (_e2415 + ((_e3317.x + (_e2441.x * (_e3317.y + (_e2441.y * _e3317.z)))) * 4i));
                    let _e3333 = ((((((vec3<f32>(_e3317) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2404) * _e2378) * 2f) - _e2378) - _e2377);
                    let _e3339 = (dot((_e3333 * inverseSqrt(max(dot(_e3333, _e3333), 0.0000000001f))), _e2419) + 1f);
                    let _e3345 = (_e3326 + 3i);
                    let _e3349 = global_5.member[_e3345][1u];
                    let _e3354 = (((_e2777 * _e2447.z) * ((0.25f * (_e3339 * _e3339)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3349).y > 0.5f)));
                    let _e3357 = global_5.member[_e3326];
                    let _e3361 = global_5.member[(_e3326 + 1i)];
                    let _e3365 = global_5.member[(_e3326 + 2i)];
                    let _e3368 = global_5.member[_e3345];
                    let _e3370 = unpack2x16float(_e3357.x);
                    let _e3372 = unpack2x16float(_e3357.y);
                    let _e3374 = unpack2x16float(_e3357.z);
                    let _e3376 = unpack2x16float(_e3357.w);
                    let _e3378 = unpack2x16float(_e3361.x);
                    let _e3380 = unpack2x16float(_e3361.y);
                    let _e3382 = unpack2x16float(_e3361.z);
                    let _e3384 = unpack2x16float(_e3361.w);
                    let _e3386 = unpack2x16float(_e3365.x);
                    let _e3388 = unpack2x16float(_e3365.y);
                    let _e3390 = unpack2x16float(_e3365.z);
                    let _e3392 = unpack2x16float(_e3365.w);
                    let _e3394 = unpack2x16float(_e3368.x);
                    let _e3450 = ((((((((((vec3<f32>(_e3370.x, _e3370.y, _e3372.x) * 0.282095f) + (vec3<f32>(_e3372.y, _e3374.x, _e3374.y) * _e2448)) + (vec3<f32>(_e3376.x, _e3376.y, _e3378.x) * _e2449)) + (vec3<f32>(_e3378.y, _e3380.x, _e3380.y) * _e2450)) + (vec3<f32>(_e3382.x, _e3382.y, _e3384.x) * _e2452)) + (vec3<f32>(_e3384.y, _e3386.x, _e3386.y) * _e2454)) + (vec3<f32>(_e3388.x, _e3388.y, _e3390.x) * _e2458)) + (vec3<f32>(_e3390.y, _e3392.x, _e3392.y) * _e2459)) + (vec3<f32>(_e3394.x, _e3394.y, unpack2x16float(_e3368.y).x) * _e2463)) * _e3354);
                    let _e3457 = min((_e2445 + vec3<i32>(1i, 1i, 1i)), _e2464);
                    let _e3466 = (_e2415 + ((_e3457.x + (_e2441.x * (_e3457.y + (_e2441.y * _e3457.z)))) * 4i));
                    let _e3473 = ((((((vec3<f32>(_e3457) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2404) * _e2378) * 2f) - _e2378) - _e2377);
                    let _e3479 = (dot((_e3473 * inverseSqrt(max(dot(_e3473, _e3473), 0.0000000001f))), _e2419) + 1f);
                    let _e3485 = (_e3466 + 3i);
                    let _e3489 = global_5.member[_e3485][1u];
                    let _e3494 = (((_e2918 * _e2447.z) * ((0.25f * (_e3479 * _e3479)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3489).y > 0.5f)));
                    let _e3497 = global_5.member[_e3466];
                    let _e3501 = global_5.member[(_e3466 + 1i)];
                    let _e3505 = global_5.member[(_e3466 + 2i)];
                    let _e3508 = global_5.member[_e3485];
                    let _e3510 = unpack2x16float(_e3497.x);
                    let _e3512 = unpack2x16float(_e3497.y);
                    let _e3514 = unpack2x16float(_e3497.z);
                    let _e3516 = unpack2x16float(_e3497.w);
                    let _e3518 = unpack2x16float(_e3501.x);
                    let _e3520 = unpack2x16float(_e3501.y);
                    let _e3522 = unpack2x16float(_e3501.z);
                    let _e3524 = unpack2x16float(_e3501.w);
                    let _e3526 = unpack2x16float(_e3505.x);
                    let _e3528 = unpack2x16float(_e3505.y);
                    let _e3530 = unpack2x16float(_e3505.z);
                    let _e3532 = unpack2x16float(_e3505.w);
                    let _e3534 = unpack2x16float(_e3508.x);
                    let _e3590 = ((((((((((vec3<f32>(_e3510.x, _e3510.y, _e3512.x) * 0.282095f) + (vec3<f32>(_e3512.y, _e3514.x, _e3514.y) * _e2448)) + (vec3<f32>(_e3516.x, _e3516.y, _e3518.x) * _e2449)) + (vec3<f32>(_e3518.y, _e3520.x, _e3520.y) * _e2450)) + (vec3<f32>(_e3522.x, _e3522.y, _e3524.x) * _e2452)) + (vec3<f32>(_e3524.y, _e3526.x, _e3526.y) * _e2454)) + (vec3<f32>(_e3528.x, _e3528.y, _e3530.x) * _e2458)) + (vec3<f32>(_e3530.y, _e3532.x, _e3532.y) * _e2459)) + (vec3<f32>(_e3534.x, _e3534.y, unpack2x16float(_e3508.y).x) * _e2463)) * _e3494);
                    let _e3595 = (((((((vec4<f32>(_e2605.x, _e2605.y, _e2605.z, _e2509) + vec4<f32>(_e2746.x, _e2746.y, _e2746.z, _e2650)) + vec4<f32>(_e2888.x, _e2888.y, _e2888.z, _e2792)) + vec4<f32>(_e3029.x, _e3029.y, _e3029.z, _e2933)) + vec4<f32>(_e3170.x, _e3170.y, _e3170.z, _e3074)) + vec4<f32>(_e3310.x, _e3310.y, _e3310.z, _e3214)) + vec4<f32>(_e3450.x, _e3450.y, _e3450.z, _e3354)) + vec4<f32>(_e3590.x, _e3590.y, _e3590.z, _e3494));
                    phi_26583_ = _e2340;
                    if (_e3595.w > 0.00001f) {
                        phi_26583_ = mix(_e2340, ((max(_e3595.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3595.w)) * _e2409.z), vec3(_e2397));
                    }
                    let _e3607 = phi_26583_;
                    phi_26582_ = _e3607;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3609 = phi_26582_;
                    phi_26233_ = _e3609;
                    phi_26232_ = (_e2342 + 1i);
                }
            }
            let _e3612 = local_57;
            phi_26243_ = (_e2261 + ((_e2072 * (_e3612 - _e2333)) * _e2166));
        }
        let _e3618 = phi_26243_;
        let _e3621 = global.member_13[3u];
        phi_26242_ = _e3618;
        if (_e3621 > 0.5f) {
            let _e3624 = global.member_11;
            let _e3629 = global.member_11[3u];
            let _e3631 = global_3;
            let _e3632 = _e3631.xy;
            let _e3634 = global.member_12;
            let _e3639 = global.member_13;
            let _e3642 = clamp(floor((_e3632 * _e3634.xy)), vec2<f32>(0f, 0f), (_e3639.xy - vec2<f32>(1f, 1f)));
            let _e3647 = global.member_12[2u];
            let _e3651 = global.member_12[3u];
            let _e3656 = global.member_13[2u];
            let _e3661 = global.member_13[1u];
            let _e3667 = global.member_13[0u];
            let _e3671 = u32(((((clamp(floor(((log2(max((dot(_e3624.xyz, _e1285) + _e3629), 0.000001f)) * _e3647) + _e3651)), 0f, (_e3656 - 1f)) * _e3661) + _e3642.y) * _e3667) + _e3642.x));
            let _e3678 = global_22.member[(_e3671 >> bitcast<u32>(2i))][(_e3671 & 3u)];
            let _e3679 = (_e3678 & 65535u);
            phi_26244_ = _e3618;
            phi_26240_ = _e3679;
            loop {
                let _e3683 = phi_26244_;
                let _e3685 = phi_26240_;
                local_88 = _e3683;
                if (_e3685 < (_e3679 + (_e3678 >> bitcast<u32>(16i)))) {
                    let _e3688 = (_e3685 / 3u);
                    let _e3695 = global_23.member[(_e3688 >> bitcast<u32>(2i))][(_e3688 & 3u)];
                    let _e3701 = ((_e3695 >> bitcast<u32>(((_e3685 - (_e3688 * 3u)) * 10u))) & 1023u);
                    let _e3704 = global_18.member[_e3701];
                    let _e3706 = (_e3704.xyz - _e1285);
                    let _e3707 = dot(_e3706, _e3706);
                    let _e3709 = (_e3707 * _e3704.w);
                    let _e3712 = clamp((1f - (_e3709 * _e3709)), 0f, 1f);
                    let _e3715 = (_e3706 * inverseSqrt(max(_e3707, 0.00000001f)));
                    let _e3718 = global_20.member[_e3701];
                    let _e3721 = global_21.member[_e3701];
                    let _e3729 = clamp(((dot(-(_e3715), _e3721.xyz) * _e3718.w) + _e3721.w), 0f, 1f);
                    let _e3736 = (_e3718.xyz * ((((_e3712 * _e3712) * _e3729) * _e3729) / max(_e3707, 0.0001f)));
                    phi_26489_ = _e3736;
                    if _e1295 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3740 = global.member_21[2u];
                                let _e3741 = u32(_e3740);
                                if (_e3701 < _e3741) {
                                    let _e3745 = global.member_26[_e3701];
                                    let _e3748 = global.member_15[_e3701];
                                    let _e3757 = (_e3745.z * max((_e3748 * vec4<f32>(_e1285.x, _e1285.y, _e1285.z, 1f)).w, 0f));
                                    let _e3760 = global.member_25[0u];
                                    let _e3766 = global.member_25[1u];
                                    let _e3769 = ((_e1285 + (_e1292 * (_e3757 * _e3760))) + (_e3715 * (_e3757 * _e3766)));
                                    let _e3774 = (_e3748 * vec4<f32>(_e3769.x, _e3769.y, _e3769.z, 1f));
                                    if (_e3774.w <= 0f) {
                                        phi_26426_ = 1f;
                                        break;
                                    }
                                    let _e3779 = (_e3774.xyz / vec3(_e3774.w));
                                    let _e3781 = (_e3779.x < 0f);
                                    phi_12137_ = _e3781;
                                    if !(_e3781) {
                                        phi_12137_ = (_e3779.x > 1f);
                                    }
                                    let _e3785 = phi_12137_;
                                    phi_12144_ = _e3785;
                                    if !(_e3785) {
                                        phi_12144_ = (_e3779.y < 0f);
                                    }
                                    let _e3790 = phi_12144_;
                                    phi_12151_ = _e3790;
                                    if !(_e3790) {
                                        phi_12151_ = (_e3779.y > 1f);
                                    }
                                    let _e3795 = phi_12151_;
                                    phi_12158_ = _e3795;
                                    if !(_e3795) {
                                        phi_12158_ = (_e3779.z > 1f);
                                    }
                                    let _e3800 = phi_12158_;
                                    if _e3800 {
                                        phi_26426_ = 1f;
                                        break;
                                    }
                                    let _e3803 = _e3745.xy;
                                    let _e3805 = global.member_23;
                                    let _e3806 = _e3805.zw;
                                    let _e3809 = global.member_25[3u];
                                    let _e3811 = (_e3803 + (_e3779.xy * _e3806));
                                    let _e3813 = global.member_22;
                                    let _e3814 = _e3813.xy;
                                    let _e3815 = (_e3814 * 0.5f);
                                    let _e3816 = (_e3803 + _e3815);
                                    let _e3818 = ((_e3803 + _e3806) - _e3815);
                                    let _e3823 = vec4<f32>(_e3816.x, _e3816.y, _e3818.x, _e3818.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3827 = global.member_25[2u];
                                            let _e3828 = i32(_e3827);
                                            if (_e3828 > 0i) {
                                                let _e3833 = global.member_10[3u];
                                                let _e3841 = (fract((52.982918f * fract(dot((_e3632 + vec2((5.588238f * _e3833))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26425_ = vec2<f32>(cos(_e3841), sin(_e3841));
                                                phi_26423_ = 0f;
                                                phi_26422_ = 0f;
                                                phi_26421_ = 0i;
                                                loop {
                                                    let _e3848 = phi_26425_;
                                                    let _e3850 = phi_26423_;
                                                    let _e3852 = phi_26422_;
                                                    let _e3854 = phi_26421_;
                                                    local_58 = _e3852;
                                                    local_59 = _e3850;
                                                    if (_e3854 < _e3828) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3858 = ((f32(_e3854) + 0.5f) * (1f / f32(_e3828)));
                                                        let _e3862 = (1f - (0.5f * _e3858));
                                                        let _e3867 = clamp((_e3811 + ((_e3848 * sqrt(_e3858)) * (_e3814 * _e3809))), _e3823.xy, _e3823.zw);
                                                        let _e3872 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3867.x, _e3867.y, _e3779.z).xy, _e3779.z);
                                                        phi_26425_ = vec2<f32>(((_e3848.x * -0.7373688f) - (_e3848.y * 0.6754903f)), ((_e3848.x * 0.6754903f) + (_e3848.y * -0.7373688f)));
                                                        phi_26423_ = (_e3850 + _e3862);
                                                        phi_26422_ = (_e3852 + (_e3862 * _e3872));
                                                        phi_26421_ = (_e3854 + 1i);
                                                    }
                                                }
                                                let _e3887 = local_58;
                                                let _e3889 = local_59;
                                                phi_26424_ = (_e3887 / _e3889);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3894 = global.member_22[2u];
                                                    let _e3895 = i32(_e3894);
                                                    if (_e3895 <= 0i) {
                                                        let _e3899 = clamp(_e3811, _e3823.xy, _e3823.zw);
                                                        let _e3904 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3899.x, _e3899.y, _e3779.z).xy, _e3779.z);
                                                        phi_26420_ = _e3904;
                                                        break;
                                                    }
                                                    let _e3906 = ((_e3811 / _e3814) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3907 = floor(_e3906);
                                                    let _e3908 = (_e3906 - _e3907);
                                                    let _e3910 = (_e3895 == 1i);
                                                    if _e3910 {
                                                        let _e3911 = (_e3908 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e3911);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e3911);
                                                        let _e3917 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e3908) / _e3917) - vec2<f32>(1f, 1f));
                                                        let _e3921 = local_16[1i];
                                                        local_17[1i] = ((_e3908 / _e3921) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3925 = (_e3908 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e3925);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e3925);
                                                        let _e3933 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3908 * 2f)) / _e3933) - vec2<f32>(2f, 2f));
                                                        let _e3938 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e3908) / _e3938);
                                                        let _e3941 = local_16[2i];
                                                        local_17[2i] = ((_e3908 / _e3941) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3946 = select(3i, 2i, _e3910);
                                                    phi_26413_ = 0f;
                                                    phi_26410_ = 0i;
                                                    loop {
                                                        let _e3948 = phi_26413_;
                                                        let _e3950 = phi_26410_;
                                                        local_60 = _e3948;
                                                        if (_e3950 < _e3946) {
                                                            phi_26419_ = _e3948;
                                                            phi_26416_ = 0i;
                                                            loop {
                                                                let _e3953 = phi_26419_;
                                                                let _e3955 = phi_26416_;
                                                                local_86 = _e3953;
                                                                if (_e3955 < _e3946) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3959 = local_17[_e3955][0u];
                                                                    let _e3962 = local_17[_e3950][1u];
                                                                    let _e3968 = clamp((_e3814 * ((_e3907 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3959, _e3962))), _e3823.xy, _e3823.zw);
                                                                    let _e3971 = local_16[_e3955][0u];
                                                                    let _e3974 = local_16[_e3950][1u];
                                                                    let _e3980 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3968.x, _e3968.y, _e3779.z).xy, _e3779.z);
                                                                    phi_26419_ = (_e3953 + ((_e3971 * _e3974) * _e3980));
                                                                    phi_26416_ = (_e3955 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9146 = local_86;
                                                            phi_26413_ = _e9146;
                                                            phi_26410_ = (_e3950 + 1i);
                                                        }
                                                    }
                                                    let _e3986 = local_60;
                                                    phi_26420_ = (_e3986 * select(0.0069444445f, 0.0625f, _e3910));
                                                    break;
                                                }
                                            }
                                            let _e3989 = phi_26420_;
                                            phi_26424_ = _e3989;
                                            break;
                                        }
                                    }
                                    let _e3991 = phi_26424_;
                                    phi_26426_ = _e3991;
                                    break;
                                }
                                let _e3992 = (_e3701 - _e3741);
                                let _e3995 = global.member_21[3u];
                                if (_e3992 >= u32(_e3995)) {
                                    phi_26426_ = 1f;
                                    break;
                                }
                                let _e4000 = global.member_27[_e3992];
                                let _e4003 = global.member_28[_e3992];
                                let _e4005 = _e4000.xyz;
                                let _e4008 = (_e4000.w * length((_e1285 - _e4005)));
                                let _e4011 = global.member_25[0u];
                                let _e4017 = global.member_25[1u];
                                let _e4021 = (((_e1285 + (_e1292 * (_e4008 * _e4011))) + (_e3715 * (_e4008 * _e4017))) - _e4005);
                                let _e4022 = abs(_e4021);
                                let _e4025 = (_e4022.x >= _e4022.y);
                                phi_12230_ = _e4025;
                                if _e4025 {
                                    phi_12230_ = (_e4022.x >= _e4022.z);
                                }
                                let _e4029 = phi_12230_;
                                if _e4029 {
                                    phi_26392_ = select(1i, 0i, (_e4021.x > 0f));
                                    phi_26390_ = _e4022.x;
                                } else {
                                    let _e4034 = (_e4022.y >= _e4022.z);
                                    if _e4034 {
                                        phi_26393_ = select(3i, 2i, (_e4021.y > 0f));
                                    } else {
                                        phi_26393_ = select(5i, 4i, (_e4021.z > 0f));
                                    }
                                    let _e4042 = phi_26393_;
                                    phi_26392_ = _e4042;
                                    phi_26390_ = select(_e4022.z, _e4022.y, _e4034);
                                }
                                let _e4045 = phi_26392_;
                                let _e4047 = phi_26390_;
                                if (_e4047 <= 0f) {
                                    phi_26426_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4050 = local_18[_e4045];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4053 = local_19[_e4045];
                                let _e4058 = global.member_24[2u];
                                let _e4061 = (vec2<f32>(dot(_e4021, _e4050), dot(_e4021, _e4053)) / vec2((_e4047 * _e4058)));
                                let _e4065 = (_e4003.z + (_e4003.w / _e4047));
                                if (_e4065 > 1f) {
                                    phi_26426_ = 1f;
                                    break;
                                }
                                let _e4080 = global.member_24;
                                let _e4081 = _e4080.xy;
                                let _e4083 = (_e4003.xy + (vec2<f32>(f32((_e4045 - (i32(floor((f32(_e4045) / f32(3i)))) * 3i))), f32((_e4045 / 3i))) * _e4081));
                                let _e4093 = global.member_25[3u];
                                let _e4095 = (_e4083 + (vec2<f32>((0.5f + (0.5f * _e4061.x)), (0.5f - (0.5f * _e4061.y))) * _e4081));
                                let _e4097 = global.member_22;
                                let _e4098 = _e4097.xy;
                                let _e4099 = (_e4098 * 0.5f);
                                let _e4100 = (_e4083 + _e4099);
                                let _e4102 = ((_e4083 + _e4081) - _e4099);
                                let _e4107 = vec4<f32>(_e4100.x, _e4100.y, _e4102.x, _e4102.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4111 = global.member_25[2u];
                                        let _e4112 = i32(_e4111);
                                        if (_e4112 > 0i) {
                                            let _e4117 = global.member_10[3u];
                                            let _e4125 = (fract((52.982918f * fract(dot((_e3632 + vec2((5.588238f * _e4117))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26409_ = vec2<f32>(cos(_e4125), sin(_e4125));
                                            phi_26407_ = 0f;
                                            phi_26406_ = 0f;
                                            phi_26405_ = 0i;
                                            loop {
                                                let _e4132 = phi_26409_;
                                                let _e4134 = phi_26407_;
                                                let _e4136 = phi_26406_;
                                                let _e4138 = phi_26405_;
                                                local_61 = _e4136;
                                                local_62 = _e4134;
                                                if (_e4138 < _e4112) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4142 = ((f32(_e4138) + 0.5f) * (1f / f32(_e4112)));
                                                    let _e4146 = (1f - (0.5f * _e4142));
                                                    let _e4151 = clamp((_e4095 + ((_e4132 * sqrt(_e4142)) * (_e4098 * _e4093))), _e4107.xy, _e4107.zw);
                                                    let _e4156 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4151.x, _e4151.y, _e4065).xy, _e4065);
                                                    phi_26409_ = vec2<f32>(((_e4132.x * -0.7373688f) - (_e4132.y * 0.6754903f)), ((_e4132.x * 0.6754903f) + (_e4132.y * -0.7373688f)));
                                                    phi_26407_ = (_e4134 + _e4146);
                                                    phi_26406_ = (_e4136 + (_e4146 * _e4156));
                                                    phi_26405_ = (_e4138 + 1i);
                                                }
                                            }
                                            let _e4171 = local_61;
                                            let _e4173 = local_62;
                                            phi_26408_ = (_e4171 / _e4173);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4178 = global.member_22[2u];
                                                let _e4179 = i32(_e4178);
                                                if (_e4179 <= 0i) {
                                                    let _e4183 = clamp(_e4095, _e4107.xy, _e4107.zw);
                                                    let _e4188 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4183.x, _e4183.y, _e4065).xy, _e4065);
                                                    phi_26404_ = _e4188;
                                                    break;
                                                }
                                                let _e4190 = ((_e4095 / _e4098) + vec2<f32>(0.5f, 0.5f));
                                                let _e4191 = floor(_e4190);
                                                let _e4192 = (_e4190 - _e4191);
                                                let _e4194 = (_e4179 == 1i);
                                                if _e4194 {
                                                    let _e4195 = (_e4192 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4195);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4195);
                                                    let _e4201 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4192) / _e4201) - vec2<f32>(1f, 1f));
                                                    let _e4205 = local_14[1i];
                                                    local_15[1i] = ((_e4192 / _e4205) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4209 = (_e4192 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4209);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4209);
                                                    let _e4217 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4192 * 2f)) / _e4217) - vec2<f32>(2f, 2f));
                                                    let _e4222 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4192) / _e4222);
                                                    let _e4225 = local_14[2i];
                                                    local_15[2i] = ((_e4192 / _e4225) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4230 = select(3i, 2i, _e4194);
                                                phi_26397_ = 0f;
                                                phi_26394_ = 0i;
                                                loop {
                                                    let _e4232 = phi_26397_;
                                                    let _e4234 = phi_26394_;
                                                    local_63 = _e4232;
                                                    if (_e4234 < _e4230) {
                                                        phi_26403_ = _e4232;
                                                        phi_26400_ = 0i;
                                                        loop {
                                                            let _e4237 = phi_26403_;
                                                            let _e4239 = phi_26400_;
                                                            local_87 = _e4237;
                                                            if (_e4239 < _e4230) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4243 = local_15[_e4239][0u];
                                                                let _e4246 = local_15[_e4234][1u];
                                                                let _e4252 = clamp((_e4098 * ((_e4191 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4243, _e4246))), _e4107.xy, _e4107.zw);
                                                                let _e4255 = local_14[_e4239][0u];
                                                                let _e4258 = local_14[_e4234][1u];
                                                                let _e4264 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4252.x, _e4252.y, _e4065).xy, _e4065);
                                                                phi_26403_ = (_e4237 + ((_e4255 * _e4258) * _e4264));
                                                                phi_26400_ = (_e4239 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9165 = local_87;
                                                        phi_26397_ = _e9165;
                                                        phi_26394_ = (_e4234 + 1i);
                                                    }
                                                }
                                                let _e4270 = local_63;
                                                phi_26404_ = (_e4270 * select(0.0069444445f, 0.0625f, _e4194));
                                                break;
                                            }
                                        }
                                        let _e4273 = phi_26404_;
                                        phi_26408_ = _e4273;
                                        break;
                                    }
                                }
                                let _e4275 = phi_26408_;
                                phi_26426_ = _e4275;
                                break;
                            }
                        }
                        let _e4277 = phi_26426_;
                        phi_26489_ = (_e3736 * _e4277);
                    }
                    let _e4280 = phi_26489_;
                    let _e4281 = dot(_e1277, _e3715);
                    local_85 = (_e3683 + (((_e2072 * max(_e4281, 0f)) * _e4280) + (_e4280 * ((pow(max(dot(_e1277, normalize((_e3715 + _e1287))), 0f), _e2175) * _e2179) * step(0f, _e4281)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9132 = local_85;
                    phi_26244_ = _e9132;
                    phi_26240_ = (_e3685 + bitcast<u32>(1i));
                }
            }
            let _e9176 = local_88;
            phi_26242_ = _e9176;
        }
        let _e4299 = phi_26242_;
        phi_26241_ = _e4299;
    } else {
        if _e312 {
            phi_25329_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e462.x > 0f) {
                let _e4304 = textureSampleGrad(global_30, global_7, _e460, _e458.xy, _e458.zw);
                phi_25329_ = (_e4304 * _e462.x);
            }
            let _e4307 = phi_25329_;
            phi_25343_ = _e4307;
            if (_e462.y > 0f) {
                let _e4312 = textureSampleGrad(global_30, global_7, _e456, _e454.xy, _e454.zw);
                phi_25343_ = (_e4307 + (_e4312 * _e462.y));
            }
            let _e4316 = phi_25343_;
            phi_25344_ = _e4316;
            if (_e462.z > 0f) {
                let _e4321 = textureSampleGrad(global_30, global_7, _e452, _e450.xy, _e450.zw);
                phi_25344_ = (_e4316 + (_e4321 * _e462.z));
            }
            let _e4325 = phi_25344_;
            phi_25345_ = _e4325;
        } else {
            let _e4326 = textureSample(global_30, global_7, _e308);
            phi_25345_ = _e4326;
        }
        let _e4328 = phi_25345_;
        let _e4331 = global_10.member_4[0u];
        let _e4334 = clamp((_e4331 * _e4328.z), 0f, 1f);
        let _e4337 = global_10.member_4[1u];
        let _e4340 = clamp((_e4337 * _e4328.y), 0.045f, 1f);
        phi_25512_ = _e4334;
        phi_25494_ = _e4340;
        if (_e903 > 0f) {
            phi_25512_ = mix(_e4334, _e901.y, _e903);
            phi_25494_ = mix(_e4340, max(_e901.x, 0.045f), _e903);
        }
        let _e4348 = phi_25512_;
        let _e4350 = phi_25494_;
        let _e4351 = (_e4350 * _e4350);
        let _e4353 = (_e2072 * (1f - _e4348));
        let _e4355 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2072, vec3(_e4348));
        let _e4356 = (_e1268 > 0f);
        phi_25539_ = _e1277;
        if _e4356 {
            let _e4357 = dpdx(_e1285);
            let _e4358 = dpdy(_e1285);
            let _e4359 = cross(_e4357, _e4358);
            phi_25540_ = _e1277;
            if (dot(_e4359, _e4359) > 0.00000000000000000001f) {
                phi_25540_ = normalize(((normalize(_e4359) * select(1f, -1f, (dot(_e4359, _e1287) < 0f))) + (_e1277 - _e907)));
            }
            let _e4371 = phi_25540_;
            phi_25539_ = _e4371;
        }
        let _e4373 = phi_25539_;
        let _e4375 = max(dot(_e4373, _e1287), 0.0001f);
        let _e4378 = dot(_e4373, _e1281);
        let _e4379 = clamp(_e4378, 0f, 1f);
        let _e4381 = clamp(dot(_e4373, _e1289), 0f, 1f);
        let _e4383 = clamp(dot(_e1287, _e1289), 0f, 1f);
        phi_25544_ = _e4375;
        phi_25543_ = _e4383;
        if _e4356 {
            phi_25544_ = max(_e4375, 0.5f);
            phi_25543_ = max(_e4383, 0.5f);
        }
        let _e4387 = phi_25544_;
        let _e4389 = phi_25543_;
        let _e4392 = (vec3<f32>(1f, 1f, 1f) - _e4355);
        let _e4394 = (_e4355 + (_e4392 * pow((1f - _e4389), 5f)));
        let _e4395 = (_e4351 * _e4351);
        let _e4397 = (_e4395 - 1f);
        let _e4399 = (((_e4381 * _e4381) * _e4397) + 1f);
        let _e4404 = (1f - _e4395);
        let _e4407 = sqrt((((_e4387 * _e4387) * _e4404) + _e4395));
        let _e4426 = ((((((vec3<f32>(1f, 1f, 1f) - _e4394) * _e4353) * clamp(dot(_e1277, _e1281), 0f, 1f)) + (((_e4394 * ((_e4395 / ((3.1415927f * _e4399) * _e4399)) * (0.5f / max(((_e4379 * _e4407) + (_e4387 * sqrt((((_e4379 * _e4379) * _e4404) + _e4395)))), 0.00001f)))) * 3.1415927f) * _e4379)) * _e2079) * _e2070);
        phi_25672_ = _e4426;
        if _e4356 {
            phi_25672_ = (_e4426 + (((((_e4353 * _e2079) * _e2070) * _e1268) * clamp(-(_e4378), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1287), _e1281), 0f, 1f), 3f)))));
        }
        let _e4442 = phi_25672_;
        let _e4445 = global.member_29[0u];
        let _e4446 = (_e4445 > 0.5f);
        if _e4446 {
            let _e4451 = textureSample(global_8, global_9, (((vec2<f32>(_e4387, _e4350) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4454 = global.member_29;
            let _e4461 = ((_e4454.z * _e1277.x) - (_e4454.w * _e1277.z));
            let _e4465 = ((_e4454.w * _e1277.x) + (_e4454.z * _e1277.z));
            let _e4469 = (1.092548f * _e4461);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1277.y), (0.488603f * _e4465), (0.488603f * _e4461), (_e4469 * _e1277.y), ((1.092548f * _e1277.y) * _e4465), (0.315392f * (((3f * _e4465) * _e4465) - 1f)), (_e4469 * _e4465), (0.546274f * ((_e4461 * _e4461) - (_e1277.y * _e1277.y))));
            phi_25576_ = vec3<f32>(0f, 0f, 0f);
            phi_25575_ = 0i;
            loop {
                let _e4484 = phi_25576_;
                let _e4486 = phi_25575_;
                local_64 = _e4484;
                if (_e4486 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4490 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e4486, 0i)), 0i);
                    let _e4493 = local_13[_e4486];
                    phi_25576_ = (_e4484 + (_e4490.xyz * _e4493));
                    phi_25575_ = (_e4486 + 1i);
                }
            }
            let _e4498 = local_64;
            let _e4502 = global.member_29[1u];
            let _e4505 = reflect(-(_e1287), _e4373);
            let _e4522 = vec2<f32>(((atan2(((_e4454.z * _e4505.x) - (_e4454.w * _e4505.z)), -(((_e4454.w * _e4505.x) + (_e4454.z * _e4505.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4505.y, -1f, 1f)) * 0.31830987f));
            let _e4523 = (_e4350 * 5f);
            let _e4525 = min(i32(_e4523), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4527 = local_11[_e4525];
            let _e4531 = ((_e4522 * vec2<f32>(_e4527.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4532 = floor(_e4531);
            let _e4533 = (_e4531 - _e4532);
            let _e4535 = i32(_e4532.x);
            let _e4537 = i32(_e4532.y);
            phi_25579_ = _e4535;
            if (_e4535 < 0i) {
                phi_25579_ = (_e4535 + _e4527.z);
            }
            let _e4542 = phi_25579_;
            phi_25580_ = _e4542;
            if (_e4542 >= _e4527.z) {
                phi_25580_ = (_e4542 - _e4527.z);
            }
            let _e4547 = phi_25580_;
            let _e4548 = (_e4547 + 1i);
            let _e4550 = select(_e4548, 0i, (_e4548 == _e4527.z));
            let _e4554 = min((_e4537 + 1i), (_e4527.w - 1i));
            let _e4555 = max(_e4537, 0i);
            let _e4556 = _e4527.xy;
            let _e4559 = textureLoad(global_6, (_e4556 + vec2<i32>(_e4547, _e4555)), 0i);
            let _e4563 = textureLoad(global_6, (_e4556 + vec2<i32>(_e4550, _e4555)), 0i);
            let _e4567 = textureLoad(global_6, (_e4556 + vec2<i32>(_e4547, _e4554)), 0i);
            let _e4571 = textureLoad(global_6, (_e4556 + vec2<i32>(_e4550, _e4554)), 0i);
            let _e4574 = vec3(_e4533.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4582 = local_12[(_e4525 + 1i)];
            let _e4586 = ((_e4522 * vec2<f32>(_e4582.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4587 = floor(_e4586);
            let _e4588 = (_e4586 - _e4587);
            let _e4590 = i32(_e4587.x);
            let _e4592 = i32(_e4587.y);
            phi_25586_ = _e4590;
            if (_e4590 < 0i) {
                phi_25586_ = (_e4590 + _e4582.z);
            }
            let _e4597 = phi_25586_;
            phi_25587_ = _e4597;
            if (_e4597 >= _e4582.z) {
                phi_25587_ = (_e4597 - _e4582.z);
            }
            let _e4602 = phi_25587_;
            let _e4603 = (_e4602 + 1i);
            let _e4605 = select(_e4603, 0i, (_e4603 == _e4582.z));
            let _e4609 = min((_e4592 + 1i), (_e4582.w - 1i));
            let _e4610 = max(_e4592, 0i);
            let _e4611 = _e4582.xy;
            let _e4614 = textureLoad(global_6, (_e4611 + vec2<i32>(_e4602, _e4610)), 0i);
            let _e4618 = textureLoad(global_6, (_e4611 + vec2<i32>(_e4605, _e4610)), 0i);
            let _e4622 = textureLoad(global_6, (_e4611 + vec2<i32>(_e4602, _e4609)), 0i);
            let _e4626 = textureLoad(global_6, (_e4611 + vec2<i32>(_e4605, _e4609)), 0i);
            let _e4629 = vec3(_e4588.x);
            phi_25630_ = (max(_e4498, vec3<f32>(0f, 0f, 0f)) * _e4502);
            phi_25618_ = _e4451.xy;
            phi_25594_ = (mix(mix(mix(_e4559.xyz, _e4563.xyz, _e4574), mix(_e4567.xyz, _e4571.xyz, _e4574), vec3(_e4533.y)), mix(mix(_e4614.xyz, _e4618.xyz, _e4629), mix(_e4622.xyz, _e4626.xyz, _e4629), vec3(_e4588.y)), vec3((_e4523 - f32(_e4525)))) * _e4502);
        } else {
            let _e4641 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4350) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4654 = global.member_9;
            let _e4655 = _e4654.xyz;
            let _e4657 = global.member_8;
            let _e4658 = _e4657.xyz;
            let _e4666 = global.member_8[3u];
            let _e4667 = (mix(_e4655, _e4658, vec3(((_e1277.y * 0.5f) + 0.5f))) * _e4666);
            phi_25630_ = _e4667;
            phi_25618_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4641.x * _e4641.x), exp2((-9.28f * _e4387))) * _e4641.x) + _e4641.y)) + _e4641.zw);
            phi_25594_ = mix((mix(_e4655, _e4658, vec3(((reflect(-(_e1287), _e4373).y * 0.5f) + 0.5f))) * _e4666), _e4667, vec3(_e4350));
        }
        let _e4679 = phi_25630_;
        let _e4681 = phi_25618_;
        let _e4683 = phi_25594_;
        phi_5325_ = _e2080;
        if _e2080 {
            let _e4686 = global.member_33[2u];
            phi_5325_ = (_e4686 > 0.5f);
        }
        let _e4689 = phi_5325_;
        phi_25639_ = _e4683;
        if _e4689 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4692 = global.member_31;
                    let _e4693 = _e4692.xyz;
                    let _e4696 = global.member_33[0u];
                    let _e4701 = global.member_31[3u];
                    let _e4710 = global.member_32[1u];
                    let _e4716 = global.member_32[0u];
                    let _e4719 = (((_e4716 * (1f - smoothstep((_e4696 * 0.5f), _e4696, abs((dot(_e4693, _e1285) - _e4701))))) * smoothstep(0.5f, 0.9f, dot(_e1292, _e4693))) * (1f - smoothstep((_e4710 * 0.5f), _e4710, _e4350)));
                    if (_e4719 <= 0f) {
                        phi_25615_ = _e4683;
                        break;
                    }
                    let _e4726 = global.member_32[3u];
                    let _e4728 = (_e1285 + ((_e1277 - (_e4693 * dot(_e1277, _e4693))) * _e4726));
                    let _e4730 = global.member_30;
                    let _e4735 = (_e4730 * vec4<f32>(_e4728.x, _e4728.y, _e4728.z, 1f));
                    let _e4747 = global.member_32[2u];
                    phi_25614_ = 0f;
                    phi_25613_ = vec3<f32>(0f, 0f, 0f);
                    phi_25612_ = 0i;
                    loop {
                        let _e4750 = phi_25614_;
                        let _e4752 = phi_25613_;
                        let _e4754 = phi_25612_;
                        local_65 = _e4752;
                        local_66 = _e4750;
                        if (_e4754 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4756 = f32(_e4754);
                            let _e4761 = (_e4756 * 2.3999631f);
                            let _e4765 = global.member_33[1u];
                            let _e4770 = ((((vec2<f32>(_e4735.x, -(_e4735.y)) / vec2(_e4735.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4761) * _e4765), sin(_e4761)) * (sqrt(((_e4756 + 0.5f) * 0.083333336f)) * (_e4747 * _e4350))));
                            let _e4772 = min(_e4770, (vec2<f32>(1f, 1f) - _e4770));
                            let _e4776 = smoothstep(0f, 0.04f, min(_e4772.x, _e4772.y));
                            let _e4778 = textureSampleLevel(global_24, global_7, clamp(_e4770, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4779 = _e4778.xyz;
                            phi_25614_ = (_e4750 + (_e4778.w * _e4776));
                            phi_25613_ = (_e4752 + ((_e4779 / (vec3<f32>(1f, 1f, 1f) - min(_e4779, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4776));
                            phi_25612_ = (_e4754 + 1i);
                        }
                    }
                    let _e4790 = local_65;
                    let _e4793 = local_66;
                    phi_25615_ = mix(_e4683, ((_e4790 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4683 * (1f - (_e4793 * 0.083333336f)))), vec3(_e4719));
                    break;
                }
            }
            let _e4801 = phi_25615_;
            phi_25639_ = _e4801;
        }
        let _e4803 = phi_25639_;
        let _e4808 = ((_e4355 * _e4681.x) + vec3(_e4681.y));
        let _e4810 = ((vec3<f32>(1f, 1f, 1f) - _e4808) * _e4353);
        let _e4815 = (_e4442 + (((_e4810 * _e4679) + (_e4808 * _e4803)) * _e2166));
        let _e4818 = global.member_34[0u];
        let _e4821 = global.member_34[1u];
        phi_26167_ = _e4815;
        if ((_e4818 + _e4821) > 0.5f) {
            if (_e4821 > 0.5f) {
                phi_25679_ = _e4679;
                phi_25678_ = 0i;
                loop {
                    let _e4828 = phi_25679_;
                    let _e4830 = phi_25678_;
                    local_89 = _e4828;
                    if (_e4830 < i32(_e4821)) {
                        let _e4833 = (8i * (i32(_e4818) + _e4830));
                        let _e4837 = global_5.member[(_e4833 + 3i)];
                        let _e4838 = bitcast<vec4<f32>>(_e4837);
                        let _e4841 = global_5.member[_e4833];
                        let _e4842 = bitcast<vec4<f32>>(_e4841);
                        let _e4846 = global_5.member[(_e4833 + 1i)];
                        let _e4847 = bitcast<vec4<f32>>(_e4846);
                        let _e4851 = global_5.member[(_e4833 + 2i)];
                        let _e4852 = bitcast<vec4<f32>>(_e4851);
                        let _e4853 = _e4842.xyz;
                        let _e4857 = _e4847.xyz;
                        let _e4861 = _e4852.xyz;
                        let _e4865 = vec3<f32>((dot(_e4853, _e1285) + _e4842.w), (dot(_e4857, _e1285) + _e4847.w), (dot(_e4861, _e1285) + _e4852.w));
                        let _e4866 = _e4838.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4870 = (_e4866 - abs(_e4865));
                                let _e4875 = min(_e4870.x, min(_e4870.y, _e4870.z));
                                if (_e4875 <= 0f) {
                                    phi_26209_ = 0f;
                                    break;
                                }
                                if (_e4838.w <= 0f) {
                                    phi_26209_ = 1f;
                                    break;
                                }
                                let _e4879 = min((_e4875 / _e4838.w), 1f);
                                phi_26209_ = ((_e4879 * _e4879) * (3f - (2f * _e4879)));
                                break;
                            }
                        }
                        let _e4885 = phi_26209_;
                        if (_e4885 <= 0f) {
                            phi_26552_ = _e4828;
                            continue;
                        }
                        let _e4890 = global_5.member[(_e4833 + 4i)];
                        let _e4892 = bitcast<vec4<f32>>(_e4890).xyz;
                        let _e4896 = global_5.member[(_e4833 + 5i)];
                        let _e4897 = bitcast<vec4<f32>>(_e4896);
                        let _e4902 = global_5.member[(_e4833 + 6i)][0u];
                        let _e4903 = bitcast<i32>(_e4902);
                        let _e4904 = dot(_e4853, _e1277);
                        let _e4905 = dot(_e4857, _e1277);
                        let _e4906 = dot(_e4861, _e1277);
                        let _e4907 = vec3<f32>(_e4904, _e4905, _e4906);
                        let _e4913 = ((_e1285 + (_e1277 * _e4897.x)) + (_e1287 * _e4897.y));
                        let _e4928 = clamp(((((vec3<f32>((dot(_e4853, _e4913) + _e4842.w), (dot(_e4857, _e4913) + _e4847.w), (dot(_e4861, _e4913) + _e4852.w)) + _e4866) / max((_e4866 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4892) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4892 - vec3<f32>(1f, 1f, 1f)));
                        let _e4929 = vec3<i32>(_e4892);
                        let _e4933 = min(vec3<i32>(_e4928), max((_e4929 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4935 = (_e4928 - vec3<f32>(_e4933));
                        let _e4936 = (0.488603f * _e4905);
                        let _e4937 = (0.488603f * _e4906);
                        let _e4938 = (0.488603f * _e4904);
                        let _e4939 = (1.092548f * _e4904);
                        let _e4940 = (_e4939 * _e4905);
                        let _e4942 = ((1.092548f * _e4905) * _e4906);
                        let _e4946 = (0.315392f * (((3f * _e4906) * _e4906) - 1f));
                        let _e4947 = (_e4939 * _e4906);
                        let _e4951 = (0.546274f * ((_e4904 * _e4904) - (_e4905 * _e4905)));
                        let _e4952 = (_e4929 - vec3<i32>(1i, 1i, 1i));
                        let _e4953 = min(_e4933, _e4952);
                        let _e4964 = (_e4903 + ((_e4953.x + (_e4929.x * (_e4953.y + (_e4929.y * _e4953.z)))) * 4i));
                        let _e4965 = (vec3<f32>(1f, 1f, 1f) - _e4935);
                        let _e4972 = ((((((vec3<f32>(_e4953) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4892) * _e4866) * 2f) - _e4866) - _e4865);
                        let _e4978 = (dot((_e4972 * inverseSqrt(max(dot(_e4972, _e4972), 0.0000000001f))), _e4907) + 1f);
                        let _e4981 = (_e4965.x * _e4965.y);
                        let _e4988 = (_e4964 + 3i);
                        let _e4992 = global_5.member[_e4988][1u];
                        let _e4997 = (((_e4981 * _e4965.z) * ((0.25f * (_e4978 * _e4978)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4992).y > 0.5f)));
                        let _e5000 = global_5.member[_e4964];
                        let _e5004 = global_5.member[(_e4964 + 1i)];
                        let _e5008 = global_5.member[(_e4964 + 2i)];
                        let _e5011 = global_5.member[_e4988];
                        let _e5013 = unpack2x16float(_e5000.x);
                        let _e5015 = unpack2x16float(_e5000.y);
                        let _e5017 = unpack2x16float(_e5000.z);
                        let _e5019 = unpack2x16float(_e5000.w);
                        let _e5021 = unpack2x16float(_e5004.x);
                        let _e5023 = unpack2x16float(_e5004.y);
                        let _e5025 = unpack2x16float(_e5004.z);
                        let _e5027 = unpack2x16float(_e5004.w);
                        let _e5029 = unpack2x16float(_e5008.x);
                        let _e5031 = unpack2x16float(_e5008.y);
                        let _e5033 = unpack2x16float(_e5008.z);
                        let _e5035 = unpack2x16float(_e5008.w);
                        let _e5037 = unpack2x16float(_e5011.x);
                        let _e5093 = ((((((((((vec3<f32>(_e5013.x, _e5013.y, _e5015.x) * 0.282095f) + (vec3<f32>(_e5015.y, _e5017.x, _e5017.y) * _e4936)) + (vec3<f32>(_e5019.x, _e5019.y, _e5021.x) * _e4937)) + (vec3<f32>(_e5021.y, _e5023.x, _e5023.y) * _e4938)) + (vec3<f32>(_e5025.x, _e5025.y, _e5027.x) * _e4940)) + (vec3<f32>(_e5027.y, _e5029.x, _e5029.y) * _e4942)) + (vec3<f32>(_e5031.x, _e5031.y, _e5033.x) * _e4946)) + (vec3<f32>(_e5033.y, _e5035.x, _e5035.y) * _e4947)) + (vec3<f32>(_e5037.x, _e5037.y, unpack2x16float(_e5011.y).x) * _e4951)) * _e4997);
                        let _e5099 = min((_e4933 + vec3<i32>(1i, 0i, 0i)), _e4952);
                        let _e5108 = (_e4903 + ((_e5099.x + (_e4929.x * (_e5099.y + (_e4929.y * _e5099.z)))) * 4i));
                        let _e5115 = ((((((vec3<f32>(_e5099) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4892) * _e4866) * 2f) - _e4866) - _e4865);
                        let _e5121 = (dot((_e5115 * inverseSqrt(max(dot(_e5115, _e5115), 0.0000000001f))), _e4907) + 1f);
                        let _e5123 = (_e4935.x * _e4965.y);
                        let _e5129 = (_e5108 + 3i);
                        let _e5133 = global_5.member[_e5129][1u];
                        let _e5138 = (((_e5123 * _e4965.z) * ((0.25f * (_e5121 * _e5121)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5133).y > 0.5f)));
                        let _e5141 = global_5.member[_e5108];
                        let _e5145 = global_5.member[(_e5108 + 1i)];
                        let _e5149 = global_5.member[(_e5108 + 2i)];
                        let _e5152 = global_5.member[_e5129];
                        let _e5154 = unpack2x16float(_e5141.x);
                        let _e5156 = unpack2x16float(_e5141.y);
                        let _e5158 = unpack2x16float(_e5141.z);
                        let _e5160 = unpack2x16float(_e5141.w);
                        let _e5162 = unpack2x16float(_e5145.x);
                        let _e5164 = unpack2x16float(_e5145.y);
                        let _e5166 = unpack2x16float(_e5145.z);
                        let _e5168 = unpack2x16float(_e5145.w);
                        let _e5170 = unpack2x16float(_e5149.x);
                        let _e5172 = unpack2x16float(_e5149.y);
                        let _e5174 = unpack2x16float(_e5149.z);
                        let _e5176 = unpack2x16float(_e5149.w);
                        let _e5178 = unpack2x16float(_e5152.x);
                        let _e5234 = ((((((((((vec3<f32>(_e5154.x, _e5154.y, _e5156.x) * 0.282095f) + (vec3<f32>(_e5156.y, _e5158.x, _e5158.y) * _e4936)) + (vec3<f32>(_e5160.x, _e5160.y, _e5162.x) * _e4937)) + (vec3<f32>(_e5162.y, _e5164.x, _e5164.y) * _e4938)) + (vec3<f32>(_e5166.x, _e5166.y, _e5168.x) * _e4940)) + (vec3<f32>(_e5168.y, _e5170.x, _e5170.y) * _e4942)) + (vec3<f32>(_e5172.x, _e5172.y, _e5174.x) * _e4946)) + (vec3<f32>(_e5174.y, _e5176.x, _e5176.y) * _e4947)) + (vec3<f32>(_e5178.x, _e5178.y, unpack2x16float(_e5152.y).x) * _e4951)) * _e5138);
                        let _e5241 = min((_e4933 + vec3<i32>(0i, 1i, 0i)), _e4952);
                        let _e5250 = (_e4903 + ((_e5241.x + (_e4929.x * (_e5241.y + (_e4929.y * _e5241.z)))) * 4i));
                        let _e5257 = ((((((vec3<f32>(_e5241) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4892) * _e4866) * 2f) - _e4866) - _e4865);
                        let _e5263 = (dot((_e5257 * inverseSqrt(max(dot(_e5257, _e5257), 0.0000000001f))), _e4907) + 1f);
                        let _e5265 = (_e4965.x * _e4935.y);
                        let _e5271 = (_e5250 + 3i);
                        let _e5275 = global_5.member[_e5271][1u];
                        let _e5280 = (((_e5265 * _e4965.z) * ((0.25f * (_e5263 * _e5263)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5275).y > 0.5f)));
                        let _e5283 = global_5.member[_e5250];
                        let _e5287 = global_5.member[(_e5250 + 1i)];
                        let _e5291 = global_5.member[(_e5250 + 2i)];
                        let _e5294 = global_5.member[_e5271];
                        let _e5296 = unpack2x16float(_e5283.x);
                        let _e5298 = unpack2x16float(_e5283.y);
                        let _e5300 = unpack2x16float(_e5283.z);
                        let _e5302 = unpack2x16float(_e5283.w);
                        let _e5304 = unpack2x16float(_e5287.x);
                        let _e5306 = unpack2x16float(_e5287.y);
                        let _e5308 = unpack2x16float(_e5287.z);
                        let _e5310 = unpack2x16float(_e5287.w);
                        let _e5312 = unpack2x16float(_e5291.x);
                        let _e5314 = unpack2x16float(_e5291.y);
                        let _e5316 = unpack2x16float(_e5291.z);
                        let _e5318 = unpack2x16float(_e5291.w);
                        let _e5320 = unpack2x16float(_e5294.x);
                        let _e5376 = ((((((((((vec3<f32>(_e5296.x, _e5296.y, _e5298.x) * 0.282095f) + (vec3<f32>(_e5298.y, _e5300.x, _e5300.y) * _e4936)) + (vec3<f32>(_e5302.x, _e5302.y, _e5304.x) * _e4937)) + (vec3<f32>(_e5304.y, _e5306.x, _e5306.y) * _e4938)) + (vec3<f32>(_e5308.x, _e5308.y, _e5310.x) * _e4940)) + (vec3<f32>(_e5310.y, _e5312.x, _e5312.y) * _e4942)) + (vec3<f32>(_e5314.x, _e5314.y, _e5316.x) * _e4946)) + (vec3<f32>(_e5316.y, _e5318.x, _e5318.y) * _e4947)) + (vec3<f32>(_e5320.x, _e5320.y, unpack2x16float(_e5294.y).x) * _e4951)) * _e5280);
                        let _e5383 = min((_e4933 + vec3<i32>(1i, 1i, 0i)), _e4952);
                        let _e5392 = (_e4903 + ((_e5383.x + (_e4929.x * (_e5383.y + (_e4929.y * _e5383.z)))) * 4i));
                        let _e5399 = ((((((vec3<f32>(_e5383) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4892) * _e4866) * 2f) - _e4866) - _e4865);
                        let _e5405 = (dot((_e5399 * inverseSqrt(max(dot(_e5399, _e5399), 0.0000000001f))), _e4907) + 1f);
                        let _e5406 = (_e4935.x * _e4935.y);
                        let _e5412 = (_e5392 + 3i);
                        let _e5416 = global_5.member[_e5412][1u];
                        let _e5421 = (((_e5406 * _e4965.z) * ((0.25f * (_e5405 * _e5405)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5416).y > 0.5f)));
                        let _e5424 = global_5.member[_e5392];
                        let _e5428 = global_5.member[(_e5392 + 1i)];
                        let _e5432 = global_5.member[(_e5392 + 2i)];
                        let _e5435 = global_5.member[_e5412];
                        let _e5437 = unpack2x16float(_e5424.x);
                        let _e5439 = unpack2x16float(_e5424.y);
                        let _e5441 = unpack2x16float(_e5424.z);
                        let _e5443 = unpack2x16float(_e5424.w);
                        let _e5445 = unpack2x16float(_e5428.x);
                        let _e5447 = unpack2x16float(_e5428.y);
                        let _e5449 = unpack2x16float(_e5428.z);
                        let _e5451 = unpack2x16float(_e5428.w);
                        let _e5453 = unpack2x16float(_e5432.x);
                        let _e5455 = unpack2x16float(_e5432.y);
                        let _e5457 = unpack2x16float(_e5432.z);
                        let _e5459 = unpack2x16float(_e5432.w);
                        let _e5461 = unpack2x16float(_e5435.x);
                        let _e5517 = ((((((((((vec3<f32>(_e5437.x, _e5437.y, _e5439.x) * 0.282095f) + (vec3<f32>(_e5439.y, _e5441.x, _e5441.y) * _e4936)) + (vec3<f32>(_e5443.x, _e5443.y, _e5445.x) * _e4937)) + (vec3<f32>(_e5445.y, _e5447.x, _e5447.y) * _e4938)) + (vec3<f32>(_e5449.x, _e5449.y, _e5451.x) * _e4940)) + (vec3<f32>(_e5451.y, _e5453.x, _e5453.y) * _e4942)) + (vec3<f32>(_e5455.x, _e5455.y, _e5457.x) * _e4946)) + (vec3<f32>(_e5457.y, _e5459.x, _e5459.y) * _e4947)) + (vec3<f32>(_e5461.x, _e5461.y, unpack2x16float(_e5435.y).x) * _e4951)) * _e5421);
                        let _e5524 = min((_e4933 + vec3<i32>(0i, 0i, 1i)), _e4952);
                        let _e5533 = (_e4903 + ((_e5524.x + (_e4929.x * (_e5524.y + (_e4929.y * _e5524.z)))) * 4i));
                        let _e5540 = ((((((vec3<f32>(_e5524) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4892) * _e4866) * 2f) - _e4866) - _e4865);
                        let _e5546 = (dot((_e5540 * inverseSqrt(max(dot(_e5540, _e5540), 0.0000000001f))), _e4907) + 1f);
                        let _e5553 = (_e5533 + 3i);
                        let _e5557 = global_5.member[_e5553][1u];
                        let _e5562 = (((_e4981 * _e4935.z) * ((0.25f * (_e5546 * _e5546)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5557).y > 0.5f)));
                        let _e5565 = global_5.member[_e5533];
                        let _e5569 = global_5.member[(_e5533 + 1i)];
                        let _e5573 = global_5.member[(_e5533 + 2i)];
                        let _e5576 = global_5.member[_e5553];
                        let _e5578 = unpack2x16float(_e5565.x);
                        let _e5580 = unpack2x16float(_e5565.y);
                        let _e5582 = unpack2x16float(_e5565.z);
                        let _e5584 = unpack2x16float(_e5565.w);
                        let _e5586 = unpack2x16float(_e5569.x);
                        let _e5588 = unpack2x16float(_e5569.y);
                        let _e5590 = unpack2x16float(_e5569.z);
                        let _e5592 = unpack2x16float(_e5569.w);
                        let _e5594 = unpack2x16float(_e5573.x);
                        let _e5596 = unpack2x16float(_e5573.y);
                        let _e5598 = unpack2x16float(_e5573.z);
                        let _e5600 = unpack2x16float(_e5573.w);
                        let _e5602 = unpack2x16float(_e5576.x);
                        let _e5658 = ((((((((((vec3<f32>(_e5578.x, _e5578.y, _e5580.x) * 0.282095f) + (vec3<f32>(_e5580.y, _e5582.x, _e5582.y) * _e4936)) + (vec3<f32>(_e5584.x, _e5584.y, _e5586.x) * _e4937)) + (vec3<f32>(_e5586.y, _e5588.x, _e5588.y) * _e4938)) + (vec3<f32>(_e5590.x, _e5590.y, _e5592.x) * _e4940)) + (vec3<f32>(_e5592.y, _e5594.x, _e5594.y) * _e4942)) + (vec3<f32>(_e5596.x, _e5596.y, _e5598.x) * _e4946)) + (vec3<f32>(_e5598.y, _e5600.x, _e5600.y) * _e4947)) + (vec3<f32>(_e5602.x, _e5602.y, unpack2x16float(_e5576.y).x) * _e4951)) * _e5562);
                        let _e5665 = min((_e4933 + vec3<i32>(1i, 0i, 1i)), _e4952);
                        let _e5674 = (_e4903 + ((_e5665.x + (_e4929.x * (_e5665.y + (_e4929.y * _e5665.z)))) * 4i));
                        let _e5681 = ((((((vec3<f32>(_e5665) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4892) * _e4866) * 2f) - _e4866) - _e4865);
                        let _e5687 = (dot((_e5681 * inverseSqrt(max(dot(_e5681, _e5681), 0.0000000001f))), _e4907) + 1f);
                        let _e5693 = (_e5674 + 3i);
                        let _e5697 = global_5.member[_e5693][1u];
                        let _e5702 = (((_e5123 * _e4935.z) * ((0.25f * (_e5687 * _e5687)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5697).y > 0.5f)));
                        let _e5705 = global_5.member[_e5674];
                        let _e5709 = global_5.member[(_e5674 + 1i)];
                        let _e5713 = global_5.member[(_e5674 + 2i)];
                        let _e5716 = global_5.member[_e5693];
                        let _e5718 = unpack2x16float(_e5705.x);
                        let _e5720 = unpack2x16float(_e5705.y);
                        let _e5722 = unpack2x16float(_e5705.z);
                        let _e5724 = unpack2x16float(_e5705.w);
                        let _e5726 = unpack2x16float(_e5709.x);
                        let _e5728 = unpack2x16float(_e5709.y);
                        let _e5730 = unpack2x16float(_e5709.z);
                        let _e5732 = unpack2x16float(_e5709.w);
                        let _e5734 = unpack2x16float(_e5713.x);
                        let _e5736 = unpack2x16float(_e5713.y);
                        let _e5738 = unpack2x16float(_e5713.z);
                        let _e5740 = unpack2x16float(_e5713.w);
                        let _e5742 = unpack2x16float(_e5716.x);
                        let _e5798 = ((((((((((vec3<f32>(_e5718.x, _e5718.y, _e5720.x) * 0.282095f) + (vec3<f32>(_e5720.y, _e5722.x, _e5722.y) * _e4936)) + (vec3<f32>(_e5724.x, _e5724.y, _e5726.x) * _e4937)) + (vec3<f32>(_e5726.y, _e5728.x, _e5728.y) * _e4938)) + (vec3<f32>(_e5730.x, _e5730.y, _e5732.x) * _e4940)) + (vec3<f32>(_e5732.y, _e5734.x, _e5734.y) * _e4942)) + (vec3<f32>(_e5736.x, _e5736.y, _e5738.x) * _e4946)) + (vec3<f32>(_e5738.y, _e5740.x, _e5740.y) * _e4947)) + (vec3<f32>(_e5742.x, _e5742.y, unpack2x16float(_e5716.y).x) * _e4951)) * _e5702);
                        let _e5805 = min((_e4933 + vec3<i32>(0i, 1i, 1i)), _e4952);
                        let _e5814 = (_e4903 + ((_e5805.x + (_e4929.x * (_e5805.y + (_e4929.y * _e5805.z)))) * 4i));
                        let _e5821 = ((((((vec3<f32>(_e5805) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4892) * _e4866) * 2f) - _e4866) - _e4865);
                        let _e5827 = (dot((_e5821 * inverseSqrt(max(dot(_e5821, _e5821), 0.0000000001f))), _e4907) + 1f);
                        let _e5833 = (_e5814 + 3i);
                        let _e5837 = global_5.member[_e5833][1u];
                        let _e5842 = (((_e5265 * _e4935.z) * ((0.25f * (_e5827 * _e5827)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5837).y > 0.5f)));
                        let _e5845 = global_5.member[_e5814];
                        let _e5849 = global_5.member[(_e5814 + 1i)];
                        let _e5853 = global_5.member[(_e5814 + 2i)];
                        let _e5856 = global_5.member[_e5833];
                        let _e5858 = unpack2x16float(_e5845.x);
                        let _e5860 = unpack2x16float(_e5845.y);
                        let _e5862 = unpack2x16float(_e5845.z);
                        let _e5864 = unpack2x16float(_e5845.w);
                        let _e5866 = unpack2x16float(_e5849.x);
                        let _e5868 = unpack2x16float(_e5849.y);
                        let _e5870 = unpack2x16float(_e5849.z);
                        let _e5872 = unpack2x16float(_e5849.w);
                        let _e5874 = unpack2x16float(_e5853.x);
                        let _e5876 = unpack2x16float(_e5853.y);
                        let _e5878 = unpack2x16float(_e5853.z);
                        let _e5880 = unpack2x16float(_e5853.w);
                        let _e5882 = unpack2x16float(_e5856.x);
                        let _e5938 = ((((((((((vec3<f32>(_e5858.x, _e5858.y, _e5860.x) * 0.282095f) + (vec3<f32>(_e5860.y, _e5862.x, _e5862.y) * _e4936)) + (vec3<f32>(_e5864.x, _e5864.y, _e5866.x) * _e4937)) + (vec3<f32>(_e5866.y, _e5868.x, _e5868.y) * _e4938)) + (vec3<f32>(_e5870.x, _e5870.y, _e5872.x) * _e4940)) + (vec3<f32>(_e5872.y, _e5874.x, _e5874.y) * _e4942)) + (vec3<f32>(_e5876.x, _e5876.y, _e5878.x) * _e4946)) + (vec3<f32>(_e5878.y, _e5880.x, _e5880.y) * _e4947)) + (vec3<f32>(_e5882.x, _e5882.y, unpack2x16float(_e5856.y).x) * _e4951)) * _e5842);
                        let _e5945 = min((_e4933 + vec3<i32>(1i, 1i, 1i)), _e4952);
                        let _e5954 = (_e4903 + ((_e5945.x + (_e4929.x * (_e5945.y + (_e4929.y * _e5945.z)))) * 4i));
                        let _e5961 = ((((((vec3<f32>(_e5945) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4892) * _e4866) * 2f) - _e4866) - _e4865);
                        let _e5967 = (dot((_e5961 * inverseSqrt(max(dot(_e5961, _e5961), 0.0000000001f))), _e4907) + 1f);
                        let _e5973 = (_e5954 + 3i);
                        let _e5977 = global_5.member[_e5973][1u];
                        let _e5982 = (((_e5406 * _e4935.z) * ((0.25f * (_e5967 * _e5967)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5977).y > 0.5f)));
                        let _e5985 = global_5.member[_e5954];
                        let _e5989 = global_5.member[(_e5954 + 1i)];
                        let _e5993 = global_5.member[(_e5954 + 2i)];
                        let _e5996 = global_5.member[_e5973];
                        let _e5998 = unpack2x16float(_e5985.x);
                        let _e6000 = unpack2x16float(_e5985.y);
                        let _e6002 = unpack2x16float(_e5985.z);
                        let _e6004 = unpack2x16float(_e5985.w);
                        let _e6006 = unpack2x16float(_e5989.x);
                        let _e6008 = unpack2x16float(_e5989.y);
                        let _e6010 = unpack2x16float(_e5989.z);
                        let _e6012 = unpack2x16float(_e5989.w);
                        let _e6014 = unpack2x16float(_e5993.x);
                        let _e6016 = unpack2x16float(_e5993.y);
                        let _e6018 = unpack2x16float(_e5993.z);
                        let _e6020 = unpack2x16float(_e5993.w);
                        let _e6022 = unpack2x16float(_e5996.x);
                        let _e6078 = ((((((((((vec3<f32>(_e5998.x, _e5998.y, _e6000.x) * 0.282095f) + (vec3<f32>(_e6000.y, _e6002.x, _e6002.y) * _e4936)) + (vec3<f32>(_e6004.x, _e6004.y, _e6006.x) * _e4937)) + (vec3<f32>(_e6006.y, _e6008.x, _e6008.y) * _e4938)) + (vec3<f32>(_e6010.x, _e6010.y, _e6012.x) * _e4940)) + (vec3<f32>(_e6012.y, _e6014.x, _e6014.y) * _e4942)) + (vec3<f32>(_e6016.x, _e6016.y, _e6018.x) * _e4946)) + (vec3<f32>(_e6018.y, _e6020.x, _e6020.y) * _e4947)) + (vec3<f32>(_e6022.x, _e6022.y, unpack2x16float(_e5996.y).x) * _e4951)) * _e5982);
                        let _e6083 = (((((((vec4<f32>(_e5093.x, _e5093.y, _e5093.z, _e4997) + vec4<f32>(_e5234.x, _e5234.y, _e5234.z, _e5138)) + vec4<f32>(_e5376.x, _e5376.y, _e5376.z, _e5280)) + vec4<f32>(_e5517.x, _e5517.y, _e5517.z, _e5421)) + vec4<f32>(_e5658.x, _e5658.y, _e5658.z, _e5562)) + vec4<f32>(_e5798.x, _e5798.y, _e5798.z, _e5702)) + vec4<f32>(_e5938.x, _e5938.y, _e5938.z, _e5842)) + vec4<f32>(_e6078.x, _e6078.y, _e6078.z, _e5982));
                        phi_26553_ = _e4828;
                        if (_e6083.w > 0.00001f) {
                            phi_26553_ = mix(_e4828, ((max(_e6083.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6083.w)) * _e4897.z), vec3(_e4885));
                        }
                        let _e6095 = phi_26553_;
                        phi_26552_ = _e6095;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6097 = phi_26552_;
                        phi_25679_ = _e6097;
                        phi_25678_ = (_e4830 + 1i);
                    }
                }
                let _e9213 = local_89;
                phi_25680_ = _e9213;
            } else {
                phi_25680_ = _e4679;
            }
            let _e6100 = phi_25680_;
            phi_25908_ = _e4803;
            if (_e4818 > 0.5f) {
                if _e4446 {
                    let _e6103 = reflect(-(_e1287), _e4373);
                    let _e6105 = global.member_29;
                    let _e6124 = vec2<f32>(((atan2(((_e6105.z * _e6103.x) - (_e6105.w * _e6103.z)), -(((_e6105.w * _e6103.x) + (_e6105.z * _e6103.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6103.y, -1f, 1f)) * 0.31830987f));
                    let _e6125 = (_e4350 * 5f);
                    let _e6127 = min(i32(_e6125), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6129 = local_9[_e6127];
                    let _e6133 = ((_e6124 * vec2<f32>(_e6129.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6134 = floor(_e6133);
                    let _e6135 = (_e6133 - _e6134);
                    let _e6137 = i32(_e6134.x);
                    let _e6139 = i32(_e6134.y);
                    phi_25703_ = _e6137;
                    if (_e6137 < 0i) {
                        phi_25703_ = (_e6137 + _e6129.z);
                    }
                    let _e6144 = phi_25703_;
                    phi_25704_ = _e6144;
                    if (_e6144 >= _e6129.z) {
                        phi_25704_ = (_e6144 - _e6129.z);
                    }
                    let _e6149 = phi_25704_;
                    let _e6150 = (_e6149 + 1i);
                    let _e6152 = select(_e6150, 0i, (_e6150 == _e6129.z));
                    let _e6156 = min((_e6139 + 1i), (_e6129.w - 1i));
                    let _e6157 = max(_e6139, 0i);
                    let _e6158 = _e6129.xy;
                    let _e6161 = textureLoad(global_6, (_e6158 + vec2<i32>(_e6149, _e6157)), 0i);
                    let _e6165 = textureLoad(global_6, (_e6158 + vec2<i32>(_e6152, _e6157)), 0i);
                    let _e6169 = textureLoad(global_6, (_e6158 + vec2<i32>(_e6149, _e6156)), 0i);
                    let _e6173 = textureLoad(global_6, (_e6158 + vec2<i32>(_e6152, _e6156)), 0i);
                    let _e6176 = vec3(_e6135.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6184 = local_10[(_e6127 + 1i)];
                    let _e6188 = ((_e6124 * vec2<f32>(_e6184.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6189 = floor(_e6188);
                    let _e6190 = (_e6188 - _e6189);
                    let _e6192 = i32(_e6189.x);
                    let _e6194 = i32(_e6189.y);
                    phi_25710_ = _e6192;
                    if (_e6192 < 0i) {
                        phi_25710_ = (_e6192 + _e6184.z);
                    }
                    let _e6199 = phi_25710_;
                    phi_25711_ = _e6199;
                    if (_e6199 >= _e6184.z) {
                        phi_25711_ = (_e6199 - _e6184.z);
                    }
                    let _e6204 = phi_25711_;
                    let _e6205 = (_e6204 + 1i);
                    let _e6207 = select(_e6205, 0i, (_e6205 == _e6184.z));
                    let _e6211 = min((_e6194 + 1i), (_e6184.w - 1i));
                    let _e6212 = max(_e6194, 0i);
                    let _e6213 = _e6184.xy;
                    let _e6216 = textureLoad(global_6, (_e6213 + vec2<i32>(_e6204, _e6212)), 0i);
                    let _e6220 = textureLoad(global_6, (_e6213 + vec2<i32>(_e6207, _e6212)), 0i);
                    let _e6224 = textureLoad(global_6, (_e6213 + vec2<i32>(_e6204, _e6211)), 0i);
                    let _e6228 = textureLoad(global_6, (_e6213 + vec2<i32>(_e6207, _e6211)), 0i);
                    let _e6231 = vec3(_e6190.x);
                    let _e6243 = global.member_29[1u];
                    phi_25717_ = (mix(mix(mix(_e6161.xyz, _e6165.xyz, _e6176), mix(_e6169.xyz, _e6173.xyz, _e6176), vec3(_e6135.y)), mix(mix(_e6216.xyz, _e6220.xyz, _e6231), mix(_e6224.xyz, _e6228.xyz, _e6231), vec3(_e6190.y)), vec3((_e6125 - f32(_e6127)))) * _e6243);
                } else {
                    let _e6248 = global.member_9;
                    let _e6251 = global.member_8;
                    let _e6260 = global.member_8[3u];
                    phi_25717_ = mix((mix(_e6248.xyz, _e6251.xyz, vec3(((reflect(-(_e1287), _e4373).y * 0.5f) + 0.5f))) * _e6260), _e4679, vec3(_e4350));
                }
                let _e6265 = phi_25717_;
                let _e6267 = reflect(-(_e1287), _e4373);
                phi_25799_ = vec3<f32>(0f, 0f, 0f);
                phi_25733_ = 0f;
                phi_25732_ = 0i;
                loop {
                    let _e6270 = phi_25799_;
                    let _e6272 = phi_25733_;
                    let _e6274 = phi_25732_;
                    local_67 = _e6272;
                    local_68 = _e6270;
                    if (_e6274 < i32(_e4818)) {
                        if (_e6272 > 0.999f) {
                            break;
                        }
                        let _e6277 = (_e6274 * 8i);
                        let _e6280 = global_5.member[_e6277];
                        let _e6281 = bitcast<vec4<f32>>(_e6280);
                        let _e6285 = global_5.member[(_e6277 + 1i)];
                        let _e6286 = bitcast<vec4<f32>>(_e6285);
                        let _e6290 = global_5.member[(_e6277 + 2i)];
                        let _e6291 = bitcast<vec4<f32>>(_e6290);
                        let _e6292 = _e6281.xyz;
                        let _e6296 = _e6286.xyz;
                        let _e6300 = _e6291.xyz;
                        let _e6304 = vec3<f32>((dot(_e6292, _e1285) + _e6281.w), (dot(_e6296, _e1285) + _e6286.w), (dot(_e6300, _e1285) + _e6291.w));
                        let _e6308 = global_5.member[(_e6277 + 3i)];
                        let _e6309 = bitcast<vec4<f32>>(_e6308);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6314 = (_e6309.xyz - abs(_e6304));
                                let _e6319 = min(_e6314.x, min(_e6314.y, _e6314.z));
                                if (_e6319 <= 0f) {
                                    phi_25734_ = 0f;
                                    break;
                                }
                                if (_e6309.w <= 0f) {
                                    phi_25734_ = 1f;
                                    break;
                                }
                                let _e6323 = min((_e6319 / _e6309.w), 1f);
                                phi_25734_ = ((_e6323 * _e6323) * (3f - (2f * _e6323)));
                                break;
                            }
                        }
                        let _e6329 = phi_25734_;
                        if (_e6329 <= 0f) {
                            phi_26567_ = _e6270;
                            phi_26566_ = _e6272;
                            continue;
                        }
                        let _e6334 = global_5.member[(_e6277 + 4i)];
                        let _e6335 = bitcast<vec4<f32>>(_e6334);
                        let _e6339 = global_5.member[(_e6277 + 5i)];
                        let _e6340 = bitcast<vec4<f32>>(_e6339);
                        let _e6344 = vec3<f32>(dot(_e6292, _e6267), dot(_e6296, _e6267), dot(_e6300, _e6267));
                        if (_e6335.w > 0.5f) {
                            let _e6347 = _e6335.xyz;
                            let _e6349 = -(_e6347);
                            let _e6350 = clamp(_e6304, _e6349, _e6347);
                            let _e6354 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6344));
                            let _e6358 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6349, _e6347, step(vec3<f32>(0f, 0f, 0f), _e6344)) - _e6350) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6344, _e6354)), _e6354);
                            let _e6367 = ((_e6350 + (_e6344 * max(min(_e6358.x, min(_e6358.y, _e6358.z)), 0f))) - _e6340.xyz);
                            if (dot(_e6367, _e6367) > 0.000000000001f) {
                                phi_25735_ = normalize(_e6367);
                            } else {
                                phi_25735_ = _e6344;
                            }
                            let _e6372 = phi_25735_;
                            phi_25736_ = _e6372;
                        } else {
                            phi_25736_ = _e6344;
                        }
                        let _e6374 = phi_25736_;
                        let _e6379 = global_5.member[(_e6277 + 6i)][0u];
                        let _e6380 = bitcast<i32>(_e6379);
                        let _e6391 = vec2<f32>(((atan2(_e6374.x, -(_e6374.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6374.y, -1f, 1f)) * 0.31830987f));
                        let _e6392 = (_e4350 * 5f);
                        let _e6394 = min(i32(_e6392), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6396 = local_8[_e6394];
                        let _e6398 = (_e6380 + _e6396.x);
                        let _e6402 = ((_e6391 * vec2<f32>(_e6396.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6403 = floor(_e6402);
                        let _e6404 = (_e6402 - _e6403);
                        let _e6406 = i32(_e6403.x);
                        let _e6408 = i32(_e6403.y);
                        phi_25737_ = _e6406;
                        if (_e6406 < 0i) {
                            phi_25737_ = (_e6406 + _e6396.y);
                        }
                        let _e6413 = phi_25737_;
                        phi_25738_ = _e6413;
                        if (_e6413 >= _e6396.y) {
                            phi_25738_ = (_e6413 - _e6396.y);
                        }
                        let _e6418 = phi_25738_;
                        let _e6419 = (_e6418 + 1i);
                        let _e6421 = select(_e6419, 0i, (_e6419 == _e6396.y));
                        let _e6428 = (_e6398 + (max(_e6408, 0i) * _e6396.y));
                        let _e6429 = (_e6428 + _e6418);
                        let _e6434 = global_5.member[(_e6429 >> bitcast<u32>(1i))];
                        if ((_e6429 & 1i) == 0i) {
                            phi_25744_ = _e6434.xy;
                        } else {
                            phi_25744_ = _e6434.zw;
                        }
                        let _e6440 = phi_25744_;
                        let _e6442 = unpack2x16float(_e6440.x);
                        let _e6449 = (_e6428 + _e6421);
                        let _e6454 = global_5.member[(_e6449 >> bitcast<u32>(1i))];
                        if ((_e6449 & 1i) == 0i) {
                            phi_25746_ = _e6454.xy;
                        } else {
                            phi_25746_ = _e6454.zw;
                        }
                        let _e6460 = phi_25746_;
                        let _e6462 = unpack2x16float(_e6460.x);
                        let _e6470 = (_e6398 + (min((_e6408 + 1i), (_e6396.z - 1i)) * _e6396.y));
                        let _e6471 = (_e6470 + _e6418);
                        let _e6476 = global_5.member[(_e6471 >> bitcast<u32>(1i))];
                        if ((_e6471 & 1i) == 0i) {
                            phi_25749_ = _e6476.xy;
                        } else {
                            phi_25749_ = _e6476.zw;
                        }
                        let _e6482 = phi_25749_;
                        let _e6484 = unpack2x16float(_e6482.x);
                        let _e6491 = (_e6470 + _e6421);
                        let _e6496 = global_5.member[(_e6491 >> bitcast<u32>(1i))];
                        if ((_e6491 & 1i) == 0i) {
                            phi_25750_ = _e6496.xy;
                        } else {
                            phi_25750_ = _e6496.zw;
                        }
                        let _e6502 = phi_25750_;
                        let _e6504 = unpack2x16float(_e6502.x);
                        let _e6512 = vec3(_e6404.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6520 = local_7[(_e6394 + 1i)];
                        let _e6522 = (_e6380 + _e6520.x);
                        let _e6526 = ((_e6391 * vec2<f32>(_e6520.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6527 = floor(_e6526);
                        let _e6528 = (_e6526 - _e6527);
                        let _e6530 = i32(_e6527.x);
                        let _e6532 = i32(_e6527.y);
                        phi_25751_ = _e6530;
                        if (_e6530 < 0i) {
                            phi_25751_ = (_e6530 + _e6520.y);
                        }
                        let _e6537 = phi_25751_;
                        phi_25752_ = _e6537;
                        if (_e6537 >= _e6520.y) {
                            phi_25752_ = (_e6537 - _e6520.y);
                        }
                        let _e6542 = phi_25752_;
                        let _e6543 = (_e6542 + 1i);
                        let _e6545 = select(_e6543, 0i, (_e6543 == _e6520.y));
                        let _e6552 = (_e6522 + (max(_e6532, 0i) * _e6520.y));
                        let _e6553 = (_e6552 + _e6542);
                        let _e6558 = global_5.member[(_e6553 >> bitcast<u32>(1i))];
                        if ((_e6553 & 1i) == 0i) {
                            phi_25758_ = _e6558.xy;
                        } else {
                            phi_25758_ = _e6558.zw;
                        }
                        let _e6564 = phi_25758_;
                        let _e6566 = unpack2x16float(_e6564.x);
                        let _e6573 = (_e6552 + _e6545);
                        let _e6578 = global_5.member[(_e6573 >> bitcast<u32>(1i))];
                        if ((_e6573 & 1i) == 0i) {
                            phi_25760_ = _e6578.xy;
                        } else {
                            phi_25760_ = _e6578.zw;
                        }
                        let _e6584 = phi_25760_;
                        let _e6586 = unpack2x16float(_e6584.x);
                        let _e6594 = (_e6522 + (min((_e6532 + 1i), (_e6520.z - 1i)) * _e6520.y));
                        let _e6595 = (_e6594 + _e6542);
                        let _e6600 = global_5.member[(_e6595 >> bitcast<u32>(1i))];
                        if ((_e6595 & 1i) == 0i) {
                            phi_25763_ = _e6600.xy;
                        } else {
                            phi_25763_ = _e6600.zw;
                        }
                        let _e6606 = phi_25763_;
                        let _e6608 = unpack2x16float(_e6606.x);
                        let _e6615 = (_e6594 + _e6545);
                        let _e6620 = global_5.member[(_e6615 >> bitcast<u32>(1i))];
                        if ((_e6615 & 1i) == 0i) {
                            phi_25764_ = _e6620.xy;
                        } else {
                            phi_25764_ = _e6620.zw;
                        }
                        let _e6626 = phi_25764_;
                        let _e6628 = unpack2x16float(_e6626.x);
                        let _e6636 = vec3(_e6528.x);
                        let _e6649 = (_e6329 * (1f - _e6272));
                        phi_26567_ = (_e6270 + ((mix(mix(mix(vec3<f32>(_e6442.x, _e6442.y, unpack2x16float(_e6440.y).x), vec3<f32>(_e6462.x, _e6462.y, unpack2x16float(_e6460.y).x), _e6512), mix(vec3<f32>(_e6484.x, _e6484.y, unpack2x16float(_e6482.y).x), vec3<f32>(_e6504.x, _e6504.y, unpack2x16float(_e6502.y).x), _e6512), vec3(_e6404.y)), mix(mix(vec3<f32>(_e6566.x, _e6566.y, unpack2x16float(_e6564.y).x), vec3<f32>(_e6586.x, _e6586.y, unpack2x16float(_e6584.y).x), _e6636), mix(vec3<f32>(_e6608.x, _e6608.y, unpack2x16float(_e6606.y).x), vec3<f32>(_e6628.x, _e6628.y, unpack2x16float(_e6626.y).x), _e6636), vec3(_e6528.y)), vec3((_e6392 - f32(_e6394)))) * _e6340.w) * _e6649));
                        phi_26566_ = (_e6272 + _e6649);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6654 = phi_26567_;
                        let _e6656 = phi_26566_;
                        phi_25799_ = _e6654;
                        phi_25733_ = _e6656;
                        phi_25732_ = (_e6274 + 1i);
                    }
                }
                let _e6659 = local_67;
                let _e6663 = local_68;
                let _e6664 = (_e6663 + (_e6265 * (1f - _e6659)));
                phi_5443_ = _e2080;
                if _e2080 {
                    let _e6667 = global.member_33[2u];
                    phi_5443_ = (_e6667 > 0.5f);
                }
                let _e6670 = phi_5443_;
                phi_25909_ = _e6664;
                if _e6670 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6673 = global.member_31;
                            let _e6674 = _e6673.xyz;
                            let _e6677 = global.member_33[0u];
                            let _e6682 = global.member_31[3u];
                            let _e6691 = global.member_32[1u];
                            let _e6697 = global.member_32[0u];
                            let _e6700 = (((_e6697 * (1f - smoothstep((_e6677 * 0.5f), _e6677, abs((dot(_e6674, _e1285) - _e6682))))) * smoothstep(0.5f, 0.9f, dot(_e1292, _e6674))) * (1f - smoothstep((_e6691 * 0.5f), _e6691, _e4350)));
                            if (_e6700 <= 0f) {
                                phi_25875_ = _e6664;
                                break;
                            }
                            let _e6707 = global.member_32[3u];
                            let _e6709 = (_e1285 + ((_e1277 - (_e6674 * dot(_e1277, _e6674))) * _e6707));
                            let _e6711 = global.member_30;
                            let _e6716 = (_e6711 * vec4<f32>(_e6709.x, _e6709.y, _e6709.z, 1f));
                            let _e6728 = global.member_32[2u];
                            phi_25874_ = 0f;
                            phi_25873_ = vec3<f32>(0f, 0f, 0f);
                            phi_25872_ = 0i;
                            loop {
                                let _e6731 = phi_25874_;
                                let _e6733 = phi_25873_;
                                let _e6735 = phi_25872_;
                                local_69 = _e6733;
                                local_70 = _e6731;
                                if (_e6735 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6737 = f32(_e6735);
                                    let _e6742 = (_e6737 * 2.3999631f);
                                    let _e6746 = global.member_33[1u];
                                    let _e6751 = ((((vec2<f32>(_e6716.x, -(_e6716.y)) / vec2(_e6716.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6742) * _e6746), sin(_e6742)) * (sqrt(((_e6737 + 0.5f) * 0.083333336f)) * (_e6728 * _e4350))));
                                    let _e6753 = min(_e6751, (vec2<f32>(1f, 1f) - _e6751));
                                    let _e6757 = smoothstep(0f, 0.04f, min(_e6753.x, _e6753.y));
                                    let _e6759 = textureSampleLevel(global_24, global_7, clamp(_e6751, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6760 = _e6759.xyz;
                                    phi_25874_ = (_e6731 + (_e6759.w * _e6757));
                                    phi_25873_ = (_e6733 + ((_e6760 / (vec3<f32>(1f, 1f, 1f) - min(_e6760, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6757));
                                    phi_25872_ = (_e6735 + 1i);
                                }
                            }
                            let _e6771 = local_69;
                            let _e6774 = local_70;
                            phi_25875_ = mix(_e6664, ((_e6771 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6664 * (1f - (_e6774 * 0.083333336f)))), vec3(_e6700));
                            break;
                        }
                    }
                    let _e6782 = phi_25875_;
                    phi_25909_ = _e6782;
                }
                let _e6784 = phi_25909_;
                phi_25908_ = _e6784;
            }
            let _e6786 = phi_25908_;
            phi_26167_ = (_e4815 + (((_e4810 * (_e6100 - _e4679)) + (_e4808 * (_e6786 - _e4803))) * _e2166));
        }
        let _e6795 = phi_26167_;
        let _e6798 = global.member_13[3u];
        phi_26245_ = _e6795;
        if (_e6798 > 0.5f) {
            let _e6801 = global.member_11;
            let _e6806 = global.member_11[3u];
            let _e6808 = global_3;
            let _e6809 = _e6808.xy;
            let _e6811 = global.member_12;
            let _e6816 = global.member_13;
            let _e6819 = clamp(floor((_e6809 * _e6811.xy)), vec2<f32>(0f, 0f), (_e6816.xy - vec2<f32>(1f, 1f)));
            let _e6824 = global.member_12[2u];
            let _e6828 = global.member_12[3u];
            let _e6833 = global.member_13[2u];
            let _e6838 = global.member_13[1u];
            let _e6844 = global.member_13[0u];
            let _e6848 = u32(((((clamp(floor(((log2(max((dot(_e6801.xyz, _e1285) + _e6806), 0.000001f)) * _e6824) + _e6828)), 0f, (_e6833 - 1f)) * _e6838) + _e6819.y) * _e6844) + _e6819.x));
            let _e6855 = global_22.member[(_e6848 >> bitcast<u32>(2i))][(_e6848 & 3u)];
            let _e6856 = (_e6855 & 65535u);
            phi_26166_ = _e6795;
            phi_26010_ = _e6856;
            loop {
                let _e6860 = phi_26166_;
                let _e6862 = phi_26010_;
                local_93 = _e6860;
                if (_e6862 < (_e6856 + (_e6855 >> bitcast<u32>(16i)))) {
                    let _e6865 = (_e6862 / 3u);
                    let _e6872 = global_23.member[(_e6865 >> bitcast<u32>(2i))][(_e6865 & 3u)];
                    let _e6878 = ((_e6872 >> bitcast<u32>(((_e6862 - (_e6865 * 3u)) * 10u))) & 1023u);
                    let _e6881 = global_18.member[_e6878];
                    let _e6883 = (_e6881.xyz - _e1285);
                    let _e6884 = dot(_e6883, _e6883);
                    let _e6886 = (_e6884 * _e6881.w);
                    let _e6889 = clamp((1f - (_e6886 * _e6886)), 0f, 1f);
                    let _e6892 = (_e6883 * inverseSqrt(max(_e6884, 0.00000001f)));
                    let _e6895 = global_20.member[_e6878];
                    let _e6898 = global_21.member[_e6878];
                    let _e6906 = clamp(((dot(-(_e6892), _e6898.xyz) * _e6895.w) + _e6898.w), 0f, 1f);
                    let _e6913 = (_e6895.xyz * ((((_e6889 * _e6889) * _e6906) * _e6906) / max(_e6884, 0.0001f)));
                    phi_26164_ = _e6913;
                    if _e1295 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6917 = global.member_21[2u];
                                let _e6918 = u32(_e6917);
                                if (_e6878 < _e6918) {
                                    let _e6922 = global.member_26[_e6878];
                                    let _e6925 = global.member_15[_e6878];
                                    let _e6934 = (_e6922.z * max((_e6925 * vec4<f32>(_e1285.x, _e1285.y, _e1285.z, 1f)).w, 0f));
                                    let _e6937 = global.member_25[0u];
                                    let _e6943 = global.member_25[1u];
                                    let _e6946 = ((_e1285 + (_e1292 * (_e6934 * _e6937))) + (_e6892 * (_e6934 * _e6943)));
                                    let _e6951 = (_e6925 * vec4<f32>(_e6946.x, _e6946.y, _e6946.z, 1f));
                                    if (_e6951.w <= 0f) {
                                        phi_26047_ = 1f;
                                        break;
                                    }
                                    let _e6956 = (_e6951.xyz / vec3(_e6951.w));
                                    let _e6958 = (_e6956.x < 0f);
                                    phi_18481_ = _e6958;
                                    if !(_e6958) {
                                        phi_18481_ = (_e6956.x > 1f);
                                    }
                                    let _e6962 = phi_18481_;
                                    phi_18488_ = _e6962;
                                    if !(_e6962) {
                                        phi_18488_ = (_e6956.y < 0f);
                                    }
                                    let _e6967 = phi_18488_;
                                    phi_18495_ = _e6967;
                                    if !(_e6967) {
                                        phi_18495_ = (_e6956.y > 1f);
                                    }
                                    let _e6972 = phi_18495_;
                                    phi_18502_ = _e6972;
                                    if !(_e6972) {
                                        phi_18502_ = (_e6956.z > 1f);
                                    }
                                    let _e6977 = phi_18502_;
                                    if _e6977 {
                                        phi_26047_ = 1f;
                                        break;
                                    }
                                    let _e6980 = _e6922.xy;
                                    let _e6982 = global.member_23;
                                    let _e6983 = _e6982.zw;
                                    let _e6986 = global.member_25[3u];
                                    let _e6988 = (_e6980 + (_e6956.xy * _e6983));
                                    let _e6990 = global.member_22;
                                    let _e6991 = _e6990.xy;
                                    let _e6992 = (_e6991 * 0.5f);
                                    let _e6993 = (_e6980 + _e6992);
                                    let _e6995 = ((_e6980 + _e6983) - _e6992);
                                    let _e7000 = vec4<f32>(_e6993.x, _e6993.y, _e6995.x, _e6995.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7004 = global.member_25[2u];
                                            let _e7005 = i32(_e7004);
                                            if (_e7005 > 0i) {
                                                let _e7010 = global.member_10[3u];
                                                let _e7018 = (fract((52.982918f * fract(dot((_e6809 + vec2((5.588238f * _e7010))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26046_ = vec2<f32>(cos(_e7018), sin(_e7018));
                                                phi_26044_ = 0f;
                                                phi_26043_ = 0f;
                                                phi_26042_ = 0i;
                                                loop {
                                                    let _e7025 = phi_26046_;
                                                    let _e7027 = phi_26044_;
                                                    let _e7029 = phi_26043_;
                                                    let _e7031 = phi_26042_;
                                                    local_71 = _e7029;
                                                    local_72 = _e7027;
                                                    if (_e7031 < _e7005) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7035 = ((f32(_e7031) + 0.5f) * (1f / f32(_e7005)));
                                                        let _e7039 = (1f - (0.5f * _e7035));
                                                        let _e7044 = clamp((_e6988 + ((_e7025 * sqrt(_e7035)) * (_e6991 * _e6986))), _e7000.xy, _e7000.zw);
                                                        let _e7049 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7044.x, _e7044.y, _e6956.z).xy, _e6956.z);
                                                        phi_26046_ = vec2<f32>(((_e7025.x * -0.7373688f) - (_e7025.y * 0.6754903f)), ((_e7025.x * 0.6754903f) + (_e7025.y * -0.7373688f)));
                                                        phi_26044_ = (_e7027 + _e7039);
                                                        phi_26043_ = (_e7029 + (_e7039 * _e7049));
                                                        phi_26042_ = (_e7031 + 1i);
                                                    }
                                                }
                                                let _e7064 = local_71;
                                                let _e7066 = local_72;
                                                phi_26045_ = (_e7064 / _e7066);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7071 = global.member_22[2u];
                                                    let _e7072 = i32(_e7071);
                                                    if (_e7072 <= 0i) {
                                                        let _e7076 = clamp(_e6988, _e7000.xy, _e7000.zw);
                                                        let _e7081 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7076.x, _e7076.y, _e6956.z).xy, _e6956.z);
                                                        phi_26041_ = _e7081;
                                                        break;
                                                    }
                                                    let _e7083 = ((_e6988 / _e6991) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7084 = floor(_e7083);
                                                    let _e7085 = (_e7083 - _e7084);
                                                    let _e7087 = (_e7072 == 1i);
                                                    if _e7087 {
                                                        let _e7088 = (_e7085 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7088);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7088);
                                                        let _e7094 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7085) / _e7094) - vec2<f32>(1f, 1f));
                                                        let _e7098 = local_3[1i];
                                                        local_4[1i] = ((_e7085 / _e7098) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7102 = (_e7085 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7102);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7102);
                                                        let _e7110 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7085 * 2f)) / _e7110) - vec2<f32>(2f, 2f));
                                                        let _e7115 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7085) / _e7115);
                                                        let _e7118 = local_3[2i];
                                                        local_4[2i] = ((_e7085 / _e7118) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7123 = select(3i, 2i, _e7087);
                                                    phi_26034_ = 0f;
                                                    phi_26031_ = 0i;
                                                    loop {
                                                        let _e7125 = phi_26034_;
                                                        let _e7127 = phi_26031_;
                                                        local_73 = _e7125;
                                                        if (_e7127 < _e7123) {
                                                            phi_26040_ = _e7125;
                                                            phi_26037_ = 0i;
                                                            loop {
                                                                let _e7130 = phi_26040_;
                                                                let _e7132 = phi_26037_;
                                                                local_91 = _e7130;
                                                                if (_e7132 < _e7123) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7136 = local_4[_e7132][0u];
                                                                    let _e7139 = local_4[_e7127][1u];
                                                                    let _e7145 = clamp((_e6991 * ((_e7084 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7136, _e7139))), _e7000.xy, _e7000.zw);
                                                                    let _e7148 = local_3[_e7132][0u];
                                                                    let _e7151 = local_3[_e7127][1u];
                                                                    let _e7157 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7145.x, _e7145.y, _e6956.z).xy, _e6956.z);
                                                                    phi_26040_ = (_e7130 + ((_e7148 * _e7151) * _e7157));
                                                                    phi_26037_ = (_e7132 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9267 = local_91;
                                                            phi_26034_ = _e9267;
                                                            phi_26031_ = (_e7127 + 1i);
                                                        }
                                                    }
                                                    let _e7163 = local_73;
                                                    phi_26041_ = (_e7163 * select(0.0069444445f, 0.0625f, _e7087));
                                                    break;
                                                }
                                            }
                                            let _e7166 = phi_26041_;
                                            phi_26045_ = _e7166;
                                            break;
                                        }
                                    }
                                    let _e7168 = phi_26045_;
                                    phi_26047_ = _e7168;
                                    break;
                                }
                                let _e7169 = (_e6878 - _e6918);
                                let _e7172 = global.member_21[3u];
                                if (_e7169 >= u32(_e7172)) {
                                    phi_26047_ = 1f;
                                    break;
                                }
                                let _e7177 = global.member_27[_e7169];
                                let _e7180 = global.member_28[_e7169];
                                let _e7182 = _e7177.xyz;
                                let _e7185 = (_e7177.w * length((_e1285 - _e7182)));
                                let _e7188 = global.member_25[0u];
                                let _e7194 = global.member_25[1u];
                                let _e7198 = (((_e1285 + (_e1292 * (_e7185 * _e7188))) + (_e6892 * (_e7185 * _e7194))) - _e7182);
                                let _e7199 = abs(_e7198);
                                let _e7202 = (_e7199.x >= _e7199.y);
                                phi_18574_ = _e7202;
                                if _e7202 {
                                    phi_18574_ = (_e7199.x >= _e7199.z);
                                }
                                let _e7206 = phi_18574_;
                                if _e7206 {
                                    phi_26013_ = select(1i, 0i, (_e7198.x > 0f));
                                    phi_26011_ = _e7199.x;
                                } else {
                                    let _e7211 = (_e7199.y >= _e7199.z);
                                    if _e7211 {
                                        phi_26014_ = select(3i, 2i, (_e7198.y > 0f));
                                    } else {
                                        phi_26014_ = select(5i, 4i, (_e7198.z > 0f));
                                    }
                                    let _e7219 = phi_26014_;
                                    phi_26013_ = _e7219;
                                    phi_26011_ = select(_e7199.z, _e7199.y, _e7211);
                                }
                                let _e7222 = phi_26013_;
                                let _e7224 = phi_26011_;
                                if (_e7224 <= 0f) {
                                    phi_26047_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7227 = local_5[_e7222];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7230 = local_6[_e7222];
                                let _e7235 = global.member_24[2u];
                                let _e7238 = (vec2<f32>(dot(_e7198, _e7227), dot(_e7198, _e7230)) / vec2((_e7224 * _e7235)));
                                let _e7242 = (_e7180.z + (_e7180.w / _e7224));
                                if (_e7242 > 1f) {
                                    phi_26047_ = 1f;
                                    break;
                                }
                                let _e7257 = global.member_24;
                                let _e7258 = _e7257.xy;
                                let _e7260 = (_e7180.xy + (vec2<f32>(f32((_e7222 - (i32(floor((f32(_e7222) / f32(3i)))) * 3i))), f32((_e7222 / 3i))) * _e7258));
                                let _e7270 = global.member_25[3u];
                                let _e7272 = (_e7260 + (vec2<f32>((0.5f + (0.5f * _e7238.x)), (0.5f - (0.5f * _e7238.y))) * _e7258));
                                let _e7274 = global.member_22;
                                let _e7275 = _e7274.xy;
                                let _e7276 = (_e7275 * 0.5f);
                                let _e7277 = (_e7260 + _e7276);
                                let _e7279 = ((_e7260 + _e7258) - _e7276);
                                let _e7284 = vec4<f32>(_e7277.x, _e7277.y, _e7279.x, _e7279.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7288 = global.member_25[2u];
                                        let _e7289 = i32(_e7288);
                                        if (_e7289 > 0i) {
                                            let _e7294 = global.member_10[3u];
                                            let _e7302 = (fract((52.982918f * fract(dot((_e6809 + vec2((5.588238f * _e7294))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26030_ = vec2<f32>(cos(_e7302), sin(_e7302));
                                            phi_26028_ = 0f;
                                            phi_26027_ = 0f;
                                            phi_26026_ = 0i;
                                            loop {
                                                let _e7309 = phi_26030_;
                                                let _e7311 = phi_26028_;
                                                let _e7313 = phi_26027_;
                                                let _e7315 = phi_26026_;
                                                local_74 = _e7313;
                                                local_75 = _e7311;
                                                if (_e7315 < _e7289) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7319 = ((f32(_e7315) + 0.5f) * (1f / f32(_e7289)));
                                                    let _e7323 = (1f - (0.5f * _e7319));
                                                    let _e7328 = clamp((_e7272 + ((_e7309 * sqrt(_e7319)) * (_e7275 * _e7270))), _e7284.xy, _e7284.zw);
                                                    let _e7333 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7328.x, _e7328.y, _e7242).xy, _e7242);
                                                    phi_26030_ = vec2<f32>(((_e7309.x * -0.7373688f) - (_e7309.y * 0.6754903f)), ((_e7309.x * 0.6754903f) + (_e7309.y * -0.7373688f)));
                                                    phi_26028_ = (_e7311 + _e7323);
                                                    phi_26027_ = (_e7313 + (_e7323 * _e7333));
                                                    phi_26026_ = (_e7315 + 1i);
                                                }
                                            }
                                            let _e7348 = local_74;
                                            let _e7350 = local_75;
                                            phi_26029_ = (_e7348 / _e7350);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7355 = global.member_22[2u];
                                                let _e7356 = i32(_e7355);
                                                if (_e7356 <= 0i) {
                                                    let _e7360 = clamp(_e7272, _e7284.xy, _e7284.zw);
                                                    let _e7365 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7360.x, _e7360.y, _e7242).xy, _e7242);
                                                    phi_26025_ = _e7365;
                                                    break;
                                                }
                                                let _e7367 = ((_e7272 / _e7275) + vec2<f32>(0.5f, 0.5f));
                                                let _e7368 = floor(_e7367);
                                                let _e7369 = (_e7367 - _e7368);
                                                let _e7371 = (_e7356 == 1i);
                                                if _e7371 {
                                                    let _e7372 = (_e7369 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7372);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7372);
                                                    let _e7378 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7369) / _e7378) - vec2<f32>(1f, 1f));
                                                    let _e7382 = local_1[1i];
                                                    local_2[1i] = ((_e7369 / _e7382) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7386 = (_e7369 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7386);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7386);
                                                    let _e7394 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7369 * 2f)) / _e7394) - vec2<f32>(2f, 2f));
                                                    let _e7399 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7369) / _e7399);
                                                    let _e7402 = local_1[2i];
                                                    local_2[2i] = ((_e7369 / _e7402) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7407 = select(3i, 2i, _e7371);
                                                phi_26018_ = 0f;
                                                phi_26015_ = 0i;
                                                loop {
                                                    let _e7409 = phi_26018_;
                                                    let _e7411 = phi_26015_;
                                                    local_76 = _e7409;
                                                    if (_e7411 < _e7407) {
                                                        phi_26024_ = _e7409;
                                                        phi_26021_ = 0i;
                                                        loop {
                                                            let _e7414 = phi_26024_;
                                                            let _e7416 = phi_26021_;
                                                            local_92 = _e7414;
                                                            if (_e7416 < _e7407) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e7420 = local_2[_e7416][0u];
                                                                let _e7423 = local_2[_e7411][1u];
                                                                let _e7429 = clamp((_e7275 * ((_e7368 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7420, _e7423))), _e7284.xy, _e7284.zw);
                                                                let _e7432 = local_1[_e7416][0u];
                                                                let _e7435 = local_1[_e7411][1u];
                                                                let _e7441 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7429.x, _e7429.y, _e7242).xy, _e7242);
                                                                phi_26024_ = (_e7414 + ((_e7432 * _e7435) * _e7441));
                                                                phi_26021_ = (_e7416 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9286 = local_92;
                                                        phi_26018_ = _e9286;
                                                        phi_26015_ = (_e7411 + 1i);
                                                    }
                                                }
                                                let _e7447 = local_76;
                                                phi_26025_ = (_e7447 * select(0.0069444445f, 0.0625f, _e7371));
                                                break;
                                            }
                                        }
                                        let _e7450 = phi_26025_;
                                        phi_26029_ = _e7450;
                                        break;
                                    }
                                }
                                let _e7452 = phi_26029_;
                                phi_26047_ = _e7452;
                                break;
                            }
                        }
                        let _e7454 = phi_26047_;
                        phi_26164_ = (_e6913 * _e7454);
                    }
                    let _e7457 = phi_26164_;
                    let _e7459 = normalize((_e6892 + _e1287));
                    let _e7461 = clamp(dot(_e1277, _e6892), 0f, 1f);
                    let _e7463 = clamp(dot(_e1277, _e7459), 0f, 1f);
                    let _e7469 = (_e4355 + (_e4392 * pow((1f - clamp(dot(_e1287, _e7459), 0f, 1f)), 5f)));
                    let _e7472 = (((_e7463 * _e7463) * _e4397) + 1f);
                    local_90 = (_e6860 + (((((vec3<f32>(1f, 1f, 1f) - _e7469) * _e4353) + ((_e7469 * ((_e4395 / ((3.1415927f * _e7472) * _e7472)) * (0.5f / max(((_e7461 * _e4407) + (_e4387 * sqrt((((_e7461 * _e7461) * _e4404) + _e4395)))), 0.00001f)))) * 3.1415927f)) * _e7461) * _e7457));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9253 = local_90;
                    phi_26166_ = _e9253;
                    phi_26010_ = (_e6862 + bitcast<u32>(1i));
                }
            }
            let _e9297 = local_93;
            phi_26245_ = _e9297;
        }
        let _e7497 = phi_26245_;
        phi_26241_ = _e7497;
    }
    let _e7499 = phi_26241_;
    let _e7502 = global_10.member_1[1u];
    let _e7506 = global_10.member_5;
    let _e7508 = textureSample(global_31, global_7, _e308);
    let _e7511 = global_29;
    let _e7517 = -(length(_e1286));
    let _e7520 = global.member_7[3u];
    let _e7526 = global.member_9[3u];
    phi_26331_ = (1f - exp((_e7517 * _e7520)));
    if (_e7526 != 0f) {
        let _e7530 = (_e7526 * (_e1285 - _e1284).y);
        if (abs(_e7530) < 0.0001f) {
            phi_26328_ = (1f - (0.5f * _e7530));
        } else {
            phi_26328_ = ((1f - exp(min(-(_e7530), 60f))) / _e7530);
        }
        let _e7541 = phi_26328_;
        let _e7545 = global.member_6[1u];
        let _e7548 = global.member_6[3u];
        phi_26331_ = (1f - exp(((_e7517 * (_e7520 * exp(min((-(_e7526) * (_e7545 - _e7548)), 30f)))) * _e7541)));
    }
    let _e7559 = phi_26331_;
    let _e7561 = global.member_7;
    let _e7567 = global.member_34[2u];
    phi_26382_ = mix((mix(_e7499, _e2072, vec3(_e7502)) + ((_e7506.xyz * _e7508.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7511.yzw))), _e7561.xyz, vec3(_e7559));
    if (_e7567 > 0.5f) {
        let _e7571 = global.member_29[0u];
        if (_e7571 > 0.5f) {
            let _e7574 = global.member_29;
            let _e7581 = ((_e7574.z * _e1277.x) - (_e7574.w * _e1277.z));
            let _e7585 = ((_e7574.w * _e1277.x) + (_e7574.z * _e1277.z));
            let _e7589 = (1.092548f * _e7581);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1277.y), (0.488603f * _e7585), (0.488603f * _e7581), (_e7589 * _e1277.y), ((1.092548f * _e1277.y) * _e7585), (0.315392f * (((3f * _e7585) * _e7585) - 1f)), (_e7589 * _e7585), (0.546274f * ((_e7581 * _e7581) - (_e1277.y * _e1277.y))));
            phi_26341_ = vec3<f32>(0f, 0f, 0f);
            phi_26340_ = 0i;
            loop {
                let _e7604 = phi_26341_;
                let _e7606 = phi_26340_;
                local_77 = _e7604;
                if (_e7606 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7610 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e7606, 0i)), 0i);
                    let _e7613 = local[_e7606];
                    phi_26341_ = (_e7604 + (_e7610.xyz * _e7613));
                    phi_26340_ = (_e7606 + 1i);
                }
            }
            let _e7618 = local_77;
            let _e7622 = global.member_29[1u];
            phi_26342_ = (max(_e7618, vec3<f32>(0f, 0f, 0f)) * _e7622);
        } else {
            let _e7625 = global.member_9;
            let _e7628 = global.member_8;
            let _e7637 = global.member_8[3u];
            phi_26342_ = (mix(_e7625.xyz, _e7628.xyz, vec3(((_e1277.y * 0.5f) + 0.5f))) * _e7637);
        }
        let _e7640 = phi_26342_;
        let _e7643 = global.member_34[1u];
        phi_26347_ = _e7640;
        if (_e7643 > 0.5f) {
            let _e7648 = global.member_34[0u];
            phi_26346_ = _e7640;
            phi_26345_ = 0i;
            loop {
                let _e7651 = phi_26346_;
                let _e7653 = phi_26345_;
                local_94 = _e7651;
                if (_e7653 < i32(_e7643)) {
                    let _e7656 = (8i * (i32(_e7648) + _e7653));
                    let _e7660 = global_5.member[(_e7656 + 3i)];
                    let _e7661 = bitcast<vec4<f32>>(_e7660);
                    let _e7664 = global_5.member[_e7656];
                    let _e7665 = bitcast<vec4<f32>>(_e7664);
                    let _e7669 = global_5.member[(_e7656 + 1i)];
                    let _e7670 = bitcast<vec4<f32>>(_e7669);
                    let _e7674 = global_5.member[(_e7656 + 2i)];
                    let _e7675 = bitcast<vec4<f32>>(_e7674);
                    let _e7676 = _e7665.xyz;
                    let _e7680 = _e7670.xyz;
                    let _e7684 = _e7675.xyz;
                    let _e7688 = vec3<f32>((dot(_e7676, _e1285) + _e7665.w), (dot(_e7680, _e1285) + _e7670.w), (dot(_e7684, _e1285) + _e7675.w));
                    let _e7689 = _e7661.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7693 = (_e7689 - abs(_e7688));
                            let _e7698 = min(_e7693.x, min(_e7693.y, _e7693.z));
                            if (_e7698 <= 0f) {
                                phi_26385_ = 0f;
                                break;
                            }
                            if (_e7661.w <= 0f) {
                                phi_26385_ = 1f;
                                break;
                            }
                            let _e7702 = min((_e7698 / _e7661.w), 1f);
                            phi_26385_ = ((_e7702 * _e7702) * (3f - (2f * _e7702)));
                            break;
                        }
                    }
                    let _e7708 = phi_26385_;
                    if (_e7708 <= 0f) {
                        phi_26596_ = _e7651;
                        continue;
                    }
                    let _e7713 = global_5.member[(_e7656 + 4i)];
                    let _e7715 = bitcast<vec4<f32>>(_e7713).xyz;
                    let _e7719 = global_5.member[(_e7656 + 5i)];
                    let _e7720 = bitcast<vec4<f32>>(_e7719);
                    let _e7725 = global_5.member[(_e7656 + 6i)][0u];
                    let _e7726 = bitcast<i32>(_e7725);
                    let _e7727 = dot(_e7676, _e1277);
                    let _e7728 = dot(_e7680, _e1277);
                    let _e7729 = dot(_e7684, _e1277);
                    let _e7730 = vec3<f32>(_e7727, _e7728, _e7729);
                    let _e7736 = ((_e1285 + (_e1277 * _e7720.x)) + (_e1287 * _e7720.y));
                    let _e7751 = clamp(((((vec3<f32>((dot(_e7676, _e7736) + _e7665.w), (dot(_e7680, _e7736) + _e7670.w), (dot(_e7684, _e7736) + _e7675.w)) + _e7689) / max((_e7689 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7715) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7715 - vec3<f32>(1f, 1f, 1f)));
                    let _e7752 = vec3<i32>(_e7715);
                    let _e7756 = min(vec3<i32>(_e7751), max((_e7752 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7758 = (_e7751 - vec3<f32>(_e7756));
                    let _e7759 = (0.488603f * _e7728);
                    let _e7760 = (0.488603f * _e7729);
                    let _e7761 = (0.488603f * _e7727);
                    let _e7762 = (1.092548f * _e7727);
                    let _e7763 = (_e7762 * _e7728);
                    let _e7765 = ((1.092548f * _e7728) * _e7729);
                    let _e7769 = (0.315392f * (((3f * _e7729) * _e7729) - 1f));
                    let _e7770 = (_e7762 * _e7729);
                    let _e7774 = (0.546274f * ((_e7727 * _e7727) - (_e7728 * _e7728)));
                    let _e7775 = (_e7752 - vec3<i32>(1i, 1i, 1i));
                    let _e7776 = min(_e7756, _e7775);
                    let _e7787 = (_e7726 + ((_e7776.x + (_e7752.x * (_e7776.y + (_e7752.y * _e7776.z)))) * 4i));
                    let _e7788 = (vec3<f32>(1f, 1f, 1f) - _e7758);
                    let _e7795 = ((((((vec3<f32>(_e7776) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7715) * _e7689) * 2f) - _e7689) - _e7688);
                    let _e7801 = (dot((_e7795 * inverseSqrt(max(dot(_e7795, _e7795), 0.0000000001f))), _e7730) + 1f);
                    let _e7804 = (_e7788.x * _e7788.y);
                    let _e7811 = (_e7787 + 3i);
                    let _e7815 = global_5.member[_e7811][1u];
                    let _e7820 = (((_e7804 * _e7788.z) * ((0.25f * (_e7801 * _e7801)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7815).y > 0.5f)));
                    let _e7823 = global_5.member[_e7787];
                    let _e7827 = global_5.member[(_e7787 + 1i)];
                    let _e7831 = global_5.member[(_e7787 + 2i)];
                    let _e7834 = global_5.member[_e7811];
                    let _e7836 = unpack2x16float(_e7823.x);
                    let _e7838 = unpack2x16float(_e7823.y);
                    let _e7840 = unpack2x16float(_e7823.z);
                    let _e7842 = unpack2x16float(_e7823.w);
                    let _e7844 = unpack2x16float(_e7827.x);
                    let _e7846 = unpack2x16float(_e7827.y);
                    let _e7848 = unpack2x16float(_e7827.z);
                    let _e7850 = unpack2x16float(_e7827.w);
                    let _e7852 = unpack2x16float(_e7831.x);
                    let _e7854 = unpack2x16float(_e7831.y);
                    let _e7856 = unpack2x16float(_e7831.z);
                    let _e7858 = unpack2x16float(_e7831.w);
                    let _e7860 = unpack2x16float(_e7834.x);
                    let _e7916 = ((((((((((vec3<f32>(_e7836.x, _e7836.y, _e7838.x) * 0.282095f) + (vec3<f32>(_e7838.y, _e7840.x, _e7840.y) * _e7759)) + (vec3<f32>(_e7842.x, _e7842.y, _e7844.x) * _e7760)) + (vec3<f32>(_e7844.y, _e7846.x, _e7846.y) * _e7761)) + (vec3<f32>(_e7848.x, _e7848.y, _e7850.x) * _e7763)) + (vec3<f32>(_e7850.y, _e7852.x, _e7852.y) * _e7765)) + (vec3<f32>(_e7854.x, _e7854.y, _e7856.x) * _e7769)) + (vec3<f32>(_e7856.y, _e7858.x, _e7858.y) * _e7770)) + (vec3<f32>(_e7860.x, _e7860.y, unpack2x16float(_e7834.y).x) * _e7774)) * _e7820);
                    let _e7922 = min((_e7756 + vec3<i32>(1i, 0i, 0i)), _e7775);
                    let _e7931 = (_e7726 + ((_e7922.x + (_e7752.x * (_e7922.y + (_e7752.y * _e7922.z)))) * 4i));
                    let _e7938 = ((((((vec3<f32>(_e7922) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7715) * _e7689) * 2f) - _e7689) - _e7688);
                    let _e7944 = (dot((_e7938 * inverseSqrt(max(dot(_e7938, _e7938), 0.0000000001f))), _e7730) + 1f);
                    let _e7946 = (_e7758.x * _e7788.y);
                    let _e7952 = (_e7931 + 3i);
                    let _e7956 = global_5.member[_e7952][1u];
                    let _e7961 = (((_e7946 * _e7788.z) * ((0.25f * (_e7944 * _e7944)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7956).y > 0.5f)));
                    let _e7964 = global_5.member[_e7931];
                    let _e7968 = global_5.member[(_e7931 + 1i)];
                    let _e7972 = global_5.member[(_e7931 + 2i)];
                    let _e7975 = global_5.member[_e7952];
                    let _e7977 = unpack2x16float(_e7964.x);
                    let _e7979 = unpack2x16float(_e7964.y);
                    let _e7981 = unpack2x16float(_e7964.z);
                    let _e7983 = unpack2x16float(_e7964.w);
                    let _e7985 = unpack2x16float(_e7968.x);
                    let _e7987 = unpack2x16float(_e7968.y);
                    let _e7989 = unpack2x16float(_e7968.z);
                    let _e7991 = unpack2x16float(_e7968.w);
                    let _e7993 = unpack2x16float(_e7972.x);
                    let _e7995 = unpack2x16float(_e7972.y);
                    let _e7997 = unpack2x16float(_e7972.z);
                    let _e7999 = unpack2x16float(_e7972.w);
                    let _e8001 = unpack2x16float(_e7975.x);
                    let _e8057 = ((((((((((vec3<f32>(_e7977.x, _e7977.y, _e7979.x) * 0.282095f) + (vec3<f32>(_e7979.y, _e7981.x, _e7981.y) * _e7759)) + (vec3<f32>(_e7983.x, _e7983.y, _e7985.x) * _e7760)) + (vec3<f32>(_e7985.y, _e7987.x, _e7987.y) * _e7761)) + (vec3<f32>(_e7989.x, _e7989.y, _e7991.x) * _e7763)) + (vec3<f32>(_e7991.y, _e7993.x, _e7993.y) * _e7765)) + (vec3<f32>(_e7995.x, _e7995.y, _e7997.x) * _e7769)) + (vec3<f32>(_e7997.y, _e7999.x, _e7999.y) * _e7770)) + (vec3<f32>(_e8001.x, _e8001.y, unpack2x16float(_e7975.y).x) * _e7774)) * _e7961);
                    let _e8064 = min((_e7756 + vec3<i32>(0i, 1i, 0i)), _e7775);
                    let _e8073 = (_e7726 + ((_e8064.x + (_e7752.x * (_e8064.y + (_e7752.y * _e8064.z)))) * 4i));
                    let _e8080 = ((((((vec3<f32>(_e8064) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7715) * _e7689) * 2f) - _e7689) - _e7688);
                    let _e8086 = (dot((_e8080 * inverseSqrt(max(dot(_e8080, _e8080), 0.0000000001f))), _e7730) + 1f);
                    let _e8088 = (_e7788.x * _e7758.y);
                    let _e8094 = (_e8073 + 3i);
                    let _e8098 = global_5.member[_e8094][1u];
                    let _e8103 = (((_e8088 * _e7788.z) * ((0.25f * (_e8086 * _e8086)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8098).y > 0.5f)));
                    let _e8106 = global_5.member[_e8073];
                    let _e8110 = global_5.member[(_e8073 + 1i)];
                    let _e8114 = global_5.member[(_e8073 + 2i)];
                    let _e8117 = global_5.member[_e8094];
                    let _e8119 = unpack2x16float(_e8106.x);
                    let _e8121 = unpack2x16float(_e8106.y);
                    let _e8123 = unpack2x16float(_e8106.z);
                    let _e8125 = unpack2x16float(_e8106.w);
                    let _e8127 = unpack2x16float(_e8110.x);
                    let _e8129 = unpack2x16float(_e8110.y);
                    let _e8131 = unpack2x16float(_e8110.z);
                    let _e8133 = unpack2x16float(_e8110.w);
                    let _e8135 = unpack2x16float(_e8114.x);
                    let _e8137 = unpack2x16float(_e8114.y);
                    let _e8139 = unpack2x16float(_e8114.z);
                    let _e8141 = unpack2x16float(_e8114.w);
                    let _e8143 = unpack2x16float(_e8117.x);
                    let _e8199 = ((((((((((vec3<f32>(_e8119.x, _e8119.y, _e8121.x) * 0.282095f) + (vec3<f32>(_e8121.y, _e8123.x, _e8123.y) * _e7759)) + (vec3<f32>(_e8125.x, _e8125.y, _e8127.x) * _e7760)) + (vec3<f32>(_e8127.y, _e8129.x, _e8129.y) * _e7761)) + (vec3<f32>(_e8131.x, _e8131.y, _e8133.x) * _e7763)) + (vec3<f32>(_e8133.y, _e8135.x, _e8135.y) * _e7765)) + (vec3<f32>(_e8137.x, _e8137.y, _e8139.x) * _e7769)) + (vec3<f32>(_e8139.y, _e8141.x, _e8141.y) * _e7770)) + (vec3<f32>(_e8143.x, _e8143.y, unpack2x16float(_e8117.y).x) * _e7774)) * _e8103);
                    let _e8206 = min((_e7756 + vec3<i32>(1i, 1i, 0i)), _e7775);
                    let _e8215 = (_e7726 + ((_e8206.x + (_e7752.x * (_e8206.y + (_e7752.y * _e8206.z)))) * 4i));
                    let _e8222 = ((((((vec3<f32>(_e8206) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7715) * _e7689) * 2f) - _e7689) - _e7688);
                    let _e8228 = (dot((_e8222 * inverseSqrt(max(dot(_e8222, _e8222), 0.0000000001f))), _e7730) + 1f);
                    let _e8229 = (_e7758.x * _e7758.y);
                    let _e8235 = (_e8215 + 3i);
                    let _e8239 = global_5.member[_e8235][1u];
                    let _e8244 = (((_e8229 * _e7788.z) * ((0.25f * (_e8228 * _e8228)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8239).y > 0.5f)));
                    let _e8247 = global_5.member[_e8215];
                    let _e8251 = global_5.member[(_e8215 + 1i)];
                    let _e8255 = global_5.member[(_e8215 + 2i)];
                    let _e8258 = global_5.member[_e8235];
                    let _e8260 = unpack2x16float(_e8247.x);
                    let _e8262 = unpack2x16float(_e8247.y);
                    let _e8264 = unpack2x16float(_e8247.z);
                    let _e8266 = unpack2x16float(_e8247.w);
                    let _e8268 = unpack2x16float(_e8251.x);
                    let _e8270 = unpack2x16float(_e8251.y);
                    let _e8272 = unpack2x16float(_e8251.z);
                    let _e8274 = unpack2x16float(_e8251.w);
                    let _e8276 = unpack2x16float(_e8255.x);
                    let _e8278 = unpack2x16float(_e8255.y);
                    let _e8280 = unpack2x16float(_e8255.z);
                    let _e8282 = unpack2x16float(_e8255.w);
                    let _e8284 = unpack2x16float(_e8258.x);
                    let _e8340 = ((((((((((vec3<f32>(_e8260.x, _e8260.y, _e8262.x) * 0.282095f) + (vec3<f32>(_e8262.y, _e8264.x, _e8264.y) * _e7759)) + (vec3<f32>(_e8266.x, _e8266.y, _e8268.x) * _e7760)) + (vec3<f32>(_e8268.y, _e8270.x, _e8270.y) * _e7761)) + (vec3<f32>(_e8272.x, _e8272.y, _e8274.x) * _e7763)) + (vec3<f32>(_e8274.y, _e8276.x, _e8276.y) * _e7765)) + (vec3<f32>(_e8278.x, _e8278.y, _e8280.x) * _e7769)) + (vec3<f32>(_e8280.y, _e8282.x, _e8282.y) * _e7770)) + (vec3<f32>(_e8284.x, _e8284.y, unpack2x16float(_e8258.y).x) * _e7774)) * _e8244);
                    let _e8347 = min((_e7756 + vec3<i32>(0i, 0i, 1i)), _e7775);
                    let _e8356 = (_e7726 + ((_e8347.x + (_e7752.x * (_e8347.y + (_e7752.y * _e8347.z)))) * 4i));
                    let _e8363 = ((((((vec3<f32>(_e8347) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7715) * _e7689) * 2f) - _e7689) - _e7688);
                    let _e8369 = (dot((_e8363 * inverseSqrt(max(dot(_e8363, _e8363), 0.0000000001f))), _e7730) + 1f);
                    let _e8376 = (_e8356 + 3i);
                    let _e8380 = global_5.member[_e8376][1u];
                    let _e8385 = (((_e7804 * _e7758.z) * ((0.25f * (_e8369 * _e8369)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8380).y > 0.5f)));
                    let _e8388 = global_5.member[_e8356];
                    let _e8392 = global_5.member[(_e8356 + 1i)];
                    let _e8396 = global_5.member[(_e8356 + 2i)];
                    let _e8399 = global_5.member[_e8376];
                    let _e8401 = unpack2x16float(_e8388.x);
                    let _e8403 = unpack2x16float(_e8388.y);
                    let _e8405 = unpack2x16float(_e8388.z);
                    let _e8407 = unpack2x16float(_e8388.w);
                    let _e8409 = unpack2x16float(_e8392.x);
                    let _e8411 = unpack2x16float(_e8392.y);
                    let _e8413 = unpack2x16float(_e8392.z);
                    let _e8415 = unpack2x16float(_e8392.w);
                    let _e8417 = unpack2x16float(_e8396.x);
                    let _e8419 = unpack2x16float(_e8396.y);
                    let _e8421 = unpack2x16float(_e8396.z);
                    let _e8423 = unpack2x16float(_e8396.w);
                    let _e8425 = unpack2x16float(_e8399.x);
                    let _e8481 = ((((((((((vec3<f32>(_e8401.x, _e8401.y, _e8403.x) * 0.282095f) + (vec3<f32>(_e8403.y, _e8405.x, _e8405.y) * _e7759)) + (vec3<f32>(_e8407.x, _e8407.y, _e8409.x) * _e7760)) + (vec3<f32>(_e8409.y, _e8411.x, _e8411.y) * _e7761)) + (vec3<f32>(_e8413.x, _e8413.y, _e8415.x) * _e7763)) + (vec3<f32>(_e8415.y, _e8417.x, _e8417.y) * _e7765)) + (vec3<f32>(_e8419.x, _e8419.y, _e8421.x) * _e7769)) + (vec3<f32>(_e8421.y, _e8423.x, _e8423.y) * _e7770)) + (vec3<f32>(_e8425.x, _e8425.y, unpack2x16float(_e8399.y).x) * _e7774)) * _e8385);
                    let _e8488 = min((_e7756 + vec3<i32>(1i, 0i, 1i)), _e7775);
                    let _e8497 = (_e7726 + ((_e8488.x + (_e7752.x * (_e8488.y + (_e7752.y * _e8488.z)))) * 4i));
                    let _e8504 = ((((((vec3<f32>(_e8488) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7715) * _e7689) * 2f) - _e7689) - _e7688);
                    let _e8510 = (dot((_e8504 * inverseSqrt(max(dot(_e8504, _e8504), 0.0000000001f))), _e7730) + 1f);
                    let _e8516 = (_e8497 + 3i);
                    let _e8520 = global_5.member[_e8516][1u];
                    let _e8525 = (((_e7946 * _e7758.z) * ((0.25f * (_e8510 * _e8510)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8520).y > 0.5f)));
                    let _e8528 = global_5.member[_e8497];
                    let _e8532 = global_5.member[(_e8497 + 1i)];
                    let _e8536 = global_5.member[(_e8497 + 2i)];
                    let _e8539 = global_5.member[_e8516];
                    let _e8541 = unpack2x16float(_e8528.x);
                    let _e8543 = unpack2x16float(_e8528.y);
                    let _e8545 = unpack2x16float(_e8528.z);
                    let _e8547 = unpack2x16float(_e8528.w);
                    let _e8549 = unpack2x16float(_e8532.x);
                    let _e8551 = unpack2x16float(_e8532.y);
                    let _e8553 = unpack2x16float(_e8532.z);
                    let _e8555 = unpack2x16float(_e8532.w);
                    let _e8557 = unpack2x16float(_e8536.x);
                    let _e8559 = unpack2x16float(_e8536.y);
                    let _e8561 = unpack2x16float(_e8536.z);
                    let _e8563 = unpack2x16float(_e8536.w);
                    let _e8565 = unpack2x16float(_e8539.x);
                    let _e8621 = ((((((((((vec3<f32>(_e8541.x, _e8541.y, _e8543.x) * 0.282095f) + (vec3<f32>(_e8543.y, _e8545.x, _e8545.y) * _e7759)) + (vec3<f32>(_e8547.x, _e8547.y, _e8549.x) * _e7760)) + (vec3<f32>(_e8549.y, _e8551.x, _e8551.y) * _e7761)) + (vec3<f32>(_e8553.x, _e8553.y, _e8555.x) * _e7763)) + (vec3<f32>(_e8555.y, _e8557.x, _e8557.y) * _e7765)) + (vec3<f32>(_e8559.x, _e8559.y, _e8561.x) * _e7769)) + (vec3<f32>(_e8561.y, _e8563.x, _e8563.y) * _e7770)) + (vec3<f32>(_e8565.x, _e8565.y, unpack2x16float(_e8539.y).x) * _e7774)) * _e8525);
                    let _e8628 = min((_e7756 + vec3<i32>(0i, 1i, 1i)), _e7775);
                    let _e8637 = (_e7726 + ((_e8628.x + (_e7752.x * (_e8628.y + (_e7752.y * _e8628.z)))) * 4i));
                    let _e8644 = ((((((vec3<f32>(_e8628) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7715) * _e7689) * 2f) - _e7689) - _e7688);
                    let _e8650 = (dot((_e8644 * inverseSqrt(max(dot(_e8644, _e8644), 0.0000000001f))), _e7730) + 1f);
                    let _e8656 = (_e8637 + 3i);
                    let _e8660 = global_5.member[_e8656][1u];
                    let _e8665 = (((_e8088 * _e7758.z) * ((0.25f * (_e8650 * _e8650)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8660).y > 0.5f)));
                    let _e8668 = global_5.member[_e8637];
                    let _e8672 = global_5.member[(_e8637 + 1i)];
                    let _e8676 = global_5.member[(_e8637 + 2i)];
                    let _e8679 = global_5.member[_e8656];
                    let _e8681 = unpack2x16float(_e8668.x);
                    let _e8683 = unpack2x16float(_e8668.y);
                    let _e8685 = unpack2x16float(_e8668.z);
                    let _e8687 = unpack2x16float(_e8668.w);
                    let _e8689 = unpack2x16float(_e8672.x);
                    let _e8691 = unpack2x16float(_e8672.y);
                    let _e8693 = unpack2x16float(_e8672.z);
                    let _e8695 = unpack2x16float(_e8672.w);
                    let _e8697 = unpack2x16float(_e8676.x);
                    let _e8699 = unpack2x16float(_e8676.y);
                    let _e8701 = unpack2x16float(_e8676.z);
                    let _e8703 = unpack2x16float(_e8676.w);
                    let _e8705 = unpack2x16float(_e8679.x);
                    let _e8761 = ((((((((((vec3<f32>(_e8681.x, _e8681.y, _e8683.x) * 0.282095f) + (vec3<f32>(_e8683.y, _e8685.x, _e8685.y) * _e7759)) + (vec3<f32>(_e8687.x, _e8687.y, _e8689.x) * _e7760)) + (vec3<f32>(_e8689.y, _e8691.x, _e8691.y) * _e7761)) + (vec3<f32>(_e8693.x, _e8693.y, _e8695.x) * _e7763)) + (vec3<f32>(_e8695.y, _e8697.x, _e8697.y) * _e7765)) + (vec3<f32>(_e8699.x, _e8699.y, _e8701.x) * _e7769)) + (vec3<f32>(_e8701.y, _e8703.x, _e8703.y) * _e7770)) + (vec3<f32>(_e8705.x, _e8705.y, unpack2x16float(_e8679.y).x) * _e7774)) * _e8665);
                    let _e8768 = min((_e7756 + vec3<i32>(1i, 1i, 1i)), _e7775);
                    let _e8777 = (_e7726 + ((_e8768.x + (_e7752.x * (_e8768.y + (_e7752.y * _e8768.z)))) * 4i));
                    let _e8784 = ((((((vec3<f32>(_e8768) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7715) * _e7689) * 2f) - _e7689) - _e7688);
                    let _e8790 = (dot((_e8784 * inverseSqrt(max(dot(_e8784, _e8784), 0.0000000001f))), _e7730) + 1f);
                    let _e8796 = (_e8777 + 3i);
                    let _e8800 = global_5.member[_e8796][1u];
                    let _e8805 = (((_e8229 * _e7758.z) * ((0.25f * (_e8790 * _e8790)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8800).y > 0.5f)));
                    let _e8808 = global_5.member[_e8777];
                    let _e8812 = global_5.member[(_e8777 + 1i)];
                    let _e8816 = global_5.member[(_e8777 + 2i)];
                    let _e8819 = global_5.member[_e8796];
                    let _e8821 = unpack2x16float(_e8808.x);
                    let _e8823 = unpack2x16float(_e8808.y);
                    let _e8825 = unpack2x16float(_e8808.z);
                    let _e8827 = unpack2x16float(_e8808.w);
                    let _e8829 = unpack2x16float(_e8812.x);
                    let _e8831 = unpack2x16float(_e8812.y);
                    let _e8833 = unpack2x16float(_e8812.z);
                    let _e8835 = unpack2x16float(_e8812.w);
                    let _e8837 = unpack2x16float(_e8816.x);
                    let _e8839 = unpack2x16float(_e8816.y);
                    let _e8841 = unpack2x16float(_e8816.z);
                    let _e8843 = unpack2x16float(_e8816.w);
                    let _e8845 = unpack2x16float(_e8819.x);
                    let _e8901 = ((((((((((vec3<f32>(_e8821.x, _e8821.y, _e8823.x) * 0.282095f) + (vec3<f32>(_e8823.y, _e8825.x, _e8825.y) * _e7759)) + (vec3<f32>(_e8827.x, _e8827.y, _e8829.x) * _e7760)) + (vec3<f32>(_e8829.y, _e8831.x, _e8831.y) * _e7761)) + (vec3<f32>(_e8833.x, _e8833.y, _e8835.x) * _e7763)) + (vec3<f32>(_e8835.y, _e8837.x, _e8837.y) * _e7765)) + (vec3<f32>(_e8839.x, _e8839.y, _e8841.x) * _e7769)) + (vec3<f32>(_e8841.y, _e8843.x, _e8843.y) * _e7770)) + (vec3<f32>(_e8845.x, _e8845.y, unpack2x16float(_e8819.y).x) * _e7774)) * _e8805);
                    let _e8906 = (((((((vec4<f32>(_e7916.x, _e7916.y, _e7916.z, _e7820) + vec4<f32>(_e8057.x, _e8057.y, _e8057.z, _e7961)) + vec4<f32>(_e8199.x, _e8199.y, _e8199.z, _e8103)) + vec4<f32>(_e8340.x, _e8340.y, _e8340.z, _e8244)) + vec4<f32>(_e8481.x, _e8481.y, _e8481.z, _e8385)) + vec4<f32>(_e8621.x, _e8621.y, _e8621.z, _e8525)) + vec4<f32>(_e8761.x, _e8761.y, _e8761.z, _e8665)) + vec4<f32>(_e8901.x, _e8901.y, _e8901.z, _e8805));
                    phi_26597_ = _e7651;
                    if (_e8906.w > 0.00001f) {
                        phi_26597_ = mix(_e7651, ((max(_e8906.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8906.w)) * _e7720.z), vec3(_e7708));
                    }
                    let _e8918 = phi_26597_;
                    phi_26596_ = _e8918;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8920 = phi_26596_;
                    phi_26346_ = _e8920;
                    phi_26345_ = (_e7653 + 1i);
                }
            }
            let _e9312 = local_94;
            phi_26347_ = _e9312;
        }
        let _e8923 = phi_26347_;
        phi_26382_ = (_e8923 * _e2166);
    }
    let _e8926 = phi_26382_;
    let _e8929 = global.member_33[3u];
    phi_26383_ = _e8926;
    if (_e8929 > 0.5f) {
        phi_26383_ = (_e8926 / (vec3<f32>(1f, 1f, 1f) + _e8926));
    }
    let _e8934 = phi_26383_;
    global_32 = vec4<f32>(_e8934.x, _e8934.y, _e8934.z, ((_e476 * _e479) * _e466.w));
    let _e8939 = global_34;
    let _e8940 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8940.w <= 0f) {
                phi_26384_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_26384_ = (((_e8940.xy / vec2(_e8940.w)) - (_e8939.xy / vec2(_e8939.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8954 = phi_26384_;
    global_33 = _e8954;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @builtin(front_facing) param_10: bool, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_11 = param_1;
    global_12 = param_2;
    global_13 = param_3;
    global_14 = param_4;
    global_15 = param_5;
    global_16 = param_6;
    global_19 = param_7;
    global_25 = param_8;
    global_27 = param_9;
    global_28 = param_10;
    global_29 = param_11;
    global_34 = param_12;
    global_35 = param_13;
    function_();
    let _e30 = global_32;
    let _e31 = global_33;
    return FragmentOutput(_e30, _e31);
}
