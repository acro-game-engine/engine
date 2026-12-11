// Generated from mesh_mask_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 0cb11ba042e726b1
// glsl-fnv1a64: 2b73530c3b1fe866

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
    var phi_26436_: vec2<f32>;
    var phi_26437_: vec2<f32>;
    var phi_26438_: vec2<f32>;
    var phi_26439_: vec2<f32>;
    var phi_26440_: vec2<f32>;
    var phi_26441_: vec2<f32>;
    var phi_26442_: vec2<f32>;
    var phi_26443_: vec2<f32>;
    var phi_26444_: vec2<f32>;
    var phi_26445_: vec4<f32>;
    var phi_26446_: vec4<f32>;
    var phi_26447_: vec4<f32>;
    var phi_26618_: vec4<f32>;
    var phi_26596_: vec2<f32>;
    var phi_26569_: vec4<f32>;
    var phi_26549_: vec2<f32>;
    var phi_26524_: vec4<f32>;
    var phi_26505_: vec2<f32>;
    var phi_26486_: vec3<f32>;
    var phi_26466_: vec3<f32>;
    var phi_26448_: vec4<f32>;
    var phi_26451_: vec3<f32>;
    var phi_26449_: f32;
    var local_29: vec3<f32>;
    var phi_27620_: vec2<f32>;
    var phi_27535_: f32;
    var phi_26646_: vec3<f32>;
    var phi_26454_: vec3<f32>;
    var phi_26481_: vec3<f32>;
    var phi_27407_: vec4<f32>;
    var phi_26463_: vec3<f32>;
    var phi_26455_: vec3<f32>;
    var phi_26536_: vec2<f32>;
    var phi_26537_: vec3<f32>;
    var phi_26587_: vec3<f32>;
    var phi_26580_: vec2<f32>;
    var phi_26581_: vec3<f32>;
    var phi_26636_: vec3<f32>;
    var phi_26629_: vec2<f32>;
    var phi_26630_: vec3<f32>;
    var phi_26637_: vec3<f32>;
    var phi_26457_: vec2<f32>;
    var phi_26458_: vec3<f32>;
    var phi_26640_: vec3<f32>;
    var phi_26639_: vec3<f32>;
    var phi_26638_: vec3<f32>;
    var phi_8296_: bool;
    var phi_8303_: bool;
    var phi_8310_: bool;
    var phi_26659_: i32;
    var phi_26660_: f32;
    var phi_26667_: vec2<f32>;
    var phi_26666_: i32;
    var local_30: vec2<f32>;
    var phi_26668_: vec2<f32>;
    var phi_26676_: vec3<f32>;
    var phi_26677_: vec3<f32>;
    var phi_26692_: vec3<f32>;
    var phi_26689_: vec3<f32>;
    var phi_27917_: f32;
    var phi_27820_: f32;
    var phi_27719_: f32;
    var phi_26691_: vec3<f32>;
    var phi_26688_: vec3<f32>;
    var phi_26693_: f32;
    var phi_5415_: bool;
    var phi_26805_: vec3<f32>;
    var phi_26696_: i32;
    var phi_9349_: bool;
    var local_31: i32;
    var local_32: i32;
    var phi_26698_: f32;
    var local_33: i32;
    var local_34: i32;
    var phi_9539_: bool;
    var phi_9546_: bool;
    var phi_9553_: bool;
    var local_35: i32;
    var local_36: i32;
    var local_37: i32;
    var local_38: f32;
    var phi_26715_: vec2<f32>;
    var phi_26713_: f32;
    var phi_26712_: f32;
    var phi_26711_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_26703_: f32;
    var phi_26700_: i32;
    var phi_26709_: f32;
    var phi_26706_: i32;
    var local_41: f32;
    var phi_26710_: f32;
    var phi_26714_: f32;
    var phi_26716_: f32;
    var local_42: i32;
    var local_43: i32;
    var local_44: i32;
    var local_45: bool;
    var phi_26727_: f32;
    var phi_10025_: bool;
    var phi_10032_: bool;
    var phi_10039_: bool;
    var local_46: f32;
    var phi_26745_: vec2<f32>;
    var phi_26743_: f32;
    var phi_26742_: f32;
    var phi_26741_: i32;
    var local_47: f32;
    var local_48: f32;
    var phi_26733_: f32;
    var phi_26730_: i32;
    var phi_26739_: f32;
    var phi_26736_: i32;
    var local_49: f32;
    var phi_26740_: f32;
    var phi_26744_: f32;
    var phi_26746_: f32;
    var phi_26772_: f32;
    var phi_26769_: vec3<f32>;
    var phi_26771_: f32;
    var phi_26768_: vec3<f32>;
    var phi_26774_: vec3<f32>;
    var phi_26773_: f32;
    var local_50: f32;
    var local_51: f32;
    var phi_26834_: f32;
    var phi_26833_: f32;
    var phi_26832_: f32;
    var phi_26831_: i32;
    var phi_26841_: f32;
    var phi_26849_: f32;
    var phi_26845_: f32;
    var phi_26840_: f32;
    var phi_26836_: i32;
    var phi_29219_: f32;
    var phi_10528_: bool;
    var phi_10536_: bool;
    var local_52: f32;
    var phi_29223_: f32;
    var phi_29231_: f32;
    var phi_29230_: f32;
    var phi_29228_: f32;
    var phi_29220_: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var local_56: f32;
    var phi_26835_: f32;
    var phi_26854_: f32;
    var phi_28052_: f32;
    var phi_28051_: f32;
    var phi_27696_: vec3<f32>;
    var phi_27224_: vec4<f32>;
    var phi_27350_: vec4<f32>;
    var phi_27351_: vec4<f32>;
    var phi_27352_: vec4<f32>;
    var phi_27353_: f32;
    var phi_27378_: vec4<f32>;
    var phi_27390_: vec4<f32>;
    var phi_27391_: vec4<f32>;
    var phi_27392_: vec4<f32>;
    var phi_27471_: f32;
    var phi_28155_: f32;
    var phi_28712_: vec3<f32>;
    var phi_28711_: i32;
    var local_57: vec3<f32>;
    var phi_28713_: vec3<f32>;
    var phi_28723_: vec3<f32>;
    var phi_28722_: i32;
    var local_58: vec3<f32>;
    var phi_28724_: vec3<f32>;
    var phi_28730_: vec3<f32>;
    var phi_28729_: i32;
    var phi_29212_: f32;
    var phi_29263_: vec3<f32>;
    var phi_29262_: vec3<f32>;
    var local_59: vec3<f32>;
    var phi_28740_: vec3<f32>;
    var phi_28741_: vec3<f32>;
    var phi_28737_: u32;
    var phi_14055_: bool;
    var phi_14062_: bool;
    var phi_14069_: bool;
    var phi_14076_: bool;
    var phi_29105_: vec2<f32>;
    var phi_29103_: f32;
    var phi_29102_: f32;
    var phi_29101_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_29093_: f32;
    var phi_29090_: i32;
    var phi_29099_: f32;
    var phi_29096_: i32;
    var local_62: f32;
    var phi_29100_: f32;
    var phi_29104_: f32;
    var phi_14148_: bool;
    var phi_29073_: i32;
    var phi_29072_: i32;
    var phi_29070_: f32;
    var phi_29089_: vec2<f32>;
    var phi_29087_: f32;
    var phi_29086_: f32;
    var phi_29085_: i32;
    var local_63: f32;
    var local_64: f32;
    var phi_29077_: f32;
    var phi_29074_: i32;
    var phi_29083_: f32;
    var phi_29080_: i32;
    var local_65: f32;
    var phi_29084_: f32;
    var phi_29088_: f32;
    var phi_29106_: f32;
    var phi_29169_: vec3<f32>;
    var phi_28739_: vec3<f32>;
    var phi_27501_: vec4<f32>;
    var phi_27515_: vec4<f32>;
    var phi_27516_: vec4<f32>;
    var phi_27517_: vec4<f32>;
    var phi_27706_: f32;
    var phi_27705_: f32;
    var phi_28006_: f32;
    var phi_28005_: f32;
    var phi_28004_: vec3<f32>;
    var phi_28035_: vec3<f32>;
    var phi_28034_: vec3<f32>;
    var phi_28039_: f32;
    var phi_28038_: f32;
    var phi_28169_: vec3<f32>;
    var phi_28072_: vec3<f32>;
    var phi_28071_: i32;
    var local_66: vec3<f32>;
    var phi_28075_: i32;
    var phi_28076_: i32;
    var phi_28082_: i32;
    var phi_28083_: i32;
    var phi_28126_: vec3<f32>;
    var phi_28114_: vec2<f32>;
    var phi_28090_: vec3<f32>;
    var phi_5990_: bool;
    var phi_28110_: f32;
    var phi_28109_: vec3<f32>;
    var phi_28108_: i32;
    var local_67: vec3<f32>;
    var local_68: f32;
    var phi_28111_: vec3<f32>;
    var phi_28135_: vec3<f32>;
    var phi_28176_: vec3<f32>;
    var phi_28175_: i32;
    var phi_28706_: f32;
    var phi_29233_: vec3<f32>;
    var phi_29232_: vec3<f32>;
    var phi_28177_: vec3<f32>;
    var phi_28200_: i32;
    var phi_28201_: i32;
    var phi_28207_: i32;
    var phi_28208_: i32;
    var phi_28214_: vec3<f32>;
    var phi_28296_: vec3<f32>;
    var phi_28230_: f32;
    var phi_28229_: i32;
    var phi_28231_: f32;
    var phi_28232_: vec3<f32>;
    var phi_28233_: vec3<f32>;
    var phi_28234_: i32;
    var phi_28235_: i32;
    var phi_28241_: vec2<u32>;
    var phi_28243_: vec2<u32>;
    var phi_28246_: vec2<u32>;
    var phi_28247_: vec2<u32>;
    var phi_28248_: i32;
    var phi_28249_: i32;
    var phi_28255_: vec2<u32>;
    var phi_28257_: vec2<u32>;
    var phi_28260_: vec2<u32>;
    var phi_28261_: vec2<u32>;
    var phi_29247_: vec3<f32>;
    var phi_29246_: f32;
    var local_69: f32;
    var local_70: vec3<f32>;
    var phi_6108_: bool;
    var phi_28371_: f32;
    var phi_28370_: vec3<f32>;
    var phi_28369_: i32;
    var local_71: vec3<f32>;
    var local_72: f32;
    var phi_28372_: vec3<f32>;
    var phi_28406_: vec3<f32>;
    var phi_28405_: vec3<f32>;
    var phi_28664_: vec3<f32>;
    var phi_28663_: vec3<f32>;
    var phi_28507_: u32;
    var phi_20455_: bool;
    var phi_20462_: bool;
    var phi_20469_: bool;
    var phi_20476_: bool;
    var phi_28543_: vec2<f32>;
    var phi_28541_: f32;
    var phi_28540_: f32;
    var phi_28539_: i32;
    var local_73: f32;
    var local_74: f32;
    var phi_28531_: f32;
    var phi_28528_: i32;
    var phi_28537_: f32;
    var phi_28534_: i32;
    var local_75: f32;
    var phi_28538_: f32;
    var phi_28542_: f32;
    var phi_20548_: bool;
    var phi_28511_: i32;
    var phi_28510_: i32;
    var phi_28508_: f32;
    var phi_28527_: vec2<f32>;
    var phi_28525_: f32;
    var phi_28524_: f32;
    var phi_28523_: i32;
    var local_76: f32;
    var local_77: f32;
    var phi_28515_: f32;
    var phi_28512_: i32;
    var phi_28521_: f32;
    var phi_28518_: i32;
    var local_78: f32;
    var phi_28522_: f32;
    var phi_28526_: f32;
    var phi_28544_: f32;
    var phi_28661_: vec3<f32>;
    var phi_28742_: vec3<f32>;
    var phi_28743_: vec3<f32>;
    var phi_28738_: vec3<f32>;
    var phi_28825_: f32;
    var phi_28828_: f32;
    var phi_28838_: vec3<f32>;
    var phi_28837_: i32;
    var local_79: vec3<f32>;
    var phi_28839_: vec3<f32>;
    var phi_28843_: vec3<f32>;
    var phi_28842_: i32;
    var phi_29065_: f32;
    var phi_29277_: vec3<f32>;
    var phi_29276_: vec3<f32>;
    var phi_28844_: vec3<f32>;
    var phi_28879_: vec3<f32>;
    var phi_28880_: vec3<f32>;
    var phi_29064_: vec2<f32>;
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
            phi_26436_ = _e381.yz;
        } else {
            phi_26436_ = vec2<f32>(_e381.z, -(_e381.y));
        }
        let _e398 = phi_26436_;
        let _e399 = (_e398 + _e388);
        let _e400 = (_e358 > 1.5f);
        if _e400 {
            phi_26437_ = _e381.zx;
        } else {
            phi_26437_ = _e381.xz;
        }
        let _e404 = phi_26437_;
        let _e405 = (_e404 + _e388);
        if _e391 {
            phi_26438_ = _e381.yx;
        } else {
            phi_26438_ = vec2<f32>(_e381.x, -(_e381.y));
        }
        let _e412 = phi_26438_;
        let _e413 = (_e412 + _e388);
        if _e391 {
            phi_26439_ = _e383.yz;
        } else {
            phi_26439_ = vec2<f32>(_e383.z, -(_e383.y));
        }
        let _e420 = phi_26439_;
        if _e391 {
            phi_26440_ = _e385.yz;
        } else {
            phi_26440_ = vec2<f32>(_e385.z, -(_e385.y));
        }
        let _e427 = phi_26440_;
        let _e432 = vec4<f32>(_e420.x, _e420.y, _e427.x, _e427.y);
        if _e400 {
            phi_26441_ = _e383.zx;
        } else {
            phi_26441_ = _e383.xz;
        }
        let _e436 = phi_26441_;
        if _e400 {
            phi_26442_ = _e385.zx;
        } else {
            phi_26442_ = _e385.xz;
        }
        let _e440 = phi_26442_;
        let _e445 = vec4<f32>(_e436.x, _e436.y, _e440.x, _e440.y);
        if _e391 {
            phi_26443_ = _e383.yx;
        } else {
            phi_26443_ = vec2<f32>(_e383.x, -(_e383.y));
        }
        let _e452 = phi_26443_;
        if _e391 {
            phi_26444_ = _e385.yx;
        } else {
            phi_26444_ = vec2<f32>(_e385.x, -(_e385.y));
        }
        let _e459 = phi_26444_;
        let _e464 = vec4<f32>(_e452.x, _e452.y, _e459.x, _e459.y);
        phi_26445_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e379.x > 0f) {
            let _e469 = textureSampleGrad(global_28, global_11, _e399, _e432.xy, _e432.zw);
            phi_26445_ = (_e469 * _e379.x);
        }
        let _e472 = phi_26445_;
        phi_26446_ = _e472;
        if (_e379.y > 0f) {
            let _e477 = textureSampleGrad(global_28, global_11, _e405, _e445.xy, _e445.zw);
            phi_26446_ = (_e472 + (_e477 * _e379.y));
        }
        let _e481 = phi_26446_;
        phi_26447_ = _e481;
        if (_e379.z > 0f) {
            let _e486 = textureSampleGrad(global_28, global_11, _e413, _e464.xy, _e464.zw);
            phi_26447_ = (_e481 + (_e486 * _e379.z));
        }
        let _e490 = phi_26447_;
        phi_26618_ = _e464;
        phi_26596_ = _e413;
        phi_26569_ = _e445;
        phi_26549_ = _e405;
        phi_26524_ = _e432;
        phi_26505_ = _e399;
        phi_26486_ = _e379;
        phi_26466_ = _e367;
        phi_26448_ = _e490;
    } else {
        let _e491 = textureSample(global_28, global_11, _e351);
        phi_26618_ = vec4<f32>();
        phi_26596_ = vec2<f32>();
        phi_26569_ = vec4<f32>();
        phi_26549_ = vec2<f32>();
        phi_26524_ = vec4<f32>();
        phi_26505_ = vec2<f32>();
        phi_26486_ = vec3<f32>();
        phi_26466_ = vec3<f32>();
        phi_26448_ = _e491;
    }
    let _e493 = phi_26618_;
    let _e495 = phi_26596_;
    let _e497 = phi_26569_;
    let _e499 = phi_26549_;
    let _e501 = phi_26524_;
    let _e503 = phi_26505_;
    let _e505 = phi_26486_;
    let _e507 = phi_26466_;
    let _e509 = phi_26448_;
    let _e510 = global_29;
    let _e511 = _e510.xyz;
    let _e513 = global_14.member;
    let _e516 = _e509.xyz;
    let _e517 = ((_e511 * _e513.xyz) * _e516);
    let _e520 = global_14.member[3u];
    let _e525 = global_14.member_6[0u];
    if ((_e520 * _e509.w) < _e525) {
        discard;
    }
    let _e528 = global_29[3u];
    let _e531 = global_14.member_1[0u];
    phi_26451_ = _e517;
    if (_e531 > 0.5f) {
        let _e533 = global_9;
        let _e536 = floor((_e533.xz * vec2<f32>(0.5f, 0.5f)));
        let _e540 = abs((_e536.x + _e536.y));
        phi_26451_ = (_e517 * select(0.75f, 1f, ((_e540 - (floor((_e540 / 2f)) * 2f)) < 0.5f)));
    }
    let _e549 = phi_26451_;
    let _e552 = global_14.member_3[3u];
    phi_27620_ = vec2<f32>(0f, 0f);
    phi_27535_ = 0f;
    phi_26646_ = _e549;
    if (_e552 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e557 = global_14.member_2[3u];
                let _e559 = vec4<f32>(_e557, _e552, 0f, 0f).xyy;
                let _e561 = floor((_e559 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e563 = (_e559 - (_e561 * 65536f));
                let _e565 = floor((_e563 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e567 = (_e563 - (_e565 * 256f));
                let _e579 = (_e561.y - 128f);
                let _e586 = (floor((_e579 * 0.03125f)) * 0.33333334f);
                let _e590 = global_7;
                let _e591 = normalize(_e590);
                let _e592 = global_15;
                let _e593 = _e592.xyz;
                let _e594 = dot(_e591, _e593);
                let _e600 = ((_e594 / max(length((_e593 - (_e591 * _e594))), 0.000001f)) * 25.5f);
                local_29 = ((vec3<f32>(_e567.x, _e565.x, _e561.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_80 = (vec2<f32>(_e567.y, _e565.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e600) < -2f) {
                    phi_26449_ = 0f;
                    break;
                }
                let _e603 = global_16;
                let _e604 = (_e603 * (4f * exp2(((_e579 - (floor((_e579 / 32f)) * 32f)) * 0.33333334f))));
                let _e605 = floor(_e604);
                let _e606 = (_e604 - _e605);
                let _e610 = ((_e606 * _e606) * (vec3<f32>(3f, 3f, 3f) - (_e606 * 2f)));
                let _e612 = bitcast<vec3<u32>>(vec3<i32>(_e605));
                let _e621 = ((((_e612.x * 1597334677u) ^ (_e612.y * 3812015801u)) ^ (_e612.z * 2798796415u)) * 1597334677u);
                let _e630 = bitcast<vec3<u32>>(vec3<i32>((_e605 + vec3<f32>(1f, 0f, 0f))));
                let _e639 = ((((_e630.x * 1597334677u) ^ (_e630.y * 3812015801u)) ^ (_e630.z * 2798796415u)) * 1597334677u);
                let _e650 = bitcast<vec3<u32>>(vec3<i32>((_e605 + vec3<f32>(0f, 1f, 0f))));
                let _e659 = ((((_e650.x * 1597334677u) ^ (_e650.y * 3812015801u)) ^ (_e650.z * 2798796415u)) * 1597334677u);
                let _e668 = bitcast<vec3<u32>>(vec3<i32>((_e605 + vec3<f32>(1f, 1f, 0f))));
                let _e677 = ((((_e668.x * 1597334677u) ^ (_e668.y * 3812015801u)) ^ (_e668.z * 2798796415u)) * 1597334677u);
                let _e689 = bitcast<vec3<u32>>(vec3<i32>((_e605 + vec3<f32>(0f, 0f, 1f))));
                let _e698 = ((((_e689.x * 1597334677u) ^ (_e689.y * 3812015801u)) ^ (_e689.z * 2798796415u)) * 1597334677u);
                let _e707 = bitcast<vec3<u32>>(vec3<i32>((_e605 + vec3<f32>(1f, 0f, 1f))));
                let _e716 = ((((_e707.x * 1597334677u) ^ (_e707.y * 3812015801u)) ^ (_e707.z * 2798796415u)) * 1597334677u);
                let _e726 = bitcast<vec3<u32>>(vec3<i32>((_e605 + vec3<f32>(0f, 1f, 1f))));
                let _e735 = ((((_e726.x * 1597334677u) ^ (_e726.y * 3812015801u)) ^ (_e726.z * 2798796415u)) * 1597334677u);
                let _e744 = bitcast<vec3<u32>>(vec3<i32>((_e605 + vec3<f32>(1f, 1f, 1f))));
                let _e753 = ((((_e744.x * 1597334677u) ^ (_e744.y * 3812015801u)) ^ (_e744.z * 2798796415u)) * 1597334677u);
                let _e766 = ((_e604 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e767 = floor(_e766);
                let _e768 = (_e766 - _e767);
                let _e772 = ((_e768 * _e768) * (vec3<f32>(3f, 3f, 3f) - (_e768 * 2f)));
                let _e774 = bitcast<vec3<u32>>(vec3<i32>(_e767));
                let _e783 = ((((_e774.x * 1597334677u) ^ (_e774.y * 3812015801u)) ^ (_e774.z * 2798796415u)) * 1597334677u);
                let _e792 = bitcast<vec3<u32>>(vec3<i32>((_e767 + vec3<f32>(1f, 0f, 0f))));
                let _e801 = ((((_e792.x * 1597334677u) ^ (_e792.y * 3812015801u)) ^ (_e792.z * 2798796415u)) * 1597334677u);
                let _e812 = bitcast<vec3<u32>>(vec3<i32>((_e767 + vec3<f32>(0f, 1f, 0f))));
                let _e821 = ((((_e812.x * 1597334677u) ^ (_e812.y * 3812015801u)) ^ (_e812.z * 2798796415u)) * 1597334677u);
                let _e830 = bitcast<vec3<u32>>(vec3<i32>((_e767 + vec3<f32>(1f, 1f, 0f))));
                let _e839 = ((((_e830.x * 1597334677u) ^ (_e830.y * 3812015801u)) ^ (_e830.z * 2798796415u)) * 1597334677u);
                let _e851 = bitcast<vec3<u32>>(vec3<i32>((_e767 + vec3<f32>(0f, 0f, 1f))));
                let _e860 = ((((_e851.x * 1597334677u) ^ (_e851.y * 3812015801u)) ^ (_e851.z * 2798796415u)) * 1597334677u);
                let _e869 = bitcast<vec3<u32>>(vec3<i32>((_e767 + vec3<f32>(1f, 0f, 1f))));
                let _e878 = ((((_e869.x * 1597334677u) ^ (_e869.y * 3812015801u)) ^ (_e869.z * 2798796415u)) * 1597334677u);
                let _e888 = bitcast<vec3<u32>>(vec3<i32>((_e767 + vec3<f32>(0f, 1f, 1f))));
                let _e897 = ((((_e888.x * 1597334677u) ^ (_e888.y * 3812015801u)) ^ (_e888.z * 2798796415u)) * 1597334677u);
                let _e906 = bitcast<vec3<u32>>(vec3<i32>((_e767 + vec3<f32>(1f, 1f, 1f))));
                let _e915 = ((((_e906.x * 1597334677u) ^ (_e906.y * 3812015801u)) ^ (_e906.z * 2798796415u)) * 1597334677u);
                let _e928 = mix(0.45f, 0.05f, _e586);
                phi_26449_ = smoothstep(-(_e928), _e928, ((_e600 + -24.45f) + ((((mix(mix(mix((f32(((_e621 ^ (_e621 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e639 ^ (_e639 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e610.x), mix((f32(((_e659 ^ (_e659 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e677 ^ (_e677 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e610.x), _e610.y), mix(mix((f32(((_e698 ^ (_e698 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e716 ^ (_e716 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e610.x), mix((f32(((_e735 ^ (_e735 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e753 ^ (_e753 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e610.x), _e610.y), _e610.z) * 0.65f) + (mix(mix(mix((f32(((_e783 ^ (_e783 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e801 ^ (_e801 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e772.x), mix((f32(((_e821 ^ (_e821 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e839 ^ (_e839 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e772.x), _e772.y), mix(mix((f32(((_e860 ^ (_e860 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e878 ^ (_e878 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e772.x), mix((f32(((_e897 ^ (_e897 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e915 ^ (_e915 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e772.x), _e772.y), _e772.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e586))));
                break;
            }
        }
        let _e937 = phi_26449_;
        let _e939 = local_29;
        let _e9745 = local_80;
        phi_27620_ = _e9745;
        phi_27535_ = _e937;
        phi_26646_ = mix(_e549, ((_e511 * _e939) * mix(vec3<f32>(1f, 1f, 1f), (_e516 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e937));
    }
    let _e947 = phi_27620_;
    let _e949 = phi_27535_;
    let _e951 = phi_26646_;
    let _e952 = global_7;
    let _e953 = normalize(_e952);
    let _e956 = global_14.member_6[3u];
    let _e957 = (_e956 < -0.5f);
    phi_27407_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_26463_ = _e507;
    phi_26455_ = _e953;
    if _e957 {
        let _e958 = textureSample(global_26, global_11, _e337);
        let _e959 = global_15;
        let _e960 = _e959.xyz;
        let _e963 = (_e960 - (_e953 * dot(_e953, _e960)));
        phi_26454_ = _e953;
        if (dot(_e963, _e963) > 0.000000000001f) {
            let _e966 = normalize(_e963);
            let _e969 = global_15[3u];
            phi_26454_ = normalize((((_e966 * ((_e958.x * 2f) - 1f)) + ((cross(_e953, _e966) * select(1f, -1f, (_e969 < 0f))) * ((_e958.y * 2f) - 1f))) + (_e953 * ((_e958.z * 2f) - 1f))));
        }
        let _e989 = phi_26454_;
        phi_26481_ = _e507;
        if _e355 {
            let _e990 = global_17;
            let _e991 = global_18;
            let _e992 = global_19;
            phi_26481_ = normalize((transpose(mat3x3<f32>(_e990, _e991, _e992)) * _e989));
        }
        let _e998 = phi_26481_;
        phi_27407_ = _e958;
        phi_26463_ = _e998;
        phi_26455_ = _e989;
    }
    let _e1000 = phi_27407_;
    let _e1002 = phi_26463_;
    let _e1004 = phi_26455_;
    let _e1007 = global_14.member_6[1u];
    let _e1008 = (_e1007 > 0.5f);
    if (_e1008 && _e355) {
        let _e1012 = global_14.member_7[1u];
        let _e1015 = ((_e1012 > 0.5f) && (_e1012 < 1.5f));
        let _e1017 = sign((_e1002 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_26587_ = vec3<f32>(0f, 0f, 0f);
        if (_e505.x > 0f) {
            let _e1020 = vec3(_e1015);
            let _e1021 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1020);
            let _e1022 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1020);
            let _e1024 = vec3<f32>(_e1017.x, 0f, 0f);
            let _e1027 = textureSampleGrad(global_20, global_11, _e503, _e501.xy, _e501.zw);
            let _e1030 = global_14.member_6[2u];
            if (_e1030 > 0.5f) {
                if (_e1030 > 1.5f) {
                    phi_26536_ = _e1027.xw;
                } else {
                    phi_26536_ = _e1027.xy;
                }
                let _e1036 = phi_26536_;
                let _e1038 = ((_e1036 * 2f) - vec2<f32>(1f, 1f));
                phi_26537_ = vec3<f32>(_e1038.x, _e1038.y, sqrt(clamp((1f - dot(_e1038, _e1038)), 0f, 1f)));
            } else {
                phi_26537_ = ((_e1027.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1050 = phi_26537_;
            let _e1053 = global_14.member_4[2u];
            let _e1055 = (_e1050.xy * _e1053);
            let _e1060 = vec3<f32>(_e1055.x, _e1050.y, _e1050.z);
            let _e1070 = (vec3<f32>(dot(_e1002, _e1021), dot(_e1002, _e1022), dot(_e1002, _e1024)) + vec3<f32>(0f, 0f, 1f));
            let _e1071 = (vec3<f32>(_e1060.x, _e1055.y, _e1060.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1077 = (((_e1070 * dot(_e1070, _e1071)) / vec3(_e1070.z)) - _e1071);
            phi_26587_ = ((((_e1021 * _e1077.x) + (_e1022 * _e1077.y)) + (_e1024 * _e1077.z)) * _e505.x);
        }
        let _e1088 = phi_26587_;
        phi_26636_ = _e1088;
        if (_e505.y > 0f) {
            let _e1092 = vec3((_e1012 > 1.5f));
            let _e1093 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1092);
            let _e1094 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1092);
            let _e1096 = vec3<f32>(0f, _e1017.y, 0f);
            let _e1099 = textureSampleGrad(global_20, global_11, _e499, _e497.xy, _e497.zw);
            let _e1102 = global_14.member_6[2u];
            if (_e1102 > 0.5f) {
                if (_e1102 > 1.5f) {
                    phi_26580_ = _e1099.xw;
                } else {
                    phi_26580_ = _e1099.xy;
                }
                let _e1108 = phi_26580_;
                let _e1110 = ((_e1108 * 2f) - vec2<f32>(1f, 1f));
                phi_26581_ = vec3<f32>(_e1110.x, _e1110.y, sqrt(clamp((1f - dot(_e1110, _e1110)), 0f, 1f)));
            } else {
                phi_26581_ = ((_e1099.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1122 = phi_26581_;
            let _e1125 = global_14.member_4[2u];
            let _e1127 = (_e1122.xy * _e1125);
            let _e1132 = vec3<f32>(_e1127.x, _e1122.y, _e1122.z);
            let _e1142 = (vec3<f32>(dot(_e1002, _e1093), dot(_e1002, _e1094), dot(_e1002, _e1096)) + vec3<f32>(0f, 0f, 1f));
            let _e1143 = (vec3<f32>(_e1132.x, _e1127.y, _e1132.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1149 = (((_e1142 * dot(_e1142, _e1143)) / vec3(_e1142.z)) - _e1143);
            phi_26636_ = (_e1088 + ((((_e1093 * _e1149.x) + (_e1094 * _e1149.y)) + (_e1096 * _e1149.z)) * _e505.y));
        }
        let _e1161 = phi_26636_;
        phi_26637_ = _e1161;
        if (_e505.z > 0f) {
            let _e1164 = vec3(_e1015);
            let _e1165 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1164);
            let _e1166 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1164);
            let _e1168 = vec3<f32>(0f, 0f, _e1017.z);
            let _e1171 = textureSampleGrad(global_20, global_11, _e495, _e493.xy, _e493.zw);
            let _e1174 = global_14.member_6[2u];
            if (_e1174 > 0.5f) {
                if (_e1174 > 1.5f) {
                    phi_26629_ = _e1171.xw;
                } else {
                    phi_26629_ = _e1171.xy;
                }
                let _e1180 = phi_26629_;
                let _e1182 = ((_e1180 * 2f) - vec2<f32>(1f, 1f));
                phi_26630_ = vec3<f32>(_e1182.x, _e1182.y, sqrt(clamp((1f - dot(_e1182, _e1182)), 0f, 1f)));
            } else {
                phi_26630_ = ((_e1171.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1194 = phi_26630_;
            let _e1197 = global_14.member_4[2u];
            let _e1199 = (_e1194.xy * _e1197);
            let _e1204 = vec3<f32>(_e1199.x, _e1194.y, _e1194.z);
            let _e1214 = (vec3<f32>(dot(_e1002, _e1165), dot(_e1002, _e1166), dot(_e1002, _e1168)) + vec3<f32>(0f, 0f, 1f));
            let _e1215 = (vec3<f32>(_e1204.x, _e1199.y, _e1204.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1221 = (((_e1214 * dot(_e1214, _e1215)) / vec3(_e1214.z)) - _e1215);
            phi_26637_ = (_e1161 + ((((_e1165 * _e1221.x) + (_e1166 * _e1221.y)) + (_e1168 * _e1221.z)) * _e505.z));
        }
        let _e1233 = phi_26637_;
        let _e1234 = global_17;
        let _e1235 = global_18;
        let _e1236 = global_19;
        let _e1239 = cross(_e1234, _e1235);
        phi_26638_ = normalize(((mat3x3<f32>(cross(_e1235, _e1236), cross(_e1236, _e1234), _e1239) * _e1233) * select(1f, -1f, (dot(_e1239, _e1236) < 0f))));
    } else {
        phi_26639_ = _e1004;
        if _e1008 {
            let _e1247 = global_15;
            let _e1248 = _e1247.xyz;
            let _e1251 = (_e1248 - (_e1004 * dot(_e1004, _e1248)));
            phi_26640_ = _e1004;
            if (dot(_e1251, _e1251) > 0.000000000001f) {
                let _e1254 = normalize(_e1251);
                let _e1257 = global_15[3u];
                let _e1261 = textureSample(global_20, global_11, _e351);
                let _e1264 = global_14.member_6[2u];
                if (_e1264 > 0.5f) {
                    if (_e1264 > 1.5f) {
                        phi_26457_ = _e1261.xw;
                    } else {
                        phi_26457_ = _e1261.xy;
                    }
                    let _e1270 = phi_26457_;
                    let _e1272 = ((_e1270 * 2f) - vec2<f32>(1f, 1f));
                    phi_26458_ = vec3<f32>(_e1272.x, _e1272.y, sqrt(clamp((1f - dot(_e1272, _e1272)), 0f, 1f)));
                } else {
                    phi_26458_ = ((_e1261.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1284 = phi_26458_;
                let _e1287 = global_14.member_4[2u];
                let _e1289 = (_e1284.xy * _e1287);
                phi_26640_ = normalize((((_e1254 * _e1289.x) + ((cross(_e1004, _e1254) * select(1f, -1f, (_e1257 < 0f))) * _e1289.y)) + (_e1004 * _e1284.z)));
            }
            let _e1300 = phi_26640_;
            phi_26639_ = _e1300;
        }
        let _e1302 = phi_26639_;
        phi_26638_ = _e1302;
    }
    let _e1304 = phi_26638_;
    switch bitcast<i32>(0u) {
        default: {
            let _e1308 = global.member_36[0u];
            let _e1311 = global.member_36[1u];
            let _e1314 = global.member_36[2u];
            if (((_e1308 + _e1311) + _e1314) <= 0f) {
                phi_27917_ = 0f;
                phi_27820_ = 0f;
                phi_27719_ = 0f;
                phi_26691_ = _e951;
                phi_26688_ = _e1304;
                break;
            }
            let _e1318 = global_8;
            let _e1320 = (_e953 * select(-1f, 1f, _e1318));
            let _e1321 = global_9;
            switch bitcast<i32>(0u) {
                default: {
                    let _e1325 = global.member_37[0u];
                    if (_e1325 < 0.5f) {
                        phi_26660_ = 1f;
                        break;
                    }
                    let _e1328 = global.member_35;
                    let _e1330 = (_e1321 + (_e1320 * 0.04f));
                    let _e1335 = (_e1328 * vec4<f32>(_e1330.x, _e1330.y, _e1330.z, 1f));
                    let _e1337 = (_e1335.x <= 0f);
                    phi_8296_ = _e1337;
                    if !(_e1337) {
                        phi_8296_ = (_e1335.y <= 0f);
                    }
                    let _e1342 = phi_8296_;
                    phi_8303_ = _e1342;
                    if !(_e1342) {
                        phi_8303_ = (_e1335.x >= 1f);
                    }
                    let _e1346 = phi_8303_;
                    phi_8310_ = _e1346;
                    if !(_e1346) {
                        phi_8310_ = (_e1335.y >= 1f);
                    }
                    let _e1351 = phi_8310_;
                    if _e1351 {
                        phi_26660_ = 1f;
                        break;
                    }
                    let _e1354 = ((_e1335.xy * _e1325) - vec2<f32>(0.5f, 0.5f));
                    let _e1355 = floor(_e1354);
                    let _e1356 = (_e1354 - _e1355);
                    let _e1357 = i32(_e1325);
                    phi_26659_ = 0i;
                    loop {
                        let _e1359 = phi_26659_;
                        if (_e1359 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1369 = clamp((vec2<i32>(_e1355) + vec2<i32>((_e1359 & 1i), (_e1359 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1357 - 1i)));
                            let _e1376 = global_6.member[((_e1369.y * _e1357) + _e1369.x)];
                            let _e1380 = global.member_37[3u];
                            local_28[_e1359] = select(0f, 1f, (_e1335.z <= (_e1376 + _e1380)));
                            phi_26659_ = (_e1359 + 1i);
                        }
                    }
                    let _e1387 = local_28[0i];
                    let _e1389 = local_28[1i];
                    let _e1393 = local_28[2i];
                    let _e1395 = local_28[3i];
                    phi_26660_ = mix(mix(_e1387, _e1389, _e1356.x), mix(_e1393, _e1395, _e1356.x), _e1356.y);
                    break;
                }
            }
            let _e1400 = phi_26660_;
            if (_e1400 <= 0f) {
                phi_27917_ = 0f;
                phi_27820_ = 0f;
                phi_27719_ = 0f;
                phi_26691_ = _e951;
                phi_26688_ = _e1304;
                break;
            }
            let _e1403 = _e1321.xz;
            let _e1404 = (_e1403 * 1.3f);
            let _e1405 = floor(_e1404);
            let _e1406 = (_e1404 - _e1405);
            let _e1410 = ((_e1406 * _e1406) * (vec2<f32>(3f, 3f) - (_e1406 * 2f)));
            let _e1414 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1405)) + vec2<i32>(32768i, 32768i)));
            let _e1420 = (((_e1414.x * 1597334677u) ^ (_e1414.y * 3812015801u)) * 1597334677u);
            let _e1431 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1405 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1437 = (((_e1431.x * 1597334677u) ^ (_e1431.y * 3812015801u)) * 1597334677u);
            let _e1450 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1405 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1456 = (((_e1450.x * 1597334677u) ^ (_e1450.y * 3812015801u)) * 1597334677u);
            let _e1467 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1405 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1473 = (((_e1467.x * 1597334677u) ^ (_e1467.y * 3812015801u)) * 1597334677u);
            let _e1484 = (_e1403 * 6.1f);
            let _e1485 = floor(_e1484);
            let _e1486 = (_e1484 - _e1485);
            let _e1490 = ((_e1486 * _e1486) * (vec2<f32>(3f, 3f) - (_e1486 * 2f)));
            let _e1494 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1485)) + vec2<i32>(32768i, 32768i)));
            let _e1500 = (((_e1494.x * 1597334677u) ^ (_e1494.y * 3812015801u)) * 1597334677u);
            let _e1511 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1485 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1517 = (((_e1511.x * 1597334677u) ^ (_e1511.y * 3812015801u)) * 1597334677u);
            let _e1530 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1485 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1536 = (((_e1530.x * 1597334677u) ^ (_e1530.y * 3812015801u)) * 1597334677u);
            let _e1547 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1485 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1553 = (((_e1547.x * 1597334677u) ^ (_e1547.y * 3812015801u)) * 1597334677u);
            let _e1567 = (((mix(mix((f32(((_e1420 ^ (_e1420 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1437 ^ (_e1437 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1410.x), mix((f32(((_e1456 ^ (_e1456 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1473 ^ (_e1473 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1410.x), _e1410.y) * 0.65f) + (mix(mix((f32(((_e1500 ^ (_e1500 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1517 ^ (_e1517 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1490.x), mix((f32(((_e1536 ^ (_e1536 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1553 ^ (_e1553 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1490.x), _e1490.y) * 0.35f)) - 0.5f);
            let _e1574 = ((_e1314 * _e1400) * smoothstep(0f, 0.18f, ((mix(_e1320.y, _e1304.y, 0.35f) + (_e1567 * 0.4f)) - mix(1.05f, 0.05f, _e1314))));
            let _e1579 = (1f - _e1574);
            let _e1581 = (_e1403 * 0.35f);
            let _e1582 = floor(_e1581);
            let _e1583 = (_e1581 - _e1582);
            let _e1587 = ((_e1583 * _e1583) * (vec2<f32>(3f, 3f) - (_e1583 * 2f)));
            let _e1591 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1582)) + vec2<i32>(32768i, 32768i)));
            let _e1597 = (((_e1591.x * 1597334677u) ^ (_e1591.y * 3812015801u)) * 1597334677u);
            let _e1608 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1582 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1614 = (((_e1608.x * 1597334677u) ^ (_e1608.y * 3812015801u)) * 1597334677u);
            let _e1627 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1582 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1633 = (((_e1627.x * 1597334677u) ^ (_e1627.y * 3812015801u)) * 1597334677u);
            let _e1644 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1582 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1650 = (((_e1644.x * 1597334677u) ^ (_e1644.y * 3812015801u)) * 1597334677u);
            let _e1661 = (_e1403 * 1.4f);
            let _e1662 = floor(_e1661);
            let _e1663 = (_e1661 - _e1662);
            let _e1667 = ((_e1663 * _e1663) * (vec2<f32>(3f, 3f) - (_e1663 * 2f)));
            let _e1671 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1662)) + vec2<i32>(32768i, 32768i)));
            let _e1677 = (((_e1671.x * 1597334677u) ^ (_e1671.y * 3812015801u)) * 1597334677u);
            let _e1688 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1662 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1694 = (((_e1688.x * 1597334677u) ^ (_e1688.y * 3812015801u)) * 1597334677u);
            let _e1707 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1662 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1713 = (((_e1707.x * 1597334677u) ^ (_e1707.y * 3812015801u)) * 1597334677u);
            let _e1724 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1662 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1730 = (((_e1724.x * 1597334677u) ^ (_e1724.y * 3812015801u)) * 1597334677u);
            let _e1749 = (((clamp((((_e1311 * 0.85f) - ((mix(mix((f32(((_e1597 ^ (_e1597 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1614 ^ (_e1614 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1587.x), mix((f32(((_e1633 ^ (_e1633 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1650 ^ (_e1650 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1587.x), _e1587.y) * 0.7f) + (mix(mix((f32(((_e1677 ^ (_e1677 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1694 ^ (_e1694 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1667.x), mix((f32(((_e1713 ^ (_e1713 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1730 ^ (_e1730 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1667.x), _e1667.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e1320.y)) * _e1400) * _e1579);
            phi_26676_ = _e1304;
            if (_e1749 > 0f) {
                let _e1754 = global.member_37[1u];
                if (_e1754 > 0f) {
                    let _e1758 = global.member_36[3u];
                    phi_26667_ = vec2<f32>(0f, 0f);
                    phi_26666_ = 0i;
                    loop {
                        let _e1760 = phi_26667_;
                        let _e1762 = phi_26666_;
                        local_30 = _e1760;
                        if (_e1762 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1764 = f32(_e1762);
                            let _e1767 = ((_e1403 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e1764));
                            let _e1768 = floor(_e1767);
                            let _e1776 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1768 + vec2<f32>(3.1f, 3.1f)) + vec2((_e1764 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1782 = (((_e1776.x * 1597334677u) ^ (_e1776.y * 3812015801u)) * 1597334677u);
                            let _e1796 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1768 + vec2<f32>(5.7f, 5.7f)) + vec2((_e1764 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1802 = (((_e1796.x * 1597334677u) ^ (_e1796.y * 3812015801u)) * 1597334677u);
                            let _e1813 = (fract(_e1767) - ((vec2<f32>((f32(((_e1782 ^ (_e1782 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1802 ^ (_e1802 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e1814 = length(_e1813);
                            let _e1817 = clamp((1f - (_e1814 * 2.6f)), 0f, 1f);
                            let _e1824 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1768 + vec2((_e1764 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1830 = (((_e1824.x * 1597334677u) ^ (_e1824.y * 3812015801u)) * 1597334677u);
                            let _e1841 = fract(((f32(((_e1830 ^ (_e1830 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e1758 * (1f + (0.13f * _e1764)))));
                            phi_26667_ = (_e1760 + (((_e1813 / vec2(max(_e1814, 0.0001f))) * ((clamp(((0.2f + (_e1754 * 0.8f)) - _e1841), 0f, 1f) * _e1817) * sin((clamp((((_e1841 - 1f) + _e1817) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_26666_ = (_e1762 + 1i);
                        }
                    }
                    let _e1862 = local_30;
                    phi_26668_ = (_e1862 * _e1754);
                } else {
                    phi_26668_ = vec2<f32>(0f, 0f);
                }
                let _e1865 = phi_26668_;
                phi_26676_ = normalize(mix(_e1304, normalize((_e1320 + vec3<f32>(_e1865.x, 0f, _e1865.y))), vec3(_e1749)));
            }
            let _e1875 = phi_26676_;
            phi_26692_ = _e951;
            phi_26689_ = _e1875;
            if (_e1574 > 0f) {
                let _e1877 = (_e1484 + vec2<f32>(7f, 7f));
                let _e1878 = floor(_e1877);
                let _e1879 = (_e1877 - _e1878);
                let _e1883 = ((_e1879 * _e1879) * (vec2<f32>(3f, 3f) - (_e1879 * 2f)));
                let _e1887 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1878)) + vec2<i32>(32768i, 32768i)));
                let _e1893 = (((_e1887.x * 1597334677u) ^ (_e1887.y * 3812015801u)) * 1597334677u);
                let _e1904 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1878 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1910 = (((_e1904.x * 1597334677u) ^ (_e1904.y * 3812015801u)) * 1597334677u);
                let _e1923 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1878 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1929 = (((_e1923.x * 1597334677u) ^ (_e1923.y * 3812015801u)) * 1597334677u);
                let _e1940 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1878 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1946 = (((_e1940.x * 1597334677u) ^ (_e1940.y * 3812015801u)) * 1597334677u);
                let _e1967 = global.member_37[2u];
                if (_e1967 > 0f) {
                    phi_26677_ = (vec3(_e1967) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_26677_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e1972 = phi_26677_;
                phi_26692_ = mix(_e951, _e1972, vec3(_e1574));
                phi_26689_ = normalize(mix(_e1875, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e1567, 0f, (mix(mix((f32(((_e1893 ^ (_e1893 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1910 ^ (_e1910 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1883.x), mix((f32(((_e1929 ^ (_e1929 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1946 ^ (_e1946 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1883.x), _e1883.y) - 0.5f)) * 0.25f))), vec3((_e1574 * 0.85f))));
            }
            let _e1976 = phi_26692_;
            let _e1978 = phi_26689_;
            phi_27917_ = _e1749;
            phi_27820_ = _e1574;
            phi_27719_ = max((((_e1308 * _e1400) * mix(0.55f, 1f, clamp(_e1320.y, 0f, 1f))) * _e1579), _e1749);
            phi_26691_ = _e1976;
            phi_26688_ = _e1978;
            break;
        }
    }
    let _e1980 = phi_27917_;
    let _e1982 = phi_27820_;
    let _e1984 = phi_27719_;
    let _e1986 = phi_26691_;
    let _e1988 = phi_26688_;
    let _e1991 = global_14.member_5[3u];
    let _e1992 = (_e1991 > 0.5f);
    if _e1992 {
        let _e1995 = global_14.member_1[2u];
        phi_26693_ = clamp(_e1995, 0f, 1f);
    } else {
        phi_26693_ = 0f;
    }
    let _e1998 = phi_26693_;
    phi_5415_ = _e1992;
    if _e1992 {
        let _e1999 = global_8;
        phi_5415_ = !(_e1999);
    }
    let _e2002 = phi_5415_;
    phi_26805_ = _e1988;
    if (_e2002 && (_e1998 <= 0f)) {
        phi_26805_ = -(_e1988);
    }
    let _e2007 = phi_26805_;
    let _e2009 = global.member_4;
    let _e2011 = normalize(_e2009.xyz);
    let _e2013 = global.member_6;
    let _e2014 = _e2013.xyz;
    let _e2015 = global_9;
    let _e2016 = (_e2014 - _e2015);
    let _e2017 = normalize(_e2016);
    let _e2019 = normalize((_e2011 + _e2017));
    let _e2020 = global_8;
    let _e2022 = (_e953 * select(-1f, 1f, _e2020));
    let _e2024 = global_30[0u];
    let _e2025 = (_e2024 > 0.5f);
    let _e2028 = global.member_5[3u];
    phi_28051_ = 1f;
    phi_27696_ = _e1986;
    if ((_e2028 > 0.5f) && _e2025) {
        switch bitcast<i32>(0u) {
            default: {
                let _e2034 = global.member_21[0u];
                let _e2035 = i32(_e2034);
                let _e2037 = global.member_20;
                let _e2042 = global.member_20[3u];
                let _e2043 = (dot(_e2037.xyz, _e2015) + _e2042);
                phi_26696_ = 0i;
                local_50 = _e2043;
                local_51 = _e2043;
                local_52 = _e2043;
                loop {
                    let _e2045 = phi_26696_;
                    local_31 = _e2045;
                    local_32 = _e2045;
                    local_33 = _e2045;
                    local_34 = _e2045;
                    local_35 = _e2045;
                    local_36 = _e2045;
                    local_37 = _e2045;
                    local_42 = _e2045;
                    local_43 = _e2045;
                    local_44 = _e2045;
                    let _e2047 = (_e2045 < (_e2035 - 1i));
                    phi_9349_ = _e2047;
                    if _e2047 {
                        let _e2050 = global.member_16[_e2045];
                        phi_9349_ = (_e2043 > _e2050);
                    }
                    let _e2053 = phi_9349_;
                    if _e2053 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_26696_ = (_e2045 + 1i);
                    }
                }
                let _e2057 = local_31;
                let _e2059 = global.member_16[_e2057];
                if (_e2043 > _e2059) {
                    phi_26774_ = vec3<f32>(1f, 1f, 1f);
                    phi_26773_ = 1f;
                    break;
                }
                let _e2061 = dot(_e2022, _e2011);
                let _e2065 = sqrt(max((1f - (_e2061 * _e2061)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2069 = global.member_25[2u];
                        let _e2070 = (_e2069 <= 0f);
                        local_38 = _e2069;
                        local_45 = _e2070;
                        local_46 = _e2069;
                        if _e2070 {
                            let _e2073 = global.member_22[2u];
                            phi_26698_ = _e2073;
                            break;
                        }
                        let _e2076 = global.member_14[0i];
                        let _e2079 = local_32;
                        let _e2081 = global.member_14[_e2079];
                        let _e2101 = global.member_25[3u];
                        phi_26698_ = max((_e2101 * (length(vec3<f32>(_e2081[0].x, _e2081[1].x, _e2081[2].x)) / length(vec3<f32>(_e2076[0].x, _e2076[1].x, _e2076[2].x)))), min(_e2101, 1f));
                        break;
                    }
                }
                let _e2106 = phi_26698_;
                let _e2109 = local_33;
                let _e2111 = global.member_18[_e2109];
                let _e2116 = (_e2015 + (_e2022 * (_e2111 * (1f + (_e2106 * _e2065)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2120 = local_34;
                        let _e2122 = global.member_14[_e2120];
                        let _e2127 = (_e2122 * vec4<f32>(_e2116.x, _e2116.y, _e2116.z, 1f));
                        let _e2129 = (_e2127.x < 0f);
                        phi_9539_ = _e2129;
                        if !(_e2129) {
                            phi_9539_ = (_e2127.x > 1f);
                        }
                        let _e2133 = phi_9539_;
                        phi_9546_ = _e2133;
                        if !(_e2133) {
                            phi_9546_ = (_e2127.y < 0f);
                        }
                        let _e2138 = phi_9546_;
                        phi_9553_ = _e2138;
                        if !(_e2138) {
                            phi_9553_ = (_e2127.y > 1f);
                        }
                        let _e2143 = phi_9553_;
                        if _e2143 {
                            phi_26716_ = 1f;
                            break;
                        }
                        let _e2145 = local_35;
                        let _e2149 = local_36;
                        let _e2155 = global.member_23;
                        let _e2156 = _e2155.xy;
                        let _e2157 = (vec2<f32>(f32((_e2145 & 1i)), f32((_e2149 >> bitcast<u32>(1i)))) * _e2156);
                        let _e2162 = local_37;
                        let _e2164 = global.member_19[_e2162];
                        let _e2165 = (min(_e2127.z, 1f) - _e2164);
                        let _e2168 = (_e2157 + (_e2127.xy * _e2156));
                        let _e2170 = global.member_22;
                        let _e2171 = _e2170.xy;
                        let _e2172 = (_e2171 * 0.5f);
                        let _e2173 = (_e2157 + _e2172);
                        let _e2175 = ((_e2157 + _e2156) - _e2172);
                        let _e2180 = vec4<f32>(_e2173.x, _e2173.y, _e2175.x, _e2175.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2183 = local_38;
                                let _e2184 = i32(_e2183);
                                if (_e2184 > 0i) {
                                    let _e2187 = global_3;
                                    let _e2191 = global.member_10[3u];
                                    let _e2199 = (fract((52.982918f * fract(dot((_e2187.xy + vec2((5.588238f * _e2191))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_26715_ = vec2<f32>(cos(_e2199), sin(_e2199));
                                    phi_26713_ = 0f;
                                    phi_26712_ = 0f;
                                    phi_26711_ = 0i;
                                    loop {
                                        let _e2206 = phi_26715_;
                                        let _e2208 = phi_26713_;
                                        let _e2210 = phi_26712_;
                                        let _e2212 = phi_26711_;
                                        local_39 = _e2210;
                                        local_40 = _e2208;
                                        if (_e2212 < _e2184) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e2216 = ((f32(_e2212) + 0.5f) * (1f / f32(_e2184)));
                                            let _e2220 = (1f - (0.5f * _e2216));
                                            let _e2225 = clamp((_e2168 + ((_e2206 * sqrt(_e2216)) * (_e2171 * _e2106))), _e2180.xy, _e2180.zw);
                                            let _e2230 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2225.x, _e2225.y, _e2165).xy, _e2165);
                                            phi_26715_ = vec2<f32>(((_e2206.x * -0.7373688f) - (_e2206.y * 0.6754903f)), ((_e2206.x * 0.6754903f) + (_e2206.y * -0.7373688f)));
                                            phi_26713_ = (_e2208 + _e2220);
                                            phi_26712_ = (_e2210 + (_e2220 * _e2230));
                                            phi_26711_ = (_e2212 + 1i);
                                        }
                                    }
                                    let _e2245 = local_39;
                                    let _e2247 = local_40;
                                    phi_26714_ = (_e2245 / _e2247);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2252 = global.member_22[2u];
                                        let _e2253 = i32(_e2252);
                                        if (_e2253 <= 0i) {
                                            let _e2257 = clamp(_e2168, _e2180.xy, _e2180.zw);
                                            let _e2262 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2257.x, _e2257.y, _e2165).xy, _e2165);
                                            phi_26710_ = _e2262;
                                            break;
                                        }
                                        let _e2264 = ((_e2168 / _e2171) + vec2<f32>(0.5f, 0.5f));
                                        let _e2265 = floor(_e2264);
                                        let _e2266 = (_e2264 - _e2265);
                                        let _e2268 = (_e2253 == 1i);
                                        if _e2268 {
                                            let _e2269 = (_e2266 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e2269);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e2269);
                                            let _e2275 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e2266) / _e2275) - vec2<f32>(1f, 1f));
                                            let _e2279 = local_24[1i];
                                            local_25[1i] = ((_e2266 / _e2279) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2283 = (_e2266 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e2283);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e2283);
                                            let _e2291 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e2266 * 2f)) / _e2291) - vec2<f32>(2f, 2f));
                                            let _e2296 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e2266) / _e2296);
                                            let _e2299 = local_24[2i];
                                            local_25[2i] = ((_e2266 / _e2299) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2304 = select(3i, 2i, _e2268);
                                        phi_26703_ = 0f;
                                        phi_26700_ = 0i;
                                        loop {
                                            let _e2306 = phi_26703_;
                                            let _e2308 = phi_26700_;
                                            local_41 = _e2306;
                                            if (_e2308 < _e2304) {
                                                phi_26709_ = _e2306;
                                                phi_26706_ = 0i;
                                                loop {
                                                    let _e2311 = phi_26709_;
                                                    let _e2313 = phi_26706_;
                                                    local_81 = _e2311;
                                                    if (_e2313 < _e2304) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2317 = local_25[_e2313][0u];
                                                        let _e2320 = local_25[_e2308][1u];
                                                        let _e2326 = clamp((_e2171 * ((_e2265 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2317, _e2320))), _e2180.xy, _e2180.zw);
                                                        let _e2329 = local_24[_e2313][0u];
                                                        let _e2332 = local_24[_e2308][1u];
                                                        let _e2338 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2326.x, _e2326.y, _e2165).xy, _e2165);
                                                        phi_26709_ = (_e2311 + ((_e2329 * _e2332) * _e2338));
                                                        phi_26706_ = (_e2313 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9810 = local_81;
                                                phi_26703_ = _e9810;
                                                phi_26700_ = (_e2308 + 1i);
                                            }
                                        }
                                        let _e2344 = local_41;
                                        phi_26710_ = (_e2344 * select(0.0069444445f, 0.0625f, _e2268));
                                        break;
                                    }
                                }
                                let _e2347 = phi_26710_;
                                phi_26714_ = _e2347;
                                break;
                            }
                        }
                        let _e2349 = phi_26714_;
                        phi_26716_ = _e2349;
                        break;
                    }
                }
                let _e2351 = phi_26716_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e2353 = local_42;
                let _e2355 = local_26[_e2353];
                let _e2358 = local_43;
                let _e2360 = global.member_17[_e2358];
                phi_26771_ = _e2351;
                phi_26768_ = _e2355;
                if (_e2043 > _e2360) {
                    let _e2364 = ((_e2043 - _e2360) / (_e2059 - _e2360));
                    let _e2366 = local_44;
                    let _e2367 = (_e2366 + 1i);
                    if (_e2367 < _e2035) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2371 = local_45;
                                if _e2371 {
                                    let _e2374 = global.member_22[2u];
                                    phi_26727_ = _e2374;
                                    break;
                                }
                                let _e2377 = global.member_14[0i];
                                let _e2380 = global.member_14[_e2367];
                                let _e2400 = global.member_25[3u];
                                phi_26727_ = max((_e2400 * (length(vec3<f32>(_e2380[0].x, _e2380[1].x, _e2380[2].x)) / length(vec3<f32>(_e2377[0].x, _e2377[1].x, _e2377[2].x)))), min(_e2400, 1f));
                                break;
                            }
                        }
                        let _e2405 = phi_26727_;
                        let _e2408 = global.member_18[_e2367];
                        let _e2413 = (_e2015 + (_e2022 * (_e2408 * (1f + (_e2405 * _e2065)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2417 = global.member_14[_e2367];
                                let _e2422 = (_e2417 * vec4<f32>(_e2413.x, _e2413.y, _e2413.z, 1f));
                                let _e2424 = (_e2422.x < 0f);
                                phi_10025_ = _e2424;
                                if !(_e2424) {
                                    phi_10025_ = (_e2422.x > 1f);
                                }
                                let _e2428 = phi_10025_;
                                phi_10032_ = _e2428;
                                if !(_e2428) {
                                    phi_10032_ = (_e2422.y < 0f);
                                }
                                let _e2433 = phi_10032_;
                                phi_10039_ = _e2433;
                                if !(_e2433) {
                                    phi_10039_ = (_e2422.y > 1f);
                                }
                                let _e2438 = phi_10039_;
                                if _e2438 {
                                    phi_26746_ = 1f;
                                    break;
                                }
                                let _e2446 = global.member_23;
                                let _e2447 = _e2446.xy;
                                let _e2448 = (vec2<f32>(f32((_e2367 & 1i)), f32((_e2367 >> bitcast<u32>(1i)))) * _e2447);
                                let _e2453 = global.member_19[_e2367];
                                let _e2454 = (min(_e2422.z, 1f) - _e2453);
                                let _e2457 = (_e2448 + (_e2422.xy * _e2447));
                                let _e2459 = global.member_22;
                                let _e2460 = _e2459.xy;
                                let _e2461 = (_e2460 * 0.5f);
                                let _e2462 = (_e2448 + _e2461);
                                let _e2464 = ((_e2448 + _e2447) - _e2461);
                                let _e2469 = vec4<f32>(_e2462.x, _e2462.y, _e2464.x, _e2464.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2472 = local_46;
                                        let _e2473 = i32(_e2472);
                                        if (_e2473 > 0i) {
                                            let _e2476 = global_3;
                                            let _e2480 = global.member_10[3u];
                                            let _e2488 = (fract((52.982918f * fract(dot((_e2476.xy + vec2((5.588238f * _e2480))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26745_ = vec2<f32>(cos(_e2488), sin(_e2488));
                                            phi_26743_ = 0f;
                                            phi_26742_ = 0f;
                                            phi_26741_ = 0i;
                                            loop {
                                                let _e2495 = phi_26745_;
                                                let _e2497 = phi_26743_;
                                                let _e2499 = phi_26742_;
                                                let _e2501 = phi_26741_;
                                                local_47 = _e2499;
                                                local_48 = _e2497;
                                                if (_e2501 < _e2473) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2505 = ((f32(_e2501) + 0.5f) * (1f / f32(_e2473)));
                                                    let _e2509 = (1f - (0.5f * _e2505));
                                                    let _e2514 = clamp((_e2457 + ((_e2495 * sqrt(_e2505)) * (_e2460 * _e2405))), _e2469.xy, _e2469.zw);
                                                    let _e2519 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2514.x, _e2514.y, _e2454).xy, _e2454);
                                                    phi_26745_ = vec2<f32>(((_e2495.x * -0.7373688f) - (_e2495.y * 0.6754903f)), ((_e2495.x * 0.6754903f) + (_e2495.y * -0.7373688f)));
                                                    phi_26743_ = (_e2497 + _e2509);
                                                    phi_26742_ = (_e2499 + (_e2509 * _e2519));
                                                    phi_26741_ = (_e2501 + 1i);
                                                }
                                            }
                                            let _e2534 = local_47;
                                            let _e2536 = local_48;
                                            phi_26744_ = (_e2534 / _e2536);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2541 = global.member_22[2u];
                                                let _e2542 = i32(_e2541);
                                                if (_e2542 <= 0i) {
                                                    let _e2546 = clamp(_e2457, _e2469.xy, _e2469.zw);
                                                    let _e2551 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2546.x, _e2546.y, _e2454).xy, _e2454);
                                                    phi_26740_ = _e2551;
                                                    break;
                                                }
                                                let _e2553 = ((_e2457 / _e2460) + vec2<f32>(0.5f, 0.5f));
                                                let _e2554 = floor(_e2553);
                                                let _e2555 = (_e2553 - _e2554);
                                                let _e2557 = (_e2542 == 1i);
                                                if _e2557 {
                                                    let _e2558 = (_e2555 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e2558);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e2558);
                                                    let _e2564 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e2555) / _e2564) - vec2<f32>(1f, 1f));
                                                    let _e2568 = local_22[1i];
                                                    local_23[1i] = ((_e2555 / _e2568) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2572 = (_e2555 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e2572);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e2572);
                                                    let _e2580 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e2555 * 2f)) / _e2580) - vec2<f32>(2f, 2f));
                                                    let _e2585 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e2555) / _e2585);
                                                    let _e2588 = local_22[2i];
                                                    local_23[2i] = ((_e2555 / _e2588) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2593 = select(3i, 2i, _e2557);
                                                phi_26733_ = 0f;
                                                phi_26730_ = 0i;
                                                loop {
                                                    let _e2595 = phi_26733_;
                                                    let _e2597 = phi_26730_;
                                                    local_49 = _e2595;
                                                    if (_e2597 < _e2593) {
                                                        phi_26739_ = _e2595;
                                                        phi_26736_ = 0i;
                                                        loop {
                                                            let _e2600 = phi_26739_;
                                                            let _e2602 = phi_26736_;
                                                            local_82 = _e2600;
                                                            if (_e2602 < _e2593) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2606 = local_23[_e2602][0u];
                                                                let _e2609 = local_23[_e2597][1u];
                                                                let _e2615 = clamp((_e2460 * ((_e2554 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2606, _e2609))), _e2469.xy, _e2469.zw);
                                                                let _e2618 = local_22[_e2602][0u];
                                                                let _e2621 = local_22[_e2597][1u];
                                                                let _e2627 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2615.x, _e2615.y, _e2454).xy, _e2454);
                                                                phi_26739_ = (_e2600 + ((_e2618 * _e2621) * _e2627));
                                                                phi_26736_ = (_e2602 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9835 = local_82;
                                                        phi_26733_ = _e9835;
                                                        phi_26730_ = (_e2597 + 1i);
                                                    }
                                                }
                                                let _e2633 = local_49;
                                                phi_26740_ = (_e2633 * select(0.0069444445f, 0.0625f, _e2557));
                                                break;
                                            }
                                        }
                                        let _e2636 = phi_26740_;
                                        phi_26744_ = _e2636;
                                        break;
                                    }
                                }
                                let _e2638 = phi_26744_;
                                phi_26746_ = _e2638;
                                break;
                            }
                        }
                        let _e2640 = phi_26746_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2643 = local_27[_e2367];
                        phi_26772_ = mix(_e2351, _e2640, _e2364);
                        phi_26769_ = mix(_e2355, _e2643, vec3(_e2364));
                    } else {
                        phi_26772_ = mix(_e2351, 1f, _e2364);
                        phi_26769_ = _e2355;
                    }
                    let _e2648 = phi_26772_;
                    let _e2650 = phi_26769_;
                    phi_26771_ = _e2648;
                    phi_26768_ = _e2650;
                }
                let _e2652 = phi_26771_;
                let _e2654 = phi_26768_;
                let _e2657 = global.member_22[3u];
                phi_26774_ = select(vec3<f32>(1f, 1f, 1f), _e2654, vec3((_e2657 > 0.5f)));
                phi_26773_ = _e2652;
                break;
            }
        }
        let _e2662 = phi_26774_;
        let _e2664 = phi_26773_;
        phi_28052_ = _e2664;
        if (_e2664 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2668 = smoothstep(0f, 0.05f, dot(_e2007, _e2011));
                    let _e2671 = global.member_21[1u];
                    if ((_e2671 < 0.5f) || (_e2668 <= 0f)) {
                        phi_26854_ = 1f;
                        break;
                    }
                    let _e2677 = global.member_24[3u];
                    let _e2678 = i32(_e2677);
                    let _e2679 = global_3;
                    let _e2681 = vec2<i32>(_e2679.xy);
                    let _e2691 = i32(_e2671);
                    let _e2693 = local_50;
                    let _e2697 = local_51;
                    phi_26834_ = 0f;
                    phi_26833_ = 255f;
                    phi_26832_ = 0f;
                    phi_26831_ = -1i;
                    phi_26841_ = (0.1f * _e2697);
                    loop {
                        let _e2700 = phi_26834_;
                        let _e2702 = phi_26833_;
                        let _e2704 = phi_26832_;
                        let _e2706 = phi_26831_;
                        let _e2708 = phi_26841_;
                        local_53 = _e2704;
                        local_54 = _e2704;
                        local_55 = _e2700;
                        local_56 = _e2702;
                        if (_e2706 <= 1i) {
                            phi_26849_ = _e2704;
                            phi_26845_ = _e2700;
                            phi_26840_ = _e2708;
                            phi_26836_ = -1i;
                            phi_29219_ = _e2702;
                            loop {
                                let _e2711 = phi_26849_;
                                let _e2713 = phi_26845_;
                                let _e2715 = phi_26840_;
                                let _e2717 = phi_26836_;
                                let _e2719 = phi_29219_;
                                local_83 = _e2713;
                                local_84 = _e2719;
                                local_85 = _e2711;
                                local_86 = _e2715;
                                if (_e2717 <= 1i) {
                                    let _e2722 = ((_e2681 >> bitcast<vec2<u32>>(vec2(_e2678))) + vec2<i32>(_e2717, _e2706));
                                    let _e2724 = (_e2722.x < 0i);
                                    phi_10528_ = _e2724;
                                    if !(_e2724) {
                                        phi_10528_ = (_e2722.y < 0i);
                                    }
                                    let _e2729 = phi_10528_;
                                    phi_10536_ = _e2729;
                                    if !(_e2729) {
                                        phi_10536_ = (_e2722.x >= _e2691);
                                    }
                                    let _e2733 = phi_10536_;
                                    if _e2733 {
                                        phi_29231_ = _e2711;
                                        phi_29230_ = _e2713;
                                        phi_29228_ = _e2715;
                                        phi_29220_ = _e2719;
                                        continue;
                                    }
                                    let _e2738 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2681) / vec2(f32((1i << bitcast<u32>(_e2678))))) - vec2<f32>(_e2722)))), vec2<f32>(0f, 0f));
                                    let _e2741 = (_e2738.x * _e2738.y);
                                    let _e2747 = global_4.member[((_e2722.y * _e2691) + _e2722.x)];
                                    let _e2751 = local_52;
                                    let _e2753 = abs((bitcast<f32>((_e2747 & 4294967040u)) - _e2751));
                                    let _e2754 = (_e2753 < _e2715);
                                    phi_29223_ = _e2719;
                                    if _e2754 {
                                        phi_29223_ = f32((_e2747 & 255u));
                                    }
                                    let _e2758 = phi_29223_;
                                    let _e2759 = select(_e2715, _e2753, _e2754);
                                    if ((_e2741 <= 0f) || (_e2753 > ((0.005f * _e2693) + 0.001f))) {
                                        phi_29231_ = _e2711;
                                        phi_29230_ = _e2713;
                                        phi_29228_ = _e2759;
                                        phi_29220_ = _e2758;
                                        continue;
                                    }
                                    phi_29231_ = (_e2711 + _e2741);
                                    phi_29230_ = (_e2713 + (_e2741 * f32((_e2747 & 255u))));
                                    phi_29228_ = _e2759;
                                    phi_29220_ = _e2758;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2769 = phi_29231_;
                                    let _e2771 = phi_29230_;
                                    let _e2773 = phi_29228_;
                                    let _e2775 = phi_29220_;
                                    phi_26849_ = _e2769;
                                    phi_26845_ = _e2771;
                                    phi_26840_ = _e2773;
                                    phi_26836_ = (_e2717 + 1i);
                                    phi_29219_ = _e2775;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9853 = local_83;
                            phi_26834_ = _e9853;
                            let _e9856 = local_84;
                            phi_26833_ = _e9856;
                            let _e9859 = local_85;
                            phi_26832_ = _e9859;
                            phi_26831_ = (_e2706 + 1i);
                            let _e9863 = local_86;
                            phi_26841_ = _e9863;
                        }
                    }
                    let _e2779 = local_53;
                    if (_e2779 > 0f) {
                        let _e2782 = local_54;
                        let _e2785 = local_55;
                        phi_26835_ = (_e2785 / (255f * _e2782));
                    } else {
                        let _e2788 = local_56;
                        phi_26835_ = (_e2788 * 0.003921569f);
                    }
                    let _e2791 = phi_26835_;
                    phi_26854_ = mix(1f, _e2791, _e2668);
                    break;
                }
            }
            let _e2794 = phi_26854_;
            phi_28052_ = (_e2664 * _e2794);
        }
        let _e2797 = phi_28052_;
        phi_28051_ = _e2797;
        phi_27696_ = (_e1986 * _e2662);
    }
    let _e2800 = phi_28051_;
    let _e2802 = phi_27696_;
    let _e2804 = global.member_5;
    let _e2808 = global.member_4[3u];
    let _e2809 = (_e2804.xyz * _e2808);
    let _e2810 = (_e956 > 0.5f);
    if _e2810 {
        phi_27353_ = 1f;
    } else {
        let _e2813 = global_14.member_4[3u];
        if _e355 {
            phi_27224_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e505.x > 0f) {
                let _e2818 = textureSampleGrad(global_26, global_11, _e503, _e501.xy, _e501.zw);
                phi_27224_ = (_e2818 * _e505.x);
            }
            let _e2821 = phi_27224_;
            phi_27350_ = _e2821;
            if (_e505.y > 0f) {
                let _e2826 = textureSampleGrad(global_26, global_11, _e499, _e497.xy, _e497.zw);
                phi_27350_ = (_e2821 + (_e2826 * _e505.y));
            }
            let _e2830 = phi_27350_;
            phi_27351_ = _e2830;
            if (_e505.z > 0f) {
                let _e2835 = textureSampleGrad(global_26, global_11, _e495, _e493.xy, _e493.zw);
                phi_27351_ = (_e2830 + (_e2835 * _e505.z));
            }
            let _e2839 = phi_27351_;
            phi_27352_ = _e2839;
        } else {
            let _e2840 = textureSample(global_26, global_11, _e351);
            phi_27352_ = _e2840;
        }
        let _e2842 = phi_27352_;
        phi_27353_ = (1f + (_e2813 * (_e2842.x - 1f)));
    }
    let _e2848 = phi_27353_;
    phi_27471_ = _e2848;
    if _e957 {
        let _e2851 = global_14.member_4[3u];
        if _e355 {
            phi_27378_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e505.x > 0f) {
                let _e2856 = textureSampleGrad(global_31, global_11, _e503, _e501.xy, _e501.zw);
                phi_27378_ = (_e2856 * _e505.x);
            }
            let _e2859 = phi_27378_;
            phi_27390_ = _e2859;
            if (_e505.y > 0f) {
                let _e2864 = textureSampleGrad(global_31, global_11, _e499, _e497.xy, _e497.zw);
                phi_27390_ = (_e2859 + (_e2864 * _e505.y));
            }
            let _e2868 = phi_27390_;
            phi_27391_ = _e2868;
            if (_e505.z > 0f) {
                let _e2873 = textureSampleGrad(global_31, global_11, _e495, _e493.xy, _e493.zw);
                phi_27391_ = (_e2868 + (_e2873 * _e505.z));
            }
            let _e2877 = phi_27391_;
            phi_27392_ = _e2877;
        } else {
            let _e2878 = textureSample(global_31, global_11, _e351);
            phi_27392_ = _e2878;
        }
        let _e2880 = phi_27392_;
        phi_27471_ = ((1f + (_e2851 * (_e2880.x - 1f))) * _e1000.w);
    }
    let _e2888 = phi_27471_;
    let _e2890 = global_15[3u];
    let _e2891 = abs(_e2890);
    phi_28155_ = _e2888;
    if (_e2891 > 0f) {
        phi_28155_ = (_e2888 * min(_e2891, 1f));
    }
    let _e2896 = phi_28155_;
    if !(_e1992) {
        let _e2899 = (_e2802 * mix(1f, 0.55f, _e1984));
        let _e2900 = dot(_e2007, _e2011);
        let _e2907 = global_14.member_1[3u];
        let _e2911 = global_14.member_1[2u];
        let _e2918 = global.member_29[0u];
        let _e2919 = (_e2918 > 0.5f);
        if _e2919 {
            let _e2921 = global.member_29;
            let _e2928 = ((_e2921.z * _e2007.x) - (_e2921.w * _e2007.z));
            let _e2932 = ((_e2921.w * _e2007.x) + (_e2921.z * _e2007.z));
            let _e2936 = (1.092548f * _e2928);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e2007.y), (0.488603f * _e2932), (0.488603f * _e2928), (_e2936 * _e2007.y), ((1.092548f * _e2007.y) * _e2932), (0.315392f * (((3f * _e2932) * _e2932) - 1f)), (_e2936 * _e2932), (0.546274f * ((_e2928 * _e2928) - (_e2007.y * _e2007.y))));
            phi_28712_ = vec3<f32>(0f, 0f, 0f);
            phi_28711_ = 0i;
            loop {
                let _e2951 = phi_28712_;
                let _e2953 = phi_28711_;
                local_57 = _e2951;
                if (_e2953 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2957 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e2953, 0i)), 0i);
                    let _e2960 = local_21[_e2953];
                    phi_28712_ = (_e2951 + (_e2957.xyz * _e2960));
                    phi_28711_ = (_e2953 + 1i);
                }
            }
            let _e2965 = local_57;
            let _e2969 = global.member_29[1u];
            phi_28713_ = (max(_e2965, vec3<f32>(0f, 0f, 0f)) * _e2969);
        } else {
            let _e2972 = global.member_9;
            let _e2975 = global.member_8;
            let _e2984 = global.member_8[3u];
            phi_28713_ = (mix(_e2972.xyz, _e2975.xyz, vec3(((_e2007.y * 0.5f) + 0.5f))) * _e2984);
        }
        let _e2987 = phi_28713_;
        let _e2993 = ((_e2899 * ((_e2987 * _e2896) + ((_e2809 * max(_e2900, 0f)) * _e2800))) + ((_e2809 * ((pow(max(dot(_e2007, _e2019), 0f), _e2907) * _e2911) * step(0f, _e2900))) * _e2800));
        let _e2996 = global.member_34[1u];
        phi_28740_ = _e2993;
        if (_e2996 > 0.5f) {
            if _e2919 {
                let _e2999 = global.member_29;
                let _e3006 = ((_e2999.z * _e2007.x) - (_e2999.w * _e2007.z));
                let _e3010 = ((_e2999.w * _e2007.x) + (_e2999.z * _e2007.z));
                let _e3014 = (1.092548f * _e3006);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e2007.y), (0.488603f * _e3010), (0.488603f * _e3006), (_e3014 * _e2007.y), ((1.092548f * _e2007.y) * _e3010), (0.315392f * (((3f * _e3010) * _e3010) - 1f)), (_e3014 * _e3010), (0.546274f * ((_e3006 * _e3006) - (_e2007.y * _e2007.y))));
                phi_28723_ = vec3<f32>(0f, 0f, 0f);
                phi_28722_ = 0i;
                loop {
                    let _e3029 = phi_28723_;
                    let _e3031 = phi_28722_;
                    local_58 = _e3029;
                    if (_e3031 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3035 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e3031, 0i)), 0i);
                        let _e3038 = local_20[_e3031];
                        phi_28723_ = (_e3029 + (_e3035.xyz * _e3038));
                        phi_28722_ = (_e3031 + 1i);
                    }
                }
                let _e3043 = local_58;
                let _e3047 = global.member_29[1u];
                phi_28724_ = (max(_e3043, vec3<f32>(0f, 0f, 0f)) * _e3047);
            } else {
                let _e3050 = global.member_9;
                let _e3053 = global.member_8;
                let _e3062 = global.member_8[3u];
                phi_28724_ = (mix(_e3050.xyz, _e3053.xyz, vec3(((_e2007.y * 0.5f) + 0.5f))) * _e3062);
            }
            let _e3065 = phi_28724_;
            let _e3069 = global.member_34[0u];
            phi_28730_ = _e3065;
            phi_28729_ = 0i;
            loop {
                let _e3072 = phi_28730_;
                let _e3074 = phi_28729_;
                local_59 = _e3072;
                if (_e3074 < i32(_e2996)) {
                    let _e3077 = (8i * (i32(_e3069) + _e3074));
                    let _e3081 = global_5.member[(_e3077 + 3i)];
                    let _e3082 = bitcast<vec4<f32>>(_e3081);
                    let _e3085 = global_5.member[_e3077];
                    let _e3086 = bitcast<vec4<f32>>(_e3085);
                    let _e3090 = global_5.member[(_e3077 + 1i)];
                    let _e3091 = bitcast<vec4<f32>>(_e3090);
                    let _e3095 = global_5.member[(_e3077 + 2i)];
                    let _e3096 = bitcast<vec4<f32>>(_e3095);
                    let _e3097 = _e3086.xyz;
                    let _e3101 = _e3091.xyz;
                    let _e3105 = _e3096.xyz;
                    let _e3109 = vec3<f32>((dot(_e3097, _e2015) + _e3086.w), (dot(_e3101, _e2015) + _e3091.w), (dot(_e3105, _e2015) + _e3096.w));
                    let _e3110 = _e3082.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e3114 = (_e3110 - abs(_e3109));
                            let _e3119 = min(_e3114.x, min(_e3114.y, _e3114.z));
                            if (_e3119 <= 0f) {
                                phi_29212_ = 0f;
                                break;
                            }
                            if (_e3082.w <= 0f) {
                                phi_29212_ = 1f;
                                break;
                            }
                            let _e3123 = min((_e3119 / _e3082.w), 1f);
                            phi_29212_ = ((_e3123 * _e3123) * (3f - (2f * _e3123)));
                            break;
                        }
                    }
                    let _e3129 = phi_29212_;
                    if (_e3129 <= 0f) {
                        phi_29262_ = _e3072;
                        continue;
                    }
                    let _e3134 = global_5.member[(_e3077 + 4i)];
                    let _e3136 = bitcast<vec4<f32>>(_e3134).xyz;
                    let _e3140 = global_5.member[(_e3077 + 5i)];
                    let _e3141 = bitcast<vec4<f32>>(_e3140);
                    let _e3146 = global_5.member[(_e3077 + 6i)][0u];
                    let _e3147 = bitcast<i32>(_e3146);
                    let _e3148 = dot(_e3097, _e2007);
                    let _e3149 = dot(_e3101, _e2007);
                    let _e3150 = dot(_e3105, _e2007);
                    let _e3151 = vec3<f32>(_e3148, _e3149, _e3150);
                    let _e3157 = ((_e2015 + (_e2007 * _e3141.x)) + (_e2017 * _e3141.y));
                    let _e3172 = clamp(((((vec3<f32>((dot(_e3097, _e3157) + _e3086.w), (dot(_e3101, _e3157) + _e3091.w), (dot(_e3105, _e3157) + _e3096.w)) + _e3110) / max((_e3110 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e3136) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e3136 - vec3<f32>(1f, 1f, 1f)));
                    let _e3173 = vec3<i32>(_e3136);
                    let _e3177 = min(vec3<i32>(_e3172), max((_e3173 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e3179 = (_e3172 - vec3<f32>(_e3177));
                    let _e3180 = (0.488603f * _e3149);
                    let _e3181 = (0.488603f * _e3150);
                    let _e3182 = (0.488603f * _e3148);
                    let _e3183 = (1.092548f * _e3148);
                    let _e3184 = (_e3183 * _e3149);
                    let _e3186 = ((1.092548f * _e3149) * _e3150);
                    let _e3190 = (0.315392f * (((3f * _e3150) * _e3150) - 1f));
                    let _e3191 = (_e3183 * _e3150);
                    let _e3195 = (0.546274f * ((_e3148 * _e3148) - (_e3149 * _e3149)));
                    let _e3196 = (_e3173 - vec3<i32>(1i, 1i, 1i));
                    let _e3197 = min(_e3177, _e3196);
                    let _e3208 = (_e3147 + ((_e3197.x + (_e3173.x * (_e3197.y + (_e3173.y * _e3197.z)))) * 4i));
                    let _e3209 = (vec3<f32>(1f, 1f, 1f) - _e3179);
                    let _e3216 = ((((((vec3<f32>(_e3197) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3136) * _e3110) * 2f) - _e3110) - _e3109);
                    let _e3222 = (dot((_e3216 * inverseSqrt(max(dot(_e3216, _e3216), 0.0000000001f))), _e3151) + 1f);
                    let _e3225 = (_e3209.x * _e3209.y);
                    let _e3232 = (_e3208 + 3i);
                    let _e3236 = global_5.member[_e3232][1u];
                    let _e3241 = (((_e3225 * _e3209.z) * ((0.25f * (_e3222 * _e3222)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3236).y > 0.5f)));
                    let _e3244 = global_5.member[_e3208];
                    let _e3248 = global_5.member[(_e3208 + 1i)];
                    let _e3252 = global_5.member[(_e3208 + 2i)];
                    let _e3255 = global_5.member[_e3232];
                    let _e3257 = unpack2x16float(_e3244.x);
                    let _e3259 = unpack2x16float(_e3244.y);
                    let _e3261 = unpack2x16float(_e3244.z);
                    let _e3263 = unpack2x16float(_e3244.w);
                    let _e3265 = unpack2x16float(_e3248.x);
                    let _e3267 = unpack2x16float(_e3248.y);
                    let _e3269 = unpack2x16float(_e3248.z);
                    let _e3271 = unpack2x16float(_e3248.w);
                    let _e3273 = unpack2x16float(_e3252.x);
                    let _e3275 = unpack2x16float(_e3252.y);
                    let _e3277 = unpack2x16float(_e3252.z);
                    let _e3279 = unpack2x16float(_e3252.w);
                    let _e3281 = unpack2x16float(_e3255.x);
                    let _e3337 = ((((((((((vec3<f32>(_e3257.x, _e3257.y, _e3259.x) * 0.282095f) + (vec3<f32>(_e3259.y, _e3261.x, _e3261.y) * _e3180)) + (vec3<f32>(_e3263.x, _e3263.y, _e3265.x) * _e3181)) + (vec3<f32>(_e3265.y, _e3267.x, _e3267.y) * _e3182)) + (vec3<f32>(_e3269.x, _e3269.y, _e3271.x) * _e3184)) + (vec3<f32>(_e3271.y, _e3273.x, _e3273.y) * _e3186)) + (vec3<f32>(_e3275.x, _e3275.y, _e3277.x) * _e3190)) + (vec3<f32>(_e3277.y, _e3279.x, _e3279.y) * _e3191)) + (vec3<f32>(_e3281.x, _e3281.y, unpack2x16float(_e3255.y).x) * _e3195)) * _e3241);
                    let _e3343 = min((_e3177 + vec3<i32>(1i, 0i, 0i)), _e3196);
                    let _e3352 = (_e3147 + ((_e3343.x + (_e3173.x * (_e3343.y + (_e3173.y * _e3343.z)))) * 4i));
                    let _e3359 = ((((((vec3<f32>(_e3343) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3136) * _e3110) * 2f) - _e3110) - _e3109);
                    let _e3365 = (dot((_e3359 * inverseSqrt(max(dot(_e3359, _e3359), 0.0000000001f))), _e3151) + 1f);
                    let _e3367 = (_e3179.x * _e3209.y);
                    let _e3373 = (_e3352 + 3i);
                    let _e3377 = global_5.member[_e3373][1u];
                    let _e3382 = (((_e3367 * _e3209.z) * ((0.25f * (_e3365 * _e3365)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3377).y > 0.5f)));
                    let _e3385 = global_5.member[_e3352];
                    let _e3389 = global_5.member[(_e3352 + 1i)];
                    let _e3393 = global_5.member[(_e3352 + 2i)];
                    let _e3396 = global_5.member[_e3373];
                    let _e3398 = unpack2x16float(_e3385.x);
                    let _e3400 = unpack2x16float(_e3385.y);
                    let _e3402 = unpack2x16float(_e3385.z);
                    let _e3404 = unpack2x16float(_e3385.w);
                    let _e3406 = unpack2x16float(_e3389.x);
                    let _e3408 = unpack2x16float(_e3389.y);
                    let _e3410 = unpack2x16float(_e3389.z);
                    let _e3412 = unpack2x16float(_e3389.w);
                    let _e3414 = unpack2x16float(_e3393.x);
                    let _e3416 = unpack2x16float(_e3393.y);
                    let _e3418 = unpack2x16float(_e3393.z);
                    let _e3420 = unpack2x16float(_e3393.w);
                    let _e3422 = unpack2x16float(_e3396.x);
                    let _e3478 = ((((((((((vec3<f32>(_e3398.x, _e3398.y, _e3400.x) * 0.282095f) + (vec3<f32>(_e3400.y, _e3402.x, _e3402.y) * _e3180)) + (vec3<f32>(_e3404.x, _e3404.y, _e3406.x) * _e3181)) + (vec3<f32>(_e3406.y, _e3408.x, _e3408.y) * _e3182)) + (vec3<f32>(_e3410.x, _e3410.y, _e3412.x) * _e3184)) + (vec3<f32>(_e3412.y, _e3414.x, _e3414.y) * _e3186)) + (vec3<f32>(_e3416.x, _e3416.y, _e3418.x) * _e3190)) + (vec3<f32>(_e3418.y, _e3420.x, _e3420.y) * _e3191)) + (vec3<f32>(_e3422.x, _e3422.y, unpack2x16float(_e3396.y).x) * _e3195)) * _e3382);
                    let _e3485 = min((_e3177 + vec3<i32>(0i, 1i, 0i)), _e3196);
                    let _e3494 = (_e3147 + ((_e3485.x + (_e3173.x * (_e3485.y + (_e3173.y * _e3485.z)))) * 4i));
                    let _e3501 = ((((((vec3<f32>(_e3485) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3136) * _e3110) * 2f) - _e3110) - _e3109);
                    let _e3507 = (dot((_e3501 * inverseSqrt(max(dot(_e3501, _e3501), 0.0000000001f))), _e3151) + 1f);
                    let _e3509 = (_e3209.x * _e3179.y);
                    let _e3515 = (_e3494 + 3i);
                    let _e3519 = global_5.member[_e3515][1u];
                    let _e3524 = (((_e3509 * _e3209.z) * ((0.25f * (_e3507 * _e3507)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3519).y > 0.5f)));
                    let _e3527 = global_5.member[_e3494];
                    let _e3531 = global_5.member[(_e3494 + 1i)];
                    let _e3535 = global_5.member[(_e3494 + 2i)];
                    let _e3538 = global_5.member[_e3515];
                    let _e3540 = unpack2x16float(_e3527.x);
                    let _e3542 = unpack2x16float(_e3527.y);
                    let _e3544 = unpack2x16float(_e3527.z);
                    let _e3546 = unpack2x16float(_e3527.w);
                    let _e3548 = unpack2x16float(_e3531.x);
                    let _e3550 = unpack2x16float(_e3531.y);
                    let _e3552 = unpack2x16float(_e3531.z);
                    let _e3554 = unpack2x16float(_e3531.w);
                    let _e3556 = unpack2x16float(_e3535.x);
                    let _e3558 = unpack2x16float(_e3535.y);
                    let _e3560 = unpack2x16float(_e3535.z);
                    let _e3562 = unpack2x16float(_e3535.w);
                    let _e3564 = unpack2x16float(_e3538.x);
                    let _e3620 = ((((((((((vec3<f32>(_e3540.x, _e3540.y, _e3542.x) * 0.282095f) + (vec3<f32>(_e3542.y, _e3544.x, _e3544.y) * _e3180)) + (vec3<f32>(_e3546.x, _e3546.y, _e3548.x) * _e3181)) + (vec3<f32>(_e3548.y, _e3550.x, _e3550.y) * _e3182)) + (vec3<f32>(_e3552.x, _e3552.y, _e3554.x) * _e3184)) + (vec3<f32>(_e3554.y, _e3556.x, _e3556.y) * _e3186)) + (vec3<f32>(_e3558.x, _e3558.y, _e3560.x) * _e3190)) + (vec3<f32>(_e3560.y, _e3562.x, _e3562.y) * _e3191)) + (vec3<f32>(_e3564.x, _e3564.y, unpack2x16float(_e3538.y).x) * _e3195)) * _e3524);
                    let _e3627 = min((_e3177 + vec3<i32>(1i, 1i, 0i)), _e3196);
                    let _e3636 = (_e3147 + ((_e3627.x + (_e3173.x * (_e3627.y + (_e3173.y * _e3627.z)))) * 4i));
                    let _e3643 = ((((((vec3<f32>(_e3627) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3136) * _e3110) * 2f) - _e3110) - _e3109);
                    let _e3649 = (dot((_e3643 * inverseSqrt(max(dot(_e3643, _e3643), 0.0000000001f))), _e3151) + 1f);
                    let _e3650 = (_e3179.x * _e3179.y);
                    let _e3656 = (_e3636 + 3i);
                    let _e3660 = global_5.member[_e3656][1u];
                    let _e3665 = (((_e3650 * _e3209.z) * ((0.25f * (_e3649 * _e3649)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3660).y > 0.5f)));
                    let _e3668 = global_5.member[_e3636];
                    let _e3672 = global_5.member[(_e3636 + 1i)];
                    let _e3676 = global_5.member[(_e3636 + 2i)];
                    let _e3679 = global_5.member[_e3656];
                    let _e3681 = unpack2x16float(_e3668.x);
                    let _e3683 = unpack2x16float(_e3668.y);
                    let _e3685 = unpack2x16float(_e3668.z);
                    let _e3687 = unpack2x16float(_e3668.w);
                    let _e3689 = unpack2x16float(_e3672.x);
                    let _e3691 = unpack2x16float(_e3672.y);
                    let _e3693 = unpack2x16float(_e3672.z);
                    let _e3695 = unpack2x16float(_e3672.w);
                    let _e3697 = unpack2x16float(_e3676.x);
                    let _e3699 = unpack2x16float(_e3676.y);
                    let _e3701 = unpack2x16float(_e3676.z);
                    let _e3703 = unpack2x16float(_e3676.w);
                    let _e3705 = unpack2x16float(_e3679.x);
                    let _e3761 = ((((((((((vec3<f32>(_e3681.x, _e3681.y, _e3683.x) * 0.282095f) + (vec3<f32>(_e3683.y, _e3685.x, _e3685.y) * _e3180)) + (vec3<f32>(_e3687.x, _e3687.y, _e3689.x) * _e3181)) + (vec3<f32>(_e3689.y, _e3691.x, _e3691.y) * _e3182)) + (vec3<f32>(_e3693.x, _e3693.y, _e3695.x) * _e3184)) + (vec3<f32>(_e3695.y, _e3697.x, _e3697.y) * _e3186)) + (vec3<f32>(_e3699.x, _e3699.y, _e3701.x) * _e3190)) + (vec3<f32>(_e3701.y, _e3703.x, _e3703.y) * _e3191)) + (vec3<f32>(_e3705.x, _e3705.y, unpack2x16float(_e3679.y).x) * _e3195)) * _e3665);
                    let _e3768 = min((_e3177 + vec3<i32>(0i, 0i, 1i)), _e3196);
                    let _e3777 = (_e3147 + ((_e3768.x + (_e3173.x * (_e3768.y + (_e3173.y * _e3768.z)))) * 4i));
                    let _e3784 = ((((((vec3<f32>(_e3768) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3136) * _e3110) * 2f) - _e3110) - _e3109);
                    let _e3790 = (dot((_e3784 * inverseSqrt(max(dot(_e3784, _e3784), 0.0000000001f))), _e3151) + 1f);
                    let _e3797 = (_e3777 + 3i);
                    let _e3801 = global_5.member[_e3797][1u];
                    let _e3806 = (((_e3225 * _e3179.z) * ((0.25f * (_e3790 * _e3790)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3801).y > 0.5f)));
                    let _e3809 = global_5.member[_e3777];
                    let _e3813 = global_5.member[(_e3777 + 1i)];
                    let _e3817 = global_5.member[(_e3777 + 2i)];
                    let _e3820 = global_5.member[_e3797];
                    let _e3822 = unpack2x16float(_e3809.x);
                    let _e3824 = unpack2x16float(_e3809.y);
                    let _e3826 = unpack2x16float(_e3809.z);
                    let _e3828 = unpack2x16float(_e3809.w);
                    let _e3830 = unpack2x16float(_e3813.x);
                    let _e3832 = unpack2x16float(_e3813.y);
                    let _e3834 = unpack2x16float(_e3813.z);
                    let _e3836 = unpack2x16float(_e3813.w);
                    let _e3838 = unpack2x16float(_e3817.x);
                    let _e3840 = unpack2x16float(_e3817.y);
                    let _e3842 = unpack2x16float(_e3817.z);
                    let _e3844 = unpack2x16float(_e3817.w);
                    let _e3846 = unpack2x16float(_e3820.x);
                    let _e3902 = ((((((((((vec3<f32>(_e3822.x, _e3822.y, _e3824.x) * 0.282095f) + (vec3<f32>(_e3824.y, _e3826.x, _e3826.y) * _e3180)) + (vec3<f32>(_e3828.x, _e3828.y, _e3830.x) * _e3181)) + (vec3<f32>(_e3830.y, _e3832.x, _e3832.y) * _e3182)) + (vec3<f32>(_e3834.x, _e3834.y, _e3836.x) * _e3184)) + (vec3<f32>(_e3836.y, _e3838.x, _e3838.y) * _e3186)) + (vec3<f32>(_e3840.x, _e3840.y, _e3842.x) * _e3190)) + (vec3<f32>(_e3842.y, _e3844.x, _e3844.y) * _e3191)) + (vec3<f32>(_e3846.x, _e3846.y, unpack2x16float(_e3820.y).x) * _e3195)) * _e3806);
                    let _e3909 = min((_e3177 + vec3<i32>(1i, 0i, 1i)), _e3196);
                    let _e3918 = (_e3147 + ((_e3909.x + (_e3173.x * (_e3909.y + (_e3173.y * _e3909.z)))) * 4i));
                    let _e3925 = ((((((vec3<f32>(_e3909) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3136) * _e3110) * 2f) - _e3110) - _e3109);
                    let _e3931 = (dot((_e3925 * inverseSqrt(max(dot(_e3925, _e3925), 0.0000000001f))), _e3151) + 1f);
                    let _e3937 = (_e3918 + 3i);
                    let _e3941 = global_5.member[_e3937][1u];
                    let _e3946 = (((_e3367 * _e3179.z) * ((0.25f * (_e3931 * _e3931)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3941).y > 0.5f)));
                    let _e3949 = global_5.member[_e3918];
                    let _e3953 = global_5.member[(_e3918 + 1i)];
                    let _e3957 = global_5.member[(_e3918 + 2i)];
                    let _e3960 = global_5.member[_e3937];
                    let _e3962 = unpack2x16float(_e3949.x);
                    let _e3964 = unpack2x16float(_e3949.y);
                    let _e3966 = unpack2x16float(_e3949.z);
                    let _e3968 = unpack2x16float(_e3949.w);
                    let _e3970 = unpack2x16float(_e3953.x);
                    let _e3972 = unpack2x16float(_e3953.y);
                    let _e3974 = unpack2x16float(_e3953.z);
                    let _e3976 = unpack2x16float(_e3953.w);
                    let _e3978 = unpack2x16float(_e3957.x);
                    let _e3980 = unpack2x16float(_e3957.y);
                    let _e3982 = unpack2x16float(_e3957.z);
                    let _e3984 = unpack2x16float(_e3957.w);
                    let _e3986 = unpack2x16float(_e3960.x);
                    let _e4042 = ((((((((((vec3<f32>(_e3962.x, _e3962.y, _e3964.x) * 0.282095f) + (vec3<f32>(_e3964.y, _e3966.x, _e3966.y) * _e3180)) + (vec3<f32>(_e3968.x, _e3968.y, _e3970.x) * _e3181)) + (vec3<f32>(_e3970.y, _e3972.x, _e3972.y) * _e3182)) + (vec3<f32>(_e3974.x, _e3974.y, _e3976.x) * _e3184)) + (vec3<f32>(_e3976.y, _e3978.x, _e3978.y) * _e3186)) + (vec3<f32>(_e3980.x, _e3980.y, _e3982.x) * _e3190)) + (vec3<f32>(_e3982.y, _e3984.x, _e3984.y) * _e3191)) + (vec3<f32>(_e3986.x, _e3986.y, unpack2x16float(_e3960.y).x) * _e3195)) * _e3946);
                    let _e4049 = min((_e3177 + vec3<i32>(0i, 1i, 1i)), _e3196);
                    let _e4058 = (_e3147 + ((_e4049.x + (_e3173.x * (_e4049.y + (_e3173.y * _e4049.z)))) * 4i));
                    let _e4065 = ((((((vec3<f32>(_e4049) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3136) * _e3110) * 2f) - _e3110) - _e3109);
                    let _e4071 = (dot((_e4065 * inverseSqrt(max(dot(_e4065, _e4065), 0.0000000001f))), _e3151) + 1f);
                    let _e4077 = (_e4058 + 3i);
                    let _e4081 = global_5.member[_e4077][1u];
                    let _e4086 = (((_e3509 * _e3179.z) * ((0.25f * (_e4071 * _e4071)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4081).y > 0.5f)));
                    let _e4089 = global_5.member[_e4058];
                    let _e4093 = global_5.member[(_e4058 + 1i)];
                    let _e4097 = global_5.member[(_e4058 + 2i)];
                    let _e4100 = global_5.member[_e4077];
                    let _e4102 = unpack2x16float(_e4089.x);
                    let _e4104 = unpack2x16float(_e4089.y);
                    let _e4106 = unpack2x16float(_e4089.z);
                    let _e4108 = unpack2x16float(_e4089.w);
                    let _e4110 = unpack2x16float(_e4093.x);
                    let _e4112 = unpack2x16float(_e4093.y);
                    let _e4114 = unpack2x16float(_e4093.z);
                    let _e4116 = unpack2x16float(_e4093.w);
                    let _e4118 = unpack2x16float(_e4097.x);
                    let _e4120 = unpack2x16float(_e4097.y);
                    let _e4122 = unpack2x16float(_e4097.z);
                    let _e4124 = unpack2x16float(_e4097.w);
                    let _e4126 = unpack2x16float(_e4100.x);
                    let _e4182 = ((((((((((vec3<f32>(_e4102.x, _e4102.y, _e4104.x) * 0.282095f) + (vec3<f32>(_e4104.y, _e4106.x, _e4106.y) * _e3180)) + (vec3<f32>(_e4108.x, _e4108.y, _e4110.x) * _e3181)) + (vec3<f32>(_e4110.y, _e4112.x, _e4112.y) * _e3182)) + (vec3<f32>(_e4114.x, _e4114.y, _e4116.x) * _e3184)) + (vec3<f32>(_e4116.y, _e4118.x, _e4118.y) * _e3186)) + (vec3<f32>(_e4120.x, _e4120.y, _e4122.x) * _e3190)) + (vec3<f32>(_e4122.y, _e4124.x, _e4124.y) * _e3191)) + (vec3<f32>(_e4126.x, _e4126.y, unpack2x16float(_e4100.y).x) * _e3195)) * _e4086);
                    let _e4189 = min((_e3177 + vec3<i32>(1i, 1i, 1i)), _e3196);
                    let _e4198 = (_e3147 + ((_e4189.x + (_e3173.x * (_e4189.y + (_e3173.y * _e4189.z)))) * 4i));
                    let _e4205 = ((((((vec3<f32>(_e4189) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3136) * _e3110) * 2f) - _e3110) - _e3109);
                    let _e4211 = (dot((_e4205 * inverseSqrt(max(dot(_e4205, _e4205), 0.0000000001f))), _e3151) + 1f);
                    let _e4217 = (_e4198 + 3i);
                    let _e4221 = global_5.member[_e4217][1u];
                    let _e4226 = (((_e3650 * _e3179.z) * ((0.25f * (_e4211 * _e4211)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4221).y > 0.5f)));
                    let _e4229 = global_5.member[_e4198];
                    let _e4233 = global_5.member[(_e4198 + 1i)];
                    let _e4237 = global_5.member[(_e4198 + 2i)];
                    let _e4240 = global_5.member[_e4217];
                    let _e4242 = unpack2x16float(_e4229.x);
                    let _e4244 = unpack2x16float(_e4229.y);
                    let _e4246 = unpack2x16float(_e4229.z);
                    let _e4248 = unpack2x16float(_e4229.w);
                    let _e4250 = unpack2x16float(_e4233.x);
                    let _e4252 = unpack2x16float(_e4233.y);
                    let _e4254 = unpack2x16float(_e4233.z);
                    let _e4256 = unpack2x16float(_e4233.w);
                    let _e4258 = unpack2x16float(_e4237.x);
                    let _e4260 = unpack2x16float(_e4237.y);
                    let _e4262 = unpack2x16float(_e4237.z);
                    let _e4264 = unpack2x16float(_e4237.w);
                    let _e4266 = unpack2x16float(_e4240.x);
                    let _e4322 = ((((((((((vec3<f32>(_e4242.x, _e4242.y, _e4244.x) * 0.282095f) + (vec3<f32>(_e4244.y, _e4246.x, _e4246.y) * _e3180)) + (vec3<f32>(_e4248.x, _e4248.y, _e4250.x) * _e3181)) + (vec3<f32>(_e4250.y, _e4252.x, _e4252.y) * _e3182)) + (vec3<f32>(_e4254.x, _e4254.y, _e4256.x) * _e3184)) + (vec3<f32>(_e4256.y, _e4258.x, _e4258.y) * _e3186)) + (vec3<f32>(_e4260.x, _e4260.y, _e4262.x) * _e3190)) + (vec3<f32>(_e4262.y, _e4264.x, _e4264.y) * _e3191)) + (vec3<f32>(_e4266.x, _e4266.y, unpack2x16float(_e4240.y).x) * _e3195)) * _e4226);
                    let _e4327 = (((((((vec4<f32>(_e3337.x, _e3337.y, _e3337.z, _e3241) + vec4<f32>(_e3478.x, _e3478.y, _e3478.z, _e3382)) + vec4<f32>(_e3620.x, _e3620.y, _e3620.z, _e3524)) + vec4<f32>(_e3761.x, _e3761.y, _e3761.z, _e3665)) + vec4<f32>(_e3902.x, _e3902.y, _e3902.z, _e3806)) + vec4<f32>(_e4042.x, _e4042.y, _e4042.z, _e3946)) + vec4<f32>(_e4182.x, _e4182.y, _e4182.z, _e4086)) + vec4<f32>(_e4322.x, _e4322.y, _e4322.z, _e4226));
                    phi_29263_ = _e3072;
                    if (_e4327.w > 0.00001f) {
                        phi_29263_ = mix(_e3072, ((max(_e4327.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e4327.w)) * _e3141.z), vec3(_e3129));
                    }
                    let _e4339 = phi_29263_;
                    phi_29262_ = _e4339;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4341 = phi_29262_;
                    phi_28730_ = _e4341;
                    phi_28729_ = (_e3074 + 1i);
                }
            }
            let _e4344 = local_59;
            phi_28740_ = (_e2993 + ((_e2899 * (_e4344 - _e3065)) * _e2896));
        }
        let _e4350 = phi_28740_;
        let _e4353 = global.member_13[3u];
        phi_28739_ = _e4350;
        if (_e4353 > 0.5f) {
            let _e4356 = global.member_11;
            let _e4361 = global.member_11[3u];
            let _e4363 = global_3;
            let _e4364 = _e4363.xy;
            let _e4366 = global.member_12;
            let _e4371 = global.member_13;
            let _e4374 = clamp(floor((_e4364 * _e4366.xy)), vec2<f32>(0f, 0f), (_e4371.xy - vec2<f32>(1f, 1f)));
            let _e4379 = global.member_12[2u];
            let _e4383 = global.member_12[3u];
            let _e4388 = global.member_13[2u];
            let _e4393 = global.member_13[1u];
            let _e4399 = global.member_13[0u];
            let _e4403 = u32(((((clamp(floor(((log2(max((dot(_e4356.xyz, _e2015) + _e4361), 0.000001f)) * _e4379) + _e4383)), 0f, (_e4388 - 1f)) * _e4393) + _e4374.y) * _e4399) + _e4374.x));
            let _e4410 = global_24.member[(_e4403 >> bitcast<u32>(2i))][(_e4403 & 3u)];
            let _e4411 = (_e4410 & 65535u);
            phi_28741_ = _e4350;
            phi_28737_ = _e4411;
            loop {
                let _e4415 = phi_28741_;
                let _e4417 = phi_28737_;
                local_90 = _e4415;
                if (_e4417 < (_e4411 + (_e4410 >> bitcast<u32>(16i)))) {
                    let _e4420 = (_e4417 / 3u);
                    let _e4427 = global_25.member[(_e4420 >> bitcast<u32>(2i))][(_e4420 & 3u)];
                    let _e4433 = ((_e4427 >> bitcast<u32>(((_e4417 - (_e4420 * 3u)) * 10u))) & 1023u);
                    let _e4436 = global_21.member[_e4433];
                    let _e4438 = (_e4436.xyz - _e2015);
                    let _e4439 = dot(_e4438, _e4438);
                    let _e4441 = (_e4439 * _e4436.w);
                    let _e4444 = clamp((1f - (_e4441 * _e4441)), 0f, 1f);
                    let _e4447 = (_e4438 * inverseSqrt(max(_e4439, 0.00000001f)));
                    let _e4450 = global_22.member[_e4433];
                    let _e4453 = global_23.member[_e4433];
                    let _e4461 = clamp(((dot(-(_e4447), _e4453.xyz) * _e4450.w) + _e4453.w), 0f, 1f);
                    let _e4468 = (_e4450.xyz * ((((_e4444 * _e4444) * _e4461) * _e4461) / max(_e4439, 0.0001f)));
                    phi_29169_ = _e4468;
                    if _e2025 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4472 = global.member_21[2u];
                                let _e4473 = u32(_e4472);
                                if (_e4433 < _e4473) {
                                    let _e4477 = global.member_26[_e4433];
                                    let _e4480 = global.member_15[_e4433];
                                    let _e4489 = (_e4477.z * max((_e4480 * vec4<f32>(_e2015.x, _e2015.y, _e2015.z, 1f)).w, 0f));
                                    let _e4492 = global.member_25[0u];
                                    let _e4498 = global.member_25[1u];
                                    let _e4501 = ((_e2015 + (_e2022 * (_e4489 * _e4492))) + (_e4447 * (_e4489 * _e4498)));
                                    let _e4506 = (_e4480 * vec4<f32>(_e4501.x, _e4501.y, _e4501.z, 1f));
                                    if (_e4506.w <= 0f) {
                                        phi_29106_ = 1f;
                                        break;
                                    }
                                    let _e4511 = (_e4506.xyz / vec3(_e4506.w));
                                    let _e4513 = (_e4511.x < 0f);
                                    phi_14055_ = _e4513;
                                    if !(_e4513) {
                                        phi_14055_ = (_e4511.x > 1f);
                                    }
                                    let _e4517 = phi_14055_;
                                    phi_14062_ = _e4517;
                                    if !(_e4517) {
                                        phi_14062_ = (_e4511.y < 0f);
                                    }
                                    let _e4522 = phi_14062_;
                                    phi_14069_ = _e4522;
                                    if !(_e4522) {
                                        phi_14069_ = (_e4511.y > 1f);
                                    }
                                    let _e4527 = phi_14069_;
                                    phi_14076_ = _e4527;
                                    if !(_e4527) {
                                        phi_14076_ = (_e4511.z > 1f);
                                    }
                                    let _e4532 = phi_14076_;
                                    if _e4532 {
                                        phi_29106_ = 1f;
                                        break;
                                    }
                                    let _e4535 = _e4477.xy;
                                    let _e4537 = global.member_23;
                                    let _e4538 = _e4537.zw;
                                    let _e4541 = global.member_25[3u];
                                    let _e4543 = (_e4535 + (_e4511.xy * _e4538));
                                    let _e4545 = global.member_22;
                                    let _e4546 = _e4545.xy;
                                    let _e4547 = (_e4546 * 0.5f);
                                    let _e4548 = (_e4535 + _e4547);
                                    let _e4550 = ((_e4535 + _e4538) - _e4547);
                                    let _e4555 = vec4<f32>(_e4548.x, _e4548.y, _e4550.x, _e4550.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4559 = global.member_25[2u];
                                            let _e4560 = i32(_e4559);
                                            if (_e4560 > 0i) {
                                                let _e4565 = global.member_10[3u];
                                                let _e4573 = (fract((52.982918f * fract(dot((_e4364 + vec2((5.588238f * _e4565))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_29105_ = vec2<f32>(cos(_e4573), sin(_e4573));
                                                phi_29103_ = 0f;
                                                phi_29102_ = 0f;
                                                phi_29101_ = 0i;
                                                loop {
                                                    let _e4580 = phi_29105_;
                                                    let _e4582 = phi_29103_;
                                                    let _e4584 = phi_29102_;
                                                    let _e4586 = phi_29101_;
                                                    local_60 = _e4584;
                                                    local_61 = _e4582;
                                                    if (_e4586 < _e4560) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4590 = ((f32(_e4586) + 0.5f) * (1f / f32(_e4560)));
                                                        let _e4594 = (1f - (0.5f * _e4590));
                                                        let _e4599 = clamp((_e4543 + ((_e4580 * sqrt(_e4590)) * (_e4546 * _e4541))), _e4555.xy, _e4555.zw);
                                                        let _e4604 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4599.x, _e4599.y, _e4511.z).xy, _e4511.z);
                                                        phi_29105_ = vec2<f32>(((_e4580.x * -0.7373688f) - (_e4580.y * 0.6754903f)), ((_e4580.x * 0.6754903f) + (_e4580.y * -0.7373688f)));
                                                        phi_29103_ = (_e4582 + _e4594);
                                                        phi_29102_ = (_e4584 + (_e4594 * _e4604));
                                                        phi_29101_ = (_e4586 + 1i);
                                                    }
                                                }
                                                let _e4619 = local_60;
                                                let _e4621 = local_61;
                                                phi_29104_ = (_e4619 / _e4621);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4626 = global.member_22[2u];
                                                    let _e4627 = i32(_e4626);
                                                    if (_e4627 <= 0i) {
                                                        let _e4631 = clamp(_e4543, _e4555.xy, _e4555.zw);
                                                        let _e4636 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4631.x, _e4631.y, _e4511.z).xy, _e4511.z);
                                                        phi_29100_ = _e4636;
                                                        break;
                                                    }
                                                    let _e4638 = ((_e4543 / _e4546) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4639 = floor(_e4638);
                                                    let _e4640 = (_e4638 - _e4639);
                                                    let _e4642 = (_e4627 == 1i);
                                                    if _e4642 {
                                                        let _e4643 = (_e4640 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4643);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4643);
                                                        let _e4649 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4640) / _e4649) - vec2<f32>(1f, 1f));
                                                        let _e4653 = local_16[1i];
                                                        local_17[1i] = ((_e4640 / _e4653) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4657 = (_e4640 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4657);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4657);
                                                        let _e4665 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4640 * 2f)) / _e4665) - vec2<f32>(2f, 2f));
                                                        let _e4670 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4640) / _e4670);
                                                        let _e4673 = local_16[2i];
                                                        local_17[2i] = ((_e4640 / _e4673) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4678 = select(3i, 2i, _e4642);
                                                    phi_29093_ = 0f;
                                                    phi_29090_ = 0i;
                                                    loop {
                                                        let _e4680 = phi_29093_;
                                                        let _e4682 = phi_29090_;
                                                        local_62 = _e4680;
                                                        if (_e4682 < _e4678) {
                                                            phi_29099_ = _e4680;
                                                            phi_29096_ = 0i;
                                                            loop {
                                                                let _e4685 = phi_29099_;
                                                                let _e4687 = phi_29096_;
                                                                local_88 = _e4685;
                                                                if (_e4687 < _e4678) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4691 = local_17[_e4687][0u];
                                                                    let _e4694 = local_17[_e4682][1u];
                                                                    let _e4700 = clamp((_e4546 * ((_e4639 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4691, _e4694))), _e4555.xy, _e4555.zw);
                                                                    let _e4703 = local_16[_e4687][0u];
                                                                    let _e4706 = local_16[_e4682][1u];
                                                                    let _e4712 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4700.x, _e4700.y, _e4511.z).xy, _e4511.z);
                                                                    phi_29099_ = (_e4685 + ((_e4703 * _e4706) * _e4712));
                                                                    phi_29096_ = (_e4687 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9928 = local_88;
                                                            phi_29093_ = _e9928;
                                                            phi_29090_ = (_e4682 + 1i);
                                                        }
                                                    }
                                                    let _e4718 = local_62;
                                                    phi_29100_ = (_e4718 * select(0.0069444445f, 0.0625f, _e4642));
                                                    break;
                                                }
                                            }
                                            let _e4721 = phi_29100_;
                                            phi_29104_ = _e4721;
                                            break;
                                        }
                                    }
                                    let _e4723 = phi_29104_;
                                    phi_29106_ = _e4723;
                                    break;
                                }
                                let _e4724 = (_e4433 - _e4473);
                                let _e4727 = global.member_21[3u];
                                if (_e4724 >= u32(_e4727)) {
                                    phi_29106_ = 1f;
                                    break;
                                }
                                let _e4732 = global.member_27[_e4724];
                                let _e4735 = global.member_28[_e4724];
                                let _e4737 = _e4732.xyz;
                                let _e4740 = (_e4732.w * length((_e2015 - _e4737)));
                                let _e4743 = global.member_25[0u];
                                let _e4749 = global.member_25[1u];
                                let _e4753 = (((_e2015 + (_e2022 * (_e4740 * _e4743))) + (_e4447 * (_e4740 * _e4749))) - _e4737);
                                let _e4754 = abs(_e4753);
                                let _e4757 = (_e4754.x >= _e4754.y);
                                phi_14148_ = _e4757;
                                if _e4757 {
                                    phi_14148_ = (_e4754.x >= _e4754.z);
                                }
                                let _e4761 = phi_14148_;
                                if _e4761 {
                                    phi_29072_ = select(1i, 0i, (_e4753.x > 0f));
                                    phi_29070_ = _e4754.x;
                                } else {
                                    let _e4766 = (_e4754.y >= _e4754.z);
                                    if _e4766 {
                                        phi_29073_ = select(3i, 2i, (_e4753.y > 0f));
                                    } else {
                                        phi_29073_ = select(5i, 4i, (_e4753.z > 0f));
                                    }
                                    let _e4774 = phi_29073_;
                                    phi_29072_ = _e4774;
                                    phi_29070_ = select(_e4754.z, _e4754.y, _e4766);
                                }
                                let _e4777 = phi_29072_;
                                let _e4779 = phi_29070_;
                                if (_e4779 <= 0f) {
                                    phi_29106_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4782 = local_18[_e4777];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4785 = local_19[_e4777];
                                let _e4790 = global.member_24[2u];
                                let _e4793 = (vec2<f32>(dot(_e4753, _e4782), dot(_e4753, _e4785)) / vec2((_e4779 * _e4790)));
                                let _e4797 = (_e4735.z + (_e4735.w / _e4779));
                                if (_e4797 > 1f) {
                                    phi_29106_ = 1f;
                                    break;
                                }
                                let _e4812 = global.member_24;
                                let _e4813 = _e4812.xy;
                                let _e4815 = (_e4735.xy + (vec2<f32>(f32((_e4777 - (i32(floor((f32(_e4777) / f32(3i)))) * 3i))), f32((_e4777 / 3i))) * _e4813));
                                let _e4825 = global.member_25[3u];
                                let _e4827 = (_e4815 + (vec2<f32>((0.5f + (0.5f * _e4793.x)), (0.5f - (0.5f * _e4793.y))) * _e4813));
                                let _e4829 = global.member_22;
                                let _e4830 = _e4829.xy;
                                let _e4831 = (_e4830 * 0.5f);
                                let _e4832 = (_e4815 + _e4831);
                                let _e4834 = ((_e4815 + _e4813) - _e4831);
                                let _e4839 = vec4<f32>(_e4832.x, _e4832.y, _e4834.x, _e4834.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4843 = global.member_25[2u];
                                        let _e4844 = i32(_e4843);
                                        if (_e4844 > 0i) {
                                            let _e4849 = global.member_10[3u];
                                            let _e4857 = (fract((52.982918f * fract(dot((_e4364 + vec2((5.588238f * _e4849))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_29089_ = vec2<f32>(cos(_e4857), sin(_e4857));
                                            phi_29087_ = 0f;
                                            phi_29086_ = 0f;
                                            phi_29085_ = 0i;
                                            loop {
                                                let _e4864 = phi_29089_;
                                                let _e4866 = phi_29087_;
                                                let _e4868 = phi_29086_;
                                                let _e4870 = phi_29085_;
                                                local_63 = _e4868;
                                                local_64 = _e4866;
                                                if (_e4870 < _e4844) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4874 = ((f32(_e4870) + 0.5f) * (1f / f32(_e4844)));
                                                    let _e4878 = (1f - (0.5f * _e4874));
                                                    let _e4883 = clamp((_e4827 + ((_e4864 * sqrt(_e4874)) * (_e4830 * _e4825))), _e4839.xy, _e4839.zw);
                                                    let _e4888 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4883.x, _e4883.y, _e4797).xy, _e4797);
                                                    phi_29089_ = vec2<f32>(((_e4864.x * -0.7373688f) - (_e4864.y * 0.6754903f)), ((_e4864.x * 0.6754903f) + (_e4864.y * -0.7373688f)));
                                                    phi_29087_ = (_e4866 + _e4878);
                                                    phi_29086_ = (_e4868 + (_e4878 * _e4888));
                                                    phi_29085_ = (_e4870 + 1i);
                                                }
                                            }
                                            let _e4903 = local_63;
                                            let _e4905 = local_64;
                                            phi_29088_ = (_e4903 / _e4905);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4910 = global.member_22[2u];
                                                let _e4911 = i32(_e4910);
                                                if (_e4911 <= 0i) {
                                                    let _e4915 = clamp(_e4827, _e4839.xy, _e4839.zw);
                                                    let _e4920 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4915.x, _e4915.y, _e4797).xy, _e4797);
                                                    phi_29084_ = _e4920;
                                                    break;
                                                }
                                                let _e4922 = ((_e4827 / _e4830) + vec2<f32>(0.5f, 0.5f));
                                                let _e4923 = floor(_e4922);
                                                let _e4924 = (_e4922 - _e4923);
                                                let _e4926 = (_e4911 == 1i);
                                                if _e4926 {
                                                    let _e4927 = (_e4924 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4927);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4927);
                                                    let _e4933 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4924) / _e4933) - vec2<f32>(1f, 1f));
                                                    let _e4937 = local_14[1i];
                                                    local_15[1i] = ((_e4924 / _e4937) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4941 = (_e4924 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4941);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4941);
                                                    let _e4949 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4924 * 2f)) / _e4949) - vec2<f32>(2f, 2f));
                                                    let _e4954 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4924) / _e4954);
                                                    let _e4957 = local_14[2i];
                                                    local_15[2i] = ((_e4924 / _e4957) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4962 = select(3i, 2i, _e4926);
                                                phi_29077_ = 0f;
                                                phi_29074_ = 0i;
                                                loop {
                                                    let _e4964 = phi_29077_;
                                                    let _e4966 = phi_29074_;
                                                    local_65 = _e4964;
                                                    if (_e4966 < _e4962) {
                                                        phi_29083_ = _e4964;
                                                        phi_29080_ = 0i;
                                                        loop {
                                                            let _e4969 = phi_29083_;
                                                            let _e4971 = phi_29080_;
                                                            local_89 = _e4969;
                                                            if (_e4971 < _e4962) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4975 = local_15[_e4971][0u];
                                                                let _e4978 = local_15[_e4966][1u];
                                                                let _e4984 = clamp((_e4830 * ((_e4923 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4975, _e4978))), _e4839.xy, _e4839.zw);
                                                                let _e4987 = local_14[_e4971][0u];
                                                                let _e4990 = local_14[_e4966][1u];
                                                                let _e4996 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4984.x, _e4984.y, _e4797).xy, _e4797);
                                                                phi_29083_ = (_e4969 + ((_e4987 * _e4990) * _e4996));
                                                                phi_29080_ = (_e4971 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9947 = local_89;
                                                        phi_29077_ = _e9947;
                                                        phi_29074_ = (_e4966 + 1i);
                                                    }
                                                }
                                                let _e5002 = local_65;
                                                phi_29084_ = (_e5002 * select(0.0069444445f, 0.0625f, _e4926));
                                                break;
                                            }
                                        }
                                        let _e5005 = phi_29084_;
                                        phi_29088_ = _e5005;
                                        break;
                                    }
                                }
                                let _e5007 = phi_29088_;
                                phi_29106_ = _e5007;
                                break;
                            }
                        }
                        let _e5009 = phi_29106_;
                        phi_29169_ = (_e4468 * _e5009);
                    }
                    let _e5012 = phi_29169_;
                    let _e5013 = dot(_e2007, _e4447);
                    local_87 = (_e4415 + (((_e2899 * max(_e5013, 0f)) * _e5012) + (_e5012 * ((pow(max(dot(_e2007, normalize((_e4447 + _e2017))), 0f), _e2907) * _e2911) * step(0f, _e5013)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9914 = local_87;
                    phi_28741_ = _e9914;
                    phi_28737_ = (_e4417 + bitcast<u32>(1i));
                }
            }
            let _e9958 = local_90;
            phi_28739_ = _e9958;
        }
        let _e5031 = phi_28739_;
        phi_28743_ = _e2899;
        phi_28738_ = _e5031;
    } else {
        if _e355 {
            phi_27501_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e505.x > 0f) {
                let _e5036 = textureSampleGrad(global_31, global_11, _e503, _e501.xy, _e501.zw);
                phi_27501_ = (_e5036 * _e505.x);
            }
            let _e5039 = phi_27501_;
            phi_27515_ = _e5039;
            if (_e505.y > 0f) {
                let _e5044 = textureSampleGrad(global_31, global_11, _e499, _e497.xy, _e497.zw);
                phi_27515_ = (_e5039 + (_e5044 * _e505.y));
            }
            let _e5048 = phi_27515_;
            phi_27516_ = _e5048;
            if (_e505.z > 0f) {
                let _e5053 = textureSampleGrad(global_31, global_11, _e495, _e493.xy, _e493.zw);
                phi_27516_ = (_e5048 + (_e5053 * _e505.z));
            }
            let _e5057 = phi_27516_;
            phi_27517_ = _e5057;
        } else {
            let _e5058 = textureSample(global_31, global_11, _e351);
            phi_27517_ = _e5058;
        }
        let _e5060 = phi_27517_;
        let _e5063 = global_14.member_4[0u];
        let _e5066 = clamp((_e5063 * _e5060.z), 0f, 1f);
        let _e5069 = global_14.member_4[1u];
        let _e5072 = clamp((_e5069 * _e5060.y), 0.045f, 1f);
        phi_27706_ = _e5072;
        phi_27705_ = _e5066;
        if (_e949 > 0f) {
            phi_27706_ = mix(_e5072, max(_e947.x, 0.045f), _e949);
            phi_27705_ = mix(_e5066, _e947.y, _e949);
        }
        let _e5080 = phi_27706_;
        let _e5082 = phi_27705_;
        switch bitcast<i32>(0u) {
            default: {
                if ((_e1984 + _e1982) <= 0f) {
                    phi_28006_ = _e5080;
                    phi_28005_ = _e5082;
                    phi_28004_ = _e2802;
                    break;
                }
                let _e5091 = mix(1f, 0.2f, ((1f - _e5082) * clamp(((_e5080 - 0.5f) * 2.5f), 0f, 1f)));
                let _e5096 = (_e5080 * mix(1f, _e5091, (0.5f * _e1984)));
                phi_28006_ = clamp(mix(mix(mix(_e5096, min(_e5096, 0.3f), (_e1984 * 0.6f)), 0.03f, _e1980), 0.75f, _e1982), 0.045f, 1f);
                phi_28005_ = mix(mix(_e5082, 0f, _e1980), 0f, _e1982);
                phi_28004_ = ((_e2802 * mix(1f, _e5091, _e1984)) * mix(1f, 0.7f, _e1980));
                break;
            }
        }
        let _e5108 = phi_28006_;
        let _e5110 = phi_28005_;
        let _e5112 = phi_28004_;
        let _e5113 = (_e5108 * _e5108);
        let _e5115 = (_e5112 * (1f - _e5110));
        let _e5117 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e5112, vec3(_e5110));
        let _e5118 = (_e1998 > 0f);
        phi_28034_ = _e2007;
        if _e5118 {
            let _e5119 = dpdx(_e2015);
            let _e5120 = dpdy(_e2015);
            let _e5121 = cross(_e5119, _e5120);
            phi_28035_ = _e2007;
            if (dot(_e5121, _e5121) > 0.00000000000000000001f) {
                phi_28035_ = normalize(((normalize(_e5121) * select(1f, -1f, (dot(_e5121, _e2017) < 0f))) + (_e2007 - _e953)));
            }
            let _e5133 = phi_28035_;
            phi_28034_ = _e5133;
        }
        let _e5135 = phi_28034_;
        let _e5137 = max(dot(_e5135, _e2017), 0.0001f);
        let _e5140 = dot(_e5135, _e2011);
        let _e5141 = clamp(_e5140, 0f, 1f);
        let _e5143 = clamp(dot(_e5135, _e2019), 0f, 1f);
        let _e5145 = clamp(dot(_e2017, _e2019), 0f, 1f);
        phi_28039_ = _e5137;
        phi_28038_ = _e5145;
        if _e5118 {
            phi_28039_ = max(_e5137, 0.5f);
            phi_28038_ = max(_e5145, 0.5f);
        }
        let _e5149 = phi_28039_;
        let _e5151 = phi_28038_;
        let _e5154 = (vec3<f32>(1f, 1f, 1f) - _e5117);
        let _e5156 = (_e5117 + (_e5154 * pow((1f - _e5151), 5f)));
        let _e5157 = (_e5113 * _e5113);
        let _e5159 = (_e5157 - 1f);
        let _e5161 = (((_e5143 * _e5143) * _e5159) + 1f);
        let _e5166 = (1f - _e5157);
        let _e5169 = sqrt((((_e5149 * _e5149) * _e5166) + _e5157));
        let _e5188 = ((((((vec3<f32>(1f, 1f, 1f) - _e5156) * _e5115) * clamp(dot(_e2007, _e2011), 0f, 1f)) + (((_e5156 * ((_e5157 / ((3.1415927f * _e5161) * _e5161)) * (0.5f / max(((_e5141 * _e5169) + (_e5149 * sqrt((((_e5141 * _e5141) * _e5166) + _e5157)))), 0.00001f)))) * 3.1415927f) * _e5141)) * _e2809) * _e2800);
        phi_28169_ = _e5188;
        if _e5118 {
            phi_28169_ = (_e5188 + (((((_e5115 * _e2809) * _e2800) * _e1998) * clamp(-(_e5140), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e2017), _e2011), 0f, 1f), 3f)))));
        }
        let _e5204 = phi_28169_;
        let _e5207 = global.member_29[0u];
        let _e5208 = (_e5207 > 0.5f);
        if _e5208 {
            let _e5213 = textureSample(global_12, global_13, (((vec2<f32>(_e5149, _e5108) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e5216 = global.member_29;
            let _e5223 = ((_e5216.z * _e2007.x) - (_e5216.w * _e2007.z));
            let _e5227 = ((_e5216.w * _e2007.x) + (_e5216.z * _e2007.z));
            let _e5231 = (1.092548f * _e5223);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e2007.y), (0.488603f * _e5227), (0.488603f * _e5223), (_e5231 * _e2007.y), ((1.092548f * _e2007.y) * _e5227), (0.315392f * (((3f * _e5227) * _e5227) - 1f)), (_e5231 * _e5227), (0.546274f * ((_e5223 * _e5223) - (_e2007.y * _e2007.y))));
            phi_28072_ = vec3<f32>(0f, 0f, 0f);
            phi_28071_ = 0i;
            loop {
                let _e5246 = phi_28072_;
                let _e5248 = phi_28071_;
                local_66 = _e5246;
                if (_e5248 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5252 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e5248, 0i)), 0i);
                    let _e5255 = local_13[_e5248];
                    phi_28072_ = (_e5246 + (_e5252.xyz * _e5255));
                    phi_28071_ = (_e5248 + 1i);
                }
            }
            let _e5260 = local_66;
            let _e5264 = global.member_29[1u];
            let _e5267 = reflect(-(_e2017), _e5135);
            let _e5284 = vec2<f32>(((atan2(((_e5216.z * _e5267.x) - (_e5216.w * _e5267.z)), -(((_e5216.w * _e5267.x) + (_e5216.z * _e5267.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5267.y, -1f, 1f)) * 0.31830987f));
            let _e5285 = (_e5108 * 5f);
            let _e5287 = min(i32(_e5285), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5289 = local_11[_e5287];
            let _e5293 = ((_e5284 * vec2<f32>(_e5289.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5294 = floor(_e5293);
            let _e5295 = (_e5293 - _e5294);
            let _e5297 = i32(_e5294.x);
            let _e5299 = i32(_e5294.y);
            phi_28075_ = _e5297;
            if (_e5297 < 0i) {
                phi_28075_ = (_e5297 + _e5289.z);
            }
            let _e5304 = phi_28075_;
            phi_28076_ = _e5304;
            if (_e5304 >= _e5289.z) {
                phi_28076_ = (_e5304 - _e5289.z);
            }
            let _e5309 = phi_28076_;
            let _e5310 = (_e5309 + 1i);
            let _e5312 = select(_e5310, 0i, (_e5310 == _e5289.z));
            let _e5316 = min((_e5299 + 1i), (_e5289.w - 1i));
            let _e5317 = max(_e5299, 0i);
            let _e5318 = _e5289.xy;
            let _e5321 = textureLoad(global_10, (_e5318 + vec2<i32>(_e5309, _e5317)), 0i);
            let _e5325 = textureLoad(global_10, (_e5318 + vec2<i32>(_e5312, _e5317)), 0i);
            let _e5329 = textureLoad(global_10, (_e5318 + vec2<i32>(_e5309, _e5316)), 0i);
            let _e5333 = textureLoad(global_10, (_e5318 + vec2<i32>(_e5312, _e5316)), 0i);
            let _e5336 = vec3(_e5295.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5344 = local_12[(_e5287 + 1i)];
            let _e5348 = ((_e5284 * vec2<f32>(_e5344.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5349 = floor(_e5348);
            let _e5350 = (_e5348 - _e5349);
            let _e5352 = i32(_e5349.x);
            let _e5354 = i32(_e5349.y);
            phi_28082_ = _e5352;
            if (_e5352 < 0i) {
                phi_28082_ = (_e5352 + _e5344.z);
            }
            let _e5359 = phi_28082_;
            phi_28083_ = _e5359;
            if (_e5359 >= _e5344.z) {
                phi_28083_ = (_e5359 - _e5344.z);
            }
            let _e5364 = phi_28083_;
            let _e5365 = (_e5364 + 1i);
            let _e5367 = select(_e5365, 0i, (_e5365 == _e5344.z));
            let _e5371 = min((_e5354 + 1i), (_e5344.w - 1i));
            let _e5372 = max(_e5354, 0i);
            let _e5373 = _e5344.xy;
            let _e5376 = textureLoad(global_10, (_e5373 + vec2<i32>(_e5364, _e5372)), 0i);
            let _e5380 = textureLoad(global_10, (_e5373 + vec2<i32>(_e5367, _e5372)), 0i);
            let _e5384 = textureLoad(global_10, (_e5373 + vec2<i32>(_e5364, _e5371)), 0i);
            let _e5388 = textureLoad(global_10, (_e5373 + vec2<i32>(_e5367, _e5371)), 0i);
            let _e5391 = vec3(_e5350.x);
            phi_28126_ = (max(_e5260, vec3<f32>(0f, 0f, 0f)) * _e5264);
            phi_28114_ = _e5213.xy;
            phi_28090_ = (mix(mix(mix(_e5321.xyz, _e5325.xyz, _e5336), mix(_e5329.xyz, _e5333.xyz, _e5336), vec3(_e5295.y)), mix(mix(_e5376.xyz, _e5380.xyz, _e5391), mix(_e5384.xyz, _e5388.xyz, _e5391), vec3(_e5350.y)), vec3((_e5285 - f32(_e5287)))) * _e5264);
        } else {
            let _e5403 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e5108) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e5416 = global.member_9;
            let _e5417 = _e5416.xyz;
            let _e5419 = global.member_8;
            let _e5420 = _e5419.xyz;
            let _e5428 = global.member_8[3u];
            let _e5429 = (mix(_e5417, _e5420, vec3(((_e2007.y * 0.5f) + 0.5f))) * _e5428);
            phi_28126_ = _e5429;
            phi_28114_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e5403.x * _e5403.x), exp2((-9.28f * _e5149))) * _e5403.x) + _e5403.y)) + _e5403.zw);
            phi_28090_ = mix((mix(_e5417, _e5420, vec3(((reflect(-(_e2017), _e5135).y * 0.5f) + 0.5f))) * _e5428), _e5429, vec3(_e5108));
        }
        let _e5441 = phi_28126_;
        let _e5443 = phi_28114_;
        let _e5445 = phi_28090_;
        phi_5990_ = _e2810;
        if _e2810 {
            let _e5448 = global.member_33[2u];
            phi_5990_ = (_e5448 > 0.5f);
        }
        let _e5451 = phi_5990_;
        phi_28135_ = _e5445;
        if _e5451 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5454 = global.member_31;
                    let _e5455 = _e5454.xyz;
                    let _e5458 = global.member_33[0u];
                    let _e5463 = global.member_31[3u];
                    let _e5472 = global.member_32[1u];
                    let _e5478 = global.member_32[0u];
                    let _e5481 = (((_e5478 * (1f - smoothstep((_e5458 * 0.5f), _e5458, abs((dot(_e5455, _e2015) - _e5463))))) * smoothstep(0.5f, 0.9f, dot(_e2022, _e5455))) * (1f - smoothstep((_e5472 * 0.5f), _e5472, _e5108)));
                    if (_e5481 <= 0f) {
                        phi_28111_ = _e5445;
                        break;
                    }
                    let _e5488 = global.member_32[3u];
                    let _e5490 = (_e2015 + ((_e2007 - (_e5455 * dot(_e2007, _e5455))) * _e5488));
                    let _e5492 = global.member_30;
                    let _e5497 = (_e5492 * vec4<f32>(_e5490.x, _e5490.y, _e5490.z, 1f));
                    let _e5509 = global.member_32[2u];
                    phi_28110_ = 0f;
                    phi_28109_ = vec3<f32>(0f, 0f, 0f);
                    phi_28108_ = 0i;
                    loop {
                        let _e5512 = phi_28110_;
                        let _e5514 = phi_28109_;
                        let _e5516 = phi_28108_;
                        local_67 = _e5514;
                        local_68 = _e5512;
                        if (_e5516 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e5518 = f32(_e5516);
                            let _e5523 = (_e5518 * 2.3999631f);
                            let _e5527 = global.member_33[1u];
                            let _e5532 = ((((vec2<f32>(_e5497.x, -(_e5497.y)) / vec2(_e5497.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e5523) * _e5527), sin(_e5523)) * (sqrt(((_e5518 + 0.5f) * 0.083333336f)) * (_e5509 * _e5108))));
                            let _e5534 = min(_e5532, (vec2<f32>(1f, 1f) - _e5532));
                            let _e5538 = smoothstep(0f, 0.04f, min(_e5534.x, _e5534.y));
                            let _e5540 = textureSampleLevel(global_26, global_11, clamp(_e5532, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e5541 = _e5540.xyz;
                            phi_28110_ = (_e5512 + (_e5540.w * _e5538));
                            phi_28109_ = (_e5514 + ((_e5541 / (vec3<f32>(1f, 1f, 1f) - min(_e5541, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e5538));
                            phi_28108_ = (_e5516 + 1i);
                        }
                    }
                    let _e5552 = local_67;
                    let _e5555 = local_68;
                    phi_28111_ = mix(_e5445, ((_e5552 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e5445 * (1f - (_e5555 * 0.083333336f)))), vec3(_e5481));
                    break;
                }
            }
            let _e5563 = phi_28111_;
            phi_28135_ = _e5563;
        }
        let _e5565 = phi_28135_;
        let _e5570 = ((_e5117 * _e5443.x) + vec3(_e5443.y));
        let _e5572 = ((vec3<f32>(1f, 1f, 1f) - _e5570) * _e5115);
        let _e5577 = (_e5204 + (((_e5572 * _e5441) + (_e5570 * _e5565)) * _e2896));
        let _e5580 = global.member_34[0u];
        let _e5583 = global.member_34[1u];
        phi_28664_ = _e5577;
        if ((_e5580 + _e5583) > 0.5f) {
            if (_e5583 > 0.5f) {
                phi_28176_ = _e5441;
                phi_28175_ = 0i;
                loop {
                    let _e5590 = phi_28176_;
                    let _e5592 = phi_28175_;
                    local_91 = _e5590;
                    if (_e5592 < i32(_e5583)) {
                        let _e5595 = (8i * (i32(_e5580) + _e5592));
                        let _e5599 = global_5.member[(_e5595 + 3i)];
                        let _e5600 = bitcast<vec4<f32>>(_e5599);
                        let _e5603 = global_5.member[_e5595];
                        let _e5604 = bitcast<vec4<f32>>(_e5603);
                        let _e5608 = global_5.member[(_e5595 + 1i)];
                        let _e5609 = bitcast<vec4<f32>>(_e5608);
                        let _e5613 = global_5.member[(_e5595 + 2i)];
                        let _e5614 = bitcast<vec4<f32>>(_e5613);
                        let _e5615 = _e5604.xyz;
                        let _e5619 = _e5609.xyz;
                        let _e5623 = _e5614.xyz;
                        let _e5627 = vec3<f32>((dot(_e5615, _e2015) + _e5604.w), (dot(_e5619, _e2015) + _e5609.w), (dot(_e5623, _e2015) + _e5614.w));
                        let _e5628 = _e5600.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5632 = (_e5628 - abs(_e5627));
                                let _e5637 = min(_e5632.x, min(_e5632.y, _e5632.z));
                                if (_e5637 <= 0f) {
                                    phi_28706_ = 0f;
                                    break;
                                }
                                if (_e5600.w <= 0f) {
                                    phi_28706_ = 1f;
                                    break;
                                }
                                let _e5641 = min((_e5637 / _e5600.w), 1f);
                                phi_28706_ = ((_e5641 * _e5641) * (3f - (2f * _e5641)));
                                break;
                            }
                        }
                        let _e5647 = phi_28706_;
                        if (_e5647 <= 0f) {
                            phi_29232_ = _e5590;
                            continue;
                        }
                        let _e5652 = global_5.member[(_e5595 + 4i)];
                        let _e5654 = bitcast<vec4<f32>>(_e5652).xyz;
                        let _e5658 = global_5.member[(_e5595 + 5i)];
                        let _e5659 = bitcast<vec4<f32>>(_e5658);
                        let _e5664 = global_5.member[(_e5595 + 6i)][0u];
                        let _e5665 = bitcast<i32>(_e5664);
                        let _e5666 = dot(_e5615, _e2007);
                        let _e5667 = dot(_e5619, _e2007);
                        let _e5668 = dot(_e5623, _e2007);
                        let _e5669 = vec3<f32>(_e5666, _e5667, _e5668);
                        let _e5675 = ((_e2015 + (_e2007 * _e5659.x)) + (_e2017 * _e5659.y));
                        let _e5690 = clamp(((((vec3<f32>((dot(_e5615, _e5675) + _e5604.w), (dot(_e5619, _e5675) + _e5609.w), (dot(_e5623, _e5675) + _e5614.w)) + _e5628) / max((_e5628 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5654) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5654 - vec3<f32>(1f, 1f, 1f)));
                        let _e5691 = vec3<i32>(_e5654);
                        let _e5695 = min(vec3<i32>(_e5690), max((_e5691 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5697 = (_e5690 - vec3<f32>(_e5695));
                        let _e5698 = (0.488603f * _e5667);
                        let _e5699 = (0.488603f * _e5668);
                        let _e5700 = (0.488603f * _e5666);
                        let _e5701 = (1.092548f * _e5666);
                        let _e5702 = (_e5701 * _e5667);
                        let _e5704 = ((1.092548f * _e5667) * _e5668);
                        let _e5708 = (0.315392f * (((3f * _e5668) * _e5668) - 1f));
                        let _e5709 = (_e5701 * _e5668);
                        let _e5713 = (0.546274f * ((_e5666 * _e5666) - (_e5667 * _e5667)));
                        let _e5714 = (_e5691 - vec3<i32>(1i, 1i, 1i));
                        let _e5715 = min(_e5695, _e5714);
                        let _e5726 = (_e5665 + ((_e5715.x + (_e5691.x * (_e5715.y + (_e5691.y * _e5715.z)))) * 4i));
                        let _e5727 = (vec3<f32>(1f, 1f, 1f) - _e5697);
                        let _e5734 = ((((((vec3<f32>(_e5715) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5654) * _e5628) * 2f) - _e5628) - _e5627);
                        let _e5740 = (dot((_e5734 * inverseSqrt(max(dot(_e5734, _e5734), 0.0000000001f))), _e5669) + 1f);
                        let _e5743 = (_e5727.x * _e5727.y);
                        let _e5750 = (_e5726 + 3i);
                        let _e5754 = global_5.member[_e5750][1u];
                        let _e5759 = (((_e5743 * _e5727.z) * ((0.25f * (_e5740 * _e5740)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5754).y > 0.5f)));
                        let _e5762 = global_5.member[_e5726];
                        let _e5766 = global_5.member[(_e5726 + 1i)];
                        let _e5770 = global_5.member[(_e5726 + 2i)];
                        let _e5773 = global_5.member[_e5750];
                        let _e5775 = unpack2x16float(_e5762.x);
                        let _e5777 = unpack2x16float(_e5762.y);
                        let _e5779 = unpack2x16float(_e5762.z);
                        let _e5781 = unpack2x16float(_e5762.w);
                        let _e5783 = unpack2x16float(_e5766.x);
                        let _e5785 = unpack2x16float(_e5766.y);
                        let _e5787 = unpack2x16float(_e5766.z);
                        let _e5789 = unpack2x16float(_e5766.w);
                        let _e5791 = unpack2x16float(_e5770.x);
                        let _e5793 = unpack2x16float(_e5770.y);
                        let _e5795 = unpack2x16float(_e5770.z);
                        let _e5797 = unpack2x16float(_e5770.w);
                        let _e5799 = unpack2x16float(_e5773.x);
                        let _e5855 = ((((((((((vec3<f32>(_e5775.x, _e5775.y, _e5777.x) * 0.282095f) + (vec3<f32>(_e5777.y, _e5779.x, _e5779.y) * _e5698)) + (vec3<f32>(_e5781.x, _e5781.y, _e5783.x) * _e5699)) + (vec3<f32>(_e5783.y, _e5785.x, _e5785.y) * _e5700)) + (vec3<f32>(_e5787.x, _e5787.y, _e5789.x) * _e5702)) + (vec3<f32>(_e5789.y, _e5791.x, _e5791.y) * _e5704)) + (vec3<f32>(_e5793.x, _e5793.y, _e5795.x) * _e5708)) + (vec3<f32>(_e5795.y, _e5797.x, _e5797.y) * _e5709)) + (vec3<f32>(_e5799.x, _e5799.y, unpack2x16float(_e5773.y).x) * _e5713)) * _e5759);
                        let _e5861 = min((_e5695 + vec3<i32>(1i, 0i, 0i)), _e5714);
                        let _e5870 = (_e5665 + ((_e5861.x + (_e5691.x * (_e5861.y + (_e5691.y * _e5861.z)))) * 4i));
                        let _e5877 = ((((((vec3<f32>(_e5861) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5654) * _e5628) * 2f) - _e5628) - _e5627);
                        let _e5883 = (dot((_e5877 * inverseSqrt(max(dot(_e5877, _e5877), 0.0000000001f))), _e5669) + 1f);
                        let _e5885 = (_e5697.x * _e5727.y);
                        let _e5891 = (_e5870 + 3i);
                        let _e5895 = global_5.member[_e5891][1u];
                        let _e5900 = (((_e5885 * _e5727.z) * ((0.25f * (_e5883 * _e5883)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5895).y > 0.5f)));
                        let _e5903 = global_5.member[_e5870];
                        let _e5907 = global_5.member[(_e5870 + 1i)];
                        let _e5911 = global_5.member[(_e5870 + 2i)];
                        let _e5914 = global_5.member[_e5891];
                        let _e5916 = unpack2x16float(_e5903.x);
                        let _e5918 = unpack2x16float(_e5903.y);
                        let _e5920 = unpack2x16float(_e5903.z);
                        let _e5922 = unpack2x16float(_e5903.w);
                        let _e5924 = unpack2x16float(_e5907.x);
                        let _e5926 = unpack2x16float(_e5907.y);
                        let _e5928 = unpack2x16float(_e5907.z);
                        let _e5930 = unpack2x16float(_e5907.w);
                        let _e5932 = unpack2x16float(_e5911.x);
                        let _e5934 = unpack2x16float(_e5911.y);
                        let _e5936 = unpack2x16float(_e5911.z);
                        let _e5938 = unpack2x16float(_e5911.w);
                        let _e5940 = unpack2x16float(_e5914.x);
                        let _e5996 = ((((((((((vec3<f32>(_e5916.x, _e5916.y, _e5918.x) * 0.282095f) + (vec3<f32>(_e5918.y, _e5920.x, _e5920.y) * _e5698)) + (vec3<f32>(_e5922.x, _e5922.y, _e5924.x) * _e5699)) + (vec3<f32>(_e5924.y, _e5926.x, _e5926.y) * _e5700)) + (vec3<f32>(_e5928.x, _e5928.y, _e5930.x) * _e5702)) + (vec3<f32>(_e5930.y, _e5932.x, _e5932.y) * _e5704)) + (vec3<f32>(_e5934.x, _e5934.y, _e5936.x) * _e5708)) + (vec3<f32>(_e5936.y, _e5938.x, _e5938.y) * _e5709)) + (vec3<f32>(_e5940.x, _e5940.y, unpack2x16float(_e5914.y).x) * _e5713)) * _e5900);
                        let _e6003 = min((_e5695 + vec3<i32>(0i, 1i, 0i)), _e5714);
                        let _e6012 = (_e5665 + ((_e6003.x + (_e5691.x * (_e6003.y + (_e5691.y * _e6003.z)))) * 4i));
                        let _e6019 = ((((((vec3<f32>(_e6003) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5654) * _e5628) * 2f) - _e5628) - _e5627);
                        let _e6025 = (dot((_e6019 * inverseSqrt(max(dot(_e6019, _e6019), 0.0000000001f))), _e5669) + 1f);
                        let _e6027 = (_e5727.x * _e5697.y);
                        let _e6033 = (_e6012 + 3i);
                        let _e6037 = global_5.member[_e6033][1u];
                        let _e6042 = (((_e6027 * _e5727.z) * ((0.25f * (_e6025 * _e6025)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6037).y > 0.5f)));
                        let _e6045 = global_5.member[_e6012];
                        let _e6049 = global_5.member[(_e6012 + 1i)];
                        let _e6053 = global_5.member[(_e6012 + 2i)];
                        let _e6056 = global_5.member[_e6033];
                        let _e6058 = unpack2x16float(_e6045.x);
                        let _e6060 = unpack2x16float(_e6045.y);
                        let _e6062 = unpack2x16float(_e6045.z);
                        let _e6064 = unpack2x16float(_e6045.w);
                        let _e6066 = unpack2x16float(_e6049.x);
                        let _e6068 = unpack2x16float(_e6049.y);
                        let _e6070 = unpack2x16float(_e6049.z);
                        let _e6072 = unpack2x16float(_e6049.w);
                        let _e6074 = unpack2x16float(_e6053.x);
                        let _e6076 = unpack2x16float(_e6053.y);
                        let _e6078 = unpack2x16float(_e6053.z);
                        let _e6080 = unpack2x16float(_e6053.w);
                        let _e6082 = unpack2x16float(_e6056.x);
                        let _e6138 = ((((((((((vec3<f32>(_e6058.x, _e6058.y, _e6060.x) * 0.282095f) + (vec3<f32>(_e6060.y, _e6062.x, _e6062.y) * _e5698)) + (vec3<f32>(_e6064.x, _e6064.y, _e6066.x) * _e5699)) + (vec3<f32>(_e6066.y, _e6068.x, _e6068.y) * _e5700)) + (vec3<f32>(_e6070.x, _e6070.y, _e6072.x) * _e5702)) + (vec3<f32>(_e6072.y, _e6074.x, _e6074.y) * _e5704)) + (vec3<f32>(_e6076.x, _e6076.y, _e6078.x) * _e5708)) + (vec3<f32>(_e6078.y, _e6080.x, _e6080.y) * _e5709)) + (vec3<f32>(_e6082.x, _e6082.y, unpack2x16float(_e6056.y).x) * _e5713)) * _e6042);
                        let _e6145 = min((_e5695 + vec3<i32>(1i, 1i, 0i)), _e5714);
                        let _e6154 = (_e5665 + ((_e6145.x + (_e5691.x * (_e6145.y + (_e5691.y * _e6145.z)))) * 4i));
                        let _e6161 = ((((((vec3<f32>(_e6145) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5654) * _e5628) * 2f) - _e5628) - _e5627);
                        let _e6167 = (dot((_e6161 * inverseSqrt(max(dot(_e6161, _e6161), 0.0000000001f))), _e5669) + 1f);
                        let _e6168 = (_e5697.x * _e5697.y);
                        let _e6174 = (_e6154 + 3i);
                        let _e6178 = global_5.member[_e6174][1u];
                        let _e6183 = (((_e6168 * _e5727.z) * ((0.25f * (_e6167 * _e6167)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6178).y > 0.5f)));
                        let _e6186 = global_5.member[_e6154];
                        let _e6190 = global_5.member[(_e6154 + 1i)];
                        let _e6194 = global_5.member[(_e6154 + 2i)];
                        let _e6197 = global_5.member[_e6174];
                        let _e6199 = unpack2x16float(_e6186.x);
                        let _e6201 = unpack2x16float(_e6186.y);
                        let _e6203 = unpack2x16float(_e6186.z);
                        let _e6205 = unpack2x16float(_e6186.w);
                        let _e6207 = unpack2x16float(_e6190.x);
                        let _e6209 = unpack2x16float(_e6190.y);
                        let _e6211 = unpack2x16float(_e6190.z);
                        let _e6213 = unpack2x16float(_e6190.w);
                        let _e6215 = unpack2x16float(_e6194.x);
                        let _e6217 = unpack2x16float(_e6194.y);
                        let _e6219 = unpack2x16float(_e6194.z);
                        let _e6221 = unpack2x16float(_e6194.w);
                        let _e6223 = unpack2x16float(_e6197.x);
                        let _e6279 = ((((((((((vec3<f32>(_e6199.x, _e6199.y, _e6201.x) * 0.282095f) + (vec3<f32>(_e6201.y, _e6203.x, _e6203.y) * _e5698)) + (vec3<f32>(_e6205.x, _e6205.y, _e6207.x) * _e5699)) + (vec3<f32>(_e6207.y, _e6209.x, _e6209.y) * _e5700)) + (vec3<f32>(_e6211.x, _e6211.y, _e6213.x) * _e5702)) + (vec3<f32>(_e6213.y, _e6215.x, _e6215.y) * _e5704)) + (vec3<f32>(_e6217.x, _e6217.y, _e6219.x) * _e5708)) + (vec3<f32>(_e6219.y, _e6221.x, _e6221.y) * _e5709)) + (vec3<f32>(_e6223.x, _e6223.y, unpack2x16float(_e6197.y).x) * _e5713)) * _e6183);
                        let _e6286 = min((_e5695 + vec3<i32>(0i, 0i, 1i)), _e5714);
                        let _e6295 = (_e5665 + ((_e6286.x + (_e5691.x * (_e6286.y + (_e5691.y * _e6286.z)))) * 4i));
                        let _e6302 = ((((((vec3<f32>(_e6286) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5654) * _e5628) * 2f) - _e5628) - _e5627);
                        let _e6308 = (dot((_e6302 * inverseSqrt(max(dot(_e6302, _e6302), 0.0000000001f))), _e5669) + 1f);
                        let _e6315 = (_e6295 + 3i);
                        let _e6319 = global_5.member[_e6315][1u];
                        let _e6324 = (((_e5743 * _e5697.z) * ((0.25f * (_e6308 * _e6308)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6319).y > 0.5f)));
                        let _e6327 = global_5.member[_e6295];
                        let _e6331 = global_5.member[(_e6295 + 1i)];
                        let _e6335 = global_5.member[(_e6295 + 2i)];
                        let _e6338 = global_5.member[_e6315];
                        let _e6340 = unpack2x16float(_e6327.x);
                        let _e6342 = unpack2x16float(_e6327.y);
                        let _e6344 = unpack2x16float(_e6327.z);
                        let _e6346 = unpack2x16float(_e6327.w);
                        let _e6348 = unpack2x16float(_e6331.x);
                        let _e6350 = unpack2x16float(_e6331.y);
                        let _e6352 = unpack2x16float(_e6331.z);
                        let _e6354 = unpack2x16float(_e6331.w);
                        let _e6356 = unpack2x16float(_e6335.x);
                        let _e6358 = unpack2x16float(_e6335.y);
                        let _e6360 = unpack2x16float(_e6335.z);
                        let _e6362 = unpack2x16float(_e6335.w);
                        let _e6364 = unpack2x16float(_e6338.x);
                        let _e6420 = ((((((((((vec3<f32>(_e6340.x, _e6340.y, _e6342.x) * 0.282095f) + (vec3<f32>(_e6342.y, _e6344.x, _e6344.y) * _e5698)) + (vec3<f32>(_e6346.x, _e6346.y, _e6348.x) * _e5699)) + (vec3<f32>(_e6348.y, _e6350.x, _e6350.y) * _e5700)) + (vec3<f32>(_e6352.x, _e6352.y, _e6354.x) * _e5702)) + (vec3<f32>(_e6354.y, _e6356.x, _e6356.y) * _e5704)) + (vec3<f32>(_e6358.x, _e6358.y, _e6360.x) * _e5708)) + (vec3<f32>(_e6360.y, _e6362.x, _e6362.y) * _e5709)) + (vec3<f32>(_e6364.x, _e6364.y, unpack2x16float(_e6338.y).x) * _e5713)) * _e6324);
                        let _e6427 = min((_e5695 + vec3<i32>(1i, 0i, 1i)), _e5714);
                        let _e6436 = (_e5665 + ((_e6427.x + (_e5691.x * (_e6427.y + (_e5691.y * _e6427.z)))) * 4i));
                        let _e6443 = ((((((vec3<f32>(_e6427) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5654) * _e5628) * 2f) - _e5628) - _e5627);
                        let _e6449 = (dot((_e6443 * inverseSqrt(max(dot(_e6443, _e6443), 0.0000000001f))), _e5669) + 1f);
                        let _e6455 = (_e6436 + 3i);
                        let _e6459 = global_5.member[_e6455][1u];
                        let _e6464 = (((_e5885 * _e5697.z) * ((0.25f * (_e6449 * _e6449)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6459).y > 0.5f)));
                        let _e6467 = global_5.member[_e6436];
                        let _e6471 = global_5.member[(_e6436 + 1i)];
                        let _e6475 = global_5.member[(_e6436 + 2i)];
                        let _e6478 = global_5.member[_e6455];
                        let _e6480 = unpack2x16float(_e6467.x);
                        let _e6482 = unpack2x16float(_e6467.y);
                        let _e6484 = unpack2x16float(_e6467.z);
                        let _e6486 = unpack2x16float(_e6467.w);
                        let _e6488 = unpack2x16float(_e6471.x);
                        let _e6490 = unpack2x16float(_e6471.y);
                        let _e6492 = unpack2x16float(_e6471.z);
                        let _e6494 = unpack2x16float(_e6471.w);
                        let _e6496 = unpack2x16float(_e6475.x);
                        let _e6498 = unpack2x16float(_e6475.y);
                        let _e6500 = unpack2x16float(_e6475.z);
                        let _e6502 = unpack2x16float(_e6475.w);
                        let _e6504 = unpack2x16float(_e6478.x);
                        let _e6560 = ((((((((((vec3<f32>(_e6480.x, _e6480.y, _e6482.x) * 0.282095f) + (vec3<f32>(_e6482.y, _e6484.x, _e6484.y) * _e5698)) + (vec3<f32>(_e6486.x, _e6486.y, _e6488.x) * _e5699)) + (vec3<f32>(_e6488.y, _e6490.x, _e6490.y) * _e5700)) + (vec3<f32>(_e6492.x, _e6492.y, _e6494.x) * _e5702)) + (vec3<f32>(_e6494.y, _e6496.x, _e6496.y) * _e5704)) + (vec3<f32>(_e6498.x, _e6498.y, _e6500.x) * _e5708)) + (vec3<f32>(_e6500.y, _e6502.x, _e6502.y) * _e5709)) + (vec3<f32>(_e6504.x, _e6504.y, unpack2x16float(_e6478.y).x) * _e5713)) * _e6464);
                        let _e6567 = min((_e5695 + vec3<i32>(0i, 1i, 1i)), _e5714);
                        let _e6576 = (_e5665 + ((_e6567.x + (_e5691.x * (_e6567.y + (_e5691.y * _e6567.z)))) * 4i));
                        let _e6583 = ((((((vec3<f32>(_e6567) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5654) * _e5628) * 2f) - _e5628) - _e5627);
                        let _e6589 = (dot((_e6583 * inverseSqrt(max(dot(_e6583, _e6583), 0.0000000001f))), _e5669) + 1f);
                        let _e6595 = (_e6576 + 3i);
                        let _e6599 = global_5.member[_e6595][1u];
                        let _e6604 = (((_e6027 * _e5697.z) * ((0.25f * (_e6589 * _e6589)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6599).y > 0.5f)));
                        let _e6607 = global_5.member[_e6576];
                        let _e6611 = global_5.member[(_e6576 + 1i)];
                        let _e6615 = global_5.member[(_e6576 + 2i)];
                        let _e6618 = global_5.member[_e6595];
                        let _e6620 = unpack2x16float(_e6607.x);
                        let _e6622 = unpack2x16float(_e6607.y);
                        let _e6624 = unpack2x16float(_e6607.z);
                        let _e6626 = unpack2x16float(_e6607.w);
                        let _e6628 = unpack2x16float(_e6611.x);
                        let _e6630 = unpack2x16float(_e6611.y);
                        let _e6632 = unpack2x16float(_e6611.z);
                        let _e6634 = unpack2x16float(_e6611.w);
                        let _e6636 = unpack2x16float(_e6615.x);
                        let _e6638 = unpack2x16float(_e6615.y);
                        let _e6640 = unpack2x16float(_e6615.z);
                        let _e6642 = unpack2x16float(_e6615.w);
                        let _e6644 = unpack2x16float(_e6618.x);
                        let _e6700 = ((((((((((vec3<f32>(_e6620.x, _e6620.y, _e6622.x) * 0.282095f) + (vec3<f32>(_e6622.y, _e6624.x, _e6624.y) * _e5698)) + (vec3<f32>(_e6626.x, _e6626.y, _e6628.x) * _e5699)) + (vec3<f32>(_e6628.y, _e6630.x, _e6630.y) * _e5700)) + (vec3<f32>(_e6632.x, _e6632.y, _e6634.x) * _e5702)) + (vec3<f32>(_e6634.y, _e6636.x, _e6636.y) * _e5704)) + (vec3<f32>(_e6638.x, _e6638.y, _e6640.x) * _e5708)) + (vec3<f32>(_e6640.y, _e6642.x, _e6642.y) * _e5709)) + (vec3<f32>(_e6644.x, _e6644.y, unpack2x16float(_e6618.y).x) * _e5713)) * _e6604);
                        let _e6707 = min((_e5695 + vec3<i32>(1i, 1i, 1i)), _e5714);
                        let _e6716 = (_e5665 + ((_e6707.x + (_e5691.x * (_e6707.y + (_e5691.y * _e6707.z)))) * 4i));
                        let _e6723 = ((((((vec3<f32>(_e6707) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5654) * _e5628) * 2f) - _e5628) - _e5627);
                        let _e6729 = (dot((_e6723 * inverseSqrt(max(dot(_e6723, _e6723), 0.0000000001f))), _e5669) + 1f);
                        let _e6735 = (_e6716 + 3i);
                        let _e6739 = global_5.member[_e6735][1u];
                        let _e6744 = (((_e6168 * _e5697.z) * ((0.25f * (_e6729 * _e6729)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6739).y > 0.5f)));
                        let _e6747 = global_5.member[_e6716];
                        let _e6751 = global_5.member[(_e6716 + 1i)];
                        let _e6755 = global_5.member[(_e6716 + 2i)];
                        let _e6758 = global_5.member[_e6735];
                        let _e6760 = unpack2x16float(_e6747.x);
                        let _e6762 = unpack2x16float(_e6747.y);
                        let _e6764 = unpack2x16float(_e6747.z);
                        let _e6766 = unpack2x16float(_e6747.w);
                        let _e6768 = unpack2x16float(_e6751.x);
                        let _e6770 = unpack2x16float(_e6751.y);
                        let _e6772 = unpack2x16float(_e6751.z);
                        let _e6774 = unpack2x16float(_e6751.w);
                        let _e6776 = unpack2x16float(_e6755.x);
                        let _e6778 = unpack2x16float(_e6755.y);
                        let _e6780 = unpack2x16float(_e6755.z);
                        let _e6782 = unpack2x16float(_e6755.w);
                        let _e6784 = unpack2x16float(_e6758.x);
                        let _e6840 = ((((((((((vec3<f32>(_e6760.x, _e6760.y, _e6762.x) * 0.282095f) + (vec3<f32>(_e6762.y, _e6764.x, _e6764.y) * _e5698)) + (vec3<f32>(_e6766.x, _e6766.y, _e6768.x) * _e5699)) + (vec3<f32>(_e6768.y, _e6770.x, _e6770.y) * _e5700)) + (vec3<f32>(_e6772.x, _e6772.y, _e6774.x) * _e5702)) + (vec3<f32>(_e6774.y, _e6776.x, _e6776.y) * _e5704)) + (vec3<f32>(_e6778.x, _e6778.y, _e6780.x) * _e5708)) + (vec3<f32>(_e6780.y, _e6782.x, _e6782.y) * _e5709)) + (vec3<f32>(_e6784.x, _e6784.y, unpack2x16float(_e6758.y).x) * _e5713)) * _e6744);
                        let _e6845 = (((((((vec4<f32>(_e5855.x, _e5855.y, _e5855.z, _e5759) + vec4<f32>(_e5996.x, _e5996.y, _e5996.z, _e5900)) + vec4<f32>(_e6138.x, _e6138.y, _e6138.z, _e6042)) + vec4<f32>(_e6279.x, _e6279.y, _e6279.z, _e6183)) + vec4<f32>(_e6420.x, _e6420.y, _e6420.z, _e6324)) + vec4<f32>(_e6560.x, _e6560.y, _e6560.z, _e6464)) + vec4<f32>(_e6700.x, _e6700.y, _e6700.z, _e6604)) + vec4<f32>(_e6840.x, _e6840.y, _e6840.z, _e6744));
                        phi_29233_ = _e5590;
                        if (_e6845.w > 0.00001f) {
                            phi_29233_ = mix(_e5590, ((max(_e6845.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6845.w)) * _e5659.z), vec3(_e5647));
                        }
                        let _e6857 = phi_29233_;
                        phi_29232_ = _e6857;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6859 = phi_29232_;
                        phi_28176_ = _e6859;
                        phi_28175_ = (_e5592 + 1i);
                    }
                }
                let _e9998 = local_91;
                phi_28177_ = _e9998;
            } else {
                phi_28177_ = _e5441;
            }
            let _e6862 = phi_28177_;
            phi_28405_ = _e5565;
            if (_e5580 > 0.5f) {
                if _e5208 {
                    let _e6865 = reflect(-(_e2017), _e5135);
                    let _e6867 = global.member_29;
                    let _e6886 = vec2<f32>(((atan2(((_e6867.z * _e6865.x) - (_e6867.w * _e6865.z)), -(((_e6867.w * _e6865.x) + (_e6867.z * _e6865.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6865.y, -1f, 1f)) * 0.31830987f));
                    let _e6887 = (_e5108 * 5f);
                    let _e6889 = min(i32(_e6887), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6891 = local_9[_e6889];
                    let _e6895 = ((_e6886 * vec2<f32>(_e6891.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6896 = floor(_e6895);
                    let _e6897 = (_e6895 - _e6896);
                    let _e6899 = i32(_e6896.x);
                    let _e6901 = i32(_e6896.y);
                    phi_28200_ = _e6899;
                    if (_e6899 < 0i) {
                        phi_28200_ = (_e6899 + _e6891.z);
                    }
                    let _e6906 = phi_28200_;
                    phi_28201_ = _e6906;
                    if (_e6906 >= _e6891.z) {
                        phi_28201_ = (_e6906 - _e6891.z);
                    }
                    let _e6911 = phi_28201_;
                    let _e6912 = (_e6911 + 1i);
                    let _e6914 = select(_e6912, 0i, (_e6912 == _e6891.z));
                    let _e6918 = min((_e6901 + 1i), (_e6891.w - 1i));
                    let _e6919 = max(_e6901, 0i);
                    let _e6920 = _e6891.xy;
                    let _e6923 = textureLoad(global_10, (_e6920 + vec2<i32>(_e6911, _e6919)), 0i);
                    let _e6927 = textureLoad(global_10, (_e6920 + vec2<i32>(_e6914, _e6919)), 0i);
                    let _e6931 = textureLoad(global_10, (_e6920 + vec2<i32>(_e6911, _e6918)), 0i);
                    let _e6935 = textureLoad(global_10, (_e6920 + vec2<i32>(_e6914, _e6918)), 0i);
                    let _e6938 = vec3(_e6897.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6946 = local_10[(_e6889 + 1i)];
                    let _e6950 = ((_e6886 * vec2<f32>(_e6946.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6951 = floor(_e6950);
                    let _e6952 = (_e6950 - _e6951);
                    let _e6954 = i32(_e6951.x);
                    let _e6956 = i32(_e6951.y);
                    phi_28207_ = _e6954;
                    if (_e6954 < 0i) {
                        phi_28207_ = (_e6954 + _e6946.z);
                    }
                    let _e6961 = phi_28207_;
                    phi_28208_ = _e6961;
                    if (_e6961 >= _e6946.z) {
                        phi_28208_ = (_e6961 - _e6946.z);
                    }
                    let _e6966 = phi_28208_;
                    let _e6967 = (_e6966 + 1i);
                    let _e6969 = select(_e6967, 0i, (_e6967 == _e6946.z));
                    let _e6973 = min((_e6956 + 1i), (_e6946.w - 1i));
                    let _e6974 = max(_e6956, 0i);
                    let _e6975 = _e6946.xy;
                    let _e6978 = textureLoad(global_10, (_e6975 + vec2<i32>(_e6966, _e6974)), 0i);
                    let _e6982 = textureLoad(global_10, (_e6975 + vec2<i32>(_e6969, _e6974)), 0i);
                    let _e6986 = textureLoad(global_10, (_e6975 + vec2<i32>(_e6966, _e6973)), 0i);
                    let _e6990 = textureLoad(global_10, (_e6975 + vec2<i32>(_e6969, _e6973)), 0i);
                    let _e6993 = vec3(_e6952.x);
                    let _e7005 = global.member_29[1u];
                    phi_28214_ = (mix(mix(mix(_e6923.xyz, _e6927.xyz, _e6938), mix(_e6931.xyz, _e6935.xyz, _e6938), vec3(_e6897.y)), mix(mix(_e6978.xyz, _e6982.xyz, _e6993), mix(_e6986.xyz, _e6990.xyz, _e6993), vec3(_e6952.y)), vec3((_e6887 - f32(_e6889)))) * _e7005);
                } else {
                    let _e7010 = global.member_9;
                    let _e7013 = global.member_8;
                    let _e7022 = global.member_8[3u];
                    phi_28214_ = mix((mix(_e7010.xyz, _e7013.xyz, vec3(((reflect(-(_e2017), _e5135).y * 0.5f) + 0.5f))) * _e7022), _e5441, vec3(_e5108));
                }
                let _e7027 = phi_28214_;
                let _e7029 = reflect(-(_e2017), _e5135);
                phi_28296_ = vec3<f32>(0f, 0f, 0f);
                phi_28230_ = 0f;
                phi_28229_ = 0i;
                loop {
                    let _e7032 = phi_28296_;
                    let _e7034 = phi_28230_;
                    let _e7036 = phi_28229_;
                    local_69 = _e7034;
                    local_70 = _e7032;
                    if (_e7036 < i32(_e5580)) {
                        if (_e7034 > 0.999f) {
                            break;
                        }
                        let _e7039 = (_e7036 * 8i);
                        let _e7042 = global_5.member[_e7039];
                        let _e7043 = bitcast<vec4<f32>>(_e7042);
                        let _e7047 = global_5.member[(_e7039 + 1i)];
                        let _e7048 = bitcast<vec4<f32>>(_e7047);
                        let _e7052 = global_5.member[(_e7039 + 2i)];
                        let _e7053 = bitcast<vec4<f32>>(_e7052);
                        let _e7054 = _e7043.xyz;
                        let _e7058 = _e7048.xyz;
                        let _e7062 = _e7053.xyz;
                        let _e7066 = vec3<f32>((dot(_e7054, _e2015) + _e7043.w), (dot(_e7058, _e2015) + _e7048.w), (dot(_e7062, _e2015) + _e7053.w));
                        let _e7070 = global_5.member[(_e7039 + 3i)];
                        let _e7071 = bitcast<vec4<f32>>(_e7070);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7076 = (_e7071.xyz - abs(_e7066));
                                let _e7081 = min(_e7076.x, min(_e7076.y, _e7076.z));
                                if (_e7081 <= 0f) {
                                    phi_28231_ = 0f;
                                    break;
                                }
                                if (_e7071.w <= 0f) {
                                    phi_28231_ = 1f;
                                    break;
                                }
                                let _e7085 = min((_e7081 / _e7071.w), 1f);
                                phi_28231_ = ((_e7085 * _e7085) * (3f - (2f * _e7085)));
                                break;
                            }
                        }
                        let _e7091 = phi_28231_;
                        if (_e7091 <= 0f) {
                            phi_29247_ = _e7032;
                            phi_29246_ = _e7034;
                            continue;
                        }
                        let _e7096 = global_5.member[(_e7039 + 4i)];
                        let _e7097 = bitcast<vec4<f32>>(_e7096);
                        let _e7101 = global_5.member[(_e7039 + 5i)];
                        let _e7102 = bitcast<vec4<f32>>(_e7101);
                        let _e7106 = vec3<f32>(dot(_e7054, _e7029), dot(_e7058, _e7029), dot(_e7062, _e7029));
                        if (_e7097.w > 0.5f) {
                            let _e7109 = _e7097.xyz;
                            let _e7111 = -(_e7109);
                            let _e7112 = clamp(_e7066, _e7111, _e7109);
                            let _e7116 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7106));
                            let _e7120 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7111, _e7109, step(vec3<f32>(0f, 0f, 0f), _e7106)) - _e7112) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7106, _e7116)), _e7116);
                            let _e7129 = ((_e7112 + (_e7106 * max(min(_e7120.x, min(_e7120.y, _e7120.z)), 0f))) - _e7102.xyz);
                            if (dot(_e7129, _e7129) > 0.000000000001f) {
                                phi_28232_ = normalize(_e7129);
                            } else {
                                phi_28232_ = _e7106;
                            }
                            let _e7134 = phi_28232_;
                            phi_28233_ = _e7134;
                        } else {
                            phi_28233_ = _e7106;
                        }
                        let _e7136 = phi_28233_;
                        let _e7141 = global_5.member[(_e7039 + 6i)][0u];
                        let _e7142 = bitcast<i32>(_e7141);
                        let _e7153 = vec2<f32>(((atan2(_e7136.x, -(_e7136.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7136.y, -1f, 1f)) * 0.31830987f));
                        let _e7154 = (_e5108 * 5f);
                        let _e7156 = min(i32(_e7154), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7158 = local_8[_e7156];
                        let _e7160 = (_e7142 + _e7158.x);
                        let _e7164 = ((_e7153 * vec2<f32>(_e7158.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7165 = floor(_e7164);
                        let _e7166 = (_e7164 - _e7165);
                        let _e7168 = i32(_e7165.x);
                        let _e7170 = i32(_e7165.y);
                        phi_28234_ = _e7168;
                        if (_e7168 < 0i) {
                            phi_28234_ = (_e7168 + _e7158.y);
                        }
                        let _e7175 = phi_28234_;
                        phi_28235_ = _e7175;
                        if (_e7175 >= _e7158.y) {
                            phi_28235_ = (_e7175 - _e7158.y);
                        }
                        let _e7180 = phi_28235_;
                        let _e7181 = (_e7180 + 1i);
                        let _e7183 = select(_e7181, 0i, (_e7181 == _e7158.y));
                        let _e7190 = (_e7160 + (max(_e7170, 0i) * _e7158.y));
                        let _e7191 = (_e7190 + _e7180);
                        let _e7196 = global_5.member[(_e7191 >> bitcast<u32>(1i))];
                        if ((_e7191 & 1i) == 0i) {
                            phi_28241_ = _e7196.xy;
                        } else {
                            phi_28241_ = _e7196.zw;
                        }
                        let _e7202 = phi_28241_;
                        let _e7204 = unpack2x16float(_e7202.x);
                        let _e7211 = (_e7190 + _e7183);
                        let _e7216 = global_5.member[(_e7211 >> bitcast<u32>(1i))];
                        if ((_e7211 & 1i) == 0i) {
                            phi_28243_ = _e7216.xy;
                        } else {
                            phi_28243_ = _e7216.zw;
                        }
                        let _e7222 = phi_28243_;
                        let _e7224 = unpack2x16float(_e7222.x);
                        let _e7232 = (_e7160 + (min((_e7170 + 1i), (_e7158.z - 1i)) * _e7158.y));
                        let _e7233 = (_e7232 + _e7180);
                        let _e7238 = global_5.member[(_e7233 >> bitcast<u32>(1i))];
                        if ((_e7233 & 1i) == 0i) {
                            phi_28246_ = _e7238.xy;
                        } else {
                            phi_28246_ = _e7238.zw;
                        }
                        let _e7244 = phi_28246_;
                        let _e7246 = unpack2x16float(_e7244.x);
                        let _e7253 = (_e7232 + _e7183);
                        let _e7258 = global_5.member[(_e7253 >> bitcast<u32>(1i))];
                        if ((_e7253 & 1i) == 0i) {
                            phi_28247_ = _e7258.xy;
                        } else {
                            phi_28247_ = _e7258.zw;
                        }
                        let _e7264 = phi_28247_;
                        let _e7266 = unpack2x16float(_e7264.x);
                        let _e7274 = vec3(_e7166.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7282 = local_7[(_e7156 + 1i)];
                        let _e7284 = (_e7142 + _e7282.x);
                        let _e7288 = ((_e7153 * vec2<f32>(_e7282.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7289 = floor(_e7288);
                        let _e7290 = (_e7288 - _e7289);
                        let _e7292 = i32(_e7289.x);
                        let _e7294 = i32(_e7289.y);
                        phi_28248_ = _e7292;
                        if (_e7292 < 0i) {
                            phi_28248_ = (_e7292 + _e7282.y);
                        }
                        let _e7299 = phi_28248_;
                        phi_28249_ = _e7299;
                        if (_e7299 >= _e7282.y) {
                            phi_28249_ = (_e7299 - _e7282.y);
                        }
                        let _e7304 = phi_28249_;
                        let _e7305 = (_e7304 + 1i);
                        let _e7307 = select(_e7305, 0i, (_e7305 == _e7282.y));
                        let _e7314 = (_e7284 + (max(_e7294, 0i) * _e7282.y));
                        let _e7315 = (_e7314 + _e7304);
                        let _e7320 = global_5.member[(_e7315 >> bitcast<u32>(1i))];
                        if ((_e7315 & 1i) == 0i) {
                            phi_28255_ = _e7320.xy;
                        } else {
                            phi_28255_ = _e7320.zw;
                        }
                        let _e7326 = phi_28255_;
                        let _e7328 = unpack2x16float(_e7326.x);
                        let _e7335 = (_e7314 + _e7307);
                        let _e7340 = global_5.member[(_e7335 >> bitcast<u32>(1i))];
                        if ((_e7335 & 1i) == 0i) {
                            phi_28257_ = _e7340.xy;
                        } else {
                            phi_28257_ = _e7340.zw;
                        }
                        let _e7346 = phi_28257_;
                        let _e7348 = unpack2x16float(_e7346.x);
                        let _e7356 = (_e7284 + (min((_e7294 + 1i), (_e7282.z - 1i)) * _e7282.y));
                        let _e7357 = (_e7356 + _e7304);
                        let _e7362 = global_5.member[(_e7357 >> bitcast<u32>(1i))];
                        if ((_e7357 & 1i) == 0i) {
                            phi_28260_ = _e7362.xy;
                        } else {
                            phi_28260_ = _e7362.zw;
                        }
                        let _e7368 = phi_28260_;
                        let _e7370 = unpack2x16float(_e7368.x);
                        let _e7377 = (_e7356 + _e7307);
                        let _e7382 = global_5.member[(_e7377 >> bitcast<u32>(1i))];
                        if ((_e7377 & 1i) == 0i) {
                            phi_28261_ = _e7382.xy;
                        } else {
                            phi_28261_ = _e7382.zw;
                        }
                        let _e7388 = phi_28261_;
                        let _e7390 = unpack2x16float(_e7388.x);
                        let _e7398 = vec3(_e7290.x);
                        let _e7411 = (_e7091 * (1f - _e7034));
                        phi_29247_ = (_e7032 + ((mix(mix(mix(vec3<f32>(_e7204.x, _e7204.y, unpack2x16float(_e7202.y).x), vec3<f32>(_e7224.x, _e7224.y, unpack2x16float(_e7222.y).x), _e7274), mix(vec3<f32>(_e7246.x, _e7246.y, unpack2x16float(_e7244.y).x), vec3<f32>(_e7266.x, _e7266.y, unpack2x16float(_e7264.y).x), _e7274), vec3(_e7166.y)), mix(mix(vec3<f32>(_e7328.x, _e7328.y, unpack2x16float(_e7326.y).x), vec3<f32>(_e7348.x, _e7348.y, unpack2x16float(_e7346.y).x), _e7398), mix(vec3<f32>(_e7370.x, _e7370.y, unpack2x16float(_e7368.y).x), vec3<f32>(_e7390.x, _e7390.y, unpack2x16float(_e7388.y).x), _e7398), vec3(_e7290.y)), vec3((_e7154 - f32(_e7156)))) * _e7102.w) * _e7411));
                        phi_29246_ = (_e7034 + _e7411);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7416 = phi_29247_;
                        let _e7418 = phi_29246_;
                        phi_28296_ = _e7416;
                        phi_28230_ = _e7418;
                        phi_28229_ = (_e7036 + 1i);
                    }
                }
                let _e7421 = local_69;
                let _e7425 = local_70;
                let _e7426 = (_e7425 + (_e7027 * (1f - _e7421)));
                phi_6108_ = _e2810;
                if _e2810 {
                    let _e7429 = global.member_33[2u];
                    phi_6108_ = (_e7429 > 0.5f);
                }
                let _e7432 = phi_6108_;
                phi_28406_ = _e7426;
                if _e7432 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7435 = global.member_31;
                            let _e7436 = _e7435.xyz;
                            let _e7439 = global.member_33[0u];
                            let _e7444 = global.member_31[3u];
                            let _e7453 = global.member_32[1u];
                            let _e7459 = global.member_32[0u];
                            let _e7462 = (((_e7459 * (1f - smoothstep((_e7439 * 0.5f), _e7439, abs((dot(_e7436, _e2015) - _e7444))))) * smoothstep(0.5f, 0.9f, dot(_e2022, _e7436))) * (1f - smoothstep((_e7453 * 0.5f), _e7453, _e5108)));
                            if (_e7462 <= 0f) {
                                phi_28372_ = _e7426;
                                break;
                            }
                            let _e7469 = global.member_32[3u];
                            let _e7471 = (_e2015 + ((_e2007 - (_e7436 * dot(_e2007, _e7436))) * _e7469));
                            let _e7473 = global.member_30;
                            let _e7478 = (_e7473 * vec4<f32>(_e7471.x, _e7471.y, _e7471.z, 1f));
                            let _e7490 = global.member_32[2u];
                            phi_28371_ = 0f;
                            phi_28370_ = vec3<f32>(0f, 0f, 0f);
                            phi_28369_ = 0i;
                            loop {
                                let _e7493 = phi_28371_;
                                let _e7495 = phi_28370_;
                                let _e7497 = phi_28369_;
                                local_71 = _e7495;
                                local_72 = _e7493;
                                if (_e7497 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7499 = f32(_e7497);
                                    let _e7504 = (_e7499 * 2.3999631f);
                                    let _e7508 = global.member_33[1u];
                                    let _e7513 = ((((vec2<f32>(_e7478.x, -(_e7478.y)) / vec2(_e7478.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e7504) * _e7508), sin(_e7504)) * (sqrt(((_e7499 + 0.5f) * 0.083333336f)) * (_e7490 * _e5108))));
                                    let _e7515 = min(_e7513, (vec2<f32>(1f, 1f) - _e7513));
                                    let _e7519 = smoothstep(0f, 0.04f, min(_e7515.x, _e7515.y));
                                    let _e7521 = textureSampleLevel(global_26, global_11, clamp(_e7513, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e7522 = _e7521.xyz;
                                    phi_28371_ = (_e7493 + (_e7521.w * _e7519));
                                    phi_28370_ = (_e7495 + ((_e7522 / (vec3<f32>(1f, 1f, 1f) - min(_e7522, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e7519));
                                    phi_28369_ = (_e7497 + 1i);
                                }
                            }
                            let _e7533 = local_71;
                            let _e7536 = local_72;
                            phi_28372_ = mix(_e7426, ((_e7533 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e7426 * (1f - (_e7536 * 0.083333336f)))), vec3(_e7462));
                            break;
                        }
                    }
                    let _e7544 = phi_28372_;
                    phi_28406_ = _e7544;
                }
                let _e7546 = phi_28406_;
                phi_28405_ = _e7546;
            }
            let _e7548 = phi_28405_;
            phi_28664_ = (_e5577 + (((_e5572 * (_e6862 - _e5441)) + (_e5570 * (_e7548 - _e5565))) * _e2896));
        }
        let _e7557 = phi_28664_;
        let _e7560 = global.member_13[3u];
        phi_28742_ = _e7557;
        if (_e7560 > 0.5f) {
            let _e7563 = global.member_11;
            let _e7568 = global.member_11[3u];
            let _e7570 = global_3;
            let _e7571 = _e7570.xy;
            let _e7573 = global.member_12;
            let _e7578 = global.member_13;
            let _e7581 = clamp(floor((_e7571 * _e7573.xy)), vec2<f32>(0f, 0f), (_e7578.xy - vec2<f32>(1f, 1f)));
            let _e7586 = global.member_12[2u];
            let _e7590 = global.member_12[3u];
            let _e7595 = global.member_13[2u];
            let _e7600 = global.member_13[1u];
            let _e7606 = global.member_13[0u];
            let _e7610 = u32(((((clamp(floor(((log2(max((dot(_e7563.xyz, _e2015) + _e7568), 0.000001f)) * _e7586) + _e7590)), 0f, (_e7595 - 1f)) * _e7600) + _e7581.y) * _e7606) + _e7581.x));
            let _e7617 = global_24.member[(_e7610 >> bitcast<u32>(2i))][(_e7610 & 3u)];
            let _e7618 = (_e7617 & 65535u);
            phi_28663_ = _e7557;
            phi_28507_ = _e7618;
            loop {
                let _e7622 = phi_28663_;
                let _e7624 = phi_28507_;
                local_95 = _e7622;
                if (_e7624 < (_e7618 + (_e7617 >> bitcast<u32>(16i)))) {
                    let _e7627 = (_e7624 / 3u);
                    let _e7634 = global_25.member[(_e7627 >> bitcast<u32>(2i))][(_e7627 & 3u)];
                    let _e7640 = ((_e7634 >> bitcast<u32>(((_e7624 - (_e7627 * 3u)) * 10u))) & 1023u);
                    let _e7643 = global_21.member[_e7640];
                    let _e7645 = (_e7643.xyz - _e2015);
                    let _e7646 = dot(_e7645, _e7645);
                    let _e7648 = (_e7646 * _e7643.w);
                    let _e7651 = clamp((1f - (_e7648 * _e7648)), 0f, 1f);
                    let _e7654 = (_e7645 * inverseSqrt(max(_e7646, 0.00000001f)));
                    let _e7657 = global_22.member[_e7640];
                    let _e7660 = global_23.member[_e7640];
                    let _e7668 = clamp(((dot(-(_e7654), _e7660.xyz) * _e7657.w) + _e7660.w), 0f, 1f);
                    let _e7675 = (_e7657.xyz * ((((_e7651 * _e7651) * _e7668) * _e7668) / max(_e7646, 0.0001f)));
                    phi_28661_ = _e7675;
                    if _e2025 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7679 = global.member_21[2u];
                                let _e7680 = u32(_e7679);
                                if (_e7640 < _e7680) {
                                    let _e7684 = global.member_26[_e7640];
                                    let _e7687 = global.member_15[_e7640];
                                    let _e7696 = (_e7684.z * max((_e7687 * vec4<f32>(_e2015.x, _e2015.y, _e2015.z, 1f)).w, 0f));
                                    let _e7699 = global.member_25[0u];
                                    let _e7705 = global.member_25[1u];
                                    let _e7708 = ((_e2015 + (_e2022 * (_e7696 * _e7699))) + (_e7654 * (_e7696 * _e7705)));
                                    let _e7713 = (_e7687 * vec4<f32>(_e7708.x, _e7708.y, _e7708.z, 1f));
                                    if (_e7713.w <= 0f) {
                                        phi_28544_ = 1f;
                                        break;
                                    }
                                    let _e7718 = (_e7713.xyz / vec3(_e7713.w));
                                    let _e7720 = (_e7718.x < 0f);
                                    phi_20455_ = _e7720;
                                    if !(_e7720) {
                                        phi_20455_ = (_e7718.x > 1f);
                                    }
                                    let _e7724 = phi_20455_;
                                    phi_20462_ = _e7724;
                                    if !(_e7724) {
                                        phi_20462_ = (_e7718.y < 0f);
                                    }
                                    let _e7729 = phi_20462_;
                                    phi_20469_ = _e7729;
                                    if !(_e7729) {
                                        phi_20469_ = (_e7718.y > 1f);
                                    }
                                    let _e7734 = phi_20469_;
                                    phi_20476_ = _e7734;
                                    if !(_e7734) {
                                        phi_20476_ = (_e7718.z > 1f);
                                    }
                                    let _e7739 = phi_20476_;
                                    if _e7739 {
                                        phi_28544_ = 1f;
                                        break;
                                    }
                                    let _e7742 = _e7684.xy;
                                    let _e7744 = global.member_23;
                                    let _e7745 = _e7744.zw;
                                    let _e7748 = global.member_25[3u];
                                    let _e7750 = (_e7742 + (_e7718.xy * _e7745));
                                    let _e7752 = global.member_22;
                                    let _e7753 = _e7752.xy;
                                    let _e7754 = (_e7753 * 0.5f);
                                    let _e7755 = (_e7742 + _e7754);
                                    let _e7757 = ((_e7742 + _e7745) - _e7754);
                                    let _e7762 = vec4<f32>(_e7755.x, _e7755.y, _e7757.x, _e7757.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7766 = global.member_25[2u];
                                            let _e7767 = i32(_e7766);
                                            if (_e7767 > 0i) {
                                                let _e7772 = global.member_10[3u];
                                                let _e7780 = (fract((52.982918f * fract(dot((_e7571 + vec2((5.588238f * _e7772))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_28543_ = vec2<f32>(cos(_e7780), sin(_e7780));
                                                phi_28541_ = 0f;
                                                phi_28540_ = 0f;
                                                phi_28539_ = 0i;
                                                loop {
                                                    let _e7787 = phi_28543_;
                                                    let _e7789 = phi_28541_;
                                                    let _e7791 = phi_28540_;
                                                    let _e7793 = phi_28539_;
                                                    local_73 = _e7791;
                                                    local_74 = _e7789;
                                                    if (_e7793 < _e7767) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7797 = ((f32(_e7793) + 0.5f) * (1f / f32(_e7767)));
                                                        let _e7801 = (1f - (0.5f * _e7797));
                                                        let _e7806 = clamp((_e7750 + ((_e7787 * sqrt(_e7797)) * (_e7753 * _e7748))), _e7762.xy, _e7762.zw);
                                                        let _e7811 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7806.x, _e7806.y, _e7718.z).xy, _e7718.z);
                                                        phi_28543_ = vec2<f32>(((_e7787.x * -0.7373688f) - (_e7787.y * 0.6754903f)), ((_e7787.x * 0.6754903f) + (_e7787.y * -0.7373688f)));
                                                        phi_28541_ = (_e7789 + _e7801);
                                                        phi_28540_ = (_e7791 + (_e7801 * _e7811));
                                                        phi_28539_ = (_e7793 + 1i);
                                                    }
                                                }
                                                let _e7826 = local_73;
                                                let _e7828 = local_74;
                                                phi_28542_ = (_e7826 / _e7828);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7833 = global.member_22[2u];
                                                    let _e7834 = i32(_e7833);
                                                    if (_e7834 <= 0i) {
                                                        let _e7838 = clamp(_e7750, _e7762.xy, _e7762.zw);
                                                        let _e7843 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7838.x, _e7838.y, _e7718.z).xy, _e7718.z);
                                                        phi_28538_ = _e7843;
                                                        break;
                                                    }
                                                    let _e7845 = ((_e7750 / _e7753) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7846 = floor(_e7845);
                                                    let _e7847 = (_e7845 - _e7846);
                                                    let _e7849 = (_e7834 == 1i);
                                                    if _e7849 {
                                                        let _e7850 = (_e7847 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7850);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7850);
                                                        let _e7856 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7847) / _e7856) - vec2<f32>(1f, 1f));
                                                        let _e7860 = local_3[1i];
                                                        local_4[1i] = ((_e7847 / _e7860) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7864 = (_e7847 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7864);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7864);
                                                        let _e7872 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7847 * 2f)) / _e7872) - vec2<f32>(2f, 2f));
                                                        let _e7877 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7847) / _e7877);
                                                        let _e7880 = local_3[2i];
                                                        local_4[2i] = ((_e7847 / _e7880) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7885 = select(3i, 2i, _e7849);
                                                    phi_28531_ = 0f;
                                                    phi_28528_ = 0i;
                                                    loop {
                                                        let _e7887 = phi_28531_;
                                                        let _e7889 = phi_28528_;
                                                        local_75 = _e7887;
                                                        if (_e7889 < _e7885) {
                                                            phi_28537_ = _e7887;
                                                            phi_28534_ = 0i;
                                                            loop {
                                                                let _e7892 = phi_28537_;
                                                                let _e7894 = phi_28534_;
                                                                local_93 = _e7892;
                                                                if (_e7894 < _e7885) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7898 = local_4[_e7894][0u];
                                                                    let _e7901 = local_4[_e7889][1u];
                                                                    let _e7907 = clamp((_e7753 * ((_e7846 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7898, _e7901))), _e7762.xy, _e7762.zw);
                                                                    let _e7910 = local_3[_e7894][0u];
                                                                    let _e7913 = local_3[_e7889][1u];
                                                                    let _e7919 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7907.x, _e7907.y, _e7718.z).xy, _e7718.z);
                                                                    phi_28537_ = (_e7892 + ((_e7910 * _e7913) * _e7919));
                                                                    phi_28534_ = (_e7894 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10052 = local_93;
                                                            phi_28531_ = _e10052;
                                                            phi_28528_ = (_e7889 + 1i);
                                                        }
                                                    }
                                                    let _e7925 = local_75;
                                                    phi_28538_ = (_e7925 * select(0.0069444445f, 0.0625f, _e7849));
                                                    break;
                                                }
                                            }
                                            let _e7928 = phi_28538_;
                                            phi_28542_ = _e7928;
                                            break;
                                        }
                                    }
                                    let _e7930 = phi_28542_;
                                    phi_28544_ = _e7930;
                                    break;
                                }
                                let _e7931 = (_e7640 - _e7680);
                                let _e7934 = global.member_21[3u];
                                if (_e7931 >= u32(_e7934)) {
                                    phi_28544_ = 1f;
                                    break;
                                }
                                let _e7939 = global.member_27[_e7931];
                                let _e7942 = global.member_28[_e7931];
                                let _e7944 = _e7939.xyz;
                                let _e7947 = (_e7939.w * length((_e2015 - _e7944)));
                                let _e7950 = global.member_25[0u];
                                let _e7956 = global.member_25[1u];
                                let _e7960 = (((_e2015 + (_e2022 * (_e7947 * _e7950))) + (_e7654 * (_e7947 * _e7956))) - _e7944);
                                let _e7961 = abs(_e7960);
                                let _e7964 = (_e7961.x >= _e7961.y);
                                phi_20548_ = _e7964;
                                if _e7964 {
                                    phi_20548_ = (_e7961.x >= _e7961.z);
                                }
                                let _e7968 = phi_20548_;
                                if _e7968 {
                                    phi_28510_ = select(1i, 0i, (_e7960.x > 0f));
                                    phi_28508_ = _e7961.x;
                                } else {
                                    let _e7973 = (_e7961.y >= _e7961.z);
                                    if _e7973 {
                                        phi_28511_ = select(3i, 2i, (_e7960.y > 0f));
                                    } else {
                                        phi_28511_ = select(5i, 4i, (_e7960.z > 0f));
                                    }
                                    let _e7981 = phi_28511_;
                                    phi_28510_ = _e7981;
                                    phi_28508_ = select(_e7961.z, _e7961.y, _e7973);
                                }
                                let _e7984 = phi_28510_;
                                let _e7986 = phi_28508_;
                                if (_e7986 <= 0f) {
                                    phi_28544_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7989 = local_5[_e7984];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7992 = local_6[_e7984];
                                let _e7997 = global.member_24[2u];
                                let _e8000 = (vec2<f32>(dot(_e7960, _e7989), dot(_e7960, _e7992)) / vec2((_e7986 * _e7997)));
                                let _e8004 = (_e7942.z + (_e7942.w / _e7986));
                                if (_e8004 > 1f) {
                                    phi_28544_ = 1f;
                                    break;
                                }
                                let _e8019 = global.member_24;
                                let _e8020 = _e8019.xy;
                                let _e8022 = (_e7942.xy + (vec2<f32>(f32((_e7984 - (i32(floor((f32(_e7984) / f32(3i)))) * 3i))), f32((_e7984 / 3i))) * _e8020));
                                let _e8032 = global.member_25[3u];
                                let _e8034 = (_e8022 + (vec2<f32>((0.5f + (0.5f * _e8000.x)), (0.5f - (0.5f * _e8000.y))) * _e8020));
                                let _e8036 = global.member_22;
                                let _e8037 = _e8036.xy;
                                let _e8038 = (_e8037 * 0.5f);
                                let _e8039 = (_e8022 + _e8038);
                                let _e8041 = ((_e8022 + _e8020) - _e8038);
                                let _e8046 = vec4<f32>(_e8039.x, _e8039.y, _e8041.x, _e8041.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e8050 = global.member_25[2u];
                                        let _e8051 = i32(_e8050);
                                        if (_e8051 > 0i) {
                                            let _e8056 = global.member_10[3u];
                                            let _e8064 = (fract((52.982918f * fract(dot((_e7571 + vec2((5.588238f * _e8056))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28527_ = vec2<f32>(cos(_e8064), sin(_e8064));
                                            phi_28525_ = 0f;
                                            phi_28524_ = 0f;
                                            phi_28523_ = 0i;
                                            loop {
                                                let _e8071 = phi_28527_;
                                                let _e8073 = phi_28525_;
                                                let _e8075 = phi_28524_;
                                                let _e8077 = phi_28523_;
                                                local_76 = _e8075;
                                                local_77 = _e8073;
                                                if (_e8077 < _e8051) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8081 = ((f32(_e8077) + 0.5f) * (1f / f32(_e8051)));
                                                    let _e8085 = (1f - (0.5f * _e8081));
                                                    let _e8090 = clamp((_e8034 + ((_e8071 * sqrt(_e8081)) * (_e8037 * _e8032))), _e8046.xy, _e8046.zw);
                                                    let _e8095 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8090.x, _e8090.y, _e8004).xy, _e8004);
                                                    phi_28527_ = vec2<f32>(((_e8071.x * -0.7373688f) - (_e8071.y * 0.6754903f)), ((_e8071.x * 0.6754903f) + (_e8071.y * -0.7373688f)));
                                                    phi_28525_ = (_e8073 + _e8085);
                                                    phi_28524_ = (_e8075 + (_e8085 * _e8095));
                                                    phi_28523_ = (_e8077 + 1i);
                                                }
                                            }
                                            let _e8110 = local_76;
                                            let _e8112 = local_77;
                                            phi_28526_ = (_e8110 / _e8112);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8117 = global.member_22[2u];
                                                let _e8118 = i32(_e8117);
                                                if (_e8118 <= 0i) {
                                                    let _e8122 = clamp(_e8034, _e8046.xy, _e8046.zw);
                                                    let _e8127 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8122.x, _e8122.y, _e8004).xy, _e8004);
                                                    phi_28522_ = _e8127;
                                                    break;
                                                }
                                                let _e8129 = ((_e8034 / _e8037) + vec2<f32>(0.5f, 0.5f));
                                                let _e8130 = floor(_e8129);
                                                let _e8131 = (_e8129 - _e8130);
                                                let _e8133 = (_e8118 == 1i);
                                                if _e8133 {
                                                    let _e8134 = (_e8131 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e8134);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e8134);
                                                    let _e8140 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e8131) / _e8140) - vec2<f32>(1f, 1f));
                                                    let _e8144 = local_1[1i];
                                                    local_2[1i] = ((_e8131 / _e8144) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e8148 = (_e8131 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e8148);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e8148);
                                                    let _e8156 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e8131 * 2f)) / _e8156) - vec2<f32>(2f, 2f));
                                                    let _e8161 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e8131) / _e8161);
                                                    let _e8164 = local_1[2i];
                                                    local_2[2i] = ((_e8131 / _e8164) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8169 = select(3i, 2i, _e8133);
                                                phi_28515_ = 0f;
                                                phi_28512_ = 0i;
                                                loop {
                                                    let _e8171 = phi_28515_;
                                                    let _e8173 = phi_28512_;
                                                    local_78 = _e8171;
                                                    if (_e8173 < _e8169) {
                                                        phi_28521_ = _e8171;
                                                        phi_28518_ = 0i;
                                                        loop {
                                                            let _e8176 = phi_28521_;
                                                            let _e8178 = phi_28518_;
                                                            local_94 = _e8176;
                                                            if (_e8178 < _e8169) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8182 = local_2[_e8178][0u];
                                                                let _e8185 = local_2[_e8173][1u];
                                                                let _e8191 = clamp((_e8037 * ((_e8130 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8182, _e8185))), _e8046.xy, _e8046.zw);
                                                                let _e8194 = local_1[_e8178][0u];
                                                                let _e8197 = local_1[_e8173][1u];
                                                                let _e8203 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8191.x, _e8191.y, _e8004).xy, _e8004);
                                                                phi_28521_ = (_e8176 + ((_e8194 * _e8197) * _e8203));
                                                                phi_28518_ = (_e8178 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10071 = local_94;
                                                        phi_28515_ = _e10071;
                                                        phi_28512_ = (_e8173 + 1i);
                                                    }
                                                }
                                                let _e8209 = local_78;
                                                phi_28522_ = (_e8209 * select(0.0069444445f, 0.0625f, _e8133));
                                                break;
                                            }
                                        }
                                        let _e8212 = phi_28522_;
                                        phi_28526_ = _e8212;
                                        break;
                                    }
                                }
                                let _e8214 = phi_28526_;
                                phi_28544_ = _e8214;
                                break;
                            }
                        }
                        let _e8216 = phi_28544_;
                        phi_28661_ = (_e7675 * _e8216);
                    }
                    let _e8219 = phi_28661_;
                    let _e8221 = normalize((_e7654 + _e2017));
                    let _e8223 = clamp(dot(_e2007, _e7654), 0f, 1f);
                    let _e8225 = clamp(dot(_e2007, _e8221), 0f, 1f);
                    let _e8231 = (_e5117 + (_e5154 * pow((1f - clamp(dot(_e2017, _e8221), 0f, 1f)), 5f)));
                    let _e8234 = (((_e8225 * _e8225) * _e5159) + 1f);
                    local_92 = (_e7622 + (((((vec3<f32>(1f, 1f, 1f) - _e8231) * _e5115) + ((_e8231 * ((_e5157 / ((3.1415927f * _e8234) * _e8234)) * (0.5f / max(((_e8223 * _e5169) + (_e5149 * sqrt((((_e8223 * _e8223) * _e5166) + _e5157)))), 0.00001f)))) * 3.1415927f)) * _e8223) * _e8219));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10038 = local_92;
                    phi_28663_ = _e10038;
                    phi_28507_ = (_e7624 + bitcast<u32>(1i));
                }
            }
            let _e10082 = local_95;
            phi_28742_ = _e10082;
        }
        let _e8259 = phi_28742_;
        phi_28743_ = _e5112;
        phi_28738_ = _e8259;
    }
    let _e8261 = phi_28743_;
    let _e8263 = phi_28738_;
    let _e8266 = global_14.member_1[1u];
    let _e8270 = global_14.member_5;
    let _e8272 = textureSample(global_32, global_11, _e351);
    let _e8275 = global_30;
    let _e8281 = -(length(_e2016));
    let _e8284 = global.member_7[3u];
    let _e8290 = global.member_9[3u];
    phi_28828_ = (1f - exp((_e8281 * _e8284)));
    if (_e8290 != 0f) {
        let _e8294 = (_e8290 * (_e2015 - _e2014).y);
        if (abs(_e8294) < 0.0001f) {
            phi_28825_ = (1f - (0.5f * _e8294));
        } else {
            phi_28825_ = ((1f - exp(min(-(_e8294), 60f))) / _e8294);
        }
        let _e8305 = phi_28825_;
        let _e8309 = global.member_6[1u];
        let _e8312 = global.member_6[3u];
        phi_28828_ = (1f - exp(((_e8281 * (_e8284 * exp(min((-(_e8290) * (_e8309 - _e8312)), 30f)))) * _e8305)));
    }
    let _e8323 = phi_28828_;
    let _e8325 = global.member_7;
    let _e8331 = global.member_34[2u];
    phi_28879_ = mix((mix(_e8263, _e8261, vec3(_e8266)) + ((_e8270.xyz * _e8272.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8275.yzw))), _e8325.xyz, vec3(_e8323));
    if (_e8331 > 0.5f) {
        let _e8335 = global.member_29[0u];
        if (_e8335 > 0.5f) {
            let _e8338 = global.member_29;
            let _e8345 = ((_e8338.z * _e2007.x) - (_e8338.w * _e2007.z));
            let _e8349 = ((_e8338.w * _e2007.x) + (_e8338.z * _e2007.z));
            let _e8353 = (1.092548f * _e8345);
            local = array<f32, 9>(0.282095f, (0.488603f * _e2007.y), (0.488603f * _e8349), (0.488603f * _e8345), (_e8353 * _e2007.y), ((1.092548f * _e2007.y) * _e8349), (0.315392f * (((3f * _e8349) * _e8349) - 1f)), (_e8353 * _e8349), (0.546274f * ((_e8345 * _e8345) - (_e2007.y * _e2007.y))));
            phi_28838_ = vec3<f32>(0f, 0f, 0f);
            phi_28837_ = 0i;
            loop {
                let _e8368 = phi_28838_;
                let _e8370 = phi_28837_;
                local_79 = _e8368;
                if (_e8370 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8374 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e8370, 0i)), 0i);
                    let _e8377 = local[_e8370];
                    phi_28838_ = (_e8368 + (_e8374.xyz * _e8377));
                    phi_28837_ = (_e8370 + 1i);
                }
            }
            let _e8382 = local_79;
            let _e8386 = global.member_29[1u];
            phi_28839_ = (max(_e8382, vec3<f32>(0f, 0f, 0f)) * _e8386);
        } else {
            let _e8389 = global.member_9;
            let _e8392 = global.member_8;
            let _e8401 = global.member_8[3u];
            phi_28839_ = (mix(_e8389.xyz, _e8392.xyz, vec3(((_e2007.y * 0.5f) + 0.5f))) * _e8401);
        }
        let _e8404 = phi_28839_;
        let _e8407 = global.member_34[1u];
        phi_28844_ = _e8404;
        if (_e8407 > 0.5f) {
            let _e8412 = global.member_34[0u];
            phi_28843_ = _e8404;
            phi_28842_ = 0i;
            loop {
                let _e8415 = phi_28843_;
                let _e8417 = phi_28842_;
                local_96 = _e8415;
                if (_e8417 < i32(_e8407)) {
                    let _e8420 = (8i * (i32(_e8412) + _e8417));
                    let _e8424 = global_5.member[(_e8420 + 3i)];
                    let _e8425 = bitcast<vec4<f32>>(_e8424);
                    let _e8428 = global_5.member[_e8420];
                    let _e8429 = bitcast<vec4<f32>>(_e8428);
                    let _e8433 = global_5.member[(_e8420 + 1i)];
                    let _e8434 = bitcast<vec4<f32>>(_e8433);
                    let _e8438 = global_5.member[(_e8420 + 2i)];
                    let _e8439 = bitcast<vec4<f32>>(_e8438);
                    let _e8440 = _e8429.xyz;
                    let _e8444 = _e8434.xyz;
                    let _e8448 = _e8439.xyz;
                    let _e8452 = vec3<f32>((dot(_e8440, _e2015) + _e8429.w), (dot(_e8444, _e2015) + _e8434.w), (dot(_e8448, _e2015) + _e8439.w));
                    let _e8453 = _e8425.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8457 = (_e8453 - abs(_e8452));
                            let _e8462 = min(_e8457.x, min(_e8457.y, _e8457.z));
                            if (_e8462 <= 0f) {
                                phi_29065_ = 0f;
                                break;
                            }
                            if (_e8425.w <= 0f) {
                                phi_29065_ = 1f;
                                break;
                            }
                            let _e8466 = min((_e8462 / _e8425.w), 1f);
                            phi_29065_ = ((_e8466 * _e8466) * (3f - (2f * _e8466)));
                            break;
                        }
                    }
                    let _e8472 = phi_29065_;
                    if (_e8472 <= 0f) {
                        phi_29276_ = _e8415;
                        continue;
                    }
                    let _e8477 = global_5.member[(_e8420 + 4i)];
                    let _e8479 = bitcast<vec4<f32>>(_e8477).xyz;
                    let _e8483 = global_5.member[(_e8420 + 5i)];
                    let _e8484 = bitcast<vec4<f32>>(_e8483);
                    let _e8489 = global_5.member[(_e8420 + 6i)][0u];
                    let _e8490 = bitcast<i32>(_e8489);
                    let _e8491 = dot(_e8440, _e2007);
                    let _e8492 = dot(_e8444, _e2007);
                    let _e8493 = dot(_e8448, _e2007);
                    let _e8494 = vec3<f32>(_e8491, _e8492, _e8493);
                    let _e8500 = ((_e2015 + (_e2007 * _e8484.x)) + (_e2017 * _e8484.y));
                    let _e8515 = clamp(((((vec3<f32>((dot(_e8440, _e8500) + _e8429.w), (dot(_e8444, _e8500) + _e8434.w), (dot(_e8448, _e8500) + _e8439.w)) + _e8453) / max((_e8453 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e8479) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e8479 - vec3<f32>(1f, 1f, 1f)));
                    let _e8516 = vec3<i32>(_e8479);
                    let _e8520 = min(vec3<i32>(_e8515), max((_e8516 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e8522 = (_e8515 - vec3<f32>(_e8520));
                    let _e8523 = (0.488603f * _e8492);
                    let _e8524 = (0.488603f * _e8493);
                    let _e8525 = (0.488603f * _e8491);
                    let _e8526 = (1.092548f * _e8491);
                    let _e8527 = (_e8526 * _e8492);
                    let _e8529 = ((1.092548f * _e8492) * _e8493);
                    let _e8533 = (0.315392f * (((3f * _e8493) * _e8493) - 1f));
                    let _e8534 = (_e8526 * _e8493);
                    let _e8538 = (0.546274f * ((_e8491 * _e8491) - (_e8492 * _e8492)));
                    let _e8539 = (_e8516 - vec3<i32>(1i, 1i, 1i));
                    let _e8540 = min(_e8520, _e8539);
                    let _e8551 = (_e8490 + ((_e8540.x + (_e8516.x * (_e8540.y + (_e8516.y * _e8540.z)))) * 4i));
                    let _e8552 = (vec3<f32>(1f, 1f, 1f) - _e8522);
                    let _e8559 = ((((((vec3<f32>(_e8540) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8479) * _e8453) * 2f) - _e8453) - _e8452);
                    let _e8565 = (dot((_e8559 * inverseSqrt(max(dot(_e8559, _e8559), 0.0000000001f))), _e8494) + 1f);
                    let _e8568 = (_e8552.x * _e8552.y);
                    let _e8575 = (_e8551 + 3i);
                    let _e8579 = global_5.member[_e8575][1u];
                    let _e8584 = (((_e8568 * _e8552.z) * ((0.25f * (_e8565 * _e8565)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8579).y > 0.5f)));
                    let _e8587 = global_5.member[_e8551];
                    let _e8591 = global_5.member[(_e8551 + 1i)];
                    let _e8595 = global_5.member[(_e8551 + 2i)];
                    let _e8598 = global_5.member[_e8575];
                    let _e8600 = unpack2x16float(_e8587.x);
                    let _e8602 = unpack2x16float(_e8587.y);
                    let _e8604 = unpack2x16float(_e8587.z);
                    let _e8606 = unpack2x16float(_e8587.w);
                    let _e8608 = unpack2x16float(_e8591.x);
                    let _e8610 = unpack2x16float(_e8591.y);
                    let _e8612 = unpack2x16float(_e8591.z);
                    let _e8614 = unpack2x16float(_e8591.w);
                    let _e8616 = unpack2x16float(_e8595.x);
                    let _e8618 = unpack2x16float(_e8595.y);
                    let _e8620 = unpack2x16float(_e8595.z);
                    let _e8622 = unpack2x16float(_e8595.w);
                    let _e8624 = unpack2x16float(_e8598.x);
                    let _e8680 = ((((((((((vec3<f32>(_e8600.x, _e8600.y, _e8602.x) * 0.282095f) + (vec3<f32>(_e8602.y, _e8604.x, _e8604.y) * _e8523)) + (vec3<f32>(_e8606.x, _e8606.y, _e8608.x) * _e8524)) + (vec3<f32>(_e8608.y, _e8610.x, _e8610.y) * _e8525)) + (vec3<f32>(_e8612.x, _e8612.y, _e8614.x) * _e8527)) + (vec3<f32>(_e8614.y, _e8616.x, _e8616.y) * _e8529)) + (vec3<f32>(_e8618.x, _e8618.y, _e8620.x) * _e8533)) + (vec3<f32>(_e8620.y, _e8622.x, _e8622.y) * _e8534)) + (vec3<f32>(_e8624.x, _e8624.y, unpack2x16float(_e8598.y).x) * _e8538)) * _e8584);
                    let _e8686 = min((_e8520 + vec3<i32>(1i, 0i, 0i)), _e8539);
                    let _e8695 = (_e8490 + ((_e8686.x + (_e8516.x * (_e8686.y + (_e8516.y * _e8686.z)))) * 4i));
                    let _e8702 = ((((((vec3<f32>(_e8686) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8479) * _e8453) * 2f) - _e8453) - _e8452);
                    let _e8708 = (dot((_e8702 * inverseSqrt(max(dot(_e8702, _e8702), 0.0000000001f))), _e8494) + 1f);
                    let _e8710 = (_e8522.x * _e8552.y);
                    let _e8716 = (_e8695 + 3i);
                    let _e8720 = global_5.member[_e8716][1u];
                    let _e8725 = (((_e8710 * _e8552.z) * ((0.25f * (_e8708 * _e8708)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8720).y > 0.5f)));
                    let _e8728 = global_5.member[_e8695];
                    let _e8732 = global_5.member[(_e8695 + 1i)];
                    let _e8736 = global_5.member[(_e8695 + 2i)];
                    let _e8739 = global_5.member[_e8716];
                    let _e8741 = unpack2x16float(_e8728.x);
                    let _e8743 = unpack2x16float(_e8728.y);
                    let _e8745 = unpack2x16float(_e8728.z);
                    let _e8747 = unpack2x16float(_e8728.w);
                    let _e8749 = unpack2x16float(_e8732.x);
                    let _e8751 = unpack2x16float(_e8732.y);
                    let _e8753 = unpack2x16float(_e8732.z);
                    let _e8755 = unpack2x16float(_e8732.w);
                    let _e8757 = unpack2x16float(_e8736.x);
                    let _e8759 = unpack2x16float(_e8736.y);
                    let _e8761 = unpack2x16float(_e8736.z);
                    let _e8763 = unpack2x16float(_e8736.w);
                    let _e8765 = unpack2x16float(_e8739.x);
                    let _e8821 = ((((((((((vec3<f32>(_e8741.x, _e8741.y, _e8743.x) * 0.282095f) + (vec3<f32>(_e8743.y, _e8745.x, _e8745.y) * _e8523)) + (vec3<f32>(_e8747.x, _e8747.y, _e8749.x) * _e8524)) + (vec3<f32>(_e8749.y, _e8751.x, _e8751.y) * _e8525)) + (vec3<f32>(_e8753.x, _e8753.y, _e8755.x) * _e8527)) + (vec3<f32>(_e8755.y, _e8757.x, _e8757.y) * _e8529)) + (vec3<f32>(_e8759.x, _e8759.y, _e8761.x) * _e8533)) + (vec3<f32>(_e8761.y, _e8763.x, _e8763.y) * _e8534)) + (vec3<f32>(_e8765.x, _e8765.y, unpack2x16float(_e8739.y).x) * _e8538)) * _e8725);
                    let _e8828 = min((_e8520 + vec3<i32>(0i, 1i, 0i)), _e8539);
                    let _e8837 = (_e8490 + ((_e8828.x + (_e8516.x * (_e8828.y + (_e8516.y * _e8828.z)))) * 4i));
                    let _e8844 = ((((((vec3<f32>(_e8828) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8479) * _e8453) * 2f) - _e8453) - _e8452);
                    let _e8850 = (dot((_e8844 * inverseSqrt(max(dot(_e8844, _e8844), 0.0000000001f))), _e8494) + 1f);
                    let _e8852 = (_e8552.x * _e8522.y);
                    let _e8858 = (_e8837 + 3i);
                    let _e8862 = global_5.member[_e8858][1u];
                    let _e8867 = (((_e8852 * _e8552.z) * ((0.25f * (_e8850 * _e8850)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8862).y > 0.5f)));
                    let _e8870 = global_5.member[_e8837];
                    let _e8874 = global_5.member[(_e8837 + 1i)];
                    let _e8878 = global_5.member[(_e8837 + 2i)];
                    let _e8881 = global_5.member[_e8858];
                    let _e8883 = unpack2x16float(_e8870.x);
                    let _e8885 = unpack2x16float(_e8870.y);
                    let _e8887 = unpack2x16float(_e8870.z);
                    let _e8889 = unpack2x16float(_e8870.w);
                    let _e8891 = unpack2x16float(_e8874.x);
                    let _e8893 = unpack2x16float(_e8874.y);
                    let _e8895 = unpack2x16float(_e8874.z);
                    let _e8897 = unpack2x16float(_e8874.w);
                    let _e8899 = unpack2x16float(_e8878.x);
                    let _e8901 = unpack2x16float(_e8878.y);
                    let _e8903 = unpack2x16float(_e8878.z);
                    let _e8905 = unpack2x16float(_e8878.w);
                    let _e8907 = unpack2x16float(_e8881.x);
                    let _e8963 = ((((((((((vec3<f32>(_e8883.x, _e8883.y, _e8885.x) * 0.282095f) + (vec3<f32>(_e8885.y, _e8887.x, _e8887.y) * _e8523)) + (vec3<f32>(_e8889.x, _e8889.y, _e8891.x) * _e8524)) + (vec3<f32>(_e8891.y, _e8893.x, _e8893.y) * _e8525)) + (vec3<f32>(_e8895.x, _e8895.y, _e8897.x) * _e8527)) + (vec3<f32>(_e8897.y, _e8899.x, _e8899.y) * _e8529)) + (vec3<f32>(_e8901.x, _e8901.y, _e8903.x) * _e8533)) + (vec3<f32>(_e8903.y, _e8905.x, _e8905.y) * _e8534)) + (vec3<f32>(_e8907.x, _e8907.y, unpack2x16float(_e8881.y).x) * _e8538)) * _e8867);
                    let _e8970 = min((_e8520 + vec3<i32>(1i, 1i, 0i)), _e8539);
                    let _e8979 = (_e8490 + ((_e8970.x + (_e8516.x * (_e8970.y + (_e8516.y * _e8970.z)))) * 4i));
                    let _e8986 = ((((((vec3<f32>(_e8970) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8479) * _e8453) * 2f) - _e8453) - _e8452);
                    let _e8992 = (dot((_e8986 * inverseSqrt(max(dot(_e8986, _e8986), 0.0000000001f))), _e8494) + 1f);
                    let _e8993 = (_e8522.x * _e8522.y);
                    let _e8999 = (_e8979 + 3i);
                    let _e9003 = global_5.member[_e8999][1u];
                    let _e9008 = (((_e8993 * _e8552.z) * ((0.25f * (_e8992 * _e8992)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9003).y > 0.5f)));
                    let _e9011 = global_5.member[_e8979];
                    let _e9015 = global_5.member[(_e8979 + 1i)];
                    let _e9019 = global_5.member[(_e8979 + 2i)];
                    let _e9022 = global_5.member[_e8999];
                    let _e9024 = unpack2x16float(_e9011.x);
                    let _e9026 = unpack2x16float(_e9011.y);
                    let _e9028 = unpack2x16float(_e9011.z);
                    let _e9030 = unpack2x16float(_e9011.w);
                    let _e9032 = unpack2x16float(_e9015.x);
                    let _e9034 = unpack2x16float(_e9015.y);
                    let _e9036 = unpack2x16float(_e9015.z);
                    let _e9038 = unpack2x16float(_e9015.w);
                    let _e9040 = unpack2x16float(_e9019.x);
                    let _e9042 = unpack2x16float(_e9019.y);
                    let _e9044 = unpack2x16float(_e9019.z);
                    let _e9046 = unpack2x16float(_e9019.w);
                    let _e9048 = unpack2x16float(_e9022.x);
                    let _e9104 = ((((((((((vec3<f32>(_e9024.x, _e9024.y, _e9026.x) * 0.282095f) + (vec3<f32>(_e9026.y, _e9028.x, _e9028.y) * _e8523)) + (vec3<f32>(_e9030.x, _e9030.y, _e9032.x) * _e8524)) + (vec3<f32>(_e9032.y, _e9034.x, _e9034.y) * _e8525)) + (vec3<f32>(_e9036.x, _e9036.y, _e9038.x) * _e8527)) + (vec3<f32>(_e9038.y, _e9040.x, _e9040.y) * _e8529)) + (vec3<f32>(_e9042.x, _e9042.y, _e9044.x) * _e8533)) + (vec3<f32>(_e9044.y, _e9046.x, _e9046.y) * _e8534)) + (vec3<f32>(_e9048.x, _e9048.y, unpack2x16float(_e9022.y).x) * _e8538)) * _e9008);
                    let _e9111 = min((_e8520 + vec3<i32>(0i, 0i, 1i)), _e8539);
                    let _e9120 = (_e8490 + ((_e9111.x + (_e8516.x * (_e9111.y + (_e8516.y * _e9111.z)))) * 4i));
                    let _e9127 = ((((((vec3<f32>(_e9111) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8479) * _e8453) * 2f) - _e8453) - _e8452);
                    let _e9133 = (dot((_e9127 * inverseSqrt(max(dot(_e9127, _e9127), 0.0000000001f))), _e8494) + 1f);
                    let _e9140 = (_e9120 + 3i);
                    let _e9144 = global_5.member[_e9140][1u];
                    let _e9149 = (((_e8568 * _e8522.z) * ((0.25f * (_e9133 * _e9133)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9144).y > 0.5f)));
                    let _e9152 = global_5.member[_e9120];
                    let _e9156 = global_5.member[(_e9120 + 1i)];
                    let _e9160 = global_5.member[(_e9120 + 2i)];
                    let _e9163 = global_5.member[_e9140];
                    let _e9165 = unpack2x16float(_e9152.x);
                    let _e9167 = unpack2x16float(_e9152.y);
                    let _e9169 = unpack2x16float(_e9152.z);
                    let _e9171 = unpack2x16float(_e9152.w);
                    let _e9173 = unpack2x16float(_e9156.x);
                    let _e9175 = unpack2x16float(_e9156.y);
                    let _e9177 = unpack2x16float(_e9156.z);
                    let _e9179 = unpack2x16float(_e9156.w);
                    let _e9181 = unpack2x16float(_e9160.x);
                    let _e9183 = unpack2x16float(_e9160.y);
                    let _e9185 = unpack2x16float(_e9160.z);
                    let _e9187 = unpack2x16float(_e9160.w);
                    let _e9189 = unpack2x16float(_e9163.x);
                    let _e9245 = ((((((((((vec3<f32>(_e9165.x, _e9165.y, _e9167.x) * 0.282095f) + (vec3<f32>(_e9167.y, _e9169.x, _e9169.y) * _e8523)) + (vec3<f32>(_e9171.x, _e9171.y, _e9173.x) * _e8524)) + (vec3<f32>(_e9173.y, _e9175.x, _e9175.y) * _e8525)) + (vec3<f32>(_e9177.x, _e9177.y, _e9179.x) * _e8527)) + (vec3<f32>(_e9179.y, _e9181.x, _e9181.y) * _e8529)) + (vec3<f32>(_e9183.x, _e9183.y, _e9185.x) * _e8533)) + (vec3<f32>(_e9185.y, _e9187.x, _e9187.y) * _e8534)) + (vec3<f32>(_e9189.x, _e9189.y, unpack2x16float(_e9163.y).x) * _e8538)) * _e9149);
                    let _e9252 = min((_e8520 + vec3<i32>(1i, 0i, 1i)), _e8539);
                    let _e9261 = (_e8490 + ((_e9252.x + (_e8516.x * (_e9252.y + (_e8516.y * _e9252.z)))) * 4i));
                    let _e9268 = ((((((vec3<f32>(_e9252) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8479) * _e8453) * 2f) - _e8453) - _e8452);
                    let _e9274 = (dot((_e9268 * inverseSqrt(max(dot(_e9268, _e9268), 0.0000000001f))), _e8494) + 1f);
                    let _e9280 = (_e9261 + 3i);
                    let _e9284 = global_5.member[_e9280][1u];
                    let _e9289 = (((_e8710 * _e8522.z) * ((0.25f * (_e9274 * _e9274)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9284).y > 0.5f)));
                    let _e9292 = global_5.member[_e9261];
                    let _e9296 = global_5.member[(_e9261 + 1i)];
                    let _e9300 = global_5.member[(_e9261 + 2i)];
                    let _e9303 = global_5.member[_e9280];
                    let _e9305 = unpack2x16float(_e9292.x);
                    let _e9307 = unpack2x16float(_e9292.y);
                    let _e9309 = unpack2x16float(_e9292.z);
                    let _e9311 = unpack2x16float(_e9292.w);
                    let _e9313 = unpack2x16float(_e9296.x);
                    let _e9315 = unpack2x16float(_e9296.y);
                    let _e9317 = unpack2x16float(_e9296.z);
                    let _e9319 = unpack2x16float(_e9296.w);
                    let _e9321 = unpack2x16float(_e9300.x);
                    let _e9323 = unpack2x16float(_e9300.y);
                    let _e9325 = unpack2x16float(_e9300.z);
                    let _e9327 = unpack2x16float(_e9300.w);
                    let _e9329 = unpack2x16float(_e9303.x);
                    let _e9385 = ((((((((((vec3<f32>(_e9305.x, _e9305.y, _e9307.x) * 0.282095f) + (vec3<f32>(_e9307.y, _e9309.x, _e9309.y) * _e8523)) + (vec3<f32>(_e9311.x, _e9311.y, _e9313.x) * _e8524)) + (vec3<f32>(_e9313.y, _e9315.x, _e9315.y) * _e8525)) + (vec3<f32>(_e9317.x, _e9317.y, _e9319.x) * _e8527)) + (vec3<f32>(_e9319.y, _e9321.x, _e9321.y) * _e8529)) + (vec3<f32>(_e9323.x, _e9323.y, _e9325.x) * _e8533)) + (vec3<f32>(_e9325.y, _e9327.x, _e9327.y) * _e8534)) + (vec3<f32>(_e9329.x, _e9329.y, unpack2x16float(_e9303.y).x) * _e8538)) * _e9289);
                    let _e9392 = min((_e8520 + vec3<i32>(0i, 1i, 1i)), _e8539);
                    let _e9401 = (_e8490 + ((_e9392.x + (_e8516.x * (_e9392.y + (_e8516.y * _e9392.z)))) * 4i));
                    let _e9408 = ((((((vec3<f32>(_e9392) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8479) * _e8453) * 2f) - _e8453) - _e8452);
                    let _e9414 = (dot((_e9408 * inverseSqrt(max(dot(_e9408, _e9408), 0.0000000001f))), _e8494) + 1f);
                    let _e9420 = (_e9401 + 3i);
                    let _e9424 = global_5.member[_e9420][1u];
                    let _e9429 = (((_e8852 * _e8522.z) * ((0.25f * (_e9414 * _e9414)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9424).y > 0.5f)));
                    let _e9432 = global_5.member[_e9401];
                    let _e9436 = global_5.member[(_e9401 + 1i)];
                    let _e9440 = global_5.member[(_e9401 + 2i)];
                    let _e9443 = global_5.member[_e9420];
                    let _e9445 = unpack2x16float(_e9432.x);
                    let _e9447 = unpack2x16float(_e9432.y);
                    let _e9449 = unpack2x16float(_e9432.z);
                    let _e9451 = unpack2x16float(_e9432.w);
                    let _e9453 = unpack2x16float(_e9436.x);
                    let _e9455 = unpack2x16float(_e9436.y);
                    let _e9457 = unpack2x16float(_e9436.z);
                    let _e9459 = unpack2x16float(_e9436.w);
                    let _e9461 = unpack2x16float(_e9440.x);
                    let _e9463 = unpack2x16float(_e9440.y);
                    let _e9465 = unpack2x16float(_e9440.z);
                    let _e9467 = unpack2x16float(_e9440.w);
                    let _e9469 = unpack2x16float(_e9443.x);
                    let _e9525 = ((((((((((vec3<f32>(_e9445.x, _e9445.y, _e9447.x) * 0.282095f) + (vec3<f32>(_e9447.y, _e9449.x, _e9449.y) * _e8523)) + (vec3<f32>(_e9451.x, _e9451.y, _e9453.x) * _e8524)) + (vec3<f32>(_e9453.y, _e9455.x, _e9455.y) * _e8525)) + (vec3<f32>(_e9457.x, _e9457.y, _e9459.x) * _e8527)) + (vec3<f32>(_e9459.y, _e9461.x, _e9461.y) * _e8529)) + (vec3<f32>(_e9463.x, _e9463.y, _e9465.x) * _e8533)) + (vec3<f32>(_e9465.y, _e9467.x, _e9467.y) * _e8534)) + (vec3<f32>(_e9469.x, _e9469.y, unpack2x16float(_e9443.y).x) * _e8538)) * _e9429);
                    let _e9532 = min((_e8520 + vec3<i32>(1i, 1i, 1i)), _e8539);
                    let _e9541 = (_e8490 + ((_e9532.x + (_e8516.x * (_e9532.y + (_e8516.y * _e9532.z)))) * 4i));
                    let _e9548 = ((((((vec3<f32>(_e9532) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8479) * _e8453) * 2f) - _e8453) - _e8452);
                    let _e9554 = (dot((_e9548 * inverseSqrt(max(dot(_e9548, _e9548), 0.0000000001f))), _e8494) + 1f);
                    let _e9560 = (_e9541 + 3i);
                    let _e9564 = global_5.member[_e9560][1u];
                    let _e9569 = (((_e8993 * _e8522.z) * ((0.25f * (_e9554 * _e9554)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9564).y > 0.5f)));
                    let _e9572 = global_5.member[_e9541];
                    let _e9576 = global_5.member[(_e9541 + 1i)];
                    let _e9580 = global_5.member[(_e9541 + 2i)];
                    let _e9583 = global_5.member[_e9560];
                    let _e9585 = unpack2x16float(_e9572.x);
                    let _e9587 = unpack2x16float(_e9572.y);
                    let _e9589 = unpack2x16float(_e9572.z);
                    let _e9591 = unpack2x16float(_e9572.w);
                    let _e9593 = unpack2x16float(_e9576.x);
                    let _e9595 = unpack2x16float(_e9576.y);
                    let _e9597 = unpack2x16float(_e9576.z);
                    let _e9599 = unpack2x16float(_e9576.w);
                    let _e9601 = unpack2x16float(_e9580.x);
                    let _e9603 = unpack2x16float(_e9580.y);
                    let _e9605 = unpack2x16float(_e9580.z);
                    let _e9607 = unpack2x16float(_e9580.w);
                    let _e9609 = unpack2x16float(_e9583.x);
                    let _e9665 = ((((((((((vec3<f32>(_e9585.x, _e9585.y, _e9587.x) * 0.282095f) + (vec3<f32>(_e9587.y, _e9589.x, _e9589.y) * _e8523)) + (vec3<f32>(_e9591.x, _e9591.y, _e9593.x) * _e8524)) + (vec3<f32>(_e9593.y, _e9595.x, _e9595.y) * _e8525)) + (vec3<f32>(_e9597.x, _e9597.y, _e9599.x) * _e8527)) + (vec3<f32>(_e9599.y, _e9601.x, _e9601.y) * _e8529)) + (vec3<f32>(_e9603.x, _e9603.y, _e9605.x) * _e8533)) + (vec3<f32>(_e9605.y, _e9607.x, _e9607.y) * _e8534)) + (vec3<f32>(_e9609.x, _e9609.y, unpack2x16float(_e9583.y).x) * _e8538)) * _e9569);
                    let _e9670 = (((((((vec4<f32>(_e8680.x, _e8680.y, _e8680.z, _e8584) + vec4<f32>(_e8821.x, _e8821.y, _e8821.z, _e8725)) + vec4<f32>(_e8963.x, _e8963.y, _e8963.z, _e8867)) + vec4<f32>(_e9104.x, _e9104.y, _e9104.z, _e9008)) + vec4<f32>(_e9245.x, _e9245.y, _e9245.z, _e9149)) + vec4<f32>(_e9385.x, _e9385.y, _e9385.z, _e9289)) + vec4<f32>(_e9525.x, _e9525.y, _e9525.z, _e9429)) + vec4<f32>(_e9665.x, _e9665.y, _e9665.z, _e9569));
                    phi_29277_ = _e8415;
                    if (_e9670.w > 0.00001f) {
                        phi_29277_ = mix(_e8415, ((max(_e9670.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e9670.w)) * _e8484.z), vec3(_e8472));
                    }
                    let _e9682 = phi_29277_;
                    phi_29276_ = _e9682;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9684 = phi_29276_;
                    phi_28843_ = _e9684;
                    phi_28842_ = (_e8417 + 1i);
                }
            }
            let _e10098 = local_96;
            phi_28844_ = _e10098;
        }
        let _e9687 = phi_28844_;
        phi_28879_ = (_e9687 * _e2896);
    }
    let _e9690 = phi_28879_;
    let _e9693 = global.member_33[3u];
    phi_28880_ = _e9690;
    if (_e9693 > 0.5f) {
        phi_28880_ = (_e9690 / (vec3<f32>(1f, 1f, 1f) + _e9690));
    }
    let _e9698 = phi_28880_;
    global_33 = vec4<f32>(_e9698.x, _e9698.y, _e9698.z, _e528);
    let _e9703 = global_35;
    let _e9704 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e9704.w <= 0f) {
                phi_29064_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_29064_ = (((_e9704.xy / vec2(_e9704.w)) - (_e9703.xy / vec2(_e9703.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e9718 = phi_29064_;
    global_34 = _e9718;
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
