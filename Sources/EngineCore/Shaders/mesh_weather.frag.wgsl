// Generated from mesh_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: c7923f4a0fdcf663
// glsl-fnv1a64: 8db7deda6e8fef3c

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
    member_35: mat4x4<f32>,
    member_36: vec4<f32>,
    member_37: vec4<f32>,
}

struct type_39 {
    member: array<u32>,
}

struct type_44 {
    member: array<vec4<u32>>,
}

struct type_50 {
    member: array<f32>,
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

struct type_65 {
    member: array<vec4<f32>, 1024>,
}

struct type_68 {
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
@group(2) @binding(27) 
var<storage> global_6: type_50;
var<private> global_7: vec3<f32>;
var<private> global_8: bool;
var<private> global_9: vec3<f32>;
@group(2) @binding(14) 
var global_10: texture_2d<f32>;
@group(2) @binding(17) 
var global_11: sampler;
@group(2) @binding(15) 
var global_12: texture_2d<f32>;
@group(2) @binding(23) 
var global_13: sampler;
@group(2) @binding(2) 
var<uniform> global_14: type_60;
var<private> global_15: vec4<f32>;
var<private> global_16: vec3<f32>;
var<private> global_17: vec3<f32>;
var<private> global_18: vec3<f32>;
var<private> global_19: vec3<f32>;
@group(2) @binding(11) 
var global_20: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_21: type_65;
@group(2) @binding(4) 
var<uniform> global_22: type_65;
@group(2) @binding(5) 
var<uniform> global_23: type_65;
@group(2) @binding(6) 
var<uniform> global_24: type_68;
@group(2) @binding(7) 
var<uniform> global_25: type_68;
@group(2) @binding(12) 
var global_26: texture_2d<f32>;
var<private> global_27: vec2<f32>;
@group(2) @binding(9) 
var global_28: texture_2d<f32>;
var<private> global_29: vec4<f32>;
var<private> global_30: vec4<f32>;
@group(2) @binding(10) 
var global_31: texture_2d<f32>;
@group(2) @binding(13) 
var global_32: texture_2d<f32>;
var<private> global_33: vec4<f32>;
var<private> global_34: vec2<f32>;
var<private> global_35: vec4<f32>;
var<private> global_36: vec4<f32>;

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
    var local_28: array<f32, 4>;
    var phi_26422_: vec2<f32>;
    var phi_26423_: vec2<f32>;
    var phi_26424_: vec2<f32>;
    var phi_26425_: vec2<f32>;
    var phi_26426_: vec2<f32>;
    var phi_26427_: vec2<f32>;
    var phi_26428_: vec2<f32>;
    var phi_26429_: vec2<f32>;
    var phi_26430_: vec2<f32>;
    var phi_26431_: vec4<f32>;
    var phi_26432_: vec4<f32>;
    var phi_26433_: vec4<f32>;
    var phi_26604_: vec4<f32>;
    var phi_26582_: vec2<f32>;
    var phi_26555_: vec4<f32>;
    var phi_26535_: vec2<f32>;
    var phi_26510_: vec4<f32>;
    var phi_26491_: vec2<f32>;
    var phi_26472_: vec3<f32>;
    var phi_26452_: vec3<f32>;
    var phi_26434_: vec4<f32>;
    var phi_26437_: vec3<f32>;
    var phi_26435_: f32;
    var local_29: vec3<f32>;
    var phi_27606_: vec2<f32>;
    var phi_27521_: f32;
    var phi_26632_: vec3<f32>;
    var phi_26440_: vec3<f32>;
    var phi_26467_: vec3<f32>;
    var phi_27393_: vec4<f32>;
    var phi_26449_: vec3<f32>;
    var phi_26441_: vec3<f32>;
    var phi_26522_: vec2<f32>;
    var phi_26523_: vec3<f32>;
    var phi_26573_: vec3<f32>;
    var phi_26566_: vec2<f32>;
    var phi_26567_: vec3<f32>;
    var phi_26622_: vec3<f32>;
    var phi_26615_: vec2<f32>;
    var phi_26616_: vec3<f32>;
    var phi_26623_: vec3<f32>;
    var phi_26443_: vec2<f32>;
    var phi_26444_: vec3<f32>;
    var phi_26626_: vec3<f32>;
    var phi_26625_: vec3<f32>;
    var phi_26624_: vec3<f32>;
    var phi_8283_: bool;
    var phi_8290_: bool;
    var phi_8297_: bool;
    var phi_26645_: i32;
    var phi_26646_: f32;
    var phi_26653_: vec2<f32>;
    var phi_26652_: i32;
    var local_30: vec2<f32>;
    var phi_26654_: vec2<f32>;
    var phi_26662_: vec3<f32>;
    var phi_26663_: vec3<f32>;
    var phi_26678_: vec3<f32>;
    var phi_26675_: vec3<f32>;
    var phi_27903_: f32;
    var phi_27806_: f32;
    var phi_27705_: f32;
    var phi_26677_: vec3<f32>;
    var phi_26674_: vec3<f32>;
    var phi_26679_: f32;
    var phi_5402_: bool;
    var phi_26791_: vec3<f32>;
    var phi_26682_: i32;
    var phi_9336_: bool;
    var local_31: i32;
    var local_32: i32;
    var phi_26684_: f32;
    var local_33: i32;
    var local_34: i32;
    var phi_9526_: bool;
    var phi_9533_: bool;
    var phi_9540_: bool;
    var local_35: i32;
    var local_36: i32;
    var local_37: i32;
    var local_38: f32;
    var phi_26701_: vec2<f32>;
    var phi_26699_: f32;
    var phi_26698_: f32;
    var phi_26697_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_26689_: f32;
    var phi_26686_: i32;
    var phi_26695_: f32;
    var phi_26692_: i32;
    var local_41: f32;
    var phi_26696_: f32;
    var phi_26700_: f32;
    var phi_26702_: f32;
    var local_42: i32;
    var local_43: i32;
    var local_44: i32;
    var local_45: bool;
    var phi_26713_: f32;
    var phi_10012_: bool;
    var phi_10019_: bool;
    var phi_10026_: bool;
    var local_46: f32;
    var phi_26731_: vec2<f32>;
    var phi_26729_: f32;
    var phi_26728_: f32;
    var phi_26727_: i32;
    var local_47: f32;
    var local_48: f32;
    var phi_26719_: f32;
    var phi_26716_: i32;
    var phi_26725_: f32;
    var phi_26722_: i32;
    var local_49: f32;
    var phi_26726_: f32;
    var phi_26730_: f32;
    var phi_26732_: f32;
    var phi_26758_: f32;
    var phi_26755_: vec3<f32>;
    var phi_26757_: f32;
    var phi_26754_: vec3<f32>;
    var phi_26760_: vec3<f32>;
    var phi_26759_: f32;
    var local_50: f32;
    var local_51: f32;
    var phi_26820_: f32;
    var phi_26819_: f32;
    var phi_26818_: f32;
    var phi_26817_: i32;
    var phi_26827_: f32;
    var phi_26835_: f32;
    var phi_26831_: f32;
    var phi_26826_: f32;
    var phi_26822_: i32;
    var phi_29022_: f32;
    var phi_10515_: bool;
    var phi_10523_: bool;
    var local_52: f32;
    var phi_29026_: f32;
    var phi_29034_: f32;
    var phi_29033_: f32;
    var phi_29031_: f32;
    var phi_29023_: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var local_56: f32;
    var phi_26821_: f32;
    var phi_26840_: f32;
    var phi_28038_: f32;
    var phi_28037_: f32;
    var phi_27682_: vec3<f32>;
    var phi_27210_: vec4<f32>;
    var phi_27336_: vec4<f32>;
    var phi_27337_: vec4<f32>;
    var phi_27338_: vec4<f32>;
    var phi_27339_: f32;
    var phi_27364_: vec4<f32>;
    var phi_27376_: vec4<f32>;
    var phi_27377_: vec4<f32>;
    var phi_27378_: vec4<f32>;
    var phi_27457_: f32;
    var phi_28141_: f32;
    var phi_28698_: vec3<f32>;
    var phi_28697_: i32;
    var local_57: vec3<f32>;
    var phi_28699_: vec3<f32>;
    var phi_28709_: vec3<f32>;
    var phi_28708_: i32;
    var local_58: vec3<f32>;
    var phi_28710_: vec3<f32>;
    var phi_28716_: vec3<f32>;
    var phi_28715_: i32;
    var phi_29015_: f32;
    var phi_29066_: vec3<f32>;
    var phi_29065_: vec3<f32>;
    var local_59: vec3<f32>;
    var phi_28726_: vec3<f32>;
    var phi_28727_: vec3<f32>;
    var phi_28723_: u32;
    var phi_14042_: bool;
    var phi_14049_: bool;
    var phi_14056_: bool;
    var phi_14063_: bool;
    var phi_28908_: vec2<f32>;
    var phi_28906_: f32;
    var phi_28905_: f32;
    var phi_28904_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_28896_: f32;
    var phi_28893_: i32;
    var phi_28902_: f32;
    var phi_28899_: i32;
    var local_62: f32;
    var phi_28903_: f32;
    var phi_28907_: f32;
    var phi_14135_: bool;
    var phi_28876_: i32;
    var phi_28875_: i32;
    var phi_28873_: f32;
    var phi_28892_: vec2<f32>;
    var phi_28890_: f32;
    var phi_28889_: f32;
    var phi_28888_: i32;
    var local_63: f32;
    var local_64: f32;
    var phi_28880_: f32;
    var phi_28877_: i32;
    var phi_28886_: f32;
    var phi_28883_: i32;
    var local_65: f32;
    var phi_28887_: f32;
    var phi_28891_: f32;
    var phi_28909_: f32;
    var phi_28972_: vec3<f32>;
    var phi_28725_: vec3<f32>;
    var phi_27487_: vec4<f32>;
    var phi_27501_: vec4<f32>;
    var phi_27502_: vec4<f32>;
    var phi_27503_: vec4<f32>;
    var phi_27692_: f32;
    var phi_27691_: f32;
    var phi_27992_: f32;
    var phi_27991_: f32;
    var phi_27990_: vec3<f32>;
    var phi_28021_: vec3<f32>;
    var phi_28020_: vec3<f32>;
    var phi_28025_: f32;
    var phi_28024_: f32;
    var phi_28155_: vec3<f32>;
    var phi_28058_: vec3<f32>;
    var phi_28057_: i32;
    var local_66: vec3<f32>;
    var phi_28061_: i32;
    var phi_28062_: i32;
    var phi_28068_: i32;
    var phi_28069_: i32;
    var phi_28112_: vec3<f32>;
    var phi_28100_: vec2<f32>;
    var phi_28076_: vec3<f32>;
    var phi_5977_: bool;
    var phi_28096_: f32;
    var phi_28095_: vec3<f32>;
    var phi_28094_: i32;
    var local_67: vec3<f32>;
    var local_68: f32;
    var phi_28097_: vec3<f32>;
    var phi_28121_: vec3<f32>;
    var phi_28162_: vec3<f32>;
    var phi_28161_: i32;
    var phi_28692_: f32;
    var phi_29036_: vec3<f32>;
    var phi_29035_: vec3<f32>;
    var phi_28163_: vec3<f32>;
    var phi_28186_: i32;
    var phi_28187_: i32;
    var phi_28193_: i32;
    var phi_28194_: i32;
    var phi_28200_: vec3<f32>;
    var phi_28282_: vec3<f32>;
    var phi_28216_: f32;
    var phi_28215_: i32;
    var phi_28217_: f32;
    var phi_28218_: vec3<f32>;
    var phi_28219_: vec3<f32>;
    var phi_28220_: i32;
    var phi_28221_: i32;
    var phi_28227_: vec2<u32>;
    var phi_28229_: vec2<u32>;
    var phi_28232_: vec2<u32>;
    var phi_28233_: vec2<u32>;
    var phi_28234_: i32;
    var phi_28235_: i32;
    var phi_28241_: vec2<u32>;
    var phi_28243_: vec2<u32>;
    var phi_28246_: vec2<u32>;
    var phi_28247_: vec2<u32>;
    var phi_29050_: vec3<f32>;
    var phi_29049_: f32;
    var local_69: f32;
    var local_70: vec3<f32>;
    var phi_6095_: bool;
    var phi_28357_: f32;
    var phi_28356_: vec3<f32>;
    var phi_28355_: i32;
    var local_71: vec3<f32>;
    var local_72: f32;
    var phi_28358_: vec3<f32>;
    var phi_28392_: vec3<f32>;
    var phi_28391_: vec3<f32>;
    var phi_28650_: vec3<f32>;
    var phi_28649_: vec3<f32>;
    var phi_28493_: u32;
    var phi_20442_: bool;
    var phi_20449_: bool;
    var phi_20456_: bool;
    var phi_20463_: bool;
    var phi_28529_: vec2<f32>;
    var phi_28527_: f32;
    var phi_28526_: f32;
    var phi_28525_: i32;
    var local_73: f32;
    var local_74: f32;
    var phi_28517_: f32;
    var phi_28514_: i32;
    var phi_28523_: f32;
    var phi_28520_: i32;
    var local_75: f32;
    var phi_28524_: f32;
    var phi_28528_: f32;
    var phi_20535_: bool;
    var phi_28497_: i32;
    var phi_28496_: i32;
    var phi_28494_: f32;
    var phi_28513_: vec2<f32>;
    var phi_28511_: f32;
    var phi_28510_: f32;
    var phi_28509_: i32;
    var local_76: f32;
    var local_77: f32;
    var phi_28501_: f32;
    var phi_28498_: i32;
    var phi_28507_: f32;
    var phi_28504_: i32;
    var local_78: f32;
    var phi_28508_: f32;
    var phi_28512_: f32;
    var phi_28530_: f32;
    var phi_28647_: vec3<f32>;
    var phi_28728_: vec3<f32>;
    var phi_28729_: vec3<f32>;
    var phi_28724_: vec3<f32>;
    var phi_28811_: f32;
    var phi_28814_: f32;
    var phi_28824_: vec3<f32>;
    var phi_28823_: i32;
    var local_79: vec3<f32>;
    var phi_28825_: vec3<f32>;
    var phi_28829_: vec3<f32>;
    var phi_28828_: i32;
    var phi_28868_: f32;
    var phi_29080_: vec3<f32>;
    var phi_29079_: vec3<f32>;
    var phi_28830_: vec3<f32>;
    var phi_28865_: vec3<f32>;
    var phi_28866_: vec3<f32>;
    var phi_28867_: vec2<f32>;
    var local_80: vec2<f32>;
    var local_81: f32;
    var local_82: f32;
    var local_83: f32;
    var local_84: f32;
    var local_85: f32;
    var local_86: f32;
    var local_87: vec3<f32>;
    var local_88: f32;
    var local_89: f32;
    var local_90: vec3<f32>;
    var local_91: vec3<f32>;
    var local_92: vec3<f32>;
    var local_93: f32;
    var local_94: f32;
    var local_95: vec3<f32>;
    var local_96: vec3<f32>;

    let _e335 = global_14.member_2;
    let _e337 = global_27;
    let _e341 = global_14.member_2[2u];
    let _e344 = global_14.member_3;
    let _e349 = global_14.member_3[2u];
    let _e351 = vec2<f32>((dot(_e335.xy, _e337) + _e341), (dot(_e344.xy, _e337) + _e349));
    let _e354 = global_14.member_7[0u];
    let _e355 = (_e354 > 0f);
    if _e355 {
        let _e358 = global_14.member_7[1u];
        let _e359 = global_17;
        let _e360 = global_18;
        let _e361 = global_19;
        let _e364 = global_7;
        let _e367 = normalize((transpose(mat3x3<f32>(_e359, _e360, _e361)) * normalize(_e364)));
        let _e370 = max((abs(_e367) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e371 = (_e370 * _e370);
        let _e379 = (_e371 / vec3(max(((_e371.x + _e371.y) + _e371.z), 0.00000001f)));
        let _e380 = global_16;
        let _e381 = (_e380 * _e354);
        let _e382 = dpdx(_e380);
        let _e383 = (_e382 * _e354);
        let _e384 = dpdy(_e380);
        let _e385 = (_e384 * _e354);
        let _e387 = global_14.member_7;
        let _e388 = _e387.zw;
        let _e391 = ((_e358 > 0.5f) && (_e358 < 1.5f));
        if _e391 {
            phi_26422_ = _e381.yz;
        } else {
            phi_26422_ = vec2<f32>(_e381.z, -(_e381.y));
        }
        let _e398 = phi_26422_;
        let _e399 = (_e398 + _e388);
        let _e400 = (_e358 > 1.5f);
        if _e400 {
            phi_26423_ = _e381.zx;
        } else {
            phi_26423_ = _e381.xz;
        }
        let _e404 = phi_26423_;
        let _e405 = (_e404 + _e388);
        if _e391 {
            phi_26424_ = _e381.yx;
        } else {
            phi_26424_ = vec2<f32>(_e381.x, -(_e381.y));
        }
        let _e412 = phi_26424_;
        let _e413 = (_e412 + _e388);
        if _e391 {
            phi_26425_ = _e383.yz;
        } else {
            phi_26425_ = vec2<f32>(_e383.z, -(_e383.y));
        }
        let _e420 = phi_26425_;
        if _e391 {
            phi_26426_ = _e385.yz;
        } else {
            phi_26426_ = vec2<f32>(_e385.z, -(_e385.y));
        }
        let _e427 = phi_26426_;
        let _e432 = vec4<f32>(_e420.x, _e420.y, _e427.x, _e427.y);
        if _e400 {
            phi_26427_ = _e383.zx;
        } else {
            phi_26427_ = _e383.xz;
        }
        let _e436 = phi_26427_;
        if _e400 {
            phi_26428_ = _e385.zx;
        } else {
            phi_26428_ = _e385.xz;
        }
        let _e440 = phi_26428_;
        let _e445 = vec4<f32>(_e436.x, _e436.y, _e440.x, _e440.y);
        if _e391 {
            phi_26429_ = _e383.yx;
        } else {
            phi_26429_ = vec2<f32>(_e383.x, -(_e383.y));
        }
        let _e452 = phi_26429_;
        if _e391 {
            phi_26430_ = _e385.yx;
        } else {
            phi_26430_ = vec2<f32>(_e385.x, -(_e385.y));
        }
        let _e459 = phi_26430_;
        let _e464 = vec4<f32>(_e452.x, _e452.y, _e459.x, _e459.y);
        phi_26431_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e379.x > 0f) {
            let _e469 = textureSampleGrad(global_28, global_11, _e399, _e432.xy, _e432.zw);
            phi_26431_ = (_e469 * _e379.x);
        }
        let _e472 = phi_26431_;
        phi_26432_ = _e472;
        if (_e379.y > 0f) {
            let _e477 = textureSampleGrad(global_28, global_11, _e405, _e445.xy, _e445.zw);
            phi_26432_ = (_e472 + (_e477 * _e379.y));
        }
        let _e481 = phi_26432_;
        phi_26433_ = _e481;
        if (_e379.z > 0f) {
            let _e486 = textureSampleGrad(global_28, global_11, _e413, _e464.xy, _e464.zw);
            phi_26433_ = (_e481 + (_e486 * _e379.z));
        }
        let _e490 = phi_26433_;
        phi_26604_ = _e464;
        phi_26582_ = _e413;
        phi_26555_ = _e445;
        phi_26535_ = _e405;
        phi_26510_ = _e432;
        phi_26491_ = _e399;
        phi_26472_ = _e379;
        phi_26452_ = _e367;
        phi_26434_ = _e490;
    } else {
        let _e491 = textureSample(global_28, global_11, _e351);
        phi_26604_ = vec4<f32>();
        phi_26582_ = vec2<f32>();
        phi_26555_ = vec4<f32>();
        phi_26535_ = vec2<f32>();
        phi_26510_ = vec4<f32>();
        phi_26491_ = vec2<f32>();
        phi_26472_ = vec3<f32>();
        phi_26452_ = vec3<f32>();
        phi_26434_ = _e491;
    }
    let _e493 = phi_26604_;
    let _e495 = phi_26582_;
    let _e497 = phi_26555_;
    let _e499 = phi_26535_;
    let _e501 = phi_26510_;
    let _e503 = phi_26491_;
    let _e505 = phi_26472_;
    let _e507 = phi_26452_;
    let _e509 = phi_26434_;
    let _e510 = global_29;
    let _e511 = _e510.xyz;
    let _e513 = global_14.member;
    let _e516 = _e509.xyz;
    let _e517 = ((_e511 * _e513.xyz) * _e516);
    let _e519 = global_29[3u];
    let _e522 = global_14.member[3u];
    let _e528 = global_14.member_1[0u];
    phi_26437_ = _e517;
    if (_e528 > 0.5f) {
        let _e530 = global_9;
        let _e533 = floor((_e530.xz * vec2<f32>(0.5f, 0.5f)));
        let _e537 = abs((_e533.x + _e533.y));
        phi_26437_ = (_e517 * select(0.75f, 1f, ((_e537 - (floor((_e537 / 2f)) * 2f)) < 0.5f)));
    }
    let _e546 = phi_26437_;
    let _e549 = global_14.member_3[3u];
    phi_27606_ = vec2<f32>(0f, 0f);
    phi_27521_ = 0f;
    phi_26632_ = _e546;
    if (_e549 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e554 = global_14.member_2[3u];
                let _e556 = vec4<f32>(_e554, _e549, 0f, 0f).xyy;
                let _e558 = floor((_e556 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e560 = (_e556 - (_e558 * 65536f));
                let _e562 = floor((_e560 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e564 = (_e560 - (_e562 * 256f));
                let _e576 = (_e558.y - 128f);
                let _e583 = (floor((_e576 * 0.03125f)) * 0.33333334f);
                let _e587 = global_7;
                let _e588 = normalize(_e587);
                let _e589 = global_15;
                let _e590 = _e589.xyz;
                let _e591 = dot(_e588, _e590);
                let _e597 = ((_e591 / max(length((_e590 - (_e588 * _e591))), 0.000001f)) * 25.5f);
                local_29 = ((vec3<f32>(_e564.x, _e562.x, _e558.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_80 = (vec2<f32>(_e564.y, _e562.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e597) < -2f) {
                    phi_26435_ = 0f;
                    break;
                }
                let _e600 = global_16;
                let _e601 = (_e600 * (4f * exp2(((_e576 - (floor((_e576 / 32f)) * 32f)) * 0.33333334f))));
                let _e602 = floor(_e601);
                let _e603 = (_e601 - _e602);
                let _e607 = ((_e603 * _e603) * (vec3<f32>(3f, 3f, 3f) - (_e603 * 2f)));
                let _e609 = bitcast<vec3<u32>>(vec3<i32>(_e602));
                let _e618 = ((((_e609.x * 1597334677u) ^ (_e609.y * 3812015801u)) ^ (_e609.z * 2798796415u)) * 1597334677u);
                let _e627 = bitcast<vec3<u32>>(vec3<i32>((_e602 + vec3<f32>(1f, 0f, 0f))));
                let _e636 = ((((_e627.x * 1597334677u) ^ (_e627.y * 3812015801u)) ^ (_e627.z * 2798796415u)) * 1597334677u);
                let _e647 = bitcast<vec3<u32>>(vec3<i32>((_e602 + vec3<f32>(0f, 1f, 0f))));
                let _e656 = ((((_e647.x * 1597334677u) ^ (_e647.y * 3812015801u)) ^ (_e647.z * 2798796415u)) * 1597334677u);
                let _e665 = bitcast<vec3<u32>>(vec3<i32>((_e602 + vec3<f32>(1f, 1f, 0f))));
                let _e674 = ((((_e665.x * 1597334677u) ^ (_e665.y * 3812015801u)) ^ (_e665.z * 2798796415u)) * 1597334677u);
                let _e686 = bitcast<vec3<u32>>(vec3<i32>((_e602 + vec3<f32>(0f, 0f, 1f))));
                let _e695 = ((((_e686.x * 1597334677u) ^ (_e686.y * 3812015801u)) ^ (_e686.z * 2798796415u)) * 1597334677u);
                let _e704 = bitcast<vec3<u32>>(vec3<i32>((_e602 + vec3<f32>(1f, 0f, 1f))));
                let _e713 = ((((_e704.x * 1597334677u) ^ (_e704.y * 3812015801u)) ^ (_e704.z * 2798796415u)) * 1597334677u);
                let _e723 = bitcast<vec3<u32>>(vec3<i32>((_e602 + vec3<f32>(0f, 1f, 1f))));
                let _e732 = ((((_e723.x * 1597334677u) ^ (_e723.y * 3812015801u)) ^ (_e723.z * 2798796415u)) * 1597334677u);
                let _e741 = bitcast<vec3<u32>>(vec3<i32>((_e602 + vec3<f32>(1f, 1f, 1f))));
                let _e750 = ((((_e741.x * 1597334677u) ^ (_e741.y * 3812015801u)) ^ (_e741.z * 2798796415u)) * 1597334677u);
                let _e763 = ((_e601 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e764 = floor(_e763);
                let _e765 = (_e763 - _e764);
                let _e769 = ((_e765 * _e765) * (vec3<f32>(3f, 3f, 3f) - (_e765 * 2f)));
                let _e771 = bitcast<vec3<u32>>(vec3<i32>(_e764));
                let _e780 = ((((_e771.x * 1597334677u) ^ (_e771.y * 3812015801u)) ^ (_e771.z * 2798796415u)) * 1597334677u);
                let _e789 = bitcast<vec3<u32>>(vec3<i32>((_e764 + vec3<f32>(1f, 0f, 0f))));
                let _e798 = ((((_e789.x * 1597334677u) ^ (_e789.y * 3812015801u)) ^ (_e789.z * 2798796415u)) * 1597334677u);
                let _e809 = bitcast<vec3<u32>>(vec3<i32>((_e764 + vec3<f32>(0f, 1f, 0f))));
                let _e818 = ((((_e809.x * 1597334677u) ^ (_e809.y * 3812015801u)) ^ (_e809.z * 2798796415u)) * 1597334677u);
                let _e827 = bitcast<vec3<u32>>(vec3<i32>((_e764 + vec3<f32>(1f, 1f, 0f))));
                let _e836 = ((((_e827.x * 1597334677u) ^ (_e827.y * 3812015801u)) ^ (_e827.z * 2798796415u)) * 1597334677u);
                let _e848 = bitcast<vec3<u32>>(vec3<i32>((_e764 + vec3<f32>(0f, 0f, 1f))));
                let _e857 = ((((_e848.x * 1597334677u) ^ (_e848.y * 3812015801u)) ^ (_e848.z * 2798796415u)) * 1597334677u);
                let _e866 = bitcast<vec3<u32>>(vec3<i32>((_e764 + vec3<f32>(1f, 0f, 1f))));
                let _e875 = ((((_e866.x * 1597334677u) ^ (_e866.y * 3812015801u)) ^ (_e866.z * 2798796415u)) * 1597334677u);
                let _e885 = bitcast<vec3<u32>>(vec3<i32>((_e764 + vec3<f32>(0f, 1f, 1f))));
                let _e894 = ((((_e885.x * 1597334677u) ^ (_e885.y * 3812015801u)) ^ (_e885.z * 2798796415u)) * 1597334677u);
                let _e903 = bitcast<vec3<u32>>(vec3<i32>((_e764 + vec3<f32>(1f, 1f, 1f))));
                let _e912 = ((((_e903.x * 1597334677u) ^ (_e903.y * 3812015801u)) ^ (_e903.z * 2798796415u)) * 1597334677u);
                let _e925 = mix(0.45f, 0.05f, _e583);
                phi_26435_ = smoothstep(-(_e925), _e925, ((_e597 + -24.45f) + ((((mix(mix(mix((f32(((_e618 ^ (_e618 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e636 ^ (_e636 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e607.x), mix((f32(((_e656 ^ (_e656 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e674 ^ (_e674 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e607.x), _e607.y), mix(mix((f32(((_e695 ^ (_e695 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e713 ^ (_e713 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e607.x), mix((f32(((_e732 ^ (_e732 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e750 ^ (_e750 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e607.x), _e607.y), _e607.z) * 0.65f) + (mix(mix(mix((f32(((_e780 ^ (_e780 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e798 ^ (_e798 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e769.x), mix((f32(((_e818 ^ (_e818 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e836 ^ (_e836 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e769.x), _e769.y), mix(mix((f32(((_e857 ^ (_e857 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e875 ^ (_e875 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e769.x), mix((f32(((_e894 ^ (_e894 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e912 ^ (_e912 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e769.x), _e769.y), _e769.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e583))));
                break;
            }
        }
        let _e934 = phi_26435_;
        let _e936 = local_29;
        let _e9742 = local_80;
        phi_27606_ = _e9742;
        phi_27521_ = _e934;
        phi_26632_ = mix(_e546, ((_e511 * _e936) * mix(vec3<f32>(1f, 1f, 1f), (_e516 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e934));
    }
    let _e944 = phi_27606_;
    let _e946 = phi_27521_;
    let _e948 = phi_26632_;
    let _e949 = global_7;
    let _e950 = normalize(_e949);
    let _e953 = global_14.member_6[3u];
    let _e954 = (_e953 < -0.5f);
    phi_27393_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_26449_ = _e507;
    phi_26441_ = _e950;
    if _e954 {
        let _e955 = textureSample(global_26, global_11, _e337);
        let _e956 = global_15;
        let _e957 = _e956.xyz;
        let _e960 = (_e957 - (_e950 * dot(_e950, _e957)));
        phi_26440_ = _e950;
        if (dot(_e960, _e960) > 0.000000000001f) {
            let _e963 = normalize(_e960);
            let _e966 = global_15[3u];
            phi_26440_ = normalize((((_e963 * ((_e955.x * 2f) - 1f)) + ((cross(_e950, _e963) * select(1f, -1f, (_e966 < 0f))) * ((_e955.y * 2f) - 1f))) + (_e950 * ((_e955.z * 2f) - 1f))));
        }
        let _e986 = phi_26440_;
        phi_26467_ = _e507;
        if _e355 {
            let _e987 = global_17;
            let _e988 = global_18;
            let _e989 = global_19;
            phi_26467_ = normalize((transpose(mat3x3<f32>(_e987, _e988, _e989)) * _e986));
        }
        let _e995 = phi_26467_;
        phi_27393_ = _e955;
        phi_26449_ = _e995;
        phi_26441_ = _e986;
    }
    let _e997 = phi_27393_;
    let _e999 = phi_26449_;
    let _e1001 = phi_26441_;
    let _e1004 = global_14.member_6[1u];
    let _e1005 = (_e1004 > 0.5f);
    if (_e1005 && _e355) {
        let _e1009 = global_14.member_7[1u];
        let _e1012 = ((_e1009 > 0.5f) && (_e1009 < 1.5f));
        let _e1014 = sign((_e999 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_26573_ = vec3<f32>(0f, 0f, 0f);
        if (_e505.x > 0f) {
            let _e1017 = vec3(_e1012);
            let _e1018 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1017);
            let _e1019 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1017);
            let _e1021 = vec3<f32>(_e1014.x, 0f, 0f);
            let _e1024 = textureSampleGrad(global_20, global_11, _e503, _e501.xy, _e501.zw);
            let _e1027 = global_14.member_6[2u];
            if (_e1027 > 0.5f) {
                if (_e1027 > 1.5f) {
                    phi_26522_ = _e1024.xw;
                } else {
                    phi_26522_ = _e1024.xy;
                }
                let _e1033 = phi_26522_;
                let _e1035 = ((_e1033 * 2f) - vec2<f32>(1f, 1f));
                phi_26523_ = vec3<f32>(_e1035.x, _e1035.y, sqrt(clamp((1f - dot(_e1035, _e1035)), 0f, 1f)));
            } else {
                phi_26523_ = ((_e1024.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1047 = phi_26523_;
            let _e1050 = global_14.member_4[2u];
            let _e1052 = (_e1047.xy * _e1050);
            let _e1057 = vec3<f32>(_e1052.x, _e1047.y, _e1047.z);
            let _e1067 = (vec3<f32>(dot(_e999, _e1018), dot(_e999, _e1019), dot(_e999, _e1021)) + vec3<f32>(0f, 0f, 1f));
            let _e1068 = (vec3<f32>(_e1057.x, _e1052.y, _e1057.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1074 = (((_e1067 * dot(_e1067, _e1068)) / vec3(_e1067.z)) - _e1068);
            phi_26573_ = ((((_e1018 * _e1074.x) + (_e1019 * _e1074.y)) + (_e1021 * _e1074.z)) * _e505.x);
        }
        let _e1085 = phi_26573_;
        phi_26622_ = _e1085;
        if (_e505.y > 0f) {
            let _e1089 = vec3((_e1009 > 1.5f));
            let _e1090 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1089);
            let _e1091 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1089);
            let _e1093 = vec3<f32>(0f, _e1014.y, 0f);
            let _e1096 = textureSampleGrad(global_20, global_11, _e499, _e497.xy, _e497.zw);
            let _e1099 = global_14.member_6[2u];
            if (_e1099 > 0.5f) {
                if (_e1099 > 1.5f) {
                    phi_26566_ = _e1096.xw;
                } else {
                    phi_26566_ = _e1096.xy;
                }
                let _e1105 = phi_26566_;
                let _e1107 = ((_e1105 * 2f) - vec2<f32>(1f, 1f));
                phi_26567_ = vec3<f32>(_e1107.x, _e1107.y, sqrt(clamp((1f - dot(_e1107, _e1107)), 0f, 1f)));
            } else {
                phi_26567_ = ((_e1096.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1119 = phi_26567_;
            let _e1122 = global_14.member_4[2u];
            let _e1124 = (_e1119.xy * _e1122);
            let _e1129 = vec3<f32>(_e1124.x, _e1119.y, _e1119.z);
            let _e1139 = (vec3<f32>(dot(_e999, _e1090), dot(_e999, _e1091), dot(_e999, _e1093)) + vec3<f32>(0f, 0f, 1f));
            let _e1140 = (vec3<f32>(_e1129.x, _e1124.y, _e1129.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1146 = (((_e1139 * dot(_e1139, _e1140)) / vec3(_e1139.z)) - _e1140);
            phi_26622_ = (_e1085 + ((((_e1090 * _e1146.x) + (_e1091 * _e1146.y)) + (_e1093 * _e1146.z)) * _e505.y));
        }
        let _e1158 = phi_26622_;
        phi_26623_ = _e1158;
        if (_e505.z > 0f) {
            let _e1161 = vec3(_e1012);
            let _e1162 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1161);
            let _e1163 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1161);
            let _e1165 = vec3<f32>(0f, 0f, _e1014.z);
            let _e1168 = textureSampleGrad(global_20, global_11, _e495, _e493.xy, _e493.zw);
            let _e1171 = global_14.member_6[2u];
            if (_e1171 > 0.5f) {
                if (_e1171 > 1.5f) {
                    phi_26615_ = _e1168.xw;
                } else {
                    phi_26615_ = _e1168.xy;
                }
                let _e1177 = phi_26615_;
                let _e1179 = ((_e1177 * 2f) - vec2<f32>(1f, 1f));
                phi_26616_ = vec3<f32>(_e1179.x, _e1179.y, sqrt(clamp((1f - dot(_e1179, _e1179)), 0f, 1f)));
            } else {
                phi_26616_ = ((_e1168.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1191 = phi_26616_;
            let _e1194 = global_14.member_4[2u];
            let _e1196 = (_e1191.xy * _e1194);
            let _e1201 = vec3<f32>(_e1196.x, _e1191.y, _e1191.z);
            let _e1211 = (vec3<f32>(dot(_e999, _e1162), dot(_e999, _e1163), dot(_e999, _e1165)) + vec3<f32>(0f, 0f, 1f));
            let _e1212 = (vec3<f32>(_e1201.x, _e1196.y, _e1201.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1218 = (((_e1211 * dot(_e1211, _e1212)) / vec3(_e1211.z)) - _e1212);
            phi_26623_ = (_e1158 + ((((_e1162 * _e1218.x) + (_e1163 * _e1218.y)) + (_e1165 * _e1218.z)) * _e505.z));
        }
        let _e1230 = phi_26623_;
        let _e1231 = global_17;
        let _e1232 = global_18;
        let _e1233 = global_19;
        let _e1236 = cross(_e1231, _e1232);
        phi_26624_ = normalize(((mat3x3<f32>(cross(_e1232, _e1233), cross(_e1233, _e1231), _e1236) * _e1230) * select(1f, -1f, (dot(_e1236, _e1233) < 0f))));
    } else {
        phi_26625_ = _e1001;
        if _e1005 {
            let _e1244 = global_15;
            let _e1245 = _e1244.xyz;
            let _e1248 = (_e1245 - (_e1001 * dot(_e1001, _e1245)));
            phi_26626_ = _e1001;
            if (dot(_e1248, _e1248) > 0.000000000001f) {
                let _e1251 = normalize(_e1248);
                let _e1254 = global_15[3u];
                let _e1258 = textureSample(global_20, global_11, _e351);
                let _e1261 = global_14.member_6[2u];
                if (_e1261 > 0.5f) {
                    if (_e1261 > 1.5f) {
                        phi_26443_ = _e1258.xw;
                    } else {
                        phi_26443_ = _e1258.xy;
                    }
                    let _e1267 = phi_26443_;
                    let _e1269 = ((_e1267 * 2f) - vec2<f32>(1f, 1f));
                    phi_26444_ = vec3<f32>(_e1269.x, _e1269.y, sqrt(clamp((1f - dot(_e1269, _e1269)), 0f, 1f)));
                } else {
                    phi_26444_ = ((_e1258.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1281 = phi_26444_;
                let _e1284 = global_14.member_4[2u];
                let _e1286 = (_e1281.xy * _e1284);
                phi_26626_ = normalize((((_e1251 * _e1286.x) + ((cross(_e1001, _e1251) * select(1f, -1f, (_e1254 < 0f))) * _e1286.y)) + (_e1001 * _e1281.z)));
            }
            let _e1297 = phi_26626_;
            phi_26625_ = _e1297;
        }
        let _e1299 = phi_26625_;
        phi_26624_ = _e1299;
    }
    let _e1301 = phi_26624_;
    switch bitcast<i32>(0u) {
        default: {
            let _e1305 = global.member_36[0u];
            let _e1308 = global.member_36[1u];
            let _e1311 = global.member_36[2u];
            if (((_e1305 + _e1308) + _e1311) <= 0f) {
                phi_27903_ = 0f;
                phi_27806_ = 0f;
                phi_27705_ = 0f;
                phi_26677_ = _e948;
                phi_26674_ = _e1301;
                break;
            }
            let _e1315 = global_8;
            let _e1317 = (_e950 * select(-1f, 1f, _e1315));
            let _e1318 = global_9;
            switch bitcast<i32>(0u) {
                default: {
                    let _e1322 = global.member_37[0u];
                    if (_e1322 < 0.5f) {
                        phi_26646_ = 1f;
                        break;
                    }
                    let _e1325 = global.member_35;
                    let _e1327 = (_e1318 + (_e1317 * 0.04f));
                    let _e1332 = (_e1325 * vec4<f32>(_e1327.x, _e1327.y, _e1327.z, 1f));
                    let _e1334 = (_e1332.x <= 0f);
                    phi_8283_ = _e1334;
                    if !(_e1334) {
                        phi_8283_ = (_e1332.y <= 0f);
                    }
                    let _e1339 = phi_8283_;
                    phi_8290_ = _e1339;
                    if !(_e1339) {
                        phi_8290_ = (_e1332.x >= 1f);
                    }
                    let _e1343 = phi_8290_;
                    phi_8297_ = _e1343;
                    if !(_e1343) {
                        phi_8297_ = (_e1332.y >= 1f);
                    }
                    let _e1348 = phi_8297_;
                    if _e1348 {
                        phi_26646_ = 1f;
                        break;
                    }
                    let _e1351 = ((_e1332.xy * _e1322) - vec2<f32>(0.5f, 0.5f));
                    let _e1352 = floor(_e1351);
                    let _e1353 = (_e1351 - _e1352);
                    let _e1354 = i32(_e1322);
                    phi_26645_ = 0i;
                    loop {
                        let _e1356 = phi_26645_;
                        if (_e1356 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1366 = clamp((vec2<i32>(_e1352) + vec2<i32>((_e1356 & 1i), (_e1356 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1354 - 1i)));
                            let _e1373 = global_6.member[((_e1366.y * _e1354) + _e1366.x)];
                            let _e1377 = global.member_37[3u];
                            local_28[_e1356] = select(0f, 1f, (_e1332.z <= (_e1373 + _e1377)));
                            phi_26645_ = (_e1356 + 1i);
                        }
                    }
                    let _e1384 = local_28[0i];
                    let _e1386 = local_28[1i];
                    let _e1390 = local_28[2i];
                    let _e1392 = local_28[3i];
                    phi_26646_ = mix(mix(_e1384, _e1386, _e1353.x), mix(_e1390, _e1392, _e1353.x), _e1353.y);
                    break;
                }
            }
            let _e1397 = phi_26646_;
            if (_e1397 <= 0f) {
                phi_27903_ = 0f;
                phi_27806_ = 0f;
                phi_27705_ = 0f;
                phi_26677_ = _e948;
                phi_26674_ = _e1301;
                break;
            }
            let _e1400 = _e1318.xz;
            let _e1401 = (_e1400 * 1.3f);
            let _e1402 = floor(_e1401);
            let _e1403 = (_e1401 - _e1402);
            let _e1407 = ((_e1403 * _e1403) * (vec2<f32>(3f, 3f) - (_e1403 * 2f)));
            let _e1411 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1402)) + vec2<i32>(32768i, 32768i)));
            let _e1417 = (((_e1411.x * 1597334677u) ^ (_e1411.y * 3812015801u)) * 1597334677u);
            let _e1428 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1402 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1434 = (((_e1428.x * 1597334677u) ^ (_e1428.y * 3812015801u)) * 1597334677u);
            let _e1447 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1402 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1453 = (((_e1447.x * 1597334677u) ^ (_e1447.y * 3812015801u)) * 1597334677u);
            let _e1464 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1402 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1470 = (((_e1464.x * 1597334677u) ^ (_e1464.y * 3812015801u)) * 1597334677u);
            let _e1481 = (_e1400 * 6.1f);
            let _e1482 = floor(_e1481);
            let _e1483 = (_e1481 - _e1482);
            let _e1487 = ((_e1483 * _e1483) * (vec2<f32>(3f, 3f) - (_e1483 * 2f)));
            let _e1491 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1482)) + vec2<i32>(32768i, 32768i)));
            let _e1497 = (((_e1491.x * 1597334677u) ^ (_e1491.y * 3812015801u)) * 1597334677u);
            let _e1508 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1482 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1514 = (((_e1508.x * 1597334677u) ^ (_e1508.y * 3812015801u)) * 1597334677u);
            let _e1527 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1482 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1533 = (((_e1527.x * 1597334677u) ^ (_e1527.y * 3812015801u)) * 1597334677u);
            let _e1544 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1482 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1550 = (((_e1544.x * 1597334677u) ^ (_e1544.y * 3812015801u)) * 1597334677u);
            let _e1564 = (((mix(mix((f32(((_e1417 ^ (_e1417 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1434 ^ (_e1434 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1407.x), mix((f32(((_e1453 ^ (_e1453 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1470 ^ (_e1470 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1407.x), _e1407.y) * 0.65f) + (mix(mix((f32(((_e1497 ^ (_e1497 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1514 ^ (_e1514 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1487.x), mix((f32(((_e1533 ^ (_e1533 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1550 ^ (_e1550 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1487.x), _e1487.y) * 0.35f)) - 0.5f);
            let _e1571 = ((_e1311 * _e1397) * smoothstep(0f, 0.18f, ((mix(_e1317.y, _e1301.y, 0.35f) + (_e1564 * 0.4f)) - mix(1.05f, 0.05f, _e1311))));
            let _e1576 = (1f - _e1571);
            let _e1578 = (_e1400 * 0.35f);
            let _e1579 = floor(_e1578);
            let _e1580 = (_e1578 - _e1579);
            let _e1584 = ((_e1580 * _e1580) * (vec2<f32>(3f, 3f) - (_e1580 * 2f)));
            let _e1588 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1579)) + vec2<i32>(32768i, 32768i)));
            let _e1594 = (((_e1588.x * 1597334677u) ^ (_e1588.y * 3812015801u)) * 1597334677u);
            let _e1605 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1579 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1611 = (((_e1605.x * 1597334677u) ^ (_e1605.y * 3812015801u)) * 1597334677u);
            let _e1624 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1579 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1630 = (((_e1624.x * 1597334677u) ^ (_e1624.y * 3812015801u)) * 1597334677u);
            let _e1641 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1579 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1647 = (((_e1641.x * 1597334677u) ^ (_e1641.y * 3812015801u)) * 1597334677u);
            let _e1658 = (_e1400 * 1.4f);
            let _e1659 = floor(_e1658);
            let _e1660 = (_e1658 - _e1659);
            let _e1664 = ((_e1660 * _e1660) * (vec2<f32>(3f, 3f) - (_e1660 * 2f)));
            let _e1668 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1659)) + vec2<i32>(32768i, 32768i)));
            let _e1674 = (((_e1668.x * 1597334677u) ^ (_e1668.y * 3812015801u)) * 1597334677u);
            let _e1685 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1659 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1691 = (((_e1685.x * 1597334677u) ^ (_e1685.y * 3812015801u)) * 1597334677u);
            let _e1704 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1659 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1710 = (((_e1704.x * 1597334677u) ^ (_e1704.y * 3812015801u)) * 1597334677u);
            let _e1721 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1659 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1727 = (((_e1721.x * 1597334677u) ^ (_e1721.y * 3812015801u)) * 1597334677u);
            let _e1746 = (((clamp((((_e1308 * 0.85f) - ((mix(mix((f32(((_e1594 ^ (_e1594 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1611 ^ (_e1611 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1584.x), mix((f32(((_e1630 ^ (_e1630 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1647 ^ (_e1647 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1584.x), _e1584.y) * 0.7f) + (mix(mix((f32(((_e1674 ^ (_e1674 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1691 ^ (_e1691 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1664.x), mix((f32(((_e1710 ^ (_e1710 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1727 ^ (_e1727 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1664.x), _e1664.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e1317.y)) * _e1397) * _e1576);
            phi_26662_ = _e1301;
            if (_e1746 > 0f) {
                let _e1751 = global.member_37[1u];
                if (_e1751 > 0f) {
                    let _e1755 = global.member_36[3u];
                    phi_26653_ = vec2<f32>(0f, 0f);
                    phi_26652_ = 0i;
                    loop {
                        let _e1757 = phi_26653_;
                        let _e1759 = phi_26652_;
                        local_30 = _e1757;
                        if (_e1759 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1761 = f32(_e1759);
                            let _e1764 = ((_e1400 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e1761));
                            let _e1765 = floor(_e1764);
                            let _e1773 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1765 + vec2<f32>(3.1f, 3.1f)) + vec2((_e1761 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1779 = (((_e1773.x * 1597334677u) ^ (_e1773.y * 3812015801u)) * 1597334677u);
                            let _e1793 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1765 + vec2<f32>(5.7f, 5.7f)) + vec2((_e1761 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1799 = (((_e1793.x * 1597334677u) ^ (_e1793.y * 3812015801u)) * 1597334677u);
                            let _e1810 = (fract(_e1764) - ((vec2<f32>((f32(((_e1779 ^ (_e1779 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1799 ^ (_e1799 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e1811 = length(_e1810);
                            let _e1814 = clamp((1f - (_e1811 * 2.6f)), 0f, 1f);
                            let _e1821 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1765 + vec2((_e1761 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1827 = (((_e1821.x * 1597334677u) ^ (_e1821.y * 3812015801u)) * 1597334677u);
                            let _e1838 = fract(((f32(((_e1827 ^ (_e1827 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e1755 * (1f + (0.13f * _e1761)))));
                            phi_26653_ = (_e1757 + (((_e1810 / vec2(max(_e1811, 0.0001f))) * ((clamp(((0.2f + (_e1751 * 0.8f)) - _e1838), 0f, 1f) * _e1814) * sin((clamp((((_e1838 - 1f) + _e1814) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_26652_ = (_e1759 + 1i);
                        }
                    }
                    let _e1859 = local_30;
                    phi_26654_ = (_e1859 * _e1751);
                } else {
                    phi_26654_ = vec2<f32>(0f, 0f);
                }
                let _e1862 = phi_26654_;
                phi_26662_ = normalize(mix(_e1301, normalize((_e1317 + vec3<f32>(_e1862.x, 0f, _e1862.y))), vec3(_e1746)));
            }
            let _e1872 = phi_26662_;
            phi_26678_ = _e948;
            phi_26675_ = _e1872;
            if (_e1571 > 0f) {
                let _e1874 = (_e1481 + vec2<f32>(7f, 7f));
                let _e1875 = floor(_e1874);
                let _e1876 = (_e1874 - _e1875);
                let _e1880 = ((_e1876 * _e1876) * (vec2<f32>(3f, 3f) - (_e1876 * 2f)));
                let _e1884 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1875)) + vec2<i32>(32768i, 32768i)));
                let _e1890 = (((_e1884.x * 1597334677u) ^ (_e1884.y * 3812015801u)) * 1597334677u);
                let _e1901 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1875 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1907 = (((_e1901.x * 1597334677u) ^ (_e1901.y * 3812015801u)) * 1597334677u);
                let _e1920 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1875 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1926 = (((_e1920.x * 1597334677u) ^ (_e1920.y * 3812015801u)) * 1597334677u);
                let _e1937 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1875 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1943 = (((_e1937.x * 1597334677u) ^ (_e1937.y * 3812015801u)) * 1597334677u);
                let _e1964 = global.member_37[2u];
                if (_e1964 > 0f) {
                    phi_26663_ = (vec3(_e1964) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_26663_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e1969 = phi_26663_;
                phi_26678_ = mix(_e948, _e1969, vec3(_e1571));
                phi_26675_ = normalize(mix(_e1872, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e1564, 0f, (mix(mix((f32(((_e1890 ^ (_e1890 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1907 ^ (_e1907 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1880.x), mix((f32(((_e1926 ^ (_e1926 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1943 ^ (_e1943 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1880.x), _e1880.y) - 0.5f)) * 0.25f))), vec3((_e1571 * 0.85f))));
            }
            let _e1973 = phi_26678_;
            let _e1975 = phi_26675_;
            phi_27903_ = _e1746;
            phi_27806_ = _e1571;
            phi_27705_ = max((((_e1305 * _e1397) * mix(0.55f, 1f, clamp(_e1317.y, 0f, 1f))) * _e1576), _e1746);
            phi_26677_ = _e1973;
            phi_26674_ = _e1975;
            break;
        }
    }
    let _e1977 = phi_27903_;
    let _e1979 = phi_27806_;
    let _e1981 = phi_27705_;
    let _e1983 = phi_26677_;
    let _e1985 = phi_26674_;
    let _e1988 = global_14.member_5[3u];
    let _e1989 = (_e1988 > 0.5f);
    if _e1989 {
        let _e1992 = global_14.member_1[2u];
        phi_26679_ = clamp(_e1992, 0f, 1f);
    } else {
        phi_26679_ = 0f;
    }
    let _e1995 = phi_26679_;
    phi_5402_ = _e1989;
    if _e1989 {
        let _e1996 = global_8;
        phi_5402_ = !(_e1996);
    }
    let _e1999 = phi_5402_;
    phi_26791_ = _e1985;
    if (_e1999 && (_e1995 <= 0f)) {
        phi_26791_ = -(_e1985);
    }
    let _e2004 = phi_26791_;
    let _e2006 = global.member_4;
    let _e2008 = normalize(_e2006.xyz);
    let _e2010 = global.member_6;
    let _e2011 = _e2010.xyz;
    let _e2012 = global_9;
    let _e2013 = (_e2011 - _e2012);
    let _e2014 = normalize(_e2013);
    let _e2016 = normalize((_e2008 + _e2014));
    let _e2017 = global_8;
    let _e2019 = (_e950 * select(-1f, 1f, _e2017));
    let _e2021 = global_30[0u];
    let _e2022 = (_e2021 > 0.5f);
    let _e2025 = global.member_5[3u];
    phi_28037_ = 1f;
    phi_27682_ = _e1983;
    if ((_e2025 > 0.5f) && _e2022) {
        switch bitcast<i32>(0u) {
            default: {
                let _e2031 = global.member_21[0u];
                let _e2032 = i32(_e2031);
                let _e2034 = global.member_20;
                let _e2039 = global.member_20[3u];
                let _e2040 = (dot(_e2034.xyz, _e2012) + _e2039);
                phi_26682_ = 0i;
                local_50 = _e2040;
                local_51 = _e2040;
                local_52 = _e2040;
                loop {
                    let _e2042 = phi_26682_;
                    local_31 = _e2042;
                    local_32 = _e2042;
                    local_33 = _e2042;
                    local_34 = _e2042;
                    local_35 = _e2042;
                    local_36 = _e2042;
                    local_37 = _e2042;
                    local_42 = _e2042;
                    local_43 = _e2042;
                    local_44 = _e2042;
                    let _e2044 = (_e2042 < (_e2032 - 1i));
                    phi_9336_ = _e2044;
                    if _e2044 {
                        let _e2047 = global.member_16[_e2042];
                        phi_9336_ = (_e2040 > _e2047);
                    }
                    let _e2050 = phi_9336_;
                    if _e2050 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_26682_ = (_e2042 + 1i);
                    }
                }
                let _e2054 = local_31;
                let _e2056 = global.member_16[_e2054];
                if (_e2040 > _e2056) {
                    phi_26760_ = vec3<f32>(1f, 1f, 1f);
                    phi_26759_ = 1f;
                    break;
                }
                let _e2058 = dot(_e2019, _e2008);
                let _e2062 = sqrt(max((1f - (_e2058 * _e2058)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2066 = global.member_25[2u];
                        let _e2067 = (_e2066 <= 0f);
                        local_38 = _e2066;
                        local_45 = _e2067;
                        local_46 = _e2066;
                        if _e2067 {
                            let _e2070 = global.member_22[2u];
                            phi_26684_ = _e2070;
                            break;
                        }
                        let _e2073 = global.member_14[0i];
                        let _e2076 = local_32;
                        let _e2078 = global.member_14[_e2076];
                        let _e2098 = global.member_25[3u];
                        phi_26684_ = max((_e2098 * (length(vec3<f32>(_e2078[0].x, _e2078[1].x, _e2078[2].x)) / length(vec3<f32>(_e2073[0].x, _e2073[1].x, _e2073[2].x)))), min(_e2098, 1f));
                        break;
                    }
                }
                let _e2103 = phi_26684_;
                let _e2106 = local_33;
                let _e2108 = global.member_18[_e2106];
                let _e2113 = (_e2012 + (_e2019 * (_e2108 * (1f + (_e2103 * _e2062)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2117 = local_34;
                        let _e2119 = global.member_14[_e2117];
                        let _e2124 = (_e2119 * vec4<f32>(_e2113.x, _e2113.y, _e2113.z, 1f));
                        let _e2126 = (_e2124.x < 0f);
                        phi_9526_ = _e2126;
                        if !(_e2126) {
                            phi_9526_ = (_e2124.x > 1f);
                        }
                        let _e2130 = phi_9526_;
                        phi_9533_ = _e2130;
                        if !(_e2130) {
                            phi_9533_ = (_e2124.y < 0f);
                        }
                        let _e2135 = phi_9533_;
                        phi_9540_ = _e2135;
                        if !(_e2135) {
                            phi_9540_ = (_e2124.y > 1f);
                        }
                        let _e2140 = phi_9540_;
                        if _e2140 {
                            phi_26702_ = 1f;
                            break;
                        }
                        let _e2142 = local_35;
                        let _e2146 = local_36;
                        let _e2152 = global.member_23;
                        let _e2153 = _e2152.xy;
                        let _e2154 = (vec2<f32>(f32((_e2142 & 1i)), f32((_e2146 >> bitcast<u32>(1i)))) * _e2153);
                        let _e2159 = local_37;
                        let _e2161 = global.member_19[_e2159];
                        let _e2162 = (min(_e2124.z, 1f) - _e2161);
                        let _e2165 = (_e2154 + (_e2124.xy * _e2153));
                        let _e2167 = global.member_22;
                        let _e2168 = _e2167.xy;
                        let _e2169 = (_e2168 * 0.5f);
                        let _e2170 = (_e2154 + _e2169);
                        let _e2172 = ((_e2154 + _e2153) - _e2169);
                        let _e2177 = vec4<f32>(_e2170.x, _e2170.y, _e2172.x, _e2172.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2180 = local_38;
                                let _e2181 = i32(_e2180);
                                if (_e2181 > 0i) {
                                    let _e2184 = global_3;
                                    let _e2188 = global.member_10[3u];
                                    let _e2196 = (fract((52.982918f * fract(dot((_e2184.xy + vec2((5.588238f * _e2188))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_26701_ = vec2<f32>(cos(_e2196), sin(_e2196));
                                    phi_26699_ = 0f;
                                    phi_26698_ = 0f;
                                    phi_26697_ = 0i;
                                    loop {
                                        let _e2203 = phi_26701_;
                                        let _e2205 = phi_26699_;
                                        let _e2207 = phi_26698_;
                                        let _e2209 = phi_26697_;
                                        local_39 = _e2207;
                                        local_40 = _e2205;
                                        if (_e2209 < _e2181) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e2213 = ((f32(_e2209) + 0.5f) * (1f / f32(_e2181)));
                                            let _e2217 = (1f - (0.5f * _e2213));
                                            let _e2222 = clamp((_e2165 + ((_e2203 * sqrt(_e2213)) * (_e2168 * _e2103))), _e2177.xy, _e2177.zw);
                                            let _e2227 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2222.x, _e2222.y, _e2162).xy, _e2162);
                                            phi_26701_ = vec2<f32>(((_e2203.x * -0.7373688f) - (_e2203.y * 0.6754903f)), ((_e2203.x * 0.6754903f) + (_e2203.y * -0.7373688f)));
                                            phi_26699_ = (_e2205 + _e2217);
                                            phi_26698_ = (_e2207 + (_e2217 * _e2227));
                                            phi_26697_ = (_e2209 + 1i);
                                        }
                                    }
                                    let _e2242 = local_39;
                                    let _e2244 = local_40;
                                    phi_26700_ = (_e2242 / _e2244);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2249 = global.member_22[2u];
                                        let _e2250 = i32(_e2249);
                                        if (_e2250 <= 0i) {
                                            let _e2254 = clamp(_e2165, _e2177.xy, _e2177.zw);
                                            let _e2259 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2254.x, _e2254.y, _e2162).xy, _e2162);
                                            phi_26696_ = _e2259;
                                            break;
                                        }
                                        let _e2261 = ((_e2165 / _e2168) + vec2<f32>(0.5f, 0.5f));
                                        let _e2262 = floor(_e2261);
                                        let _e2263 = (_e2261 - _e2262);
                                        let _e2265 = (_e2250 == 1i);
                                        if _e2265 {
                                            let _e2266 = (_e2263 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e2266);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e2266);
                                            let _e2272 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e2263) / _e2272) - vec2<f32>(1f, 1f));
                                            let _e2276 = local_24[1i];
                                            local_25[1i] = ((_e2263 / _e2276) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2280 = (_e2263 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e2280);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e2280);
                                            let _e2288 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e2263 * 2f)) / _e2288) - vec2<f32>(2f, 2f));
                                            let _e2293 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e2263) / _e2293);
                                            let _e2296 = local_24[2i];
                                            local_25[2i] = ((_e2263 / _e2296) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2301 = select(3i, 2i, _e2265);
                                        phi_26689_ = 0f;
                                        phi_26686_ = 0i;
                                        loop {
                                            let _e2303 = phi_26689_;
                                            let _e2305 = phi_26686_;
                                            local_41 = _e2303;
                                            if (_e2305 < _e2301) {
                                                phi_26695_ = _e2303;
                                                phi_26692_ = 0i;
                                                loop {
                                                    let _e2308 = phi_26695_;
                                                    let _e2310 = phi_26692_;
                                                    local_81 = _e2308;
                                                    if (_e2310 < _e2301) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2314 = local_25[_e2310][0u];
                                                        let _e2317 = local_25[_e2305][1u];
                                                        let _e2323 = clamp((_e2168 * ((_e2262 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2314, _e2317))), _e2177.xy, _e2177.zw);
                                                        let _e2326 = local_24[_e2310][0u];
                                                        let _e2329 = local_24[_e2305][1u];
                                                        let _e2335 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2323.x, _e2323.y, _e2162).xy, _e2162);
                                                        phi_26695_ = (_e2308 + ((_e2326 * _e2329) * _e2335));
                                                        phi_26692_ = (_e2310 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9807 = local_81;
                                                phi_26689_ = _e9807;
                                                phi_26686_ = (_e2305 + 1i);
                                            }
                                        }
                                        let _e2341 = local_41;
                                        phi_26696_ = (_e2341 * select(0.0069444445f, 0.0625f, _e2265));
                                        break;
                                    }
                                }
                                let _e2344 = phi_26696_;
                                phi_26700_ = _e2344;
                                break;
                            }
                        }
                        let _e2346 = phi_26700_;
                        phi_26702_ = _e2346;
                        break;
                    }
                }
                let _e2348 = phi_26702_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e2350 = local_42;
                let _e2352 = local_26[_e2350];
                let _e2355 = local_43;
                let _e2357 = global.member_17[_e2355];
                phi_26757_ = _e2348;
                phi_26754_ = _e2352;
                if (_e2040 > _e2357) {
                    let _e2361 = ((_e2040 - _e2357) / (_e2056 - _e2357));
                    let _e2363 = local_44;
                    let _e2364 = (_e2363 + 1i);
                    if (_e2364 < _e2032) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2368 = local_45;
                                if _e2368 {
                                    let _e2371 = global.member_22[2u];
                                    phi_26713_ = _e2371;
                                    break;
                                }
                                let _e2374 = global.member_14[0i];
                                let _e2377 = global.member_14[_e2364];
                                let _e2397 = global.member_25[3u];
                                phi_26713_ = max((_e2397 * (length(vec3<f32>(_e2377[0].x, _e2377[1].x, _e2377[2].x)) / length(vec3<f32>(_e2374[0].x, _e2374[1].x, _e2374[2].x)))), min(_e2397, 1f));
                                break;
                            }
                        }
                        let _e2402 = phi_26713_;
                        let _e2405 = global.member_18[_e2364];
                        let _e2410 = (_e2012 + (_e2019 * (_e2405 * (1f + (_e2402 * _e2062)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2414 = global.member_14[_e2364];
                                let _e2419 = (_e2414 * vec4<f32>(_e2410.x, _e2410.y, _e2410.z, 1f));
                                let _e2421 = (_e2419.x < 0f);
                                phi_10012_ = _e2421;
                                if !(_e2421) {
                                    phi_10012_ = (_e2419.x > 1f);
                                }
                                let _e2425 = phi_10012_;
                                phi_10019_ = _e2425;
                                if !(_e2425) {
                                    phi_10019_ = (_e2419.y < 0f);
                                }
                                let _e2430 = phi_10019_;
                                phi_10026_ = _e2430;
                                if !(_e2430) {
                                    phi_10026_ = (_e2419.y > 1f);
                                }
                                let _e2435 = phi_10026_;
                                if _e2435 {
                                    phi_26732_ = 1f;
                                    break;
                                }
                                let _e2443 = global.member_23;
                                let _e2444 = _e2443.xy;
                                let _e2445 = (vec2<f32>(f32((_e2364 & 1i)), f32((_e2364 >> bitcast<u32>(1i)))) * _e2444);
                                let _e2450 = global.member_19[_e2364];
                                let _e2451 = (min(_e2419.z, 1f) - _e2450);
                                let _e2454 = (_e2445 + (_e2419.xy * _e2444));
                                let _e2456 = global.member_22;
                                let _e2457 = _e2456.xy;
                                let _e2458 = (_e2457 * 0.5f);
                                let _e2459 = (_e2445 + _e2458);
                                let _e2461 = ((_e2445 + _e2444) - _e2458);
                                let _e2466 = vec4<f32>(_e2459.x, _e2459.y, _e2461.x, _e2461.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2469 = local_46;
                                        let _e2470 = i32(_e2469);
                                        if (_e2470 > 0i) {
                                            let _e2473 = global_3;
                                            let _e2477 = global.member_10[3u];
                                            let _e2485 = (fract((52.982918f * fract(dot((_e2473.xy + vec2((5.588238f * _e2477))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26731_ = vec2<f32>(cos(_e2485), sin(_e2485));
                                            phi_26729_ = 0f;
                                            phi_26728_ = 0f;
                                            phi_26727_ = 0i;
                                            loop {
                                                let _e2492 = phi_26731_;
                                                let _e2494 = phi_26729_;
                                                let _e2496 = phi_26728_;
                                                let _e2498 = phi_26727_;
                                                local_47 = _e2496;
                                                local_48 = _e2494;
                                                if (_e2498 < _e2470) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2502 = ((f32(_e2498) + 0.5f) * (1f / f32(_e2470)));
                                                    let _e2506 = (1f - (0.5f * _e2502));
                                                    let _e2511 = clamp((_e2454 + ((_e2492 * sqrt(_e2502)) * (_e2457 * _e2402))), _e2466.xy, _e2466.zw);
                                                    let _e2516 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2511.x, _e2511.y, _e2451).xy, _e2451);
                                                    phi_26731_ = vec2<f32>(((_e2492.x * -0.7373688f) - (_e2492.y * 0.6754903f)), ((_e2492.x * 0.6754903f) + (_e2492.y * -0.7373688f)));
                                                    phi_26729_ = (_e2494 + _e2506);
                                                    phi_26728_ = (_e2496 + (_e2506 * _e2516));
                                                    phi_26727_ = (_e2498 + 1i);
                                                }
                                            }
                                            let _e2531 = local_47;
                                            let _e2533 = local_48;
                                            phi_26730_ = (_e2531 / _e2533);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2538 = global.member_22[2u];
                                                let _e2539 = i32(_e2538);
                                                if (_e2539 <= 0i) {
                                                    let _e2543 = clamp(_e2454, _e2466.xy, _e2466.zw);
                                                    let _e2548 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2543.x, _e2543.y, _e2451).xy, _e2451);
                                                    phi_26726_ = _e2548;
                                                    break;
                                                }
                                                let _e2550 = ((_e2454 / _e2457) + vec2<f32>(0.5f, 0.5f));
                                                let _e2551 = floor(_e2550);
                                                let _e2552 = (_e2550 - _e2551);
                                                let _e2554 = (_e2539 == 1i);
                                                if _e2554 {
                                                    let _e2555 = (_e2552 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e2555);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e2555);
                                                    let _e2561 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e2552) / _e2561) - vec2<f32>(1f, 1f));
                                                    let _e2565 = local_22[1i];
                                                    local_23[1i] = ((_e2552 / _e2565) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2569 = (_e2552 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e2569);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e2569);
                                                    let _e2577 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e2552 * 2f)) / _e2577) - vec2<f32>(2f, 2f));
                                                    let _e2582 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e2552) / _e2582);
                                                    let _e2585 = local_22[2i];
                                                    local_23[2i] = ((_e2552 / _e2585) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2590 = select(3i, 2i, _e2554);
                                                phi_26719_ = 0f;
                                                phi_26716_ = 0i;
                                                loop {
                                                    let _e2592 = phi_26719_;
                                                    let _e2594 = phi_26716_;
                                                    local_49 = _e2592;
                                                    if (_e2594 < _e2590) {
                                                        phi_26725_ = _e2592;
                                                        phi_26722_ = 0i;
                                                        loop {
                                                            let _e2597 = phi_26725_;
                                                            let _e2599 = phi_26722_;
                                                            local_82 = _e2597;
                                                            if (_e2599 < _e2590) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2603 = local_23[_e2599][0u];
                                                                let _e2606 = local_23[_e2594][1u];
                                                                let _e2612 = clamp((_e2457 * ((_e2551 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2603, _e2606))), _e2466.xy, _e2466.zw);
                                                                let _e2615 = local_22[_e2599][0u];
                                                                let _e2618 = local_22[_e2594][1u];
                                                                let _e2624 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2612.x, _e2612.y, _e2451).xy, _e2451);
                                                                phi_26725_ = (_e2597 + ((_e2615 * _e2618) * _e2624));
                                                                phi_26722_ = (_e2599 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9832 = local_82;
                                                        phi_26719_ = _e9832;
                                                        phi_26716_ = (_e2594 + 1i);
                                                    }
                                                }
                                                let _e2630 = local_49;
                                                phi_26726_ = (_e2630 * select(0.0069444445f, 0.0625f, _e2554));
                                                break;
                                            }
                                        }
                                        let _e2633 = phi_26726_;
                                        phi_26730_ = _e2633;
                                        break;
                                    }
                                }
                                let _e2635 = phi_26730_;
                                phi_26732_ = _e2635;
                                break;
                            }
                        }
                        let _e2637 = phi_26732_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2640 = local_27[_e2364];
                        phi_26758_ = mix(_e2348, _e2637, _e2361);
                        phi_26755_ = mix(_e2352, _e2640, vec3(_e2361));
                    } else {
                        phi_26758_ = mix(_e2348, 1f, _e2361);
                        phi_26755_ = _e2352;
                    }
                    let _e2645 = phi_26758_;
                    let _e2647 = phi_26755_;
                    phi_26757_ = _e2645;
                    phi_26754_ = _e2647;
                }
                let _e2649 = phi_26757_;
                let _e2651 = phi_26754_;
                let _e2654 = global.member_22[3u];
                phi_26760_ = select(vec3<f32>(1f, 1f, 1f), _e2651, vec3((_e2654 > 0.5f)));
                phi_26759_ = _e2649;
                break;
            }
        }
        let _e2659 = phi_26760_;
        let _e2661 = phi_26759_;
        phi_28038_ = _e2661;
        if (_e2661 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2665 = smoothstep(0f, 0.05f, dot(_e2004, _e2008));
                    let _e2668 = global.member_21[1u];
                    if ((_e2668 < 0.5f) || (_e2665 <= 0f)) {
                        phi_26840_ = 1f;
                        break;
                    }
                    let _e2674 = global.member_24[3u];
                    let _e2675 = i32(_e2674);
                    let _e2676 = global_3;
                    let _e2678 = vec2<i32>(_e2676.xy);
                    let _e2688 = i32(_e2668);
                    let _e2690 = local_50;
                    let _e2694 = local_51;
                    phi_26820_ = 0f;
                    phi_26819_ = 255f;
                    phi_26818_ = 0f;
                    phi_26817_ = -1i;
                    phi_26827_ = (0.1f * _e2694);
                    loop {
                        let _e2697 = phi_26820_;
                        let _e2699 = phi_26819_;
                        let _e2701 = phi_26818_;
                        let _e2703 = phi_26817_;
                        let _e2705 = phi_26827_;
                        local_53 = _e2701;
                        local_54 = _e2701;
                        local_55 = _e2697;
                        local_56 = _e2699;
                        if (_e2703 <= 1i) {
                            phi_26835_ = _e2701;
                            phi_26831_ = _e2697;
                            phi_26826_ = _e2705;
                            phi_26822_ = -1i;
                            phi_29022_ = _e2699;
                            loop {
                                let _e2708 = phi_26835_;
                                let _e2710 = phi_26831_;
                                let _e2712 = phi_26826_;
                                let _e2714 = phi_26822_;
                                let _e2716 = phi_29022_;
                                local_83 = _e2710;
                                local_84 = _e2716;
                                local_85 = _e2708;
                                local_86 = _e2712;
                                if (_e2714 <= 1i) {
                                    let _e2719 = ((_e2678 >> bitcast<vec2<u32>>(vec2(_e2675))) + vec2<i32>(_e2714, _e2703));
                                    let _e2721 = (_e2719.x < 0i);
                                    phi_10515_ = _e2721;
                                    if !(_e2721) {
                                        phi_10515_ = (_e2719.y < 0i);
                                    }
                                    let _e2726 = phi_10515_;
                                    phi_10523_ = _e2726;
                                    if !(_e2726) {
                                        phi_10523_ = (_e2719.x >= _e2688);
                                    }
                                    let _e2730 = phi_10523_;
                                    if _e2730 {
                                        phi_29034_ = _e2708;
                                        phi_29033_ = _e2710;
                                        phi_29031_ = _e2712;
                                        phi_29023_ = _e2716;
                                        continue;
                                    }
                                    let _e2735 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2678) / vec2(f32((1i << bitcast<u32>(_e2675))))) - vec2<f32>(_e2719)))), vec2<f32>(0f, 0f));
                                    let _e2738 = (_e2735.x * _e2735.y);
                                    let _e2744 = global_4.member[((_e2719.y * _e2688) + _e2719.x)];
                                    let _e2748 = local_52;
                                    let _e2750 = abs((bitcast<f32>((_e2744 & 4294967040u)) - _e2748));
                                    let _e2751 = (_e2750 < _e2712);
                                    phi_29026_ = _e2716;
                                    if _e2751 {
                                        phi_29026_ = f32((_e2744 & 255u));
                                    }
                                    let _e2755 = phi_29026_;
                                    let _e2756 = select(_e2712, _e2750, _e2751);
                                    if ((_e2738 <= 0f) || (_e2750 > ((0.005f * _e2690) + 0.001f))) {
                                        phi_29034_ = _e2708;
                                        phi_29033_ = _e2710;
                                        phi_29031_ = _e2756;
                                        phi_29023_ = _e2755;
                                        continue;
                                    }
                                    phi_29034_ = (_e2708 + _e2738);
                                    phi_29033_ = (_e2710 + (_e2738 * f32((_e2744 & 255u))));
                                    phi_29031_ = _e2756;
                                    phi_29023_ = _e2755;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2766 = phi_29034_;
                                    let _e2768 = phi_29033_;
                                    let _e2770 = phi_29031_;
                                    let _e2772 = phi_29023_;
                                    phi_26835_ = _e2766;
                                    phi_26831_ = _e2768;
                                    phi_26826_ = _e2770;
                                    phi_26822_ = (_e2714 + 1i);
                                    phi_29022_ = _e2772;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9850 = local_83;
                            phi_26820_ = _e9850;
                            let _e9853 = local_84;
                            phi_26819_ = _e9853;
                            let _e9856 = local_85;
                            phi_26818_ = _e9856;
                            phi_26817_ = (_e2703 + 1i);
                            let _e9860 = local_86;
                            phi_26827_ = _e9860;
                        }
                    }
                    let _e2776 = local_53;
                    if (_e2776 > 0f) {
                        let _e2779 = local_54;
                        let _e2782 = local_55;
                        phi_26821_ = (_e2782 / (255f * _e2779));
                    } else {
                        let _e2785 = local_56;
                        phi_26821_ = (_e2785 * 0.003921569f);
                    }
                    let _e2788 = phi_26821_;
                    phi_26840_ = mix(1f, _e2788, _e2665);
                    break;
                }
            }
            let _e2791 = phi_26840_;
            phi_28038_ = (_e2661 * _e2791);
        }
        let _e2794 = phi_28038_;
        phi_28037_ = _e2794;
        phi_27682_ = (_e1983 * _e2659);
    }
    let _e2797 = phi_28037_;
    let _e2799 = phi_27682_;
    let _e2801 = global.member_5;
    let _e2805 = global.member_4[3u];
    let _e2806 = (_e2801.xyz * _e2805);
    let _e2807 = (_e953 > 0.5f);
    if _e2807 {
        phi_27339_ = 1f;
    } else {
        let _e2810 = global_14.member_4[3u];
        if _e355 {
            phi_27210_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e505.x > 0f) {
                let _e2815 = textureSampleGrad(global_26, global_11, _e503, _e501.xy, _e501.zw);
                phi_27210_ = (_e2815 * _e505.x);
            }
            let _e2818 = phi_27210_;
            phi_27336_ = _e2818;
            if (_e505.y > 0f) {
                let _e2823 = textureSampleGrad(global_26, global_11, _e499, _e497.xy, _e497.zw);
                phi_27336_ = (_e2818 + (_e2823 * _e505.y));
            }
            let _e2827 = phi_27336_;
            phi_27337_ = _e2827;
            if (_e505.z > 0f) {
                let _e2832 = textureSampleGrad(global_26, global_11, _e495, _e493.xy, _e493.zw);
                phi_27337_ = (_e2827 + (_e2832 * _e505.z));
            }
            let _e2836 = phi_27337_;
            phi_27338_ = _e2836;
        } else {
            let _e2837 = textureSample(global_26, global_11, _e351);
            phi_27338_ = _e2837;
        }
        let _e2839 = phi_27338_;
        phi_27339_ = (1f + (_e2810 * (_e2839.x - 1f)));
    }
    let _e2845 = phi_27339_;
    phi_27457_ = _e2845;
    if _e954 {
        let _e2848 = global_14.member_4[3u];
        if _e355 {
            phi_27364_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e505.x > 0f) {
                let _e2853 = textureSampleGrad(global_31, global_11, _e503, _e501.xy, _e501.zw);
                phi_27364_ = (_e2853 * _e505.x);
            }
            let _e2856 = phi_27364_;
            phi_27376_ = _e2856;
            if (_e505.y > 0f) {
                let _e2861 = textureSampleGrad(global_31, global_11, _e499, _e497.xy, _e497.zw);
                phi_27376_ = (_e2856 + (_e2861 * _e505.y));
            }
            let _e2865 = phi_27376_;
            phi_27377_ = _e2865;
            if (_e505.z > 0f) {
                let _e2870 = textureSampleGrad(global_31, global_11, _e495, _e493.xy, _e493.zw);
                phi_27377_ = (_e2865 + (_e2870 * _e505.z));
            }
            let _e2874 = phi_27377_;
            phi_27378_ = _e2874;
        } else {
            let _e2875 = textureSample(global_31, global_11, _e351);
            phi_27378_ = _e2875;
        }
        let _e2877 = phi_27378_;
        phi_27457_ = ((1f + (_e2848 * (_e2877.x - 1f))) * _e997.w);
    }
    let _e2885 = phi_27457_;
    let _e2887 = global_15[3u];
    let _e2888 = abs(_e2887);
    phi_28141_ = _e2885;
    if (_e2888 > 0f) {
        phi_28141_ = (_e2885 * min(_e2888, 1f));
    }
    let _e2893 = phi_28141_;
    if !(_e1989) {
        let _e2896 = (_e2799 * mix(1f, 0.55f, _e1981));
        let _e2897 = dot(_e2004, _e2008);
        let _e2904 = global_14.member_1[3u];
        let _e2908 = global_14.member_1[2u];
        let _e2915 = global.member_29[0u];
        let _e2916 = (_e2915 > 0.5f);
        if _e2916 {
            let _e2918 = global.member_29;
            let _e2925 = ((_e2918.z * _e2004.x) - (_e2918.w * _e2004.z));
            let _e2929 = ((_e2918.w * _e2004.x) + (_e2918.z * _e2004.z));
            let _e2933 = (1.092548f * _e2925);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e2004.y), (0.488603f * _e2929), (0.488603f * _e2925), (_e2933 * _e2004.y), ((1.092548f * _e2004.y) * _e2929), (0.315392f * (((3f * _e2929) * _e2929) - 1f)), (_e2933 * _e2929), (0.546274f * ((_e2925 * _e2925) - (_e2004.y * _e2004.y))));
            phi_28698_ = vec3<f32>(0f, 0f, 0f);
            phi_28697_ = 0i;
            loop {
                let _e2948 = phi_28698_;
                let _e2950 = phi_28697_;
                local_57 = _e2948;
                if (_e2950 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2954 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e2950, 0i)), 0i);
                    let _e2957 = local_21[_e2950];
                    phi_28698_ = (_e2948 + (_e2954.xyz * _e2957));
                    phi_28697_ = (_e2950 + 1i);
                }
            }
            let _e2962 = local_57;
            let _e2966 = global.member_29[1u];
            phi_28699_ = (max(_e2962, vec3<f32>(0f, 0f, 0f)) * _e2966);
        } else {
            let _e2969 = global.member_9;
            let _e2972 = global.member_8;
            let _e2981 = global.member_8[3u];
            phi_28699_ = (mix(_e2969.xyz, _e2972.xyz, vec3(((_e2004.y * 0.5f) + 0.5f))) * _e2981);
        }
        let _e2984 = phi_28699_;
        let _e2990 = ((_e2896 * ((_e2984 * _e2893) + ((_e2806 * max(_e2897, 0f)) * _e2797))) + ((_e2806 * ((pow(max(dot(_e2004, _e2016), 0f), _e2904) * _e2908) * step(0f, _e2897))) * _e2797));
        let _e2993 = global.member_34[1u];
        phi_28726_ = _e2990;
        if (_e2993 > 0.5f) {
            if _e2916 {
                let _e2996 = global.member_29;
                let _e3003 = ((_e2996.z * _e2004.x) - (_e2996.w * _e2004.z));
                let _e3007 = ((_e2996.w * _e2004.x) + (_e2996.z * _e2004.z));
                let _e3011 = (1.092548f * _e3003);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e2004.y), (0.488603f * _e3007), (0.488603f * _e3003), (_e3011 * _e2004.y), ((1.092548f * _e2004.y) * _e3007), (0.315392f * (((3f * _e3007) * _e3007) - 1f)), (_e3011 * _e3007), (0.546274f * ((_e3003 * _e3003) - (_e2004.y * _e2004.y))));
                phi_28709_ = vec3<f32>(0f, 0f, 0f);
                phi_28708_ = 0i;
                loop {
                    let _e3026 = phi_28709_;
                    let _e3028 = phi_28708_;
                    local_58 = _e3026;
                    if (_e3028 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3032 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e3028, 0i)), 0i);
                        let _e3035 = local_20[_e3028];
                        phi_28709_ = (_e3026 + (_e3032.xyz * _e3035));
                        phi_28708_ = (_e3028 + 1i);
                    }
                }
                let _e3040 = local_58;
                let _e3044 = global.member_29[1u];
                phi_28710_ = (max(_e3040, vec3<f32>(0f, 0f, 0f)) * _e3044);
            } else {
                let _e3047 = global.member_9;
                let _e3050 = global.member_8;
                let _e3059 = global.member_8[3u];
                phi_28710_ = (mix(_e3047.xyz, _e3050.xyz, vec3(((_e2004.y * 0.5f) + 0.5f))) * _e3059);
            }
            let _e3062 = phi_28710_;
            let _e3066 = global.member_34[0u];
            phi_28716_ = _e3062;
            phi_28715_ = 0i;
            loop {
                let _e3069 = phi_28716_;
                let _e3071 = phi_28715_;
                local_59 = _e3069;
                if (_e3071 < i32(_e2993)) {
                    let _e3074 = (8i * (i32(_e3066) + _e3071));
                    let _e3078 = global_5.member[(_e3074 + 3i)];
                    let _e3079 = bitcast<vec4<f32>>(_e3078);
                    let _e3082 = global_5.member[_e3074];
                    let _e3083 = bitcast<vec4<f32>>(_e3082);
                    let _e3087 = global_5.member[(_e3074 + 1i)];
                    let _e3088 = bitcast<vec4<f32>>(_e3087);
                    let _e3092 = global_5.member[(_e3074 + 2i)];
                    let _e3093 = bitcast<vec4<f32>>(_e3092);
                    let _e3094 = _e3083.xyz;
                    let _e3098 = _e3088.xyz;
                    let _e3102 = _e3093.xyz;
                    let _e3106 = vec3<f32>((dot(_e3094, _e2012) + _e3083.w), (dot(_e3098, _e2012) + _e3088.w), (dot(_e3102, _e2012) + _e3093.w));
                    let _e3107 = _e3079.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e3111 = (_e3107 - abs(_e3106));
                            let _e3116 = min(_e3111.x, min(_e3111.y, _e3111.z));
                            if (_e3116 <= 0f) {
                                phi_29015_ = 0f;
                                break;
                            }
                            if (_e3079.w <= 0f) {
                                phi_29015_ = 1f;
                                break;
                            }
                            let _e3120 = min((_e3116 / _e3079.w), 1f);
                            phi_29015_ = ((_e3120 * _e3120) * (3f - (2f * _e3120)));
                            break;
                        }
                    }
                    let _e3126 = phi_29015_;
                    if (_e3126 <= 0f) {
                        phi_29065_ = _e3069;
                        continue;
                    }
                    let _e3131 = global_5.member[(_e3074 + 4i)];
                    let _e3133 = bitcast<vec4<f32>>(_e3131).xyz;
                    let _e3137 = global_5.member[(_e3074 + 5i)];
                    let _e3138 = bitcast<vec4<f32>>(_e3137);
                    let _e3143 = global_5.member[(_e3074 + 6i)][0u];
                    let _e3144 = bitcast<i32>(_e3143);
                    let _e3145 = dot(_e3094, _e2004);
                    let _e3146 = dot(_e3098, _e2004);
                    let _e3147 = dot(_e3102, _e2004);
                    let _e3148 = vec3<f32>(_e3145, _e3146, _e3147);
                    let _e3154 = ((_e2012 + (_e2004 * _e3138.x)) + (_e2014 * _e3138.y));
                    let _e3169 = clamp(((((vec3<f32>((dot(_e3094, _e3154) + _e3083.w), (dot(_e3098, _e3154) + _e3088.w), (dot(_e3102, _e3154) + _e3093.w)) + _e3107) / max((_e3107 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e3133) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e3133 - vec3<f32>(1f, 1f, 1f)));
                    let _e3170 = vec3<i32>(_e3133);
                    let _e3174 = min(vec3<i32>(_e3169), max((_e3170 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e3176 = (_e3169 - vec3<f32>(_e3174));
                    let _e3177 = (0.488603f * _e3146);
                    let _e3178 = (0.488603f * _e3147);
                    let _e3179 = (0.488603f * _e3145);
                    let _e3180 = (1.092548f * _e3145);
                    let _e3181 = (_e3180 * _e3146);
                    let _e3183 = ((1.092548f * _e3146) * _e3147);
                    let _e3187 = (0.315392f * (((3f * _e3147) * _e3147) - 1f));
                    let _e3188 = (_e3180 * _e3147);
                    let _e3192 = (0.546274f * ((_e3145 * _e3145) - (_e3146 * _e3146)));
                    let _e3193 = (_e3170 - vec3<i32>(1i, 1i, 1i));
                    let _e3194 = min(_e3174, _e3193);
                    let _e3205 = (_e3144 + ((_e3194.x + (_e3170.x * (_e3194.y + (_e3170.y * _e3194.z)))) * 4i));
                    let _e3206 = (vec3<f32>(1f, 1f, 1f) - _e3176);
                    let _e3213 = ((((((vec3<f32>(_e3194) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3133) * _e3107) * 2f) - _e3107) - _e3106);
                    let _e3219 = (dot((_e3213 * inverseSqrt(max(dot(_e3213, _e3213), 0.0000000001f))), _e3148) + 1f);
                    let _e3222 = (_e3206.x * _e3206.y);
                    let _e3229 = (_e3205 + 3i);
                    let _e3233 = global_5.member[_e3229][1u];
                    let _e3238 = (((_e3222 * _e3206.z) * ((0.25f * (_e3219 * _e3219)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3233).y > 0.5f)));
                    let _e3241 = global_5.member[_e3205];
                    let _e3245 = global_5.member[(_e3205 + 1i)];
                    let _e3249 = global_5.member[(_e3205 + 2i)];
                    let _e3252 = global_5.member[_e3229];
                    let _e3254 = unpack2x16float(_e3241.x);
                    let _e3256 = unpack2x16float(_e3241.y);
                    let _e3258 = unpack2x16float(_e3241.z);
                    let _e3260 = unpack2x16float(_e3241.w);
                    let _e3262 = unpack2x16float(_e3245.x);
                    let _e3264 = unpack2x16float(_e3245.y);
                    let _e3266 = unpack2x16float(_e3245.z);
                    let _e3268 = unpack2x16float(_e3245.w);
                    let _e3270 = unpack2x16float(_e3249.x);
                    let _e3272 = unpack2x16float(_e3249.y);
                    let _e3274 = unpack2x16float(_e3249.z);
                    let _e3276 = unpack2x16float(_e3249.w);
                    let _e3278 = unpack2x16float(_e3252.x);
                    let _e3334 = ((((((((((vec3<f32>(_e3254.x, _e3254.y, _e3256.x) * 0.282095f) + (vec3<f32>(_e3256.y, _e3258.x, _e3258.y) * _e3177)) + (vec3<f32>(_e3260.x, _e3260.y, _e3262.x) * _e3178)) + (vec3<f32>(_e3262.y, _e3264.x, _e3264.y) * _e3179)) + (vec3<f32>(_e3266.x, _e3266.y, _e3268.x) * _e3181)) + (vec3<f32>(_e3268.y, _e3270.x, _e3270.y) * _e3183)) + (vec3<f32>(_e3272.x, _e3272.y, _e3274.x) * _e3187)) + (vec3<f32>(_e3274.y, _e3276.x, _e3276.y) * _e3188)) + (vec3<f32>(_e3278.x, _e3278.y, unpack2x16float(_e3252.y).x) * _e3192)) * _e3238);
                    let _e3340 = min((_e3174 + vec3<i32>(1i, 0i, 0i)), _e3193);
                    let _e3349 = (_e3144 + ((_e3340.x + (_e3170.x * (_e3340.y + (_e3170.y * _e3340.z)))) * 4i));
                    let _e3356 = ((((((vec3<f32>(_e3340) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3133) * _e3107) * 2f) - _e3107) - _e3106);
                    let _e3362 = (dot((_e3356 * inverseSqrt(max(dot(_e3356, _e3356), 0.0000000001f))), _e3148) + 1f);
                    let _e3364 = (_e3176.x * _e3206.y);
                    let _e3370 = (_e3349 + 3i);
                    let _e3374 = global_5.member[_e3370][1u];
                    let _e3379 = (((_e3364 * _e3206.z) * ((0.25f * (_e3362 * _e3362)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3374).y > 0.5f)));
                    let _e3382 = global_5.member[_e3349];
                    let _e3386 = global_5.member[(_e3349 + 1i)];
                    let _e3390 = global_5.member[(_e3349 + 2i)];
                    let _e3393 = global_5.member[_e3370];
                    let _e3395 = unpack2x16float(_e3382.x);
                    let _e3397 = unpack2x16float(_e3382.y);
                    let _e3399 = unpack2x16float(_e3382.z);
                    let _e3401 = unpack2x16float(_e3382.w);
                    let _e3403 = unpack2x16float(_e3386.x);
                    let _e3405 = unpack2x16float(_e3386.y);
                    let _e3407 = unpack2x16float(_e3386.z);
                    let _e3409 = unpack2x16float(_e3386.w);
                    let _e3411 = unpack2x16float(_e3390.x);
                    let _e3413 = unpack2x16float(_e3390.y);
                    let _e3415 = unpack2x16float(_e3390.z);
                    let _e3417 = unpack2x16float(_e3390.w);
                    let _e3419 = unpack2x16float(_e3393.x);
                    let _e3475 = ((((((((((vec3<f32>(_e3395.x, _e3395.y, _e3397.x) * 0.282095f) + (vec3<f32>(_e3397.y, _e3399.x, _e3399.y) * _e3177)) + (vec3<f32>(_e3401.x, _e3401.y, _e3403.x) * _e3178)) + (vec3<f32>(_e3403.y, _e3405.x, _e3405.y) * _e3179)) + (vec3<f32>(_e3407.x, _e3407.y, _e3409.x) * _e3181)) + (vec3<f32>(_e3409.y, _e3411.x, _e3411.y) * _e3183)) + (vec3<f32>(_e3413.x, _e3413.y, _e3415.x) * _e3187)) + (vec3<f32>(_e3415.y, _e3417.x, _e3417.y) * _e3188)) + (vec3<f32>(_e3419.x, _e3419.y, unpack2x16float(_e3393.y).x) * _e3192)) * _e3379);
                    let _e3482 = min((_e3174 + vec3<i32>(0i, 1i, 0i)), _e3193);
                    let _e3491 = (_e3144 + ((_e3482.x + (_e3170.x * (_e3482.y + (_e3170.y * _e3482.z)))) * 4i));
                    let _e3498 = ((((((vec3<f32>(_e3482) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3133) * _e3107) * 2f) - _e3107) - _e3106);
                    let _e3504 = (dot((_e3498 * inverseSqrt(max(dot(_e3498, _e3498), 0.0000000001f))), _e3148) + 1f);
                    let _e3506 = (_e3206.x * _e3176.y);
                    let _e3512 = (_e3491 + 3i);
                    let _e3516 = global_5.member[_e3512][1u];
                    let _e3521 = (((_e3506 * _e3206.z) * ((0.25f * (_e3504 * _e3504)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3516).y > 0.5f)));
                    let _e3524 = global_5.member[_e3491];
                    let _e3528 = global_5.member[(_e3491 + 1i)];
                    let _e3532 = global_5.member[(_e3491 + 2i)];
                    let _e3535 = global_5.member[_e3512];
                    let _e3537 = unpack2x16float(_e3524.x);
                    let _e3539 = unpack2x16float(_e3524.y);
                    let _e3541 = unpack2x16float(_e3524.z);
                    let _e3543 = unpack2x16float(_e3524.w);
                    let _e3545 = unpack2x16float(_e3528.x);
                    let _e3547 = unpack2x16float(_e3528.y);
                    let _e3549 = unpack2x16float(_e3528.z);
                    let _e3551 = unpack2x16float(_e3528.w);
                    let _e3553 = unpack2x16float(_e3532.x);
                    let _e3555 = unpack2x16float(_e3532.y);
                    let _e3557 = unpack2x16float(_e3532.z);
                    let _e3559 = unpack2x16float(_e3532.w);
                    let _e3561 = unpack2x16float(_e3535.x);
                    let _e3617 = ((((((((((vec3<f32>(_e3537.x, _e3537.y, _e3539.x) * 0.282095f) + (vec3<f32>(_e3539.y, _e3541.x, _e3541.y) * _e3177)) + (vec3<f32>(_e3543.x, _e3543.y, _e3545.x) * _e3178)) + (vec3<f32>(_e3545.y, _e3547.x, _e3547.y) * _e3179)) + (vec3<f32>(_e3549.x, _e3549.y, _e3551.x) * _e3181)) + (vec3<f32>(_e3551.y, _e3553.x, _e3553.y) * _e3183)) + (vec3<f32>(_e3555.x, _e3555.y, _e3557.x) * _e3187)) + (vec3<f32>(_e3557.y, _e3559.x, _e3559.y) * _e3188)) + (vec3<f32>(_e3561.x, _e3561.y, unpack2x16float(_e3535.y).x) * _e3192)) * _e3521);
                    let _e3624 = min((_e3174 + vec3<i32>(1i, 1i, 0i)), _e3193);
                    let _e3633 = (_e3144 + ((_e3624.x + (_e3170.x * (_e3624.y + (_e3170.y * _e3624.z)))) * 4i));
                    let _e3640 = ((((((vec3<f32>(_e3624) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3133) * _e3107) * 2f) - _e3107) - _e3106);
                    let _e3646 = (dot((_e3640 * inverseSqrt(max(dot(_e3640, _e3640), 0.0000000001f))), _e3148) + 1f);
                    let _e3647 = (_e3176.x * _e3176.y);
                    let _e3653 = (_e3633 + 3i);
                    let _e3657 = global_5.member[_e3653][1u];
                    let _e3662 = (((_e3647 * _e3206.z) * ((0.25f * (_e3646 * _e3646)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3657).y > 0.5f)));
                    let _e3665 = global_5.member[_e3633];
                    let _e3669 = global_5.member[(_e3633 + 1i)];
                    let _e3673 = global_5.member[(_e3633 + 2i)];
                    let _e3676 = global_5.member[_e3653];
                    let _e3678 = unpack2x16float(_e3665.x);
                    let _e3680 = unpack2x16float(_e3665.y);
                    let _e3682 = unpack2x16float(_e3665.z);
                    let _e3684 = unpack2x16float(_e3665.w);
                    let _e3686 = unpack2x16float(_e3669.x);
                    let _e3688 = unpack2x16float(_e3669.y);
                    let _e3690 = unpack2x16float(_e3669.z);
                    let _e3692 = unpack2x16float(_e3669.w);
                    let _e3694 = unpack2x16float(_e3673.x);
                    let _e3696 = unpack2x16float(_e3673.y);
                    let _e3698 = unpack2x16float(_e3673.z);
                    let _e3700 = unpack2x16float(_e3673.w);
                    let _e3702 = unpack2x16float(_e3676.x);
                    let _e3758 = ((((((((((vec3<f32>(_e3678.x, _e3678.y, _e3680.x) * 0.282095f) + (vec3<f32>(_e3680.y, _e3682.x, _e3682.y) * _e3177)) + (vec3<f32>(_e3684.x, _e3684.y, _e3686.x) * _e3178)) + (vec3<f32>(_e3686.y, _e3688.x, _e3688.y) * _e3179)) + (vec3<f32>(_e3690.x, _e3690.y, _e3692.x) * _e3181)) + (vec3<f32>(_e3692.y, _e3694.x, _e3694.y) * _e3183)) + (vec3<f32>(_e3696.x, _e3696.y, _e3698.x) * _e3187)) + (vec3<f32>(_e3698.y, _e3700.x, _e3700.y) * _e3188)) + (vec3<f32>(_e3702.x, _e3702.y, unpack2x16float(_e3676.y).x) * _e3192)) * _e3662);
                    let _e3765 = min((_e3174 + vec3<i32>(0i, 0i, 1i)), _e3193);
                    let _e3774 = (_e3144 + ((_e3765.x + (_e3170.x * (_e3765.y + (_e3170.y * _e3765.z)))) * 4i));
                    let _e3781 = ((((((vec3<f32>(_e3765) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3133) * _e3107) * 2f) - _e3107) - _e3106);
                    let _e3787 = (dot((_e3781 * inverseSqrt(max(dot(_e3781, _e3781), 0.0000000001f))), _e3148) + 1f);
                    let _e3794 = (_e3774 + 3i);
                    let _e3798 = global_5.member[_e3794][1u];
                    let _e3803 = (((_e3222 * _e3176.z) * ((0.25f * (_e3787 * _e3787)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3798).y > 0.5f)));
                    let _e3806 = global_5.member[_e3774];
                    let _e3810 = global_5.member[(_e3774 + 1i)];
                    let _e3814 = global_5.member[(_e3774 + 2i)];
                    let _e3817 = global_5.member[_e3794];
                    let _e3819 = unpack2x16float(_e3806.x);
                    let _e3821 = unpack2x16float(_e3806.y);
                    let _e3823 = unpack2x16float(_e3806.z);
                    let _e3825 = unpack2x16float(_e3806.w);
                    let _e3827 = unpack2x16float(_e3810.x);
                    let _e3829 = unpack2x16float(_e3810.y);
                    let _e3831 = unpack2x16float(_e3810.z);
                    let _e3833 = unpack2x16float(_e3810.w);
                    let _e3835 = unpack2x16float(_e3814.x);
                    let _e3837 = unpack2x16float(_e3814.y);
                    let _e3839 = unpack2x16float(_e3814.z);
                    let _e3841 = unpack2x16float(_e3814.w);
                    let _e3843 = unpack2x16float(_e3817.x);
                    let _e3899 = ((((((((((vec3<f32>(_e3819.x, _e3819.y, _e3821.x) * 0.282095f) + (vec3<f32>(_e3821.y, _e3823.x, _e3823.y) * _e3177)) + (vec3<f32>(_e3825.x, _e3825.y, _e3827.x) * _e3178)) + (vec3<f32>(_e3827.y, _e3829.x, _e3829.y) * _e3179)) + (vec3<f32>(_e3831.x, _e3831.y, _e3833.x) * _e3181)) + (vec3<f32>(_e3833.y, _e3835.x, _e3835.y) * _e3183)) + (vec3<f32>(_e3837.x, _e3837.y, _e3839.x) * _e3187)) + (vec3<f32>(_e3839.y, _e3841.x, _e3841.y) * _e3188)) + (vec3<f32>(_e3843.x, _e3843.y, unpack2x16float(_e3817.y).x) * _e3192)) * _e3803);
                    let _e3906 = min((_e3174 + vec3<i32>(1i, 0i, 1i)), _e3193);
                    let _e3915 = (_e3144 + ((_e3906.x + (_e3170.x * (_e3906.y + (_e3170.y * _e3906.z)))) * 4i));
                    let _e3922 = ((((((vec3<f32>(_e3906) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3133) * _e3107) * 2f) - _e3107) - _e3106);
                    let _e3928 = (dot((_e3922 * inverseSqrt(max(dot(_e3922, _e3922), 0.0000000001f))), _e3148) + 1f);
                    let _e3934 = (_e3915 + 3i);
                    let _e3938 = global_5.member[_e3934][1u];
                    let _e3943 = (((_e3364 * _e3176.z) * ((0.25f * (_e3928 * _e3928)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3938).y > 0.5f)));
                    let _e3946 = global_5.member[_e3915];
                    let _e3950 = global_5.member[(_e3915 + 1i)];
                    let _e3954 = global_5.member[(_e3915 + 2i)];
                    let _e3957 = global_5.member[_e3934];
                    let _e3959 = unpack2x16float(_e3946.x);
                    let _e3961 = unpack2x16float(_e3946.y);
                    let _e3963 = unpack2x16float(_e3946.z);
                    let _e3965 = unpack2x16float(_e3946.w);
                    let _e3967 = unpack2x16float(_e3950.x);
                    let _e3969 = unpack2x16float(_e3950.y);
                    let _e3971 = unpack2x16float(_e3950.z);
                    let _e3973 = unpack2x16float(_e3950.w);
                    let _e3975 = unpack2x16float(_e3954.x);
                    let _e3977 = unpack2x16float(_e3954.y);
                    let _e3979 = unpack2x16float(_e3954.z);
                    let _e3981 = unpack2x16float(_e3954.w);
                    let _e3983 = unpack2x16float(_e3957.x);
                    let _e4039 = ((((((((((vec3<f32>(_e3959.x, _e3959.y, _e3961.x) * 0.282095f) + (vec3<f32>(_e3961.y, _e3963.x, _e3963.y) * _e3177)) + (vec3<f32>(_e3965.x, _e3965.y, _e3967.x) * _e3178)) + (vec3<f32>(_e3967.y, _e3969.x, _e3969.y) * _e3179)) + (vec3<f32>(_e3971.x, _e3971.y, _e3973.x) * _e3181)) + (vec3<f32>(_e3973.y, _e3975.x, _e3975.y) * _e3183)) + (vec3<f32>(_e3977.x, _e3977.y, _e3979.x) * _e3187)) + (vec3<f32>(_e3979.y, _e3981.x, _e3981.y) * _e3188)) + (vec3<f32>(_e3983.x, _e3983.y, unpack2x16float(_e3957.y).x) * _e3192)) * _e3943);
                    let _e4046 = min((_e3174 + vec3<i32>(0i, 1i, 1i)), _e3193);
                    let _e4055 = (_e3144 + ((_e4046.x + (_e3170.x * (_e4046.y + (_e3170.y * _e4046.z)))) * 4i));
                    let _e4062 = ((((((vec3<f32>(_e4046) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3133) * _e3107) * 2f) - _e3107) - _e3106);
                    let _e4068 = (dot((_e4062 * inverseSqrt(max(dot(_e4062, _e4062), 0.0000000001f))), _e3148) + 1f);
                    let _e4074 = (_e4055 + 3i);
                    let _e4078 = global_5.member[_e4074][1u];
                    let _e4083 = (((_e3506 * _e3176.z) * ((0.25f * (_e4068 * _e4068)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4078).y > 0.5f)));
                    let _e4086 = global_5.member[_e4055];
                    let _e4090 = global_5.member[(_e4055 + 1i)];
                    let _e4094 = global_5.member[(_e4055 + 2i)];
                    let _e4097 = global_5.member[_e4074];
                    let _e4099 = unpack2x16float(_e4086.x);
                    let _e4101 = unpack2x16float(_e4086.y);
                    let _e4103 = unpack2x16float(_e4086.z);
                    let _e4105 = unpack2x16float(_e4086.w);
                    let _e4107 = unpack2x16float(_e4090.x);
                    let _e4109 = unpack2x16float(_e4090.y);
                    let _e4111 = unpack2x16float(_e4090.z);
                    let _e4113 = unpack2x16float(_e4090.w);
                    let _e4115 = unpack2x16float(_e4094.x);
                    let _e4117 = unpack2x16float(_e4094.y);
                    let _e4119 = unpack2x16float(_e4094.z);
                    let _e4121 = unpack2x16float(_e4094.w);
                    let _e4123 = unpack2x16float(_e4097.x);
                    let _e4179 = ((((((((((vec3<f32>(_e4099.x, _e4099.y, _e4101.x) * 0.282095f) + (vec3<f32>(_e4101.y, _e4103.x, _e4103.y) * _e3177)) + (vec3<f32>(_e4105.x, _e4105.y, _e4107.x) * _e3178)) + (vec3<f32>(_e4107.y, _e4109.x, _e4109.y) * _e3179)) + (vec3<f32>(_e4111.x, _e4111.y, _e4113.x) * _e3181)) + (vec3<f32>(_e4113.y, _e4115.x, _e4115.y) * _e3183)) + (vec3<f32>(_e4117.x, _e4117.y, _e4119.x) * _e3187)) + (vec3<f32>(_e4119.y, _e4121.x, _e4121.y) * _e3188)) + (vec3<f32>(_e4123.x, _e4123.y, unpack2x16float(_e4097.y).x) * _e3192)) * _e4083);
                    let _e4186 = min((_e3174 + vec3<i32>(1i, 1i, 1i)), _e3193);
                    let _e4195 = (_e3144 + ((_e4186.x + (_e3170.x * (_e4186.y + (_e3170.y * _e4186.z)))) * 4i));
                    let _e4202 = ((((((vec3<f32>(_e4186) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3133) * _e3107) * 2f) - _e3107) - _e3106);
                    let _e4208 = (dot((_e4202 * inverseSqrt(max(dot(_e4202, _e4202), 0.0000000001f))), _e3148) + 1f);
                    let _e4214 = (_e4195 + 3i);
                    let _e4218 = global_5.member[_e4214][1u];
                    let _e4223 = (((_e3647 * _e3176.z) * ((0.25f * (_e4208 * _e4208)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4218).y > 0.5f)));
                    let _e4226 = global_5.member[_e4195];
                    let _e4230 = global_5.member[(_e4195 + 1i)];
                    let _e4234 = global_5.member[(_e4195 + 2i)];
                    let _e4237 = global_5.member[_e4214];
                    let _e4239 = unpack2x16float(_e4226.x);
                    let _e4241 = unpack2x16float(_e4226.y);
                    let _e4243 = unpack2x16float(_e4226.z);
                    let _e4245 = unpack2x16float(_e4226.w);
                    let _e4247 = unpack2x16float(_e4230.x);
                    let _e4249 = unpack2x16float(_e4230.y);
                    let _e4251 = unpack2x16float(_e4230.z);
                    let _e4253 = unpack2x16float(_e4230.w);
                    let _e4255 = unpack2x16float(_e4234.x);
                    let _e4257 = unpack2x16float(_e4234.y);
                    let _e4259 = unpack2x16float(_e4234.z);
                    let _e4261 = unpack2x16float(_e4234.w);
                    let _e4263 = unpack2x16float(_e4237.x);
                    let _e4319 = ((((((((((vec3<f32>(_e4239.x, _e4239.y, _e4241.x) * 0.282095f) + (vec3<f32>(_e4241.y, _e4243.x, _e4243.y) * _e3177)) + (vec3<f32>(_e4245.x, _e4245.y, _e4247.x) * _e3178)) + (vec3<f32>(_e4247.y, _e4249.x, _e4249.y) * _e3179)) + (vec3<f32>(_e4251.x, _e4251.y, _e4253.x) * _e3181)) + (vec3<f32>(_e4253.y, _e4255.x, _e4255.y) * _e3183)) + (vec3<f32>(_e4257.x, _e4257.y, _e4259.x) * _e3187)) + (vec3<f32>(_e4259.y, _e4261.x, _e4261.y) * _e3188)) + (vec3<f32>(_e4263.x, _e4263.y, unpack2x16float(_e4237.y).x) * _e3192)) * _e4223);
                    let _e4324 = (((((((vec4<f32>(_e3334.x, _e3334.y, _e3334.z, _e3238) + vec4<f32>(_e3475.x, _e3475.y, _e3475.z, _e3379)) + vec4<f32>(_e3617.x, _e3617.y, _e3617.z, _e3521)) + vec4<f32>(_e3758.x, _e3758.y, _e3758.z, _e3662)) + vec4<f32>(_e3899.x, _e3899.y, _e3899.z, _e3803)) + vec4<f32>(_e4039.x, _e4039.y, _e4039.z, _e3943)) + vec4<f32>(_e4179.x, _e4179.y, _e4179.z, _e4083)) + vec4<f32>(_e4319.x, _e4319.y, _e4319.z, _e4223));
                    phi_29066_ = _e3069;
                    if (_e4324.w > 0.00001f) {
                        phi_29066_ = mix(_e3069, ((max(_e4324.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e4324.w)) * _e3138.z), vec3(_e3126));
                    }
                    let _e4336 = phi_29066_;
                    phi_29065_ = _e4336;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4338 = phi_29065_;
                    phi_28716_ = _e4338;
                    phi_28715_ = (_e3071 + 1i);
                }
            }
            let _e4341 = local_59;
            phi_28726_ = (_e2990 + ((_e2896 * (_e4341 - _e3062)) * _e2893));
        }
        let _e4347 = phi_28726_;
        let _e4350 = global.member_13[3u];
        phi_28725_ = _e4347;
        if (_e4350 > 0.5f) {
            let _e4353 = global.member_11;
            let _e4358 = global.member_11[3u];
            let _e4360 = global_3;
            let _e4361 = _e4360.xy;
            let _e4363 = global.member_12;
            let _e4368 = global.member_13;
            let _e4371 = clamp(floor((_e4361 * _e4363.xy)), vec2<f32>(0f, 0f), (_e4368.xy - vec2<f32>(1f, 1f)));
            let _e4376 = global.member_12[2u];
            let _e4380 = global.member_12[3u];
            let _e4385 = global.member_13[2u];
            let _e4390 = global.member_13[1u];
            let _e4396 = global.member_13[0u];
            let _e4400 = u32(((((clamp(floor(((log2(max((dot(_e4353.xyz, _e2012) + _e4358), 0.000001f)) * _e4376) + _e4380)), 0f, (_e4385 - 1f)) * _e4390) + _e4371.y) * _e4396) + _e4371.x));
            let _e4407 = global_24.member[(_e4400 >> bitcast<u32>(2i))][(_e4400 & 3u)];
            let _e4408 = (_e4407 & 65535u);
            phi_28727_ = _e4347;
            phi_28723_ = _e4408;
            loop {
                let _e4412 = phi_28727_;
                let _e4414 = phi_28723_;
                local_90 = _e4412;
                if (_e4414 < (_e4408 + (_e4407 >> bitcast<u32>(16i)))) {
                    let _e4417 = (_e4414 / 3u);
                    let _e4424 = global_25.member[(_e4417 >> bitcast<u32>(2i))][(_e4417 & 3u)];
                    let _e4430 = ((_e4424 >> bitcast<u32>(((_e4414 - (_e4417 * 3u)) * 10u))) & 1023u);
                    let _e4433 = global_21.member[_e4430];
                    let _e4435 = (_e4433.xyz - _e2012);
                    let _e4436 = dot(_e4435, _e4435);
                    let _e4438 = (_e4436 * _e4433.w);
                    let _e4441 = clamp((1f - (_e4438 * _e4438)), 0f, 1f);
                    let _e4444 = (_e4435 * inverseSqrt(max(_e4436, 0.00000001f)));
                    let _e4447 = global_22.member[_e4430];
                    let _e4450 = global_23.member[_e4430];
                    let _e4458 = clamp(((dot(-(_e4444), _e4450.xyz) * _e4447.w) + _e4450.w), 0f, 1f);
                    let _e4465 = (_e4447.xyz * ((((_e4441 * _e4441) * _e4458) * _e4458) / max(_e4436, 0.0001f)));
                    phi_28972_ = _e4465;
                    if _e2022 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4469 = global.member_21[2u];
                                let _e4470 = u32(_e4469);
                                if (_e4430 < _e4470) {
                                    let _e4474 = global.member_26[_e4430];
                                    let _e4477 = global.member_15[_e4430];
                                    let _e4486 = (_e4474.z * max((_e4477 * vec4<f32>(_e2012.x, _e2012.y, _e2012.z, 1f)).w, 0f));
                                    let _e4489 = global.member_25[0u];
                                    let _e4495 = global.member_25[1u];
                                    let _e4498 = ((_e2012 + (_e2019 * (_e4486 * _e4489))) + (_e4444 * (_e4486 * _e4495)));
                                    let _e4503 = (_e4477 * vec4<f32>(_e4498.x, _e4498.y, _e4498.z, 1f));
                                    if (_e4503.w <= 0f) {
                                        phi_28909_ = 1f;
                                        break;
                                    }
                                    let _e4508 = (_e4503.xyz / vec3(_e4503.w));
                                    let _e4510 = (_e4508.x < 0f);
                                    phi_14042_ = _e4510;
                                    if !(_e4510) {
                                        phi_14042_ = (_e4508.x > 1f);
                                    }
                                    let _e4514 = phi_14042_;
                                    phi_14049_ = _e4514;
                                    if !(_e4514) {
                                        phi_14049_ = (_e4508.y < 0f);
                                    }
                                    let _e4519 = phi_14049_;
                                    phi_14056_ = _e4519;
                                    if !(_e4519) {
                                        phi_14056_ = (_e4508.y > 1f);
                                    }
                                    let _e4524 = phi_14056_;
                                    phi_14063_ = _e4524;
                                    if !(_e4524) {
                                        phi_14063_ = (_e4508.z > 1f);
                                    }
                                    let _e4529 = phi_14063_;
                                    if _e4529 {
                                        phi_28909_ = 1f;
                                        break;
                                    }
                                    let _e4532 = _e4474.xy;
                                    let _e4534 = global.member_23;
                                    let _e4535 = _e4534.zw;
                                    let _e4538 = global.member_25[3u];
                                    let _e4540 = (_e4532 + (_e4508.xy * _e4535));
                                    let _e4542 = global.member_22;
                                    let _e4543 = _e4542.xy;
                                    let _e4544 = (_e4543 * 0.5f);
                                    let _e4545 = (_e4532 + _e4544);
                                    let _e4547 = ((_e4532 + _e4535) - _e4544);
                                    let _e4552 = vec4<f32>(_e4545.x, _e4545.y, _e4547.x, _e4547.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4556 = global.member_25[2u];
                                            let _e4557 = i32(_e4556);
                                            if (_e4557 > 0i) {
                                                let _e4562 = global.member_10[3u];
                                                let _e4570 = (fract((52.982918f * fract(dot((_e4361 + vec2((5.588238f * _e4562))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_28908_ = vec2<f32>(cos(_e4570), sin(_e4570));
                                                phi_28906_ = 0f;
                                                phi_28905_ = 0f;
                                                phi_28904_ = 0i;
                                                loop {
                                                    let _e4577 = phi_28908_;
                                                    let _e4579 = phi_28906_;
                                                    let _e4581 = phi_28905_;
                                                    let _e4583 = phi_28904_;
                                                    local_60 = _e4581;
                                                    local_61 = _e4579;
                                                    if (_e4583 < _e4557) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4587 = ((f32(_e4583) + 0.5f) * (1f / f32(_e4557)));
                                                        let _e4591 = (1f - (0.5f * _e4587));
                                                        let _e4596 = clamp((_e4540 + ((_e4577 * sqrt(_e4587)) * (_e4543 * _e4538))), _e4552.xy, _e4552.zw);
                                                        let _e4601 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4596.x, _e4596.y, _e4508.z).xy, _e4508.z);
                                                        phi_28908_ = vec2<f32>(((_e4577.x * -0.7373688f) - (_e4577.y * 0.6754903f)), ((_e4577.x * 0.6754903f) + (_e4577.y * -0.7373688f)));
                                                        phi_28906_ = (_e4579 + _e4591);
                                                        phi_28905_ = (_e4581 + (_e4591 * _e4601));
                                                        phi_28904_ = (_e4583 + 1i);
                                                    }
                                                }
                                                let _e4616 = local_60;
                                                let _e4618 = local_61;
                                                phi_28907_ = (_e4616 / _e4618);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4623 = global.member_22[2u];
                                                    let _e4624 = i32(_e4623);
                                                    if (_e4624 <= 0i) {
                                                        let _e4628 = clamp(_e4540, _e4552.xy, _e4552.zw);
                                                        let _e4633 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4628.x, _e4628.y, _e4508.z).xy, _e4508.z);
                                                        phi_28903_ = _e4633;
                                                        break;
                                                    }
                                                    let _e4635 = ((_e4540 / _e4543) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4636 = floor(_e4635);
                                                    let _e4637 = (_e4635 - _e4636);
                                                    let _e4639 = (_e4624 == 1i);
                                                    if _e4639 {
                                                        let _e4640 = (_e4637 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4640);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4640);
                                                        let _e4646 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4637) / _e4646) - vec2<f32>(1f, 1f));
                                                        let _e4650 = local_16[1i];
                                                        local_17[1i] = ((_e4637 / _e4650) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4654 = (_e4637 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4654);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4654);
                                                        let _e4662 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4637 * 2f)) / _e4662) - vec2<f32>(2f, 2f));
                                                        let _e4667 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4637) / _e4667);
                                                        let _e4670 = local_16[2i];
                                                        local_17[2i] = ((_e4637 / _e4670) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4675 = select(3i, 2i, _e4639);
                                                    phi_28896_ = 0f;
                                                    phi_28893_ = 0i;
                                                    loop {
                                                        let _e4677 = phi_28896_;
                                                        let _e4679 = phi_28893_;
                                                        local_62 = _e4677;
                                                        if (_e4679 < _e4675) {
                                                            phi_28902_ = _e4677;
                                                            phi_28899_ = 0i;
                                                            loop {
                                                                let _e4682 = phi_28902_;
                                                                let _e4684 = phi_28899_;
                                                                local_88 = _e4682;
                                                                if (_e4684 < _e4675) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4688 = local_17[_e4684][0u];
                                                                    let _e4691 = local_17[_e4679][1u];
                                                                    let _e4697 = clamp((_e4543 * ((_e4636 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4688, _e4691))), _e4552.xy, _e4552.zw);
                                                                    let _e4700 = local_16[_e4684][0u];
                                                                    let _e4703 = local_16[_e4679][1u];
                                                                    let _e4709 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4697.x, _e4697.y, _e4508.z).xy, _e4508.z);
                                                                    phi_28902_ = (_e4682 + ((_e4700 * _e4703) * _e4709));
                                                                    phi_28899_ = (_e4684 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9925 = local_88;
                                                            phi_28896_ = _e9925;
                                                            phi_28893_ = (_e4679 + 1i);
                                                        }
                                                    }
                                                    let _e4715 = local_62;
                                                    phi_28903_ = (_e4715 * select(0.0069444445f, 0.0625f, _e4639));
                                                    break;
                                                }
                                            }
                                            let _e4718 = phi_28903_;
                                            phi_28907_ = _e4718;
                                            break;
                                        }
                                    }
                                    let _e4720 = phi_28907_;
                                    phi_28909_ = _e4720;
                                    break;
                                }
                                let _e4721 = (_e4430 - _e4470);
                                let _e4724 = global.member_21[3u];
                                if (_e4721 >= u32(_e4724)) {
                                    phi_28909_ = 1f;
                                    break;
                                }
                                let _e4729 = global.member_27[_e4721];
                                let _e4732 = global.member_28[_e4721];
                                let _e4734 = _e4729.xyz;
                                let _e4737 = (_e4729.w * length((_e2012 - _e4734)));
                                let _e4740 = global.member_25[0u];
                                let _e4746 = global.member_25[1u];
                                let _e4750 = (((_e2012 + (_e2019 * (_e4737 * _e4740))) + (_e4444 * (_e4737 * _e4746))) - _e4734);
                                let _e4751 = abs(_e4750);
                                let _e4754 = (_e4751.x >= _e4751.y);
                                phi_14135_ = _e4754;
                                if _e4754 {
                                    phi_14135_ = (_e4751.x >= _e4751.z);
                                }
                                let _e4758 = phi_14135_;
                                if _e4758 {
                                    phi_28875_ = select(1i, 0i, (_e4750.x > 0f));
                                    phi_28873_ = _e4751.x;
                                } else {
                                    let _e4763 = (_e4751.y >= _e4751.z);
                                    if _e4763 {
                                        phi_28876_ = select(3i, 2i, (_e4750.y > 0f));
                                    } else {
                                        phi_28876_ = select(5i, 4i, (_e4750.z > 0f));
                                    }
                                    let _e4771 = phi_28876_;
                                    phi_28875_ = _e4771;
                                    phi_28873_ = select(_e4751.z, _e4751.y, _e4763);
                                }
                                let _e4774 = phi_28875_;
                                let _e4776 = phi_28873_;
                                if (_e4776 <= 0f) {
                                    phi_28909_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4779 = local_18[_e4774];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4782 = local_19[_e4774];
                                let _e4787 = global.member_24[2u];
                                let _e4790 = (vec2<f32>(dot(_e4750, _e4779), dot(_e4750, _e4782)) / vec2((_e4776 * _e4787)));
                                let _e4794 = (_e4732.z + (_e4732.w / _e4776));
                                if (_e4794 > 1f) {
                                    phi_28909_ = 1f;
                                    break;
                                }
                                let _e4809 = global.member_24;
                                let _e4810 = _e4809.xy;
                                let _e4812 = (_e4732.xy + (vec2<f32>(f32((_e4774 - (i32(floor((f32(_e4774) / f32(3i)))) * 3i))), f32((_e4774 / 3i))) * _e4810));
                                let _e4822 = global.member_25[3u];
                                let _e4824 = (_e4812 + (vec2<f32>((0.5f + (0.5f * _e4790.x)), (0.5f - (0.5f * _e4790.y))) * _e4810));
                                let _e4826 = global.member_22;
                                let _e4827 = _e4826.xy;
                                let _e4828 = (_e4827 * 0.5f);
                                let _e4829 = (_e4812 + _e4828);
                                let _e4831 = ((_e4812 + _e4810) - _e4828);
                                let _e4836 = vec4<f32>(_e4829.x, _e4829.y, _e4831.x, _e4831.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4840 = global.member_25[2u];
                                        let _e4841 = i32(_e4840);
                                        if (_e4841 > 0i) {
                                            let _e4846 = global.member_10[3u];
                                            let _e4854 = (fract((52.982918f * fract(dot((_e4361 + vec2((5.588238f * _e4846))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28892_ = vec2<f32>(cos(_e4854), sin(_e4854));
                                            phi_28890_ = 0f;
                                            phi_28889_ = 0f;
                                            phi_28888_ = 0i;
                                            loop {
                                                let _e4861 = phi_28892_;
                                                let _e4863 = phi_28890_;
                                                let _e4865 = phi_28889_;
                                                let _e4867 = phi_28888_;
                                                local_63 = _e4865;
                                                local_64 = _e4863;
                                                if (_e4867 < _e4841) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4871 = ((f32(_e4867) + 0.5f) * (1f / f32(_e4841)));
                                                    let _e4875 = (1f - (0.5f * _e4871));
                                                    let _e4880 = clamp((_e4824 + ((_e4861 * sqrt(_e4871)) * (_e4827 * _e4822))), _e4836.xy, _e4836.zw);
                                                    let _e4885 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4880.x, _e4880.y, _e4794).xy, _e4794);
                                                    phi_28892_ = vec2<f32>(((_e4861.x * -0.7373688f) - (_e4861.y * 0.6754903f)), ((_e4861.x * 0.6754903f) + (_e4861.y * -0.7373688f)));
                                                    phi_28890_ = (_e4863 + _e4875);
                                                    phi_28889_ = (_e4865 + (_e4875 * _e4885));
                                                    phi_28888_ = (_e4867 + 1i);
                                                }
                                            }
                                            let _e4900 = local_63;
                                            let _e4902 = local_64;
                                            phi_28891_ = (_e4900 / _e4902);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4907 = global.member_22[2u];
                                                let _e4908 = i32(_e4907);
                                                if (_e4908 <= 0i) {
                                                    let _e4912 = clamp(_e4824, _e4836.xy, _e4836.zw);
                                                    let _e4917 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4912.x, _e4912.y, _e4794).xy, _e4794);
                                                    phi_28887_ = _e4917;
                                                    break;
                                                }
                                                let _e4919 = ((_e4824 / _e4827) + vec2<f32>(0.5f, 0.5f));
                                                let _e4920 = floor(_e4919);
                                                let _e4921 = (_e4919 - _e4920);
                                                let _e4923 = (_e4908 == 1i);
                                                if _e4923 {
                                                    let _e4924 = (_e4921 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4924);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4924);
                                                    let _e4930 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4921) / _e4930) - vec2<f32>(1f, 1f));
                                                    let _e4934 = local_14[1i];
                                                    local_15[1i] = ((_e4921 / _e4934) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4938 = (_e4921 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4938);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4938);
                                                    let _e4946 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4921 * 2f)) / _e4946) - vec2<f32>(2f, 2f));
                                                    let _e4951 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4921) / _e4951);
                                                    let _e4954 = local_14[2i];
                                                    local_15[2i] = ((_e4921 / _e4954) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4959 = select(3i, 2i, _e4923);
                                                phi_28880_ = 0f;
                                                phi_28877_ = 0i;
                                                loop {
                                                    let _e4961 = phi_28880_;
                                                    let _e4963 = phi_28877_;
                                                    local_65 = _e4961;
                                                    if (_e4963 < _e4959) {
                                                        phi_28886_ = _e4961;
                                                        phi_28883_ = 0i;
                                                        loop {
                                                            let _e4966 = phi_28886_;
                                                            let _e4968 = phi_28883_;
                                                            local_89 = _e4966;
                                                            if (_e4968 < _e4959) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4972 = local_15[_e4968][0u];
                                                                let _e4975 = local_15[_e4963][1u];
                                                                let _e4981 = clamp((_e4827 * ((_e4920 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4972, _e4975))), _e4836.xy, _e4836.zw);
                                                                let _e4984 = local_14[_e4968][0u];
                                                                let _e4987 = local_14[_e4963][1u];
                                                                let _e4993 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4981.x, _e4981.y, _e4794).xy, _e4794);
                                                                phi_28886_ = (_e4966 + ((_e4984 * _e4987) * _e4993));
                                                                phi_28883_ = (_e4968 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9944 = local_89;
                                                        phi_28880_ = _e9944;
                                                        phi_28877_ = (_e4963 + 1i);
                                                    }
                                                }
                                                let _e4999 = local_65;
                                                phi_28887_ = (_e4999 * select(0.0069444445f, 0.0625f, _e4923));
                                                break;
                                            }
                                        }
                                        let _e5002 = phi_28887_;
                                        phi_28891_ = _e5002;
                                        break;
                                    }
                                }
                                let _e5004 = phi_28891_;
                                phi_28909_ = _e5004;
                                break;
                            }
                        }
                        let _e5006 = phi_28909_;
                        phi_28972_ = (_e4465 * _e5006);
                    }
                    let _e5009 = phi_28972_;
                    let _e5010 = dot(_e2004, _e4444);
                    local_87 = (_e4412 + (((_e2896 * max(_e5010, 0f)) * _e5009) + (_e5009 * ((pow(max(dot(_e2004, normalize((_e4444 + _e2014))), 0f), _e2904) * _e2908) * step(0f, _e5010)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9911 = local_87;
                    phi_28727_ = _e9911;
                    phi_28723_ = (_e4414 + bitcast<u32>(1i));
                }
            }
            let _e9955 = local_90;
            phi_28725_ = _e9955;
        }
        let _e5028 = phi_28725_;
        phi_28729_ = _e2896;
        phi_28724_ = _e5028;
    } else {
        if _e355 {
            phi_27487_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e505.x > 0f) {
                let _e5033 = textureSampleGrad(global_31, global_11, _e503, _e501.xy, _e501.zw);
                phi_27487_ = (_e5033 * _e505.x);
            }
            let _e5036 = phi_27487_;
            phi_27501_ = _e5036;
            if (_e505.y > 0f) {
                let _e5041 = textureSampleGrad(global_31, global_11, _e499, _e497.xy, _e497.zw);
                phi_27501_ = (_e5036 + (_e5041 * _e505.y));
            }
            let _e5045 = phi_27501_;
            phi_27502_ = _e5045;
            if (_e505.z > 0f) {
                let _e5050 = textureSampleGrad(global_31, global_11, _e495, _e493.xy, _e493.zw);
                phi_27502_ = (_e5045 + (_e5050 * _e505.z));
            }
            let _e5054 = phi_27502_;
            phi_27503_ = _e5054;
        } else {
            let _e5055 = textureSample(global_31, global_11, _e351);
            phi_27503_ = _e5055;
        }
        let _e5057 = phi_27503_;
        let _e5060 = global_14.member_4[0u];
        let _e5063 = clamp((_e5060 * _e5057.z), 0f, 1f);
        let _e5066 = global_14.member_4[1u];
        let _e5069 = clamp((_e5066 * _e5057.y), 0.045f, 1f);
        phi_27692_ = _e5069;
        phi_27691_ = _e5063;
        if (_e946 > 0f) {
            phi_27692_ = mix(_e5069, max(_e944.x, 0.045f), _e946);
            phi_27691_ = mix(_e5063, _e944.y, _e946);
        }
        let _e5077 = phi_27692_;
        let _e5079 = phi_27691_;
        switch bitcast<i32>(0u) {
            default: {
                if ((_e1981 + _e1979) <= 0f) {
                    phi_27992_ = _e5077;
                    phi_27991_ = _e5079;
                    phi_27990_ = _e2799;
                    break;
                }
                let _e5088 = mix(1f, 0.2f, ((1f - _e5079) * clamp(((_e5077 - 0.5f) * 2.5f), 0f, 1f)));
                let _e5093 = (_e5077 * mix(1f, _e5088, (0.5f * _e1981)));
                phi_27992_ = clamp(mix(mix(mix(_e5093, min(_e5093, 0.3f), (_e1981 * 0.6f)), 0.03f, _e1977), 0.75f, _e1979), 0.045f, 1f);
                phi_27991_ = mix(mix(_e5079, 0f, _e1977), 0f, _e1979);
                phi_27990_ = ((_e2799 * mix(1f, _e5088, _e1981)) * mix(1f, 0.7f, _e1977));
                break;
            }
        }
        let _e5105 = phi_27992_;
        let _e5107 = phi_27991_;
        let _e5109 = phi_27990_;
        let _e5110 = (_e5105 * _e5105);
        let _e5112 = (_e5109 * (1f - _e5107));
        let _e5114 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e5109, vec3(_e5107));
        let _e5115 = (_e1995 > 0f);
        phi_28020_ = _e2004;
        if _e5115 {
            let _e5116 = dpdx(_e2012);
            let _e5117 = dpdy(_e2012);
            let _e5118 = cross(_e5116, _e5117);
            phi_28021_ = _e2004;
            if (dot(_e5118, _e5118) > 0.00000000000000000001f) {
                phi_28021_ = normalize(((normalize(_e5118) * select(1f, -1f, (dot(_e5118, _e2014) < 0f))) + (_e2004 - _e950)));
            }
            let _e5130 = phi_28021_;
            phi_28020_ = _e5130;
        }
        let _e5132 = phi_28020_;
        let _e5134 = max(dot(_e5132, _e2014), 0.0001f);
        let _e5137 = dot(_e5132, _e2008);
        let _e5138 = clamp(_e5137, 0f, 1f);
        let _e5140 = clamp(dot(_e5132, _e2016), 0f, 1f);
        let _e5142 = clamp(dot(_e2014, _e2016), 0f, 1f);
        phi_28025_ = _e5134;
        phi_28024_ = _e5142;
        if _e5115 {
            phi_28025_ = max(_e5134, 0.5f);
            phi_28024_ = max(_e5142, 0.5f);
        }
        let _e5146 = phi_28025_;
        let _e5148 = phi_28024_;
        let _e5151 = (vec3<f32>(1f, 1f, 1f) - _e5114);
        let _e5153 = (_e5114 + (_e5151 * pow((1f - _e5148), 5f)));
        let _e5154 = (_e5110 * _e5110);
        let _e5156 = (_e5154 - 1f);
        let _e5158 = (((_e5140 * _e5140) * _e5156) + 1f);
        let _e5163 = (1f - _e5154);
        let _e5166 = sqrt((((_e5146 * _e5146) * _e5163) + _e5154));
        let _e5185 = ((((((vec3<f32>(1f, 1f, 1f) - _e5153) * _e5112) * clamp(dot(_e2004, _e2008), 0f, 1f)) + (((_e5153 * ((_e5154 / ((3.1415927f * _e5158) * _e5158)) * (0.5f / max(((_e5138 * _e5166) + (_e5146 * sqrt((((_e5138 * _e5138) * _e5163) + _e5154)))), 0.00001f)))) * 3.1415927f) * _e5138)) * _e2806) * _e2797);
        phi_28155_ = _e5185;
        if _e5115 {
            phi_28155_ = (_e5185 + (((((_e5112 * _e2806) * _e2797) * _e1995) * clamp(-(_e5137), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e2014), _e2008), 0f, 1f), 3f)))));
        }
        let _e5201 = phi_28155_;
        let _e5204 = global.member_29[0u];
        let _e5205 = (_e5204 > 0.5f);
        if _e5205 {
            let _e5210 = textureSample(global_12, global_13, (((vec2<f32>(_e5146, _e5105) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e5213 = global.member_29;
            let _e5220 = ((_e5213.z * _e2004.x) - (_e5213.w * _e2004.z));
            let _e5224 = ((_e5213.w * _e2004.x) + (_e5213.z * _e2004.z));
            let _e5228 = (1.092548f * _e5220);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e2004.y), (0.488603f * _e5224), (0.488603f * _e5220), (_e5228 * _e2004.y), ((1.092548f * _e2004.y) * _e5224), (0.315392f * (((3f * _e5224) * _e5224) - 1f)), (_e5228 * _e5224), (0.546274f * ((_e5220 * _e5220) - (_e2004.y * _e2004.y))));
            phi_28058_ = vec3<f32>(0f, 0f, 0f);
            phi_28057_ = 0i;
            loop {
                let _e5243 = phi_28058_;
                let _e5245 = phi_28057_;
                local_66 = _e5243;
                if (_e5245 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5249 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e5245, 0i)), 0i);
                    let _e5252 = local_13[_e5245];
                    phi_28058_ = (_e5243 + (_e5249.xyz * _e5252));
                    phi_28057_ = (_e5245 + 1i);
                }
            }
            let _e5257 = local_66;
            let _e5261 = global.member_29[1u];
            let _e5264 = reflect(-(_e2014), _e5132);
            let _e5281 = vec2<f32>(((atan2(((_e5213.z * _e5264.x) - (_e5213.w * _e5264.z)), -(((_e5213.w * _e5264.x) + (_e5213.z * _e5264.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5264.y, -1f, 1f)) * 0.31830987f));
            let _e5282 = (_e5105 * 5f);
            let _e5284 = min(i32(_e5282), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5286 = local_11[_e5284];
            let _e5290 = ((_e5281 * vec2<f32>(_e5286.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5291 = floor(_e5290);
            let _e5292 = (_e5290 - _e5291);
            let _e5294 = i32(_e5291.x);
            let _e5296 = i32(_e5291.y);
            phi_28061_ = _e5294;
            if (_e5294 < 0i) {
                phi_28061_ = (_e5294 + _e5286.z);
            }
            let _e5301 = phi_28061_;
            phi_28062_ = _e5301;
            if (_e5301 >= _e5286.z) {
                phi_28062_ = (_e5301 - _e5286.z);
            }
            let _e5306 = phi_28062_;
            let _e5307 = (_e5306 + 1i);
            let _e5309 = select(_e5307, 0i, (_e5307 == _e5286.z));
            let _e5313 = min((_e5296 + 1i), (_e5286.w - 1i));
            let _e5314 = max(_e5296, 0i);
            let _e5315 = _e5286.xy;
            let _e5318 = textureLoad(global_10, (_e5315 + vec2<i32>(_e5306, _e5314)), 0i);
            let _e5322 = textureLoad(global_10, (_e5315 + vec2<i32>(_e5309, _e5314)), 0i);
            let _e5326 = textureLoad(global_10, (_e5315 + vec2<i32>(_e5306, _e5313)), 0i);
            let _e5330 = textureLoad(global_10, (_e5315 + vec2<i32>(_e5309, _e5313)), 0i);
            let _e5333 = vec3(_e5292.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5341 = local_12[(_e5284 + 1i)];
            let _e5345 = ((_e5281 * vec2<f32>(_e5341.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5346 = floor(_e5345);
            let _e5347 = (_e5345 - _e5346);
            let _e5349 = i32(_e5346.x);
            let _e5351 = i32(_e5346.y);
            phi_28068_ = _e5349;
            if (_e5349 < 0i) {
                phi_28068_ = (_e5349 + _e5341.z);
            }
            let _e5356 = phi_28068_;
            phi_28069_ = _e5356;
            if (_e5356 >= _e5341.z) {
                phi_28069_ = (_e5356 - _e5341.z);
            }
            let _e5361 = phi_28069_;
            let _e5362 = (_e5361 + 1i);
            let _e5364 = select(_e5362, 0i, (_e5362 == _e5341.z));
            let _e5368 = min((_e5351 + 1i), (_e5341.w - 1i));
            let _e5369 = max(_e5351, 0i);
            let _e5370 = _e5341.xy;
            let _e5373 = textureLoad(global_10, (_e5370 + vec2<i32>(_e5361, _e5369)), 0i);
            let _e5377 = textureLoad(global_10, (_e5370 + vec2<i32>(_e5364, _e5369)), 0i);
            let _e5381 = textureLoad(global_10, (_e5370 + vec2<i32>(_e5361, _e5368)), 0i);
            let _e5385 = textureLoad(global_10, (_e5370 + vec2<i32>(_e5364, _e5368)), 0i);
            let _e5388 = vec3(_e5347.x);
            phi_28112_ = (max(_e5257, vec3<f32>(0f, 0f, 0f)) * _e5261);
            phi_28100_ = _e5210.xy;
            phi_28076_ = (mix(mix(mix(_e5318.xyz, _e5322.xyz, _e5333), mix(_e5326.xyz, _e5330.xyz, _e5333), vec3(_e5292.y)), mix(mix(_e5373.xyz, _e5377.xyz, _e5388), mix(_e5381.xyz, _e5385.xyz, _e5388), vec3(_e5347.y)), vec3((_e5282 - f32(_e5284)))) * _e5261);
        } else {
            let _e5400 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e5105) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e5413 = global.member_9;
            let _e5414 = _e5413.xyz;
            let _e5416 = global.member_8;
            let _e5417 = _e5416.xyz;
            let _e5425 = global.member_8[3u];
            let _e5426 = (mix(_e5414, _e5417, vec3(((_e2004.y * 0.5f) + 0.5f))) * _e5425);
            phi_28112_ = _e5426;
            phi_28100_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e5400.x * _e5400.x), exp2((-9.28f * _e5146))) * _e5400.x) + _e5400.y)) + _e5400.zw);
            phi_28076_ = mix((mix(_e5414, _e5417, vec3(((reflect(-(_e2014), _e5132).y * 0.5f) + 0.5f))) * _e5425), _e5426, vec3(_e5105));
        }
        let _e5438 = phi_28112_;
        let _e5440 = phi_28100_;
        let _e5442 = phi_28076_;
        phi_5977_ = _e2807;
        if _e2807 {
            let _e5445 = global.member_33[2u];
            phi_5977_ = (_e5445 > 0.5f);
        }
        let _e5448 = phi_5977_;
        phi_28121_ = _e5442;
        if _e5448 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5451 = global.member_31;
                    let _e5452 = _e5451.xyz;
                    let _e5455 = global.member_33[0u];
                    let _e5460 = global.member_31[3u];
                    let _e5469 = global.member_32[1u];
                    let _e5475 = global.member_32[0u];
                    let _e5478 = (((_e5475 * (1f - smoothstep((_e5455 * 0.5f), _e5455, abs((dot(_e5452, _e2012) - _e5460))))) * smoothstep(0.5f, 0.9f, dot(_e2019, _e5452))) * (1f - smoothstep((_e5469 * 0.5f), _e5469, _e5105)));
                    if (_e5478 <= 0f) {
                        phi_28097_ = _e5442;
                        break;
                    }
                    let _e5485 = global.member_32[3u];
                    let _e5487 = (_e2012 + ((_e2004 - (_e5452 * dot(_e2004, _e5452))) * _e5485));
                    let _e5489 = global.member_30;
                    let _e5494 = (_e5489 * vec4<f32>(_e5487.x, _e5487.y, _e5487.z, 1f));
                    let _e5506 = global.member_32[2u];
                    phi_28096_ = 0f;
                    phi_28095_ = vec3<f32>(0f, 0f, 0f);
                    phi_28094_ = 0i;
                    loop {
                        let _e5509 = phi_28096_;
                        let _e5511 = phi_28095_;
                        let _e5513 = phi_28094_;
                        local_67 = _e5511;
                        local_68 = _e5509;
                        if (_e5513 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e5515 = f32(_e5513);
                            let _e5520 = (_e5515 * 2.3999631f);
                            let _e5524 = global.member_33[1u];
                            let _e5529 = ((((vec2<f32>(_e5494.x, -(_e5494.y)) / vec2(_e5494.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e5520) * _e5524), sin(_e5520)) * (sqrt(((_e5515 + 0.5f) * 0.083333336f)) * (_e5506 * _e5105))));
                            let _e5531 = min(_e5529, (vec2<f32>(1f, 1f) - _e5529));
                            let _e5535 = smoothstep(0f, 0.04f, min(_e5531.x, _e5531.y));
                            let _e5537 = textureSampleLevel(global_26, global_11, clamp(_e5529, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e5538 = _e5537.xyz;
                            phi_28096_ = (_e5509 + (_e5537.w * _e5535));
                            phi_28095_ = (_e5511 + ((_e5538 / (vec3<f32>(1f, 1f, 1f) - min(_e5538, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e5535));
                            phi_28094_ = (_e5513 + 1i);
                        }
                    }
                    let _e5549 = local_67;
                    let _e5552 = local_68;
                    phi_28097_ = mix(_e5442, ((_e5549 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e5442 * (1f - (_e5552 * 0.083333336f)))), vec3(_e5478));
                    break;
                }
            }
            let _e5560 = phi_28097_;
            phi_28121_ = _e5560;
        }
        let _e5562 = phi_28121_;
        let _e5567 = ((_e5114 * _e5440.x) + vec3(_e5440.y));
        let _e5569 = ((vec3<f32>(1f, 1f, 1f) - _e5567) * _e5112);
        let _e5574 = (_e5201 + (((_e5569 * _e5438) + (_e5567 * _e5562)) * _e2893));
        let _e5577 = global.member_34[0u];
        let _e5580 = global.member_34[1u];
        phi_28650_ = _e5574;
        if ((_e5577 + _e5580) > 0.5f) {
            if (_e5580 > 0.5f) {
                phi_28162_ = _e5438;
                phi_28161_ = 0i;
                loop {
                    let _e5587 = phi_28162_;
                    let _e5589 = phi_28161_;
                    local_91 = _e5587;
                    if (_e5589 < i32(_e5580)) {
                        let _e5592 = (8i * (i32(_e5577) + _e5589));
                        let _e5596 = global_5.member[(_e5592 + 3i)];
                        let _e5597 = bitcast<vec4<f32>>(_e5596);
                        let _e5600 = global_5.member[_e5592];
                        let _e5601 = bitcast<vec4<f32>>(_e5600);
                        let _e5605 = global_5.member[(_e5592 + 1i)];
                        let _e5606 = bitcast<vec4<f32>>(_e5605);
                        let _e5610 = global_5.member[(_e5592 + 2i)];
                        let _e5611 = bitcast<vec4<f32>>(_e5610);
                        let _e5612 = _e5601.xyz;
                        let _e5616 = _e5606.xyz;
                        let _e5620 = _e5611.xyz;
                        let _e5624 = vec3<f32>((dot(_e5612, _e2012) + _e5601.w), (dot(_e5616, _e2012) + _e5606.w), (dot(_e5620, _e2012) + _e5611.w));
                        let _e5625 = _e5597.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5629 = (_e5625 - abs(_e5624));
                                let _e5634 = min(_e5629.x, min(_e5629.y, _e5629.z));
                                if (_e5634 <= 0f) {
                                    phi_28692_ = 0f;
                                    break;
                                }
                                if (_e5597.w <= 0f) {
                                    phi_28692_ = 1f;
                                    break;
                                }
                                let _e5638 = min((_e5634 / _e5597.w), 1f);
                                phi_28692_ = ((_e5638 * _e5638) * (3f - (2f * _e5638)));
                                break;
                            }
                        }
                        let _e5644 = phi_28692_;
                        if (_e5644 <= 0f) {
                            phi_29035_ = _e5587;
                            continue;
                        }
                        let _e5649 = global_5.member[(_e5592 + 4i)];
                        let _e5651 = bitcast<vec4<f32>>(_e5649).xyz;
                        let _e5655 = global_5.member[(_e5592 + 5i)];
                        let _e5656 = bitcast<vec4<f32>>(_e5655);
                        let _e5661 = global_5.member[(_e5592 + 6i)][0u];
                        let _e5662 = bitcast<i32>(_e5661);
                        let _e5663 = dot(_e5612, _e2004);
                        let _e5664 = dot(_e5616, _e2004);
                        let _e5665 = dot(_e5620, _e2004);
                        let _e5666 = vec3<f32>(_e5663, _e5664, _e5665);
                        let _e5672 = ((_e2012 + (_e2004 * _e5656.x)) + (_e2014 * _e5656.y));
                        let _e5687 = clamp(((((vec3<f32>((dot(_e5612, _e5672) + _e5601.w), (dot(_e5616, _e5672) + _e5606.w), (dot(_e5620, _e5672) + _e5611.w)) + _e5625) / max((_e5625 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5651) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5651 - vec3<f32>(1f, 1f, 1f)));
                        let _e5688 = vec3<i32>(_e5651);
                        let _e5692 = min(vec3<i32>(_e5687), max((_e5688 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5694 = (_e5687 - vec3<f32>(_e5692));
                        let _e5695 = (0.488603f * _e5664);
                        let _e5696 = (0.488603f * _e5665);
                        let _e5697 = (0.488603f * _e5663);
                        let _e5698 = (1.092548f * _e5663);
                        let _e5699 = (_e5698 * _e5664);
                        let _e5701 = ((1.092548f * _e5664) * _e5665);
                        let _e5705 = (0.315392f * (((3f * _e5665) * _e5665) - 1f));
                        let _e5706 = (_e5698 * _e5665);
                        let _e5710 = (0.546274f * ((_e5663 * _e5663) - (_e5664 * _e5664)));
                        let _e5711 = (_e5688 - vec3<i32>(1i, 1i, 1i));
                        let _e5712 = min(_e5692, _e5711);
                        let _e5723 = (_e5662 + ((_e5712.x + (_e5688.x * (_e5712.y + (_e5688.y * _e5712.z)))) * 4i));
                        let _e5724 = (vec3<f32>(1f, 1f, 1f) - _e5694);
                        let _e5731 = ((((((vec3<f32>(_e5712) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5651) * _e5625) * 2f) - _e5625) - _e5624);
                        let _e5737 = (dot((_e5731 * inverseSqrt(max(dot(_e5731, _e5731), 0.0000000001f))), _e5666) + 1f);
                        let _e5740 = (_e5724.x * _e5724.y);
                        let _e5747 = (_e5723 + 3i);
                        let _e5751 = global_5.member[_e5747][1u];
                        let _e5756 = (((_e5740 * _e5724.z) * ((0.25f * (_e5737 * _e5737)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5751).y > 0.5f)));
                        let _e5759 = global_5.member[_e5723];
                        let _e5763 = global_5.member[(_e5723 + 1i)];
                        let _e5767 = global_5.member[(_e5723 + 2i)];
                        let _e5770 = global_5.member[_e5747];
                        let _e5772 = unpack2x16float(_e5759.x);
                        let _e5774 = unpack2x16float(_e5759.y);
                        let _e5776 = unpack2x16float(_e5759.z);
                        let _e5778 = unpack2x16float(_e5759.w);
                        let _e5780 = unpack2x16float(_e5763.x);
                        let _e5782 = unpack2x16float(_e5763.y);
                        let _e5784 = unpack2x16float(_e5763.z);
                        let _e5786 = unpack2x16float(_e5763.w);
                        let _e5788 = unpack2x16float(_e5767.x);
                        let _e5790 = unpack2x16float(_e5767.y);
                        let _e5792 = unpack2x16float(_e5767.z);
                        let _e5794 = unpack2x16float(_e5767.w);
                        let _e5796 = unpack2x16float(_e5770.x);
                        let _e5852 = ((((((((((vec3<f32>(_e5772.x, _e5772.y, _e5774.x) * 0.282095f) + (vec3<f32>(_e5774.y, _e5776.x, _e5776.y) * _e5695)) + (vec3<f32>(_e5778.x, _e5778.y, _e5780.x) * _e5696)) + (vec3<f32>(_e5780.y, _e5782.x, _e5782.y) * _e5697)) + (vec3<f32>(_e5784.x, _e5784.y, _e5786.x) * _e5699)) + (vec3<f32>(_e5786.y, _e5788.x, _e5788.y) * _e5701)) + (vec3<f32>(_e5790.x, _e5790.y, _e5792.x) * _e5705)) + (vec3<f32>(_e5792.y, _e5794.x, _e5794.y) * _e5706)) + (vec3<f32>(_e5796.x, _e5796.y, unpack2x16float(_e5770.y).x) * _e5710)) * _e5756);
                        let _e5858 = min((_e5692 + vec3<i32>(1i, 0i, 0i)), _e5711);
                        let _e5867 = (_e5662 + ((_e5858.x + (_e5688.x * (_e5858.y + (_e5688.y * _e5858.z)))) * 4i));
                        let _e5874 = ((((((vec3<f32>(_e5858) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5651) * _e5625) * 2f) - _e5625) - _e5624);
                        let _e5880 = (dot((_e5874 * inverseSqrt(max(dot(_e5874, _e5874), 0.0000000001f))), _e5666) + 1f);
                        let _e5882 = (_e5694.x * _e5724.y);
                        let _e5888 = (_e5867 + 3i);
                        let _e5892 = global_5.member[_e5888][1u];
                        let _e5897 = (((_e5882 * _e5724.z) * ((0.25f * (_e5880 * _e5880)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5892).y > 0.5f)));
                        let _e5900 = global_5.member[_e5867];
                        let _e5904 = global_5.member[(_e5867 + 1i)];
                        let _e5908 = global_5.member[(_e5867 + 2i)];
                        let _e5911 = global_5.member[_e5888];
                        let _e5913 = unpack2x16float(_e5900.x);
                        let _e5915 = unpack2x16float(_e5900.y);
                        let _e5917 = unpack2x16float(_e5900.z);
                        let _e5919 = unpack2x16float(_e5900.w);
                        let _e5921 = unpack2x16float(_e5904.x);
                        let _e5923 = unpack2x16float(_e5904.y);
                        let _e5925 = unpack2x16float(_e5904.z);
                        let _e5927 = unpack2x16float(_e5904.w);
                        let _e5929 = unpack2x16float(_e5908.x);
                        let _e5931 = unpack2x16float(_e5908.y);
                        let _e5933 = unpack2x16float(_e5908.z);
                        let _e5935 = unpack2x16float(_e5908.w);
                        let _e5937 = unpack2x16float(_e5911.x);
                        let _e5993 = ((((((((((vec3<f32>(_e5913.x, _e5913.y, _e5915.x) * 0.282095f) + (vec3<f32>(_e5915.y, _e5917.x, _e5917.y) * _e5695)) + (vec3<f32>(_e5919.x, _e5919.y, _e5921.x) * _e5696)) + (vec3<f32>(_e5921.y, _e5923.x, _e5923.y) * _e5697)) + (vec3<f32>(_e5925.x, _e5925.y, _e5927.x) * _e5699)) + (vec3<f32>(_e5927.y, _e5929.x, _e5929.y) * _e5701)) + (vec3<f32>(_e5931.x, _e5931.y, _e5933.x) * _e5705)) + (vec3<f32>(_e5933.y, _e5935.x, _e5935.y) * _e5706)) + (vec3<f32>(_e5937.x, _e5937.y, unpack2x16float(_e5911.y).x) * _e5710)) * _e5897);
                        let _e6000 = min((_e5692 + vec3<i32>(0i, 1i, 0i)), _e5711);
                        let _e6009 = (_e5662 + ((_e6000.x + (_e5688.x * (_e6000.y + (_e5688.y * _e6000.z)))) * 4i));
                        let _e6016 = ((((((vec3<f32>(_e6000) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5651) * _e5625) * 2f) - _e5625) - _e5624);
                        let _e6022 = (dot((_e6016 * inverseSqrt(max(dot(_e6016, _e6016), 0.0000000001f))), _e5666) + 1f);
                        let _e6024 = (_e5724.x * _e5694.y);
                        let _e6030 = (_e6009 + 3i);
                        let _e6034 = global_5.member[_e6030][1u];
                        let _e6039 = (((_e6024 * _e5724.z) * ((0.25f * (_e6022 * _e6022)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6034).y > 0.5f)));
                        let _e6042 = global_5.member[_e6009];
                        let _e6046 = global_5.member[(_e6009 + 1i)];
                        let _e6050 = global_5.member[(_e6009 + 2i)];
                        let _e6053 = global_5.member[_e6030];
                        let _e6055 = unpack2x16float(_e6042.x);
                        let _e6057 = unpack2x16float(_e6042.y);
                        let _e6059 = unpack2x16float(_e6042.z);
                        let _e6061 = unpack2x16float(_e6042.w);
                        let _e6063 = unpack2x16float(_e6046.x);
                        let _e6065 = unpack2x16float(_e6046.y);
                        let _e6067 = unpack2x16float(_e6046.z);
                        let _e6069 = unpack2x16float(_e6046.w);
                        let _e6071 = unpack2x16float(_e6050.x);
                        let _e6073 = unpack2x16float(_e6050.y);
                        let _e6075 = unpack2x16float(_e6050.z);
                        let _e6077 = unpack2x16float(_e6050.w);
                        let _e6079 = unpack2x16float(_e6053.x);
                        let _e6135 = ((((((((((vec3<f32>(_e6055.x, _e6055.y, _e6057.x) * 0.282095f) + (vec3<f32>(_e6057.y, _e6059.x, _e6059.y) * _e5695)) + (vec3<f32>(_e6061.x, _e6061.y, _e6063.x) * _e5696)) + (vec3<f32>(_e6063.y, _e6065.x, _e6065.y) * _e5697)) + (vec3<f32>(_e6067.x, _e6067.y, _e6069.x) * _e5699)) + (vec3<f32>(_e6069.y, _e6071.x, _e6071.y) * _e5701)) + (vec3<f32>(_e6073.x, _e6073.y, _e6075.x) * _e5705)) + (vec3<f32>(_e6075.y, _e6077.x, _e6077.y) * _e5706)) + (vec3<f32>(_e6079.x, _e6079.y, unpack2x16float(_e6053.y).x) * _e5710)) * _e6039);
                        let _e6142 = min((_e5692 + vec3<i32>(1i, 1i, 0i)), _e5711);
                        let _e6151 = (_e5662 + ((_e6142.x + (_e5688.x * (_e6142.y + (_e5688.y * _e6142.z)))) * 4i));
                        let _e6158 = ((((((vec3<f32>(_e6142) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5651) * _e5625) * 2f) - _e5625) - _e5624);
                        let _e6164 = (dot((_e6158 * inverseSqrt(max(dot(_e6158, _e6158), 0.0000000001f))), _e5666) + 1f);
                        let _e6165 = (_e5694.x * _e5694.y);
                        let _e6171 = (_e6151 + 3i);
                        let _e6175 = global_5.member[_e6171][1u];
                        let _e6180 = (((_e6165 * _e5724.z) * ((0.25f * (_e6164 * _e6164)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6175).y > 0.5f)));
                        let _e6183 = global_5.member[_e6151];
                        let _e6187 = global_5.member[(_e6151 + 1i)];
                        let _e6191 = global_5.member[(_e6151 + 2i)];
                        let _e6194 = global_5.member[_e6171];
                        let _e6196 = unpack2x16float(_e6183.x);
                        let _e6198 = unpack2x16float(_e6183.y);
                        let _e6200 = unpack2x16float(_e6183.z);
                        let _e6202 = unpack2x16float(_e6183.w);
                        let _e6204 = unpack2x16float(_e6187.x);
                        let _e6206 = unpack2x16float(_e6187.y);
                        let _e6208 = unpack2x16float(_e6187.z);
                        let _e6210 = unpack2x16float(_e6187.w);
                        let _e6212 = unpack2x16float(_e6191.x);
                        let _e6214 = unpack2x16float(_e6191.y);
                        let _e6216 = unpack2x16float(_e6191.z);
                        let _e6218 = unpack2x16float(_e6191.w);
                        let _e6220 = unpack2x16float(_e6194.x);
                        let _e6276 = ((((((((((vec3<f32>(_e6196.x, _e6196.y, _e6198.x) * 0.282095f) + (vec3<f32>(_e6198.y, _e6200.x, _e6200.y) * _e5695)) + (vec3<f32>(_e6202.x, _e6202.y, _e6204.x) * _e5696)) + (vec3<f32>(_e6204.y, _e6206.x, _e6206.y) * _e5697)) + (vec3<f32>(_e6208.x, _e6208.y, _e6210.x) * _e5699)) + (vec3<f32>(_e6210.y, _e6212.x, _e6212.y) * _e5701)) + (vec3<f32>(_e6214.x, _e6214.y, _e6216.x) * _e5705)) + (vec3<f32>(_e6216.y, _e6218.x, _e6218.y) * _e5706)) + (vec3<f32>(_e6220.x, _e6220.y, unpack2x16float(_e6194.y).x) * _e5710)) * _e6180);
                        let _e6283 = min((_e5692 + vec3<i32>(0i, 0i, 1i)), _e5711);
                        let _e6292 = (_e5662 + ((_e6283.x + (_e5688.x * (_e6283.y + (_e5688.y * _e6283.z)))) * 4i));
                        let _e6299 = ((((((vec3<f32>(_e6283) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5651) * _e5625) * 2f) - _e5625) - _e5624);
                        let _e6305 = (dot((_e6299 * inverseSqrt(max(dot(_e6299, _e6299), 0.0000000001f))), _e5666) + 1f);
                        let _e6312 = (_e6292 + 3i);
                        let _e6316 = global_5.member[_e6312][1u];
                        let _e6321 = (((_e5740 * _e5694.z) * ((0.25f * (_e6305 * _e6305)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6316).y > 0.5f)));
                        let _e6324 = global_5.member[_e6292];
                        let _e6328 = global_5.member[(_e6292 + 1i)];
                        let _e6332 = global_5.member[(_e6292 + 2i)];
                        let _e6335 = global_5.member[_e6312];
                        let _e6337 = unpack2x16float(_e6324.x);
                        let _e6339 = unpack2x16float(_e6324.y);
                        let _e6341 = unpack2x16float(_e6324.z);
                        let _e6343 = unpack2x16float(_e6324.w);
                        let _e6345 = unpack2x16float(_e6328.x);
                        let _e6347 = unpack2x16float(_e6328.y);
                        let _e6349 = unpack2x16float(_e6328.z);
                        let _e6351 = unpack2x16float(_e6328.w);
                        let _e6353 = unpack2x16float(_e6332.x);
                        let _e6355 = unpack2x16float(_e6332.y);
                        let _e6357 = unpack2x16float(_e6332.z);
                        let _e6359 = unpack2x16float(_e6332.w);
                        let _e6361 = unpack2x16float(_e6335.x);
                        let _e6417 = ((((((((((vec3<f32>(_e6337.x, _e6337.y, _e6339.x) * 0.282095f) + (vec3<f32>(_e6339.y, _e6341.x, _e6341.y) * _e5695)) + (vec3<f32>(_e6343.x, _e6343.y, _e6345.x) * _e5696)) + (vec3<f32>(_e6345.y, _e6347.x, _e6347.y) * _e5697)) + (vec3<f32>(_e6349.x, _e6349.y, _e6351.x) * _e5699)) + (vec3<f32>(_e6351.y, _e6353.x, _e6353.y) * _e5701)) + (vec3<f32>(_e6355.x, _e6355.y, _e6357.x) * _e5705)) + (vec3<f32>(_e6357.y, _e6359.x, _e6359.y) * _e5706)) + (vec3<f32>(_e6361.x, _e6361.y, unpack2x16float(_e6335.y).x) * _e5710)) * _e6321);
                        let _e6424 = min((_e5692 + vec3<i32>(1i, 0i, 1i)), _e5711);
                        let _e6433 = (_e5662 + ((_e6424.x + (_e5688.x * (_e6424.y + (_e5688.y * _e6424.z)))) * 4i));
                        let _e6440 = ((((((vec3<f32>(_e6424) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5651) * _e5625) * 2f) - _e5625) - _e5624);
                        let _e6446 = (dot((_e6440 * inverseSqrt(max(dot(_e6440, _e6440), 0.0000000001f))), _e5666) + 1f);
                        let _e6452 = (_e6433 + 3i);
                        let _e6456 = global_5.member[_e6452][1u];
                        let _e6461 = (((_e5882 * _e5694.z) * ((0.25f * (_e6446 * _e6446)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6456).y > 0.5f)));
                        let _e6464 = global_5.member[_e6433];
                        let _e6468 = global_5.member[(_e6433 + 1i)];
                        let _e6472 = global_5.member[(_e6433 + 2i)];
                        let _e6475 = global_5.member[_e6452];
                        let _e6477 = unpack2x16float(_e6464.x);
                        let _e6479 = unpack2x16float(_e6464.y);
                        let _e6481 = unpack2x16float(_e6464.z);
                        let _e6483 = unpack2x16float(_e6464.w);
                        let _e6485 = unpack2x16float(_e6468.x);
                        let _e6487 = unpack2x16float(_e6468.y);
                        let _e6489 = unpack2x16float(_e6468.z);
                        let _e6491 = unpack2x16float(_e6468.w);
                        let _e6493 = unpack2x16float(_e6472.x);
                        let _e6495 = unpack2x16float(_e6472.y);
                        let _e6497 = unpack2x16float(_e6472.z);
                        let _e6499 = unpack2x16float(_e6472.w);
                        let _e6501 = unpack2x16float(_e6475.x);
                        let _e6557 = ((((((((((vec3<f32>(_e6477.x, _e6477.y, _e6479.x) * 0.282095f) + (vec3<f32>(_e6479.y, _e6481.x, _e6481.y) * _e5695)) + (vec3<f32>(_e6483.x, _e6483.y, _e6485.x) * _e5696)) + (vec3<f32>(_e6485.y, _e6487.x, _e6487.y) * _e5697)) + (vec3<f32>(_e6489.x, _e6489.y, _e6491.x) * _e5699)) + (vec3<f32>(_e6491.y, _e6493.x, _e6493.y) * _e5701)) + (vec3<f32>(_e6495.x, _e6495.y, _e6497.x) * _e5705)) + (vec3<f32>(_e6497.y, _e6499.x, _e6499.y) * _e5706)) + (vec3<f32>(_e6501.x, _e6501.y, unpack2x16float(_e6475.y).x) * _e5710)) * _e6461);
                        let _e6564 = min((_e5692 + vec3<i32>(0i, 1i, 1i)), _e5711);
                        let _e6573 = (_e5662 + ((_e6564.x + (_e5688.x * (_e6564.y + (_e5688.y * _e6564.z)))) * 4i));
                        let _e6580 = ((((((vec3<f32>(_e6564) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5651) * _e5625) * 2f) - _e5625) - _e5624);
                        let _e6586 = (dot((_e6580 * inverseSqrt(max(dot(_e6580, _e6580), 0.0000000001f))), _e5666) + 1f);
                        let _e6592 = (_e6573 + 3i);
                        let _e6596 = global_5.member[_e6592][1u];
                        let _e6601 = (((_e6024 * _e5694.z) * ((0.25f * (_e6586 * _e6586)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6596).y > 0.5f)));
                        let _e6604 = global_5.member[_e6573];
                        let _e6608 = global_5.member[(_e6573 + 1i)];
                        let _e6612 = global_5.member[(_e6573 + 2i)];
                        let _e6615 = global_5.member[_e6592];
                        let _e6617 = unpack2x16float(_e6604.x);
                        let _e6619 = unpack2x16float(_e6604.y);
                        let _e6621 = unpack2x16float(_e6604.z);
                        let _e6623 = unpack2x16float(_e6604.w);
                        let _e6625 = unpack2x16float(_e6608.x);
                        let _e6627 = unpack2x16float(_e6608.y);
                        let _e6629 = unpack2x16float(_e6608.z);
                        let _e6631 = unpack2x16float(_e6608.w);
                        let _e6633 = unpack2x16float(_e6612.x);
                        let _e6635 = unpack2x16float(_e6612.y);
                        let _e6637 = unpack2x16float(_e6612.z);
                        let _e6639 = unpack2x16float(_e6612.w);
                        let _e6641 = unpack2x16float(_e6615.x);
                        let _e6697 = ((((((((((vec3<f32>(_e6617.x, _e6617.y, _e6619.x) * 0.282095f) + (vec3<f32>(_e6619.y, _e6621.x, _e6621.y) * _e5695)) + (vec3<f32>(_e6623.x, _e6623.y, _e6625.x) * _e5696)) + (vec3<f32>(_e6625.y, _e6627.x, _e6627.y) * _e5697)) + (vec3<f32>(_e6629.x, _e6629.y, _e6631.x) * _e5699)) + (vec3<f32>(_e6631.y, _e6633.x, _e6633.y) * _e5701)) + (vec3<f32>(_e6635.x, _e6635.y, _e6637.x) * _e5705)) + (vec3<f32>(_e6637.y, _e6639.x, _e6639.y) * _e5706)) + (vec3<f32>(_e6641.x, _e6641.y, unpack2x16float(_e6615.y).x) * _e5710)) * _e6601);
                        let _e6704 = min((_e5692 + vec3<i32>(1i, 1i, 1i)), _e5711);
                        let _e6713 = (_e5662 + ((_e6704.x + (_e5688.x * (_e6704.y + (_e5688.y * _e6704.z)))) * 4i));
                        let _e6720 = ((((((vec3<f32>(_e6704) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5651) * _e5625) * 2f) - _e5625) - _e5624);
                        let _e6726 = (dot((_e6720 * inverseSqrt(max(dot(_e6720, _e6720), 0.0000000001f))), _e5666) + 1f);
                        let _e6732 = (_e6713 + 3i);
                        let _e6736 = global_5.member[_e6732][1u];
                        let _e6741 = (((_e6165 * _e5694.z) * ((0.25f * (_e6726 * _e6726)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6736).y > 0.5f)));
                        let _e6744 = global_5.member[_e6713];
                        let _e6748 = global_5.member[(_e6713 + 1i)];
                        let _e6752 = global_5.member[(_e6713 + 2i)];
                        let _e6755 = global_5.member[_e6732];
                        let _e6757 = unpack2x16float(_e6744.x);
                        let _e6759 = unpack2x16float(_e6744.y);
                        let _e6761 = unpack2x16float(_e6744.z);
                        let _e6763 = unpack2x16float(_e6744.w);
                        let _e6765 = unpack2x16float(_e6748.x);
                        let _e6767 = unpack2x16float(_e6748.y);
                        let _e6769 = unpack2x16float(_e6748.z);
                        let _e6771 = unpack2x16float(_e6748.w);
                        let _e6773 = unpack2x16float(_e6752.x);
                        let _e6775 = unpack2x16float(_e6752.y);
                        let _e6777 = unpack2x16float(_e6752.z);
                        let _e6779 = unpack2x16float(_e6752.w);
                        let _e6781 = unpack2x16float(_e6755.x);
                        let _e6837 = ((((((((((vec3<f32>(_e6757.x, _e6757.y, _e6759.x) * 0.282095f) + (vec3<f32>(_e6759.y, _e6761.x, _e6761.y) * _e5695)) + (vec3<f32>(_e6763.x, _e6763.y, _e6765.x) * _e5696)) + (vec3<f32>(_e6765.y, _e6767.x, _e6767.y) * _e5697)) + (vec3<f32>(_e6769.x, _e6769.y, _e6771.x) * _e5699)) + (vec3<f32>(_e6771.y, _e6773.x, _e6773.y) * _e5701)) + (vec3<f32>(_e6775.x, _e6775.y, _e6777.x) * _e5705)) + (vec3<f32>(_e6777.y, _e6779.x, _e6779.y) * _e5706)) + (vec3<f32>(_e6781.x, _e6781.y, unpack2x16float(_e6755.y).x) * _e5710)) * _e6741);
                        let _e6842 = (((((((vec4<f32>(_e5852.x, _e5852.y, _e5852.z, _e5756) + vec4<f32>(_e5993.x, _e5993.y, _e5993.z, _e5897)) + vec4<f32>(_e6135.x, _e6135.y, _e6135.z, _e6039)) + vec4<f32>(_e6276.x, _e6276.y, _e6276.z, _e6180)) + vec4<f32>(_e6417.x, _e6417.y, _e6417.z, _e6321)) + vec4<f32>(_e6557.x, _e6557.y, _e6557.z, _e6461)) + vec4<f32>(_e6697.x, _e6697.y, _e6697.z, _e6601)) + vec4<f32>(_e6837.x, _e6837.y, _e6837.z, _e6741));
                        phi_29036_ = _e5587;
                        if (_e6842.w > 0.00001f) {
                            phi_29036_ = mix(_e5587, ((max(_e6842.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6842.w)) * _e5656.z), vec3(_e5644));
                        }
                        let _e6854 = phi_29036_;
                        phi_29035_ = _e6854;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6856 = phi_29035_;
                        phi_28162_ = _e6856;
                        phi_28161_ = (_e5589 + 1i);
                    }
                }
                let _e9995 = local_91;
                phi_28163_ = _e9995;
            } else {
                phi_28163_ = _e5438;
            }
            let _e6859 = phi_28163_;
            phi_28391_ = _e5562;
            if (_e5577 > 0.5f) {
                if _e5205 {
                    let _e6862 = reflect(-(_e2014), _e5132);
                    let _e6864 = global.member_29;
                    let _e6883 = vec2<f32>(((atan2(((_e6864.z * _e6862.x) - (_e6864.w * _e6862.z)), -(((_e6864.w * _e6862.x) + (_e6864.z * _e6862.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6862.y, -1f, 1f)) * 0.31830987f));
                    let _e6884 = (_e5105 * 5f);
                    let _e6886 = min(i32(_e6884), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6888 = local_9[_e6886];
                    let _e6892 = ((_e6883 * vec2<f32>(_e6888.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6893 = floor(_e6892);
                    let _e6894 = (_e6892 - _e6893);
                    let _e6896 = i32(_e6893.x);
                    let _e6898 = i32(_e6893.y);
                    phi_28186_ = _e6896;
                    if (_e6896 < 0i) {
                        phi_28186_ = (_e6896 + _e6888.z);
                    }
                    let _e6903 = phi_28186_;
                    phi_28187_ = _e6903;
                    if (_e6903 >= _e6888.z) {
                        phi_28187_ = (_e6903 - _e6888.z);
                    }
                    let _e6908 = phi_28187_;
                    let _e6909 = (_e6908 + 1i);
                    let _e6911 = select(_e6909, 0i, (_e6909 == _e6888.z));
                    let _e6915 = min((_e6898 + 1i), (_e6888.w - 1i));
                    let _e6916 = max(_e6898, 0i);
                    let _e6917 = _e6888.xy;
                    let _e6920 = textureLoad(global_10, (_e6917 + vec2<i32>(_e6908, _e6916)), 0i);
                    let _e6924 = textureLoad(global_10, (_e6917 + vec2<i32>(_e6911, _e6916)), 0i);
                    let _e6928 = textureLoad(global_10, (_e6917 + vec2<i32>(_e6908, _e6915)), 0i);
                    let _e6932 = textureLoad(global_10, (_e6917 + vec2<i32>(_e6911, _e6915)), 0i);
                    let _e6935 = vec3(_e6894.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6943 = local_10[(_e6886 + 1i)];
                    let _e6947 = ((_e6883 * vec2<f32>(_e6943.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6948 = floor(_e6947);
                    let _e6949 = (_e6947 - _e6948);
                    let _e6951 = i32(_e6948.x);
                    let _e6953 = i32(_e6948.y);
                    phi_28193_ = _e6951;
                    if (_e6951 < 0i) {
                        phi_28193_ = (_e6951 + _e6943.z);
                    }
                    let _e6958 = phi_28193_;
                    phi_28194_ = _e6958;
                    if (_e6958 >= _e6943.z) {
                        phi_28194_ = (_e6958 - _e6943.z);
                    }
                    let _e6963 = phi_28194_;
                    let _e6964 = (_e6963 + 1i);
                    let _e6966 = select(_e6964, 0i, (_e6964 == _e6943.z));
                    let _e6970 = min((_e6953 + 1i), (_e6943.w - 1i));
                    let _e6971 = max(_e6953, 0i);
                    let _e6972 = _e6943.xy;
                    let _e6975 = textureLoad(global_10, (_e6972 + vec2<i32>(_e6963, _e6971)), 0i);
                    let _e6979 = textureLoad(global_10, (_e6972 + vec2<i32>(_e6966, _e6971)), 0i);
                    let _e6983 = textureLoad(global_10, (_e6972 + vec2<i32>(_e6963, _e6970)), 0i);
                    let _e6987 = textureLoad(global_10, (_e6972 + vec2<i32>(_e6966, _e6970)), 0i);
                    let _e6990 = vec3(_e6949.x);
                    let _e7002 = global.member_29[1u];
                    phi_28200_ = (mix(mix(mix(_e6920.xyz, _e6924.xyz, _e6935), mix(_e6928.xyz, _e6932.xyz, _e6935), vec3(_e6894.y)), mix(mix(_e6975.xyz, _e6979.xyz, _e6990), mix(_e6983.xyz, _e6987.xyz, _e6990), vec3(_e6949.y)), vec3((_e6884 - f32(_e6886)))) * _e7002);
                } else {
                    let _e7007 = global.member_9;
                    let _e7010 = global.member_8;
                    let _e7019 = global.member_8[3u];
                    phi_28200_ = mix((mix(_e7007.xyz, _e7010.xyz, vec3(((reflect(-(_e2014), _e5132).y * 0.5f) + 0.5f))) * _e7019), _e5438, vec3(_e5105));
                }
                let _e7024 = phi_28200_;
                let _e7026 = reflect(-(_e2014), _e5132);
                phi_28282_ = vec3<f32>(0f, 0f, 0f);
                phi_28216_ = 0f;
                phi_28215_ = 0i;
                loop {
                    let _e7029 = phi_28282_;
                    let _e7031 = phi_28216_;
                    let _e7033 = phi_28215_;
                    local_69 = _e7031;
                    local_70 = _e7029;
                    if (_e7033 < i32(_e5577)) {
                        if (_e7031 > 0.999f) {
                            break;
                        }
                        let _e7036 = (_e7033 * 8i);
                        let _e7039 = global_5.member[_e7036];
                        let _e7040 = bitcast<vec4<f32>>(_e7039);
                        let _e7044 = global_5.member[(_e7036 + 1i)];
                        let _e7045 = bitcast<vec4<f32>>(_e7044);
                        let _e7049 = global_5.member[(_e7036 + 2i)];
                        let _e7050 = bitcast<vec4<f32>>(_e7049);
                        let _e7051 = _e7040.xyz;
                        let _e7055 = _e7045.xyz;
                        let _e7059 = _e7050.xyz;
                        let _e7063 = vec3<f32>((dot(_e7051, _e2012) + _e7040.w), (dot(_e7055, _e2012) + _e7045.w), (dot(_e7059, _e2012) + _e7050.w));
                        let _e7067 = global_5.member[(_e7036 + 3i)];
                        let _e7068 = bitcast<vec4<f32>>(_e7067);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7073 = (_e7068.xyz - abs(_e7063));
                                let _e7078 = min(_e7073.x, min(_e7073.y, _e7073.z));
                                if (_e7078 <= 0f) {
                                    phi_28217_ = 0f;
                                    break;
                                }
                                if (_e7068.w <= 0f) {
                                    phi_28217_ = 1f;
                                    break;
                                }
                                let _e7082 = min((_e7078 / _e7068.w), 1f);
                                phi_28217_ = ((_e7082 * _e7082) * (3f - (2f * _e7082)));
                                break;
                            }
                        }
                        let _e7088 = phi_28217_;
                        if (_e7088 <= 0f) {
                            phi_29050_ = _e7029;
                            phi_29049_ = _e7031;
                            continue;
                        }
                        let _e7093 = global_5.member[(_e7036 + 4i)];
                        let _e7094 = bitcast<vec4<f32>>(_e7093);
                        let _e7098 = global_5.member[(_e7036 + 5i)];
                        let _e7099 = bitcast<vec4<f32>>(_e7098);
                        let _e7103 = vec3<f32>(dot(_e7051, _e7026), dot(_e7055, _e7026), dot(_e7059, _e7026));
                        if (_e7094.w > 0.5f) {
                            let _e7106 = _e7094.xyz;
                            let _e7108 = -(_e7106);
                            let _e7109 = clamp(_e7063, _e7108, _e7106);
                            let _e7113 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7103));
                            let _e7117 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7108, _e7106, step(vec3<f32>(0f, 0f, 0f), _e7103)) - _e7109) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7103, _e7113)), _e7113);
                            let _e7126 = ((_e7109 + (_e7103 * max(min(_e7117.x, min(_e7117.y, _e7117.z)), 0f))) - _e7099.xyz);
                            if (dot(_e7126, _e7126) > 0.000000000001f) {
                                phi_28218_ = normalize(_e7126);
                            } else {
                                phi_28218_ = _e7103;
                            }
                            let _e7131 = phi_28218_;
                            phi_28219_ = _e7131;
                        } else {
                            phi_28219_ = _e7103;
                        }
                        let _e7133 = phi_28219_;
                        let _e7138 = global_5.member[(_e7036 + 6i)][0u];
                        let _e7139 = bitcast<i32>(_e7138);
                        let _e7150 = vec2<f32>(((atan2(_e7133.x, -(_e7133.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7133.y, -1f, 1f)) * 0.31830987f));
                        let _e7151 = (_e5105 * 5f);
                        let _e7153 = min(i32(_e7151), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7155 = local_8[_e7153];
                        let _e7157 = (_e7139 + _e7155.x);
                        let _e7161 = ((_e7150 * vec2<f32>(_e7155.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7162 = floor(_e7161);
                        let _e7163 = (_e7161 - _e7162);
                        let _e7165 = i32(_e7162.x);
                        let _e7167 = i32(_e7162.y);
                        phi_28220_ = _e7165;
                        if (_e7165 < 0i) {
                            phi_28220_ = (_e7165 + _e7155.y);
                        }
                        let _e7172 = phi_28220_;
                        phi_28221_ = _e7172;
                        if (_e7172 >= _e7155.y) {
                            phi_28221_ = (_e7172 - _e7155.y);
                        }
                        let _e7177 = phi_28221_;
                        let _e7178 = (_e7177 + 1i);
                        let _e7180 = select(_e7178, 0i, (_e7178 == _e7155.y));
                        let _e7187 = (_e7157 + (max(_e7167, 0i) * _e7155.y));
                        let _e7188 = (_e7187 + _e7177);
                        let _e7193 = global_5.member[(_e7188 >> bitcast<u32>(1i))];
                        if ((_e7188 & 1i) == 0i) {
                            phi_28227_ = _e7193.xy;
                        } else {
                            phi_28227_ = _e7193.zw;
                        }
                        let _e7199 = phi_28227_;
                        let _e7201 = unpack2x16float(_e7199.x);
                        let _e7208 = (_e7187 + _e7180);
                        let _e7213 = global_5.member[(_e7208 >> bitcast<u32>(1i))];
                        if ((_e7208 & 1i) == 0i) {
                            phi_28229_ = _e7213.xy;
                        } else {
                            phi_28229_ = _e7213.zw;
                        }
                        let _e7219 = phi_28229_;
                        let _e7221 = unpack2x16float(_e7219.x);
                        let _e7229 = (_e7157 + (min((_e7167 + 1i), (_e7155.z - 1i)) * _e7155.y));
                        let _e7230 = (_e7229 + _e7177);
                        let _e7235 = global_5.member[(_e7230 >> bitcast<u32>(1i))];
                        if ((_e7230 & 1i) == 0i) {
                            phi_28232_ = _e7235.xy;
                        } else {
                            phi_28232_ = _e7235.zw;
                        }
                        let _e7241 = phi_28232_;
                        let _e7243 = unpack2x16float(_e7241.x);
                        let _e7250 = (_e7229 + _e7180);
                        let _e7255 = global_5.member[(_e7250 >> bitcast<u32>(1i))];
                        if ((_e7250 & 1i) == 0i) {
                            phi_28233_ = _e7255.xy;
                        } else {
                            phi_28233_ = _e7255.zw;
                        }
                        let _e7261 = phi_28233_;
                        let _e7263 = unpack2x16float(_e7261.x);
                        let _e7271 = vec3(_e7163.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7279 = local_7[(_e7153 + 1i)];
                        let _e7281 = (_e7139 + _e7279.x);
                        let _e7285 = ((_e7150 * vec2<f32>(_e7279.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7286 = floor(_e7285);
                        let _e7287 = (_e7285 - _e7286);
                        let _e7289 = i32(_e7286.x);
                        let _e7291 = i32(_e7286.y);
                        phi_28234_ = _e7289;
                        if (_e7289 < 0i) {
                            phi_28234_ = (_e7289 + _e7279.y);
                        }
                        let _e7296 = phi_28234_;
                        phi_28235_ = _e7296;
                        if (_e7296 >= _e7279.y) {
                            phi_28235_ = (_e7296 - _e7279.y);
                        }
                        let _e7301 = phi_28235_;
                        let _e7302 = (_e7301 + 1i);
                        let _e7304 = select(_e7302, 0i, (_e7302 == _e7279.y));
                        let _e7311 = (_e7281 + (max(_e7291, 0i) * _e7279.y));
                        let _e7312 = (_e7311 + _e7301);
                        let _e7317 = global_5.member[(_e7312 >> bitcast<u32>(1i))];
                        if ((_e7312 & 1i) == 0i) {
                            phi_28241_ = _e7317.xy;
                        } else {
                            phi_28241_ = _e7317.zw;
                        }
                        let _e7323 = phi_28241_;
                        let _e7325 = unpack2x16float(_e7323.x);
                        let _e7332 = (_e7311 + _e7304);
                        let _e7337 = global_5.member[(_e7332 >> bitcast<u32>(1i))];
                        if ((_e7332 & 1i) == 0i) {
                            phi_28243_ = _e7337.xy;
                        } else {
                            phi_28243_ = _e7337.zw;
                        }
                        let _e7343 = phi_28243_;
                        let _e7345 = unpack2x16float(_e7343.x);
                        let _e7353 = (_e7281 + (min((_e7291 + 1i), (_e7279.z - 1i)) * _e7279.y));
                        let _e7354 = (_e7353 + _e7301);
                        let _e7359 = global_5.member[(_e7354 >> bitcast<u32>(1i))];
                        if ((_e7354 & 1i) == 0i) {
                            phi_28246_ = _e7359.xy;
                        } else {
                            phi_28246_ = _e7359.zw;
                        }
                        let _e7365 = phi_28246_;
                        let _e7367 = unpack2x16float(_e7365.x);
                        let _e7374 = (_e7353 + _e7304);
                        let _e7379 = global_5.member[(_e7374 >> bitcast<u32>(1i))];
                        if ((_e7374 & 1i) == 0i) {
                            phi_28247_ = _e7379.xy;
                        } else {
                            phi_28247_ = _e7379.zw;
                        }
                        let _e7385 = phi_28247_;
                        let _e7387 = unpack2x16float(_e7385.x);
                        let _e7395 = vec3(_e7287.x);
                        let _e7408 = (_e7088 * (1f - _e7031));
                        phi_29050_ = (_e7029 + ((mix(mix(mix(vec3<f32>(_e7201.x, _e7201.y, unpack2x16float(_e7199.y).x), vec3<f32>(_e7221.x, _e7221.y, unpack2x16float(_e7219.y).x), _e7271), mix(vec3<f32>(_e7243.x, _e7243.y, unpack2x16float(_e7241.y).x), vec3<f32>(_e7263.x, _e7263.y, unpack2x16float(_e7261.y).x), _e7271), vec3(_e7163.y)), mix(mix(vec3<f32>(_e7325.x, _e7325.y, unpack2x16float(_e7323.y).x), vec3<f32>(_e7345.x, _e7345.y, unpack2x16float(_e7343.y).x), _e7395), mix(vec3<f32>(_e7367.x, _e7367.y, unpack2x16float(_e7365.y).x), vec3<f32>(_e7387.x, _e7387.y, unpack2x16float(_e7385.y).x), _e7395), vec3(_e7287.y)), vec3((_e7151 - f32(_e7153)))) * _e7099.w) * _e7408));
                        phi_29049_ = (_e7031 + _e7408);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7413 = phi_29050_;
                        let _e7415 = phi_29049_;
                        phi_28282_ = _e7413;
                        phi_28216_ = _e7415;
                        phi_28215_ = (_e7033 + 1i);
                    }
                }
                let _e7418 = local_69;
                let _e7422 = local_70;
                let _e7423 = (_e7422 + (_e7024 * (1f - _e7418)));
                phi_6095_ = _e2807;
                if _e2807 {
                    let _e7426 = global.member_33[2u];
                    phi_6095_ = (_e7426 > 0.5f);
                }
                let _e7429 = phi_6095_;
                phi_28392_ = _e7423;
                if _e7429 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7432 = global.member_31;
                            let _e7433 = _e7432.xyz;
                            let _e7436 = global.member_33[0u];
                            let _e7441 = global.member_31[3u];
                            let _e7450 = global.member_32[1u];
                            let _e7456 = global.member_32[0u];
                            let _e7459 = (((_e7456 * (1f - smoothstep((_e7436 * 0.5f), _e7436, abs((dot(_e7433, _e2012) - _e7441))))) * smoothstep(0.5f, 0.9f, dot(_e2019, _e7433))) * (1f - smoothstep((_e7450 * 0.5f), _e7450, _e5105)));
                            if (_e7459 <= 0f) {
                                phi_28358_ = _e7423;
                                break;
                            }
                            let _e7466 = global.member_32[3u];
                            let _e7468 = (_e2012 + ((_e2004 - (_e7433 * dot(_e2004, _e7433))) * _e7466));
                            let _e7470 = global.member_30;
                            let _e7475 = (_e7470 * vec4<f32>(_e7468.x, _e7468.y, _e7468.z, 1f));
                            let _e7487 = global.member_32[2u];
                            phi_28357_ = 0f;
                            phi_28356_ = vec3<f32>(0f, 0f, 0f);
                            phi_28355_ = 0i;
                            loop {
                                let _e7490 = phi_28357_;
                                let _e7492 = phi_28356_;
                                let _e7494 = phi_28355_;
                                local_71 = _e7492;
                                local_72 = _e7490;
                                if (_e7494 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7496 = f32(_e7494);
                                    let _e7501 = (_e7496 * 2.3999631f);
                                    let _e7505 = global.member_33[1u];
                                    let _e7510 = ((((vec2<f32>(_e7475.x, -(_e7475.y)) / vec2(_e7475.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e7501) * _e7505), sin(_e7501)) * (sqrt(((_e7496 + 0.5f) * 0.083333336f)) * (_e7487 * _e5105))));
                                    let _e7512 = min(_e7510, (vec2<f32>(1f, 1f) - _e7510));
                                    let _e7516 = smoothstep(0f, 0.04f, min(_e7512.x, _e7512.y));
                                    let _e7518 = textureSampleLevel(global_26, global_11, clamp(_e7510, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e7519 = _e7518.xyz;
                                    phi_28357_ = (_e7490 + (_e7518.w * _e7516));
                                    phi_28356_ = (_e7492 + ((_e7519 / (vec3<f32>(1f, 1f, 1f) - min(_e7519, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e7516));
                                    phi_28355_ = (_e7494 + 1i);
                                }
                            }
                            let _e7530 = local_71;
                            let _e7533 = local_72;
                            phi_28358_ = mix(_e7423, ((_e7530 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e7423 * (1f - (_e7533 * 0.083333336f)))), vec3(_e7459));
                            break;
                        }
                    }
                    let _e7541 = phi_28358_;
                    phi_28392_ = _e7541;
                }
                let _e7543 = phi_28392_;
                phi_28391_ = _e7543;
            }
            let _e7545 = phi_28391_;
            phi_28650_ = (_e5574 + (((_e5569 * (_e6859 - _e5438)) + (_e5567 * (_e7545 - _e5562))) * _e2893));
        }
        let _e7554 = phi_28650_;
        let _e7557 = global.member_13[3u];
        phi_28728_ = _e7554;
        if (_e7557 > 0.5f) {
            let _e7560 = global.member_11;
            let _e7565 = global.member_11[3u];
            let _e7567 = global_3;
            let _e7568 = _e7567.xy;
            let _e7570 = global.member_12;
            let _e7575 = global.member_13;
            let _e7578 = clamp(floor((_e7568 * _e7570.xy)), vec2<f32>(0f, 0f), (_e7575.xy - vec2<f32>(1f, 1f)));
            let _e7583 = global.member_12[2u];
            let _e7587 = global.member_12[3u];
            let _e7592 = global.member_13[2u];
            let _e7597 = global.member_13[1u];
            let _e7603 = global.member_13[0u];
            let _e7607 = u32(((((clamp(floor(((log2(max((dot(_e7560.xyz, _e2012) + _e7565), 0.000001f)) * _e7583) + _e7587)), 0f, (_e7592 - 1f)) * _e7597) + _e7578.y) * _e7603) + _e7578.x));
            let _e7614 = global_24.member[(_e7607 >> bitcast<u32>(2i))][(_e7607 & 3u)];
            let _e7615 = (_e7614 & 65535u);
            phi_28649_ = _e7554;
            phi_28493_ = _e7615;
            loop {
                let _e7619 = phi_28649_;
                let _e7621 = phi_28493_;
                local_95 = _e7619;
                if (_e7621 < (_e7615 + (_e7614 >> bitcast<u32>(16i)))) {
                    let _e7624 = (_e7621 / 3u);
                    let _e7631 = global_25.member[(_e7624 >> bitcast<u32>(2i))][(_e7624 & 3u)];
                    let _e7637 = ((_e7631 >> bitcast<u32>(((_e7621 - (_e7624 * 3u)) * 10u))) & 1023u);
                    let _e7640 = global_21.member[_e7637];
                    let _e7642 = (_e7640.xyz - _e2012);
                    let _e7643 = dot(_e7642, _e7642);
                    let _e7645 = (_e7643 * _e7640.w);
                    let _e7648 = clamp((1f - (_e7645 * _e7645)), 0f, 1f);
                    let _e7651 = (_e7642 * inverseSqrt(max(_e7643, 0.00000001f)));
                    let _e7654 = global_22.member[_e7637];
                    let _e7657 = global_23.member[_e7637];
                    let _e7665 = clamp(((dot(-(_e7651), _e7657.xyz) * _e7654.w) + _e7657.w), 0f, 1f);
                    let _e7672 = (_e7654.xyz * ((((_e7648 * _e7648) * _e7665) * _e7665) / max(_e7643, 0.0001f)));
                    phi_28647_ = _e7672;
                    if _e2022 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7676 = global.member_21[2u];
                                let _e7677 = u32(_e7676);
                                if (_e7637 < _e7677) {
                                    let _e7681 = global.member_26[_e7637];
                                    let _e7684 = global.member_15[_e7637];
                                    let _e7693 = (_e7681.z * max((_e7684 * vec4<f32>(_e2012.x, _e2012.y, _e2012.z, 1f)).w, 0f));
                                    let _e7696 = global.member_25[0u];
                                    let _e7702 = global.member_25[1u];
                                    let _e7705 = ((_e2012 + (_e2019 * (_e7693 * _e7696))) + (_e7651 * (_e7693 * _e7702)));
                                    let _e7710 = (_e7684 * vec4<f32>(_e7705.x, _e7705.y, _e7705.z, 1f));
                                    if (_e7710.w <= 0f) {
                                        phi_28530_ = 1f;
                                        break;
                                    }
                                    let _e7715 = (_e7710.xyz / vec3(_e7710.w));
                                    let _e7717 = (_e7715.x < 0f);
                                    phi_20442_ = _e7717;
                                    if !(_e7717) {
                                        phi_20442_ = (_e7715.x > 1f);
                                    }
                                    let _e7721 = phi_20442_;
                                    phi_20449_ = _e7721;
                                    if !(_e7721) {
                                        phi_20449_ = (_e7715.y < 0f);
                                    }
                                    let _e7726 = phi_20449_;
                                    phi_20456_ = _e7726;
                                    if !(_e7726) {
                                        phi_20456_ = (_e7715.y > 1f);
                                    }
                                    let _e7731 = phi_20456_;
                                    phi_20463_ = _e7731;
                                    if !(_e7731) {
                                        phi_20463_ = (_e7715.z > 1f);
                                    }
                                    let _e7736 = phi_20463_;
                                    if _e7736 {
                                        phi_28530_ = 1f;
                                        break;
                                    }
                                    let _e7739 = _e7681.xy;
                                    let _e7741 = global.member_23;
                                    let _e7742 = _e7741.zw;
                                    let _e7745 = global.member_25[3u];
                                    let _e7747 = (_e7739 + (_e7715.xy * _e7742));
                                    let _e7749 = global.member_22;
                                    let _e7750 = _e7749.xy;
                                    let _e7751 = (_e7750 * 0.5f);
                                    let _e7752 = (_e7739 + _e7751);
                                    let _e7754 = ((_e7739 + _e7742) - _e7751);
                                    let _e7759 = vec4<f32>(_e7752.x, _e7752.y, _e7754.x, _e7754.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7763 = global.member_25[2u];
                                            let _e7764 = i32(_e7763);
                                            if (_e7764 > 0i) {
                                                let _e7769 = global.member_10[3u];
                                                let _e7777 = (fract((52.982918f * fract(dot((_e7568 + vec2((5.588238f * _e7769))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_28529_ = vec2<f32>(cos(_e7777), sin(_e7777));
                                                phi_28527_ = 0f;
                                                phi_28526_ = 0f;
                                                phi_28525_ = 0i;
                                                loop {
                                                    let _e7784 = phi_28529_;
                                                    let _e7786 = phi_28527_;
                                                    let _e7788 = phi_28526_;
                                                    let _e7790 = phi_28525_;
                                                    local_73 = _e7788;
                                                    local_74 = _e7786;
                                                    if (_e7790 < _e7764) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7794 = ((f32(_e7790) + 0.5f) * (1f / f32(_e7764)));
                                                        let _e7798 = (1f - (0.5f * _e7794));
                                                        let _e7803 = clamp((_e7747 + ((_e7784 * sqrt(_e7794)) * (_e7750 * _e7745))), _e7759.xy, _e7759.zw);
                                                        let _e7808 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7803.x, _e7803.y, _e7715.z).xy, _e7715.z);
                                                        phi_28529_ = vec2<f32>(((_e7784.x * -0.7373688f) - (_e7784.y * 0.6754903f)), ((_e7784.x * 0.6754903f) + (_e7784.y * -0.7373688f)));
                                                        phi_28527_ = (_e7786 + _e7798);
                                                        phi_28526_ = (_e7788 + (_e7798 * _e7808));
                                                        phi_28525_ = (_e7790 + 1i);
                                                    }
                                                }
                                                let _e7823 = local_73;
                                                let _e7825 = local_74;
                                                phi_28528_ = (_e7823 / _e7825);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7830 = global.member_22[2u];
                                                    let _e7831 = i32(_e7830);
                                                    if (_e7831 <= 0i) {
                                                        let _e7835 = clamp(_e7747, _e7759.xy, _e7759.zw);
                                                        let _e7840 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7835.x, _e7835.y, _e7715.z).xy, _e7715.z);
                                                        phi_28524_ = _e7840;
                                                        break;
                                                    }
                                                    let _e7842 = ((_e7747 / _e7750) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7843 = floor(_e7842);
                                                    let _e7844 = (_e7842 - _e7843);
                                                    let _e7846 = (_e7831 == 1i);
                                                    if _e7846 {
                                                        let _e7847 = (_e7844 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7847);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7847);
                                                        let _e7853 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7844) / _e7853) - vec2<f32>(1f, 1f));
                                                        let _e7857 = local_3[1i];
                                                        local_4[1i] = ((_e7844 / _e7857) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7861 = (_e7844 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7861);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7861);
                                                        let _e7869 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7844 * 2f)) / _e7869) - vec2<f32>(2f, 2f));
                                                        let _e7874 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7844) / _e7874);
                                                        let _e7877 = local_3[2i];
                                                        local_4[2i] = ((_e7844 / _e7877) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7882 = select(3i, 2i, _e7846);
                                                    phi_28517_ = 0f;
                                                    phi_28514_ = 0i;
                                                    loop {
                                                        let _e7884 = phi_28517_;
                                                        let _e7886 = phi_28514_;
                                                        local_75 = _e7884;
                                                        if (_e7886 < _e7882) {
                                                            phi_28523_ = _e7884;
                                                            phi_28520_ = 0i;
                                                            loop {
                                                                let _e7889 = phi_28523_;
                                                                let _e7891 = phi_28520_;
                                                                local_93 = _e7889;
                                                                if (_e7891 < _e7882) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7895 = local_4[_e7891][0u];
                                                                    let _e7898 = local_4[_e7886][1u];
                                                                    let _e7904 = clamp((_e7750 * ((_e7843 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7895, _e7898))), _e7759.xy, _e7759.zw);
                                                                    let _e7907 = local_3[_e7891][0u];
                                                                    let _e7910 = local_3[_e7886][1u];
                                                                    let _e7916 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7904.x, _e7904.y, _e7715.z).xy, _e7715.z);
                                                                    phi_28523_ = (_e7889 + ((_e7907 * _e7910) * _e7916));
                                                                    phi_28520_ = (_e7891 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10049 = local_93;
                                                            phi_28517_ = _e10049;
                                                            phi_28514_ = (_e7886 + 1i);
                                                        }
                                                    }
                                                    let _e7922 = local_75;
                                                    phi_28524_ = (_e7922 * select(0.0069444445f, 0.0625f, _e7846));
                                                    break;
                                                }
                                            }
                                            let _e7925 = phi_28524_;
                                            phi_28528_ = _e7925;
                                            break;
                                        }
                                    }
                                    let _e7927 = phi_28528_;
                                    phi_28530_ = _e7927;
                                    break;
                                }
                                let _e7928 = (_e7637 - _e7677);
                                let _e7931 = global.member_21[3u];
                                if (_e7928 >= u32(_e7931)) {
                                    phi_28530_ = 1f;
                                    break;
                                }
                                let _e7936 = global.member_27[_e7928];
                                let _e7939 = global.member_28[_e7928];
                                let _e7941 = _e7936.xyz;
                                let _e7944 = (_e7936.w * length((_e2012 - _e7941)));
                                let _e7947 = global.member_25[0u];
                                let _e7953 = global.member_25[1u];
                                let _e7957 = (((_e2012 + (_e2019 * (_e7944 * _e7947))) + (_e7651 * (_e7944 * _e7953))) - _e7941);
                                let _e7958 = abs(_e7957);
                                let _e7961 = (_e7958.x >= _e7958.y);
                                phi_20535_ = _e7961;
                                if _e7961 {
                                    phi_20535_ = (_e7958.x >= _e7958.z);
                                }
                                let _e7965 = phi_20535_;
                                if _e7965 {
                                    phi_28496_ = select(1i, 0i, (_e7957.x > 0f));
                                    phi_28494_ = _e7958.x;
                                } else {
                                    let _e7970 = (_e7958.y >= _e7958.z);
                                    if _e7970 {
                                        phi_28497_ = select(3i, 2i, (_e7957.y > 0f));
                                    } else {
                                        phi_28497_ = select(5i, 4i, (_e7957.z > 0f));
                                    }
                                    let _e7978 = phi_28497_;
                                    phi_28496_ = _e7978;
                                    phi_28494_ = select(_e7958.z, _e7958.y, _e7970);
                                }
                                let _e7981 = phi_28496_;
                                let _e7983 = phi_28494_;
                                if (_e7983 <= 0f) {
                                    phi_28530_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7986 = local_5[_e7981];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7989 = local_6[_e7981];
                                let _e7994 = global.member_24[2u];
                                let _e7997 = (vec2<f32>(dot(_e7957, _e7986), dot(_e7957, _e7989)) / vec2((_e7983 * _e7994)));
                                let _e8001 = (_e7939.z + (_e7939.w / _e7983));
                                if (_e8001 > 1f) {
                                    phi_28530_ = 1f;
                                    break;
                                }
                                let _e8016 = global.member_24;
                                let _e8017 = _e8016.xy;
                                let _e8019 = (_e7939.xy + (vec2<f32>(f32((_e7981 - (i32(floor((f32(_e7981) / f32(3i)))) * 3i))), f32((_e7981 / 3i))) * _e8017));
                                let _e8029 = global.member_25[3u];
                                let _e8031 = (_e8019 + (vec2<f32>((0.5f + (0.5f * _e7997.x)), (0.5f - (0.5f * _e7997.y))) * _e8017));
                                let _e8033 = global.member_22;
                                let _e8034 = _e8033.xy;
                                let _e8035 = (_e8034 * 0.5f);
                                let _e8036 = (_e8019 + _e8035);
                                let _e8038 = ((_e8019 + _e8017) - _e8035);
                                let _e8043 = vec4<f32>(_e8036.x, _e8036.y, _e8038.x, _e8038.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e8047 = global.member_25[2u];
                                        let _e8048 = i32(_e8047);
                                        if (_e8048 > 0i) {
                                            let _e8053 = global.member_10[3u];
                                            let _e8061 = (fract((52.982918f * fract(dot((_e7568 + vec2((5.588238f * _e8053))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28513_ = vec2<f32>(cos(_e8061), sin(_e8061));
                                            phi_28511_ = 0f;
                                            phi_28510_ = 0f;
                                            phi_28509_ = 0i;
                                            loop {
                                                let _e8068 = phi_28513_;
                                                let _e8070 = phi_28511_;
                                                let _e8072 = phi_28510_;
                                                let _e8074 = phi_28509_;
                                                local_76 = _e8072;
                                                local_77 = _e8070;
                                                if (_e8074 < _e8048) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8078 = ((f32(_e8074) + 0.5f) * (1f / f32(_e8048)));
                                                    let _e8082 = (1f - (0.5f * _e8078));
                                                    let _e8087 = clamp((_e8031 + ((_e8068 * sqrt(_e8078)) * (_e8034 * _e8029))), _e8043.xy, _e8043.zw);
                                                    let _e8092 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8087.x, _e8087.y, _e8001).xy, _e8001);
                                                    phi_28513_ = vec2<f32>(((_e8068.x * -0.7373688f) - (_e8068.y * 0.6754903f)), ((_e8068.x * 0.6754903f) + (_e8068.y * -0.7373688f)));
                                                    phi_28511_ = (_e8070 + _e8082);
                                                    phi_28510_ = (_e8072 + (_e8082 * _e8092));
                                                    phi_28509_ = (_e8074 + 1i);
                                                }
                                            }
                                            let _e8107 = local_76;
                                            let _e8109 = local_77;
                                            phi_28512_ = (_e8107 / _e8109);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8114 = global.member_22[2u];
                                                let _e8115 = i32(_e8114);
                                                if (_e8115 <= 0i) {
                                                    let _e8119 = clamp(_e8031, _e8043.xy, _e8043.zw);
                                                    let _e8124 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8119.x, _e8119.y, _e8001).xy, _e8001);
                                                    phi_28508_ = _e8124;
                                                    break;
                                                }
                                                let _e8126 = ((_e8031 / _e8034) + vec2<f32>(0.5f, 0.5f));
                                                let _e8127 = floor(_e8126);
                                                let _e8128 = (_e8126 - _e8127);
                                                let _e8130 = (_e8115 == 1i);
                                                if _e8130 {
                                                    let _e8131 = (_e8128 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e8131);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e8131);
                                                    let _e8137 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e8128) / _e8137) - vec2<f32>(1f, 1f));
                                                    let _e8141 = local_1[1i];
                                                    local_2[1i] = ((_e8128 / _e8141) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e8145 = (_e8128 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e8145);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e8145);
                                                    let _e8153 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e8128 * 2f)) / _e8153) - vec2<f32>(2f, 2f));
                                                    let _e8158 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e8128) / _e8158);
                                                    let _e8161 = local_1[2i];
                                                    local_2[2i] = ((_e8128 / _e8161) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8166 = select(3i, 2i, _e8130);
                                                phi_28501_ = 0f;
                                                phi_28498_ = 0i;
                                                loop {
                                                    let _e8168 = phi_28501_;
                                                    let _e8170 = phi_28498_;
                                                    local_78 = _e8168;
                                                    if (_e8170 < _e8166) {
                                                        phi_28507_ = _e8168;
                                                        phi_28504_ = 0i;
                                                        loop {
                                                            let _e8173 = phi_28507_;
                                                            let _e8175 = phi_28504_;
                                                            local_94 = _e8173;
                                                            if (_e8175 < _e8166) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8179 = local_2[_e8175][0u];
                                                                let _e8182 = local_2[_e8170][1u];
                                                                let _e8188 = clamp((_e8034 * ((_e8127 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8179, _e8182))), _e8043.xy, _e8043.zw);
                                                                let _e8191 = local_1[_e8175][0u];
                                                                let _e8194 = local_1[_e8170][1u];
                                                                let _e8200 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8188.x, _e8188.y, _e8001).xy, _e8001);
                                                                phi_28507_ = (_e8173 + ((_e8191 * _e8194) * _e8200));
                                                                phi_28504_ = (_e8175 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10068 = local_94;
                                                        phi_28501_ = _e10068;
                                                        phi_28498_ = (_e8170 + 1i);
                                                    }
                                                }
                                                let _e8206 = local_78;
                                                phi_28508_ = (_e8206 * select(0.0069444445f, 0.0625f, _e8130));
                                                break;
                                            }
                                        }
                                        let _e8209 = phi_28508_;
                                        phi_28512_ = _e8209;
                                        break;
                                    }
                                }
                                let _e8211 = phi_28512_;
                                phi_28530_ = _e8211;
                                break;
                            }
                        }
                        let _e8213 = phi_28530_;
                        phi_28647_ = (_e7672 * _e8213);
                    }
                    let _e8216 = phi_28647_;
                    let _e8218 = normalize((_e7651 + _e2014));
                    let _e8220 = clamp(dot(_e2004, _e7651), 0f, 1f);
                    let _e8222 = clamp(dot(_e2004, _e8218), 0f, 1f);
                    let _e8228 = (_e5114 + (_e5151 * pow((1f - clamp(dot(_e2014, _e8218), 0f, 1f)), 5f)));
                    let _e8231 = (((_e8222 * _e8222) * _e5156) + 1f);
                    local_92 = (_e7619 + (((((vec3<f32>(1f, 1f, 1f) - _e8228) * _e5112) + ((_e8228 * ((_e5154 / ((3.1415927f * _e8231) * _e8231)) * (0.5f / max(((_e8220 * _e5166) + (_e5146 * sqrt((((_e8220 * _e8220) * _e5163) + _e5154)))), 0.00001f)))) * 3.1415927f)) * _e8220) * _e8216));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10035 = local_92;
                    phi_28649_ = _e10035;
                    phi_28493_ = (_e7621 + bitcast<u32>(1i));
                }
            }
            let _e10079 = local_95;
            phi_28728_ = _e10079;
        }
        let _e8256 = phi_28728_;
        phi_28729_ = _e5109;
        phi_28724_ = _e8256;
    }
    let _e8258 = phi_28729_;
    let _e8260 = phi_28724_;
    let _e8263 = global_14.member_1[1u];
    let _e8267 = global_14.member_5;
    let _e8269 = textureSample(global_32, global_11, _e351);
    let _e8272 = global_30;
    let _e8278 = -(length(_e2013));
    let _e8281 = global.member_7[3u];
    let _e8287 = global.member_9[3u];
    phi_28814_ = (1f - exp((_e8278 * _e8281)));
    if (_e8287 != 0f) {
        let _e8291 = (_e8287 * (_e2012 - _e2011).y);
        if (abs(_e8291) < 0.0001f) {
            phi_28811_ = (1f - (0.5f * _e8291));
        } else {
            phi_28811_ = ((1f - exp(min(-(_e8291), 60f))) / _e8291);
        }
        let _e8302 = phi_28811_;
        let _e8306 = global.member_6[1u];
        let _e8309 = global.member_6[3u];
        phi_28814_ = (1f - exp(((_e8278 * (_e8281 * exp(min((-(_e8287) * (_e8306 - _e8309)), 30f)))) * _e8302)));
    }
    let _e8320 = phi_28814_;
    let _e8322 = global.member_7;
    let _e8328 = global.member_34[2u];
    phi_28865_ = mix((mix(_e8260, _e8258, vec3(_e8263)) + ((_e8267.xyz * _e8269.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8272.yzw))), _e8322.xyz, vec3(_e8320));
    if (_e8328 > 0.5f) {
        let _e8332 = global.member_29[0u];
        if (_e8332 > 0.5f) {
            let _e8335 = global.member_29;
            let _e8342 = ((_e8335.z * _e2004.x) - (_e8335.w * _e2004.z));
            let _e8346 = ((_e8335.w * _e2004.x) + (_e8335.z * _e2004.z));
            let _e8350 = (1.092548f * _e8342);
            local = array<f32, 9>(0.282095f, (0.488603f * _e2004.y), (0.488603f * _e8346), (0.488603f * _e8342), (_e8350 * _e2004.y), ((1.092548f * _e2004.y) * _e8346), (0.315392f * (((3f * _e8346) * _e8346) - 1f)), (_e8350 * _e8346), (0.546274f * ((_e8342 * _e8342) - (_e2004.y * _e2004.y))));
            phi_28824_ = vec3<f32>(0f, 0f, 0f);
            phi_28823_ = 0i;
            loop {
                let _e8365 = phi_28824_;
                let _e8367 = phi_28823_;
                local_79 = _e8365;
                if (_e8367 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8371 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e8367, 0i)), 0i);
                    let _e8374 = local[_e8367];
                    phi_28824_ = (_e8365 + (_e8371.xyz * _e8374));
                    phi_28823_ = (_e8367 + 1i);
                }
            }
            let _e8379 = local_79;
            let _e8383 = global.member_29[1u];
            phi_28825_ = (max(_e8379, vec3<f32>(0f, 0f, 0f)) * _e8383);
        } else {
            let _e8386 = global.member_9;
            let _e8389 = global.member_8;
            let _e8398 = global.member_8[3u];
            phi_28825_ = (mix(_e8386.xyz, _e8389.xyz, vec3(((_e2004.y * 0.5f) + 0.5f))) * _e8398);
        }
        let _e8401 = phi_28825_;
        let _e8404 = global.member_34[1u];
        phi_28830_ = _e8401;
        if (_e8404 > 0.5f) {
            let _e8409 = global.member_34[0u];
            phi_28829_ = _e8401;
            phi_28828_ = 0i;
            loop {
                let _e8412 = phi_28829_;
                let _e8414 = phi_28828_;
                local_96 = _e8412;
                if (_e8414 < i32(_e8404)) {
                    let _e8417 = (8i * (i32(_e8409) + _e8414));
                    let _e8421 = global_5.member[(_e8417 + 3i)];
                    let _e8422 = bitcast<vec4<f32>>(_e8421);
                    let _e8425 = global_5.member[_e8417];
                    let _e8426 = bitcast<vec4<f32>>(_e8425);
                    let _e8430 = global_5.member[(_e8417 + 1i)];
                    let _e8431 = bitcast<vec4<f32>>(_e8430);
                    let _e8435 = global_5.member[(_e8417 + 2i)];
                    let _e8436 = bitcast<vec4<f32>>(_e8435);
                    let _e8437 = _e8426.xyz;
                    let _e8441 = _e8431.xyz;
                    let _e8445 = _e8436.xyz;
                    let _e8449 = vec3<f32>((dot(_e8437, _e2012) + _e8426.w), (dot(_e8441, _e2012) + _e8431.w), (dot(_e8445, _e2012) + _e8436.w));
                    let _e8450 = _e8422.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8454 = (_e8450 - abs(_e8449));
                            let _e8459 = min(_e8454.x, min(_e8454.y, _e8454.z));
                            if (_e8459 <= 0f) {
                                phi_28868_ = 0f;
                                break;
                            }
                            if (_e8422.w <= 0f) {
                                phi_28868_ = 1f;
                                break;
                            }
                            let _e8463 = min((_e8459 / _e8422.w), 1f);
                            phi_28868_ = ((_e8463 * _e8463) * (3f - (2f * _e8463)));
                            break;
                        }
                    }
                    let _e8469 = phi_28868_;
                    if (_e8469 <= 0f) {
                        phi_29079_ = _e8412;
                        continue;
                    }
                    let _e8474 = global_5.member[(_e8417 + 4i)];
                    let _e8476 = bitcast<vec4<f32>>(_e8474).xyz;
                    let _e8480 = global_5.member[(_e8417 + 5i)];
                    let _e8481 = bitcast<vec4<f32>>(_e8480);
                    let _e8486 = global_5.member[(_e8417 + 6i)][0u];
                    let _e8487 = bitcast<i32>(_e8486);
                    let _e8488 = dot(_e8437, _e2004);
                    let _e8489 = dot(_e8441, _e2004);
                    let _e8490 = dot(_e8445, _e2004);
                    let _e8491 = vec3<f32>(_e8488, _e8489, _e8490);
                    let _e8497 = ((_e2012 + (_e2004 * _e8481.x)) + (_e2014 * _e8481.y));
                    let _e8512 = clamp(((((vec3<f32>((dot(_e8437, _e8497) + _e8426.w), (dot(_e8441, _e8497) + _e8431.w), (dot(_e8445, _e8497) + _e8436.w)) + _e8450) / max((_e8450 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e8476) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e8476 - vec3<f32>(1f, 1f, 1f)));
                    let _e8513 = vec3<i32>(_e8476);
                    let _e8517 = min(vec3<i32>(_e8512), max((_e8513 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e8519 = (_e8512 - vec3<f32>(_e8517));
                    let _e8520 = (0.488603f * _e8489);
                    let _e8521 = (0.488603f * _e8490);
                    let _e8522 = (0.488603f * _e8488);
                    let _e8523 = (1.092548f * _e8488);
                    let _e8524 = (_e8523 * _e8489);
                    let _e8526 = ((1.092548f * _e8489) * _e8490);
                    let _e8530 = (0.315392f * (((3f * _e8490) * _e8490) - 1f));
                    let _e8531 = (_e8523 * _e8490);
                    let _e8535 = (0.546274f * ((_e8488 * _e8488) - (_e8489 * _e8489)));
                    let _e8536 = (_e8513 - vec3<i32>(1i, 1i, 1i));
                    let _e8537 = min(_e8517, _e8536);
                    let _e8548 = (_e8487 + ((_e8537.x + (_e8513.x * (_e8537.y + (_e8513.y * _e8537.z)))) * 4i));
                    let _e8549 = (vec3<f32>(1f, 1f, 1f) - _e8519);
                    let _e8556 = ((((((vec3<f32>(_e8537) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8476) * _e8450) * 2f) - _e8450) - _e8449);
                    let _e8562 = (dot((_e8556 * inverseSqrt(max(dot(_e8556, _e8556), 0.0000000001f))), _e8491) + 1f);
                    let _e8565 = (_e8549.x * _e8549.y);
                    let _e8572 = (_e8548 + 3i);
                    let _e8576 = global_5.member[_e8572][1u];
                    let _e8581 = (((_e8565 * _e8549.z) * ((0.25f * (_e8562 * _e8562)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8576).y > 0.5f)));
                    let _e8584 = global_5.member[_e8548];
                    let _e8588 = global_5.member[(_e8548 + 1i)];
                    let _e8592 = global_5.member[(_e8548 + 2i)];
                    let _e8595 = global_5.member[_e8572];
                    let _e8597 = unpack2x16float(_e8584.x);
                    let _e8599 = unpack2x16float(_e8584.y);
                    let _e8601 = unpack2x16float(_e8584.z);
                    let _e8603 = unpack2x16float(_e8584.w);
                    let _e8605 = unpack2x16float(_e8588.x);
                    let _e8607 = unpack2x16float(_e8588.y);
                    let _e8609 = unpack2x16float(_e8588.z);
                    let _e8611 = unpack2x16float(_e8588.w);
                    let _e8613 = unpack2x16float(_e8592.x);
                    let _e8615 = unpack2x16float(_e8592.y);
                    let _e8617 = unpack2x16float(_e8592.z);
                    let _e8619 = unpack2x16float(_e8592.w);
                    let _e8621 = unpack2x16float(_e8595.x);
                    let _e8677 = ((((((((((vec3<f32>(_e8597.x, _e8597.y, _e8599.x) * 0.282095f) + (vec3<f32>(_e8599.y, _e8601.x, _e8601.y) * _e8520)) + (vec3<f32>(_e8603.x, _e8603.y, _e8605.x) * _e8521)) + (vec3<f32>(_e8605.y, _e8607.x, _e8607.y) * _e8522)) + (vec3<f32>(_e8609.x, _e8609.y, _e8611.x) * _e8524)) + (vec3<f32>(_e8611.y, _e8613.x, _e8613.y) * _e8526)) + (vec3<f32>(_e8615.x, _e8615.y, _e8617.x) * _e8530)) + (vec3<f32>(_e8617.y, _e8619.x, _e8619.y) * _e8531)) + (vec3<f32>(_e8621.x, _e8621.y, unpack2x16float(_e8595.y).x) * _e8535)) * _e8581);
                    let _e8683 = min((_e8517 + vec3<i32>(1i, 0i, 0i)), _e8536);
                    let _e8692 = (_e8487 + ((_e8683.x + (_e8513.x * (_e8683.y + (_e8513.y * _e8683.z)))) * 4i));
                    let _e8699 = ((((((vec3<f32>(_e8683) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8476) * _e8450) * 2f) - _e8450) - _e8449);
                    let _e8705 = (dot((_e8699 * inverseSqrt(max(dot(_e8699, _e8699), 0.0000000001f))), _e8491) + 1f);
                    let _e8707 = (_e8519.x * _e8549.y);
                    let _e8713 = (_e8692 + 3i);
                    let _e8717 = global_5.member[_e8713][1u];
                    let _e8722 = (((_e8707 * _e8549.z) * ((0.25f * (_e8705 * _e8705)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8717).y > 0.5f)));
                    let _e8725 = global_5.member[_e8692];
                    let _e8729 = global_5.member[(_e8692 + 1i)];
                    let _e8733 = global_5.member[(_e8692 + 2i)];
                    let _e8736 = global_5.member[_e8713];
                    let _e8738 = unpack2x16float(_e8725.x);
                    let _e8740 = unpack2x16float(_e8725.y);
                    let _e8742 = unpack2x16float(_e8725.z);
                    let _e8744 = unpack2x16float(_e8725.w);
                    let _e8746 = unpack2x16float(_e8729.x);
                    let _e8748 = unpack2x16float(_e8729.y);
                    let _e8750 = unpack2x16float(_e8729.z);
                    let _e8752 = unpack2x16float(_e8729.w);
                    let _e8754 = unpack2x16float(_e8733.x);
                    let _e8756 = unpack2x16float(_e8733.y);
                    let _e8758 = unpack2x16float(_e8733.z);
                    let _e8760 = unpack2x16float(_e8733.w);
                    let _e8762 = unpack2x16float(_e8736.x);
                    let _e8818 = ((((((((((vec3<f32>(_e8738.x, _e8738.y, _e8740.x) * 0.282095f) + (vec3<f32>(_e8740.y, _e8742.x, _e8742.y) * _e8520)) + (vec3<f32>(_e8744.x, _e8744.y, _e8746.x) * _e8521)) + (vec3<f32>(_e8746.y, _e8748.x, _e8748.y) * _e8522)) + (vec3<f32>(_e8750.x, _e8750.y, _e8752.x) * _e8524)) + (vec3<f32>(_e8752.y, _e8754.x, _e8754.y) * _e8526)) + (vec3<f32>(_e8756.x, _e8756.y, _e8758.x) * _e8530)) + (vec3<f32>(_e8758.y, _e8760.x, _e8760.y) * _e8531)) + (vec3<f32>(_e8762.x, _e8762.y, unpack2x16float(_e8736.y).x) * _e8535)) * _e8722);
                    let _e8825 = min((_e8517 + vec3<i32>(0i, 1i, 0i)), _e8536);
                    let _e8834 = (_e8487 + ((_e8825.x + (_e8513.x * (_e8825.y + (_e8513.y * _e8825.z)))) * 4i));
                    let _e8841 = ((((((vec3<f32>(_e8825) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8476) * _e8450) * 2f) - _e8450) - _e8449);
                    let _e8847 = (dot((_e8841 * inverseSqrt(max(dot(_e8841, _e8841), 0.0000000001f))), _e8491) + 1f);
                    let _e8849 = (_e8549.x * _e8519.y);
                    let _e8855 = (_e8834 + 3i);
                    let _e8859 = global_5.member[_e8855][1u];
                    let _e8864 = (((_e8849 * _e8549.z) * ((0.25f * (_e8847 * _e8847)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8859).y > 0.5f)));
                    let _e8867 = global_5.member[_e8834];
                    let _e8871 = global_5.member[(_e8834 + 1i)];
                    let _e8875 = global_5.member[(_e8834 + 2i)];
                    let _e8878 = global_5.member[_e8855];
                    let _e8880 = unpack2x16float(_e8867.x);
                    let _e8882 = unpack2x16float(_e8867.y);
                    let _e8884 = unpack2x16float(_e8867.z);
                    let _e8886 = unpack2x16float(_e8867.w);
                    let _e8888 = unpack2x16float(_e8871.x);
                    let _e8890 = unpack2x16float(_e8871.y);
                    let _e8892 = unpack2x16float(_e8871.z);
                    let _e8894 = unpack2x16float(_e8871.w);
                    let _e8896 = unpack2x16float(_e8875.x);
                    let _e8898 = unpack2x16float(_e8875.y);
                    let _e8900 = unpack2x16float(_e8875.z);
                    let _e8902 = unpack2x16float(_e8875.w);
                    let _e8904 = unpack2x16float(_e8878.x);
                    let _e8960 = ((((((((((vec3<f32>(_e8880.x, _e8880.y, _e8882.x) * 0.282095f) + (vec3<f32>(_e8882.y, _e8884.x, _e8884.y) * _e8520)) + (vec3<f32>(_e8886.x, _e8886.y, _e8888.x) * _e8521)) + (vec3<f32>(_e8888.y, _e8890.x, _e8890.y) * _e8522)) + (vec3<f32>(_e8892.x, _e8892.y, _e8894.x) * _e8524)) + (vec3<f32>(_e8894.y, _e8896.x, _e8896.y) * _e8526)) + (vec3<f32>(_e8898.x, _e8898.y, _e8900.x) * _e8530)) + (vec3<f32>(_e8900.y, _e8902.x, _e8902.y) * _e8531)) + (vec3<f32>(_e8904.x, _e8904.y, unpack2x16float(_e8878.y).x) * _e8535)) * _e8864);
                    let _e8967 = min((_e8517 + vec3<i32>(1i, 1i, 0i)), _e8536);
                    let _e8976 = (_e8487 + ((_e8967.x + (_e8513.x * (_e8967.y + (_e8513.y * _e8967.z)))) * 4i));
                    let _e8983 = ((((((vec3<f32>(_e8967) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8476) * _e8450) * 2f) - _e8450) - _e8449);
                    let _e8989 = (dot((_e8983 * inverseSqrt(max(dot(_e8983, _e8983), 0.0000000001f))), _e8491) + 1f);
                    let _e8990 = (_e8519.x * _e8519.y);
                    let _e8996 = (_e8976 + 3i);
                    let _e9000 = global_5.member[_e8996][1u];
                    let _e9005 = (((_e8990 * _e8549.z) * ((0.25f * (_e8989 * _e8989)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9000).y > 0.5f)));
                    let _e9008 = global_5.member[_e8976];
                    let _e9012 = global_5.member[(_e8976 + 1i)];
                    let _e9016 = global_5.member[(_e8976 + 2i)];
                    let _e9019 = global_5.member[_e8996];
                    let _e9021 = unpack2x16float(_e9008.x);
                    let _e9023 = unpack2x16float(_e9008.y);
                    let _e9025 = unpack2x16float(_e9008.z);
                    let _e9027 = unpack2x16float(_e9008.w);
                    let _e9029 = unpack2x16float(_e9012.x);
                    let _e9031 = unpack2x16float(_e9012.y);
                    let _e9033 = unpack2x16float(_e9012.z);
                    let _e9035 = unpack2x16float(_e9012.w);
                    let _e9037 = unpack2x16float(_e9016.x);
                    let _e9039 = unpack2x16float(_e9016.y);
                    let _e9041 = unpack2x16float(_e9016.z);
                    let _e9043 = unpack2x16float(_e9016.w);
                    let _e9045 = unpack2x16float(_e9019.x);
                    let _e9101 = ((((((((((vec3<f32>(_e9021.x, _e9021.y, _e9023.x) * 0.282095f) + (vec3<f32>(_e9023.y, _e9025.x, _e9025.y) * _e8520)) + (vec3<f32>(_e9027.x, _e9027.y, _e9029.x) * _e8521)) + (vec3<f32>(_e9029.y, _e9031.x, _e9031.y) * _e8522)) + (vec3<f32>(_e9033.x, _e9033.y, _e9035.x) * _e8524)) + (vec3<f32>(_e9035.y, _e9037.x, _e9037.y) * _e8526)) + (vec3<f32>(_e9039.x, _e9039.y, _e9041.x) * _e8530)) + (vec3<f32>(_e9041.y, _e9043.x, _e9043.y) * _e8531)) + (vec3<f32>(_e9045.x, _e9045.y, unpack2x16float(_e9019.y).x) * _e8535)) * _e9005);
                    let _e9108 = min((_e8517 + vec3<i32>(0i, 0i, 1i)), _e8536);
                    let _e9117 = (_e8487 + ((_e9108.x + (_e8513.x * (_e9108.y + (_e8513.y * _e9108.z)))) * 4i));
                    let _e9124 = ((((((vec3<f32>(_e9108) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8476) * _e8450) * 2f) - _e8450) - _e8449);
                    let _e9130 = (dot((_e9124 * inverseSqrt(max(dot(_e9124, _e9124), 0.0000000001f))), _e8491) + 1f);
                    let _e9137 = (_e9117 + 3i);
                    let _e9141 = global_5.member[_e9137][1u];
                    let _e9146 = (((_e8565 * _e8519.z) * ((0.25f * (_e9130 * _e9130)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9141).y > 0.5f)));
                    let _e9149 = global_5.member[_e9117];
                    let _e9153 = global_5.member[(_e9117 + 1i)];
                    let _e9157 = global_5.member[(_e9117 + 2i)];
                    let _e9160 = global_5.member[_e9137];
                    let _e9162 = unpack2x16float(_e9149.x);
                    let _e9164 = unpack2x16float(_e9149.y);
                    let _e9166 = unpack2x16float(_e9149.z);
                    let _e9168 = unpack2x16float(_e9149.w);
                    let _e9170 = unpack2x16float(_e9153.x);
                    let _e9172 = unpack2x16float(_e9153.y);
                    let _e9174 = unpack2x16float(_e9153.z);
                    let _e9176 = unpack2x16float(_e9153.w);
                    let _e9178 = unpack2x16float(_e9157.x);
                    let _e9180 = unpack2x16float(_e9157.y);
                    let _e9182 = unpack2x16float(_e9157.z);
                    let _e9184 = unpack2x16float(_e9157.w);
                    let _e9186 = unpack2x16float(_e9160.x);
                    let _e9242 = ((((((((((vec3<f32>(_e9162.x, _e9162.y, _e9164.x) * 0.282095f) + (vec3<f32>(_e9164.y, _e9166.x, _e9166.y) * _e8520)) + (vec3<f32>(_e9168.x, _e9168.y, _e9170.x) * _e8521)) + (vec3<f32>(_e9170.y, _e9172.x, _e9172.y) * _e8522)) + (vec3<f32>(_e9174.x, _e9174.y, _e9176.x) * _e8524)) + (vec3<f32>(_e9176.y, _e9178.x, _e9178.y) * _e8526)) + (vec3<f32>(_e9180.x, _e9180.y, _e9182.x) * _e8530)) + (vec3<f32>(_e9182.y, _e9184.x, _e9184.y) * _e8531)) + (vec3<f32>(_e9186.x, _e9186.y, unpack2x16float(_e9160.y).x) * _e8535)) * _e9146);
                    let _e9249 = min((_e8517 + vec3<i32>(1i, 0i, 1i)), _e8536);
                    let _e9258 = (_e8487 + ((_e9249.x + (_e8513.x * (_e9249.y + (_e8513.y * _e9249.z)))) * 4i));
                    let _e9265 = ((((((vec3<f32>(_e9249) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8476) * _e8450) * 2f) - _e8450) - _e8449);
                    let _e9271 = (dot((_e9265 * inverseSqrt(max(dot(_e9265, _e9265), 0.0000000001f))), _e8491) + 1f);
                    let _e9277 = (_e9258 + 3i);
                    let _e9281 = global_5.member[_e9277][1u];
                    let _e9286 = (((_e8707 * _e8519.z) * ((0.25f * (_e9271 * _e9271)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9281).y > 0.5f)));
                    let _e9289 = global_5.member[_e9258];
                    let _e9293 = global_5.member[(_e9258 + 1i)];
                    let _e9297 = global_5.member[(_e9258 + 2i)];
                    let _e9300 = global_5.member[_e9277];
                    let _e9302 = unpack2x16float(_e9289.x);
                    let _e9304 = unpack2x16float(_e9289.y);
                    let _e9306 = unpack2x16float(_e9289.z);
                    let _e9308 = unpack2x16float(_e9289.w);
                    let _e9310 = unpack2x16float(_e9293.x);
                    let _e9312 = unpack2x16float(_e9293.y);
                    let _e9314 = unpack2x16float(_e9293.z);
                    let _e9316 = unpack2x16float(_e9293.w);
                    let _e9318 = unpack2x16float(_e9297.x);
                    let _e9320 = unpack2x16float(_e9297.y);
                    let _e9322 = unpack2x16float(_e9297.z);
                    let _e9324 = unpack2x16float(_e9297.w);
                    let _e9326 = unpack2x16float(_e9300.x);
                    let _e9382 = ((((((((((vec3<f32>(_e9302.x, _e9302.y, _e9304.x) * 0.282095f) + (vec3<f32>(_e9304.y, _e9306.x, _e9306.y) * _e8520)) + (vec3<f32>(_e9308.x, _e9308.y, _e9310.x) * _e8521)) + (vec3<f32>(_e9310.y, _e9312.x, _e9312.y) * _e8522)) + (vec3<f32>(_e9314.x, _e9314.y, _e9316.x) * _e8524)) + (vec3<f32>(_e9316.y, _e9318.x, _e9318.y) * _e8526)) + (vec3<f32>(_e9320.x, _e9320.y, _e9322.x) * _e8530)) + (vec3<f32>(_e9322.y, _e9324.x, _e9324.y) * _e8531)) + (vec3<f32>(_e9326.x, _e9326.y, unpack2x16float(_e9300.y).x) * _e8535)) * _e9286);
                    let _e9389 = min((_e8517 + vec3<i32>(0i, 1i, 1i)), _e8536);
                    let _e9398 = (_e8487 + ((_e9389.x + (_e8513.x * (_e9389.y + (_e8513.y * _e9389.z)))) * 4i));
                    let _e9405 = ((((((vec3<f32>(_e9389) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8476) * _e8450) * 2f) - _e8450) - _e8449);
                    let _e9411 = (dot((_e9405 * inverseSqrt(max(dot(_e9405, _e9405), 0.0000000001f))), _e8491) + 1f);
                    let _e9417 = (_e9398 + 3i);
                    let _e9421 = global_5.member[_e9417][1u];
                    let _e9426 = (((_e8849 * _e8519.z) * ((0.25f * (_e9411 * _e9411)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9421).y > 0.5f)));
                    let _e9429 = global_5.member[_e9398];
                    let _e9433 = global_5.member[(_e9398 + 1i)];
                    let _e9437 = global_5.member[(_e9398 + 2i)];
                    let _e9440 = global_5.member[_e9417];
                    let _e9442 = unpack2x16float(_e9429.x);
                    let _e9444 = unpack2x16float(_e9429.y);
                    let _e9446 = unpack2x16float(_e9429.z);
                    let _e9448 = unpack2x16float(_e9429.w);
                    let _e9450 = unpack2x16float(_e9433.x);
                    let _e9452 = unpack2x16float(_e9433.y);
                    let _e9454 = unpack2x16float(_e9433.z);
                    let _e9456 = unpack2x16float(_e9433.w);
                    let _e9458 = unpack2x16float(_e9437.x);
                    let _e9460 = unpack2x16float(_e9437.y);
                    let _e9462 = unpack2x16float(_e9437.z);
                    let _e9464 = unpack2x16float(_e9437.w);
                    let _e9466 = unpack2x16float(_e9440.x);
                    let _e9522 = ((((((((((vec3<f32>(_e9442.x, _e9442.y, _e9444.x) * 0.282095f) + (vec3<f32>(_e9444.y, _e9446.x, _e9446.y) * _e8520)) + (vec3<f32>(_e9448.x, _e9448.y, _e9450.x) * _e8521)) + (vec3<f32>(_e9450.y, _e9452.x, _e9452.y) * _e8522)) + (vec3<f32>(_e9454.x, _e9454.y, _e9456.x) * _e8524)) + (vec3<f32>(_e9456.y, _e9458.x, _e9458.y) * _e8526)) + (vec3<f32>(_e9460.x, _e9460.y, _e9462.x) * _e8530)) + (vec3<f32>(_e9462.y, _e9464.x, _e9464.y) * _e8531)) + (vec3<f32>(_e9466.x, _e9466.y, unpack2x16float(_e9440.y).x) * _e8535)) * _e9426);
                    let _e9529 = min((_e8517 + vec3<i32>(1i, 1i, 1i)), _e8536);
                    let _e9538 = (_e8487 + ((_e9529.x + (_e8513.x * (_e9529.y + (_e8513.y * _e9529.z)))) * 4i));
                    let _e9545 = ((((((vec3<f32>(_e9529) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8476) * _e8450) * 2f) - _e8450) - _e8449);
                    let _e9551 = (dot((_e9545 * inverseSqrt(max(dot(_e9545, _e9545), 0.0000000001f))), _e8491) + 1f);
                    let _e9557 = (_e9538 + 3i);
                    let _e9561 = global_5.member[_e9557][1u];
                    let _e9566 = (((_e8990 * _e8519.z) * ((0.25f * (_e9551 * _e9551)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9561).y > 0.5f)));
                    let _e9569 = global_5.member[_e9538];
                    let _e9573 = global_5.member[(_e9538 + 1i)];
                    let _e9577 = global_5.member[(_e9538 + 2i)];
                    let _e9580 = global_5.member[_e9557];
                    let _e9582 = unpack2x16float(_e9569.x);
                    let _e9584 = unpack2x16float(_e9569.y);
                    let _e9586 = unpack2x16float(_e9569.z);
                    let _e9588 = unpack2x16float(_e9569.w);
                    let _e9590 = unpack2x16float(_e9573.x);
                    let _e9592 = unpack2x16float(_e9573.y);
                    let _e9594 = unpack2x16float(_e9573.z);
                    let _e9596 = unpack2x16float(_e9573.w);
                    let _e9598 = unpack2x16float(_e9577.x);
                    let _e9600 = unpack2x16float(_e9577.y);
                    let _e9602 = unpack2x16float(_e9577.z);
                    let _e9604 = unpack2x16float(_e9577.w);
                    let _e9606 = unpack2x16float(_e9580.x);
                    let _e9662 = ((((((((((vec3<f32>(_e9582.x, _e9582.y, _e9584.x) * 0.282095f) + (vec3<f32>(_e9584.y, _e9586.x, _e9586.y) * _e8520)) + (vec3<f32>(_e9588.x, _e9588.y, _e9590.x) * _e8521)) + (vec3<f32>(_e9590.y, _e9592.x, _e9592.y) * _e8522)) + (vec3<f32>(_e9594.x, _e9594.y, _e9596.x) * _e8524)) + (vec3<f32>(_e9596.y, _e9598.x, _e9598.y) * _e8526)) + (vec3<f32>(_e9600.x, _e9600.y, _e9602.x) * _e8530)) + (vec3<f32>(_e9602.y, _e9604.x, _e9604.y) * _e8531)) + (vec3<f32>(_e9606.x, _e9606.y, unpack2x16float(_e9580.y).x) * _e8535)) * _e9566);
                    let _e9667 = (((((((vec4<f32>(_e8677.x, _e8677.y, _e8677.z, _e8581) + vec4<f32>(_e8818.x, _e8818.y, _e8818.z, _e8722)) + vec4<f32>(_e8960.x, _e8960.y, _e8960.z, _e8864)) + vec4<f32>(_e9101.x, _e9101.y, _e9101.z, _e9005)) + vec4<f32>(_e9242.x, _e9242.y, _e9242.z, _e9146)) + vec4<f32>(_e9382.x, _e9382.y, _e9382.z, _e9286)) + vec4<f32>(_e9522.x, _e9522.y, _e9522.z, _e9426)) + vec4<f32>(_e9662.x, _e9662.y, _e9662.z, _e9566));
                    phi_29080_ = _e8412;
                    if (_e9667.w > 0.00001f) {
                        phi_29080_ = mix(_e8412, ((max(_e9667.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e9667.w)) * _e8481.z), vec3(_e8469));
                    }
                    let _e9679 = phi_29080_;
                    phi_29079_ = _e9679;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9681 = phi_29079_;
                    phi_28829_ = _e9681;
                    phi_28828_ = (_e8414 + 1i);
                }
            }
            let _e10095 = local_96;
            phi_28830_ = _e10095;
        }
        let _e9684 = phi_28830_;
        phi_28865_ = (_e9684 * _e2893);
    }
    let _e9687 = phi_28865_;
    let _e9690 = global.member_33[3u];
    phi_28866_ = _e9687;
    if (_e9690 > 0.5f) {
        phi_28866_ = (_e9687 / (vec3<f32>(1f, 1f, 1f) + _e9687));
    }
    let _e9695 = phi_28866_;
    global_33 = vec4<f32>(_e9695.x, _e9695.y, _e9695.z, ((_e519 * _e522) * _e509.w));
    let _e9700 = global_35;
    let _e9701 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e9701.w <= 0f) {
                phi_28867_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_28867_ = (((_e9701.xy / vec2(_e9701.w)) - (_e9700.xy / vec2(_e9700.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e9715 = phi_28867_;
    global_34 = _e9715;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @builtin(front_facing) param_2: bool, @location(0) param_3: vec3<f32>, @location(8) param_4: vec4<f32>, @location(4) param_5: vec3<f32>, @location(11) param_6: vec3<f32>, @location(12) param_7: vec3<f32>, @location(13) param_8: vec3<f32>, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_7 = param_1;
    global_8 = param_2;
    global_9 = param_3;
    global_15 = param_4;
    global_16 = param_5;
    global_17 = param_6;
    global_18 = param_7;
    global_19 = param_8;
    global_27 = param_9;
    global_29 = param_10;
    global_30 = param_11;
    global_35 = param_12;
    global_36 = param_13;
    function_();
    let _e30 = global_33;
    let _e31 = global_34;
    return FragmentOutput(_e30, _e31);
}
