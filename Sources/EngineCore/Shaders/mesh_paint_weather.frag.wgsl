// Generated from mesh_paint_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 97edc31994278928
// glsl-fnv1a64: 8c9a2eed1581cb1e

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
var<private> global_32: vec4<f32>;
@group(2) @binding(10) 
var global_33: texture_2d<f32>;
var<private> global_34: vec4<f32>;
@group(2) @binding(13) 
var global_35: texture_2d<f32>;
var<private> global_36: vec4<f32>;
var<private> global_37: vec2<f32>;
var<private> global_38: vec4<f32>;
var<private> global_39: vec4<f32>;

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
    var phi_28111_: vec2<f32>;
    var phi_28112_: vec2<f32>;
    var phi_28113_: vec2<f32>;
    var phi_28114_: vec2<f32>;
    var phi_28115_: vec2<f32>;
    var phi_28116_: vec2<f32>;
    var phi_28117_: vec2<f32>;
    var phi_28118_: vec2<f32>;
    var phi_28119_: vec2<f32>;
    var phi_28120_: vec4<f32>;
    var phi_28121_: vec4<f32>;
    var phi_28122_: vec4<f32>;
    var phi_28293_: vec4<f32>;
    var phi_28271_: vec2<f32>;
    var phi_28244_: vec4<f32>;
    var phi_28224_: vec2<f32>;
    var phi_28199_: vec4<f32>;
    var phi_28180_: vec2<f32>;
    var phi_28161_: vec3<f32>;
    var phi_28141_: vec3<f32>;
    var phi_28123_: vec4<f32>;
    var phi_28126_: vec3<f32>;
    var phi_28124_: f32;
    var local_28: vec3<f32>;
    var phi_29295_: vec2<f32>;
    var phi_29210_: f32;
    var phi_28321_: vec3<f32>;
    var phi_28129_: vec3<f32>;
    var phi_28156_: vec3<f32>;
    var phi_29082_: vec4<f32>;
    var phi_28138_: vec3<f32>;
    var phi_28130_: vec3<f32>;
    var phi_28211_: vec2<f32>;
    var phi_28212_: vec3<f32>;
    var phi_28262_: vec3<f32>;
    var phi_28255_: vec2<f32>;
    var phi_28256_: vec3<f32>;
    var phi_28311_: vec3<f32>;
    var phi_28304_: vec2<f32>;
    var phi_28305_: vec3<f32>;
    var phi_28312_: vec3<f32>;
    var phi_28132_: vec2<f32>;
    var phi_28133_: vec3<f32>;
    var phi_28315_: vec3<f32>;
    var phi_28314_: vec3<f32>;
    var phi_28313_: vec3<f32>;
    var phi_8958_: bool;
    var phi_8965_: bool;
    var phi_8972_: bool;
    var phi_28334_: i32;
    var phi_28335_: f32;
    var phi_28342_: vec2<f32>;
    var phi_28341_: i32;
    var local_29: vec2<f32>;
    var phi_28343_: vec2<f32>;
    var phi_28351_: vec3<f32>;
    var phi_28352_: vec3<f32>;
    var phi_28367_: vec3<f32>;
    var phi_28364_: vec3<f32>;
    var phi_29592_: f32;
    var phi_29495_: f32;
    var phi_29394_: f32;
    var phi_28366_: vec3<f32>;
    var phi_28363_: vec3<f32>;
    var phi_28368_: f32;
    var phi_5990_: bool;
    var phi_28480_: vec3<f32>;
    var phi_28371_: i32;
    var phi_10011_: bool;
    var local_30: i32;
    var local_31: i32;
    var phi_28373_: f32;
    var local_32: i32;
    var local_33: i32;
    var phi_10201_: bool;
    var phi_10208_: bool;
    var phi_10215_: bool;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: f32;
    var phi_28390_: vec2<f32>;
    var phi_28388_: f32;
    var phi_28387_: f32;
    var phi_28386_: i32;
    var local_38: f32;
    var local_39: f32;
    var phi_28378_: f32;
    var phi_28375_: i32;
    var phi_28384_: f32;
    var phi_28381_: i32;
    var local_40: f32;
    var phi_28385_: f32;
    var phi_28389_: f32;
    var phi_28391_: f32;
    var local_41: i32;
    var local_42: i32;
    var local_43: i32;
    var local_44: bool;
    var phi_28402_: f32;
    var phi_10687_: bool;
    var phi_10694_: bool;
    var phi_10701_: bool;
    var local_45: f32;
    var phi_28420_: vec2<f32>;
    var phi_28418_: f32;
    var phi_28417_: f32;
    var phi_28416_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_28408_: f32;
    var phi_28405_: i32;
    var phi_28414_: f32;
    var phi_28411_: i32;
    var local_48: f32;
    var phi_28415_: f32;
    var phi_28419_: f32;
    var phi_28421_: f32;
    var phi_28447_: f32;
    var phi_28444_: vec3<f32>;
    var phi_28446_: f32;
    var phi_28443_: vec3<f32>;
    var phi_28449_: vec3<f32>;
    var phi_28448_: f32;
    var local_49: f32;
    var local_50: f32;
    var phi_28509_: f32;
    var phi_28508_: f32;
    var phi_28507_: f32;
    var phi_28506_: i32;
    var phi_28516_: f32;
    var phi_28524_: f32;
    var phi_28520_: f32;
    var phi_28515_: f32;
    var phi_28511_: i32;
    var phi_31137_: f32;
    var phi_11190_: bool;
    var phi_11198_: bool;
    var local_51: f32;
    var phi_31141_: f32;
    var phi_31149_: f32;
    var phi_31148_: f32;
    var phi_31146_: f32;
    var phi_31138_: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var phi_28510_: f32;
    var phi_28529_: f32;
    var phi_29727_: f32;
    var phi_29726_: f32;
    var phi_29371_: vec3<f32>;
    var phi_28899_: vec4<f32>;
    var phi_29025_: vec4<f32>;
    var phi_29026_: vec4<f32>;
    var phi_29027_: vec4<f32>;
    var phi_29028_: f32;
    var phi_29053_: vec4<f32>;
    var phi_29065_: vec4<f32>;
    var phi_29066_: vec4<f32>;
    var phi_29067_: vec4<f32>;
    var phi_29146_: f32;
    var phi_29830_: f32;
    var phi_30639_: vec3<f32>;
    var phi_30638_: i32;
    var local_56: vec3<f32>;
    var phi_30640_: vec3<f32>;
    var phi_30650_: vec3<f32>;
    var phi_30649_: i32;
    var phi_31130_: f32;
    var phi_31207_: vec3<f32>;
    var phi_31206_: vec3<f32>;
    var local_57: vec3<f32>;
    var phi_30799_: vec3<f32>;
    var phi_30769_: vec3<f32>;
    var phi_30662_: f32;
    var phi_30659_: vec3<f32>;
    var phi_30656_: f32;
    var phi_30655_: f32;
    var phi_30654_: i32;
    var phi_31236_: f32;
    var phi_31233_: vec3<f32>;
    var phi_31234_: f32;
    var phi_31231_: vec3<f32>;
    var phi_31222_: f32;
    var phi_31217_: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: f32;
    var local_63: f32;
    var local_64: vec3<f32>;
    var local_65: f32;
    var local_66: f32;
    var phi_30747_: f32;
    var phi_30728_: vec3<f32>;
    var phi_30719_: f32;
    var phi_30696_: bool;
    var phi_30779_: vec3<f32>;
    var phi_30780_: vec3<f32>;
    var phi_30812_: vec3<f32>;
    var phi_30813_: vec3<f32>;
    var phi_30809_: u32;
    var phi_15081_: bool;
    var phi_15088_: bool;
    var phi_15095_: bool;
    var phi_15102_: bool;
    var phi_31023_: vec2<f32>;
    var phi_31021_: f32;
    var phi_31020_: f32;
    var phi_31019_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_31011_: f32;
    var phi_31008_: i32;
    var phi_31017_: f32;
    var phi_31014_: i32;
    var local_69: f32;
    var phi_31018_: f32;
    var phi_31022_: f32;
    var phi_15174_: bool;
    var phi_30991_: i32;
    var phi_30990_: i32;
    var phi_30988_: f32;
    var phi_31007_: vec2<f32>;
    var phi_31005_: f32;
    var phi_31004_: f32;
    var phi_31003_: i32;
    var local_70: f32;
    var local_71: f32;
    var phi_30995_: f32;
    var phi_30992_: i32;
    var phi_31001_: f32;
    var phi_30998_: i32;
    var local_72: f32;
    var phi_31002_: f32;
    var phi_31006_: f32;
    var phi_31024_: f32;
    var phi_31087_: vec3<f32>;
    var phi_30811_: vec3<f32>;
    var phi_29176_: vec4<f32>;
    var phi_29190_: vec4<f32>;
    var phi_29191_: vec4<f32>;
    var phi_29192_: vec4<f32>;
    var phi_29381_: f32;
    var phi_29380_: f32;
    var phi_29681_: f32;
    var phi_29680_: f32;
    var phi_29679_: vec3<f32>;
    var phi_29710_: vec3<f32>;
    var phi_29709_: vec3<f32>;
    var phi_29714_: f32;
    var phi_29713_: f32;
    var phi_29844_: vec3<f32>;
    var phi_29747_: vec3<f32>;
    var phi_29746_: i32;
    var local_73: vec3<f32>;
    var phi_29750_: i32;
    var phi_29751_: i32;
    var phi_29757_: i32;
    var phi_29758_: i32;
    var phi_29801_: vec3<f32>;
    var phi_29789_: vec2<f32>;
    var phi_29765_: vec3<f32>;
    var phi_6583_: bool;
    var phi_29785_: f32;
    var phi_29784_: vec3<f32>;
    var phi_29783_: i32;
    var local_74: vec3<f32>;
    var local_75: f32;
    var phi_29786_: vec3<f32>;
    var phi_29810_: vec3<f32>;
    var phi_29851_: vec3<f32>;
    var phi_29850_: i32;
    var phi_30633_: f32;
    var phi_31151_: vec3<f32>;
    var phi_31150_: vec3<f32>;
    var phi_29852_: vec3<f32>;
    var phi_29875_: i32;
    var phi_29876_: i32;
    var phi_29882_: i32;
    var phi_29883_: i32;
    var phi_29889_: vec3<f32>;
    var phi_29971_: vec3<f32>;
    var phi_29905_: f32;
    var phi_29904_: i32;
    var phi_29906_: f32;
    var phi_29907_: vec3<f32>;
    var phi_29908_: vec3<f32>;
    var phi_29909_: i32;
    var phi_29910_: i32;
    var phi_29916_: vec2<u32>;
    var phi_29918_: vec2<u32>;
    var phi_29921_: vec2<u32>;
    var phi_29922_: vec2<u32>;
    var phi_29923_: i32;
    var phi_29924_: i32;
    var phi_29930_: vec2<u32>;
    var phi_29932_: vec2<u32>;
    var phi_29935_: vec2<u32>;
    var phi_29936_: vec2<u32>;
    var phi_31165_: vec3<f32>;
    var phi_31164_: f32;
    var local_76: f32;
    var local_77: vec3<f32>;
    var phi_6705_: bool;
    var phi_30046_: f32;
    var phi_30045_: vec3<f32>;
    var phi_30044_: i32;
    var local_78: vec3<f32>;
    var local_79: f32;
    var phi_30047_: vec3<f32>;
    var phi_30081_: vec3<f32>;
    var phi_30080_: vec3<f32>;
    var phi_30394_: vec3<f32>;
    var phi_30339_: vec3<f32>;
    var phi_30286_: vec3<f32>;
    var phi_30199_: vec3<f32>;
    var phi_30194_: vec3<f32>;
    var phi_30192_: vec2<f32>;
    var phi_30190_: f32;
    var phi_30187_: vec3<f32>;
    var phi_30185_: vec3<f32>;
    var phi_30184_: f32;
    var phi_30183_: f32;
    var phi_30182_: i32;
    var phi_30204_: vec3<f32>;
    var phi_31188_: vec3<f32>;
    var phi_31194_: f32;
    var phi_31191_: vec3<f32>;
    var phi_31200_: vec3<f32>;
    var phi_31198_: vec3<f32>;
    var phi_31196_: vec2<f32>;
    var phi_31199_: vec3<f32>;
    var phi_31197_: vec3<f32>;
    var phi_31195_: vec2<f32>;
    var phi_31192_: f32;
    var phi_31189_: vec3<f32>;
    var phi_31185_: vec3<f32>;
    var phi_31180_: f32;
    var phi_31175_: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: f32;
    var local_83: vec3<f32>;
    var local_84: vec3<f32>;
    var local_85: vec3<f32>;
    var phi_30274_: vec3<f32>;
    var local_86: f32;
    var local_87: f32;
    var local_88: f32;
    var local_89: vec3<f32>;
    var local_90: f32;
    var local_91: f32;
    var local_92: vec2<f32>;
    var local_93: vec3<f32>;
    var phi_30195_: vec3<f32>;
    var local_94: vec2<f32>;
    var local_95: vec3<f32>;
    var phi_30200_: vec3<f32>;
    var local_96: f32;
    var local_97: f32;
    var local_98: vec2<f32>;
    var phi_30275_: f32;
    var phi_30265_: vec3<f32>;
    var phi_30256_: vec3<f32>;
    var phi_30247_: f32;
    var phi_30239_: vec3<f32>;
    var phi_30232_: vec3<f32>;
    var phi_30225_: vec2<f32>;
    var phi_30224_: bool;
    var phi_30296_: vec3<f32>;
    var phi_30297_: vec3<f32>;
    var local_99: bool;
    var phi_30366_: vec3<f32>;
    var local_100: i32;
    var phi_30367_: vec3<f32>;
    var phi_30591_: vec3<f32>;
    var phi_30590_: vec3<f32>;
    var phi_30404_: u32;
    var phi_22078_: bool;
    var phi_22085_: bool;
    var phi_22092_: bool;
    var phi_22099_: bool;
    var phi_30440_: vec2<f32>;
    var phi_30438_: f32;
    var phi_30437_: f32;
    var phi_30436_: i32;
    var local_101: f32;
    var local_102: f32;
    var phi_30428_: f32;
    var phi_30425_: i32;
    var phi_30434_: f32;
    var phi_30431_: i32;
    var local_103: f32;
    var phi_30435_: f32;
    var phi_30439_: f32;
    var phi_22171_: bool;
    var phi_30408_: i32;
    var phi_30407_: i32;
    var phi_30405_: f32;
    var phi_30424_: vec2<f32>;
    var phi_30422_: f32;
    var phi_30421_: f32;
    var phi_30420_: i32;
    var local_104: f32;
    var local_105: f32;
    var phi_30412_: f32;
    var phi_30409_: i32;
    var phi_30418_: f32;
    var phi_30415_: i32;
    var local_106: f32;
    var phi_30419_: f32;
    var phi_30423_: f32;
    var phi_30441_: f32;
    var phi_30588_: vec3<f32>;
    var phi_30814_: vec3<f32>;
    var phi_30815_: vec3<f32>;
    var phi_30810_: vec3<f32>;
    var phi_30913_: f32;
    var phi_30916_: f32;
    var phi_30939_: vec3<f32>;
    var phi_30938_: i32;
    var local_107: vec3<f32>;
    var phi_30940_: vec3<f32>;
    var phi_30944_: vec3<f32>;
    var phi_30943_: i32;
    var phi_30983_: f32;
    var phi_31247_: vec3<f32>;
    var phi_31246_: vec3<f32>;
    var phi_30945_: vec3<f32>;
    var phi_30980_: vec3<f32>;
    var phi_30981_: vec3<f32>;
    var phi_30982_: vec2<f32>;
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

    let _e352 = global_15.member_2;
    let _e354 = global_28;
    let _e358 = global_15.member_2[2u];
    let _e361 = global_15.member_3;
    let _e366 = global_15.member_3[2u];
    let _e368 = vec2<f32>((dot(_e352.xy, _e354) + _e358), (dot(_e361.xy, _e354) + _e366));
    let _e371 = global_15.member_7[0u];
    let _e372 = (_e371 > 0f);
    if _e372 {
        let _e375 = global_15.member_7[1u];
        let _e376 = global_18;
        let _e377 = global_19;
        let _e378 = global_20;
        let _e381 = global_8;
        let _e384 = normalize((transpose(mat3x3<f32>(_e376, _e377, _e378)) * normalize(_e381)));
        let _e387 = max((abs(_e384) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e388 = (_e387 * _e387);
        let _e396 = (_e388 / vec3(max(((_e388.x + _e388.y) + _e388.z), 0.00000001f)));
        let _e397 = global_17;
        let _e398 = (_e397 * _e371);
        let _e399 = dpdx(_e397);
        let _e400 = (_e399 * _e371);
        let _e401 = dpdy(_e397);
        let _e402 = (_e401 * _e371);
        let _e404 = global_15.member_7;
        let _e405 = _e404.zw;
        let _e408 = ((_e375 > 0.5f) && (_e375 < 1.5f));
        if _e408 {
            phi_28111_ = _e398.yz;
        } else {
            phi_28111_ = vec2<f32>(_e398.z, -(_e398.y));
        }
        let _e415 = phi_28111_;
        let _e416 = (_e415 + _e405);
        let _e417 = (_e375 > 1.5f);
        if _e417 {
            phi_28112_ = _e398.zx;
        } else {
            phi_28112_ = _e398.xz;
        }
        let _e421 = phi_28112_;
        let _e422 = (_e421 + _e405);
        if _e408 {
            phi_28113_ = _e398.yx;
        } else {
            phi_28113_ = vec2<f32>(_e398.x, -(_e398.y));
        }
        let _e429 = phi_28113_;
        let _e430 = (_e429 + _e405);
        if _e408 {
            phi_28114_ = _e400.yz;
        } else {
            phi_28114_ = vec2<f32>(_e400.z, -(_e400.y));
        }
        let _e437 = phi_28114_;
        if _e408 {
            phi_28115_ = _e402.yz;
        } else {
            phi_28115_ = vec2<f32>(_e402.z, -(_e402.y));
        }
        let _e444 = phi_28115_;
        let _e449 = vec4<f32>(_e437.x, _e437.y, _e444.x, _e444.y);
        if _e417 {
            phi_28116_ = _e400.zx;
        } else {
            phi_28116_ = _e400.xz;
        }
        let _e453 = phi_28116_;
        if _e417 {
            phi_28117_ = _e402.zx;
        } else {
            phi_28117_ = _e402.xz;
        }
        let _e457 = phi_28117_;
        let _e462 = vec4<f32>(_e453.x, _e453.y, _e457.x, _e457.y);
        if _e408 {
            phi_28118_ = _e400.yx;
        } else {
            phi_28118_ = vec2<f32>(_e400.x, -(_e400.y));
        }
        let _e469 = phi_28118_;
        if _e408 {
            phi_28119_ = _e402.yx;
        } else {
            phi_28119_ = vec2<f32>(_e402.x, -(_e402.y));
        }
        let _e476 = phi_28119_;
        let _e481 = vec4<f32>(_e469.x, _e469.y, _e476.x, _e476.y);
        phi_28120_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e396.x > 0f) {
            let _e486 = textureSampleGrad(global_29, global_12, _e416, _e449.xy, _e449.zw);
            phi_28120_ = (_e486 * _e396.x);
        }
        let _e489 = phi_28120_;
        phi_28121_ = _e489;
        if (_e396.y > 0f) {
            let _e494 = textureSampleGrad(global_29, global_12, _e422, _e462.xy, _e462.zw);
            phi_28121_ = (_e489 + (_e494 * _e396.y));
        }
        let _e498 = phi_28121_;
        phi_28122_ = _e498;
        if (_e396.z > 0f) {
            let _e503 = textureSampleGrad(global_29, global_12, _e430, _e481.xy, _e481.zw);
            phi_28122_ = (_e498 + (_e503 * _e396.z));
        }
        let _e507 = phi_28122_;
        phi_28293_ = _e481;
        phi_28271_ = _e430;
        phi_28244_ = _e462;
        phi_28224_ = _e422;
        phi_28199_ = _e449;
        phi_28180_ = _e416;
        phi_28161_ = _e396;
        phi_28141_ = _e384;
        phi_28123_ = _e507;
    } else {
        let _e508 = textureSample(global_29, global_12, _e368);
        phi_28293_ = vec4<f32>();
        phi_28271_ = vec2<f32>();
        phi_28244_ = vec4<f32>();
        phi_28224_ = vec2<f32>();
        phi_28199_ = vec4<f32>();
        phi_28180_ = vec2<f32>();
        phi_28161_ = vec3<f32>();
        phi_28141_ = vec3<f32>();
        phi_28123_ = _e508;
    }
    let _e510 = phi_28293_;
    let _e512 = phi_28271_;
    let _e514 = phi_28244_;
    let _e516 = phi_28224_;
    let _e518 = phi_28199_;
    let _e520 = phi_28180_;
    let _e522 = phi_28161_;
    let _e524 = phi_28141_;
    let _e526 = phi_28123_;
    let _e527 = global_30;
    let _e528 = _e527.xyz;
    let _e530 = global_15.member;
    let _e533 = _e526.xyz;
    let _e536 = global_30[3u];
    let _e539 = global_15.member[3u];
    let _e543 = global_31;
    let _e545 = (((_e528 * _e530.xyz) * _e533) * _e543.xyz);
    let _e547 = global_31[3u];
    let _e551 = global_15.member_1[0u];
    phi_28126_ = _e545;
    if (_e551 > 0.5f) {
        let _e553 = global_10;
        let _e556 = floor((_e553.xz * vec2<f32>(0.5f, 0.5f)));
        let _e560 = abs((_e556.x + _e556.y));
        phi_28126_ = (_e545 * select(0.75f, 1f, ((_e560 - (floor((_e560 / 2f)) * 2f)) < 0.5f)));
    }
    let _e569 = phi_28126_;
    let _e572 = global_15.member_3[3u];
    phi_29295_ = vec2<f32>(0f, 0f);
    phi_29210_ = 0f;
    phi_28321_ = _e569;
    if (_e572 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e577 = global_15.member_2[3u];
                let _e579 = vec4<f32>(_e577, _e572, 0f, 0f).xyy;
                let _e581 = floor((_e579 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e583 = (_e579 - (_e581 * 65536f));
                let _e585 = floor((_e583 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e587 = (_e583 - (_e585 * 256f));
                let _e599 = (_e581.y - 128f);
                let _e606 = (floor((_e599 * 0.03125f)) * 0.33333334f);
                let _e610 = global_8;
                let _e611 = normalize(_e610);
                let _e612 = global_16;
                let _e613 = _e612.xyz;
                let _e614 = dot(_e611, _e613);
                let _e620 = ((_e614 / max(length((_e613 - (_e611 * _e614))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e587.x, _e585.x, _e581.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_108 = (vec2<f32>(_e587.y, _e585.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e620) < -2f) {
                    phi_28124_ = 0f;
                    break;
                }
                let _e623 = global_17;
                let _e624 = (_e623 * (4f * exp2(((_e599 - (floor((_e599 / 32f)) * 32f)) * 0.33333334f))));
                let _e625 = floor(_e624);
                let _e626 = (_e624 - _e625);
                let _e630 = ((_e626 * _e626) * (vec3<f32>(3f, 3f, 3f) - (_e626 * 2f)));
                let _e632 = bitcast<vec3<u32>>(vec3<i32>(_e625));
                let _e641 = ((((_e632.x * 1597334677u) ^ (_e632.y * 3812015801u)) ^ (_e632.z * 2798796415u)) * 1597334677u);
                let _e650 = bitcast<vec3<u32>>(vec3<i32>((_e625 + vec3<f32>(1f, 0f, 0f))));
                let _e659 = ((((_e650.x * 1597334677u) ^ (_e650.y * 3812015801u)) ^ (_e650.z * 2798796415u)) * 1597334677u);
                let _e670 = bitcast<vec3<u32>>(vec3<i32>((_e625 + vec3<f32>(0f, 1f, 0f))));
                let _e679 = ((((_e670.x * 1597334677u) ^ (_e670.y * 3812015801u)) ^ (_e670.z * 2798796415u)) * 1597334677u);
                let _e688 = bitcast<vec3<u32>>(vec3<i32>((_e625 + vec3<f32>(1f, 1f, 0f))));
                let _e697 = ((((_e688.x * 1597334677u) ^ (_e688.y * 3812015801u)) ^ (_e688.z * 2798796415u)) * 1597334677u);
                let _e709 = bitcast<vec3<u32>>(vec3<i32>((_e625 + vec3<f32>(0f, 0f, 1f))));
                let _e718 = ((((_e709.x * 1597334677u) ^ (_e709.y * 3812015801u)) ^ (_e709.z * 2798796415u)) * 1597334677u);
                let _e727 = bitcast<vec3<u32>>(vec3<i32>((_e625 + vec3<f32>(1f, 0f, 1f))));
                let _e736 = ((((_e727.x * 1597334677u) ^ (_e727.y * 3812015801u)) ^ (_e727.z * 2798796415u)) * 1597334677u);
                let _e746 = bitcast<vec3<u32>>(vec3<i32>((_e625 + vec3<f32>(0f, 1f, 1f))));
                let _e755 = ((((_e746.x * 1597334677u) ^ (_e746.y * 3812015801u)) ^ (_e746.z * 2798796415u)) * 1597334677u);
                let _e764 = bitcast<vec3<u32>>(vec3<i32>((_e625 + vec3<f32>(1f, 1f, 1f))));
                let _e773 = ((((_e764.x * 1597334677u) ^ (_e764.y * 3812015801u)) ^ (_e764.z * 2798796415u)) * 1597334677u);
                let _e786 = ((_e624 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e787 = floor(_e786);
                let _e788 = (_e786 - _e787);
                let _e792 = ((_e788 * _e788) * (vec3<f32>(3f, 3f, 3f) - (_e788 * 2f)));
                let _e794 = bitcast<vec3<u32>>(vec3<i32>(_e787));
                let _e803 = ((((_e794.x * 1597334677u) ^ (_e794.y * 3812015801u)) ^ (_e794.z * 2798796415u)) * 1597334677u);
                let _e812 = bitcast<vec3<u32>>(vec3<i32>((_e787 + vec3<f32>(1f, 0f, 0f))));
                let _e821 = ((((_e812.x * 1597334677u) ^ (_e812.y * 3812015801u)) ^ (_e812.z * 2798796415u)) * 1597334677u);
                let _e832 = bitcast<vec3<u32>>(vec3<i32>((_e787 + vec3<f32>(0f, 1f, 0f))));
                let _e841 = ((((_e832.x * 1597334677u) ^ (_e832.y * 3812015801u)) ^ (_e832.z * 2798796415u)) * 1597334677u);
                let _e850 = bitcast<vec3<u32>>(vec3<i32>((_e787 + vec3<f32>(1f, 1f, 0f))));
                let _e859 = ((((_e850.x * 1597334677u) ^ (_e850.y * 3812015801u)) ^ (_e850.z * 2798796415u)) * 1597334677u);
                let _e871 = bitcast<vec3<u32>>(vec3<i32>((_e787 + vec3<f32>(0f, 0f, 1f))));
                let _e880 = ((((_e871.x * 1597334677u) ^ (_e871.y * 3812015801u)) ^ (_e871.z * 2798796415u)) * 1597334677u);
                let _e889 = bitcast<vec3<u32>>(vec3<i32>((_e787 + vec3<f32>(1f, 0f, 1f))));
                let _e898 = ((((_e889.x * 1597334677u) ^ (_e889.y * 3812015801u)) ^ (_e889.z * 2798796415u)) * 1597334677u);
                let _e908 = bitcast<vec3<u32>>(vec3<i32>((_e787 + vec3<f32>(0f, 1f, 1f))));
                let _e917 = ((((_e908.x * 1597334677u) ^ (_e908.y * 3812015801u)) ^ (_e908.z * 2798796415u)) * 1597334677u);
                let _e926 = bitcast<vec3<u32>>(vec3<i32>((_e787 + vec3<f32>(1f, 1f, 1f))));
                let _e935 = ((((_e926.x * 1597334677u) ^ (_e926.y * 3812015801u)) ^ (_e926.z * 2798796415u)) * 1597334677u);
                let _e948 = mix(0.45f, 0.05f, _e606);
                phi_28124_ = smoothstep(-(_e948), _e948, ((_e620 + -24.45f) + ((((mix(mix(mix((f32(((_e641 ^ (_e641 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e659 ^ (_e659 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e630.x), mix((f32(((_e679 ^ (_e679 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e697 ^ (_e697 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e630.x), _e630.y), mix(mix((f32(((_e718 ^ (_e718 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e736 ^ (_e736 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e630.x), mix((f32(((_e755 ^ (_e755 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e773 ^ (_e773 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e630.x), _e630.y), _e630.z) * 0.65f) + (mix(mix(mix((f32(((_e803 ^ (_e803 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e821 ^ (_e821 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e792.x), mix((f32(((_e841 ^ (_e841 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e859 ^ (_e859 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e792.x), _e792.y), mix(mix((f32(((_e880 ^ (_e880 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e898 ^ (_e898 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e792.x), mix((f32(((_e917 ^ (_e917 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e935 ^ (_e935 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e792.x), _e792.y), _e792.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e606))));
                break;
            }
        }
        let _e957 = phi_28124_;
        let _e959 = local_28;
        let _e10343 = local_108;
        phi_29295_ = _e10343;
        phi_29210_ = _e957;
        phi_28321_ = mix(_e569, ((_e528 * _e959) * mix(vec3<f32>(1f, 1f, 1f), (_e533 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e957));
    }
    let _e967 = phi_29295_;
    let _e969 = phi_29210_;
    let _e971 = phi_28321_;
    let _e972 = global_8;
    let _e973 = normalize(_e972);
    let _e976 = global_15.member_6[3u];
    let _e977 = (_e976 < -0.5f);
    phi_29082_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_28138_ = _e524;
    phi_28130_ = _e973;
    if _e977 {
        let _e978 = textureSample(global_27, global_12, _e354);
        let _e979 = global_16;
        let _e980 = _e979.xyz;
        let _e983 = (_e980 - (_e973 * dot(_e973, _e980)));
        phi_28129_ = _e973;
        if (dot(_e983, _e983) > 0.000000000001f) {
            let _e986 = normalize(_e983);
            let _e989 = global_16[3u];
            phi_28129_ = normalize((((_e986 * ((_e978.x * 2f) - 1f)) + ((cross(_e973, _e986) * select(1f, -1f, (_e989 < 0f))) * ((_e978.y * 2f) - 1f))) + (_e973 * ((_e978.z * 2f) - 1f))));
        }
        let _e1009 = phi_28129_;
        phi_28156_ = _e524;
        if _e372 {
            let _e1010 = global_18;
            let _e1011 = global_19;
            let _e1012 = global_20;
            phi_28156_ = normalize((transpose(mat3x3<f32>(_e1010, _e1011, _e1012)) * _e1009));
        }
        let _e1018 = phi_28156_;
        phi_29082_ = _e978;
        phi_28138_ = _e1018;
        phi_28130_ = _e1009;
    }
    let _e1020 = phi_29082_;
    let _e1022 = phi_28138_;
    let _e1024 = phi_28130_;
    let _e1027 = global_15.member_6[1u];
    let _e1028 = (_e1027 > 0.5f);
    if (_e1028 && _e372) {
        let _e1032 = global_15.member_7[1u];
        let _e1035 = ((_e1032 > 0.5f) && (_e1032 < 1.5f));
        let _e1037 = sign((_e1022 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_28262_ = vec3<f32>(0f, 0f, 0f);
        if (_e522.x > 0f) {
            let _e1040 = vec3(_e1035);
            let _e1041 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1040);
            let _e1042 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1040);
            let _e1044 = vec3<f32>(_e1037.x, 0f, 0f);
            let _e1047 = textureSampleGrad(global_21, global_12, _e520, _e518.xy, _e518.zw);
            let _e1050 = global_15.member_6[2u];
            if (_e1050 > 0.5f) {
                if (_e1050 > 1.5f) {
                    phi_28211_ = _e1047.xw;
                } else {
                    phi_28211_ = _e1047.xy;
                }
                let _e1056 = phi_28211_;
                let _e1058 = ((_e1056 * 2f) - vec2<f32>(1f, 1f));
                phi_28212_ = vec3<f32>(_e1058.x, _e1058.y, sqrt(clamp((1f - dot(_e1058, _e1058)), 0f, 1f)));
            } else {
                phi_28212_ = ((_e1047.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1070 = phi_28212_;
            let _e1073 = global_15.member_4[2u];
            let _e1075 = (_e1070.xy * _e1073);
            let _e1080 = vec3<f32>(_e1075.x, _e1070.y, _e1070.z);
            let _e1090 = (vec3<f32>(dot(_e1022, _e1041), dot(_e1022, _e1042), dot(_e1022, _e1044)) + vec3<f32>(0f, 0f, 1f));
            let _e1091 = (vec3<f32>(_e1080.x, _e1075.y, _e1080.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1097 = (((_e1090 * dot(_e1090, _e1091)) / vec3(_e1090.z)) - _e1091);
            phi_28262_ = ((((_e1041 * _e1097.x) + (_e1042 * _e1097.y)) + (_e1044 * _e1097.z)) * _e522.x);
        }
        let _e1108 = phi_28262_;
        phi_28311_ = _e1108;
        if (_e522.y > 0f) {
            let _e1112 = vec3((_e1032 > 1.5f));
            let _e1113 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1112);
            let _e1114 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1112);
            let _e1116 = vec3<f32>(0f, _e1037.y, 0f);
            let _e1119 = textureSampleGrad(global_21, global_12, _e516, _e514.xy, _e514.zw);
            let _e1122 = global_15.member_6[2u];
            if (_e1122 > 0.5f) {
                if (_e1122 > 1.5f) {
                    phi_28255_ = _e1119.xw;
                } else {
                    phi_28255_ = _e1119.xy;
                }
                let _e1128 = phi_28255_;
                let _e1130 = ((_e1128 * 2f) - vec2<f32>(1f, 1f));
                phi_28256_ = vec3<f32>(_e1130.x, _e1130.y, sqrt(clamp((1f - dot(_e1130, _e1130)), 0f, 1f)));
            } else {
                phi_28256_ = ((_e1119.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1142 = phi_28256_;
            let _e1145 = global_15.member_4[2u];
            let _e1147 = (_e1142.xy * _e1145);
            let _e1152 = vec3<f32>(_e1147.x, _e1142.y, _e1142.z);
            let _e1162 = (vec3<f32>(dot(_e1022, _e1113), dot(_e1022, _e1114), dot(_e1022, _e1116)) + vec3<f32>(0f, 0f, 1f));
            let _e1163 = (vec3<f32>(_e1152.x, _e1147.y, _e1152.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1169 = (((_e1162 * dot(_e1162, _e1163)) / vec3(_e1162.z)) - _e1163);
            phi_28311_ = (_e1108 + ((((_e1113 * _e1169.x) + (_e1114 * _e1169.y)) + (_e1116 * _e1169.z)) * _e522.y));
        }
        let _e1181 = phi_28311_;
        phi_28312_ = _e1181;
        if (_e522.z > 0f) {
            let _e1184 = vec3(_e1035);
            let _e1185 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1184);
            let _e1186 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1184);
            let _e1188 = vec3<f32>(0f, 0f, _e1037.z);
            let _e1191 = textureSampleGrad(global_21, global_12, _e512, _e510.xy, _e510.zw);
            let _e1194 = global_15.member_6[2u];
            if (_e1194 > 0.5f) {
                if (_e1194 > 1.5f) {
                    phi_28304_ = _e1191.xw;
                } else {
                    phi_28304_ = _e1191.xy;
                }
                let _e1200 = phi_28304_;
                let _e1202 = ((_e1200 * 2f) - vec2<f32>(1f, 1f));
                phi_28305_ = vec3<f32>(_e1202.x, _e1202.y, sqrt(clamp((1f - dot(_e1202, _e1202)), 0f, 1f)));
            } else {
                phi_28305_ = ((_e1191.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1214 = phi_28305_;
            let _e1217 = global_15.member_4[2u];
            let _e1219 = (_e1214.xy * _e1217);
            let _e1224 = vec3<f32>(_e1219.x, _e1214.y, _e1214.z);
            let _e1234 = (vec3<f32>(dot(_e1022, _e1185), dot(_e1022, _e1186), dot(_e1022, _e1188)) + vec3<f32>(0f, 0f, 1f));
            let _e1235 = (vec3<f32>(_e1224.x, _e1219.y, _e1224.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1241 = (((_e1234 * dot(_e1234, _e1235)) / vec3(_e1234.z)) - _e1235);
            phi_28312_ = (_e1181 + ((((_e1185 * _e1241.x) + (_e1186 * _e1241.y)) + (_e1188 * _e1241.z)) * _e522.z));
        }
        let _e1253 = phi_28312_;
        let _e1254 = global_18;
        let _e1255 = global_19;
        let _e1256 = global_20;
        let _e1259 = cross(_e1254, _e1255);
        phi_28313_ = normalize(((mat3x3<f32>(cross(_e1255, _e1256), cross(_e1256, _e1254), _e1259) * _e1253) * select(1f, -1f, (dot(_e1259, _e1256) < 0f))));
    } else {
        phi_28314_ = _e1024;
        if _e1028 {
            let _e1267 = global_16;
            let _e1268 = _e1267.xyz;
            let _e1271 = (_e1268 - (_e1024 * dot(_e1024, _e1268)));
            phi_28315_ = _e1024;
            if (dot(_e1271, _e1271) > 0.000000000001f) {
                let _e1274 = normalize(_e1271);
                let _e1277 = global_16[3u];
                let _e1281 = textureSample(global_21, global_12, _e368);
                let _e1284 = global_15.member_6[2u];
                if (_e1284 > 0.5f) {
                    if (_e1284 > 1.5f) {
                        phi_28132_ = _e1281.xw;
                    } else {
                        phi_28132_ = _e1281.xy;
                    }
                    let _e1290 = phi_28132_;
                    let _e1292 = ((_e1290 * 2f) - vec2<f32>(1f, 1f));
                    phi_28133_ = vec3<f32>(_e1292.x, _e1292.y, sqrt(clamp((1f - dot(_e1292, _e1292)), 0f, 1f)));
                } else {
                    phi_28133_ = ((_e1281.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1304 = phi_28133_;
                let _e1307 = global_15.member_4[2u];
                let _e1309 = (_e1304.xy * _e1307);
                phi_28315_ = normalize((((_e1274 * _e1309.x) + ((cross(_e1024, _e1274) * select(1f, -1f, (_e1277 < 0f))) * _e1309.y)) + (_e1024 * _e1304.z)));
            }
            let _e1320 = phi_28315_;
            phi_28314_ = _e1320;
        }
        let _e1322 = phi_28314_;
        phi_28313_ = _e1322;
    }
    let _e1324 = phi_28313_;
    switch bitcast<i32>(0u) {
        default: {
            let _e1328 = global.member_38[0u];
            let _e1331 = global.member_38[1u];
            let _e1334 = global.member_38[2u];
            if (((_e1328 + _e1331) + _e1334) <= 0f) {
                phi_29592_ = 0f;
                phi_29495_ = 0f;
                phi_29394_ = 0f;
                phi_28366_ = _e971;
                phi_28363_ = _e1324;
                break;
            }
            let _e1338 = global_9;
            let _e1340 = (_e973 * select(-1f, 1f, _e1338));
            let _e1341 = global_10;
            switch bitcast<i32>(0u) {
                default: {
                    let _e1345 = global.member_39[0u];
                    if (_e1345 < 0.5f) {
                        phi_28335_ = 1f;
                        break;
                    }
                    let _e1348 = global.member_37;
                    let _e1350 = (_e1341 + (_e1340 * 0.04f));
                    let _e1355 = (_e1348 * vec4<f32>(_e1350.x, _e1350.y, _e1350.z, 1f));
                    let _e1357 = (_e1355.x <= 0f);
                    phi_8958_ = _e1357;
                    if !(_e1357) {
                        phi_8958_ = (_e1355.y <= 0f);
                    }
                    let _e1362 = phi_8958_;
                    phi_8965_ = _e1362;
                    if !(_e1362) {
                        phi_8965_ = (_e1355.x >= 1f);
                    }
                    let _e1366 = phi_8965_;
                    phi_8972_ = _e1366;
                    if !(_e1366) {
                        phi_8972_ = (_e1355.y >= 1f);
                    }
                    let _e1371 = phi_8972_;
                    if _e1371 {
                        phi_28335_ = 1f;
                        break;
                    }
                    let _e1374 = ((_e1355.xy * _e1345) - vec2<f32>(0.5f, 0.5f));
                    let _e1375 = floor(_e1374);
                    let _e1376 = (_e1374 - _e1375);
                    let _e1377 = i32(_e1345);
                    phi_28334_ = 0i;
                    loop {
                        let _e1379 = phi_28334_;
                        if (_e1379 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1389 = clamp((vec2<i32>(_e1375) + vec2<i32>((_e1379 & 1i), (_e1379 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1377 - 1i)));
                            let _e1396 = global_7.member[((_e1389.y * _e1377) + _e1389.x)];
                            let _e1400 = global.member_39[3u];
                            local_27[_e1379] = select(0f, 1f, (_e1355.z <= (_e1396 + _e1400)));
                            phi_28334_ = (_e1379 + 1i);
                        }
                    }
                    let _e1407 = local_27[0i];
                    let _e1409 = local_27[1i];
                    let _e1413 = local_27[2i];
                    let _e1415 = local_27[3i];
                    phi_28335_ = mix(mix(_e1407, _e1409, _e1376.x), mix(_e1413, _e1415, _e1376.x), _e1376.y);
                    break;
                }
            }
            let _e1420 = phi_28335_;
            if (_e1420 <= 0f) {
                phi_29592_ = 0f;
                phi_29495_ = 0f;
                phi_29394_ = 0f;
                phi_28366_ = _e971;
                phi_28363_ = _e1324;
                break;
            }
            let _e1423 = _e1341.xz;
            let _e1424 = (_e1423 * 1.3f);
            let _e1425 = floor(_e1424);
            let _e1426 = (_e1424 - _e1425);
            let _e1430 = ((_e1426 * _e1426) * (vec2<f32>(3f, 3f) - (_e1426 * 2f)));
            let _e1434 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1425)) + vec2<i32>(32768i, 32768i)));
            let _e1440 = (((_e1434.x * 1597334677u) ^ (_e1434.y * 3812015801u)) * 1597334677u);
            let _e1451 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1425 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1457 = (((_e1451.x * 1597334677u) ^ (_e1451.y * 3812015801u)) * 1597334677u);
            let _e1470 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1425 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1476 = (((_e1470.x * 1597334677u) ^ (_e1470.y * 3812015801u)) * 1597334677u);
            let _e1487 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1425 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1493 = (((_e1487.x * 1597334677u) ^ (_e1487.y * 3812015801u)) * 1597334677u);
            let _e1504 = (_e1423 * 6.1f);
            let _e1505 = floor(_e1504);
            let _e1506 = (_e1504 - _e1505);
            let _e1510 = ((_e1506 * _e1506) * (vec2<f32>(3f, 3f) - (_e1506 * 2f)));
            let _e1514 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1505)) + vec2<i32>(32768i, 32768i)));
            let _e1520 = (((_e1514.x * 1597334677u) ^ (_e1514.y * 3812015801u)) * 1597334677u);
            let _e1531 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1505 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1537 = (((_e1531.x * 1597334677u) ^ (_e1531.y * 3812015801u)) * 1597334677u);
            let _e1550 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1505 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1556 = (((_e1550.x * 1597334677u) ^ (_e1550.y * 3812015801u)) * 1597334677u);
            let _e1567 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1505 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1573 = (((_e1567.x * 1597334677u) ^ (_e1567.y * 3812015801u)) * 1597334677u);
            let _e1587 = (((mix(mix((f32(((_e1440 ^ (_e1440 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1457 ^ (_e1457 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1430.x), mix((f32(((_e1476 ^ (_e1476 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1493 ^ (_e1493 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1430.x), _e1430.y) * 0.65f) + (mix(mix((f32(((_e1520 ^ (_e1520 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1537 ^ (_e1537 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1510.x), mix((f32(((_e1556 ^ (_e1556 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1573 ^ (_e1573 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1510.x), _e1510.y) * 0.35f)) - 0.5f);
            let _e1594 = ((_e1334 * _e1420) * smoothstep(0f, 0.18f, ((mix(_e1340.y, _e1324.y, 0.35f) + (_e1587 * 0.4f)) - mix(1.05f, 0.05f, _e1334))));
            let _e1599 = (1f - _e1594);
            let _e1601 = (_e1423 * 0.35f);
            let _e1602 = floor(_e1601);
            let _e1603 = (_e1601 - _e1602);
            let _e1607 = ((_e1603 * _e1603) * (vec2<f32>(3f, 3f) - (_e1603 * 2f)));
            let _e1611 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1602)) + vec2<i32>(32768i, 32768i)));
            let _e1617 = (((_e1611.x * 1597334677u) ^ (_e1611.y * 3812015801u)) * 1597334677u);
            let _e1628 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1602 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1634 = (((_e1628.x * 1597334677u) ^ (_e1628.y * 3812015801u)) * 1597334677u);
            let _e1647 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1602 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1653 = (((_e1647.x * 1597334677u) ^ (_e1647.y * 3812015801u)) * 1597334677u);
            let _e1664 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1602 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1670 = (((_e1664.x * 1597334677u) ^ (_e1664.y * 3812015801u)) * 1597334677u);
            let _e1681 = (_e1423 * 1.4f);
            let _e1682 = floor(_e1681);
            let _e1683 = (_e1681 - _e1682);
            let _e1687 = ((_e1683 * _e1683) * (vec2<f32>(3f, 3f) - (_e1683 * 2f)));
            let _e1691 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1682)) + vec2<i32>(32768i, 32768i)));
            let _e1697 = (((_e1691.x * 1597334677u) ^ (_e1691.y * 3812015801u)) * 1597334677u);
            let _e1708 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1682 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1714 = (((_e1708.x * 1597334677u) ^ (_e1708.y * 3812015801u)) * 1597334677u);
            let _e1727 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1682 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1733 = (((_e1727.x * 1597334677u) ^ (_e1727.y * 3812015801u)) * 1597334677u);
            let _e1744 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1682 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1750 = (((_e1744.x * 1597334677u) ^ (_e1744.y * 3812015801u)) * 1597334677u);
            let _e1769 = (((clamp((((_e1331 * 0.85f) - ((mix(mix((f32(((_e1617 ^ (_e1617 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1634 ^ (_e1634 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1607.x), mix((f32(((_e1653 ^ (_e1653 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1670 ^ (_e1670 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1607.x), _e1607.y) * 0.7f) + (mix(mix((f32(((_e1697 ^ (_e1697 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1714 ^ (_e1714 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1687.x), mix((f32(((_e1733 ^ (_e1733 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1750 ^ (_e1750 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1687.x), _e1687.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e1340.y)) * _e1420) * _e1599);
            phi_28351_ = _e1324;
            if (_e1769 > 0f) {
                let _e1774 = global.member_39[1u];
                if (_e1774 > 0f) {
                    let _e1778 = global.member_38[3u];
                    phi_28342_ = vec2<f32>(0f, 0f);
                    phi_28341_ = 0i;
                    loop {
                        let _e1780 = phi_28342_;
                        let _e1782 = phi_28341_;
                        local_29 = _e1780;
                        if (_e1782 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1784 = f32(_e1782);
                            let _e1787 = ((_e1423 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e1784));
                            let _e1788 = floor(_e1787);
                            let _e1796 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1788 + vec2<f32>(3.1f, 3.1f)) + vec2((_e1784 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1802 = (((_e1796.x * 1597334677u) ^ (_e1796.y * 3812015801u)) * 1597334677u);
                            let _e1816 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1788 + vec2<f32>(5.7f, 5.7f)) + vec2((_e1784 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1822 = (((_e1816.x * 1597334677u) ^ (_e1816.y * 3812015801u)) * 1597334677u);
                            let _e1833 = (fract(_e1787) - ((vec2<f32>((f32(((_e1802 ^ (_e1802 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1822 ^ (_e1822 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e1834 = length(_e1833);
                            let _e1837 = clamp((1f - (_e1834 * 2.6f)), 0f, 1f);
                            let _e1844 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1788 + vec2((_e1784 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1850 = (((_e1844.x * 1597334677u) ^ (_e1844.y * 3812015801u)) * 1597334677u);
                            let _e1861 = fract(((f32(((_e1850 ^ (_e1850 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e1778 * (1f + (0.13f * _e1784)))));
                            phi_28342_ = (_e1780 + (((_e1833 / vec2(max(_e1834, 0.0001f))) * ((clamp(((0.2f + (_e1774 * 0.8f)) - _e1861), 0f, 1f) * _e1837) * sin((clamp((((_e1861 - 1f) + _e1837) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_28341_ = (_e1782 + 1i);
                        }
                    }
                    let _e1882 = local_29;
                    phi_28343_ = (_e1882 * _e1774);
                } else {
                    phi_28343_ = vec2<f32>(0f, 0f);
                }
                let _e1885 = phi_28343_;
                phi_28351_ = normalize(mix(_e1324, normalize((_e1340 + vec3<f32>(_e1885.x, 0f, _e1885.y))), vec3(_e1769)));
            }
            let _e1895 = phi_28351_;
            phi_28367_ = _e971;
            phi_28364_ = _e1895;
            if (_e1594 > 0f) {
                let _e1897 = (_e1504 + vec2<f32>(7f, 7f));
                let _e1898 = floor(_e1897);
                let _e1899 = (_e1897 - _e1898);
                let _e1903 = ((_e1899 * _e1899) * (vec2<f32>(3f, 3f) - (_e1899 * 2f)));
                let _e1907 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1898)) + vec2<i32>(32768i, 32768i)));
                let _e1913 = (((_e1907.x * 1597334677u) ^ (_e1907.y * 3812015801u)) * 1597334677u);
                let _e1924 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1898 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1930 = (((_e1924.x * 1597334677u) ^ (_e1924.y * 3812015801u)) * 1597334677u);
                let _e1943 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1898 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1949 = (((_e1943.x * 1597334677u) ^ (_e1943.y * 3812015801u)) * 1597334677u);
                let _e1960 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1898 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1966 = (((_e1960.x * 1597334677u) ^ (_e1960.y * 3812015801u)) * 1597334677u);
                let _e1987 = global.member_39[2u];
                if (_e1987 > 0f) {
                    phi_28352_ = (vec3(_e1987) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_28352_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e1992 = phi_28352_;
                phi_28367_ = mix(_e971, _e1992, vec3(_e1594));
                phi_28364_ = normalize(mix(_e1895, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e1587, 0f, (mix(mix((f32(((_e1913 ^ (_e1913 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1930 ^ (_e1930 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1903.x), mix((f32(((_e1949 ^ (_e1949 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1966 ^ (_e1966 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1903.x), _e1903.y) - 0.5f)) * 0.25f))), vec3((_e1594 * 0.85f))));
            }
            let _e1996 = phi_28367_;
            let _e1998 = phi_28364_;
            phi_29592_ = _e1769;
            phi_29495_ = _e1594;
            phi_29394_ = max((((_e1328 * _e1420) * mix(0.55f, 1f, clamp(_e1340.y, 0f, 1f))) * _e1599), _e1769);
            phi_28366_ = _e1996;
            phi_28363_ = _e1998;
            break;
        }
    }
    let _e2000 = phi_29592_;
    let _e2002 = phi_29495_;
    let _e2004 = phi_29394_;
    let _e2006 = phi_28366_;
    let _e2008 = phi_28363_;
    let _e2011 = global_15.member_5[3u];
    let _e2012 = (_e2011 > 0.5f);
    if _e2012 {
        let _e2015 = global_15.member_1[2u];
        phi_28368_ = clamp(_e2015, 0f, 1f);
    } else {
        phi_28368_ = 0f;
    }
    let _e2018 = phi_28368_;
    phi_5990_ = _e2012;
    if _e2012 {
        let _e2019 = global_9;
        phi_5990_ = !(_e2019);
    }
    let _e2022 = phi_5990_;
    phi_28480_ = _e2008;
    if (_e2022 && (_e2018 <= 0f)) {
        phi_28480_ = -(_e2008);
    }
    let _e2027 = phi_28480_;
    let _e2029 = global.member_4;
    let _e2031 = normalize(_e2029.xyz);
    let _e2033 = global.member_6;
    let _e2034 = _e2033.xyz;
    let _e2035 = global_10;
    let _e2036 = (_e2034 - _e2035);
    let _e2037 = normalize(_e2036);
    let _e2039 = normalize((_e2031 + _e2037));
    let _e2040 = global_9;
    let _e2042 = (_e973 * select(-1f, 1f, _e2040));
    let _e2044 = global_32[0u];
    let _e2045 = (_e2044 > 0.5f);
    let _e2048 = global.member_5[3u];
    phi_29726_ = 1f;
    phi_29371_ = _e2006;
    if ((_e2048 > 0.5f) && _e2045) {
        switch bitcast<i32>(0u) {
            default: {
                let _e2054 = global.member_21[0u];
                let _e2055 = i32(_e2054);
                let _e2057 = global.member_20;
                let _e2062 = global.member_20[3u];
                let _e2063 = (dot(_e2057.xyz, _e2035) + _e2062);
                phi_28371_ = 0i;
                local_49 = _e2063;
                local_50 = _e2063;
                local_51 = _e2063;
                loop {
                    let _e2065 = phi_28371_;
                    local_30 = _e2065;
                    local_31 = _e2065;
                    local_32 = _e2065;
                    local_33 = _e2065;
                    local_34 = _e2065;
                    local_35 = _e2065;
                    local_36 = _e2065;
                    local_41 = _e2065;
                    local_42 = _e2065;
                    local_43 = _e2065;
                    let _e2067 = (_e2065 < (_e2055 - 1i));
                    phi_10011_ = _e2067;
                    if _e2067 {
                        let _e2070 = global.member_16[_e2065];
                        phi_10011_ = (_e2063 > _e2070);
                    }
                    let _e2073 = phi_10011_;
                    if _e2073 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_28371_ = (_e2065 + 1i);
                    }
                }
                let _e2077 = local_30;
                let _e2079 = global.member_16[_e2077];
                if (_e2063 > _e2079) {
                    phi_28449_ = vec3<f32>(1f, 1f, 1f);
                    phi_28448_ = 1f;
                    break;
                }
                let _e2081 = dot(_e2042, _e2031);
                let _e2085 = sqrt(max((1f - (_e2081 * _e2081)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2089 = global.member_25[2u];
                        let _e2090 = (_e2089 <= 0f);
                        local_37 = _e2089;
                        local_44 = _e2090;
                        local_45 = _e2089;
                        if _e2090 {
                            let _e2093 = global.member_22[2u];
                            phi_28373_ = _e2093;
                            break;
                        }
                        let _e2096 = global.member_14[0i];
                        let _e2099 = local_31;
                        let _e2101 = global.member_14[_e2099];
                        let _e2121 = global.member_25[3u];
                        phi_28373_ = max((_e2121 * (length(vec3<f32>(_e2101[0].x, _e2101[1].x, _e2101[2].x)) / length(vec3<f32>(_e2096[0].x, _e2096[1].x, _e2096[2].x)))), min(_e2121, 1f));
                        break;
                    }
                }
                let _e2126 = phi_28373_;
                let _e2129 = local_32;
                let _e2131 = global.member_18[_e2129];
                let _e2136 = (_e2035 + (_e2042 * (_e2131 * (1f + (_e2126 * _e2085)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2140 = local_33;
                        let _e2142 = global.member_14[_e2140];
                        let _e2147 = (_e2142 * vec4<f32>(_e2136.x, _e2136.y, _e2136.z, 1f));
                        let _e2149 = (_e2147.x < 0f);
                        phi_10201_ = _e2149;
                        if !(_e2149) {
                            phi_10201_ = (_e2147.x > 1f);
                        }
                        let _e2153 = phi_10201_;
                        phi_10208_ = _e2153;
                        if !(_e2153) {
                            phi_10208_ = (_e2147.y < 0f);
                        }
                        let _e2158 = phi_10208_;
                        phi_10215_ = _e2158;
                        if !(_e2158) {
                            phi_10215_ = (_e2147.y > 1f);
                        }
                        let _e2163 = phi_10215_;
                        if _e2163 {
                            phi_28391_ = 1f;
                            break;
                        }
                        let _e2165 = local_34;
                        let _e2169 = local_35;
                        let _e2175 = global.member_23;
                        let _e2176 = _e2175.xy;
                        let _e2177 = (vec2<f32>(f32((_e2165 & 1i)), f32((_e2169 >> bitcast<u32>(1i)))) * _e2176);
                        let _e2182 = local_36;
                        let _e2184 = global.member_19[_e2182];
                        let _e2185 = (min(_e2147.z, 1f) - _e2184);
                        let _e2188 = (_e2177 + (_e2147.xy * _e2176));
                        let _e2190 = global.member_22;
                        let _e2191 = _e2190.xy;
                        let _e2192 = (_e2191 * 0.5f);
                        let _e2193 = (_e2177 + _e2192);
                        let _e2195 = ((_e2177 + _e2176) - _e2192);
                        let _e2200 = vec4<f32>(_e2193.x, _e2193.y, _e2195.x, _e2195.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2203 = local_37;
                                let _e2204 = i32(_e2203);
                                if (_e2204 > 0i) {
                                    let _e2207 = global_3;
                                    let _e2211 = global.member_10[3u];
                                    let _e2219 = (fract((52.982918f * fract(dot((_e2207.xy + vec2((5.588238f * _e2211))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_28390_ = vec2<f32>(cos(_e2219), sin(_e2219));
                                    phi_28388_ = 0f;
                                    phi_28387_ = 0f;
                                    phi_28386_ = 0i;
                                    loop {
                                        let _e2226 = phi_28390_;
                                        let _e2228 = phi_28388_;
                                        let _e2230 = phi_28387_;
                                        let _e2232 = phi_28386_;
                                        local_38 = _e2230;
                                        local_39 = _e2228;
                                        if (_e2232 < _e2204) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e2236 = ((f32(_e2232) + 0.5f) * (1f / f32(_e2204)));
                                            let _e2240 = (1f - (0.5f * _e2236));
                                            let _e2245 = clamp((_e2188 + ((_e2226 * sqrt(_e2236)) * (_e2191 * _e2126))), _e2200.xy, _e2200.zw);
                                            let _e2250 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2245.x, _e2245.y, _e2185).xy, _e2185);
                                            phi_28390_ = vec2<f32>(((_e2226.x * -0.7373688f) - (_e2226.y * 0.6754903f)), ((_e2226.x * 0.6754903f) + (_e2226.y * -0.7373688f)));
                                            phi_28388_ = (_e2228 + _e2240);
                                            phi_28387_ = (_e2230 + (_e2240 * _e2250));
                                            phi_28386_ = (_e2232 + 1i);
                                        }
                                    }
                                    let _e2265 = local_38;
                                    let _e2267 = local_39;
                                    phi_28389_ = (_e2265 / _e2267);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2272 = global.member_22[2u];
                                        let _e2273 = i32(_e2272);
                                        if (_e2273 <= 0i) {
                                            let _e2277 = clamp(_e2188, _e2200.xy, _e2200.zw);
                                            let _e2282 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2277.x, _e2277.y, _e2185).xy, _e2185);
                                            phi_28385_ = _e2282;
                                            break;
                                        }
                                        let _e2284 = ((_e2188 / _e2191) + vec2<f32>(0.5f, 0.5f));
                                        let _e2285 = floor(_e2284);
                                        let _e2286 = (_e2284 - _e2285);
                                        let _e2288 = (_e2273 == 1i);
                                        if _e2288 {
                                            let _e2289 = (_e2286 * 2f);
                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e2289);
                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e2289);
                                            let _e2295 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e2286) / _e2295) - vec2<f32>(1f, 1f));
                                            let _e2299 = local_23[1i];
                                            local_24[1i] = ((_e2286 / _e2299) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2303 = (_e2286 * 3f);
                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e2303);
                                            local_23[1i] = vec2<f32>(7f, 7f);
                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e2303);
                                            let _e2311 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e2286 * 2f)) / _e2311) - vec2<f32>(2f, 2f));
                                            let _e2316 = local_23[1i];
                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e2286) / _e2316);
                                            let _e2319 = local_23[2i];
                                            local_24[2i] = ((_e2286 / _e2319) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2324 = select(3i, 2i, _e2288);
                                        phi_28378_ = 0f;
                                        phi_28375_ = 0i;
                                        loop {
                                            let _e2326 = phi_28378_;
                                            let _e2328 = phi_28375_;
                                            local_40 = _e2326;
                                            if (_e2328 < _e2324) {
                                                phi_28384_ = _e2326;
                                                phi_28381_ = 0i;
                                                loop {
                                                    let _e2331 = phi_28384_;
                                                    let _e2333 = phi_28381_;
                                                    local_109 = _e2331;
                                                    if (_e2333 < _e2324) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2337 = local_24[_e2333][0u];
                                                        let _e2340 = local_24[_e2328][1u];
                                                        let _e2346 = clamp((_e2191 * ((_e2285 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2337, _e2340))), _e2200.xy, _e2200.zw);
                                                        let _e2349 = local_23[_e2333][0u];
                                                        let _e2352 = local_23[_e2328][1u];
                                                        let _e2358 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2346.x, _e2346.y, _e2185).xy, _e2185);
                                                        phi_28384_ = (_e2331 + ((_e2349 * _e2352) * _e2358));
                                                        phi_28381_ = (_e2333 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e10408 = local_109;
                                                phi_28378_ = _e10408;
                                                phi_28375_ = (_e2328 + 1i);
                                            }
                                        }
                                        let _e2364 = local_40;
                                        phi_28385_ = (_e2364 * select(0.0069444445f, 0.0625f, _e2288));
                                        break;
                                    }
                                }
                                let _e2367 = phi_28385_;
                                phi_28389_ = _e2367;
                                break;
                            }
                        }
                        let _e2369 = phi_28389_;
                        phi_28391_ = _e2369;
                        break;
                    }
                }
                let _e2371 = phi_28391_;
                local_25 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e2373 = local_41;
                let _e2375 = local_25[_e2373];
                let _e2378 = local_42;
                let _e2380 = global.member_17[_e2378];
                phi_28446_ = _e2371;
                phi_28443_ = _e2375;
                if (_e2063 > _e2380) {
                    let _e2384 = ((_e2063 - _e2380) / (_e2079 - _e2380));
                    let _e2386 = local_43;
                    let _e2387 = (_e2386 + 1i);
                    if (_e2387 < _e2055) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2391 = local_44;
                                if _e2391 {
                                    let _e2394 = global.member_22[2u];
                                    phi_28402_ = _e2394;
                                    break;
                                }
                                let _e2397 = global.member_14[0i];
                                let _e2400 = global.member_14[_e2387];
                                let _e2420 = global.member_25[3u];
                                phi_28402_ = max((_e2420 * (length(vec3<f32>(_e2400[0].x, _e2400[1].x, _e2400[2].x)) / length(vec3<f32>(_e2397[0].x, _e2397[1].x, _e2397[2].x)))), min(_e2420, 1f));
                                break;
                            }
                        }
                        let _e2425 = phi_28402_;
                        let _e2428 = global.member_18[_e2387];
                        let _e2433 = (_e2035 + (_e2042 * (_e2428 * (1f + (_e2425 * _e2085)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2437 = global.member_14[_e2387];
                                let _e2442 = (_e2437 * vec4<f32>(_e2433.x, _e2433.y, _e2433.z, 1f));
                                let _e2444 = (_e2442.x < 0f);
                                phi_10687_ = _e2444;
                                if !(_e2444) {
                                    phi_10687_ = (_e2442.x > 1f);
                                }
                                let _e2448 = phi_10687_;
                                phi_10694_ = _e2448;
                                if !(_e2448) {
                                    phi_10694_ = (_e2442.y < 0f);
                                }
                                let _e2453 = phi_10694_;
                                phi_10701_ = _e2453;
                                if !(_e2453) {
                                    phi_10701_ = (_e2442.y > 1f);
                                }
                                let _e2458 = phi_10701_;
                                if _e2458 {
                                    phi_28421_ = 1f;
                                    break;
                                }
                                let _e2466 = global.member_23;
                                let _e2467 = _e2466.xy;
                                let _e2468 = (vec2<f32>(f32((_e2387 & 1i)), f32((_e2387 >> bitcast<u32>(1i)))) * _e2467);
                                let _e2473 = global.member_19[_e2387];
                                let _e2474 = (min(_e2442.z, 1f) - _e2473);
                                let _e2477 = (_e2468 + (_e2442.xy * _e2467));
                                let _e2479 = global.member_22;
                                let _e2480 = _e2479.xy;
                                let _e2481 = (_e2480 * 0.5f);
                                let _e2482 = (_e2468 + _e2481);
                                let _e2484 = ((_e2468 + _e2467) - _e2481);
                                let _e2489 = vec4<f32>(_e2482.x, _e2482.y, _e2484.x, _e2484.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2492 = local_45;
                                        let _e2493 = i32(_e2492);
                                        if (_e2493 > 0i) {
                                            let _e2496 = global_3;
                                            let _e2500 = global.member_10[3u];
                                            let _e2508 = (fract((52.982918f * fract(dot((_e2496.xy + vec2((5.588238f * _e2500))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28420_ = vec2<f32>(cos(_e2508), sin(_e2508));
                                            phi_28418_ = 0f;
                                            phi_28417_ = 0f;
                                            phi_28416_ = 0i;
                                            loop {
                                                let _e2515 = phi_28420_;
                                                let _e2517 = phi_28418_;
                                                let _e2519 = phi_28417_;
                                                let _e2521 = phi_28416_;
                                                local_46 = _e2519;
                                                local_47 = _e2517;
                                                if (_e2521 < _e2493) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2525 = ((f32(_e2521) + 0.5f) * (1f / f32(_e2493)));
                                                    let _e2529 = (1f - (0.5f * _e2525));
                                                    let _e2534 = clamp((_e2477 + ((_e2515 * sqrt(_e2525)) * (_e2480 * _e2425))), _e2489.xy, _e2489.zw);
                                                    let _e2539 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2534.x, _e2534.y, _e2474).xy, _e2474);
                                                    phi_28420_ = vec2<f32>(((_e2515.x * -0.7373688f) - (_e2515.y * 0.6754903f)), ((_e2515.x * 0.6754903f) + (_e2515.y * -0.7373688f)));
                                                    phi_28418_ = (_e2517 + _e2529);
                                                    phi_28417_ = (_e2519 + (_e2529 * _e2539));
                                                    phi_28416_ = (_e2521 + 1i);
                                                }
                                            }
                                            let _e2554 = local_46;
                                            let _e2556 = local_47;
                                            phi_28419_ = (_e2554 / _e2556);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2561 = global.member_22[2u];
                                                let _e2562 = i32(_e2561);
                                                if (_e2562 <= 0i) {
                                                    let _e2566 = clamp(_e2477, _e2489.xy, _e2489.zw);
                                                    let _e2571 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2566.x, _e2566.y, _e2474).xy, _e2474);
                                                    phi_28415_ = _e2571;
                                                    break;
                                                }
                                                let _e2573 = ((_e2477 / _e2480) + vec2<f32>(0.5f, 0.5f));
                                                let _e2574 = floor(_e2573);
                                                let _e2575 = (_e2573 - _e2574);
                                                let _e2577 = (_e2562 == 1i);
                                                if _e2577 {
                                                    let _e2578 = (_e2575 * 2f);
                                                    local_21[0i] = (vec2<f32>(3f, 3f) - _e2578);
                                                    local_21[1i] = (vec2<f32>(1f, 1f) + _e2578);
                                                    let _e2584 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(2f, 2f) - _e2575) / _e2584) - vec2<f32>(1f, 1f));
                                                    let _e2588 = local_21[1i];
                                                    local_22[1i] = ((_e2575 / _e2588) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2592 = (_e2575 * 3f);
                                                    local_21[0i] = (vec2<f32>(4f, 4f) - _e2592);
                                                    local_21[1i] = vec2<f32>(7f, 7f);
                                                    local_21[2i] = (vec2<f32>(1f, 1f) + _e2592);
                                                    let _e2600 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(3f, 3f) - (_e2575 * 2f)) / _e2600) - vec2<f32>(2f, 2f));
                                                    let _e2605 = local_21[1i];
                                                    local_22[1i] = ((vec2<f32>(3f, 3f) + _e2575) / _e2605);
                                                    let _e2608 = local_21[2i];
                                                    local_22[2i] = ((_e2575 / _e2608) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2613 = select(3i, 2i, _e2577);
                                                phi_28408_ = 0f;
                                                phi_28405_ = 0i;
                                                loop {
                                                    let _e2615 = phi_28408_;
                                                    let _e2617 = phi_28405_;
                                                    local_48 = _e2615;
                                                    if (_e2617 < _e2613) {
                                                        phi_28414_ = _e2615;
                                                        phi_28411_ = 0i;
                                                        loop {
                                                            let _e2620 = phi_28414_;
                                                            let _e2622 = phi_28411_;
                                                            local_110 = _e2620;
                                                            if (_e2622 < _e2613) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2626 = local_22[_e2622][0u];
                                                                let _e2629 = local_22[_e2617][1u];
                                                                let _e2635 = clamp((_e2480 * ((_e2574 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2626, _e2629))), _e2489.xy, _e2489.zw);
                                                                let _e2638 = local_21[_e2622][0u];
                                                                let _e2641 = local_21[_e2617][1u];
                                                                let _e2647 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2635.x, _e2635.y, _e2474).xy, _e2474);
                                                                phi_28414_ = (_e2620 + ((_e2638 * _e2641) * _e2647));
                                                                phi_28411_ = (_e2622 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10433 = local_110;
                                                        phi_28408_ = _e10433;
                                                        phi_28405_ = (_e2617 + 1i);
                                                    }
                                                }
                                                let _e2653 = local_48;
                                                phi_28415_ = (_e2653 * select(0.0069444445f, 0.0625f, _e2577));
                                                break;
                                            }
                                        }
                                        let _e2656 = phi_28415_;
                                        phi_28419_ = _e2656;
                                        break;
                                    }
                                }
                                let _e2658 = phi_28419_;
                                phi_28421_ = _e2658;
                                break;
                            }
                        }
                        let _e2660 = phi_28421_;
                        local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2663 = local_26[_e2387];
                        phi_28447_ = mix(_e2371, _e2660, _e2384);
                        phi_28444_ = mix(_e2375, _e2663, vec3(_e2384));
                    } else {
                        phi_28447_ = mix(_e2371, 1f, _e2384);
                        phi_28444_ = _e2375;
                    }
                    let _e2668 = phi_28447_;
                    let _e2670 = phi_28444_;
                    phi_28446_ = _e2668;
                    phi_28443_ = _e2670;
                }
                let _e2672 = phi_28446_;
                let _e2674 = phi_28443_;
                let _e2677 = global.member_22[3u];
                phi_28449_ = select(vec3<f32>(1f, 1f, 1f), _e2674, vec3((_e2677 > 0.5f)));
                phi_28448_ = _e2672;
                break;
            }
        }
        let _e2682 = phi_28449_;
        let _e2684 = phi_28448_;
        phi_29727_ = _e2684;
        if (_e2684 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2688 = smoothstep(0f, 0.05f, dot(_e2027, _e2031));
                    let _e2691 = global.member_21[1u];
                    if ((_e2691 < 0.5f) || (_e2688 <= 0f)) {
                        phi_28529_ = 1f;
                        break;
                    }
                    let _e2697 = global.member_24[3u];
                    let _e2698 = i32(_e2697);
                    let _e2699 = global_3;
                    let _e2701 = vec2<i32>(_e2699.xy);
                    let _e2711 = i32(_e2691);
                    let _e2713 = local_49;
                    let _e2717 = local_50;
                    phi_28509_ = 0f;
                    phi_28508_ = 255f;
                    phi_28507_ = 0f;
                    phi_28506_ = -1i;
                    phi_28516_ = (0.1f * _e2717);
                    loop {
                        let _e2720 = phi_28509_;
                        let _e2722 = phi_28508_;
                        let _e2724 = phi_28507_;
                        let _e2726 = phi_28506_;
                        let _e2728 = phi_28516_;
                        local_52 = _e2724;
                        local_53 = _e2724;
                        local_54 = _e2720;
                        local_55 = _e2722;
                        if (_e2726 <= 1i) {
                            phi_28524_ = _e2724;
                            phi_28520_ = _e2720;
                            phi_28515_ = _e2728;
                            phi_28511_ = -1i;
                            phi_31137_ = _e2722;
                            loop {
                                let _e2731 = phi_28524_;
                                let _e2733 = phi_28520_;
                                let _e2735 = phi_28515_;
                                let _e2737 = phi_28511_;
                                let _e2739 = phi_31137_;
                                local_111 = _e2733;
                                local_112 = _e2739;
                                local_113 = _e2731;
                                local_114 = _e2735;
                                if (_e2737 <= 1i) {
                                    let _e2742 = ((_e2701 >> bitcast<vec2<u32>>(vec2(_e2698))) + vec2<i32>(_e2737, _e2726));
                                    let _e2744 = (_e2742.x < 0i);
                                    phi_11190_ = _e2744;
                                    if !(_e2744) {
                                        phi_11190_ = (_e2742.y < 0i);
                                    }
                                    let _e2749 = phi_11190_;
                                    phi_11198_ = _e2749;
                                    if !(_e2749) {
                                        phi_11198_ = (_e2742.x >= _e2711);
                                    }
                                    let _e2753 = phi_11198_;
                                    if _e2753 {
                                        phi_31149_ = _e2731;
                                        phi_31148_ = _e2733;
                                        phi_31146_ = _e2735;
                                        phi_31138_ = _e2739;
                                        continue;
                                    }
                                    let _e2758 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2701) / vec2(f32((1i << bitcast<u32>(_e2698))))) - vec2<f32>(_e2742)))), vec2<f32>(0f, 0f));
                                    let _e2761 = (_e2758.x * _e2758.y);
                                    let _e2767 = global_4.member[((_e2742.y * _e2711) + _e2742.x)];
                                    let _e2771 = local_51;
                                    let _e2773 = abs((bitcast<f32>((_e2767 & 4294967040u)) - _e2771));
                                    let _e2774 = (_e2773 < _e2735);
                                    phi_31141_ = _e2739;
                                    if _e2774 {
                                        phi_31141_ = f32((_e2767 & 255u));
                                    }
                                    let _e2778 = phi_31141_;
                                    let _e2779 = select(_e2735, _e2773, _e2774);
                                    if ((_e2761 <= 0f) || (_e2773 > ((0.005f * _e2713) + 0.001f))) {
                                        phi_31149_ = _e2731;
                                        phi_31148_ = _e2733;
                                        phi_31146_ = _e2779;
                                        phi_31138_ = _e2778;
                                        continue;
                                    }
                                    phi_31149_ = (_e2731 + _e2761);
                                    phi_31148_ = (_e2733 + (_e2761 * f32((_e2767 & 255u))));
                                    phi_31146_ = _e2779;
                                    phi_31138_ = _e2778;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2789 = phi_31149_;
                                    let _e2791 = phi_31148_;
                                    let _e2793 = phi_31146_;
                                    let _e2795 = phi_31138_;
                                    phi_28524_ = _e2789;
                                    phi_28520_ = _e2791;
                                    phi_28515_ = _e2793;
                                    phi_28511_ = (_e2737 + 1i);
                                    phi_31137_ = _e2795;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e10451 = local_111;
                            phi_28509_ = _e10451;
                            let _e10454 = local_112;
                            phi_28508_ = _e10454;
                            let _e10457 = local_113;
                            phi_28507_ = _e10457;
                            phi_28506_ = (_e2726 + 1i);
                            let _e10461 = local_114;
                            phi_28516_ = _e10461;
                        }
                    }
                    let _e2799 = local_52;
                    if (_e2799 > 0f) {
                        let _e2802 = local_53;
                        let _e2805 = local_54;
                        phi_28510_ = (_e2805 / (255f * _e2802));
                    } else {
                        let _e2808 = local_55;
                        phi_28510_ = (_e2808 * 0.003921569f);
                    }
                    let _e2811 = phi_28510_;
                    phi_28529_ = mix(1f, _e2811, _e2688);
                    break;
                }
            }
            let _e2814 = phi_28529_;
            phi_29727_ = (_e2684 * _e2814);
        }
        let _e2817 = phi_29727_;
        phi_29726_ = _e2817;
        phi_29371_ = (_e2006 * _e2682);
    }
    let _e2820 = phi_29726_;
    let _e2822 = phi_29371_;
    let _e2824 = global.member_5;
    let _e2828 = global.member_4[3u];
    let _e2829 = (_e2824.xyz * _e2828);
    let _e2830 = (_e976 > 0.5f);
    if _e2830 {
        phi_29028_ = 1f;
    } else {
        let _e2833 = global_15.member_4[3u];
        if _e372 {
            phi_28899_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e522.x > 0f) {
                let _e2838 = textureSampleGrad(global_27, global_12, _e520, _e518.xy, _e518.zw);
                phi_28899_ = (_e2838 * _e522.x);
            }
            let _e2841 = phi_28899_;
            phi_29025_ = _e2841;
            if (_e522.y > 0f) {
                let _e2846 = textureSampleGrad(global_27, global_12, _e516, _e514.xy, _e514.zw);
                phi_29025_ = (_e2841 + (_e2846 * _e522.y));
            }
            let _e2850 = phi_29025_;
            phi_29026_ = _e2850;
            if (_e522.z > 0f) {
                let _e2855 = textureSampleGrad(global_27, global_12, _e512, _e510.xy, _e510.zw);
                phi_29026_ = (_e2850 + (_e2855 * _e522.z));
            }
            let _e2859 = phi_29026_;
            phi_29027_ = _e2859;
        } else {
            let _e2860 = textureSample(global_27, global_12, _e368);
            phi_29027_ = _e2860;
        }
        let _e2862 = phi_29027_;
        phi_29028_ = (1f + (_e2833 * (_e2862.x - 1f)));
    }
    let _e2868 = phi_29028_;
    phi_29146_ = _e2868;
    if _e977 {
        let _e2871 = global_15.member_4[3u];
        if _e372 {
            phi_29053_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e522.x > 0f) {
                let _e2876 = textureSampleGrad(global_33, global_12, _e520, _e518.xy, _e518.zw);
                phi_29053_ = (_e2876 * _e522.x);
            }
            let _e2879 = phi_29053_;
            phi_29065_ = _e2879;
            if (_e522.y > 0f) {
                let _e2884 = textureSampleGrad(global_33, global_12, _e516, _e514.xy, _e514.zw);
                phi_29065_ = (_e2879 + (_e2884 * _e522.y));
            }
            let _e2888 = phi_29065_;
            phi_29066_ = _e2888;
            if (_e522.z > 0f) {
                let _e2893 = textureSampleGrad(global_33, global_12, _e512, _e510.xy, _e510.zw);
                phi_29066_ = (_e2888 + (_e2893 * _e522.z));
            }
            let _e2897 = phi_29066_;
            phi_29067_ = _e2897;
        } else {
            let _e2898 = textureSample(global_33, global_12, _e368);
            phi_29067_ = _e2898;
        }
        let _e2900 = phi_29067_;
        phi_29146_ = ((1f + (_e2871 * (_e2900.x - 1f))) * _e1020.w);
    }
    let _e2908 = phi_29146_;
    let _e2910 = global_16[3u];
    let _e2911 = abs(_e2910);
    phi_29830_ = _e2908;
    if (_e2911 > 0f) {
        phi_29830_ = (_e2908 * min(_e2911, 1f));
    }
    let _e2916 = phi_29830_;
    if !(_e2012) {
        let _e2919 = (_e2822 * mix(1f, 0.55f, _e2004));
        let _e2920 = dot(_e2027, _e2031);
        let _e2927 = global_15.member_1[3u];
        let _e2931 = global_15.member_1[2u];
        let _e2938 = global.member_29[0u];
        if (_e2938 > 0.5f) {
            let _e2941 = global.member_29;
            let _e2948 = ((_e2941.z * _e2027.x) - (_e2941.w * _e2027.z));
            let _e2952 = ((_e2941.w * _e2027.x) + (_e2941.z * _e2027.z));
            let _e2956 = (1.092548f * _e2948);
            local_20 = array<f32, 9>(0.282095f, (0.488603f * _e2027.y), (0.488603f * _e2952), (0.488603f * _e2948), (_e2956 * _e2027.y), ((1.092548f * _e2027.y) * _e2952), (0.315392f * (((3f * _e2952) * _e2952) - 1f)), (_e2956 * _e2952), (0.546274f * ((_e2948 * _e2948) - (_e2027.y * _e2027.y))));
            phi_30639_ = vec3<f32>(0f, 0f, 0f);
            phi_30638_ = 0i;
            loop {
                let _e2971 = phi_30639_;
                let _e2973 = phi_30638_;
                local_56 = _e2971;
                if (_e2973 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2977 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e2973, 0i)), 0i);
                    let _e2980 = local_20[_e2973];
                    phi_30639_ = (_e2971 + (_e2977.xyz * _e2980));
                    phi_30638_ = (_e2973 + 1i);
                }
            }
            let _e2985 = local_56;
            let _e2989 = global.member_29[1u];
            phi_30640_ = (max(_e2985, vec3<f32>(0f, 0f, 0f)) * _e2989);
        } else {
            let _e2992 = global.member_9;
            let _e2995 = global.member_8;
            let _e3004 = global.member_8[3u];
            phi_30640_ = (mix(_e2992.xyz, _e2995.xyz, vec3(((_e2027.y * 0.5f) + 0.5f))) * _e3004);
        }
        let _e3007 = phi_30640_;
        let _e3013 = ((_e2919 * ((_e3007 * _e2916) + ((_e2829 * max(_e2920, 0f)) * _e2820))) + ((_e2829 * ((pow(max(dot(_e2027, _e2039), 0f), _e2927) * _e2931) * step(0f, _e2920))) * _e2820));
        let _e3016 = global.member_34[1u];
        phi_30799_ = _e3013;
        phi_30769_ = _e3007;
        if (_e3016 > 0.5f) {
            let _e3021 = global.member_34[0u];
            phi_30650_ = _e3007;
            phi_30649_ = 0i;
            loop {
                let _e3024 = phi_30650_;
                let _e3026 = phi_30649_;
                local_57 = _e3024;
                local_115 = _e3024;
                if (_e3026 < i32(_e3016)) {
                    let _e3029 = (8i * (i32(_e3021) + _e3026));
                    let _e3033 = global_6.member[(_e3029 + 3i)];
                    let _e3034 = bitcast<vec4<f32>>(_e3033);
                    let _e3037 = global_6.member[_e3029];
                    let _e3038 = bitcast<vec4<f32>>(_e3037);
                    let _e3042 = global_6.member[(_e3029 + 1i)];
                    let _e3043 = bitcast<vec4<f32>>(_e3042);
                    let _e3047 = global_6.member[(_e3029 + 2i)];
                    let _e3048 = bitcast<vec4<f32>>(_e3047);
                    let _e3049 = _e3038.xyz;
                    let _e3053 = _e3043.xyz;
                    let _e3057 = _e3048.xyz;
                    let _e3061 = vec3<f32>((dot(_e3049, _e2035) + _e3038.w), (dot(_e3053, _e2035) + _e3043.w), (dot(_e3057, _e2035) + _e3048.w));
                    let _e3062 = _e3034.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e3066 = (_e3062 - abs(_e3061));
                            let _e3071 = min(_e3066.x, min(_e3066.y, _e3066.z));
                            if (_e3071 <= 0f) {
                                phi_31130_ = 0f;
                                break;
                            }
                            if (_e3034.w <= 0f) {
                                phi_31130_ = 1f;
                                break;
                            }
                            let _e3075 = min((_e3071 / _e3034.w), 1f);
                            phi_31130_ = ((_e3075 * _e3075) * (3f - (2f * _e3075)));
                            break;
                        }
                    }
                    let _e3081 = phi_31130_;
                    if (_e3081 <= 0f) {
                        phi_31206_ = _e3024;
                        continue;
                    }
                    let _e3086 = global_6.member[(_e3029 + 4i)];
                    let _e3088 = bitcast<vec4<f32>>(_e3086).xyz;
                    let _e3092 = global_6.member[(_e3029 + 5i)];
                    let _e3093 = bitcast<vec4<f32>>(_e3092);
                    let _e3098 = global_6.member[(_e3029 + 6i)][0u];
                    let _e3099 = bitcast<i32>(_e3098);
                    let _e3100 = dot(_e3049, _e2027);
                    let _e3101 = dot(_e3053, _e2027);
                    let _e3102 = dot(_e3057, _e2027);
                    let _e3103 = vec3<f32>(_e3100, _e3101, _e3102);
                    let _e3109 = ((_e2035 + (_e2027 * _e3093.x)) + (_e2037 * _e3093.y));
                    let _e3124 = clamp(((((vec3<f32>((dot(_e3049, _e3109) + _e3038.w), (dot(_e3053, _e3109) + _e3043.w), (dot(_e3057, _e3109) + _e3048.w)) + _e3062) / max((_e3062 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e3088) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e3088 - vec3<f32>(1f, 1f, 1f)));
                    let _e3125 = vec3<i32>(_e3088);
                    let _e3129 = min(vec3<i32>(_e3124), max((_e3125 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e3131 = (_e3124 - vec3<f32>(_e3129));
                    let _e3132 = (0.488603f * _e3101);
                    let _e3133 = (0.488603f * _e3102);
                    let _e3134 = (0.488603f * _e3100);
                    let _e3135 = (1.092548f * _e3100);
                    let _e3136 = (_e3135 * _e3101);
                    let _e3138 = ((1.092548f * _e3101) * _e3102);
                    let _e3142 = (0.315392f * (((3f * _e3102) * _e3102) - 1f));
                    let _e3143 = (_e3135 * _e3102);
                    let _e3147 = (0.546274f * ((_e3100 * _e3100) - (_e3101 * _e3101)));
                    let _e3148 = (_e3125 - vec3<i32>(1i, 1i, 1i));
                    let _e3149 = min(_e3129, _e3148);
                    let _e3160 = (_e3099 + ((_e3149.x + (_e3125.x * (_e3149.y + (_e3125.y * _e3149.z)))) * 4i));
                    let _e3161 = (vec3<f32>(1f, 1f, 1f) - _e3131);
                    let _e3168 = ((((((vec3<f32>(_e3149) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3088) * _e3062) * 2f) - _e3062) - _e3061);
                    let _e3174 = (dot((_e3168 * inverseSqrt(max(dot(_e3168, _e3168), 0.0000000001f))), _e3103) + 1f);
                    let _e3177 = (_e3161.x * _e3161.y);
                    let _e3184 = (_e3160 + 3i);
                    let _e3188 = global_6.member[_e3184][1u];
                    let _e3193 = (((_e3177 * _e3161.z) * ((0.25f * (_e3174 * _e3174)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3188).y > 0.5f)));
                    let _e3196 = global_6.member[_e3160];
                    let _e3200 = global_6.member[(_e3160 + 1i)];
                    let _e3204 = global_6.member[(_e3160 + 2i)];
                    let _e3207 = global_6.member[_e3184];
                    let _e3209 = unpack2x16float(_e3196.x);
                    let _e3211 = unpack2x16float(_e3196.y);
                    let _e3213 = unpack2x16float(_e3196.z);
                    let _e3215 = unpack2x16float(_e3196.w);
                    let _e3217 = unpack2x16float(_e3200.x);
                    let _e3219 = unpack2x16float(_e3200.y);
                    let _e3221 = unpack2x16float(_e3200.z);
                    let _e3223 = unpack2x16float(_e3200.w);
                    let _e3225 = unpack2x16float(_e3204.x);
                    let _e3227 = unpack2x16float(_e3204.y);
                    let _e3229 = unpack2x16float(_e3204.z);
                    let _e3231 = unpack2x16float(_e3204.w);
                    let _e3233 = unpack2x16float(_e3207.x);
                    let _e3289 = ((((((((((vec3<f32>(_e3209.x, _e3209.y, _e3211.x) * 0.282095f) + (vec3<f32>(_e3211.y, _e3213.x, _e3213.y) * _e3132)) + (vec3<f32>(_e3215.x, _e3215.y, _e3217.x) * _e3133)) + (vec3<f32>(_e3217.y, _e3219.x, _e3219.y) * _e3134)) + (vec3<f32>(_e3221.x, _e3221.y, _e3223.x) * _e3136)) + (vec3<f32>(_e3223.y, _e3225.x, _e3225.y) * _e3138)) + (vec3<f32>(_e3227.x, _e3227.y, _e3229.x) * _e3142)) + (vec3<f32>(_e3229.y, _e3231.x, _e3231.y) * _e3143)) + (vec3<f32>(_e3233.x, _e3233.y, unpack2x16float(_e3207.y).x) * _e3147)) * _e3193);
                    let _e3295 = min((_e3129 + vec3<i32>(1i, 0i, 0i)), _e3148);
                    let _e3304 = (_e3099 + ((_e3295.x + (_e3125.x * (_e3295.y + (_e3125.y * _e3295.z)))) * 4i));
                    let _e3311 = ((((((vec3<f32>(_e3295) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3088) * _e3062) * 2f) - _e3062) - _e3061);
                    let _e3317 = (dot((_e3311 * inverseSqrt(max(dot(_e3311, _e3311), 0.0000000001f))), _e3103) + 1f);
                    let _e3319 = (_e3131.x * _e3161.y);
                    let _e3325 = (_e3304 + 3i);
                    let _e3329 = global_6.member[_e3325][1u];
                    let _e3334 = (((_e3319 * _e3161.z) * ((0.25f * (_e3317 * _e3317)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3329).y > 0.5f)));
                    let _e3337 = global_6.member[_e3304];
                    let _e3341 = global_6.member[(_e3304 + 1i)];
                    let _e3345 = global_6.member[(_e3304 + 2i)];
                    let _e3348 = global_6.member[_e3325];
                    let _e3350 = unpack2x16float(_e3337.x);
                    let _e3352 = unpack2x16float(_e3337.y);
                    let _e3354 = unpack2x16float(_e3337.z);
                    let _e3356 = unpack2x16float(_e3337.w);
                    let _e3358 = unpack2x16float(_e3341.x);
                    let _e3360 = unpack2x16float(_e3341.y);
                    let _e3362 = unpack2x16float(_e3341.z);
                    let _e3364 = unpack2x16float(_e3341.w);
                    let _e3366 = unpack2x16float(_e3345.x);
                    let _e3368 = unpack2x16float(_e3345.y);
                    let _e3370 = unpack2x16float(_e3345.z);
                    let _e3372 = unpack2x16float(_e3345.w);
                    let _e3374 = unpack2x16float(_e3348.x);
                    let _e3430 = ((((((((((vec3<f32>(_e3350.x, _e3350.y, _e3352.x) * 0.282095f) + (vec3<f32>(_e3352.y, _e3354.x, _e3354.y) * _e3132)) + (vec3<f32>(_e3356.x, _e3356.y, _e3358.x) * _e3133)) + (vec3<f32>(_e3358.y, _e3360.x, _e3360.y) * _e3134)) + (vec3<f32>(_e3362.x, _e3362.y, _e3364.x) * _e3136)) + (vec3<f32>(_e3364.y, _e3366.x, _e3366.y) * _e3138)) + (vec3<f32>(_e3368.x, _e3368.y, _e3370.x) * _e3142)) + (vec3<f32>(_e3370.y, _e3372.x, _e3372.y) * _e3143)) + (vec3<f32>(_e3374.x, _e3374.y, unpack2x16float(_e3348.y).x) * _e3147)) * _e3334);
                    let _e3437 = min((_e3129 + vec3<i32>(0i, 1i, 0i)), _e3148);
                    let _e3446 = (_e3099 + ((_e3437.x + (_e3125.x * (_e3437.y + (_e3125.y * _e3437.z)))) * 4i));
                    let _e3453 = ((((((vec3<f32>(_e3437) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3088) * _e3062) * 2f) - _e3062) - _e3061);
                    let _e3459 = (dot((_e3453 * inverseSqrt(max(dot(_e3453, _e3453), 0.0000000001f))), _e3103) + 1f);
                    let _e3461 = (_e3161.x * _e3131.y);
                    let _e3467 = (_e3446 + 3i);
                    let _e3471 = global_6.member[_e3467][1u];
                    let _e3476 = (((_e3461 * _e3161.z) * ((0.25f * (_e3459 * _e3459)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3471).y > 0.5f)));
                    let _e3479 = global_6.member[_e3446];
                    let _e3483 = global_6.member[(_e3446 + 1i)];
                    let _e3487 = global_6.member[(_e3446 + 2i)];
                    let _e3490 = global_6.member[_e3467];
                    let _e3492 = unpack2x16float(_e3479.x);
                    let _e3494 = unpack2x16float(_e3479.y);
                    let _e3496 = unpack2x16float(_e3479.z);
                    let _e3498 = unpack2x16float(_e3479.w);
                    let _e3500 = unpack2x16float(_e3483.x);
                    let _e3502 = unpack2x16float(_e3483.y);
                    let _e3504 = unpack2x16float(_e3483.z);
                    let _e3506 = unpack2x16float(_e3483.w);
                    let _e3508 = unpack2x16float(_e3487.x);
                    let _e3510 = unpack2x16float(_e3487.y);
                    let _e3512 = unpack2x16float(_e3487.z);
                    let _e3514 = unpack2x16float(_e3487.w);
                    let _e3516 = unpack2x16float(_e3490.x);
                    let _e3572 = ((((((((((vec3<f32>(_e3492.x, _e3492.y, _e3494.x) * 0.282095f) + (vec3<f32>(_e3494.y, _e3496.x, _e3496.y) * _e3132)) + (vec3<f32>(_e3498.x, _e3498.y, _e3500.x) * _e3133)) + (vec3<f32>(_e3500.y, _e3502.x, _e3502.y) * _e3134)) + (vec3<f32>(_e3504.x, _e3504.y, _e3506.x) * _e3136)) + (vec3<f32>(_e3506.y, _e3508.x, _e3508.y) * _e3138)) + (vec3<f32>(_e3510.x, _e3510.y, _e3512.x) * _e3142)) + (vec3<f32>(_e3512.y, _e3514.x, _e3514.y) * _e3143)) + (vec3<f32>(_e3516.x, _e3516.y, unpack2x16float(_e3490.y).x) * _e3147)) * _e3476);
                    let _e3579 = min((_e3129 + vec3<i32>(1i, 1i, 0i)), _e3148);
                    let _e3588 = (_e3099 + ((_e3579.x + (_e3125.x * (_e3579.y + (_e3125.y * _e3579.z)))) * 4i));
                    let _e3595 = ((((((vec3<f32>(_e3579) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3088) * _e3062) * 2f) - _e3062) - _e3061);
                    let _e3601 = (dot((_e3595 * inverseSqrt(max(dot(_e3595, _e3595), 0.0000000001f))), _e3103) + 1f);
                    let _e3602 = (_e3131.x * _e3131.y);
                    let _e3608 = (_e3588 + 3i);
                    let _e3612 = global_6.member[_e3608][1u];
                    let _e3617 = (((_e3602 * _e3161.z) * ((0.25f * (_e3601 * _e3601)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3612).y > 0.5f)));
                    let _e3620 = global_6.member[_e3588];
                    let _e3624 = global_6.member[(_e3588 + 1i)];
                    let _e3628 = global_6.member[(_e3588 + 2i)];
                    let _e3631 = global_6.member[_e3608];
                    let _e3633 = unpack2x16float(_e3620.x);
                    let _e3635 = unpack2x16float(_e3620.y);
                    let _e3637 = unpack2x16float(_e3620.z);
                    let _e3639 = unpack2x16float(_e3620.w);
                    let _e3641 = unpack2x16float(_e3624.x);
                    let _e3643 = unpack2x16float(_e3624.y);
                    let _e3645 = unpack2x16float(_e3624.z);
                    let _e3647 = unpack2x16float(_e3624.w);
                    let _e3649 = unpack2x16float(_e3628.x);
                    let _e3651 = unpack2x16float(_e3628.y);
                    let _e3653 = unpack2x16float(_e3628.z);
                    let _e3655 = unpack2x16float(_e3628.w);
                    let _e3657 = unpack2x16float(_e3631.x);
                    let _e3713 = ((((((((((vec3<f32>(_e3633.x, _e3633.y, _e3635.x) * 0.282095f) + (vec3<f32>(_e3635.y, _e3637.x, _e3637.y) * _e3132)) + (vec3<f32>(_e3639.x, _e3639.y, _e3641.x) * _e3133)) + (vec3<f32>(_e3641.y, _e3643.x, _e3643.y) * _e3134)) + (vec3<f32>(_e3645.x, _e3645.y, _e3647.x) * _e3136)) + (vec3<f32>(_e3647.y, _e3649.x, _e3649.y) * _e3138)) + (vec3<f32>(_e3651.x, _e3651.y, _e3653.x) * _e3142)) + (vec3<f32>(_e3653.y, _e3655.x, _e3655.y) * _e3143)) + (vec3<f32>(_e3657.x, _e3657.y, unpack2x16float(_e3631.y).x) * _e3147)) * _e3617);
                    let _e3720 = min((_e3129 + vec3<i32>(0i, 0i, 1i)), _e3148);
                    let _e3729 = (_e3099 + ((_e3720.x + (_e3125.x * (_e3720.y + (_e3125.y * _e3720.z)))) * 4i));
                    let _e3736 = ((((((vec3<f32>(_e3720) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3088) * _e3062) * 2f) - _e3062) - _e3061);
                    let _e3742 = (dot((_e3736 * inverseSqrt(max(dot(_e3736, _e3736), 0.0000000001f))), _e3103) + 1f);
                    let _e3749 = (_e3729 + 3i);
                    let _e3753 = global_6.member[_e3749][1u];
                    let _e3758 = (((_e3177 * _e3131.z) * ((0.25f * (_e3742 * _e3742)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3753).y > 0.5f)));
                    let _e3761 = global_6.member[_e3729];
                    let _e3765 = global_6.member[(_e3729 + 1i)];
                    let _e3769 = global_6.member[(_e3729 + 2i)];
                    let _e3772 = global_6.member[_e3749];
                    let _e3774 = unpack2x16float(_e3761.x);
                    let _e3776 = unpack2x16float(_e3761.y);
                    let _e3778 = unpack2x16float(_e3761.z);
                    let _e3780 = unpack2x16float(_e3761.w);
                    let _e3782 = unpack2x16float(_e3765.x);
                    let _e3784 = unpack2x16float(_e3765.y);
                    let _e3786 = unpack2x16float(_e3765.z);
                    let _e3788 = unpack2x16float(_e3765.w);
                    let _e3790 = unpack2x16float(_e3769.x);
                    let _e3792 = unpack2x16float(_e3769.y);
                    let _e3794 = unpack2x16float(_e3769.z);
                    let _e3796 = unpack2x16float(_e3769.w);
                    let _e3798 = unpack2x16float(_e3772.x);
                    let _e3854 = ((((((((((vec3<f32>(_e3774.x, _e3774.y, _e3776.x) * 0.282095f) + (vec3<f32>(_e3776.y, _e3778.x, _e3778.y) * _e3132)) + (vec3<f32>(_e3780.x, _e3780.y, _e3782.x) * _e3133)) + (vec3<f32>(_e3782.y, _e3784.x, _e3784.y) * _e3134)) + (vec3<f32>(_e3786.x, _e3786.y, _e3788.x) * _e3136)) + (vec3<f32>(_e3788.y, _e3790.x, _e3790.y) * _e3138)) + (vec3<f32>(_e3792.x, _e3792.y, _e3794.x) * _e3142)) + (vec3<f32>(_e3794.y, _e3796.x, _e3796.y) * _e3143)) + (vec3<f32>(_e3798.x, _e3798.y, unpack2x16float(_e3772.y).x) * _e3147)) * _e3758);
                    let _e3861 = min((_e3129 + vec3<i32>(1i, 0i, 1i)), _e3148);
                    let _e3870 = (_e3099 + ((_e3861.x + (_e3125.x * (_e3861.y + (_e3125.y * _e3861.z)))) * 4i));
                    let _e3877 = ((((((vec3<f32>(_e3861) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3088) * _e3062) * 2f) - _e3062) - _e3061);
                    let _e3883 = (dot((_e3877 * inverseSqrt(max(dot(_e3877, _e3877), 0.0000000001f))), _e3103) + 1f);
                    let _e3889 = (_e3870 + 3i);
                    let _e3893 = global_6.member[_e3889][1u];
                    let _e3898 = (((_e3319 * _e3131.z) * ((0.25f * (_e3883 * _e3883)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3893).y > 0.5f)));
                    let _e3901 = global_6.member[_e3870];
                    let _e3905 = global_6.member[(_e3870 + 1i)];
                    let _e3909 = global_6.member[(_e3870 + 2i)];
                    let _e3912 = global_6.member[_e3889];
                    let _e3914 = unpack2x16float(_e3901.x);
                    let _e3916 = unpack2x16float(_e3901.y);
                    let _e3918 = unpack2x16float(_e3901.z);
                    let _e3920 = unpack2x16float(_e3901.w);
                    let _e3922 = unpack2x16float(_e3905.x);
                    let _e3924 = unpack2x16float(_e3905.y);
                    let _e3926 = unpack2x16float(_e3905.z);
                    let _e3928 = unpack2x16float(_e3905.w);
                    let _e3930 = unpack2x16float(_e3909.x);
                    let _e3932 = unpack2x16float(_e3909.y);
                    let _e3934 = unpack2x16float(_e3909.z);
                    let _e3936 = unpack2x16float(_e3909.w);
                    let _e3938 = unpack2x16float(_e3912.x);
                    let _e3994 = ((((((((((vec3<f32>(_e3914.x, _e3914.y, _e3916.x) * 0.282095f) + (vec3<f32>(_e3916.y, _e3918.x, _e3918.y) * _e3132)) + (vec3<f32>(_e3920.x, _e3920.y, _e3922.x) * _e3133)) + (vec3<f32>(_e3922.y, _e3924.x, _e3924.y) * _e3134)) + (vec3<f32>(_e3926.x, _e3926.y, _e3928.x) * _e3136)) + (vec3<f32>(_e3928.y, _e3930.x, _e3930.y) * _e3138)) + (vec3<f32>(_e3932.x, _e3932.y, _e3934.x) * _e3142)) + (vec3<f32>(_e3934.y, _e3936.x, _e3936.y) * _e3143)) + (vec3<f32>(_e3938.x, _e3938.y, unpack2x16float(_e3912.y).x) * _e3147)) * _e3898);
                    let _e4001 = min((_e3129 + vec3<i32>(0i, 1i, 1i)), _e3148);
                    let _e4010 = (_e3099 + ((_e4001.x + (_e3125.x * (_e4001.y + (_e3125.y * _e4001.z)))) * 4i));
                    let _e4017 = ((((((vec3<f32>(_e4001) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3088) * _e3062) * 2f) - _e3062) - _e3061);
                    let _e4023 = (dot((_e4017 * inverseSqrt(max(dot(_e4017, _e4017), 0.0000000001f))), _e3103) + 1f);
                    let _e4029 = (_e4010 + 3i);
                    let _e4033 = global_6.member[_e4029][1u];
                    let _e4038 = (((_e3461 * _e3131.z) * ((0.25f * (_e4023 * _e4023)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4033).y > 0.5f)));
                    let _e4041 = global_6.member[_e4010];
                    let _e4045 = global_6.member[(_e4010 + 1i)];
                    let _e4049 = global_6.member[(_e4010 + 2i)];
                    let _e4052 = global_6.member[_e4029];
                    let _e4054 = unpack2x16float(_e4041.x);
                    let _e4056 = unpack2x16float(_e4041.y);
                    let _e4058 = unpack2x16float(_e4041.z);
                    let _e4060 = unpack2x16float(_e4041.w);
                    let _e4062 = unpack2x16float(_e4045.x);
                    let _e4064 = unpack2x16float(_e4045.y);
                    let _e4066 = unpack2x16float(_e4045.z);
                    let _e4068 = unpack2x16float(_e4045.w);
                    let _e4070 = unpack2x16float(_e4049.x);
                    let _e4072 = unpack2x16float(_e4049.y);
                    let _e4074 = unpack2x16float(_e4049.z);
                    let _e4076 = unpack2x16float(_e4049.w);
                    let _e4078 = unpack2x16float(_e4052.x);
                    let _e4134 = ((((((((((vec3<f32>(_e4054.x, _e4054.y, _e4056.x) * 0.282095f) + (vec3<f32>(_e4056.y, _e4058.x, _e4058.y) * _e3132)) + (vec3<f32>(_e4060.x, _e4060.y, _e4062.x) * _e3133)) + (vec3<f32>(_e4062.y, _e4064.x, _e4064.y) * _e3134)) + (vec3<f32>(_e4066.x, _e4066.y, _e4068.x) * _e3136)) + (vec3<f32>(_e4068.y, _e4070.x, _e4070.y) * _e3138)) + (vec3<f32>(_e4072.x, _e4072.y, _e4074.x) * _e3142)) + (vec3<f32>(_e4074.y, _e4076.x, _e4076.y) * _e3143)) + (vec3<f32>(_e4078.x, _e4078.y, unpack2x16float(_e4052.y).x) * _e3147)) * _e4038);
                    let _e4141 = min((_e3129 + vec3<i32>(1i, 1i, 1i)), _e3148);
                    let _e4150 = (_e3099 + ((_e4141.x + (_e3125.x * (_e4141.y + (_e3125.y * _e4141.z)))) * 4i));
                    let _e4157 = ((((((vec3<f32>(_e4141) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3088) * _e3062) * 2f) - _e3062) - _e3061);
                    let _e4163 = (dot((_e4157 * inverseSqrt(max(dot(_e4157, _e4157), 0.0000000001f))), _e3103) + 1f);
                    let _e4169 = (_e4150 + 3i);
                    let _e4173 = global_6.member[_e4169][1u];
                    let _e4178 = (((_e3602 * _e3131.z) * ((0.25f * (_e4163 * _e4163)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4173).y > 0.5f)));
                    let _e4181 = global_6.member[_e4150];
                    let _e4185 = global_6.member[(_e4150 + 1i)];
                    let _e4189 = global_6.member[(_e4150 + 2i)];
                    let _e4192 = global_6.member[_e4169];
                    let _e4194 = unpack2x16float(_e4181.x);
                    let _e4196 = unpack2x16float(_e4181.y);
                    let _e4198 = unpack2x16float(_e4181.z);
                    let _e4200 = unpack2x16float(_e4181.w);
                    let _e4202 = unpack2x16float(_e4185.x);
                    let _e4204 = unpack2x16float(_e4185.y);
                    let _e4206 = unpack2x16float(_e4185.z);
                    let _e4208 = unpack2x16float(_e4185.w);
                    let _e4210 = unpack2x16float(_e4189.x);
                    let _e4212 = unpack2x16float(_e4189.y);
                    let _e4214 = unpack2x16float(_e4189.z);
                    let _e4216 = unpack2x16float(_e4189.w);
                    let _e4218 = unpack2x16float(_e4192.x);
                    let _e4274 = ((((((((((vec3<f32>(_e4194.x, _e4194.y, _e4196.x) * 0.282095f) + (vec3<f32>(_e4196.y, _e4198.x, _e4198.y) * _e3132)) + (vec3<f32>(_e4200.x, _e4200.y, _e4202.x) * _e3133)) + (vec3<f32>(_e4202.y, _e4204.x, _e4204.y) * _e3134)) + (vec3<f32>(_e4206.x, _e4206.y, _e4208.x) * _e3136)) + (vec3<f32>(_e4208.y, _e4210.x, _e4210.y) * _e3138)) + (vec3<f32>(_e4212.x, _e4212.y, _e4214.x) * _e3142)) + (vec3<f32>(_e4214.y, _e4216.x, _e4216.y) * _e3143)) + (vec3<f32>(_e4218.x, _e4218.y, unpack2x16float(_e4192.y).x) * _e3147)) * _e4178);
                    let _e4279 = (((((((vec4<f32>(_e3289.x, _e3289.y, _e3289.z, _e3193) + vec4<f32>(_e3430.x, _e3430.y, _e3430.z, _e3334)) + vec4<f32>(_e3572.x, _e3572.y, _e3572.z, _e3476)) + vec4<f32>(_e3713.x, _e3713.y, _e3713.z, _e3617)) + vec4<f32>(_e3854.x, _e3854.y, _e3854.z, _e3758)) + vec4<f32>(_e3994.x, _e3994.y, _e3994.z, _e3898)) + vec4<f32>(_e4134.x, _e4134.y, _e4134.z, _e4038)) + vec4<f32>(_e4274.x, _e4274.y, _e4274.z, _e4178));
                    phi_31207_ = _e3024;
                    if (_e4279.w > 0.00001f) {
                        phi_31207_ = mix(_e3024, ((max(_e4279.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e4279.w)) * _e3093.z), vec3(_e3081));
                    }
                    let _e4291 = phi_31207_;
                    phi_31206_ = _e4291;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4293 = phi_31206_;
                    phi_30650_ = _e4293;
                    phi_30649_ = (_e3026 + 1i);
                }
            }
            let _e4296 = local_57;
            phi_30799_ = (_e3013 + ((_e2919 * (_e4296 - _e3007)) * _e2916));
            let _e10508 = local_115;
            phi_30769_ = _e10508;
        }
        let _e4302 = phi_30799_;
        let _e4304 = phi_30769_;
        switch bitcast<i32>(0u) {
            default: {
                let _e4308 = global.member_35[0u];
                if (_e4308 < 0.5f) {
                    phi_30747_ = 1f;
                    phi_30728_ = vec3<f32>(0f, 0f, 0f);
                    phi_30719_ = 1f;
                    phi_30696_ = false;
                    break;
                }
                let _e4310 = i32(_e4308);
                let _e4313 = global.member_35[1u];
                let _e4314 = i32(_e4313);
                let _e4315 = (_e4310 * _e4314);
                let _e4318 = global.member_35[3u];
                let _e4321 = global_3;
                let _e4327 = global.member_35[2u];
                let _e4331 = f32((1i << bitcast<u32>(i32(_e4327))));
                let _e4333 = (vec2<f32>(vec2<i32>(_e4321.xy)) / vec2(_e4331));
                let _e4335 = vec2<i32>(floor(_e4333));
                let _e4337 = (_e4333 - vec2<f32>(_e4335));
                let _e4338 = length(_e2036);
                let _e4341 = fwidth(_e4338);
                phi_30662_ = 0f;
                phi_30659_ = vec3<f32>(0f, 0f, 0f);
                phi_30656_ = 0f;
                phi_30655_ = 0f;
                phi_30654_ = 0i;
                loop {
                    let _e4346 = phi_30662_;
                    let _e4348 = phi_30659_;
                    let _e4350 = phi_30656_;
                    let _e4352 = phi_30655_;
                    let _e4354 = phi_30654_;
                    local_58 = _e4352;
                    local_59 = _e4352;
                    local_60 = _e4350;
                    local_61 = _e4352;
                    local_62 = _e4352;
                    local_63 = _e4352;
                    local_64 = _e4348;
                    local_65 = _e4346;
                    local_66 = _e4352;
                    if (_e4354 < 4i) {
                        let _e4359 = vec2<i32>((_e4354 & 1i), (_e4354 >> bitcast<u32>(1i)));
                        let _e4364 = min((_e4335 + _e4359), vec2<i32>((_e4310 - 1i), (_e4314 - 1i)));
                        let _e4368 = ((_e4364.y * _e4310) + _e4364.x);
                        let _e4371 = global_5.member[_e4368];
                        if (abs((bitcast<f32>((_e4371 & 4294967040u)) - _e4338)) > (((0.01f * _e4338) + 0.01f) + ((1.5f * _e4341) * _e4331))) {
                            phi_31234_ = _e4346;
                            phi_31231_ = _e4348;
                            phi_31222_ = _e4350;
                            phi_31217_ = _e4352;
                            continue;
                        }
                        let _e4379 = mix((vec2<f32>(1f, 1f) - _e4337), _e4337, vec2<f32>(_e4359));
                        let _e4383 = max((_e4379.x * _e4379.y), 0.01f);
                        phi_31236_ = _e4346;
                        phi_31233_ = _e4348;
                        if ((i32((_e4318 + 0.5f)) & 2i) != 0i) {
                            let _e4395 = global_5.member[((2i * _e4315) + _e4368)];
                            let _e4420 = global_5.member[((3i * _e4315) + _e4368)];
                            phi_31236_ = (_e4346 + (_e4383 * bitcast<f32>(_e4420)));
                            phi_31233_ = (_e4348 + ((vec3<f32>(f32((_e4395 & 511u)), f32(((_e4395 >> bitcast<u32>(9i)) & 511u)), f32(((_e4395 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e4395 >> bitcast<u32>(27i))) - 24i)))) * _e4383));
                        }
                        let _e4425 = phi_31236_;
                        let _e4427 = phi_31233_;
                        phi_31234_ = _e4425;
                        phi_31231_ = _e4427;
                        phi_31222_ = (_e4350 + (_e4383 * f32((_e4371 & 255u))));
                        phi_31217_ = (_e4352 + _e4383);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4429 = phi_31234_;
                        let _e4431 = phi_31231_;
                        let _e4433 = phi_31222_;
                        let _e4435 = phi_31217_;
                        phi_30662_ = _e4429;
                        phi_30659_ = _e4431;
                        phi_30656_ = _e4433;
                        phi_30655_ = _e4435;
                        phi_30654_ = (_e4354 + 1i);
                    }
                }
                let _e4438 = local_58;
                if (_e4438 < 0.0001f) {
                    phi_30747_ = 1f;
                    phi_30728_ = vec3<f32>(0f, 0f, 0f);
                    phi_30719_ = 1f;
                    phi_30696_ = false;
                    break;
                }
                let _e4441 = local_59;
                let _e4444 = local_60;
                let _e4447 = local_61;
                let _e4449 = local_62;
                let _e4451 = local_63;
                let _e4454 = local_64;
                let _e4457 = local_65;
                let _e4459 = local_66;
                phi_30747_ = (_e4444 / (255f * _e4441));
                phi_30728_ = (_e4454 / vec3<f32>(_e4447, _e4449, _e4451));
                phi_30719_ = (_e4457 / _e4459);
                phi_30696_ = true;
                break;
            }
        }
        let _e4462 = phi_30747_;
        let _e4464 = phi_30728_;
        let _e4466 = phi_30719_;
        let _e4468 = phi_30696_;
        phi_30812_ = _e4302;
        if _e4468 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4472 = global.member_35[3u];
                    let _e4474 = i32((_e4472 + 0.5f));
                    if ((_e4474 & 1i) != 0i) {
                        phi_30779_ = max(vec3(_e4462), (((((((_e2919 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e4462) + ((_e2919 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e4462) + ((_e2919 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e4462));
                    } else {
                        phi_30779_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e4491 = phi_30779_;
                    let _e4492 = (_e4304 * _e4491);
                    if ((_e4474 & 2i) == 0i) {
                        phi_30780_ = _e4492;
                        break;
                    }
                    let _e4499 = global.member_36[1u];
                    phi_30780_ = mix(_e4492, (_e4464 + (_e4492 * _e4466)), vec3(_e4499));
                    break;
                }
            }
            let _e4503 = phi_30780_;
            phi_30812_ = (_e4302 + ((_e2919 * (_e4503 - _e4304)) * _e2916));
        }
        let _e4509 = phi_30812_;
        let _e4512 = global.member_13[3u];
        phi_30811_ = _e4509;
        if (_e4512 > 0.5f) {
            let _e4515 = global.member_11;
            let _e4520 = global.member_11[3u];
            let _e4522 = global_3;
            let _e4523 = _e4522.xy;
            let _e4525 = global.member_12;
            let _e4530 = global.member_13;
            let _e4533 = clamp(floor((_e4523 * _e4525.xy)), vec2<f32>(0f, 0f), (_e4530.xy - vec2<f32>(1f, 1f)));
            let _e4538 = global.member_12[2u];
            let _e4542 = global.member_12[3u];
            let _e4547 = global.member_13[2u];
            let _e4552 = global.member_13[1u];
            let _e4558 = global.member_13[0u];
            let _e4562 = u32(((((clamp(floor(((log2(max((dot(_e4515.xyz, _e2035) + _e4520), 0.000001f)) * _e4538) + _e4542)), 0f, (_e4547 - 1f)) * _e4552) + _e4533.y) * _e4558) + _e4533.x));
            let _e4569 = global_25.member[(_e4562 >> bitcast<u32>(2i))][(_e4562 & 3u)];
            let _e4570 = (_e4569 & 65535u);
            phi_30813_ = _e4509;
            phi_30809_ = _e4570;
            loop {
                let _e4574 = phi_30813_;
                let _e4576 = phi_30809_;
                local_119 = _e4574;
                if (_e4576 < (_e4570 + (_e4569 >> bitcast<u32>(16i)))) {
                    let _e4579 = (_e4576 / 3u);
                    let _e4586 = global_26.member[(_e4579 >> bitcast<u32>(2i))][(_e4579 & 3u)];
                    let _e4592 = ((_e4586 >> bitcast<u32>(((_e4576 - (_e4579 * 3u)) * 10u))) & 1023u);
                    let _e4595 = global_22.member[_e4592];
                    let _e4597 = (_e4595.xyz - _e2035);
                    let _e4598 = dot(_e4597, _e4597);
                    let _e4600 = (_e4598 * _e4595.w);
                    let _e4603 = clamp((1f - (_e4600 * _e4600)), 0f, 1f);
                    let _e4606 = (_e4597 * inverseSqrt(max(_e4598, 0.00000001f)));
                    let _e4609 = global_23.member[_e4592];
                    let _e4612 = global_24.member[_e4592];
                    let _e4620 = clamp(((dot(-(_e4606), _e4612.xyz) * _e4609.w) + _e4612.w), 0f, 1f);
                    let _e4627 = (_e4609.xyz * ((((_e4603 * _e4603) * _e4620) * _e4620) / max(_e4598, 0.0001f)));
                    phi_31087_ = _e4627;
                    if _e2045 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4631 = global.member_21[2u];
                                let _e4632 = u32(_e4631);
                                if (_e4592 < _e4632) {
                                    let _e4636 = global.member_26[_e4592];
                                    let _e4639 = global.member_15[_e4592];
                                    let _e4648 = (_e4636.z * max((_e4639 * vec4<f32>(_e2035.x, _e2035.y, _e2035.z, 1f)).w, 0f));
                                    let _e4651 = global.member_25[0u];
                                    let _e4657 = global.member_25[1u];
                                    let _e4660 = ((_e2035 + (_e2042 * (_e4648 * _e4651))) + (_e4606 * (_e4648 * _e4657)));
                                    let _e4665 = (_e4639 * vec4<f32>(_e4660.x, _e4660.y, _e4660.z, 1f));
                                    if (_e4665.w <= 0f) {
                                        phi_31024_ = 1f;
                                        break;
                                    }
                                    let _e4670 = (_e4665.xyz / vec3(_e4665.w));
                                    let _e4672 = (_e4670.x < 0f);
                                    phi_15081_ = _e4672;
                                    if !(_e4672) {
                                        phi_15081_ = (_e4670.x > 1f);
                                    }
                                    let _e4676 = phi_15081_;
                                    phi_15088_ = _e4676;
                                    if !(_e4676) {
                                        phi_15088_ = (_e4670.y < 0f);
                                    }
                                    let _e4681 = phi_15088_;
                                    phi_15095_ = _e4681;
                                    if !(_e4681) {
                                        phi_15095_ = (_e4670.y > 1f);
                                    }
                                    let _e4686 = phi_15095_;
                                    phi_15102_ = _e4686;
                                    if !(_e4686) {
                                        phi_15102_ = (_e4670.z > 1f);
                                    }
                                    let _e4691 = phi_15102_;
                                    if _e4691 {
                                        phi_31024_ = 1f;
                                        break;
                                    }
                                    let _e4694 = _e4636.xy;
                                    let _e4696 = global.member_23;
                                    let _e4697 = _e4696.zw;
                                    let _e4700 = global.member_25[3u];
                                    let _e4702 = (_e4694 + (_e4670.xy * _e4697));
                                    let _e4704 = global.member_22;
                                    let _e4705 = _e4704.xy;
                                    let _e4706 = (_e4705 * 0.5f);
                                    let _e4707 = (_e4694 + _e4706);
                                    let _e4709 = ((_e4694 + _e4697) - _e4706);
                                    let _e4714 = vec4<f32>(_e4707.x, _e4707.y, _e4709.x, _e4709.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4718 = global.member_25[2u];
                                            let _e4719 = i32(_e4718);
                                            if (_e4719 > 0i) {
                                                let _e4724 = global.member_10[3u];
                                                let _e4732 = (fract((52.982918f * fract(dot((_e4523 + vec2((5.588238f * _e4724))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_31023_ = vec2<f32>(cos(_e4732), sin(_e4732));
                                                phi_31021_ = 0f;
                                                phi_31020_ = 0f;
                                                phi_31019_ = 0i;
                                                loop {
                                                    let _e4739 = phi_31023_;
                                                    let _e4741 = phi_31021_;
                                                    let _e4743 = phi_31020_;
                                                    let _e4745 = phi_31019_;
                                                    local_67 = _e4743;
                                                    local_68 = _e4741;
                                                    if (_e4745 < _e4719) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4749 = ((f32(_e4745) + 0.5f) * (1f / f32(_e4719)));
                                                        let _e4753 = (1f - (0.5f * _e4749));
                                                        let _e4758 = clamp((_e4702 + ((_e4739 * sqrt(_e4749)) * (_e4705 * _e4700))), _e4714.xy, _e4714.zw);
                                                        let _e4763 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4758.x, _e4758.y, _e4670.z).xy, _e4670.z);
                                                        phi_31023_ = vec2<f32>(((_e4739.x * -0.7373688f) - (_e4739.y * 0.6754903f)), ((_e4739.x * 0.6754903f) + (_e4739.y * -0.7373688f)));
                                                        phi_31021_ = (_e4741 + _e4753);
                                                        phi_31020_ = (_e4743 + (_e4753 * _e4763));
                                                        phi_31019_ = (_e4745 + 1i);
                                                    }
                                                }
                                                let _e4778 = local_67;
                                                let _e4780 = local_68;
                                                phi_31022_ = (_e4778 / _e4780);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4785 = global.member_22[2u];
                                                    let _e4786 = i32(_e4785);
                                                    if (_e4786 <= 0i) {
                                                        let _e4790 = clamp(_e4702, _e4714.xy, _e4714.zw);
                                                        let _e4795 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4790.x, _e4790.y, _e4670.z).xy, _e4670.z);
                                                        phi_31018_ = _e4795;
                                                        break;
                                                    }
                                                    let _e4797 = ((_e4702 / _e4705) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4798 = floor(_e4797);
                                                    let _e4799 = (_e4797 - _e4798);
                                                    let _e4801 = (_e4786 == 1i);
                                                    if _e4801 {
                                                        let _e4802 = (_e4799 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4802);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4802);
                                                        let _e4808 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4799) / _e4808) - vec2<f32>(1f, 1f));
                                                        let _e4812 = local_16[1i];
                                                        local_17[1i] = ((_e4799 / _e4812) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4816 = (_e4799 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4816);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4816);
                                                        let _e4824 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4799 * 2f)) / _e4824) - vec2<f32>(2f, 2f));
                                                        let _e4829 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4799) / _e4829);
                                                        let _e4832 = local_16[2i];
                                                        local_17[2i] = ((_e4799 / _e4832) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4837 = select(3i, 2i, _e4801);
                                                    phi_31011_ = 0f;
                                                    phi_31008_ = 0i;
                                                    loop {
                                                        let _e4839 = phi_31011_;
                                                        let _e4841 = phi_31008_;
                                                        local_69 = _e4839;
                                                        if (_e4841 < _e4837) {
                                                            phi_31017_ = _e4839;
                                                            phi_31014_ = 0i;
                                                            loop {
                                                                let _e4844 = phi_31017_;
                                                                let _e4846 = phi_31014_;
                                                                local_117 = _e4844;
                                                                if (_e4846 < _e4837) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4850 = local_17[_e4846][0u];
                                                                    let _e4853 = local_17[_e4841][1u];
                                                                    let _e4859 = clamp((_e4705 * ((_e4798 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4850, _e4853))), _e4714.xy, _e4714.zw);
                                                                    let _e4862 = local_16[_e4846][0u];
                                                                    let _e4865 = local_16[_e4841][1u];
                                                                    let _e4871 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4859.x, _e4859.y, _e4670.z).xy, _e4670.z);
                                                                    phi_31017_ = (_e4844 + ((_e4862 * _e4865) * _e4871));
                                                                    phi_31014_ = (_e4846 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10552 = local_117;
                                                            phi_31011_ = _e10552;
                                                            phi_31008_ = (_e4841 + 1i);
                                                        }
                                                    }
                                                    let _e4877 = local_69;
                                                    phi_31018_ = (_e4877 * select(0.0069444445f, 0.0625f, _e4801));
                                                    break;
                                                }
                                            }
                                            let _e4880 = phi_31018_;
                                            phi_31022_ = _e4880;
                                            break;
                                        }
                                    }
                                    let _e4882 = phi_31022_;
                                    phi_31024_ = _e4882;
                                    break;
                                }
                                let _e4883 = (_e4592 - _e4632);
                                let _e4886 = global.member_21[3u];
                                if (_e4883 >= u32(_e4886)) {
                                    phi_31024_ = 1f;
                                    break;
                                }
                                let _e4891 = global.member_27[_e4883];
                                let _e4894 = global.member_28[_e4883];
                                let _e4896 = _e4891.xyz;
                                let _e4899 = (_e4891.w * length((_e2035 - _e4896)));
                                let _e4902 = global.member_25[0u];
                                let _e4908 = global.member_25[1u];
                                let _e4912 = (((_e2035 + (_e2042 * (_e4899 * _e4902))) + (_e4606 * (_e4899 * _e4908))) - _e4896);
                                let _e4913 = abs(_e4912);
                                let _e4916 = (_e4913.x >= _e4913.y);
                                phi_15174_ = _e4916;
                                if _e4916 {
                                    phi_15174_ = (_e4913.x >= _e4913.z);
                                }
                                let _e4920 = phi_15174_;
                                if _e4920 {
                                    phi_30990_ = select(1i, 0i, (_e4912.x > 0f));
                                    phi_30988_ = _e4913.x;
                                } else {
                                    let _e4925 = (_e4913.y >= _e4913.z);
                                    if _e4925 {
                                        phi_30991_ = select(3i, 2i, (_e4912.y > 0f));
                                    } else {
                                        phi_30991_ = select(5i, 4i, (_e4912.z > 0f));
                                    }
                                    let _e4933 = phi_30991_;
                                    phi_30990_ = _e4933;
                                    phi_30988_ = select(_e4913.z, _e4913.y, _e4925);
                                }
                                let _e4936 = phi_30990_;
                                let _e4938 = phi_30988_;
                                if (_e4938 <= 0f) {
                                    phi_31024_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4941 = local_18[_e4936];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4944 = local_19[_e4936];
                                let _e4949 = global.member_24[2u];
                                let _e4952 = (vec2<f32>(dot(_e4912, _e4941), dot(_e4912, _e4944)) / vec2((_e4938 * _e4949)));
                                let _e4956 = (_e4894.z + (_e4894.w / _e4938));
                                if (_e4956 > 1f) {
                                    phi_31024_ = 1f;
                                    break;
                                }
                                let _e4971 = global.member_24;
                                let _e4972 = _e4971.xy;
                                let _e4974 = (_e4894.xy + (vec2<f32>(f32((_e4936 - (i32(floor((f32(_e4936) / f32(3i)))) * 3i))), f32((_e4936 / 3i))) * _e4972));
                                let _e4984 = global.member_25[3u];
                                let _e4986 = (_e4974 + (vec2<f32>((0.5f + (0.5f * _e4952.x)), (0.5f - (0.5f * _e4952.y))) * _e4972));
                                let _e4988 = global.member_22;
                                let _e4989 = _e4988.xy;
                                let _e4990 = (_e4989 * 0.5f);
                                let _e4991 = (_e4974 + _e4990);
                                let _e4993 = ((_e4974 + _e4972) - _e4990);
                                let _e4998 = vec4<f32>(_e4991.x, _e4991.y, _e4993.x, _e4993.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e5002 = global.member_25[2u];
                                        let _e5003 = i32(_e5002);
                                        if (_e5003 > 0i) {
                                            let _e5008 = global.member_10[3u];
                                            let _e5016 = (fract((52.982918f * fract(dot((_e4523 + vec2((5.588238f * _e5008))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_31007_ = vec2<f32>(cos(_e5016), sin(_e5016));
                                            phi_31005_ = 0f;
                                            phi_31004_ = 0f;
                                            phi_31003_ = 0i;
                                            loop {
                                                let _e5023 = phi_31007_;
                                                let _e5025 = phi_31005_;
                                                let _e5027 = phi_31004_;
                                                let _e5029 = phi_31003_;
                                                local_70 = _e5027;
                                                local_71 = _e5025;
                                                if (_e5029 < _e5003) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e5033 = ((f32(_e5029) + 0.5f) * (1f / f32(_e5003)));
                                                    let _e5037 = (1f - (0.5f * _e5033));
                                                    let _e5042 = clamp((_e4986 + ((_e5023 * sqrt(_e5033)) * (_e4989 * _e4984))), _e4998.xy, _e4998.zw);
                                                    let _e5047 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5042.x, _e5042.y, _e4956).xy, _e4956);
                                                    phi_31007_ = vec2<f32>(((_e5023.x * -0.7373688f) - (_e5023.y * 0.6754903f)), ((_e5023.x * 0.6754903f) + (_e5023.y * -0.7373688f)));
                                                    phi_31005_ = (_e5025 + _e5037);
                                                    phi_31004_ = (_e5027 + (_e5037 * _e5047));
                                                    phi_31003_ = (_e5029 + 1i);
                                                }
                                            }
                                            let _e5062 = local_70;
                                            let _e5064 = local_71;
                                            phi_31006_ = (_e5062 / _e5064);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e5069 = global.member_22[2u];
                                                let _e5070 = i32(_e5069);
                                                if (_e5070 <= 0i) {
                                                    let _e5074 = clamp(_e4986, _e4998.xy, _e4998.zw);
                                                    let _e5079 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5074.x, _e5074.y, _e4956).xy, _e4956);
                                                    phi_31002_ = _e5079;
                                                    break;
                                                }
                                                let _e5081 = ((_e4986 / _e4989) + vec2<f32>(0.5f, 0.5f));
                                                let _e5082 = floor(_e5081);
                                                let _e5083 = (_e5081 - _e5082);
                                                let _e5085 = (_e5070 == 1i);
                                                if _e5085 {
                                                    let _e5086 = (_e5083 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e5086);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e5086);
                                                    let _e5092 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e5083) / _e5092) - vec2<f32>(1f, 1f));
                                                    let _e5096 = local_14[1i];
                                                    local_15[1i] = ((_e5083 / _e5096) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e5100 = (_e5083 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e5100);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e5100);
                                                    let _e5108 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e5083 * 2f)) / _e5108) - vec2<f32>(2f, 2f));
                                                    let _e5113 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e5083) / _e5113);
                                                    let _e5116 = local_14[2i];
                                                    local_15[2i] = ((_e5083 / _e5116) + vec2<f32>(2f, 2f));
                                                }
                                                let _e5121 = select(3i, 2i, _e5085);
                                                phi_30995_ = 0f;
                                                phi_30992_ = 0i;
                                                loop {
                                                    let _e5123 = phi_30995_;
                                                    let _e5125 = phi_30992_;
                                                    local_72 = _e5123;
                                                    if (_e5125 < _e5121) {
                                                        phi_31001_ = _e5123;
                                                        phi_30998_ = 0i;
                                                        loop {
                                                            let _e5128 = phi_31001_;
                                                            let _e5130 = phi_30998_;
                                                            local_118 = _e5128;
                                                            if (_e5130 < _e5121) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e5134 = local_15[_e5130][0u];
                                                                let _e5137 = local_15[_e5125][1u];
                                                                let _e5143 = clamp((_e4989 * ((_e5082 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5134, _e5137))), _e4998.xy, _e4998.zw);
                                                                let _e5146 = local_14[_e5130][0u];
                                                                let _e5149 = local_14[_e5125][1u];
                                                                let _e5155 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5143.x, _e5143.y, _e4956).xy, _e4956);
                                                                phi_31001_ = (_e5128 + ((_e5146 * _e5149) * _e5155));
                                                                phi_30998_ = (_e5130 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10571 = local_118;
                                                        phi_30995_ = _e10571;
                                                        phi_30992_ = (_e5125 + 1i);
                                                    }
                                                }
                                                let _e5161 = local_72;
                                                phi_31002_ = (_e5161 * select(0.0069444445f, 0.0625f, _e5085));
                                                break;
                                            }
                                        }
                                        let _e5164 = phi_31002_;
                                        phi_31006_ = _e5164;
                                        break;
                                    }
                                }
                                let _e5166 = phi_31006_;
                                phi_31024_ = _e5166;
                                break;
                            }
                        }
                        let _e5168 = phi_31024_;
                        phi_31087_ = (_e4627 * _e5168);
                    }
                    let _e5171 = phi_31087_;
                    let _e5172 = dot(_e2027, _e4606);
                    local_116 = (_e4574 + (((_e2919 * max(_e5172, 0f)) * _e5171) + (_e5171 * ((pow(max(dot(_e2027, normalize((_e4606 + _e2037))), 0f), _e2927) * _e2931) * step(0f, _e5172)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10538 = local_116;
                    phi_30813_ = _e10538;
                    phi_30809_ = (_e4576 + bitcast<u32>(1i));
                }
            }
            let _e10582 = local_119;
            phi_30811_ = _e10582;
        }
        let _e5190 = phi_30811_;
        phi_30815_ = _e2919;
        phi_30810_ = _e5190;
    } else {
        if _e372 {
            phi_29176_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e522.x > 0f) {
                let _e5195 = textureSampleGrad(global_33, global_12, _e520, _e518.xy, _e518.zw);
                phi_29176_ = (_e5195 * _e522.x);
            }
            let _e5198 = phi_29176_;
            phi_29190_ = _e5198;
            if (_e522.y > 0f) {
                let _e5203 = textureSampleGrad(global_33, global_12, _e516, _e514.xy, _e514.zw);
                phi_29190_ = (_e5198 + (_e5203 * _e522.y));
            }
            let _e5207 = phi_29190_;
            phi_29191_ = _e5207;
            if (_e522.z > 0f) {
                let _e5212 = textureSampleGrad(global_33, global_12, _e512, _e510.xy, _e510.zw);
                phi_29191_ = (_e5207 + (_e5212 * _e522.z));
            }
            let _e5216 = phi_29191_;
            phi_29192_ = _e5216;
        } else {
            let _e5217 = textureSample(global_33, global_12, _e368);
            phi_29192_ = _e5217;
        }
        let _e5219 = phi_29192_;
        let _e5222 = global_15.member_4[0u];
        let _e5226 = global_34[1u];
        let _e5228 = clamp(((_e5222 * _e5219.z) * _e5226), 0f, 1f);
        let _e5231 = global_15.member_4[1u];
        let _e5235 = global_34[0u];
        let _e5237 = clamp(((_e5231 * _e5219.y) * _e5235), 0.045f, 1f);
        phi_29381_ = _e5237;
        phi_29380_ = _e5228;
        if (_e969 > 0f) {
            phi_29381_ = mix(_e5237, max(_e967.x, 0.045f), _e969);
            phi_29380_ = mix(_e5228, _e967.y, _e969);
        }
        let _e5245 = phi_29381_;
        let _e5247 = phi_29380_;
        switch bitcast<i32>(0u) {
            default: {
                if ((_e2004 + _e2002) <= 0f) {
                    phi_29681_ = _e5245;
                    phi_29680_ = _e5247;
                    phi_29679_ = _e2822;
                    break;
                }
                let _e5256 = mix(1f, 0.2f, ((1f - _e5247) * clamp(((_e5245 - 0.5f) * 2.5f), 0f, 1f)));
                let _e5261 = (_e5245 * mix(1f, _e5256, (0.5f * _e2004)));
                phi_29681_ = clamp(mix(mix(mix(_e5261, min(_e5261, 0.3f), (_e2004 * 0.6f)), 0.03f, _e2000), 0.75f, _e2002), 0.045f, 1f);
                phi_29680_ = mix(mix(_e5247, 0f, _e2000), 0f, _e2002);
                phi_29679_ = ((_e2822 * mix(1f, _e5256, _e2004)) * mix(1f, 0.7f, _e2000));
                break;
            }
        }
        let _e5273 = phi_29681_;
        let _e5275 = phi_29680_;
        let _e5277 = phi_29679_;
        let _e5278 = (_e5273 * _e5273);
        let _e5280 = (_e5277 * (1f - _e5275));
        let _e5282 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e5277, vec3(_e5275));
        let _e5283 = (_e2018 > 0f);
        phi_29709_ = _e2027;
        if _e5283 {
            let _e5284 = dpdx(_e2035);
            let _e5285 = dpdy(_e2035);
            let _e5286 = cross(_e5284, _e5285);
            phi_29710_ = _e2027;
            if (dot(_e5286, _e5286) > 0.00000000000000000001f) {
                phi_29710_ = normalize(((normalize(_e5286) * select(1f, -1f, (dot(_e5286, _e2037) < 0f))) + (_e2027 - _e973)));
            }
            let _e5298 = phi_29710_;
            phi_29709_ = _e5298;
        }
        let _e5300 = phi_29709_;
        let _e5302 = max(dot(_e5300, _e2037), 0.0001f);
        let _e5305 = dot(_e5300, _e2031);
        let _e5306 = clamp(_e5305, 0f, 1f);
        let _e5308 = clamp(dot(_e5300, _e2039), 0f, 1f);
        let _e5310 = clamp(dot(_e2037, _e2039), 0f, 1f);
        phi_29714_ = _e5302;
        phi_29713_ = _e5310;
        if _e5283 {
            phi_29714_ = max(_e5302, 0.5f);
            phi_29713_ = max(_e5310, 0.5f);
        }
        let _e5314 = phi_29714_;
        let _e5316 = phi_29713_;
        let _e5319 = (vec3<f32>(1f, 1f, 1f) - _e5282);
        let _e5321 = (_e5282 + (_e5319 * pow((1f - _e5316), 5f)));
        let _e5322 = (_e5278 * _e5278);
        let _e5324 = (_e5322 - 1f);
        let _e5326 = (((_e5308 * _e5308) * _e5324) + 1f);
        let _e5331 = (1f - _e5322);
        let _e5334 = sqrt((((_e5314 * _e5314) * _e5331) + _e5322));
        let _e5353 = ((((((vec3<f32>(1f, 1f, 1f) - _e5321) * _e5280) * clamp(dot(_e2027, _e2031), 0f, 1f)) + (((_e5321 * ((_e5322 / ((3.1415927f * _e5326) * _e5326)) * (0.5f / max(((_e5306 * _e5334) + (_e5314 * sqrt((((_e5306 * _e5306) * _e5331) + _e5322)))), 0.00001f)))) * 3.1415927f) * _e5306)) * _e2829) * _e2820);
        phi_29844_ = _e5353;
        if _e5283 {
            phi_29844_ = (_e5353 + (((((_e5280 * _e2829) * _e2820) * _e2018) * clamp(-(_e5305), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e2037), _e2031), 0f, 1f), 3f)))));
        }
        let _e5369 = phi_29844_;
        let _e5372 = global.member_29[0u];
        let _e5373 = (_e5372 > 0.5f);
        if _e5373 {
            let _e5378 = textureSample(global_13, global_14, (((vec2<f32>(_e5314, _e5273) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e5381 = global.member_29;
            let _e5388 = ((_e5381.z * _e2027.x) - (_e5381.w * _e2027.z));
            let _e5392 = ((_e5381.w * _e2027.x) + (_e5381.z * _e2027.z));
            let _e5396 = (1.092548f * _e5388);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e2027.y), (0.488603f * _e5392), (0.488603f * _e5388), (_e5396 * _e2027.y), ((1.092548f * _e2027.y) * _e5392), (0.315392f * (((3f * _e5392) * _e5392) - 1f)), (_e5396 * _e5392), (0.546274f * ((_e5388 * _e5388) - (_e2027.y * _e2027.y))));
            phi_29747_ = vec3<f32>(0f, 0f, 0f);
            phi_29746_ = 0i;
            loop {
                let _e5411 = phi_29747_;
                let _e5413 = phi_29746_;
                local_73 = _e5411;
                if (_e5413 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5417 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e5413, 0i)), 0i);
                    let _e5420 = local_13[_e5413];
                    phi_29747_ = (_e5411 + (_e5417.xyz * _e5420));
                    phi_29746_ = (_e5413 + 1i);
                }
            }
            let _e5425 = local_73;
            let _e5429 = global.member_29[1u];
            let _e5432 = reflect(-(_e2037), _e5300);
            let _e5449 = vec2<f32>(((atan2(((_e5381.z * _e5432.x) - (_e5381.w * _e5432.z)), -(((_e5381.w * _e5432.x) + (_e5381.z * _e5432.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5432.y, -1f, 1f)) * 0.31830987f));
            let _e5450 = (_e5273 * 5f);
            let _e5452 = min(i32(_e5450), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5454 = local_11[_e5452];
            let _e5458 = ((_e5449 * vec2<f32>(_e5454.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5459 = floor(_e5458);
            let _e5460 = (_e5458 - _e5459);
            let _e5462 = i32(_e5459.x);
            let _e5464 = i32(_e5459.y);
            phi_29750_ = _e5462;
            if (_e5462 < 0i) {
                phi_29750_ = (_e5462 + _e5454.z);
            }
            let _e5469 = phi_29750_;
            phi_29751_ = _e5469;
            if (_e5469 >= _e5454.z) {
                phi_29751_ = (_e5469 - _e5454.z);
            }
            let _e5474 = phi_29751_;
            let _e5475 = (_e5474 + 1i);
            let _e5477 = select(_e5475, 0i, (_e5475 == _e5454.z));
            let _e5481 = min((_e5464 + 1i), (_e5454.w - 1i));
            let _e5482 = max(_e5464, 0i);
            let _e5483 = _e5454.xy;
            let _e5486 = textureLoad(global_11, (_e5483 + vec2<i32>(_e5474, _e5482)), 0i);
            let _e5490 = textureLoad(global_11, (_e5483 + vec2<i32>(_e5477, _e5482)), 0i);
            let _e5494 = textureLoad(global_11, (_e5483 + vec2<i32>(_e5474, _e5481)), 0i);
            let _e5498 = textureLoad(global_11, (_e5483 + vec2<i32>(_e5477, _e5481)), 0i);
            let _e5501 = vec3(_e5460.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5509 = local_12[(_e5452 + 1i)];
            let _e5513 = ((_e5449 * vec2<f32>(_e5509.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5514 = floor(_e5513);
            let _e5515 = (_e5513 - _e5514);
            let _e5517 = i32(_e5514.x);
            let _e5519 = i32(_e5514.y);
            phi_29757_ = _e5517;
            if (_e5517 < 0i) {
                phi_29757_ = (_e5517 + _e5509.z);
            }
            let _e5524 = phi_29757_;
            phi_29758_ = _e5524;
            if (_e5524 >= _e5509.z) {
                phi_29758_ = (_e5524 - _e5509.z);
            }
            let _e5529 = phi_29758_;
            let _e5530 = (_e5529 + 1i);
            let _e5532 = select(_e5530, 0i, (_e5530 == _e5509.z));
            let _e5536 = min((_e5519 + 1i), (_e5509.w - 1i));
            let _e5537 = max(_e5519, 0i);
            let _e5538 = _e5509.xy;
            let _e5541 = textureLoad(global_11, (_e5538 + vec2<i32>(_e5529, _e5537)), 0i);
            let _e5545 = textureLoad(global_11, (_e5538 + vec2<i32>(_e5532, _e5537)), 0i);
            let _e5549 = textureLoad(global_11, (_e5538 + vec2<i32>(_e5529, _e5536)), 0i);
            let _e5553 = textureLoad(global_11, (_e5538 + vec2<i32>(_e5532, _e5536)), 0i);
            let _e5556 = vec3(_e5515.x);
            phi_29801_ = (max(_e5425, vec3<f32>(0f, 0f, 0f)) * _e5429);
            phi_29789_ = _e5378.xy;
            phi_29765_ = (mix(mix(mix(_e5486.xyz, _e5490.xyz, _e5501), mix(_e5494.xyz, _e5498.xyz, _e5501), vec3(_e5460.y)), mix(mix(_e5541.xyz, _e5545.xyz, _e5556), mix(_e5549.xyz, _e5553.xyz, _e5556), vec3(_e5515.y)), vec3((_e5450 - f32(_e5452)))) * _e5429);
        } else {
            let _e5568 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e5273) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e5581 = global.member_9;
            let _e5582 = _e5581.xyz;
            let _e5584 = global.member_8;
            let _e5585 = _e5584.xyz;
            let _e5593 = global.member_8[3u];
            let _e5594 = (mix(_e5582, _e5585, vec3(((_e2027.y * 0.5f) + 0.5f))) * _e5593);
            phi_29801_ = _e5594;
            phi_29789_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e5568.x * _e5568.x), exp2((-9.28f * _e5314))) * _e5568.x) + _e5568.y)) + _e5568.zw);
            phi_29765_ = mix((mix(_e5582, _e5585, vec3(((reflect(-(_e2037), _e5300).y * 0.5f) + 0.5f))) * _e5593), _e5594, vec3(_e5273));
        }
        let _e5606 = phi_29801_;
        let _e5608 = phi_29789_;
        let _e5610 = phi_29765_;
        phi_6583_ = _e2830;
        if _e2830 {
            let _e5613 = global.member_33[2u];
            phi_6583_ = (_e5613 > 0.5f);
        }
        let _e5616 = phi_6583_;
        phi_29810_ = _e5610;
        if _e5616 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5619 = global.member_31;
                    let _e5620 = _e5619.xyz;
                    let _e5623 = global.member_33[0u];
                    let _e5628 = global.member_31[3u];
                    let _e5637 = global.member_32[1u];
                    let _e5643 = global.member_32[0u];
                    let _e5646 = (((_e5643 * (1f - smoothstep((_e5623 * 0.5f), _e5623, abs((dot(_e5620, _e2035) - _e5628))))) * smoothstep(0.5f, 0.9f, dot(_e2042, _e5620))) * (1f - smoothstep((_e5637 * 0.5f), _e5637, _e5273)));
                    if (_e5646 <= 0f) {
                        phi_29786_ = _e5610;
                        break;
                    }
                    let _e5653 = global.member_32[3u];
                    let _e5655 = (_e2035 + ((_e2027 - (_e5620 * dot(_e2027, _e5620))) * _e5653));
                    let _e5657 = global.member_30;
                    let _e5662 = (_e5657 * vec4<f32>(_e5655.x, _e5655.y, _e5655.z, 1f));
                    let _e5674 = global.member_32[2u];
                    phi_29785_ = 0f;
                    phi_29784_ = vec3<f32>(0f, 0f, 0f);
                    phi_29783_ = 0i;
                    loop {
                        let _e5677 = phi_29785_;
                        let _e5679 = phi_29784_;
                        let _e5681 = phi_29783_;
                        local_74 = _e5679;
                        local_75 = _e5677;
                        if (_e5681 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e5683 = f32(_e5681);
                            let _e5688 = (_e5683 * 2.3999631f);
                            let _e5692 = global.member_33[1u];
                            let _e5697 = ((((vec2<f32>(_e5662.x, -(_e5662.y)) / vec2(_e5662.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e5688) * _e5692), sin(_e5688)) * (sqrt(((_e5683 + 0.5f) * 0.083333336f)) * (_e5674 * _e5273))));
                            let _e5699 = min(_e5697, (vec2<f32>(1f, 1f) - _e5697));
                            let _e5703 = smoothstep(0f, 0.04f, min(_e5699.x, _e5699.y));
                            let _e5705 = textureSampleLevel(global_27, global_12, clamp(_e5697, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e5706 = _e5705.xyz;
                            phi_29785_ = (_e5677 + (_e5705.w * _e5703));
                            phi_29784_ = (_e5679 + ((_e5706 / (vec3<f32>(1f, 1f, 1f) - min(_e5706, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e5703));
                            phi_29783_ = (_e5681 + 1i);
                        }
                    }
                    let _e5717 = local_74;
                    let _e5720 = local_75;
                    phi_29786_ = mix(_e5610, ((_e5717 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e5610 * (1f - (_e5720 * 0.083333336f)))), vec3(_e5646));
                    break;
                }
            }
            let _e5728 = phi_29786_;
            phi_29810_ = _e5728;
        }
        let _e5730 = phi_29810_;
        let _e5735 = ((_e5282 * _e5608.x) + vec3(_e5608.y));
        let _e5737 = ((vec3<f32>(1f, 1f, 1f) - _e5735) * _e5280);
        let _e5742 = (_e5369 + (((_e5737 * _e5606) + (_e5735 * _e5730)) * _e2916));
        let _e5745 = global.member_34[0u];
        let _e5748 = global.member_34[1u];
        phi_30394_ = _e5742;
        phi_30339_ = _e5730;
        phi_30286_ = _e5606;
        if ((_e5745 + _e5748) > 0.5f) {
            if (_e5748 > 0.5f) {
                phi_29851_ = _e5606;
                phi_29850_ = 0i;
                loop {
                    let _e5755 = phi_29851_;
                    let _e5757 = phi_29850_;
                    local_120 = _e5755;
                    if (_e5757 < i32(_e5748)) {
                        let _e5760 = (8i * (i32(_e5745) + _e5757));
                        let _e5764 = global_6.member[(_e5760 + 3i)];
                        let _e5765 = bitcast<vec4<f32>>(_e5764);
                        let _e5768 = global_6.member[_e5760];
                        let _e5769 = bitcast<vec4<f32>>(_e5768);
                        let _e5773 = global_6.member[(_e5760 + 1i)];
                        let _e5774 = bitcast<vec4<f32>>(_e5773);
                        let _e5778 = global_6.member[(_e5760 + 2i)];
                        let _e5779 = bitcast<vec4<f32>>(_e5778);
                        let _e5780 = _e5769.xyz;
                        let _e5784 = _e5774.xyz;
                        let _e5788 = _e5779.xyz;
                        let _e5792 = vec3<f32>((dot(_e5780, _e2035) + _e5769.w), (dot(_e5784, _e2035) + _e5774.w), (dot(_e5788, _e2035) + _e5779.w));
                        let _e5793 = _e5765.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5797 = (_e5793 - abs(_e5792));
                                let _e5802 = min(_e5797.x, min(_e5797.y, _e5797.z));
                                if (_e5802 <= 0f) {
                                    phi_30633_ = 0f;
                                    break;
                                }
                                if (_e5765.w <= 0f) {
                                    phi_30633_ = 1f;
                                    break;
                                }
                                let _e5806 = min((_e5802 / _e5765.w), 1f);
                                phi_30633_ = ((_e5806 * _e5806) * (3f - (2f * _e5806)));
                                break;
                            }
                        }
                        let _e5812 = phi_30633_;
                        if (_e5812 <= 0f) {
                            phi_31150_ = _e5755;
                            continue;
                        }
                        let _e5817 = global_6.member[(_e5760 + 4i)];
                        let _e5819 = bitcast<vec4<f32>>(_e5817).xyz;
                        let _e5823 = global_6.member[(_e5760 + 5i)];
                        let _e5824 = bitcast<vec4<f32>>(_e5823);
                        let _e5829 = global_6.member[(_e5760 + 6i)][0u];
                        let _e5830 = bitcast<i32>(_e5829);
                        let _e5831 = dot(_e5780, _e2027);
                        let _e5832 = dot(_e5784, _e2027);
                        let _e5833 = dot(_e5788, _e2027);
                        let _e5834 = vec3<f32>(_e5831, _e5832, _e5833);
                        let _e5840 = ((_e2035 + (_e2027 * _e5824.x)) + (_e2037 * _e5824.y));
                        let _e5855 = clamp(((((vec3<f32>((dot(_e5780, _e5840) + _e5769.w), (dot(_e5784, _e5840) + _e5774.w), (dot(_e5788, _e5840) + _e5779.w)) + _e5793) / max((_e5793 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5819) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5819 - vec3<f32>(1f, 1f, 1f)));
                        let _e5856 = vec3<i32>(_e5819);
                        let _e5860 = min(vec3<i32>(_e5855), max((_e5856 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5862 = (_e5855 - vec3<f32>(_e5860));
                        let _e5863 = (0.488603f * _e5832);
                        let _e5864 = (0.488603f * _e5833);
                        let _e5865 = (0.488603f * _e5831);
                        let _e5866 = (1.092548f * _e5831);
                        let _e5867 = (_e5866 * _e5832);
                        let _e5869 = ((1.092548f * _e5832) * _e5833);
                        let _e5873 = (0.315392f * (((3f * _e5833) * _e5833) - 1f));
                        let _e5874 = (_e5866 * _e5833);
                        let _e5878 = (0.546274f * ((_e5831 * _e5831) - (_e5832 * _e5832)));
                        let _e5879 = (_e5856 - vec3<i32>(1i, 1i, 1i));
                        let _e5880 = min(_e5860, _e5879);
                        let _e5891 = (_e5830 + ((_e5880.x + (_e5856.x * (_e5880.y + (_e5856.y * _e5880.z)))) * 4i));
                        let _e5892 = (vec3<f32>(1f, 1f, 1f) - _e5862);
                        let _e5899 = ((((((vec3<f32>(_e5880) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5819) * _e5793) * 2f) - _e5793) - _e5792);
                        let _e5905 = (dot((_e5899 * inverseSqrt(max(dot(_e5899, _e5899), 0.0000000001f))), _e5834) + 1f);
                        let _e5908 = (_e5892.x * _e5892.y);
                        let _e5915 = (_e5891 + 3i);
                        let _e5919 = global_6.member[_e5915][1u];
                        let _e5924 = (((_e5908 * _e5892.z) * ((0.25f * (_e5905 * _e5905)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5919).y > 0.5f)));
                        let _e5927 = global_6.member[_e5891];
                        let _e5931 = global_6.member[(_e5891 + 1i)];
                        let _e5935 = global_6.member[(_e5891 + 2i)];
                        let _e5938 = global_6.member[_e5915];
                        let _e5940 = unpack2x16float(_e5927.x);
                        let _e5942 = unpack2x16float(_e5927.y);
                        let _e5944 = unpack2x16float(_e5927.z);
                        let _e5946 = unpack2x16float(_e5927.w);
                        let _e5948 = unpack2x16float(_e5931.x);
                        let _e5950 = unpack2x16float(_e5931.y);
                        let _e5952 = unpack2x16float(_e5931.z);
                        let _e5954 = unpack2x16float(_e5931.w);
                        let _e5956 = unpack2x16float(_e5935.x);
                        let _e5958 = unpack2x16float(_e5935.y);
                        let _e5960 = unpack2x16float(_e5935.z);
                        let _e5962 = unpack2x16float(_e5935.w);
                        let _e5964 = unpack2x16float(_e5938.x);
                        let _e6020 = ((((((((((vec3<f32>(_e5940.x, _e5940.y, _e5942.x) * 0.282095f) + (vec3<f32>(_e5942.y, _e5944.x, _e5944.y) * _e5863)) + (vec3<f32>(_e5946.x, _e5946.y, _e5948.x) * _e5864)) + (vec3<f32>(_e5948.y, _e5950.x, _e5950.y) * _e5865)) + (vec3<f32>(_e5952.x, _e5952.y, _e5954.x) * _e5867)) + (vec3<f32>(_e5954.y, _e5956.x, _e5956.y) * _e5869)) + (vec3<f32>(_e5958.x, _e5958.y, _e5960.x) * _e5873)) + (vec3<f32>(_e5960.y, _e5962.x, _e5962.y) * _e5874)) + (vec3<f32>(_e5964.x, _e5964.y, unpack2x16float(_e5938.y).x) * _e5878)) * _e5924);
                        let _e6026 = min((_e5860 + vec3<i32>(1i, 0i, 0i)), _e5879);
                        let _e6035 = (_e5830 + ((_e6026.x + (_e5856.x * (_e6026.y + (_e5856.y * _e6026.z)))) * 4i));
                        let _e6042 = ((((((vec3<f32>(_e6026) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5819) * _e5793) * 2f) - _e5793) - _e5792);
                        let _e6048 = (dot((_e6042 * inverseSqrt(max(dot(_e6042, _e6042), 0.0000000001f))), _e5834) + 1f);
                        let _e6050 = (_e5862.x * _e5892.y);
                        let _e6056 = (_e6035 + 3i);
                        let _e6060 = global_6.member[_e6056][1u];
                        let _e6065 = (((_e6050 * _e5892.z) * ((0.25f * (_e6048 * _e6048)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6060).y > 0.5f)));
                        let _e6068 = global_6.member[_e6035];
                        let _e6072 = global_6.member[(_e6035 + 1i)];
                        let _e6076 = global_6.member[(_e6035 + 2i)];
                        let _e6079 = global_6.member[_e6056];
                        let _e6081 = unpack2x16float(_e6068.x);
                        let _e6083 = unpack2x16float(_e6068.y);
                        let _e6085 = unpack2x16float(_e6068.z);
                        let _e6087 = unpack2x16float(_e6068.w);
                        let _e6089 = unpack2x16float(_e6072.x);
                        let _e6091 = unpack2x16float(_e6072.y);
                        let _e6093 = unpack2x16float(_e6072.z);
                        let _e6095 = unpack2x16float(_e6072.w);
                        let _e6097 = unpack2x16float(_e6076.x);
                        let _e6099 = unpack2x16float(_e6076.y);
                        let _e6101 = unpack2x16float(_e6076.z);
                        let _e6103 = unpack2x16float(_e6076.w);
                        let _e6105 = unpack2x16float(_e6079.x);
                        let _e6161 = ((((((((((vec3<f32>(_e6081.x, _e6081.y, _e6083.x) * 0.282095f) + (vec3<f32>(_e6083.y, _e6085.x, _e6085.y) * _e5863)) + (vec3<f32>(_e6087.x, _e6087.y, _e6089.x) * _e5864)) + (vec3<f32>(_e6089.y, _e6091.x, _e6091.y) * _e5865)) + (vec3<f32>(_e6093.x, _e6093.y, _e6095.x) * _e5867)) + (vec3<f32>(_e6095.y, _e6097.x, _e6097.y) * _e5869)) + (vec3<f32>(_e6099.x, _e6099.y, _e6101.x) * _e5873)) + (vec3<f32>(_e6101.y, _e6103.x, _e6103.y) * _e5874)) + (vec3<f32>(_e6105.x, _e6105.y, unpack2x16float(_e6079.y).x) * _e5878)) * _e6065);
                        let _e6168 = min((_e5860 + vec3<i32>(0i, 1i, 0i)), _e5879);
                        let _e6177 = (_e5830 + ((_e6168.x + (_e5856.x * (_e6168.y + (_e5856.y * _e6168.z)))) * 4i));
                        let _e6184 = ((((((vec3<f32>(_e6168) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5819) * _e5793) * 2f) - _e5793) - _e5792);
                        let _e6190 = (dot((_e6184 * inverseSqrt(max(dot(_e6184, _e6184), 0.0000000001f))), _e5834) + 1f);
                        let _e6192 = (_e5892.x * _e5862.y);
                        let _e6198 = (_e6177 + 3i);
                        let _e6202 = global_6.member[_e6198][1u];
                        let _e6207 = (((_e6192 * _e5892.z) * ((0.25f * (_e6190 * _e6190)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6202).y > 0.5f)));
                        let _e6210 = global_6.member[_e6177];
                        let _e6214 = global_6.member[(_e6177 + 1i)];
                        let _e6218 = global_6.member[(_e6177 + 2i)];
                        let _e6221 = global_6.member[_e6198];
                        let _e6223 = unpack2x16float(_e6210.x);
                        let _e6225 = unpack2x16float(_e6210.y);
                        let _e6227 = unpack2x16float(_e6210.z);
                        let _e6229 = unpack2x16float(_e6210.w);
                        let _e6231 = unpack2x16float(_e6214.x);
                        let _e6233 = unpack2x16float(_e6214.y);
                        let _e6235 = unpack2x16float(_e6214.z);
                        let _e6237 = unpack2x16float(_e6214.w);
                        let _e6239 = unpack2x16float(_e6218.x);
                        let _e6241 = unpack2x16float(_e6218.y);
                        let _e6243 = unpack2x16float(_e6218.z);
                        let _e6245 = unpack2x16float(_e6218.w);
                        let _e6247 = unpack2x16float(_e6221.x);
                        let _e6303 = ((((((((((vec3<f32>(_e6223.x, _e6223.y, _e6225.x) * 0.282095f) + (vec3<f32>(_e6225.y, _e6227.x, _e6227.y) * _e5863)) + (vec3<f32>(_e6229.x, _e6229.y, _e6231.x) * _e5864)) + (vec3<f32>(_e6231.y, _e6233.x, _e6233.y) * _e5865)) + (vec3<f32>(_e6235.x, _e6235.y, _e6237.x) * _e5867)) + (vec3<f32>(_e6237.y, _e6239.x, _e6239.y) * _e5869)) + (vec3<f32>(_e6241.x, _e6241.y, _e6243.x) * _e5873)) + (vec3<f32>(_e6243.y, _e6245.x, _e6245.y) * _e5874)) + (vec3<f32>(_e6247.x, _e6247.y, unpack2x16float(_e6221.y).x) * _e5878)) * _e6207);
                        let _e6310 = min((_e5860 + vec3<i32>(1i, 1i, 0i)), _e5879);
                        let _e6319 = (_e5830 + ((_e6310.x + (_e5856.x * (_e6310.y + (_e5856.y * _e6310.z)))) * 4i));
                        let _e6326 = ((((((vec3<f32>(_e6310) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5819) * _e5793) * 2f) - _e5793) - _e5792);
                        let _e6332 = (dot((_e6326 * inverseSqrt(max(dot(_e6326, _e6326), 0.0000000001f))), _e5834) + 1f);
                        let _e6333 = (_e5862.x * _e5862.y);
                        let _e6339 = (_e6319 + 3i);
                        let _e6343 = global_6.member[_e6339][1u];
                        let _e6348 = (((_e6333 * _e5892.z) * ((0.25f * (_e6332 * _e6332)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6343).y > 0.5f)));
                        let _e6351 = global_6.member[_e6319];
                        let _e6355 = global_6.member[(_e6319 + 1i)];
                        let _e6359 = global_6.member[(_e6319 + 2i)];
                        let _e6362 = global_6.member[_e6339];
                        let _e6364 = unpack2x16float(_e6351.x);
                        let _e6366 = unpack2x16float(_e6351.y);
                        let _e6368 = unpack2x16float(_e6351.z);
                        let _e6370 = unpack2x16float(_e6351.w);
                        let _e6372 = unpack2x16float(_e6355.x);
                        let _e6374 = unpack2x16float(_e6355.y);
                        let _e6376 = unpack2x16float(_e6355.z);
                        let _e6378 = unpack2x16float(_e6355.w);
                        let _e6380 = unpack2x16float(_e6359.x);
                        let _e6382 = unpack2x16float(_e6359.y);
                        let _e6384 = unpack2x16float(_e6359.z);
                        let _e6386 = unpack2x16float(_e6359.w);
                        let _e6388 = unpack2x16float(_e6362.x);
                        let _e6444 = ((((((((((vec3<f32>(_e6364.x, _e6364.y, _e6366.x) * 0.282095f) + (vec3<f32>(_e6366.y, _e6368.x, _e6368.y) * _e5863)) + (vec3<f32>(_e6370.x, _e6370.y, _e6372.x) * _e5864)) + (vec3<f32>(_e6372.y, _e6374.x, _e6374.y) * _e5865)) + (vec3<f32>(_e6376.x, _e6376.y, _e6378.x) * _e5867)) + (vec3<f32>(_e6378.y, _e6380.x, _e6380.y) * _e5869)) + (vec3<f32>(_e6382.x, _e6382.y, _e6384.x) * _e5873)) + (vec3<f32>(_e6384.y, _e6386.x, _e6386.y) * _e5874)) + (vec3<f32>(_e6388.x, _e6388.y, unpack2x16float(_e6362.y).x) * _e5878)) * _e6348);
                        let _e6451 = min((_e5860 + vec3<i32>(0i, 0i, 1i)), _e5879);
                        let _e6460 = (_e5830 + ((_e6451.x + (_e5856.x * (_e6451.y + (_e5856.y * _e6451.z)))) * 4i));
                        let _e6467 = ((((((vec3<f32>(_e6451) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5819) * _e5793) * 2f) - _e5793) - _e5792);
                        let _e6473 = (dot((_e6467 * inverseSqrt(max(dot(_e6467, _e6467), 0.0000000001f))), _e5834) + 1f);
                        let _e6480 = (_e6460 + 3i);
                        let _e6484 = global_6.member[_e6480][1u];
                        let _e6489 = (((_e5908 * _e5862.z) * ((0.25f * (_e6473 * _e6473)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6484).y > 0.5f)));
                        let _e6492 = global_6.member[_e6460];
                        let _e6496 = global_6.member[(_e6460 + 1i)];
                        let _e6500 = global_6.member[(_e6460 + 2i)];
                        let _e6503 = global_6.member[_e6480];
                        let _e6505 = unpack2x16float(_e6492.x);
                        let _e6507 = unpack2x16float(_e6492.y);
                        let _e6509 = unpack2x16float(_e6492.z);
                        let _e6511 = unpack2x16float(_e6492.w);
                        let _e6513 = unpack2x16float(_e6496.x);
                        let _e6515 = unpack2x16float(_e6496.y);
                        let _e6517 = unpack2x16float(_e6496.z);
                        let _e6519 = unpack2x16float(_e6496.w);
                        let _e6521 = unpack2x16float(_e6500.x);
                        let _e6523 = unpack2x16float(_e6500.y);
                        let _e6525 = unpack2x16float(_e6500.z);
                        let _e6527 = unpack2x16float(_e6500.w);
                        let _e6529 = unpack2x16float(_e6503.x);
                        let _e6585 = ((((((((((vec3<f32>(_e6505.x, _e6505.y, _e6507.x) * 0.282095f) + (vec3<f32>(_e6507.y, _e6509.x, _e6509.y) * _e5863)) + (vec3<f32>(_e6511.x, _e6511.y, _e6513.x) * _e5864)) + (vec3<f32>(_e6513.y, _e6515.x, _e6515.y) * _e5865)) + (vec3<f32>(_e6517.x, _e6517.y, _e6519.x) * _e5867)) + (vec3<f32>(_e6519.y, _e6521.x, _e6521.y) * _e5869)) + (vec3<f32>(_e6523.x, _e6523.y, _e6525.x) * _e5873)) + (vec3<f32>(_e6525.y, _e6527.x, _e6527.y) * _e5874)) + (vec3<f32>(_e6529.x, _e6529.y, unpack2x16float(_e6503.y).x) * _e5878)) * _e6489);
                        let _e6592 = min((_e5860 + vec3<i32>(1i, 0i, 1i)), _e5879);
                        let _e6601 = (_e5830 + ((_e6592.x + (_e5856.x * (_e6592.y + (_e5856.y * _e6592.z)))) * 4i));
                        let _e6608 = ((((((vec3<f32>(_e6592) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5819) * _e5793) * 2f) - _e5793) - _e5792);
                        let _e6614 = (dot((_e6608 * inverseSqrt(max(dot(_e6608, _e6608), 0.0000000001f))), _e5834) + 1f);
                        let _e6620 = (_e6601 + 3i);
                        let _e6624 = global_6.member[_e6620][1u];
                        let _e6629 = (((_e6050 * _e5862.z) * ((0.25f * (_e6614 * _e6614)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6624).y > 0.5f)));
                        let _e6632 = global_6.member[_e6601];
                        let _e6636 = global_6.member[(_e6601 + 1i)];
                        let _e6640 = global_6.member[(_e6601 + 2i)];
                        let _e6643 = global_6.member[_e6620];
                        let _e6645 = unpack2x16float(_e6632.x);
                        let _e6647 = unpack2x16float(_e6632.y);
                        let _e6649 = unpack2x16float(_e6632.z);
                        let _e6651 = unpack2x16float(_e6632.w);
                        let _e6653 = unpack2x16float(_e6636.x);
                        let _e6655 = unpack2x16float(_e6636.y);
                        let _e6657 = unpack2x16float(_e6636.z);
                        let _e6659 = unpack2x16float(_e6636.w);
                        let _e6661 = unpack2x16float(_e6640.x);
                        let _e6663 = unpack2x16float(_e6640.y);
                        let _e6665 = unpack2x16float(_e6640.z);
                        let _e6667 = unpack2x16float(_e6640.w);
                        let _e6669 = unpack2x16float(_e6643.x);
                        let _e6725 = ((((((((((vec3<f32>(_e6645.x, _e6645.y, _e6647.x) * 0.282095f) + (vec3<f32>(_e6647.y, _e6649.x, _e6649.y) * _e5863)) + (vec3<f32>(_e6651.x, _e6651.y, _e6653.x) * _e5864)) + (vec3<f32>(_e6653.y, _e6655.x, _e6655.y) * _e5865)) + (vec3<f32>(_e6657.x, _e6657.y, _e6659.x) * _e5867)) + (vec3<f32>(_e6659.y, _e6661.x, _e6661.y) * _e5869)) + (vec3<f32>(_e6663.x, _e6663.y, _e6665.x) * _e5873)) + (vec3<f32>(_e6665.y, _e6667.x, _e6667.y) * _e5874)) + (vec3<f32>(_e6669.x, _e6669.y, unpack2x16float(_e6643.y).x) * _e5878)) * _e6629);
                        let _e6732 = min((_e5860 + vec3<i32>(0i, 1i, 1i)), _e5879);
                        let _e6741 = (_e5830 + ((_e6732.x + (_e5856.x * (_e6732.y + (_e5856.y * _e6732.z)))) * 4i));
                        let _e6748 = ((((((vec3<f32>(_e6732) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5819) * _e5793) * 2f) - _e5793) - _e5792);
                        let _e6754 = (dot((_e6748 * inverseSqrt(max(dot(_e6748, _e6748), 0.0000000001f))), _e5834) + 1f);
                        let _e6760 = (_e6741 + 3i);
                        let _e6764 = global_6.member[_e6760][1u];
                        let _e6769 = (((_e6192 * _e5862.z) * ((0.25f * (_e6754 * _e6754)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6764).y > 0.5f)));
                        let _e6772 = global_6.member[_e6741];
                        let _e6776 = global_6.member[(_e6741 + 1i)];
                        let _e6780 = global_6.member[(_e6741 + 2i)];
                        let _e6783 = global_6.member[_e6760];
                        let _e6785 = unpack2x16float(_e6772.x);
                        let _e6787 = unpack2x16float(_e6772.y);
                        let _e6789 = unpack2x16float(_e6772.z);
                        let _e6791 = unpack2x16float(_e6772.w);
                        let _e6793 = unpack2x16float(_e6776.x);
                        let _e6795 = unpack2x16float(_e6776.y);
                        let _e6797 = unpack2x16float(_e6776.z);
                        let _e6799 = unpack2x16float(_e6776.w);
                        let _e6801 = unpack2x16float(_e6780.x);
                        let _e6803 = unpack2x16float(_e6780.y);
                        let _e6805 = unpack2x16float(_e6780.z);
                        let _e6807 = unpack2x16float(_e6780.w);
                        let _e6809 = unpack2x16float(_e6783.x);
                        let _e6865 = ((((((((((vec3<f32>(_e6785.x, _e6785.y, _e6787.x) * 0.282095f) + (vec3<f32>(_e6787.y, _e6789.x, _e6789.y) * _e5863)) + (vec3<f32>(_e6791.x, _e6791.y, _e6793.x) * _e5864)) + (vec3<f32>(_e6793.y, _e6795.x, _e6795.y) * _e5865)) + (vec3<f32>(_e6797.x, _e6797.y, _e6799.x) * _e5867)) + (vec3<f32>(_e6799.y, _e6801.x, _e6801.y) * _e5869)) + (vec3<f32>(_e6803.x, _e6803.y, _e6805.x) * _e5873)) + (vec3<f32>(_e6805.y, _e6807.x, _e6807.y) * _e5874)) + (vec3<f32>(_e6809.x, _e6809.y, unpack2x16float(_e6783.y).x) * _e5878)) * _e6769);
                        let _e6872 = min((_e5860 + vec3<i32>(1i, 1i, 1i)), _e5879);
                        let _e6881 = (_e5830 + ((_e6872.x + (_e5856.x * (_e6872.y + (_e5856.y * _e6872.z)))) * 4i));
                        let _e6888 = ((((((vec3<f32>(_e6872) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5819) * _e5793) * 2f) - _e5793) - _e5792);
                        let _e6894 = (dot((_e6888 * inverseSqrt(max(dot(_e6888, _e6888), 0.0000000001f))), _e5834) + 1f);
                        let _e6900 = (_e6881 + 3i);
                        let _e6904 = global_6.member[_e6900][1u];
                        let _e6909 = (((_e6333 * _e5862.z) * ((0.25f * (_e6894 * _e6894)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6904).y > 0.5f)));
                        let _e6912 = global_6.member[_e6881];
                        let _e6916 = global_6.member[(_e6881 + 1i)];
                        let _e6920 = global_6.member[(_e6881 + 2i)];
                        let _e6923 = global_6.member[_e6900];
                        let _e6925 = unpack2x16float(_e6912.x);
                        let _e6927 = unpack2x16float(_e6912.y);
                        let _e6929 = unpack2x16float(_e6912.z);
                        let _e6931 = unpack2x16float(_e6912.w);
                        let _e6933 = unpack2x16float(_e6916.x);
                        let _e6935 = unpack2x16float(_e6916.y);
                        let _e6937 = unpack2x16float(_e6916.z);
                        let _e6939 = unpack2x16float(_e6916.w);
                        let _e6941 = unpack2x16float(_e6920.x);
                        let _e6943 = unpack2x16float(_e6920.y);
                        let _e6945 = unpack2x16float(_e6920.z);
                        let _e6947 = unpack2x16float(_e6920.w);
                        let _e6949 = unpack2x16float(_e6923.x);
                        let _e7005 = ((((((((((vec3<f32>(_e6925.x, _e6925.y, _e6927.x) * 0.282095f) + (vec3<f32>(_e6927.y, _e6929.x, _e6929.y) * _e5863)) + (vec3<f32>(_e6931.x, _e6931.y, _e6933.x) * _e5864)) + (vec3<f32>(_e6933.y, _e6935.x, _e6935.y) * _e5865)) + (vec3<f32>(_e6937.x, _e6937.y, _e6939.x) * _e5867)) + (vec3<f32>(_e6939.y, _e6941.x, _e6941.y) * _e5869)) + (vec3<f32>(_e6943.x, _e6943.y, _e6945.x) * _e5873)) + (vec3<f32>(_e6945.y, _e6947.x, _e6947.y) * _e5874)) + (vec3<f32>(_e6949.x, _e6949.y, unpack2x16float(_e6923.y).x) * _e5878)) * _e6909);
                        let _e7010 = (((((((vec4<f32>(_e6020.x, _e6020.y, _e6020.z, _e5924) + vec4<f32>(_e6161.x, _e6161.y, _e6161.z, _e6065)) + vec4<f32>(_e6303.x, _e6303.y, _e6303.z, _e6207)) + vec4<f32>(_e6444.x, _e6444.y, _e6444.z, _e6348)) + vec4<f32>(_e6585.x, _e6585.y, _e6585.z, _e6489)) + vec4<f32>(_e6725.x, _e6725.y, _e6725.z, _e6629)) + vec4<f32>(_e6865.x, _e6865.y, _e6865.z, _e6769)) + vec4<f32>(_e7005.x, _e7005.y, _e7005.z, _e6909));
                        phi_31151_ = _e5755;
                        if (_e7010.w > 0.00001f) {
                            phi_31151_ = mix(_e5755, ((max(_e7010.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7010.w)) * _e5824.z), vec3(_e5812));
                        }
                        let _e7022 = phi_31151_;
                        phi_31150_ = _e7022;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7024 = phi_31150_;
                        phi_29851_ = _e7024;
                        phi_29850_ = (_e5757 + 1i);
                    }
                }
                let _e10622 = local_120;
                phi_29852_ = _e10622;
            } else {
                phi_29852_ = _e5606;
            }
            let _e7027 = phi_29852_;
            phi_30080_ = _e5730;
            if (_e5745 > 0.5f) {
                if _e5373 {
                    let _e7030 = reflect(-(_e2037), _e5300);
                    let _e7032 = global.member_29;
                    let _e7051 = vec2<f32>(((atan2(((_e7032.z * _e7030.x) - (_e7032.w * _e7030.z)), -(((_e7032.w * _e7030.x) + (_e7032.z * _e7030.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e7030.y, -1f, 1f)) * 0.31830987f));
                    let _e7052 = (_e5273 * 5f);
                    let _e7054 = min(i32(_e7052), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7056 = local_9[_e7054];
                    let _e7060 = ((_e7051 * vec2<f32>(_e7056.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7061 = floor(_e7060);
                    let _e7062 = (_e7060 - _e7061);
                    let _e7064 = i32(_e7061.x);
                    let _e7066 = i32(_e7061.y);
                    phi_29875_ = _e7064;
                    if (_e7064 < 0i) {
                        phi_29875_ = (_e7064 + _e7056.z);
                    }
                    let _e7071 = phi_29875_;
                    phi_29876_ = _e7071;
                    if (_e7071 >= _e7056.z) {
                        phi_29876_ = (_e7071 - _e7056.z);
                    }
                    let _e7076 = phi_29876_;
                    let _e7077 = (_e7076 + 1i);
                    let _e7079 = select(_e7077, 0i, (_e7077 == _e7056.z));
                    let _e7083 = min((_e7066 + 1i), (_e7056.w - 1i));
                    let _e7084 = max(_e7066, 0i);
                    let _e7085 = _e7056.xy;
                    let _e7088 = textureLoad(global_11, (_e7085 + vec2<i32>(_e7076, _e7084)), 0i);
                    let _e7092 = textureLoad(global_11, (_e7085 + vec2<i32>(_e7079, _e7084)), 0i);
                    let _e7096 = textureLoad(global_11, (_e7085 + vec2<i32>(_e7076, _e7083)), 0i);
                    let _e7100 = textureLoad(global_11, (_e7085 + vec2<i32>(_e7079, _e7083)), 0i);
                    let _e7103 = vec3(_e7062.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7111 = local_10[(_e7054 + 1i)];
                    let _e7115 = ((_e7051 * vec2<f32>(_e7111.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7116 = floor(_e7115);
                    let _e7117 = (_e7115 - _e7116);
                    let _e7119 = i32(_e7116.x);
                    let _e7121 = i32(_e7116.y);
                    phi_29882_ = _e7119;
                    if (_e7119 < 0i) {
                        phi_29882_ = (_e7119 + _e7111.z);
                    }
                    let _e7126 = phi_29882_;
                    phi_29883_ = _e7126;
                    if (_e7126 >= _e7111.z) {
                        phi_29883_ = (_e7126 - _e7111.z);
                    }
                    let _e7131 = phi_29883_;
                    let _e7132 = (_e7131 + 1i);
                    let _e7134 = select(_e7132, 0i, (_e7132 == _e7111.z));
                    let _e7138 = min((_e7121 + 1i), (_e7111.w - 1i));
                    let _e7139 = max(_e7121, 0i);
                    let _e7140 = _e7111.xy;
                    let _e7143 = textureLoad(global_11, (_e7140 + vec2<i32>(_e7131, _e7139)), 0i);
                    let _e7147 = textureLoad(global_11, (_e7140 + vec2<i32>(_e7134, _e7139)), 0i);
                    let _e7151 = textureLoad(global_11, (_e7140 + vec2<i32>(_e7131, _e7138)), 0i);
                    let _e7155 = textureLoad(global_11, (_e7140 + vec2<i32>(_e7134, _e7138)), 0i);
                    let _e7158 = vec3(_e7117.x);
                    let _e7170 = global.member_29[1u];
                    phi_29889_ = (mix(mix(mix(_e7088.xyz, _e7092.xyz, _e7103), mix(_e7096.xyz, _e7100.xyz, _e7103), vec3(_e7062.y)), mix(mix(_e7143.xyz, _e7147.xyz, _e7158), mix(_e7151.xyz, _e7155.xyz, _e7158), vec3(_e7117.y)), vec3((_e7052 - f32(_e7054)))) * _e7170);
                } else {
                    let _e7175 = global.member_9;
                    let _e7178 = global.member_8;
                    let _e7187 = global.member_8[3u];
                    phi_29889_ = mix((mix(_e7175.xyz, _e7178.xyz, vec3(((reflect(-(_e2037), _e5300).y * 0.5f) + 0.5f))) * _e7187), _e5606, vec3(_e5273));
                }
                let _e7192 = phi_29889_;
                let _e7194 = reflect(-(_e2037), _e5300);
                phi_29971_ = vec3<f32>(0f, 0f, 0f);
                phi_29905_ = 0f;
                phi_29904_ = 0i;
                loop {
                    let _e7197 = phi_29971_;
                    let _e7199 = phi_29905_;
                    let _e7201 = phi_29904_;
                    local_76 = _e7199;
                    local_77 = _e7197;
                    if (_e7201 < i32(_e5745)) {
                        if (_e7199 > 0.999f) {
                            break;
                        }
                        let _e7204 = (_e7201 * 8i);
                        let _e7207 = global_6.member[_e7204];
                        let _e7208 = bitcast<vec4<f32>>(_e7207);
                        let _e7212 = global_6.member[(_e7204 + 1i)];
                        let _e7213 = bitcast<vec4<f32>>(_e7212);
                        let _e7217 = global_6.member[(_e7204 + 2i)];
                        let _e7218 = bitcast<vec4<f32>>(_e7217);
                        let _e7219 = _e7208.xyz;
                        let _e7223 = _e7213.xyz;
                        let _e7227 = _e7218.xyz;
                        let _e7231 = vec3<f32>((dot(_e7219, _e2035) + _e7208.w), (dot(_e7223, _e2035) + _e7213.w), (dot(_e7227, _e2035) + _e7218.w));
                        let _e7235 = global_6.member[(_e7204 + 3i)];
                        let _e7236 = bitcast<vec4<f32>>(_e7235);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7241 = (_e7236.xyz - abs(_e7231));
                                let _e7246 = min(_e7241.x, min(_e7241.y, _e7241.z));
                                if (_e7246 <= 0f) {
                                    phi_29906_ = 0f;
                                    break;
                                }
                                if (_e7236.w <= 0f) {
                                    phi_29906_ = 1f;
                                    break;
                                }
                                let _e7250 = min((_e7246 / _e7236.w), 1f);
                                phi_29906_ = ((_e7250 * _e7250) * (3f - (2f * _e7250)));
                                break;
                            }
                        }
                        let _e7256 = phi_29906_;
                        if (_e7256 <= 0f) {
                            phi_31165_ = _e7197;
                            phi_31164_ = _e7199;
                            continue;
                        }
                        let _e7261 = global_6.member[(_e7204 + 4i)];
                        let _e7262 = bitcast<vec4<f32>>(_e7261);
                        let _e7266 = global_6.member[(_e7204 + 5i)];
                        let _e7267 = bitcast<vec4<f32>>(_e7266);
                        let _e7271 = vec3<f32>(dot(_e7219, _e7194), dot(_e7223, _e7194), dot(_e7227, _e7194));
                        if (_e7262.w > 0.5f) {
                            let _e7274 = _e7262.xyz;
                            let _e7276 = -(_e7274);
                            let _e7277 = clamp(_e7231, _e7276, _e7274);
                            let _e7281 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7271));
                            let _e7285 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7276, _e7274, step(vec3<f32>(0f, 0f, 0f), _e7271)) - _e7277) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7271, _e7281)), _e7281);
                            let _e7294 = ((_e7277 + (_e7271 * max(min(_e7285.x, min(_e7285.y, _e7285.z)), 0f))) - _e7267.xyz);
                            if (dot(_e7294, _e7294) > 0.000000000001f) {
                                phi_29907_ = normalize(_e7294);
                            } else {
                                phi_29907_ = _e7271;
                            }
                            let _e7299 = phi_29907_;
                            phi_29908_ = _e7299;
                        } else {
                            phi_29908_ = _e7271;
                        }
                        let _e7301 = phi_29908_;
                        let _e7306 = global_6.member[(_e7204 + 6i)][0u];
                        let _e7307 = bitcast<i32>(_e7306);
                        let _e7318 = vec2<f32>(((atan2(_e7301.x, -(_e7301.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7301.y, -1f, 1f)) * 0.31830987f));
                        let _e7319 = (_e5273 * 5f);
                        let _e7321 = min(i32(_e7319), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7323 = local_8[_e7321];
                        let _e7325 = (_e7307 + _e7323.x);
                        let _e7329 = ((_e7318 * vec2<f32>(_e7323.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7330 = floor(_e7329);
                        let _e7331 = (_e7329 - _e7330);
                        let _e7333 = i32(_e7330.x);
                        let _e7335 = i32(_e7330.y);
                        phi_29909_ = _e7333;
                        if (_e7333 < 0i) {
                            phi_29909_ = (_e7333 + _e7323.y);
                        }
                        let _e7340 = phi_29909_;
                        phi_29910_ = _e7340;
                        if (_e7340 >= _e7323.y) {
                            phi_29910_ = (_e7340 - _e7323.y);
                        }
                        let _e7345 = phi_29910_;
                        let _e7346 = (_e7345 + 1i);
                        let _e7348 = select(_e7346, 0i, (_e7346 == _e7323.y));
                        let _e7355 = (_e7325 + (max(_e7335, 0i) * _e7323.y));
                        let _e7356 = (_e7355 + _e7345);
                        let _e7361 = global_6.member[(_e7356 >> bitcast<u32>(1i))];
                        if ((_e7356 & 1i) == 0i) {
                            phi_29916_ = _e7361.xy;
                        } else {
                            phi_29916_ = _e7361.zw;
                        }
                        let _e7367 = phi_29916_;
                        let _e7369 = unpack2x16float(_e7367.x);
                        let _e7376 = (_e7355 + _e7348);
                        let _e7381 = global_6.member[(_e7376 >> bitcast<u32>(1i))];
                        if ((_e7376 & 1i) == 0i) {
                            phi_29918_ = _e7381.xy;
                        } else {
                            phi_29918_ = _e7381.zw;
                        }
                        let _e7387 = phi_29918_;
                        let _e7389 = unpack2x16float(_e7387.x);
                        let _e7397 = (_e7325 + (min((_e7335 + 1i), (_e7323.z - 1i)) * _e7323.y));
                        let _e7398 = (_e7397 + _e7345);
                        let _e7403 = global_6.member[(_e7398 >> bitcast<u32>(1i))];
                        if ((_e7398 & 1i) == 0i) {
                            phi_29921_ = _e7403.xy;
                        } else {
                            phi_29921_ = _e7403.zw;
                        }
                        let _e7409 = phi_29921_;
                        let _e7411 = unpack2x16float(_e7409.x);
                        let _e7418 = (_e7397 + _e7348);
                        let _e7423 = global_6.member[(_e7418 >> bitcast<u32>(1i))];
                        if ((_e7418 & 1i) == 0i) {
                            phi_29922_ = _e7423.xy;
                        } else {
                            phi_29922_ = _e7423.zw;
                        }
                        let _e7429 = phi_29922_;
                        let _e7431 = unpack2x16float(_e7429.x);
                        let _e7439 = vec3(_e7331.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7447 = local_7[(_e7321 + 1i)];
                        let _e7449 = (_e7307 + _e7447.x);
                        let _e7453 = ((_e7318 * vec2<f32>(_e7447.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7454 = floor(_e7453);
                        let _e7455 = (_e7453 - _e7454);
                        let _e7457 = i32(_e7454.x);
                        let _e7459 = i32(_e7454.y);
                        phi_29923_ = _e7457;
                        if (_e7457 < 0i) {
                            phi_29923_ = (_e7457 + _e7447.y);
                        }
                        let _e7464 = phi_29923_;
                        phi_29924_ = _e7464;
                        if (_e7464 >= _e7447.y) {
                            phi_29924_ = (_e7464 - _e7447.y);
                        }
                        let _e7469 = phi_29924_;
                        let _e7470 = (_e7469 + 1i);
                        let _e7472 = select(_e7470, 0i, (_e7470 == _e7447.y));
                        let _e7479 = (_e7449 + (max(_e7459, 0i) * _e7447.y));
                        let _e7480 = (_e7479 + _e7469);
                        let _e7485 = global_6.member[(_e7480 >> bitcast<u32>(1i))];
                        if ((_e7480 & 1i) == 0i) {
                            phi_29930_ = _e7485.xy;
                        } else {
                            phi_29930_ = _e7485.zw;
                        }
                        let _e7491 = phi_29930_;
                        let _e7493 = unpack2x16float(_e7491.x);
                        let _e7500 = (_e7479 + _e7472);
                        let _e7505 = global_6.member[(_e7500 >> bitcast<u32>(1i))];
                        if ((_e7500 & 1i) == 0i) {
                            phi_29932_ = _e7505.xy;
                        } else {
                            phi_29932_ = _e7505.zw;
                        }
                        let _e7511 = phi_29932_;
                        let _e7513 = unpack2x16float(_e7511.x);
                        let _e7521 = (_e7449 + (min((_e7459 + 1i), (_e7447.z - 1i)) * _e7447.y));
                        let _e7522 = (_e7521 + _e7469);
                        let _e7527 = global_6.member[(_e7522 >> bitcast<u32>(1i))];
                        if ((_e7522 & 1i) == 0i) {
                            phi_29935_ = _e7527.xy;
                        } else {
                            phi_29935_ = _e7527.zw;
                        }
                        let _e7533 = phi_29935_;
                        let _e7535 = unpack2x16float(_e7533.x);
                        let _e7542 = (_e7521 + _e7472);
                        let _e7547 = global_6.member[(_e7542 >> bitcast<u32>(1i))];
                        if ((_e7542 & 1i) == 0i) {
                            phi_29936_ = _e7547.xy;
                        } else {
                            phi_29936_ = _e7547.zw;
                        }
                        let _e7553 = phi_29936_;
                        let _e7555 = unpack2x16float(_e7553.x);
                        let _e7563 = vec3(_e7455.x);
                        let _e7576 = (_e7256 * (1f - _e7199));
                        phi_31165_ = (_e7197 + ((mix(mix(mix(vec3<f32>(_e7369.x, _e7369.y, unpack2x16float(_e7367.y).x), vec3<f32>(_e7389.x, _e7389.y, unpack2x16float(_e7387.y).x), _e7439), mix(vec3<f32>(_e7411.x, _e7411.y, unpack2x16float(_e7409.y).x), vec3<f32>(_e7431.x, _e7431.y, unpack2x16float(_e7429.y).x), _e7439), vec3(_e7331.y)), mix(mix(vec3<f32>(_e7493.x, _e7493.y, unpack2x16float(_e7491.y).x), vec3<f32>(_e7513.x, _e7513.y, unpack2x16float(_e7511.y).x), _e7563), mix(vec3<f32>(_e7535.x, _e7535.y, unpack2x16float(_e7533.y).x), vec3<f32>(_e7555.x, _e7555.y, unpack2x16float(_e7553.y).x), _e7563), vec3(_e7455.y)), vec3((_e7319 - f32(_e7321)))) * _e7267.w) * _e7576));
                        phi_31164_ = (_e7199 + _e7576);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7581 = phi_31165_;
                        let _e7583 = phi_31164_;
                        phi_29971_ = _e7581;
                        phi_29905_ = _e7583;
                        phi_29904_ = (_e7201 + 1i);
                    }
                }
                let _e7586 = local_76;
                let _e7590 = local_77;
                let _e7591 = (_e7590 + (_e7192 * (1f - _e7586)));
                phi_6705_ = _e2830;
                if _e2830 {
                    let _e7594 = global.member_33[2u];
                    phi_6705_ = (_e7594 > 0.5f);
                }
                let _e7597 = phi_6705_;
                phi_30081_ = _e7591;
                if _e7597 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7600 = global.member_31;
                            let _e7601 = _e7600.xyz;
                            let _e7604 = global.member_33[0u];
                            let _e7609 = global.member_31[3u];
                            let _e7618 = global.member_32[1u];
                            let _e7624 = global.member_32[0u];
                            let _e7627 = (((_e7624 * (1f - smoothstep((_e7604 * 0.5f), _e7604, abs((dot(_e7601, _e2035) - _e7609))))) * smoothstep(0.5f, 0.9f, dot(_e2042, _e7601))) * (1f - smoothstep((_e7618 * 0.5f), _e7618, _e5273)));
                            if (_e7627 <= 0f) {
                                phi_30047_ = _e7591;
                                break;
                            }
                            let _e7634 = global.member_32[3u];
                            let _e7636 = (_e2035 + ((_e2027 - (_e7601 * dot(_e2027, _e7601))) * _e7634));
                            let _e7638 = global.member_30;
                            let _e7643 = (_e7638 * vec4<f32>(_e7636.x, _e7636.y, _e7636.z, 1f));
                            let _e7655 = global.member_32[2u];
                            phi_30046_ = 0f;
                            phi_30045_ = vec3<f32>(0f, 0f, 0f);
                            phi_30044_ = 0i;
                            loop {
                                let _e7658 = phi_30046_;
                                let _e7660 = phi_30045_;
                                let _e7662 = phi_30044_;
                                local_78 = _e7660;
                                local_79 = _e7658;
                                if (_e7662 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7664 = f32(_e7662);
                                    let _e7669 = (_e7664 * 2.3999631f);
                                    let _e7673 = global.member_33[1u];
                                    let _e7678 = ((((vec2<f32>(_e7643.x, -(_e7643.y)) / vec2(_e7643.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e7669) * _e7673), sin(_e7669)) * (sqrt(((_e7664 + 0.5f) * 0.083333336f)) * (_e7655 * _e5273))));
                                    let _e7680 = min(_e7678, (vec2<f32>(1f, 1f) - _e7678));
                                    let _e7684 = smoothstep(0f, 0.04f, min(_e7680.x, _e7680.y));
                                    let _e7686 = textureSampleLevel(global_27, global_12, clamp(_e7678, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e7687 = _e7686.xyz;
                                    phi_30046_ = (_e7658 + (_e7686.w * _e7684));
                                    phi_30045_ = (_e7660 + ((_e7687 / (vec3<f32>(1f, 1f, 1f) - min(_e7687, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e7684));
                                    phi_30044_ = (_e7662 + 1i);
                                }
                            }
                            let _e7698 = local_78;
                            let _e7701 = local_79;
                            phi_30047_ = mix(_e7591, ((_e7698 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e7591 * (1f - (_e7701 * 0.083333336f)))), vec3(_e7627));
                            break;
                        }
                    }
                    let _e7709 = phi_30047_;
                    phi_30081_ = _e7709;
                }
                let _e7711 = phi_30081_;
                phi_30080_ = _e7711;
            }
            let _e7713 = phi_30080_;
            phi_30394_ = (_e5742 + (((_e5737 * (_e7027 - _e5606)) + (_e5735 * (_e7713 - _e5730))) * _e2916));
            phi_30339_ = _e7713;
            phi_30286_ = _e7027;
        }
        let _e7722 = phi_30394_;
        let _e7724 = phi_30339_;
        let _e7726 = phi_30286_;
        switch bitcast<i32>(0u) {
            default: {
                let _e7730 = global.member_35[0u];
                if (_e7730 < 0.5f) {
                    phi_30275_ = 1f;
                    phi_30265_ = vec3<f32>(0f, 1f, 0f);
                    phi_30256_ = vec3<f32>(0f, 0f, 0f);
                    phi_30247_ = 1f;
                    phi_30239_ = vec3<f32>(0f, 0f, 0f);
                    phi_30232_ = vec3<f32>(0f, 0f, 0f);
                    phi_30225_ = vec2<f32>(0f, 0f);
                    phi_30224_ = false;
                    break;
                }
                let _e7732 = i32(_e7730);
                let _e7735 = global.member_35[1u];
                let _e7736 = i32(_e7735);
                let _e7737 = (_e7732 * _e7736);
                let _e7740 = global.member_35[3u];
                let _e7742 = i32((_e7740 + 0.5f));
                let _e7743 = global_3;
                let _e7749 = global.member_35[2u];
                let _e7753 = f32((1i << bitcast<u32>(i32(_e7749))));
                let _e7755 = (vec2<f32>(vec2<i32>(_e7743.xy)) / vec2(_e7753));
                let _e7757 = vec2<i32>(floor(_e7755));
                let _e7759 = (_e7755 - vec2<f32>(_e7757));
                let _e7760 = length(_e2036);
                let _e7763 = fwidth(_e7760);
                phi_30199_ = vec3<f32>(0f, 0f, 0f);
                phi_30194_ = vec3<f32>(0f, 0f, 0f);
                phi_30192_ = vec2<f32>(0f, 0f);
                phi_30190_ = 0f;
                phi_30187_ = vec3<f32>(0f, 0f, 0f);
                phi_30185_ = vec3<f32>(0f, 0f, 0f);
                phi_30184_ = 0f;
                phi_30183_ = 0f;
                phi_30182_ = 0i;
                loop {
                    let _e7768 = phi_30199_;
                    let _e7770 = phi_30194_;
                    let _e7772 = phi_30192_;
                    let _e7774 = phi_30190_;
                    let _e7776 = phi_30187_;
                    let _e7778 = phi_30185_;
                    let _e7780 = phi_30184_;
                    let _e7782 = phi_30183_;
                    let _e7784 = phi_30182_;
                    local_80 = _e7782;
                    local_81 = _e7782;
                    local_82 = _e7780;
                    local_83 = _e7778;
                    local_84 = _e7778;
                    local_85 = _e7778;
                    local_86 = _e7782;
                    local_87 = _e7782;
                    local_88 = _e7782;
                    local_89 = _e7776;
                    local_90 = _e7774;
                    local_91 = _e7782;
                    local_92 = _e7772;
                    local_93 = _e7770;
                    local_94 = _e7772;
                    local_95 = _e7768;
                    local_96 = _e7782;
                    local_97 = _e7782;
                    local_98 = _e7772;
                    if (_e7784 < 4i) {
                        let _e7789 = vec2<i32>((_e7784 & 1i), (_e7784 >> bitcast<u32>(1i)));
                        let _e7794 = min((_e7757 + _e7789), vec2<i32>((_e7732 - 1i), (_e7736 - 1i)));
                        let _e7798 = ((_e7794.y * _e7732) + _e7794.x);
                        let _e7801 = global_5.member[_e7798];
                        if (abs((bitcast<f32>((_e7801 & 4294967040u)) - _e7760)) > (((0.01f * _e7760) + 0.01f) + ((1.5f * _e7763) * _e7753))) {
                            phi_31199_ = _e7768;
                            phi_31197_ = _e7770;
                            phi_31195_ = _e7772;
                            phi_31192_ = _e7774;
                            phi_31189_ = _e7776;
                            phi_31185_ = _e7778;
                            phi_31180_ = _e7780;
                            phi_31175_ = _e7782;
                            continue;
                        }
                        let _e7809 = mix((vec2<f32>(1f, 1f) - _e7759), _e7759, vec2<f32>(_e7789));
                        let _e7813 = max((_e7809.x * _e7809.y), 0.01f);
                        phi_31188_ = _e7778;
                        if ((_e7742 & 1i) != 0i) {
                            let _e7824 = global_5.member[(_e7737 + _e7798)];
                            let _e7825 = unpack2x16snorm(_e7824);
                            let _e7831 = ((1f - abs(_e7825.x)) - abs(_e7825.y));
                            let _e7832 = vec3<f32>(_e7825.x, _e7825.y, _e7831);
                            phi_30204_ = _e7832;
                            if (_e7831 < 0f) {
                                let _e7842 = ((vec2<f32>(1f, 1f) - abs(_e7832.yx)) * vec2<f32>(select(-1f, 1f, (_e7825.x >= 0f)), select(-1f, 1f, (_e7825.y >= 0f))));
                                let _e7847 = vec3<f32>(_e7842.x, _e7832.y, _e7832.z);
                                phi_30204_ = vec3<f32>(_e7847.x, _e7842.y, _e7847.z);
                            }
                            let _e7854 = phi_30204_;
                            phi_31188_ = (_e7778 + (normalize(_e7854) * _e7813));
                        }
                        let _e7859 = phi_31188_;
                        phi_31194_ = _e7774;
                        phi_31191_ = _e7776;
                        if ((_e7742 & 2i) != 0i) {
                            let _e7866 = global_5.member[((2i * _e7737) + _e7798)];
                            let _e7891 = global_5.member[((3i * _e7737) + _e7798)];
                            phi_31194_ = (_e7774 + (_e7813 * bitcast<f32>(_e7891)));
                            phi_31191_ = (_e7776 + ((vec3<f32>(f32((_e7866 & 511u)), f32(((_e7866 >> bitcast<u32>(9i)) & 511u)), f32(((_e7866 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7866 >> bitcast<u32>(27i))) - 24i)))) * _e7813));
                        }
                        let _e7896 = phi_31194_;
                        let _e7898 = phi_31191_;
                        phi_31200_ = _e7768;
                        phi_31198_ = _e7770;
                        phi_31196_ = _e7772;
                        if ((_e7742 & 4i) != 0i) {
                            let _e7905 = global_5.member[((5i * _e7737) + _e7798)];
                            let _e7906 = unpack2x16float(_e7905);
                            let _e7913 = global_5.member[((4i * _e7737) + _e7798)];
                            let _e7940 = global_5.member[((6i * _e7737) + _e7798)];
                            phi_31200_ = (_e7768 + ((vec3<f32>(f32((_e7940 & 511u)), f32(((_e7940 >> bitcast<u32>(9i)) & 511u)), f32(((_e7940 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7940 >> bitcast<u32>(27i))) - 24i)))) * (_e7813 * _e7906.y)));
                            phi_31198_ = (_e7770 + ((vec3<f32>(f32((_e7913 & 511u)), f32(((_e7913 >> bitcast<u32>(9i)) & 511u)), f32(((_e7913 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7913 >> bitcast<u32>(27i))) - 24i)))) * (_e7813 * _e7906.x)));
                            phi_31196_ = (_e7772 + (_e7906 * _e7813));
                        }
                        let _e7964 = phi_31200_;
                        let _e7966 = phi_31198_;
                        let _e7968 = phi_31196_;
                        phi_31199_ = _e7964;
                        phi_31197_ = _e7966;
                        phi_31195_ = _e7968;
                        phi_31192_ = _e7896;
                        phi_31189_ = _e7898;
                        phi_31185_ = _e7859;
                        phi_31180_ = (_e7780 + (_e7813 * f32((_e7801 & 255u))));
                        phi_31175_ = (_e7782 + _e7813);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7970 = phi_31199_;
                        let _e7972 = phi_31197_;
                        let _e7974 = phi_31195_;
                        let _e7976 = phi_31192_;
                        let _e7978 = phi_31189_;
                        let _e7980 = phi_31185_;
                        let _e7982 = phi_31180_;
                        let _e7984 = phi_31175_;
                        phi_30199_ = _e7970;
                        phi_30194_ = _e7972;
                        phi_30192_ = _e7974;
                        phi_30190_ = _e7976;
                        phi_30187_ = _e7978;
                        phi_30185_ = _e7980;
                        phi_30184_ = _e7982;
                        phi_30183_ = _e7984;
                        phi_30182_ = (_e7784 + 1i);
                    }
                }
                let _e7987 = local_80;
                if (_e7987 < 0.0001f) {
                    phi_30275_ = 1f;
                    phi_30265_ = vec3<f32>(0f, 1f, 0f);
                    phi_30256_ = vec3<f32>(0f, 0f, 0f);
                    phi_30247_ = 1f;
                    phi_30239_ = vec3<f32>(0f, 0f, 0f);
                    phi_30232_ = vec3<f32>(0f, 0f, 0f);
                    phi_30225_ = vec2<f32>(0f, 0f);
                    phi_30224_ = false;
                    break;
                }
                let _e7990 = local_81;
                let _e7993 = local_82;
                let _e7996 = local_83;
                let _e7998 = local_84;
                phi_30274_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e7996, _e7998) > 0.00000001f) {
                    let _e8002 = local_85;
                    phi_30274_ = normalize(_e8002);
                }
                let _e8005 = phi_30274_;
                let _e8007 = local_86;
                let _e8009 = local_87;
                let _e8011 = local_88;
                let _e8014 = local_89;
                let _e8017 = local_90;
                let _e8019 = local_91;
                let _e8022 = local_92;
                if (_e8022.x > 0.00001f) {
                    let _e8027 = local_93;
                    phi_30195_ = (_e8027 / vec3(_e8022.x));
                } else {
                    phi_30195_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8030 = phi_30195_;
                let _e8032 = local_94;
                if (_e8032.y > 0.00001f) {
                    let _e8037 = local_95;
                    phi_30200_ = (_e8037 / vec3(_e8032.y));
                } else {
                    phi_30200_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8040 = phi_30200_;
                let _e8042 = local_96;
                let _e8044 = local_97;
                let _e8047 = local_98;
                phi_30275_ = (_e7993 / (255f * _e7990));
                phi_30265_ = _e8005;
                phi_30256_ = (_e8014 / vec3<f32>(_e8007, _e8009, _e8011));
                phi_30247_ = (_e8017 / _e8019);
                phi_30239_ = _e8030;
                phi_30232_ = _e8040;
                phi_30225_ = (_e8047 / vec2<f32>(_e8042, _e8044));
                phi_30224_ = true;
                break;
            }
        }
        let _e8050 = phi_30275_;
        let _e8052 = phi_30265_;
        let _e8054 = phi_30256_;
        let _e8056 = phi_30247_;
        let _e8058 = phi_30239_;
        let _e8060 = phi_30232_;
        let _e8062 = phi_30225_;
        let _e8064 = phi_30224_;
        phi_30591_ = _e7722;
        if _e8064 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8068 = global.member_35[3u];
                    let _e8070 = i32((_e8068 + 0.5f));
                    let _e8072 = ((_e8070 & 1i) != 0i);
                    local_99 = _e8072;
                    local_100 = _e8070;
                    if _e8072 {
                        phi_30296_ = max(vec3(_e8050), (((((((_e5280 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e8050) + ((_e5280 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e8050) + ((_e5280 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e8050));
                    } else {
                        phi_30296_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e8087 = phi_30296_;
                    let _e8088 = (_e7726 * _e8087);
                    if ((_e8070 & 2i) == 0i) {
                        phi_30297_ = _e8088;
                        break;
                    }
                    let _e8095 = global.member_36[1u];
                    phi_30297_ = mix(_e8088, (_e8054 + (_e8088 * _e8056)), vec3(_e8095));
                    break;
                }
            }
            let _e8099 = phi_30297_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e8104 = local_99;
                    phi_30366_ = _e7724;
                    if _e8104 {
                        let _e8107 = sqrt(clamp((1f - _e8050), 0f, 1f));
                        phi_30366_ = (_e7724 * smoothstep(((_e8107 - 0.2f) - _e5273), _e8107, dot(_e8052, reflect(-(_e2037), _e5300))));
                    }
                    let _e8114 = phi_30366_;
                    let _e8116 = local_100;
                    if ((_e8116 & 4i) == 0i) {
                        phi_30367_ = _e8114;
                        break;
                    }
                    let _e8121 = global.member_36[3u];
                    let _e8122 = max(_e8121, 0.01f);
                    let _e8125 = clamp((_e5273 / (0.5f * _e8122)), 0f, 1f);
                    let _e8137 = global.member_36[2u];
                    phi_30367_ = mix(_e8114, mix(_e8058, _e8060, vec3(_e8125)), vec3(clamp(((mix(_e8062.x, _e8062.y, _e8125) * (1f - smoothstep((0.6f * _e8122), _e8122, _e5273))) * _e8137), 0f, 1f)));
                    break;
                }
            }
            let _e8143 = phi_30367_;
            phi_30591_ = (_e7722 + (((_e5737 * (_e8099 - _e7726)) + (_e5735 * (_e8143 - _e7724))) * _e2916));
        }
        let _e8152 = phi_30591_;
        let _e8155 = global.member_13[3u];
        phi_30814_ = _e8152;
        if (_e8155 > 0.5f) {
            let _e8158 = global.member_11;
            let _e8163 = global.member_11[3u];
            let _e8165 = global_3;
            let _e8166 = _e8165.xy;
            let _e8168 = global.member_12;
            let _e8173 = global.member_13;
            let _e8176 = clamp(floor((_e8166 * _e8168.xy)), vec2<f32>(0f, 0f), (_e8173.xy - vec2<f32>(1f, 1f)));
            let _e8181 = global.member_12[2u];
            let _e8185 = global.member_12[3u];
            let _e8190 = global.member_13[2u];
            let _e8195 = global.member_13[1u];
            let _e8201 = global.member_13[0u];
            let _e8205 = u32(((((clamp(floor(((log2(max((dot(_e8158.xyz, _e2035) + _e8163), 0.000001f)) * _e8181) + _e8185)), 0f, (_e8190 - 1f)) * _e8195) + _e8176.y) * _e8201) + _e8176.x));
            let _e8212 = global_25.member[(_e8205 >> bitcast<u32>(2i))][(_e8205 & 3u)];
            let _e8213 = (_e8212 & 65535u);
            phi_30590_ = _e8152;
            phi_30404_ = _e8213;
            loop {
                let _e8217 = phi_30590_;
                let _e8219 = phi_30404_;
                local_124 = _e8217;
                if (_e8219 < (_e8213 + (_e8212 >> bitcast<u32>(16i)))) {
                    let _e8222 = (_e8219 / 3u);
                    let _e8229 = global_26.member[(_e8222 >> bitcast<u32>(2i))][(_e8222 & 3u)];
                    let _e8235 = ((_e8229 >> bitcast<u32>(((_e8219 - (_e8222 * 3u)) * 10u))) & 1023u);
                    let _e8238 = global_22.member[_e8235];
                    let _e8240 = (_e8238.xyz - _e2035);
                    let _e8241 = dot(_e8240, _e8240);
                    let _e8243 = (_e8241 * _e8238.w);
                    let _e8246 = clamp((1f - (_e8243 * _e8243)), 0f, 1f);
                    let _e8249 = (_e8240 * inverseSqrt(max(_e8241, 0.00000001f)));
                    let _e8252 = global_23.member[_e8235];
                    let _e8255 = global_24.member[_e8235];
                    let _e8263 = clamp(((dot(-(_e8249), _e8255.xyz) * _e8252.w) + _e8255.w), 0f, 1f);
                    let _e8270 = (_e8252.xyz * ((((_e8246 * _e8246) * _e8263) * _e8263) / max(_e8241, 0.0001f)));
                    phi_30588_ = _e8270;
                    if _e2045 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e8274 = global.member_21[2u];
                                let _e8275 = u32(_e8274);
                                if (_e8235 < _e8275) {
                                    let _e8279 = global.member_26[_e8235];
                                    let _e8282 = global.member_15[_e8235];
                                    let _e8291 = (_e8279.z * max((_e8282 * vec4<f32>(_e2035.x, _e2035.y, _e2035.z, 1f)).w, 0f));
                                    let _e8294 = global.member_25[0u];
                                    let _e8300 = global.member_25[1u];
                                    let _e8303 = ((_e2035 + (_e2042 * (_e8291 * _e8294))) + (_e8249 * (_e8291 * _e8300)));
                                    let _e8308 = (_e8282 * vec4<f32>(_e8303.x, _e8303.y, _e8303.z, 1f));
                                    if (_e8308.w <= 0f) {
                                        phi_30441_ = 1f;
                                        break;
                                    }
                                    let _e8313 = (_e8308.xyz / vec3(_e8308.w));
                                    let _e8315 = (_e8313.x < 0f);
                                    phi_22078_ = _e8315;
                                    if !(_e8315) {
                                        phi_22078_ = (_e8313.x > 1f);
                                    }
                                    let _e8319 = phi_22078_;
                                    phi_22085_ = _e8319;
                                    if !(_e8319) {
                                        phi_22085_ = (_e8313.y < 0f);
                                    }
                                    let _e8324 = phi_22085_;
                                    phi_22092_ = _e8324;
                                    if !(_e8324) {
                                        phi_22092_ = (_e8313.y > 1f);
                                    }
                                    let _e8329 = phi_22092_;
                                    phi_22099_ = _e8329;
                                    if !(_e8329) {
                                        phi_22099_ = (_e8313.z > 1f);
                                    }
                                    let _e8334 = phi_22099_;
                                    if _e8334 {
                                        phi_30441_ = 1f;
                                        break;
                                    }
                                    let _e8337 = _e8279.xy;
                                    let _e8339 = global.member_23;
                                    let _e8340 = _e8339.zw;
                                    let _e8343 = global.member_25[3u];
                                    let _e8345 = (_e8337 + (_e8313.xy * _e8340));
                                    let _e8347 = global.member_22;
                                    let _e8348 = _e8347.xy;
                                    let _e8349 = (_e8348 * 0.5f);
                                    let _e8350 = (_e8337 + _e8349);
                                    let _e8352 = ((_e8337 + _e8340) - _e8349);
                                    let _e8357 = vec4<f32>(_e8350.x, _e8350.y, _e8352.x, _e8352.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8361 = global.member_25[2u];
                                            let _e8362 = i32(_e8361);
                                            if (_e8362 > 0i) {
                                                let _e8367 = global.member_10[3u];
                                                let _e8375 = (fract((52.982918f * fract(dot((_e8166 + vec2((5.588238f * _e8367))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_30440_ = vec2<f32>(cos(_e8375), sin(_e8375));
                                                phi_30438_ = 0f;
                                                phi_30437_ = 0f;
                                                phi_30436_ = 0i;
                                                loop {
                                                    let _e8382 = phi_30440_;
                                                    let _e8384 = phi_30438_;
                                                    let _e8386 = phi_30437_;
                                                    let _e8388 = phi_30436_;
                                                    local_101 = _e8386;
                                                    local_102 = _e8384;
                                                    if (_e8388 < _e8362) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8392 = ((f32(_e8388) + 0.5f) * (1f / f32(_e8362)));
                                                        let _e8396 = (1f - (0.5f * _e8392));
                                                        let _e8401 = clamp((_e8345 + ((_e8382 * sqrt(_e8392)) * (_e8348 * _e8343))), _e8357.xy, _e8357.zw);
                                                        let _e8406 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8401.x, _e8401.y, _e8313.z).xy, _e8313.z);
                                                        phi_30440_ = vec2<f32>(((_e8382.x * -0.7373688f) - (_e8382.y * 0.6754903f)), ((_e8382.x * 0.6754903f) + (_e8382.y * -0.7373688f)));
                                                        phi_30438_ = (_e8384 + _e8396);
                                                        phi_30437_ = (_e8386 + (_e8396 * _e8406));
                                                        phi_30436_ = (_e8388 + 1i);
                                                    }
                                                }
                                                let _e8421 = local_101;
                                                let _e8423 = local_102;
                                                phi_30439_ = (_e8421 / _e8423);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e8428 = global.member_22[2u];
                                                    let _e8429 = i32(_e8428);
                                                    if (_e8429 <= 0i) {
                                                        let _e8433 = clamp(_e8345, _e8357.xy, _e8357.zw);
                                                        let _e8438 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8433.x, _e8433.y, _e8313.z).xy, _e8313.z);
                                                        phi_30435_ = _e8438;
                                                        break;
                                                    }
                                                    let _e8440 = ((_e8345 / _e8348) + vec2<f32>(0.5f, 0.5f));
                                                    let _e8441 = floor(_e8440);
                                                    let _e8442 = (_e8440 - _e8441);
                                                    let _e8444 = (_e8429 == 1i);
                                                    if _e8444 {
                                                        let _e8445 = (_e8442 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e8445);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e8445);
                                                        let _e8451 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e8442) / _e8451) - vec2<f32>(1f, 1f));
                                                        let _e8455 = local_3[1i];
                                                        local_4[1i] = ((_e8442 / _e8455) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e8459 = (_e8442 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e8459);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e8459);
                                                        let _e8467 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e8442 * 2f)) / _e8467) - vec2<f32>(2f, 2f));
                                                        let _e8472 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e8442) / _e8472);
                                                        let _e8475 = local_3[2i];
                                                        local_4[2i] = ((_e8442 / _e8475) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e8480 = select(3i, 2i, _e8444);
                                                    phi_30428_ = 0f;
                                                    phi_30425_ = 0i;
                                                    loop {
                                                        let _e8482 = phi_30428_;
                                                        let _e8484 = phi_30425_;
                                                        local_103 = _e8482;
                                                        if (_e8484 < _e8480) {
                                                            phi_30434_ = _e8482;
                                                            phi_30431_ = 0i;
                                                            loop {
                                                                let _e8487 = phi_30434_;
                                                                let _e8489 = phi_30431_;
                                                                local_122 = _e8487;
                                                                if (_e8489 < _e8480) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8493 = local_4[_e8489][0u];
                                                                    let _e8496 = local_4[_e8484][1u];
                                                                    let _e8502 = clamp((_e8348 * ((_e8441 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8493, _e8496))), _e8357.xy, _e8357.zw);
                                                                    let _e8505 = local_3[_e8489][0u];
                                                                    let _e8508 = local_3[_e8484][1u];
                                                                    let _e8514 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8502.x, _e8502.y, _e8313.z).xy, _e8313.z);
                                                                    phi_30434_ = (_e8487 + ((_e8505 * _e8508) * _e8514));
                                                                    phi_30431_ = (_e8489 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10739 = local_122;
                                                            phi_30428_ = _e10739;
                                                            phi_30425_ = (_e8484 + 1i);
                                                        }
                                                    }
                                                    let _e8520 = local_103;
                                                    phi_30435_ = (_e8520 * select(0.0069444445f, 0.0625f, _e8444));
                                                    break;
                                                }
                                            }
                                            let _e8523 = phi_30435_;
                                            phi_30439_ = _e8523;
                                            break;
                                        }
                                    }
                                    let _e8525 = phi_30439_;
                                    phi_30441_ = _e8525;
                                    break;
                                }
                                let _e8526 = (_e8235 - _e8275);
                                let _e8529 = global.member_21[3u];
                                if (_e8526 >= u32(_e8529)) {
                                    phi_30441_ = 1f;
                                    break;
                                }
                                let _e8534 = global.member_27[_e8526];
                                let _e8537 = global.member_28[_e8526];
                                let _e8539 = _e8534.xyz;
                                let _e8542 = (_e8534.w * length((_e2035 - _e8539)));
                                let _e8545 = global.member_25[0u];
                                let _e8551 = global.member_25[1u];
                                let _e8555 = (((_e2035 + (_e2042 * (_e8542 * _e8545))) + (_e8249 * (_e8542 * _e8551))) - _e8539);
                                let _e8556 = abs(_e8555);
                                let _e8559 = (_e8556.x >= _e8556.y);
                                phi_22171_ = _e8559;
                                if _e8559 {
                                    phi_22171_ = (_e8556.x >= _e8556.z);
                                }
                                let _e8563 = phi_22171_;
                                if _e8563 {
                                    phi_30407_ = select(1i, 0i, (_e8555.x > 0f));
                                    phi_30405_ = _e8556.x;
                                } else {
                                    let _e8568 = (_e8556.y >= _e8556.z);
                                    if _e8568 {
                                        phi_30408_ = select(3i, 2i, (_e8555.y > 0f));
                                    } else {
                                        phi_30408_ = select(5i, 4i, (_e8555.z > 0f));
                                    }
                                    let _e8576 = phi_30408_;
                                    phi_30407_ = _e8576;
                                    phi_30405_ = select(_e8556.z, _e8556.y, _e8568);
                                }
                                let _e8579 = phi_30407_;
                                let _e8581 = phi_30405_;
                                if (_e8581 <= 0f) {
                                    phi_30441_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e8584 = local_5[_e8579];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e8587 = local_6[_e8579];
                                let _e8592 = global.member_24[2u];
                                let _e8595 = (vec2<f32>(dot(_e8555, _e8584), dot(_e8555, _e8587)) / vec2((_e8581 * _e8592)));
                                let _e8599 = (_e8537.z + (_e8537.w / _e8581));
                                if (_e8599 > 1f) {
                                    phi_30441_ = 1f;
                                    break;
                                }
                                let _e8614 = global.member_24;
                                let _e8615 = _e8614.xy;
                                let _e8617 = (_e8537.xy + (vec2<f32>(f32((_e8579 - (i32(floor((f32(_e8579) / f32(3i)))) * 3i))), f32((_e8579 / 3i))) * _e8615));
                                let _e8627 = global.member_25[3u];
                                let _e8629 = (_e8617 + (vec2<f32>((0.5f + (0.5f * _e8595.x)), (0.5f - (0.5f * _e8595.y))) * _e8615));
                                let _e8631 = global.member_22;
                                let _e8632 = _e8631.xy;
                                let _e8633 = (_e8632 * 0.5f);
                                let _e8634 = (_e8617 + _e8633);
                                let _e8636 = ((_e8617 + _e8615) - _e8633);
                                let _e8641 = vec4<f32>(_e8634.x, _e8634.y, _e8636.x, _e8636.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e8645 = global.member_25[2u];
                                        let _e8646 = i32(_e8645);
                                        if (_e8646 > 0i) {
                                            let _e8651 = global.member_10[3u];
                                            let _e8659 = (fract((52.982918f * fract(dot((_e8166 + vec2((5.588238f * _e8651))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_30424_ = vec2<f32>(cos(_e8659), sin(_e8659));
                                            phi_30422_ = 0f;
                                            phi_30421_ = 0f;
                                            phi_30420_ = 0i;
                                            loop {
                                                let _e8666 = phi_30424_;
                                                let _e8668 = phi_30422_;
                                                let _e8670 = phi_30421_;
                                                let _e8672 = phi_30420_;
                                                local_104 = _e8670;
                                                local_105 = _e8668;
                                                if (_e8672 < _e8646) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8676 = ((f32(_e8672) + 0.5f) * (1f / f32(_e8646)));
                                                    let _e8680 = (1f - (0.5f * _e8676));
                                                    let _e8685 = clamp((_e8629 + ((_e8666 * sqrt(_e8676)) * (_e8632 * _e8627))), _e8641.xy, _e8641.zw);
                                                    let _e8690 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8685.x, _e8685.y, _e8599).xy, _e8599);
                                                    phi_30424_ = vec2<f32>(((_e8666.x * -0.7373688f) - (_e8666.y * 0.6754903f)), ((_e8666.x * 0.6754903f) + (_e8666.y * -0.7373688f)));
                                                    phi_30422_ = (_e8668 + _e8680);
                                                    phi_30421_ = (_e8670 + (_e8680 * _e8690));
                                                    phi_30420_ = (_e8672 + 1i);
                                                }
                                            }
                                            let _e8705 = local_104;
                                            let _e8707 = local_105;
                                            phi_30423_ = (_e8705 / _e8707);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8712 = global.member_22[2u];
                                                let _e8713 = i32(_e8712);
                                                if (_e8713 <= 0i) {
                                                    let _e8717 = clamp(_e8629, _e8641.xy, _e8641.zw);
                                                    let _e8722 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8717.x, _e8717.y, _e8599).xy, _e8599);
                                                    phi_30419_ = _e8722;
                                                    break;
                                                }
                                                let _e8724 = ((_e8629 / _e8632) + vec2<f32>(0.5f, 0.5f));
                                                let _e8725 = floor(_e8724);
                                                let _e8726 = (_e8724 - _e8725);
                                                let _e8728 = (_e8713 == 1i);
                                                if _e8728 {
                                                    let _e8729 = (_e8726 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e8729);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e8729);
                                                    let _e8735 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e8726) / _e8735) - vec2<f32>(1f, 1f));
                                                    let _e8739 = local_1[1i];
                                                    local_2[1i] = ((_e8726 / _e8739) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e8743 = (_e8726 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e8743);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e8743);
                                                    let _e8751 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e8726 * 2f)) / _e8751) - vec2<f32>(2f, 2f));
                                                    let _e8756 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e8726) / _e8756);
                                                    let _e8759 = local_1[2i];
                                                    local_2[2i] = ((_e8726 / _e8759) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8764 = select(3i, 2i, _e8728);
                                                phi_30412_ = 0f;
                                                phi_30409_ = 0i;
                                                loop {
                                                    let _e8766 = phi_30412_;
                                                    let _e8768 = phi_30409_;
                                                    local_106 = _e8766;
                                                    if (_e8768 < _e8764) {
                                                        phi_30418_ = _e8766;
                                                        phi_30415_ = 0i;
                                                        loop {
                                                            let _e8771 = phi_30418_;
                                                            let _e8773 = phi_30415_;
                                                            local_123 = _e8771;
                                                            if (_e8773 < _e8764) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8777 = local_2[_e8773][0u];
                                                                let _e8780 = local_2[_e8768][1u];
                                                                let _e8786 = clamp((_e8632 * ((_e8725 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8777, _e8780))), _e8641.xy, _e8641.zw);
                                                                let _e8789 = local_1[_e8773][0u];
                                                                let _e8792 = local_1[_e8768][1u];
                                                                let _e8798 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8786.x, _e8786.y, _e8599).xy, _e8599);
                                                                phi_30418_ = (_e8771 + ((_e8789 * _e8792) * _e8798));
                                                                phi_30415_ = (_e8773 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10758 = local_123;
                                                        phi_30412_ = _e10758;
                                                        phi_30409_ = (_e8768 + 1i);
                                                    }
                                                }
                                                let _e8804 = local_106;
                                                phi_30419_ = (_e8804 * select(0.0069444445f, 0.0625f, _e8728));
                                                break;
                                            }
                                        }
                                        let _e8807 = phi_30419_;
                                        phi_30423_ = _e8807;
                                        break;
                                    }
                                }
                                let _e8809 = phi_30423_;
                                phi_30441_ = _e8809;
                                break;
                            }
                        }
                        let _e8811 = phi_30441_;
                        phi_30588_ = (_e8270 * _e8811);
                    }
                    let _e8814 = phi_30588_;
                    let _e8816 = normalize((_e8249 + _e2037));
                    let _e8818 = clamp(dot(_e2027, _e8249), 0f, 1f);
                    let _e8820 = clamp(dot(_e2027, _e8816), 0f, 1f);
                    let _e8826 = (_e5282 + (_e5319 * pow((1f - clamp(dot(_e2037, _e8816), 0f, 1f)), 5f)));
                    let _e8829 = (((_e8820 * _e8820) * _e5324) + 1f);
                    local_121 = (_e8217 + (((((vec3<f32>(1f, 1f, 1f) - _e8826) * _e5280) + ((_e8826 * ((_e5322 / ((3.1415927f * _e8829) * _e8829)) * (0.5f / max(((_e8818 * _e5334) + (_e5314 * sqrt((((_e8818 * _e8818) * _e5331) + _e5322)))), 0.00001f)))) * 3.1415927f)) * _e8818) * _e8814));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10725 = local_121;
                    phi_30590_ = _e10725;
                    phi_30404_ = (_e8219 + bitcast<u32>(1i));
                }
            }
            let _e10769 = local_124;
            phi_30814_ = _e10769;
        }
        let _e8854 = phi_30814_;
        phi_30815_ = _e5277;
        phi_30810_ = _e8854;
    }
    let _e8856 = phi_30815_;
    let _e8858 = phi_30810_;
    let _e8861 = global_15.member_1[1u];
    let _e8865 = global_15.member_5;
    let _e8867 = textureSample(global_35, global_12, _e368);
    let _e8870 = global_32;
    let _e8875 = global_34[2u];
    let _e8879 = -(length(_e2036));
    let _e8882 = global.member_7[3u];
    let _e8888 = global.member_9[3u];
    phi_30916_ = (1f - exp((_e8879 * _e8882)));
    if (_e8888 != 0f) {
        let _e8892 = (_e8888 * (_e2035 - _e2034).y);
        if (abs(_e8892) < 0.0001f) {
            phi_30913_ = (1f - (0.5f * _e8892));
        } else {
            phi_30913_ = ((1f - exp(min(-(_e8892), 60f))) / _e8892);
        }
        let _e8903 = phi_30913_;
        let _e8907 = global.member_6[1u];
        let _e8910 = global.member_6[3u];
        phi_30916_ = (1f - exp(((_e8879 * (_e8882 * exp(min((-(_e8888) * (_e8907 - _e8910)), 30f)))) * _e8903)));
    }
    let _e8921 = phi_30916_;
    let _e8923 = global.member_7;
    let _e8929 = global.member_34[2u];
    phi_30980_ = mix((mix(_e8858, _e8856, vec3(_e8861)) + (((_e8865.xyz * _e8867.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8870.yzw)) * _e8875)), _e8923.xyz, vec3(_e8921));
    if (_e8929 > 0.5f) {
        let _e8933 = global.member_29[0u];
        if (_e8933 > 0.5f) {
            let _e8936 = global.member_29;
            let _e8943 = ((_e8936.z * _e2027.x) - (_e8936.w * _e2027.z));
            let _e8947 = ((_e8936.w * _e2027.x) + (_e8936.z * _e2027.z));
            let _e8951 = (1.092548f * _e8943);
            local = array<f32, 9>(0.282095f, (0.488603f * _e2027.y), (0.488603f * _e8947), (0.488603f * _e8943), (_e8951 * _e2027.y), ((1.092548f * _e2027.y) * _e8947), (0.315392f * (((3f * _e8947) * _e8947) - 1f)), (_e8951 * _e8947), (0.546274f * ((_e8943 * _e8943) - (_e2027.y * _e2027.y))));
            phi_30939_ = vec3<f32>(0f, 0f, 0f);
            phi_30938_ = 0i;
            loop {
                let _e8966 = phi_30939_;
                let _e8968 = phi_30938_;
                local_107 = _e8966;
                if (_e8968 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8972 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e8968, 0i)), 0i);
                    let _e8975 = local[_e8968];
                    phi_30939_ = (_e8966 + (_e8972.xyz * _e8975));
                    phi_30938_ = (_e8968 + 1i);
                }
            }
            let _e8980 = local_107;
            let _e8984 = global.member_29[1u];
            phi_30940_ = (max(_e8980, vec3<f32>(0f, 0f, 0f)) * _e8984);
        } else {
            let _e8987 = global.member_9;
            let _e8990 = global.member_8;
            let _e8999 = global.member_8[3u];
            phi_30940_ = (mix(_e8987.xyz, _e8990.xyz, vec3(((_e2027.y * 0.5f) + 0.5f))) * _e8999);
        }
        let _e9002 = phi_30940_;
        let _e9005 = global.member_34[1u];
        phi_30945_ = _e9002;
        if (_e9005 > 0.5f) {
            let _e9010 = global.member_34[0u];
            phi_30944_ = _e9002;
            phi_30943_ = 0i;
            loop {
                let _e9013 = phi_30944_;
                let _e9015 = phi_30943_;
                local_125 = _e9013;
                if (_e9015 < i32(_e9005)) {
                    let _e9018 = (8i * (i32(_e9010) + _e9015));
                    let _e9022 = global_6.member[(_e9018 + 3i)];
                    let _e9023 = bitcast<vec4<f32>>(_e9022);
                    let _e9026 = global_6.member[_e9018];
                    let _e9027 = bitcast<vec4<f32>>(_e9026);
                    let _e9031 = global_6.member[(_e9018 + 1i)];
                    let _e9032 = bitcast<vec4<f32>>(_e9031);
                    let _e9036 = global_6.member[(_e9018 + 2i)];
                    let _e9037 = bitcast<vec4<f32>>(_e9036);
                    let _e9038 = _e9027.xyz;
                    let _e9042 = _e9032.xyz;
                    let _e9046 = _e9037.xyz;
                    let _e9050 = vec3<f32>((dot(_e9038, _e2035) + _e9027.w), (dot(_e9042, _e2035) + _e9032.w), (dot(_e9046, _e2035) + _e9037.w));
                    let _e9051 = _e9023.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e9055 = (_e9051 - abs(_e9050));
                            let _e9060 = min(_e9055.x, min(_e9055.y, _e9055.z));
                            if (_e9060 <= 0f) {
                                phi_30983_ = 0f;
                                break;
                            }
                            if (_e9023.w <= 0f) {
                                phi_30983_ = 1f;
                                break;
                            }
                            let _e9064 = min((_e9060 / _e9023.w), 1f);
                            phi_30983_ = ((_e9064 * _e9064) * (3f - (2f * _e9064)));
                            break;
                        }
                    }
                    let _e9070 = phi_30983_;
                    if (_e9070 <= 0f) {
                        phi_31246_ = _e9013;
                        continue;
                    }
                    let _e9075 = global_6.member[(_e9018 + 4i)];
                    let _e9077 = bitcast<vec4<f32>>(_e9075).xyz;
                    let _e9081 = global_6.member[(_e9018 + 5i)];
                    let _e9082 = bitcast<vec4<f32>>(_e9081);
                    let _e9087 = global_6.member[(_e9018 + 6i)][0u];
                    let _e9088 = bitcast<i32>(_e9087);
                    let _e9089 = dot(_e9038, _e2027);
                    let _e9090 = dot(_e9042, _e2027);
                    let _e9091 = dot(_e9046, _e2027);
                    let _e9092 = vec3<f32>(_e9089, _e9090, _e9091);
                    let _e9098 = ((_e2035 + (_e2027 * _e9082.x)) + (_e2037 * _e9082.y));
                    let _e9113 = clamp(((((vec3<f32>((dot(_e9038, _e9098) + _e9027.w), (dot(_e9042, _e9098) + _e9032.w), (dot(_e9046, _e9098) + _e9037.w)) + _e9051) / max((_e9051 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e9077) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e9077 - vec3<f32>(1f, 1f, 1f)));
                    let _e9114 = vec3<i32>(_e9077);
                    let _e9118 = min(vec3<i32>(_e9113), max((_e9114 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e9120 = (_e9113 - vec3<f32>(_e9118));
                    let _e9121 = (0.488603f * _e9090);
                    let _e9122 = (0.488603f * _e9091);
                    let _e9123 = (0.488603f * _e9089);
                    let _e9124 = (1.092548f * _e9089);
                    let _e9125 = (_e9124 * _e9090);
                    let _e9127 = ((1.092548f * _e9090) * _e9091);
                    let _e9131 = (0.315392f * (((3f * _e9091) * _e9091) - 1f));
                    let _e9132 = (_e9124 * _e9091);
                    let _e9136 = (0.546274f * ((_e9089 * _e9089) - (_e9090 * _e9090)));
                    let _e9137 = (_e9114 - vec3<i32>(1i, 1i, 1i));
                    let _e9138 = min(_e9118, _e9137);
                    let _e9149 = (_e9088 + ((_e9138.x + (_e9114.x * (_e9138.y + (_e9114.y * _e9138.z)))) * 4i));
                    let _e9150 = (vec3<f32>(1f, 1f, 1f) - _e9120);
                    let _e9157 = ((((((vec3<f32>(_e9138) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9077) * _e9051) * 2f) - _e9051) - _e9050);
                    let _e9163 = (dot((_e9157 * inverseSqrt(max(dot(_e9157, _e9157), 0.0000000001f))), _e9092) + 1f);
                    let _e9166 = (_e9150.x * _e9150.y);
                    let _e9173 = (_e9149 + 3i);
                    let _e9177 = global_6.member[_e9173][1u];
                    let _e9182 = (((_e9166 * _e9150.z) * ((0.25f * (_e9163 * _e9163)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9177).y > 0.5f)));
                    let _e9185 = global_6.member[_e9149];
                    let _e9189 = global_6.member[(_e9149 + 1i)];
                    let _e9193 = global_6.member[(_e9149 + 2i)];
                    let _e9196 = global_6.member[_e9173];
                    let _e9198 = unpack2x16float(_e9185.x);
                    let _e9200 = unpack2x16float(_e9185.y);
                    let _e9202 = unpack2x16float(_e9185.z);
                    let _e9204 = unpack2x16float(_e9185.w);
                    let _e9206 = unpack2x16float(_e9189.x);
                    let _e9208 = unpack2x16float(_e9189.y);
                    let _e9210 = unpack2x16float(_e9189.z);
                    let _e9212 = unpack2x16float(_e9189.w);
                    let _e9214 = unpack2x16float(_e9193.x);
                    let _e9216 = unpack2x16float(_e9193.y);
                    let _e9218 = unpack2x16float(_e9193.z);
                    let _e9220 = unpack2x16float(_e9193.w);
                    let _e9222 = unpack2x16float(_e9196.x);
                    let _e9278 = ((((((((((vec3<f32>(_e9198.x, _e9198.y, _e9200.x) * 0.282095f) + (vec3<f32>(_e9200.y, _e9202.x, _e9202.y) * _e9121)) + (vec3<f32>(_e9204.x, _e9204.y, _e9206.x) * _e9122)) + (vec3<f32>(_e9206.y, _e9208.x, _e9208.y) * _e9123)) + (vec3<f32>(_e9210.x, _e9210.y, _e9212.x) * _e9125)) + (vec3<f32>(_e9212.y, _e9214.x, _e9214.y) * _e9127)) + (vec3<f32>(_e9216.x, _e9216.y, _e9218.x) * _e9131)) + (vec3<f32>(_e9218.y, _e9220.x, _e9220.y) * _e9132)) + (vec3<f32>(_e9222.x, _e9222.y, unpack2x16float(_e9196.y).x) * _e9136)) * _e9182);
                    let _e9284 = min((_e9118 + vec3<i32>(1i, 0i, 0i)), _e9137);
                    let _e9293 = (_e9088 + ((_e9284.x + (_e9114.x * (_e9284.y + (_e9114.y * _e9284.z)))) * 4i));
                    let _e9300 = ((((((vec3<f32>(_e9284) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9077) * _e9051) * 2f) - _e9051) - _e9050);
                    let _e9306 = (dot((_e9300 * inverseSqrt(max(dot(_e9300, _e9300), 0.0000000001f))), _e9092) + 1f);
                    let _e9308 = (_e9120.x * _e9150.y);
                    let _e9314 = (_e9293 + 3i);
                    let _e9318 = global_6.member[_e9314][1u];
                    let _e9323 = (((_e9308 * _e9150.z) * ((0.25f * (_e9306 * _e9306)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9318).y > 0.5f)));
                    let _e9326 = global_6.member[_e9293];
                    let _e9330 = global_6.member[(_e9293 + 1i)];
                    let _e9334 = global_6.member[(_e9293 + 2i)];
                    let _e9337 = global_6.member[_e9314];
                    let _e9339 = unpack2x16float(_e9326.x);
                    let _e9341 = unpack2x16float(_e9326.y);
                    let _e9343 = unpack2x16float(_e9326.z);
                    let _e9345 = unpack2x16float(_e9326.w);
                    let _e9347 = unpack2x16float(_e9330.x);
                    let _e9349 = unpack2x16float(_e9330.y);
                    let _e9351 = unpack2x16float(_e9330.z);
                    let _e9353 = unpack2x16float(_e9330.w);
                    let _e9355 = unpack2x16float(_e9334.x);
                    let _e9357 = unpack2x16float(_e9334.y);
                    let _e9359 = unpack2x16float(_e9334.z);
                    let _e9361 = unpack2x16float(_e9334.w);
                    let _e9363 = unpack2x16float(_e9337.x);
                    let _e9419 = ((((((((((vec3<f32>(_e9339.x, _e9339.y, _e9341.x) * 0.282095f) + (vec3<f32>(_e9341.y, _e9343.x, _e9343.y) * _e9121)) + (vec3<f32>(_e9345.x, _e9345.y, _e9347.x) * _e9122)) + (vec3<f32>(_e9347.y, _e9349.x, _e9349.y) * _e9123)) + (vec3<f32>(_e9351.x, _e9351.y, _e9353.x) * _e9125)) + (vec3<f32>(_e9353.y, _e9355.x, _e9355.y) * _e9127)) + (vec3<f32>(_e9357.x, _e9357.y, _e9359.x) * _e9131)) + (vec3<f32>(_e9359.y, _e9361.x, _e9361.y) * _e9132)) + (vec3<f32>(_e9363.x, _e9363.y, unpack2x16float(_e9337.y).x) * _e9136)) * _e9323);
                    let _e9426 = min((_e9118 + vec3<i32>(0i, 1i, 0i)), _e9137);
                    let _e9435 = (_e9088 + ((_e9426.x + (_e9114.x * (_e9426.y + (_e9114.y * _e9426.z)))) * 4i));
                    let _e9442 = ((((((vec3<f32>(_e9426) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9077) * _e9051) * 2f) - _e9051) - _e9050);
                    let _e9448 = (dot((_e9442 * inverseSqrt(max(dot(_e9442, _e9442), 0.0000000001f))), _e9092) + 1f);
                    let _e9450 = (_e9150.x * _e9120.y);
                    let _e9456 = (_e9435 + 3i);
                    let _e9460 = global_6.member[_e9456][1u];
                    let _e9465 = (((_e9450 * _e9150.z) * ((0.25f * (_e9448 * _e9448)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9460).y > 0.5f)));
                    let _e9468 = global_6.member[_e9435];
                    let _e9472 = global_6.member[(_e9435 + 1i)];
                    let _e9476 = global_6.member[(_e9435 + 2i)];
                    let _e9479 = global_6.member[_e9456];
                    let _e9481 = unpack2x16float(_e9468.x);
                    let _e9483 = unpack2x16float(_e9468.y);
                    let _e9485 = unpack2x16float(_e9468.z);
                    let _e9487 = unpack2x16float(_e9468.w);
                    let _e9489 = unpack2x16float(_e9472.x);
                    let _e9491 = unpack2x16float(_e9472.y);
                    let _e9493 = unpack2x16float(_e9472.z);
                    let _e9495 = unpack2x16float(_e9472.w);
                    let _e9497 = unpack2x16float(_e9476.x);
                    let _e9499 = unpack2x16float(_e9476.y);
                    let _e9501 = unpack2x16float(_e9476.z);
                    let _e9503 = unpack2x16float(_e9476.w);
                    let _e9505 = unpack2x16float(_e9479.x);
                    let _e9561 = ((((((((((vec3<f32>(_e9481.x, _e9481.y, _e9483.x) * 0.282095f) + (vec3<f32>(_e9483.y, _e9485.x, _e9485.y) * _e9121)) + (vec3<f32>(_e9487.x, _e9487.y, _e9489.x) * _e9122)) + (vec3<f32>(_e9489.y, _e9491.x, _e9491.y) * _e9123)) + (vec3<f32>(_e9493.x, _e9493.y, _e9495.x) * _e9125)) + (vec3<f32>(_e9495.y, _e9497.x, _e9497.y) * _e9127)) + (vec3<f32>(_e9499.x, _e9499.y, _e9501.x) * _e9131)) + (vec3<f32>(_e9501.y, _e9503.x, _e9503.y) * _e9132)) + (vec3<f32>(_e9505.x, _e9505.y, unpack2x16float(_e9479.y).x) * _e9136)) * _e9465);
                    let _e9568 = min((_e9118 + vec3<i32>(1i, 1i, 0i)), _e9137);
                    let _e9577 = (_e9088 + ((_e9568.x + (_e9114.x * (_e9568.y + (_e9114.y * _e9568.z)))) * 4i));
                    let _e9584 = ((((((vec3<f32>(_e9568) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9077) * _e9051) * 2f) - _e9051) - _e9050);
                    let _e9590 = (dot((_e9584 * inverseSqrt(max(dot(_e9584, _e9584), 0.0000000001f))), _e9092) + 1f);
                    let _e9591 = (_e9120.x * _e9120.y);
                    let _e9597 = (_e9577 + 3i);
                    let _e9601 = global_6.member[_e9597][1u];
                    let _e9606 = (((_e9591 * _e9150.z) * ((0.25f * (_e9590 * _e9590)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9601).y > 0.5f)));
                    let _e9609 = global_6.member[_e9577];
                    let _e9613 = global_6.member[(_e9577 + 1i)];
                    let _e9617 = global_6.member[(_e9577 + 2i)];
                    let _e9620 = global_6.member[_e9597];
                    let _e9622 = unpack2x16float(_e9609.x);
                    let _e9624 = unpack2x16float(_e9609.y);
                    let _e9626 = unpack2x16float(_e9609.z);
                    let _e9628 = unpack2x16float(_e9609.w);
                    let _e9630 = unpack2x16float(_e9613.x);
                    let _e9632 = unpack2x16float(_e9613.y);
                    let _e9634 = unpack2x16float(_e9613.z);
                    let _e9636 = unpack2x16float(_e9613.w);
                    let _e9638 = unpack2x16float(_e9617.x);
                    let _e9640 = unpack2x16float(_e9617.y);
                    let _e9642 = unpack2x16float(_e9617.z);
                    let _e9644 = unpack2x16float(_e9617.w);
                    let _e9646 = unpack2x16float(_e9620.x);
                    let _e9702 = ((((((((((vec3<f32>(_e9622.x, _e9622.y, _e9624.x) * 0.282095f) + (vec3<f32>(_e9624.y, _e9626.x, _e9626.y) * _e9121)) + (vec3<f32>(_e9628.x, _e9628.y, _e9630.x) * _e9122)) + (vec3<f32>(_e9630.y, _e9632.x, _e9632.y) * _e9123)) + (vec3<f32>(_e9634.x, _e9634.y, _e9636.x) * _e9125)) + (vec3<f32>(_e9636.y, _e9638.x, _e9638.y) * _e9127)) + (vec3<f32>(_e9640.x, _e9640.y, _e9642.x) * _e9131)) + (vec3<f32>(_e9642.y, _e9644.x, _e9644.y) * _e9132)) + (vec3<f32>(_e9646.x, _e9646.y, unpack2x16float(_e9620.y).x) * _e9136)) * _e9606);
                    let _e9709 = min((_e9118 + vec3<i32>(0i, 0i, 1i)), _e9137);
                    let _e9718 = (_e9088 + ((_e9709.x + (_e9114.x * (_e9709.y + (_e9114.y * _e9709.z)))) * 4i));
                    let _e9725 = ((((((vec3<f32>(_e9709) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9077) * _e9051) * 2f) - _e9051) - _e9050);
                    let _e9731 = (dot((_e9725 * inverseSqrt(max(dot(_e9725, _e9725), 0.0000000001f))), _e9092) + 1f);
                    let _e9738 = (_e9718 + 3i);
                    let _e9742 = global_6.member[_e9738][1u];
                    let _e9747 = (((_e9166 * _e9120.z) * ((0.25f * (_e9731 * _e9731)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9742).y > 0.5f)));
                    let _e9750 = global_6.member[_e9718];
                    let _e9754 = global_6.member[(_e9718 + 1i)];
                    let _e9758 = global_6.member[(_e9718 + 2i)];
                    let _e9761 = global_6.member[_e9738];
                    let _e9763 = unpack2x16float(_e9750.x);
                    let _e9765 = unpack2x16float(_e9750.y);
                    let _e9767 = unpack2x16float(_e9750.z);
                    let _e9769 = unpack2x16float(_e9750.w);
                    let _e9771 = unpack2x16float(_e9754.x);
                    let _e9773 = unpack2x16float(_e9754.y);
                    let _e9775 = unpack2x16float(_e9754.z);
                    let _e9777 = unpack2x16float(_e9754.w);
                    let _e9779 = unpack2x16float(_e9758.x);
                    let _e9781 = unpack2x16float(_e9758.y);
                    let _e9783 = unpack2x16float(_e9758.z);
                    let _e9785 = unpack2x16float(_e9758.w);
                    let _e9787 = unpack2x16float(_e9761.x);
                    let _e9843 = ((((((((((vec3<f32>(_e9763.x, _e9763.y, _e9765.x) * 0.282095f) + (vec3<f32>(_e9765.y, _e9767.x, _e9767.y) * _e9121)) + (vec3<f32>(_e9769.x, _e9769.y, _e9771.x) * _e9122)) + (vec3<f32>(_e9771.y, _e9773.x, _e9773.y) * _e9123)) + (vec3<f32>(_e9775.x, _e9775.y, _e9777.x) * _e9125)) + (vec3<f32>(_e9777.y, _e9779.x, _e9779.y) * _e9127)) + (vec3<f32>(_e9781.x, _e9781.y, _e9783.x) * _e9131)) + (vec3<f32>(_e9783.y, _e9785.x, _e9785.y) * _e9132)) + (vec3<f32>(_e9787.x, _e9787.y, unpack2x16float(_e9761.y).x) * _e9136)) * _e9747);
                    let _e9850 = min((_e9118 + vec3<i32>(1i, 0i, 1i)), _e9137);
                    let _e9859 = (_e9088 + ((_e9850.x + (_e9114.x * (_e9850.y + (_e9114.y * _e9850.z)))) * 4i));
                    let _e9866 = ((((((vec3<f32>(_e9850) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9077) * _e9051) * 2f) - _e9051) - _e9050);
                    let _e9872 = (dot((_e9866 * inverseSqrt(max(dot(_e9866, _e9866), 0.0000000001f))), _e9092) + 1f);
                    let _e9878 = (_e9859 + 3i);
                    let _e9882 = global_6.member[_e9878][1u];
                    let _e9887 = (((_e9308 * _e9120.z) * ((0.25f * (_e9872 * _e9872)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9882).y > 0.5f)));
                    let _e9890 = global_6.member[_e9859];
                    let _e9894 = global_6.member[(_e9859 + 1i)];
                    let _e9898 = global_6.member[(_e9859 + 2i)];
                    let _e9901 = global_6.member[_e9878];
                    let _e9903 = unpack2x16float(_e9890.x);
                    let _e9905 = unpack2x16float(_e9890.y);
                    let _e9907 = unpack2x16float(_e9890.z);
                    let _e9909 = unpack2x16float(_e9890.w);
                    let _e9911 = unpack2x16float(_e9894.x);
                    let _e9913 = unpack2x16float(_e9894.y);
                    let _e9915 = unpack2x16float(_e9894.z);
                    let _e9917 = unpack2x16float(_e9894.w);
                    let _e9919 = unpack2x16float(_e9898.x);
                    let _e9921 = unpack2x16float(_e9898.y);
                    let _e9923 = unpack2x16float(_e9898.z);
                    let _e9925 = unpack2x16float(_e9898.w);
                    let _e9927 = unpack2x16float(_e9901.x);
                    let _e9983 = ((((((((((vec3<f32>(_e9903.x, _e9903.y, _e9905.x) * 0.282095f) + (vec3<f32>(_e9905.y, _e9907.x, _e9907.y) * _e9121)) + (vec3<f32>(_e9909.x, _e9909.y, _e9911.x) * _e9122)) + (vec3<f32>(_e9911.y, _e9913.x, _e9913.y) * _e9123)) + (vec3<f32>(_e9915.x, _e9915.y, _e9917.x) * _e9125)) + (vec3<f32>(_e9917.y, _e9919.x, _e9919.y) * _e9127)) + (vec3<f32>(_e9921.x, _e9921.y, _e9923.x) * _e9131)) + (vec3<f32>(_e9923.y, _e9925.x, _e9925.y) * _e9132)) + (vec3<f32>(_e9927.x, _e9927.y, unpack2x16float(_e9901.y).x) * _e9136)) * _e9887);
                    let _e9990 = min((_e9118 + vec3<i32>(0i, 1i, 1i)), _e9137);
                    let _e9999 = (_e9088 + ((_e9990.x + (_e9114.x * (_e9990.y + (_e9114.y * _e9990.z)))) * 4i));
                    let _e10006 = ((((((vec3<f32>(_e9990) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9077) * _e9051) * 2f) - _e9051) - _e9050);
                    let _e10012 = (dot((_e10006 * inverseSqrt(max(dot(_e10006, _e10006), 0.0000000001f))), _e9092) + 1f);
                    let _e10018 = (_e9999 + 3i);
                    let _e10022 = global_6.member[_e10018][1u];
                    let _e10027 = (((_e9450 * _e9120.z) * ((0.25f * (_e10012 * _e10012)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10022).y > 0.5f)));
                    let _e10030 = global_6.member[_e9999];
                    let _e10034 = global_6.member[(_e9999 + 1i)];
                    let _e10038 = global_6.member[(_e9999 + 2i)];
                    let _e10041 = global_6.member[_e10018];
                    let _e10043 = unpack2x16float(_e10030.x);
                    let _e10045 = unpack2x16float(_e10030.y);
                    let _e10047 = unpack2x16float(_e10030.z);
                    let _e10049 = unpack2x16float(_e10030.w);
                    let _e10051 = unpack2x16float(_e10034.x);
                    let _e10053 = unpack2x16float(_e10034.y);
                    let _e10055 = unpack2x16float(_e10034.z);
                    let _e10057 = unpack2x16float(_e10034.w);
                    let _e10059 = unpack2x16float(_e10038.x);
                    let _e10061 = unpack2x16float(_e10038.y);
                    let _e10063 = unpack2x16float(_e10038.z);
                    let _e10065 = unpack2x16float(_e10038.w);
                    let _e10067 = unpack2x16float(_e10041.x);
                    let _e10123 = ((((((((((vec3<f32>(_e10043.x, _e10043.y, _e10045.x) * 0.282095f) + (vec3<f32>(_e10045.y, _e10047.x, _e10047.y) * _e9121)) + (vec3<f32>(_e10049.x, _e10049.y, _e10051.x) * _e9122)) + (vec3<f32>(_e10051.y, _e10053.x, _e10053.y) * _e9123)) + (vec3<f32>(_e10055.x, _e10055.y, _e10057.x) * _e9125)) + (vec3<f32>(_e10057.y, _e10059.x, _e10059.y) * _e9127)) + (vec3<f32>(_e10061.x, _e10061.y, _e10063.x) * _e9131)) + (vec3<f32>(_e10063.y, _e10065.x, _e10065.y) * _e9132)) + (vec3<f32>(_e10067.x, _e10067.y, unpack2x16float(_e10041.y).x) * _e9136)) * _e10027);
                    let _e10130 = min((_e9118 + vec3<i32>(1i, 1i, 1i)), _e9137);
                    let _e10139 = (_e9088 + ((_e10130.x + (_e9114.x * (_e10130.y + (_e9114.y * _e10130.z)))) * 4i));
                    let _e10146 = ((((((vec3<f32>(_e10130) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9077) * _e9051) * 2f) - _e9051) - _e9050);
                    let _e10152 = (dot((_e10146 * inverseSqrt(max(dot(_e10146, _e10146), 0.0000000001f))), _e9092) + 1f);
                    let _e10158 = (_e10139 + 3i);
                    let _e10162 = global_6.member[_e10158][1u];
                    let _e10167 = (((_e9591 * _e9120.z) * ((0.25f * (_e10152 * _e10152)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10162).y > 0.5f)));
                    let _e10170 = global_6.member[_e10139];
                    let _e10174 = global_6.member[(_e10139 + 1i)];
                    let _e10178 = global_6.member[(_e10139 + 2i)];
                    let _e10181 = global_6.member[_e10158];
                    let _e10183 = unpack2x16float(_e10170.x);
                    let _e10185 = unpack2x16float(_e10170.y);
                    let _e10187 = unpack2x16float(_e10170.z);
                    let _e10189 = unpack2x16float(_e10170.w);
                    let _e10191 = unpack2x16float(_e10174.x);
                    let _e10193 = unpack2x16float(_e10174.y);
                    let _e10195 = unpack2x16float(_e10174.z);
                    let _e10197 = unpack2x16float(_e10174.w);
                    let _e10199 = unpack2x16float(_e10178.x);
                    let _e10201 = unpack2x16float(_e10178.y);
                    let _e10203 = unpack2x16float(_e10178.z);
                    let _e10205 = unpack2x16float(_e10178.w);
                    let _e10207 = unpack2x16float(_e10181.x);
                    let _e10263 = ((((((((((vec3<f32>(_e10183.x, _e10183.y, _e10185.x) * 0.282095f) + (vec3<f32>(_e10185.y, _e10187.x, _e10187.y) * _e9121)) + (vec3<f32>(_e10189.x, _e10189.y, _e10191.x) * _e9122)) + (vec3<f32>(_e10191.y, _e10193.x, _e10193.y) * _e9123)) + (vec3<f32>(_e10195.x, _e10195.y, _e10197.x) * _e9125)) + (vec3<f32>(_e10197.y, _e10199.x, _e10199.y) * _e9127)) + (vec3<f32>(_e10201.x, _e10201.y, _e10203.x) * _e9131)) + (vec3<f32>(_e10203.y, _e10205.x, _e10205.y) * _e9132)) + (vec3<f32>(_e10207.x, _e10207.y, unpack2x16float(_e10181.y).x) * _e9136)) * _e10167);
                    let _e10268 = (((((((vec4<f32>(_e9278.x, _e9278.y, _e9278.z, _e9182) + vec4<f32>(_e9419.x, _e9419.y, _e9419.z, _e9323)) + vec4<f32>(_e9561.x, _e9561.y, _e9561.z, _e9465)) + vec4<f32>(_e9702.x, _e9702.y, _e9702.z, _e9606)) + vec4<f32>(_e9843.x, _e9843.y, _e9843.z, _e9747)) + vec4<f32>(_e9983.x, _e9983.y, _e9983.z, _e9887)) + vec4<f32>(_e10123.x, _e10123.y, _e10123.z, _e10027)) + vec4<f32>(_e10263.x, _e10263.y, _e10263.z, _e10167));
                    phi_31247_ = _e9013;
                    if (_e10268.w > 0.00001f) {
                        phi_31247_ = mix(_e9013, ((max(_e10268.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e10268.w)) * _e9082.z), vec3(_e9070));
                    }
                    let _e10280 = phi_31247_;
                    phi_31246_ = _e10280;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10282 = phi_31246_;
                    phi_30944_ = _e10282;
                    phi_30943_ = (_e9015 + 1i);
                }
            }
            let _e10785 = local_125;
            phi_30945_ = _e10785;
        }
        let _e10285 = phi_30945_;
        phi_30980_ = (_e10285 * _e2916);
    }
    let _e10288 = phi_30980_;
    let _e10291 = global.member_33[3u];
    phi_30981_ = _e10288;
    if (_e10291 > 0.5f) {
        phi_30981_ = (_e10288 / (vec3<f32>(1f, 1f, 1f) + _e10288));
    }
    let _e10296 = phi_30981_;
    global_36 = vec4<f32>(_e10296.x, _e10296.y, _e10296.z, (((_e536 * _e539) * _e526.w) * _e547));
    let _e10301 = global_38;
    let _e10302 = global_39;
    switch bitcast<i32>(0u) {
        default: {
            if (_e10302.w <= 0f) {
                phi_30982_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_30982_ = (((_e10302.xy / vec2(_e10302.w)) - (_e10301.xy / vec2(_e10301.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e10316 = phi_30982_;
    global_37 = _e10316;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @builtin(front_facing) param_2: bool, @location(0) param_3: vec3<f32>, @location(8) param_4: vec4<f32>, @location(4) param_5: vec3<f32>, @location(11) param_6: vec3<f32>, @location(12) param_7: vec3<f32>, @location(13) param_8: vec3<f32>, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(9) param_11: vec4<f32>, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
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
    global_32 = param_12;
    global_34 = param_13;
    global_38 = param_14;
    global_39 = param_15;
    function_();
    let _e34 = global_36;
    let _e35 = global_37;
    return FragmentOutput(_e34, _e35);
}
