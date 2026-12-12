// Generated from mesh_mask_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 0e91227f3e4b675a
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
    member_35: vec4<f32>,
    member_36: vec4<f32>,
    member_37: mat4x4<f32>,
    member_38: vec4<f32>,
    member_39: vec4<f32>,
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
@group(2) @binding(28) 
var<storage> global_5: type_39;
@group(2) @binding(25) 
var<storage> global_6: type_44;
@group(2) @binding(27) 
var<storage> global_7: type_50;
var<private> global_8: vec3<f32>;
var<private> global_9: bool;
var<private> global_10: vec3<f32>;
@group(2) @binding(14) 
var global_11: texture_2d<f32>;
@group(2) @binding(17) 
var global_12: sampler;
@group(2) @binding(15) 
var global_13: texture_2d<f32>;
@group(2) @binding(23) 
var global_14: sampler;
@group(2) @binding(2) 
var<uniform> global_15: type_60;
var<private> global_16: vec4<f32>;
var<private> global_17: vec3<f32>;
var<private> global_18: vec3<f32>;
var<private> global_19: vec3<f32>;
var<private> global_20: vec3<f32>;
@group(2) @binding(11) 
var global_21: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_22: type_65;
@group(2) @binding(4) 
var<uniform> global_23: type_65;
@group(2) @binding(5) 
var<uniform> global_24: type_65;
@group(2) @binding(6) 
var<uniform> global_25: type_68;
@group(2) @binding(7) 
var<uniform> global_26: type_68;
@group(2) @binding(12) 
var global_27: texture_2d<f32>;
var<private> global_28: vec2<f32>;
@group(2) @binding(9) 
var global_29: texture_2d<f32>;
var<private> global_30: vec4<f32>;
var<private> global_31: vec4<f32>;
@group(2) @binding(10) 
var global_32: texture_2d<f32>;
@group(2) @binding(13) 
var global_33: texture_2d<f32>;
var<private> global_34: vec4<f32>;
var<private> global_35: vec2<f32>;
var<private> global_36: vec4<f32>;
var<private> global_37: vec4<f32>;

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
    var local_21: array<vec2<f32>, 3>;
    var local_22: array<vec2<f32>, 3>;
    var local_23: array<vec2<f32>, 3>;
    var local_24: array<vec2<f32>, 3>;
    var local_25: array<vec3<f32>, 4>;
    var local_26: array<vec3<f32>, 4>;
    var local_27: array<f32, 4>;
    var phi_28106_: vec2<f32>;
    var phi_28107_: vec2<f32>;
    var phi_28108_: vec2<f32>;
    var phi_28109_: vec2<f32>;
    var phi_28110_: vec2<f32>;
    var phi_28111_: vec2<f32>;
    var phi_28112_: vec2<f32>;
    var phi_28113_: vec2<f32>;
    var phi_28114_: vec2<f32>;
    var phi_28115_: vec4<f32>;
    var phi_28116_: vec4<f32>;
    var phi_28117_: vec4<f32>;
    var phi_28288_: vec4<f32>;
    var phi_28266_: vec2<f32>;
    var phi_28239_: vec4<f32>;
    var phi_28219_: vec2<f32>;
    var phi_28194_: vec4<f32>;
    var phi_28175_: vec2<f32>;
    var phi_28156_: vec3<f32>;
    var phi_28136_: vec3<f32>;
    var phi_28118_: vec4<f32>;
    var phi_28121_: vec3<f32>;
    var phi_28119_: f32;
    var local_28: vec3<f32>;
    var phi_29290_: vec2<f32>;
    var phi_29205_: f32;
    var phi_28316_: vec3<f32>;
    var phi_28124_: vec3<f32>;
    var phi_28151_: vec3<f32>;
    var phi_29077_: vec4<f32>;
    var phi_28133_: vec3<f32>;
    var phi_28125_: vec3<f32>;
    var phi_28206_: vec2<f32>;
    var phi_28207_: vec3<f32>;
    var phi_28257_: vec3<f32>;
    var phi_28250_: vec2<f32>;
    var phi_28251_: vec3<f32>;
    var phi_28306_: vec3<f32>;
    var phi_28299_: vec2<f32>;
    var phi_28300_: vec3<f32>;
    var phi_28307_: vec3<f32>;
    var phi_28127_: vec2<f32>;
    var phi_28128_: vec3<f32>;
    var phi_28310_: vec3<f32>;
    var phi_28309_: vec3<f32>;
    var phi_28308_: vec3<f32>;
    var phi_8952_: bool;
    var phi_8959_: bool;
    var phi_8966_: bool;
    var phi_28329_: i32;
    var phi_28330_: f32;
    var phi_28337_: vec2<f32>;
    var phi_28336_: i32;
    var local_29: vec2<f32>;
    var phi_28338_: vec2<f32>;
    var phi_28346_: vec3<f32>;
    var phi_28347_: vec3<f32>;
    var phi_28362_: vec3<f32>;
    var phi_28359_: vec3<f32>;
    var phi_29587_: f32;
    var phi_29490_: f32;
    var phi_29389_: f32;
    var phi_28361_: vec3<f32>;
    var phi_28358_: vec3<f32>;
    var phi_28363_: f32;
    var phi_5994_: bool;
    var phi_28475_: vec3<f32>;
    var phi_28366_: i32;
    var phi_10005_: bool;
    var local_30: i32;
    var local_31: i32;
    var phi_28368_: f32;
    var local_32: i32;
    var local_33: i32;
    var phi_10195_: bool;
    var phi_10202_: bool;
    var phi_10209_: bool;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: f32;
    var phi_28385_: vec2<f32>;
    var phi_28383_: f32;
    var phi_28382_: f32;
    var phi_28381_: i32;
    var local_38: f32;
    var local_39: f32;
    var phi_28373_: f32;
    var phi_28370_: i32;
    var phi_28379_: f32;
    var phi_28376_: i32;
    var local_40: f32;
    var phi_28380_: f32;
    var phi_28384_: f32;
    var phi_28386_: f32;
    var local_41: i32;
    var local_42: i32;
    var local_43: i32;
    var local_44: bool;
    var phi_28397_: f32;
    var phi_10681_: bool;
    var phi_10688_: bool;
    var phi_10695_: bool;
    var local_45: f32;
    var phi_28415_: vec2<f32>;
    var phi_28413_: f32;
    var phi_28412_: f32;
    var phi_28411_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_28403_: f32;
    var phi_28400_: i32;
    var phi_28409_: f32;
    var phi_28406_: i32;
    var local_48: f32;
    var phi_28410_: f32;
    var phi_28414_: f32;
    var phi_28416_: f32;
    var phi_28442_: f32;
    var phi_28439_: vec3<f32>;
    var phi_28441_: f32;
    var phi_28438_: vec3<f32>;
    var phi_28444_: vec3<f32>;
    var phi_28443_: f32;
    var local_49: f32;
    var local_50: f32;
    var phi_28504_: f32;
    var phi_28503_: f32;
    var phi_28502_: f32;
    var phi_28501_: i32;
    var phi_28511_: f32;
    var phi_28519_: f32;
    var phi_28515_: f32;
    var phi_28510_: f32;
    var phi_28506_: i32;
    var phi_31341_: f32;
    var phi_11184_: bool;
    var phi_11192_: bool;
    var local_51: f32;
    var phi_31345_: f32;
    var phi_31353_: f32;
    var phi_31352_: f32;
    var phi_31350_: f32;
    var phi_31342_: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var phi_28505_: f32;
    var phi_28524_: f32;
    var phi_29722_: f32;
    var phi_29721_: f32;
    var phi_29366_: vec3<f32>;
    var phi_28894_: vec4<f32>;
    var phi_29020_: vec4<f32>;
    var phi_29021_: vec4<f32>;
    var phi_29022_: vec4<f32>;
    var phi_29023_: f32;
    var phi_29048_: vec4<f32>;
    var phi_29060_: vec4<f32>;
    var phi_29061_: vec4<f32>;
    var phi_29062_: vec4<f32>;
    var phi_29141_: f32;
    var phi_29825_: f32;
    var phi_30634_: vec3<f32>;
    var phi_30633_: i32;
    var local_56: vec3<f32>;
    var phi_30635_: vec3<f32>;
    var phi_30645_: vec3<f32>;
    var phi_30644_: i32;
    var phi_31334_: f32;
    var phi_31411_: vec3<f32>;
    var phi_31410_: vec3<f32>;
    var local_57: vec3<f32>;
    var phi_30794_: vec3<f32>;
    var phi_30764_: vec3<f32>;
    var phi_30657_: f32;
    var phi_30654_: vec3<f32>;
    var phi_30651_: f32;
    var phi_30650_: f32;
    var phi_30649_: i32;
    var phi_31440_: f32;
    var phi_31437_: vec3<f32>;
    var phi_31438_: f32;
    var phi_31435_: vec3<f32>;
    var phi_31426_: f32;
    var phi_31421_: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: f32;
    var local_63: f32;
    var local_64: vec3<f32>;
    var local_65: f32;
    var local_66: f32;
    var phi_30742_: f32;
    var phi_30723_: vec3<f32>;
    var phi_30714_: f32;
    var phi_30691_: bool;
    var phi_30774_: vec3<f32>;
    var phi_30775_: vec3<f32>;
    var phi_30807_: vec3<f32>;
    var phi_30808_: vec3<f32>;
    var phi_30804_: u32;
    var phi_15075_: bool;
    var phi_15082_: bool;
    var phi_15089_: bool;
    var phi_15096_: bool;
    var phi_31227_: vec2<f32>;
    var phi_31225_: f32;
    var phi_31224_: f32;
    var phi_31223_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_31215_: f32;
    var phi_31212_: i32;
    var phi_31221_: f32;
    var phi_31218_: i32;
    var local_69: f32;
    var phi_31222_: f32;
    var phi_31226_: f32;
    var phi_15168_: bool;
    var phi_31195_: i32;
    var phi_31194_: i32;
    var phi_31192_: f32;
    var phi_31211_: vec2<f32>;
    var phi_31209_: f32;
    var phi_31208_: f32;
    var phi_31207_: i32;
    var local_70: f32;
    var local_71: f32;
    var phi_31199_: f32;
    var phi_31196_: i32;
    var phi_31205_: f32;
    var phi_31202_: i32;
    var local_72: f32;
    var phi_31206_: f32;
    var phi_31210_: f32;
    var phi_31228_: f32;
    var phi_31291_: vec3<f32>;
    var phi_30806_: vec3<f32>;
    var phi_29171_: vec4<f32>;
    var phi_29185_: vec4<f32>;
    var phi_29186_: vec4<f32>;
    var phi_29187_: vec4<f32>;
    var phi_29376_: f32;
    var phi_29375_: f32;
    var phi_29676_: f32;
    var phi_29675_: f32;
    var phi_29674_: vec3<f32>;
    var phi_29705_: vec3<f32>;
    var phi_29704_: vec3<f32>;
    var phi_29709_: f32;
    var phi_29708_: f32;
    var phi_29839_: vec3<f32>;
    var phi_29742_: vec3<f32>;
    var phi_29741_: i32;
    var local_73: vec3<f32>;
    var phi_29745_: i32;
    var phi_29746_: i32;
    var phi_29752_: i32;
    var phi_29753_: i32;
    var phi_29796_: vec3<f32>;
    var phi_29784_: vec2<f32>;
    var phi_29760_: vec3<f32>;
    var phi_6580_: bool;
    var phi_29780_: f32;
    var phi_29779_: vec3<f32>;
    var phi_29778_: i32;
    var local_74: vec3<f32>;
    var local_75: f32;
    var phi_29781_: vec3<f32>;
    var phi_29805_: vec3<f32>;
    var phi_29846_: vec3<f32>;
    var phi_29845_: i32;
    var phi_30628_: f32;
    var phi_31355_: vec3<f32>;
    var phi_31354_: vec3<f32>;
    var phi_29847_: vec3<f32>;
    var phi_29870_: i32;
    var phi_29871_: i32;
    var phi_29877_: i32;
    var phi_29878_: i32;
    var phi_29884_: vec3<f32>;
    var phi_29966_: vec3<f32>;
    var phi_29900_: f32;
    var phi_29899_: i32;
    var phi_29901_: f32;
    var phi_29902_: vec3<f32>;
    var phi_29903_: vec3<f32>;
    var phi_29904_: i32;
    var phi_29905_: i32;
    var phi_29911_: vec2<u32>;
    var phi_29913_: vec2<u32>;
    var phi_29916_: vec2<u32>;
    var phi_29917_: vec2<u32>;
    var phi_29918_: i32;
    var phi_29919_: i32;
    var phi_29925_: vec2<u32>;
    var phi_29927_: vec2<u32>;
    var phi_29930_: vec2<u32>;
    var phi_29931_: vec2<u32>;
    var phi_31369_: vec3<f32>;
    var phi_31368_: f32;
    var local_76: f32;
    var local_77: vec3<f32>;
    var phi_6702_: bool;
    var phi_30041_: f32;
    var phi_30040_: vec3<f32>;
    var phi_30039_: i32;
    var local_78: vec3<f32>;
    var local_79: f32;
    var phi_30042_: vec3<f32>;
    var phi_30076_: vec3<f32>;
    var phi_30075_: vec3<f32>;
    var phi_30389_: vec3<f32>;
    var phi_30334_: vec3<f32>;
    var phi_30281_: vec3<f32>;
    var phi_30194_: vec3<f32>;
    var phi_30189_: vec3<f32>;
    var phi_30187_: vec2<f32>;
    var phi_30185_: f32;
    var phi_30182_: vec3<f32>;
    var phi_30180_: vec3<f32>;
    var phi_30179_: f32;
    var phi_30178_: f32;
    var phi_30177_: i32;
    var phi_30199_: vec3<f32>;
    var phi_31392_: vec3<f32>;
    var phi_31398_: f32;
    var phi_31395_: vec3<f32>;
    var phi_31404_: vec3<f32>;
    var phi_31402_: vec3<f32>;
    var phi_31400_: vec2<f32>;
    var phi_31403_: vec3<f32>;
    var phi_31401_: vec3<f32>;
    var phi_31399_: vec2<f32>;
    var phi_31396_: f32;
    var phi_31393_: vec3<f32>;
    var phi_31389_: vec3<f32>;
    var phi_31384_: f32;
    var phi_31379_: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: f32;
    var local_83: vec3<f32>;
    var local_84: vec3<f32>;
    var local_85: vec3<f32>;
    var phi_30269_: vec3<f32>;
    var local_86: f32;
    var local_87: f32;
    var local_88: f32;
    var local_89: vec3<f32>;
    var local_90: f32;
    var local_91: f32;
    var local_92: vec2<f32>;
    var local_93: vec3<f32>;
    var phi_30190_: vec3<f32>;
    var local_94: vec2<f32>;
    var local_95: vec3<f32>;
    var phi_30195_: vec3<f32>;
    var local_96: f32;
    var local_97: f32;
    var local_98: vec2<f32>;
    var phi_30270_: f32;
    var phi_30260_: vec3<f32>;
    var phi_30251_: vec3<f32>;
    var phi_30242_: f32;
    var phi_30234_: vec3<f32>;
    var phi_30227_: vec3<f32>;
    var phi_30220_: vec2<f32>;
    var phi_30219_: bool;
    var phi_30291_: vec3<f32>;
    var phi_30292_: vec3<f32>;
    var local_99: bool;
    var phi_30361_: vec3<f32>;
    var local_100: i32;
    var phi_30362_: vec3<f32>;
    var phi_30586_: vec3<f32>;
    var phi_30585_: vec3<f32>;
    var phi_30399_: u32;
    var phi_22072_: bool;
    var phi_22079_: bool;
    var phi_22086_: bool;
    var phi_22093_: bool;
    var phi_30435_: vec2<f32>;
    var phi_30433_: f32;
    var phi_30432_: f32;
    var phi_30431_: i32;
    var local_101: f32;
    var local_102: f32;
    var phi_30423_: f32;
    var phi_30420_: i32;
    var phi_30429_: f32;
    var phi_30426_: i32;
    var local_103: f32;
    var phi_30430_: f32;
    var phi_30434_: f32;
    var phi_22165_: bool;
    var phi_30403_: i32;
    var phi_30402_: i32;
    var phi_30400_: f32;
    var phi_30419_: vec2<f32>;
    var phi_30417_: f32;
    var phi_30416_: f32;
    var phi_30415_: i32;
    var local_104: f32;
    var local_105: f32;
    var phi_30407_: f32;
    var phi_30404_: i32;
    var phi_30413_: f32;
    var phi_30410_: i32;
    var local_106: f32;
    var phi_30414_: f32;
    var phi_30418_: f32;
    var phi_30436_: f32;
    var phi_30583_: vec3<f32>;
    var phi_30809_: vec3<f32>;
    var phi_30810_: vec3<f32>;
    var phi_30805_: vec3<f32>;
    var phi_30908_: f32;
    var phi_30911_: f32;
    var phi_30934_: vec3<f32>;
    var phi_30933_: i32;
    var local_107: vec3<f32>;
    var phi_30935_: vec3<f32>;
    var phi_30939_: vec3<f32>;
    var phi_30938_: i32;
    var phi_31187_: f32;
    var phi_31451_: vec3<f32>;
    var phi_31450_: vec3<f32>;
    var phi_30940_: vec3<f32>;
    var phi_30975_: vec3<f32>;
    var phi_30976_: vec3<f32>;
    var phi_31186_: vec2<f32>;
    var local_108: vec2<f32>;
    var local_109: f32;
    var local_110: f32;
    var local_111: f32;
    var local_112: f32;
    var local_113: f32;
    var local_114: f32;
    var local_115: vec3<f32>;
    var local_116: vec3<f32>;
    var local_117: f32;
    var local_118: f32;
    var local_119: vec3<f32>;
    var local_120: vec3<f32>;
    var local_121: vec3<f32>;
    var local_122: f32;
    var local_123: f32;
    var local_124: vec3<f32>;
    var local_125: vec3<f32>;

    let _e350 = global_15.member_2;
    let _e352 = global_28;
    let _e356 = global_15.member_2[2u];
    let _e359 = global_15.member_3;
    let _e364 = global_15.member_3[2u];
    let _e366 = vec2<f32>((dot(_e350.xy, _e352) + _e356), (dot(_e359.xy, _e352) + _e364));
    let _e369 = global_15.member_7[0u];
    let _e370 = (_e369 > 0f);
    if _e370 {
        let _e373 = global_15.member_7[1u];
        let _e374 = global_18;
        let _e375 = global_19;
        let _e376 = global_20;
        let _e379 = global_8;
        let _e382 = normalize((transpose(mat3x3<f32>(_e374, _e375, _e376)) * normalize(_e379)));
        let _e385 = max((abs(_e382) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e386 = (_e385 * _e385);
        let _e394 = (_e386 / vec3(max(((_e386.x + _e386.y) + _e386.z), 0.00000001f)));
        let _e395 = global_17;
        let _e396 = (_e395 * _e369);
        let _e397 = dpdx(_e395);
        let _e398 = (_e397 * _e369);
        let _e399 = dpdy(_e395);
        let _e400 = (_e399 * _e369);
        let _e402 = global_15.member_7;
        let _e403 = _e402.zw;
        let _e406 = ((_e373 > 0.5f) && (_e373 < 1.5f));
        if _e406 {
            phi_28106_ = _e396.yz;
        } else {
            phi_28106_ = vec2<f32>(_e396.z, -(_e396.y));
        }
        let _e413 = phi_28106_;
        let _e414 = (_e413 + _e403);
        let _e415 = (_e373 > 1.5f);
        if _e415 {
            phi_28107_ = _e396.zx;
        } else {
            phi_28107_ = _e396.xz;
        }
        let _e419 = phi_28107_;
        let _e420 = (_e419 + _e403);
        if _e406 {
            phi_28108_ = _e396.yx;
        } else {
            phi_28108_ = vec2<f32>(_e396.x, -(_e396.y));
        }
        let _e427 = phi_28108_;
        let _e428 = (_e427 + _e403);
        if _e406 {
            phi_28109_ = _e398.yz;
        } else {
            phi_28109_ = vec2<f32>(_e398.z, -(_e398.y));
        }
        let _e435 = phi_28109_;
        if _e406 {
            phi_28110_ = _e400.yz;
        } else {
            phi_28110_ = vec2<f32>(_e400.z, -(_e400.y));
        }
        let _e442 = phi_28110_;
        let _e447 = vec4<f32>(_e435.x, _e435.y, _e442.x, _e442.y);
        if _e415 {
            phi_28111_ = _e398.zx;
        } else {
            phi_28111_ = _e398.xz;
        }
        let _e451 = phi_28111_;
        if _e415 {
            phi_28112_ = _e400.zx;
        } else {
            phi_28112_ = _e400.xz;
        }
        let _e455 = phi_28112_;
        let _e460 = vec4<f32>(_e451.x, _e451.y, _e455.x, _e455.y);
        if _e406 {
            phi_28113_ = _e398.yx;
        } else {
            phi_28113_ = vec2<f32>(_e398.x, -(_e398.y));
        }
        let _e467 = phi_28113_;
        if _e406 {
            phi_28114_ = _e400.yx;
        } else {
            phi_28114_ = vec2<f32>(_e400.x, -(_e400.y));
        }
        let _e474 = phi_28114_;
        let _e479 = vec4<f32>(_e467.x, _e467.y, _e474.x, _e474.y);
        phi_28115_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e394.x > 0f) {
            let _e484 = textureSampleGrad(global_29, global_12, _e414, _e447.xy, _e447.zw);
            phi_28115_ = (_e484 * _e394.x);
        }
        let _e487 = phi_28115_;
        phi_28116_ = _e487;
        if (_e394.y > 0f) {
            let _e492 = textureSampleGrad(global_29, global_12, _e420, _e460.xy, _e460.zw);
            phi_28116_ = (_e487 + (_e492 * _e394.y));
        }
        let _e496 = phi_28116_;
        phi_28117_ = _e496;
        if (_e394.z > 0f) {
            let _e501 = textureSampleGrad(global_29, global_12, _e428, _e479.xy, _e479.zw);
            phi_28117_ = (_e496 + (_e501 * _e394.z));
        }
        let _e505 = phi_28117_;
        phi_28288_ = _e479;
        phi_28266_ = _e428;
        phi_28239_ = _e460;
        phi_28219_ = _e420;
        phi_28194_ = _e447;
        phi_28175_ = _e414;
        phi_28156_ = _e394;
        phi_28136_ = _e382;
        phi_28118_ = _e505;
    } else {
        let _e506 = textureSample(global_29, global_12, _e366);
        phi_28288_ = vec4<f32>();
        phi_28266_ = vec2<f32>();
        phi_28239_ = vec4<f32>();
        phi_28219_ = vec2<f32>();
        phi_28194_ = vec4<f32>();
        phi_28175_ = vec2<f32>();
        phi_28156_ = vec3<f32>();
        phi_28136_ = vec3<f32>();
        phi_28118_ = _e506;
    }
    let _e508 = phi_28288_;
    let _e510 = phi_28266_;
    let _e512 = phi_28239_;
    let _e514 = phi_28219_;
    let _e516 = phi_28194_;
    let _e518 = phi_28175_;
    let _e520 = phi_28156_;
    let _e522 = phi_28136_;
    let _e524 = phi_28118_;
    let _e525 = global_30;
    let _e526 = _e525.xyz;
    let _e528 = global_15.member;
    let _e531 = _e524.xyz;
    let _e532 = ((_e526 * _e528.xyz) * _e531);
    let _e535 = global_15.member[3u];
    let _e540 = global_15.member_6[0u];
    if ((_e535 * _e524.w) < _e540) {
        discard;
    }
    let _e543 = global_30[3u];
    let _e546 = global_15.member_1[0u];
    phi_28121_ = _e532;
    if (_e546 > 0.5f) {
        let _e548 = global_10;
        let _e551 = floor((_e548.xz * vec2<f32>(0.5f, 0.5f)));
        let _e555 = abs((_e551.x + _e551.y));
        phi_28121_ = (_e532 * select(0.75f, 1f, ((_e555 - (floor((_e555 / 2f)) * 2f)) < 0.5f)));
    }
    let _e564 = phi_28121_;
    let _e567 = global_15.member_3[3u];
    phi_29290_ = vec2<f32>(0f, 0f);
    phi_29205_ = 0f;
    phi_28316_ = _e564;
    if (_e567 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e572 = global_15.member_2[3u];
                let _e574 = vec4<f32>(_e572, _e567, 0f, 0f).xyy;
                let _e576 = floor((_e574 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e578 = (_e574 - (_e576 * 65536f));
                let _e580 = floor((_e578 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e582 = (_e578 - (_e580 * 256f));
                let _e594 = (_e576.y - 128f);
                let _e601 = (floor((_e594 * 0.03125f)) * 0.33333334f);
                let _e605 = global_8;
                let _e606 = normalize(_e605);
                let _e607 = global_16;
                let _e608 = _e607.xyz;
                let _e609 = dot(_e606, _e608);
                let _e615 = ((_e609 / max(length((_e608 - (_e606 * _e609))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e582.x, _e580.x, _e576.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_108 = (vec2<f32>(_e582.y, _e580.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e615) < -2f) {
                    phi_28119_ = 0f;
                    break;
                }
                let _e618 = global_17;
                let _e619 = (_e618 * (4f * exp2(((_e594 - (floor((_e594 / 32f)) * 32f)) * 0.33333334f))));
                let _e620 = floor(_e619);
                let _e621 = (_e619 - _e620);
                let _e625 = ((_e621 * _e621) * (vec3<f32>(3f, 3f, 3f) - (_e621 * 2f)));
                let _e627 = bitcast<vec3<u32>>(vec3<i32>(_e620));
                let _e636 = ((((_e627.x * 1597334677u) ^ (_e627.y * 3812015801u)) ^ (_e627.z * 2798796415u)) * 1597334677u);
                let _e645 = bitcast<vec3<u32>>(vec3<i32>((_e620 + vec3<f32>(1f, 0f, 0f))));
                let _e654 = ((((_e645.x * 1597334677u) ^ (_e645.y * 3812015801u)) ^ (_e645.z * 2798796415u)) * 1597334677u);
                let _e665 = bitcast<vec3<u32>>(vec3<i32>((_e620 + vec3<f32>(0f, 1f, 0f))));
                let _e674 = ((((_e665.x * 1597334677u) ^ (_e665.y * 3812015801u)) ^ (_e665.z * 2798796415u)) * 1597334677u);
                let _e683 = bitcast<vec3<u32>>(vec3<i32>((_e620 + vec3<f32>(1f, 1f, 0f))));
                let _e692 = ((((_e683.x * 1597334677u) ^ (_e683.y * 3812015801u)) ^ (_e683.z * 2798796415u)) * 1597334677u);
                let _e704 = bitcast<vec3<u32>>(vec3<i32>((_e620 + vec3<f32>(0f, 0f, 1f))));
                let _e713 = ((((_e704.x * 1597334677u) ^ (_e704.y * 3812015801u)) ^ (_e704.z * 2798796415u)) * 1597334677u);
                let _e722 = bitcast<vec3<u32>>(vec3<i32>((_e620 + vec3<f32>(1f, 0f, 1f))));
                let _e731 = ((((_e722.x * 1597334677u) ^ (_e722.y * 3812015801u)) ^ (_e722.z * 2798796415u)) * 1597334677u);
                let _e741 = bitcast<vec3<u32>>(vec3<i32>((_e620 + vec3<f32>(0f, 1f, 1f))));
                let _e750 = ((((_e741.x * 1597334677u) ^ (_e741.y * 3812015801u)) ^ (_e741.z * 2798796415u)) * 1597334677u);
                let _e759 = bitcast<vec3<u32>>(vec3<i32>((_e620 + vec3<f32>(1f, 1f, 1f))));
                let _e768 = ((((_e759.x * 1597334677u) ^ (_e759.y * 3812015801u)) ^ (_e759.z * 2798796415u)) * 1597334677u);
                let _e781 = ((_e619 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e782 = floor(_e781);
                let _e783 = (_e781 - _e782);
                let _e787 = ((_e783 * _e783) * (vec3<f32>(3f, 3f, 3f) - (_e783 * 2f)));
                let _e789 = bitcast<vec3<u32>>(vec3<i32>(_e782));
                let _e798 = ((((_e789.x * 1597334677u) ^ (_e789.y * 3812015801u)) ^ (_e789.z * 2798796415u)) * 1597334677u);
                let _e807 = bitcast<vec3<u32>>(vec3<i32>((_e782 + vec3<f32>(1f, 0f, 0f))));
                let _e816 = ((((_e807.x * 1597334677u) ^ (_e807.y * 3812015801u)) ^ (_e807.z * 2798796415u)) * 1597334677u);
                let _e827 = bitcast<vec3<u32>>(vec3<i32>((_e782 + vec3<f32>(0f, 1f, 0f))));
                let _e836 = ((((_e827.x * 1597334677u) ^ (_e827.y * 3812015801u)) ^ (_e827.z * 2798796415u)) * 1597334677u);
                let _e845 = bitcast<vec3<u32>>(vec3<i32>((_e782 + vec3<f32>(1f, 1f, 0f))));
                let _e854 = ((((_e845.x * 1597334677u) ^ (_e845.y * 3812015801u)) ^ (_e845.z * 2798796415u)) * 1597334677u);
                let _e866 = bitcast<vec3<u32>>(vec3<i32>((_e782 + vec3<f32>(0f, 0f, 1f))));
                let _e875 = ((((_e866.x * 1597334677u) ^ (_e866.y * 3812015801u)) ^ (_e866.z * 2798796415u)) * 1597334677u);
                let _e884 = bitcast<vec3<u32>>(vec3<i32>((_e782 + vec3<f32>(1f, 0f, 1f))));
                let _e893 = ((((_e884.x * 1597334677u) ^ (_e884.y * 3812015801u)) ^ (_e884.z * 2798796415u)) * 1597334677u);
                let _e903 = bitcast<vec3<u32>>(vec3<i32>((_e782 + vec3<f32>(0f, 1f, 1f))));
                let _e912 = ((((_e903.x * 1597334677u) ^ (_e903.y * 3812015801u)) ^ (_e903.z * 2798796415u)) * 1597334677u);
                let _e921 = bitcast<vec3<u32>>(vec3<i32>((_e782 + vec3<f32>(1f, 1f, 1f))));
                let _e930 = ((((_e921.x * 1597334677u) ^ (_e921.y * 3812015801u)) ^ (_e921.z * 2798796415u)) * 1597334677u);
                let _e943 = mix(0.45f, 0.05f, _e601);
                phi_28119_ = smoothstep(-(_e943), _e943, ((_e615 + -24.45f) + ((((mix(mix(mix((f32(((_e636 ^ (_e636 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e654 ^ (_e654 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e625.x), mix((f32(((_e674 ^ (_e674 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e692 ^ (_e692 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e625.x), _e625.y), mix(mix((f32(((_e713 ^ (_e713 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e731 ^ (_e731 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e625.x), mix((f32(((_e750 ^ (_e750 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e768 ^ (_e768 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e625.x), _e625.y), _e625.z) * 0.65f) + (mix(mix(mix((f32(((_e798 ^ (_e798 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e816 ^ (_e816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e787.x), mix((f32(((_e836 ^ (_e836 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e854 ^ (_e854 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e787.x), _e787.y), mix(mix((f32(((_e875 ^ (_e875 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e893 ^ (_e893 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e787.x), mix((f32(((_e912 ^ (_e912 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e930 ^ (_e930 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e787.x), _e787.y), _e787.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e601))));
                break;
            }
        }
        let _e952 = phi_28119_;
        let _e954 = local_28;
        let _e10329 = local_108;
        phi_29290_ = _e10329;
        phi_29205_ = _e952;
        phi_28316_ = mix(_e564, ((_e526 * _e954) * mix(vec3<f32>(1f, 1f, 1f), (_e531 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e952));
    }
    let _e962 = phi_29290_;
    let _e964 = phi_29205_;
    let _e966 = phi_28316_;
    let _e967 = global_8;
    let _e968 = normalize(_e967);
    let _e971 = global_15.member_6[3u];
    let _e972 = (_e971 < -0.5f);
    phi_29077_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_28133_ = _e522;
    phi_28125_ = _e968;
    if _e972 {
        let _e973 = textureSample(global_27, global_12, _e352);
        let _e974 = global_16;
        let _e975 = _e974.xyz;
        let _e978 = (_e975 - (_e968 * dot(_e968, _e975)));
        phi_28124_ = _e968;
        if (dot(_e978, _e978) > 0.000000000001f) {
            let _e981 = normalize(_e978);
            let _e984 = global_16[3u];
            phi_28124_ = normalize((((_e981 * ((_e973.x * 2f) - 1f)) + ((cross(_e968, _e981) * select(1f, -1f, (_e984 < 0f))) * ((_e973.y * 2f) - 1f))) + (_e968 * ((_e973.z * 2f) - 1f))));
        }
        let _e1004 = phi_28124_;
        phi_28151_ = _e522;
        if _e370 {
            let _e1005 = global_18;
            let _e1006 = global_19;
            let _e1007 = global_20;
            phi_28151_ = normalize((transpose(mat3x3<f32>(_e1005, _e1006, _e1007)) * _e1004));
        }
        let _e1013 = phi_28151_;
        phi_29077_ = _e973;
        phi_28133_ = _e1013;
        phi_28125_ = _e1004;
    }
    let _e1015 = phi_29077_;
    let _e1017 = phi_28133_;
    let _e1019 = phi_28125_;
    let _e1022 = global_15.member_6[1u];
    let _e1023 = (_e1022 > 0.5f);
    if (_e1023 && _e370) {
        let _e1027 = global_15.member_7[1u];
        let _e1030 = ((_e1027 > 0.5f) && (_e1027 < 1.5f));
        let _e1032 = sign((_e1017 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_28257_ = vec3<f32>(0f, 0f, 0f);
        if (_e520.x > 0f) {
            let _e1035 = vec3(_e1030);
            let _e1036 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1035);
            let _e1037 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1035);
            let _e1039 = vec3<f32>(_e1032.x, 0f, 0f);
            let _e1042 = textureSampleGrad(global_21, global_12, _e518, _e516.xy, _e516.zw);
            let _e1045 = global_15.member_6[2u];
            if (_e1045 > 0.5f) {
                if (_e1045 > 1.5f) {
                    phi_28206_ = _e1042.xw;
                } else {
                    phi_28206_ = _e1042.xy;
                }
                let _e1051 = phi_28206_;
                let _e1053 = ((_e1051 * 2f) - vec2<f32>(1f, 1f));
                phi_28207_ = vec3<f32>(_e1053.x, _e1053.y, sqrt(clamp((1f - dot(_e1053, _e1053)), 0f, 1f)));
            } else {
                phi_28207_ = ((_e1042.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1065 = phi_28207_;
            let _e1068 = global_15.member_4[2u];
            let _e1070 = (_e1065.xy * _e1068);
            let _e1075 = vec3<f32>(_e1070.x, _e1065.y, _e1065.z);
            let _e1085 = (vec3<f32>(dot(_e1017, _e1036), dot(_e1017, _e1037), dot(_e1017, _e1039)) + vec3<f32>(0f, 0f, 1f));
            let _e1086 = (vec3<f32>(_e1075.x, _e1070.y, _e1075.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1092 = (((_e1085 * dot(_e1085, _e1086)) / vec3(_e1085.z)) - _e1086);
            phi_28257_ = ((((_e1036 * _e1092.x) + (_e1037 * _e1092.y)) + (_e1039 * _e1092.z)) * _e520.x);
        }
        let _e1103 = phi_28257_;
        phi_28306_ = _e1103;
        if (_e520.y > 0f) {
            let _e1107 = vec3((_e1027 > 1.5f));
            let _e1108 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1107);
            let _e1109 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1107);
            let _e1111 = vec3<f32>(0f, _e1032.y, 0f);
            let _e1114 = textureSampleGrad(global_21, global_12, _e514, _e512.xy, _e512.zw);
            let _e1117 = global_15.member_6[2u];
            if (_e1117 > 0.5f) {
                if (_e1117 > 1.5f) {
                    phi_28250_ = _e1114.xw;
                } else {
                    phi_28250_ = _e1114.xy;
                }
                let _e1123 = phi_28250_;
                let _e1125 = ((_e1123 * 2f) - vec2<f32>(1f, 1f));
                phi_28251_ = vec3<f32>(_e1125.x, _e1125.y, sqrt(clamp((1f - dot(_e1125, _e1125)), 0f, 1f)));
            } else {
                phi_28251_ = ((_e1114.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1137 = phi_28251_;
            let _e1140 = global_15.member_4[2u];
            let _e1142 = (_e1137.xy * _e1140);
            let _e1147 = vec3<f32>(_e1142.x, _e1137.y, _e1137.z);
            let _e1157 = (vec3<f32>(dot(_e1017, _e1108), dot(_e1017, _e1109), dot(_e1017, _e1111)) + vec3<f32>(0f, 0f, 1f));
            let _e1158 = (vec3<f32>(_e1147.x, _e1142.y, _e1147.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1164 = (((_e1157 * dot(_e1157, _e1158)) / vec3(_e1157.z)) - _e1158);
            phi_28306_ = (_e1103 + ((((_e1108 * _e1164.x) + (_e1109 * _e1164.y)) + (_e1111 * _e1164.z)) * _e520.y));
        }
        let _e1176 = phi_28306_;
        phi_28307_ = _e1176;
        if (_e520.z > 0f) {
            let _e1179 = vec3(_e1030);
            let _e1180 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1179);
            let _e1181 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1179);
            let _e1183 = vec3<f32>(0f, 0f, _e1032.z);
            let _e1186 = textureSampleGrad(global_21, global_12, _e510, _e508.xy, _e508.zw);
            let _e1189 = global_15.member_6[2u];
            if (_e1189 > 0.5f) {
                if (_e1189 > 1.5f) {
                    phi_28299_ = _e1186.xw;
                } else {
                    phi_28299_ = _e1186.xy;
                }
                let _e1195 = phi_28299_;
                let _e1197 = ((_e1195 * 2f) - vec2<f32>(1f, 1f));
                phi_28300_ = vec3<f32>(_e1197.x, _e1197.y, sqrt(clamp((1f - dot(_e1197, _e1197)), 0f, 1f)));
            } else {
                phi_28300_ = ((_e1186.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1209 = phi_28300_;
            let _e1212 = global_15.member_4[2u];
            let _e1214 = (_e1209.xy * _e1212);
            let _e1219 = vec3<f32>(_e1214.x, _e1209.y, _e1209.z);
            let _e1229 = (vec3<f32>(dot(_e1017, _e1180), dot(_e1017, _e1181), dot(_e1017, _e1183)) + vec3<f32>(0f, 0f, 1f));
            let _e1230 = (vec3<f32>(_e1219.x, _e1214.y, _e1219.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1236 = (((_e1229 * dot(_e1229, _e1230)) / vec3(_e1229.z)) - _e1230);
            phi_28307_ = (_e1176 + ((((_e1180 * _e1236.x) + (_e1181 * _e1236.y)) + (_e1183 * _e1236.z)) * _e520.z));
        }
        let _e1248 = phi_28307_;
        let _e1249 = global_18;
        let _e1250 = global_19;
        let _e1251 = global_20;
        let _e1254 = cross(_e1249, _e1250);
        phi_28308_ = normalize(((mat3x3<f32>(cross(_e1250, _e1251), cross(_e1251, _e1249), _e1254) * _e1248) * select(1f, -1f, (dot(_e1254, _e1251) < 0f))));
    } else {
        phi_28309_ = _e1019;
        if _e1023 {
            let _e1262 = global_16;
            let _e1263 = _e1262.xyz;
            let _e1266 = (_e1263 - (_e1019 * dot(_e1019, _e1263)));
            phi_28310_ = _e1019;
            if (dot(_e1266, _e1266) > 0.000000000001f) {
                let _e1269 = normalize(_e1266);
                let _e1272 = global_16[3u];
                let _e1276 = textureSample(global_21, global_12, _e366);
                let _e1279 = global_15.member_6[2u];
                if (_e1279 > 0.5f) {
                    if (_e1279 > 1.5f) {
                        phi_28127_ = _e1276.xw;
                    } else {
                        phi_28127_ = _e1276.xy;
                    }
                    let _e1285 = phi_28127_;
                    let _e1287 = ((_e1285 * 2f) - vec2<f32>(1f, 1f));
                    phi_28128_ = vec3<f32>(_e1287.x, _e1287.y, sqrt(clamp((1f - dot(_e1287, _e1287)), 0f, 1f)));
                } else {
                    phi_28128_ = ((_e1276.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1299 = phi_28128_;
                let _e1302 = global_15.member_4[2u];
                let _e1304 = (_e1299.xy * _e1302);
                phi_28310_ = normalize((((_e1269 * _e1304.x) + ((cross(_e1019, _e1269) * select(1f, -1f, (_e1272 < 0f))) * _e1304.y)) + (_e1019 * _e1299.z)));
            }
            let _e1315 = phi_28310_;
            phi_28309_ = _e1315;
        }
        let _e1317 = phi_28309_;
        phi_28308_ = _e1317;
    }
    let _e1319 = phi_28308_;
    switch bitcast<i32>(0u) {
        default: {
            let _e1323 = global.member_38[0u];
            let _e1326 = global.member_38[1u];
            let _e1329 = global.member_38[2u];
            if (((_e1323 + _e1326) + _e1329) <= 0f) {
                phi_29587_ = 0f;
                phi_29490_ = 0f;
                phi_29389_ = 0f;
                phi_28361_ = _e966;
                phi_28358_ = _e1319;
                break;
            }
            let _e1333 = global_9;
            let _e1335 = (_e968 * select(-1f, 1f, _e1333));
            let _e1336 = global_10;
            switch bitcast<i32>(0u) {
                default: {
                    let _e1340 = global.member_39[0u];
                    if (_e1340 < 0.5f) {
                        phi_28330_ = 1f;
                        break;
                    }
                    let _e1343 = global.member_37;
                    let _e1345 = (_e1336 + (_e1335 * 0.04f));
                    let _e1350 = (_e1343 * vec4<f32>(_e1345.x, _e1345.y, _e1345.z, 1f));
                    let _e1352 = (_e1350.x <= 0f);
                    phi_8952_ = _e1352;
                    if !(_e1352) {
                        phi_8952_ = (_e1350.y <= 0f);
                    }
                    let _e1357 = phi_8952_;
                    phi_8959_ = _e1357;
                    if !(_e1357) {
                        phi_8959_ = (_e1350.x >= 1f);
                    }
                    let _e1361 = phi_8959_;
                    phi_8966_ = _e1361;
                    if !(_e1361) {
                        phi_8966_ = (_e1350.y >= 1f);
                    }
                    let _e1366 = phi_8966_;
                    if _e1366 {
                        phi_28330_ = 1f;
                        break;
                    }
                    let _e1369 = ((_e1350.xy * _e1340) - vec2<f32>(0.5f, 0.5f));
                    let _e1370 = floor(_e1369);
                    let _e1371 = (_e1369 - _e1370);
                    let _e1372 = i32(_e1340);
                    phi_28329_ = 0i;
                    loop {
                        let _e1374 = phi_28329_;
                        if (_e1374 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1384 = clamp((vec2<i32>(_e1370) + vec2<i32>((_e1374 & 1i), (_e1374 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1372 - 1i)));
                            let _e1391 = global_7.member[((_e1384.y * _e1372) + _e1384.x)];
                            let _e1395 = global.member_39[3u];
                            local_27[_e1374] = select(0f, 1f, (_e1350.z <= (_e1391 + _e1395)));
                            phi_28329_ = (_e1374 + 1i);
                        }
                    }
                    let _e1402 = local_27[0i];
                    let _e1404 = local_27[1i];
                    let _e1408 = local_27[2i];
                    let _e1410 = local_27[3i];
                    phi_28330_ = mix(mix(_e1402, _e1404, _e1371.x), mix(_e1408, _e1410, _e1371.x), _e1371.y);
                    break;
                }
            }
            let _e1415 = phi_28330_;
            if (_e1415 <= 0f) {
                phi_29587_ = 0f;
                phi_29490_ = 0f;
                phi_29389_ = 0f;
                phi_28361_ = _e966;
                phi_28358_ = _e1319;
                break;
            }
            let _e1418 = _e1336.xz;
            let _e1419 = (_e1418 * 1.3f);
            let _e1420 = floor(_e1419);
            let _e1421 = (_e1419 - _e1420);
            let _e1425 = ((_e1421 * _e1421) * (vec2<f32>(3f, 3f) - (_e1421 * 2f)));
            let _e1429 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1420)) + vec2<i32>(32768i, 32768i)));
            let _e1435 = (((_e1429.x * 1597334677u) ^ (_e1429.y * 3812015801u)) * 1597334677u);
            let _e1446 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1420 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1452 = (((_e1446.x * 1597334677u) ^ (_e1446.y * 3812015801u)) * 1597334677u);
            let _e1465 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1420 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1471 = (((_e1465.x * 1597334677u) ^ (_e1465.y * 3812015801u)) * 1597334677u);
            let _e1482 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1420 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1488 = (((_e1482.x * 1597334677u) ^ (_e1482.y * 3812015801u)) * 1597334677u);
            let _e1499 = (_e1418 * 6.1f);
            let _e1500 = floor(_e1499);
            let _e1501 = (_e1499 - _e1500);
            let _e1505 = ((_e1501 * _e1501) * (vec2<f32>(3f, 3f) - (_e1501 * 2f)));
            let _e1509 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1500)) + vec2<i32>(32768i, 32768i)));
            let _e1515 = (((_e1509.x * 1597334677u) ^ (_e1509.y * 3812015801u)) * 1597334677u);
            let _e1526 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1500 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1532 = (((_e1526.x * 1597334677u) ^ (_e1526.y * 3812015801u)) * 1597334677u);
            let _e1545 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1500 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1551 = (((_e1545.x * 1597334677u) ^ (_e1545.y * 3812015801u)) * 1597334677u);
            let _e1562 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1500 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1568 = (((_e1562.x * 1597334677u) ^ (_e1562.y * 3812015801u)) * 1597334677u);
            let _e1582 = (((mix(mix((f32(((_e1435 ^ (_e1435 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1452 ^ (_e1452 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1425.x), mix((f32(((_e1471 ^ (_e1471 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1488 ^ (_e1488 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1425.x), _e1425.y) * 0.65f) + (mix(mix((f32(((_e1515 ^ (_e1515 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1532 ^ (_e1532 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1505.x), mix((f32(((_e1551 ^ (_e1551 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1568 ^ (_e1568 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1505.x), _e1505.y) * 0.35f)) - 0.5f);
            let _e1589 = ((_e1329 * _e1415) * smoothstep(0f, 0.18f, ((mix(_e1335.y, _e1319.y, 0.35f) + (_e1582 * 0.4f)) - mix(1.05f, 0.05f, _e1329))));
            let _e1594 = (1f - _e1589);
            let _e1596 = (_e1418 * 0.35f);
            let _e1597 = floor(_e1596);
            let _e1598 = (_e1596 - _e1597);
            let _e1602 = ((_e1598 * _e1598) * (vec2<f32>(3f, 3f) - (_e1598 * 2f)));
            let _e1606 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1597)) + vec2<i32>(32768i, 32768i)));
            let _e1612 = (((_e1606.x * 1597334677u) ^ (_e1606.y * 3812015801u)) * 1597334677u);
            let _e1623 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1597 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1629 = (((_e1623.x * 1597334677u) ^ (_e1623.y * 3812015801u)) * 1597334677u);
            let _e1642 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1597 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1648 = (((_e1642.x * 1597334677u) ^ (_e1642.y * 3812015801u)) * 1597334677u);
            let _e1659 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1597 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1665 = (((_e1659.x * 1597334677u) ^ (_e1659.y * 3812015801u)) * 1597334677u);
            let _e1676 = (_e1418 * 1.4f);
            let _e1677 = floor(_e1676);
            let _e1678 = (_e1676 - _e1677);
            let _e1682 = ((_e1678 * _e1678) * (vec2<f32>(3f, 3f) - (_e1678 * 2f)));
            let _e1686 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1677)) + vec2<i32>(32768i, 32768i)));
            let _e1692 = (((_e1686.x * 1597334677u) ^ (_e1686.y * 3812015801u)) * 1597334677u);
            let _e1703 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1677 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1709 = (((_e1703.x * 1597334677u) ^ (_e1703.y * 3812015801u)) * 1597334677u);
            let _e1722 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1677 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1728 = (((_e1722.x * 1597334677u) ^ (_e1722.y * 3812015801u)) * 1597334677u);
            let _e1739 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1677 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1745 = (((_e1739.x * 1597334677u) ^ (_e1739.y * 3812015801u)) * 1597334677u);
            let _e1764 = (((clamp((((_e1326 * 0.85f) - ((mix(mix((f32(((_e1612 ^ (_e1612 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1629 ^ (_e1629 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1602.x), mix((f32(((_e1648 ^ (_e1648 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1665 ^ (_e1665 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1602.x), _e1602.y) * 0.7f) + (mix(mix((f32(((_e1692 ^ (_e1692 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1709 ^ (_e1709 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1682.x), mix((f32(((_e1728 ^ (_e1728 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1745 ^ (_e1745 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1682.x), _e1682.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e1335.y)) * _e1415) * _e1594);
            phi_28346_ = _e1319;
            if (_e1764 > 0f) {
                let _e1769 = global.member_39[1u];
                if (_e1769 > 0f) {
                    let _e1773 = global.member_38[3u];
                    phi_28337_ = vec2<f32>(0f, 0f);
                    phi_28336_ = 0i;
                    loop {
                        let _e1775 = phi_28337_;
                        let _e1777 = phi_28336_;
                        local_29 = _e1775;
                        if (_e1777 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1779 = f32(_e1777);
                            let _e1782 = ((_e1418 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e1779));
                            let _e1783 = floor(_e1782);
                            let _e1791 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1783 + vec2<f32>(3.1f, 3.1f)) + vec2((_e1779 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1797 = (((_e1791.x * 1597334677u) ^ (_e1791.y * 3812015801u)) * 1597334677u);
                            let _e1811 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1783 + vec2<f32>(5.7f, 5.7f)) + vec2((_e1779 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1817 = (((_e1811.x * 1597334677u) ^ (_e1811.y * 3812015801u)) * 1597334677u);
                            let _e1828 = (fract(_e1782) - ((vec2<f32>((f32(((_e1797 ^ (_e1797 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1817 ^ (_e1817 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e1829 = length(_e1828);
                            let _e1832 = clamp((1f - (_e1829 * 2.6f)), 0f, 1f);
                            let _e1839 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1783 + vec2((_e1779 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1845 = (((_e1839.x * 1597334677u) ^ (_e1839.y * 3812015801u)) * 1597334677u);
                            let _e1856 = fract(((f32(((_e1845 ^ (_e1845 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e1773 * (1f + (0.13f * _e1779)))));
                            phi_28337_ = (_e1775 + (((_e1828 / vec2(max(_e1829, 0.0001f))) * ((clamp(((0.2f + (_e1769 * 0.8f)) - _e1856), 0f, 1f) * _e1832) * sin((clamp((((_e1856 - 1f) + _e1832) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_28336_ = (_e1777 + 1i);
                        }
                    }
                    let _e1877 = local_29;
                    phi_28338_ = (_e1877 * _e1769);
                } else {
                    phi_28338_ = vec2<f32>(0f, 0f);
                }
                let _e1880 = phi_28338_;
                phi_28346_ = normalize(mix(_e1319, normalize((_e1335 + vec3<f32>(_e1880.x, 0f, _e1880.y))), vec3(_e1764)));
            }
            let _e1890 = phi_28346_;
            phi_28362_ = _e966;
            phi_28359_ = _e1890;
            if (_e1589 > 0f) {
                let _e1892 = (_e1499 + vec2<f32>(7f, 7f));
                let _e1893 = floor(_e1892);
                let _e1894 = (_e1892 - _e1893);
                let _e1898 = ((_e1894 * _e1894) * (vec2<f32>(3f, 3f) - (_e1894 * 2f)));
                let _e1902 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1893)) + vec2<i32>(32768i, 32768i)));
                let _e1908 = (((_e1902.x * 1597334677u) ^ (_e1902.y * 3812015801u)) * 1597334677u);
                let _e1919 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1893 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1925 = (((_e1919.x * 1597334677u) ^ (_e1919.y * 3812015801u)) * 1597334677u);
                let _e1938 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1893 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1944 = (((_e1938.x * 1597334677u) ^ (_e1938.y * 3812015801u)) * 1597334677u);
                let _e1955 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1893 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1961 = (((_e1955.x * 1597334677u) ^ (_e1955.y * 3812015801u)) * 1597334677u);
                let _e1982 = global.member_39[2u];
                if (_e1982 > 0f) {
                    phi_28347_ = (vec3(_e1982) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_28347_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e1987 = phi_28347_;
                phi_28362_ = mix(_e966, _e1987, vec3(_e1589));
                phi_28359_ = normalize(mix(_e1890, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e1582, 0f, (mix(mix((f32(((_e1908 ^ (_e1908 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1925 ^ (_e1925 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1898.x), mix((f32(((_e1944 ^ (_e1944 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1961 ^ (_e1961 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1898.x), _e1898.y) - 0.5f)) * 0.25f))), vec3((_e1589 * 0.85f))));
            }
            let _e1991 = phi_28362_;
            let _e1993 = phi_28359_;
            phi_29587_ = _e1764;
            phi_29490_ = _e1589;
            phi_29389_ = max((((_e1323 * _e1415) * mix(0.55f, 1f, clamp(_e1335.y, 0f, 1f))) * _e1594), _e1764);
            phi_28361_ = _e1991;
            phi_28358_ = _e1993;
            break;
        }
    }
    let _e1995 = phi_29587_;
    let _e1997 = phi_29490_;
    let _e1999 = phi_29389_;
    let _e2001 = phi_28361_;
    let _e2003 = phi_28358_;
    let _e2006 = global_15.member_5[3u];
    let _e2007 = (_e2006 > 0.5f);
    if _e2007 {
        let _e2010 = global_15.member_1[2u];
        phi_28363_ = clamp(_e2010, 0f, 1f);
    } else {
        phi_28363_ = 0f;
    }
    let _e2013 = phi_28363_;
    phi_5994_ = _e2007;
    if _e2007 {
        let _e2014 = global_9;
        phi_5994_ = !(_e2014);
    }
    let _e2017 = phi_5994_;
    phi_28475_ = _e2003;
    if (_e2017 && (_e2013 <= 0f)) {
        phi_28475_ = -(_e2003);
    }
    let _e2022 = phi_28475_;
    let _e2024 = global.member_4;
    let _e2026 = normalize(_e2024.xyz);
    let _e2028 = global.member_6;
    let _e2029 = _e2028.xyz;
    let _e2030 = global_10;
    let _e2031 = (_e2029 - _e2030);
    let _e2032 = normalize(_e2031);
    let _e2034 = normalize((_e2026 + _e2032));
    let _e2035 = global_9;
    let _e2037 = (_e968 * select(-1f, 1f, _e2035));
    let _e2039 = global_31[0u];
    let _e2040 = (_e2039 > 0.5f);
    let _e2043 = global.member_5[3u];
    phi_29721_ = 1f;
    phi_29366_ = _e2001;
    if ((_e2043 > 0.5f) && _e2040) {
        switch bitcast<i32>(0u) {
            default: {
                let _e2049 = global.member_21[0u];
                let _e2050 = i32(_e2049);
                let _e2052 = global.member_20;
                let _e2057 = global.member_20[3u];
                let _e2058 = (dot(_e2052.xyz, _e2030) + _e2057);
                phi_28366_ = 0i;
                local_49 = _e2058;
                local_50 = _e2058;
                local_51 = _e2058;
                loop {
                    let _e2060 = phi_28366_;
                    local_30 = _e2060;
                    local_31 = _e2060;
                    local_32 = _e2060;
                    local_33 = _e2060;
                    local_34 = _e2060;
                    local_35 = _e2060;
                    local_36 = _e2060;
                    local_41 = _e2060;
                    local_42 = _e2060;
                    local_43 = _e2060;
                    let _e2062 = (_e2060 < (_e2050 - 1i));
                    phi_10005_ = _e2062;
                    if _e2062 {
                        let _e2065 = global.member_16[_e2060];
                        phi_10005_ = (_e2058 > _e2065);
                    }
                    let _e2068 = phi_10005_;
                    if _e2068 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_28366_ = (_e2060 + 1i);
                    }
                }
                let _e2072 = local_30;
                let _e2074 = global.member_16[_e2072];
                if (_e2058 > _e2074) {
                    phi_28444_ = vec3<f32>(1f, 1f, 1f);
                    phi_28443_ = 1f;
                    break;
                }
                let _e2076 = dot(_e2037, _e2026);
                let _e2080 = sqrt(max((1f - (_e2076 * _e2076)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2084 = global.member_25[2u];
                        let _e2085 = (_e2084 <= 0f);
                        local_37 = _e2084;
                        local_44 = _e2085;
                        local_45 = _e2084;
                        if _e2085 {
                            let _e2088 = global.member_22[2u];
                            phi_28368_ = _e2088;
                            break;
                        }
                        let _e2091 = global.member_14[0i];
                        let _e2094 = local_31;
                        let _e2096 = global.member_14[_e2094];
                        let _e2116 = global.member_25[3u];
                        phi_28368_ = max((_e2116 * (length(vec3<f32>(_e2096[0].x, _e2096[1].x, _e2096[2].x)) / length(vec3<f32>(_e2091[0].x, _e2091[1].x, _e2091[2].x)))), min(_e2116, 1f));
                        break;
                    }
                }
                let _e2121 = phi_28368_;
                let _e2124 = local_32;
                let _e2126 = global.member_18[_e2124];
                let _e2131 = (_e2030 + (_e2037 * (_e2126 * (1f + (_e2121 * _e2080)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2135 = local_33;
                        let _e2137 = global.member_14[_e2135];
                        let _e2142 = (_e2137 * vec4<f32>(_e2131.x, _e2131.y, _e2131.z, 1f));
                        let _e2144 = (_e2142.x < 0f);
                        phi_10195_ = _e2144;
                        if !(_e2144) {
                            phi_10195_ = (_e2142.x > 1f);
                        }
                        let _e2148 = phi_10195_;
                        phi_10202_ = _e2148;
                        if !(_e2148) {
                            phi_10202_ = (_e2142.y < 0f);
                        }
                        let _e2153 = phi_10202_;
                        phi_10209_ = _e2153;
                        if !(_e2153) {
                            phi_10209_ = (_e2142.y > 1f);
                        }
                        let _e2158 = phi_10209_;
                        if _e2158 {
                            phi_28386_ = 1f;
                            break;
                        }
                        let _e2160 = local_34;
                        let _e2164 = local_35;
                        let _e2170 = global.member_23;
                        let _e2171 = _e2170.xy;
                        let _e2172 = (vec2<f32>(f32((_e2160 & 1i)), f32((_e2164 >> bitcast<u32>(1i)))) * _e2171);
                        let _e2177 = local_36;
                        let _e2179 = global.member_19[_e2177];
                        let _e2180 = (min(_e2142.z, 1f) - _e2179);
                        let _e2183 = (_e2172 + (_e2142.xy * _e2171));
                        let _e2185 = global.member_22;
                        let _e2186 = _e2185.xy;
                        let _e2187 = (_e2186 * 0.5f);
                        let _e2188 = (_e2172 + _e2187);
                        let _e2190 = ((_e2172 + _e2171) - _e2187);
                        let _e2195 = vec4<f32>(_e2188.x, _e2188.y, _e2190.x, _e2190.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2198 = local_37;
                                let _e2199 = i32(_e2198);
                                if (_e2199 > 0i) {
                                    let _e2202 = global_3;
                                    let _e2206 = global.member_10[3u];
                                    let _e2214 = (fract((52.982918f * fract(dot((_e2202.xy + vec2((5.588238f * _e2206))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_28385_ = vec2<f32>(cos(_e2214), sin(_e2214));
                                    phi_28383_ = 0f;
                                    phi_28382_ = 0f;
                                    phi_28381_ = 0i;
                                    loop {
                                        let _e2221 = phi_28385_;
                                        let _e2223 = phi_28383_;
                                        let _e2225 = phi_28382_;
                                        let _e2227 = phi_28381_;
                                        local_38 = _e2225;
                                        local_39 = _e2223;
                                        if (_e2227 < _e2199) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e2231 = ((f32(_e2227) + 0.5f) * (1f / f32(_e2199)));
                                            let _e2235 = (1f - (0.5f * _e2231));
                                            let _e2240 = clamp((_e2183 + ((_e2221 * sqrt(_e2231)) * (_e2186 * _e2121))), _e2195.xy, _e2195.zw);
                                            let _e2245 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2240.x, _e2240.y, _e2180).xy, _e2180);
                                            phi_28385_ = vec2<f32>(((_e2221.x * -0.7373688f) - (_e2221.y * 0.6754903f)), ((_e2221.x * 0.6754903f) + (_e2221.y * -0.7373688f)));
                                            phi_28383_ = (_e2223 + _e2235);
                                            phi_28382_ = (_e2225 + (_e2235 * _e2245));
                                            phi_28381_ = (_e2227 + 1i);
                                        }
                                    }
                                    let _e2260 = local_38;
                                    let _e2262 = local_39;
                                    phi_28384_ = (_e2260 / _e2262);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2267 = global.member_22[2u];
                                        let _e2268 = i32(_e2267);
                                        if (_e2268 <= 0i) {
                                            let _e2272 = clamp(_e2183, _e2195.xy, _e2195.zw);
                                            let _e2277 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2272.x, _e2272.y, _e2180).xy, _e2180);
                                            phi_28380_ = _e2277;
                                            break;
                                        }
                                        let _e2279 = ((_e2183 / _e2186) + vec2<f32>(0.5f, 0.5f));
                                        let _e2280 = floor(_e2279);
                                        let _e2281 = (_e2279 - _e2280);
                                        let _e2283 = (_e2268 == 1i);
                                        if _e2283 {
                                            let _e2284 = (_e2281 * 2f);
                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e2284);
                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e2284);
                                            let _e2290 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e2281) / _e2290) - vec2<f32>(1f, 1f));
                                            let _e2294 = local_23[1i];
                                            local_24[1i] = ((_e2281 / _e2294) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2298 = (_e2281 * 3f);
                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e2298);
                                            local_23[1i] = vec2<f32>(7f, 7f);
                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e2298);
                                            let _e2306 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e2281 * 2f)) / _e2306) - vec2<f32>(2f, 2f));
                                            let _e2311 = local_23[1i];
                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e2281) / _e2311);
                                            let _e2314 = local_23[2i];
                                            local_24[2i] = ((_e2281 / _e2314) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2319 = select(3i, 2i, _e2283);
                                        phi_28373_ = 0f;
                                        phi_28370_ = 0i;
                                        loop {
                                            let _e2321 = phi_28373_;
                                            let _e2323 = phi_28370_;
                                            local_40 = _e2321;
                                            if (_e2323 < _e2319) {
                                                phi_28379_ = _e2321;
                                                phi_28376_ = 0i;
                                                loop {
                                                    let _e2326 = phi_28379_;
                                                    let _e2328 = phi_28376_;
                                                    local_109 = _e2326;
                                                    if (_e2328 < _e2319) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2332 = local_24[_e2328][0u];
                                                        let _e2335 = local_24[_e2323][1u];
                                                        let _e2341 = clamp((_e2186 * ((_e2280 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2332, _e2335))), _e2195.xy, _e2195.zw);
                                                        let _e2344 = local_23[_e2328][0u];
                                                        let _e2347 = local_23[_e2323][1u];
                                                        let _e2353 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2341.x, _e2341.y, _e2180).xy, _e2180);
                                                        phi_28379_ = (_e2326 + ((_e2344 * _e2347) * _e2353));
                                                        phi_28376_ = (_e2328 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e10394 = local_109;
                                                phi_28373_ = _e10394;
                                                phi_28370_ = (_e2323 + 1i);
                                            }
                                        }
                                        let _e2359 = local_40;
                                        phi_28380_ = (_e2359 * select(0.0069444445f, 0.0625f, _e2283));
                                        break;
                                    }
                                }
                                let _e2362 = phi_28380_;
                                phi_28384_ = _e2362;
                                break;
                            }
                        }
                        let _e2364 = phi_28384_;
                        phi_28386_ = _e2364;
                        break;
                    }
                }
                let _e2366 = phi_28386_;
                local_25 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e2368 = local_41;
                let _e2370 = local_25[_e2368];
                let _e2373 = local_42;
                let _e2375 = global.member_17[_e2373];
                phi_28441_ = _e2366;
                phi_28438_ = _e2370;
                if (_e2058 > _e2375) {
                    let _e2379 = ((_e2058 - _e2375) / (_e2074 - _e2375));
                    let _e2381 = local_43;
                    let _e2382 = (_e2381 + 1i);
                    if (_e2382 < _e2050) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2386 = local_44;
                                if _e2386 {
                                    let _e2389 = global.member_22[2u];
                                    phi_28397_ = _e2389;
                                    break;
                                }
                                let _e2392 = global.member_14[0i];
                                let _e2395 = global.member_14[_e2382];
                                let _e2415 = global.member_25[3u];
                                phi_28397_ = max((_e2415 * (length(vec3<f32>(_e2395[0].x, _e2395[1].x, _e2395[2].x)) / length(vec3<f32>(_e2392[0].x, _e2392[1].x, _e2392[2].x)))), min(_e2415, 1f));
                                break;
                            }
                        }
                        let _e2420 = phi_28397_;
                        let _e2423 = global.member_18[_e2382];
                        let _e2428 = (_e2030 + (_e2037 * (_e2423 * (1f + (_e2420 * _e2080)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2432 = global.member_14[_e2382];
                                let _e2437 = (_e2432 * vec4<f32>(_e2428.x, _e2428.y, _e2428.z, 1f));
                                let _e2439 = (_e2437.x < 0f);
                                phi_10681_ = _e2439;
                                if !(_e2439) {
                                    phi_10681_ = (_e2437.x > 1f);
                                }
                                let _e2443 = phi_10681_;
                                phi_10688_ = _e2443;
                                if !(_e2443) {
                                    phi_10688_ = (_e2437.y < 0f);
                                }
                                let _e2448 = phi_10688_;
                                phi_10695_ = _e2448;
                                if !(_e2448) {
                                    phi_10695_ = (_e2437.y > 1f);
                                }
                                let _e2453 = phi_10695_;
                                if _e2453 {
                                    phi_28416_ = 1f;
                                    break;
                                }
                                let _e2461 = global.member_23;
                                let _e2462 = _e2461.xy;
                                let _e2463 = (vec2<f32>(f32((_e2382 & 1i)), f32((_e2382 >> bitcast<u32>(1i)))) * _e2462);
                                let _e2468 = global.member_19[_e2382];
                                let _e2469 = (min(_e2437.z, 1f) - _e2468);
                                let _e2472 = (_e2463 + (_e2437.xy * _e2462));
                                let _e2474 = global.member_22;
                                let _e2475 = _e2474.xy;
                                let _e2476 = (_e2475 * 0.5f);
                                let _e2477 = (_e2463 + _e2476);
                                let _e2479 = ((_e2463 + _e2462) - _e2476);
                                let _e2484 = vec4<f32>(_e2477.x, _e2477.y, _e2479.x, _e2479.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2487 = local_45;
                                        let _e2488 = i32(_e2487);
                                        if (_e2488 > 0i) {
                                            let _e2491 = global_3;
                                            let _e2495 = global.member_10[3u];
                                            let _e2503 = (fract((52.982918f * fract(dot((_e2491.xy + vec2((5.588238f * _e2495))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28415_ = vec2<f32>(cos(_e2503), sin(_e2503));
                                            phi_28413_ = 0f;
                                            phi_28412_ = 0f;
                                            phi_28411_ = 0i;
                                            loop {
                                                let _e2510 = phi_28415_;
                                                let _e2512 = phi_28413_;
                                                let _e2514 = phi_28412_;
                                                let _e2516 = phi_28411_;
                                                local_46 = _e2514;
                                                local_47 = _e2512;
                                                if (_e2516 < _e2488) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2520 = ((f32(_e2516) + 0.5f) * (1f / f32(_e2488)));
                                                    let _e2524 = (1f - (0.5f * _e2520));
                                                    let _e2529 = clamp((_e2472 + ((_e2510 * sqrt(_e2520)) * (_e2475 * _e2420))), _e2484.xy, _e2484.zw);
                                                    let _e2534 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2529.x, _e2529.y, _e2469).xy, _e2469);
                                                    phi_28415_ = vec2<f32>(((_e2510.x * -0.7373688f) - (_e2510.y * 0.6754903f)), ((_e2510.x * 0.6754903f) + (_e2510.y * -0.7373688f)));
                                                    phi_28413_ = (_e2512 + _e2524);
                                                    phi_28412_ = (_e2514 + (_e2524 * _e2534));
                                                    phi_28411_ = (_e2516 + 1i);
                                                }
                                            }
                                            let _e2549 = local_46;
                                            let _e2551 = local_47;
                                            phi_28414_ = (_e2549 / _e2551);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2556 = global.member_22[2u];
                                                let _e2557 = i32(_e2556);
                                                if (_e2557 <= 0i) {
                                                    let _e2561 = clamp(_e2472, _e2484.xy, _e2484.zw);
                                                    let _e2566 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2561.x, _e2561.y, _e2469).xy, _e2469);
                                                    phi_28410_ = _e2566;
                                                    break;
                                                }
                                                let _e2568 = ((_e2472 / _e2475) + vec2<f32>(0.5f, 0.5f));
                                                let _e2569 = floor(_e2568);
                                                let _e2570 = (_e2568 - _e2569);
                                                let _e2572 = (_e2557 == 1i);
                                                if _e2572 {
                                                    let _e2573 = (_e2570 * 2f);
                                                    local_21[0i] = (vec2<f32>(3f, 3f) - _e2573);
                                                    local_21[1i] = (vec2<f32>(1f, 1f) + _e2573);
                                                    let _e2579 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(2f, 2f) - _e2570) / _e2579) - vec2<f32>(1f, 1f));
                                                    let _e2583 = local_21[1i];
                                                    local_22[1i] = ((_e2570 / _e2583) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2587 = (_e2570 * 3f);
                                                    local_21[0i] = (vec2<f32>(4f, 4f) - _e2587);
                                                    local_21[1i] = vec2<f32>(7f, 7f);
                                                    local_21[2i] = (vec2<f32>(1f, 1f) + _e2587);
                                                    let _e2595 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(3f, 3f) - (_e2570 * 2f)) / _e2595) - vec2<f32>(2f, 2f));
                                                    let _e2600 = local_21[1i];
                                                    local_22[1i] = ((vec2<f32>(3f, 3f) + _e2570) / _e2600);
                                                    let _e2603 = local_21[2i];
                                                    local_22[2i] = ((_e2570 / _e2603) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2608 = select(3i, 2i, _e2572);
                                                phi_28403_ = 0f;
                                                phi_28400_ = 0i;
                                                loop {
                                                    let _e2610 = phi_28403_;
                                                    let _e2612 = phi_28400_;
                                                    local_48 = _e2610;
                                                    if (_e2612 < _e2608) {
                                                        phi_28409_ = _e2610;
                                                        phi_28406_ = 0i;
                                                        loop {
                                                            let _e2615 = phi_28409_;
                                                            let _e2617 = phi_28406_;
                                                            local_110 = _e2615;
                                                            if (_e2617 < _e2608) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2621 = local_22[_e2617][0u];
                                                                let _e2624 = local_22[_e2612][1u];
                                                                let _e2630 = clamp((_e2475 * ((_e2569 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2621, _e2624))), _e2484.xy, _e2484.zw);
                                                                let _e2633 = local_21[_e2617][0u];
                                                                let _e2636 = local_21[_e2612][1u];
                                                                let _e2642 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2630.x, _e2630.y, _e2469).xy, _e2469);
                                                                phi_28409_ = (_e2615 + ((_e2633 * _e2636) * _e2642));
                                                                phi_28406_ = (_e2617 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10419 = local_110;
                                                        phi_28403_ = _e10419;
                                                        phi_28400_ = (_e2612 + 1i);
                                                    }
                                                }
                                                let _e2648 = local_48;
                                                phi_28410_ = (_e2648 * select(0.0069444445f, 0.0625f, _e2572));
                                                break;
                                            }
                                        }
                                        let _e2651 = phi_28410_;
                                        phi_28414_ = _e2651;
                                        break;
                                    }
                                }
                                let _e2653 = phi_28414_;
                                phi_28416_ = _e2653;
                                break;
                            }
                        }
                        let _e2655 = phi_28416_;
                        local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2658 = local_26[_e2382];
                        phi_28442_ = mix(_e2366, _e2655, _e2379);
                        phi_28439_ = mix(_e2370, _e2658, vec3(_e2379));
                    } else {
                        phi_28442_ = mix(_e2366, 1f, _e2379);
                        phi_28439_ = _e2370;
                    }
                    let _e2663 = phi_28442_;
                    let _e2665 = phi_28439_;
                    phi_28441_ = _e2663;
                    phi_28438_ = _e2665;
                }
                let _e2667 = phi_28441_;
                let _e2669 = phi_28438_;
                let _e2672 = global.member_22[3u];
                phi_28444_ = select(vec3<f32>(1f, 1f, 1f), _e2669, vec3((_e2672 > 0.5f)));
                phi_28443_ = _e2667;
                break;
            }
        }
        let _e2677 = phi_28444_;
        let _e2679 = phi_28443_;
        phi_29722_ = _e2679;
        if (_e2679 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2683 = smoothstep(0f, 0.05f, dot(_e2022, _e2026));
                    let _e2686 = global.member_21[1u];
                    if ((_e2686 < 0.5f) || (_e2683 <= 0f)) {
                        phi_28524_ = 1f;
                        break;
                    }
                    let _e2692 = global.member_24[3u];
                    let _e2693 = i32(_e2692);
                    let _e2694 = global_3;
                    let _e2696 = vec2<i32>(_e2694.xy);
                    let _e2706 = i32(_e2686);
                    let _e2708 = local_49;
                    let _e2712 = local_50;
                    phi_28504_ = 0f;
                    phi_28503_ = 255f;
                    phi_28502_ = 0f;
                    phi_28501_ = -1i;
                    phi_28511_ = (0.1f * _e2712);
                    loop {
                        let _e2715 = phi_28504_;
                        let _e2717 = phi_28503_;
                        let _e2719 = phi_28502_;
                        let _e2721 = phi_28501_;
                        let _e2723 = phi_28511_;
                        local_52 = _e2719;
                        local_53 = _e2719;
                        local_54 = _e2715;
                        local_55 = _e2717;
                        if (_e2721 <= 1i) {
                            phi_28519_ = _e2719;
                            phi_28515_ = _e2715;
                            phi_28510_ = _e2723;
                            phi_28506_ = -1i;
                            phi_31341_ = _e2717;
                            loop {
                                let _e2726 = phi_28519_;
                                let _e2728 = phi_28515_;
                                let _e2730 = phi_28510_;
                                let _e2732 = phi_28506_;
                                let _e2734 = phi_31341_;
                                local_111 = _e2728;
                                local_112 = _e2734;
                                local_113 = _e2726;
                                local_114 = _e2730;
                                if (_e2732 <= 1i) {
                                    let _e2737 = ((_e2696 >> bitcast<vec2<u32>>(vec2(_e2693))) + vec2<i32>(_e2732, _e2721));
                                    let _e2739 = (_e2737.x < 0i);
                                    phi_11184_ = _e2739;
                                    if !(_e2739) {
                                        phi_11184_ = (_e2737.y < 0i);
                                    }
                                    let _e2744 = phi_11184_;
                                    phi_11192_ = _e2744;
                                    if !(_e2744) {
                                        phi_11192_ = (_e2737.x >= _e2706);
                                    }
                                    let _e2748 = phi_11192_;
                                    if _e2748 {
                                        phi_31353_ = _e2726;
                                        phi_31352_ = _e2728;
                                        phi_31350_ = _e2730;
                                        phi_31342_ = _e2734;
                                        continue;
                                    }
                                    let _e2753 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2696) / vec2(f32((1i << bitcast<u32>(_e2693))))) - vec2<f32>(_e2737)))), vec2<f32>(0f, 0f));
                                    let _e2756 = (_e2753.x * _e2753.y);
                                    let _e2762 = global_4.member[((_e2737.y * _e2706) + _e2737.x)];
                                    let _e2766 = local_51;
                                    let _e2768 = abs((bitcast<f32>((_e2762 & 4294967040u)) - _e2766));
                                    let _e2769 = (_e2768 < _e2730);
                                    phi_31345_ = _e2734;
                                    if _e2769 {
                                        phi_31345_ = f32((_e2762 & 255u));
                                    }
                                    let _e2773 = phi_31345_;
                                    let _e2774 = select(_e2730, _e2768, _e2769);
                                    if ((_e2756 <= 0f) || (_e2768 > ((0.005f * _e2708) + 0.001f))) {
                                        phi_31353_ = _e2726;
                                        phi_31352_ = _e2728;
                                        phi_31350_ = _e2774;
                                        phi_31342_ = _e2773;
                                        continue;
                                    }
                                    phi_31353_ = (_e2726 + _e2756);
                                    phi_31352_ = (_e2728 + (_e2756 * f32((_e2762 & 255u))));
                                    phi_31350_ = _e2774;
                                    phi_31342_ = _e2773;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2784 = phi_31353_;
                                    let _e2786 = phi_31352_;
                                    let _e2788 = phi_31350_;
                                    let _e2790 = phi_31342_;
                                    phi_28519_ = _e2784;
                                    phi_28515_ = _e2786;
                                    phi_28510_ = _e2788;
                                    phi_28506_ = (_e2732 + 1i);
                                    phi_31341_ = _e2790;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e10437 = local_111;
                            phi_28504_ = _e10437;
                            let _e10440 = local_112;
                            phi_28503_ = _e10440;
                            let _e10443 = local_113;
                            phi_28502_ = _e10443;
                            phi_28501_ = (_e2721 + 1i);
                            let _e10447 = local_114;
                            phi_28511_ = _e10447;
                        }
                    }
                    let _e2794 = local_52;
                    if (_e2794 > 0f) {
                        let _e2797 = local_53;
                        let _e2800 = local_54;
                        phi_28505_ = (_e2800 / (255f * _e2797));
                    } else {
                        let _e2803 = local_55;
                        phi_28505_ = (_e2803 * 0.003921569f);
                    }
                    let _e2806 = phi_28505_;
                    phi_28524_ = mix(1f, _e2806, _e2683);
                    break;
                }
            }
            let _e2809 = phi_28524_;
            phi_29722_ = (_e2679 * _e2809);
        }
        let _e2812 = phi_29722_;
        phi_29721_ = _e2812;
        phi_29366_ = (_e2001 * _e2677);
    }
    let _e2815 = phi_29721_;
    let _e2817 = phi_29366_;
    let _e2819 = global.member_5;
    let _e2823 = global.member_4[3u];
    let _e2824 = (_e2819.xyz * _e2823);
    let _e2825 = (_e971 > 0.5f);
    if _e2825 {
        phi_29023_ = 1f;
    } else {
        let _e2828 = global_15.member_4[3u];
        if _e370 {
            phi_28894_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e520.x > 0f) {
                let _e2833 = textureSampleGrad(global_27, global_12, _e518, _e516.xy, _e516.zw);
                phi_28894_ = (_e2833 * _e520.x);
            }
            let _e2836 = phi_28894_;
            phi_29020_ = _e2836;
            if (_e520.y > 0f) {
                let _e2841 = textureSampleGrad(global_27, global_12, _e514, _e512.xy, _e512.zw);
                phi_29020_ = (_e2836 + (_e2841 * _e520.y));
            }
            let _e2845 = phi_29020_;
            phi_29021_ = _e2845;
            if (_e520.z > 0f) {
                let _e2850 = textureSampleGrad(global_27, global_12, _e510, _e508.xy, _e508.zw);
                phi_29021_ = (_e2845 + (_e2850 * _e520.z));
            }
            let _e2854 = phi_29021_;
            phi_29022_ = _e2854;
        } else {
            let _e2855 = textureSample(global_27, global_12, _e366);
            phi_29022_ = _e2855;
        }
        let _e2857 = phi_29022_;
        phi_29023_ = (1f + (_e2828 * (_e2857.x - 1f)));
    }
    let _e2863 = phi_29023_;
    phi_29141_ = _e2863;
    if _e972 {
        let _e2866 = global_15.member_4[3u];
        if _e370 {
            phi_29048_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e520.x > 0f) {
                let _e2871 = textureSampleGrad(global_32, global_12, _e518, _e516.xy, _e516.zw);
                phi_29048_ = (_e2871 * _e520.x);
            }
            let _e2874 = phi_29048_;
            phi_29060_ = _e2874;
            if (_e520.y > 0f) {
                let _e2879 = textureSampleGrad(global_32, global_12, _e514, _e512.xy, _e512.zw);
                phi_29060_ = (_e2874 + (_e2879 * _e520.y));
            }
            let _e2883 = phi_29060_;
            phi_29061_ = _e2883;
            if (_e520.z > 0f) {
                let _e2888 = textureSampleGrad(global_32, global_12, _e510, _e508.xy, _e508.zw);
                phi_29061_ = (_e2883 + (_e2888 * _e520.z));
            }
            let _e2892 = phi_29061_;
            phi_29062_ = _e2892;
        } else {
            let _e2893 = textureSample(global_32, global_12, _e366);
            phi_29062_ = _e2893;
        }
        let _e2895 = phi_29062_;
        phi_29141_ = ((1f + (_e2866 * (_e2895.x - 1f))) * _e1015.w);
    }
    let _e2903 = phi_29141_;
    let _e2905 = global_16[3u];
    let _e2906 = abs(_e2905);
    phi_29825_ = _e2903;
    if (_e2906 > 0f) {
        phi_29825_ = (_e2903 * min(_e2906, 1f));
    }
    let _e2911 = phi_29825_;
    if !(_e2007) {
        let _e2914 = (_e2817 * mix(1f, 0.55f, _e1999));
        let _e2915 = dot(_e2022, _e2026);
        let _e2922 = global_15.member_1[3u];
        let _e2926 = global_15.member_1[2u];
        let _e2933 = global.member_29[0u];
        if (_e2933 > 0.5f) {
            let _e2936 = global.member_29;
            let _e2943 = ((_e2936.z * _e2022.x) - (_e2936.w * _e2022.z));
            let _e2947 = ((_e2936.w * _e2022.x) + (_e2936.z * _e2022.z));
            let _e2951 = (1.092548f * _e2943);
            local_20 = array<f32, 9>(0.282095f, (0.488603f * _e2022.y), (0.488603f * _e2947), (0.488603f * _e2943), (_e2951 * _e2022.y), ((1.092548f * _e2022.y) * _e2947), (0.315392f * (((3f * _e2947) * _e2947) - 1f)), (_e2951 * _e2947), (0.546274f * ((_e2943 * _e2943) - (_e2022.y * _e2022.y))));
            phi_30634_ = vec3<f32>(0f, 0f, 0f);
            phi_30633_ = 0i;
            loop {
                let _e2966 = phi_30634_;
                let _e2968 = phi_30633_;
                local_56 = _e2966;
                if (_e2968 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2972 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e2968, 0i)), 0i);
                    let _e2975 = local_20[_e2968];
                    phi_30634_ = (_e2966 + (_e2972.xyz * _e2975));
                    phi_30633_ = (_e2968 + 1i);
                }
            }
            let _e2980 = local_56;
            let _e2984 = global.member_29[1u];
            phi_30635_ = (max(_e2980, vec3<f32>(0f, 0f, 0f)) * _e2984);
        } else {
            let _e2987 = global.member_9;
            let _e2990 = global.member_8;
            let _e2999 = global.member_8[3u];
            phi_30635_ = (mix(_e2987.xyz, _e2990.xyz, vec3(((_e2022.y * 0.5f) + 0.5f))) * _e2999);
        }
        let _e3002 = phi_30635_;
        let _e3008 = ((_e2914 * ((_e3002 * _e2911) + ((_e2824 * max(_e2915, 0f)) * _e2815))) + ((_e2824 * ((pow(max(dot(_e2022, _e2034), 0f), _e2922) * _e2926) * step(0f, _e2915))) * _e2815));
        let _e3011 = global.member_34[1u];
        phi_30794_ = _e3008;
        phi_30764_ = _e3002;
        if (_e3011 > 0.5f) {
            let _e3016 = global.member_34[0u];
            phi_30645_ = _e3002;
            phi_30644_ = 0i;
            loop {
                let _e3019 = phi_30645_;
                let _e3021 = phi_30644_;
                local_57 = _e3019;
                local_115 = _e3019;
                if (_e3021 < i32(_e3011)) {
                    let _e3024 = (8i * (i32(_e3016) + _e3021));
                    let _e3028 = global_6.member[(_e3024 + 3i)];
                    let _e3029 = bitcast<vec4<f32>>(_e3028);
                    let _e3032 = global_6.member[_e3024];
                    let _e3033 = bitcast<vec4<f32>>(_e3032);
                    let _e3037 = global_6.member[(_e3024 + 1i)];
                    let _e3038 = bitcast<vec4<f32>>(_e3037);
                    let _e3042 = global_6.member[(_e3024 + 2i)];
                    let _e3043 = bitcast<vec4<f32>>(_e3042);
                    let _e3044 = _e3033.xyz;
                    let _e3048 = _e3038.xyz;
                    let _e3052 = _e3043.xyz;
                    let _e3056 = vec3<f32>((dot(_e3044, _e2030) + _e3033.w), (dot(_e3048, _e2030) + _e3038.w), (dot(_e3052, _e2030) + _e3043.w));
                    let _e3057 = _e3029.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e3061 = (_e3057 - abs(_e3056));
                            let _e3066 = min(_e3061.x, min(_e3061.y, _e3061.z));
                            if (_e3066 <= 0f) {
                                phi_31334_ = 0f;
                                break;
                            }
                            if (_e3029.w <= 0f) {
                                phi_31334_ = 1f;
                                break;
                            }
                            let _e3070 = min((_e3066 / _e3029.w), 1f);
                            phi_31334_ = ((_e3070 * _e3070) * (3f - (2f * _e3070)));
                            break;
                        }
                    }
                    let _e3076 = phi_31334_;
                    if (_e3076 <= 0f) {
                        phi_31410_ = _e3019;
                        continue;
                    }
                    let _e3081 = global_6.member[(_e3024 + 4i)];
                    let _e3083 = bitcast<vec4<f32>>(_e3081).xyz;
                    let _e3087 = global_6.member[(_e3024 + 5i)];
                    let _e3088 = bitcast<vec4<f32>>(_e3087);
                    let _e3093 = global_6.member[(_e3024 + 6i)][0u];
                    let _e3094 = bitcast<i32>(_e3093);
                    let _e3095 = dot(_e3044, _e2022);
                    let _e3096 = dot(_e3048, _e2022);
                    let _e3097 = dot(_e3052, _e2022);
                    let _e3098 = vec3<f32>(_e3095, _e3096, _e3097);
                    let _e3104 = ((_e2030 + (_e2022 * _e3088.x)) + (_e2032 * _e3088.y));
                    let _e3119 = clamp(((((vec3<f32>((dot(_e3044, _e3104) + _e3033.w), (dot(_e3048, _e3104) + _e3038.w), (dot(_e3052, _e3104) + _e3043.w)) + _e3057) / max((_e3057 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e3083) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e3083 - vec3<f32>(1f, 1f, 1f)));
                    let _e3120 = vec3<i32>(_e3083);
                    let _e3124 = min(vec3<i32>(_e3119), max((_e3120 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e3126 = (_e3119 - vec3<f32>(_e3124));
                    let _e3127 = (0.488603f * _e3096);
                    let _e3128 = (0.488603f * _e3097);
                    let _e3129 = (0.488603f * _e3095);
                    let _e3130 = (1.092548f * _e3095);
                    let _e3131 = (_e3130 * _e3096);
                    let _e3133 = ((1.092548f * _e3096) * _e3097);
                    let _e3137 = (0.315392f * (((3f * _e3097) * _e3097) - 1f));
                    let _e3138 = (_e3130 * _e3097);
                    let _e3142 = (0.546274f * ((_e3095 * _e3095) - (_e3096 * _e3096)));
                    let _e3143 = (_e3120 - vec3<i32>(1i, 1i, 1i));
                    let _e3144 = min(_e3124, _e3143);
                    let _e3155 = (_e3094 + ((_e3144.x + (_e3120.x * (_e3144.y + (_e3120.y * _e3144.z)))) * 4i));
                    let _e3156 = (vec3<f32>(1f, 1f, 1f) - _e3126);
                    let _e3163 = ((((((vec3<f32>(_e3144) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3083) * _e3057) * 2f) - _e3057) - _e3056);
                    let _e3169 = (dot((_e3163 * inverseSqrt(max(dot(_e3163, _e3163), 0.0000000001f))), _e3098) + 1f);
                    let _e3172 = (_e3156.x * _e3156.y);
                    let _e3179 = (_e3155 + 3i);
                    let _e3183 = global_6.member[_e3179][1u];
                    let _e3188 = (((_e3172 * _e3156.z) * ((0.25f * (_e3169 * _e3169)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3183).y > 0.5f)));
                    let _e3191 = global_6.member[_e3155];
                    let _e3195 = global_6.member[(_e3155 + 1i)];
                    let _e3199 = global_6.member[(_e3155 + 2i)];
                    let _e3202 = global_6.member[_e3179];
                    let _e3204 = unpack2x16float(_e3191.x);
                    let _e3206 = unpack2x16float(_e3191.y);
                    let _e3208 = unpack2x16float(_e3191.z);
                    let _e3210 = unpack2x16float(_e3191.w);
                    let _e3212 = unpack2x16float(_e3195.x);
                    let _e3214 = unpack2x16float(_e3195.y);
                    let _e3216 = unpack2x16float(_e3195.z);
                    let _e3218 = unpack2x16float(_e3195.w);
                    let _e3220 = unpack2x16float(_e3199.x);
                    let _e3222 = unpack2x16float(_e3199.y);
                    let _e3224 = unpack2x16float(_e3199.z);
                    let _e3226 = unpack2x16float(_e3199.w);
                    let _e3228 = unpack2x16float(_e3202.x);
                    let _e3284 = ((((((((((vec3<f32>(_e3204.x, _e3204.y, _e3206.x) * 0.282095f) + (vec3<f32>(_e3206.y, _e3208.x, _e3208.y) * _e3127)) + (vec3<f32>(_e3210.x, _e3210.y, _e3212.x) * _e3128)) + (vec3<f32>(_e3212.y, _e3214.x, _e3214.y) * _e3129)) + (vec3<f32>(_e3216.x, _e3216.y, _e3218.x) * _e3131)) + (vec3<f32>(_e3218.y, _e3220.x, _e3220.y) * _e3133)) + (vec3<f32>(_e3222.x, _e3222.y, _e3224.x) * _e3137)) + (vec3<f32>(_e3224.y, _e3226.x, _e3226.y) * _e3138)) + (vec3<f32>(_e3228.x, _e3228.y, unpack2x16float(_e3202.y).x) * _e3142)) * _e3188);
                    let _e3290 = min((_e3124 + vec3<i32>(1i, 0i, 0i)), _e3143);
                    let _e3299 = (_e3094 + ((_e3290.x + (_e3120.x * (_e3290.y + (_e3120.y * _e3290.z)))) * 4i));
                    let _e3306 = ((((((vec3<f32>(_e3290) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3083) * _e3057) * 2f) - _e3057) - _e3056);
                    let _e3312 = (dot((_e3306 * inverseSqrt(max(dot(_e3306, _e3306), 0.0000000001f))), _e3098) + 1f);
                    let _e3314 = (_e3126.x * _e3156.y);
                    let _e3320 = (_e3299 + 3i);
                    let _e3324 = global_6.member[_e3320][1u];
                    let _e3329 = (((_e3314 * _e3156.z) * ((0.25f * (_e3312 * _e3312)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3324).y > 0.5f)));
                    let _e3332 = global_6.member[_e3299];
                    let _e3336 = global_6.member[(_e3299 + 1i)];
                    let _e3340 = global_6.member[(_e3299 + 2i)];
                    let _e3343 = global_6.member[_e3320];
                    let _e3345 = unpack2x16float(_e3332.x);
                    let _e3347 = unpack2x16float(_e3332.y);
                    let _e3349 = unpack2x16float(_e3332.z);
                    let _e3351 = unpack2x16float(_e3332.w);
                    let _e3353 = unpack2x16float(_e3336.x);
                    let _e3355 = unpack2x16float(_e3336.y);
                    let _e3357 = unpack2x16float(_e3336.z);
                    let _e3359 = unpack2x16float(_e3336.w);
                    let _e3361 = unpack2x16float(_e3340.x);
                    let _e3363 = unpack2x16float(_e3340.y);
                    let _e3365 = unpack2x16float(_e3340.z);
                    let _e3367 = unpack2x16float(_e3340.w);
                    let _e3369 = unpack2x16float(_e3343.x);
                    let _e3425 = ((((((((((vec3<f32>(_e3345.x, _e3345.y, _e3347.x) * 0.282095f) + (vec3<f32>(_e3347.y, _e3349.x, _e3349.y) * _e3127)) + (vec3<f32>(_e3351.x, _e3351.y, _e3353.x) * _e3128)) + (vec3<f32>(_e3353.y, _e3355.x, _e3355.y) * _e3129)) + (vec3<f32>(_e3357.x, _e3357.y, _e3359.x) * _e3131)) + (vec3<f32>(_e3359.y, _e3361.x, _e3361.y) * _e3133)) + (vec3<f32>(_e3363.x, _e3363.y, _e3365.x) * _e3137)) + (vec3<f32>(_e3365.y, _e3367.x, _e3367.y) * _e3138)) + (vec3<f32>(_e3369.x, _e3369.y, unpack2x16float(_e3343.y).x) * _e3142)) * _e3329);
                    let _e3432 = min((_e3124 + vec3<i32>(0i, 1i, 0i)), _e3143);
                    let _e3441 = (_e3094 + ((_e3432.x + (_e3120.x * (_e3432.y + (_e3120.y * _e3432.z)))) * 4i));
                    let _e3448 = ((((((vec3<f32>(_e3432) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3083) * _e3057) * 2f) - _e3057) - _e3056);
                    let _e3454 = (dot((_e3448 * inverseSqrt(max(dot(_e3448, _e3448), 0.0000000001f))), _e3098) + 1f);
                    let _e3456 = (_e3156.x * _e3126.y);
                    let _e3462 = (_e3441 + 3i);
                    let _e3466 = global_6.member[_e3462][1u];
                    let _e3471 = (((_e3456 * _e3156.z) * ((0.25f * (_e3454 * _e3454)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3466).y > 0.5f)));
                    let _e3474 = global_6.member[_e3441];
                    let _e3478 = global_6.member[(_e3441 + 1i)];
                    let _e3482 = global_6.member[(_e3441 + 2i)];
                    let _e3485 = global_6.member[_e3462];
                    let _e3487 = unpack2x16float(_e3474.x);
                    let _e3489 = unpack2x16float(_e3474.y);
                    let _e3491 = unpack2x16float(_e3474.z);
                    let _e3493 = unpack2x16float(_e3474.w);
                    let _e3495 = unpack2x16float(_e3478.x);
                    let _e3497 = unpack2x16float(_e3478.y);
                    let _e3499 = unpack2x16float(_e3478.z);
                    let _e3501 = unpack2x16float(_e3478.w);
                    let _e3503 = unpack2x16float(_e3482.x);
                    let _e3505 = unpack2x16float(_e3482.y);
                    let _e3507 = unpack2x16float(_e3482.z);
                    let _e3509 = unpack2x16float(_e3482.w);
                    let _e3511 = unpack2x16float(_e3485.x);
                    let _e3567 = ((((((((((vec3<f32>(_e3487.x, _e3487.y, _e3489.x) * 0.282095f) + (vec3<f32>(_e3489.y, _e3491.x, _e3491.y) * _e3127)) + (vec3<f32>(_e3493.x, _e3493.y, _e3495.x) * _e3128)) + (vec3<f32>(_e3495.y, _e3497.x, _e3497.y) * _e3129)) + (vec3<f32>(_e3499.x, _e3499.y, _e3501.x) * _e3131)) + (vec3<f32>(_e3501.y, _e3503.x, _e3503.y) * _e3133)) + (vec3<f32>(_e3505.x, _e3505.y, _e3507.x) * _e3137)) + (vec3<f32>(_e3507.y, _e3509.x, _e3509.y) * _e3138)) + (vec3<f32>(_e3511.x, _e3511.y, unpack2x16float(_e3485.y).x) * _e3142)) * _e3471);
                    let _e3574 = min((_e3124 + vec3<i32>(1i, 1i, 0i)), _e3143);
                    let _e3583 = (_e3094 + ((_e3574.x + (_e3120.x * (_e3574.y + (_e3120.y * _e3574.z)))) * 4i));
                    let _e3590 = ((((((vec3<f32>(_e3574) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3083) * _e3057) * 2f) - _e3057) - _e3056);
                    let _e3596 = (dot((_e3590 * inverseSqrt(max(dot(_e3590, _e3590), 0.0000000001f))), _e3098) + 1f);
                    let _e3597 = (_e3126.x * _e3126.y);
                    let _e3603 = (_e3583 + 3i);
                    let _e3607 = global_6.member[_e3603][1u];
                    let _e3612 = (((_e3597 * _e3156.z) * ((0.25f * (_e3596 * _e3596)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3607).y > 0.5f)));
                    let _e3615 = global_6.member[_e3583];
                    let _e3619 = global_6.member[(_e3583 + 1i)];
                    let _e3623 = global_6.member[(_e3583 + 2i)];
                    let _e3626 = global_6.member[_e3603];
                    let _e3628 = unpack2x16float(_e3615.x);
                    let _e3630 = unpack2x16float(_e3615.y);
                    let _e3632 = unpack2x16float(_e3615.z);
                    let _e3634 = unpack2x16float(_e3615.w);
                    let _e3636 = unpack2x16float(_e3619.x);
                    let _e3638 = unpack2x16float(_e3619.y);
                    let _e3640 = unpack2x16float(_e3619.z);
                    let _e3642 = unpack2x16float(_e3619.w);
                    let _e3644 = unpack2x16float(_e3623.x);
                    let _e3646 = unpack2x16float(_e3623.y);
                    let _e3648 = unpack2x16float(_e3623.z);
                    let _e3650 = unpack2x16float(_e3623.w);
                    let _e3652 = unpack2x16float(_e3626.x);
                    let _e3708 = ((((((((((vec3<f32>(_e3628.x, _e3628.y, _e3630.x) * 0.282095f) + (vec3<f32>(_e3630.y, _e3632.x, _e3632.y) * _e3127)) + (vec3<f32>(_e3634.x, _e3634.y, _e3636.x) * _e3128)) + (vec3<f32>(_e3636.y, _e3638.x, _e3638.y) * _e3129)) + (vec3<f32>(_e3640.x, _e3640.y, _e3642.x) * _e3131)) + (vec3<f32>(_e3642.y, _e3644.x, _e3644.y) * _e3133)) + (vec3<f32>(_e3646.x, _e3646.y, _e3648.x) * _e3137)) + (vec3<f32>(_e3648.y, _e3650.x, _e3650.y) * _e3138)) + (vec3<f32>(_e3652.x, _e3652.y, unpack2x16float(_e3626.y).x) * _e3142)) * _e3612);
                    let _e3715 = min((_e3124 + vec3<i32>(0i, 0i, 1i)), _e3143);
                    let _e3724 = (_e3094 + ((_e3715.x + (_e3120.x * (_e3715.y + (_e3120.y * _e3715.z)))) * 4i));
                    let _e3731 = ((((((vec3<f32>(_e3715) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3083) * _e3057) * 2f) - _e3057) - _e3056);
                    let _e3737 = (dot((_e3731 * inverseSqrt(max(dot(_e3731, _e3731), 0.0000000001f))), _e3098) + 1f);
                    let _e3744 = (_e3724 + 3i);
                    let _e3748 = global_6.member[_e3744][1u];
                    let _e3753 = (((_e3172 * _e3126.z) * ((0.25f * (_e3737 * _e3737)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3748).y > 0.5f)));
                    let _e3756 = global_6.member[_e3724];
                    let _e3760 = global_6.member[(_e3724 + 1i)];
                    let _e3764 = global_6.member[(_e3724 + 2i)];
                    let _e3767 = global_6.member[_e3744];
                    let _e3769 = unpack2x16float(_e3756.x);
                    let _e3771 = unpack2x16float(_e3756.y);
                    let _e3773 = unpack2x16float(_e3756.z);
                    let _e3775 = unpack2x16float(_e3756.w);
                    let _e3777 = unpack2x16float(_e3760.x);
                    let _e3779 = unpack2x16float(_e3760.y);
                    let _e3781 = unpack2x16float(_e3760.z);
                    let _e3783 = unpack2x16float(_e3760.w);
                    let _e3785 = unpack2x16float(_e3764.x);
                    let _e3787 = unpack2x16float(_e3764.y);
                    let _e3789 = unpack2x16float(_e3764.z);
                    let _e3791 = unpack2x16float(_e3764.w);
                    let _e3793 = unpack2x16float(_e3767.x);
                    let _e3849 = ((((((((((vec3<f32>(_e3769.x, _e3769.y, _e3771.x) * 0.282095f) + (vec3<f32>(_e3771.y, _e3773.x, _e3773.y) * _e3127)) + (vec3<f32>(_e3775.x, _e3775.y, _e3777.x) * _e3128)) + (vec3<f32>(_e3777.y, _e3779.x, _e3779.y) * _e3129)) + (vec3<f32>(_e3781.x, _e3781.y, _e3783.x) * _e3131)) + (vec3<f32>(_e3783.y, _e3785.x, _e3785.y) * _e3133)) + (vec3<f32>(_e3787.x, _e3787.y, _e3789.x) * _e3137)) + (vec3<f32>(_e3789.y, _e3791.x, _e3791.y) * _e3138)) + (vec3<f32>(_e3793.x, _e3793.y, unpack2x16float(_e3767.y).x) * _e3142)) * _e3753);
                    let _e3856 = min((_e3124 + vec3<i32>(1i, 0i, 1i)), _e3143);
                    let _e3865 = (_e3094 + ((_e3856.x + (_e3120.x * (_e3856.y + (_e3120.y * _e3856.z)))) * 4i));
                    let _e3872 = ((((((vec3<f32>(_e3856) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3083) * _e3057) * 2f) - _e3057) - _e3056);
                    let _e3878 = (dot((_e3872 * inverseSqrt(max(dot(_e3872, _e3872), 0.0000000001f))), _e3098) + 1f);
                    let _e3884 = (_e3865 + 3i);
                    let _e3888 = global_6.member[_e3884][1u];
                    let _e3893 = (((_e3314 * _e3126.z) * ((0.25f * (_e3878 * _e3878)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3888).y > 0.5f)));
                    let _e3896 = global_6.member[_e3865];
                    let _e3900 = global_6.member[(_e3865 + 1i)];
                    let _e3904 = global_6.member[(_e3865 + 2i)];
                    let _e3907 = global_6.member[_e3884];
                    let _e3909 = unpack2x16float(_e3896.x);
                    let _e3911 = unpack2x16float(_e3896.y);
                    let _e3913 = unpack2x16float(_e3896.z);
                    let _e3915 = unpack2x16float(_e3896.w);
                    let _e3917 = unpack2x16float(_e3900.x);
                    let _e3919 = unpack2x16float(_e3900.y);
                    let _e3921 = unpack2x16float(_e3900.z);
                    let _e3923 = unpack2x16float(_e3900.w);
                    let _e3925 = unpack2x16float(_e3904.x);
                    let _e3927 = unpack2x16float(_e3904.y);
                    let _e3929 = unpack2x16float(_e3904.z);
                    let _e3931 = unpack2x16float(_e3904.w);
                    let _e3933 = unpack2x16float(_e3907.x);
                    let _e3989 = ((((((((((vec3<f32>(_e3909.x, _e3909.y, _e3911.x) * 0.282095f) + (vec3<f32>(_e3911.y, _e3913.x, _e3913.y) * _e3127)) + (vec3<f32>(_e3915.x, _e3915.y, _e3917.x) * _e3128)) + (vec3<f32>(_e3917.y, _e3919.x, _e3919.y) * _e3129)) + (vec3<f32>(_e3921.x, _e3921.y, _e3923.x) * _e3131)) + (vec3<f32>(_e3923.y, _e3925.x, _e3925.y) * _e3133)) + (vec3<f32>(_e3927.x, _e3927.y, _e3929.x) * _e3137)) + (vec3<f32>(_e3929.y, _e3931.x, _e3931.y) * _e3138)) + (vec3<f32>(_e3933.x, _e3933.y, unpack2x16float(_e3907.y).x) * _e3142)) * _e3893);
                    let _e3996 = min((_e3124 + vec3<i32>(0i, 1i, 1i)), _e3143);
                    let _e4005 = (_e3094 + ((_e3996.x + (_e3120.x * (_e3996.y + (_e3120.y * _e3996.z)))) * 4i));
                    let _e4012 = ((((((vec3<f32>(_e3996) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3083) * _e3057) * 2f) - _e3057) - _e3056);
                    let _e4018 = (dot((_e4012 * inverseSqrt(max(dot(_e4012, _e4012), 0.0000000001f))), _e3098) + 1f);
                    let _e4024 = (_e4005 + 3i);
                    let _e4028 = global_6.member[_e4024][1u];
                    let _e4033 = (((_e3456 * _e3126.z) * ((0.25f * (_e4018 * _e4018)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4028).y > 0.5f)));
                    let _e4036 = global_6.member[_e4005];
                    let _e4040 = global_6.member[(_e4005 + 1i)];
                    let _e4044 = global_6.member[(_e4005 + 2i)];
                    let _e4047 = global_6.member[_e4024];
                    let _e4049 = unpack2x16float(_e4036.x);
                    let _e4051 = unpack2x16float(_e4036.y);
                    let _e4053 = unpack2x16float(_e4036.z);
                    let _e4055 = unpack2x16float(_e4036.w);
                    let _e4057 = unpack2x16float(_e4040.x);
                    let _e4059 = unpack2x16float(_e4040.y);
                    let _e4061 = unpack2x16float(_e4040.z);
                    let _e4063 = unpack2x16float(_e4040.w);
                    let _e4065 = unpack2x16float(_e4044.x);
                    let _e4067 = unpack2x16float(_e4044.y);
                    let _e4069 = unpack2x16float(_e4044.z);
                    let _e4071 = unpack2x16float(_e4044.w);
                    let _e4073 = unpack2x16float(_e4047.x);
                    let _e4129 = ((((((((((vec3<f32>(_e4049.x, _e4049.y, _e4051.x) * 0.282095f) + (vec3<f32>(_e4051.y, _e4053.x, _e4053.y) * _e3127)) + (vec3<f32>(_e4055.x, _e4055.y, _e4057.x) * _e3128)) + (vec3<f32>(_e4057.y, _e4059.x, _e4059.y) * _e3129)) + (vec3<f32>(_e4061.x, _e4061.y, _e4063.x) * _e3131)) + (vec3<f32>(_e4063.y, _e4065.x, _e4065.y) * _e3133)) + (vec3<f32>(_e4067.x, _e4067.y, _e4069.x) * _e3137)) + (vec3<f32>(_e4069.y, _e4071.x, _e4071.y) * _e3138)) + (vec3<f32>(_e4073.x, _e4073.y, unpack2x16float(_e4047.y).x) * _e3142)) * _e4033);
                    let _e4136 = min((_e3124 + vec3<i32>(1i, 1i, 1i)), _e3143);
                    let _e4145 = (_e3094 + ((_e4136.x + (_e3120.x * (_e4136.y + (_e3120.y * _e4136.z)))) * 4i));
                    let _e4152 = ((((((vec3<f32>(_e4136) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3083) * _e3057) * 2f) - _e3057) - _e3056);
                    let _e4158 = (dot((_e4152 * inverseSqrt(max(dot(_e4152, _e4152), 0.0000000001f))), _e3098) + 1f);
                    let _e4164 = (_e4145 + 3i);
                    let _e4168 = global_6.member[_e4164][1u];
                    let _e4173 = (((_e3597 * _e3126.z) * ((0.25f * (_e4158 * _e4158)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4168).y > 0.5f)));
                    let _e4176 = global_6.member[_e4145];
                    let _e4180 = global_6.member[(_e4145 + 1i)];
                    let _e4184 = global_6.member[(_e4145 + 2i)];
                    let _e4187 = global_6.member[_e4164];
                    let _e4189 = unpack2x16float(_e4176.x);
                    let _e4191 = unpack2x16float(_e4176.y);
                    let _e4193 = unpack2x16float(_e4176.z);
                    let _e4195 = unpack2x16float(_e4176.w);
                    let _e4197 = unpack2x16float(_e4180.x);
                    let _e4199 = unpack2x16float(_e4180.y);
                    let _e4201 = unpack2x16float(_e4180.z);
                    let _e4203 = unpack2x16float(_e4180.w);
                    let _e4205 = unpack2x16float(_e4184.x);
                    let _e4207 = unpack2x16float(_e4184.y);
                    let _e4209 = unpack2x16float(_e4184.z);
                    let _e4211 = unpack2x16float(_e4184.w);
                    let _e4213 = unpack2x16float(_e4187.x);
                    let _e4269 = ((((((((((vec3<f32>(_e4189.x, _e4189.y, _e4191.x) * 0.282095f) + (vec3<f32>(_e4191.y, _e4193.x, _e4193.y) * _e3127)) + (vec3<f32>(_e4195.x, _e4195.y, _e4197.x) * _e3128)) + (vec3<f32>(_e4197.y, _e4199.x, _e4199.y) * _e3129)) + (vec3<f32>(_e4201.x, _e4201.y, _e4203.x) * _e3131)) + (vec3<f32>(_e4203.y, _e4205.x, _e4205.y) * _e3133)) + (vec3<f32>(_e4207.x, _e4207.y, _e4209.x) * _e3137)) + (vec3<f32>(_e4209.y, _e4211.x, _e4211.y) * _e3138)) + (vec3<f32>(_e4213.x, _e4213.y, unpack2x16float(_e4187.y).x) * _e3142)) * _e4173);
                    let _e4274 = (((((((vec4<f32>(_e3284.x, _e3284.y, _e3284.z, _e3188) + vec4<f32>(_e3425.x, _e3425.y, _e3425.z, _e3329)) + vec4<f32>(_e3567.x, _e3567.y, _e3567.z, _e3471)) + vec4<f32>(_e3708.x, _e3708.y, _e3708.z, _e3612)) + vec4<f32>(_e3849.x, _e3849.y, _e3849.z, _e3753)) + vec4<f32>(_e3989.x, _e3989.y, _e3989.z, _e3893)) + vec4<f32>(_e4129.x, _e4129.y, _e4129.z, _e4033)) + vec4<f32>(_e4269.x, _e4269.y, _e4269.z, _e4173));
                    phi_31411_ = _e3019;
                    if (_e4274.w > 0.00001f) {
                        phi_31411_ = mix(_e3019, ((max(_e4274.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e4274.w)) * _e3088.z), vec3(_e3076));
                    }
                    let _e4286 = phi_31411_;
                    phi_31410_ = _e4286;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4288 = phi_31410_;
                    phi_30645_ = _e4288;
                    phi_30644_ = (_e3021 + 1i);
                }
            }
            let _e4291 = local_57;
            phi_30794_ = (_e3008 + ((_e2914 * (_e4291 - _e3002)) * _e2911));
            let _e10494 = local_115;
            phi_30764_ = _e10494;
        }
        let _e4297 = phi_30794_;
        let _e4299 = phi_30764_;
        switch bitcast<i32>(0u) {
            default: {
                let _e4303 = global.member_35[0u];
                if (_e4303 < 0.5f) {
                    phi_30742_ = 1f;
                    phi_30723_ = vec3<f32>(0f, 0f, 0f);
                    phi_30714_ = 1f;
                    phi_30691_ = false;
                    break;
                }
                let _e4305 = i32(_e4303);
                let _e4308 = global.member_35[1u];
                let _e4309 = i32(_e4308);
                let _e4310 = (_e4305 * _e4309);
                let _e4313 = global.member_35[3u];
                let _e4316 = global_3;
                let _e4322 = global.member_35[2u];
                let _e4326 = f32((1i << bitcast<u32>(i32(_e4322))));
                let _e4328 = (vec2<f32>(vec2<i32>(_e4316.xy)) / vec2(_e4326));
                let _e4330 = vec2<i32>(floor(_e4328));
                let _e4332 = (_e4328 - vec2<f32>(_e4330));
                let _e4333 = length(_e2031);
                let _e4336 = fwidth(_e4333);
                phi_30657_ = 0f;
                phi_30654_ = vec3<f32>(0f, 0f, 0f);
                phi_30651_ = 0f;
                phi_30650_ = 0f;
                phi_30649_ = 0i;
                loop {
                    let _e4341 = phi_30657_;
                    let _e4343 = phi_30654_;
                    let _e4345 = phi_30651_;
                    let _e4347 = phi_30650_;
                    let _e4349 = phi_30649_;
                    local_58 = _e4347;
                    local_59 = _e4347;
                    local_60 = _e4345;
                    local_61 = _e4347;
                    local_62 = _e4347;
                    local_63 = _e4347;
                    local_64 = _e4343;
                    local_65 = _e4341;
                    local_66 = _e4347;
                    if (_e4349 < 4i) {
                        let _e4354 = vec2<i32>((_e4349 & 1i), (_e4349 >> bitcast<u32>(1i)));
                        let _e4359 = min((_e4330 + _e4354), vec2<i32>((_e4305 - 1i), (_e4309 - 1i)));
                        let _e4363 = ((_e4359.y * _e4305) + _e4359.x);
                        let _e4366 = global_5.member[_e4363];
                        if (abs((bitcast<f32>((_e4366 & 4294967040u)) - _e4333)) > (((0.01f * _e4333) + 0.01f) + ((1.5f * _e4336) * _e4326))) {
                            phi_31438_ = _e4341;
                            phi_31435_ = _e4343;
                            phi_31426_ = _e4345;
                            phi_31421_ = _e4347;
                            continue;
                        }
                        let _e4374 = mix((vec2<f32>(1f, 1f) - _e4332), _e4332, vec2<f32>(_e4354));
                        let _e4378 = max((_e4374.x * _e4374.y), 0.01f);
                        phi_31440_ = _e4341;
                        phi_31437_ = _e4343;
                        if ((i32((_e4313 + 0.5f)) & 2i) != 0i) {
                            let _e4390 = global_5.member[((2i * _e4310) + _e4363)];
                            let _e4415 = global_5.member[((3i * _e4310) + _e4363)];
                            phi_31440_ = (_e4341 + (_e4378 * bitcast<f32>(_e4415)));
                            phi_31437_ = (_e4343 + ((vec3<f32>(f32((_e4390 & 511u)), f32(((_e4390 >> bitcast<u32>(9i)) & 511u)), f32(((_e4390 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e4390 >> bitcast<u32>(27i))) - 24i)))) * _e4378));
                        }
                        let _e4420 = phi_31440_;
                        let _e4422 = phi_31437_;
                        phi_31438_ = _e4420;
                        phi_31435_ = _e4422;
                        phi_31426_ = (_e4345 + (_e4378 * f32((_e4366 & 255u))));
                        phi_31421_ = (_e4347 + _e4378);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4424 = phi_31438_;
                        let _e4426 = phi_31435_;
                        let _e4428 = phi_31426_;
                        let _e4430 = phi_31421_;
                        phi_30657_ = _e4424;
                        phi_30654_ = _e4426;
                        phi_30651_ = _e4428;
                        phi_30650_ = _e4430;
                        phi_30649_ = (_e4349 + 1i);
                    }
                }
                let _e4433 = local_58;
                if (_e4433 < 0.0001f) {
                    phi_30742_ = 1f;
                    phi_30723_ = vec3<f32>(0f, 0f, 0f);
                    phi_30714_ = 1f;
                    phi_30691_ = false;
                    break;
                }
                let _e4436 = local_59;
                let _e4439 = local_60;
                let _e4442 = local_61;
                let _e4444 = local_62;
                let _e4446 = local_63;
                let _e4449 = local_64;
                let _e4452 = local_65;
                let _e4454 = local_66;
                phi_30742_ = (_e4439 / (255f * _e4436));
                phi_30723_ = (_e4449 / vec3<f32>(_e4442, _e4444, _e4446));
                phi_30714_ = (_e4452 / _e4454);
                phi_30691_ = true;
                break;
            }
        }
        let _e4457 = phi_30742_;
        let _e4459 = phi_30723_;
        let _e4461 = phi_30714_;
        let _e4463 = phi_30691_;
        phi_30807_ = _e4297;
        if _e4463 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4467 = global.member_35[3u];
                    let _e4469 = i32((_e4467 + 0.5f));
                    if ((_e4469 & 1i) != 0i) {
                        phi_30774_ = max(vec3(_e4457), (((((((_e2914 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e4457) + ((_e2914 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e4457) + ((_e2914 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e4457));
                    } else {
                        phi_30774_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e4486 = phi_30774_;
                    let _e4487 = (_e4299 * _e4486);
                    if ((_e4469 & 2i) == 0i) {
                        phi_30775_ = _e4487;
                        break;
                    }
                    let _e4494 = global.member_36[1u];
                    phi_30775_ = mix(_e4487, (_e4459 + (_e4487 * _e4461)), vec3(_e4494));
                    break;
                }
            }
            let _e4498 = phi_30775_;
            phi_30807_ = (_e4297 + ((_e2914 * (_e4498 - _e4299)) * _e2911));
        }
        let _e4504 = phi_30807_;
        let _e4507 = global.member_13[3u];
        phi_30806_ = _e4504;
        if (_e4507 > 0.5f) {
            let _e4510 = global.member_11;
            let _e4515 = global.member_11[3u];
            let _e4517 = global_3;
            let _e4518 = _e4517.xy;
            let _e4520 = global.member_12;
            let _e4525 = global.member_13;
            let _e4528 = clamp(floor((_e4518 * _e4520.xy)), vec2<f32>(0f, 0f), (_e4525.xy - vec2<f32>(1f, 1f)));
            let _e4533 = global.member_12[2u];
            let _e4537 = global.member_12[3u];
            let _e4542 = global.member_13[2u];
            let _e4547 = global.member_13[1u];
            let _e4553 = global.member_13[0u];
            let _e4557 = u32(((((clamp(floor(((log2(max((dot(_e4510.xyz, _e2030) + _e4515), 0.000001f)) * _e4533) + _e4537)), 0f, (_e4542 - 1f)) * _e4547) + _e4528.y) * _e4553) + _e4528.x));
            let _e4564 = global_25.member[(_e4557 >> bitcast<u32>(2i))][(_e4557 & 3u)];
            let _e4565 = (_e4564 & 65535u);
            phi_30808_ = _e4504;
            phi_30804_ = _e4565;
            loop {
                let _e4569 = phi_30808_;
                let _e4571 = phi_30804_;
                local_119 = _e4569;
                if (_e4571 < (_e4565 + (_e4564 >> bitcast<u32>(16i)))) {
                    let _e4574 = (_e4571 / 3u);
                    let _e4581 = global_26.member[(_e4574 >> bitcast<u32>(2i))][(_e4574 & 3u)];
                    let _e4587 = ((_e4581 >> bitcast<u32>(((_e4571 - (_e4574 * 3u)) * 10u))) & 1023u);
                    let _e4590 = global_22.member[_e4587];
                    let _e4592 = (_e4590.xyz - _e2030);
                    let _e4593 = dot(_e4592, _e4592);
                    let _e4595 = (_e4593 * _e4590.w);
                    let _e4598 = clamp((1f - (_e4595 * _e4595)), 0f, 1f);
                    let _e4601 = (_e4592 * inverseSqrt(max(_e4593, 0.00000001f)));
                    let _e4604 = global_23.member[_e4587];
                    let _e4607 = global_24.member[_e4587];
                    let _e4615 = clamp(((dot(-(_e4601), _e4607.xyz) * _e4604.w) + _e4607.w), 0f, 1f);
                    let _e4622 = (_e4604.xyz * ((((_e4598 * _e4598) * _e4615) * _e4615) / max(_e4593, 0.0001f)));
                    phi_31291_ = _e4622;
                    if _e2040 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4626 = global.member_21[2u];
                                let _e4627 = u32(_e4626);
                                if (_e4587 < _e4627) {
                                    let _e4631 = global.member_26[_e4587];
                                    let _e4634 = global.member_15[_e4587];
                                    let _e4643 = (_e4631.z * max((_e4634 * vec4<f32>(_e2030.x, _e2030.y, _e2030.z, 1f)).w, 0f));
                                    let _e4646 = global.member_25[0u];
                                    let _e4652 = global.member_25[1u];
                                    let _e4655 = ((_e2030 + (_e2037 * (_e4643 * _e4646))) + (_e4601 * (_e4643 * _e4652)));
                                    let _e4660 = (_e4634 * vec4<f32>(_e4655.x, _e4655.y, _e4655.z, 1f));
                                    if (_e4660.w <= 0f) {
                                        phi_31228_ = 1f;
                                        break;
                                    }
                                    let _e4665 = (_e4660.xyz / vec3(_e4660.w));
                                    let _e4667 = (_e4665.x < 0f);
                                    phi_15075_ = _e4667;
                                    if !(_e4667) {
                                        phi_15075_ = (_e4665.x > 1f);
                                    }
                                    let _e4671 = phi_15075_;
                                    phi_15082_ = _e4671;
                                    if !(_e4671) {
                                        phi_15082_ = (_e4665.y < 0f);
                                    }
                                    let _e4676 = phi_15082_;
                                    phi_15089_ = _e4676;
                                    if !(_e4676) {
                                        phi_15089_ = (_e4665.y > 1f);
                                    }
                                    let _e4681 = phi_15089_;
                                    phi_15096_ = _e4681;
                                    if !(_e4681) {
                                        phi_15096_ = (_e4665.z > 1f);
                                    }
                                    let _e4686 = phi_15096_;
                                    if _e4686 {
                                        phi_31228_ = 1f;
                                        break;
                                    }
                                    let _e4689 = _e4631.xy;
                                    let _e4691 = global.member_23;
                                    let _e4692 = _e4691.zw;
                                    let _e4695 = global.member_25[3u];
                                    let _e4697 = (_e4689 + (_e4665.xy * _e4692));
                                    let _e4699 = global.member_22;
                                    let _e4700 = _e4699.xy;
                                    let _e4701 = (_e4700 * 0.5f);
                                    let _e4702 = (_e4689 + _e4701);
                                    let _e4704 = ((_e4689 + _e4692) - _e4701);
                                    let _e4709 = vec4<f32>(_e4702.x, _e4702.y, _e4704.x, _e4704.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4713 = global.member_25[2u];
                                            let _e4714 = i32(_e4713);
                                            if (_e4714 > 0i) {
                                                let _e4719 = global.member_10[3u];
                                                let _e4727 = (fract((52.982918f * fract(dot((_e4518 + vec2((5.588238f * _e4719))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_31227_ = vec2<f32>(cos(_e4727), sin(_e4727));
                                                phi_31225_ = 0f;
                                                phi_31224_ = 0f;
                                                phi_31223_ = 0i;
                                                loop {
                                                    let _e4734 = phi_31227_;
                                                    let _e4736 = phi_31225_;
                                                    let _e4738 = phi_31224_;
                                                    let _e4740 = phi_31223_;
                                                    local_67 = _e4738;
                                                    local_68 = _e4736;
                                                    if (_e4740 < _e4714) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4744 = ((f32(_e4740) + 0.5f) * (1f / f32(_e4714)));
                                                        let _e4748 = (1f - (0.5f * _e4744));
                                                        let _e4753 = clamp((_e4697 + ((_e4734 * sqrt(_e4744)) * (_e4700 * _e4695))), _e4709.xy, _e4709.zw);
                                                        let _e4758 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4753.x, _e4753.y, _e4665.z).xy, _e4665.z);
                                                        phi_31227_ = vec2<f32>(((_e4734.x * -0.7373688f) - (_e4734.y * 0.6754903f)), ((_e4734.x * 0.6754903f) + (_e4734.y * -0.7373688f)));
                                                        phi_31225_ = (_e4736 + _e4748);
                                                        phi_31224_ = (_e4738 + (_e4748 * _e4758));
                                                        phi_31223_ = (_e4740 + 1i);
                                                    }
                                                }
                                                let _e4773 = local_67;
                                                let _e4775 = local_68;
                                                phi_31226_ = (_e4773 / _e4775);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4780 = global.member_22[2u];
                                                    let _e4781 = i32(_e4780);
                                                    if (_e4781 <= 0i) {
                                                        let _e4785 = clamp(_e4697, _e4709.xy, _e4709.zw);
                                                        let _e4790 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4785.x, _e4785.y, _e4665.z).xy, _e4665.z);
                                                        phi_31222_ = _e4790;
                                                        break;
                                                    }
                                                    let _e4792 = ((_e4697 / _e4700) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4793 = floor(_e4792);
                                                    let _e4794 = (_e4792 - _e4793);
                                                    let _e4796 = (_e4781 == 1i);
                                                    if _e4796 {
                                                        let _e4797 = (_e4794 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4797);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4797);
                                                        let _e4803 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4794) / _e4803) - vec2<f32>(1f, 1f));
                                                        let _e4807 = local_16[1i];
                                                        local_17[1i] = ((_e4794 / _e4807) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4811 = (_e4794 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4811);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4811);
                                                        let _e4819 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4794 * 2f)) / _e4819) - vec2<f32>(2f, 2f));
                                                        let _e4824 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4794) / _e4824);
                                                        let _e4827 = local_16[2i];
                                                        local_17[2i] = ((_e4794 / _e4827) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4832 = select(3i, 2i, _e4796);
                                                    phi_31215_ = 0f;
                                                    phi_31212_ = 0i;
                                                    loop {
                                                        let _e4834 = phi_31215_;
                                                        let _e4836 = phi_31212_;
                                                        local_69 = _e4834;
                                                        if (_e4836 < _e4832) {
                                                            phi_31221_ = _e4834;
                                                            phi_31218_ = 0i;
                                                            loop {
                                                                let _e4839 = phi_31221_;
                                                                let _e4841 = phi_31218_;
                                                                local_117 = _e4839;
                                                                if (_e4841 < _e4832) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4845 = local_17[_e4841][0u];
                                                                    let _e4848 = local_17[_e4836][1u];
                                                                    let _e4854 = clamp((_e4700 * ((_e4793 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4845, _e4848))), _e4709.xy, _e4709.zw);
                                                                    let _e4857 = local_16[_e4841][0u];
                                                                    let _e4860 = local_16[_e4836][1u];
                                                                    let _e4866 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4854.x, _e4854.y, _e4665.z).xy, _e4665.z);
                                                                    phi_31221_ = (_e4839 + ((_e4857 * _e4860) * _e4866));
                                                                    phi_31218_ = (_e4841 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10538 = local_117;
                                                            phi_31215_ = _e10538;
                                                            phi_31212_ = (_e4836 + 1i);
                                                        }
                                                    }
                                                    let _e4872 = local_69;
                                                    phi_31222_ = (_e4872 * select(0.0069444445f, 0.0625f, _e4796));
                                                    break;
                                                }
                                            }
                                            let _e4875 = phi_31222_;
                                            phi_31226_ = _e4875;
                                            break;
                                        }
                                    }
                                    let _e4877 = phi_31226_;
                                    phi_31228_ = _e4877;
                                    break;
                                }
                                let _e4878 = (_e4587 - _e4627);
                                let _e4881 = global.member_21[3u];
                                if (_e4878 >= u32(_e4881)) {
                                    phi_31228_ = 1f;
                                    break;
                                }
                                let _e4886 = global.member_27[_e4878];
                                let _e4889 = global.member_28[_e4878];
                                let _e4891 = _e4886.xyz;
                                let _e4894 = (_e4886.w * length((_e2030 - _e4891)));
                                let _e4897 = global.member_25[0u];
                                let _e4903 = global.member_25[1u];
                                let _e4907 = (((_e2030 + (_e2037 * (_e4894 * _e4897))) + (_e4601 * (_e4894 * _e4903))) - _e4891);
                                let _e4908 = abs(_e4907);
                                let _e4911 = (_e4908.x >= _e4908.y);
                                phi_15168_ = _e4911;
                                if _e4911 {
                                    phi_15168_ = (_e4908.x >= _e4908.z);
                                }
                                let _e4915 = phi_15168_;
                                if _e4915 {
                                    phi_31194_ = select(1i, 0i, (_e4907.x > 0f));
                                    phi_31192_ = _e4908.x;
                                } else {
                                    let _e4920 = (_e4908.y >= _e4908.z);
                                    if _e4920 {
                                        phi_31195_ = select(3i, 2i, (_e4907.y > 0f));
                                    } else {
                                        phi_31195_ = select(5i, 4i, (_e4907.z > 0f));
                                    }
                                    let _e4928 = phi_31195_;
                                    phi_31194_ = _e4928;
                                    phi_31192_ = select(_e4908.z, _e4908.y, _e4920);
                                }
                                let _e4931 = phi_31194_;
                                let _e4933 = phi_31192_;
                                if (_e4933 <= 0f) {
                                    phi_31228_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4936 = local_18[_e4931];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4939 = local_19[_e4931];
                                let _e4944 = global.member_24[2u];
                                let _e4947 = (vec2<f32>(dot(_e4907, _e4936), dot(_e4907, _e4939)) / vec2((_e4933 * _e4944)));
                                let _e4951 = (_e4889.z + (_e4889.w / _e4933));
                                if (_e4951 > 1f) {
                                    phi_31228_ = 1f;
                                    break;
                                }
                                let _e4966 = global.member_24;
                                let _e4967 = _e4966.xy;
                                let _e4969 = (_e4889.xy + (vec2<f32>(f32((_e4931 - (i32(floor((f32(_e4931) / f32(3i)))) * 3i))), f32((_e4931 / 3i))) * _e4967));
                                let _e4979 = global.member_25[3u];
                                let _e4981 = (_e4969 + (vec2<f32>((0.5f + (0.5f * _e4947.x)), (0.5f - (0.5f * _e4947.y))) * _e4967));
                                let _e4983 = global.member_22;
                                let _e4984 = _e4983.xy;
                                let _e4985 = (_e4984 * 0.5f);
                                let _e4986 = (_e4969 + _e4985);
                                let _e4988 = ((_e4969 + _e4967) - _e4985);
                                let _e4993 = vec4<f32>(_e4986.x, _e4986.y, _e4988.x, _e4988.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4997 = global.member_25[2u];
                                        let _e4998 = i32(_e4997);
                                        if (_e4998 > 0i) {
                                            let _e5003 = global.member_10[3u];
                                            let _e5011 = (fract((52.982918f * fract(dot((_e4518 + vec2((5.588238f * _e5003))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_31211_ = vec2<f32>(cos(_e5011), sin(_e5011));
                                            phi_31209_ = 0f;
                                            phi_31208_ = 0f;
                                            phi_31207_ = 0i;
                                            loop {
                                                let _e5018 = phi_31211_;
                                                let _e5020 = phi_31209_;
                                                let _e5022 = phi_31208_;
                                                let _e5024 = phi_31207_;
                                                local_70 = _e5022;
                                                local_71 = _e5020;
                                                if (_e5024 < _e4998) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e5028 = ((f32(_e5024) + 0.5f) * (1f / f32(_e4998)));
                                                    let _e5032 = (1f - (0.5f * _e5028));
                                                    let _e5037 = clamp((_e4981 + ((_e5018 * sqrt(_e5028)) * (_e4984 * _e4979))), _e4993.xy, _e4993.zw);
                                                    let _e5042 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5037.x, _e5037.y, _e4951).xy, _e4951);
                                                    phi_31211_ = vec2<f32>(((_e5018.x * -0.7373688f) - (_e5018.y * 0.6754903f)), ((_e5018.x * 0.6754903f) + (_e5018.y * -0.7373688f)));
                                                    phi_31209_ = (_e5020 + _e5032);
                                                    phi_31208_ = (_e5022 + (_e5032 * _e5042));
                                                    phi_31207_ = (_e5024 + 1i);
                                                }
                                            }
                                            let _e5057 = local_70;
                                            let _e5059 = local_71;
                                            phi_31210_ = (_e5057 / _e5059);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e5064 = global.member_22[2u];
                                                let _e5065 = i32(_e5064);
                                                if (_e5065 <= 0i) {
                                                    let _e5069 = clamp(_e4981, _e4993.xy, _e4993.zw);
                                                    let _e5074 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5069.x, _e5069.y, _e4951).xy, _e4951);
                                                    phi_31206_ = _e5074;
                                                    break;
                                                }
                                                let _e5076 = ((_e4981 / _e4984) + vec2<f32>(0.5f, 0.5f));
                                                let _e5077 = floor(_e5076);
                                                let _e5078 = (_e5076 - _e5077);
                                                let _e5080 = (_e5065 == 1i);
                                                if _e5080 {
                                                    let _e5081 = (_e5078 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e5081);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e5081);
                                                    let _e5087 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e5078) / _e5087) - vec2<f32>(1f, 1f));
                                                    let _e5091 = local_14[1i];
                                                    local_15[1i] = ((_e5078 / _e5091) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e5095 = (_e5078 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e5095);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e5095);
                                                    let _e5103 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e5078 * 2f)) / _e5103) - vec2<f32>(2f, 2f));
                                                    let _e5108 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e5078) / _e5108);
                                                    let _e5111 = local_14[2i];
                                                    local_15[2i] = ((_e5078 / _e5111) + vec2<f32>(2f, 2f));
                                                }
                                                let _e5116 = select(3i, 2i, _e5080);
                                                phi_31199_ = 0f;
                                                phi_31196_ = 0i;
                                                loop {
                                                    let _e5118 = phi_31199_;
                                                    let _e5120 = phi_31196_;
                                                    local_72 = _e5118;
                                                    if (_e5120 < _e5116) {
                                                        phi_31205_ = _e5118;
                                                        phi_31202_ = 0i;
                                                        loop {
                                                            let _e5123 = phi_31205_;
                                                            let _e5125 = phi_31202_;
                                                            local_118 = _e5123;
                                                            if (_e5125 < _e5116) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e5129 = local_15[_e5125][0u];
                                                                let _e5132 = local_15[_e5120][1u];
                                                                let _e5138 = clamp((_e4984 * ((_e5077 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5129, _e5132))), _e4993.xy, _e4993.zw);
                                                                let _e5141 = local_14[_e5125][0u];
                                                                let _e5144 = local_14[_e5120][1u];
                                                                let _e5150 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5138.x, _e5138.y, _e4951).xy, _e4951);
                                                                phi_31205_ = (_e5123 + ((_e5141 * _e5144) * _e5150));
                                                                phi_31202_ = (_e5125 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10557 = local_118;
                                                        phi_31199_ = _e10557;
                                                        phi_31196_ = (_e5120 + 1i);
                                                    }
                                                }
                                                let _e5156 = local_72;
                                                phi_31206_ = (_e5156 * select(0.0069444445f, 0.0625f, _e5080));
                                                break;
                                            }
                                        }
                                        let _e5159 = phi_31206_;
                                        phi_31210_ = _e5159;
                                        break;
                                    }
                                }
                                let _e5161 = phi_31210_;
                                phi_31228_ = _e5161;
                                break;
                            }
                        }
                        let _e5163 = phi_31228_;
                        phi_31291_ = (_e4622 * _e5163);
                    }
                    let _e5166 = phi_31291_;
                    let _e5167 = dot(_e2022, _e4601);
                    local_116 = (_e4569 + (((_e2914 * max(_e5167, 0f)) * _e5166) + (_e5166 * ((pow(max(dot(_e2022, normalize((_e4601 + _e2032))), 0f), _e2922) * _e2926) * step(0f, _e5167)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10524 = local_116;
                    phi_30808_ = _e10524;
                    phi_30804_ = (_e4571 + bitcast<u32>(1i));
                }
            }
            let _e10568 = local_119;
            phi_30806_ = _e10568;
        }
        let _e5185 = phi_30806_;
        phi_30810_ = _e2914;
        phi_30805_ = _e5185;
    } else {
        if _e370 {
            phi_29171_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e520.x > 0f) {
                let _e5190 = textureSampleGrad(global_32, global_12, _e518, _e516.xy, _e516.zw);
                phi_29171_ = (_e5190 * _e520.x);
            }
            let _e5193 = phi_29171_;
            phi_29185_ = _e5193;
            if (_e520.y > 0f) {
                let _e5198 = textureSampleGrad(global_32, global_12, _e514, _e512.xy, _e512.zw);
                phi_29185_ = (_e5193 + (_e5198 * _e520.y));
            }
            let _e5202 = phi_29185_;
            phi_29186_ = _e5202;
            if (_e520.z > 0f) {
                let _e5207 = textureSampleGrad(global_32, global_12, _e510, _e508.xy, _e508.zw);
                phi_29186_ = (_e5202 + (_e5207 * _e520.z));
            }
            let _e5211 = phi_29186_;
            phi_29187_ = _e5211;
        } else {
            let _e5212 = textureSample(global_32, global_12, _e366);
            phi_29187_ = _e5212;
        }
        let _e5214 = phi_29187_;
        let _e5217 = global_15.member_4[0u];
        let _e5220 = clamp((_e5217 * _e5214.z), 0f, 1f);
        let _e5223 = global_15.member_4[1u];
        let _e5226 = clamp((_e5223 * _e5214.y), 0.045f, 1f);
        phi_29376_ = _e5226;
        phi_29375_ = _e5220;
        if (_e964 > 0f) {
            phi_29376_ = mix(_e5226, max(_e962.x, 0.045f), _e964);
            phi_29375_ = mix(_e5220, _e962.y, _e964);
        }
        let _e5234 = phi_29376_;
        let _e5236 = phi_29375_;
        switch bitcast<i32>(0u) {
            default: {
                if ((_e1999 + _e1997) <= 0f) {
                    phi_29676_ = _e5234;
                    phi_29675_ = _e5236;
                    phi_29674_ = _e2817;
                    break;
                }
                let _e5245 = mix(1f, 0.2f, ((1f - _e5236) * clamp(((_e5234 - 0.5f) * 2.5f), 0f, 1f)));
                let _e5250 = (_e5234 * mix(1f, _e5245, (0.5f * _e1999)));
                phi_29676_ = clamp(mix(mix(mix(_e5250, min(_e5250, 0.3f), (_e1999 * 0.6f)), 0.03f, _e1995), 0.75f, _e1997), 0.045f, 1f);
                phi_29675_ = mix(mix(_e5236, 0f, _e1995), 0f, _e1997);
                phi_29674_ = ((_e2817 * mix(1f, _e5245, _e1999)) * mix(1f, 0.7f, _e1995));
                break;
            }
        }
        let _e5262 = phi_29676_;
        let _e5264 = phi_29675_;
        let _e5266 = phi_29674_;
        let _e5267 = (_e5262 * _e5262);
        let _e5269 = (_e5266 * (1f - _e5264));
        let _e5271 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e5266, vec3(_e5264));
        let _e5272 = (_e2013 > 0f);
        phi_29704_ = _e2022;
        if _e5272 {
            let _e5273 = dpdx(_e2030);
            let _e5274 = dpdy(_e2030);
            let _e5275 = cross(_e5273, _e5274);
            phi_29705_ = _e2022;
            if (dot(_e5275, _e5275) > 0.00000000000000000001f) {
                phi_29705_ = normalize(((normalize(_e5275) * select(1f, -1f, (dot(_e5275, _e2032) < 0f))) + (_e2022 - _e968)));
            }
            let _e5287 = phi_29705_;
            phi_29704_ = _e5287;
        }
        let _e5289 = phi_29704_;
        let _e5291 = max(dot(_e5289, _e2032), 0.0001f);
        let _e5294 = dot(_e5289, _e2026);
        let _e5295 = clamp(_e5294, 0f, 1f);
        let _e5297 = clamp(dot(_e5289, _e2034), 0f, 1f);
        let _e5299 = clamp(dot(_e2032, _e2034), 0f, 1f);
        phi_29709_ = _e5291;
        phi_29708_ = _e5299;
        if _e5272 {
            phi_29709_ = max(_e5291, 0.5f);
            phi_29708_ = max(_e5299, 0.5f);
        }
        let _e5303 = phi_29709_;
        let _e5305 = phi_29708_;
        let _e5308 = (vec3<f32>(1f, 1f, 1f) - _e5271);
        let _e5310 = (_e5271 + (_e5308 * pow((1f - _e5305), 5f)));
        let _e5311 = (_e5267 * _e5267);
        let _e5313 = (_e5311 - 1f);
        let _e5315 = (((_e5297 * _e5297) * _e5313) + 1f);
        let _e5320 = (1f - _e5311);
        let _e5323 = sqrt((((_e5303 * _e5303) * _e5320) + _e5311));
        let _e5342 = ((((((vec3<f32>(1f, 1f, 1f) - _e5310) * _e5269) * clamp(dot(_e2022, _e2026), 0f, 1f)) + (((_e5310 * ((_e5311 / ((3.1415927f * _e5315) * _e5315)) * (0.5f / max(((_e5295 * _e5323) + (_e5303 * sqrt((((_e5295 * _e5295) * _e5320) + _e5311)))), 0.00001f)))) * 3.1415927f) * _e5295)) * _e2824) * _e2815);
        phi_29839_ = _e5342;
        if _e5272 {
            phi_29839_ = (_e5342 + (((((_e5269 * _e2824) * _e2815) * _e2013) * clamp(-(_e5294), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e2032), _e2026), 0f, 1f), 3f)))));
        }
        let _e5358 = phi_29839_;
        let _e5361 = global.member_29[0u];
        let _e5362 = (_e5361 > 0.5f);
        if _e5362 {
            let _e5367 = textureSample(global_13, global_14, (((vec2<f32>(_e5303, _e5262) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e5370 = global.member_29;
            let _e5377 = ((_e5370.z * _e2022.x) - (_e5370.w * _e2022.z));
            let _e5381 = ((_e5370.w * _e2022.x) + (_e5370.z * _e2022.z));
            let _e5385 = (1.092548f * _e5377);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e2022.y), (0.488603f * _e5381), (0.488603f * _e5377), (_e5385 * _e2022.y), ((1.092548f * _e2022.y) * _e5381), (0.315392f * (((3f * _e5381) * _e5381) - 1f)), (_e5385 * _e5381), (0.546274f * ((_e5377 * _e5377) - (_e2022.y * _e2022.y))));
            phi_29742_ = vec3<f32>(0f, 0f, 0f);
            phi_29741_ = 0i;
            loop {
                let _e5400 = phi_29742_;
                let _e5402 = phi_29741_;
                local_73 = _e5400;
                if (_e5402 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5406 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e5402, 0i)), 0i);
                    let _e5409 = local_13[_e5402];
                    phi_29742_ = (_e5400 + (_e5406.xyz * _e5409));
                    phi_29741_ = (_e5402 + 1i);
                }
            }
            let _e5414 = local_73;
            let _e5418 = global.member_29[1u];
            let _e5421 = reflect(-(_e2032), _e5289);
            let _e5438 = vec2<f32>(((atan2(((_e5370.z * _e5421.x) - (_e5370.w * _e5421.z)), -(((_e5370.w * _e5421.x) + (_e5370.z * _e5421.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5421.y, -1f, 1f)) * 0.31830987f));
            let _e5439 = (_e5262 * 5f);
            let _e5441 = min(i32(_e5439), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5443 = local_11[_e5441];
            let _e5447 = ((_e5438 * vec2<f32>(_e5443.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5448 = floor(_e5447);
            let _e5449 = (_e5447 - _e5448);
            let _e5451 = i32(_e5448.x);
            let _e5453 = i32(_e5448.y);
            phi_29745_ = _e5451;
            if (_e5451 < 0i) {
                phi_29745_ = (_e5451 + _e5443.z);
            }
            let _e5458 = phi_29745_;
            phi_29746_ = _e5458;
            if (_e5458 >= _e5443.z) {
                phi_29746_ = (_e5458 - _e5443.z);
            }
            let _e5463 = phi_29746_;
            let _e5464 = (_e5463 + 1i);
            let _e5466 = select(_e5464, 0i, (_e5464 == _e5443.z));
            let _e5470 = min((_e5453 + 1i), (_e5443.w - 1i));
            let _e5471 = max(_e5453, 0i);
            let _e5472 = _e5443.xy;
            let _e5475 = textureLoad(global_11, (_e5472 + vec2<i32>(_e5463, _e5471)), 0i);
            let _e5479 = textureLoad(global_11, (_e5472 + vec2<i32>(_e5466, _e5471)), 0i);
            let _e5483 = textureLoad(global_11, (_e5472 + vec2<i32>(_e5463, _e5470)), 0i);
            let _e5487 = textureLoad(global_11, (_e5472 + vec2<i32>(_e5466, _e5470)), 0i);
            let _e5490 = vec3(_e5449.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5498 = local_12[(_e5441 + 1i)];
            let _e5502 = ((_e5438 * vec2<f32>(_e5498.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5503 = floor(_e5502);
            let _e5504 = (_e5502 - _e5503);
            let _e5506 = i32(_e5503.x);
            let _e5508 = i32(_e5503.y);
            phi_29752_ = _e5506;
            if (_e5506 < 0i) {
                phi_29752_ = (_e5506 + _e5498.z);
            }
            let _e5513 = phi_29752_;
            phi_29753_ = _e5513;
            if (_e5513 >= _e5498.z) {
                phi_29753_ = (_e5513 - _e5498.z);
            }
            let _e5518 = phi_29753_;
            let _e5519 = (_e5518 + 1i);
            let _e5521 = select(_e5519, 0i, (_e5519 == _e5498.z));
            let _e5525 = min((_e5508 + 1i), (_e5498.w - 1i));
            let _e5526 = max(_e5508, 0i);
            let _e5527 = _e5498.xy;
            let _e5530 = textureLoad(global_11, (_e5527 + vec2<i32>(_e5518, _e5526)), 0i);
            let _e5534 = textureLoad(global_11, (_e5527 + vec2<i32>(_e5521, _e5526)), 0i);
            let _e5538 = textureLoad(global_11, (_e5527 + vec2<i32>(_e5518, _e5525)), 0i);
            let _e5542 = textureLoad(global_11, (_e5527 + vec2<i32>(_e5521, _e5525)), 0i);
            let _e5545 = vec3(_e5504.x);
            phi_29796_ = (max(_e5414, vec3<f32>(0f, 0f, 0f)) * _e5418);
            phi_29784_ = _e5367.xy;
            phi_29760_ = (mix(mix(mix(_e5475.xyz, _e5479.xyz, _e5490), mix(_e5483.xyz, _e5487.xyz, _e5490), vec3(_e5449.y)), mix(mix(_e5530.xyz, _e5534.xyz, _e5545), mix(_e5538.xyz, _e5542.xyz, _e5545), vec3(_e5504.y)), vec3((_e5439 - f32(_e5441)))) * _e5418);
        } else {
            let _e5557 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e5262) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e5570 = global.member_9;
            let _e5571 = _e5570.xyz;
            let _e5573 = global.member_8;
            let _e5574 = _e5573.xyz;
            let _e5582 = global.member_8[3u];
            let _e5583 = (mix(_e5571, _e5574, vec3(((_e2022.y * 0.5f) + 0.5f))) * _e5582);
            phi_29796_ = _e5583;
            phi_29784_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e5557.x * _e5557.x), exp2((-9.28f * _e5303))) * _e5557.x) + _e5557.y)) + _e5557.zw);
            phi_29760_ = mix((mix(_e5571, _e5574, vec3(((reflect(-(_e2032), _e5289).y * 0.5f) + 0.5f))) * _e5582), _e5583, vec3(_e5262));
        }
        let _e5595 = phi_29796_;
        let _e5597 = phi_29784_;
        let _e5599 = phi_29760_;
        phi_6580_ = _e2825;
        if _e2825 {
            let _e5602 = global.member_33[2u];
            phi_6580_ = (_e5602 > 0.5f);
        }
        let _e5605 = phi_6580_;
        phi_29805_ = _e5599;
        if _e5605 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5608 = global.member_31;
                    let _e5609 = _e5608.xyz;
                    let _e5612 = global.member_33[0u];
                    let _e5617 = global.member_31[3u];
                    let _e5626 = global.member_32[1u];
                    let _e5632 = global.member_32[0u];
                    let _e5635 = (((_e5632 * (1f - smoothstep((_e5612 * 0.5f), _e5612, abs((dot(_e5609, _e2030) - _e5617))))) * smoothstep(0.5f, 0.9f, dot(_e2037, _e5609))) * (1f - smoothstep((_e5626 * 0.5f), _e5626, _e5262)));
                    if (_e5635 <= 0f) {
                        phi_29781_ = _e5599;
                        break;
                    }
                    let _e5642 = global.member_32[3u];
                    let _e5644 = (_e2030 + ((_e2022 - (_e5609 * dot(_e2022, _e5609))) * _e5642));
                    let _e5646 = global.member_30;
                    let _e5651 = (_e5646 * vec4<f32>(_e5644.x, _e5644.y, _e5644.z, 1f));
                    let _e5663 = global.member_32[2u];
                    phi_29780_ = 0f;
                    phi_29779_ = vec3<f32>(0f, 0f, 0f);
                    phi_29778_ = 0i;
                    loop {
                        let _e5666 = phi_29780_;
                        let _e5668 = phi_29779_;
                        let _e5670 = phi_29778_;
                        local_74 = _e5668;
                        local_75 = _e5666;
                        if (_e5670 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e5672 = f32(_e5670);
                            let _e5677 = (_e5672 * 2.3999631f);
                            let _e5681 = global.member_33[1u];
                            let _e5686 = ((((vec2<f32>(_e5651.x, -(_e5651.y)) / vec2(_e5651.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e5677) * _e5681), sin(_e5677)) * (sqrt(((_e5672 + 0.5f) * 0.083333336f)) * (_e5663 * _e5262))));
                            let _e5688 = min(_e5686, (vec2<f32>(1f, 1f) - _e5686));
                            let _e5692 = smoothstep(0f, 0.04f, min(_e5688.x, _e5688.y));
                            let _e5694 = textureSampleLevel(global_27, global_12, clamp(_e5686, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e5695 = _e5694.xyz;
                            phi_29780_ = (_e5666 + (_e5694.w * _e5692));
                            phi_29779_ = (_e5668 + ((_e5695 / (vec3<f32>(1f, 1f, 1f) - min(_e5695, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e5692));
                            phi_29778_ = (_e5670 + 1i);
                        }
                    }
                    let _e5706 = local_74;
                    let _e5709 = local_75;
                    phi_29781_ = mix(_e5599, ((_e5706 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e5599 * (1f - (_e5709 * 0.083333336f)))), vec3(_e5635));
                    break;
                }
            }
            let _e5717 = phi_29781_;
            phi_29805_ = _e5717;
        }
        let _e5719 = phi_29805_;
        let _e5724 = ((_e5271 * _e5597.x) + vec3(_e5597.y));
        let _e5726 = ((vec3<f32>(1f, 1f, 1f) - _e5724) * _e5269);
        let _e5731 = (_e5358 + (((_e5726 * _e5595) + (_e5724 * _e5719)) * _e2911));
        let _e5734 = global.member_34[0u];
        let _e5737 = global.member_34[1u];
        phi_30389_ = _e5731;
        phi_30334_ = _e5719;
        phi_30281_ = _e5595;
        if ((_e5734 + _e5737) > 0.5f) {
            if (_e5737 > 0.5f) {
                phi_29846_ = _e5595;
                phi_29845_ = 0i;
                loop {
                    let _e5744 = phi_29846_;
                    let _e5746 = phi_29845_;
                    local_120 = _e5744;
                    if (_e5746 < i32(_e5737)) {
                        let _e5749 = (8i * (i32(_e5734) + _e5746));
                        let _e5753 = global_6.member[(_e5749 + 3i)];
                        let _e5754 = bitcast<vec4<f32>>(_e5753);
                        let _e5757 = global_6.member[_e5749];
                        let _e5758 = bitcast<vec4<f32>>(_e5757);
                        let _e5762 = global_6.member[(_e5749 + 1i)];
                        let _e5763 = bitcast<vec4<f32>>(_e5762);
                        let _e5767 = global_6.member[(_e5749 + 2i)];
                        let _e5768 = bitcast<vec4<f32>>(_e5767);
                        let _e5769 = _e5758.xyz;
                        let _e5773 = _e5763.xyz;
                        let _e5777 = _e5768.xyz;
                        let _e5781 = vec3<f32>((dot(_e5769, _e2030) + _e5758.w), (dot(_e5773, _e2030) + _e5763.w), (dot(_e5777, _e2030) + _e5768.w));
                        let _e5782 = _e5754.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5786 = (_e5782 - abs(_e5781));
                                let _e5791 = min(_e5786.x, min(_e5786.y, _e5786.z));
                                if (_e5791 <= 0f) {
                                    phi_30628_ = 0f;
                                    break;
                                }
                                if (_e5754.w <= 0f) {
                                    phi_30628_ = 1f;
                                    break;
                                }
                                let _e5795 = min((_e5791 / _e5754.w), 1f);
                                phi_30628_ = ((_e5795 * _e5795) * (3f - (2f * _e5795)));
                                break;
                            }
                        }
                        let _e5801 = phi_30628_;
                        if (_e5801 <= 0f) {
                            phi_31354_ = _e5744;
                            continue;
                        }
                        let _e5806 = global_6.member[(_e5749 + 4i)];
                        let _e5808 = bitcast<vec4<f32>>(_e5806).xyz;
                        let _e5812 = global_6.member[(_e5749 + 5i)];
                        let _e5813 = bitcast<vec4<f32>>(_e5812);
                        let _e5818 = global_6.member[(_e5749 + 6i)][0u];
                        let _e5819 = bitcast<i32>(_e5818);
                        let _e5820 = dot(_e5769, _e2022);
                        let _e5821 = dot(_e5773, _e2022);
                        let _e5822 = dot(_e5777, _e2022);
                        let _e5823 = vec3<f32>(_e5820, _e5821, _e5822);
                        let _e5829 = ((_e2030 + (_e2022 * _e5813.x)) + (_e2032 * _e5813.y));
                        let _e5844 = clamp(((((vec3<f32>((dot(_e5769, _e5829) + _e5758.w), (dot(_e5773, _e5829) + _e5763.w), (dot(_e5777, _e5829) + _e5768.w)) + _e5782) / max((_e5782 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5808) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5808 - vec3<f32>(1f, 1f, 1f)));
                        let _e5845 = vec3<i32>(_e5808);
                        let _e5849 = min(vec3<i32>(_e5844), max((_e5845 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5851 = (_e5844 - vec3<f32>(_e5849));
                        let _e5852 = (0.488603f * _e5821);
                        let _e5853 = (0.488603f * _e5822);
                        let _e5854 = (0.488603f * _e5820);
                        let _e5855 = (1.092548f * _e5820);
                        let _e5856 = (_e5855 * _e5821);
                        let _e5858 = ((1.092548f * _e5821) * _e5822);
                        let _e5862 = (0.315392f * (((3f * _e5822) * _e5822) - 1f));
                        let _e5863 = (_e5855 * _e5822);
                        let _e5867 = (0.546274f * ((_e5820 * _e5820) - (_e5821 * _e5821)));
                        let _e5868 = (_e5845 - vec3<i32>(1i, 1i, 1i));
                        let _e5869 = min(_e5849, _e5868);
                        let _e5880 = (_e5819 + ((_e5869.x + (_e5845.x * (_e5869.y + (_e5845.y * _e5869.z)))) * 4i));
                        let _e5881 = (vec3<f32>(1f, 1f, 1f) - _e5851);
                        let _e5888 = ((((((vec3<f32>(_e5869) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5808) * _e5782) * 2f) - _e5782) - _e5781);
                        let _e5894 = (dot((_e5888 * inverseSqrt(max(dot(_e5888, _e5888), 0.0000000001f))), _e5823) + 1f);
                        let _e5897 = (_e5881.x * _e5881.y);
                        let _e5904 = (_e5880 + 3i);
                        let _e5908 = global_6.member[_e5904][1u];
                        let _e5913 = (((_e5897 * _e5881.z) * ((0.25f * (_e5894 * _e5894)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5908).y > 0.5f)));
                        let _e5916 = global_6.member[_e5880];
                        let _e5920 = global_6.member[(_e5880 + 1i)];
                        let _e5924 = global_6.member[(_e5880 + 2i)];
                        let _e5927 = global_6.member[_e5904];
                        let _e5929 = unpack2x16float(_e5916.x);
                        let _e5931 = unpack2x16float(_e5916.y);
                        let _e5933 = unpack2x16float(_e5916.z);
                        let _e5935 = unpack2x16float(_e5916.w);
                        let _e5937 = unpack2x16float(_e5920.x);
                        let _e5939 = unpack2x16float(_e5920.y);
                        let _e5941 = unpack2x16float(_e5920.z);
                        let _e5943 = unpack2x16float(_e5920.w);
                        let _e5945 = unpack2x16float(_e5924.x);
                        let _e5947 = unpack2x16float(_e5924.y);
                        let _e5949 = unpack2x16float(_e5924.z);
                        let _e5951 = unpack2x16float(_e5924.w);
                        let _e5953 = unpack2x16float(_e5927.x);
                        let _e6009 = ((((((((((vec3<f32>(_e5929.x, _e5929.y, _e5931.x) * 0.282095f) + (vec3<f32>(_e5931.y, _e5933.x, _e5933.y) * _e5852)) + (vec3<f32>(_e5935.x, _e5935.y, _e5937.x) * _e5853)) + (vec3<f32>(_e5937.y, _e5939.x, _e5939.y) * _e5854)) + (vec3<f32>(_e5941.x, _e5941.y, _e5943.x) * _e5856)) + (vec3<f32>(_e5943.y, _e5945.x, _e5945.y) * _e5858)) + (vec3<f32>(_e5947.x, _e5947.y, _e5949.x) * _e5862)) + (vec3<f32>(_e5949.y, _e5951.x, _e5951.y) * _e5863)) + (vec3<f32>(_e5953.x, _e5953.y, unpack2x16float(_e5927.y).x) * _e5867)) * _e5913);
                        let _e6015 = min((_e5849 + vec3<i32>(1i, 0i, 0i)), _e5868);
                        let _e6024 = (_e5819 + ((_e6015.x + (_e5845.x * (_e6015.y + (_e5845.y * _e6015.z)))) * 4i));
                        let _e6031 = ((((((vec3<f32>(_e6015) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5808) * _e5782) * 2f) - _e5782) - _e5781);
                        let _e6037 = (dot((_e6031 * inverseSqrt(max(dot(_e6031, _e6031), 0.0000000001f))), _e5823) + 1f);
                        let _e6039 = (_e5851.x * _e5881.y);
                        let _e6045 = (_e6024 + 3i);
                        let _e6049 = global_6.member[_e6045][1u];
                        let _e6054 = (((_e6039 * _e5881.z) * ((0.25f * (_e6037 * _e6037)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6049).y > 0.5f)));
                        let _e6057 = global_6.member[_e6024];
                        let _e6061 = global_6.member[(_e6024 + 1i)];
                        let _e6065 = global_6.member[(_e6024 + 2i)];
                        let _e6068 = global_6.member[_e6045];
                        let _e6070 = unpack2x16float(_e6057.x);
                        let _e6072 = unpack2x16float(_e6057.y);
                        let _e6074 = unpack2x16float(_e6057.z);
                        let _e6076 = unpack2x16float(_e6057.w);
                        let _e6078 = unpack2x16float(_e6061.x);
                        let _e6080 = unpack2x16float(_e6061.y);
                        let _e6082 = unpack2x16float(_e6061.z);
                        let _e6084 = unpack2x16float(_e6061.w);
                        let _e6086 = unpack2x16float(_e6065.x);
                        let _e6088 = unpack2x16float(_e6065.y);
                        let _e6090 = unpack2x16float(_e6065.z);
                        let _e6092 = unpack2x16float(_e6065.w);
                        let _e6094 = unpack2x16float(_e6068.x);
                        let _e6150 = ((((((((((vec3<f32>(_e6070.x, _e6070.y, _e6072.x) * 0.282095f) + (vec3<f32>(_e6072.y, _e6074.x, _e6074.y) * _e5852)) + (vec3<f32>(_e6076.x, _e6076.y, _e6078.x) * _e5853)) + (vec3<f32>(_e6078.y, _e6080.x, _e6080.y) * _e5854)) + (vec3<f32>(_e6082.x, _e6082.y, _e6084.x) * _e5856)) + (vec3<f32>(_e6084.y, _e6086.x, _e6086.y) * _e5858)) + (vec3<f32>(_e6088.x, _e6088.y, _e6090.x) * _e5862)) + (vec3<f32>(_e6090.y, _e6092.x, _e6092.y) * _e5863)) + (vec3<f32>(_e6094.x, _e6094.y, unpack2x16float(_e6068.y).x) * _e5867)) * _e6054);
                        let _e6157 = min((_e5849 + vec3<i32>(0i, 1i, 0i)), _e5868);
                        let _e6166 = (_e5819 + ((_e6157.x + (_e5845.x * (_e6157.y + (_e5845.y * _e6157.z)))) * 4i));
                        let _e6173 = ((((((vec3<f32>(_e6157) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5808) * _e5782) * 2f) - _e5782) - _e5781);
                        let _e6179 = (dot((_e6173 * inverseSqrt(max(dot(_e6173, _e6173), 0.0000000001f))), _e5823) + 1f);
                        let _e6181 = (_e5881.x * _e5851.y);
                        let _e6187 = (_e6166 + 3i);
                        let _e6191 = global_6.member[_e6187][1u];
                        let _e6196 = (((_e6181 * _e5881.z) * ((0.25f * (_e6179 * _e6179)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6191).y > 0.5f)));
                        let _e6199 = global_6.member[_e6166];
                        let _e6203 = global_6.member[(_e6166 + 1i)];
                        let _e6207 = global_6.member[(_e6166 + 2i)];
                        let _e6210 = global_6.member[_e6187];
                        let _e6212 = unpack2x16float(_e6199.x);
                        let _e6214 = unpack2x16float(_e6199.y);
                        let _e6216 = unpack2x16float(_e6199.z);
                        let _e6218 = unpack2x16float(_e6199.w);
                        let _e6220 = unpack2x16float(_e6203.x);
                        let _e6222 = unpack2x16float(_e6203.y);
                        let _e6224 = unpack2x16float(_e6203.z);
                        let _e6226 = unpack2x16float(_e6203.w);
                        let _e6228 = unpack2x16float(_e6207.x);
                        let _e6230 = unpack2x16float(_e6207.y);
                        let _e6232 = unpack2x16float(_e6207.z);
                        let _e6234 = unpack2x16float(_e6207.w);
                        let _e6236 = unpack2x16float(_e6210.x);
                        let _e6292 = ((((((((((vec3<f32>(_e6212.x, _e6212.y, _e6214.x) * 0.282095f) + (vec3<f32>(_e6214.y, _e6216.x, _e6216.y) * _e5852)) + (vec3<f32>(_e6218.x, _e6218.y, _e6220.x) * _e5853)) + (vec3<f32>(_e6220.y, _e6222.x, _e6222.y) * _e5854)) + (vec3<f32>(_e6224.x, _e6224.y, _e6226.x) * _e5856)) + (vec3<f32>(_e6226.y, _e6228.x, _e6228.y) * _e5858)) + (vec3<f32>(_e6230.x, _e6230.y, _e6232.x) * _e5862)) + (vec3<f32>(_e6232.y, _e6234.x, _e6234.y) * _e5863)) + (vec3<f32>(_e6236.x, _e6236.y, unpack2x16float(_e6210.y).x) * _e5867)) * _e6196);
                        let _e6299 = min((_e5849 + vec3<i32>(1i, 1i, 0i)), _e5868);
                        let _e6308 = (_e5819 + ((_e6299.x + (_e5845.x * (_e6299.y + (_e5845.y * _e6299.z)))) * 4i));
                        let _e6315 = ((((((vec3<f32>(_e6299) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5808) * _e5782) * 2f) - _e5782) - _e5781);
                        let _e6321 = (dot((_e6315 * inverseSqrt(max(dot(_e6315, _e6315), 0.0000000001f))), _e5823) + 1f);
                        let _e6322 = (_e5851.x * _e5851.y);
                        let _e6328 = (_e6308 + 3i);
                        let _e6332 = global_6.member[_e6328][1u];
                        let _e6337 = (((_e6322 * _e5881.z) * ((0.25f * (_e6321 * _e6321)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6332).y > 0.5f)));
                        let _e6340 = global_6.member[_e6308];
                        let _e6344 = global_6.member[(_e6308 + 1i)];
                        let _e6348 = global_6.member[(_e6308 + 2i)];
                        let _e6351 = global_6.member[_e6328];
                        let _e6353 = unpack2x16float(_e6340.x);
                        let _e6355 = unpack2x16float(_e6340.y);
                        let _e6357 = unpack2x16float(_e6340.z);
                        let _e6359 = unpack2x16float(_e6340.w);
                        let _e6361 = unpack2x16float(_e6344.x);
                        let _e6363 = unpack2x16float(_e6344.y);
                        let _e6365 = unpack2x16float(_e6344.z);
                        let _e6367 = unpack2x16float(_e6344.w);
                        let _e6369 = unpack2x16float(_e6348.x);
                        let _e6371 = unpack2x16float(_e6348.y);
                        let _e6373 = unpack2x16float(_e6348.z);
                        let _e6375 = unpack2x16float(_e6348.w);
                        let _e6377 = unpack2x16float(_e6351.x);
                        let _e6433 = ((((((((((vec3<f32>(_e6353.x, _e6353.y, _e6355.x) * 0.282095f) + (vec3<f32>(_e6355.y, _e6357.x, _e6357.y) * _e5852)) + (vec3<f32>(_e6359.x, _e6359.y, _e6361.x) * _e5853)) + (vec3<f32>(_e6361.y, _e6363.x, _e6363.y) * _e5854)) + (vec3<f32>(_e6365.x, _e6365.y, _e6367.x) * _e5856)) + (vec3<f32>(_e6367.y, _e6369.x, _e6369.y) * _e5858)) + (vec3<f32>(_e6371.x, _e6371.y, _e6373.x) * _e5862)) + (vec3<f32>(_e6373.y, _e6375.x, _e6375.y) * _e5863)) + (vec3<f32>(_e6377.x, _e6377.y, unpack2x16float(_e6351.y).x) * _e5867)) * _e6337);
                        let _e6440 = min((_e5849 + vec3<i32>(0i, 0i, 1i)), _e5868);
                        let _e6449 = (_e5819 + ((_e6440.x + (_e5845.x * (_e6440.y + (_e5845.y * _e6440.z)))) * 4i));
                        let _e6456 = ((((((vec3<f32>(_e6440) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5808) * _e5782) * 2f) - _e5782) - _e5781);
                        let _e6462 = (dot((_e6456 * inverseSqrt(max(dot(_e6456, _e6456), 0.0000000001f))), _e5823) + 1f);
                        let _e6469 = (_e6449 + 3i);
                        let _e6473 = global_6.member[_e6469][1u];
                        let _e6478 = (((_e5897 * _e5851.z) * ((0.25f * (_e6462 * _e6462)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6473).y > 0.5f)));
                        let _e6481 = global_6.member[_e6449];
                        let _e6485 = global_6.member[(_e6449 + 1i)];
                        let _e6489 = global_6.member[(_e6449 + 2i)];
                        let _e6492 = global_6.member[_e6469];
                        let _e6494 = unpack2x16float(_e6481.x);
                        let _e6496 = unpack2x16float(_e6481.y);
                        let _e6498 = unpack2x16float(_e6481.z);
                        let _e6500 = unpack2x16float(_e6481.w);
                        let _e6502 = unpack2x16float(_e6485.x);
                        let _e6504 = unpack2x16float(_e6485.y);
                        let _e6506 = unpack2x16float(_e6485.z);
                        let _e6508 = unpack2x16float(_e6485.w);
                        let _e6510 = unpack2x16float(_e6489.x);
                        let _e6512 = unpack2x16float(_e6489.y);
                        let _e6514 = unpack2x16float(_e6489.z);
                        let _e6516 = unpack2x16float(_e6489.w);
                        let _e6518 = unpack2x16float(_e6492.x);
                        let _e6574 = ((((((((((vec3<f32>(_e6494.x, _e6494.y, _e6496.x) * 0.282095f) + (vec3<f32>(_e6496.y, _e6498.x, _e6498.y) * _e5852)) + (vec3<f32>(_e6500.x, _e6500.y, _e6502.x) * _e5853)) + (vec3<f32>(_e6502.y, _e6504.x, _e6504.y) * _e5854)) + (vec3<f32>(_e6506.x, _e6506.y, _e6508.x) * _e5856)) + (vec3<f32>(_e6508.y, _e6510.x, _e6510.y) * _e5858)) + (vec3<f32>(_e6512.x, _e6512.y, _e6514.x) * _e5862)) + (vec3<f32>(_e6514.y, _e6516.x, _e6516.y) * _e5863)) + (vec3<f32>(_e6518.x, _e6518.y, unpack2x16float(_e6492.y).x) * _e5867)) * _e6478);
                        let _e6581 = min((_e5849 + vec3<i32>(1i, 0i, 1i)), _e5868);
                        let _e6590 = (_e5819 + ((_e6581.x + (_e5845.x * (_e6581.y + (_e5845.y * _e6581.z)))) * 4i));
                        let _e6597 = ((((((vec3<f32>(_e6581) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5808) * _e5782) * 2f) - _e5782) - _e5781);
                        let _e6603 = (dot((_e6597 * inverseSqrt(max(dot(_e6597, _e6597), 0.0000000001f))), _e5823) + 1f);
                        let _e6609 = (_e6590 + 3i);
                        let _e6613 = global_6.member[_e6609][1u];
                        let _e6618 = (((_e6039 * _e5851.z) * ((0.25f * (_e6603 * _e6603)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6613).y > 0.5f)));
                        let _e6621 = global_6.member[_e6590];
                        let _e6625 = global_6.member[(_e6590 + 1i)];
                        let _e6629 = global_6.member[(_e6590 + 2i)];
                        let _e6632 = global_6.member[_e6609];
                        let _e6634 = unpack2x16float(_e6621.x);
                        let _e6636 = unpack2x16float(_e6621.y);
                        let _e6638 = unpack2x16float(_e6621.z);
                        let _e6640 = unpack2x16float(_e6621.w);
                        let _e6642 = unpack2x16float(_e6625.x);
                        let _e6644 = unpack2x16float(_e6625.y);
                        let _e6646 = unpack2x16float(_e6625.z);
                        let _e6648 = unpack2x16float(_e6625.w);
                        let _e6650 = unpack2x16float(_e6629.x);
                        let _e6652 = unpack2x16float(_e6629.y);
                        let _e6654 = unpack2x16float(_e6629.z);
                        let _e6656 = unpack2x16float(_e6629.w);
                        let _e6658 = unpack2x16float(_e6632.x);
                        let _e6714 = ((((((((((vec3<f32>(_e6634.x, _e6634.y, _e6636.x) * 0.282095f) + (vec3<f32>(_e6636.y, _e6638.x, _e6638.y) * _e5852)) + (vec3<f32>(_e6640.x, _e6640.y, _e6642.x) * _e5853)) + (vec3<f32>(_e6642.y, _e6644.x, _e6644.y) * _e5854)) + (vec3<f32>(_e6646.x, _e6646.y, _e6648.x) * _e5856)) + (vec3<f32>(_e6648.y, _e6650.x, _e6650.y) * _e5858)) + (vec3<f32>(_e6652.x, _e6652.y, _e6654.x) * _e5862)) + (vec3<f32>(_e6654.y, _e6656.x, _e6656.y) * _e5863)) + (vec3<f32>(_e6658.x, _e6658.y, unpack2x16float(_e6632.y).x) * _e5867)) * _e6618);
                        let _e6721 = min((_e5849 + vec3<i32>(0i, 1i, 1i)), _e5868);
                        let _e6730 = (_e5819 + ((_e6721.x + (_e5845.x * (_e6721.y + (_e5845.y * _e6721.z)))) * 4i));
                        let _e6737 = ((((((vec3<f32>(_e6721) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5808) * _e5782) * 2f) - _e5782) - _e5781);
                        let _e6743 = (dot((_e6737 * inverseSqrt(max(dot(_e6737, _e6737), 0.0000000001f))), _e5823) + 1f);
                        let _e6749 = (_e6730 + 3i);
                        let _e6753 = global_6.member[_e6749][1u];
                        let _e6758 = (((_e6181 * _e5851.z) * ((0.25f * (_e6743 * _e6743)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6753).y > 0.5f)));
                        let _e6761 = global_6.member[_e6730];
                        let _e6765 = global_6.member[(_e6730 + 1i)];
                        let _e6769 = global_6.member[(_e6730 + 2i)];
                        let _e6772 = global_6.member[_e6749];
                        let _e6774 = unpack2x16float(_e6761.x);
                        let _e6776 = unpack2x16float(_e6761.y);
                        let _e6778 = unpack2x16float(_e6761.z);
                        let _e6780 = unpack2x16float(_e6761.w);
                        let _e6782 = unpack2x16float(_e6765.x);
                        let _e6784 = unpack2x16float(_e6765.y);
                        let _e6786 = unpack2x16float(_e6765.z);
                        let _e6788 = unpack2x16float(_e6765.w);
                        let _e6790 = unpack2x16float(_e6769.x);
                        let _e6792 = unpack2x16float(_e6769.y);
                        let _e6794 = unpack2x16float(_e6769.z);
                        let _e6796 = unpack2x16float(_e6769.w);
                        let _e6798 = unpack2x16float(_e6772.x);
                        let _e6854 = ((((((((((vec3<f32>(_e6774.x, _e6774.y, _e6776.x) * 0.282095f) + (vec3<f32>(_e6776.y, _e6778.x, _e6778.y) * _e5852)) + (vec3<f32>(_e6780.x, _e6780.y, _e6782.x) * _e5853)) + (vec3<f32>(_e6782.y, _e6784.x, _e6784.y) * _e5854)) + (vec3<f32>(_e6786.x, _e6786.y, _e6788.x) * _e5856)) + (vec3<f32>(_e6788.y, _e6790.x, _e6790.y) * _e5858)) + (vec3<f32>(_e6792.x, _e6792.y, _e6794.x) * _e5862)) + (vec3<f32>(_e6794.y, _e6796.x, _e6796.y) * _e5863)) + (vec3<f32>(_e6798.x, _e6798.y, unpack2x16float(_e6772.y).x) * _e5867)) * _e6758);
                        let _e6861 = min((_e5849 + vec3<i32>(1i, 1i, 1i)), _e5868);
                        let _e6870 = (_e5819 + ((_e6861.x + (_e5845.x * (_e6861.y + (_e5845.y * _e6861.z)))) * 4i));
                        let _e6877 = ((((((vec3<f32>(_e6861) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5808) * _e5782) * 2f) - _e5782) - _e5781);
                        let _e6883 = (dot((_e6877 * inverseSqrt(max(dot(_e6877, _e6877), 0.0000000001f))), _e5823) + 1f);
                        let _e6889 = (_e6870 + 3i);
                        let _e6893 = global_6.member[_e6889][1u];
                        let _e6898 = (((_e6322 * _e5851.z) * ((0.25f * (_e6883 * _e6883)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6893).y > 0.5f)));
                        let _e6901 = global_6.member[_e6870];
                        let _e6905 = global_6.member[(_e6870 + 1i)];
                        let _e6909 = global_6.member[(_e6870 + 2i)];
                        let _e6912 = global_6.member[_e6889];
                        let _e6914 = unpack2x16float(_e6901.x);
                        let _e6916 = unpack2x16float(_e6901.y);
                        let _e6918 = unpack2x16float(_e6901.z);
                        let _e6920 = unpack2x16float(_e6901.w);
                        let _e6922 = unpack2x16float(_e6905.x);
                        let _e6924 = unpack2x16float(_e6905.y);
                        let _e6926 = unpack2x16float(_e6905.z);
                        let _e6928 = unpack2x16float(_e6905.w);
                        let _e6930 = unpack2x16float(_e6909.x);
                        let _e6932 = unpack2x16float(_e6909.y);
                        let _e6934 = unpack2x16float(_e6909.z);
                        let _e6936 = unpack2x16float(_e6909.w);
                        let _e6938 = unpack2x16float(_e6912.x);
                        let _e6994 = ((((((((((vec3<f32>(_e6914.x, _e6914.y, _e6916.x) * 0.282095f) + (vec3<f32>(_e6916.y, _e6918.x, _e6918.y) * _e5852)) + (vec3<f32>(_e6920.x, _e6920.y, _e6922.x) * _e5853)) + (vec3<f32>(_e6922.y, _e6924.x, _e6924.y) * _e5854)) + (vec3<f32>(_e6926.x, _e6926.y, _e6928.x) * _e5856)) + (vec3<f32>(_e6928.y, _e6930.x, _e6930.y) * _e5858)) + (vec3<f32>(_e6932.x, _e6932.y, _e6934.x) * _e5862)) + (vec3<f32>(_e6934.y, _e6936.x, _e6936.y) * _e5863)) + (vec3<f32>(_e6938.x, _e6938.y, unpack2x16float(_e6912.y).x) * _e5867)) * _e6898);
                        let _e6999 = (((((((vec4<f32>(_e6009.x, _e6009.y, _e6009.z, _e5913) + vec4<f32>(_e6150.x, _e6150.y, _e6150.z, _e6054)) + vec4<f32>(_e6292.x, _e6292.y, _e6292.z, _e6196)) + vec4<f32>(_e6433.x, _e6433.y, _e6433.z, _e6337)) + vec4<f32>(_e6574.x, _e6574.y, _e6574.z, _e6478)) + vec4<f32>(_e6714.x, _e6714.y, _e6714.z, _e6618)) + vec4<f32>(_e6854.x, _e6854.y, _e6854.z, _e6758)) + vec4<f32>(_e6994.x, _e6994.y, _e6994.z, _e6898));
                        phi_31355_ = _e5744;
                        if (_e6999.w > 0.00001f) {
                            phi_31355_ = mix(_e5744, ((max(_e6999.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6999.w)) * _e5813.z), vec3(_e5801));
                        }
                        let _e7011 = phi_31355_;
                        phi_31354_ = _e7011;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7013 = phi_31354_;
                        phi_29846_ = _e7013;
                        phi_29845_ = (_e5746 + 1i);
                    }
                }
                let _e10608 = local_120;
                phi_29847_ = _e10608;
            } else {
                phi_29847_ = _e5595;
            }
            let _e7016 = phi_29847_;
            phi_30075_ = _e5719;
            if (_e5734 > 0.5f) {
                if _e5362 {
                    let _e7019 = reflect(-(_e2032), _e5289);
                    let _e7021 = global.member_29;
                    let _e7040 = vec2<f32>(((atan2(((_e7021.z * _e7019.x) - (_e7021.w * _e7019.z)), -(((_e7021.w * _e7019.x) + (_e7021.z * _e7019.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e7019.y, -1f, 1f)) * 0.31830987f));
                    let _e7041 = (_e5262 * 5f);
                    let _e7043 = min(i32(_e7041), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7045 = local_9[_e7043];
                    let _e7049 = ((_e7040 * vec2<f32>(_e7045.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7050 = floor(_e7049);
                    let _e7051 = (_e7049 - _e7050);
                    let _e7053 = i32(_e7050.x);
                    let _e7055 = i32(_e7050.y);
                    phi_29870_ = _e7053;
                    if (_e7053 < 0i) {
                        phi_29870_ = (_e7053 + _e7045.z);
                    }
                    let _e7060 = phi_29870_;
                    phi_29871_ = _e7060;
                    if (_e7060 >= _e7045.z) {
                        phi_29871_ = (_e7060 - _e7045.z);
                    }
                    let _e7065 = phi_29871_;
                    let _e7066 = (_e7065 + 1i);
                    let _e7068 = select(_e7066, 0i, (_e7066 == _e7045.z));
                    let _e7072 = min((_e7055 + 1i), (_e7045.w - 1i));
                    let _e7073 = max(_e7055, 0i);
                    let _e7074 = _e7045.xy;
                    let _e7077 = textureLoad(global_11, (_e7074 + vec2<i32>(_e7065, _e7073)), 0i);
                    let _e7081 = textureLoad(global_11, (_e7074 + vec2<i32>(_e7068, _e7073)), 0i);
                    let _e7085 = textureLoad(global_11, (_e7074 + vec2<i32>(_e7065, _e7072)), 0i);
                    let _e7089 = textureLoad(global_11, (_e7074 + vec2<i32>(_e7068, _e7072)), 0i);
                    let _e7092 = vec3(_e7051.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7100 = local_10[(_e7043 + 1i)];
                    let _e7104 = ((_e7040 * vec2<f32>(_e7100.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7105 = floor(_e7104);
                    let _e7106 = (_e7104 - _e7105);
                    let _e7108 = i32(_e7105.x);
                    let _e7110 = i32(_e7105.y);
                    phi_29877_ = _e7108;
                    if (_e7108 < 0i) {
                        phi_29877_ = (_e7108 + _e7100.z);
                    }
                    let _e7115 = phi_29877_;
                    phi_29878_ = _e7115;
                    if (_e7115 >= _e7100.z) {
                        phi_29878_ = (_e7115 - _e7100.z);
                    }
                    let _e7120 = phi_29878_;
                    let _e7121 = (_e7120 + 1i);
                    let _e7123 = select(_e7121, 0i, (_e7121 == _e7100.z));
                    let _e7127 = min((_e7110 + 1i), (_e7100.w - 1i));
                    let _e7128 = max(_e7110, 0i);
                    let _e7129 = _e7100.xy;
                    let _e7132 = textureLoad(global_11, (_e7129 + vec2<i32>(_e7120, _e7128)), 0i);
                    let _e7136 = textureLoad(global_11, (_e7129 + vec2<i32>(_e7123, _e7128)), 0i);
                    let _e7140 = textureLoad(global_11, (_e7129 + vec2<i32>(_e7120, _e7127)), 0i);
                    let _e7144 = textureLoad(global_11, (_e7129 + vec2<i32>(_e7123, _e7127)), 0i);
                    let _e7147 = vec3(_e7106.x);
                    let _e7159 = global.member_29[1u];
                    phi_29884_ = (mix(mix(mix(_e7077.xyz, _e7081.xyz, _e7092), mix(_e7085.xyz, _e7089.xyz, _e7092), vec3(_e7051.y)), mix(mix(_e7132.xyz, _e7136.xyz, _e7147), mix(_e7140.xyz, _e7144.xyz, _e7147), vec3(_e7106.y)), vec3((_e7041 - f32(_e7043)))) * _e7159);
                } else {
                    let _e7164 = global.member_9;
                    let _e7167 = global.member_8;
                    let _e7176 = global.member_8[3u];
                    phi_29884_ = mix((mix(_e7164.xyz, _e7167.xyz, vec3(((reflect(-(_e2032), _e5289).y * 0.5f) + 0.5f))) * _e7176), _e5595, vec3(_e5262));
                }
                let _e7181 = phi_29884_;
                let _e7183 = reflect(-(_e2032), _e5289);
                phi_29966_ = vec3<f32>(0f, 0f, 0f);
                phi_29900_ = 0f;
                phi_29899_ = 0i;
                loop {
                    let _e7186 = phi_29966_;
                    let _e7188 = phi_29900_;
                    let _e7190 = phi_29899_;
                    local_76 = _e7188;
                    local_77 = _e7186;
                    if (_e7190 < i32(_e5734)) {
                        if (_e7188 > 0.999f) {
                            break;
                        }
                        let _e7193 = (_e7190 * 8i);
                        let _e7196 = global_6.member[_e7193];
                        let _e7197 = bitcast<vec4<f32>>(_e7196);
                        let _e7201 = global_6.member[(_e7193 + 1i)];
                        let _e7202 = bitcast<vec4<f32>>(_e7201);
                        let _e7206 = global_6.member[(_e7193 + 2i)];
                        let _e7207 = bitcast<vec4<f32>>(_e7206);
                        let _e7208 = _e7197.xyz;
                        let _e7212 = _e7202.xyz;
                        let _e7216 = _e7207.xyz;
                        let _e7220 = vec3<f32>((dot(_e7208, _e2030) + _e7197.w), (dot(_e7212, _e2030) + _e7202.w), (dot(_e7216, _e2030) + _e7207.w));
                        let _e7224 = global_6.member[(_e7193 + 3i)];
                        let _e7225 = bitcast<vec4<f32>>(_e7224);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7230 = (_e7225.xyz - abs(_e7220));
                                let _e7235 = min(_e7230.x, min(_e7230.y, _e7230.z));
                                if (_e7235 <= 0f) {
                                    phi_29901_ = 0f;
                                    break;
                                }
                                if (_e7225.w <= 0f) {
                                    phi_29901_ = 1f;
                                    break;
                                }
                                let _e7239 = min((_e7235 / _e7225.w), 1f);
                                phi_29901_ = ((_e7239 * _e7239) * (3f - (2f * _e7239)));
                                break;
                            }
                        }
                        let _e7245 = phi_29901_;
                        if (_e7245 <= 0f) {
                            phi_31369_ = _e7186;
                            phi_31368_ = _e7188;
                            continue;
                        }
                        let _e7250 = global_6.member[(_e7193 + 4i)];
                        let _e7251 = bitcast<vec4<f32>>(_e7250);
                        let _e7255 = global_6.member[(_e7193 + 5i)];
                        let _e7256 = bitcast<vec4<f32>>(_e7255);
                        let _e7260 = vec3<f32>(dot(_e7208, _e7183), dot(_e7212, _e7183), dot(_e7216, _e7183));
                        if (_e7251.w > 0.5f) {
                            let _e7263 = _e7251.xyz;
                            let _e7265 = -(_e7263);
                            let _e7266 = clamp(_e7220, _e7265, _e7263);
                            let _e7270 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7260));
                            let _e7274 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7265, _e7263, step(vec3<f32>(0f, 0f, 0f), _e7260)) - _e7266) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7260, _e7270)), _e7270);
                            let _e7283 = ((_e7266 + (_e7260 * max(min(_e7274.x, min(_e7274.y, _e7274.z)), 0f))) - _e7256.xyz);
                            if (dot(_e7283, _e7283) > 0.000000000001f) {
                                phi_29902_ = normalize(_e7283);
                            } else {
                                phi_29902_ = _e7260;
                            }
                            let _e7288 = phi_29902_;
                            phi_29903_ = _e7288;
                        } else {
                            phi_29903_ = _e7260;
                        }
                        let _e7290 = phi_29903_;
                        let _e7295 = global_6.member[(_e7193 + 6i)][0u];
                        let _e7296 = bitcast<i32>(_e7295);
                        let _e7307 = vec2<f32>(((atan2(_e7290.x, -(_e7290.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7290.y, -1f, 1f)) * 0.31830987f));
                        let _e7308 = (_e5262 * 5f);
                        let _e7310 = min(i32(_e7308), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7312 = local_8[_e7310];
                        let _e7314 = (_e7296 + _e7312.x);
                        let _e7318 = ((_e7307 * vec2<f32>(_e7312.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7319 = floor(_e7318);
                        let _e7320 = (_e7318 - _e7319);
                        let _e7322 = i32(_e7319.x);
                        let _e7324 = i32(_e7319.y);
                        phi_29904_ = _e7322;
                        if (_e7322 < 0i) {
                            phi_29904_ = (_e7322 + _e7312.y);
                        }
                        let _e7329 = phi_29904_;
                        phi_29905_ = _e7329;
                        if (_e7329 >= _e7312.y) {
                            phi_29905_ = (_e7329 - _e7312.y);
                        }
                        let _e7334 = phi_29905_;
                        let _e7335 = (_e7334 + 1i);
                        let _e7337 = select(_e7335, 0i, (_e7335 == _e7312.y));
                        let _e7344 = (_e7314 + (max(_e7324, 0i) * _e7312.y));
                        let _e7345 = (_e7344 + _e7334);
                        let _e7350 = global_6.member[(_e7345 >> bitcast<u32>(1i))];
                        if ((_e7345 & 1i) == 0i) {
                            phi_29911_ = _e7350.xy;
                        } else {
                            phi_29911_ = _e7350.zw;
                        }
                        let _e7356 = phi_29911_;
                        let _e7358 = unpack2x16float(_e7356.x);
                        let _e7365 = (_e7344 + _e7337);
                        let _e7370 = global_6.member[(_e7365 >> bitcast<u32>(1i))];
                        if ((_e7365 & 1i) == 0i) {
                            phi_29913_ = _e7370.xy;
                        } else {
                            phi_29913_ = _e7370.zw;
                        }
                        let _e7376 = phi_29913_;
                        let _e7378 = unpack2x16float(_e7376.x);
                        let _e7386 = (_e7314 + (min((_e7324 + 1i), (_e7312.z - 1i)) * _e7312.y));
                        let _e7387 = (_e7386 + _e7334);
                        let _e7392 = global_6.member[(_e7387 >> bitcast<u32>(1i))];
                        if ((_e7387 & 1i) == 0i) {
                            phi_29916_ = _e7392.xy;
                        } else {
                            phi_29916_ = _e7392.zw;
                        }
                        let _e7398 = phi_29916_;
                        let _e7400 = unpack2x16float(_e7398.x);
                        let _e7407 = (_e7386 + _e7337);
                        let _e7412 = global_6.member[(_e7407 >> bitcast<u32>(1i))];
                        if ((_e7407 & 1i) == 0i) {
                            phi_29917_ = _e7412.xy;
                        } else {
                            phi_29917_ = _e7412.zw;
                        }
                        let _e7418 = phi_29917_;
                        let _e7420 = unpack2x16float(_e7418.x);
                        let _e7428 = vec3(_e7320.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7436 = local_7[(_e7310 + 1i)];
                        let _e7438 = (_e7296 + _e7436.x);
                        let _e7442 = ((_e7307 * vec2<f32>(_e7436.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7443 = floor(_e7442);
                        let _e7444 = (_e7442 - _e7443);
                        let _e7446 = i32(_e7443.x);
                        let _e7448 = i32(_e7443.y);
                        phi_29918_ = _e7446;
                        if (_e7446 < 0i) {
                            phi_29918_ = (_e7446 + _e7436.y);
                        }
                        let _e7453 = phi_29918_;
                        phi_29919_ = _e7453;
                        if (_e7453 >= _e7436.y) {
                            phi_29919_ = (_e7453 - _e7436.y);
                        }
                        let _e7458 = phi_29919_;
                        let _e7459 = (_e7458 + 1i);
                        let _e7461 = select(_e7459, 0i, (_e7459 == _e7436.y));
                        let _e7468 = (_e7438 + (max(_e7448, 0i) * _e7436.y));
                        let _e7469 = (_e7468 + _e7458);
                        let _e7474 = global_6.member[(_e7469 >> bitcast<u32>(1i))];
                        if ((_e7469 & 1i) == 0i) {
                            phi_29925_ = _e7474.xy;
                        } else {
                            phi_29925_ = _e7474.zw;
                        }
                        let _e7480 = phi_29925_;
                        let _e7482 = unpack2x16float(_e7480.x);
                        let _e7489 = (_e7468 + _e7461);
                        let _e7494 = global_6.member[(_e7489 >> bitcast<u32>(1i))];
                        if ((_e7489 & 1i) == 0i) {
                            phi_29927_ = _e7494.xy;
                        } else {
                            phi_29927_ = _e7494.zw;
                        }
                        let _e7500 = phi_29927_;
                        let _e7502 = unpack2x16float(_e7500.x);
                        let _e7510 = (_e7438 + (min((_e7448 + 1i), (_e7436.z - 1i)) * _e7436.y));
                        let _e7511 = (_e7510 + _e7458);
                        let _e7516 = global_6.member[(_e7511 >> bitcast<u32>(1i))];
                        if ((_e7511 & 1i) == 0i) {
                            phi_29930_ = _e7516.xy;
                        } else {
                            phi_29930_ = _e7516.zw;
                        }
                        let _e7522 = phi_29930_;
                        let _e7524 = unpack2x16float(_e7522.x);
                        let _e7531 = (_e7510 + _e7461);
                        let _e7536 = global_6.member[(_e7531 >> bitcast<u32>(1i))];
                        if ((_e7531 & 1i) == 0i) {
                            phi_29931_ = _e7536.xy;
                        } else {
                            phi_29931_ = _e7536.zw;
                        }
                        let _e7542 = phi_29931_;
                        let _e7544 = unpack2x16float(_e7542.x);
                        let _e7552 = vec3(_e7444.x);
                        let _e7565 = (_e7245 * (1f - _e7188));
                        phi_31369_ = (_e7186 + ((mix(mix(mix(vec3<f32>(_e7358.x, _e7358.y, unpack2x16float(_e7356.y).x), vec3<f32>(_e7378.x, _e7378.y, unpack2x16float(_e7376.y).x), _e7428), mix(vec3<f32>(_e7400.x, _e7400.y, unpack2x16float(_e7398.y).x), vec3<f32>(_e7420.x, _e7420.y, unpack2x16float(_e7418.y).x), _e7428), vec3(_e7320.y)), mix(mix(vec3<f32>(_e7482.x, _e7482.y, unpack2x16float(_e7480.y).x), vec3<f32>(_e7502.x, _e7502.y, unpack2x16float(_e7500.y).x), _e7552), mix(vec3<f32>(_e7524.x, _e7524.y, unpack2x16float(_e7522.y).x), vec3<f32>(_e7544.x, _e7544.y, unpack2x16float(_e7542.y).x), _e7552), vec3(_e7444.y)), vec3((_e7308 - f32(_e7310)))) * _e7256.w) * _e7565));
                        phi_31368_ = (_e7188 + _e7565);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7570 = phi_31369_;
                        let _e7572 = phi_31368_;
                        phi_29966_ = _e7570;
                        phi_29900_ = _e7572;
                        phi_29899_ = (_e7190 + 1i);
                    }
                }
                let _e7575 = local_76;
                let _e7579 = local_77;
                let _e7580 = (_e7579 + (_e7181 * (1f - _e7575)));
                phi_6702_ = _e2825;
                if _e2825 {
                    let _e7583 = global.member_33[2u];
                    phi_6702_ = (_e7583 > 0.5f);
                }
                let _e7586 = phi_6702_;
                phi_30076_ = _e7580;
                if _e7586 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7589 = global.member_31;
                            let _e7590 = _e7589.xyz;
                            let _e7593 = global.member_33[0u];
                            let _e7598 = global.member_31[3u];
                            let _e7607 = global.member_32[1u];
                            let _e7613 = global.member_32[0u];
                            let _e7616 = (((_e7613 * (1f - smoothstep((_e7593 * 0.5f), _e7593, abs((dot(_e7590, _e2030) - _e7598))))) * smoothstep(0.5f, 0.9f, dot(_e2037, _e7590))) * (1f - smoothstep((_e7607 * 0.5f), _e7607, _e5262)));
                            if (_e7616 <= 0f) {
                                phi_30042_ = _e7580;
                                break;
                            }
                            let _e7623 = global.member_32[3u];
                            let _e7625 = (_e2030 + ((_e2022 - (_e7590 * dot(_e2022, _e7590))) * _e7623));
                            let _e7627 = global.member_30;
                            let _e7632 = (_e7627 * vec4<f32>(_e7625.x, _e7625.y, _e7625.z, 1f));
                            let _e7644 = global.member_32[2u];
                            phi_30041_ = 0f;
                            phi_30040_ = vec3<f32>(0f, 0f, 0f);
                            phi_30039_ = 0i;
                            loop {
                                let _e7647 = phi_30041_;
                                let _e7649 = phi_30040_;
                                let _e7651 = phi_30039_;
                                local_78 = _e7649;
                                local_79 = _e7647;
                                if (_e7651 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7653 = f32(_e7651);
                                    let _e7658 = (_e7653 * 2.3999631f);
                                    let _e7662 = global.member_33[1u];
                                    let _e7667 = ((((vec2<f32>(_e7632.x, -(_e7632.y)) / vec2(_e7632.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e7658) * _e7662), sin(_e7658)) * (sqrt(((_e7653 + 0.5f) * 0.083333336f)) * (_e7644 * _e5262))));
                                    let _e7669 = min(_e7667, (vec2<f32>(1f, 1f) - _e7667));
                                    let _e7673 = smoothstep(0f, 0.04f, min(_e7669.x, _e7669.y));
                                    let _e7675 = textureSampleLevel(global_27, global_12, clamp(_e7667, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e7676 = _e7675.xyz;
                                    phi_30041_ = (_e7647 + (_e7675.w * _e7673));
                                    phi_30040_ = (_e7649 + ((_e7676 / (vec3<f32>(1f, 1f, 1f) - min(_e7676, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e7673));
                                    phi_30039_ = (_e7651 + 1i);
                                }
                            }
                            let _e7687 = local_78;
                            let _e7690 = local_79;
                            phi_30042_ = mix(_e7580, ((_e7687 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e7580 * (1f - (_e7690 * 0.083333336f)))), vec3(_e7616));
                            break;
                        }
                    }
                    let _e7698 = phi_30042_;
                    phi_30076_ = _e7698;
                }
                let _e7700 = phi_30076_;
                phi_30075_ = _e7700;
            }
            let _e7702 = phi_30075_;
            phi_30389_ = (_e5731 + (((_e5726 * (_e7016 - _e5595)) + (_e5724 * (_e7702 - _e5719))) * _e2911));
            phi_30334_ = _e7702;
            phi_30281_ = _e7016;
        }
        let _e7711 = phi_30389_;
        let _e7713 = phi_30334_;
        let _e7715 = phi_30281_;
        switch bitcast<i32>(0u) {
            default: {
                let _e7719 = global.member_35[0u];
                if (_e7719 < 0.5f) {
                    phi_30270_ = 1f;
                    phi_30260_ = vec3<f32>(0f, 1f, 0f);
                    phi_30251_ = vec3<f32>(0f, 0f, 0f);
                    phi_30242_ = 1f;
                    phi_30234_ = vec3<f32>(0f, 0f, 0f);
                    phi_30227_ = vec3<f32>(0f, 0f, 0f);
                    phi_30220_ = vec2<f32>(0f, 0f);
                    phi_30219_ = false;
                    break;
                }
                let _e7721 = i32(_e7719);
                let _e7724 = global.member_35[1u];
                let _e7725 = i32(_e7724);
                let _e7726 = (_e7721 * _e7725);
                let _e7729 = global.member_35[3u];
                let _e7731 = i32((_e7729 + 0.5f));
                let _e7732 = global_3;
                let _e7738 = global.member_35[2u];
                let _e7742 = f32((1i << bitcast<u32>(i32(_e7738))));
                let _e7744 = (vec2<f32>(vec2<i32>(_e7732.xy)) / vec2(_e7742));
                let _e7746 = vec2<i32>(floor(_e7744));
                let _e7748 = (_e7744 - vec2<f32>(_e7746));
                let _e7749 = length(_e2031);
                let _e7752 = fwidth(_e7749);
                phi_30194_ = vec3<f32>(0f, 0f, 0f);
                phi_30189_ = vec3<f32>(0f, 0f, 0f);
                phi_30187_ = vec2<f32>(0f, 0f);
                phi_30185_ = 0f;
                phi_30182_ = vec3<f32>(0f, 0f, 0f);
                phi_30180_ = vec3<f32>(0f, 0f, 0f);
                phi_30179_ = 0f;
                phi_30178_ = 0f;
                phi_30177_ = 0i;
                loop {
                    let _e7757 = phi_30194_;
                    let _e7759 = phi_30189_;
                    let _e7761 = phi_30187_;
                    let _e7763 = phi_30185_;
                    let _e7765 = phi_30182_;
                    let _e7767 = phi_30180_;
                    let _e7769 = phi_30179_;
                    let _e7771 = phi_30178_;
                    let _e7773 = phi_30177_;
                    local_80 = _e7771;
                    local_81 = _e7771;
                    local_82 = _e7769;
                    local_83 = _e7767;
                    local_84 = _e7767;
                    local_85 = _e7767;
                    local_86 = _e7771;
                    local_87 = _e7771;
                    local_88 = _e7771;
                    local_89 = _e7765;
                    local_90 = _e7763;
                    local_91 = _e7771;
                    local_92 = _e7761;
                    local_93 = _e7759;
                    local_94 = _e7761;
                    local_95 = _e7757;
                    local_96 = _e7771;
                    local_97 = _e7771;
                    local_98 = _e7761;
                    if (_e7773 < 4i) {
                        let _e7778 = vec2<i32>((_e7773 & 1i), (_e7773 >> bitcast<u32>(1i)));
                        let _e7783 = min((_e7746 + _e7778), vec2<i32>((_e7721 - 1i), (_e7725 - 1i)));
                        let _e7787 = ((_e7783.y * _e7721) + _e7783.x);
                        let _e7790 = global_5.member[_e7787];
                        if (abs((bitcast<f32>((_e7790 & 4294967040u)) - _e7749)) > (((0.01f * _e7749) + 0.01f) + ((1.5f * _e7752) * _e7742))) {
                            phi_31403_ = _e7757;
                            phi_31401_ = _e7759;
                            phi_31399_ = _e7761;
                            phi_31396_ = _e7763;
                            phi_31393_ = _e7765;
                            phi_31389_ = _e7767;
                            phi_31384_ = _e7769;
                            phi_31379_ = _e7771;
                            continue;
                        }
                        let _e7798 = mix((vec2<f32>(1f, 1f) - _e7748), _e7748, vec2<f32>(_e7778));
                        let _e7802 = max((_e7798.x * _e7798.y), 0.01f);
                        phi_31392_ = _e7767;
                        if ((_e7731 & 1i) != 0i) {
                            let _e7813 = global_5.member[(_e7726 + _e7787)];
                            let _e7814 = unpack2x16snorm(_e7813);
                            let _e7820 = ((1f - abs(_e7814.x)) - abs(_e7814.y));
                            let _e7821 = vec3<f32>(_e7814.x, _e7814.y, _e7820);
                            phi_30199_ = _e7821;
                            if (_e7820 < 0f) {
                                let _e7831 = ((vec2<f32>(1f, 1f) - abs(_e7821.yx)) * vec2<f32>(select(-1f, 1f, (_e7814.x >= 0f)), select(-1f, 1f, (_e7814.y >= 0f))));
                                let _e7836 = vec3<f32>(_e7831.x, _e7821.y, _e7821.z);
                                phi_30199_ = vec3<f32>(_e7836.x, _e7831.y, _e7836.z);
                            }
                            let _e7843 = phi_30199_;
                            phi_31392_ = (_e7767 + (normalize(_e7843) * _e7802));
                        }
                        let _e7848 = phi_31392_;
                        phi_31398_ = _e7763;
                        phi_31395_ = _e7765;
                        if ((_e7731 & 2i) != 0i) {
                            let _e7855 = global_5.member[((2i * _e7726) + _e7787)];
                            let _e7880 = global_5.member[((3i * _e7726) + _e7787)];
                            phi_31398_ = (_e7763 + (_e7802 * bitcast<f32>(_e7880)));
                            phi_31395_ = (_e7765 + ((vec3<f32>(f32((_e7855 & 511u)), f32(((_e7855 >> bitcast<u32>(9i)) & 511u)), f32(((_e7855 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7855 >> bitcast<u32>(27i))) - 24i)))) * _e7802));
                        }
                        let _e7885 = phi_31398_;
                        let _e7887 = phi_31395_;
                        phi_31404_ = _e7757;
                        phi_31402_ = _e7759;
                        phi_31400_ = _e7761;
                        if ((_e7731 & 4i) != 0i) {
                            let _e7894 = global_5.member[((5i * _e7726) + _e7787)];
                            let _e7895 = unpack2x16float(_e7894);
                            let _e7902 = global_5.member[((4i * _e7726) + _e7787)];
                            let _e7929 = global_5.member[((6i * _e7726) + _e7787)];
                            phi_31404_ = (_e7757 + ((vec3<f32>(f32((_e7929 & 511u)), f32(((_e7929 >> bitcast<u32>(9i)) & 511u)), f32(((_e7929 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7929 >> bitcast<u32>(27i))) - 24i)))) * (_e7802 * _e7895.y)));
                            phi_31402_ = (_e7759 + ((vec3<f32>(f32((_e7902 & 511u)), f32(((_e7902 >> bitcast<u32>(9i)) & 511u)), f32(((_e7902 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7902 >> bitcast<u32>(27i))) - 24i)))) * (_e7802 * _e7895.x)));
                            phi_31400_ = (_e7761 + (_e7895 * _e7802));
                        }
                        let _e7953 = phi_31404_;
                        let _e7955 = phi_31402_;
                        let _e7957 = phi_31400_;
                        phi_31403_ = _e7953;
                        phi_31401_ = _e7955;
                        phi_31399_ = _e7957;
                        phi_31396_ = _e7885;
                        phi_31393_ = _e7887;
                        phi_31389_ = _e7848;
                        phi_31384_ = (_e7769 + (_e7802 * f32((_e7790 & 255u))));
                        phi_31379_ = (_e7771 + _e7802);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7959 = phi_31403_;
                        let _e7961 = phi_31401_;
                        let _e7963 = phi_31399_;
                        let _e7965 = phi_31396_;
                        let _e7967 = phi_31393_;
                        let _e7969 = phi_31389_;
                        let _e7971 = phi_31384_;
                        let _e7973 = phi_31379_;
                        phi_30194_ = _e7959;
                        phi_30189_ = _e7961;
                        phi_30187_ = _e7963;
                        phi_30185_ = _e7965;
                        phi_30182_ = _e7967;
                        phi_30180_ = _e7969;
                        phi_30179_ = _e7971;
                        phi_30178_ = _e7973;
                        phi_30177_ = (_e7773 + 1i);
                    }
                }
                let _e7976 = local_80;
                if (_e7976 < 0.0001f) {
                    phi_30270_ = 1f;
                    phi_30260_ = vec3<f32>(0f, 1f, 0f);
                    phi_30251_ = vec3<f32>(0f, 0f, 0f);
                    phi_30242_ = 1f;
                    phi_30234_ = vec3<f32>(0f, 0f, 0f);
                    phi_30227_ = vec3<f32>(0f, 0f, 0f);
                    phi_30220_ = vec2<f32>(0f, 0f);
                    phi_30219_ = false;
                    break;
                }
                let _e7979 = local_81;
                let _e7982 = local_82;
                let _e7985 = local_83;
                let _e7987 = local_84;
                phi_30269_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e7985, _e7987) > 0.00000001f) {
                    let _e7991 = local_85;
                    phi_30269_ = normalize(_e7991);
                }
                let _e7994 = phi_30269_;
                let _e7996 = local_86;
                let _e7998 = local_87;
                let _e8000 = local_88;
                let _e8003 = local_89;
                let _e8006 = local_90;
                let _e8008 = local_91;
                let _e8011 = local_92;
                if (_e8011.x > 0.00001f) {
                    let _e8016 = local_93;
                    phi_30190_ = (_e8016 / vec3(_e8011.x));
                } else {
                    phi_30190_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8019 = phi_30190_;
                let _e8021 = local_94;
                if (_e8021.y > 0.00001f) {
                    let _e8026 = local_95;
                    phi_30195_ = (_e8026 / vec3(_e8021.y));
                } else {
                    phi_30195_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8029 = phi_30195_;
                let _e8031 = local_96;
                let _e8033 = local_97;
                let _e8036 = local_98;
                phi_30270_ = (_e7982 / (255f * _e7979));
                phi_30260_ = _e7994;
                phi_30251_ = (_e8003 / vec3<f32>(_e7996, _e7998, _e8000));
                phi_30242_ = (_e8006 / _e8008);
                phi_30234_ = _e8019;
                phi_30227_ = _e8029;
                phi_30220_ = (_e8036 / vec2<f32>(_e8031, _e8033));
                phi_30219_ = true;
                break;
            }
        }
        let _e8039 = phi_30270_;
        let _e8041 = phi_30260_;
        let _e8043 = phi_30251_;
        let _e8045 = phi_30242_;
        let _e8047 = phi_30234_;
        let _e8049 = phi_30227_;
        let _e8051 = phi_30220_;
        let _e8053 = phi_30219_;
        phi_30586_ = _e7711;
        if _e8053 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8057 = global.member_35[3u];
                    let _e8059 = i32((_e8057 + 0.5f));
                    let _e8061 = ((_e8059 & 1i) != 0i);
                    local_99 = _e8061;
                    local_100 = _e8059;
                    if _e8061 {
                        phi_30291_ = max(vec3(_e8039), (((((((_e5269 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e8039) + ((_e5269 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e8039) + ((_e5269 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e8039));
                    } else {
                        phi_30291_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e8076 = phi_30291_;
                    let _e8077 = (_e7715 * _e8076);
                    if ((_e8059 & 2i) == 0i) {
                        phi_30292_ = _e8077;
                        break;
                    }
                    let _e8084 = global.member_36[1u];
                    phi_30292_ = mix(_e8077, (_e8043 + (_e8077 * _e8045)), vec3(_e8084));
                    break;
                }
            }
            let _e8088 = phi_30292_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e8093 = local_99;
                    phi_30361_ = _e7713;
                    if _e8093 {
                        let _e8096 = sqrt(clamp((1f - _e8039), 0f, 1f));
                        phi_30361_ = (_e7713 * smoothstep(((_e8096 - 0.2f) - _e5262), _e8096, dot(_e8041, reflect(-(_e2032), _e5289))));
                    }
                    let _e8103 = phi_30361_;
                    let _e8105 = local_100;
                    if ((_e8105 & 4i) == 0i) {
                        phi_30362_ = _e8103;
                        break;
                    }
                    let _e8110 = global.member_36[3u];
                    let _e8111 = max(_e8110, 0.01f);
                    let _e8114 = clamp((_e5262 / (0.5f * _e8111)), 0f, 1f);
                    let _e8126 = global.member_36[2u];
                    phi_30362_ = mix(_e8103, mix(_e8047, _e8049, vec3(_e8114)), vec3(clamp(((mix(_e8051.x, _e8051.y, _e8114) * (1f - smoothstep((0.6f * _e8111), _e8111, _e5262))) * _e8126), 0f, 1f)));
                    break;
                }
            }
            let _e8132 = phi_30362_;
            phi_30586_ = (_e7711 + (((_e5726 * (_e8088 - _e7715)) + (_e5724 * (_e8132 - _e7713))) * _e2911));
        }
        let _e8141 = phi_30586_;
        let _e8144 = global.member_13[3u];
        phi_30809_ = _e8141;
        if (_e8144 > 0.5f) {
            let _e8147 = global.member_11;
            let _e8152 = global.member_11[3u];
            let _e8154 = global_3;
            let _e8155 = _e8154.xy;
            let _e8157 = global.member_12;
            let _e8162 = global.member_13;
            let _e8165 = clamp(floor((_e8155 * _e8157.xy)), vec2<f32>(0f, 0f), (_e8162.xy - vec2<f32>(1f, 1f)));
            let _e8170 = global.member_12[2u];
            let _e8174 = global.member_12[3u];
            let _e8179 = global.member_13[2u];
            let _e8184 = global.member_13[1u];
            let _e8190 = global.member_13[0u];
            let _e8194 = u32(((((clamp(floor(((log2(max((dot(_e8147.xyz, _e2030) + _e8152), 0.000001f)) * _e8170) + _e8174)), 0f, (_e8179 - 1f)) * _e8184) + _e8165.y) * _e8190) + _e8165.x));
            let _e8201 = global_25.member[(_e8194 >> bitcast<u32>(2i))][(_e8194 & 3u)];
            let _e8202 = (_e8201 & 65535u);
            phi_30585_ = _e8141;
            phi_30399_ = _e8202;
            loop {
                let _e8206 = phi_30585_;
                let _e8208 = phi_30399_;
                local_124 = _e8206;
                if (_e8208 < (_e8202 + (_e8201 >> bitcast<u32>(16i)))) {
                    let _e8211 = (_e8208 / 3u);
                    let _e8218 = global_26.member[(_e8211 >> bitcast<u32>(2i))][(_e8211 & 3u)];
                    let _e8224 = ((_e8218 >> bitcast<u32>(((_e8208 - (_e8211 * 3u)) * 10u))) & 1023u);
                    let _e8227 = global_22.member[_e8224];
                    let _e8229 = (_e8227.xyz - _e2030);
                    let _e8230 = dot(_e8229, _e8229);
                    let _e8232 = (_e8230 * _e8227.w);
                    let _e8235 = clamp((1f - (_e8232 * _e8232)), 0f, 1f);
                    let _e8238 = (_e8229 * inverseSqrt(max(_e8230, 0.00000001f)));
                    let _e8241 = global_23.member[_e8224];
                    let _e8244 = global_24.member[_e8224];
                    let _e8252 = clamp(((dot(-(_e8238), _e8244.xyz) * _e8241.w) + _e8244.w), 0f, 1f);
                    let _e8259 = (_e8241.xyz * ((((_e8235 * _e8235) * _e8252) * _e8252) / max(_e8230, 0.0001f)));
                    phi_30583_ = _e8259;
                    if _e2040 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e8263 = global.member_21[2u];
                                let _e8264 = u32(_e8263);
                                if (_e8224 < _e8264) {
                                    let _e8268 = global.member_26[_e8224];
                                    let _e8271 = global.member_15[_e8224];
                                    let _e8280 = (_e8268.z * max((_e8271 * vec4<f32>(_e2030.x, _e2030.y, _e2030.z, 1f)).w, 0f));
                                    let _e8283 = global.member_25[0u];
                                    let _e8289 = global.member_25[1u];
                                    let _e8292 = ((_e2030 + (_e2037 * (_e8280 * _e8283))) + (_e8238 * (_e8280 * _e8289)));
                                    let _e8297 = (_e8271 * vec4<f32>(_e8292.x, _e8292.y, _e8292.z, 1f));
                                    if (_e8297.w <= 0f) {
                                        phi_30436_ = 1f;
                                        break;
                                    }
                                    let _e8302 = (_e8297.xyz / vec3(_e8297.w));
                                    let _e8304 = (_e8302.x < 0f);
                                    phi_22072_ = _e8304;
                                    if !(_e8304) {
                                        phi_22072_ = (_e8302.x > 1f);
                                    }
                                    let _e8308 = phi_22072_;
                                    phi_22079_ = _e8308;
                                    if !(_e8308) {
                                        phi_22079_ = (_e8302.y < 0f);
                                    }
                                    let _e8313 = phi_22079_;
                                    phi_22086_ = _e8313;
                                    if !(_e8313) {
                                        phi_22086_ = (_e8302.y > 1f);
                                    }
                                    let _e8318 = phi_22086_;
                                    phi_22093_ = _e8318;
                                    if !(_e8318) {
                                        phi_22093_ = (_e8302.z > 1f);
                                    }
                                    let _e8323 = phi_22093_;
                                    if _e8323 {
                                        phi_30436_ = 1f;
                                        break;
                                    }
                                    let _e8326 = _e8268.xy;
                                    let _e8328 = global.member_23;
                                    let _e8329 = _e8328.zw;
                                    let _e8332 = global.member_25[3u];
                                    let _e8334 = (_e8326 + (_e8302.xy * _e8329));
                                    let _e8336 = global.member_22;
                                    let _e8337 = _e8336.xy;
                                    let _e8338 = (_e8337 * 0.5f);
                                    let _e8339 = (_e8326 + _e8338);
                                    let _e8341 = ((_e8326 + _e8329) - _e8338);
                                    let _e8346 = vec4<f32>(_e8339.x, _e8339.y, _e8341.x, _e8341.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8350 = global.member_25[2u];
                                            let _e8351 = i32(_e8350);
                                            if (_e8351 > 0i) {
                                                let _e8356 = global.member_10[3u];
                                                let _e8364 = (fract((52.982918f * fract(dot((_e8155 + vec2((5.588238f * _e8356))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_30435_ = vec2<f32>(cos(_e8364), sin(_e8364));
                                                phi_30433_ = 0f;
                                                phi_30432_ = 0f;
                                                phi_30431_ = 0i;
                                                loop {
                                                    let _e8371 = phi_30435_;
                                                    let _e8373 = phi_30433_;
                                                    let _e8375 = phi_30432_;
                                                    let _e8377 = phi_30431_;
                                                    local_101 = _e8375;
                                                    local_102 = _e8373;
                                                    if (_e8377 < _e8351) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8381 = ((f32(_e8377) + 0.5f) * (1f / f32(_e8351)));
                                                        let _e8385 = (1f - (0.5f * _e8381));
                                                        let _e8390 = clamp((_e8334 + ((_e8371 * sqrt(_e8381)) * (_e8337 * _e8332))), _e8346.xy, _e8346.zw);
                                                        let _e8395 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8390.x, _e8390.y, _e8302.z).xy, _e8302.z);
                                                        phi_30435_ = vec2<f32>(((_e8371.x * -0.7373688f) - (_e8371.y * 0.6754903f)), ((_e8371.x * 0.6754903f) + (_e8371.y * -0.7373688f)));
                                                        phi_30433_ = (_e8373 + _e8385);
                                                        phi_30432_ = (_e8375 + (_e8385 * _e8395));
                                                        phi_30431_ = (_e8377 + 1i);
                                                    }
                                                }
                                                let _e8410 = local_101;
                                                let _e8412 = local_102;
                                                phi_30434_ = (_e8410 / _e8412);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e8417 = global.member_22[2u];
                                                    let _e8418 = i32(_e8417);
                                                    if (_e8418 <= 0i) {
                                                        let _e8422 = clamp(_e8334, _e8346.xy, _e8346.zw);
                                                        let _e8427 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8422.x, _e8422.y, _e8302.z).xy, _e8302.z);
                                                        phi_30430_ = _e8427;
                                                        break;
                                                    }
                                                    let _e8429 = ((_e8334 / _e8337) + vec2<f32>(0.5f, 0.5f));
                                                    let _e8430 = floor(_e8429);
                                                    let _e8431 = (_e8429 - _e8430);
                                                    let _e8433 = (_e8418 == 1i);
                                                    if _e8433 {
                                                        let _e8434 = (_e8431 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e8434);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e8434);
                                                        let _e8440 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e8431) / _e8440) - vec2<f32>(1f, 1f));
                                                        let _e8444 = local_3[1i];
                                                        local_4[1i] = ((_e8431 / _e8444) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e8448 = (_e8431 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e8448);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e8448);
                                                        let _e8456 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e8431 * 2f)) / _e8456) - vec2<f32>(2f, 2f));
                                                        let _e8461 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e8431) / _e8461);
                                                        let _e8464 = local_3[2i];
                                                        local_4[2i] = ((_e8431 / _e8464) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e8469 = select(3i, 2i, _e8433);
                                                    phi_30423_ = 0f;
                                                    phi_30420_ = 0i;
                                                    loop {
                                                        let _e8471 = phi_30423_;
                                                        let _e8473 = phi_30420_;
                                                        local_103 = _e8471;
                                                        if (_e8473 < _e8469) {
                                                            phi_30429_ = _e8471;
                                                            phi_30426_ = 0i;
                                                            loop {
                                                                let _e8476 = phi_30429_;
                                                                let _e8478 = phi_30426_;
                                                                local_122 = _e8476;
                                                                if (_e8478 < _e8469) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8482 = local_4[_e8478][0u];
                                                                    let _e8485 = local_4[_e8473][1u];
                                                                    let _e8491 = clamp((_e8337 * ((_e8430 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8482, _e8485))), _e8346.xy, _e8346.zw);
                                                                    let _e8494 = local_3[_e8478][0u];
                                                                    let _e8497 = local_3[_e8473][1u];
                                                                    let _e8503 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8491.x, _e8491.y, _e8302.z).xy, _e8302.z);
                                                                    phi_30429_ = (_e8476 + ((_e8494 * _e8497) * _e8503));
                                                                    phi_30426_ = (_e8478 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10725 = local_122;
                                                            phi_30423_ = _e10725;
                                                            phi_30420_ = (_e8473 + 1i);
                                                        }
                                                    }
                                                    let _e8509 = local_103;
                                                    phi_30430_ = (_e8509 * select(0.0069444445f, 0.0625f, _e8433));
                                                    break;
                                                }
                                            }
                                            let _e8512 = phi_30430_;
                                            phi_30434_ = _e8512;
                                            break;
                                        }
                                    }
                                    let _e8514 = phi_30434_;
                                    phi_30436_ = _e8514;
                                    break;
                                }
                                let _e8515 = (_e8224 - _e8264);
                                let _e8518 = global.member_21[3u];
                                if (_e8515 >= u32(_e8518)) {
                                    phi_30436_ = 1f;
                                    break;
                                }
                                let _e8523 = global.member_27[_e8515];
                                let _e8526 = global.member_28[_e8515];
                                let _e8528 = _e8523.xyz;
                                let _e8531 = (_e8523.w * length((_e2030 - _e8528)));
                                let _e8534 = global.member_25[0u];
                                let _e8540 = global.member_25[1u];
                                let _e8544 = (((_e2030 + (_e2037 * (_e8531 * _e8534))) + (_e8238 * (_e8531 * _e8540))) - _e8528);
                                let _e8545 = abs(_e8544);
                                let _e8548 = (_e8545.x >= _e8545.y);
                                phi_22165_ = _e8548;
                                if _e8548 {
                                    phi_22165_ = (_e8545.x >= _e8545.z);
                                }
                                let _e8552 = phi_22165_;
                                if _e8552 {
                                    phi_30402_ = select(1i, 0i, (_e8544.x > 0f));
                                    phi_30400_ = _e8545.x;
                                } else {
                                    let _e8557 = (_e8545.y >= _e8545.z);
                                    if _e8557 {
                                        phi_30403_ = select(3i, 2i, (_e8544.y > 0f));
                                    } else {
                                        phi_30403_ = select(5i, 4i, (_e8544.z > 0f));
                                    }
                                    let _e8565 = phi_30403_;
                                    phi_30402_ = _e8565;
                                    phi_30400_ = select(_e8545.z, _e8545.y, _e8557);
                                }
                                let _e8568 = phi_30402_;
                                let _e8570 = phi_30400_;
                                if (_e8570 <= 0f) {
                                    phi_30436_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e8573 = local_5[_e8568];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e8576 = local_6[_e8568];
                                let _e8581 = global.member_24[2u];
                                let _e8584 = (vec2<f32>(dot(_e8544, _e8573), dot(_e8544, _e8576)) / vec2((_e8570 * _e8581)));
                                let _e8588 = (_e8526.z + (_e8526.w / _e8570));
                                if (_e8588 > 1f) {
                                    phi_30436_ = 1f;
                                    break;
                                }
                                let _e8603 = global.member_24;
                                let _e8604 = _e8603.xy;
                                let _e8606 = (_e8526.xy + (vec2<f32>(f32((_e8568 - (i32(floor((f32(_e8568) / f32(3i)))) * 3i))), f32((_e8568 / 3i))) * _e8604));
                                let _e8616 = global.member_25[3u];
                                let _e8618 = (_e8606 + (vec2<f32>((0.5f + (0.5f * _e8584.x)), (0.5f - (0.5f * _e8584.y))) * _e8604));
                                let _e8620 = global.member_22;
                                let _e8621 = _e8620.xy;
                                let _e8622 = (_e8621 * 0.5f);
                                let _e8623 = (_e8606 + _e8622);
                                let _e8625 = ((_e8606 + _e8604) - _e8622);
                                let _e8630 = vec4<f32>(_e8623.x, _e8623.y, _e8625.x, _e8625.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e8634 = global.member_25[2u];
                                        let _e8635 = i32(_e8634);
                                        if (_e8635 > 0i) {
                                            let _e8640 = global.member_10[3u];
                                            let _e8648 = (fract((52.982918f * fract(dot((_e8155 + vec2((5.588238f * _e8640))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_30419_ = vec2<f32>(cos(_e8648), sin(_e8648));
                                            phi_30417_ = 0f;
                                            phi_30416_ = 0f;
                                            phi_30415_ = 0i;
                                            loop {
                                                let _e8655 = phi_30419_;
                                                let _e8657 = phi_30417_;
                                                let _e8659 = phi_30416_;
                                                let _e8661 = phi_30415_;
                                                local_104 = _e8659;
                                                local_105 = _e8657;
                                                if (_e8661 < _e8635) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8665 = ((f32(_e8661) + 0.5f) * (1f / f32(_e8635)));
                                                    let _e8669 = (1f - (0.5f * _e8665));
                                                    let _e8674 = clamp((_e8618 + ((_e8655 * sqrt(_e8665)) * (_e8621 * _e8616))), _e8630.xy, _e8630.zw);
                                                    let _e8679 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8674.x, _e8674.y, _e8588).xy, _e8588);
                                                    phi_30419_ = vec2<f32>(((_e8655.x * -0.7373688f) - (_e8655.y * 0.6754903f)), ((_e8655.x * 0.6754903f) + (_e8655.y * -0.7373688f)));
                                                    phi_30417_ = (_e8657 + _e8669);
                                                    phi_30416_ = (_e8659 + (_e8669 * _e8679));
                                                    phi_30415_ = (_e8661 + 1i);
                                                }
                                            }
                                            let _e8694 = local_104;
                                            let _e8696 = local_105;
                                            phi_30418_ = (_e8694 / _e8696);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8701 = global.member_22[2u];
                                                let _e8702 = i32(_e8701);
                                                if (_e8702 <= 0i) {
                                                    let _e8706 = clamp(_e8618, _e8630.xy, _e8630.zw);
                                                    let _e8711 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8706.x, _e8706.y, _e8588).xy, _e8588);
                                                    phi_30414_ = _e8711;
                                                    break;
                                                }
                                                let _e8713 = ((_e8618 / _e8621) + vec2<f32>(0.5f, 0.5f));
                                                let _e8714 = floor(_e8713);
                                                let _e8715 = (_e8713 - _e8714);
                                                let _e8717 = (_e8702 == 1i);
                                                if _e8717 {
                                                    let _e8718 = (_e8715 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e8718);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e8718);
                                                    let _e8724 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e8715) / _e8724) - vec2<f32>(1f, 1f));
                                                    let _e8728 = local_1[1i];
                                                    local_2[1i] = ((_e8715 / _e8728) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e8732 = (_e8715 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e8732);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e8732);
                                                    let _e8740 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e8715 * 2f)) / _e8740) - vec2<f32>(2f, 2f));
                                                    let _e8745 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e8715) / _e8745);
                                                    let _e8748 = local_1[2i];
                                                    local_2[2i] = ((_e8715 / _e8748) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8753 = select(3i, 2i, _e8717);
                                                phi_30407_ = 0f;
                                                phi_30404_ = 0i;
                                                loop {
                                                    let _e8755 = phi_30407_;
                                                    let _e8757 = phi_30404_;
                                                    local_106 = _e8755;
                                                    if (_e8757 < _e8753) {
                                                        phi_30413_ = _e8755;
                                                        phi_30410_ = 0i;
                                                        loop {
                                                            let _e8760 = phi_30413_;
                                                            let _e8762 = phi_30410_;
                                                            local_123 = _e8760;
                                                            if (_e8762 < _e8753) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8766 = local_2[_e8762][0u];
                                                                let _e8769 = local_2[_e8757][1u];
                                                                let _e8775 = clamp((_e8621 * ((_e8714 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8766, _e8769))), _e8630.xy, _e8630.zw);
                                                                let _e8778 = local_1[_e8762][0u];
                                                                let _e8781 = local_1[_e8757][1u];
                                                                let _e8787 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8775.x, _e8775.y, _e8588).xy, _e8588);
                                                                phi_30413_ = (_e8760 + ((_e8778 * _e8781) * _e8787));
                                                                phi_30410_ = (_e8762 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10744 = local_123;
                                                        phi_30407_ = _e10744;
                                                        phi_30404_ = (_e8757 + 1i);
                                                    }
                                                }
                                                let _e8793 = local_106;
                                                phi_30414_ = (_e8793 * select(0.0069444445f, 0.0625f, _e8717));
                                                break;
                                            }
                                        }
                                        let _e8796 = phi_30414_;
                                        phi_30418_ = _e8796;
                                        break;
                                    }
                                }
                                let _e8798 = phi_30418_;
                                phi_30436_ = _e8798;
                                break;
                            }
                        }
                        let _e8800 = phi_30436_;
                        phi_30583_ = (_e8259 * _e8800);
                    }
                    let _e8803 = phi_30583_;
                    let _e8805 = normalize((_e8238 + _e2032));
                    let _e8807 = clamp(dot(_e2022, _e8238), 0f, 1f);
                    let _e8809 = clamp(dot(_e2022, _e8805), 0f, 1f);
                    let _e8815 = (_e5271 + (_e5308 * pow((1f - clamp(dot(_e2032, _e8805), 0f, 1f)), 5f)));
                    let _e8818 = (((_e8809 * _e8809) * _e5313) + 1f);
                    local_121 = (_e8206 + (((((vec3<f32>(1f, 1f, 1f) - _e8815) * _e5269) + ((_e8815 * ((_e5311 / ((3.1415927f * _e8818) * _e8818)) * (0.5f / max(((_e8807 * _e5323) + (_e5303 * sqrt((((_e8807 * _e8807) * _e5320) + _e5311)))), 0.00001f)))) * 3.1415927f)) * _e8807) * _e8803));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10711 = local_121;
                    phi_30585_ = _e10711;
                    phi_30399_ = (_e8208 + bitcast<u32>(1i));
                }
            }
            let _e10755 = local_124;
            phi_30809_ = _e10755;
        }
        let _e8843 = phi_30809_;
        phi_30810_ = _e5266;
        phi_30805_ = _e8843;
    }
    let _e8845 = phi_30810_;
    let _e8847 = phi_30805_;
    let _e8850 = global_15.member_1[1u];
    let _e8854 = global_15.member_5;
    let _e8856 = textureSample(global_33, global_12, _e366);
    let _e8859 = global_31;
    let _e8865 = -(length(_e2031));
    let _e8868 = global.member_7[3u];
    let _e8874 = global.member_9[3u];
    phi_30911_ = (1f - exp((_e8865 * _e8868)));
    if (_e8874 != 0f) {
        let _e8878 = (_e8874 * (_e2030 - _e2029).y);
        if (abs(_e8878) < 0.0001f) {
            phi_30908_ = (1f - (0.5f * _e8878));
        } else {
            phi_30908_ = ((1f - exp(min(-(_e8878), 60f))) / _e8878);
        }
        let _e8889 = phi_30908_;
        let _e8893 = global.member_6[1u];
        let _e8896 = global.member_6[3u];
        phi_30911_ = (1f - exp(((_e8865 * (_e8868 * exp(min((-(_e8874) * (_e8893 - _e8896)), 30f)))) * _e8889)));
    }
    let _e8907 = phi_30911_;
    let _e8909 = global.member_7;
    let _e8915 = global.member_34[2u];
    phi_30975_ = mix((mix(_e8847, _e8845, vec3(_e8850)) + ((_e8854.xyz * _e8856.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8859.yzw))), _e8909.xyz, vec3(_e8907));
    if (_e8915 > 0.5f) {
        let _e8919 = global.member_29[0u];
        if (_e8919 > 0.5f) {
            let _e8922 = global.member_29;
            let _e8929 = ((_e8922.z * _e2022.x) - (_e8922.w * _e2022.z));
            let _e8933 = ((_e8922.w * _e2022.x) + (_e8922.z * _e2022.z));
            let _e8937 = (1.092548f * _e8929);
            local = array<f32, 9>(0.282095f, (0.488603f * _e2022.y), (0.488603f * _e8933), (0.488603f * _e8929), (_e8937 * _e2022.y), ((1.092548f * _e2022.y) * _e8933), (0.315392f * (((3f * _e8933) * _e8933) - 1f)), (_e8937 * _e8933), (0.546274f * ((_e8929 * _e8929) - (_e2022.y * _e2022.y))));
            phi_30934_ = vec3<f32>(0f, 0f, 0f);
            phi_30933_ = 0i;
            loop {
                let _e8952 = phi_30934_;
                let _e8954 = phi_30933_;
                local_107 = _e8952;
                if (_e8954 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8958 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e8954, 0i)), 0i);
                    let _e8961 = local[_e8954];
                    phi_30934_ = (_e8952 + (_e8958.xyz * _e8961));
                    phi_30933_ = (_e8954 + 1i);
                }
            }
            let _e8966 = local_107;
            let _e8970 = global.member_29[1u];
            phi_30935_ = (max(_e8966, vec3<f32>(0f, 0f, 0f)) * _e8970);
        } else {
            let _e8973 = global.member_9;
            let _e8976 = global.member_8;
            let _e8985 = global.member_8[3u];
            phi_30935_ = (mix(_e8973.xyz, _e8976.xyz, vec3(((_e2022.y * 0.5f) + 0.5f))) * _e8985);
        }
        let _e8988 = phi_30935_;
        let _e8991 = global.member_34[1u];
        phi_30940_ = _e8988;
        if (_e8991 > 0.5f) {
            let _e8996 = global.member_34[0u];
            phi_30939_ = _e8988;
            phi_30938_ = 0i;
            loop {
                let _e8999 = phi_30939_;
                let _e9001 = phi_30938_;
                local_125 = _e8999;
                if (_e9001 < i32(_e8991)) {
                    let _e9004 = (8i * (i32(_e8996) + _e9001));
                    let _e9008 = global_6.member[(_e9004 + 3i)];
                    let _e9009 = bitcast<vec4<f32>>(_e9008);
                    let _e9012 = global_6.member[_e9004];
                    let _e9013 = bitcast<vec4<f32>>(_e9012);
                    let _e9017 = global_6.member[(_e9004 + 1i)];
                    let _e9018 = bitcast<vec4<f32>>(_e9017);
                    let _e9022 = global_6.member[(_e9004 + 2i)];
                    let _e9023 = bitcast<vec4<f32>>(_e9022);
                    let _e9024 = _e9013.xyz;
                    let _e9028 = _e9018.xyz;
                    let _e9032 = _e9023.xyz;
                    let _e9036 = vec3<f32>((dot(_e9024, _e2030) + _e9013.w), (dot(_e9028, _e2030) + _e9018.w), (dot(_e9032, _e2030) + _e9023.w));
                    let _e9037 = _e9009.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e9041 = (_e9037 - abs(_e9036));
                            let _e9046 = min(_e9041.x, min(_e9041.y, _e9041.z));
                            if (_e9046 <= 0f) {
                                phi_31187_ = 0f;
                                break;
                            }
                            if (_e9009.w <= 0f) {
                                phi_31187_ = 1f;
                                break;
                            }
                            let _e9050 = min((_e9046 / _e9009.w), 1f);
                            phi_31187_ = ((_e9050 * _e9050) * (3f - (2f * _e9050)));
                            break;
                        }
                    }
                    let _e9056 = phi_31187_;
                    if (_e9056 <= 0f) {
                        phi_31450_ = _e8999;
                        continue;
                    }
                    let _e9061 = global_6.member[(_e9004 + 4i)];
                    let _e9063 = bitcast<vec4<f32>>(_e9061).xyz;
                    let _e9067 = global_6.member[(_e9004 + 5i)];
                    let _e9068 = bitcast<vec4<f32>>(_e9067);
                    let _e9073 = global_6.member[(_e9004 + 6i)][0u];
                    let _e9074 = bitcast<i32>(_e9073);
                    let _e9075 = dot(_e9024, _e2022);
                    let _e9076 = dot(_e9028, _e2022);
                    let _e9077 = dot(_e9032, _e2022);
                    let _e9078 = vec3<f32>(_e9075, _e9076, _e9077);
                    let _e9084 = ((_e2030 + (_e2022 * _e9068.x)) + (_e2032 * _e9068.y));
                    let _e9099 = clamp(((((vec3<f32>((dot(_e9024, _e9084) + _e9013.w), (dot(_e9028, _e9084) + _e9018.w), (dot(_e9032, _e9084) + _e9023.w)) + _e9037) / max((_e9037 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e9063) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e9063 - vec3<f32>(1f, 1f, 1f)));
                    let _e9100 = vec3<i32>(_e9063);
                    let _e9104 = min(vec3<i32>(_e9099), max((_e9100 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e9106 = (_e9099 - vec3<f32>(_e9104));
                    let _e9107 = (0.488603f * _e9076);
                    let _e9108 = (0.488603f * _e9077);
                    let _e9109 = (0.488603f * _e9075);
                    let _e9110 = (1.092548f * _e9075);
                    let _e9111 = (_e9110 * _e9076);
                    let _e9113 = ((1.092548f * _e9076) * _e9077);
                    let _e9117 = (0.315392f * (((3f * _e9077) * _e9077) - 1f));
                    let _e9118 = (_e9110 * _e9077);
                    let _e9122 = (0.546274f * ((_e9075 * _e9075) - (_e9076 * _e9076)));
                    let _e9123 = (_e9100 - vec3<i32>(1i, 1i, 1i));
                    let _e9124 = min(_e9104, _e9123);
                    let _e9135 = (_e9074 + ((_e9124.x + (_e9100.x * (_e9124.y + (_e9100.y * _e9124.z)))) * 4i));
                    let _e9136 = (vec3<f32>(1f, 1f, 1f) - _e9106);
                    let _e9143 = ((((((vec3<f32>(_e9124) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9063) * _e9037) * 2f) - _e9037) - _e9036);
                    let _e9149 = (dot((_e9143 * inverseSqrt(max(dot(_e9143, _e9143), 0.0000000001f))), _e9078) + 1f);
                    let _e9152 = (_e9136.x * _e9136.y);
                    let _e9159 = (_e9135 + 3i);
                    let _e9163 = global_6.member[_e9159][1u];
                    let _e9168 = (((_e9152 * _e9136.z) * ((0.25f * (_e9149 * _e9149)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9163).y > 0.5f)));
                    let _e9171 = global_6.member[_e9135];
                    let _e9175 = global_6.member[(_e9135 + 1i)];
                    let _e9179 = global_6.member[(_e9135 + 2i)];
                    let _e9182 = global_6.member[_e9159];
                    let _e9184 = unpack2x16float(_e9171.x);
                    let _e9186 = unpack2x16float(_e9171.y);
                    let _e9188 = unpack2x16float(_e9171.z);
                    let _e9190 = unpack2x16float(_e9171.w);
                    let _e9192 = unpack2x16float(_e9175.x);
                    let _e9194 = unpack2x16float(_e9175.y);
                    let _e9196 = unpack2x16float(_e9175.z);
                    let _e9198 = unpack2x16float(_e9175.w);
                    let _e9200 = unpack2x16float(_e9179.x);
                    let _e9202 = unpack2x16float(_e9179.y);
                    let _e9204 = unpack2x16float(_e9179.z);
                    let _e9206 = unpack2x16float(_e9179.w);
                    let _e9208 = unpack2x16float(_e9182.x);
                    let _e9264 = ((((((((((vec3<f32>(_e9184.x, _e9184.y, _e9186.x) * 0.282095f) + (vec3<f32>(_e9186.y, _e9188.x, _e9188.y) * _e9107)) + (vec3<f32>(_e9190.x, _e9190.y, _e9192.x) * _e9108)) + (vec3<f32>(_e9192.y, _e9194.x, _e9194.y) * _e9109)) + (vec3<f32>(_e9196.x, _e9196.y, _e9198.x) * _e9111)) + (vec3<f32>(_e9198.y, _e9200.x, _e9200.y) * _e9113)) + (vec3<f32>(_e9202.x, _e9202.y, _e9204.x) * _e9117)) + (vec3<f32>(_e9204.y, _e9206.x, _e9206.y) * _e9118)) + (vec3<f32>(_e9208.x, _e9208.y, unpack2x16float(_e9182.y).x) * _e9122)) * _e9168);
                    let _e9270 = min((_e9104 + vec3<i32>(1i, 0i, 0i)), _e9123);
                    let _e9279 = (_e9074 + ((_e9270.x + (_e9100.x * (_e9270.y + (_e9100.y * _e9270.z)))) * 4i));
                    let _e9286 = ((((((vec3<f32>(_e9270) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9063) * _e9037) * 2f) - _e9037) - _e9036);
                    let _e9292 = (dot((_e9286 * inverseSqrt(max(dot(_e9286, _e9286), 0.0000000001f))), _e9078) + 1f);
                    let _e9294 = (_e9106.x * _e9136.y);
                    let _e9300 = (_e9279 + 3i);
                    let _e9304 = global_6.member[_e9300][1u];
                    let _e9309 = (((_e9294 * _e9136.z) * ((0.25f * (_e9292 * _e9292)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9304).y > 0.5f)));
                    let _e9312 = global_6.member[_e9279];
                    let _e9316 = global_6.member[(_e9279 + 1i)];
                    let _e9320 = global_6.member[(_e9279 + 2i)];
                    let _e9323 = global_6.member[_e9300];
                    let _e9325 = unpack2x16float(_e9312.x);
                    let _e9327 = unpack2x16float(_e9312.y);
                    let _e9329 = unpack2x16float(_e9312.z);
                    let _e9331 = unpack2x16float(_e9312.w);
                    let _e9333 = unpack2x16float(_e9316.x);
                    let _e9335 = unpack2x16float(_e9316.y);
                    let _e9337 = unpack2x16float(_e9316.z);
                    let _e9339 = unpack2x16float(_e9316.w);
                    let _e9341 = unpack2x16float(_e9320.x);
                    let _e9343 = unpack2x16float(_e9320.y);
                    let _e9345 = unpack2x16float(_e9320.z);
                    let _e9347 = unpack2x16float(_e9320.w);
                    let _e9349 = unpack2x16float(_e9323.x);
                    let _e9405 = ((((((((((vec3<f32>(_e9325.x, _e9325.y, _e9327.x) * 0.282095f) + (vec3<f32>(_e9327.y, _e9329.x, _e9329.y) * _e9107)) + (vec3<f32>(_e9331.x, _e9331.y, _e9333.x) * _e9108)) + (vec3<f32>(_e9333.y, _e9335.x, _e9335.y) * _e9109)) + (vec3<f32>(_e9337.x, _e9337.y, _e9339.x) * _e9111)) + (vec3<f32>(_e9339.y, _e9341.x, _e9341.y) * _e9113)) + (vec3<f32>(_e9343.x, _e9343.y, _e9345.x) * _e9117)) + (vec3<f32>(_e9345.y, _e9347.x, _e9347.y) * _e9118)) + (vec3<f32>(_e9349.x, _e9349.y, unpack2x16float(_e9323.y).x) * _e9122)) * _e9309);
                    let _e9412 = min((_e9104 + vec3<i32>(0i, 1i, 0i)), _e9123);
                    let _e9421 = (_e9074 + ((_e9412.x + (_e9100.x * (_e9412.y + (_e9100.y * _e9412.z)))) * 4i));
                    let _e9428 = ((((((vec3<f32>(_e9412) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9063) * _e9037) * 2f) - _e9037) - _e9036);
                    let _e9434 = (dot((_e9428 * inverseSqrt(max(dot(_e9428, _e9428), 0.0000000001f))), _e9078) + 1f);
                    let _e9436 = (_e9136.x * _e9106.y);
                    let _e9442 = (_e9421 + 3i);
                    let _e9446 = global_6.member[_e9442][1u];
                    let _e9451 = (((_e9436 * _e9136.z) * ((0.25f * (_e9434 * _e9434)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9446).y > 0.5f)));
                    let _e9454 = global_6.member[_e9421];
                    let _e9458 = global_6.member[(_e9421 + 1i)];
                    let _e9462 = global_6.member[(_e9421 + 2i)];
                    let _e9465 = global_6.member[_e9442];
                    let _e9467 = unpack2x16float(_e9454.x);
                    let _e9469 = unpack2x16float(_e9454.y);
                    let _e9471 = unpack2x16float(_e9454.z);
                    let _e9473 = unpack2x16float(_e9454.w);
                    let _e9475 = unpack2x16float(_e9458.x);
                    let _e9477 = unpack2x16float(_e9458.y);
                    let _e9479 = unpack2x16float(_e9458.z);
                    let _e9481 = unpack2x16float(_e9458.w);
                    let _e9483 = unpack2x16float(_e9462.x);
                    let _e9485 = unpack2x16float(_e9462.y);
                    let _e9487 = unpack2x16float(_e9462.z);
                    let _e9489 = unpack2x16float(_e9462.w);
                    let _e9491 = unpack2x16float(_e9465.x);
                    let _e9547 = ((((((((((vec3<f32>(_e9467.x, _e9467.y, _e9469.x) * 0.282095f) + (vec3<f32>(_e9469.y, _e9471.x, _e9471.y) * _e9107)) + (vec3<f32>(_e9473.x, _e9473.y, _e9475.x) * _e9108)) + (vec3<f32>(_e9475.y, _e9477.x, _e9477.y) * _e9109)) + (vec3<f32>(_e9479.x, _e9479.y, _e9481.x) * _e9111)) + (vec3<f32>(_e9481.y, _e9483.x, _e9483.y) * _e9113)) + (vec3<f32>(_e9485.x, _e9485.y, _e9487.x) * _e9117)) + (vec3<f32>(_e9487.y, _e9489.x, _e9489.y) * _e9118)) + (vec3<f32>(_e9491.x, _e9491.y, unpack2x16float(_e9465.y).x) * _e9122)) * _e9451);
                    let _e9554 = min((_e9104 + vec3<i32>(1i, 1i, 0i)), _e9123);
                    let _e9563 = (_e9074 + ((_e9554.x + (_e9100.x * (_e9554.y + (_e9100.y * _e9554.z)))) * 4i));
                    let _e9570 = ((((((vec3<f32>(_e9554) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9063) * _e9037) * 2f) - _e9037) - _e9036);
                    let _e9576 = (dot((_e9570 * inverseSqrt(max(dot(_e9570, _e9570), 0.0000000001f))), _e9078) + 1f);
                    let _e9577 = (_e9106.x * _e9106.y);
                    let _e9583 = (_e9563 + 3i);
                    let _e9587 = global_6.member[_e9583][1u];
                    let _e9592 = (((_e9577 * _e9136.z) * ((0.25f * (_e9576 * _e9576)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9587).y > 0.5f)));
                    let _e9595 = global_6.member[_e9563];
                    let _e9599 = global_6.member[(_e9563 + 1i)];
                    let _e9603 = global_6.member[(_e9563 + 2i)];
                    let _e9606 = global_6.member[_e9583];
                    let _e9608 = unpack2x16float(_e9595.x);
                    let _e9610 = unpack2x16float(_e9595.y);
                    let _e9612 = unpack2x16float(_e9595.z);
                    let _e9614 = unpack2x16float(_e9595.w);
                    let _e9616 = unpack2x16float(_e9599.x);
                    let _e9618 = unpack2x16float(_e9599.y);
                    let _e9620 = unpack2x16float(_e9599.z);
                    let _e9622 = unpack2x16float(_e9599.w);
                    let _e9624 = unpack2x16float(_e9603.x);
                    let _e9626 = unpack2x16float(_e9603.y);
                    let _e9628 = unpack2x16float(_e9603.z);
                    let _e9630 = unpack2x16float(_e9603.w);
                    let _e9632 = unpack2x16float(_e9606.x);
                    let _e9688 = ((((((((((vec3<f32>(_e9608.x, _e9608.y, _e9610.x) * 0.282095f) + (vec3<f32>(_e9610.y, _e9612.x, _e9612.y) * _e9107)) + (vec3<f32>(_e9614.x, _e9614.y, _e9616.x) * _e9108)) + (vec3<f32>(_e9616.y, _e9618.x, _e9618.y) * _e9109)) + (vec3<f32>(_e9620.x, _e9620.y, _e9622.x) * _e9111)) + (vec3<f32>(_e9622.y, _e9624.x, _e9624.y) * _e9113)) + (vec3<f32>(_e9626.x, _e9626.y, _e9628.x) * _e9117)) + (vec3<f32>(_e9628.y, _e9630.x, _e9630.y) * _e9118)) + (vec3<f32>(_e9632.x, _e9632.y, unpack2x16float(_e9606.y).x) * _e9122)) * _e9592);
                    let _e9695 = min((_e9104 + vec3<i32>(0i, 0i, 1i)), _e9123);
                    let _e9704 = (_e9074 + ((_e9695.x + (_e9100.x * (_e9695.y + (_e9100.y * _e9695.z)))) * 4i));
                    let _e9711 = ((((((vec3<f32>(_e9695) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9063) * _e9037) * 2f) - _e9037) - _e9036);
                    let _e9717 = (dot((_e9711 * inverseSqrt(max(dot(_e9711, _e9711), 0.0000000001f))), _e9078) + 1f);
                    let _e9724 = (_e9704 + 3i);
                    let _e9728 = global_6.member[_e9724][1u];
                    let _e9733 = (((_e9152 * _e9106.z) * ((0.25f * (_e9717 * _e9717)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9728).y > 0.5f)));
                    let _e9736 = global_6.member[_e9704];
                    let _e9740 = global_6.member[(_e9704 + 1i)];
                    let _e9744 = global_6.member[(_e9704 + 2i)];
                    let _e9747 = global_6.member[_e9724];
                    let _e9749 = unpack2x16float(_e9736.x);
                    let _e9751 = unpack2x16float(_e9736.y);
                    let _e9753 = unpack2x16float(_e9736.z);
                    let _e9755 = unpack2x16float(_e9736.w);
                    let _e9757 = unpack2x16float(_e9740.x);
                    let _e9759 = unpack2x16float(_e9740.y);
                    let _e9761 = unpack2x16float(_e9740.z);
                    let _e9763 = unpack2x16float(_e9740.w);
                    let _e9765 = unpack2x16float(_e9744.x);
                    let _e9767 = unpack2x16float(_e9744.y);
                    let _e9769 = unpack2x16float(_e9744.z);
                    let _e9771 = unpack2x16float(_e9744.w);
                    let _e9773 = unpack2x16float(_e9747.x);
                    let _e9829 = ((((((((((vec3<f32>(_e9749.x, _e9749.y, _e9751.x) * 0.282095f) + (vec3<f32>(_e9751.y, _e9753.x, _e9753.y) * _e9107)) + (vec3<f32>(_e9755.x, _e9755.y, _e9757.x) * _e9108)) + (vec3<f32>(_e9757.y, _e9759.x, _e9759.y) * _e9109)) + (vec3<f32>(_e9761.x, _e9761.y, _e9763.x) * _e9111)) + (vec3<f32>(_e9763.y, _e9765.x, _e9765.y) * _e9113)) + (vec3<f32>(_e9767.x, _e9767.y, _e9769.x) * _e9117)) + (vec3<f32>(_e9769.y, _e9771.x, _e9771.y) * _e9118)) + (vec3<f32>(_e9773.x, _e9773.y, unpack2x16float(_e9747.y).x) * _e9122)) * _e9733);
                    let _e9836 = min((_e9104 + vec3<i32>(1i, 0i, 1i)), _e9123);
                    let _e9845 = (_e9074 + ((_e9836.x + (_e9100.x * (_e9836.y + (_e9100.y * _e9836.z)))) * 4i));
                    let _e9852 = ((((((vec3<f32>(_e9836) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9063) * _e9037) * 2f) - _e9037) - _e9036);
                    let _e9858 = (dot((_e9852 * inverseSqrt(max(dot(_e9852, _e9852), 0.0000000001f))), _e9078) + 1f);
                    let _e9864 = (_e9845 + 3i);
                    let _e9868 = global_6.member[_e9864][1u];
                    let _e9873 = (((_e9294 * _e9106.z) * ((0.25f * (_e9858 * _e9858)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9868).y > 0.5f)));
                    let _e9876 = global_6.member[_e9845];
                    let _e9880 = global_6.member[(_e9845 + 1i)];
                    let _e9884 = global_6.member[(_e9845 + 2i)];
                    let _e9887 = global_6.member[_e9864];
                    let _e9889 = unpack2x16float(_e9876.x);
                    let _e9891 = unpack2x16float(_e9876.y);
                    let _e9893 = unpack2x16float(_e9876.z);
                    let _e9895 = unpack2x16float(_e9876.w);
                    let _e9897 = unpack2x16float(_e9880.x);
                    let _e9899 = unpack2x16float(_e9880.y);
                    let _e9901 = unpack2x16float(_e9880.z);
                    let _e9903 = unpack2x16float(_e9880.w);
                    let _e9905 = unpack2x16float(_e9884.x);
                    let _e9907 = unpack2x16float(_e9884.y);
                    let _e9909 = unpack2x16float(_e9884.z);
                    let _e9911 = unpack2x16float(_e9884.w);
                    let _e9913 = unpack2x16float(_e9887.x);
                    let _e9969 = ((((((((((vec3<f32>(_e9889.x, _e9889.y, _e9891.x) * 0.282095f) + (vec3<f32>(_e9891.y, _e9893.x, _e9893.y) * _e9107)) + (vec3<f32>(_e9895.x, _e9895.y, _e9897.x) * _e9108)) + (vec3<f32>(_e9897.y, _e9899.x, _e9899.y) * _e9109)) + (vec3<f32>(_e9901.x, _e9901.y, _e9903.x) * _e9111)) + (vec3<f32>(_e9903.y, _e9905.x, _e9905.y) * _e9113)) + (vec3<f32>(_e9907.x, _e9907.y, _e9909.x) * _e9117)) + (vec3<f32>(_e9909.y, _e9911.x, _e9911.y) * _e9118)) + (vec3<f32>(_e9913.x, _e9913.y, unpack2x16float(_e9887.y).x) * _e9122)) * _e9873);
                    let _e9976 = min((_e9104 + vec3<i32>(0i, 1i, 1i)), _e9123);
                    let _e9985 = (_e9074 + ((_e9976.x + (_e9100.x * (_e9976.y + (_e9100.y * _e9976.z)))) * 4i));
                    let _e9992 = ((((((vec3<f32>(_e9976) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9063) * _e9037) * 2f) - _e9037) - _e9036);
                    let _e9998 = (dot((_e9992 * inverseSqrt(max(dot(_e9992, _e9992), 0.0000000001f))), _e9078) + 1f);
                    let _e10004 = (_e9985 + 3i);
                    let _e10008 = global_6.member[_e10004][1u];
                    let _e10013 = (((_e9436 * _e9106.z) * ((0.25f * (_e9998 * _e9998)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10008).y > 0.5f)));
                    let _e10016 = global_6.member[_e9985];
                    let _e10020 = global_6.member[(_e9985 + 1i)];
                    let _e10024 = global_6.member[(_e9985 + 2i)];
                    let _e10027 = global_6.member[_e10004];
                    let _e10029 = unpack2x16float(_e10016.x);
                    let _e10031 = unpack2x16float(_e10016.y);
                    let _e10033 = unpack2x16float(_e10016.z);
                    let _e10035 = unpack2x16float(_e10016.w);
                    let _e10037 = unpack2x16float(_e10020.x);
                    let _e10039 = unpack2x16float(_e10020.y);
                    let _e10041 = unpack2x16float(_e10020.z);
                    let _e10043 = unpack2x16float(_e10020.w);
                    let _e10045 = unpack2x16float(_e10024.x);
                    let _e10047 = unpack2x16float(_e10024.y);
                    let _e10049 = unpack2x16float(_e10024.z);
                    let _e10051 = unpack2x16float(_e10024.w);
                    let _e10053 = unpack2x16float(_e10027.x);
                    let _e10109 = ((((((((((vec3<f32>(_e10029.x, _e10029.y, _e10031.x) * 0.282095f) + (vec3<f32>(_e10031.y, _e10033.x, _e10033.y) * _e9107)) + (vec3<f32>(_e10035.x, _e10035.y, _e10037.x) * _e9108)) + (vec3<f32>(_e10037.y, _e10039.x, _e10039.y) * _e9109)) + (vec3<f32>(_e10041.x, _e10041.y, _e10043.x) * _e9111)) + (vec3<f32>(_e10043.y, _e10045.x, _e10045.y) * _e9113)) + (vec3<f32>(_e10047.x, _e10047.y, _e10049.x) * _e9117)) + (vec3<f32>(_e10049.y, _e10051.x, _e10051.y) * _e9118)) + (vec3<f32>(_e10053.x, _e10053.y, unpack2x16float(_e10027.y).x) * _e9122)) * _e10013);
                    let _e10116 = min((_e9104 + vec3<i32>(1i, 1i, 1i)), _e9123);
                    let _e10125 = (_e9074 + ((_e10116.x + (_e9100.x * (_e10116.y + (_e9100.y * _e10116.z)))) * 4i));
                    let _e10132 = ((((((vec3<f32>(_e10116) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9063) * _e9037) * 2f) - _e9037) - _e9036);
                    let _e10138 = (dot((_e10132 * inverseSqrt(max(dot(_e10132, _e10132), 0.0000000001f))), _e9078) + 1f);
                    let _e10144 = (_e10125 + 3i);
                    let _e10148 = global_6.member[_e10144][1u];
                    let _e10153 = (((_e9577 * _e9106.z) * ((0.25f * (_e10138 * _e10138)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10148).y > 0.5f)));
                    let _e10156 = global_6.member[_e10125];
                    let _e10160 = global_6.member[(_e10125 + 1i)];
                    let _e10164 = global_6.member[(_e10125 + 2i)];
                    let _e10167 = global_6.member[_e10144];
                    let _e10169 = unpack2x16float(_e10156.x);
                    let _e10171 = unpack2x16float(_e10156.y);
                    let _e10173 = unpack2x16float(_e10156.z);
                    let _e10175 = unpack2x16float(_e10156.w);
                    let _e10177 = unpack2x16float(_e10160.x);
                    let _e10179 = unpack2x16float(_e10160.y);
                    let _e10181 = unpack2x16float(_e10160.z);
                    let _e10183 = unpack2x16float(_e10160.w);
                    let _e10185 = unpack2x16float(_e10164.x);
                    let _e10187 = unpack2x16float(_e10164.y);
                    let _e10189 = unpack2x16float(_e10164.z);
                    let _e10191 = unpack2x16float(_e10164.w);
                    let _e10193 = unpack2x16float(_e10167.x);
                    let _e10249 = ((((((((((vec3<f32>(_e10169.x, _e10169.y, _e10171.x) * 0.282095f) + (vec3<f32>(_e10171.y, _e10173.x, _e10173.y) * _e9107)) + (vec3<f32>(_e10175.x, _e10175.y, _e10177.x) * _e9108)) + (vec3<f32>(_e10177.y, _e10179.x, _e10179.y) * _e9109)) + (vec3<f32>(_e10181.x, _e10181.y, _e10183.x) * _e9111)) + (vec3<f32>(_e10183.y, _e10185.x, _e10185.y) * _e9113)) + (vec3<f32>(_e10187.x, _e10187.y, _e10189.x) * _e9117)) + (vec3<f32>(_e10189.y, _e10191.x, _e10191.y) * _e9118)) + (vec3<f32>(_e10193.x, _e10193.y, unpack2x16float(_e10167.y).x) * _e9122)) * _e10153);
                    let _e10254 = (((((((vec4<f32>(_e9264.x, _e9264.y, _e9264.z, _e9168) + vec4<f32>(_e9405.x, _e9405.y, _e9405.z, _e9309)) + vec4<f32>(_e9547.x, _e9547.y, _e9547.z, _e9451)) + vec4<f32>(_e9688.x, _e9688.y, _e9688.z, _e9592)) + vec4<f32>(_e9829.x, _e9829.y, _e9829.z, _e9733)) + vec4<f32>(_e9969.x, _e9969.y, _e9969.z, _e9873)) + vec4<f32>(_e10109.x, _e10109.y, _e10109.z, _e10013)) + vec4<f32>(_e10249.x, _e10249.y, _e10249.z, _e10153));
                    phi_31451_ = _e8999;
                    if (_e10254.w > 0.00001f) {
                        phi_31451_ = mix(_e8999, ((max(_e10254.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e10254.w)) * _e9068.z), vec3(_e9056));
                    }
                    let _e10266 = phi_31451_;
                    phi_31450_ = _e10266;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10268 = phi_31450_;
                    phi_30939_ = _e10268;
                    phi_30938_ = (_e9001 + 1i);
                }
            }
            let _e10771 = local_125;
            phi_30940_ = _e10771;
        }
        let _e10271 = phi_30940_;
        phi_30975_ = (_e10271 * _e2911);
    }
    let _e10274 = phi_30975_;
    let _e10277 = global.member_33[3u];
    phi_30976_ = _e10274;
    if (_e10277 > 0.5f) {
        phi_30976_ = (_e10274 / (vec3<f32>(1f, 1f, 1f) + _e10274));
    }
    let _e10282 = phi_30976_;
    global_34 = vec4<f32>(_e10282.x, _e10282.y, _e10282.z, _e543);
    let _e10287 = global_36;
    let _e10288 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e10288.w <= 0f) {
                phi_31186_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_31186_ = (((_e10288.xy / vec2(_e10288.w)) - (_e10287.xy / vec2(_e10287.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e10302 = phi_31186_;
    global_35 = _e10302;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @builtin(front_facing) param_2: bool, @location(0) param_3: vec3<f32>, @location(8) param_4: vec4<f32>, @location(4) param_5: vec3<f32>, @location(11) param_6: vec3<f32>, @location(12) param_7: vec3<f32>, @location(13) param_8: vec3<f32>, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_8 = param_1;
    global_9 = param_2;
    global_10 = param_3;
    global_16 = param_4;
    global_17 = param_5;
    global_18 = param_6;
    global_19 = param_7;
    global_20 = param_8;
    global_28 = param_9;
    global_30 = param_10;
    global_31 = param_11;
    global_36 = param_12;
    global_37 = param_13;
    function_();
    let _e30 = global_34;
    let _e31 = global_35;
    return FragmentOutput(_e30, _e31);
}
