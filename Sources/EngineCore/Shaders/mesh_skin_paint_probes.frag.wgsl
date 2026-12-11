// Generated from mesh_skin_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: cc3e1d6e7635a6fa
// glsl-fnv1a64: 3e99cbfaaa810ad9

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

struct type_64 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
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
@group(3) @binding(0) 
var<uniform> global_24: type_64;
var<private> global_25: bool;
var<private> global_26: vec2<f32>;
@group(2) @binding(9) 
var global_27: texture_2d<f32>;
var<private> global_28: vec4<f32>;
var<private> global_29: vec4<f32>;
@group(2) @binding(12) 
var global_30: texture_2d<f32>;
var<private> global_31: vec4<f32>;
@group(2) @binding(10) 
var global_32: texture_2d<f32>;
var<private> global_33: vec4<f32>;
@group(2) @binding(13) 
var global_34: texture_2d<f32>;
var<private> global_35: vec4<f32>;
var<private> global_36: vec2<f32>;
var<private> global_37: vec4<f32>;
var<private> global_38: vec4<f32>;

fn function_() {
    var local: array<vec3<f32>, 2>;
    var local_1: array<vec3<f32>, 2>;
    var local_2: array<vec3<f32>, 2>;
    var local_3: array<vec3<f32>, 2>;
    var local_4: array<f32, 9>;
    var local_5: array<vec3<i32>, 6>;
    var local_6: array<vec3<i32>, 6>;
    var local_7: array<vec4<i32>, 6>;
    var local_8: array<vec4<i32>, 6>;
    var local_9: array<f32, 9>;
    var local_10: array<vec2<f32>, 3>;
    var local_11: array<vec2<f32>, 3>;
    var local_12: array<vec2<f32>, 3>;
    var local_13: array<vec2<f32>, 3>;
    var local_14: array<vec3<f32>, 6>;
    var local_15: array<vec3<f32>, 6>;
    var local_16: array<vec2<f32>, 3>;
    var local_17: array<vec2<f32>, 3>;
    var local_18: array<vec2<f32>, 3>;
    var local_19: array<vec2<f32>, 3>;
    var local_20: array<vec3<f32>, 6>;
    var local_21: array<vec3<f32>, 6>;
    var local_22: array<f32, 4>;
    var local_23: array<f32, 4>;
    var local_24: array<vec2<f32>, 3>;
    var local_25: array<vec2<f32>, 3>;
    var local_26: array<vec2<f32>, 3>;
    var local_27: array<vec2<f32>, 3>;
    var local_28: array<vec3<f32>, 6>;
    var local_29: array<vec3<f32>, 6>;
    var local_30: array<vec2<f32>, 3>;
    var local_31: array<vec2<f32>, 3>;
    var local_32: array<vec2<f32>, 3>;
    var local_33: array<vec2<f32>, 3>;
    var local_34: array<f32, 4>;
    var local_35: array<f32, 4>;
    var local_36: array<f32, 9>;
    var local_37: array<vec2<f32>, 3>;
    var local_38: array<vec2<f32>, 3>;
    var local_39: array<vec2<f32>, 3>;
    var local_40: array<vec2<f32>, 3>;
    var local_41: array<vec3<f32>, 6>;
    var local_42: array<vec3<f32>, 6>;
    var local_43: array<f32, 9>;
    var local_44: array<f32, 9>;
    var local_45: array<vec2<f32>, 3>;
    var local_46: array<vec2<f32>, 3>;
    var local_47: array<vec2<f32>, 3>;
    var local_48: array<vec2<f32>, 3>;
    var local_49: array<vec3<f32>, 4>;
    var local_50: array<vec3<f32>, 4>;
    var phi_40082_: vec2<f32>;
    var phi_40083_: vec2<f32>;
    var phi_40084_: vec2<f32>;
    var phi_40085_: vec2<f32>;
    var phi_40086_: vec2<f32>;
    var phi_40087_: vec2<f32>;
    var phi_40088_: vec2<f32>;
    var phi_40089_: vec2<f32>;
    var phi_40090_: vec2<f32>;
    var phi_40091_: vec4<f32>;
    var phi_40092_: vec4<f32>;
    var phi_40093_: vec4<f32>;
    var phi_40264_: vec4<f32>;
    var phi_40242_: vec2<f32>;
    var phi_40215_: vec4<f32>;
    var phi_40195_: vec2<f32>;
    var phi_40170_: vec4<f32>;
    var phi_40151_: vec2<f32>;
    var phi_40132_: vec3<f32>;
    var phi_40112_: vec3<f32>;
    var phi_40094_: vec4<f32>;
    var phi_40097_: vec3<f32>;
    var phi_40095_: f32;
    var local_51: vec3<f32>;
    var phi_41132_: vec2<f32>;
    var phi_41058_: f32;
    var phi_40469_: vec3<f32>;
    var phi_40100_: vec3<f32>;
    var phi_40127_: vec3<f32>;
    var phi_40941_: vec4<f32>;
    var phi_40109_: vec3<f32>;
    var phi_40101_: vec3<f32>;
    var phi_40182_: vec2<f32>;
    var phi_40183_: vec3<f32>;
    var phi_40233_: vec3<f32>;
    var phi_40226_: vec2<f32>;
    var phi_40227_: vec3<f32>;
    var phi_40282_: vec3<f32>;
    var phi_40275_: vec2<f32>;
    var phi_40276_: vec3<f32>;
    var phi_40283_: vec3<f32>;
    var phi_40103_: vec2<f32>;
    var phi_40104_: vec3<f32>;
    var phi_40289_: vec3<f32>;
    var phi_40288_: vec3<f32>;
    var phi_40287_: vec3<f32>;
    var phi_40284_: f32;
    var phi_7111_: bool;
    var phi_40399_: vec3<f32>;
    var phi_40290_: i32;
    var phi_9437_: bool;
    var local_52: i32;
    var local_53: i32;
    var phi_40292_: f32;
    var local_54: i32;
    var local_55: i32;
    var phi_9627_: bool;
    var phi_9634_: bool;
    var phi_9641_: bool;
    var local_56: i32;
    var local_57: i32;
    var local_58: i32;
    var local_59: f32;
    var phi_40309_: vec2<f32>;
    var phi_40307_: f32;
    var phi_40306_: f32;
    var phi_40305_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_40297_: f32;
    var phi_40294_: i32;
    var phi_40303_: f32;
    var phi_40300_: i32;
    var local_62: f32;
    var phi_40304_: f32;
    var phi_40308_: f32;
    var phi_40310_: f32;
    var local_63: i32;
    var local_64: i32;
    var local_65: i32;
    var local_66: bool;
    var phi_40321_: f32;
    var phi_10113_: bool;
    var phi_10120_: bool;
    var phi_10127_: bool;
    var local_67: f32;
    var phi_40339_: vec2<f32>;
    var phi_40337_: f32;
    var phi_40336_: f32;
    var phi_40335_: i32;
    var local_68: f32;
    var local_69: f32;
    var phi_40327_: f32;
    var phi_40324_: i32;
    var phi_40333_: f32;
    var phi_40330_: i32;
    var local_70: f32;
    var phi_40334_: f32;
    var phi_40338_: f32;
    var phi_40340_: f32;
    var phi_40366_: f32;
    var phi_40363_: vec3<f32>;
    var phi_40365_: f32;
    var phi_40362_: vec3<f32>;
    var phi_40368_: vec3<f32>;
    var phi_40367_: f32;
    var local_71: f32;
    var local_72: f32;
    var phi_40428_: f32;
    var phi_40427_: f32;
    var phi_40426_: f32;
    var phi_40425_: i32;
    var phi_40435_: f32;
    var phi_40443_: f32;
    var phi_40439_: f32;
    var phi_40434_: f32;
    var phi_40430_: i32;
    var phi_43487_: f32;
    var phi_10616_: bool;
    var phi_10624_: bool;
    var local_73: f32;
    var phi_43491_: f32;
    var phi_43499_: f32;
    var phi_43498_: f32;
    var phi_43496_: f32;
    var phi_43488_: f32;
    var local_74: f32;
    var local_75: f32;
    var local_76: f32;
    var local_77: f32;
    var phi_40429_: f32;
    var phi_40448_: f32;
    var phi_41242_: f32;
    var phi_41241_: f32;
    var phi_41198_: vec3<f32>;
    var phi_40781_: vec4<f32>;
    var phi_40885_: vec4<f32>;
    var phi_40886_: vec4<f32>;
    var phi_40887_: vec4<f32>;
    var phi_40888_: f32;
    var phi_40913_: vec4<f32>;
    var phi_40925_: vec4<f32>;
    var phi_40926_: vec4<f32>;
    var phi_40927_: vec4<f32>;
    var phi_40995_: f32;
    var phi_41256_: f32;
    var phi_42357_: vec3<f32>;
    var phi_42356_: i32;
    var local_78: vec3<f32>;
    var phi_42358_: vec3<f32>;
    var phi_42368_: vec3<f32>;
    var phi_42367_: i32;
    var local_79: vec3<f32>;
    var phi_42369_: vec3<f32>;
    var phi_42375_: vec3<f32>;
    var phi_42374_: i32;
    var phi_43480_: f32;
    var phi_43648_: vec3<f32>;
    var phi_43647_: vec3<f32>;
    var local_80: vec3<f32>;
    var phi_42385_: vec3<f32>;
    var phi_42386_: vec3<f32>;
    var phi_42382_: u32;
    var phi_14138_: bool;
    var phi_14145_: bool;
    var phi_14152_: bool;
    var phi_14159_: bool;
    var phi_43373_: vec2<f32>;
    var phi_43371_: f32;
    var phi_43370_: f32;
    var phi_43369_: i32;
    var local_81: f32;
    var local_82: f32;
    var phi_43361_: f32;
    var phi_43358_: i32;
    var phi_43367_: f32;
    var phi_43364_: i32;
    var local_83: f32;
    var phi_43368_: f32;
    var phi_43372_: f32;
    var phi_14231_: bool;
    var phi_43341_: i32;
    var phi_43340_: i32;
    var phi_43338_: f32;
    var phi_43357_: vec2<f32>;
    var phi_43355_: f32;
    var phi_43354_: f32;
    var phi_43353_: i32;
    var local_84: f32;
    var local_85: f32;
    var phi_43345_: f32;
    var phi_43342_: i32;
    var phi_43351_: f32;
    var phi_43348_: i32;
    var local_86: f32;
    var phi_43352_: f32;
    var phi_43356_: f32;
    var phi_43374_: f32;
    var phi_43437_: vec3<f32>;
    var phi_42384_: vec3<f32>;
    var phi_41025_: vec4<f32>;
    var phi_41039_: vec4<f32>;
    var phi_41040_: vec4<f32>;
    var phi_41041_: vec4<f32>;
    var phi_41258_: f32;
    var phi_41257_: f32;
    var phi_42023_: vec2<f32>;
    var phi_42024_: vec3<f32>;
    var phi_42025_: vec3<f32>;
    var phi_42026_: vec3<f32>;
    var phi_42030_: vec3<f32>;
    var phi_42029_: vec3<f32>;
    var phi_42028_: vec3<f32>;
    var local_87: vec3<f32>;
    var phi_15343_: bool;
    var local_88: vec3<f32>;
    var local_89: vec3<f32>;
    var local_90: vec3<f32>;
    var phi_42034_: vec2<f32>;
    var phi_42041_: f32;
    var phi_42039_: f32;
    var phi_42035_: vec3<f32>;
    var phi_42044_: vec3<f32>;
    var phi_42043_: i32;
    var local_91: vec3<f32>;
    var phi_42045_: i32;
    var phi_42046_: i32;
    var phi_42052_: i32;
    var phi_42053_: i32;
    var phi_42069_: vec3<f32>;
    var phi_42059_: vec3<f32>;
    var phi_42067_: vec3<f32>;
    var phi_42066_: i32;
    var phi_42351_: f32;
    var phi_43626_: vec3<f32>;
    var phi_43625_: vec3<f32>;
    var phi_42160_: vec3<f32>;
    var phi_42138_: vec3<f32>;
    var phi_42072_: f32;
    var phi_42071_: i32;
    var phi_42073_: f32;
    var phi_42074_: vec3<f32>;
    var phi_42075_: vec3<f32>;
    var phi_42076_: i32;
    var phi_42077_: i32;
    var phi_42083_: vec2<u32>;
    var phi_42085_: vec2<u32>;
    var phi_42088_: vec2<u32>;
    var phi_42089_: vec2<u32>;
    var phi_42090_: i32;
    var phi_42091_: i32;
    var phi_42097_: vec2<u32>;
    var phi_42099_: vec2<u32>;
    var phi_42102_: vec2<u32>;
    var phi_42103_: vec2<u32>;
    var phi_43631_: vec3<f32>;
    var phi_43630_: f32;
    var local_92: f32;
    var local_93: vec3<f32>;
    var phi_42181_: vec3<f32>;
    var phi_42254_: vec3<f32>;
    var phi_42217_: vec3<f32>;
    var phi_42213_: u32;
    var phi_42253_: vec3<f32>;
    var phi_42216_: vec3<f32>;
    var phi_42214_: vec2<f32>;
    var phi_41259_: vec3<f32>;
    var phi_22990_: bool;
    var phi_41260_: f32;
    var phi_41261_: f32;
    var phi_41262_: i32;
    var phi_41268_: vec3<f32>;
    var phi_41270_: vec3<f32>;
    var phi_41272_: vec3<f32>;
    var phi_41274_: vec3<f32>;
    var phi_41273_: i32;
    var local_94: vec3<f32>;
    var phi_41275_: vec3<f32>;
    var phi_41281_: f32;
    var phi_41282_: vec3<f32>;
    var phi_23119_: bool;
    var phi_23125_: bool;
    var phi_41287_: i32;
    var phi_24810_: bool;
    var local_95: i32;
    var local_96: i32;
    var local_97: i32;
    var phi_24999_: bool;
    var phi_25006_: bool;
    var phi_25013_: bool;
    var local_98: i32;
    var local_99: i32;
    var phi_41289_: f32;
    var local_100: f32;
    var phi_41305_: vec2<f32>;
    var phi_41303_: f32;
    var phi_41302_: f32;
    var phi_41301_: i32;
    var local_101: f32;
    var local_102: f32;
    var phi_41293_: f32;
    var phi_41290_: i32;
    var phi_41299_: f32;
    var phi_41296_: i32;
    var local_103: f32;
    var phi_41300_: f32;
    var phi_41304_: f32;
    var phi_41306_: f32;
    var phi_41309_: vec3<f32>;
    var phi_41308_: vec3<f32>;
    var phi_41307_: i32;
    var local_104: mat4x4<f32>;
    var phi_25528_: bool;
    var phi_25535_: bool;
    var phi_25542_: bool;
    var local_105: i32;
    var local_106: i32;
    var local_107: mat4x4<f32>;
    var local_108: mat4x4<f32>;
    var local_109: mat4x4<f32>;
    var phi_41322_: f32;
    var local_110: f32;
    var phi_41338_: vec2<f32>;
    var phi_41336_: f32;
    var phi_41335_: f32;
    var phi_41334_: i32;
    var local_111: f32;
    var local_112: f32;
    var phi_41326_: f32;
    var phi_41323_: i32;
    var phi_41332_: f32;
    var phi_41329_: i32;
    var local_113: f32;
    var phi_41333_: f32;
    var phi_41337_: f32;
    var phi_41339_: f32;
    var phi_41362_: vec3<f32>;
    var phi_41363_: vec3<f32>;
    var phi_41582_: vec3<f32>;
    var phi_41647_: vec3<f32>;
    var phi_41583_: vec3<f32>;
    var phi_41395_: u32;
    var phi_26287_: bool;
    var phi_26294_: bool;
    var phi_26301_: bool;
    var phi_26308_: bool;
    var phi_41709_: vec2<f32>;
    var phi_41707_: f32;
    var phi_41706_: f32;
    var phi_41705_: i32;
    var local_114: f32;
    var local_115: f32;
    var phi_41697_: f32;
    var phi_41694_: i32;
    var phi_41703_: f32;
    var phi_41700_: i32;
    var local_116: f32;
    var phi_41704_: f32;
    var phi_41708_: f32;
    var phi_26380_: bool;
    var phi_41677_: i32;
    var phi_41676_: i32;
    var phi_41674_: f32;
    var phi_41693_: vec2<f32>;
    var phi_41691_: f32;
    var phi_41690_: f32;
    var phi_41689_: i32;
    var local_117: f32;
    var local_118: f32;
    var phi_41681_: f32;
    var phi_41678_: i32;
    var phi_41687_: f32;
    var phi_41684_: i32;
    var local_119: f32;
    var phi_41688_: f32;
    var phi_41692_: f32;
    var phi_41710_: f32;
    var phi_41711_: f32;
    var phi_41713_: vec3<f32>;
    var phi_41712_: i32;
    var local_120: vec3<f32>;
    var phi_41714_: vec3<f32>;
    var phi_41761_: f32;
    var phi_41762_: vec3<f32>;
    var phi_23237_: bool;
    var phi_27754_: bool;
    var phi_27761_: bool;
    var phi_27768_: bool;
    var phi_27775_: bool;
    var phi_41823_: vec2<f32>;
    var phi_41821_: f32;
    var phi_41820_: f32;
    var phi_41819_: i32;
    var local_121: f32;
    var local_122: f32;
    var phi_41811_: f32;
    var phi_41808_: i32;
    var phi_41817_: f32;
    var phi_41814_: i32;
    var local_123: f32;
    var phi_41818_: f32;
    var phi_41822_: f32;
    var phi_27847_: bool;
    var phi_41791_: i32;
    var phi_41790_: i32;
    var phi_41788_: f32;
    var phi_41807_: vec2<f32>;
    var phi_41805_: f32;
    var phi_41804_: f32;
    var phi_41803_: i32;
    var local_124: f32;
    var local_125: f32;
    var phi_41795_: f32;
    var phi_41792_: i32;
    var phi_41801_: f32;
    var phi_41798_: i32;
    var local_126: f32;
    var phi_41802_: f32;
    var phi_41806_: f32;
    var phi_41824_: f32;
    var phi_41827_: vec3<f32>;
    var phi_41826_: vec3<f32>;
    var phi_41825_: i32;
    var local_127: bool;
    var phi_28817_: bool;
    var phi_28824_: bool;
    var phi_28831_: bool;
    var phi_28838_: bool;
    var phi_41863_: vec2<f32>;
    var phi_41861_: f32;
    var phi_41860_: f32;
    var phi_41859_: i32;
    var local_128: f32;
    var local_129: f32;
    var phi_41851_: f32;
    var phi_41848_: i32;
    var phi_41857_: f32;
    var phi_41854_: i32;
    var local_130: f32;
    var phi_41858_: f32;
    var phi_41862_: f32;
    var local_131: u32;
    var phi_28910_: bool;
    var phi_41831_: i32;
    var phi_41830_: i32;
    var phi_41828_: f32;
    var phi_41847_: vec2<f32>;
    var phi_41845_: f32;
    var phi_41844_: f32;
    var phi_41843_: i32;
    var local_132: f32;
    var local_133: f32;
    var phi_41835_: f32;
    var phi_41832_: i32;
    var phi_41841_: f32;
    var phi_41838_: i32;
    var local_134: f32;
    var phi_41842_: f32;
    var phi_41846_: f32;
    var phi_41864_: f32;
    var phi_41905_: vec3<f32>;
    var phi_41906_: vec3<f32>;
    var phi_43567_: vec3<f32>;
    var phi_41616_: vec3<f32>;
    var phi_41581_: vec3<f32>;
    var phi_41431_: vec3<f32>;
    var phi_41430_: i32;
    var local_135: vec3<f32>;
    var phi_41432_: i32;
    var phi_41433_: i32;
    var phi_41439_: i32;
    var phi_41440_: i32;
    var phi_41456_: vec3<f32>;
    var phi_41446_: vec3<f32>;
    var phi_41454_: vec3<f32>;
    var phi_41453_: i32;
    var phi_41669_: f32;
    var phi_43561_: vec3<f32>;
    var phi_43560_: vec3<f32>;
    var phi_41547_: vec3<f32>;
    var phi_41525_: vec3<f32>;
    var phi_41459_: f32;
    var phi_41458_: i32;
    var phi_41460_: f32;
    var phi_41461_: vec3<f32>;
    var phi_41462_: vec3<f32>;
    var phi_41463_: i32;
    var phi_41464_: i32;
    var phi_41470_: vec2<u32>;
    var phi_41472_: vec2<u32>;
    var phi_41475_: vec2<u32>;
    var phi_41476_: vec2<u32>;
    var phi_41477_: i32;
    var phi_41478_: i32;
    var phi_41484_: vec2<u32>;
    var phi_41486_: vec2<u32>;
    var phi_41489_: vec2<u32>;
    var phi_41490_: vec2<u32>;
    var phi_43566_: vec3<f32>;
    var phi_43565_: f32;
    var local_136: f32;
    var local_137: vec3<f32>;
    var phi_41568_: vec3<f32>;
    var phi_41569_: vec2<f32>;
    var phi_43024_: vec3<f32>;
    var phi_42387_: vec3<f32>;
    var phi_43015_: vec3<f32>;
    var phi_42383_: vec3<f32>;
    var phi_42589_: f32;
    var phi_42592_: f32;
    var phi_42797_: vec3<f32>;
    var phi_42796_: i32;
    var local_138: vec3<f32>;
    var phi_42798_: vec3<f32>;
    var phi_42802_: vec3<f32>;
    var phi_42801_: i32;
    var phi_43333_: f32;
    var phi_43662_: vec3<f32>;
    var phi_43661_: vec3<f32>;
    var phi_42803_: vec3<f32>;
    var phi_43010_: vec3<f32>;
    var phi_43039_: vec3<f32>;
    var phi_7690_: bool;
    var phi_43040_: f32;
    var phi_43332_: vec2<f32>;
    var local_139: vec2<f32>;
    var local_140: f32;
    var local_141: f32;
    var local_142: f32;
    var local_143: f32;
    var local_144: f32;
    var local_145: f32;
    var local_146: vec3<f32>;
    var local_147: f32;
    var local_148: f32;
    var local_149: vec3<f32>;
    var local_150: vec3<f32>;
    var local_151: vec3<f32>;
    var local_152: vec3<f32>;
    var local_153: f32;
    var local_154: vec3<f32>;
    var local_155: vec3<f32>;
    var local_156: f32;
    var local_157: vec3<f32>;
    var local_158: vec3<f32>;
    var local_159: vec3<f32>;
    var local_160: f32;
    var local_161: f32;
    var local_162: f32;
    var local_163: f32;
    var local_164: vec3<f32>;
    var local_165: vec3<f32>;
    var local_166: f32;
    var local_167: f32;
    var local_168: vec3<f32>;
    var local_169: vec3<f32>;
    var local_170: vec3<f32>;
    var local_171: vec3<f32>;
    var local_172: vec3<f32>;

    let _e439 = global_10.member_2;
    let _e441 = global_26;
    let _e445 = global_10.member_2[2u];
    let _e448 = global_10.member_3;
    let _e453 = global_10.member_3[2u];
    let _e455 = vec2<f32>((dot(_e439.xy, _e441) + _e445), (dot(_e448.xy, _e441) + _e453));
    let _e458 = global_10.member_7[0u];
    let _e459 = (_e458 > 0f);
    if _e459 {
        let _e462 = global_10.member_7[1u];
        let _e463 = global_14;
        let _e464 = global_15;
        let _e465 = global_16;
        let _e468 = global_11;
        let _e471 = normalize((transpose(mat3x3<f32>(_e463, _e464, _e465)) * normalize(_e468)));
        let _e474 = max((abs(_e471) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e475 = (_e474 * _e474);
        let _e483 = (_e475 / vec3(max(((_e475.x + _e475.y) + _e475.z), 0.00000001f)));
        let _e484 = global_13;
        let _e485 = (_e484 * _e458);
        let _e486 = dpdx(_e484);
        let _e487 = (_e486 * _e458);
        let _e488 = dpdy(_e484);
        let _e489 = (_e488 * _e458);
        let _e491 = global_10.member_7;
        let _e492 = _e491.zw;
        let _e495 = ((_e462 > 0.5f) && (_e462 < 1.5f));
        if _e495 {
            phi_40082_ = _e485.yz;
        } else {
            phi_40082_ = vec2<f32>(_e485.z, -(_e485.y));
        }
        let _e502 = phi_40082_;
        let _e503 = (_e502 + _e492);
        let _e504 = (_e462 > 1.5f);
        if _e504 {
            phi_40083_ = _e485.zx;
        } else {
            phi_40083_ = _e485.xz;
        }
        let _e508 = phi_40083_;
        let _e509 = (_e508 + _e492);
        if _e495 {
            phi_40084_ = _e485.yx;
        } else {
            phi_40084_ = vec2<f32>(_e485.x, -(_e485.y));
        }
        let _e516 = phi_40084_;
        let _e517 = (_e516 + _e492);
        if _e495 {
            phi_40085_ = _e487.yz;
        } else {
            phi_40085_ = vec2<f32>(_e487.z, -(_e487.y));
        }
        let _e524 = phi_40085_;
        if _e495 {
            phi_40086_ = _e489.yz;
        } else {
            phi_40086_ = vec2<f32>(_e489.z, -(_e489.y));
        }
        let _e531 = phi_40086_;
        let _e536 = vec4<f32>(_e524.x, _e524.y, _e531.x, _e531.y);
        if _e504 {
            phi_40087_ = _e487.zx;
        } else {
            phi_40087_ = _e487.xz;
        }
        let _e540 = phi_40087_;
        if _e504 {
            phi_40088_ = _e489.zx;
        } else {
            phi_40088_ = _e489.xz;
        }
        let _e544 = phi_40088_;
        let _e549 = vec4<f32>(_e540.x, _e540.y, _e544.x, _e544.y);
        if _e495 {
            phi_40089_ = _e487.yx;
        } else {
            phi_40089_ = vec2<f32>(_e487.x, -(_e487.y));
        }
        let _e556 = phi_40089_;
        if _e495 {
            phi_40090_ = _e489.yx;
        } else {
            phi_40090_ = vec2<f32>(_e489.x, -(_e489.y));
        }
        let _e563 = phi_40090_;
        let _e568 = vec4<f32>(_e556.x, _e556.y, _e563.x, _e563.y);
        phi_40091_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e483.x > 0f) {
            let _e573 = textureSampleGrad(global_27, global_7, _e503, _e536.xy, _e536.zw);
            phi_40091_ = (_e573 * _e483.x);
        }
        let _e576 = phi_40091_;
        phi_40092_ = _e576;
        if (_e483.y > 0f) {
            let _e581 = textureSampleGrad(global_27, global_7, _e509, _e549.xy, _e549.zw);
            phi_40092_ = (_e576 + (_e581 * _e483.y));
        }
        let _e585 = phi_40092_;
        phi_40093_ = _e585;
        if (_e483.z > 0f) {
            let _e590 = textureSampleGrad(global_27, global_7, _e517, _e568.xy, _e568.zw);
            phi_40093_ = (_e585 + (_e590 * _e483.z));
        }
        let _e594 = phi_40093_;
        phi_40264_ = _e568;
        phi_40242_ = _e517;
        phi_40215_ = _e549;
        phi_40195_ = _e509;
        phi_40170_ = _e536;
        phi_40151_ = _e503;
        phi_40132_ = _e483;
        phi_40112_ = _e471;
        phi_40094_ = _e594;
    } else {
        let _e595 = textureSample(global_27, global_7, _e455);
        phi_40264_ = vec4<f32>();
        phi_40242_ = vec2<f32>();
        phi_40215_ = vec4<f32>();
        phi_40195_ = vec2<f32>();
        phi_40170_ = vec4<f32>();
        phi_40151_ = vec2<f32>();
        phi_40132_ = vec3<f32>();
        phi_40112_ = vec3<f32>();
        phi_40094_ = _e595;
    }
    let _e597 = phi_40264_;
    let _e599 = phi_40242_;
    let _e601 = phi_40215_;
    let _e603 = phi_40195_;
    let _e605 = phi_40170_;
    let _e607 = phi_40151_;
    let _e609 = phi_40132_;
    let _e611 = phi_40112_;
    let _e613 = phi_40094_;
    let _e614 = global_28;
    let _e615 = _e614.xyz;
    let _e617 = global_10.member;
    let _e620 = _e613.xyz;
    let _e623 = global_28[3u];
    let _e626 = global_10.member[3u];
    let _e630 = global_29;
    let _e632 = (((_e615 * _e617.xyz) * _e620) * _e630.xyz);
    let _e634 = global_29[3u];
    let _e638 = global_10.member_1[0u];
    phi_40097_ = _e632;
    if (_e638 > 0.5f) {
        let _e640 = global_19;
        let _e643 = floor((_e640.xz * vec2<f32>(0.5f, 0.5f)));
        let _e647 = abs((_e643.x + _e643.y));
        phi_40097_ = (_e632 * select(0.75f, 1f, ((_e647 - (floor((_e647 / 2f)) * 2f)) < 0.5f)));
    }
    let _e656 = phi_40097_;
    let _e659 = global_10.member_3[3u];
    phi_41132_ = vec2<f32>(0f, 0f);
    phi_41058_ = 0f;
    phi_40469_ = _e656;
    if (_e659 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e664 = global_10.member_2[3u];
                let _e666 = vec4<f32>(_e664, _e659, 0f, 0f).xyy;
                let _e668 = floor((_e666 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e670 = (_e666 - (_e668 * 65536f));
                let _e672 = floor((_e670 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e674 = (_e670 - (_e672 * 256f));
                let _e686 = (_e668.y - 128f);
                let _e693 = (floor((_e686 * 0.03125f)) * 0.33333334f);
                let _e697 = global_11;
                let _e698 = normalize(_e697);
                let _e699 = global_12;
                let _e700 = _e699.xyz;
                let _e701 = dot(_e698, _e700);
                let _e707 = ((_e701 / max(length((_e700 - (_e698 * _e701))), 0.000001f)) * 25.5f);
                local_51 = ((vec3<f32>(_e674.x, _e672.x, _e668.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_139 = (vec2<f32>(_e674.y, _e672.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e707) < -2f) {
                    phi_40095_ = 0f;
                    break;
                }
                let _e710 = global_13;
                let _e711 = (_e710 * (4f * exp2(((_e686 - (floor((_e686 / 32f)) * 32f)) * 0.33333334f))));
                let _e712 = floor(_e711);
                let _e713 = (_e711 - _e712);
                let _e717 = ((_e713 * _e713) * (vec3<f32>(3f, 3f, 3f) - (_e713 * 2f)));
                let _e719 = bitcast<vec3<u32>>(vec3<i32>(_e712));
                let _e728 = ((((_e719.x * 1597334677u) ^ (_e719.y * 3812015801u)) ^ (_e719.z * 2798796415u)) * 1597334677u);
                let _e737 = bitcast<vec3<u32>>(vec3<i32>((_e712 + vec3<f32>(1f, 0f, 0f))));
                let _e746 = ((((_e737.x * 1597334677u) ^ (_e737.y * 3812015801u)) ^ (_e737.z * 2798796415u)) * 1597334677u);
                let _e757 = bitcast<vec3<u32>>(vec3<i32>((_e712 + vec3<f32>(0f, 1f, 0f))));
                let _e766 = ((((_e757.x * 1597334677u) ^ (_e757.y * 3812015801u)) ^ (_e757.z * 2798796415u)) * 1597334677u);
                let _e775 = bitcast<vec3<u32>>(vec3<i32>((_e712 + vec3<f32>(1f, 1f, 0f))));
                let _e784 = ((((_e775.x * 1597334677u) ^ (_e775.y * 3812015801u)) ^ (_e775.z * 2798796415u)) * 1597334677u);
                let _e796 = bitcast<vec3<u32>>(vec3<i32>((_e712 + vec3<f32>(0f, 0f, 1f))));
                let _e805 = ((((_e796.x * 1597334677u) ^ (_e796.y * 3812015801u)) ^ (_e796.z * 2798796415u)) * 1597334677u);
                let _e814 = bitcast<vec3<u32>>(vec3<i32>((_e712 + vec3<f32>(1f, 0f, 1f))));
                let _e823 = ((((_e814.x * 1597334677u) ^ (_e814.y * 3812015801u)) ^ (_e814.z * 2798796415u)) * 1597334677u);
                let _e833 = bitcast<vec3<u32>>(vec3<i32>((_e712 + vec3<f32>(0f, 1f, 1f))));
                let _e842 = ((((_e833.x * 1597334677u) ^ (_e833.y * 3812015801u)) ^ (_e833.z * 2798796415u)) * 1597334677u);
                let _e851 = bitcast<vec3<u32>>(vec3<i32>((_e712 + vec3<f32>(1f, 1f, 1f))));
                let _e860 = ((((_e851.x * 1597334677u) ^ (_e851.y * 3812015801u)) ^ (_e851.z * 2798796415u)) * 1597334677u);
                let _e873 = ((_e711 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e874 = floor(_e873);
                let _e875 = (_e873 - _e874);
                let _e879 = ((_e875 * _e875) * (vec3<f32>(3f, 3f, 3f) - (_e875 * 2f)));
                let _e881 = bitcast<vec3<u32>>(vec3<i32>(_e874));
                let _e890 = ((((_e881.x * 1597334677u) ^ (_e881.y * 3812015801u)) ^ (_e881.z * 2798796415u)) * 1597334677u);
                let _e899 = bitcast<vec3<u32>>(vec3<i32>((_e874 + vec3<f32>(1f, 0f, 0f))));
                let _e908 = ((((_e899.x * 1597334677u) ^ (_e899.y * 3812015801u)) ^ (_e899.z * 2798796415u)) * 1597334677u);
                let _e919 = bitcast<vec3<u32>>(vec3<i32>((_e874 + vec3<f32>(0f, 1f, 0f))));
                let _e928 = ((((_e919.x * 1597334677u) ^ (_e919.y * 3812015801u)) ^ (_e919.z * 2798796415u)) * 1597334677u);
                let _e937 = bitcast<vec3<u32>>(vec3<i32>((_e874 + vec3<f32>(1f, 1f, 0f))));
                let _e946 = ((((_e937.x * 1597334677u) ^ (_e937.y * 3812015801u)) ^ (_e937.z * 2798796415u)) * 1597334677u);
                let _e958 = bitcast<vec3<u32>>(vec3<i32>((_e874 + vec3<f32>(0f, 0f, 1f))));
                let _e967 = ((((_e958.x * 1597334677u) ^ (_e958.y * 3812015801u)) ^ (_e958.z * 2798796415u)) * 1597334677u);
                let _e976 = bitcast<vec3<u32>>(vec3<i32>((_e874 + vec3<f32>(1f, 0f, 1f))));
                let _e985 = ((((_e976.x * 1597334677u) ^ (_e976.y * 3812015801u)) ^ (_e976.z * 2798796415u)) * 1597334677u);
                let _e995 = bitcast<vec3<u32>>(vec3<i32>((_e874 + vec3<f32>(0f, 1f, 1f))));
                let _e1004 = ((((_e995.x * 1597334677u) ^ (_e995.y * 3812015801u)) ^ (_e995.z * 2798796415u)) * 1597334677u);
                let _e1013 = bitcast<vec3<u32>>(vec3<i32>((_e874 + vec3<f32>(1f, 1f, 1f))));
                let _e1022 = ((((_e1013.x * 1597334677u) ^ (_e1013.y * 3812015801u)) ^ (_e1013.z * 2798796415u)) * 1597334677u);
                let _e1035 = mix(0.45f, 0.05f, _e693);
                phi_40095_ = smoothstep(-(_e1035), _e1035, ((_e707 + -24.45f) + ((((mix(mix(mix((f32(((_e728 ^ (_e728 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e746 ^ (_e746 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e717.x), mix((f32(((_e766 ^ (_e766 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e784 ^ (_e784 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e717.x), _e717.y), mix(mix((f32(((_e805 ^ (_e805 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e823 ^ (_e823 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e717.x), mix((f32(((_e842 ^ (_e842 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e860 ^ (_e860 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e717.x), _e717.y), _e717.z) * 0.65f) + (mix(mix(mix((f32(((_e890 ^ (_e890 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e908 ^ (_e908 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e879.x), mix((f32(((_e928 ^ (_e928 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e946 ^ (_e946 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e879.x), _e879.y), mix(mix((f32(((_e967 ^ (_e967 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e985 ^ (_e985 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e879.x), mix((f32(((_e1004 ^ (_e1004 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1022 ^ (_e1022 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e879.x), _e879.y), _e879.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e693))));
                break;
            }
        }
        let _e1044 = phi_40095_;
        let _e1046 = local_51;
        let _e15023 = local_139;
        phi_41132_ = _e15023;
        phi_41058_ = _e1044;
        phi_40469_ = mix(_e656, ((_e615 * _e1046) * mix(vec3<f32>(1f, 1f, 1f), (_e620 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1044));
    }
    let _e1054 = phi_41132_;
    let _e1056 = phi_41058_;
    let _e1058 = phi_40469_;
    let _e1059 = global_11;
    let _e1060 = normalize(_e1059);
    let _e1063 = global_10.member_6[3u];
    let _e1064 = (_e1063 < -0.5f);
    phi_40941_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_40109_ = _e611;
    phi_40101_ = _e1060;
    if _e1064 {
        let _e1065 = textureSample(global_30, global_7, _e441);
        let _e1066 = global_12;
        let _e1067 = _e1066.xyz;
        let _e1070 = (_e1067 - (_e1060 * dot(_e1060, _e1067)));
        phi_40100_ = _e1060;
        if (dot(_e1070, _e1070) > 0.000000000001f) {
            let _e1073 = normalize(_e1070);
            let _e1076 = global_12[3u];
            phi_40100_ = normalize((((_e1073 * ((_e1065.x * 2f) - 1f)) + ((cross(_e1060, _e1073) * select(1f, -1f, (_e1076 < 0f))) * ((_e1065.y * 2f) - 1f))) + (_e1060 * ((_e1065.z * 2f) - 1f))));
        }
        let _e1096 = phi_40100_;
        phi_40127_ = _e611;
        if _e459 {
            let _e1097 = global_14;
            let _e1098 = global_15;
            let _e1099 = global_16;
            phi_40127_ = normalize((transpose(mat3x3<f32>(_e1097, _e1098, _e1099)) * _e1096));
        }
        let _e1105 = phi_40127_;
        phi_40941_ = _e1065;
        phi_40109_ = _e1105;
        phi_40101_ = _e1096;
    }
    let _e1107 = phi_40941_;
    let _e1109 = phi_40109_;
    let _e1111 = phi_40101_;
    let _e1114 = global_10.member_6[1u];
    let _e1115 = (_e1114 > 0.5f);
    if (_e1115 && _e459) {
        let _e1119 = global_10.member_7[1u];
        let _e1122 = ((_e1119 > 0.5f) && (_e1119 < 1.5f));
        let _e1124 = sign((_e1109 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_40233_ = vec3<f32>(0f, 0f, 0f);
        if (_e609.x > 0f) {
            let _e1127 = vec3(_e1122);
            let _e1128 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1127);
            let _e1129 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1127);
            let _e1131 = vec3<f32>(_e1124.x, 0f, 0f);
            let _e1134 = textureSampleGrad(global_17, global_7, _e607, _e605.xy, _e605.zw);
            let _e1137 = global_10.member_6[2u];
            if (_e1137 > 0.5f) {
                if (_e1137 > 1.5f) {
                    phi_40182_ = _e1134.xw;
                } else {
                    phi_40182_ = _e1134.xy;
                }
                let _e1143 = phi_40182_;
                let _e1145 = ((_e1143 * 2f) - vec2<f32>(1f, 1f));
                phi_40183_ = vec3<f32>(_e1145.x, _e1145.y, sqrt(clamp((1f - dot(_e1145, _e1145)), 0f, 1f)));
            } else {
                phi_40183_ = ((_e1134.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1157 = phi_40183_;
            let _e1160 = global_10.member_4[2u];
            let _e1162 = (_e1157.xy * _e1160);
            let _e1167 = vec3<f32>(_e1162.x, _e1157.y, _e1157.z);
            let _e1177 = (vec3<f32>(dot(_e1109, _e1128), dot(_e1109, _e1129), dot(_e1109, _e1131)) + vec3<f32>(0f, 0f, 1f));
            let _e1178 = (vec3<f32>(_e1167.x, _e1162.y, _e1167.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1184 = (((_e1177 * dot(_e1177, _e1178)) / vec3(_e1177.z)) - _e1178);
            phi_40233_ = ((((_e1128 * _e1184.x) + (_e1129 * _e1184.y)) + (_e1131 * _e1184.z)) * _e609.x);
        }
        let _e1195 = phi_40233_;
        phi_40282_ = _e1195;
        if (_e609.y > 0f) {
            let _e1199 = vec3((_e1119 > 1.5f));
            let _e1200 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1199);
            let _e1201 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1199);
            let _e1203 = vec3<f32>(0f, _e1124.y, 0f);
            let _e1206 = textureSampleGrad(global_17, global_7, _e603, _e601.xy, _e601.zw);
            let _e1209 = global_10.member_6[2u];
            if (_e1209 > 0.5f) {
                if (_e1209 > 1.5f) {
                    phi_40226_ = _e1206.xw;
                } else {
                    phi_40226_ = _e1206.xy;
                }
                let _e1215 = phi_40226_;
                let _e1217 = ((_e1215 * 2f) - vec2<f32>(1f, 1f));
                phi_40227_ = vec3<f32>(_e1217.x, _e1217.y, sqrt(clamp((1f - dot(_e1217, _e1217)), 0f, 1f)));
            } else {
                phi_40227_ = ((_e1206.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1229 = phi_40227_;
            let _e1232 = global_10.member_4[2u];
            let _e1234 = (_e1229.xy * _e1232);
            let _e1239 = vec3<f32>(_e1234.x, _e1229.y, _e1229.z);
            let _e1249 = (vec3<f32>(dot(_e1109, _e1200), dot(_e1109, _e1201), dot(_e1109, _e1203)) + vec3<f32>(0f, 0f, 1f));
            let _e1250 = (vec3<f32>(_e1239.x, _e1234.y, _e1239.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1256 = (((_e1249 * dot(_e1249, _e1250)) / vec3(_e1249.z)) - _e1250);
            phi_40282_ = (_e1195 + ((((_e1200 * _e1256.x) + (_e1201 * _e1256.y)) + (_e1203 * _e1256.z)) * _e609.y));
        }
        let _e1268 = phi_40282_;
        phi_40283_ = _e1268;
        if (_e609.z > 0f) {
            let _e1271 = vec3(_e1122);
            let _e1272 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1271);
            let _e1273 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1271);
            let _e1275 = vec3<f32>(0f, 0f, _e1124.z);
            let _e1278 = textureSampleGrad(global_17, global_7, _e599, _e597.xy, _e597.zw);
            let _e1281 = global_10.member_6[2u];
            if (_e1281 > 0.5f) {
                if (_e1281 > 1.5f) {
                    phi_40275_ = _e1278.xw;
                } else {
                    phi_40275_ = _e1278.xy;
                }
                let _e1287 = phi_40275_;
                let _e1289 = ((_e1287 * 2f) - vec2<f32>(1f, 1f));
                phi_40276_ = vec3<f32>(_e1289.x, _e1289.y, sqrt(clamp((1f - dot(_e1289, _e1289)), 0f, 1f)));
            } else {
                phi_40276_ = ((_e1278.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1301 = phi_40276_;
            let _e1304 = global_10.member_4[2u];
            let _e1306 = (_e1301.xy * _e1304);
            let _e1311 = vec3<f32>(_e1306.x, _e1301.y, _e1301.z);
            let _e1321 = (vec3<f32>(dot(_e1109, _e1272), dot(_e1109, _e1273), dot(_e1109, _e1275)) + vec3<f32>(0f, 0f, 1f));
            let _e1322 = (vec3<f32>(_e1311.x, _e1306.y, _e1311.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1328 = (((_e1321 * dot(_e1321, _e1322)) / vec3(_e1321.z)) - _e1322);
            phi_40283_ = (_e1268 + ((((_e1272 * _e1328.x) + (_e1273 * _e1328.y)) + (_e1275 * _e1328.z)) * _e609.z));
        }
        let _e1340 = phi_40283_;
        let _e1341 = global_14;
        let _e1342 = global_15;
        let _e1343 = global_16;
        let _e1346 = cross(_e1341, _e1342);
        phi_40287_ = normalize(((mat3x3<f32>(cross(_e1342, _e1343), cross(_e1343, _e1341), _e1346) * _e1340) * select(1f, -1f, (dot(_e1346, _e1343) < 0f))));
    } else {
        phi_40288_ = _e1111;
        if _e1115 {
            let _e1354 = global_12;
            let _e1355 = _e1354.xyz;
            let _e1358 = (_e1355 - (_e1111 * dot(_e1111, _e1355)));
            phi_40289_ = _e1111;
            if (dot(_e1358, _e1358) > 0.000000000001f) {
                let _e1361 = normalize(_e1358);
                let _e1364 = global_12[3u];
                let _e1368 = textureSample(global_17, global_7, _e455);
                let _e1371 = global_10.member_6[2u];
                if (_e1371 > 0.5f) {
                    if (_e1371 > 1.5f) {
                        phi_40103_ = _e1368.xw;
                    } else {
                        phi_40103_ = _e1368.xy;
                    }
                    let _e1377 = phi_40103_;
                    let _e1379 = ((_e1377 * 2f) - vec2<f32>(1f, 1f));
                    phi_40104_ = vec3<f32>(_e1379.x, _e1379.y, sqrt(clamp((1f - dot(_e1379, _e1379)), 0f, 1f)));
                } else {
                    phi_40104_ = ((_e1368.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1391 = phi_40104_;
                let _e1394 = global_10.member_4[2u];
                let _e1396 = (_e1391.xy * _e1394);
                phi_40289_ = normalize((((_e1361 * _e1396.x) + ((cross(_e1111, _e1361) * select(1f, -1f, (_e1364 < 0f))) * _e1396.y)) + (_e1111 * _e1391.z)));
            }
            let _e1407 = phi_40289_;
            phi_40288_ = _e1407;
        }
        let _e1409 = phi_40288_;
        phi_40287_ = _e1409;
    }
    let _e1411 = phi_40287_;
    let _e1414 = global_10.member_5[3u];
    let _e1415 = (_e1414 > 0.5f);
    if _e1415 {
        let _e1418 = global_10.member_1[2u];
        phi_40284_ = clamp(_e1418, 0f, 1f);
    } else {
        phi_40284_ = 0f;
    }
    let _e1421 = phi_40284_;
    phi_7111_ = _e1415;
    if _e1415 {
        let _e1422 = global_25;
        phi_7111_ = !(_e1422);
    }
    let _e1425 = phi_7111_;
    phi_40399_ = _e1411;
    if (_e1425 && (_e1421 <= 0f)) {
        phi_40399_ = -(_e1411);
    }
    let _e1430 = phi_40399_;
    let _e1432 = global.member_4;
    let _e1434 = normalize(_e1432.xyz);
    let _e1436 = global.member_6;
    let _e1437 = _e1436.xyz;
    let _e1438 = global_19;
    let _e1439 = (_e1437 - _e1438);
    let _e1440 = normalize(_e1439);
    let _e1442 = normalize((_e1434 + _e1440));
    let _e1443 = global_25;
    let _e1445 = (_e1060 * select(-1f, 1f, _e1443));
    let _e1447 = global_31[0u];
    let _e1448 = (_e1447 > 0.5f);
    let _e1451 = global.member_5[3u];
    phi_41241_ = 1f;
    phi_41198_ = _e1058;
    if ((_e1451 > 0.5f) && _e1448) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1457 = global.member_21[0u];
                let _e1458 = i32(_e1457);
                let _e1460 = global.member_20;
                let _e1465 = global.member_20[3u];
                let _e1466 = (dot(_e1460.xyz, _e1438) + _e1465);
                phi_40290_ = 0i;
                local_71 = _e1466;
                local_72 = _e1466;
                local_73 = _e1466;
                loop {
                    let _e1468 = phi_40290_;
                    local_52 = _e1468;
                    local_53 = _e1468;
                    local_54 = _e1468;
                    local_55 = _e1468;
                    local_56 = _e1468;
                    local_57 = _e1468;
                    local_58 = _e1468;
                    local_63 = _e1468;
                    local_64 = _e1468;
                    local_65 = _e1468;
                    let _e1470 = (_e1468 < (_e1458 - 1i));
                    phi_9437_ = _e1470;
                    if _e1470 {
                        let _e1473 = global.member_16[_e1468];
                        phi_9437_ = (_e1466 > _e1473);
                    }
                    let _e1476 = phi_9437_;
                    if _e1476 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_40290_ = (_e1468 + 1i);
                    }
                }
                let _e1480 = local_52;
                let _e1482 = global.member_16[_e1480];
                if (_e1466 > _e1482) {
                    phi_40368_ = vec3<f32>(1f, 1f, 1f);
                    phi_40367_ = 1f;
                    break;
                }
                let _e1484 = dot(_e1445, _e1434);
                let _e1488 = sqrt(max((1f - (_e1484 * _e1484)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1492 = global.member_25[2u];
                        let _e1493 = (_e1492 <= 0f);
                        local_59 = _e1492;
                        local_66 = _e1493;
                        local_67 = _e1492;
                        if _e1493 {
                            let _e1496 = global.member_22[2u];
                            phi_40292_ = _e1496;
                            break;
                        }
                        let _e1499 = global.member_14[0i];
                        let _e1502 = local_53;
                        let _e1504 = global.member_14[_e1502];
                        let _e1524 = global.member_25[3u];
                        phi_40292_ = max((_e1524 * (length(vec3<f32>(_e1504[0].x, _e1504[1].x, _e1504[2].x)) / length(vec3<f32>(_e1499[0].x, _e1499[1].x, _e1499[2].x)))), min(_e1524, 1f));
                        break;
                    }
                }
                let _e1529 = phi_40292_;
                let _e1532 = local_54;
                let _e1534 = global.member_18[_e1532];
                let _e1539 = (_e1438 + (_e1445 * (_e1534 * (1f + (_e1529 * _e1488)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1543 = local_55;
                        let _e1545 = global.member_14[_e1543];
                        let _e1550 = (_e1545 * vec4<f32>(_e1539.x, _e1539.y, _e1539.z, 1f));
                        let _e1552 = (_e1550.x < 0f);
                        phi_9627_ = _e1552;
                        if !(_e1552) {
                            phi_9627_ = (_e1550.x > 1f);
                        }
                        let _e1556 = phi_9627_;
                        phi_9634_ = _e1556;
                        if !(_e1556) {
                            phi_9634_ = (_e1550.y < 0f);
                        }
                        let _e1561 = phi_9634_;
                        phi_9641_ = _e1561;
                        if !(_e1561) {
                            phi_9641_ = (_e1550.y > 1f);
                        }
                        let _e1566 = phi_9641_;
                        if _e1566 {
                            phi_40310_ = 1f;
                            break;
                        }
                        let _e1568 = local_56;
                        let _e1572 = local_57;
                        let _e1578 = global.member_23;
                        let _e1579 = _e1578.xy;
                        let _e1580 = (vec2<f32>(f32((_e1568 & 1i)), f32((_e1572 >> bitcast<u32>(1i)))) * _e1579);
                        let _e1585 = local_58;
                        let _e1587 = global.member_19[_e1585];
                        let _e1588 = (min(_e1550.z, 1f) - _e1587);
                        let _e1591 = (_e1580 + (_e1550.xy * _e1579));
                        let _e1593 = global.member_22;
                        let _e1594 = _e1593.xy;
                        let _e1595 = (_e1594 * 0.5f);
                        let _e1596 = (_e1580 + _e1595);
                        let _e1598 = ((_e1580 + _e1579) - _e1595);
                        let _e1603 = vec4<f32>(_e1596.x, _e1596.y, _e1598.x, _e1598.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1606 = local_59;
                                let _e1607 = i32(_e1606);
                                if (_e1607 > 0i) {
                                    let _e1610 = global_3;
                                    let _e1614 = global.member_10[3u];
                                    let _e1622 = (fract((52.982918f * fract(dot((_e1610.xy + vec2((5.588238f * _e1614))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_40309_ = vec2<f32>(cos(_e1622), sin(_e1622));
                                    phi_40307_ = 0f;
                                    phi_40306_ = 0f;
                                    phi_40305_ = 0i;
                                    loop {
                                        let _e1629 = phi_40309_;
                                        let _e1631 = phi_40307_;
                                        let _e1633 = phi_40306_;
                                        let _e1635 = phi_40305_;
                                        local_60 = _e1633;
                                        local_61 = _e1631;
                                        if (_e1635 < _e1607) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1639 = ((f32(_e1635) + 0.5f) * (1f / f32(_e1607)));
                                            let _e1643 = (1f - (0.5f * _e1639));
                                            let _e1648 = clamp((_e1591 + ((_e1629 * sqrt(_e1639)) * (_e1594 * _e1529))), _e1603.xy, _e1603.zw);
                                            let _e1653 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1648.x, _e1648.y, _e1588).xy, _e1588);
                                            phi_40309_ = vec2<f32>(((_e1629.x * -0.7373688f) - (_e1629.y * 0.6754903f)), ((_e1629.x * 0.6754903f) + (_e1629.y * -0.7373688f)));
                                            phi_40307_ = (_e1631 + _e1643);
                                            phi_40306_ = (_e1633 + (_e1643 * _e1653));
                                            phi_40305_ = (_e1635 + 1i);
                                        }
                                    }
                                    let _e1668 = local_60;
                                    let _e1670 = local_61;
                                    phi_40308_ = (_e1668 / _e1670);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1675 = global.member_22[2u];
                                        let _e1676 = i32(_e1675);
                                        if (_e1676 <= 0i) {
                                            let _e1680 = clamp(_e1591, _e1603.xy, _e1603.zw);
                                            let _e1685 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1680.x, _e1680.y, _e1588).xy, _e1588);
                                            phi_40304_ = _e1685;
                                            break;
                                        }
                                        let _e1687 = ((_e1591 / _e1594) + vec2<f32>(0.5f, 0.5f));
                                        let _e1688 = floor(_e1687);
                                        let _e1689 = (_e1687 - _e1688);
                                        let _e1691 = (_e1676 == 1i);
                                        if _e1691 {
                                            let _e1692 = (_e1689 * 2f);
                                            local_47[0i] = (vec2<f32>(3f, 3f) - _e1692);
                                            local_47[1i] = (vec2<f32>(1f, 1f) + _e1692);
                                            let _e1698 = local_47[0i];
                                            local_48[0i] = (((vec2<f32>(2f, 2f) - _e1689) / _e1698) - vec2<f32>(1f, 1f));
                                            let _e1702 = local_47[1i];
                                            local_48[1i] = ((_e1689 / _e1702) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1706 = (_e1689 * 3f);
                                            local_47[0i] = (vec2<f32>(4f, 4f) - _e1706);
                                            local_47[1i] = vec2<f32>(7f, 7f);
                                            local_47[2i] = (vec2<f32>(1f, 1f) + _e1706);
                                            let _e1714 = local_47[0i];
                                            local_48[0i] = (((vec2<f32>(3f, 3f) - (_e1689 * 2f)) / _e1714) - vec2<f32>(2f, 2f));
                                            let _e1719 = local_47[1i];
                                            local_48[1i] = ((vec2<f32>(3f, 3f) + _e1689) / _e1719);
                                            let _e1722 = local_47[2i];
                                            local_48[2i] = ((_e1689 / _e1722) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1727 = select(3i, 2i, _e1691);
                                        phi_40297_ = 0f;
                                        phi_40294_ = 0i;
                                        loop {
                                            let _e1729 = phi_40297_;
                                            let _e1731 = phi_40294_;
                                            local_62 = _e1729;
                                            if (_e1731 < _e1727) {
                                                phi_40303_ = _e1729;
                                                phi_40300_ = 0i;
                                                loop {
                                                    let _e1734 = phi_40303_;
                                                    let _e1736 = phi_40300_;
                                                    local_140 = _e1734;
                                                    if (_e1736 < _e1727) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1740 = local_48[_e1736][0u];
                                                        let _e1743 = local_48[_e1731][1u];
                                                        let _e1749 = clamp((_e1594 * ((_e1688 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1740, _e1743))), _e1603.xy, _e1603.zw);
                                                        let _e1752 = local_47[_e1736][0u];
                                                        let _e1755 = local_47[_e1731][1u];
                                                        let _e1761 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1749.x, _e1749.y, _e1588).xy, _e1588);
                                                        phi_40303_ = (_e1734 + ((_e1752 * _e1755) * _e1761));
                                                        phi_40300_ = (_e1736 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15070 = local_140;
                                                phi_40297_ = _e15070;
                                                phi_40294_ = (_e1731 + 1i);
                                            }
                                        }
                                        let _e1767 = local_62;
                                        phi_40304_ = (_e1767 * select(0.0069444445f, 0.0625f, _e1691));
                                        break;
                                    }
                                }
                                let _e1770 = phi_40304_;
                                phi_40308_ = _e1770;
                                break;
                            }
                        }
                        let _e1772 = phi_40308_;
                        phi_40310_ = _e1772;
                        break;
                    }
                }
                let _e1774 = phi_40310_;
                local_49 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1776 = local_63;
                let _e1778 = local_49[_e1776];
                let _e1781 = local_64;
                let _e1783 = global.member_17[_e1781];
                phi_40365_ = _e1774;
                phi_40362_ = _e1778;
                if (_e1466 > _e1783) {
                    let _e1787 = ((_e1466 - _e1783) / (_e1482 - _e1783));
                    let _e1789 = local_65;
                    let _e1790 = (_e1789 + 1i);
                    if (_e1790 < _e1458) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1794 = local_66;
                                if _e1794 {
                                    let _e1797 = global.member_22[2u];
                                    phi_40321_ = _e1797;
                                    break;
                                }
                                let _e1800 = global.member_14[0i];
                                let _e1803 = global.member_14[_e1790];
                                let _e1823 = global.member_25[3u];
                                phi_40321_ = max((_e1823 * (length(vec3<f32>(_e1803[0].x, _e1803[1].x, _e1803[2].x)) / length(vec3<f32>(_e1800[0].x, _e1800[1].x, _e1800[2].x)))), min(_e1823, 1f));
                                break;
                            }
                        }
                        let _e1828 = phi_40321_;
                        let _e1831 = global.member_18[_e1790];
                        let _e1836 = (_e1438 + (_e1445 * (_e1831 * (1f + (_e1828 * _e1488)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1840 = global.member_14[_e1790];
                                let _e1845 = (_e1840 * vec4<f32>(_e1836.x, _e1836.y, _e1836.z, 1f));
                                let _e1847 = (_e1845.x < 0f);
                                phi_10113_ = _e1847;
                                if !(_e1847) {
                                    phi_10113_ = (_e1845.x > 1f);
                                }
                                let _e1851 = phi_10113_;
                                phi_10120_ = _e1851;
                                if !(_e1851) {
                                    phi_10120_ = (_e1845.y < 0f);
                                }
                                let _e1856 = phi_10120_;
                                phi_10127_ = _e1856;
                                if !(_e1856) {
                                    phi_10127_ = (_e1845.y > 1f);
                                }
                                let _e1861 = phi_10127_;
                                if _e1861 {
                                    phi_40340_ = 1f;
                                    break;
                                }
                                let _e1869 = global.member_23;
                                let _e1870 = _e1869.xy;
                                let _e1871 = (vec2<f32>(f32((_e1790 & 1i)), f32((_e1790 >> bitcast<u32>(1i)))) * _e1870);
                                let _e1876 = global.member_19[_e1790];
                                let _e1877 = (min(_e1845.z, 1f) - _e1876);
                                let _e1880 = (_e1871 + (_e1845.xy * _e1870));
                                let _e1882 = global.member_22;
                                let _e1883 = _e1882.xy;
                                let _e1884 = (_e1883 * 0.5f);
                                let _e1885 = (_e1871 + _e1884);
                                let _e1887 = ((_e1871 + _e1870) - _e1884);
                                let _e1892 = vec4<f32>(_e1885.x, _e1885.y, _e1887.x, _e1887.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1895 = local_67;
                                        let _e1896 = i32(_e1895);
                                        if (_e1896 > 0i) {
                                            let _e1899 = global_3;
                                            let _e1903 = global.member_10[3u];
                                            let _e1911 = (fract((52.982918f * fract(dot((_e1899.xy + vec2((5.588238f * _e1903))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_40339_ = vec2<f32>(cos(_e1911), sin(_e1911));
                                            phi_40337_ = 0f;
                                            phi_40336_ = 0f;
                                            phi_40335_ = 0i;
                                            loop {
                                                let _e1918 = phi_40339_;
                                                let _e1920 = phi_40337_;
                                                let _e1922 = phi_40336_;
                                                let _e1924 = phi_40335_;
                                                local_68 = _e1922;
                                                local_69 = _e1920;
                                                if (_e1924 < _e1896) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1928 = ((f32(_e1924) + 0.5f) * (1f / f32(_e1896)));
                                                    let _e1932 = (1f - (0.5f * _e1928));
                                                    let _e1937 = clamp((_e1880 + ((_e1918 * sqrt(_e1928)) * (_e1883 * _e1828))), _e1892.xy, _e1892.zw);
                                                    let _e1942 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1937.x, _e1937.y, _e1877).xy, _e1877);
                                                    phi_40339_ = vec2<f32>(((_e1918.x * -0.7373688f) - (_e1918.y * 0.6754903f)), ((_e1918.x * 0.6754903f) + (_e1918.y * -0.7373688f)));
                                                    phi_40337_ = (_e1920 + _e1932);
                                                    phi_40336_ = (_e1922 + (_e1932 * _e1942));
                                                    phi_40335_ = (_e1924 + 1i);
                                                }
                                            }
                                            let _e1957 = local_68;
                                            let _e1959 = local_69;
                                            phi_40338_ = (_e1957 / _e1959);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1964 = global.member_22[2u];
                                                let _e1965 = i32(_e1964);
                                                if (_e1965 <= 0i) {
                                                    let _e1969 = clamp(_e1880, _e1892.xy, _e1892.zw);
                                                    let _e1974 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1969.x, _e1969.y, _e1877).xy, _e1877);
                                                    phi_40334_ = _e1974;
                                                    break;
                                                }
                                                let _e1976 = ((_e1880 / _e1883) + vec2<f32>(0.5f, 0.5f));
                                                let _e1977 = floor(_e1976);
                                                let _e1978 = (_e1976 - _e1977);
                                                let _e1980 = (_e1965 == 1i);
                                                if _e1980 {
                                                    let _e1981 = (_e1978 * 2f);
                                                    local_45[0i] = (vec2<f32>(3f, 3f) - _e1981);
                                                    local_45[1i] = (vec2<f32>(1f, 1f) + _e1981);
                                                    let _e1987 = local_45[0i];
                                                    local_46[0i] = (((vec2<f32>(2f, 2f) - _e1978) / _e1987) - vec2<f32>(1f, 1f));
                                                    let _e1991 = local_45[1i];
                                                    local_46[1i] = ((_e1978 / _e1991) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1995 = (_e1978 * 3f);
                                                    local_45[0i] = (vec2<f32>(4f, 4f) - _e1995);
                                                    local_45[1i] = vec2<f32>(7f, 7f);
                                                    local_45[2i] = (vec2<f32>(1f, 1f) + _e1995);
                                                    let _e2003 = local_45[0i];
                                                    local_46[0i] = (((vec2<f32>(3f, 3f) - (_e1978 * 2f)) / _e2003) - vec2<f32>(2f, 2f));
                                                    let _e2008 = local_45[1i];
                                                    local_46[1i] = ((vec2<f32>(3f, 3f) + _e1978) / _e2008);
                                                    let _e2011 = local_45[2i];
                                                    local_46[2i] = ((_e1978 / _e2011) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2016 = select(3i, 2i, _e1980);
                                                phi_40327_ = 0f;
                                                phi_40324_ = 0i;
                                                loop {
                                                    let _e2018 = phi_40327_;
                                                    let _e2020 = phi_40324_;
                                                    local_70 = _e2018;
                                                    if (_e2020 < _e2016) {
                                                        phi_40333_ = _e2018;
                                                        phi_40330_ = 0i;
                                                        loop {
                                                            let _e2023 = phi_40333_;
                                                            let _e2025 = phi_40330_;
                                                            local_141 = _e2023;
                                                            if (_e2025 < _e2016) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2029 = local_46[_e2025][0u];
                                                                let _e2032 = local_46[_e2020][1u];
                                                                let _e2038 = clamp((_e1883 * ((_e1977 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2029, _e2032))), _e1892.xy, _e1892.zw);
                                                                let _e2041 = local_45[_e2025][0u];
                                                                let _e2044 = local_45[_e2020][1u];
                                                                let _e2050 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2038.x, _e2038.y, _e1877).xy, _e1877);
                                                                phi_40333_ = (_e2023 + ((_e2041 * _e2044) * _e2050));
                                                                phi_40330_ = (_e2025 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e15095 = local_141;
                                                        phi_40327_ = _e15095;
                                                        phi_40324_ = (_e2020 + 1i);
                                                    }
                                                }
                                                let _e2056 = local_70;
                                                phi_40334_ = (_e2056 * select(0.0069444445f, 0.0625f, _e1980));
                                                break;
                                            }
                                        }
                                        let _e2059 = phi_40334_;
                                        phi_40338_ = _e2059;
                                        break;
                                    }
                                }
                                let _e2061 = phi_40338_;
                                phi_40340_ = _e2061;
                                break;
                            }
                        }
                        let _e2063 = phi_40340_;
                        local_50 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2066 = local_50[_e1790];
                        phi_40366_ = mix(_e1774, _e2063, _e1787);
                        phi_40363_ = mix(_e1778, _e2066, vec3(_e1787));
                    } else {
                        phi_40366_ = mix(_e1774, 1f, _e1787);
                        phi_40363_ = _e1778;
                    }
                    let _e2071 = phi_40366_;
                    let _e2073 = phi_40363_;
                    phi_40365_ = _e2071;
                    phi_40362_ = _e2073;
                }
                let _e2075 = phi_40365_;
                let _e2077 = phi_40362_;
                let _e2080 = global.member_22[3u];
                phi_40368_ = select(vec3<f32>(1f, 1f, 1f), _e2077, vec3((_e2080 > 0.5f)));
                phi_40367_ = _e2075;
                break;
            }
        }
        let _e2085 = phi_40368_;
        let _e2087 = phi_40367_;
        phi_41242_ = _e2087;
        if (_e2087 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2091 = smoothstep(0f, 0.05f, dot(_e1430, _e1434));
                    let _e2094 = global.member_21[1u];
                    if ((_e2094 < 0.5f) || (_e2091 <= 0f)) {
                        phi_40448_ = 1f;
                        break;
                    }
                    let _e2100 = global.member_24[3u];
                    let _e2101 = i32(_e2100);
                    let _e2102 = global_3;
                    let _e2104 = vec2<i32>(_e2102.xy);
                    let _e2114 = i32(_e2094);
                    let _e2116 = local_71;
                    let _e2120 = local_72;
                    phi_40428_ = 0f;
                    phi_40427_ = 255f;
                    phi_40426_ = 0f;
                    phi_40425_ = -1i;
                    phi_40435_ = (0.1f * _e2120);
                    loop {
                        let _e2123 = phi_40428_;
                        let _e2125 = phi_40427_;
                        let _e2127 = phi_40426_;
                        let _e2129 = phi_40425_;
                        let _e2131 = phi_40435_;
                        local_74 = _e2127;
                        local_75 = _e2127;
                        local_76 = _e2123;
                        local_77 = _e2125;
                        if (_e2129 <= 1i) {
                            phi_40443_ = _e2127;
                            phi_40439_ = _e2123;
                            phi_40434_ = _e2131;
                            phi_40430_ = -1i;
                            phi_43487_ = _e2125;
                            loop {
                                let _e2134 = phi_40443_;
                                let _e2136 = phi_40439_;
                                let _e2138 = phi_40434_;
                                let _e2140 = phi_40430_;
                                let _e2142 = phi_43487_;
                                local_142 = _e2136;
                                local_143 = _e2142;
                                local_144 = _e2134;
                                local_145 = _e2138;
                                if (_e2140 <= 1i) {
                                    let _e2145 = ((_e2104 >> bitcast<vec2<u32>>(vec2(_e2101))) + vec2<i32>(_e2140, _e2129));
                                    let _e2147 = (_e2145.x < 0i);
                                    phi_10616_ = _e2147;
                                    if !(_e2147) {
                                        phi_10616_ = (_e2145.y < 0i);
                                    }
                                    let _e2152 = phi_10616_;
                                    phi_10624_ = _e2152;
                                    if !(_e2152) {
                                        phi_10624_ = (_e2145.x >= _e2114);
                                    }
                                    let _e2156 = phi_10624_;
                                    if _e2156 {
                                        phi_43499_ = _e2134;
                                        phi_43498_ = _e2136;
                                        phi_43496_ = _e2138;
                                        phi_43488_ = _e2142;
                                        continue;
                                    }
                                    let _e2161 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2104) / vec2(f32((1i << bitcast<u32>(_e2101))))) - vec2<f32>(_e2145)))), vec2<f32>(0f, 0f));
                                    let _e2164 = (_e2161.x * _e2161.y);
                                    let _e2170 = global_4.member[((_e2145.y * _e2114) + _e2145.x)];
                                    let _e2174 = local_73;
                                    let _e2176 = abs((bitcast<f32>((_e2170 & 4294967040u)) - _e2174));
                                    let _e2177 = (_e2176 < _e2138);
                                    phi_43491_ = _e2142;
                                    if _e2177 {
                                        phi_43491_ = f32((_e2170 & 255u));
                                    }
                                    let _e2181 = phi_43491_;
                                    let _e2182 = select(_e2138, _e2176, _e2177);
                                    if ((_e2164 <= 0f) || (_e2176 > ((0.005f * _e2116) + 0.001f))) {
                                        phi_43499_ = _e2134;
                                        phi_43498_ = _e2136;
                                        phi_43496_ = _e2182;
                                        phi_43488_ = _e2181;
                                        continue;
                                    }
                                    phi_43499_ = (_e2134 + _e2164);
                                    phi_43498_ = (_e2136 + (_e2164 * f32((_e2170 & 255u))));
                                    phi_43496_ = _e2182;
                                    phi_43488_ = _e2181;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2192 = phi_43499_;
                                    let _e2194 = phi_43498_;
                                    let _e2196 = phi_43496_;
                                    let _e2198 = phi_43488_;
                                    phi_40443_ = _e2192;
                                    phi_40439_ = _e2194;
                                    phi_40434_ = _e2196;
                                    phi_40430_ = (_e2140 + 1i);
                                    phi_43487_ = _e2198;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e15113 = local_142;
                            phi_40428_ = _e15113;
                            let _e15116 = local_143;
                            phi_40427_ = _e15116;
                            let _e15119 = local_144;
                            phi_40426_ = _e15119;
                            phi_40425_ = (_e2129 + 1i);
                            let _e15123 = local_145;
                            phi_40435_ = _e15123;
                        }
                    }
                    let _e2202 = local_74;
                    if (_e2202 > 0f) {
                        let _e2205 = local_75;
                        let _e2208 = local_76;
                        phi_40429_ = (_e2208 / (255f * _e2205));
                    } else {
                        let _e2211 = local_77;
                        phi_40429_ = (_e2211 * 0.003921569f);
                    }
                    let _e2214 = phi_40429_;
                    phi_40448_ = mix(1f, _e2214, _e2091);
                    break;
                }
            }
            let _e2217 = phi_40448_;
            phi_41242_ = (_e2087 * _e2217);
        }
        let _e2220 = phi_41242_;
        phi_41241_ = _e2220;
        phi_41198_ = (_e1058 * _e2085);
    }
    let _e2223 = phi_41241_;
    let _e2225 = phi_41198_;
    let _e2227 = global.member_5;
    let _e2231 = global.member_4[3u];
    let _e2232 = (_e2227.xyz * _e2231);
    if (_e1063 > 0.5f) {
        phi_40888_ = 1f;
    } else {
        let _e2236 = global_10.member_4[3u];
        if _e459 {
            phi_40781_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e609.x > 0f) {
                let _e2241 = textureSampleGrad(global_30, global_7, _e607, _e605.xy, _e605.zw);
                phi_40781_ = (_e2241 * _e609.x);
            }
            let _e2244 = phi_40781_;
            phi_40885_ = _e2244;
            if (_e609.y > 0f) {
                let _e2249 = textureSampleGrad(global_30, global_7, _e603, _e601.xy, _e601.zw);
                phi_40885_ = (_e2244 + (_e2249 * _e609.y));
            }
            let _e2253 = phi_40885_;
            phi_40886_ = _e2253;
            if (_e609.z > 0f) {
                let _e2258 = textureSampleGrad(global_30, global_7, _e599, _e597.xy, _e597.zw);
                phi_40886_ = (_e2253 + (_e2258 * _e609.z));
            }
            let _e2262 = phi_40886_;
            phi_40887_ = _e2262;
        } else {
            let _e2263 = textureSample(global_30, global_7, _e455);
            phi_40887_ = _e2263;
        }
        let _e2265 = phi_40887_;
        phi_40888_ = (1f + (_e2236 * (_e2265.x - 1f)));
    }
    let _e2271 = phi_40888_;
    phi_40995_ = _e2271;
    if _e1064 {
        let _e2274 = global_10.member_4[3u];
        if _e459 {
            phi_40913_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e609.x > 0f) {
                let _e2279 = textureSampleGrad(global_32, global_7, _e607, _e605.xy, _e605.zw);
                phi_40913_ = (_e2279 * _e609.x);
            }
            let _e2282 = phi_40913_;
            phi_40925_ = _e2282;
            if (_e609.y > 0f) {
                let _e2287 = textureSampleGrad(global_32, global_7, _e603, _e601.xy, _e601.zw);
                phi_40925_ = (_e2282 + (_e2287 * _e609.y));
            }
            let _e2291 = phi_40925_;
            phi_40926_ = _e2291;
            if (_e609.z > 0f) {
                let _e2296 = textureSampleGrad(global_32, global_7, _e599, _e597.xy, _e597.zw);
                phi_40926_ = (_e2291 + (_e2296 * _e609.z));
            }
            let _e2300 = phi_40926_;
            phi_40927_ = _e2300;
        } else {
            let _e2301 = textureSample(global_32, global_7, _e455);
            phi_40927_ = _e2301;
        }
        let _e2303 = phi_40927_;
        phi_40995_ = ((1f + (_e2274 * (_e2303.x - 1f))) * _e1107.w);
    }
    let _e2311 = phi_40995_;
    let _e2313 = global_12[3u];
    let _e2314 = abs(_e2313);
    phi_41256_ = _e2311;
    if (_e2314 > 0f) {
        phi_41256_ = (_e2311 * min(_e2314, 1f));
    }
    let _e2319 = phi_41256_;
    if !(_e1415) {
        let _e2321 = dot(_e1430, _e1434);
        let _e2328 = global_10.member_1[3u];
        let _e2332 = global_10.member_1[2u];
        let _e2339 = global.member_29[0u];
        let _e2340 = (_e2339 > 0.5f);
        if _e2340 {
            let _e2342 = global.member_29;
            let _e2349 = ((_e2342.z * _e1430.x) - (_e2342.w * _e1430.z));
            let _e2353 = ((_e2342.w * _e1430.x) + (_e2342.z * _e1430.z));
            let _e2357 = (1.092548f * _e2349);
            local_44 = array<f32, 9>(0.282095f, (0.488603f * _e1430.y), (0.488603f * _e2353), (0.488603f * _e2349), (_e2357 * _e1430.y), ((1.092548f * _e1430.y) * _e2353), (0.315392f * (((3f * _e2353) * _e2353) - 1f)), (_e2357 * _e2353), (0.546274f * ((_e2349 * _e2349) - (_e1430.y * _e1430.y))));
            phi_42357_ = vec3<f32>(0f, 0f, 0f);
            phi_42356_ = 0i;
            loop {
                let _e2372 = phi_42357_;
                let _e2374 = phi_42356_;
                local_78 = _e2372;
                if (_e2374 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2378 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2374, 0i)), 0i);
                    let _e2381 = local_44[_e2374];
                    phi_42357_ = (_e2372 + (_e2378.xyz * _e2381));
                    phi_42356_ = (_e2374 + 1i);
                }
            }
            let _e2386 = local_78;
            let _e2390 = global.member_29[1u];
            phi_42358_ = (max(_e2386, vec3<f32>(0f, 0f, 0f)) * _e2390);
        } else {
            let _e2393 = global.member_9;
            let _e2396 = global.member_8;
            let _e2405 = global.member_8[3u];
            phi_42358_ = (mix(_e2393.xyz, _e2396.xyz, vec3(((_e1430.y * 0.5f) + 0.5f))) * _e2405);
        }
        let _e2408 = phi_42358_;
        let _e2414 = ((_e2225 * ((_e2408 * _e2319) + ((_e2232 * max(_e2321, 0f)) * _e2223))) + ((_e2232 * ((pow(max(dot(_e1430, _e1442), 0f), _e2328) * _e2332) * step(0f, _e2321))) * _e2223));
        let _e2417 = global.member_34[1u];
        phi_42385_ = _e2414;
        if (_e2417 > 0.5f) {
            if _e2340 {
                let _e2420 = global.member_29;
                let _e2427 = ((_e2420.z * _e1430.x) - (_e2420.w * _e1430.z));
                let _e2431 = ((_e2420.w * _e1430.x) + (_e2420.z * _e1430.z));
                let _e2435 = (1.092548f * _e2427);
                local_43 = array<f32, 9>(0.282095f, (0.488603f * _e1430.y), (0.488603f * _e2431), (0.488603f * _e2427), (_e2435 * _e1430.y), ((1.092548f * _e1430.y) * _e2431), (0.315392f * (((3f * _e2431) * _e2431) - 1f)), (_e2435 * _e2431), (0.546274f * ((_e2427 * _e2427) - (_e1430.y * _e1430.y))));
                phi_42368_ = vec3<f32>(0f, 0f, 0f);
                phi_42367_ = 0i;
                loop {
                    let _e2450 = phi_42368_;
                    let _e2452 = phi_42367_;
                    local_79 = _e2450;
                    if (_e2452 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2456 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2452, 0i)), 0i);
                        let _e2459 = local_43[_e2452];
                        phi_42368_ = (_e2450 + (_e2456.xyz * _e2459));
                        phi_42367_ = (_e2452 + 1i);
                    }
                }
                let _e2464 = local_79;
                let _e2468 = global.member_29[1u];
                phi_42369_ = (max(_e2464, vec3<f32>(0f, 0f, 0f)) * _e2468);
            } else {
                let _e2471 = global.member_9;
                let _e2474 = global.member_8;
                let _e2483 = global.member_8[3u];
                phi_42369_ = (mix(_e2471.xyz, _e2474.xyz, vec3(((_e1430.y * 0.5f) + 0.5f))) * _e2483);
            }
            let _e2486 = phi_42369_;
            let _e2490 = global.member_34[0u];
            phi_42375_ = _e2486;
            phi_42374_ = 0i;
            loop {
                let _e2493 = phi_42375_;
                let _e2495 = phi_42374_;
                local_80 = _e2493;
                if (_e2495 < i32(_e2417)) {
                    let _e2498 = (8i * (i32(_e2490) + _e2495));
                    let _e2502 = global_5.member[(_e2498 + 3i)];
                    let _e2503 = bitcast<vec4<f32>>(_e2502);
                    let _e2506 = global_5.member[_e2498];
                    let _e2507 = bitcast<vec4<f32>>(_e2506);
                    let _e2511 = global_5.member[(_e2498 + 1i)];
                    let _e2512 = bitcast<vec4<f32>>(_e2511);
                    let _e2516 = global_5.member[(_e2498 + 2i)];
                    let _e2517 = bitcast<vec4<f32>>(_e2516);
                    let _e2518 = _e2507.xyz;
                    let _e2522 = _e2512.xyz;
                    let _e2526 = _e2517.xyz;
                    let _e2530 = vec3<f32>((dot(_e2518, _e1438) + _e2507.w), (dot(_e2522, _e1438) + _e2512.w), (dot(_e2526, _e1438) + _e2517.w));
                    let _e2531 = _e2503.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2535 = (_e2531 - abs(_e2530));
                            let _e2540 = min(_e2535.x, min(_e2535.y, _e2535.z));
                            if (_e2540 <= 0f) {
                                phi_43480_ = 0f;
                                break;
                            }
                            if (_e2503.w <= 0f) {
                                phi_43480_ = 1f;
                                break;
                            }
                            let _e2544 = min((_e2540 / _e2503.w), 1f);
                            phi_43480_ = ((_e2544 * _e2544) * (3f - (2f * _e2544)));
                            break;
                        }
                    }
                    let _e2550 = phi_43480_;
                    if (_e2550 <= 0f) {
                        phi_43647_ = _e2493;
                        continue;
                    }
                    let _e2555 = global_5.member[(_e2498 + 4i)];
                    let _e2557 = bitcast<vec4<f32>>(_e2555).xyz;
                    let _e2561 = global_5.member[(_e2498 + 5i)];
                    let _e2562 = bitcast<vec4<f32>>(_e2561);
                    let _e2567 = global_5.member[(_e2498 + 6i)][0u];
                    let _e2568 = bitcast<i32>(_e2567);
                    let _e2569 = dot(_e2518, _e1430);
                    let _e2570 = dot(_e2522, _e1430);
                    let _e2571 = dot(_e2526, _e1430);
                    let _e2572 = vec3<f32>(_e2569, _e2570, _e2571);
                    let _e2578 = ((_e1438 + (_e1430 * _e2562.x)) + (_e1440 * _e2562.y));
                    let _e2593 = clamp(((((vec3<f32>((dot(_e2518, _e2578) + _e2507.w), (dot(_e2522, _e2578) + _e2512.w), (dot(_e2526, _e2578) + _e2517.w)) + _e2531) / max((_e2531 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2557) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2557 - vec3<f32>(1f, 1f, 1f)));
                    let _e2594 = vec3<i32>(_e2557);
                    let _e2598 = min(vec3<i32>(_e2593), max((_e2594 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2600 = (_e2593 - vec3<f32>(_e2598));
                    let _e2601 = (0.488603f * _e2570);
                    let _e2602 = (0.488603f * _e2571);
                    let _e2603 = (0.488603f * _e2569);
                    let _e2604 = (1.092548f * _e2569);
                    let _e2605 = (_e2604 * _e2570);
                    let _e2607 = ((1.092548f * _e2570) * _e2571);
                    let _e2611 = (0.315392f * (((3f * _e2571) * _e2571) - 1f));
                    let _e2612 = (_e2604 * _e2571);
                    let _e2616 = (0.546274f * ((_e2569 * _e2569) - (_e2570 * _e2570)));
                    let _e2617 = (_e2594 - vec3<i32>(1i, 1i, 1i));
                    let _e2618 = min(_e2598, _e2617);
                    let _e2629 = (_e2568 + ((_e2618.x + (_e2594.x * (_e2618.y + (_e2594.y * _e2618.z)))) * 4i));
                    let _e2630 = (vec3<f32>(1f, 1f, 1f) - _e2600);
                    let _e2637 = ((((((vec3<f32>(_e2618) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2557) * _e2531) * 2f) - _e2531) - _e2530);
                    let _e2643 = (dot((_e2637 * inverseSqrt(max(dot(_e2637, _e2637), 0.0000000001f))), _e2572) + 1f);
                    let _e2646 = (_e2630.x * _e2630.y);
                    let _e2653 = (_e2629 + 3i);
                    let _e2657 = global_5.member[_e2653][1u];
                    let _e2662 = (((_e2646 * _e2630.z) * ((0.25f * (_e2643 * _e2643)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2657).y > 0.5f)));
                    let _e2665 = global_5.member[_e2629];
                    let _e2669 = global_5.member[(_e2629 + 1i)];
                    let _e2673 = global_5.member[(_e2629 + 2i)];
                    let _e2676 = global_5.member[_e2653];
                    let _e2678 = unpack2x16float(_e2665.x);
                    let _e2680 = unpack2x16float(_e2665.y);
                    let _e2682 = unpack2x16float(_e2665.z);
                    let _e2684 = unpack2x16float(_e2665.w);
                    let _e2686 = unpack2x16float(_e2669.x);
                    let _e2688 = unpack2x16float(_e2669.y);
                    let _e2690 = unpack2x16float(_e2669.z);
                    let _e2692 = unpack2x16float(_e2669.w);
                    let _e2694 = unpack2x16float(_e2673.x);
                    let _e2696 = unpack2x16float(_e2673.y);
                    let _e2698 = unpack2x16float(_e2673.z);
                    let _e2700 = unpack2x16float(_e2673.w);
                    let _e2702 = unpack2x16float(_e2676.x);
                    let _e2758 = ((((((((((vec3<f32>(_e2678.x, _e2678.y, _e2680.x) * 0.282095f) + (vec3<f32>(_e2680.y, _e2682.x, _e2682.y) * _e2601)) + (vec3<f32>(_e2684.x, _e2684.y, _e2686.x) * _e2602)) + (vec3<f32>(_e2686.y, _e2688.x, _e2688.y) * _e2603)) + (vec3<f32>(_e2690.x, _e2690.y, _e2692.x) * _e2605)) + (vec3<f32>(_e2692.y, _e2694.x, _e2694.y) * _e2607)) + (vec3<f32>(_e2696.x, _e2696.y, _e2698.x) * _e2611)) + (vec3<f32>(_e2698.y, _e2700.x, _e2700.y) * _e2612)) + (vec3<f32>(_e2702.x, _e2702.y, unpack2x16float(_e2676.y).x) * _e2616)) * _e2662);
                    let _e2764 = min((_e2598 + vec3<i32>(1i, 0i, 0i)), _e2617);
                    let _e2773 = (_e2568 + ((_e2764.x + (_e2594.x * (_e2764.y + (_e2594.y * _e2764.z)))) * 4i));
                    let _e2780 = ((((((vec3<f32>(_e2764) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2557) * _e2531) * 2f) - _e2531) - _e2530);
                    let _e2786 = (dot((_e2780 * inverseSqrt(max(dot(_e2780, _e2780), 0.0000000001f))), _e2572) + 1f);
                    let _e2788 = (_e2600.x * _e2630.y);
                    let _e2794 = (_e2773 + 3i);
                    let _e2798 = global_5.member[_e2794][1u];
                    let _e2803 = (((_e2788 * _e2630.z) * ((0.25f * (_e2786 * _e2786)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2798).y > 0.5f)));
                    let _e2806 = global_5.member[_e2773];
                    let _e2810 = global_5.member[(_e2773 + 1i)];
                    let _e2814 = global_5.member[(_e2773 + 2i)];
                    let _e2817 = global_5.member[_e2794];
                    let _e2819 = unpack2x16float(_e2806.x);
                    let _e2821 = unpack2x16float(_e2806.y);
                    let _e2823 = unpack2x16float(_e2806.z);
                    let _e2825 = unpack2x16float(_e2806.w);
                    let _e2827 = unpack2x16float(_e2810.x);
                    let _e2829 = unpack2x16float(_e2810.y);
                    let _e2831 = unpack2x16float(_e2810.z);
                    let _e2833 = unpack2x16float(_e2810.w);
                    let _e2835 = unpack2x16float(_e2814.x);
                    let _e2837 = unpack2x16float(_e2814.y);
                    let _e2839 = unpack2x16float(_e2814.z);
                    let _e2841 = unpack2x16float(_e2814.w);
                    let _e2843 = unpack2x16float(_e2817.x);
                    let _e2899 = ((((((((((vec3<f32>(_e2819.x, _e2819.y, _e2821.x) * 0.282095f) + (vec3<f32>(_e2821.y, _e2823.x, _e2823.y) * _e2601)) + (vec3<f32>(_e2825.x, _e2825.y, _e2827.x) * _e2602)) + (vec3<f32>(_e2827.y, _e2829.x, _e2829.y) * _e2603)) + (vec3<f32>(_e2831.x, _e2831.y, _e2833.x) * _e2605)) + (vec3<f32>(_e2833.y, _e2835.x, _e2835.y) * _e2607)) + (vec3<f32>(_e2837.x, _e2837.y, _e2839.x) * _e2611)) + (vec3<f32>(_e2839.y, _e2841.x, _e2841.y) * _e2612)) + (vec3<f32>(_e2843.x, _e2843.y, unpack2x16float(_e2817.y).x) * _e2616)) * _e2803);
                    let _e2906 = min((_e2598 + vec3<i32>(0i, 1i, 0i)), _e2617);
                    let _e2915 = (_e2568 + ((_e2906.x + (_e2594.x * (_e2906.y + (_e2594.y * _e2906.z)))) * 4i));
                    let _e2922 = ((((((vec3<f32>(_e2906) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2557) * _e2531) * 2f) - _e2531) - _e2530);
                    let _e2928 = (dot((_e2922 * inverseSqrt(max(dot(_e2922, _e2922), 0.0000000001f))), _e2572) + 1f);
                    let _e2930 = (_e2630.x * _e2600.y);
                    let _e2936 = (_e2915 + 3i);
                    let _e2940 = global_5.member[_e2936][1u];
                    let _e2945 = (((_e2930 * _e2630.z) * ((0.25f * (_e2928 * _e2928)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2940).y > 0.5f)));
                    let _e2948 = global_5.member[_e2915];
                    let _e2952 = global_5.member[(_e2915 + 1i)];
                    let _e2956 = global_5.member[(_e2915 + 2i)];
                    let _e2959 = global_5.member[_e2936];
                    let _e2961 = unpack2x16float(_e2948.x);
                    let _e2963 = unpack2x16float(_e2948.y);
                    let _e2965 = unpack2x16float(_e2948.z);
                    let _e2967 = unpack2x16float(_e2948.w);
                    let _e2969 = unpack2x16float(_e2952.x);
                    let _e2971 = unpack2x16float(_e2952.y);
                    let _e2973 = unpack2x16float(_e2952.z);
                    let _e2975 = unpack2x16float(_e2952.w);
                    let _e2977 = unpack2x16float(_e2956.x);
                    let _e2979 = unpack2x16float(_e2956.y);
                    let _e2981 = unpack2x16float(_e2956.z);
                    let _e2983 = unpack2x16float(_e2956.w);
                    let _e2985 = unpack2x16float(_e2959.x);
                    let _e3041 = ((((((((((vec3<f32>(_e2961.x, _e2961.y, _e2963.x) * 0.282095f) + (vec3<f32>(_e2963.y, _e2965.x, _e2965.y) * _e2601)) + (vec3<f32>(_e2967.x, _e2967.y, _e2969.x) * _e2602)) + (vec3<f32>(_e2969.y, _e2971.x, _e2971.y) * _e2603)) + (vec3<f32>(_e2973.x, _e2973.y, _e2975.x) * _e2605)) + (vec3<f32>(_e2975.y, _e2977.x, _e2977.y) * _e2607)) + (vec3<f32>(_e2979.x, _e2979.y, _e2981.x) * _e2611)) + (vec3<f32>(_e2981.y, _e2983.x, _e2983.y) * _e2612)) + (vec3<f32>(_e2985.x, _e2985.y, unpack2x16float(_e2959.y).x) * _e2616)) * _e2945);
                    let _e3048 = min((_e2598 + vec3<i32>(1i, 1i, 0i)), _e2617);
                    let _e3057 = (_e2568 + ((_e3048.x + (_e2594.x * (_e3048.y + (_e2594.y * _e3048.z)))) * 4i));
                    let _e3064 = ((((((vec3<f32>(_e3048) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2557) * _e2531) * 2f) - _e2531) - _e2530);
                    let _e3070 = (dot((_e3064 * inverseSqrt(max(dot(_e3064, _e3064), 0.0000000001f))), _e2572) + 1f);
                    let _e3071 = (_e2600.x * _e2600.y);
                    let _e3077 = (_e3057 + 3i);
                    let _e3081 = global_5.member[_e3077][1u];
                    let _e3086 = (((_e3071 * _e2630.z) * ((0.25f * (_e3070 * _e3070)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3081).y > 0.5f)));
                    let _e3089 = global_5.member[_e3057];
                    let _e3093 = global_5.member[(_e3057 + 1i)];
                    let _e3097 = global_5.member[(_e3057 + 2i)];
                    let _e3100 = global_5.member[_e3077];
                    let _e3102 = unpack2x16float(_e3089.x);
                    let _e3104 = unpack2x16float(_e3089.y);
                    let _e3106 = unpack2x16float(_e3089.z);
                    let _e3108 = unpack2x16float(_e3089.w);
                    let _e3110 = unpack2x16float(_e3093.x);
                    let _e3112 = unpack2x16float(_e3093.y);
                    let _e3114 = unpack2x16float(_e3093.z);
                    let _e3116 = unpack2x16float(_e3093.w);
                    let _e3118 = unpack2x16float(_e3097.x);
                    let _e3120 = unpack2x16float(_e3097.y);
                    let _e3122 = unpack2x16float(_e3097.z);
                    let _e3124 = unpack2x16float(_e3097.w);
                    let _e3126 = unpack2x16float(_e3100.x);
                    let _e3182 = ((((((((((vec3<f32>(_e3102.x, _e3102.y, _e3104.x) * 0.282095f) + (vec3<f32>(_e3104.y, _e3106.x, _e3106.y) * _e2601)) + (vec3<f32>(_e3108.x, _e3108.y, _e3110.x) * _e2602)) + (vec3<f32>(_e3110.y, _e3112.x, _e3112.y) * _e2603)) + (vec3<f32>(_e3114.x, _e3114.y, _e3116.x) * _e2605)) + (vec3<f32>(_e3116.y, _e3118.x, _e3118.y) * _e2607)) + (vec3<f32>(_e3120.x, _e3120.y, _e3122.x) * _e2611)) + (vec3<f32>(_e3122.y, _e3124.x, _e3124.y) * _e2612)) + (vec3<f32>(_e3126.x, _e3126.y, unpack2x16float(_e3100.y).x) * _e2616)) * _e3086);
                    let _e3189 = min((_e2598 + vec3<i32>(0i, 0i, 1i)), _e2617);
                    let _e3198 = (_e2568 + ((_e3189.x + (_e2594.x * (_e3189.y + (_e2594.y * _e3189.z)))) * 4i));
                    let _e3205 = ((((((vec3<f32>(_e3189) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2557) * _e2531) * 2f) - _e2531) - _e2530);
                    let _e3211 = (dot((_e3205 * inverseSqrt(max(dot(_e3205, _e3205), 0.0000000001f))), _e2572) + 1f);
                    let _e3218 = (_e3198 + 3i);
                    let _e3222 = global_5.member[_e3218][1u];
                    let _e3227 = (((_e2646 * _e2600.z) * ((0.25f * (_e3211 * _e3211)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3222).y > 0.5f)));
                    let _e3230 = global_5.member[_e3198];
                    let _e3234 = global_5.member[(_e3198 + 1i)];
                    let _e3238 = global_5.member[(_e3198 + 2i)];
                    let _e3241 = global_5.member[_e3218];
                    let _e3243 = unpack2x16float(_e3230.x);
                    let _e3245 = unpack2x16float(_e3230.y);
                    let _e3247 = unpack2x16float(_e3230.z);
                    let _e3249 = unpack2x16float(_e3230.w);
                    let _e3251 = unpack2x16float(_e3234.x);
                    let _e3253 = unpack2x16float(_e3234.y);
                    let _e3255 = unpack2x16float(_e3234.z);
                    let _e3257 = unpack2x16float(_e3234.w);
                    let _e3259 = unpack2x16float(_e3238.x);
                    let _e3261 = unpack2x16float(_e3238.y);
                    let _e3263 = unpack2x16float(_e3238.z);
                    let _e3265 = unpack2x16float(_e3238.w);
                    let _e3267 = unpack2x16float(_e3241.x);
                    let _e3323 = ((((((((((vec3<f32>(_e3243.x, _e3243.y, _e3245.x) * 0.282095f) + (vec3<f32>(_e3245.y, _e3247.x, _e3247.y) * _e2601)) + (vec3<f32>(_e3249.x, _e3249.y, _e3251.x) * _e2602)) + (vec3<f32>(_e3251.y, _e3253.x, _e3253.y) * _e2603)) + (vec3<f32>(_e3255.x, _e3255.y, _e3257.x) * _e2605)) + (vec3<f32>(_e3257.y, _e3259.x, _e3259.y) * _e2607)) + (vec3<f32>(_e3261.x, _e3261.y, _e3263.x) * _e2611)) + (vec3<f32>(_e3263.y, _e3265.x, _e3265.y) * _e2612)) + (vec3<f32>(_e3267.x, _e3267.y, unpack2x16float(_e3241.y).x) * _e2616)) * _e3227);
                    let _e3330 = min((_e2598 + vec3<i32>(1i, 0i, 1i)), _e2617);
                    let _e3339 = (_e2568 + ((_e3330.x + (_e2594.x * (_e3330.y + (_e2594.y * _e3330.z)))) * 4i));
                    let _e3346 = ((((((vec3<f32>(_e3330) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2557) * _e2531) * 2f) - _e2531) - _e2530);
                    let _e3352 = (dot((_e3346 * inverseSqrt(max(dot(_e3346, _e3346), 0.0000000001f))), _e2572) + 1f);
                    let _e3358 = (_e3339 + 3i);
                    let _e3362 = global_5.member[_e3358][1u];
                    let _e3367 = (((_e2788 * _e2600.z) * ((0.25f * (_e3352 * _e3352)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3362).y > 0.5f)));
                    let _e3370 = global_5.member[_e3339];
                    let _e3374 = global_5.member[(_e3339 + 1i)];
                    let _e3378 = global_5.member[(_e3339 + 2i)];
                    let _e3381 = global_5.member[_e3358];
                    let _e3383 = unpack2x16float(_e3370.x);
                    let _e3385 = unpack2x16float(_e3370.y);
                    let _e3387 = unpack2x16float(_e3370.z);
                    let _e3389 = unpack2x16float(_e3370.w);
                    let _e3391 = unpack2x16float(_e3374.x);
                    let _e3393 = unpack2x16float(_e3374.y);
                    let _e3395 = unpack2x16float(_e3374.z);
                    let _e3397 = unpack2x16float(_e3374.w);
                    let _e3399 = unpack2x16float(_e3378.x);
                    let _e3401 = unpack2x16float(_e3378.y);
                    let _e3403 = unpack2x16float(_e3378.z);
                    let _e3405 = unpack2x16float(_e3378.w);
                    let _e3407 = unpack2x16float(_e3381.x);
                    let _e3463 = ((((((((((vec3<f32>(_e3383.x, _e3383.y, _e3385.x) * 0.282095f) + (vec3<f32>(_e3385.y, _e3387.x, _e3387.y) * _e2601)) + (vec3<f32>(_e3389.x, _e3389.y, _e3391.x) * _e2602)) + (vec3<f32>(_e3391.y, _e3393.x, _e3393.y) * _e2603)) + (vec3<f32>(_e3395.x, _e3395.y, _e3397.x) * _e2605)) + (vec3<f32>(_e3397.y, _e3399.x, _e3399.y) * _e2607)) + (vec3<f32>(_e3401.x, _e3401.y, _e3403.x) * _e2611)) + (vec3<f32>(_e3403.y, _e3405.x, _e3405.y) * _e2612)) + (vec3<f32>(_e3407.x, _e3407.y, unpack2x16float(_e3381.y).x) * _e2616)) * _e3367);
                    let _e3470 = min((_e2598 + vec3<i32>(0i, 1i, 1i)), _e2617);
                    let _e3479 = (_e2568 + ((_e3470.x + (_e2594.x * (_e3470.y + (_e2594.y * _e3470.z)))) * 4i));
                    let _e3486 = ((((((vec3<f32>(_e3470) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2557) * _e2531) * 2f) - _e2531) - _e2530);
                    let _e3492 = (dot((_e3486 * inverseSqrt(max(dot(_e3486, _e3486), 0.0000000001f))), _e2572) + 1f);
                    let _e3498 = (_e3479 + 3i);
                    let _e3502 = global_5.member[_e3498][1u];
                    let _e3507 = (((_e2930 * _e2600.z) * ((0.25f * (_e3492 * _e3492)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3502).y > 0.5f)));
                    let _e3510 = global_5.member[_e3479];
                    let _e3514 = global_5.member[(_e3479 + 1i)];
                    let _e3518 = global_5.member[(_e3479 + 2i)];
                    let _e3521 = global_5.member[_e3498];
                    let _e3523 = unpack2x16float(_e3510.x);
                    let _e3525 = unpack2x16float(_e3510.y);
                    let _e3527 = unpack2x16float(_e3510.z);
                    let _e3529 = unpack2x16float(_e3510.w);
                    let _e3531 = unpack2x16float(_e3514.x);
                    let _e3533 = unpack2x16float(_e3514.y);
                    let _e3535 = unpack2x16float(_e3514.z);
                    let _e3537 = unpack2x16float(_e3514.w);
                    let _e3539 = unpack2x16float(_e3518.x);
                    let _e3541 = unpack2x16float(_e3518.y);
                    let _e3543 = unpack2x16float(_e3518.z);
                    let _e3545 = unpack2x16float(_e3518.w);
                    let _e3547 = unpack2x16float(_e3521.x);
                    let _e3603 = ((((((((((vec3<f32>(_e3523.x, _e3523.y, _e3525.x) * 0.282095f) + (vec3<f32>(_e3525.y, _e3527.x, _e3527.y) * _e2601)) + (vec3<f32>(_e3529.x, _e3529.y, _e3531.x) * _e2602)) + (vec3<f32>(_e3531.y, _e3533.x, _e3533.y) * _e2603)) + (vec3<f32>(_e3535.x, _e3535.y, _e3537.x) * _e2605)) + (vec3<f32>(_e3537.y, _e3539.x, _e3539.y) * _e2607)) + (vec3<f32>(_e3541.x, _e3541.y, _e3543.x) * _e2611)) + (vec3<f32>(_e3543.y, _e3545.x, _e3545.y) * _e2612)) + (vec3<f32>(_e3547.x, _e3547.y, unpack2x16float(_e3521.y).x) * _e2616)) * _e3507);
                    let _e3610 = min((_e2598 + vec3<i32>(1i, 1i, 1i)), _e2617);
                    let _e3619 = (_e2568 + ((_e3610.x + (_e2594.x * (_e3610.y + (_e2594.y * _e3610.z)))) * 4i));
                    let _e3626 = ((((((vec3<f32>(_e3610) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2557) * _e2531) * 2f) - _e2531) - _e2530);
                    let _e3632 = (dot((_e3626 * inverseSqrt(max(dot(_e3626, _e3626), 0.0000000001f))), _e2572) + 1f);
                    let _e3638 = (_e3619 + 3i);
                    let _e3642 = global_5.member[_e3638][1u];
                    let _e3647 = (((_e3071 * _e2600.z) * ((0.25f * (_e3632 * _e3632)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3642).y > 0.5f)));
                    let _e3650 = global_5.member[_e3619];
                    let _e3654 = global_5.member[(_e3619 + 1i)];
                    let _e3658 = global_5.member[(_e3619 + 2i)];
                    let _e3661 = global_5.member[_e3638];
                    let _e3663 = unpack2x16float(_e3650.x);
                    let _e3665 = unpack2x16float(_e3650.y);
                    let _e3667 = unpack2x16float(_e3650.z);
                    let _e3669 = unpack2x16float(_e3650.w);
                    let _e3671 = unpack2x16float(_e3654.x);
                    let _e3673 = unpack2x16float(_e3654.y);
                    let _e3675 = unpack2x16float(_e3654.z);
                    let _e3677 = unpack2x16float(_e3654.w);
                    let _e3679 = unpack2x16float(_e3658.x);
                    let _e3681 = unpack2x16float(_e3658.y);
                    let _e3683 = unpack2x16float(_e3658.z);
                    let _e3685 = unpack2x16float(_e3658.w);
                    let _e3687 = unpack2x16float(_e3661.x);
                    let _e3743 = ((((((((((vec3<f32>(_e3663.x, _e3663.y, _e3665.x) * 0.282095f) + (vec3<f32>(_e3665.y, _e3667.x, _e3667.y) * _e2601)) + (vec3<f32>(_e3669.x, _e3669.y, _e3671.x) * _e2602)) + (vec3<f32>(_e3671.y, _e3673.x, _e3673.y) * _e2603)) + (vec3<f32>(_e3675.x, _e3675.y, _e3677.x) * _e2605)) + (vec3<f32>(_e3677.y, _e3679.x, _e3679.y) * _e2607)) + (vec3<f32>(_e3681.x, _e3681.y, _e3683.x) * _e2611)) + (vec3<f32>(_e3683.y, _e3685.x, _e3685.y) * _e2612)) + (vec3<f32>(_e3687.x, _e3687.y, unpack2x16float(_e3661.y).x) * _e2616)) * _e3647);
                    let _e3748 = (((((((vec4<f32>(_e2758.x, _e2758.y, _e2758.z, _e2662) + vec4<f32>(_e2899.x, _e2899.y, _e2899.z, _e2803)) + vec4<f32>(_e3041.x, _e3041.y, _e3041.z, _e2945)) + vec4<f32>(_e3182.x, _e3182.y, _e3182.z, _e3086)) + vec4<f32>(_e3323.x, _e3323.y, _e3323.z, _e3227)) + vec4<f32>(_e3463.x, _e3463.y, _e3463.z, _e3367)) + vec4<f32>(_e3603.x, _e3603.y, _e3603.z, _e3507)) + vec4<f32>(_e3743.x, _e3743.y, _e3743.z, _e3647));
                    phi_43648_ = _e2493;
                    if (_e3748.w > 0.00001f) {
                        phi_43648_ = mix(_e2493, ((max(_e3748.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3748.w)) * _e2562.z), vec3(_e2550));
                    }
                    let _e3760 = phi_43648_;
                    phi_43647_ = _e3760;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3762 = phi_43647_;
                    phi_42375_ = _e3762;
                    phi_42374_ = (_e2495 + 1i);
                }
            }
            let _e3765 = local_80;
            phi_42385_ = (_e2414 + ((_e2225 * (_e3765 - _e2486)) * _e2319));
        }
        let _e3771 = phi_42385_;
        let _e3774 = global.member_13[3u];
        phi_42384_ = _e3771;
        if (_e3774 > 0.5f) {
            let _e3777 = global.member_11;
            let _e3782 = global.member_11[3u];
            let _e3784 = global_3;
            let _e3785 = _e3784.xy;
            let _e3787 = global.member_12;
            let _e3792 = global.member_13;
            let _e3795 = clamp(floor((_e3785 * _e3787.xy)), vec2<f32>(0f, 0f), (_e3792.xy - vec2<f32>(1f, 1f)));
            let _e3800 = global.member_12[2u];
            let _e3804 = global.member_12[3u];
            let _e3809 = global.member_13[2u];
            let _e3814 = global.member_13[1u];
            let _e3820 = global.member_13[0u];
            let _e3824 = u32(((((clamp(floor(((log2(max((dot(_e3777.xyz, _e1438) + _e3782), 0.000001f)) * _e3800) + _e3804)), 0f, (_e3809 - 1f)) * _e3814) + _e3795.y) * _e3820) + _e3795.x));
            let _e3831 = global_22.member[(_e3824 >> bitcast<u32>(2i))][(_e3824 & 3u)];
            let _e3832 = (_e3831 & 65535u);
            phi_42386_ = _e3771;
            phi_42382_ = _e3832;
            loop {
                let _e3836 = phi_42386_;
                let _e3838 = phi_42382_;
                local_149 = _e3836;
                if (_e3838 < (_e3832 + (_e3831 >> bitcast<u32>(16i)))) {
                    let _e3841 = (_e3838 / 3u);
                    let _e3848 = global_23.member[(_e3841 >> bitcast<u32>(2i))][(_e3841 & 3u)];
                    let _e3854 = ((_e3848 >> bitcast<u32>(((_e3838 - (_e3841 * 3u)) * 10u))) & 1023u);
                    let _e3857 = global_18.member[_e3854];
                    let _e3859 = (_e3857.xyz - _e1438);
                    let _e3860 = dot(_e3859, _e3859);
                    let _e3862 = (_e3860 * _e3857.w);
                    let _e3865 = clamp((1f - (_e3862 * _e3862)), 0f, 1f);
                    let _e3868 = (_e3859 * inverseSqrt(max(_e3860, 0.00000001f)));
                    let _e3871 = global_20.member[_e3854];
                    let _e3874 = global_21.member[_e3854];
                    let _e3882 = clamp(((dot(-(_e3868), _e3874.xyz) * _e3871.w) + _e3874.w), 0f, 1f);
                    let _e3889 = (_e3871.xyz * ((((_e3865 * _e3865) * _e3882) * _e3882) / max(_e3860, 0.0001f)));
                    phi_43437_ = _e3889;
                    if _e1448 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3893 = global.member_21[2u];
                                let _e3894 = u32(_e3893);
                                if (_e3854 < _e3894) {
                                    let _e3898 = global.member_26[_e3854];
                                    let _e3901 = global.member_15[_e3854];
                                    let _e3910 = (_e3898.z * max((_e3901 * vec4<f32>(_e1438.x, _e1438.y, _e1438.z, 1f)).w, 0f));
                                    let _e3913 = global.member_25[0u];
                                    let _e3919 = global.member_25[1u];
                                    let _e3922 = ((_e1438 + (_e1445 * (_e3910 * _e3913))) + (_e3868 * (_e3910 * _e3919)));
                                    let _e3927 = (_e3901 * vec4<f32>(_e3922.x, _e3922.y, _e3922.z, 1f));
                                    if (_e3927.w <= 0f) {
                                        phi_43374_ = 1f;
                                        break;
                                    }
                                    let _e3932 = (_e3927.xyz / vec3(_e3927.w));
                                    let _e3934 = (_e3932.x < 0f);
                                    phi_14138_ = _e3934;
                                    if !(_e3934) {
                                        phi_14138_ = (_e3932.x > 1f);
                                    }
                                    let _e3938 = phi_14138_;
                                    phi_14145_ = _e3938;
                                    if !(_e3938) {
                                        phi_14145_ = (_e3932.y < 0f);
                                    }
                                    let _e3943 = phi_14145_;
                                    phi_14152_ = _e3943;
                                    if !(_e3943) {
                                        phi_14152_ = (_e3932.y > 1f);
                                    }
                                    let _e3948 = phi_14152_;
                                    phi_14159_ = _e3948;
                                    if !(_e3948) {
                                        phi_14159_ = (_e3932.z > 1f);
                                    }
                                    let _e3953 = phi_14159_;
                                    if _e3953 {
                                        phi_43374_ = 1f;
                                        break;
                                    }
                                    let _e3956 = _e3898.xy;
                                    let _e3958 = global.member_23;
                                    let _e3959 = _e3958.zw;
                                    let _e3962 = global.member_25[3u];
                                    let _e3964 = (_e3956 + (_e3932.xy * _e3959));
                                    let _e3966 = global.member_22;
                                    let _e3967 = _e3966.xy;
                                    let _e3968 = (_e3967 * 0.5f);
                                    let _e3969 = (_e3956 + _e3968);
                                    let _e3971 = ((_e3956 + _e3959) - _e3968);
                                    let _e3976 = vec4<f32>(_e3969.x, _e3969.y, _e3971.x, _e3971.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3980 = global.member_25[2u];
                                            let _e3981 = i32(_e3980);
                                            if (_e3981 > 0i) {
                                                let _e3986 = global.member_10[3u];
                                                let _e3994 = (fract((52.982918f * fract(dot((_e3785 + vec2((5.588238f * _e3986))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_43373_ = vec2<f32>(cos(_e3994), sin(_e3994));
                                                phi_43371_ = 0f;
                                                phi_43370_ = 0f;
                                                phi_43369_ = 0i;
                                                loop {
                                                    let _e4001 = phi_43373_;
                                                    let _e4003 = phi_43371_;
                                                    let _e4005 = phi_43370_;
                                                    let _e4007 = phi_43369_;
                                                    local_81 = _e4005;
                                                    local_82 = _e4003;
                                                    if (_e4007 < _e3981) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4011 = ((f32(_e4007) + 0.5f) * (1f / f32(_e3981)));
                                                        let _e4015 = (1f - (0.5f * _e4011));
                                                        let _e4020 = clamp((_e3964 + ((_e4001 * sqrt(_e4011)) * (_e3967 * _e3962))), _e3976.xy, _e3976.zw);
                                                        let _e4025 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4020.x, _e4020.y, _e3932.z).xy, _e3932.z);
                                                        phi_43373_ = vec2<f32>(((_e4001.x * -0.7373688f) - (_e4001.y * 0.6754903f)), ((_e4001.x * 0.6754903f) + (_e4001.y * -0.7373688f)));
                                                        phi_43371_ = (_e4003 + _e4015);
                                                        phi_43370_ = (_e4005 + (_e4015 * _e4025));
                                                        phi_43369_ = (_e4007 + 1i);
                                                    }
                                                }
                                                let _e4040 = local_81;
                                                let _e4042 = local_82;
                                                phi_43372_ = (_e4040 / _e4042);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4047 = global.member_22[2u];
                                                    let _e4048 = i32(_e4047);
                                                    if (_e4048 <= 0i) {
                                                        let _e4052 = clamp(_e3964, _e3976.xy, _e3976.zw);
                                                        let _e4057 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4052.x, _e4052.y, _e3932.z).xy, _e3932.z);
                                                        phi_43368_ = _e4057;
                                                        break;
                                                    }
                                                    let _e4059 = ((_e3964 / _e3967) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4060 = floor(_e4059);
                                                    let _e4061 = (_e4059 - _e4060);
                                                    let _e4063 = (_e4048 == 1i);
                                                    if _e4063 {
                                                        let _e4064 = (_e4061 * 2f);
                                                        local_39[0i] = (vec2<f32>(3f, 3f) - _e4064);
                                                        local_39[1i] = (vec2<f32>(1f, 1f) + _e4064);
                                                        let _e4070 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(2f, 2f) - _e4061) / _e4070) - vec2<f32>(1f, 1f));
                                                        let _e4074 = local_39[1i];
                                                        local_40[1i] = ((_e4061 / _e4074) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4078 = (_e4061 * 3f);
                                                        local_39[0i] = (vec2<f32>(4f, 4f) - _e4078);
                                                        local_39[1i] = vec2<f32>(7f, 7f);
                                                        local_39[2i] = (vec2<f32>(1f, 1f) + _e4078);
                                                        let _e4086 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(3f, 3f) - (_e4061 * 2f)) / _e4086) - vec2<f32>(2f, 2f));
                                                        let _e4091 = local_39[1i];
                                                        local_40[1i] = ((vec2<f32>(3f, 3f) + _e4061) / _e4091);
                                                        let _e4094 = local_39[2i];
                                                        local_40[2i] = ((_e4061 / _e4094) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4099 = select(3i, 2i, _e4063);
                                                    phi_43361_ = 0f;
                                                    phi_43358_ = 0i;
                                                    loop {
                                                        let _e4101 = phi_43361_;
                                                        let _e4103 = phi_43358_;
                                                        local_83 = _e4101;
                                                        if (_e4103 < _e4099) {
                                                            phi_43367_ = _e4101;
                                                            phi_43364_ = 0i;
                                                            loop {
                                                                let _e4106 = phi_43367_;
                                                                let _e4108 = phi_43364_;
                                                                local_147 = _e4106;
                                                                if (_e4108 < _e4099) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4112 = local_40[_e4108][0u];
                                                                    let _e4115 = local_40[_e4103][1u];
                                                                    let _e4121 = clamp((_e3967 * ((_e4060 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4112, _e4115))), _e3976.xy, _e3976.zw);
                                                                    let _e4124 = local_39[_e4108][0u];
                                                                    let _e4127 = local_39[_e4103][1u];
                                                                    let _e4133 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4121.x, _e4121.y, _e3932.z).xy, _e3932.z);
                                                                    phi_43367_ = (_e4106 + ((_e4124 * _e4127) * _e4133));
                                                                    phi_43364_ = (_e4108 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15188 = local_147;
                                                            phi_43361_ = _e15188;
                                                            phi_43358_ = (_e4103 + 1i);
                                                        }
                                                    }
                                                    let _e4139 = local_83;
                                                    phi_43368_ = (_e4139 * select(0.0069444445f, 0.0625f, _e4063));
                                                    break;
                                                }
                                            }
                                            let _e4142 = phi_43368_;
                                            phi_43372_ = _e4142;
                                            break;
                                        }
                                    }
                                    let _e4144 = phi_43372_;
                                    phi_43374_ = _e4144;
                                    break;
                                }
                                let _e4145 = (_e3854 - _e3894);
                                let _e4148 = global.member_21[3u];
                                if (_e4145 >= u32(_e4148)) {
                                    phi_43374_ = 1f;
                                    break;
                                }
                                let _e4153 = global.member_27[_e4145];
                                let _e4156 = global.member_28[_e4145];
                                let _e4158 = _e4153.xyz;
                                let _e4161 = (_e4153.w * length((_e1438 - _e4158)));
                                let _e4164 = global.member_25[0u];
                                let _e4170 = global.member_25[1u];
                                let _e4174 = (((_e1438 + (_e1445 * (_e4161 * _e4164))) + (_e3868 * (_e4161 * _e4170))) - _e4158);
                                let _e4175 = abs(_e4174);
                                let _e4178 = (_e4175.x >= _e4175.y);
                                phi_14231_ = _e4178;
                                if _e4178 {
                                    phi_14231_ = (_e4175.x >= _e4175.z);
                                }
                                let _e4182 = phi_14231_;
                                if _e4182 {
                                    phi_43340_ = select(1i, 0i, (_e4174.x > 0f));
                                    phi_43338_ = _e4175.x;
                                } else {
                                    let _e4187 = (_e4175.y >= _e4175.z);
                                    if _e4187 {
                                        phi_43341_ = select(3i, 2i, (_e4174.y > 0f));
                                    } else {
                                        phi_43341_ = select(5i, 4i, (_e4174.z > 0f));
                                    }
                                    let _e4195 = phi_43341_;
                                    phi_43340_ = _e4195;
                                    phi_43338_ = select(_e4175.z, _e4175.y, _e4187);
                                }
                                let _e4198 = phi_43340_;
                                let _e4200 = phi_43338_;
                                if (_e4200 <= 0f) {
                                    phi_43374_ = 1f;
                                    break;
                                }
                                local_41 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4203 = local_41[_e4198];
                                local_42 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4206 = local_42[_e4198];
                                let _e4211 = global.member_24[2u];
                                let _e4214 = (vec2<f32>(dot(_e4174, _e4203), dot(_e4174, _e4206)) / vec2((_e4200 * _e4211)));
                                let _e4218 = (_e4156.z + (_e4156.w / _e4200));
                                if (_e4218 > 1f) {
                                    phi_43374_ = 1f;
                                    break;
                                }
                                let _e4233 = global.member_24;
                                let _e4234 = _e4233.xy;
                                let _e4236 = (_e4156.xy + (vec2<f32>(f32((_e4198 - (i32(floor((f32(_e4198) / f32(3i)))) * 3i))), f32((_e4198 / 3i))) * _e4234));
                                let _e4246 = global.member_25[3u];
                                let _e4248 = (_e4236 + (vec2<f32>((0.5f + (0.5f * _e4214.x)), (0.5f - (0.5f * _e4214.y))) * _e4234));
                                let _e4250 = global.member_22;
                                let _e4251 = _e4250.xy;
                                let _e4252 = (_e4251 * 0.5f);
                                let _e4253 = (_e4236 + _e4252);
                                let _e4255 = ((_e4236 + _e4234) - _e4252);
                                let _e4260 = vec4<f32>(_e4253.x, _e4253.y, _e4255.x, _e4255.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4264 = global.member_25[2u];
                                        let _e4265 = i32(_e4264);
                                        if (_e4265 > 0i) {
                                            let _e4270 = global.member_10[3u];
                                            let _e4278 = (fract((52.982918f * fract(dot((_e3785 + vec2((5.588238f * _e4270))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_43357_ = vec2<f32>(cos(_e4278), sin(_e4278));
                                            phi_43355_ = 0f;
                                            phi_43354_ = 0f;
                                            phi_43353_ = 0i;
                                            loop {
                                                let _e4285 = phi_43357_;
                                                let _e4287 = phi_43355_;
                                                let _e4289 = phi_43354_;
                                                let _e4291 = phi_43353_;
                                                local_84 = _e4289;
                                                local_85 = _e4287;
                                                if (_e4291 < _e4265) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4295 = ((f32(_e4291) + 0.5f) * (1f / f32(_e4265)));
                                                    let _e4299 = (1f - (0.5f * _e4295));
                                                    let _e4304 = clamp((_e4248 + ((_e4285 * sqrt(_e4295)) * (_e4251 * _e4246))), _e4260.xy, _e4260.zw);
                                                    let _e4309 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4304.x, _e4304.y, _e4218).xy, _e4218);
                                                    phi_43357_ = vec2<f32>(((_e4285.x * -0.7373688f) - (_e4285.y * 0.6754903f)), ((_e4285.x * 0.6754903f) + (_e4285.y * -0.7373688f)));
                                                    phi_43355_ = (_e4287 + _e4299);
                                                    phi_43354_ = (_e4289 + (_e4299 * _e4309));
                                                    phi_43353_ = (_e4291 + 1i);
                                                }
                                            }
                                            let _e4324 = local_84;
                                            let _e4326 = local_85;
                                            phi_43356_ = (_e4324 / _e4326);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4331 = global.member_22[2u];
                                                let _e4332 = i32(_e4331);
                                                if (_e4332 <= 0i) {
                                                    let _e4336 = clamp(_e4248, _e4260.xy, _e4260.zw);
                                                    let _e4341 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4336.x, _e4336.y, _e4218).xy, _e4218);
                                                    phi_43352_ = _e4341;
                                                    break;
                                                }
                                                let _e4343 = ((_e4248 / _e4251) + vec2<f32>(0.5f, 0.5f));
                                                let _e4344 = floor(_e4343);
                                                let _e4345 = (_e4343 - _e4344);
                                                let _e4347 = (_e4332 == 1i);
                                                if _e4347 {
                                                    let _e4348 = (_e4345 * 2f);
                                                    local_37[0i] = (vec2<f32>(3f, 3f) - _e4348);
                                                    local_37[1i] = (vec2<f32>(1f, 1f) + _e4348);
                                                    let _e4354 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(2f, 2f) - _e4345) / _e4354) - vec2<f32>(1f, 1f));
                                                    let _e4358 = local_37[1i];
                                                    local_38[1i] = ((_e4345 / _e4358) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4362 = (_e4345 * 3f);
                                                    local_37[0i] = (vec2<f32>(4f, 4f) - _e4362);
                                                    local_37[1i] = vec2<f32>(7f, 7f);
                                                    local_37[2i] = (vec2<f32>(1f, 1f) + _e4362);
                                                    let _e4370 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(3f, 3f) - (_e4345 * 2f)) / _e4370) - vec2<f32>(2f, 2f));
                                                    let _e4375 = local_37[1i];
                                                    local_38[1i] = ((vec2<f32>(3f, 3f) + _e4345) / _e4375);
                                                    let _e4378 = local_37[2i];
                                                    local_38[2i] = ((_e4345 / _e4378) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4383 = select(3i, 2i, _e4347);
                                                phi_43345_ = 0f;
                                                phi_43342_ = 0i;
                                                loop {
                                                    let _e4385 = phi_43345_;
                                                    let _e4387 = phi_43342_;
                                                    local_86 = _e4385;
                                                    if (_e4387 < _e4383) {
                                                        phi_43351_ = _e4385;
                                                        phi_43348_ = 0i;
                                                        loop {
                                                            let _e4390 = phi_43351_;
                                                            let _e4392 = phi_43348_;
                                                            local_148 = _e4390;
                                                            if (_e4392 < _e4383) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4396 = local_38[_e4392][0u];
                                                                let _e4399 = local_38[_e4387][1u];
                                                                let _e4405 = clamp((_e4251 * ((_e4344 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4396, _e4399))), _e4260.xy, _e4260.zw);
                                                                let _e4408 = local_37[_e4392][0u];
                                                                let _e4411 = local_37[_e4387][1u];
                                                                let _e4417 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4405.x, _e4405.y, _e4218).xy, _e4218);
                                                                phi_43351_ = (_e4390 + ((_e4408 * _e4411) * _e4417));
                                                                phi_43348_ = (_e4392 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e15207 = local_148;
                                                        phi_43345_ = _e15207;
                                                        phi_43342_ = (_e4387 + 1i);
                                                    }
                                                }
                                                let _e4423 = local_86;
                                                phi_43352_ = (_e4423 * select(0.0069444445f, 0.0625f, _e4347));
                                                break;
                                            }
                                        }
                                        let _e4426 = phi_43352_;
                                        phi_43356_ = _e4426;
                                        break;
                                    }
                                }
                                let _e4428 = phi_43356_;
                                phi_43374_ = _e4428;
                                break;
                            }
                        }
                        let _e4430 = phi_43374_;
                        phi_43437_ = (_e3889 * _e4430);
                    }
                    let _e4433 = phi_43437_;
                    let _e4434 = dot(_e1430, _e3868);
                    local_146 = (_e3836 + (((_e2225 * max(_e4434, 0f)) * _e4433) + (_e4433 * ((pow(max(dot(_e1430, normalize((_e3868 + _e1440))), 0f), _e2328) * _e2332) * step(0f, _e4434)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e15174 = local_146;
                    phi_42386_ = _e15174;
                    phi_42382_ = (_e3838 + bitcast<u32>(1i));
                }
            }
            let _e15218 = local_149;
            phi_42384_ = _e15218;
        }
        let _e4452 = phi_42384_;
        phi_43015_ = vec3<f32>(0f, 0f, 0f);
        phi_42383_ = _e4452;
    } else {
        if _e459 {
            phi_41025_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e609.x > 0f) {
                let _e4457 = textureSampleGrad(global_32, global_7, _e607, _e605.xy, _e605.zw);
                phi_41025_ = (_e4457 * _e609.x);
            }
            let _e4460 = phi_41025_;
            phi_41039_ = _e4460;
            if (_e609.y > 0f) {
                let _e4465 = textureSampleGrad(global_32, global_7, _e603, _e601.xy, _e601.zw);
                phi_41039_ = (_e4460 + (_e4465 * _e609.y));
            }
            let _e4469 = phi_41039_;
            phi_41040_ = _e4469;
            if (_e609.z > 0f) {
                let _e4474 = textureSampleGrad(global_32, global_7, _e599, _e597.xy, _e597.zw);
                phi_41040_ = (_e4469 + (_e4474 * _e609.z));
            }
            let _e4478 = phi_41040_;
            phi_41041_ = _e4478;
        } else {
            let _e4479 = textureSample(global_32, global_7, _e455);
            phi_41041_ = _e4479;
        }
        let _e4481 = phi_41041_;
        let _e4484 = global_10.member_4[0u];
        let _e4488 = global_33[1u];
        let _e4490 = clamp(((_e4484 * _e4481.z) * _e4488), 0f, 1f);
        let _e4493 = global_10.member_4[1u];
        let _e4497 = global_33[0u];
        let _e4499 = clamp(((_e4493 * _e4481.y) * _e4497), 0.045f, 1f);
        phi_41258_ = _e4490;
        phi_41257_ = _e4499;
        if (_e1056 > 0f) {
            phi_41258_ = mix(_e4490, _e1054.y, _e1056);
            phi_41257_ = mix(_e4499, max(_e1054.x, 0.045f), _e1056);
        }
        let _e4507 = phi_41258_;
        let _e4509 = phi_41257_;
        let _e4512 = global_24.member_1[2u];
        if (_e4512 > 0.5f) {
            let _e4515 = ((_e441 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e4516 = length(_e4515);
            let _e4519 = global_24.member_4[3u];
            let _e4522 = global_24.member_5[3u];
            let _e4523 = (_e4516 > 1f);
            if _e4523 {
                phi_42023_ = (_e4515 / vec2(_e4516));
            } else {
                phi_42023_ = _e4515;
            }
            let _e4527 = phi_42023_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e4531 = asin(min(length(_e4527), 1f));
                    let _e4533 = asin(clamp(_e4519, 0.05f, 0.95f));
                    let _e4535 = min((_e4531 / _e4533), 1f);
                    let _e4537 = (1f - (_e4535 * _e4535));
                    let _e4543 = atan2(_e4527.y, (_e4527.x + 0.000000001f));
                    let _e4544 = sin(_e4531);
                    let _e4545 = cos(_e4543);
                    let _e4547 = sin(_e4543);
                    let _e4549 = cos(_e4531);
                    let _e4550 = vec3<f32>((_e4544 * _e4545), (_e4544 * _e4547), _e4549);
                    let _e4551 = (1f + ((0.08f * _e4537) * _e4537));
                    let _e4552 = (_e4550 * _e4551);
                    local_87 = _e4552;
                    local_88 = _e4552;
                    local_89 = _e4552;
                    local_90 = _e4552;
                    if (_e4531 >= _e4533) {
                        phi_42024_ = _e4550;
                        break;
                    }
                    phi_42024_ = normalize((_e4550 + ((vec3<f32>((_e4549 * _e4545), (_e4549 * _e4547), -(_e4544)) * (((0.32f * _e4535) * _e4537) / _e4533)) / vec3(_e4551))));
                    break;
                }
            }
            let _e4567 = phi_42024_;
            phi_42025_ = _e4567;
            if _e4523 {
                phi_42025_ = vec3<f32>(_e4567.x, _e4567.y, -(_e4567.z));
            }
            let _e4574 = phi_42025_;
            let _e4575 = global_12;
            let _e4576 = _e4575.xyz;
            if (dot(_e4576, _e4576) < 0.000000000001f) {
                let _e4581 = normalize((cross(_e1445, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_42030_ = _e1445;
                phi_42029_ = _e4581;
                phi_42028_ = cross(_e4581, _e1445);
            } else {
                let _e4583 = normalize(_e4576);
                let _e4586 = (_e1445 - (_e4583 * _e4574.x));
                let _e4587 = length(_e4586);
                let _e4588 = _e4574.yz;
                let _e4592 = (_e4588 / vec2(max(length(_e4588), 0.000001f)));
                if (_e4587 > 0.000001f) {
                    phi_42026_ = (_e4586 / vec3(_e4587));
                } else {
                    phi_42026_ = _e1445;
                }
                let _e4597 = phi_42026_;
                let _e4598 = cross(_e4583, _e4597);
                phi_42030_ = ((_e4597 * _e4592.y) + (_e4598 * _e4592.x));
                phi_42029_ = ((_e4597 * _e4592.x) - (_e4598 * _e4592.y));
                phi_42028_ = _e4583;
            }
            let _e4608 = phi_42030_;
            let _e4610 = phi_42029_;
            let _e4612 = phi_42028_;
            let _e4619 = global_24.member_6[2u];
            let _e4620 = (1.08f - _e4619);
            let _e4621 = (_e4516 < 1f);
            phi_15343_ = _e4621;
            if _e4621 {
                let _e4623 = local_87;
                phi_15343_ = (_e4623.z > _e4620);
            }
            let _e4627 = phi_15343_;
            if _e4627 {
                let _e4629 = refract(-(vec3<f32>(dot(_e1440, _e4612), dot(_e1440, _e4610), dot(_e1440, _e4608))), _e4574, 0.74850297f);
                phi_42034_ = _e4515;
                if (_e4629.z < -0.001f) {
                    let _e4633 = local_88;
                    let _e4639 = local_90;
                    phi_42034_ = (_e4633.xy + (_e4629.xy * ((_e4620 - _e4639.z) / _e4629.z)));
                }
                let _e4646 = phi_42034_;
                let _e4649 = length(_e4646);
                let _e4650 = smoothstep((_e4519 - 0.035f), (_e4519 + 0.015f), _e4649);
                let _e4652 = global_24.member_4;
                let _e4653 = _e4652.xyz;
                let _e4654 = (_e4649 / _e4519);
                let _e4658 = atan2(_e4646.y, (_e4646.x + 0.000000001f));
                let _e4661 = vec2<f32>(cos(_e4658), sin(_e4658));
                let _e4662 = (_e4661 * 26f);
                let _e4666 = vec3<f32>(_e4662.x, _e4662.y, (_e4654 * 2.2f));
                let _e4667 = floor(_e4666);
                let _e4668 = (_e4666 - _e4667);
                let _e4672 = ((_e4668 * _e4668) * (vec3<f32>(3f, 3f, 3f) - (_e4668 * 2f)));
                let _e4674 = bitcast<vec3<u32>>(vec3<i32>(_e4667));
                let _e4683 = ((((_e4674.x * 1597334677u) ^ (_e4674.y * 3812015801u)) ^ (_e4674.z * 2798796415u)) * 1597334677u);
                let _e4692 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(1f, 0f, 0f))));
                let _e4701 = ((((_e4692.x * 1597334677u) ^ (_e4692.y * 3812015801u)) ^ (_e4692.z * 2798796415u)) * 1597334677u);
                let _e4712 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(0f, 1f, 0f))));
                let _e4721 = ((((_e4712.x * 1597334677u) ^ (_e4712.y * 3812015801u)) ^ (_e4712.z * 2798796415u)) * 1597334677u);
                let _e4730 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(1f, 1f, 0f))));
                let _e4739 = ((((_e4730.x * 1597334677u) ^ (_e4730.y * 3812015801u)) ^ (_e4730.z * 2798796415u)) * 1597334677u);
                let _e4751 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(0f, 0f, 1f))));
                let _e4760 = ((((_e4751.x * 1597334677u) ^ (_e4751.y * 3812015801u)) ^ (_e4751.z * 2798796415u)) * 1597334677u);
                let _e4769 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(1f, 0f, 1f))));
                let _e4778 = ((((_e4769.x * 1597334677u) ^ (_e4769.y * 3812015801u)) ^ (_e4769.z * 2798796415u)) * 1597334677u);
                let _e4788 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(0f, 1f, 1f))));
                let _e4797 = ((((_e4788.x * 1597334677u) ^ (_e4788.y * 3812015801u)) ^ (_e4788.z * 2798796415u)) * 1597334677u);
                let _e4806 = bitcast<vec3<u32>>(vec3<i32>((_e4667 + vec3<f32>(1f, 1f, 1f))));
                let _e4815 = ((((_e4806.x * 1597334677u) ^ (_e4806.y * 3812015801u)) ^ (_e4806.z * 2798796415u)) * 1597334677u);
                let _e4827 = (_e4661 * 61f);
                let _e4832 = vec3<f32>(_e4827.x, _e4827.y, ((_e4654 * 4f) + 7f));
                let _e4833 = floor(_e4832);
                let _e4834 = (_e4832 - _e4833);
                let _e4838 = ((_e4834 * _e4834) * (vec3<f32>(3f, 3f, 3f) - (_e4834 * 2f)));
                let _e4840 = bitcast<vec3<u32>>(vec3<i32>(_e4833));
                let _e4849 = ((((_e4840.x * 1597334677u) ^ (_e4840.y * 3812015801u)) ^ (_e4840.z * 2798796415u)) * 1597334677u);
                let _e4858 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(1f, 0f, 0f))));
                let _e4867 = ((((_e4858.x * 1597334677u) ^ (_e4858.y * 3812015801u)) ^ (_e4858.z * 2798796415u)) * 1597334677u);
                let _e4878 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(0f, 1f, 0f))));
                let _e4887 = ((((_e4878.x * 1597334677u) ^ (_e4878.y * 3812015801u)) ^ (_e4878.z * 2798796415u)) * 1597334677u);
                let _e4896 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(1f, 1f, 0f))));
                let _e4905 = ((((_e4896.x * 1597334677u) ^ (_e4896.y * 3812015801u)) ^ (_e4896.z * 2798796415u)) * 1597334677u);
                let _e4917 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(0f, 0f, 1f))));
                let _e4926 = ((((_e4917.x * 1597334677u) ^ (_e4917.y * 3812015801u)) ^ (_e4917.z * 2798796415u)) * 1597334677u);
                let _e4935 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(1f, 0f, 1f))));
                let _e4944 = ((((_e4935.x * 1597334677u) ^ (_e4935.y * 3812015801u)) ^ (_e4935.z * 2798796415u)) * 1597334677u);
                let _e4954 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(0f, 1f, 1f))));
                let _e4963 = ((((_e4954.x * 1597334677u) ^ (_e4954.y * 3812015801u)) ^ (_e4954.z * 2798796415u)) * 1597334677u);
                let _e4972 = bitcast<vec3<u32>>(vec3<i32>((_e4833 + vec3<f32>(1f, 1f, 1f))));
                let _e4981 = ((((_e4972.x * 1597334677u) ^ (_e4972.y * 3812015801u)) ^ (_e4972.z * 2798796415u)) * 1597334677u);
                let _e4994 = (_e4661 * 9f);
                let _e4999 = vec3<f32>(_e4994.x, _e4994.y, ((_e4654 * 7f) + 3f));
                let _e5000 = floor(_e4999);
                let _e5001 = (_e4999 - _e5000);
                let _e5005 = ((_e5001 * _e5001) * (vec3<f32>(3f, 3f, 3f) - (_e5001 * 2f)));
                let _e5007 = bitcast<vec3<u32>>(vec3<i32>(_e5000));
                let _e5016 = ((((_e5007.x * 1597334677u) ^ (_e5007.y * 3812015801u)) ^ (_e5007.z * 2798796415u)) * 1597334677u);
                let _e5025 = bitcast<vec3<u32>>(vec3<i32>((_e5000 + vec3<f32>(1f, 0f, 0f))));
                let _e5034 = ((((_e5025.x * 1597334677u) ^ (_e5025.y * 3812015801u)) ^ (_e5025.z * 2798796415u)) * 1597334677u);
                let _e5045 = bitcast<vec3<u32>>(vec3<i32>((_e5000 + vec3<f32>(0f, 1f, 0f))));
                let _e5054 = ((((_e5045.x * 1597334677u) ^ (_e5045.y * 3812015801u)) ^ (_e5045.z * 2798796415u)) * 1597334677u);
                let _e5063 = bitcast<vec3<u32>>(vec3<i32>((_e5000 + vec3<f32>(1f, 1f, 0f))));
                let _e5072 = ((((_e5063.x * 1597334677u) ^ (_e5063.y * 3812015801u)) ^ (_e5063.z * 2798796415u)) * 1597334677u);
                let _e5084 = bitcast<vec3<u32>>(vec3<i32>((_e5000 + vec3<f32>(0f, 0f, 1f))));
                let _e5093 = ((((_e5084.x * 1597334677u) ^ (_e5084.y * 3812015801u)) ^ (_e5084.z * 2798796415u)) * 1597334677u);
                let _e5102 = bitcast<vec3<u32>>(vec3<i32>((_e5000 + vec3<f32>(1f, 0f, 1f))));
                let _e5111 = ((((_e5102.x * 1597334677u) ^ (_e5102.y * 3812015801u)) ^ (_e5102.z * 2798796415u)) * 1597334677u);
                let _e5121 = bitcast<vec3<u32>>(vec3<i32>((_e5000 + vec3<f32>(0f, 1f, 1f))));
                let _e5130 = ((((_e5121.x * 1597334677u) ^ (_e5121.y * 3812015801u)) ^ (_e5121.z * 2798796415u)) * 1597334677u);
                let _e5139 = bitcast<vec3<u32>>(vec3<i32>((_e5000 + vec3<f32>(1f, 1f, 1f))));
                let _e5148 = ((((_e5139.x * 1597334677u) ^ (_e5139.y * 3812015801u)) ^ (_e5139.z * 2798796415u)) * 1597334677u);
                let _e5178 = global_24.member_6[0u];
                let _e5190 = global_24.member_5;
                let _e5198 = (_e4515 / vec2(max(_e4516, 0.0001f)));
                let _e5199 = (_e5198 * 6f);
                let _e5204 = vec3<f32>(_e5199.x, _e5199.y, ((_e4516 * 2.2f) + 1.7f));
                let _e5205 = floor(_e5204);
                let _e5206 = (_e5204 - _e5205);
                let _e5210 = ((_e5206 * _e5206) * (vec3<f32>(3f, 3f, 3f) - (_e5206 * 2f)));
                let _e5212 = bitcast<vec3<u32>>(vec3<i32>(_e5205));
                let _e5221 = ((((_e5212.x * 1597334677u) ^ (_e5212.y * 3812015801u)) ^ (_e5212.z * 2798796415u)) * 1597334677u);
                let _e5230 = bitcast<vec3<u32>>(vec3<i32>((_e5205 + vec3<f32>(1f, 0f, 0f))));
                let _e5239 = ((((_e5230.x * 1597334677u) ^ (_e5230.y * 3812015801u)) ^ (_e5230.z * 2798796415u)) * 1597334677u);
                let _e5250 = bitcast<vec3<u32>>(vec3<i32>((_e5205 + vec3<f32>(0f, 1f, 0f))));
                let _e5259 = ((((_e5250.x * 1597334677u) ^ (_e5250.y * 3812015801u)) ^ (_e5250.z * 2798796415u)) * 1597334677u);
                let _e5268 = bitcast<vec3<u32>>(vec3<i32>((_e5205 + vec3<f32>(1f, 1f, 0f))));
                let _e5277 = ((((_e5268.x * 1597334677u) ^ (_e5268.y * 3812015801u)) ^ (_e5268.z * 2798796415u)) * 1597334677u);
                let _e5289 = bitcast<vec3<u32>>(vec3<i32>((_e5205 + vec3<f32>(0f, 0f, 1f))));
                let _e5298 = ((((_e5289.x * 1597334677u) ^ (_e5289.y * 3812015801u)) ^ (_e5289.z * 2798796415u)) * 1597334677u);
                let _e5307 = bitcast<vec3<u32>>(vec3<i32>((_e5205 + vec3<f32>(1f, 0f, 1f))));
                let _e5316 = ((((_e5307.x * 1597334677u) ^ (_e5307.y * 3812015801u)) ^ (_e5307.z * 2798796415u)) * 1597334677u);
                let _e5326 = bitcast<vec3<u32>>(vec3<i32>((_e5205 + vec3<f32>(0f, 1f, 1f))));
                let _e5335 = ((((_e5326.x * 1597334677u) ^ (_e5326.y * 3812015801u)) ^ (_e5326.z * 2798796415u)) * 1597334677u);
                let _e5344 = bitcast<vec3<u32>>(vec3<i32>((_e5205 + vec3<f32>(1f, 1f, 1f))));
                let _e5353 = ((((_e5344.x * 1597334677u) ^ (_e5344.y * 3812015801u)) ^ (_e5344.z * 2798796415u)) * 1597334677u);
                let _e5364 = (_e5198 * 15f);
                let _e5369 = vec3<f32>(_e5364.x, _e5364.y, ((_e4516 * 5f) + 9.3f));
                let _e5370 = floor(_e5369);
                let _e5371 = (_e5369 - _e5370);
                let _e5375 = ((_e5371 * _e5371) * (vec3<f32>(3f, 3f, 3f) - (_e5371 * 2f)));
                let _e5377 = bitcast<vec3<u32>>(vec3<i32>(_e5370));
                let _e5386 = ((((_e5377.x * 1597334677u) ^ (_e5377.y * 3812015801u)) ^ (_e5377.z * 2798796415u)) * 1597334677u);
                let _e5395 = bitcast<vec3<u32>>(vec3<i32>((_e5370 + vec3<f32>(1f, 0f, 0f))));
                let _e5404 = ((((_e5395.x * 1597334677u) ^ (_e5395.y * 3812015801u)) ^ (_e5395.z * 2798796415u)) * 1597334677u);
                let _e5415 = bitcast<vec3<u32>>(vec3<i32>((_e5370 + vec3<f32>(0f, 1f, 0f))));
                let _e5424 = ((((_e5415.x * 1597334677u) ^ (_e5415.y * 3812015801u)) ^ (_e5415.z * 2798796415u)) * 1597334677u);
                let _e5433 = bitcast<vec3<u32>>(vec3<i32>((_e5370 + vec3<f32>(1f, 1f, 0f))));
                let _e5442 = ((((_e5433.x * 1597334677u) ^ (_e5433.y * 3812015801u)) ^ (_e5433.z * 2798796415u)) * 1597334677u);
                let _e5454 = bitcast<vec3<u32>>(vec3<i32>((_e5370 + vec3<f32>(0f, 0f, 1f))));
                let _e5463 = ((((_e5454.x * 1597334677u) ^ (_e5454.y * 3812015801u)) ^ (_e5454.z * 2798796415u)) * 1597334677u);
                let _e5472 = bitcast<vec3<u32>>(vec3<i32>((_e5370 + vec3<f32>(1f, 0f, 1f))));
                let _e5481 = ((((_e5472.x * 1597334677u) ^ (_e5472.y * 3812015801u)) ^ (_e5472.z * 2798796415u)) * 1597334677u);
                let _e5491 = bitcast<vec3<u32>>(vec3<i32>((_e5370 + vec3<f32>(0f, 1f, 1f))));
                let _e5500 = ((((_e5491.x * 1597334677u) ^ (_e5491.y * 3812015801u)) ^ (_e5491.z * 2798796415u)) * 1597334677u);
                let _e5509 = bitcast<vec3<u32>>(vec3<i32>((_e5370 + vec3<f32>(1f, 1f, 1f))));
                let _e5518 = ((((_e5509.x * 1597334677u) ^ (_e5509.y * 3812015801u)) ^ (_e5509.z * 2798796415u)) * 1597334677u);
                let _e5548 = global_24.member_6[1u];
                phi_42041_ = _e4650;
                phi_42039_ = (1f - _e4650);
                phi_42035_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e4653 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e4683 ^ (_e4683 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4701 ^ (_e4701 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4672.x), mix((f32(((_e4721 ^ (_e4721 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4739 ^ (_e4739 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4672.x), _e4672.y), mix(mix((f32(((_e4760 ^ (_e4760 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4778 ^ (_e4778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4672.x), mix((f32(((_e4797 ^ (_e4797 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4815 ^ (_e4815 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4672.x), _e4672.y), _e4672.z) * 0.65f) + (mix(mix(mix((f32(((_e4849 ^ (_e4849 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4867 ^ (_e4867 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4838.x), mix((f32(((_e4887 ^ (_e4887 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4905 ^ (_e4905 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4838.x), _e4838.y), mix(mix((f32(((_e4926 ^ (_e4926 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4944 ^ (_e4944 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4838.x), mix((f32(((_e4963 ^ (_e4963 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4981 ^ (_e4981 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4838.x), _e4838.y), _e4838.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e5016 ^ (_e5016 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5034 ^ (_e5034 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5005.x), mix((f32(((_e5054 ^ (_e5054 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5072 ^ (_e5072 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5005.x), _e5005.y), mix(mix((f32(((_e5093 ^ (_e5093 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5111 ^ (_e5111 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5005.x), mix((f32(((_e5130 ^ (_e5130 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5148 ^ (_e5148 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5005.x), _e5005.y), _e5005.z)))), ((_e4653 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e4654 - (_e4522 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e5178 * 0.85f) * smoothstep(0.72f, 1f, _e4654)))), vec3(smoothstep((_e4522 - 0.025f), (_e4522 + 0.025f), _e4654))), (mix((_e5190.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4516)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5221 ^ (_e5221 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5239 ^ (_e5239 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5210.x), mix((f32(((_e5259 ^ (_e5259 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5277 ^ (_e5277 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5210.x), _e5210.y), mix(mix((f32(((_e5298 ^ (_e5298 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5316 ^ (_e5316 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5210.x), mix((f32(((_e5335 ^ (_e5335 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5353 ^ (_e5353 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5210.x), _e5210.y), _e5210.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5386 ^ (_e5386 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5404 ^ (_e5404 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5375.x), mix((f32(((_e5424 ^ (_e5424 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5442 ^ (_e5442 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5375.x), _e5375.y), mix(mix((f32(((_e5463 ^ (_e5463 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5481 ^ (_e5481 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5375.x), mix((f32(((_e5500 ^ (_e5500 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5518 ^ (_e5518 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5375.x), _e5375.y), _e5375.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4516))) * smoothstep((_e4519 + 0.08f), 0.95f, _e4516)) * _e5548) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e5178))), vec3(_e4650));
            } else {
                let _e5561 = global_24.member_5;
                let _e5569 = (_e4515 / vec2(max(_e4516, 0.0001f)));
                let _e5570 = (_e5569 * 6f);
                let _e5575 = vec3<f32>(_e5570.x, _e5570.y, ((_e4516 * 2.2f) + 1.7f));
                let _e5576 = floor(_e5575);
                let _e5577 = (_e5575 - _e5576);
                let _e5581 = ((_e5577 * _e5577) * (vec3<f32>(3f, 3f, 3f) - (_e5577 * 2f)));
                let _e5583 = bitcast<vec3<u32>>(vec3<i32>(_e5576));
                let _e5592 = ((((_e5583.x * 1597334677u) ^ (_e5583.y * 3812015801u)) ^ (_e5583.z * 2798796415u)) * 1597334677u);
                let _e5601 = bitcast<vec3<u32>>(vec3<i32>((_e5576 + vec3<f32>(1f, 0f, 0f))));
                let _e5610 = ((((_e5601.x * 1597334677u) ^ (_e5601.y * 3812015801u)) ^ (_e5601.z * 2798796415u)) * 1597334677u);
                let _e5621 = bitcast<vec3<u32>>(vec3<i32>((_e5576 + vec3<f32>(0f, 1f, 0f))));
                let _e5630 = ((((_e5621.x * 1597334677u) ^ (_e5621.y * 3812015801u)) ^ (_e5621.z * 2798796415u)) * 1597334677u);
                let _e5639 = bitcast<vec3<u32>>(vec3<i32>((_e5576 + vec3<f32>(1f, 1f, 0f))));
                let _e5648 = ((((_e5639.x * 1597334677u) ^ (_e5639.y * 3812015801u)) ^ (_e5639.z * 2798796415u)) * 1597334677u);
                let _e5660 = bitcast<vec3<u32>>(vec3<i32>((_e5576 + vec3<f32>(0f, 0f, 1f))));
                let _e5669 = ((((_e5660.x * 1597334677u) ^ (_e5660.y * 3812015801u)) ^ (_e5660.z * 2798796415u)) * 1597334677u);
                let _e5678 = bitcast<vec3<u32>>(vec3<i32>((_e5576 + vec3<f32>(1f, 0f, 1f))));
                let _e5687 = ((((_e5678.x * 1597334677u) ^ (_e5678.y * 3812015801u)) ^ (_e5678.z * 2798796415u)) * 1597334677u);
                let _e5697 = bitcast<vec3<u32>>(vec3<i32>((_e5576 + vec3<f32>(0f, 1f, 1f))));
                let _e5706 = ((((_e5697.x * 1597334677u) ^ (_e5697.y * 3812015801u)) ^ (_e5697.z * 2798796415u)) * 1597334677u);
                let _e5715 = bitcast<vec3<u32>>(vec3<i32>((_e5576 + vec3<f32>(1f, 1f, 1f))));
                let _e5724 = ((((_e5715.x * 1597334677u) ^ (_e5715.y * 3812015801u)) ^ (_e5715.z * 2798796415u)) * 1597334677u);
                let _e5735 = (_e5569 * 15f);
                let _e5740 = vec3<f32>(_e5735.x, _e5735.y, ((_e4516 * 5f) + 9.3f));
                let _e5741 = floor(_e5740);
                let _e5742 = (_e5740 - _e5741);
                let _e5746 = ((_e5742 * _e5742) * (vec3<f32>(3f, 3f, 3f) - (_e5742 * 2f)));
                let _e5748 = bitcast<vec3<u32>>(vec3<i32>(_e5741));
                let _e5757 = ((((_e5748.x * 1597334677u) ^ (_e5748.y * 3812015801u)) ^ (_e5748.z * 2798796415u)) * 1597334677u);
                let _e5766 = bitcast<vec3<u32>>(vec3<i32>((_e5741 + vec3<f32>(1f, 0f, 0f))));
                let _e5775 = ((((_e5766.x * 1597334677u) ^ (_e5766.y * 3812015801u)) ^ (_e5766.z * 2798796415u)) * 1597334677u);
                let _e5786 = bitcast<vec3<u32>>(vec3<i32>((_e5741 + vec3<f32>(0f, 1f, 0f))));
                let _e5795 = ((((_e5786.x * 1597334677u) ^ (_e5786.y * 3812015801u)) ^ (_e5786.z * 2798796415u)) * 1597334677u);
                let _e5804 = bitcast<vec3<u32>>(vec3<i32>((_e5741 + vec3<f32>(1f, 1f, 0f))));
                let _e5813 = ((((_e5804.x * 1597334677u) ^ (_e5804.y * 3812015801u)) ^ (_e5804.z * 2798796415u)) * 1597334677u);
                let _e5825 = bitcast<vec3<u32>>(vec3<i32>((_e5741 + vec3<f32>(0f, 0f, 1f))));
                let _e5834 = ((((_e5825.x * 1597334677u) ^ (_e5825.y * 3812015801u)) ^ (_e5825.z * 2798796415u)) * 1597334677u);
                let _e5843 = bitcast<vec3<u32>>(vec3<i32>((_e5741 + vec3<f32>(1f, 0f, 1f))));
                let _e5852 = ((((_e5843.x * 1597334677u) ^ (_e5843.y * 3812015801u)) ^ (_e5843.z * 2798796415u)) * 1597334677u);
                let _e5862 = bitcast<vec3<u32>>(vec3<i32>((_e5741 + vec3<f32>(0f, 1f, 1f))));
                let _e5871 = ((((_e5862.x * 1597334677u) ^ (_e5862.y * 3812015801u)) ^ (_e5862.z * 2798796415u)) * 1597334677u);
                let _e5880 = bitcast<vec3<u32>>(vec3<i32>((_e5741 + vec3<f32>(1f, 1f, 1f))));
                let _e5889 = ((((_e5880.x * 1597334677u) ^ (_e5880.y * 3812015801u)) ^ (_e5880.z * 2798796415u)) * 1597334677u);
                let _e5919 = global_24.member_6[1u];
                let _e5927 = global_24.member_6[0u];
                phi_42041_ = 1f;
                phi_42039_ = 0f;
                phi_42035_ = (mix((_e5561.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4516)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5592 ^ (_e5592 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5610 ^ (_e5610 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5581.x), mix((f32(((_e5630 ^ (_e5630 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5648 ^ (_e5648 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5581.x), _e5581.y), mix(mix((f32(((_e5669 ^ (_e5669 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5687 ^ (_e5687 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5581.x), mix((f32(((_e5706 ^ (_e5706 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5724 ^ (_e5724 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5581.x), _e5581.y), _e5581.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5757 ^ (_e5757 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5775 ^ (_e5775 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5746.x), mix((f32(((_e5795 ^ (_e5795 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5813 ^ (_e5813 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5746.x), _e5746.y), mix(mix((f32(((_e5834 ^ (_e5834 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5852 ^ (_e5852 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5746.x), mix((f32(((_e5871 ^ (_e5871 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5889 ^ (_e5889 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5746.x), _e5746.y), _e5746.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4516))) * smoothstep((_e4519 + 0.08f), 0.95f, _e4516)) * _e5919) * 1.4f), 0f, 0.8f))) * (1f - ((_e5927 * 0.35f) * (1f - smoothstep(_e4519, (_e4519 + 0.07f), _e4516)))));
            }
            let _e5936 = phi_42041_;
            let _e5938 = phi_42039_;
            let _e5940 = phi_42035_;
            let _e5957 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e4515.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e4515.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e4515.y))))), 0.2f, _e4523);
            let _e5958 = mix(1f, _e5957, 0.6f);
            let _e5959 = dot(_e1445, _e1434);
            let _e5976 = mix(_e1445, _e4608, vec3(_e5938));
            let _e5978 = reflect(-(_e1440), _e1445);
            let _e5981 = global.member_29[0u];
            let _e5982 = (_e5981 > 0.5f);
            if _e5982 {
                let _e5984 = global.member_29;
                let _e5991 = ((_e5984.z * _e5976.x) - (_e5984.w * _e5976.z));
                let _e5995 = ((_e5984.w * _e5976.x) + (_e5984.z * _e5976.z));
                let _e5999 = (1.092548f * _e5991);
                local_36 = array<f32, 9>(0.282095f, (0.488603f * _e5976.y), (0.488603f * _e5995), (0.488603f * _e5991), (_e5999 * _e5976.y), ((1.092548f * _e5976.y) * _e5995), (0.315392f * (((3f * _e5995) * _e5995) - 1f)), (_e5999 * _e5995), (0.546274f * ((_e5991 * _e5991) - (_e5976.y * _e5976.y))));
                phi_42044_ = vec3<f32>(0f, 0f, 0f);
                phi_42043_ = 0i;
                loop {
                    let _e6014 = phi_42044_;
                    let _e6016 = phi_42043_;
                    local_91 = _e6014;
                    if (_e6016 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6020 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e6016, 0i)), 0i);
                        let _e6023 = local_36[_e6016];
                        phi_42044_ = (_e6014 + (_e6020.xyz * _e6023));
                        phi_42043_ = (_e6016 + 1i);
                    }
                }
                let _e6028 = local_91;
                let _e6032 = global.member_29[1u];
                let _e6050 = vec2<f32>(((atan2(((_e5984.z * _e5978.x) - (_e5984.w * _e5978.z)), -(((_e5984.w * _e5978.x) + (_e5984.z * _e5978.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5978.y, -1f, 1f)) * 0.31830987f));
                let _e6052 = ((_e6050 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e6053 = floor(_e6052);
                let _e6054 = (_e6052 - _e6053);
                let _e6056 = i32(_e6053.x);
                let _e6058 = i32(_e6053.y);
                phi_42045_ = _e6056;
                if (_e6056 < 0i) {
                    phi_42045_ = (_e6056 + 512i);
                }
                let _e6062 = phi_42045_;
                phi_42046_ = _e6062;
                if (_e6062 >= 512i) {
                    phi_42046_ = (_e6062 - 512i);
                }
                let _e6066 = phi_42046_;
                let _e6067 = (_e6066 + 1i);
                let _e6069 = select(_e6067, 0i, (_e6067 == 512i));
                let _e6071 = min((_e6058 + 1i), 255i);
                let _e6072 = max(_e6058, 0i);
                let _e6074 = textureLoad(global_6, vec2<i32>(_e6066, _e6072), 0i);
                let _e6077 = textureLoad(global_6, vec2<i32>(_e6069, _e6072), 0i);
                let _e6080 = textureLoad(global_6, vec2<i32>(_e6066, _e6071), 0i);
                let _e6083 = textureLoad(global_6, vec2<i32>(_e6069, _e6071), 0i);
                let _e6086 = vec3(_e6054.x);
                let _e6093 = ((_e6050 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e6094 = floor(_e6093);
                let _e6095 = (_e6093 - _e6094);
                let _e6097 = i32(_e6094.x);
                let _e6099 = i32(_e6094.y);
                phi_42052_ = _e6097;
                if (_e6097 < 0i) {
                    phi_42052_ = (_e6097 + 256i);
                }
                let _e6103 = phi_42052_;
                phi_42053_ = _e6103;
                if (_e6103 >= 256i) {
                    phi_42053_ = (_e6103 - 256i);
                }
                let _e6107 = phi_42053_;
                let _e6108 = (_e6107 + 1i);
                let _e6110 = select(_e6108, 0i, (_e6108 == 256i));
                let _e6112 = min((_e6099 + 1i), 127i);
                let _e6113 = max(_e6099, 0i);
                let _e6116 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6107, _e6113)), 0i);
                let _e6120 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6110, _e6113)), 0i);
                let _e6124 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6107, _e6112)), 0i);
                let _e6128 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6110, _e6112)), 0i);
                let _e6131 = vec3(_e6095.x);
                phi_42069_ = (mix(mix(mix(_e6074.xyz, _e6077.xyz, _e6086), mix(_e6080.xyz, _e6083.xyz, _e6086), vec3(_e6054.y)), mix(mix(_e6116.xyz, _e6120.xyz, _e6131), mix(_e6124.xyz, _e6128.xyz, _e6131), vec3(_e6095.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e6032);
                phi_42059_ = (max(_e6028, vec3<f32>(0f, 0f, 0f)) * _e6032);
            } else {
                let _e6140 = global.member_9;
                let _e6141 = _e6140.xyz;
                let _e6143 = global.member_8;
                let _e6144 = _e6143.xyz;
                let _e6152 = global.member_8[3u];
                let _e6153 = (mix(_e6141, _e6144, vec3(((_e5976.y * 0.5f) + 0.5f))) * _e6152);
                phi_42069_ = mix((mix(_e6141, _e6144, vec3(((_e5978.y * 0.5f) + 0.5f))) * _e6152), _e6153, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_42059_ = _e6153;
            }
            let _e6162 = phi_42069_;
            let _e6164 = phi_42059_;
            let _e6167 = global.member_34[1u];
            phi_42160_ = _e6164;
            if (_e6167 > 0.5f) {
                let _e6172 = global.member_34[0u];
                phi_42067_ = _e6164;
                phi_42066_ = 0i;
                loop {
                    let _e6175 = phi_42067_;
                    let _e6177 = phi_42066_;
                    local_150 = _e6175;
                    if (_e6177 < i32(_e6167)) {
                        let _e6180 = (8i * (i32(_e6172) + _e6177));
                        let _e6184 = global_5.member[(_e6180 + 3i)];
                        let _e6185 = bitcast<vec4<f32>>(_e6184);
                        let _e6188 = global_5.member[_e6180];
                        let _e6189 = bitcast<vec4<f32>>(_e6188);
                        let _e6193 = global_5.member[(_e6180 + 1i)];
                        let _e6194 = bitcast<vec4<f32>>(_e6193);
                        let _e6198 = global_5.member[(_e6180 + 2i)];
                        let _e6199 = bitcast<vec4<f32>>(_e6198);
                        let _e6200 = _e6189.xyz;
                        let _e6204 = _e6194.xyz;
                        let _e6208 = _e6199.xyz;
                        let _e6212 = vec3<f32>((dot(_e6200, _e1438) + _e6189.w), (dot(_e6204, _e1438) + _e6194.w), (dot(_e6208, _e1438) + _e6199.w));
                        let _e6213 = _e6185.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6217 = (_e6213 - abs(_e6212));
                                let _e6222 = min(_e6217.x, min(_e6217.y, _e6217.z));
                                if (_e6222 <= 0f) {
                                    phi_42351_ = 0f;
                                    break;
                                }
                                if (_e6185.w <= 0f) {
                                    phi_42351_ = 1f;
                                    break;
                                }
                                let _e6226 = min((_e6222 / _e6185.w), 1f);
                                phi_42351_ = ((_e6226 * _e6226) * (3f - (2f * _e6226)));
                                break;
                            }
                        }
                        let _e6232 = phi_42351_;
                        if (_e6232 <= 0f) {
                            phi_43625_ = _e6175;
                            continue;
                        }
                        let _e6237 = global_5.member[(_e6180 + 4i)];
                        let _e6239 = bitcast<vec4<f32>>(_e6237).xyz;
                        let _e6243 = global_5.member[(_e6180 + 5i)];
                        let _e6244 = bitcast<vec4<f32>>(_e6243);
                        let _e6249 = global_5.member[(_e6180 + 6i)][0u];
                        let _e6250 = bitcast<i32>(_e6249);
                        let _e6251 = dot(_e6200, _e5976);
                        let _e6252 = dot(_e6204, _e5976);
                        let _e6253 = dot(_e6208, _e5976);
                        let _e6254 = vec3<f32>(_e6251, _e6252, _e6253);
                        let _e6260 = ((_e1438 + (_e5976 * _e6244.x)) + (_e1440 * _e6244.y));
                        let _e6275 = clamp(((((vec3<f32>((dot(_e6200, _e6260) + _e6189.w), (dot(_e6204, _e6260) + _e6194.w), (dot(_e6208, _e6260) + _e6199.w)) + _e6213) / max((_e6213 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e6239) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e6239 - vec3<f32>(1f, 1f, 1f)));
                        let _e6276 = vec3<i32>(_e6239);
                        let _e6280 = min(vec3<i32>(_e6275), max((_e6276 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e6282 = (_e6275 - vec3<f32>(_e6280));
                        let _e6283 = (0.488603f * _e6252);
                        let _e6284 = (0.488603f * _e6253);
                        let _e6285 = (0.488603f * _e6251);
                        let _e6286 = (1.092548f * _e6251);
                        let _e6287 = (_e6286 * _e6252);
                        let _e6289 = ((1.092548f * _e6252) * _e6253);
                        let _e6293 = (0.315392f * (((3f * _e6253) * _e6253) - 1f));
                        let _e6294 = (_e6286 * _e6253);
                        let _e6298 = (0.546274f * ((_e6251 * _e6251) - (_e6252 * _e6252)));
                        let _e6299 = (_e6276 - vec3<i32>(1i, 1i, 1i));
                        let _e6300 = min(_e6280, _e6299);
                        let _e6311 = (_e6250 + ((_e6300.x + (_e6276.x * (_e6300.y + (_e6276.y * _e6300.z)))) * 4i));
                        let _e6312 = (vec3<f32>(1f, 1f, 1f) - _e6282);
                        let _e6319 = ((((((vec3<f32>(_e6300) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6239) * _e6213) * 2f) - _e6213) - _e6212);
                        let _e6325 = (dot((_e6319 * inverseSqrt(max(dot(_e6319, _e6319), 0.0000000001f))), _e6254) + 1f);
                        let _e6328 = (_e6312.x * _e6312.y);
                        let _e6335 = (_e6311 + 3i);
                        let _e6339 = global_5.member[_e6335][1u];
                        let _e6344 = (((_e6328 * _e6312.z) * ((0.25f * (_e6325 * _e6325)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6339).y > 0.5f)));
                        let _e6347 = global_5.member[_e6311];
                        let _e6351 = global_5.member[(_e6311 + 1i)];
                        let _e6355 = global_5.member[(_e6311 + 2i)];
                        let _e6358 = global_5.member[_e6335];
                        let _e6360 = unpack2x16float(_e6347.x);
                        let _e6362 = unpack2x16float(_e6347.y);
                        let _e6364 = unpack2x16float(_e6347.z);
                        let _e6366 = unpack2x16float(_e6347.w);
                        let _e6368 = unpack2x16float(_e6351.x);
                        let _e6370 = unpack2x16float(_e6351.y);
                        let _e6372 = unpack2x16float(_e6351.z);
                        let _e6374 = unpack2x16float(_e6351.w);
                        let _e6376 = unpack2x16float(_e6355.x);
                        let _e6378 = unpack2x16float(_e6355.y);
                        let _e6380 = unpack2x16float(_e6355.z);
                        let _e6382 = unpack2x16float(_e6355.w);
                        let _e6384 = unpack2x16float(_e6358.x);
                        let _e6440 = ((((((((((vec3<f32>(_e6360.x, _e6360.y, _e6362.x) * 0.282095f) + (vec3<f32>(_e6362.y, _e6364.x, _e6364.y) * _e6283)) + (vec3<f32>(_e6366.x, _e6366.y, _e6368.x) * _e6284)) + (vec3<f32>(_e6368.y, _e6370.x, _e6370.y) * _e6285)) + (vec3<f32>(_e6372.x, _e6372.y, _e6374.x) * _e6287)) + (vec3<f32>(_e6374.y, _e6376.x, _e6376.y) * _e6289)) + (vec3<f32>(_e6378.x, _e6378.y, _e6380.x) * _e6293)) + (vec3<f32>(_e6380.y, _e6382.x, _e6382.y) * _e6294)) + (vec3<f32>(_e6384.x, _e6384.y, unpack2x16float(_e6358.y).x) * _e6298)) * _e6344);
                        let _e6446 = min((_e6280 + vec3<i32>(1i, 0i, 0i)), _e6299);
                        let _e6455 = (_e6250 + ((_e6446.x + (_e6276.x * (_e6446.y + (_e6276.y * _e6446.z)))) * 4i));
                        let _e6462 = ((((((vec3<f32>(_e6446) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6239) * _e6213) * 2f) - _e6213) - _e6212);
                        let _e6468 = (dot((_e6462 * inverseSqrt(max(dot(_e6462, _e6462), 0.0000000001f))), _e6254) + 1f);
                        let _e6470 = (_e6282.x * _e6312.y);
                        let _e6476 = (_e6455 + 3i);
                        let _e6480 = global_5.member[_e6476][1u];
                        let _e6485 = (((_e6470 * _e6312.z) * ((0.25f * (_e6468 * _e6468)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6480).y > 0.5f)));
                        let _e6488 = global_5.member[_e6455];
                        let _e6492 = global_5.member[(_e6455 + 1i)];
                        let _e6496 = global_5.member[(_e6455 + 2i)];
                        let _e6499 = global_5.member[_e6476];
                        let _e6501 = unpack2x16float(_e6488.x);
                        let _e6503 = unpack2x16float(_e6488.y);
                        let _e6505 = unpack2x16float(_e6488.z);
                        let _e6507 = unpack2x16float(_e6488.w);
                        let _e6509 = unpack2x16float(_e6492.x);
                        let _e6511 = unpack2x16float(_e6492.y);
                        let _e6513 = unpack2x16float(_e6492.z);
                        let _e6515 = unpack2x16float(_e6492.w);
                        let _e6517 = unpack2x16float(_e6496.x);
                        let _e6519 = unpack2x16float(_e6496.y);
                        let _e6521 = unpack2x16float(_e6496.z);
                        let _e6523 = unpack2x16float(_e6496.w);
                        let _e6525 = unpack2x16float(_e6499.x);
                        let _e6581 = ((((((((((vec3<f32>(_e6501.x, _e6501.y, _e6503.x) * 0.282095f) + (vec3<f32>(_e6503.y, _e6505.x, _e6505.y) * _e6283)) + (vec3<f32>(_e6507.x, _e6507.y, _e6509.x) * _e6284)) + (vec3<f32>(_e6509.y, _e6511.x, _e6511.y) * _e6285)) + (vec3<f32>(_e6513.x, _e6513.y, _e6515.x) * _e6287)) + (vec3<f32>(_e6515.y, _e6517.x, _e6517.y) * _e6289)) + (vec3<f32>(_e6519.x, _e6519.y, _e6521.x) * _e6293)) + (vec3<f32>(_e6521.y, _e6523.x, _e6523.y) * _e6294)) + (vec3<f32>(_e6525.x, _e6525.y, unpack2x16float(_e6499.y).x) * _e6298)) * _e6485);
                        let _e6588 = min((_e6280 + vec3<i32>(0i, 1i, 0i)), _e6299);
                        let _e6597 = (_e6250 + ((_e6588.x + (_e6276.x * (_e6588.y + (_e6276.y * _e6588.z)))) * 4i));
                        let _e6604 = ((((((vec3<f32>(_e6588) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6239) * _e6213) * 2f) - _e6213) - _e6212);
                        let _e6610 = (dot((_e6604 * inverseSqrt(max(dot(_e6604, _e6604), 0.0000000001f))), _e6254) + 1f);
                        let _e6612 = (_e6312.x * _e6282.y);
                        let _e6618 = (_e6597 + 3i);
                        let _e6622 = global_5.member[_e6618][1u];
                        let _e6627 = (((_e6612 * _e6312.z) * ((0.25f * (_e6610 * _e6610)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6622).y > 0.5f)));
                        let _e6630 = global_5.member[_e6597];
                        let _e6634 = global_5.member[(_e6597 + 1i)];
                        let _e6638 = global_5.member[(_e6597 + 2i)];
                        let _e6641 = global_5.member[_e6618];
                        let _e6643 = unpack2x16float(_e6630.x);
                        let _e6645 = unpack2x16float(_e6630.y);
                        let _e6647 = unpack2x16float(_e6630.z);
                        let _e6649 = unpack2x16float(_e6630.w);
                        let _e6651 = unpack2x16float(_e6634.x);
                        let _e6653 = unpack2x16float(_e6634.y);
                        let _e6655 = unpack2x16float(_e6634.z);
                        let _e6657 = unpack2x16float(_e6634.w);
                        let _e6659 = unpack2x16float(_e6638.x);
                        let _e6661 = unpack2x16float(_e6638.y);
                        let _e6663 = unpack2x16float(_e6638.z);
                        let _e6665 = unpack2x16float(_e6638.w);
                        let _e6667 = unpack2x16float(_e6641.x);
                        let _e6723 = ((((((((((vec3<f32>(_e6643.x, _e6643.y, _e6645.x) * 0.282095f) + (vec3<f32>(_e6645.y, _e6647.x, _e6647.y) * _e6283)) + (vec3<f32>(_e6649.x, _e6649.y, _e6651.x) * _e6284)) + (vec3<f32>(_e6651.y, _e6653.x, _e6653.y) * _e6285)) + (vec3<f32>(_e6655.x, _e6655.y, _e6657.x) * _e6287)) + (vec3<f32>(_e6657.y, _e6659.x, _e6659.y) * _e6289)) + (vec3<f32>(_e6661.x, _e6661.y, _e6663.x) * _e6293)) + (vec3<f32>(_e6663.y, _e6665.x, _e6665.y) * _e6294)) + (vec3<f32>(_e6667.x, _e6667.y, unpack2x16float(_e6641.y).x) * _e6298)) * _e6627);
                        let _e6730 = min((_e6280 + vec3<i32>(1i, 1i, 0i)), _e6299);
                        let _e6739 = (_e6250 + ((_e6730.x + (_e6276.x * (_e6730.y + (_e6276.y * _e6730.z)))) * 4i));
                        let _e6746 = ((((((vec3<f32>(_e6730) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6239) * _e6213) * 2f) - _e6213) - _e6212);
                        let _e6752 = (dot((_e6746 * inverseSqrt(max(dot(_e6746, _e6746), 0.0000000001f))), _e6254) + 1f);
                        let _e6753 = (_e6282.x * _e6282.y);
                        let _e6759 = (_e6739 + 3i);
                        let _e6763 = global_5.member[_e6759][1u];
                        let _e6768 = (((_e6753 * _e6312.z) * ((0.25f * (_e6752 * _e6752)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6763).y > 0.5f)));
                        let _e6771 = global_5.member[_e6739];
                        let _e6775 = global_5.member[(_e6739 + 1i)];
                        let _e6779 = global_5.member[(_e6739 + 2i)];
                        let _e6782 = global_5.member[_e6759];
                        let _e6784 = unpack2x16float(_e6771.x);
                        let _e6786 = unpack2x16float(_e6771.y);
                        let _e6788 = unpack2x16float(_e6771.z);
                        let _e6790 = unpack2x16float(_e6771.w);
                        let _e6792 = unpack2x16float(_e6775.x);
                        let _e6794 = unpack2x16float(_e6775.y);
                        let _e6796 = unpack2x16float(_e6775.z);
                        let _e6798 = unpack2x16float(_e6775.w);
                        let _e6800 = unpack2x16float(_e6779.x);
                        let _e6802 = unpack2x16float(_e6779.y);
                        let _e6804 = unpack2x16float(_e6779.z);
                        let _e6806 = unpack2x16float(_e6779.w);
                        let _e6808 = unpack2x16float(_e6782.x);
                        let _e6864 = ((((((((((vec3<f32>(_e6784.x, _e6784.y, _e6786.x) * 0.282095f) + (vec3<f32>(_e6786.y, _e6788.x, _e6788.y) * _e6283)) + (vec3<f32>(_e6790.x, _e6790.y, _e6792.x) * _e6284)) + (vec3<f32>(_e6792.y, _e6794.x, _e6794.y) * _e6285)) + (vec3<f32>(_e6796.x, _e6796.y, _e6798.x) * _e6287)) + (vec3<f32>(_e6798.y, _e6800.x, _e6800.y) * _e6289)) + (vec3<f32>(_e6802.x, _e6802.y, _e6804.x) * _e6293)) + (vec3<f32>(_e6804.y, _e6806.x, _e6806.y) * _e6294)) + (vec3<f32>(_e6808.x, _e6808.y, unpack2x16float(_e6782.y).x) * _e6298)) * _e6768);
                        let _e6871 = min((_e6280 + vec3<i32>(0i, 0i, 1i)), _e6299);
                        let _e6880 = (_e6250 + ((_e6871.x + (_e6276.x * (_e6871.y + (_e6276.y * _e6871.z)))) * 4i));
                        let _e6887 = ((((((vec3<f32>(_e6871) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6239) * _e6213) * 2f) - _e6213) - _e6212);
                        let _e6893 = (dot((_e6887 * inverseSqrt(max(dot(_e6887, _e6887), 0.0000000001f))), _e6254) + 1f);
                        let _e6900 = (_e6880 + 3i);
                        let _e6904 = global_5.member[_e6900][1u];
                        let _e6909 = (((_e6328 * _e6282.z) * ((0.25f * (_e6893 * _e6893)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6904).y > 0.5f)));
                        let _e6912 = global_5.member[_e6880];
                        let _e6916 = global_5.member[(_e6880 + 1i)];
                        let _e6920 = global_5.member[(_e6880 + 2i)];
                        let _e6923 = global_5.member[_e6900];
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
                        let _e7005 = ((((((((((vec3<f32>(_e6925.x, _e6925.y, _e6927.x) * 0.282095f) + (vec3<f32>(_e6927.y, _e6929.x, _e6929.y) * _e6283)) + (vec3<f32>(_e6931.x, _e6931.y, _e6933.x) * _e6284)) + (vec3<f32>(_e6933.y, _e6935.x, _e6935.y) * _e6285)) + (vec3<f32>(_e6937.x, _e6937.y, _e6939.x) * _e6287)) + (vec3<f32>(_e6939.y, _e6941.x, _e6941.y) * _e6289)) + (vec3<f32>(_e6943.x, _e6943.y, _e6945.x) * _e6293)) + (vec3<f32>(_e6945.y, _e6947.x, _e6947.y) * _e6294)) + (vec3<f32>(_e6949.x, _e6949.y, unpack2x16float(_e6923.y).x) * _e6298)) * _e6909);
                        let _e7012 = min((_e6280 + vec3<i32>(1i, 0i, 1i)), _e6299);
                        let _e7021 = (_e6250 + ((_e7012.x + (_e6276.x * (_e7012.y + (_e6276.y * _e7012.z)))) * 4i));
                        let _e7028 = ((((((vec3<f32>(_e7012) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6239) * _e6213) * 2f) - _e6213) - _e6212);
                        let _e7034 = (dot((_e7028 * inverseSqrt(max(dot(_e7028, _e7028), 0.0000000001f))), _e6254) + 1f);
                        let _e7040 = (_e7021 + 3i);
                        let _e7044 = global_5.member[_e7040][1u];
                        let _e7049 = (((_e6470 * _e6282.z) * ((0.25f * (_e7034 * _e7034)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7044).y > 0.5f)));
                        let _e7052 = global_5.member[_e7021];
                        let _e7056 = global_5.member[(_e7021 + 1i)];
                        let _e7060 = global_5.member[(_e7021 + 2i)];
                        let _e7063 = global_5.member[_e7040];
                        let _e7065 = unpack2x16float(_e7052.x);
                        let _e7067 = unpack2x16float(_e7052.y);
                        let _e7069 = unpack2x16float(_e7052.z);
                        let _e7071 = unpack2x16float(_e7052.w);
                        let _e7073 = unpack2x16float(_e7056.x);
                        let _e7075 = unpack2x16float(_e7056.y);
                        let _e7077 = unpack2x16float(_e7056.z);
                        let _e7079 = unpack2x16float(_e7056.w);
                        let _e7081 = unpack2x16float(_e7060.x);
                        let _e7083 = unpack2x16float(_e7060.y);
                        let _e7085 = unpack2x16float(_e7060.z);
                        let _e7087 = unpack2x16float(_e7060.w);
                        let _e7089 = unpack2x16float(_e7063.x);
                        let _e7145 = ((((((((((vec3<f32>(_e7065.x, _e7065.y, _e7067.x) * 0.282095f) + (vec3<f32>(_e7067.y, _e7069.x, _e7069.y) * _e6283)) + (vec3<f32>(_e7071.x, _e7071.y, _e7073.x) * _e6284)) + (vec3<f32>(_e7073.y, _e7075.x, _e7075.y) * _e6285)) + (vec3<f32>(_e7077.x, _e7077.y, _e7079.x) * _e6287)) + (vec3<f32>(_e7079.y, _e7081.x, _e7081.y) * _e6289)) + (vec3<f32>(_e7083.x, _e7083.y, _e7085.x) * _e6293)) + (vec3<f32>(_e7085.y, _e7087.x, _e7087.y) * _e6294)) + (vec3<f32>(_e7089.x, _e7089.y, unpack2x16float(_e7063.y).x) * _e6298)) * _e7049);
                        let _e7152 = min((_e6280 + vec3<i32>(0i, 1i, 1i)), _e6299);
                        let _e7161 = (_e6250 + ((_e7152.x + (_e6276.x * (_e7152.y + (_e6276.y * _e7152.z)))) * 4i));
                        let _e7168 = ((((((vec3<f32>(_e7152) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6239) * _e6213) * 2f) - _e6213) - _e6212);
                        let _e7174 = (dot((_e7168 * inverseSqrt(max(dot(_e7168, _e7168), 0.0000000001f))), _e6254) + 1f);
                        let _e7180 = (_e7161 + 3i);
                        let _e7184 = global_5.member[_e7180][1u];
                        let _e7189 = (((_e6612 * _e6282.z) * ((0.25f * (_e7174 * _e7174)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7184).y > 0.5f)));
                        let _e7192 = global_5.member[_e7161];
                        let _e7196 = global_5.member[(_e7161 + 1i)];
                        let _e7200 = global_5.member[(_e7161 + 2i)];
                        let _e7203 = global_5.member[_e7180];
                        let _e7205 = unpack2x16float(_e7192.x);
                        let _e7207 = unpack2x16float(_e7192.y);
                        let _e7209 = unpack2x16float(_e7192.z);
                        let _e7211 = unpack2x16float(_e7192.w);
                        let _e7213 = unpack2x16float(_e7196.x);
                        let _e7215 = unpack2x16float(_e7196.y);
                        let _e7217 = unpack2x16float(_e7196.z);
                        let _e7219 = unpack2x16float(_e7196.w);
                        let _e7221 = unpack2x16float(_e7200.x);
                        let _e7223 = unpack2x16float(_e7200.y);
                        let _e7225 = unpack2x16float(_e7200.z);
                        let _e7227 = unpack2x16float(_e7200.w);
                        let _e7229 = unpack2x16float(_e7203.x);
                        let _e7285 = ((((((((((vec3<f32>(_e7205.x, _e7205.y, _e7207.x) * 0.282095f) + (vec3<f32>(_e7207.y, _e7209.x, _e7209.y) * _e6283)) + (vec3<f32>(_e7211.x, _e7211.y, _e7213.x) * _e6284)) + (vec3<f32>(_e7213.y, _e7215.x, _e7215.y) * _e6285)) + (vec3<f32>(_e7217.x, _e7217.y, _e7219.x) * _e6287)) + (vec3<f32>(_e7219.y, _e7221.x, _e7221.y) * _e6289)) + (vec3<f32>(_e7223.x, _e7223.y, _e7225.x) * _e6293)) + (vec3<f32>(_e7225.y, _e7227.x, _e7227.y) * _e6294)) + (vec3<f32>(_e7229.x, _e7229.y, unpack2x16float(_e7203.y).x) * _e6298)) * _e7189);
                        let _e7292 = min((_e6280 + vec3<i32>(1i, 1i, 1i)), _e6299);
                        let _e7301 = (_e6250 + ((_e7292.x + (_e6276.x * (_e7292.y + (_e6276.y * _e7292.z)))) * 4i));
                        let _e7308 = ((((((vec3<f32>(_e7292) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6239) * _e6213) * 2f) - _e6213) - _e6212);
                        let _e7314 = (dot((_e7308 * inverseSqrt(max(dot(_e7308, _e7308), 0.0000000001f))), _e6254) + 1f);
                        let _e7320 = (_e7301 + 3i);
                        let _e7324 = global_5.member[_e7320][1u];
                        let _e7329 = (((_e6753 * _e6282.z) * ((0.25f * (_e7314 * _e7314)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7324).y > 0.5f)));
                        let _e7332 = global_5.member[_e7301];
                        let _e7336 = global_5.member[(_e7301 + 1i)];
                        let _e7340 = global_5.member[(_e7301 + 2i)];
                        let _e7343 = global_5.member[_e7320];
                        let _e7345 = unpack2x16float(_e7332.x);
                        let _e7347 = unpack2x16float(_e7332.y);
                        let _e7349 = unpack2x16float(_e7332.z);
                        let _e7351 = unpack2x16float(_e7332.w);
                        let _e7353 = unpack2x16float(_e7336.x);
                        let _e7355 = unpack2x16float(_e7336.y);
                        let _e7357 = unpack2x16float(_e7336.z);
                        let _e7359 = unpack2x16float(_e7336.w);
                        let _e7361 = unpack2x16float(_e7340.x);
                        let _e7363 = unpack2x16float(_e7340.y);
                        let _e7365 = unpack2x16float(_e7340.z);
                        let _e7367 = unpack2x16float(_e7340.w);
                        let _e7369 = unpack2x16float(_e7343.x);
                        let _e7425 = ((((((((((vec3<f32>(_e7345.x, _e7345.y, _e7347.x) * 0.282095f) + (vec3<f32>(_e7347.y, _e7349.x, _e7349.y) * _e6283)) + (vec3<f32>(_e7351.x, _e7351.y, _e7353.x) * _e6284)) + (vec3<f32>(_e7353.y, _e7355.x, _e7355.y) * _e6285)) + (vec3<f32>(_e7357.x, _e7357.y, _e7359.x) * _e6287)) + (vec3<f32>(_e7359.y, _e7361.x, _e7361.y) * _e6289)) + (vec3<f32>(_e7363.x, _e7363.y, _e7365.x) * _e6293)) + (vec3<f32>(_e7365.y, _e7367.x, _e7367.y) * _e6294)) + (vec3<f32>(_e7369.x, _e7369.y, unpack2x16float(_e7343.y).x) * _e6298)) * _e7329);
                        let _e7430 = (((((((vec4<f32>(_e6440.x, _e6440.y, _e6440.z, _e6344) + vec4<f32>(_e6581.x, _e6581.y, _e6581.z, _e6485)) + vec4<f32>(_e6723.x, _e6723.y, _e6723.z, _e6627)) + vec4<f32>(_e6864.x, _e6864.y, _e6864.z, _e6768)) + vec4<f32>(_e7005.x, _e7005.y, _e7005.z, _e6909)) + vec4<f32>(_e7145.x, _e7145.y, _e7145.z, _e7049)) + vec4<f32>(_e7285.x, _e7285.y, _e7285.z, _e7189)) + vec4<f32>(_e7425.x, _e7425.y, _e7425.z, _e7329));
                        phi_43626_ = _e6175;
                        if (_e7430.w > 0.00001f) {
                            phi_43626_ = mix(_e6175, ((max(_e7430.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7430.w)) * _e6244.z), vec3(_e6232));
                        }
                        let _e7442 = phi_43626_;
                        phi_43625_ = _e7442;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7444 = phi_43625_;
                        phi_42067_ = _e7444;
                        phi_42066_ = (_e6177 + 1i);
                    }
                }
                let _e15257 = local_150;
                phi_42160_ = _e15257;
            }
            let _e7447 = phi_42160_;
            let _e7450 = global.member_34[0u];
            phi_42181_ = _e6162;
            if (_e7450 > 0.5f) {
                phi_42138_ = vec3<f32>(0f, 0f, 0f);
                phi_42072_ = 0f;
                phi_42071_ = 0i;
                loop {
                    let _e7454 = phi_42138_;
                    let _e7456 = phi_42072_;
                    let _e7458 = phi_42071_;
                    local_92 = _e7456;
                    local_93 = _e7454;
                    if (_e7458 < i32(_e7450)) {
                        if (_e7456 > 0.999f) {
                            break;
                        }
                        let _e7461 = (_e7458 * 8i);
                        let _e7464 = global_5.member[_e7461];
                        let _e7465 = bitcast<vec4<f32>>(_e7464);
                        let _e7469 = global_5.member[(_e7461 + 1i)];
                        let _e7470 = bitcast<vec4<f32>>(_e7469);
                        let _e7474 = global_5.member[(_e7461 + 2i)];
                        let _e7475 = bitcast<vec4<f32>>(_e7474);
                        let _e7476 = _e7465.xyz;
                        let _e7480 = _e7470.xyz;
                        let _e7484 = _e7475.xyz;
                        let _e7488 = vec3<f32>((dot(_e7476, _e1438) + _e7465.w), (dot(_e7480, _e1438) + _e7470.w), (dot(_e7484, _e1438) + _e7475.w));
                        let _e7492 = global_5.member[(_e7461 + 3i)];
                        let _e7493 = bitcast<vec4<f32>>(_e7492);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7498 = (_e7493.xyz - abs(_e7488));
                                let _e7503 = min(_e7498.x, min(_e7498.y, _e7498.z));
                                if (_e7503 <= 0f) {
                                    phi_42073_ = 0f;
                                    break;
                                }
                                if (_e7493.w <= 0f) {
                                    phi_42073_ = 1f;
                                    break;
                                }
                                let _e7507 = min((_e7503 / _e7493.w), 1f);
                                phi_42073_ = ((_e7507 * _e7507) * (3f - (2f * _e7507)));
                                break;
                            }
                        }
                        let _e7513 = phi_42073_;
                        if (_e7513 <= 0f) {
                            phi_43631_ = _e7454;
                            phi_43630_ = _e7456;
                            continue;
                        }
                        let _e7518 = global_5.member[(_e7461 + 4i)];
                        let _e7519 = bitcast<vec4<f32>>(_e7518);
                        let _e7523 = global_5.member[(_e7461 + 5i)];
                        let _e7524 = bitcast<vec4<f32>>(_e7523);
                        let _e7528 = vec3<f32>(dot(_e7476, _e5978), dot(_e7480, _e5978), dot(_e7484, _e5978));
                        if (_e7519.w > 0.5f) {
                            let _e7531 = _e7519.xyz;
                            let _e7533 = -(_e7531);
                            let _e7534 = clamp(_e7488, _e7533, _e7531);
                            let _e7538 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7528));
                            let _e7542 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7533, _e7531, step(vec3<f32>(0f, 0f, 0f), _e7528)) - _e7534) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7528, _e7538)), _e7538);
                            let _e7551 = ((_e7534 + (_e7528 * max(min(_e7542.x, min(_e7542.y, _e7542.z)), 0f))) - _e7524.xyz);
                            if (dot(_e7551, _e7551) > 0.000000000001f) {
                                phi_42074_ = normalize(_e7551);
                            } else {
                                phi_42074_ = _e7528;
                            }
                            let _e7556 = phi_42074_;
                            phi_42075_ = _e7556;
                        } else {
                            phi_42075_ = _e7528;
                        }
                        let _e7558 = phi_42075_;
                        let _e7563 = global_5.member[(_e7461 + 6i)][0u];
                        let _e7564 = bitcast<i32>(_e7563);
                        let _e7575 = vec2<f32>(((atan2(_e7558.x, -(_e7558.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7558.y, -1f, 1f)) * 0.31830987f));
                        let _e7577 = ((_e7575 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7578 = floor(_e7577);
                        let _e7579 = (_e7577 - _e7578);
                        let _e7581 = i32(_e7578.x);
                        let _e7583 = i32(_e7578.y);
                        phi_42076_ = _e7581;
                        if (_e7581 < 0i) {
                            phi_42076_ = (_e7581 + 256i);
                        }
                        let _e7587 = phi_42076_;
                        phi_42077_ = _e7587;
                        if (_e7587 >= 256i) {
                            phi_42077_ = (_e7587 - 256i);
                        }
                        let _e7591 = phi_42077_;
                        let _e7592 = (_e7591 + 1i);
                        let _e7594 = select(_e7592, 0i, (_e7592 == 256i));
                        let _e7599 = (_e7564 + (max(_e7583, 0i) * 256i));
                        let _e7600 = (_e7599 + _e7591);
                        let _e7605 = global_5.member[(_e7600 >> bitcast<u32>(1i))];
                        if ((_e7600 & 1i) == 0i) {
                            phi_42083_ = _e7605.xy;
                        } else {
                            phi_42083_ = _e7605.zw;
                        }
                        let _e7611 = phi_42083_;
                        let _e7613 = unpack2x16float(_e7611.x);
                        let _e7620 = (_e7599 + _e7594);
                        let _e7625 = global_5.member[(_e7620 >> bitcast<u32>(1i))];
                        if ((_e7620 & 1i) == 0i) {
                            phi_42085_ = _e7625.xy;
                        } else {
                            phi_42085_ = _e7625.zw;
                        }
                        let _e7631 = phi_42085_;
                        let _e7633 = unpack2x16float(_e7631.x);
                        let _e7641 = (_e7564 + (min((_e7583 + 1i), 127i) * 256i));
                        let _e7642 = (_e7641 + _e7591);
                        let _e7647 = global_5.member[(_e7642 >> bitcast<u32>(1i))];
                        if ((_e7642 & 1i) == 0i) {
                            phi_42088_ = _e7647.xy;
                        } else {
                            phi_42088_ = _e7647.zw;
                        }
                        let _e7653 = phi_42088_;
                        let _e7655 = unpack2x16float(_e7653.x);
                        let _e7662 = (_e7641 + _e7594);
                        let _e7667 = global_5.member[(_e7662 >> bitcast<u32>(1i))];
                        if ((_e7662 & 1i) == 0i) {
                            phi_42089_ = _e7667.xy;
                        } else {
                            phi_42089_ = _e7667.zw;
                        }
                        let _e7673 = phi_42089_;
                        let _e7675 = unpack2x16float(_e7673.x);
                        let _e7683 = vec3(_e7579.x);
                        let _e7689 = (_e7564 + 32768i);
                        let _e7691 = ((_e7575 * vec2<f32>(128f, 64f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7692 = floor(_e7691);
                        let _e7693 = (_e7691 - _e7692);
                        let _e7695 = i32(_e7692.x);
                        let _e7697 = i32(_e7692.y);
                        phi_42090_ = _e7695;
                        if (_e7695 < 0i) {
                            phi_42090_ = (_e7695 + 128i);
                        }
                        let _e7701 = phi_42090_;
                        phi_42091_ = _e7701;
                        if (_e7701 >= 128i) {
                            phi_42091_ = (_e7701 - 128i);
                        }
                        let _e7705 = phi_42091_;
                        let _e7706 = (_e7705 + 1i);
                        let _e7708 = select(_e7706, 0i, (_e7706 == 128i));
                        let _e7713 = (_e7689 + (max(_e7697, 0i) * 128i));
                        let _e7714 = (_e7713 + _e7705);
                        let _e7719 = global_5.member[(_e7714 >> bitcast<u32>(1i))];
                        if ((_e7714 & 1i) == 0i) {
                            phi_42097_ = _e7719.xy;
                        } else {
                            phi_42097_ = _e7719.zw;
                        }
                        let _e7725 = phi_42097_;
                        let _e7727 = unpack2x16float(_e7725.x);
                        let _e7734 = (_e7713 + _e7708);
                        let _e7739 = global_5.member[(_e7734 >> bitcast<u32>(1i))];
                        if ((_e7734 & 1i) == 0i) {
                            phi_42099_ = _e7739.xy;
                        } else {
                            phi_42099_ = _e7739.zw;
                        }
                        let _e7745 = phi_42099_;
                        let _e7747 = unpack2x16float(_e7745.x);
                        let _e7755 = (_e7689 + (min((_e7697 + 1i), 63i) * 128i));
                        let _e7756 = (_e7755 + _e7705);
                        let _e7761 = global_5.member[(_e7756 >> bitcast<u32>(1i))];
                        if ((_e7756 & 1i) == 0i) {
                            phi_42102_ = _e7761.xy;
                        } else {
                            phi_42102_ = _e7761.zw;
                        }
                        let _e7767 = phi_42102_;
                        let _e7769 = unpack2x16float(_e7767.x);
                        let _e7776 = (_e7755 + _e7708);
                        let _e7781 = global_5.member[(_e7776 >> bitcast<u32>(1i))];
                        if ((_e7776 & 1i) == 0i) {
                            phi_42103_ = _e7781.xy;
                        } else {
                            phi_42103_ = _e7781.zw;
                        }
                        let _e7787 = phi_42103_;
                        let _e7789 = unpack2x16float(_e7787.x);
                        let _e7797 = vec3(_e7693.x);
                        let _e7807 = (_e7513 * (1f - _e7456));
                        phi_43631_ = (_e7454 + ((mix(mix(mix(vec3<f32>(_e7613.x, _e7613.y, unpack2x16float(_e7611.y).x), vec3<f32>(_e7633.x, _e7633.y, unpack2x16float(_e7631.y).x), _e7683), mix(vec3<f32>(_e7655.x, _e7655.y, unpack2x16float(_e7653.y).x), vec3<f32>(_e7675.x, _e7675.y, unpack2x16float(_e7673.y).x), _e7683), vec3(_e7579.y)), mix(mix(vec3<f32>(_e7727.x, _e7727.y, unpack2x16float(_e7725.y).x), vec3<f32>(_e7747.x, _e7747.y, unpack2x16float(_e7745.y).x), _e7797), mix(vec3<f32>(_e7769.x, _e7769.y, unpack2x16float(_e7767.y).x), vec3<f32>(_e7789.x, _e7789.y, unpack2x16float(_e7787.y).x), _e7797), vec3(_e7693.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e7524.w) * _e7807));
                        phi_43630_ = (_e7456 + _e7807);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7812 = phi_43631_;
                        let _e7814 = phi_43630_;
                        phi_42138_ = _e7812;
                        phi_42072_ = _e7814;
                        phi_42071_ = (_e7458 + 1i);
                    }
                }
                let _e7817 = local_92;
                let _e7821 = local_93;
                phi_42181_ = (_e7821 + (_e6162 * (1f - _e7817)));
            }
            let _e7824 = phi_42181_;
            let _e7827 = ((((vec3(((max(((dot(_e4608, _e1434) * 0.65f) + (_e5959 * 0.35f)), 0f) * _e5938) + (max(((_e5959 + 0.3f) * 0.7692308f), 0f) * _e5936))) * _e2232) * _e2223) * _e5958) + ((_e7447 * _e2319) * _e5957));
            let _e7829 = max(dot(_e1445, _e1440), 0.0001f);
            let _e7830 = clamp(_e5959, 0f, 1f);
            let _e7838 = clamp(dot(_e1445, _e1442), 0f, 1f);
            let _e7841 = (((_e7838 * _e7838) * -0.999976f) + 1f);
            let _e7847 = sqrt((((_e7829 * _e7829) * 0.999976f) + 0.00002401f));
            let _e7863 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1440, _e1442), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7841) * _e7841) * max(((_e7830 * _e7847) + (_e7829 * sqrt((((_e7830 * _e7830) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7830) * _e2232) * _e2223) * _e5958);
            let _e7866 = global.member_13[3u];
            phi_42253_ = _e7827;
            phi_42216_ = _e7863;
            if (_e7866 > 0.5f) {
                let _e7869 = global.member_11;
                let _e7874 = global.member_11[3u];
                let _e7876 = global_3;
                let _e7879 = global.member_12;
                let _e7884 = global.member_13;
                let _e7887 = clamp(floor((_e7876.xy * _e7879.xy)), vec2<f32>(0f, 0f), (_e7884.xy - vec2<f32>(1f, 1f)));
                let _e7892 = global.member_12[2u];
                let _e7896 = global.member_12[3u];
                let _e7901 = global.member_13[2u];
                let _e7906 = global.member_13[1u];
                let _e7912 = global.member_13[0u];
                let _e7916 = u32(((((clamp(floor(((log2(max((dot(_e7869.xyz, _e1438) + _e7874), 0.000001f)) * _e7892) + _e7896)), 0f, (_e7901 - 1f)) * _e7906) + _e7887.y) * _e7912) + _e7887.x));
                let _e7923 = global_22.member[(_e7916 >> bitcast<u32>(2i))][(_e7916 & 3u)];
                let _e7924 = (_e7923 & 65535u);
                phi_42254_ = _e7827;
                phi_42217_ = _e7863;
                phi_42213_ = _e7924;
                loop {
                    let _e7928 = phi_42254_;
                    let _e7930 = phi_42217_;
                    let _e7932 = phi_42213_;
                    local_151 = _e7928;
                    local_152 = _e7930;
                    if (_e7932 < (_e7924 + (_e7923 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7935 = (_e7932 / 3u);
                        let _e7942 = global_23.member[(_e7935 >> bitcast<u32>(2i))][(_e7935 & 3u)];
                        let _e7948 = ((_e7942 >> bitcast<u32>(((_e7932 - (_e7935 * 3u)) * 10u))) & 1023u);
                        let _e7951 = global_18.member[_e7948];
                        let _e7953 = (_e7951.xyz - _e1438);
                        let _e7954 = dot(_e7953, _e7953);
                        let _e7956 = (_e7954 * _e7951.w);
                        let _e7959 = clamp((1f - (_e7956 * _e7956)), 0f, 1f);
                        let _e7962 = (_e7953 * inverseSqrt(max(_e7954, 0.00000001f)));
                        let _e7965 = global_20.member[_e7948];
                        let _e7968 = global_21.member[_e7948];
                        let _e7976 = clamp(((dot(-(_e7962), _e7968.xyz) * _e7965.w) + _e7968.w), 0f, 1f);
                        let _e7984 = ((_e7965.xyz * ((((_e7959 * _e7959) * _e7976) * _e7976) / max(_e7954, 0.0001f))) * _e5958);
                        let _e7985 = dot(_e1445, _e7962);
                        let _e8001 = normalize((_e7962 + _e1440));
                        let _e8002 = clamp(_e7985, 0f, 1f);
                        let _e8010 = clamp(dot(_e1445, _e8001), 0f, 1f);
                        let _e8013 = (((_e8010 * _e8010) * -0.999976f) + 1f);
                        phi_42254_ = (_e7928 + (vec3(((max(((dot(_e4608, _e7962) * 0.65f) + (_e7985 * 0.35f)), 0f) * _e5938) + (max(((_e7985 + 0.3f) * 0.7692308f), 0f) * _e5936))) * _e7984));
                        phi_42217_ = (_e7930 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1440, _e8001), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e8013) * _e8013) * max(((_e8002 * _e7847) + (_e7829 * sqrt((((_e8002 * _e8002) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e8002) * _e7984));
                        phi_42213_ = (_e7932 + bitcast<u32>(1i));
                    }
                }
                let _e15286 = local_151;
                phi_42253_ = _e15286;
                let _e15289 = local_152;
                phi_42216_ = _e15289;
            }
            let _e8034 = phi_42253_;
            let _e8036 = phi_42216_;
            if _e5982 {
                let _e8041 = textureSample(global_8, global_9, (((vec2<f32>(_e7829, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_42214_ = _e8041.xy;
            } else {
                phi_42214_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e7829))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e8051 = phi_42214_;
            let _e8056 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e8051.x) + vec3(_e8051.y));
            let _e8060 = (_e8036 + ((_e8056 * _e7824) * mix(1f, _e5957, 0.7f)));
            phi_43024_ = _e8060;
            phi_42387_ = ((((_e5940 * _e2225) * _e8034) * (vec3<f32>(1f, 1f, 1f) - _e8056)) + _e8060);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8068 = global_24.member_3[1u];
                    let _e8071 = global_24.member_3[0u];
                    if ((_e8071 <= 0f) || (_e8068 <= 0f)) {
                        phi_41259_ = _e1430;
                        break;
                    }
                    let _e8075 = global_13;
                    let _e8076 = dpdx(_e8075);
                    let _e8077 = dpdy(_e8075);
                    let _e8081 = (max(length(_e8076), length(_e8077)) * _e8068);
                    let _e8083 = (1f - smoothstep(0.25f, 0.7f, _e8081));
                    if (_e8083 <= 0f) {
                        phi_41259_ = _e1430;
                        break;
                    }
                    let _e8085 = (_e8075 * _e8068);
                    let _e8086 = floor(_e8085);
                    let _e8087 = (_e8085 - _e8086);
                    let _e8091 = ((_e8087 * _e8087) * (vec3<f32>(3f, 3f, 3f) - (_e8087 * 2f)));
                    let _e8096 = bitcast<vec3<u32>>(vec3<i32>(_e8086));
                    let _e8105 = ((((_e8096.x * 1597334677u) ^ (_e8096.y * 3812015801u)) ^ (_e8096.z * 2798796415u)) * 1597334677u);
                    let _e8110 = f32(((_e8105 ^ (_e8105 >> bitcast<u32>(16i))) & 65535u));
                    let _e8111 = (_e8110 * 0.000015259022f);
                    let _e8114 = bitcast<vec3<u32>>(vec3<i32>((_e8086 + vec3<f32>(1f, 0f, 0f))));
                    let _e8123 = ((((_e8114.x * 1597334677u) ^ (_e8114.y * 3812015801u)) ^ (_e8114.z * 2798796415u)) * 1597334677u);
                    let _e8129 = (f32(((_e8123 ^ (_e8123 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8132 = bitcast<vec3<u32>>(vec3<i32>((_e8086 + vec3<f32>(0f, 1f, 0f))));
                    let _e8141 = ((((_e8132.x * 1597334677u) ^ (_e8132.y * 3812015801u)) ^ (_e8132.z * 2798796415u)) * 1597334677u);
                    let _e8147 = (f32(((_e8141 ^ (_e8141 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8150 = bitcast<vec3<u32>>(vec3<i32>((_e8086 + vec3<f32>(1f, 1f, 0f))));
                    let _e8159 = ((((_e8150.x * 1597334677u) ^ (_e8150.y * 3812015801u)) ^ (_e8150.z * 2798796415u)) * 1597334677u);
                    let _e8165 = (f32(((_e8159 ^ (_e8159 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8168 = bitcast<vec3<u32>>(vec3<i32>((_e8086 + vec3<f32>(0f, 0f, 1f))));
                    let _e8177 = ((((_e8168.x * 1597334677u) ^ (_e8168.y * 3812015801u)) ^ (_e8168.z * 2798796415u)) * 1597334677u);
                    let _e8183 = (f32(((_e8177 ^ (_e8177 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8186 = bitcast<vec3<u32>>(vec3<i32>((_e8086 + vec3<f32>(1f, 0f, 1f))));
                    let _e8195 = ((((_e8186.x * 1597334677u) ^ (_e8186.y * 3812015801u)) ^ (_e8186.z * 2798796415u)) * 1597334677u);
                    let _e8201 = (f32(((_e8195 ^ (_e8195 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8204 = bitcast<vec3<u32>>(vec3<i32>((_e8086 + vec3<f32>(0f, 1f, 1f))));
                    let _e8213 = ((((_e8204.x * 1597334677u) ^ (_e8204.y * 3812015801u)) ^ (_e8204.z * 2798796415u)) * 1597334677u);
                    let _e8219 = (f32(((_e8213 ^ (_e8213 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8222 = bitcast<vec3<u32>>(vec3<i32>((_e8086 + vec3<f32>(1f, 1f, 1f))));
                    let _e8231 = ((((_e8222.x * 1597334677u) ^ (_e8222.y * 3812015801u)) ^ (_e8222.z * 2798796415u)) * 1597334677u);
                    let _e8238 = (_e8129 - _e8111);
                    let _e8239 = (_e8147 - _e8111);
                    let _e8240 = (_e8183 - _e8111);
                    let _e8241 = (_e8111 - _e8129);
                    let _e8243 = ((_e8241 - _e8147) + _e8165);
                    let _e8246 = (((_e8111 - _e8147) - _e8183) + _e8219);
                    let _e8248 = ((_e8241 - _e8183) + _e8201);
                    let _e8256 = ((((((((_e8110 * -0.000015259022f) + _e8129) + _e8147) - _e8165) + _e8183) - _e8201) - _e8219) + (f32(((_e8231 ^ (_e8231 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8266 = (_e8243 * _e8091.x);
                    let _e8269 = (_e8246 * _e8091.y);
                    let _e8272 = (_e8248 * _e8091.z);
                    let _e8276 = ((_e8256 * _e8091.x) * _e8091.y);
                    let _e8278 = (((((((_e8111 + (_e8238 * _e8091.x)) + (_e8239 * _e8091.y)) + (_e8240 * _e8091.z)) + (_e8266 * _e8091.y)) + (_e8269 * _e8091.z)) + (_e8272 * _e8091.x)) + (_e8276 * _e8091.z));
                    let _e8296 = (((_e8087 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8087)) * vec3<f32>((((_e8238 + (_e8243 * _e8091.y)) + _e8272) + ((_e8256 * _e8091.y) * _e8091.z)), (((_e8239 + (_e8246 * _e8091.z)) + _e8266) + ((_e8256 * _e8091.z) * _e8091.x)), (((_e8240 + (_e8248 * _e8091.x)) + _e8269) + _e8276)));
                    let _e8301 = (1f - _e8278);
                    let _e8308 = ((_e8085 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e8309 = floor(_e8308);
                    let _e8310 = (_e8308 - _e8309);
                    let _e8314 = ((_e8310 * _e8310) * (vec3<f32>(3f, 3f, 3f) - (_e8310 * 2f)));
                    let _e8319 = bitcast<vec3<u32>>(vec3<i32>(_e8309));
                    let _e8328 = ((((_e8319.x * 1597334677u) ^ (_e8319.y * 3812015801u)) ^ (_e8319.z * 2798796415u)) * 1597334677u);
                    let _e8333 = f32(((_e8328 ^ (_e8328 >> bitcast<u32>(16i))) & 65535u));
                    let _e8334 = (_e8333 * 0.000015259022f);
                    let _e8337 = bitcast<vec3<u32>>(vec3<i32>((_e8309 + vec3<f32>(1f, 0f, 0f))));
                    let _e8346 = ((((_e8337.x * 1597334677u) ^ (_e8337.y * 3812015801u)) ^ (_e8337.z * 2798796415u)) * 1597334677u);
                    let _e8352 = (f32(((_e8346 ^ (_e8346 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8355 = bitcast<vec3<u32>>(vec3<i32>((_e8309 + vec3<f32>(0f, 1f, 0f))));
                    let _e8364 = ((((_e8355.x * 1597334677u) ^ (_e8355.y * 3812015801u)) ^ (_e8355.z * 2798796415u)) * 1597334677u);
                    let _e8370 = (f32(((_e8364 ^ (_e8364 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8373 = bitcast<vec3<u32>>(vec3<i32>((_e8309 + vec3<f32>(1f, 1f, 0f))));
                    let _e8382 = ((((_e8373.x * 1597334677u) ^ (_e8373.y * 3812015801u)) ^ (_e8373.z * 2798796415u)) * 1597334677u);
                    let _e8388 = (f32(((_e8382 ^ (_e8382 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8391 = bitcast<vec3<u32>>(vec3<i32>((_e8309 + vec3<f32>(0f, 0f, 1f))));
                    let _e8400 = ((((_e8391.x * 1597334677u) ^ (_e8391.y * 3812015801u)) ^ (_e8391.z * 2798796415u)) * 1597334677u);
                    let _e8406 = (f32(((_e8400 ^ (_e8400 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8409 = bitcast<vec3<u32>>(vec3<i32>((_e8309 + vec3<f32>(1f, 0f, 1f))));
                    let _e8418 = ((((_e8409.x * 1597334677u) ^ (_e8409.y * 3812015801u)) ^ (_e8409.z * 2798796415u)) * 1597334677u);
                    let _e8424 = (f32(((_e8418 ^ (_e8418 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8427 = bitcast<vec3<u32>>(vec3<i32>((_e8309 + vec3<f32>(0f, 1f, 1f))));
                    let _e8436 = ((((_e8427.x * 1597334677u) ^ (_e8427.y * 3812015801u)) ^ (_e8427.z * 2798796415u)) * 1597334677u);
                    let _e8442 = (f32(((_e8436 ^ (_e8436 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8445 = bitcast<vec3<u32>>(vec3<i32>((_e8309 + vec3<f32>(1f, 1f, 1f))));
                    let _e8454 = ((((_e8445.x * 1597334677u) ^ (_e8445.y * 3812015801u)) ^ (_e8445.z * 2798796415u)) * 1597334677u);
                    let _e8464 = (_e8334 - _e8352);
                    let _e8466 = ((_e8464 - _e8370) + _e8388);
                    let _e8469 = (((_e8334 - _e8370) - _e8406) + _e8442);
                    let _e8471 = ((_e8464 - _e8406) + _e8424);
                    let _e8479 = ((((((((_e8333 * -0.000015259022f) + _e8352) + _e8370) - _e8388) + _e8406) - _e8424) - _e8442) + (f32(((_e8454 ^ (_e8454 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8505 = (((_e8310 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8310)) * vec3<f32>(((((_e8352 - _e8334) + (_e8466 * _e8314.y)) + (_e8471 * _e8314.z)) + ((_e8479 * _e8314.y) * _e8314.z)), ((((_e8370 - _e8334) + (_e8469 * _e8314.z)) + (_e8466 * _e8314.x)) + ((_e8479 * _e8314.z) * _e8314.x)), ((((_e8406 - _e8334) + (_e8471 * _e8314.x)) + (_e8469 * _e8314.y)) + ((_e8479 * _e8314.x) * _e8314.y))));
                    let _e8519 = (((vec4<f32>(_e8278, _e8296.x, _e8296.y, _e8296.z).yzw * (((4f * _e8301) * _e8301) * _e8301)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e8505.x, _e8505.y, _e8505.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e8081 * 2.9f))))) * ((0.25f * _e8071) * _e8083));
                    let _e8522 = dpdx(_e1438);
                    let _e8523 = dpdy(_e1438);
                    let _e8524 = cross(_e8523, _e1430);
                    let _e8526 = dot(_e8522, _e8524);
                    let _e8527 = abs(_e8526);
                    if (_e8527 < 0.00000000000000000001f) {
                        phi_41259_ = _e1430;
                        break;
                    }
                    phi_41259_ = normalize(((_e1430 * _e8527) - (((_e8524 * dot(_e8519, _e8076)) + (cross(_e1430, _e8522) * dot(_e8519, _e8077))) * sign(_e8526))));
                    break;
                }
            }
            let _e8538 = phi_41259_;
            let _e8540 = max(dot(_e8538, _e1440), 0.0001f);
            let _e8544 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2225, vec3(_e4507));
            let _e8547 = global_24.member[3u];
            let _e8549 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e8547), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e8550 = (_e8547 > 0f);
            phi_22990_ = _e8550;
            if _e8550 {
                let _e8553 = global_24.member_1[0u];
                phi_22990_ = (_e8553 > 0f);
            }
            let _e8556 = phi_22990_;
            let _e8559 = global_24.member_1[3u];
            let _e8561 = (_e8556 && (_e8559 <= 0.5f));
            if _e8556 {
                let _e8564 = global_24.member_1[1u];
                phi_41260_ = _e8564;
            } else {
                phi_41260_ = 0f;
            }
            let _e8566 = phi_41260_;
            let _e8567 = (_e8566 > 0f);
            phi_41261_ = 0f;
            if (_e8561 || _e8567) {
                let _e8569 = fwidth(_e1445);
                let _e8571 = fwidth(_e1438);
                phi_41261_ = clamp((length(_e8569) / max(length(_e8571), 0.0000001f)), 0f, 400f);
            }
            let _e8577 = phi_41261_;
            let _e8578 = max(_e8577, 2f);
            if _e8561 {
                let _e8580 = global_24.member;
                let _e8584 = global_24.member_1[0u];
                phi_41262_ = 0i;
                loop {
                    let _e8589 = phi_41262_;
                    if (_e8589 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8593 = (((_e8580.xyz * (_e8584 * 0.5f)) * _e8577) * select(1.72f, 0.52f, (_e8589 == 0i)));
                        let _e8594 = (_e8593 * 1.3556262f);
                        local_3[_e8589] = cos(_e8594);
                        local_2[_e8589] = sin(_e8594);
                        let _e8599 = (_e8593 * 2.85697f);
                        local_1[_e8589] = cos(_e8599);
                        local[_e8589] = sin(_e8599);
                        phi_41262_ = (_e8589 + 1i);
                    }
                }
            }
            if _e8561 {
                phi_41268_ = normalize(mix(_e8538, _e1445, vec3(_e8549.x)));
            } else {
                phi_41268_ = _e8538;
            }
            let _e8610 = phi_41268_;
            if _e8561 {
                phi_41270_ = normalize(mix(_e8538, _e1445, vec3((_e8549.y * 0.6f))));
            } else {
                phi_41270_ = _e8538;
            }
            let _e8617 = phi_41270_;
            if _e8561 {
                phi_41272_ = normalize(mix(_e8538, _e1445, vec3((_e8549.z * 0.4f))));
            } else {
                phi_41272_ = _e8538;
            }
            let _e8624 = phi_41272_;
            let _e8626 = dot(_e8617, _e1434);
            let _e8628 = vec3<f32>(dot(_e8610, _e1434), _e8626, dot(_e8624, _e1434));
            if _e8561 {
                let _e8629 = clamp(_e8628, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e8633 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e8629 * _e8629)), vec3<f32>(0f, 0f, 0f)));
                phi_41274_ = vec3<f32>(0f, 0f, 0f);
                phi_41273_ = 0i;
                loop {
                    let _e8635 = phi_41274_;
                    let _e8637 = phi_41273_;
                    local_94 = _e8635;
                    if (_e8637 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8642 = local_3[_e8637];
                        let _e8645 = local_2[_e8637];
                        let _e8649 = local_3[_e8637];
                        let _e8651 = local_2[_e8637];
                        let _e8659 = local_1[_e8637];
                        let _e8662 = local[_e8637];
                        let _e8666 = local_1[_e8637];
                        let _e8668 = local[_e8637];
                        phi_41274_ = (_e8635 + ((((max(_e8629, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e8629 * _e8642) - (_e8633 * _e8645)), vec3<f32>(0f, 0f, 0f)) + max(((_e8629 * _e8649) + (_e8633 * _e8651)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e8629 * _e8659) - (_e8633 * _e8662)), vec3<f32>(0f, 0f, 0f)) + max(((_e8629 * _e8666) + (_e8633 * _e8668)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e8637 == 0i))));
                        phi_41273_ = (_e8637 + 1i);
                    }
                }
                let _e8682 = local_94;
                phi_41275_ = mix(max(_e8628, vec3<f32>(0f, 0f, 0f)), _e8682, _e8549);
            } else {
                phi_41275_ = vec3(max(_e8626, 0f));
            }
            let _e8687 = phi_41275_;
            let _e8689 = ((_e8687 * _e2232) * _e2223);
            switch bitcast<i32>(0u) {
                default: {
                    let _e8692 = clamp(dot(_e8538, _e1434), 0f, 1f);
                    if (_e8692 <= 0f) {
                        phi_41282_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e8695 = clamp(dot(_e8538, _e1442), 0f, 1f);
                    let _e8705 = global_24.member_2[0u];
                    let _e8707 = clamp((_e4509 * _e8705), 0.045f, 1f);
                    let _e8708 = (_e8707 * _e8707);
                    let _e8709 = (_e8708 * _e8708);
                    let _e8710 = (_e8695 * _e8695);
                    let _e8713 = ((_e8710 * (_e8709 - 1f)) + 1f);
                    let _e8717 = (_e8540 * _e8540);
                    let _e8718 = (1f - _e8709);
                    let _e8723 = (_e8692 * _e8692);
                    let _e8731 = ((_e8709 / ((3.1415927f * _e8713) * _e8713)) * (0.5f / max(((_e8692 * sqrt(((_e8717 * _e8718) + _e8709))) + (_e8540 * sqrt(((_e8723 * _e8718) + _e8709)))), 0.00001f)));
                    let _e8734 = global_24.member_2[3u];
                    phi_41281_ = _e8731;
                    if (_e8734 > 0.5f) {
                        let _e8738 = global_24.member_2[1u];
                        let _e8740 = clamp((_e4509 * _e8738), 0.045f, 1f);
                        let _e8741 = (_e8740 * _e8740);
                        let _e8742 = (_e8741 * _e8741);
                        let _e8745 = ((_e8710 * (_e8742 - 1f)) + 1f);
                        let _e8749 = (1f - _e8742);
                        let _e8764 = global_24.member_2[2u];
                        phi_41281_ = mix(_e8731, ((_e8742 / ((3.1415927f * _e8745) * _e8745)) * (0.5f / max(((_e8692 * sqrt(((_e8717 * _e8749) + _e8742))) + (_e8540 * sqrt(((_e8723 * _e8749) + _e8742)))), 0.00001f))), _e8764);
                    }
                    let _e8767 = phi_41281_;
                    phi_41282_ = ((_e8544 + ((vec3<f32>(1f, 1f, 1f) - _e8544) * pow((1f - clamp(dot(_e1440, _e1442), 0f, 1f)), 5f))) * ((_e8767 * 3.1415927f) * _e8692));
                    break;
                }
            }
            let _e8772 = phi_41282_;
            let _e8774 = ((_e8772 * _e2232) * _e2223);
            phi_23119_ = _e8567;
            if _e8567 {
                phi_23119_ = (dot(_e1445, _e1434) < 0.1f);
            }
            let _e8778 = phi_23119_;
            phi_23125_ = _e8778;
            if _e8778 {
                phi_23125_ = (_e2231 > 0f);
            }
            let _e8781 = phi_23125_;
            phi_41582_ = _e8689;
            if _e8781 {
                if _e1448 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8785 = global.member_21[0u];
                            let _e8786 = i32(_e8785);
                            if ((_e1451 < 0.5f) || (_e8786 == 0i)) {
                                let _e8793 = global_24.member_1[1u];
                                let _e8796 = ((1200f / _e8578) / (0.6f + (6f * _e8793)));
                                let _e8798 = (-(_e8796) * _e8796);
                                phi_41362_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8798 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8798 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8798 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8798 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8798 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8798 * 0.13495277f))));
                                break;
                            }
                            let _e8823 = global.member_20;
                            let _e8828 = global.member_20[3u];
                            let _e8829 = (dot(_e8823.xyz, _e1438) + _e8828);
                            phi_41287_ = 0i;
                            loop {
                                let _e8831 = phi_41287_;
                                local_95 = _e8831;
                                local_96 = _e8831;
                                local_97 = _e8831;
                                local_98 = _e8831;
                                local_99 = _e8831;
                                local_105 = _e8831;
                                local_106 = _e8831;
                                let _e8833 = (_e8831 < (_e8786 - 1i));
                                phi_24810_ = _e8833;
                                if _e8833 {
                                    let _e8836 = global.member_16[_e8831];
                                    phi_24810_ = (_e8829 > _e8836);
                                }
                                let _e8839 = phi_24810_;
                                if _e8839 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_41287_ = (_e8831 + 1i);
                                }
                            }
                            let _e8843 = local_95;
                            let _e8845 = global.member_16[_e8843];
                            if (_e8829 > _e8845) {
                                let _e8850 = global_24.member_1[1u];
                                let _e8853 = ((1200f / _e8578) / (0.6f + (6f * _e8850)));
                                let _e8855 = (-(_e8853) * _e8853);
                                phi_41362_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8855 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8855 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8855 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8855 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8855 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8855 * 0.13495277f))));
                                break;
                            }
                            let _e8881 = local_96;
                            let _e8883 = global.member_18[_e8881];
                            let _e8887 = (_e1438 - (_e1445 * max((_e8883 * 2f), 0.004f)));
                            let _e8889 = (_e8887 + (_e1434 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e8893 = local_97;
                                    let _e8895 = global.member_14[_e8893];
                                    let _e8900 = (_e8895 * vec4<f32>(_e8889.x, _e8889.y, _e8889.z, 1f));
                                    let _e8902 = (_e8900.x < 0f);
                                    phi_24999_ = _e8902;
                                    local_104 = _e8895;
                                    local_107 = _e8895;
                                    local_108 = _e8895;
                                    local_109 = _e8895;
                                    if !(_e8902) {
                                        phi_24999_ = (_e8900.x > 1f);
                                    }
                                    let _e8906 = phi_24999_;
                                    phi_25006_ = _e8906;
                                    if !(_e8906) {
                                        phi_25006_ = (_e8900.y < 0f);
                                    }
                                    let _e8911 = phi_25006_;
                                    phi_25013_ = _e8911;
                                    if !(_e8911) {
                                        phi_25013_ = (_e8900.y > 1f);
                                    }
                                    let _e8916 = phi_25013_;
                                    if _e8916 {
                                        phi_41306_ = 1f;
                                        break;
                                    }
                                    let _e8918 = local_98;
                                    let _e8922 = local_99;
                                    let _e8928 = global.member_23;
                                    let _e8929 = _e8928.xy;
                                    let _e8930 = (vec2<f32>(f32((_e8918 & 1i)), f32((_e8922 >> bitcast<u32>(1i)))) * _e8929);
                                    let _e8932 = min(_e8900.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8936 = global.member_25[2u];
                                            local_100 = _e8936;
                                            if (_e8936 <= 0f) {
                                                let _e8940 = global.member_22[2u];
                                                phi_41289_ = _e8940;
                                                break;
                                            }
                                            let _e8943 = global.member_14[0i];
                                            let _e8963 = global.member_25[3u];
                                            phi_41289_ = max((_e8963 * (length(vec3<f32>(_e8895[0].x, _e8895[1].x, _e8895[2].x)) / length(vec3<f32>(_e8943[0].x, _e8943[1].x, _e8943[2].x)))), min(_e8963, 1f));
                                            break;
                                        }
                                    }
                                    let _e8968 = phi_41289_;
                                    let _e8971 = (_e8930 + (_e8900.xy * _e8929));
                                    let _e8973 = global.member_22;
                                    let _e8974 = _e8973.xy;
                                    let _e8975 = (_e8974 * 0.5f);
                                    let _e8976 = (_e8930 + _e8975);
                                    let _e8978 = ((_e8930 + _e8929) - _e8975);
                                    let _e8983 = vec4<f32>(_e8976.x, _e8976.y, _e8978.x, _e8978.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8986 = local_100;
                                            let _e8987 = i32(_e8986);
                                            if (_e8987 > 0i) {
                                                let _e8990 = global_3;
                                                let _e8994 = global.member_10[3u];
                                                let _e9002 = (fract((52.982918f * fract(dot((_e8990.xy + vec2((5.588238f * _e8994))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_41305_ = vec2<f32>(cos(_e9002), sin(_e9002));
                                                phi_41303_ = 0f;
                                                phi_41302_ = 0f;
                                                phi_41301_ = 0i;
                                                loop {
                                                    let _e9009 = phi_41305_;
                                                    let _e9011 = phi_41303_;
                                                    let _e9013 = phi_41302_;
                                                    let _e9015 = phi_41301_;
                                                    local_101 = _e9013;
                                                    local_102 = _e9011;
                                                    if (_e9015 < _e8987) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9019 = ((f32(_e9015) + 0.5f) * (1f / f32(_e8987)));
                                                        let _e9023 = (1f - (0.5f * _e9019));
                                                        let _e9028 = clamp((_e8971 + ((_e9009 * sqrt(_e9019)) * (_e8974 * _e8968))), _e8983.xy, _e8983.zw);
                                                        let _e9033 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9028.x, _e9028.y, _e8932).xy, _e8932);
                                                        phi_41305_ = vec2<f32>(((_e9009.x * -0.7373688f) - (_e9009.y * 0.6754903f)), ((_e9009.x * 0.6754903f) + (_e9009.y * -0.7373688f)));
                                                        phi_41303_ = (_e9011 + _e9023);
                                                        phi_41302_ = (_e9013 + (_e9023 * _e9033));
                                                        phi_41301_ = (_e9015 + 1i);
                                                    }
                                                }
                                                let _e9048 = local_101;
                                                let _e9050 = local_102;
                                                phi_41304_ = (_e9048 / _e9050);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9055 = global.member_22[2u];
                                                    let _e9056 = i32(_e9055);
                                                    if (_e9056 <= 0i) {
                                                        let _e9060 = clamp(_e8971, _e8983.xy, _e8983.zw);
                                                        let _e9065 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9060.x, _e9060.y, _e8932).xy, _e8932);
                                                        phi_41300_ = _e9065;
                                                        break;
                                                    }
                                                    let _e9067 = ((_e8971 / _e8974) + vec2<f32>(0.5f, 0.5f));
                                                    let _e9068 = floor(_e9067);
                                                    let _e9069 = (_e9067 - _e9068);
                                                    let _e9071 = (_e9056 == 1i);
                                                    if _e9071 {
                                                        let _e9072 = (_e9069 * 2f);
                                                        local_32[0i] = (vec2<f32>(3f, 3f) - _e9072);
                                                        local_32[1i] = (vec2<f32>(1f, 1f) + _e9072);
                                                        let _e9078 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(2f, 2f) - _e9069) / _e9078) - vec2<f32>(1f, 1f));
                                                        let _e9082 = local_32[1i];
                                                        local_33[1i] = ((_e9069 / _e9082) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e9086 = (_e9069 * 3f);
                                                        local_32[0i] = (vec2<f32>(4f, 4f) - _e9086);
                                                        local_32[1i] = vec2<f32>(7f, 7f);
                                                        local_32[2i] = (vec2<f32>(1f, 1f) + _e9086);
                                                        let _e9094 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(3f, 3f) - (_e9069 * 2f)) / _e9094) - vec2<f32>(2f, 2f));
                                                        let _e9099 = local_32[1i];
                                                        local_33[1i] = ((vec2<f32>(3f, 3f) + _e9069) / _e9099);
                                                        let _e9102 = local_32[2i];
                                                        local_33[2i] = ((_e9069 / _e9102) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e9107 = select(3i, 2i, _e9071);
                                                    phi_41293_ = 0f;
                                                    phi_41290_ = 0i;
                                                    loop {
                                                        let _e9109 = phi_41293_;
                                                        let _e9111 = phi_41290_;
                                                        local_103 = _e9109;
                                                        if (_e9111 < _e9107) {
                                                            phi_41299_ = _e9109;
                                                            phi_41296_ = 0i;
                                                            loop {
                                                                let _e9114 = phi_41299_;
                                                                let _e9116 = phi_41296_;
                                                                local_153 = _e9114;
                                                                if (_e9116 < _e9107) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9120 = local_33[_e9116][0u];
                                                                    let _e9123 = local_33[_e9111][1u];
                                                                    let _e9129 = clamp((_e8974 * ((_e9068 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9120, _e9123))), _e8983.xy, _e8983.zw);
                                                                    let _e9132 = local_32[_e9116][0u];
                                                                    let _e9135 = local_32[_e9111][1u];
                                                                    let _e9141 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9129.x, _e9129.y, _e8932).xy, _e8932);
                                                                    phi_41299_ = (_e9114 + ((_e9132 * _e9135) * _e9141));
                                                                    phi_41296_ = (_e9116 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15327 = local_153;
                                                            phi_41293_ = _e15327;
                                                            phi_41290_ = (_e9111 + 1i);
                                                        }
                                                    }
                                                    let _e9147 = local_103;
                                                    phi_41300_ = (_e9147 * select(0.0069444445f, 0.0625f, _e9071));
                                                    break;
                                                }
                                            }
                                            let _e9150 = phi_41300_;
                                            phi_41304_ = _e9150;
                                            break;
                                        }
                                    }
                                    let _e9152 = phi_41304_;
                                    phi_41306_ = _e9152;
                                    break;
                                }
                            }
                            let _e9154 = phi_41306_;
                            if (_e9154 <= 0f) {
                                phi_41362_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_41309_ = vec3<f32>(1f, 1f, 1f);
                            phi_41308_ = vec3<f32>(0f, 0f, 0f);
                            phi_41307_ = 0i;
                            loop {
                                let _e9157 = phi_41309_;
                                let _e9159 = phi_41308_;
                                let _e9161 = phi_41307_;
                                local_157 = _e9159;
                                if (_e9161 < 4i) {
                                    local_34 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9164 = local_34[_e9161];
                                    let _e9168 = global_24.member_1[1u];
                                    let _e9171 = ((_e9164 * 1000f) / (0.6f + (6f * _e9168)));
                                    let _e9173 = (-(_e9171) * _e9171);
                                    let _e9196 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9173 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9173 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9173 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9173 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9173 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9173 * 0.13495277f))));
                                    local_35 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9199 = local_35[_e9161];
                                    let _e9201 = (_e8887 + (_e1434 * _e9199));
                                    local_154 = _e9196;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9208 = local_104;
                                            let _e9209 = (_e9208 * vec4<f32>(_e9201.x, _e9201.y, _e9201.z, 1f));
                                            let _e9211 = (_e9209.x < 0f);
                                            phi_25528_ = _e9211;
                                            if !(_e9211) {
                                                phi_25528_ = (_e9209.x > 1f);
                                            }
                                            let _e9215 = phi_25528_;
                                            phi_25535_ = _e9215;
                                            if !(_e9215) {
                                                phi_25535_ = (_e9209.y < 0f);
                                            }
                                            let _e9220 = phi_25535_;
                                            phi_25542_ = _e9220;
                                            if !(_e9220) {
                                                phi_25542_ = (_e9209.y > 1f);
                                            }
                                            let _e9225 = phi_25542_;
                                            if _e9225 {
                                                phi_41339_ = 1f;
                                                break;
                                            }
                                            let _e9227 = local_105;
                                            let _e9231 = local_106;
                                            let _e9237 = global.member_23;
                                            let _e9238 = _e9237.xy;
                                            let _e9239 = (vec2<f32>(f32((_e9227 & 1i)), f32((_e9231 >> bitcast<u32>(1i)))) * _e9238);
                                            let _e9241 = min(_e9209.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9245 = global.member_25[2u];
                                                    local_110 = _e9245;
                                                    if (_e9245 <= 0f) {
                                                        let _e9249 = global.member_22[2u];
                                                        phi_41322_ = _e9249;
                                                        break;
                                                    }
                                                    let _e9252 = global.member_14[0i];
                                                    let _e9254 = local_107;
                                                    let _e9258 = local_108;
                                                    let _e9262 = local_109;
                                                    let _e9278 = global.member_25[3u];
                                                    phi_41322_ = max((_e9278 * (length(vec3<f32>(_e9254[0].x, _e9258[1].x, _e9262[2].x)) / length(vec3<f32>(_e9252[0].x, _e9252[1].x, _e9252[2].x)))), min(_e9278, 1f));
                                                    break;
                                                }
                                            }
                                            let _e9283 = phi_41322_;
                                            let _e9286 = (_e9239 + (_e9209.xy * _e9238));
                                            let _e9288 = global.member_22;
                                            let _e9289 = _e9288.xy;
                                            let _e9290 = (_e9289 * 0.5f);
                                            let _e9291 = (_e9239 + _e9290);
                                            let _e9293 = ((_e9239 + _e9238) - _e9290);
                                            let _e9298 = vec4<f32>(_e9291.x, _e9291.y, _e9293.x, _e9293.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9301 = local_110;
                                                    let _e9302 = i32(_e9301);
                                                    if (_e9302 > 0i) {
                                                        let _e9305 = global_3;
                                                        let _e9309 = global.member_10[3u];
                                                        let _e9317 = (fract((52.982918f * fract(dot((_e9305.xy + vec2((5.588238f * _e9309))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_41338_ = vec2<f32>(cos(_e9317), sin(_e9317));
                                                        phi_41336_ = 0f;
                                                        phi_41335_ = 0f;
                                                        phi_41334_ = 0i;
                                                        loop {
                                                            let _e9324 = phi_41338_;
                                                            let _e9326 = phi_41336_;
                                                            let _e9328 = phi_41335_;
                                                            let _e9330 = phi_41334_;
                                                            local_111 = _e9328;
                                                            local_112 = _e9326;
                                                            if (_e9330 < _e9302) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9334 = ((f32(_e9330) + 0.5f) * (1f / f32(_e9302)));
                                                                let _e9338 = (1f - (0.5f * _e9334));
                                                                let _e9343 = clamp((_e9286 + ((_e9324 * sqrt(_e9334)) * (_e9289 * _e9283))), _e9298.xy, _e9298.zw);
                                                                let _e9348 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9343.x, _e9343.y, _e9241).xy, _e9241);
                                                                phi_41338_ = vec2<f32>(((_e9324.x * -0.7373688f) - (_e9324.y * 0.6754903f)), ((_e9324.x * 0.6754903f) + (_e9324.y * -0.7373688f)));
                                                                phi_41336_ = (_e9326 + _e9338);
                                                                phi_41335_ = (_e9328 + (_e9338 * _e9348));
                                                                phi_41334_ = (_e9330 + 1i);
                                                            }
                                                        }
                                                        let _e9363 = local_111;
                                                        let _e9365 = local_112;
                                                        phi_41337_ = (_e9363 / _e9365);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e9370 = global.member_22[2u];
                                                            let _e9371 = i32(_e9370);
                                                            if (_e9371 <= 0i) {
                                                                let _e9375 = clamp(_e9286, _e9298.xy, _e9298.zw);
                                                                let _e9380 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9375.x, _e9375.y, _e9241).xy, _e9241);
                                                                phi_41333_ = _e9380;
                                                                break;
                                                            }
                                                            let _e9382 = ((_e9286 / _e9289) + vec2<f32>(0.5f, 0.5f));
                                                            let _e9383 = floor(_e9382);
                                                            let _e9384 = (_e9382 - _e9383);
                                                            let _e9386 = (_e9371 == 1i);
                                                            if _e9386 {
                                                                let _e9387 = (_e9384 * 2f);
                                                                local_30[0i] = (vec2<f32>(3f, 3f) - _e9387);
                                                                local_30[1i] = (vec2<f32>(1f, 1f) + _e9387);
                                                                let _e9393 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(2f, 2f) - _e9384) / _e9393) - vec2<f32>(1f, 1f));
                                                                let _e9397 = local_30[1i];
                                                                local_31[1i] = ((_e9384 / _e9397) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e9401 = (_e9384 * 3f);
                                                                local_30[0i] = (vec2<f32>(4f, 4f) - _e9401);
                                                                local_30[1i] = vec2<f32>(7f, 7f);
                                                                local_30[2i] = (vec2<f32>(1f, 1f) + _e9401);
                                                                let _e9409 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(3f, 3f) - (_e9384 * 2f)) / _e9409) - vec2<f32>(2f, 2f));
                                                                let _e9414 = local_30[1i];
                                                                local_31[1i] = ((vec2<f32>(3f, 3f) + _e9384) / _e9414);
                                                                let _e9417 = local_30[2i];
                                                                local_31[2i] = ((_e9384 / _e9417) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e9422 = select(3i, 2i, _e9386);
                                                            phi_41326_ = 0f;
                                                            phi_41323_ = 0i;
                                                            loop {
                                                                let _e9424 = phi_41326_;
                                                                let _e9426 = phi_41323_;
                                                                local_113 = _e9424;
                                                                if (_e9426 < _e9422) {
                                                                    phi_41332_ = _e9424;
                                                                    phi_41329_ = 0i;
                                                                    loop {
                                                                        let _e9429 = phi_41332_;
                                                                        let _e9431 = phi_41329_;
                                                                        local_156 = _e9429;
                                                                        if (_e9431 < _e9422) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9435 = local_31[_e9431][0u];
                                                                            let _e9438 = local_31[_e9426][1u];
                                                                            let _e9444 = clamp((_e9289 * ((_e9383 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9435, _e9438))), _e9298.xy, _e9298.zw);
                                                                            let _e9447 = local_30[_e9431][0u];
                                                                            let _e9450 = local_30[_e9426][1u];
                                                                            let _e9456 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9444.x, _e9444.y, _e9241).xy, _e9241);
                                                                            phi_41332_ = (_e9429 + ((_e9447 * _e9450) * _e9456));
                                                                            phi_41329_ = (_e9431 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e15361 = local_156;
                                                                    phi_41326_ = _e15361;
                                                                    phi_41323_ = (_e9426 + 1i);
                                                                }
                                                            }
                                                            let _e9462 = local_113;
                                                            phi_41333_ = (_e9462 * select(0.0069444445f, 0.0625f, _e9386));
                                                            break;
                                                        }
                                                    }
                                                    let _e9465 = phi_41333_;
                                                    phi_41337_ = _e9465;
                                                    break;
                                                }
                                            }
                                            let _e9467 = phi_41337_;
                                            phi_41339_ = _e9467;
                                            break;
                                        }
                                    }
                                    let _e9469 = phi_41339_;
                                    local_155 = (_e9159 + ((_e9157 - _e9196) * _e9469));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e15337 = local_154;
                                    phi_41309_ = _e15337;
                                    let _e15340 = local_155;
                                    phi_41308_ = _e15340;
                                    phi_41307_ = (_e9161 + 1i);
                                }
                            }
                            let _e15371 = local_157;
                            phi_41362_ = _e15371;
                            break;
                        }
                    }
                    let _e9474 = phi_41362_;
                    phi_41363_ = _e9474;
                } else {
                    let _e9478 = global_24.member_1[1u];
                    let _e9481 = ((1200f / _e8578) / (0.6f + (6f * _e9478)));
                    let _e9483 = (-(_e9481) * _e9481);
                    phi_41363_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9483 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9483 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9483 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9483 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9483 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9483 * 0.13495277f))));
                }
                let _e9508 = phi_41363_;
                let _e9509 = dot(_e1445, _e1434);
                phi_41582_ = (_e8689 + ((_e9508 * _e2232) * (((smoothstep(0.1f, -0.3f, _e9509) * clamp((0.3f - _e9509), 0f, 1f)) * _e8566) * 2f)));
            }
            let _e9520 = phi_41582_;
            let _e9523 = global.member_13[3u];
            phi_41616_ = _e8774;
            phi_41581_ = _e9520;
            if (_e9523 > 0.5f) {
                let _e9526 = global.member_11;
                let _e9531 = global.member_11[3u];
                let _e9533 = global_3;
                let _e9534 = _e9533.xy;
                let _e9536 = global.member_12;
                let _e9541 = global.member_13;
                let _e9544 = clamp(floor((_e9534 * _e9536.xy)), vec2<f32>(0f, 0f), (_e9541.xy - vec2<f32>(1f, 1f)));
                let _e9549 = global.member_12[2u];
                let _e9553 = global.member_12[3u];
                let _e9558 = global.member_13[2u];
                let _e9563 = global.member_13[1u];
                let _e9569 = global.member_13[0u];
                let _e9573 = u32(((((clamp(floor(((log2(max((dot(_e9526.xyz, _e1438) + _e9531), 0.000001f)) * _e9549) + _e9553)), 0f, (_e9558 - 1f)) * _e9563) + _e9544.y) * _e9569) + _e9544.x));
                let _e9580 = global_22.member[(_e9573 >> bitcast<u32>(2i))][(_e9573 & 3u)];
                let _e9581 = (_e9580 & 65535u);
                phi_41647_ = _e8774;
                phi_41583_ = _e9520;
                phi_41395_ = _e9581;
                loop {
                    let _e9585 = phi_41647_;
                    let _e9587 = phi_41583_;
                    let _e9589 = phi_41395_;
                    local_169 = _e9585;
                    local_170 = _e9587;
                    if (_e9589 < (_e9581 + (_e9580 >> bitcast<u32>(16i)))) {
                        let _e9592 = (_e9589 / 3u);
                        let _e9599 = global_23.member[(_e9592 >> bitcast<u32>(2i))][(_e9592 & 3u)];
                        let _e9605 = ((_e9599 >> bitcast<u32>(((_e9589 - (_e9592 * 3u)) * 10u))) & 1023u);
                        let _e9608 = global_18.member[_e9605];
                        let _e9610 = (_e9608.xyz - _e1438);
                        let _e9611 = dot(_e9610, _e9610);
                        let _e9613 = (_e9611 * _e9608.w);
                        let _e9616 = clamp((1f - (_e9613 * _e9613)), 0f, 1f);
                        let _e9619 = (_e9610 * inverseSqrt(max(_e9611, 0.00000001f)));
                        let _e9622 = global_20.member[_e9605];
                        let _e9625 = global_21.member[_e9605];
                        let _e9633 = clamp(((dot(-(_e9619), _e9625.xyz) * _e9622.w) + _e9625.w), 0f, 1f);
                        let _e9640 = (_e9622.xyz * ((((_e9616 * _e9616) * _e9633) * _e9633) / max(_e9611, 0.0001f)));
                        if _e1448 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e9644 = global.member_21[2u];
                                    let _e9645 = u32(_e9644);
                                    if (_e9605 < _e9645) {
                                        let _e9649 = global.member_26[_e9605];
                                        let _e9652 = global.member_15[_e9605];
                                        let _e9661 = (_e9649.z * max((_e9652 * vec4<f32>(_e1438.x, _e1438.y, _e1438.z, 1f)).w, 0f));
                                        let _e9664 = global.member_25[0u];
                                        let _e9670 = global.member_25[1u];
                                        let _e9673 = ((_e1438 + (_e1445 * (_e9661 * _e9664))) + (_e9619 * (_e9661 * _e9670)));
                                        let _e9678 = (_e9652 * vec4<f32>(_e9673.x, _e9673.y, _e9673.z, 1f));
                                        if (_e9678.w <= 0f) {
                                            phi_41710_ = 1f;
                                            break;
                                        }
                                        let _e9683 = (_e9678.xyz / vec3(_e9678.w));
                                        let _e9685 = (_e9683.x < 0f);
                                        phi_26287_ = _e9685;
                                        if !(_e9685) {
                                            phi_26287_ = (_e9683.x > 1f);
                                        }
                                        let _e9689 = phi_26287_;
                                        phi_26294_ = _e9689;
                                        if !(_e9689) {
                                            phi_26294_ = (_e9683.y < 0f);
                                        }
                                        let _e9694 = phi_26294_;
                                        phi_26301_ = _e9694;
                                        if !(_e9694) {
                                            phi_26301_ = (_e9683.y > 1f);
                                        }
                                        let _e9699 = phi_26301_;
                                        phi_26308_ = _e9699;
                                        if !(_e9699) {
                                            phi_26308_ = (_e9683.z > 1f);
                                        }
                                        let _e9704 = phi_26308_;
                                        if _e9704 {
                                            phi_41710_ = 1f;
                                            break;
                                        }
                                        let _e9707 = _e9649.xy;
                                        let _e9709 = global.member_23;
                                        let _e9710 = _e9709.zw;
                                        let _e9713 = global.member_25[3u];
                                        let _e9715 = (_e9707 + (_e9683.xy * _e9710));
                                        let _e9717 = global.member_22;
                                        let _e9718 = _e9717.xy;
                                        let _e9719 = (_e9718 * 0.5f);
                                        let _e9720 = (_e9707 + _e9719);
                                        let _e9722 = ((_e9707 + _e9710) - _e9719);
                                        let _e9727 = vec4<f32>(_e9720.x, _e9720.y, _e9722.x, _e9722.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e9731 = global.member_25[2u];
                                                let _e9732 = i32(_e9731);
                                                if (_e9732 > 0i) {
                                                    let _e9737 = global.member_10[3u];
                                                    let _e9745 = (fract((52.982918f * fract(dot((_e9534 + vec2((5.588238f * _e9737))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_41709_ = vec2<f32>(cos(_e9745), sin(_e9745));
                                                    phi_41707_ = 0f;
                                                    phi_41706_ = 0f;
                                                    phi_41705_ = 0i;
                                                    loop {
                                                        let _e9752 = phi_41709_;
                                                        let _e9754 = phi_41707_;
                                                        let _e9756 = phi_41706_;
                                                        let _e9758 = phi_41705_;
                                                        local_114 = _e9756;
                                                        local_115 = _e9754;
                                                        if (_e9758 < _e9732) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9762 = ((f32(_e9758) + 0.5f) * (1f / f32(_e9732)));
                                                            let _e9766 = (1f - (0.5f * _e9762));
                                                            let _e9771 = clamp((_e9715 + ((_e9752 * sqrt(_e9762)) * (_e9718 * _e9713))), _e9727.xy, _e9727.zw);
                                                            let _e9776 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9771.x, _e9771.y, _e9683.z).xy, _e9683.z);
                                                            phi_41709_ = vec2<f32>(((_e9752.x * -0.7373688f) - (_e9752.y * 0.6754903f)), ((_e9752.x * 0.6754903f) + (_e9752.y * -0.7373688f)));
                                                            phi_41707_ = (_e9754 + _e9766);
                                                            phi_41706_ = (_e9756 + (_e9766 * _e9776));
                                                            phi_41705_ = (_e9758 + 1i);
                                                        }
                                                    }
                                                    let _e9791 = local_114;
                                                    let _e9793 = local_115;
                                                    phi_41708_ = (_e9791 / _e9793);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e9798 = global.member_22[2u];
                                                        let _e9799 = i32(_e9798);
                                                        if (_e9799 <= 0i) {
                                                            let _e9803 = clamp(_e9715, _e9727.xy, _e9727.zw);
                                                            let _e9808 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9803.x, _e9803.y, _e9683.z).xy, _e9683.z);
                                                            phi_41704_ = _e9808;
                                                            break;
                                                        }
                                                        let _e9810 = ((_e9715 / _e9718) + vec2<f32>(0.5f, 0.5f));
                                                        let _e9811 = floor(_e9810);
                                                        let _e9812 = (_e9810 - _e9811);
                                                        let _e9814 = (_e9799 == 1i);
                                                        if _e9814 {
                                                            let _e9815 = (_e9812 * 2f);
                                                            local_26[0i] = (vec2<f32>(3f, 3f) - _e9815);
                                                            local_26[1i] = (vec2<f32>(1f, 1f) + _e9815);
                                                            let _e9821 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(2f, 2f) - _e9812) / _e9821) - vec2<f32>(1f, 1f));
                                                            let _e9825 = local_26[1i];
                                                            local_27[1i] = ((_e9812 / _e9825) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e9829 = (_e9812 * 3f);
                                                            local_26[0i] = (vec2<f32>(4f, 4f) - _e9829);
                                                            local_26[1i] = vec2<f32>(7f, 7f);
                                                            local_26[2i] = (vec2<f32>(1f, 1f) + _e9829);
                                                            let _e9837 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(3f, 3f) - (_e9812 * 2f)) / _e9837) - vec2<f32>(2f, 2f));
                                                            let _e9842 = local_26[1i];
                                                            local_27[1i] = ((vec2<f32>(3f, 3f) + _e9812) / _e9842);
                                                            let _e9845 = local_26[2i];
                                                            local_27[2i] = ((_e9812 / _e9845) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e9850 = select(3i, 2i, _e9814);
                                                        phi_41697_ = 0f;
                                                        phi_41694_ = 0i;
                                                        loop {
                                                            let _e9852 = phi_41697_;
                                                            let _e9854 = phi_41694_;
                                                            local_116 = _e9852;
                                                            if (_e9854 < _e9850) {
                                                                phi_41703_ = _e9852;
                                                                phi_41700_ = 0i;
                                                                loop {
                                                                    let _e9857 = phi_41703_;
                                                                    let _e9859 = phi_41700_;
                                                                    local_160 = _e9857;
                                                                    if (_e9859 < _e9850) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9863 = local_27[_e9859][0u];
                                                                        let _e9866 = local_27[_e9854][1u];
                                                                        let _e9872 = clamp((_e9718 * ((_e9811 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9863, _e9866))), _e9727.xy, _e9727.zw);
                                                                        let _e9875 = local_26[_e9859][0u];
                                                                        let _e9878 = local_26[_e9854][1u];
                                                                        let _e9884 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9872.x, _e9872.y, _e9683.z).xy, _e9683.z);
                                                                        phi_41703_ = (_e9857 + ((_e9875 * _e9878) * _e9884));
                                                                        phi_41700_ = (_e9859 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e15393 = local_160;
                                                                phi_41697_ = _e15393;
                                                                phi_41694_ = (_e9854 + 1i);
                                                            }
                                                        }
                                                        let _e9890 = local_116;
                                                        phi_41704_ = (_e9890 * select(0.0069444445f, 0.0625f, _e9814));
                                                        break;
                                                    }
                                                }
                                                let _e9893 = phi_41704_;
                                                phi_41708_ = _e9893;
                                                break;
                                            }
                                        }
                                        let _e9895 = phi_41708_;
                                        phi_41710_ = _e9895;
                                        break;
                                    }
                                    let _e9896 = (_e9605 - _e9645);
                                    let _e9899 = global.member_21[3u];
                                    if (_e9896 >= u32(_e9899)) {
                                        phi_41710_ = 1f;
                                        break;
                                    }
                                    let _e9904 = global.member_27[_e9896];
                                    let _e9907 = global.member_28[_e9896];
                                    let _e9909 = _e9904.xyz;
                                    let _e9912 = (_e9904.w * length((_e1438 - _e9909)));
                                    let _e9915 = global.member_25[0u];
                                    let _e9921 = global.member_25[1u];
                                    let _e9925 = (((_e1438 + (_e1445 * (_e9912 * _e9915))) + (_e9619 * (_e9912 * _e9921))) - _e9909);
                                    let _e9926 = abs(_e9925);
                                    let _e9929 = (_e9926.x >= _e9926.y);
                                    phi_26380_ = _e9929;
                                    if _e9929 {
                                        phi_26380_ = (_e9926.x >= _e9926.z);
                                    }
                                    let _e9933 = phi_26380_;
                                    if _e9933 {
                                        phi_41676_ = select(1i, 0i, (_e9925.x > 0f));
                                        phi_41674_ = _e9926.x;
                                    } else {
                                        let _e9938 = (_e9926.y >= _e9926.z);
                                        if _e9938 {
                                            phi_41677_ = select(3i, 2i, (_e9925.y > 0f));
                                        } else {
                                            phi_41677_ = select(5i, 4i, (_e9925.z > 0f));
                                        }
                                        let _e9946 = phi_41677_;
                                        phi_41676_ = _e9946;
                                        phi_41674_ = select(_e9926.z, _e9926.y, _e9938);
                                    }
                                    let _e9949 = phi_41676_;
                                    let _e9951 = phi_41674_;
                                    if (_e9951 <= 0f) {
                                        phi_41710_ = 1f;
                                        break;
                                    }
                                    local_28 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e9954 = local_28[_e9949];
                                    local_29 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e9957 = local_29[_e9949];
                                    let _e9962 = global.member_24[2u];
                                    let _e9965 = (vec2<f32>(dot(_e9925, _e9954), dot(_e9925, _e9957)) / vec2((_e9951 * _e9962)));
                                    let _e9969 = (_e9907.z + (_e9907.w / _e9951));
                                    if (_e9969 > 1f) {
                                        phi_41710_ = 1f;
                                        break;
                                    }
                                    let _e9984 = global.member_24;
                                    let _e9985 = _e9984.xy;
                                    let _e9987 = (_e9907.xy + (vec2<f32>(f32((_e9949 - (i32(floor((f32(_e9949) / f32(3i)))) * 3i))), f32((_e9949 / 3i))) * _e9985));
                                    let _e9997 = global.member_25[3u];
                                    let _e9999 = (_e9987 + (vec2<f32>((0.5f + (0.5f * _e9965.x)), (0.5f - (0.5f * _e9965.y))) * _e9985));
                                    let _e10001 = global.member_22;
                                    let _e10002 = _e10001.xy;
                                    let _e10003 = (_e10002 * 0.5f);
                                    let _e10004 = (_e9987 + _e10003);
                                    let _e10006 = ((_e9987 + _e9985) - _e10003);
                                    let _e10011 = vec4<f32>(_e10004.x, _e10004.y, _e10006.x, _e10006.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e10015 = global.member_25[2u];
                                            let _e10016 = i32(_e10015);
                                            if (_e10016 > 0i) {
                                                let _e10021 = global.member_10[3u];
                                                let _e10029 = (fract((52.982918f * fract(dot((_e9534 + vec2((5.588238f * _e10021))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_41693_ = vec2<f32>(cos(_e10029), sin(_e10029));
                                                phi_41691_ = 0f;
                                                phi_41690_ = 0f;
                                                phi_41689_ = 0i;
                                                loop {
                                                    let _e10036 = phi_41693_;
                                                    let _e10038 = phi_41691_;
                                                    let _e10040 = phi_41690_;
                                                    let _e10042 = phi_41689_;
                                                    local_117 = _e10040;
                                                    local_118 = _e10038;
                                                    if (_e10042 < _e10016) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10046 = ((f32(_e10042) + 0.5f) * (1f / f32(_e10016)));
                                                        let _e10050 = (1f - (0.5f * _e10046));
                                                        let _e10055 = clamp((_e9999 + ((_e10036 * sqrt(_e10046)) * (_e10002 * _e9997))), _e10011.xy, _e10011.zw);
                                                        let _e10060 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10055.x, _e10055.y, _e9969).xy, _e9969);
                                                        phi_41693_ = vec2<f32>(((_e10036.x * -0.7373688f) - (_e10036.y * 0.6754903f)), ((_e10036.x * 0.6754903f) + (_e10036.y * -0.7373688f)));
                                                        phi_41691_ = (_e10038 + _e10050);
                                                        phi_41690_ = (_e10040 + (_e10050 * _e10060));
                                                        phi_41689_ = (_e10042 + 1i);
                                                    }
                                                }
                                                let _e10075 = local_117;
                                                let _e10077 = local_118;
                                                phi_41692_ = (_e10075 / _e10077);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e10082 = global.member_22[2u];
                                                    let _e10083 = i32(_e10082);
                                                    if (_e10083 <= 0i) {
                                                        let _e10087 = clamp(_e9999, _e10011.xy, _e10011.zw);
                                                        let _e10092 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10087.x, _e10087.y, _e9969).xy, _e9969);
                                                        phi_41688_ = _e10092;
                                                        break;
                                                    }
                                                    let _e10094 = ((_e9999 / _e10002) + vec2<f32>(0.5f, 0.5f));
                                                    let _e10095 = floor(_e10094);
                                                    let _e10096 = (_e10094 - _e10095);
                                                    let _e10098 = (_e10083 == 1i);
                                                    if _e10098 {
                                                        let _e10099 = (_e10096 * 2f);
                                                        local_24[0i] = (vec2<f32>(3f, 3f) - _e10099);
                                                        local_24[1i] = (vec2<f32>(1f, 1f) + _e10099);
                                                        let _e10105 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(2f, 2f) - _e10096) / _e10105) - vec2<f32>(1f, 1f));
                                                        let _e10109 = local_24[1i];
                                                        local_25[1i] = ((_e10096 / _e10109) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e10113 = (_e10096 * 3f);
                                                        local_24[0i] = (vec2<f32>(4f, 4f) - _e10113);
                                                        local_24[1i] = vec2<f32>(7f, 7f);
                                                        local_24[2i] = (vec2<f32>(1f, 1f) + _e10113);
                                                        let _e10121 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(3f, 3f) - (_e10096 * 2f)) / _e10121) - vec2<f32>(2f, 2f));
                                                        let _e10126 = local_24[1i];
                                                        local_25[1i] = ((vec2<f32>(3f, 3f) + _e10096) / _e10126);
                                                        let _e10129 = local_24[2i];
                                                        local_25[2i] = ((_e10096 / _e10129) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e10134 = select(3i, 2i, _e10098);
                                                    phi_41681_ = 0f;
                                                    phi_41678_ = 0i;
                                                    loop {
                                                        let _e10136 = phi_41681_;
                                                        let _e10138 = phi_41678_;
                                                        local_119 = _e10136;
                                                        if (_e10138 < _e10134) {
                                                            phi_41687_ = _e10136;
                                                            phi_41684_ = 0i;
                                                            loop {
                                                                let _e10141 = phi_41687_;
                                                                let _e10143 = phi_41684_;
                                                                local_161 = _e10141;
                                                                if (_e10143 < _e10134) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10147 = local_25[_e10143][0u];
                                                                    let _e10150 = local_25[_e10138][1u];
                                                                    let _e10156 = clamp((_e10002 * ((_e10095 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10147, _e10150))), _e10011.xy, _e10011.zw);
                                                                    let _e10159 = local_24[_e10143][0u];
                                                                    let _e10162 = local_24[_e10138][1u];
                                                                    let _e10168 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10156.x, _e10156.y, _e9969).xy, _e9969);
                                                                    phi_41687_ = (_e10141 + ((_e10159 * _e10162) * _e10168));
                                                                    phi_41684_ = (_e10143 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15412 = local_161;
                                                            phi_41681_ = _e15412;
                                                            phi_41678_ = (_e10138 + 1i);
                                                        }
                                                    }
                                                    let _e10174 = local_119;
                                                    phi_41688_ = (_e10174 * select(0.0069444445f, 0.0625f, _e10098));
                                                    break;
                                                }
                                            }
                                            let _e10177 = phi_41688_;
                                            phi_41692_ = _e10177;
                                            break;
                                        }
                                    }
                                    let _e10179 = phi_41692_;
                                    phi_41710_ = _e10179;
                                    break;
                                }
                            }
                            let _e10181 = phi_41710_;
                            phi_41711_ = _e10181;
                        } else {
                            phi_41711_ = 1f;
                        }
                        let _e10183 = phi_41711_;
                        let _e10185 = dot(_e8617, _e9619);
                        let _e10187 = vec3<f32>(dot(_e8610, _e9619), _e10185, dot(_e8624, _e9619));
                        if _e8561 {
                            let _e10188 = clamp(_e10187, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e10192 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e10188 * _e10188)), vec3<f32>(0f, 0f, 0f)));
                            phi_41713_ = vec3<f32>(0f, 0f, 0f);
                            phi_41712_ = 0i;
                            loop {
                                let _e10194 = phi_41713_;
                                let _e10196 = phi_41712_;
                                local_120 = _e10194;
                                if (_e10196 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e10201 = local_3[_e10196];
                                    let _e10204 = local_2[_e10196];
                                    let _e10208 = local_3[_e10196];
                                    let _e10210 = local_2[_e10196];
                                    let _e10218 = local_1[_e10196];
                                    let _e10221 = local[_e10196];
                                    let _e10225 = local_1[_e10196];
                                    let _e10227 = local[_e10196];
                                    phi_41713_ = (_e10194 + ((((max(_e10188, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e10188 * _e10201) - (_e10192 * _e10204)), vec3<f32>(0f, 0f, 0f)) + max(((_e10188 * _e10208) + (_e10192 * _e10210)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e10188 * _e10218) - (_e10192 * _e10221)), vec3<f32>(0f, 0f, 0f)) + max(((_e10188 * _e10225) + (_e10192 * _e10227)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e10196 == 0i))));
                                    phi_41712_ = (_e10196 + 1i);
                                }
                            }
                            let _e10241 = local_120;
                            phi_41714_ = mix(max(_e10187, vec3<f32>(0f, 0f, 0f)), _e10241, _e8549);
                        } else {
                            phi_41714_ = vec3(max(_e10185, 0f));
                        }
                        let _e10246 = phi_41714_;
                        let _e10249 = (_e9587 + ((_e10246 * _e9640) * _e10183));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e10252 = normalize((_e9619 + _e1440));
                                let _e10254 = clamp(dot(_e8538, _e9619), 0f, 1f);
                                if (_e10254 <= 0f) {
                                    phi_41762_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e10257 = clamp(dot(_e8538, _e10252), 0f, 1f);
                                let _e10267 = global_24.member_2[0u];
                                let _e10269 = clamp((_e4509 * _e10267), 0.045f, 1f);
                                let _e10270 = (_e10269 * _e10269);
                                let _e10271 = (_e10270 * _e10270);
                                let _e10272 = (_e10257 * _e10257);
                                let _e10275 = ((_e10272 * (_e10271 - 1f)) + 1f);
                                let _e10279 = (_e8540 * _e8540);
                                let _e10280 = (1f - _e10271);
                                let _e10285 = (_e10254 * _e10254);
                                let _e10293 = ((_e10271 / ((3.1415927f * _e10275) * _e10275)) * (0.5f / max(((_e10254 * sqrt(((_e10279 * _e10280) + _e10271))) + (_e8540 * sqrt(((_e10285 * _e10280) + _e10271)))), 0.00001f)));
                                let _e10296 = global_24.member_2[3u];
                                phi_41761_ = _e10293;
                                if (_e10296 > 0.5f) {
                                    let _e10300 = global_24.member_2[1u];
                                    let _e10302 = clamp((_e4509 * _e10300), 0.045f, 1f);
                                    let _e10303 = (_e10302 * _e10302);
                                    let _e10304 = (_e10303 * _e10303);
                                    let _e10307 = ((_e10272 * (_e10304 - 1f)) + 1f);
                                    let _e10311 = (1f - _e10304);
                                    let _e10326 = global_24.member_2[2u];
                                    phi_41761_ = mix(_e10293, ((_e10304 / ((3.1415927f * _e10307) * _e10307)) * (0.5f / max(((_e10254 * sqrt(((_e10279 * _e10311) + _e10304))) + (_e8540 * sqrt(((_e10285 * _e10311) + _e10304)))), 0.00001f))), _e10326);
                                }
                                let _e10329 = phi_41761_;
                                phi_41762_ = ((_e8544 + ((vec3<f32>(1f, 1f, 1f) - _e8544) * pow((1f - clamp(dot(_e1440, _e10252), 0f, 1f)), 5f))) * ((_e10329 * 3.1415927f) * _e10254));
                                break;
                            }
                        }
                        let _e10334 = phi_41762_;
                        local_158 = (_e9585 + ((_e10334 * _e9640) * _e10183));
                        phi_23237_ = _e8567;
                        if _e8567 {
                            phi_23237_ = (dot(_e1445, _e9619) < 0.1f);
                        }
                        let _e10341 = phi_23237_;
                        phi_43567_ = _e10249;
                        if _e10341 {
                            if _e1448 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e10345 = global.member_21[2u];
                                        let _e10348 = global.member_21[3u];
                                        if (_e9605 >= u32((_e10345 + _e10348))) {
                                            let _e10355 = global_24.member_1[1u];
                                            let _e10358 = ((1200f / _e8578) / (0.6f + (6f * _e10355)));
                                            let _e10360 = (-(_e10358) * _e10358);
                                            phi_41905_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10360 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10360 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10360 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10360 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10360 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10360 * 0.13495277f))));
                                            break;
                                        }
                                        let _e10385 = (_e1438 - (_e1445 * 0.004f));
                                        let _e10387 = (_e10385 + (_e9619 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e10389 = u32(_e10345);
                                                let _e10390 = (_e9605 < _e10389);
                                                local_127 = _e10390;
                                                local_131 = _e10389;
                                                if _e10390 {
                                                    let _e10393 = global.member_26[_e9605];
                                                    let _e10396 = global.member_15[_e9605];
                                                    let _e10405 = (_e10393.z * max((_e10396 * vec4<f32>(_e10387.x, _e10387.y, _e10387.z, 1f)).w, 0f));
                                                    let _e10408 = global.member_25[0u];
                                                    let _e10414 = global.member_25[1u];
                                                    let _e10417 = ((_e10387 + (_e1445 * (_e10405 * _e10408))) + (_e9619 * (_e10405 * _e10414)));
                                                    let _e10422 = (_e10396 * vec4<f32>(_e10417.x, _e10417.y, _e10417.z, 1f));
                                                    if (_e10422.w <= 0f) {
                                                        phi_41824_ = 1f;
                                                        break;
                                                    }
                                                    let _e10427 = (_e10422.xyz / vec3(_e10422.w));
                                                    let _e10429 = (_e10427.x < 0f);
                                                    phi_27754_ = _e10429;
                                                    if !(_e10429) {
                                                        phi_27754_ = (_e10427.x > 1f);
                                                    }
                                                    let _e10433 = phi_27754_;
                                                    phi_27761_ = _e10433;
                                                    if !(_e10433) {
                                                        phi_27761_ = (_e10427.y < 0f);
                                                    }
                                                    let _e10438 = phi_27761_;
                                                    phi_27768_ = _e10438;
                                                    if !(_e10438) {
                                                        phi_27768_ = (_e10427.y > 1f);
                                                    }
                                                    let _e10443 = phi_27768_;
                                                    phi_27775_ = _e10443;
                                                    if !(_e10443) {
                                                        phi_27775_ = (_e10427.z > 1f);
                                                    }
                                                    let _e10448 = phi_27775_;
                                                    if _e10448 {
                                                        phi_41824_ = 1f;
                                                        break;
                                                    }
                                                    let _e10451 = _e10393.xy;
                                                    let _e10453 = global.member_23;
                                                    let _e10454 = _e10453.zw;
                                                    let _e10457 = global.member_25[3u];
                                                    let _e10459 = (_e10451 + (_e10427.xy * _e10454));
                                                    let _e10461 = global.member_22;
                                                    let _e10462 = _e10461.xy;
                                                    let _e10463 = (_e10462 * 0.5f);
                                                    let _e10464 = (_e10451 + _e10463);
                                                    let _e10466 = ((_e10451 + _e10454) - _e10463);
                                                    let _e10471 = vec4<f32>(_e10464.x, _e10464.y, _e10466.x, _e10466.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e10475 = global.member_25[2u];
                                                            let _e10476 = i32(_e10475);
                                                            if (_e10476 > 0i) {
                                                                let _e10481 = global.member_10[3u];
                                                                let _e10489 = (fract((52.982918f * fract(dot((_e9534 + vec2((5.588238f * _e10481))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_41823_ = vec2<f32>(cos(_e10489), sin(_e10489));
                                                                phi_41821_ = 0f;
                                                                phi_41820_ = 0f;
                                                                phi_41819_ = 0i;
                                                                loop {
                                                                    let _e10496 = phi_41823_;
                                                                    let _e10498 = phi_41821_;
                                                                    let _e10500 = phi_41820_;
                                                                    let _e10502 = phi_41819_;
                                                                    local_121 = _e10500;
                                                                    local_122 = _e10498;
                                                                    if (_e10502 < _e10476) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e10506 = ((f32(_e10502) + 0.5f) * (1f / f32(_e10476)));
                                                                        let _e10510 = (1f - (0.5f * _e10506));
                                                                        let _e10515 = clamp((_e10459 + ((_e10496 * sqrt(_e10506)) * (_e10462 * _e10457))), _e10471.xy, _e10471.zw);
                                                                        let _e10520 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10515.x, _e10515.y, _e10427.z).xy, _e10427.z);
                                                                        phi_41823_ = vec2<f32>(((_e10496.x * -0.7373688f) - (_e10496.y * 0.6754903f)), ((_e10496.x * 0.6754903f) + (_e10496.y * -0.7373688f)));
                                                                        phi_41821_ = (_e10498 + _e10510);
                                                                        phi_41820_ = (_e10500 + (_e10510 * _e10520));
                                                                        phi_41819_ = (_e10502 + 1i);
                                                                    }
                                                                }
                                                                let _e10535 = local_121;
                                                                let _e10537 = local_122;
                                                                phi_41822_ = (_e10535 / _e10537);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e10542 = global.member_22[2u];
                                                                    let _e10543 = i32(_e10542);
                                                                    if (_e10543 <= 0i) {
                                                                        let _e10547 = clamp(_e10459, _e10471.xy, _e10471.zw);
                                                                        let _e10552 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10547.x, _e10547.y, _e10427.z).xy, _e10427.z);
                                                                        phi_41818_ = _e10552;
                                                                        break;
                                                                    }
                                                                    let _e10554 = ((_e10459 / _e10462) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e10555 = floor(_e10554);
                                                                    let _e10556 = (_e10554 - _e10555);
                                                                    let _e10558 = (_e10543 == 1i);
                                                                    if _e10558 {
                                                                        let _e10559 = (_e10556 * 2f);
                                                                        local_18[0i] = (vec2<f32>(3f, 3f) - _e10559);
                                                                        local_18[1i] = (vec2<f32>(1f, 1f) + _e10559);
                                                                        let _e10565 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(2f, 2f) - _e10556) / _e10565) - vec2<f32>(1f, 1f));
                                                                        let _e10569 = local_18[1i];
                                                                        local_19[1i] = ((_e10556 / _e10569) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e10573 = (_e10556 * 3f);
                                                                        local_18[0i] = (vec2<f32>(4f, 4f) - _e10573);
                                                                        local_18[1i] = vec2<f32>(7f, 7f);
                                                                        local_18[2i] = (vec2<f32>(1f, 1f) + _e10573);
                                                                        let _e10581 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(3f, 3f) - (_e10556 * 2f)) / _e10581) - vec2<f32>(2f, 2f));
                                                                        let _e10586 = local_18[1i];
                                                                        local_19[1i] = ((vec2<f32>(3f, 3f) + _e10556) / _e10586);
                                                                        let _e10589 = local_18[2i];
                                                                        local_19[2i] = ((_e10556 / _e10589) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e10594 = select(3i, 2i, _e10558);
                                                                    phi_41811_ = 0f;
                                                                    phi_41808_ = 0i;
                                                                    loop {
                                                                        let _e10596 = phi_41811_;
                                                                        let _e10598 = phi_41808_;
                                                                        local_123 = _e10596;
                                                                        if (_e10598 < _e10594) {
                                                                            phi_41817_ = _e10596;
                                                                            phi_41814_ = 0i;
                                                                            loop {
                                                                                let _e10601 = phi_41817_;
                                                                                let _e10603 = phi_41814_;
                                                                                local_162 = _e10601;
                                                                                if (_e10603 < _e10594) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e10607 = local_19[_e10603][0u];
                                                                                    let _e10610 = local_19[_e10598][1u];
                                                                                    let _e10616 = clamp((_e10462 * ((_e10555 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10607, _e10610))), _e10471.xy, _e10471.zw);
                                                                                    let _e10619 = local_18[_e10603][0u];
                                                                                    let _e10622 = local_18[_e10598][1u];
                                                                                    let _e10628 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10616.x, _e10616.y, _e10427.z).xy, _e10427.z);
                                                                                    phi_41817_ = (_e10601 + ((_e10619 * _e10622) * _e10628));
                                                                                    phi_41814_ = (_e10603 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e15440 = local_162;
                                                                            phi_41811_ = _e15440;
                                                                            phi_41808_ = (_e10598 + 1i);
                                                                        }
                                                                    }
                                                                    let _e10634 = local_123;
                                                                    phi_41818_ = (_e10634 * select(0.0069444445f, 0.0625f, _e10558));
                                                                    break;
                                                                }
                                                            }
                                                            let _e10637 = phi_41818_;
                                                            phi_41822_ = _e10637;
                                                            break;
                                                        }
                                                    }
                                                    let _e10639 = phi_41822_;
                                                    phi_41824_ = _e10639;
                                                    break;
                                                }
                                                let _e10640 = (_e9605 - _e10389);
                                                if (_e10640 >= u32(_e10348)) {
                                                    phi_41824_ = 1f;
                                                    break;
                                                }
                                                let _e10645 = global.member_27[_e10640];
                                                let _e10648 = global.member_28[_e10640];
                                                let _e10650 = _e10645.xyz;
                                                let _e10653 = (_e10645.w * length((_e10387 - _e10650)));
                                                let _e10656 = global.member_25[0u];
                                                let _e10662 = global.member_25[1u];
                                                let _e10666 = (((_e10387 + (_e1445 * (_e10653 * _e10656))) + (_e9619 * (_e10653 * _e10662))) - _e10650);
                                                let _e10667 = abs(_e10666);
                                                let _e10670 = (_e10667.x >= _e10667.y);
                                                phi_27847_ = _e10670;
                                                if _e10670 {
                                                    phi_27847_ = (_e10667.x >= _e10667.z);
                                                }
                                                let _e10674 = phi_27847_;
                                                if _e10674 {
                                                    phi_41790_ = select(1i, 0i, (_e10666.x > 0f));
                                                    phi_41788_ = _e10667.x;
                                                } else {
                                                    let _e10679 = (_e10667.y >= _e10667.z);
                                                    if _e10679 {
                                                        phi_41791_ = select(3i, 2i, (_e10666.y > 0f));
                                                    } else {
                                                        phi_41791_ = select(5i, 4i, (_e10666.z > 0f));
                                                    }
                                                    let _e10687 = phi_41791_;
                                                    phi_41790_ = _e10687;
                                                    phi_41788_ = select(_e10667.z, _e10667.y, _e10679);
                                                }
                                                let _e10690 = phi_41790_;
                                                let _e10692 = phi_41788_;
                                                if (_e10692 <= 0f) {
                                                    phi_41824_ = 1f;
                                                    break;
                                                }
                                                local_20 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e10695 = local_20[_e10690];
                                                local_21 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e10698 = local_21[_e10690];
                                                let _e10703 = global.member_24[2u];
                                                let _e10706 = (vec2<f32>(dot(_e10666, _e10695), dot(_e10666, _e10698)) / vec2((_e10692 * _e10703)));
                                                let _e10710 = (_e10648.z + (_e10648.w / _e10692));
                                                if (_e10710 > 1f) {
                                                    phi_41824_ = 1f;
                                                    break;
                                                }
                                                let _e10725 = global.member_24;
                                                let _e10726 = _e10725.xy;
                                                let _e10728 = (_e10648.xy + (vec2<f32>(f32((_e10690 - (i32(floor((f32(_e10690) / f32(3i)))) * 3i))), f32((_e10690 / 3i))) * _e10726));
                                                let _e10738 = global.member_25[3u];
                                                let _e10740 = (_e10728 + (vec2<f32>((0.5f + (0.5f * _e10706.x)), (0.5f - (0.5f * _e10706.y))) * _e10726));
                                                let _e10742 = global.member_22;
                                                let _e10743 = _e10742.xy;
                                                let _e10744 = (_e10743 * 0.5f);
                                                let _e10745 = (_e10728 + _e10744);
                                                let _e10747 = ((_e10728 + _e10726) - _e10744);
                                                let _e10752 = vec4<f32>(_e10745.x, _e10745.y, _e10747.x, _e10747.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10756 = global.member_25[2u];
                                                        let _e10757 = i32(_e10756);
                                                        if (_e10757 > 0i) {
                                                            let _e10762 = global.member_10[3u];
                                                            let _e10770 = (fract((52.982918f * fract(dot((_e9534 + vec2((5.588238f * _e10762))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_41807_ = vec2<f32>(cos(_e10770), sin(_e10770));
                                                            phi_41805_ = 0f;
                                                            phi_41804_ = 0f;
                                                            phi_41803_ = 0i;
                                                            loop {
                                                                let _e10777 = phi_41807_;
                                                                let _e10779 = phi_41805_;
                                                                let _e10781 = phi_41804_;
                                                                let _e10783 = phi_41803_;
                                                                local_124 = _e10781;
                                                                local_125 = _e10779;
                                                                if (_e10783 < _e10757) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10787 = ((f32(_e10783) + 0.5f) * (1f / f32(_e10757)));
                                                                    let _e10791 = (1f - (0.5f * _e10787));
                                                                    let _e10796 = clamp((_e10740 + ((_e10777 * sqrt(_e10787)) * (_e10743 * _e10738))), _e10752.xy, _e10752.zw);
                                                                    let _e10801 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10796.x, _e10796.y, _e10710).xy, _e10710);
                                                                    phi_41807_ = vec2<f32>(((_e10777.x * -0.7373688f) - (_e10777.y * 0.6754903f)), ((_e10777.x * 0.6754903f) + (_e10777.y * -0.7373688f)));
                                                                    phi_41805_ = (_e10779 + _e10791);
                                                                    phi_41804_ = (_e10781 + (_e10791 * _e10801));
                                                                    phi_41803_ = (_e10783 + 1i);
                                                                }
                                                            }
                                                            let _e10816 = local_124;
                                                            let _e10818 = local_125;
                                                            phi_41806_ = (_e10816 / _e10818);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e10823 = global.member_22[2u];
                                                                let _e10824 = i32(_e10823);
                                                                if (_e10824 <= 0i) {
                                                                    let _e10828 = clamp(_e10740, _e10752.xy, _e10752.zw);
                                                                    let _e10833 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10828.x, _e10828.y, _e10710).xy, _e10710);
                                                                    phi_41802_ = _e10833;
                                                                    break;
                                                                }
                                                                let _e10835 = ((_e10740 / _e10743) + vec2<f32>(0.5f, 0.5f));
                                                                let _e10836 = floor(_e10835);
                                                                let _e10837 = (_e10835 - _e10836);
                                                                let _e10839 = (_e10824 == 1i);
                                                                if _e10839 {
                                                                    let _e10840 = (_e10837 * 2f);
                                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e10840);
                                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e10840);
                                                                    let _e10846 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e10837) / _e10846) - vec2<f32>(1f, 1f));
                                                                    let _e10850 = local_16[1i];
                                                                    local_17[1i] = ((_e10837 / _e10850) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e10854 = (_e10837 * 3f);
                                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e10854);
                                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e10854);
                                                                    let _e10862 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e10837 * 2f)) / _e10862) - vec2<f32>(2f, 2f));
                                                                    let _e10867 = local_16[1i];
                                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e10837) / _e10867);
                                                                    let _e10870 = local_16[2i];
                                                                    local_17[2i] = ((_e10837 / _e10870) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e10875 = select(3i, 2i, _e10839);
                                                                phi_41795_ = 0f;
                                                                phi_41792_ = 0i;
                                                                loop {
                                                                    let _e10877 = phi_41795_;
                                                                    let _e10879 = phi_41792_;
                                                                    local_126 = _e10877;
                                                                    if (_e10879 < _e10875) {
                                                                        phi_41801_ = _e10877;
                                                                        phi_41798_ = 0i;
                                                                        loop {
                                                                            let _e10882 = phi_41801_;
                                                                            let _e10884 = phi_41798_;
                                                                            local_163 = _e10882;
                                                                            if (_e10884 < _e10875) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e10888 = local_17[_e10884][0u];
                                                                                let _e10891 = local_17[_e10879][1u];
                                                                                let _e10897 = clamp((_e10743 * ((_e10836 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10888, _e10891))), _e10752.xy, _e10752.zw);
                                                                                let _e10900 = local_16[_e10884][0u];
                                                                                let _e10903 = local_16[_e10879][1u];
                                                                                let _e10909 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10897.x, _e10897.y, _e10710).xy, _e10710);
                                                                                phi_41801_ = (_e10882 + ((_e10900 * _e10903) * _e10909));
                                                                                phi_41798_ = (_e10884 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e15459 = local_163;
                                                                        phi_41795_ = _e15459;
                                                                        phi_41792_ = (_e10879 + 1i);
                                                                    }
                                                                }
                                                                let _e10915 = local_126;
                                                                phi_41802_ = (_e10915 * select(0.0069444445f, 0.0625f, _e10839));
                                                                break;
                                                            }
                                                        }
                                                        let _e10918 = phi_41802_;
                                                        phi_41806_ = _e10918;
                                                        break;
                                                    }
                                                }
                                                let _e10920 = phi_41806_;
                                                phi_41824_ = _e10920;
                                                break;
                                            }
                                        }
                                        let _e10922 = phi_41824_;
                                        if (_e10922 <= 0f) {
                                            phi_41905_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_41827_ = vec3<f32>(1f, 1f, 1f);
                                        phi_41826_ = vec3<f32>(0f, 0f, 0f);
                                        phi_41825_ = 0i;
                                        loop {
                                            let _e10925 = phi_41827_;
                                            let _e10927 = phi_41826_;
                                            let _e10929 = phi_41825_;
                                            local_168 = _e10927;
                                            if (_e10929 < 4i) {
                                                local_22 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e10932 = local_22[_e10929];
                                                let _e10936 = global_24.member_1[1u];
                                                let _e10939 = ((_e10932 * 1000f) / (0.6f + (6f * _e10936)));
                                                let _e10941 = (-(_e10939) * _e10939);
                                                let _e10964 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10941 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10941 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10941 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10941 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10941 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10941 * 0.13495277f))));
                                                local_23 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e10967 = local_23[_e10929];
                                                let _e10969 = (_e10385 + (_e9619 * _e10967));
                                                local_164 = _e10964;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10972 = local_127;
                                                        if _e10972 {
                                                            let _e10975 = global.member_26[_e9605];
                                                            let _e10978 = global.member_15[_e9605];
                                                            let _e10987 = (_e10975.z * max((_e10978 * vec4<f32>(_e10969.x, _e10969.y, _e10969.z, 1f)).w, 0f));
                                                            let _e10990 = global.member_25[0u];
                                                            let _e10996 = global.member_25[1u];
                                                            let _e10999 = ((_e10969 + (_e1445 * (_e10987 * _e10990))) + (_e9619 * (_e10987 * _e10996)));
                                                            let _e11004 = (_e10978 * vec4<f32>(_e10999.x, _e10999.y, _e10999.z, 1f));
                                                            if (_e11004.w <= 0f) {
                                                                phi_41864_ = 1f;
                                                                break;
                                                            }
                                                            let _e11009 = (_e11004.xyz / vec3(_e11004.w));
                                                            let _e11011 = (_e11009.x < 0f);
                                                            phi_28817_ = _e11011;
                                                            if !(_e11011) {
                                                                phi_28817_ = (_e11009.x > 1f);
                                                            }
                                                            let _e11015 = phi_28817_;
                                                            phi_28824_ = _e11015;
                                                            if !(_e11015) {
                                                                phi_28824_ = (_e11009.y < 0f);
                                                            }
                                                            let _e11020 = phi_28824_;
                                                            phi_28831_ = _e11020;
                                                            if !(_e11020) {
                                                                phi_28831_ = (_e11009.y > 1f);
                                                            }
                                                            let _e11025 = phi_28831_;
                                                            phi_28838_ = _e11025;
                                                            if !(_e11025) {
                                                                phi_28838_ = (_e11009.z > 1f);
                                                            }
                                                            let _e11030 = phi_28838_;
                                                            if _e11030 {
                                                                phi_41864_ = 1f;
                                                                break;
                                                            }
                                                            let _e11033 = _e10975.xy;
                                                            let _e11035 = global.member_23;
                                                            let _e11036 = _e11035.zw;
                                                            let _e11039 = global.member_25[3u];
                                                            let _e11041 = (_e11033 + (_e11009.xy * _e11036));
                                                            let _e11043 = global.member_22;
                                                            let _e11044 = _e11043.xy;
                                                            let _e11045 = (_e11044 * 0.5f);
                                                            let _e11046 = (_e11033 + _e11045);
                                                            let _e11048 = ((_e11033 + _e11036) - _e11045);
                                                            let _e11053 = vec4<f32>(_e11046.x, _e11046.y, _e11048.x, _e11048.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e11057 = global.member_25[2u];
                                                                    let _e11058 = i32(_e11057);
                                                                    if (_e11058 > 0i) {
                                                                        let _e11063 = global.member_10[3u];
                                                                        let _e11071 = (fract((52.982918f * fract(dot((_e9534 + vec2((5.588238f * _e11063))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_41863_ = vec2<f32>(cos(_e11071), sin(_e11071));
                                                                        phi_41861_ = 0f;
                                                                        phi_41860_ = 0f;
                                                                        phi_41859_ = 0i;
                                                                        loop {
                                                                            let _e11078 = phi_41863_;
                                                                            let _e11080 = phi_41861_;
                                                                            let _e11082 = phi_41860_;
                                                                            let _e11084 = phi_41859_;
                                                                            local_128 = _e11082;
                                                                            local_129 = _e11080;
                                                                            if (_e11084 < _e11058) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e11088 = ((f32(_e11084) + 0.5f) * (1f / f32(_e11058)));
                                                                                let _e11092 = (1f - (0.5f * _e11088));
                                                                                let _e11097 = clamp((_e11041 + ((_e11078 * sqrt(_e11088)) * (_e11044 * _e11039))), _e11053.xy, _e11053.zw);
                                                                                let _e11102 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11097.x, _e11097.y, _e11009.z).xy, _e11009.z);
                                                                                phi_41863_ = vec2<f32>(((_e11078.x * -0.7373688f) - (_e11078.y * 0.6754903f)), ((_e11078.x * 0.6754903f) + (_e11078.y * -0.7373688f)));
                                                                                phi_41861_ = (_e11080 + _e11092);
                                                                                phi_41860_ = (_e11082 + (_e11092 * _e11102));
                                                                                phi_41859_ = (_e11084 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11117 = local_128;
                                                                        let _e11119 = local_129;
                                                                        phi_41862_ = (_e11117 / _e11119);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e11124 = global.member_22[2u];
                                                                            let _e11125 = i32(_e11124);
                                                                            if (_e11125 <= 0i) {
                                                                                let _e11129 = clamp(_e11041, _e11053.xy, _e11053.zw);
                                                                                let _e11134 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11129.x, _e11129.y, _e11009.z).xy, _e11009.z);
                                                                                phi_41858_ = _e11134;
                                                                                break;
                                                                            }
                                                                            let _e11136 = ((_e11041 / _e11044) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e11137 = floor(_e11136);
                                                                            let _e11138 = (_e11136 - _e11137);
                                                                            let _e11140 = (_e11125 == 1i);
                                                                            if _e11140 {
                                                                                let _e11141 = (_e11138 * 2f);
                                                                                local_12[0i] = (vec2<f32>(3f, 3f) - _e11141);
                                                                                local_12[1i] = (vec2<f32>(1f, 1f) + _e11141);
                                                                                let _e11147 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(2f, 2f) - _e11138) / _e11147) - vec2<f32>(1f, 1f));
                                                                                let _e11151 = local_12[1i];
                                                                                local_13[1i] = ((_e11138 / _e11151) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e11155 = (_e11138 * 3f);
                                                                                local_12[0i] = (vec2<f32>(4f, 4f) - _e11155);
                                                                                local_12[1i] = vec2<f32>(7f, 7f);
                                                                                local_12[2i] = (vec2<f32>(1f, 1f) + _e11155);
                                                                                let _e11163 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(3f, 3f) - (_e11138 * 2f)) / _e11163) - vec2<f32>(2f, 2f));
                                                                                let _e11168 = local_12[1i];
                                                                                local_13[1i] = ((vec2<f32>(3f, 3f) + _e11138) / _e11168);
                                                                                let _e11171 = local_12[2i];
                                                                                local_13[2i] = ((_e11138 / _e11171) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e11176 = select(3i, 2i, _e11140);
                                                                            phi_41851_ = 0f;
                                                                            phi_41848_ = 0i;
                                                                            loop {
                                                                                let _e11178 = phi_41851_;
                                                                                let _e11180 = phi_41848_;
                                                                                local_130 = _e11178;
                                                                                if (_e11180 < _e11176) {
                                                                                    phi_41857_ = _e11178;
                                                                                    phi_41854_ = 0i;
                                                                                    loop {
                                                                                        let _e11183 = phi_41857_;
                                                                                        let _e11185 = phi_41854_;
                                                                                        local_166 = _e11183;
                                                                                        if (_e11185 < _e11176) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e11189 = local_13[_e11185][0u];
                                                                                            let _e11192 = local_13[_e11180][1u];
                                                                                            let _e11198 = clamp((_e11044 * ((_e11137 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11189, _e11192))), _e11053.xy, _e11053.zw);
                                                                                            let _e11201 = local_12[_e11185][0u];
                                                                                            let _e11204 = local_12[_e11180][1u];
                                                                                            let _e11210 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11198.x, _e11198.y, _e11009.z).xy, _e11009.z);
                                                                                            phi_41857_ = (_e11183 + ((_e11201 * _e11204) * _e11210));
                                                                                            phi_41854_ = (_e11185 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e15487 = local_166;
                                                                                    phi_41851_ = _e15487;
                                                                                    phi_41848_ = (_e11180 + 1i);
                                                                                }
                                                                            }
                                                                            let _e11216 = local_130;
                                                                            phi_41858_ = (_e11216 * select(0.0069444445f, 0.0625f, _e11140));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e11219 = phi_41858_;
                                                                    phi_41862_ = _e11219;
                                                                    break;
                                                                }
                                                            }
                                                            let _e11221 = phi_41862_;
                                                            phi_41864_ = _e11221;
                                                            break;
                                                        }
                                                        let _e11223 = local_131;
                                                        let _e11224 = (_e9605 - _e11223);
                                                        if (_e11224 >= u32(_e10348)) {
                                                            phi_41864_ = 1f;
                                                            break;
                                                        }
                                                        let _e11229 = global.member_27[_e11224];
                                                        let _e11232 = global.member_28[_e11224];
                                                        let _e11234 = _e11229.xyz;
                                                        let _e11237 = (_e11229.w * length((_e10969 - _e11234)));
                                                        let _e11240 = global.member_25[0u];
                                                        let _e11246 = global.member_25[1u];
                                                        let _e11250 = (((_e10969 + (_e1445 * (_e11237 * _e11240))) + (_e9619 * (_e11237 * _e11246))) - _e11234);
                                                        let _e11251 = abs(_e11250);
                                                        let _e11254 = (_e11251.x >= _e11251.y);
                                                        phi_28910_ = _e11254;
                                                        if _e11254 {
                                                            phi_28910_ = (_e11251.x >= _e11251.z);
                                                        }
                                                        let _e11258 = phi_28910_;
                                                        if _e11258 {
                                                            phi_41830_ = select(1i, 0i, (_e11250.x > 0f));
                                                            phi_41828_ = _e11251.x;
                                                        } else {
                                                            let _e11263 = (_e11251.y >= _e11251.z);
                                                            if _e11263 {
                                                                phi_41831_ = select(3i, 2i, (_e11250.y > 0f));
                                                            } else {
                                                                phi_41831_ = select(5i, 4i, (_e11250.z > 0f));
                                                            }
                                                            let _e11271 = phi_41831_;
                                                            phi_41830_ = _e11271;
                                                            phi_41828_ = select(_e11251.z, _e11251.y, _e11263);
                                                        }
                                                        let _e11274 = phi_41830_;
                                                        let _e11276 = phi_41828_;
                                                        if (_e11276 <= 0f) {
                                                            phi_41864_ = 1f;
                                                            break;
                                                        }
                                                        local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e11279 = local_14[_e11274];
                                                        local_15 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e11282 = local_15[_e11274];
                                                        let _e11287 = global.member_24[2u];
                                                        let _e11290 = (vec2<f32>(dot(_e11250, _e11279), dot(_e11250, _e11282)) / vec2((_e11276 * _e11287)));
                                                        let _e11294 = (_e11232.z + (_e11232.w / _e11276));
                                                        if (_e11294 > 1f) {
                                                            phi_41864_ = 1f;
                                                            break;
                                                        }
                                                        let _e11309 = global.member_24;
                                                        let _e11310 = _e11309.xy;
                                                        let _e11312 = (_e11232.xy + (vec2<f32>(f32((_e11274 - (i32(floor((f32(_e11274) / f32(3i)))) * 3i))), f32((_e11274 / 3i))) * _e11310));
                                                        let _e11322 = global.member_25[3u];
                                                        let _e11324 = (_e11312 + (vec2<f32>((0.5f + (0.5f * _e11290.x)), (0.5f - (0.5f * _e11290.y))) * _e11310));
                                                        let _e11326 = global.member_22;
                                                        let _e11327 = _e11326.xy;
                                                        let _e11328 = (_e11327 * 0.5f);
                                                        let _e11329 = (_e11312 + _e11328);
                                                        let _e11331 = ((_e11312 + _e11310) - _e11328);
                                                        let _e11336 = vec4<f32>(_e11329.x, _e11329.y, _e11331.x, _e11331.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e11340 = global.member_25[2u];
                                                                let _e11341 = i32(_e11340);
                                                                if (_e11341 > 0i) {
                                                                    let _e11346 = global.member_10[3u];
                                                                    let _e11354 = (fract((52.982918f * fract(dot((_e9534 + vec2((5.588238f * _e11346))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_41847_ = vec2<f32>(cos(_e11354), sin(_e11354));
                                                                    phi_41845_ = 0f;
                                                                    phi_41844_ = 0f;
                                                                    phi_41843_ = 0i;
                                                                    loop {
                                                                        let _e11361 = phi_41847_;
                                                                        let _e11363 = phi_41845_;
                                                                        let _e11365 = phi_41844_;
                                                                        let _e11367 = phi_41843_;
                                                                        local_132 = _e11365;
                                                                        local_133 = _e11363;
                                                                        if (_e11367 < _e11341) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e11371 = ((f32(_e11367) + 0.5f) * (1f / f32(_e11341)));
                                                                            let _e11375 = (1f - (0.5f * _e11371));
                                                                            let _e11380 = clamp((_e11324 + ((_e11361 * sqrt(_e11371)) * (_e11327 * _e11322))), _e11336.xy, _e11336.zw);
                                                                            let _e11385 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11380.x, _e11380.y, _e11294).xy, _e11294);
                                                                            phi_41847_ = vec2<f32>(((_e11361.x * -0.7373688f) - (_e11361.y * 0.6754903f)), ((_e11361.x * 0.6754903f) + (_e11361.y * -0.7373688f)));
                                                                            phi_41845_ = (_e11363 + _e11375);
                                                                            phi_41844_ = (_e11365 + (_e11375 * _e11385));
                                                                            phi_41843_ = (_e11367 + 1i);
                                                                        }
                                                                    }
                                                                    let _e11400 = local_132;
                                                                    let _e11402 = local_133;
                                                                    phi_41846_ = (_e11400 / _e11402);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e11407 = global.member_22[2u];
                                                                        let _e11408 = i32(_e11407);
                                                                        if (_e11408 <= 0i) {
                                                                            let _e11412 = clamp(_e11324, _e11336.xy, _e11336.zw);
                                                                            let _e11417 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11412.x, _e11412.y, _e11294).xy, _e11294);
                                                                            phi_41842_ = _e11417;
                                                                            break;
                                                                        }
                                                                        let _e11419 = ((_e11324 / _e11327) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e11420 = floor(_e11419);
                                                                        let _e11421 = (_e11419 - _e11420);
                                                                        let _e11423 = (_e11408 == 1i);
                                                                        if _e11423 {
                                                                            let _e11424 = (_e11421 * 2f);
                                                                            local_10[0i] = (vec2<f32>(3f, 3f) - _e11424);
                                                                            local_10[1i] = (vec2<f32>(1f, 1f) + _e11424);
                                                                            let _e11430 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(2f, 2f) - _e11421) / _e11430) - vec2<f32>(1f, 1f));
                                                                            let _e11434 = local_10[1i];
                                                                            local_11[1i] = ((_e11421 / _e11434) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e11438 = (_e11421 * 3f);
                                                                            local_10[0i] = (vec2<f32>(4f, 4f) - _e11438);
                                                                            local_10[1i] = vec2<f32>(7f, 7f);
                                                                            local_10[2i] = (vec2<f32>(1f, 1f) + _e11438);
                                                                            let _e11446 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(3f, 3f) - (_e11421 * 2f)) / _e11446) - vec2<f32>(2f, 2f));
                                                                            let _e11451 = local_10[1i];
                                                                            local_11[1i] = ((vec2<f32>(3f, 3f) + _e11421) / _e11451);
                                                                            let _e11454 = local_10[2i];
                                                                            local_11[2i] = ((_e11421 / _e11454) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e11459 = select(3i, 2i, _e11423);
                                                                        phi_41835_ = 0f;
                                                                        phi_41832_ = 0i;
                                                                        loop {
                                                                            let _e11461 = phi_41835_;
                                                                            let _e11463 = phi_41832_;
                                                                            local_134 = _e11461;
                                                                            if (_e11463 < _e11459) {
                                                                                phi_41841_ = _e11461;
                                                                                phi_41838_ = 0i;
                                                                                loop {
                                                                                    let _e11466 = phi_41841_;
                                                                                    let _e11468 = phi_41838_;
                                                                                    local_167 = _e11466;
                                                                                    if (_e11468 < _e11459) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e11472 = local_11[_e11468][0u];
                                                                                        let _e11475 = local_11[_e11463][1u];
                                                                                        let _e11481 = clamp((_e11327 * ((_e11420 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11472, _e11475))), _e11336.xy, _e11336.zw);
                                                                                        let _e11484 = local_10[_e11468][0u];
                                                                                        let _e11487 = local_10[_e11463][1u];
                                                                                        let _e11493 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11481.x, _e11481.y, _e11294).xy, _e11294);
                                                                                        phi_41841_ = (_e11466 + ((_e11484 * _e11487) * _e11493));
                                                                                        phi_41838_ = (_e11468 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e15507 = local_167;
                                                                                phi_41835_ = _e15507;
                                                                                phi_41832_ = (_e11463 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11499 = local_134;
                                                                        phi_41842_ = (_e11499 * select(0.0069444445f, 0.0625f, _e11423));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e11502 = phi_41842_;
                                                                phi_41846_ = _e11502;
                                                                break;
                                                            }
                                                        }
                                                        let _e11504 = phi_41846_;
                                                        phi_41864_ = _e11504;
                                                        break;
                                                    }
                                                }
                                                let _e11506 = phi_41864_;
                                                local_165 = (_e10927 + ((_e10925 - _e10964) * _e11506));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15469 = local_164;
                                                phi_41827_ = _e15469;
                                                let _e15472 = local_165;
                                                phi_41826_ = _e15472;
                                                phi_41825_ = (_e10929 + 1i);
                                            }
                                        }
                                        let _e15517 = local_168;
                                        phi_41905_ = _e15517;
                                        break;
                                    }
                                }
                                let _e11511 = phi_41905_;
                                phi_41906_ = _e11511;
                            } else {
                                let _e11515 = global_24.member_1[1u];
                                let _e11518 = ((1200f / _e8578) / (0.6f + (6f * _e11515)));
                                let _e11520 = (-(_e11518) * _e11518);
                                phi_41906_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e11520 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e11520 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e11520 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e11520 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e11520 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e11520 * 0.13495277f))));
                            }
                            let _e11545 = phi_41906_;
                            let _e11546 = dot(_e1445, _e9619);
                            phi_43567_ = (_e10249 + ((_e11545 * _e9640) * (((smoothstep(0.1f, -0.3f, _e11546) * clamp((0.3f - _e11546), 0f, 1f)) * _e8566) * 2f)));
                        }
                        let _e11557 = phi_43567_;
                        local_159 = _e11557;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e15376 = local_158;
                        phi_41647_ = _e15376;
                        let _e15379 = local_159;
                        phi_41583_ = _e15379;
                        phi_41395_ = (_e9589 + bitcast<u32>(1i));
                    }
                }
                let _e15522 = local_169;
                phi_41616_ = _e15522;
                let _e15525 = local_170;
                phi_41581_ = _e15525;
            }
            let _e11561 = phi_41616_;
            let _e11563 = phi_41581_;
            let _e11566 = global_24.member_2[0u];
            let _e11569 = global_24.member_2[1u];
            let _e11572 = global_24.member_2[2u];
            let _e11575 = clamp((_e4509 * mix(_e11566, _e11569, _e11572)), 0.045f, 1f);
            let _e11577 = reflect(-(_e1440), _e8538);
            let _e11580 = global.member_29[0u];
            let _e11581 = (_e11580 > 0.5f);
            if _e11581 {
                let _e11583 = global.member_29;
                let _e11590 = ((_e11583.z * _e8538.x) - (_e11583.w * _e8538.z));
                let _e11594 = ((_e11583.w * _e8538.x) + (_e11583.z * _e8538.z));
                let _e11598 = (1.092548f * _e11590);
                local_9 = array<f32, 9>(0.282095f, (0.488603f * _e8538.y), (0.488603f * _e11594), (0.488603f * _e11590), (_e11598 * _e8538.y), ((1.092548f * _e8538.y) * _e11594), (0.315392f * (((3f * _e11594) * _e11594) - 1f)), (_e11598 * _e11594), (0.546274f * ((_e11590 * _e11590) - (_e8538.y * _e8538.y))));
                phi_41431_ = vec3<f32>(0f, 0f, 0f);
                phi_41430_ = 0i;
                loop {
                    let _e11613 = phi_41431_;
                    let _e11615 = phi_41430_;
                    local_135 = _e11613;
                    if (_e11615 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e11619 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e11615, 0i)), 0i);
                        let _e11622 = local_9[_e11615];
                        phi_41431_ = (_e11613 + (_e11619.xyz * _e11622));
                        phi_41430_ = (_e11615 + 1i);
                    }
                }
                let _e11627 = local_135;
                let _e11631 = global.member_29[1u];
                let _e11649 = vec2<f32>(((atan2(((_e11583.z * _e11577.x) - (_e11583.w * _e11577.z)), -(((_e11583.w * _e11577.x) + (_e11583.z * _e11577.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e11577.y, -1f, 1f)) * 0.31830987f));
                let _e11650 = (_e11575 * 5f);
                let _e11652 = min(i32(_e11650), 4i);
                local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11654 = local_7[_e11652];
                let _e11658 = ((_e11649 * vec2<f32>(_e11654.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11659 = floor(_e11658);
                let _e11660 = (_e11658 - _e11659);
                let _e11662 = i32(_e11659.x);
                let _e11664 = i32(_e11659.y);
                phi_41432_ = _e11662;
                if (_e11662 < 0i) {
                    phi_41432_ = (_e11662 + _e11654.z);
                }
                let _e11669 = phi_41432_;
                phi_41433_ = _e11669;
                if (_e11669 >= _e11654.z) {
                    phi_41433_ = (_e11669 - _e11654.z);
                }
                let _e11674 = phi_41433_;
                let _e11675 = (_e11674 + 1i);
                let _e11677 = select(_e11675, 0i, (_e11675 == _e11654.z));
                let _e11681 = min((_e11664 + 1i), (_e11654.w - 1i));
                let _e11682 = max(_e11664, 0i);
                let _e11683 = _e11654.xy;
                let _e11686 = textureLoad(global_6, (_e11683 + vec2<i32>(_e11674, _e11682)), 0i);
                let _e11690 = textureLoad(global_6, (_e11683 + vec2<i32>(_e11677, _e11682)), 0i);
                let _e11694 = textureLoad(global_6, (_e11683 + vec2<i32>(_e11674, _e11681)), 0i);
                let _e11698 = textureLoad(global_6, (_e11683 + vec2<i32>(_e11677, _e11681)), 0i);
                let _e11701 = vec3(_e11660.x);
                local_8 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11709 = local_8[(_e11652 + 1i)];
                let _e11713 = ((_e11649 * vec2<f32>(_e11709.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11714 = floor(_e11713);
                let _e11715 = (_e11713 - _e11714);
                let _e11717 = i32(_e11714.x);
                let _e11719 = i32(_e11714.y);
                phi_41439_ = _e11717;
                if (_e11717 < 0i) {
                    phi_41439_ = (_e11717 + _e11709.z);
                }
                let _e11724 = phi_41439_;
                phi_41440_ = _e11724;
                if (_e11724 >= _e11709.z) {
                    phi_41440_ = (_e11724 - _e11709.z);
                }
                let _e11729 = phi_41440_;
                let _e11730 = (_e11729 + 1i);
                let _e11732 = select(_e11730, 0i, (_e11730 == _e11709.z));
                let _e11736 = min((_e11719 + 1i), (_e11709.w - 1i));
                let _e11737 = max(_e11719, 0i);
                let _e11738 = _e11709.xy;
                let _e11741 = textureLoad(global_6, (_e11738 + vec2<i32>(_e11729, _e11737)), 0i);
                let _e11745 = textureLoad(global_6, (_e11738 + vec2<i32>(_e11732, _e11737)), 0i);
                let _e11749 = textureLoad(global_6, (_e11738 + vec2<i32>(_e11729, _e11736)), 0i);
                let _e11753 = textureLoad(global_6, (_e11738 + vec2<i32>(_e11732, _e11736)), 0i);
                let _e11756 = vec3(_e11715.x);
                phi_41456_ = (mix(mix(mix(_e11686.xyz, _e11690.xyz, _e11701), mix(_e11694.xyz, _e11698.xyz, _e11701), vec3(_e11660.y)), mix(mix(_e11741.xyz, _e11745.xyz, _e11756), mix(_e11749.xyz, _e11753.xyz, _e11756), vec3(_e11715.y)), vec3((_e11650 - f32(_e11652)))) * _e11631);
                phi_41446_ = (max(_e11627, vec3<f32>(0f, 0f, 0f)) * _e11631);
            } else {
                let _e11768 = global.member_9;
                let _e11769 = _e11768.xyz;
                let _e11771 = global.member_8;
                let _e11772 = _e11771.xyz;
                let _e11780 = global.member_8[3u];
                let _e11781 = (mix(_e11769, _e11772, vec3(((_e8538.y * 0.5f) + 0.5f))) * _e11780);
                phi_41456_ = mix((mix(_e11769, _e11772, vec3(((_e11577.y * 0.5f) + 0.5f))) * _e11780), _e11781, vec3(_e11575));
                phi_41446_ = _e11781;
            }
            let _e11791 = phi_41456_;
            let _e11793 = phi_41446_;
            let _e11796 = global.member_34[1u];
            phi_41547_ = _e11793;
            if (_e11796 > 0.5f) {
                let _e11801 = global.member_34[0u];
                phi_41454_ = _e11793;
                phi_41453_ = 0i;
                loop {
                    let _e11804 = phi_41454_;
                    let _e11806 = phi_41453_;
                    local_171 = _e11804;
                    if (_e11806 < i32(_e11796)) {
                        let _e11809 = (8i * (i32(_e11801) + _e11806));
                        let _e11813 = global_5.member[(_e11809 + 3i)];
                        let _e11814 = bitcast<vec4<f32>>(_e11813);
                        let _e11817 = global_5.member[_e11809];
                        let _e11818 = bitcast<vec4<f32>>(_e11817);
                        let _e11822 = global_5.member[(_e11809 + 1i)];
                        let _e11823 = bitcast<vec4<f32>>(_e11822);
                        let _e11827 = global_5.member[(_e11809 + 2i)];
                        let _e11828 = bitcast<vec4<f32>>(_e11827);
                        let _e11829 = _e11818.xyz;
                        let _e11833 = _e11823.xyz;
                        let _e11837 = _e11828.xyz;
                        let _e11841 = vec3<f32>((dot(_e11829, _e1438) + _e11818.w), (dot(_e11833, _e1438) + _e11823.w), (dot(_e11837, _e1438) + _e11828.w));
                        let _e11842 = _e11814.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e11846 = (_e11842 - abs(_e11841));
                                let _e11851 = min(_e11846.x, min(_e11846.y, _e11846.z));
                                if (_e11851 <= 0f) {
                                    phi_41669_ = 0f;
                                    break;
                                }
                                if (_e11814.w <= 0f) {
                                    phi_41669_ = 1f;
                                    break;
                                }
                                let _e11855 = min((_e11851 / _e11814.w), 1f);
                                phi_41669_ = ((_e11855 * _e11855) * (3f - (2f * _e11855)));
                                break;
                            }
                        }
                        let _e11861 = phi_41669_;
                        if (_e11861 <= 0f) {
                            phi_43560_ = _e11804;
                            continue;
                        }
                        let _e11866 = global_5.member[(_e11809 + 4i)];
                        let _e11868 = bitcast<vec4<f32>>(_e11866).xyz;
                        let _e11872 = global_5.member[(_e11809 + 5i)];
                        let _e11873 = bitcast<vec4<f32>>(_e11872);
                        let _e11878 = global_5.member[(_e11809 + 6i)][0u];
                        let _e11879 = bitcast<i32>(_e11878);
                        let _e11880 = dot(_e11829, _e8538);
                        let _e11881 = dot(_e11833, _e8538);
                        let _e11882 = dot(_e11837, _e8538);
                        let _e11883 = vec3<f32>(_e11880, _e11881, _e11882);
                        let _e11889 = ((_e1438 + (_e8538 * _e11873.x)) + (_e1440 * _e11873.y));
                        let _e11904 = clamp(((((vec3<f32>((dot(_e11829, _e11889) + _e11818.w), (dot(_e11833, _e11889) + _e11823.w), (dot(_e11837, _e11889) + _e11828.w)) + _e11842) / max((_e11842 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e11868) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e11868 - vec3<f32>(1f, 1f, 1f)));
                        let _e11905 = vec3<i32>(_e11868);
                        let _e11909 = min(vec3<i32>(_e11904), max((_e11905 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e11911 = (_e11904 - vec3<f32>(_e11909));
                        let _e11912 = (0.488603f * _e11881);
                        let _e11913 = (0.488603f * _e11882);
                        let _e11914 = (0.488603f * _e11880);
                        let _e11915 = (1.092548f * _e11880);
                        let _e11916 = (_e11915 * _e11881);
                        let _e11918 = ((1.092548f * _e11881) * _e11882);
                        let _e11922 = (0.315392f * (((3f * _e11882) * _e11882) - 1f));
                        let _e11923 = (_e11915 * _e11882);
                        let _e11927 = (0.546274f * ((_e11880 * _e11880) - (_e11881 * _e11881)));
                        let _e11928 = (_e11905 - vec3<i32>(1i, 1i, 1i));
                        let _e11929 = min(_e11909, _e11928);
                        let _e11940 = (_e11879 + ((_e11929.x + (_e11905.x * (_e11929.y + (_e11905.y * _e11929.z)))) * 4i));
                        let _e11941 = (vec3<f32>(1f, 1f, 1f) - _e11911);
                        let _e11948 = ((((((vec3<f32>(_e11929) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11868) * _e11842) * 2f) - _e11842) - _e11841);
                        let _e11954 = (dot((_e11948 * inverseSqrt(max(dot(_e11948, _e11948), 0.0000000001f))), _e11883) + 1f);
                        let _e11957 = (_e11941.x * _e11941.y);
                        let _e11964 = (_e11940 + 3i);
                        let _e11968 = global_5.member[_e11964][1u];
                        let _e11973 = (((_e11957 * _e11941.z) * ((0.25f * (_e11954 * _e11954)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11968).y > 0.5f)));
                        let _e11976 = global_5.member[_e11940];
                        let _e11980 = global_5.member[(_e11940 + 1i)];
                        let _e11984 = global_5.member[(_e11940 + 2i)];
                        let _e11987 = global_5.member[_e11964];
                        let _e11989 = unpack2x16float(_e11976.x);
                        let _e11991 = unpack2x16float(_e11976.y);
                        let _e11993 = unpack2x16float(_e11976.z);
                        let _e11995 = unpack2x16float(_e11976.w);
                        let _e11997 = unpack2x16float(_e11980.x);
                        let _e11999 = unpack2x16float(_e11980.y);
                        let _e12001 = unpack2x16float(_e11980.z);
                        let _e12003 = unpack2x16float(_e11980.w);
                        let _e12005 = unpack2x16float(_e11984.x);
                        let _e12007 = unpack2x16float(_e11984.y);
                        let _e12009 = unpack2x16float(_e11984.z);
                        let _e12011 = unpack2x16float(_e11984.w);
                        let _e12013 = unpack2x16float(_e11987.x);
                        let _e12069 = ((((((((((vec3<f32>(_e11989.x, _e11989.y, _e11991.x) * 0.282095f) + (vec3<f32>(_e11991.y, _e11993.x, _e11993.y) * _e11912)) + (vec3<f32>(_e11995.x, _e11995.y, _e11997.x) * _e11913)) + (vec3<f32>(_e11997.y, _e11999.x, _e11999.y) * _e11914)) + (vec3<f32>(_e12001.x, _e12001.y, _e12003.x) * _e11916)) + (vec3<f32>(_e12003.y, _e12005.x, _e12005.y) * _e11918)) + (vec3<f32>(_e12007.x, _e12007.y, _e12009.x) * _e11922)) + (vec3<f32>(_e12009.y, _e12011.x, _e12011.y) * _e11923)) + (vec3<f32>(_e12013.x, _e12013.y, unpack2x16float(_e11987.y).x) * _e11927)) * _e11973);
                        let _e12075 = min((_e11909 + vec3<i32>(1i, 0i, 0i)), _e11928);
                        let _e12084 = (_e11879 + ((_e12075.x + (_e11905.x * (_e12075.y + (_e11905.y * _e12075.z)))) * 4i));
                        let _e12091 = ((((((vec3<f32>(_e12075) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11868) * _e11842) * 2f) - _e11842) - _e11841);
                        let _e12097 = (dot((_e12091 * inverseSqrt(max(dot(_e12091, _e12091), 0.0000000001f))), _e11883) + 1f);
                        let _e12099 = (_e11911.x * _e11941.y);
                        let _e12105 = (_e12084 + 3i);
                        let _e12109 = global_5.member[_e12105][1u];
                        let _e12114 = (((_e12099 * _e11941.z) * ((0.25f * (_e12097 * _e12097)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12109).y > 0.5f)));
                        let _e12117 = global_5.member[_e12084];
                        let _e12121 = global_5.member[(_e12084 + 1i)];
                        let _e12125 = global_5.member[(_e12084 + 2i)];
                        let _e12128 = global_5.member[_e12105];
                        let _e12130 = unpack2x16float(_e12117.x);
                        let _e12132 = unpack2x16float(_e12117.y);
                        let _e12134 = unpack2x16float(_e12117.z);
                        let _e12136 = unpack2x16float(_e12117.w);
                        let _e12138 = unpack2x16float(_e12121.x);
                        let _e12140 = unpack2x16float(_e12121.y);
                        let _e12142 = unpack2x16float(_e12121.z);
                        let _e12144 = unpack2x16float(_e12121.w);
                        let _e12146 = unpack2x16float(_e12125.x);
                        let _e12148 = unpack2x16float(_e12125.y);
                        let _e12150 = unpack2x16float(_e12125.z);
                        let _e12152 = unpack2x16float(_e12125.w);
                        let _e12154 = unpack2x16float(_e12128.x);
                        let _e12210 = ((((((((((vec3<f32>(_e12130.x, _e12130.y, _e12132.x) * 0.282095f) + (vec3<f32>(_e12132.y, _e12134.x, _e12134.y) * _e11912)) + (vec3<f32>(_e12136.x, _e12136.y, _e12138.x) * _e11913)) + (vec3<f32>(_e12138.y, _e12140.x, _e12140.y) * _e11914)) + (vec3<f32>(_e12142.x, _e12142.y, _e12144.x) * _e11916)) + (vec3<f32>(_e12144.y, _e12146.x, _e12146.y) * _e11918)) + (vec3<f32>(_e12148.x, _e12148.y, _e12150.x) * _e11922)) + (vec3<f32>(_e12150.y, _e12152.x, _e12152.y) * _e11923)) + (vec3<f32>(_e12154.x, _e12154.y, unpack2x16float(_e12128.y).x) * _e11927)) * _e12114);
                        let _e12217 = min((_e11909 + vec3<i32>(0i, 1i, 0i)), _e11928);
                        let _e12226 = (_e11879 + ((_e12217.x + (_e11905.x * (_e12217.y + (_e11905.y * _e12217.z)))) * 4i));
                        let _e12233 = ((((((vec3<f32>(_e12217) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11868) * _e11842) * 2f) - _e11842) - _e11841);
                        let _e12239 = (dot((_e12233 * inverseSqrt(max(dot(_e12233, _e12233), 0.0000000001f))), _e11883) + 1f);
                        let _e12241 = (_e11941.x * _e11911.y);
                        let _e12247 = (_e12226 + 3i);
                        let _e12251 = global_5.member[_e12247][1u];
                        let _e12256 = (((_e12241 * _e11941.z) * ((0.25f * (_e12239 * _e12239)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12251).y > 0.5f)));
                        let _e12259 = global_5.member[_e12226];
                        let _e12263 = global_5.member[(_e12226 + 1i)];
                        let _e12267 = global_5.member[(_e12226 + 2i)];
                        let _e12270 = global_5.member[_e12247];
                        let _e12272 = unpack2x16float(_e12259.x);
                        let _e12274 = unpack2x16float(_e12259.y);
                        let _e12276 = unpack2x16float(_e12259.z);
                        let _e12278 = unpack2x16float(_e12259.w);
                        let _e12280 = unpack2x16float(_e12263.x);
                        let _e12282 = unpack2x16float(_e12263.y);
                        let _e12284 = unpack2x16float(_e12263.z);
                        let _e12286 = unpack2x16float(_e12263.w);
                        let _e12288 = unpack2x16float(_e12267.x);
                        let _e12290 = unpack2x16float(_e12267.y);
                        let _e12292 = unpack2x16float(_e12267.z);
                        let _e12294 = unpack2x16float(_e12267.w);
                        let _e12296 = unpack2x16float(_e12270.x);
                        let _e12352 = ((((((((((vec3<f32>(_e12272.x, _e12272.y, _e12274.x) * 0.282095f) + (vec3<f32>(_e12274.y, _e12276.x, _e12276.y) * _e11912)) + (vec3<f32>(_e12278.x, _e12278.y, _e12280.x) * _e11913)) + (vec3<f32>(_e12280.y, _e12282.x, _e12282.y) * _e11914)) + (vec3<f32>(_e12284.x, _e12284.y, _e12286.x) * _e11916)) + (vec3<f32>(_e12286.y, _e12288.x, _e12288.y) * _e11918)) + (vec3<f32>(_e12290.x, _e12290.y, _e12292.x) * _e11922)) + (vec3<f32>(_e12292.y, _e12294.x, _e12294.y) * _e11923)) + (vec3<f32>(_e12296.x, _e12296.y, unpack2x16float(_e12270.y).x) * _e11927)) * _e12256);
                        let _e12359 = min((_e11909 + vec3<i32>(1i, 1i, 0i)), _e11928);
                        let _e12368 = (_e11879 + ((_e12359.x + (_e11905.x * (_e12359.y + (_e11905.y * _e12359.z)))) * 4i));
                        let _e12375 = ((((((vec3<f32>(_e12359) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11868) * _e11842) * 2f) - _e11842) - _e11841);
                        let _e12381 = (dot((_e12375 * inverseSqrt(max(dot(_e12375, _e12375), 0.0000000001f))), _e11883) + 1f);
                        let _e12382 = (_e11911.x * _e11911.y);
                        let _e12388 = (_e12368 + 3i);
                        let _e12392 = global_5.member[_e12388][1u];
                        let _e12397 = (((_e12382 * _e11941.z) * ((0.25f * (_e12381 * _e12381)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12392).y > 0.5f)));
                        let _e12400 = global_5.member[_e12368];
                        let _e12404 = global_5.member[(_e12368 + 1i)];
                        let _e12408 = global_5.member[(_e12368 + 2i)];
                        let _e12411 = global_5.member[_e12388];
                        let _e12413 = unpack2x16float(_e12400.x);
                        let _e12415 = unpack2x16float(_e12400.y);
                        let _e12417 = unpack2x16float(_e12400.z);
                        let _e12419 = unpack2x16float(_e12400.w);
                        let _e12421 = unpack2x16float(_e12404.x);
                        let _e12423 = unpack2x16float(_e12404.y);
                        let _e12425 = unpack2x16float(_e12404.z);
                        let _e12427 = unpack2x16float(_e12404.w);
                        let _e12429 = unpack2x16float(_e12408.x);
                        let _e12431 = unpack2x16float(_e12408.y);
                        let _e12433 = unpack2x16float(_e12408.z);
                        let _e12435 = unpack2x16float(_e12408.w);
                        let _e12437 = unpack2x16float(_e12411.x);
                        let _e12493 = ((((((((((vec3<f32>(_e12413.x, _e12413.y, _e12415.x) * 0.282095f) + (vec3<f32>(_e12415.y, _e12417.x, _e12417.y) * _e11912)) + (vec3<f32>(_e12419.x, _e12419.y, _e12421.x) * _e11913)) + (vec3<f32>(_e12421.y, _e12423.x, _e12423.y) * _e11914)) + (vec3<f32>(_e12425.x, _e12425.y, _e12427.x) * _e11916)) + (vec3<f32>(_e12427.y, _e12429.x, _e12429.y) * _e11918)) + (vec3<f32>(_e12431.x, _e12431.y, _e12433.x) * _e11922)) + (vec3<f32>(_e12433.y, _e12435.x, _e12435.y) * _e11923)) + (vec3<f32>(_e12437.x, _e12437.y, unpack2x16float(_e12411.y).x) * _e11927)) * _e12397);
                        let _e12500 = min((_e11909 + vec3<i32>(0i, 0i, 1i)), _e11928);
                        let _e12509 = (_e11879 + ((_e12500.x + (_e11905.x * (_e12500.y + (_e11905.y * _e12500.z)))) * 4i));
                        let _e12516 = ((((((vec3<f32>(_e12500) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11868) * _e11842) * 2f) - _e11842) - _e11841);
                        let _e12522 = (dot((_e12516 * inverseSqrt(max(dot(_e12516, _e12516), 0.0000000001f))), _e11883) + 1f);
                        let _e12529 = (_e12509 + 3i);
                        let _e12533 = global_5.member[_e12529][1u];
                        let _e12538 = (((_e11957 * _e11911.z) * ((0.25f * (_e12522 * _e12522)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12533).y > 0.5f)));
                        let _e12541 = global_5.member[_e12509];
                        let _e12545 = global_5.member[(_e12509 + 1i)];
                        let _e12549 = global_5.member[(_e12509 + 2i)];
                        let _e12552 = global_5.member[_e12529];
                        let _e12554 = unpack2x16float(_e12541.x);
                        let _e12556 = unpack2x16float(_e12541.y);
                        let _e12558 = unpack2x16float(_e12541.z);
                        let _e12560 = unpack2x16float(_e12541.w);
                        let _e12562 = unpack2x16float(_e12545.x);
                        let _e12564 = unpack2x16float(_e12545.y);
                        let _e12566 = unpack2x16float(_e12545.z);
                        let _e12568 = unpack2x16float(_e12545.w);
                        let _e12570 = unpack2x16float(_e12549.x);
                        let _e12572 = unpack2x16float(_e12549.y);
                        let _e12574 = unpack2x16float(_e12549.z);
                        let _e12576 = unpack2x16float(_e12549.w);
                        let _e12578 = unpack2x16float(_e12552.x);
                        let _e12634 = ((((((((((vec3<f32>(_e12554.x, _e12554.y, _e12556.x) * 0.282095f) + (vec3<f32>(_e12556.y, _e12558.x, _e12558.y) * _e11912)) + (vec3<f32>(_e12560.x, _e12560.y, _e12562.x) * _e11913)) + (vec3<f32>(_e12562.y, _e12564.x, _e12564.y) * _e11914)) + (vec3<f32>(_e12566.x, _e12566.y, _e12568.x) * _e11916)) + (vec3<f32>(_e12568.y, _e12570.x, _e12570.y) * _e11918)) + (vec3<f32>(_e12572.x, _e12572.y, _e12574.x) * _e11922)) + (vec3<f32>(_e12574.y, _e12576.x, _e12576.y) * _e11923)) + (vec3<f32>(_e12578.x, _e12578.y, unpack2x16float(_e12552.y).x) * _e11927)) * _e12538);
                        let _e12641 = min((_e11909 + vec3<i32>(1i, 0i, 1i)), _e11928);
                        let _e12650 = (_e11879 + ((_e12641.x + (_e11905.x * (_e12641.y + (_e11905.y * _e12641.z)))) * 4i));
                        let _e12657 = ((((((vec3<f32>(_e12641) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11868) * _e11842) * 2f) - _e11842) - _e11841);
                        let _e12663 = (dot((_e12657 * inverseSqrt(max(dot(_e12657, _e12657), 0.0000000001f))), _e11883) + 1f);
                        let _e12669 = (_e12650 + 3i);
                        let _e12673 = global_5.member[_e12669][1u];
                        let _e12678 = (((_e12099 * _e11911.z) * ((0.25f * (_e12663 * _e12663)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12673).y > 0.5f)));
                        let _e12681 = global_5.member[_e12650];
                        let _e12685 = global_5.member[(_e12650 + 1i)];
                        let _e12689 = global_5.member[(_e12650 + 2i)];
                        let _e12692 = global_5.member[_e12669];
                        let _e12694 = unpack2x16float(_e12681.x);
                        let _e12696 = unpack2x16float(_e12681.y);
                        let _e12698 = unpack2x16float(_e12681.z);
                        let _e12700 = unpack2x16float(_e12681.w);
                        let _e12702 = unpack2x16float(_e12685.x);
                        let _e12704 = unpack2x16float(_e12685.y);
                        let _e12706 = unpack2x16float(_e12685.z);
                        let _e12708 = unpack2x16float(_e12685.w);
                        let _e12710 = unpack2x16float(_e12689.x);
                        let _e12712 = unpack2x16float(_e12689.y);
                        let _e12714 = unpack2x16float(_e12689.z);
                        let _e12716 = unpack2x16float(_e12689.w);
                        let _e12718 = unpack2x16float(_e12692.x);
                        let _e12774 = ((((((((((vec3<f32>(_e12694.x, _e12694.y, _e12696.x) * 0.282095f) + (vec3<f32>(_e12696.y, _e12698.x, _e12698.y) * _e11912)) + (vec3<f32>(_e12700.x, _e12700.y, _e12702.x) * _e11913)) + (vec3<f32>(_e12702.y, _e12704.x, _e12704.y) * _e11914)) + (vec3<f32>(_e12706.x, _e12706.y, _e12708.x) * _e11916)) + (vec3<f32>(_e12708.y, _e12710.x, _e12710.y) * _e11918)) + (vec3<f32>(_e12712.x, _e12712.y, _e12714.x) * _e11922)) + (vec3<f32>(_e12714.y, _e12716.x, _e12716.y) * _e11923)) + (vec3<f32>(_e12718.x, _e12718.y, unpack2x16float(_e12692.y).x) * _e11927)) * _e12678);
                        let _e12781 = min((_e11909 + vec3<i32>(0i, 1i, 1i)), _e11928);
                        let _e12790 = (_e11879 + ((_e12781.x + (_e11905.x * (_e12781.y + (_e11905.y * _e12781.z)))) * 4i));
                        let _e12797 = ((((((vec3<f32>(_e12781) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11868) * _e11842) * 2f) - _e11842) - _e11841);
                        let _e12803 = (dot((_e12797 * inverseSqrt(max(dot(_e12797, _e12797), 0.0000000001f))), _e11883) + 1f);
                        let _e12809 = (_e12790 + 3i);
                        let _e12813 = global_5.member[_e12809][1u];
                        let _e12818 = (((_e12241 * _e11911.z) * ((0.25f * (_e12803 * _e12803)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12813).y > 0.5f)));
                        let _e12821 = global_5.member[_e12790];
                        let _e12825 = global_5.member[(_e12790 + 1i)];
                        let _e12829 = global_5.member[(_e12790 + 2i)];
                        let _e12832 = global_5.member[_e12809];
                        let _e12834 = unpack2x16float(_e12821.x);
                        let _e12836 = unpack2x16float(_e12821.y);
                        let _e12838 = unpack2x16float(_e12821.z);
                        let _e12840 = unpack2x16float(_e12821.w);
                        let _e12842 = unpack2x16float(_e12825.x);
                        let _e12844 = unpack2x16float(_e12825.y);
                        let _e12846 = unpack2x16float(_e12825.z);
                        let _e12848 = unpack2x16float(_e12825.w);
                        let _e12850 = unpack2x16float(_e12829.x);
                        let _e12852 = unpack2x16float(_e12829.y);
                        let _e12854 = unpack2x16float(_e12829.z);
                        let _e12856 = unpack2x16float(_e12829.w);
                        let _e12858 = unpack2x16float(_e12832.x);
                        let _e12914 = ((((((((((vec3<f32>(_e12834.x, _e12834.y, _e12836.x) * 0.282095f) + (vec3<f32>(_e12836.y, _e12838.x, _e12838.y) * _e11912)) + (vec3<f32>(_e12840.x, _e12840.y, _e12842.x) * _e11913)) + (vec3<f32>(_e12842.y, _e12844.x, _e12844.y) * _e11914)) + (vec3<f32>(_e12846.x, _e12846.y, _e12848.x) * _e11916)) + (vec3<f32>(_e12848.y, _e12850.x, _e12850.y) * _e11918)) + (vec3<f32>(_e12852.x, _e12852.y, _e12854.x) * _e11922)) + (vec3<f32>(_e12854.y, _e12856.x, _e12856.y) * _e11923)) + (vec3<f32>(_e12858.x, _e12858.y, unpack2x16float(_e12832.y).x) * _e11927)) * _e12818);
                        let _e12921 = min((_e11909 + vec3<i32>(1i, 1i, 1i)), _e11928);
                        let _e12930 = (_e11879 + ((_e12921.x + (_e11905.x * (_e12921.y + (_e11905.y * _e12921.z)))) * 4i));
                        let _e12937 = ((((((vec3<f32>(_e12921) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11868) * _e11842) * 2f) - _e11842) - _e11841);
                        let _e12943 = (dot((_e12937 * inverseSqrt(max(dot(_e12937, _e12937), 0.0000000001f))), _e11883) + 1f);
                        let _e12949 = (_e12930 + 3i);
                        let _e12953 = global_5.member[_e12949][1u];
                        let _e12958 = (((_e12382 * _e11911.z) * ((0.25f * (_e12943 * _e12943)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12953).y > 0.5f)));
                        let _e12961 = global_5.member[_e12930];
                        let _e12965 = global_5.member[(_e12930 + 1i)];
                        let _e12969 = global_5.member[(_e12930 + 2i)];
                        let _e12972 = global_5.member[_e12949];
                        let _e12974 = unpack2x16float(_e12961.x);
                        let _e12976 = unpack2x16float(_e12961.y);
                        let _e12978 = unpack2x16float(_e12961.z);
                        let _e12980 = unpack2x16float(_e12961.w);
                        let _e12982 = unpack2x16float(_e12965.x);
                        let _e12984 = unpack2x16float(_e12965.y);
                        let _e12986 = unpack2x16float(_e12965.z);
                        let _e12988 = unpack2x16float(_e12965.w);
                        let _e12990 = unpack2x16float(_e12969.x);
                        let _e12992 = unpack2x16float(_e12969.y);
                        let _e12994 = unpack2x16float(_e12969.z);
                        let _e12996 = unpack2x16float(_e12969.w);
                        let _e12998 = unpack2x16float(_e12972.x);
                        let _e13054 = ((((((((((vec3<f32>(_e12974.x, _e12974.y, _e12976.x) * 0.282095f) + (vec3<f32>(_e12976.y, _e12978.x, _e12978.y) * _e11912)) + (vec3<f32>(_e12980.x, _e12980.y, _e12982.x) * _e11913)) + (vec3<f32>(_e12982.y, _e12984.x, _e12984.y) * _e11914)) + (vec3<f32>(_e12986.x, _e12986.y, _e12988.x) * _e11916)) + (vec3<f32>(_e12988.y, _e12990.x, _e12990.y) * _e11918)) + (vec3<f32>(_e12992.x, _e12992.y, _e12994.x) * _e11922)) + (vec3<f32>(_e12994.y, _e12996.x, _e12996.y) * _e11923)) + (vec3<f32>(_e12998.x, _e12998.y, unpack2x16float(_e12972.y).x) * _e11927)) * _e12958);
                        let _e13059 = (((((((vec4<f32>(_e12069.x, _e12069.y, _e12069.z, _e11973) + vec4<f32>(_e12210.x, _e12210.y, _e12210.z, _e12114)) + vec4<f32>(_e12352.x, _e12352.y, _e12352.z, _e12256)) + vec4<f32>(_e12493.x, _e12493.y, _e12493.z, _e12397)) + vec4<f32>(_e12634.x, _e12634.y, _e12634.z, _e12538)) + vec4<f32>(_e12774.x, _e12774.y, _e12774.z, _e12678)) + vec4<f32>(_e12914.x, _e12914.y, _e12914.z, _e12818)) + vec4<f32>(_e13054.x, _e13054.y, _e13054.z, _e12958));
                        phi_43561_ = _e11804;
                        if (_e13059.w > 0.00001f) {
                            phi_43561_ = mix(_e11804, ((max(_e13059.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e13059.w)) * _e11873.z), vec3(_e11861));
                        }
                        let _e13071 = phi_43561_;
                        phi_43560_ = _e13071;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13073 = phi_43560_;
                        phi_41454_ = _e13073;
                        phi_41453_ = (_e11806 + 1i);
                    }
                }
                let _e15542 = local_171;
                phi_41547_ = _e15542;
            }
            let _e13076 = phi_41547_;
            let _e13079 = global.member_34[0u];
            phi_41568_ = _e11791;
            if (_e13079 > 0.5f) {
                phi_41525_ = vec3<f32>(0f, 0f, 0f);
                phi_41459_ = 0f;
                phi_41458_ = 0i;
                loop {
                    let _e13083 = phi_41525_;
                    let _e13085 = phi_41459_;
                    let _e13087 = phi_41458_;
                    local_136 = _e13085;
                    local_137 = _e13083;
                    if (_e13087 < i32(_e13079)) {
                        if (_e13085 > 0.999f) {
                            break;
                        }
                        let _e13090 = (_e13087 * 8i);
                        let _e13093 = global_5.member[_e13090];
                        let _e13094 = bitcast<vec4<f32>>(_e13093);
                        let _e13098 = global_5.member[(_e13090 + 1i)];
                        let _e13099 = bitcast<vec4<f32>>(_e13098);
                        let _e13103 = global_5.member[(_e13090 + 2i)];
                        let _e13104 = bitcast<vec4<f32>>(_e13103);
                        let _e13105 = _e13094.xyz;
                        let _e13109 = _e13099.xyz;
                        let _e13113 = _e13104.xyz;
                        let _e13117 = vec3<f32>((dot(_e13105, _e1438) + _e13094.w), (dot(_e13109, _e1438) + _e13099.w), (dot(_e13113, _e1438) + _e13104.w));
                        let _e13121 = global_5.member[(_e13090 + 3i)];
                        let _e13122 = bitcast<vec4<f32>>(_e13121);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e13127 = (_e13122.xyz - abs(_e13117));
                                let _e13132 = min(_e13127.x, min(_e13127.y, _e13127.z));
                                if (_e13132 <= 0f) {
                                    phi_41460_ = 0f;
                                    break;
                                }
                                if (_e13122.w <= 0f) {
                                    phi_41460_ = 1f;
                                    break;
                                }
                                let _e13136 = min((_e13132 / _e13122.w), 1f);
                                phi_41460_ = ((_e13136 * _e13136) * (3f - (2f * _e13136)));
                                break;
                            }
                        }
                        let _e13142 = phi_41460_;
                        if (_e13142 <= 0f) {
                            phi_43566_ = _e13083;
                            phi_43565_ = _e13085;
                            continue;
                        }
                        let _e13147 = global_5.member[(_e13090 + 4i)];
                        let _e13148 = bitcast<vec4<f32>>(_e13147);
                        let _e13152 = global_5.member[(_e13090 + 5i)];
                        let _e13153 = bitcast<vec4<f32>>(_e13152);
                        let _e13157 = vec3<f32>(dot(_e13105, _e11577), dot(_e13109, _e11577), dot(_e13113, _e11577));
                        if (_e13148.w > 0.5f) {
                            let _e13160 = _e13148.xyz;
                            let _e13162 = -(_e13160);
                            let _e13163 = clamp(_e13117, _e13162, _e13160);
                            let _e13167 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e13157));
                            let _e13171 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e13162, _e13160, step(vec3<f32>(0f, 0f, 0f), _e13157)) - _e13163) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e13157, _e13167)), _e13167);
                            let _e13180 = ((_e13163 + (_e13157 * max(min(_e13171.x, min(_e13171.y, _e13171.z)), 0f))) - _e13153.xyz);
                            if (dot(_e13180, _e13180) > 0.000000000001f) {
                                phi_41461_ = normalize(_e13180);
                            } else {
                                phi_41461_ = _e13157;
                            }
                            let _e13185 = phi_41461_;
                            phi_41462_ = _e13185;
                        } else {
                            phi_41462_ = _e13157;
                        }
                        let _e13187 = phi_41462_;
                        let _e13192 = global_5.member[(_e13090 + 6i)][0u];
                        let _e13193 = bitcast<i32>(_e13192);
                        let _e13204 = vec2<f32>(((atan2(_e13187.x, -(_e13187.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e13187.y, -1f, 1f)) * 0.31830987f));
                        let _e13205 = (_e11575 * 5f);
                        let _e13207 = min(i32(_e13205), 4i);
                        local_6 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13209 = local_6[_e13207];
                        let _e13211 = (_e13193 + _e13209.x);
                        let _e13215 = ((_e13204 * vec2<f32>(_e13209.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13216 = floor(_e13215);
                        let _e13217 = (_e13215 - _e13216);
                        let _e13219 = i32(_e13216.x);
                        let _e13221 = i32(_e13216.y);
                        phi_41463_ = _e13219;
                        if (_e13219 < 0i) {
                            phi_41463_ = (_e13219 + _e13209.y);
                        }
                        let _e13226 = phi_41463_;
                        phi_41464_ = _e13226;
                        if (_e13226 >= _e13209.y) {
                            phi_41464_ = (_e13226 - _e13209.y);
                        }
                        let _e13231 = phi_41464_;
                        let _e13232 = (_e13231 + 1i);
                        let _e13234 = select(_e13232, 0i, (_e13232 == _e13209.y));
                        let _e13241 = (_e13211 + (max(_e13221, 0i) * _e13209.y));
                        let _e13242 = (_e13241 + _e13231);
                        let _e13247 = global_5.member[(_e13242 >> bitcast<u32>(1i))];
                        if ((_e13242 & 1i) == 0i) {
                            phi_41470_ = _e13247.xy;
                        } else {
                            phi_41470_ = _e13247.zw;
                        }
                        let _e13253 = phi_41470_;
                        let _e13255 = unpack2x16float(_e13253.x);
                        let _e13262 = (_e13241 + _e13234);
                        let _e13267 = global_5.member[(_e13262 >> bitcast<u32>(1i))];
                        if ((_e13262 & 1i) == 0i) {
                            phi_41472_ = _e13267.xy;
                        } else {
                            phi_41472_ = _e13267.zw;
                        }
                        let _e13273 = phi_41472_;
                        let _e13275 = unpack2x16float(_e13273.x);
                        let _e13283 = (_e13211 + (min((_e13221 + 1i), (_e13209.z - 1i)) * _e13209.y));
                        let _e13284 = (_e13283 + _e13231);
                        let _e13289 = global_5.member[(_e13284 >> bitcast<u32>(1i))];
                        if ((_e13284 & 1i) == 0i) {
                            phi_41475_ = _e13289.xy;
                        } else {
                            phi_41475_ = _e13289.zw;
                        }
                        let _e13295 = phi_41475_;
                        let _e13297 = unpack2x16float(_e13295.x);
                        let _e13304 = (_e13283 + _e13234);
                        let _e13309 = global_5.member[(_e13304 >> bitcast<u32>(1i))];
                        if ((_e13304 & 1i) == 0i) {
                            phi_41476_ = _e13309.xy;
                        } else {
                            phi_41476_ = _e13309.zw;
                        }
                        let _e13315 = phi_41476_;
                        let _e13317 = unpack2x16float(_e13315.x);
                        let _e13325 = vec3(_e13217.x);
                        local_5 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13333 = local_5[(_e13207 + 1i)];
                        let _e13335 = (_e13193 + _e13333.x);
                        let _e13339 = ((_e13204 * vec2<f32>(_e13333.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13340 = floor(_e13339);
                        let _e13341 = (_e13339 - _e13340);
                        let _e13343 = i32(_e13340.x);
                        let _e13345 = i32(_e13340.y);
                        phi_41477_ = _e13343;
                        if (_e13343 < 0i) {
                            phi_41477_ = (_e13343 + _e13333.y);
                        }
                        let _e13350 = phi_41477_;
                        phi_41478_ = _e13350;
                        if (_e13350 >= _e13333.y) {
                            phi_41478_ = (_e13350 - _e13333.y);
                        }
                        let _e13355 = phi_41478_;
                        let _e13356 = (_e13355 + 1i);
                        let _e13358 = select(_e13356, 0i, (_e13356 == _e13333.y));
                        let _e13365 = (_e13335 + (max(_e13345, 0i) * _e13333.y));
                        let _e13366 = (_e13365 + _e13355);
                        let _e13371 = global_5.member[(_e13366 >> bitcast<u32>(1i))];
                        if ((_e13366 & 1i) == 0i) {
                            phi_41484_ = _e13371.xy;
                        } else {
                            phi_41484_ = _e13371.zw;
                        }
                        let _e13377 = phi_41484_;
                        let _e13379 = unpack2x16float(_e13377.x);
                        let _e13386 = (_e13365 + _e13358);
                        let _e13391 = global_5.member[(_e13386 >> bitcast<u32>(1i))];
                        if ((_e13386 & 1i) == 0i) {
                            phi_41486_ = _e13391.xy;
                        } else {
                            phi_41486_ = _e13391.zw;
                        }
                        let _e13397 = phi_41486_;
                        let _e13399 = unpack2x16float(_e13397.x);
                        let _e13407 = (_e13335 + (min((_e13345 + 1i), (_e13333.z - 1i)) * _e13333.y));
                        let _e13408 = (_e13407 + _e13355);
                        let _e13413 = global_5.member[(_e13408 >> bitcast<u32>(1i))];
                        if ((_e13408 & 1i) == 0i) {
                            phi_41489_ = _e13413.xy;
                        } else {
                            phi_41489_ = _e13413.zw;
                        }
                        let _e13419 = phi_41489_;
                        let _e13421 = unpack2x16float(_e13419.x);
                        let _e13428 = (_e13407 + _e13358);
                        let _e13433 = global_5.member[(_e13428 >> bitcast<u32>(1i))];
                        if ((_e13428 & 1i) == 0i) {
                            phi_41490_ = _e13433.xy;
                        } else {
                            phi_41490_ = _e13433.zw;
                        }
                        let _e13439 = phi_41490_;
                        let _e13441 = unpack2x16float(_e13439.x);
                        let _e13449 = vec3(_e13341.x);
                        let _e13462 = (_e13142 * (1f - _e13085));
                        phi_43566_ = (_e13083 + ((mix(mix(mix(vec3<f32>(_e13255.x, _e13255.y, unpack2x16float(_e13253.y).x), vec3<f32>(_e13275.x, _e13275.y, unpack2x16float(_e13273.y).x), _e13325), mix(vec3<f32>(_e13297.x, _e13297.y, unpack2x16float(_e13295.y).x), vec3<f32>(_e13317.x, _e13317.y, unpack2x16float(_e13315.y).x), _e13325), vec3(_e13217.y)), mix(mix(vec3<f32>(_e13379.x, _e13379.y, unpack2x16float(_e13377.y).x), vec3<f32>(_e13399.x, _e13399.y, unpack2x16float(_e13397.y).x), _e13449), mix(vec3<f32>(_e13421.x, _e13421.y, unpack2x16float(_e13419.y).x), vec3<f32>(_e13441.x, _e13441.y, unpack2x16float(_e13439.y).x), _e13449), vec3(_e13341.y)), vec3((_e13205 - f32(_e13207)))) * _e13153.w) * _e13462));
                        phi_43565_ = (_e13085 + _e13462);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13467 = phi_43566_;
                        let _e13469 = phi_43565_;
                        phi_41525_ = _e13467;
                        phi_41459_ = _e13469;
                        phi_41458_ = (_e13087 + 1i);
                    }
                }
                let _e13472 = local_136;
                let _e13476 = local_137;
                phi_41568_ = (_e13476 + (_e11791 * (1f - _e13472)));
            }
            let _e13479 = phi_41568_;
            if _e11581 {
                let _e13484 = textureSample(global_8, global_9, (((vec2<f32>(_e8540, _e11575) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_41569_ = _e13484.xy;
            } else {
                let _e13487 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e11575) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_41569_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e13487.x * _e13487.x), exp2((-9.28f * _e8540))) * _e13487.x) + _e13487.y)) + _e13487.zw);
            }
            let _e13500 = phi_41569_;
            let _e13505 = ((_e8544 * _e13500.x) + vec3(_e13500.y));
            let _e13514 = (_e11561 + ((_e13505 * _e13479) * _e2319));
            phi_43024_ = _e13514;
            phi_42387_ = (((_e2225 * (1f - _e4507)) * ((_e11563 * (vec3<f32>(1f, 1f, 1f) - _e8544)) + (((vec3<f32>(1f, 1f, 1f) - _e13505) * _e13076) * _e2319))) + _e13514);
        }
        let _e13518 = phi_43024_;
        let _e13520 = phi_42387_;
        phi_43015_ = _e13518;
        phi_42383_ = _e13520;
    }
    let _e13522 = phi_43015_;
    let _e13524 = phi_42383_;
    let _e13527 = global_10.member_1[1u];
    let _e13531 = global_10.member_5;
    let _e13533 = textureSample(global_34, global_7, _e455);
    let _e13536 = global_31;
    let _e13541 = global_33[2u];
    let _e13545 = -(length(_e1439));
    let _e13548 = global.member_7[3u];
    let _e13554 = global.member_9[3u];
    phi_42592_ = (1f - exp((_e13545 * _e13548)));
    if (_e13554 != 0f) {
        let _e13558 = (_e13554 * (_e1438 - _e1437).y);
        if (abs(_e13558) < 0.0001f) {
            phi_42589_ = (1f - (0.5f * _e13558));
        } else {
            phi_42589_ = ((1f - exp(min(-(_e13558), 60f))) / _e13558);
        }
        let _e13569 = phi_42589_;
        let _e13573 = global.member_6[1u];
        let _e13576 = global.member_6[3u];
        phi_42592_ = (1f - exp(((_e13545 * (_e13548 * exp(min((-(_e13554) * (_e13573 - _e13576)), 30f)))) * _e13569)));
    }
    let _e13587 = phi_42592_;
    let _e13589 = global.member_7;
    let _e13595 = global.member_34[2u];
    phi_43010_ = mix((mix(_e13524, _e2225, vec3(_e13527)) + (((_e13531.xyz * _e13533.xyz) * (vec3<f32>(1f, 1f, 1f) + _e13536.yzw)) * _e13541)), _e13589.xyz, vec3(_e13587));
    if (_e13595 > 0.5f) {
        let _e13599 = global.member_29[0u];
        if (_e13599 > 0.5f) {
            let _e13602 = global.member_29;
            let _e13609 = ((_e13602.z * _e1430.x) - (_e13602.w * _e1430.z));
            let _e13613 = ((_e13602.w * _e1430.x) + (_e13602.z * _e1430.z));
            let _e13617 = (1.092548f * _e13609);
            local_4 = array<f32, 9>(0.282095f, (0.488603f * _e1430.y), (0.488603f * _e13613), (0.488603f * _e13609), (_e13617 * _e1430.y), ((1.092548f * _e1430.y) * _e13613), (0.315392f * (((3f * _e13613) * _e13613) - 1f)), (_e13617 * _e13613), (0.546274f * ((_e13609 * _e13609) - (_e1430.y * _e1430.y))));
            phi_42797_ = vec3<f32>(0f, 0f, 0f);
            phi_42796_ = 0i;
            loop {
                let _e13632 = phi_42797_;
                let _e13634 = phi_42796_;
                local_138 = _e13632;
                if (_e13634 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e13638 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e13634, 0i)), 0i);
                    let _e13641 = local_4[_e13634];
                    phi_42797_ = (_e13632 + (_e13638.xyz * _e13641));
                    phi_42796_ = (_e13634 + 1i);
                }
            }
            let _e13646 = local_138;
            let _e13650 = global.member_29[1u];
            phi_42798_ = (max(_e13646, vec3<f32>(0f, 0f, 0f)) * _e13650);
        } else {
            let _e13653 = global.member_9;
            let _e13656 = global.member_8;
            let _e13665 = global.member_8[3u];
            phi_42798_ = (mix(_e13653.xyz, _e13656.xyz, vec3(((_e1430.y * 0.5f) + 0.5f))) * _e13665);
        }
        let _e13668 = phi_42798_;
        let _e13671 = global.member_34[1u];
        phi_42803_ = _e13668;
        if (_e13671 > 0.5f) {
            let _e13676 = global.member_34[0u];
            phi_42802_ = _e13668;
            phi_42801_ = 0i;
            loop {
                let _e13679 = phi_42802_;
                let _e13681 = phi_42801_;
                local_172 = _e13679;
                if (_e13681 < i32(_e13671)) {
                    let _e13684 = (8i * (i32(_e13676) + _e13681));
                    let _e13688 = global_5.member[(_e13684 + 3i)];
                    let _e13689 = bitcast<vec4<f32>>(_e13688);
                    let _e13692 = global_5.member[_e13684];
                    let _e13693 = bitcast<vec4<f32>>(_e13692);
                    let _e13697 = global_5.member[(_e13684 + 1i)];
                    let _e13698 = bitcast<vec4<f32>>(_e13697);
                    let _e13702 = global_5.member[(_e13684 + 2i)];
                    let _e13703 = bitcast<vec4<f32>>(_e13702);
                    let _e13704 = _e13693.xyz;
                    let _e13708 = _e13698.xyz;
                    let _e13712 = _e13703.xyz;
                    let _e13716 = vec3<f32>((dot(_e13704, _e1438) + _e13693.w), (dot(_e13708, _e1438) + _e13698.w), (dot(_e13712, _e1438) + _e13703.w));
                    let _e13717 = _e13689.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e13721 = (_e13717 - abs(_e13716));
                            let _e13726 = min(_e13721.x, min(_e13721.y, _e13721.z));
                            if (_e13726 <= 0f) {
                                phi_43333_ = 0f;
                                break;
                            }
                            if (_e13689.w <= 0f) {
                                phi_43333_ = 1f;
                                break;
                            }
                            let _e13730 = min((_e13726 / _e13689.w), 1f);
                            phi_43333_ = ((_e13730 * _e13730) * (3f - (2f * _e13730)));
                            break;
                        }
                    }
                    let _e13736 = phi_43333_;
                    if (_e13736 <= 0f) {
                        phi_43661_ = _e13679;
                        continue;
                    }
                    let _e13741 = global_5.member[(_e13684 + 4i)];
                    let _e13743 = bitcast<vec4<f32>>(_e13741).xyz;
                    let _e13747 = global_5.member[(_e13684 + 5i)];
                    let _e13748 = bitcast<vec4<f32>>(_e13747);
                    let _e13753 = global_5.member[(_e13684 + 6i)][0u];
                    let _e13754 = bitcast<i32>(_e13753);
                    let _e13755 = dot(_e13704, _e1430);
                    let _e13756 = dot(_e13708, _e1430);
                    let _e13757 = dot(_e13712, _e1430);
                    let _e13758 = vec3<f32>(_e13755, _e13756, _e13757);
                    let _e13764 = ((_e1438 + (_e1430 * _e13748.x)) + (_e1440 * _e13748.y));
                    let _e13779 = clamp(((((vec3<f32>((dot(_e13704, _e13764) + _e13693.w), (dot(_e13708, _e13764) + _e13698.w), (dot(_e13712, _e13764) + _e13703.w)) + _e13717) / max((_e13717 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e13743) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e13743 - vec3<f32>(1f, 1f, 1f)));
                    let _e13780 = vec3<i32>(_e13743);
                    let _e13784 = min(vec3<i32>(_e13779), max((_e13780 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e13786 = (_e13779 - vec3<f32>(_e13784));
                    let _e13787 = (0.488603f * _e13756);
                    let _e13788 = (0.488603f * _e13757);
                    let _e13789 = (0.488603f * _e13755);
                    let _e13790 = (1.092548f * _e13755);
                    let _e13791 = (_e13790 * _e13756);
                    let _e13793 = ((1.092548f * _e13756) * _e13757);
                    let _e13797 = (0.315392f * (((3f * _e13757) * _e13757) - 1f));
                    let _e13798 = (_e13790 * _e13757);
                    let _e13802 = (0.546274f * ((_e13755 * _e13755) - (_e13756 * _e13756)));
                    let _e13803 = (_e13780 - vec3<i32>(1i, 1i, 1i));
                    let _e13804 = min(_e13784, _e13803);
                    let _e13815 = (_e13754 + ((_e13804.x + (_e13780.x * (_e13804.y + (_e13780.y * _e13804.z)))) * 4i));
                    let _e13816 = (vec3<f32>(1f, 1f, 1f) - _e13786);
                    let _e13823 = ((((((vec3<f32>(_e13804) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13743) * _e13717) * 2f) - _e13717) - _e13716);
                    let _e13829 = (dot((_e13823 * inverseSqrt(max(dot(_e13823, _e13823), 0.0000000001f))), _e13758) + 1f);
                    let _e13832 = (_e13816.x * _e13816.y);
                    let _e13839 = (_e13815 + 3i);
                    let _e13843 = global_5.member[_e13839][1u];
                    let _e13848 = (((_e13832 * _e13816.z) * ((0.25f * (_e13829 * _e13829)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13843).y > 0.5f)));
                    let _e13851 = global_5.member[_e13815];
                    let _e13855 = global_5.member[(_e13815 + 1i)];
                    let _e13859 = global_5.member[(_e13815 + 2i)];
                    let _e13862 = global_5.member[_e13839];
                    let _e13864 = unpack2x16float(_e13851.x);
                    let _e13866 = unpack2x16float(_e13851.y);
                    let _e13868 = unpack2x16float(_e13851.z);
                    let _e13870 = unpack2x16float(_e13851.w);
                    let _e13872 = unpack2x16float(_e13855.x);
                    let _e13874 = unpack2x16float(_e13855.y);
                    let _e13876 = unpack2x16float(_e13855.z);
                    let _e13878 = unpack2x16float(_e13855.w);
                    let _e13880 = unpack2x16float(_e13859.x);
                    let _e13882 = unpack2x16float(_e13859.y);
                    let _e13884 = unpack2x16float(_e13859.z);
                    let _e13886 = unpack2x16float(_e13859.w);
                    let _e13888 = unpack2x16float(_e13862.x);
                    let _e13944 = ((((((((((vec3<f32>(_e13864.x, _e13864.y, _e13866.x) * 0.282095f) + (vec3<f32>(_e13866.y, _e13868.x, _e13868.y) * _e13787)) + (vec3<f32>(_e13870.x, _e13870.y, _e13872.x) * _e13788)) + (vec3<f32>(_e13872.y, _e13874.x, _e13874.y) * _e13789)) + (vec3<f32>(_e13876.x, _e13876.y, _e13878.x) * _e13791)) + (vec3<f32>(_e13878.y, _e13880.x, _e13880.y) * _e13793)) + (vec3<f32>(_e13882.x, _e13882.y, _e13884.x) * _e13797)) + (vec3<f32>(_e13884.y, _e13886.x, _e13886.y) * _e13798)) + (vec3<f32>(_e13888.x, _e13888.y, unpack2x16float(_e13862.y).x) * _e13802)) * _e13848);
                    let _e13950 = min((_e13784 + vec3<i32>(1i, 0i, 0i)), _e13803);
                    let _e13959 = (_e13754 + ((_e13950.x + (_e13780.x * (_e13950.y + (_e13780.y * _e13950.z)))) * 4i));
                    let _e13966 = ((((((vec3<f32>(_e13950) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13743) * _e13717) * 2f) - _e13717) - _e13716);
                    let _e13972 = (dot((_e13966 * inverseSqrt(max(dot(_e13966, _e13966), 0.0000000001f))), _e13758) + 1f);
                    let _e13974 = (_e13786.x * _e13816.y);
                    let _e13980 = (_e13959 + 3i);
                    let _e13984 = global_5.member[_e13980][1u];
                    let _e13989 = (((_e13974 * _e13816.z) * ((0.25f * (_e13972 * _e13972)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13984).y > 0.5f)));
                    let _e13992 = global_5.member[_e13959];
                    let _e13996 = global_5.member[(_e13959 + 1i)];
                    let _e14000 = global_5.member[(_e13959 + 2i)];
                    let _e14003 = global_5.member[_e13980];
                    let _e14005 = unpack2x16float(_e13992.x);
                    let _e14007 = unpack2x16float(_e13992.y);
                    let _e14009 = unpack2x16float(_e13992.z);
                    let _e14011 = unpack2x16float(_e13992.w);
                    let _e14013 = unpack2x16float(_e13996.x);
                    let _e14015 = unpack2x16float(_e13996.y);
                    let _e14017 = unpack2x16float(_e13996.z);
                    let _e14019 = unpack2x16float(_e13996.w);
                    let _e14021 = unpack2x16float(_e14000.x);
                    let _e14023 = unpack2x16float(_e14000.y);
                    let _e14025 = unpack2x16float(_e14000.z);
                    let _e14027 = unpack2x16float(_e14000.w);
                    let _e14029 = unpack2x16float(_e14003.x);
                    let _e14085 = ((((((((((vec3<f32>(_e14005.x, _e14005.y, _e14007.x) * 0.282095f) + (vec3<f32>(_e14007.y, _e14009.x, _e14009.y) * _e13787)) + (vec3<f32>(_e14011.x, _e14011.y, _e14013.x) * _e13788)) + (vec3<f32>(_e14013.y, _e14015.x, _e14015.y) * _e13789)) + (vec3<f32>(_e14017.x, _e14017.y, _e14019.x) * _e13791)) + (vec3<f32>(_e14019.y, _e14021.x, _e14021.y) * _e13793)) + (vec3<f32>(_e14023.x, _e14023.y, _e14025.x) * _e13797)) + (vec3<f32>(_e14025.y, _e14027.x, _e14027.y) * _e13798)) + (vec3<f32>(_e14029.x, _e14029.y, unpack2x16float(_e14003.y).x) * _e13802)) * _e13989);
                    let _e14092 = min((_e13784 + vec3<i32>(0i, 1i, 0i)), _e13803);
                    let _e14101 = (_e13754 + ((_e14092.x + (_e13780.x * (_e14092.y + (_e13780.y * _e14092.z)))) * 4i));
                    let _e14108 = ((((((vec3<f32>(_e14092) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13743) * _e13717) * 2f) - _e13717) - _e13716);
                    let _e14114 = (dot((_e14108 * inverseSqrt(max(dot(_e14108, _e14108), 0.0000000001f))), _e13758) + 1f);
                    let _e14116 = (_e13816.x * _e13786.y);
                    let _e14122 = (_e14101 + 3i);
                    let _e14126 = global_5.member[_e14122][1u];
                    let _e14131 = (((_e14116 * _e13816.z) * ((0.25f * (_e14114 * _e14114)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14126).y > 0.5f)));
                    let _e14134 = global_5.member[_e14101];
                    let _e14138 = global_5.member[(_e14101 + 1i)];
                    let _e14142 = global_5.member[(_e14101 + 2i)];
                    let _e14145 = global_5.member[_e14122];
                    let _e14147 = unpack2x16float(_e14134.x);
                    let _e14149 = unpack2x16float(_e14134.y);
                    let _e14151 = unpack2x16float(_e14134.z);
                    let _e14153 = unpack2x16float(_e14134.w);
                    let _e14155 = unpack2x16float(_e14138.x);
                    let _e14157 = unpack2x16float(_e14138.y);
                    let _e14159 = unpack2x16float(_e14138.z);
                    let _e14161 = unpack2x16float(_e14138.w);
                    let _e14163 = unpack2x16float(_e14142.x);
                    let _e14165 = unpack2x16float(_e14142.y);
                    let _e14167 = unpack2x16float(_e14142.z);
                    let _e14169 = unpack2x16float(_e14142.w);
                    let _e14171 = unpack2x16float(_e14145.x);
                    let _e14227 = ((((((((((vec3<f32>(_e14147.x, _e14147.y, _e14149.x) * 0.282095f) + (vec3<f32>(_e14149.y, _e14151.x, _e14151.y) * _e13787)) + (vec3<f32>(_e14153.x, _e14153.y, _e14155.x) * _e13788)) + (vec3<f32>(_e14155.y, _e14157.x, _e14157.y) * _e13789)) + (vec3<f32>(_e14159.x, _e14159.y, _e14161.x) * _e13791)) + (vec3<f32>(_e14161.y, _e14163.x, _e14163.y) * _e13793)) + (vec3<f32>(_e14165.x, _e14165.y, _e14167.x) * _e13797)) + (vec3<f32>(_e14167.y, _e14169.x, _e14169.y) * _e13798)) + (vec3<f32>(_e14171.x, _e14171.y, unpack2x16float(_e14145.y).x) * _e13802)) * _e14131);
                    let _e14234 = min((_e13784 + vec3<i32>(1i, 1i, 0i)), _e13803);
                    let _e14243 = (_e13754 + ((_e14234.x + (_e13780.x * (_e14234.y + (_e13780.y * _e14234.z)))) * 4i));
                    let _e14250 = ((((((vec3<f32>(_e14234) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13743) * _e13717) * 2f) - _e13717) - _e13716);
                    let _e14256 = (dot((_e14250 * inverseSqrt(max(dot(_e14250, _e14250), 0.0000000001f))), _e13758) + 1f);
                    let _e14257 = (_e13786.x * _e13786.y);
                    let _e14263 = (_e14243 + 3i);
                    let _e14267 = global_5.member[_e14263][1u];
                    let _e14272 = (((_e14257 * _e13816.z) * ((0.25f * (_e14256 * _e14256)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14267).y > 0.5f)));
                    let _e14275 = global_5.member[_e14243];
                    let _e14279 = global_5.member[(_e14243 + 1i)];
                    let _e14283 = global_5.member[(_e14243 + 2i)];
                    let _e14286 = global_5.member[_e14263];
                    let _e14288 = unpack2x16float(_e14275.x);
                    let _e14290 = unpack2x16float(_e14275.y);
                    let _e14292 = unpack2x16float(_e14275.z);
                    let _e14294 = unpack2x16float(_e14275.w);
                    let _e14296 = unpack2x16float(_e14279.x);
                    let _e14298 = unpack2x16float(_e14279.y);
                    let _e14300 = unpack2x16float(_e14279.z);
                    let _e14302 = unpack2x16float(_e14279.w);
                    let _e14304 = unpack2x16float(_e14283.x);
                    let _e14306 = unpack2x16float(_e14283.y);
                    let _e14308 = unpack2x16float(_e14283.z);
                    let _e14310 = unpack2x16float(_e14283.w);
                    let _e14312 = unpack2x16float(_e14286.x);
                    let _e14368 = ((((((((((vec3<f32>(_e14288.x, _e14288.y, _e14290.x) * 0.282095f) + (vec3<f32>(_e14290.y, _e14292.x, _e14292.y) * _e13787)) + (vec3<f32>(_e14294.x, _e14294.y, _e14296.x) * _e13788)) + (vec3<f32>(_e14296.y, _e14298.x, _e14298.y) * _e13789)) + (vec3<f32>(_e14300.x, _e14300.y, _e14302.x) * _e13791)) + (vec3<f32>(_e14302.y, _e14304.x, _e14304.y) * _e13793)) + (vec3<f32>(_e14306.x, _e14306.y, _e14308.x) * _e13797)) + (vec3<f32>(_e14308.y, _e14310.x, _e14310.y) * _e13798)) + (vec3<f32>(_e14312.x, _e14312.y, unpack2x16float(_e14286.y).x) * _e13802)) * _e14272);
                    let _e14375 = min((_e13784 + vec3<i32>(0i, 0i, 1i)), _e13803);
                    let _e14384 = (_e13754 + ((_e14375.x + (_e13780.x * (_e14375.y + (_e13780.y * _e14375.z)))) * 4i));
                    let _e14391 = ((((((vec3<f32>(_e14375) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13743) * _e13717) * 2f) - _e13717) - _e13716);
                    let _e14397 = (dot((_e14391 * inverseSqrt(max(dot(_e14391, _e14391), 0.0000000001f))), _e13758) + 1f);
                    let _e14404 = (_e14384 + 3i);
                    let _e14408 = global_5.member[_e14404][1u];
                    let _e14413 = (((_e13832 * _e13786.z) * ((0.25f * (_e14397 * _e14397)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14408).y > 0.5f)));
                    let _e14416 = global_5.member[_e14384];
                    let _e14420 = global_5.member[(_e14384 + 1i)];
                    let _e14424 = global_5.member[(_e14384 + 2i)];
                    let _e14427 = global_5.member[_e14404];
                    let _e14429 = unpack2x16float(_e14416.x);
                    let _e14431 = unpack2x16float(_e14416.y);
                    let _e14433 = unpack2x16float(_e14416.z);
                    let _e14435 = unpack2x16float(_e14416.w);
                    let _e14437 = unpack2x16float(_e14420.x);
                    let _e14439 = unpack2x16float(_e14420.y);
                    let _e14441 = unpack2x16float(_e14420.z);
                    let _e14443 = unpack2x16float(_e14420.w);
                    let _e14445 = unpack2x16float(_e14424.x);
                    let _e14447 = unpack2x16float(_e14424.y);
                    let _e14449 = unpack2x16float(_e14424.z);
                    let _e14451 = unpack2x16float(_e14424.w);
                    let _e14453 = unpack2x16float(_e14427.x);
                    let _e14509 = ((((((((((vec3<f32>(_e14429.x, _e14429.y, _e14431.x) * 0.282095f) + (vec3<f32>(_e14431.y, _e14433.x, _e14433.y) * _e13787)) + (vec3<f32>(_e14435.x, _e14435.y, _e14437.x) * _e13788)) + (vec3<f32>(_e14437.y, _e14439.x, _e14439.y) * _e13789)) + (vec3<f32>(_e14441.x, _e14441.y, _e14443.x) * _e13791)) + (vec3<f32>(_e14443.y, _e14445.x, _e14445.y) * _e13793)) + (vec3<f32>(_e14447.x, _e14447.y, _e14449.x) * _e13797)) + (vec3<f32>(_e14449.y, _e14451.x, _e14451.y) * _e13798)) + (vec3<f32>(_e14453.x, _e14453.y, unpack2x16float(_e14427.y).x) * _e13802)) * _e14413);
                    let _e14516 = min((_e13784 + vec3<i32>(1i, 0i, 1i)), _e13803);
                    let _e14525 = (_e13754 + ((_e14516.x + (_e13780.x * (_e14516.y + (_e13780.y * _e14516.z)))) * 4i));
                    let _e14532 = ((((((vec3<f32>(_e14516) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13743) * _e13717) * 2f) - _e13717) - _e13716);
                    let _e14538 = (dot((_e14532 * inverseSqrt(max(dot(_e14532, _e14532), 0.0000000001f))), _e13758) + 1f);
                    let _e14544 = (_e14525 + 3i);
                    let _e14548 = global_5.member[_e14544][1u];
                    let _e14553 = (((_e13974 * _e13786.z) * ((0.25f * (_e14538 * _e14538)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14548).y > 0.5f)));
                    let _e14556 = global_5.member[_e14525];
                    let _e14560 = global_5.member[(_e14525 + 1i)];
                    let _e14564 = global_5.member[(_e14525 + 2i)];
                    let _e14567 = global_5.member[_e14544];
                    let _e14569 = unpack2x16float(_e14556.x);
                    let _e14571 = unpack2x16float(_e14556.y);
                    let _e14573 = unpack2x16float(_e14556.z);
                    let _e14575 = unpack2x16float(_e14556.w);
                    let _e14577 = unpack2x16float(_e14560.x);
                    let _e14579 = unpack2x16float(_e14560.y);
                    let _e14581 = unpack2x16float(_e14560.z);
                    let _e14583 = unpack2x16float(_e14560.w);
                    let _e14585 = unpack2x16float(_e14564.x);
                    let _e14587 = unpack2x16float(_e14564.y);
                    let _e14589 = unpack2x16float(_e14564.z);
                    let _e14591 = unpack2x16float(_e14564.w);
                    let _e14593 = unpack2x16float(_e14567.x);
                    let _e14649 = ((((((((((vec3<f32>(_e14569.x, _e14569.y, _e14571.x) * 0.282095f) + (vec3<f32>(_e14571.y, _e14573.x, _e14573.y) * _e13787)) + (vec3<f32>(_e14575.x, _e14575.y, _e14577.x) * _e13788)) + (vec3<f32>(_e14577.y, _e14579.x, _e14579.y) * _e13789)) + (vec3<f32>(_e14581.x, _e14581.y, _e14583.x) * _e13791)) + (vec3<f32>(_e14583.y, _e14585.x, _e14585.y) * _e13793)) + (vec3<f32>(_e14587.x, _e14587.y, _e14589.x) * _e13797)) + (vec3<f32>(_e14589.y, _e14591.x, _e14591.y) * _e13798)) + (vec3<f32>(_e14593.x, _e14593.y, unpack2x16float(_e14567.y).x) * _e13802)) * _e14553);
                    let _e14656 = min((_e13784 + vec3<i32>(0i, 1i, 1i)), _e13803);
                    let _e14665 = (_e13754 + ((_e14656.x + (_e13780.x * (_e14656.y + (_e13780.y * _e14656.z)))) * 4i));
                    let _e14672 = ((((((vec3<f32>(_e14656) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13743) * _e13717) * 2f) - _e13717) - _e13716);
                    let _e14678 = (dot((_e14672 * inverseSqrt(max(dot(_e14672, _e14672), 0.0000000001f))), _e13758) + 1f);
                    let _e14684 = (_e14665 + 3i);
                    let _e14688 = global_5.member[_e14684][1u];
                    let _e14693 = (((_e14116 * _e13786.z) * ((0.25f * (_e14678 * _e14678)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14688).y > 0.5f)));
                    let _e14696 = global_5.member[_e14665];
                    let _e14700 = global_5.member[(_e14665 + 1i)];
                    let _e14704 = global_5.member[(_e14665 + 2i)];
                    let _e14707 = global_5.member[_e14684];
                    let _e14709 = unpack2x16float(_e14696.x);
                    let _e14711 = unpack2x16float(_e14696.y);
                    let _e14713 = unpack2x16float(_e14696.z);
                    let _e14715 = unpack2x16float(_e14696.w);
                    let _e14717 = unpack2x16float(_e14700.x);
                    let _e14719 = unpack2x16float(_e14700.y);
                    let _e14721 = unpack2x16float(_e14700.z);
                    let _e14723 = unpack2x16float(_e14700.w);
                    let _e14725 = unpack2x16float(_e14704.x);
                    let _e14727 = unpack2x16float(_e14704.y);
                    let _e14729 = unpack2x16float(_e14704.z);
                    let _e14731 = unpack2x16float(_e14704.w);
                    let _e14733 = unpack2x16float(_e14707.x);
                    let _e14789 = ((((((((((vec3<f32>(_e14709.x, _e14709.y, _e14711.x) * 0.282095f) + (vec3<f32>(_e14711.y, _e14713.x, _e14713.y) * _e13787)) + (vec3<f32>(_e14715.x, _e14715.y, _e14717.x) * _e13788)) + (vec3<f32>(_e14717.y, _e14719.x, _e14719.y) * _e13789)) + (vec3<f32>(_e14721.x, _e14721.y, _e14723.x) * _e13791)) + (vec3<f32>(_e14723.y, _e14725.x, _e14725.y) * _e13793)) + (vec3<f32>(_e14727.x, _e14727.y, _e14729.x) * _e13797)) + (vec3<f32>(_e14729.y, _e14731.x, _e14731.y) * _e13798)) + (vec3<f32>(_e14733.x, _e14733.y, unpack2x16float(_e14707.y).x) * _e13802)) * _e14693);
                    let _e14796 = min((_e13784 + vec3<i32>(1i, 1i, 1i)), _e13803);
                    let _e14805 = (_e13754 + ((_e14796.x + (_e13780.x * (_e14796.y + (_e13780.y * _e14796.z)))) * 4i));
                    let _e14812 = ((((((vec3<f32>(_e14796) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13743) * _e13717) * 2f) - _e13717) - _e13716);
                    let _e14818 = (dot((_e14812 * inverseSqrt(max(dot(_e14812, _e14812), 0.0000000001f))), _e13758) + 1f);
                    let _e14824 = (_e14805 + 3i);
                    let _e14828 = global_5.member[_e14824][1u];
                    let _e14833 = (((_e14257 * _e13786.z) * ((0.25f * (_e14818 * _e14818)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14828).y > 0.5f)));
                    let _e14836 = global_5.member[_e14805];
                    let _e14840 = global_5.member[(_e14805 + 1i)];
                    let _e14844 = global_5.member[(_e14805 + 2i)];
                    let _e14847 = global_5.member[_e14824];
                    let _e14849 = unpack2x16float(_e14836.x);
                    let _e14851 = unpack2x16float(_e14836.y);
                    let _e14853 = unpack2x16float(_e14836.z);
                    let _e14855 = unpack2x16float(_e14836.w);
                    let _e14857 = unpack2x16float(_e14840.x);
                    let _e14859 = unpack2x16float(_e14840.y);
                    let _e14861 = unpack2x16float(_e14840.z);
                    let _e14863 = unpack2x16float(_e14840.w);
                    let _e14865 = unpack2x16float(_e14844.x);
                    let _e14867 = unpack2x16float(_e14844.y);
                    let _e14869 = unpack2x16float(_e14844.z);
                    let _e14871 = unpack2x16float(_e14844.w);
                    let _e14873 = unpack2x16float(_e14847.x);
                    let _e14929 = ((((((((((vec3<f32>(_e14849.x, _e14849.y, _e14851.x) * 0.282095f) + (vec3<f32>(_e14851.y, _e14853.x, _e14853.y) * _e13787)) + (vec3<f32>(_e14855.x, _e14855.y, _e14857.x) * _e13788)) + (vec3<f32>(_e14857.y, _e14859.x, _e14859.y) * _e13789)) + (vec3<f32>(_e14861.x, _e14861.y, _e14863.x) * _e13791)) + (vec3<f32>(_e14863.y, _e14865.x, _e14865.y) * _e13793)) + (vec3<f32>(_e14867.x, _e14867.y, _e14869.x) * _e13797)) + (vec3<f32>(_e14869.y, _e14871.x, _e14871.y) * _e13798)) + (vec3<f32>(_e14873.x, _e14873.y, unpack2x16float(_e14847.y).x) * _e13802)) * _e14833);
                    let _e14934 = (((((((vec4<f32>(_e13944.x, _e13944.y, _e13944.z, _e13848) + vec4<f32>(_e14085.x, _e14085.y, _e14085.z, _e13989)) + vec4<f32>(_e14227.x, _e14227.y, _e14227.z, _e14131)) + vec4<f32>(_e14368.x, _e14368.y, _e14368.z, _e14272)) + vec4<f32>(_e14509.x, _e14509.y, _e14509.z, _e14413)) + vec4<f32>(_e14649.x, _e14649.y, _e14649.z, _e14553)) + vec4<f32>(_e14789.x, _e14789.y, _e14789.z, _e14693)) + vec4<f32>(_e14929.x, _e14929.y, _e14929.z, _e14833));
                    phi_43662_ = _e13679;
                    if (_e14934.w > 0.00001f) {
                        phi_43662_ = mix(_e13679, ((max(_e14934.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e14934.w)) * _e13748.z), vec3(_e13736));
                    }
                    let _e14946 = phi_43662_;
                    phi_43661_ = _e14946;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e14948 = phi_43661_;
                    phi_42802_ = _e14948;
                    phi_42801_ = (_e13681 + 1i);
                }
            }
            let _e15584 = local_172;
            phi_42803_ = _e15584;
        }
        let _e14951 = phi_42803_;
        phi_43010_ = (_e14951 * _e2319);
    }
    let _e14954 = phi_43010_;
    let _e14957 = global.member_33[3u];
    phi_43039_ = _e14954;
    if (_e14957 > 0.5f) {
        phi_43039_ = (_e14954 / (vec3<f32>(1f, 1f, 1f) + _e14954));
    }
    let _e14962 = phi_43039_;
    let _e14965 = global_24.member_1[3u];
    let _e14966 = (_e14965 > 0.5f);
    phi_7690_ = _e14966;
    if _e14966 {
        phi_7690_ = (_e14957 < 0.5f);
    }
    let _e14969 = phi_7690_;
    phi_43040_ = (((_e623 * _e626) * _e613.w) * _e634);
    if _e14969 {
        phi_43040_ = (-1f - max(dot((_e13522 * (1f - _e13587)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e14976 = phi_43040_;
    global_35 = vec4<f32>(_e14962.x, _e14962.y, _e14962.z, _e14976);
    let _e14981 = global_37;
    let _e14982 = global_38;
    switch bitcast<i32>(0u) {
        default: {
            if (_e14982.w <= 0f) {
                phi_43332_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_43332_ = (((_e14982.xy / vec2(_e14982.w)) - (_e14981.xy / vec2(_e14981.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e14996 = phi_43332_;
    global_36 = _e14996;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(9) param_11: vec4<f32>, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_11 = param_1;
    global_12 = param_2;
    global_13 = param_3;
    global_14 = param_4;
    global_15 = param_5;
    global_16 = param_6;
    global_19 = param_7;
    global_25 = param_8;
    global_26 = param_9;
    global_28 = param_10;
    global_29 = param_11;
    global_31 = param_12;
    global_33 = param_13;
    global_37 = param_14;
    global_38 = param_15;
    function_();
    let _e34 = global_35;
    let _e35 = global_36;
    return FragmentOutput(_e34, _e35);
}
