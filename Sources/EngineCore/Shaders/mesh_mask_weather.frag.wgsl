// Generated from mesh_mask_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: c3a533ca0a5f7785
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
    var phi_28499_: vec2<f32>;
    var phi_28500_: vec2<f32>;
    var phi_28501_: vec2<f32>;
    var phi_28502_: vec2<f32>;
    var phi_28503_: vec2<f32>;
    var phi_28504_: vec2<f32>;
    var phi_28505_: vec2<f32>;
    var phi_28506_: vec2<f32>;
    var phi_28507_: vec2<f32>;
    var phi_28508_: vec4<f32>;
    var phi_28509_: vec4<f32>;
    var phi_28510_: vec4<f32>;
    var phi_28681_: vec4<f32>;
    var phi_28659_: vec2<f32>;
    var phi_28632_: vec4<f32>;
    var phi_28612_: vec2<f32>;
    var phi_28587_: vec4<f32>;
    var phi_28568_: vec2<f32>;
    var phi_28549_: vec3<f32>;
    var phi_28529_: vec3<f32>;
    var phi_28511_: vec4<f32>;
    var phi_28514_: vec3<f32>;
    var phi_28512_: f32;
    var local_28: vec3<f32>;
    var phi_29683_: vec2<f32>;
    var phi_29598_: f32;
    var phi_28709_: vec3<f32>;
    var phi_28517_: vec3<f32>;
    var phi_28544_: vec3<f32>;
    var phi_29470_: vec4<f32>;
    var phi_28526_: vec3<f32>;
    var phi_28518_: vec3<f32>;
    var phi_28599_: vec2<f32>;
    var phi_28600_: vec3<f32>;
    var phi_28650_: vec3<f32>;
    var phi_28643_: vec2<f32>;
    var phi_28644_: vec3<f32>;
    var phi_28699_: vec3<f32>;
    var phi_28692_: vec2<f32>;
    var phi_28693_: vec3<f32>;
    var phi_28700_: vec3<f32>;
    var phi_28520_: vec2<f32>;
    var phi_28521_: vec3<f32>;
    var phi_28703_: vec3<f32>;
    var phi_28702_: vec3<f32>;
    var phi_28701_: vec3<f32>;
    var phi_9124_: bool;
    var phi_9131_: bool;
    var phi_9138_: bool;
    var phi_28722_: i32;
    var phi_28723_: f32;
    var phi_28730_: vec2<f32>;
    var phi_28729_: i32;
    var local_29: vec2<f32>;
    var phi_28731_: vec2<f32>;
    var phi_30803_: vec2<f32>;
    var phi_28739_: vec3<f32>;
    var phi_28740_: vec3<f32>;
    var phi_28755_: vec3<f32>;
    var phi_28752_: vec3<f32>;
    var phi_30763_: vec2<f32>;
    var phi_29980_: f32;
    var phi_29883_: f32;
    var phi_29782_: f32;
    var phi_28754_: vec3<f32>;
    var phi_28751_: vec3<f32>;
    var phi_28756_: f32;
    var phi_6141_: bool;
    var phi_28868_: vec3<f32>;
    var phi_28759_: i32;
    var phi_10177_: bool;
    var local_30: i32;
    var local_31: i32;
    var phi_28761_: f32;
    var local_32: i32;
    var local_33: i32;
    var phi_10367_: bool;
    var phi_10374_: bool;
    var phi_10381_: bool;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: f32;
    var phi_28778_: vec2<f32>;
    var phi_28776_: f32;
    var phi_28775_: f32;
    var phi_28774_: i32;
    var local_38: f32;
    var local_39: f32;
    var phi_28766_: f32;
    var phi_28763_: i32;
    var phi_28772_: f32;
    var phi_28769_: i32;
    var local_40: f32;
    var phi_28773_: f32;
    var phi_28777_: f32;
    var phi_28779_: f32;
    var local_41: i32;
    var local_42: i32;
    var local_43: i32;
    var local_44: bool;
    var phi_28790_: f32;
    var phi_10853_: bool;
    var phi_10860_: bool;
    var phi_10867_: bool;
    var local_45: f32;
    var phi_28808_: vec2<f32>;
    var phi_28806_: f32;
    var phi_28805_: f32;
    var phi_28804_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_28796_: f32;
    var phi_28793_: i32;
    var phi_28802_: f32;
    var phi_28799_: i32;
    var local_48: f32;
    var phi_28803_: f32;
    var phi_28807_: f32;
    var phi_28809_: f32;
    var phi_28835_: f32;
    var phi_28832_: vec3<f32>;
    var phi_28834_: f32;
    var phi_28831_: vec3<f32>;
    var phi_28837_: vec3<f32>;
    var phi_28836_: f32;
    var local_49: f32;
    var local_50: f32;
    var phi_28897_: f32;
    var phi_28896_: f32;
    var phi_28895_: f32;
    var phi_28894_: i32;
    var phi_28904_: f32;
    var phi_28912_: f32;
    var phi_28908_: f32;
    var phi_28903_: f32;
    var phi_28899_: i32;
    var phi_32009_: f32;
    var phi_11356_: bool;
    var phi_11364_: bool;
    var local_51: f32;
    var phi_32013_: f32;
    var phi_32021_: f32;
    var phi_32020_: f32;
    var phi_32018_: f32;
    var phi_32010_: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var phi_28898_: f32;
    var phi_28917_: f32;
    var phi_30115_: f32;
    var phi_30114_: f32;
    var phi_29759_: vec3<f32>;
    var phi_29287_: vec4<f32>;
    var phi_29413_: vec4<f32>;
    var phi_29414_: vec4<f32>;
    var phi_29415_: vec4<f32>;
    var phi_29416_: f32;
    var phi_29441_: vec4<f32>;
    var phi_29453_: vec4<f32>;
    var phi_29454_: vec4<f32>;
    var phi_29455_: vec4<f32>;
    var phi_29534_: f32;
    var phi_30218_: f32;
    var phi_31296_: vec3<f32>;
    var phi_31295_: i32;
    var local_56: vec3<f32>;
    var phi_31297_: vec3<f32>;
    var phi_31307_: vec3<f32>;
    var phi_31306_: i32;
    var phi_32002_: f32;
    var phi_32085_: vec3<f32>;
    var phi_32084_: vec3<f32>;
    var local_57: vec3<f32>;
    var phi_31456_: vec3<f32>;
    var phi_31426_: vec3<f32>;
    var phi_31319_: f32;
    var phi_31316_: vec3<f32>;
    var phi_31313_: f32;
    var phi_31312_: f32;
    var phi_31311_: i32;
    var phi_32114_: f32;
    var phi_32111_: vec3<f32>;
    var phi_32112_: f32;
    var phi_32109_: vec3<f32>;
    var phi_32100_: f32;
    var phi_32095_: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: f32;
    var local_63: f32;
    var local_64: vec3<f32>;
    var local_65: f32;
    var local_66: f32;
    var phi_31404_: f32;
    var phi_31385_: vec3<f32>;
    var phi_31376_: f32;
    var phi_31353_: bool;
    var phi_31436_: vec3<f32>;
    var phi_31437_: vec3<f32>;
    var phi_31469_: vec3<f32>;
    var phi_31470_: vec3<f32>;
    var phi_31466_: u32;
    var phi_15247_: bool;
    var phi_15254_: bool;
    var phi_15261_: bool;
    var phi_15268_: bool;
    var phi_31895_: vec2<f32>;
    var phi_31893_: f32;
    var phi_31892_: f32;
    var phi_31891_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_31883_: f32;
    var phi_31880_: i32;
    var phi_31889_: f32;
    var phi_31886_: i32;
    var local_69: f32;
    var phi_31890_: f32;
    var phi_31894_: f32;
    var phi_15340_: bool;
    var phi_31863_: i32;
    var phi_31862_: i32;
    var phi_31860_: f32;
    var phi_31879_: vec2<f32>;
    var phi_31877_: f32;
    var phi_31876_: f32;
    var phi_31875_: i32;
    var local_70: f32;
    var local_71: f32;
    var phi_31867_: f32;
    var phi_31864_: i32;
    var phi_31873_: f32;
    var phi_31870_: i32;
    var local_72: f32;
    var phi_31874_: f32;
    var phi_31878_: f32;
    var phi_31896_: f32;
    var phi_31959_: vec3<f32>;
    var phi_31468_: vec3<f32>;
    var phi_29564_: vec4<f32>;
    var phi_29578_: vec4<f32>;
    var phi_29579_: vec4<f32>;
    var phi_29580_: vec4<f32>;
    var phi_29769_: f32;
    var phi_29768_: f32;
    var phi_30069_: f32;
    var phi_30068_: f32;
    var phi_30067_: vec3<f32>;
    var phi_30098_: vec3<f32>;
    var phi_30097_: vec3<f32>;
    var phi_30102_: f32;
    var phi_30101_: f32;
    var phi_30232_: vec3<f32>;
    var phi_30135_: vec3<f32>;
    var phi_30134_: i32;
    var local_73: vec3<f32>;
    var phi_30138_: i32;
    var phi_30139_: i32;
    var phi_30145_: i32;
    var phi_30146_: i32;
    var phi_30189_: vec3<f32>;
    var phi_30177_: vec2<f32>;
    var phi_30153_: vec3<f32>;
    var phi_6727_: bool;
    var phi_30173_: f32;
    var phi_30172_: vec3<f32>;
    var phi_30171_: i32;
    var local_74: vec3<f32>;
    var local_75: f32;
    var phi_30174_: vec3<f32>;
    var phi_30198_: vec3<f32>;
    var phi_30239_: vec3<f32>;
    var phi_30238_: i32;
    var phi_31290_: f32;
    var phi_32023_: vec3<f32>;
    var phi_32022_: vec3<f32>;
    var phi_30240_: vec3<f32>;
    var phi_30263_: i32;
    var phi_30264_: i32;
    var phi_30270_: i32;
    var phi_30271_: i32;
    var phi_30277_: vec3<f32>;
    var phi_30359_: vec3<f32>;
    var phi_30293_: f32;
    var phi_30292_: i32;
    var phi_30294_: f32;
    var phi_30295_: vec3<f32>;
    var phi_30296_: vec3<f32>;
    var phi_30297_: i32;
    var phi_30298_: i32;
    var phi_30304_: vec2<u32>;
    var phi_30306_: vec2<u32>;
    var phi_30309_: vec2<u32>;
    var phi_30310_: vec2<u32>;
    var phi_30311_: i32;
    var phi_30312_: i32;
    var phi_30318_: vec2<u32>;
    var phi_30320_: vec2<u32>;
    var phi_30323_: vec2<u32>;
    var phi_30324_: vec2<u32>;
    var phi_32037_: vec3<f32>;
    var phi_32036_: f32;
    var local_76: f32;
    var local_77: vec3<f32>;
    var phi_6849_: bool;
    var phi_30434_: f32;
    var phi_30433_: vec3<f32>;
    var phi_30432_: i32;
    var local_78: vec3<f32>;
    var local_79: f32;
    var phi_30435_: vec3<f32>;
    var phi_30469_: vec3<f32>;
    var phi_30468_: vec3<f32>;
    var phi_31045_: vec3<f32>;
    var phi_30981_: vec3<f32>;
    var phi_30908_: vec3<f32>;
    var phi_30587_: vec3<f32>;
    var phi_30582_: vec3<f32>;
    var phi_30580_: vec2<f32>;
    var phi_30578_: f32;
    var phi_30575_: vec3<f32>;
    var phi_30573_: vec3<f32>;
    var phi_30572_: f32;
    var phi_30571_: f32;
    var phi_30570_: i32;
    var phi_30592_: vec3<f32>;
    var phi_32060_: vec3<f32>;
    var phi_32066_: f32;
    var phi_32063_: vec3<f32>;
    var phi_32072_: vec3<f32>;
    var phi_32070_: vec3<f32>;
    var phi_32068_: vec2<f32>;
    var phi_32071_: vec3<f32>;
    var phi_32069_: vec3<f32>;
    var phi_32067_: vec2<f32>;
    var phi_32064_: f32;
    var phi_32061_: vec3<f32>;
    var phi_32057_: vec3<f32>;
    var phi_32052_: f32;
    var phi_32047_: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: f32;
    var local_83: vec3<f32>;
    var local_84: vec3<f32>;
    var local_85: vec3<f32>;
    var phi_30662_: vec3<f32>;
    var local_86: f32;
    var local_87: f32;
    var local_88: f32;
    var local_89: vec3<f32>;
    var local_90: f32;
    var local_91: f32;
    var local_92: vec2<f32>;
    var local_93: vec3<f32>;
    var phi_30583_: vec3<f32>;
    var local_94: vec2<f32>;
    var local_95: vec3<f32>;
    var phi_30588_: vec3<f32>;
    var local_96: f32;
    var local_97: f32;
    var local_98: vec2<f32>;
    var phi_30663_: f32;
    var phi_30653_: vec3<f32>;
    var phi_30644_: vec3<f32>;
    var phi_30635_: f32;
    var phi_30627_: vec3<f32>;
    var phi_30620_: vec3<f32>;
    var phi_30613_: vec2<f32>;
    var phi_30612_: bool;
    var phi_21842_: bool;
    var phi_21849_: bool;
    var local_99: f32;
    var phi_30901_: vec3<f32>;
    var phi_30900_: vec2<f32>;
    var phi_30918_: vec3<f32>;
    var phi_30919_: vec3<f32>;
    var local_100: bool;
    var phi_31011_: vec3<f32>;
    var local_101: i32;
    var phi_31012_: vec3<f32>;
    var phi_31248_: vec3<f32>;
    var phi_31247_: vec3<f32>;
    var phi_31055_: u32;
    var phi_22397_: bool;
    var phi_22404_: bool;
    var phi_22411_: bool;
    var phi_22418_: bool;
    var phi_31091_: vec2<f32>;
    var phi_31089_: f32;
    var phi_31088_: f32;
    var phi_31087_: i32;
    var local_102: f32;
    var local_103: f32;
    var phi_31079_: f32;
    var phi_31076_: i32;
    var phi_31085_: f32;
    var phi_31082_: i32;
    var local_104: f32;
    var phi_31086_: f32;
    var phi_31090_: f32;
    var phi_22490_: bool;
    var phi_31059_: i32;
    var phi_31058_: i32;
    var phi_31056_: f32;
    var phi_31075_: vec2<f32>;
    var phi_31073_: f32;
    var phi_31072_: f32;
    var phi_31071_: i32;
    var local_105: f32;
    var local_106: f32;
    var phi_31063_: f32;
    var phi_31060_: i32;
    var phi_31069_: f32;
    var phi_31066_: i32;
    var local_107: f32;
    var phi_31070_: f32;
    var phi_31074_: f32;
    var phi_31092_: f32;
    var phi_31245_: vec3<f32>;
    var phi_31471_: vec3<f32>;
    var phi_31472_: vec3<f32>;
    var phi_31467_: vec3<f32>;
    var phi_31573_: f32;
    var phi_31576_: f32;
    var phi_31599_: vec3<f32>;
    var phi_31598_: i32;
    var local_108: vec3<f32>;
    var phi_31600_: vec3<f32>;
    var phi_31604_: vec3<f32>;
    var phi_31603_: i32;
    var phi_31855_: f32;
    var phi_32125_: vec3<f32>;
    var phi_32124_: vec3<f32>;
    var phi_31605_: vec3<f32>;
    var phi_31640_: vec3<f32>;
    var phi_31641_: vec3<f32>;
    var phi_31854_: vec2<f32>;
    var local_109: vec2<f32>;
    var local_110: f32;
    var local_111: f32;
    var local_112: f32;
    var local_113: f32;
    var local_114: f32;
    var local_115: f32;
    var local_116: vec3<f32>;
    var local_117: vec3<f32>;
    var local_118: f32;
    var local_119: f32;
    var local_120: vec3<f32>;
    var local_121: vec3<f32>;
    var local_122: vec3<f32>;
    var local_123: f32;
    var local_124: f32;
    var local_125: vec3<f32>;
    var local_126: vec3<f32>;

    let _e353 = global_15.member_2;
    let _e355 = global_28;
    let _e359 = global_15.member_2[2u];
    let _e362 = global_15.member_3;
    let _e367 = global_15.member_3[2u];
    let _e369 = vec2<f32>((dot(_e353.xy, _e355) + _e359), (dot(_e362.xy, _e355) + _e367));
    let _e372 = global_15.member_7[0u];
    let _e373 = (_e372 > 0f);
    if _e373 {
        let _e376 = global_15.member_7[1u];
        let _e377 = global_18;
        let _e378 = global_19;
        let _e379 = global_20;
        let _e382 = global_8;
        let _e385 = normalize((transpose(mat3x3<f32>(_e377, _e378, _e379)) * normalize(_e382)));
        let _e388 = max((abs(_e385) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e389 = (_e388 * _e388);
        let _e397 = (_e389 / vec3(max(((_e389.x + _e389.y) + _e389.z), 0.00000001f)));
        let _e398 = global_17;
        let _e399 = (_e398 * _e372);
        let _e400 = dpdx(_e398);
        let _e401 = (_e400 * _e372);
        let _e402 = dpdy(_e398);
        let _e403 = (_e402 * _e372);
        let _e405 = global_15.member_7;
        let _e406 = _e405.zw;
        let _e409 = ((_e376 > 0.5f) && (_e376 < 1.5f));
        if _e409 {
            phi_28499_ = _e399.yz;
        } else {
            phi_28499_ = vec2<f32>(_e399.z, -(_e399.y));
        }
        let _e416 = phi_28499_;
        let _e417 = (_e416 + _e406);
        let _e418 = (_e376 > 1.5f);
        if _e418 {
            phi_28500_ = _e399.zx;
        } else {
            phi_28500_ = _e399.xz;
        }
        let _e422 = phi_28500_;
        let _e423 = (_e422 + _e406);
        if _e409 {
            phi_28501_ = _e399.yx;
        } else {
            phi_28501_ = vec2<f32>(_e399.x, -(_e399.y));
        }
        let _e430 = phi_28501_;
        let _e431 = (_e430 + _e406);
        if _e409 {
            phi_28502_ = _e401.yz;
        } else {
            phi_28502_ = vec2<f32>(_e401.z, -(_e401.y));
        }
        let _e438 = phi_28502_;
        if _e409 {
            phi_28503_ = _e403.yz;
        } else {
            phi_28503_ = vec2<f32>(_e403.z, -(_e403.y));
        }
        let _e445 = phi_28503_;
        let _e450 = vec4<f32>(_e438.x, _e438.y, _e445.x, _e445.y);
        if _e418 {
            phi_28504_ = _e401.zx;
        } else {
            phi_28504_ = _e401.xz;
        }
        let _e454 = phi_28504_;
        if _e418 {
            phi_28505_ = _e403.zx;
        } else {
            phi_28505_ = _e403.xz;
        }
        let _e458 = phi_28505_;
        let _e463 = vec4<f32>(_e454.x, _e454.y, _e458.x, _e458.y);
        if _e409 {
            phi_28506_ = _e401.yx;
        } else {
            phi_28506_ = vec2<f32>(_e401.x, -(_e401.y));
        }
        let _e470 = phi_28506_;
        if _e409 {
            phi_28507_ = _e403.yx;
        } else {
            phi_28507_ = vec2<f32>(_e403.x, -(_e403.y));
        }
        let _e477 = phi_28507_;
        let _e482 = vec4<f32>(_e470.x, _e470.y, _e477.x, _e477.y);
        phi_28508_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e397.x > 0f) {
            let _e487 = textureSampleGrad(global_29, global_12, _e417, _e450.xy, _e450.zw);
            phi_28508_ = (_e487 * _e397.x);
        }
        let _e490 = phi_28508_;
        phi_28509_ = _e490;
        if (_e397.y > 0f) {
            let _e495 = textureSampleGrad(global_29, global_12, _e423, _e463.xy, _e463.zw);
            phi_28509_ = (_e490 + (_e495 * _e397.y));
        }
        let _e499 = phi_28509_;
        phi_28510_ = _e499;
        if (_e397.z > 0f) {
            let _e504 = textureSampleGrad(global_29, global_12, _e431, _e482.xy, _e482.zw);
            phi_28510_ = (_e499 + (_e504 * _e397.z));
        }
        let _e508 = phi_28510_;
        phi_28681_ = _e482;
        phi_28659_ = _e431;
        phi_28632_ = _e463;
        phi_28612_ = _e423;
        phi_28587_ = _e450;
        phi_28568_ = _e417;
        phi_28549_ = _e397;
        phi_28529_ = _e385;
        phi_28511_ = _e508;
    } else {
        let _e509 = textureSample(global_29, global_12, _e369);
        phi_28681_ = vec4<f32>();
        phi_28659_ = vec2<f32>();
        phi_28632_ = vec4<f32>();
        phi_28612_ = vec2<f32>();
        phi_28587_ = vec4<f32>();
        phi_28568_ = vec2<f32>();
        phi_28549_ = vec3<f32>();
        phi_28529_ = vec3<f32>();
        phi_28511_ = _e509;
    }
    let _e511 = phi_28681_;
    let _e513 = phi_28659_;
    let _e515 = phi_28632_;
    let _e517 = phi_28612_;
    let _e519 = phi_28587_;
    let _e521 = phi_28568_;
    let _e523 = phi_28549_;
    let _e525 = phi_28529_;
    let _e527 = phi_28511_;
    let _e528 = global_30;
    let _e529 = _e528.xyz;
    let _e531 = global_15.member;
    let _e534 = _e527.xyz;
    let _e535 = ((_e529 * _e531.xyz) * _e534);
    let _e538 = global_15.member[3u];
    let _e543 = global_15.member_6[0u];
    if ((_e538 * _e527.w) < _e543) {
        discard;
    }
    let _e546 = global_30[3u];
    let _e549 = global_15.member_1[0u];
    phi_28514_ = _e535;
    if (_e549 > 0.5f) {
        let _e551 = global_10;
        let _e554 = floor((_e551.xz * vec2<f32>(0.5f, 0.5f)));
        let _e558 = abs((_e554.x + _e554.y));
        phi_28514_ = (_e535 * select(0.75f, 1f, ((_e558 - (floor((_e558 / 2f)) * 2f)) < 0.5f)));
    }
    let _e567 = phi_28514_;
    let _e570 = global_15.member_3[3u];
    phi_29683_ = vec2<f32>(0f, 0f);
    phi_29598_ = 0f;
    phi_28709_ = _e567;
    if (_e570 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e575 = global_15.member_2[3u];
                let _e577 = vec4<f32>(_e575, _e570, 0f, 0f).xyy;
                let _e579 = floor((_e577 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e581 = (_e577 - (_e579 * 65536f));
                let _e583 = floor((_e581 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e585 = (_e581 - (_e583 * 256f));
                let _e597 = (_e579.y - 128f);
                let _e604 = (floor((_e597 * 0.03125f)) * 0.33333334f);
                let _e608 = global_8;
                let _e609 = normalize(_e608);
                let _e610 = global_16;
                let _e611 = _e610.xyz;
                let _e612 = dot(_e609, _e611);
                let _e618 = ((_e612 / max(length((_e611 - (_e609 * _e612))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e585.x, _e583.x, _e579.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_109 = (vec2<f32>(_e585.y, _e583.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e618) < -2f) {
                    phi_28512_ = 0f;
                    break;
                }
                let _e621 = global_17;
                let _e622 = (_e621 * (4f * exp2(((_e597 - (floor((_e597 / 32f)) * 32f)) * 0.33333334f))));
                let _e623 = floor(_e622);
                let _e624 = (_e622 - _e623);
                let _e628 = ((_e624 * _e624) * (vec3<f32>(3f, 3f, 3f) - (_e624 * 2f)));
                let _e630 = bitcast<vec3<u32>>(vec3<i32>(_e623));
                let _e639 = ((((_e630.x * 1597334677u) ^ (_e630.y * 3812015801u)) ^ (_e630.z * 2798796415u)) * 1597334677u);
                let _e648 = bitcast<vec3<u32>>(vec3<i32>((_e623 + vec3<f32>(1f, 0f, 0f))));
                let _e657 = ((((_e648.x * 1597334677u) ^ (_e648.y * 3812015801u)) ^ (_e648.z * 2798796415u)) * 1597334677u);
                let _e668 = bitcast<vec3<u32>>(vec3<i32>((_e623 + vec3<f32>(0f, 1f, 0f))));
                let _e677 = ((((_e668.x * 1597334677u) ^ (_e668.y * 3812015801u)) ^ (_e668.z * 2798796415u)) * 1597334677u);
                let _e686 = bitcast<vec3<u32>>(vec3<i32>((_e623 + vec3<f32>(1f, 1f, 0f))));
                let _e695 = ((((_e686.x * 1597334677u) ^ (_e686.y * 3812015801u)) ^ (_e686.z * 2798796415u)) * 1597334677u);
                let _e707 = bitcast<vec3<u32>>(vec3<i32>((_e623 + vec3<f32>(0f, 0f, 1f))));
                let _e716 = ((((_e707.x * 1597334677u) ^ (_e707.y * 3812015801u)) ^ (_e707.z * 2798796415u)) * 1597334677u);
                let _e725 = bitcast<vec3<u32>>(vec3<i32>((_e623 + vec3<f32>(1f, 0f, 1f))));
                let _e734 = ((((_e725.x * 1597334677u) ^ (_e725.y * 3812015801u)) ^ (_e725.z * 2798796415u)) * 1597334677u);
                let _e744 = bitcast<vec3<u32>>(vec3<i32>((_e623 + vec3<f32>(0f, 1f, 1f))));
                let _e753 = ((((_e744.x * 1597334677u) ^ (_e744.y * 3812015801u)) ^ (_e744.z * 2798796415u)) * 1597334677u);
                let _e762 = bitcast<vec3<u32>>(vec3<i32>((_e623 + vec3<f32>(1f, 1f, 1f))));
                let _e771 = ((((_e762.x * 1597334677u) ^ (_e762.y * 3812015801u)) ^ (_e762.z * 2798796415u)) * 1597334677u);
                let _e784 = ((_e622 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e785 = floor(_e784);
                let _e786 = (_e784 - _e785);
                let _e790 = ((_e786 * _e786) * (vec3<f32>(3f, 3f, 3f) - (_e786 * 2f)));
                let _e792 = bitcast<vec3<u32>>(vec3<i32>(_e785));
                let _e801 = ((((_e792.x * 1597334677u) ^ (_e792.y * 3812015801u)) ^ (_e792.z * 2798796415u)) * 1597334677u);
                let _e810 = bitcast<vec3<u32>>(vec3<i32>((_e785 + vec3<f32>(1f, 0f, 0f))));
                let _e819 = ((((_e810.x * 1597334677u) ^ (_e810.y * 3812015801u)) ^ (_e810.z * 2798796415u)) * 1597334677u);
                let _e830 = bitcast<vec3<u32>>(vec3<i32>((_e785 + vec3<f32>(0f, 1f, 0f))));
                let _e839 = ((((_e830.x * 1597334677u) ^ (_e830.y * 3812015801u)) ^ (_e830.z * 2798796415u)) * 1597334677u);
                let _e848 = bitcast<vec3<u32>>(vec3<i32>((_e785 + vec3<f32>(1f, 1f, 0f))));
                let _e857 = ((((_e848.x * 1597334677u) ^ (_e848.y * 3812015801u)) ^ (_e848.z * 2798796415u)) * 1597334677u);
                let _e869 = bitcast<vec3<u32>>(vec3<i32>((_e785 + vec3<f32>(0f, 0f, 1f))));
                let _e878 = ((((_e869.x * 1597334677u) ^ (_e869.y * 3812015801u)) ^ (_e869.z * 2798796415u)) * 1597334677u);
                let _e887 = bitcast<vec3<u32>>(vec3<i32>((_e785 + vec3<f32>(1f, 0f, 1f))));
                let _e896 = ((((_e887.x * 1597334677u) ^ (_e887.y * 3812015801u)) ^ (_e887.z * 2798796415u)) * 1597334677u);
                let _e906 = bitcast<vec3<u32>>(vec3<i32>((_e785 + vec3<f32>(0f, 1f, 1f))));
                let _e915 = ((((_e906.x * 1597334677u) ^ (_e906.y * 3812015801u)) ^ (_e906.z * 2798796415u)) * 1597334677u);
                let _e924 = bitcast<vec3<u32>>(vec3<i32>((_e785 + vec3<f32>(1f, 1f, 1f))));
                let _e933 = ((((_e924.x * 1597334677u) ^ (_e924.y * 3812015801u)) ^ (_e924.z * 2798796415u)) * 1597334677u);
                let _e946 = mix(0.45f, 0.05f, _e604);
                phi_28512_ = smoothstep(-(_e946), _e946, ((_e618 + -24.45f) + ((((mix(mix(mix((f32(((_e639 ^ (_e639 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e657 ^ (_e657 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e628.x), mix((f32(((_e677 ^ (_e677 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e695 ^ (_e695 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e628.x), _e628.y), mix(mix((f32(((_e716 ^ (_e716 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e734 ^ (_e734 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e628.x), mix((f32(((_e753 ^ (_e753 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e771 ^ (_e771 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e628.x), _e628.y), _e628.z) * 0.65f) + (mix(mix(mix((f32(((_e801 ^ (_e801 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e819 ^ (_e819 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e790.x), mix((f32(((_e839 ^ (_e839 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e857 ^ (_e857 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e790.x), _e790.y), mix(mix((f32(((_e878 ^ (_e878 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e896 ^ (_e896 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e790.x), mix((f32(((_e915 ^ (_e915 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e933 ^ (_e933 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e790.x), _e790.y), _e790.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e604))));
                break;
            }
        }
        let _e955 = phi_28512_;
        let _e957 = local_28;
        let _e10450 = local_109;
        phi_29683_ = _e10450;
        phi_29598_ = _e955;
        phi_28709_ = mix(_e567, ((_e529 * _e957) * mix(vec3<f32>(1f, 1f, 1f), (_e534 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e955));
    }
    let _e965 = phi_29683_;
    let _e967 = phi_29598_;
    let _e969 = phi_28709_;
    let _e970 = global_8;
    let _e971 = normalize(_e970);
    let _e974 = global_15.member_6[3u];
    let _e975 = (_e974 < -0.5f);
    phi_29470_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_28526_ = _e525;
    phi_28518_ = _e971;
    if _e975 {
        let _e976 = textureSample(global_27, global_12, _e355);
        let _e977 = global_16;
        let _e978 = _e977.xyz;
        let _e981 = (_e978 - (_e971 * dot(_e971, _e978)));
        phi_28517_ = _e971;
        if (dot(_e981, _e981) > 0.000000000001f) {
            let _e984 = normalize(_e981);
            let _e987 = global_16[3u];
            phi_28517_ = normalize((((_e984 * ((_e976.x * 2f) - 1f)) + ((cross(_e971, _e984) * select(1f, -1f, (_e987 < 0f))) * ((_e976.y * 2f) - 1f))) + (_e971 * ((_e976.z * 2f) - 1f))));
        }
        let _e1007 = phi_28517_;
        phi_28544_ = _e525;
        if _e373 {
            let _e1008 = global_18;
            let _e1009 = global_19;
            let _e1010 = global_20;
            phi_28544_ = normalize((transpose(mat3x3<f32>(_e1008, _e1009, _e1010)) * _e1007));
        }
        let _e1016 = phi_28544_;
        phi_29470_ = _e976;
        phi_28526_ = _e1016;
        phi_28518_ = _e1007;
    }
    let _e1018 = phi_29470_;
    let _e1020 = phi_28526_;
    let _e1022 = phi_28518_;
    let _e1025 = global_15.member_6[1u];
    let _e1026 = (_e1025 > 0.5f);
    if (_e1026 && _e373) {
        let _e1030 = global_15.member_7[1u];
        let _e1033 = ((_e1030 > 0.5f) && (_e1030 < 1.5f));
        let _e1035 = sign((_e1020 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_28650_ = vec3<f32>(0f, 0f, 0f);
        if (_e523.x > 0f) {
            let _e1038 = vec3(_e1033);
            let _e1039 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1038);
            let _e1040 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1038);
            let _e1042 = vec3<f32>(_e1035.x, 0f, 0f);
            let _e1045 = textureSampleGrad(global_21, global_12, _e521, _e519.xy, _e519.zw);
            let _e1048 = global_15.member_6[2u];
            if (_e1048 > 0.5f) {
                if (_e1048 > 1.5f) {
                    phi_28599_ = _e1045.xw;
                } else {
                    phi_28599_ = _e1045.xy;
                }
                let _e1054 = phi_28599_;
                let _e1056 = ((_e1054 * 2f) - vec2<f32>(1f, 1f));
                phi_28600_ = vec3<f32>(_e1056.x, _e1056.y, sqrt(clamp((1f - dot(_e1056, _e1056)), 0f, 1f)));
            } else {
                phi_28600_ = ((_e1045.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1068 = phi_28600_;
            let _e1071 = global_15.member_4[2u];
            let _e1073 = (_e1068.xy * _e1071);
            let _e1078 = vec3<f32>(_e1073.x, _e1068.y, _e1068.z);
            let _e1088 = (vec3<f32>(dot(_e1020, _e1039), dot(_e1020, _e1040), dot(_e1020, _e1042)) + vec3<f32>(0f, 0f, 1f));
            let _e1089 = (vec3<f32>(_e1078.x, _e1073.y, _e1078.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1095 = (((_e1088 * dot(_e1088, _e1089)) / vec3(_e1088.z)) - _e1089);
            phi_28650_ = ((((_e1039 * _e1095.x) + (_e1040 * _e1095.y)) + (_e1042 * _e1095.z)) * _e523.x);
        }
        let _e1106 = phi_28650_;
        phi_28699_ = _e1106;
        if (_e523.y > 0f) {
            let _e1110 = vec3((_e1030 > 1.5f));
            let _e1111 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1110);
            let _e1112 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1110);
            let _e1114 = vec3<f32>(0f, _e1035.y, 0f);
            let _e1117 = textureSampleGrad(global_21, global_12, _e517, _e515.xy, _e515.zw);
            let _e1120 = global_15.member_6[2u];
            if (_e1120 > 0.5f) {
                if (_e1120 > 1.5f) {
                    phi_28643_ = _e1117.xw;
                } else {
                    phi_28643_ = _e1117.xy;
                }
                let _e1126 = phi_28643_;
                let _e1128 = ((_e1126 * 2f) - vec2<f32>(1f, 1f));
                phi_28644_ = vec3<f32>(_e1128.x, _e1128.y, sqrt(clamp((1f - dot(_e1128, _e1128)), 0f, 1f)));
            } else {
                phi_28644_ = ((_e1117.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1140 = phi_28644_;
            let _e1143 = global_15.member_4[2u];
            let _e1145 = (_e1140.xy * _e1143);
            let _e1150 = vec3<f32>(_e1145.x, _e1140.y, _e1140.z);
            let _e1160 = (vec3<f32>(dot(_e1020, _e1111), dot(_e1020, _e1112), dot(_e1020, _e1114)) + vec3<f32>(0f, 0f, 1f));
            let _e1161 = (vec3<f32>(_e1150.x, _e1145.y, _e1150.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1167 = (((_e1160 * dot(_e1160, _e1161)) / vec3(_e1160.z)) - _e1161);
            phi_28699_ = (_e1106 + ((((_e1111 * _e1167.x) + (_e1112 * _e1167.y)) + (_e1114 * _e1167.z)) * _e523.y));
        }
        let _e1179 = phi_28699_;
        phi_28700_ = _e1179;
        if (_e523.z > 0f) {
            let _e1182 = vec3(_e1033);
            let _e1183 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1182);
            let _e1184 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1182);
            let _e1186 = vec3<f32>(0f, 0f, _e1035.z);
            let _e1189 = textureSampleGrad(global_21, global_12, _e513, _e511.xy, _e511.zw);
            let _e1192 = global_15.member_6[2u];
            if (_e1192 > 0.5f) {
                if (_e1192 > 1.5f) {
                    phi_28692_ = _e1189.xw;
                } else {
                    phi_28692_ = _e1189.xy;
                }
                let _e1198 = phi_28692_;
                let _e1200 = ((_e1198 * 2f) - vec2<f32>(1f, 1f));
                phi_28693_ = vec3<f32>(_e1200.x, _e1200.y, sqrt(clamp((1f - dot(_e1200, _e1200)), 0f, 1f)));
            } else {
                phi_28693_ = ((_e1189.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1212 = phi_28693_;
            let _e1215 = global_15.member_4[2u];
            let _e1217 = (_e1212.xy * _e1215);
            let _e1222 = vec3<f32>(_e1217.x, _e1212.y, _e1212.z);
            let _e1232 = (vec3<f32>(dot(_e1020, _e1183), dot(_e1020, _e1184), dot(_e1020, _e1186)) + vec3<f32>(0f, 0f, 1f));
            let _e1233 = (vec3<f32>(_e1222.x, _e1217.y, _e1222.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1239 = (((_e1232 * dot(_e1232, _e1233)) / vec3(_e1232.z)) - _e1233);
            phi_28700_ = (_e1179 + ((((_e1183 * _e1239.x) + (_e1184 * _e1239.y)) + (_e1186 * _e1239.z)) * _e523.z));
        }
        let _e1251 = phi_28700_;
        let _e1252 = global_18;
        let _e1253 = global_19;
        let _e1254 = global_20;
        let _e1257 = cross(_e1252, _e1253);
        phi_28701_ = normalize(((mat3x3<f32>(cross(_e1253, _e1254), cross(_e1254, _e1252), _e1257) * _e1251) * select(1f, -1f, (dot(_e1257, _e1254) < 0f))));
    } else {
        phi_28702_ = _e1022;
        if _e1026 {
            let _e1265 = global_16;
            let _e1266 = _e1265.xyz;
            let _e1269 = (_e1266 - (_e1022 * dot(_e1022, _e1266)));
            phi_28703_ = _e1022;
            if (dot(_e1269, _e1269) > 0.000000000001f) {
                let _e1272 = normalize(_e1269);
                let _e1275 = global_16[3u];
                let _e1279 = textureSample(global_21, global_12, _e369);
                let _e1282 = global_15.member_6[2u];
                if (_e1282 > 0.5f) {
                    if (_e1282 > 1.5f) {
                        phi_28520_ = _e1279.xw;
                    } else {
                        phi_28520_ = _e1279.xy;
                    }
                    let _e1288 = phi_28520_;
                    let _e1290 = ((_e1288 * 2f) - vec2<f32>(1f, 1f));
                    phi_28521_ = vec3<f32>(_e1290.x, _e1290.y, sqrt(clamp((1f - dot(_e1290, _e1290)), 0f, 1f)));
                } else {
                    phi_28521_ = ((_e1279.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1302 = phi_28521_;
                let _e1305 = global_15.member_4[2u];
                let _e1307 = (_e1302.xy * _e1305);
                phi_28703_ = normalize((((_e1272 * _e1307.x) + ((cross(_e1022, _e1272) * select(1f, -1f, (_e1275 < 0f))) * _e1307.y)) + (_e1022 * _e1302.z)));
            }
            let _e1318 = phi_28703_;
            phi_28702_ = _e1318;
        }
        let _e1320 = phi_28702_;
        phi_28701_ = _e1320;
    }
    let _e1322 = phi_28701_;
    switch bitcast<i32>(0u) {
        default: {
            let _e1326 = global.member_38[0u];
            let _e1329 = global.member_38[1u];
            let _e1332 = global.member_38[2u];
            if (((_e1326 + _e1329) + _e1332) <= 0f) {
                phi_30763_ = vec2<f32>(0f, 0f);
                phi_29980_ = 0f;
                phi_29883_ = 0f;
                phi_29782_ = 0f;
                phi_28754_ = _e969;
                phi_28751_ = _e1322;
                break;
            }
            let _e1336 = global_9;
            let _e1338 = (_e971 * select(-1f, 1f, _e1336));
            let _e1339 = fwidth(_e1338);
            let _e1341 = global_10;
            let _e1342 = fwidth(_e1341);
            switch bitcast<i32>(0u) {
                default: {
                    let _e1349 = global.member_39[0u];
                    if (_e1349 < 0.5f) {
                        phi_28723_ = 1f;
                        break;
                    }
                    let _e1352 = global.member_37;
                    let _e1354 = (_e1341 + (_e1338 * 0.04f));
                    let _e1359 = (_e1352 * vec4<f32>(_e1354.x, _e1354.y, _e1354.z, 1f));
                    let _e1361 = (_e1359.x <= 0f);
                    phi_9124_ = _e1361;
                    if !(_e1361) {
                        phi_9124_ = (_e1359.y <= 0f);
                    }
                    let _e1366 = phi_9124_;
                    phi_9131_ = _e1366;
                    if !(_e1366) {
                        phi_9131_ = (_e1359.x >= 1f);
                    }
                    let _e1370 = phi_9131_;
                    phi_9138_ = _e1370;
                    if !(_e1370) {
                        phi_9138_ = (_e1359.y >= 1f);
                    }
                    let _e1375 = phi_9138_;
                    if _e1375 {
                        phi_28723_ = 1f;
                        break;
                    }
                    let _e1378 = ((_e1359.xy * _e1349) - vec2<f32>(0.5f, 0.5f));
                    let _e1379 = floor(_e1378);
                    let _e1380 = (_e1378 - _e1379);
                    let _e1381 = i32(_e1349);
                    phi_28722_ = 0i;
                    loop {
                        let _e1383 = phi_28722_;
                        if (_e1383 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1393 = clamp((vec2<i32>(_e1379) + vec2<i32>((_e1383 & 1i), (_e1383 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1381 - 1i)));
                            let _e1400 = global_7.member[((_e1393.y * _e1381) + _e1393.x)];
                            let _e1404 = global.member_39[3u];
                            local_27[_e1383] = select(0f, 1f, (_e1359.z <= (_e1400 + _e1404)));
                            phi_28722_ = (_e1383 + 1i);
                        }
                    }
                    let _e1411 = local_27[0i];
                    let _e1413 = local_27[1i];
                    let _e1417 = local_27[2i];
                    let _e1419 = local_27[3i];
                    phi_28723_ = mix(mix(_e1411, _e1413, _e1380.x), mix(_e1417, _e1419, _e1380.x), _e1380.y);
                    break;
                }
            }
            let _e1424 = phi_28723_;
            if (_e1424 <= 0f) {
                phi_30763_ = vec2<f32>(0f, 0f);
                phi_29980_ = 0f;
                phi_29883_ = 0f;
                phi_29782_ = 0f;
                phi_28754_ = _e969;
                phi_28751_ = _e1322;
                break;
            }
            let _e1427 = _e1341.xz;
            let _e1428 = (_e1427 * 1.3f);
            let _e1429 = floor(_e1428);
            let _e1430 = (_e1428 - _e1429);
            let _e1434 = ((_e1430 * _e1430) * (vec2<f32>(3f, 3f) - (_e1430 * 2f)));
            let _e1438 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1429)) + vec2<i32>(32768i, 32768i)));
            let _e1444 = (((_e1438.x * 1597334677u) ^ (_e1438.y * 3812015801u)) * 1597334677u);
            let _e1455 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1429 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1461 = (((_e1455.x * 1597334677u) ^ (_e1455.y * 3812015801u)) * 1597334677u);
            let _e1474 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1429 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1480 = (((_e1474.x * 1597334677u) ^ (_e1474.y * 3812015801u)) * 1597334677u);
            let _e1491 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1429 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1497 = (((_e1491.x * 1597334677u) ^ (_e1491.y * 3812015801u)) * 1597334677u);
            let _e1508 = (_e1427 * 6.1f);
            let _e1509 = floor(_e1508);
            let _e1510 = (_e1508 - _e1509);
            let _e1514 = ((_e1510 * _e1510) * (vec2<f32>(3f, 3f) - (_e1510 * 2f)));
            let _e1518 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1509)) + vec2<i32>(32768i, 32768i)));
            let _e1524 = (((_e1518.x * 1597334677u) ^ (_e1518.y * 3812015801u)) * 1597334677u);
            let _e1535 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1509 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1541 = (((_e1535.x * 1597334677u) ^ (_e1535.y * 3812015801u)) * 1597334677u);
            let _e1554 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1509 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1560 = (((_e1554.x * 1597334677u) ^ (_e1554.y * 3812015801u)) * 1597334677u);
            let _e1571 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1509 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1577 = (((_e1571.x * 1597334677u) ^ (_e1571.y * 3812015801u)) * 1597334677u);
            let _e1591 = (((mix(mix((f32(((_e1444 ^ (_e1444 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1461 ^ (_e1461 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1434.x), mix((f32(((_e1480 ^ (_e1480 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1497 ^ (_e1497 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1434.x), _e1434.y) * 0.65f) + (mix(mix((f32(((_e1524 ^ (_e1524 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1541 ^ (_e1541 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1514.x), mix((f32(((_e1560 ^ (_e1560 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1577 ^ (_e1577 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1514.x), _e1514.y) * 0.35f)) - 0.5f);
            let _e1598 = ((_e1332 * _e1424) * smoothstep(0f, 0.18f, ((mix(_e1338.y, _e1322.y, 0.35f) + (_e1591 * 0.4f)) - mix(1.05f, 0.05f, _e1332))));
            let _e1603 = (1f - _e1598);
            let _e1605 = (_e1427 * 0.35f);
            let _e1606 = floor(_e1605);
            let _e1607 = (_e1605 - _e1606);
            let _e1611 = ((_e1607 * _e1607) * (vec2<f32>(3f, 3f) - (_e1607 * 2f)));
            let _e1615 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1606)) + vec2<i32>(32768i, 32768i)));
            let _e1621 = (((_e1615.x * 1597334677u) ^ (_e1615.y * 3812015801u)) * 1597334677u);
            let _e1632 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1606 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1638 = (((_e1632.x * 1597334677u) ^ (_e1632.y * 3812015801u)) * 1597334677u);
            let _e1651 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1606 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1657 = (((_e1651.x * 1597334677u) ^ (_e1651.y * 3812015801u)) * 1597334677u);
            let _e1668 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1606 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1674 = (((_e1668.x * 1597334677u) ^ (_e1668.y * 3812015801u)) * 1597334677u);
            let _e1685 = (_e1427 * 1.4f);
            let _e1686 = floor(_e1685);
            let _e1687 = (_e1685 - _e1686);
            let _e1691 = ((_e1687 * _e1687) * (vec2<f32>(3f, 3f) - (_e1687 * 2f)));
            let _e1695 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1686)) + vec2<i32>(32768i, 32768i)));
            let _e1701 = (((_e1695.x * 1597334677u) ^ (_e1695.y * 3812015801u)) * 1597334677u);
            let _e1712 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1686 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1718 = (((_e1712.x * 1597334677u) ^ (_e1712.y * 3812015801u)) * 1597334677u);
            let _e1731 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1686 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1737 = (((_e1731.x * 1597334677u) ^ (_e1731.y * 3812015801u)) * 1597334677u);
            let _e1748 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1686 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1754 = (((_e1748.x * 1597334677u) ^ (_e1748.y * 3812015801u)) * 1597334677u);
            let _e1776 = ((((clamp((((_e1329 * 0.85f) - ((mix(mix((f32(((_e1621 ^ (_e1621 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1638 ^ (_e1638 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1611.x), mix((f32(((_e1657 ^ (_e1657 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1674 ^ (_e1674 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1611.x), _e1611.y) * 0.7f) + (mix(mix((f32(((_e1701 ^ (_e1701 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1718 ^ (_e1718 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1691.x), mix((f32(((_e1737 ^ (_e1737 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1754 ^ (_e1754 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1691.x), _e1691.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e1338.y)) * _e1424) * _e1603) * (1f - smoothstep(0.08f, 0.15f, (length(_e1339) / max(length(_e1342), 0.000001f)))));
            phi_30803_ = vec2<f32>(0f, 0f);
            phi_28739_ = _e1322;
            if (_e1776 > 0f) {
                let _e1781 = global.member_39[1u];
                if (_e1781 > 0f) {
                    let _e1785 = global.member_38[3u];
                    phi_28730_ = vec2<f32>(0f, 0f);
                    phi_28729_ = 0i;
                    loop {
                        let _e1787 = phi_28730_;
                        let _e1789 = phi_28729_;
                        local_29 = _e1787;
                        if (_e1789 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1791 = f32(_e1789);
                            let _e1794 = ((_e1427 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e1791));
                            let _e1795 = floor(_e1794);
                            let _e1803 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1795 + vec2<f32>(3.1f, 3.1f)) + vec2((_e1791 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1809 = (((_e1803.x * 1597334677u) ^ (_e1803.y * 3812015801u)) * 1597334677u);
                            let _e1823 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1795 + vec2<f32>(5.7f, 5.7f)) + vec2((_e1791 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1829 = (((_e1823.x * 1597334677u) ^ (_e1823.y * 3812015801u)) * 1597334677u);
                            let _e1840 = (fract(_e1794) - ((vec2<f32>((f32(((_e1809 ^ (_e1809 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1829 ^ (_e1829 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e1841 = length(_e1840);
                            let _e1844 = clamp((1f - (_e1841 * 2.6f)), 0f, 1f);
                            let _e1851 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1795 + vec2((_e1791 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1857 = (((_e1851.x * 1597334677u) ^ (_e1851.y * 3812015801u)) * 1597334677u);
                            let _e1868 = fract(((f32(((_e1857 ^ (_e1857 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e1785 * (1f + (0.13f * _e1791)))));
                            phi_28730_ = (_e1787 + (((_e1840 / vec2(max(_e1841, 0.0001f))) * ((clamp(((0.2f + (_e1781 * 0.8f)) - _e1868), 0f, 1f) * _e1844) * sin((clamp((((_e1868 - 1f) + _e1844) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_28729_ = (_e1789 + 1i);
                        }
                    }
                    let _e1889 = local_29;
                    phi_28731_ = (_e1889 * _e1781);
                } else {
                    phi_28731_ = vec2<f32>(0f, 0f);
                }
                let _e1892 = phi_28731_;
                phi_30803_ = (_e1892 * _e1776);
                phi_28739_ = normalize(mix(_e1322, normalize((_e1338 + vec3<f32>(_e1892.x, 0f, _e1892.y))), vec3(_e1776)));
            }
            let _e1903 = phi_30803_;
            let _e1905 = phi_28739_;
            phi_28755_ = _e969;
            phi_28752_ = _e1905;
            if (_e1598 > 0f) {
                let _e1907 = (_e1508 + vec2<f32>(7f, 7f));
                let _e1908 = floor(_e1907);
                let _e1909 = (_e1907 - _e1908);
                let _e1913 = ((_e1909 * _e1909) * (vec2<f32>(3f, 3f) - (_e1909 * 2f)));
                let _e1917 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1908)) + vec2<i32>(32768i, 32768i)));
                let _e1923 = (((_e1917.x * 1597334677u) ^ (_e1917.y * 3812015801u)) * 1597334677u);
                let _e1934 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1908 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1940 = (((_e1934.x * 1597334677u) ^ (_e1934.y * 3812015801u)) * 1597334677u);
                let _e1953 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1908 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1959 = (((_e1953.x * 1597334677u) ^ (_e1953.y * 3812015801u)) * 1597334677u);
                let _e1970 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1908 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1976 = (((_e1970.x * 1597334677u) ^ (_e1970.y * 3812015801u)) * 1597334677u);
                let _e1997 = global.member_39[2u];
                if (_e1997 > 0f) {
                    phi_28740_ = (vec3(_e1997) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_28740_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e2002 = phi_28740_;
                phi_28755_ = mix(_e969, _e2002, vec3(_e1598));
                phi_28752_ = normalize(mix(_e1905, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e1591, 0f, (mix(mix((f32(((_e1923 ^ (_e1923 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1940 ^ (_e1940 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1913.x), mix((f32(((_e1959 ^ (_e1959 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1976 ^ (_e1976 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1913.x), _e1913.y) - 0.5f)) * 0.25f))), vec3((_e1598 * 0.85f))));
            }
            let _e2006 = phi_28755_;
            let _e2008 = phi_28752_;
            phi_30763_ = _e1903;
            phi_29980_ = _e1776;
            phi_29883_ = _e1598;
            phi_29782_ = max((((_e1326 * _e1424) * mix(0.55f, 1f, clamp(_e1338.y, 0f, 1f))) * _e1603), _e1776);
            phi_28754_ = _e2006;
            phi_28751_ = _e2008;
            break;
        }
    }
    let _e2010 = phi_30763_;
    let _e2012 = phi_29980_;
    let _e2014 = phi_29883_;
    let _e2016 = phi_29782_;
    let _e2018 = phi_28754_;
    let _e2020 = phi_28751_;
    let _e2023 = global_15.member_5[3u];
    let _e2024 = (_e2023 > 0.5f);
    if _e2024 {
        let _e2027 = global_15.member_1[2u];
        phi_28756_ = clamp(_e2027, 0f, 1f);
    } else {
        phi_28756_ = 0f;
    }
    let _e2030 = phi_28756_;
    phi_6141_ = _e2024;
    if _e2024 {
        let _e2031 = global_9;
        phi_6141_ = !(_e2031);
    }
    let _e2034 = phi_6141_;
    phi_28868_ = _e2020;
    if (_e2034 && (_e2030 <= 0f)) {
        phi_28868_ = -(_e2020);
    }
    let _e2039 = phi_28868_;
    let _e2041 = global.member_4;
    let _e2043 = normalize(_e2041.xyz);
    let _e2045 = global.member_6;
    let _e2046 = _e2045.xyz;
    let _e2047 = global_10;
    let _e2048 = (_e2046 - _e2047);
    let _e2049 = normalize(_e2048);
    let _e2051 = normalize((_e2043 + _e2049));
    let _e2052 = global_9;
    let _e2054 = (_e971 * select(-1f, 1f, _e2052));
    let _e2056 = global_31[0u];
    let _e2057 = (_e2056 > 0.5f);
    let _e2060 = global.member_5[3u];
    phi_30114_ = 1f;
    phi_29759_ = _e2018;
    if ((_e2060 > 0.5f) && _e2057) {
        switch bitcast<i32>(0u) {
            default: {
                let _e2066 = global.member_21[0u];
                let _e2067 = i32(_e2066);
                let _e2069 = global.member_20;
                let _e2074 = global.member_20[3u];
                let _e2075 = (dot(_e2069.xyz, _e2047) + _e2074);
                phi_28759_ = 0i;
                local_49 = _e2075;
                local_50 = _e2075;
                local_51 = _e2075;
                loop {
                    let _e2077 = phi_28759_;
                    local_30 = _e2077;
                    local_31 = _e2077;
                    local_32 = _e2077;
                    local_33 = _e2077;
                    local_34 = _e2077;
                    local_35 = _e2077;
                    local_36 = _e2077;
                    local_41 = _e2077;
                    local_42 = _e2077;
                    local_43 = _e2077;
                    let _e2079 = (_e2077 < (_e2067 - 1i));
                    phi_10177_ = _e2079;
                    if _e2079 {
                        let _e2082 = global.member_16[_e2077];
                        phi_10177_ = (_e2075 > _e2082);
                    }
                    let _e2085 = phi_10177_;
                    if _e2085 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_28759_ = (_e2077 + 1i);
                    }
                }
                let _e2089 = local_30;
                let _e2091 = global.member_16[_e2089];
                if (_e2075 > _e2091) {
                    phi_28837_ = vec3<f32>(1f, 1f, 1f);
                    phi_28836_ = 1f;
                    break;
                }
                let _e2093 = dot(_e2054, _e2043);
                let _e2097 = sqrt(max((1f - (_e2093 * _e2093)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2101 = global.member_25[2u];
                        let _e2102 = (_e2101 <= 0f);
                        local_37 = _e2101;
                        local_44 = _e2102;
                        local_45 = _e2101;
                        if _e2102 {
                            let _e2105 = global.member_22[2u];
                            phi_28761_ = _e2105;
                            break;
                        }
                        let _e2108 = global.member_14[0i];
                        let _e2111 = local_31;
                        let _e2113 = global.member_14[_e2111];
                        let _e2133 = global.member_25[3u];
                        phi_28761_ = max((_e2133 * (length(vec3<f32>(_e2113[0].x, _e2113[1].x, _e2113[2].x)) / length(vec3<f32>(_e2108[0].x, _e2108[1].x, _e2108[2].x)))), min(_e2133, 1f));
                        break;
                    }
                }
                let _e2138 = phi_28761_;
                let _e2141 = local_32;
                let _e2143 = global.member_18[_e2141];
                let _e2148 = (_e2047 + (_e2054 * (_e2143 * (1f + (_e2138 * _e2097)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2152 = local_33;
                        let _e2154 = global.member_14[_e2152];
                        let _e2159 = (_e2154 * vec4<f32>(_e2148.x, _e2148.y, _e2148.z, 1f));
                        let _e2161 = (_e2159.x < 0f);
                        phi_10367_ = _e2161;
                        if !(_e2161) {
                            phi_10367_ = (_e2159.x > 1f);
                        }
                        let _e2165 = phi_10367_;
                        phi_10374_ = _e2165;
                        if !(_e2165) {
                            phi_10374_ = (_e2159.y < 0f);
                        }
                        let _e2170 = phi_10374_;
                        phi_10381_ = _e2170;
                        if !(_e2170) {
                            phi_10381_ = (_e2159.y > 1f);
                        }
                        let _e2175 = phi_10381_;
                        if _e2175 {
                            phi_28779_ = 1f;
                            break;
                        }
                        let _e2177 = local_34;
                        let _e2181 = local_35;
                        let _e2187 = global.member_23;
                        let _e2188 = _e2187.xy;
                        let _e2189 = (vec2<f32>(f32((_e2177 & 1i)), f32((_e2181 >> bitcast<u32>(1i)))) * _e2188);
                        let _e2194 = local_36;
                        let _e2196 = global.member_19[_e2194];
                        let _e2197 = (min(_e2159.z, 1f) - _e2196);
                        let _e2200 = (_e2189 + (_e2159.xy * _e2188));
                        let _e2202 = global.member_22;
                        let _e2203 = _e2202.xy;
                        let _e2204 = (_e2203 * 0.5f);
                        let _e2205 = (_e2189 + _e2204);
                        let _e2207 = ((_e2189 + _e2188) - _e2204);
                        let _e2212 = vec4<f32>(_e2205.x, _e2205.y, _e2207.x, _e2207.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2215 = local_37;
                                let _e2216 = i32(_e2215);
                                if (_e2216 > 0i) {
                                    let _e2219 = global_3;
                                    let _e2223 = global.member_10[3u];
                                    let _e2231 = (fract((52.982918f * fract(dot((_e2219.xy + vec2((5.588238f * _e2223))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_28778_ = vec2<f32>(cos(_e2231), sin(_e2231));
                                    phi_28776_ = 0f;
                                    phi_28775_ = 0f;
                                    phi_28774_ = 0i;
                                    loop {
                                        let _e2238 = phi_28778_;
                                        let _e2240 = phi_28776_;
                                        let _e2242 = phi_28775_;
                                        let _e2244 = phi_28774_;
                                        local_38 = _e2242;
                                        local_39 = _e2240;
                                        if (_e2244 < _e2216) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e2248 = ((f32(_e2244) + 0.5f) * (1f / f32(_e2216)));
                                            let _e2252 = (1f - (0.5f * _e2248));
                                            let _e2257 = clamp((_e2200 + ((_e2238 * sqrt(_e2248)) * (_e2203 * _e2138))), _e2212.xy, _e2212.zw);
                                            let _e2262 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2257.x, _e2257.y, _e2197).xy, _e2197);
                                            phi_28778_ = vec2<f32>(((_e2238.x * -0.7373688f) - (_e2238.y * 0.6754903f)), ((_e2238.x * 0.6754903f) + (_e2238.y * -0.7373688f)));
                                            phi_28776_ = (_e2240 + _e2252);
                                            phi_28775_ = (_e2242 + (_e2252 * _e2262));
                                            phi_28774_ = (_e2244 + 1i);
                                        }
                                    }
                                    let _e2277 = local_38;
                                    let _e2279 = local_39;
                                    phi_28777_ = (_e2277 / _e2279);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2284 = global.member_22[2u];
                                        let _e2285 = i32(_e2284);
                                        if (_e2285 <= 0i) {
                                            let _e2289 = clamp(_e2200, _e2212.xy, _e2212.zw);
                                            let _e2294 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2289.x, _e2289.y, _e2197).xy, _e2197);
                                            phi_28773_ = _e2294;
                                            break;
                                        }
                                        let _e2296 = ((_e2200 / _e2203) + vec2<f32>(0.5f, 0.5f));
                                        let _e2297 = floor(_e2296);
                                        let _e2298 = (_e2296 - _e2297);
                                        let _e2300 = (_e2285 == 1i);
                                        if _e2300 {
                                            let _e2301 = (_e2298 * 2f);
                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e2301);
                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e2301);
                                            let _e2307 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e2298) / _e2307) - vec2<f32>(1f, 1f));
                                            let _e2311 = local_23[1i];
                                            local_24[1i] = ((_e2298 / _e2311) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2315 = (_e2298 * 3f);
                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e2315);
                                            local_23[1i] = vec2<f32>(7f, 7f);
                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e2315);
                                            let _e2323 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e2298 * 2f)) / _e2323) - vec2<f32>(2f, 2f));
                                            let _e2328 = local_23[1i];
                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e2298) / _e2328);
                                            let _e2331 = local_23[2i];
                                            local_24[2i] = ((_e2298 / _e2331) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2336 = select(3i, 2i, _e2300);
                                        phi_28766_ = 0f;
                                        phi_28763_ = 0i;
                                        loop {
                                            let _e2338 = phi_28766_;
                                            let _e2340 = phi_28763_;
                                            local_40 = _e2338;
                                            if (_e2340 < _e2336) {
                                                phi_28772_ = _e2338;
                                                phi_28769_ = 0i;
                                                loop {
                                                    let _e2343 = phi_28772_;
                                                    let _e2345 = phi_28769_;
                                                    local_110 = _e2343;
                                                    if (_e2345 < _e2336) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2349 = local_24[_e2345][0u];
                                                        let _e2352 = local_24[_e2340][1u];
                                                        let _e2358 = clamp((_e2203 * ((_e2297 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2349, _e2352))), _e2212.xy, _e2212.zw);
                                                        let _e2361 = local_23[_e2345][0u];
                                                        let _e2364 = local_23[_e2340][1u];
                                                        let _e2370 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2358.x, _e2358.y, _e2197).xy, _e2197);
                                                        phi_28772_ = (_e2343 + ((_e2361 * _e2364) * _e2370));
                                                        phi_28769_ = (_e2345 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e10517 = local_110;
                                                phi_28766_ = _e10517;
                                                phi_28763_ = (_e2340 + 1i);
                                            }
                                        }
                                        let _e2376 = local_40;
                                        phi_28773_ = (_e2376 * select(0.0069444445f, 0.0625f, _e2300));
                                        break;
                                    }
                                }
                                let _e2379 = phi_28773_;
                                phi_28777_ = _e2379;
                                break;
                            }
                        }
                        let _e2381 = phi_28777_;
                        phi_28779_ = _e2381;
                        break;
                    }
                }
                let _e2383 = phi_28779_;
                local_25 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e2385 = local_41;
                let _e2387 = local_25[_e2385];
                let _e2390 = local_42;
                let _e2392 = global.member_17[_e2390];
                phi_28834_ = _e2383;
                phi_28831_ = _e2387;
                if (_e2075 > _e2392) {
                    let _e2396 = ((_e2075 - _e2392) / (_e2091 - _e2392));
                    let _e2398 = local_43;
                    let _e2399 = (_e2398 + 1i);
                    if (_e2399 < _e2067) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2403 = local_44;
                                if _e2403 {
                                    let _e2406 = global.member_22[2u];
                                    phi_28790_ = _e2406;
                                    break;
                                }
                                let _e2409 = global.member_14[0i];
                                let _e2412 = global.member_14[_e2399];
                                let _e2432 = global.member_25[3u];
                                phi_28790_ = max((_e2432 * (length(vec3<f32>(_e2412[0].x, _e2412[1].x, _e2412[2].x)) / length(vec3<f32>(_e2409[0].x, _e2409[1].x, _e2409[2].x)))), min(_e2432, 1f));
                                break;
                            }
                        }
                        let _e2437 = phi_28790_;
                        let _e2440 = global.member_18[_e2399];
                        let _e2445 = (_e2047 + (_e2054 * (_e2440 * (1f + (_e2437 * _e2097)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2449 = global.member_14[_e2399];
                                let _e2454 = (_e2449 * vec4<f32>(_e2445.x, _e2445.y, _e2445.z, 1f));
                                let _e2456 = (_e2454.x < 0f);
                                phi_10853_ = _e2456;
                                if !(_e2456) {
                                    phi_10853_ = (_e2454.x > 1f);
                                }
                                let _e2460 = phi_10853_;
                                phi_10860_ = _e2460;
                                if !(_e2460) {
                                    phi_10860_ = (_e2454.y < 0f);
                                }
                                let _e2465 = phi_10860_;
                                phi_10867_ = _e2465;
                                if !(_e2465) {
                                    phi_10867_ = (_e2454.y > 1f);
                                }
                                let _e2470 = phi_10867_;
                                if _e2470 {
                                    phi_28809_ = 1f;
                                    break;
                                }
                                let _e2478 = global.member_23;
                                let _e2479 = _e2478.xy;
                                let _e2480 = (vec2<f32>(f32((_e2399 & 1i)), f32((_e2399 >> bitcast<u32>(1i)))) * _e2479);
                                let _e2485 = global.member_19[_e2399];
                                let _e2486 = (min(_e2454.z, 1f) - _e2485);
                                let _e2489 = (_e2480 + (_e2454.xy * _e2479));
                                let _e2491 = global.member_22;
                                let _e2492 = _e2491.xy;
                                let _e2493 = (_e2492 * 0.5f);
                                let _e2494 = (_e2480 + _e2493);
                                let _e2496 = ((_e2480 + _e2479) - _e2493);
                                let _e2501 = vec4<f32>(_e2494.x, _e2494.y, _e2496.x, _e2496.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2504 = local_45;
                                        let _e2505 = i32(_e2504);
                                        if (_e2505 > 0i) {
                                            let _e2508 = global_3;
                                            let _e2512 = global.member_10[3u];
                                            let _e2520 = (fract((52.982918f * fract(dot((_e2508.xy + vec2((5.588238f * _e2512))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28808_ = vec2<f32>(cos(_e2520), sin(_e2520));
                                            phi_28806_ = 0f;
                                            phi_28805_ = 0f;
                                            phi_28804_ = 0i;
                                            loop {
                                                let _e2527 = phi_28808_;
                                                let _e2529 = phi_28806_;
                                                let _e2531 = phi_28805_;
                                                let _e2533 = phi_28804_;
                                                local_46 = _e2531;
                                                local_47 = _e2529;
                                                if (_e2533 < _e2505) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2537 = ((f32(_e2533) + 0.5f) * (1f / f32(_e2505)));
                                                    let _e2541 = (1f - (0.5f * _e2537));
                                                    let _e2546 = clamp((_e2489 + ((_e2527 * sqrt(_e2537)) * (_e2492 * _e2437))), _e2501.xy, _e2501.zw);
                                                    let _e2551 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2546.x, _e2546.y, _e2486).xy, _e2486);
                                                    phi_28808_ = vec2<f32>(((_e2527.x * -0.7373688f) - (_e2527.y * 0.6754903f)), ((_e2527.x * 0.6754903f) + (_e2527.y * -0.7373688f)));
                                                    phi_28806_ = (_e2529 + _e2541);
                                                    phi_28805_ = (_e2531 + (_e2541 * _e2551));
                                                    phi_28804_ = (_e2533 + 1i);
                                                }
                                            }
                                            let _e2566 = local_46;
                                            let _e2568 = local_47;
                                            phi_28807_ = (_e2566 / _e2568);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2573 = global.member_22[2u];
                                                let _e2574 = i32(_e2573);
                                                if (_e2574 <= 0i) {
                                                    let _e2578 = clamp(_e2489, _e2501.xy, _e2501.zw);
                                                    let _e2583 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2578.x, _e2578.y, _e2486).xy, _e2486);
                                                    phi_28803_ = _e2583;
                                                    break;
                                                }
                                                let _e2585 = ((_e2489 / _e2492) + vec2<f32>(0.5f, 0.5f));
                                                let _e2586 = floor(_e2585);
                                                let _e2587 = (_e2585 - _e2586);
                                                let _e2589 = (_e2574 == 1i);
                                                if _e2589 {
                                                    let _e2590 = (_e2587 * 2f);
                                                    local_21[0i] = (vec2<f32>(3f, 3f) - _e2590);
                                                    local_21[1i] = (vec2<f32>(1f, 1f) + _e2590);
                                                    let _e2596 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(2f, 2f) - _e2587) / _e2596) - vec2<f32>(1f, 1f));
                                                    let _e2600 = local_21[1i];
                                                    local_22[1i] = ((_e2587 / _e2600) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2604 = (_e2587 * 3f);
                                                    local_21[0i] = (vec2<f32>(4f, 4f) - _e2604);
                                                    local_21[1i] = vec2<f32>(7f, 7f);
                                                    local_21[2i] = (vec2<f32>(1f, 1f) + _e2604);
                                                    let _e2612 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(3f, 3f) - (_e2587 * 2f)) / _e2612) - vec2<f32>(2f, 2f));
                                                    let _e2617 = local_21[1i];
                                                    local_22[1i] = ((vec2<f32>(3f, 3f) + _e2587) / _e2617);
                                                    let _e2620 = local_21[2i];
                                                    local_22[2i] = ((_e2587 / _e2620) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2625 = select(3i, 2i, _e2589);
                                                phi_28796_ = 0f;
                                                phi_28793_ = 0i;
                                                loop {
                                                    let _e2627 = phi_28796_;
                                                    let _e2629 = phi_28793_;
                                                    local_48 = _e2627;
                                                    if (_e2629 < _e2625) {
                                                        phi_28802_ = _e2627;
                                                        phi_28799_ = 0i;
                                                        loop {
                                                            let _e2632 = phi_28802_;
                                                            let _e2634 = phi_28799_;
                                                            local_111 = _e2632;
                                                            if (_e2634 < _e2625) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2638 = local_22[_e2634][0u];
                                                                let _e2641 = local_22[_e2629][1u];
                                                                let _e2647 = clamp((_e2492 * ((_e2586 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2638, _e2641))), _e2501.xy, _e2501.zw);
                                                                let _e2650 = local_21[_e2634][0u];
                                                                let _e2653 = local_21[_e2629][1u];
                                                                let _e2659 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2647.x, _e2647.y, _e2486).xy, _e2486);
                                                                phi_28802_ = (_e2632 + ((_e2650 * _e2653) * _e2659));
                                                                phi_28799_ = (_e2634 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10542 = local_111;
                                                        phi_28796_ = _e10542;
                                                        phi_28793_ = (_e2629 + 1i);
                                                    }
                                                }
                                                let _e2665 = local_48;
                                                phi_28803_ = (_e2665 * select(0.0069444445f, 0.0625f, _e2589));
                                                break;
                                            }
                                        }
                                        let _e2668 = phi_28803_;
                                        phi_28807_ = _e2668;
                                        break;
                                    }
                                }
                                let _e2670 = phi_28807_;
                                phi_28809_ = _e2670;
                                break;
                            }
                        }
                        let _e2672 = phi_28809_;
                        local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2675 = local_26[_e2399];
                        phi_28835_ = mix(_e2383, _e2672, _e2396);
                        phi_28832_ = mix(_e2387, _e2675, vec3(_e2396));
                    } else {
                        phi_28835_ = mix(_e2383, 1f, _e2396);
                        phi_28832_ = _e2387;
                    }
                    let _e2680 = phi_28835_;
                    let _e2682 = phi_28832_;
                    phi_28834_ = _e2680;
                    phi_28831_ = _e2682;
                }
                let _e2684 = phi_28834_;
                let _e2686 = phi_28831_;
                let _e2689 = global.member_22[3u];
                phi_28837_ = select(vec3<f32>(1f, 1f, 1f), _e2686, vec3((_e2689 > 0.5f)));
                phi_28836_ = _e2684;
                break;
            }
        }
        let _e2694 = phi_28837_;
        let _e2696 = phi_28836_;
        phi_30115_ = _e2696;
        if (_e2696 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2700 = smoothstep(0f, 0.05f, dot(_e2039, _e2043));
                    let _e2703 = global.member_21[1u];
                    if ((_e2703 < 0.5f) || (_e2700 <= 0f)) {
                        phi_28917_ = 1f;
                        break;
                    }
                    let _e2709 = global.member_24[3u];
                    let _e2710 = i32(_e2709);
                    let _e2711 = global_3;
                    let _e2713 = vec2<i32>(_e2711.xy);
                    let _e2723 = i32(_e2703);
                    let _e2725 = local_49;
                    let _e2729 = local_50;
                    phi_28897_ = 0f;
                    phi_28896_ = 255f;
                    phi_28895_ = 0f;
                    phi_28894_ = -1i;
                    phi_28904_ = (0.1f * _e2729);
                    loop {
                        let _e2732 = phi_28897_;
                        let _e2734 = phi_28896_;
                        let _e2736 = phi_28895_;
                        let _e2738 = phi_28894_;
                        let _e2740 = phi_28904_;
                        local_52 = _e2736;
                        local_53 = _e2736;
                        local_54 = _e2732;
                        local_55 = _e2734;
                        if (_e2738 <= 1i) {
                            phi_28912_ = _e2736;
                            phi_28908_ = _e2732;
                            phi_28903_ = _e2740;
                            phi_28899_ = -1i;
                            phi_32009_ = _e2734;
                            loop {
                                let _e2743 = phi_28912_;
                                let _e2745 = phi_28908_;
                                let _e2747 = phi_28903_;
                                let _e2749 = phi_28899_;
                                let _e2751 = phi_32009_;
                                local_112 = _e2745;
                                local_113 = _e2751;
                                local_114 = _e2743;
                                local_115 = _e2747;
                                if (_e2749 <= 1i) {
                                    let _e2754 = ((_e2713 >> bitcast<vec2<u32>>(vec2(_e2710))) + vec2<i32>(_e2749, _e2738));
                                    let _e2756 = (_e2754.x < 0i);
                                    phi_11356_ = _e2756;
                                    if !(_e2756) {
                                        phi_11356_ = (_e2754.y < 0i);
                                    }
                                    let _e2761 = phi_11356_;
                                    phi_11364_ = _e2761;
                                    if !(_e2761) {
                                        phi_11364_ = (_e2754.x >= _e2723);
                                    }
                                    let _e2765 = phi_11364_;
                                    if _e2765 {
                                        phi_32021_ = _e2743;
                                        phi_32020_ = _e2745;
                                        phi_32018_ = _e2747;
                                        phi_32010_ = _e2751;
                                        continue;
                                    }
                                    let _e2770 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2713) / vec2(f32((1i << bitcast<u32>(_e2710))))) - vec2<f32>(_e2754)))), vec2<f32>(0f, 0f));
                                    let _e2773 = (_e2770.x * _e2770.y);
                                    let _e2779 = global_4.member[((_e2754.y * _e2723) + _e2754.x)];
                                    let _e2783 = local_51;
                                    let _e2785 = abs((bitcast<f32>((_e2779 & 4294967040u)) - _e2783));
                                    let _e2786 = (_e2785 < _e2747);
                                    phi_32013_ = _e2751;
                                    if _e2786 {
                                        phi_32013_ = f32((_e2779 & 255u));
                                    }
                                    let _e2790 = phi_32013_;
                                    let _e2791 = select(_e2747, _e2785, _e2786);
                                    if ((_e2773 <= 0f) || (_e2785 > ((0.005f * _e2725) + 0.001f))) {
                                        phi_32021_ = _e2743;
                                        phi_32020_ = _e2745;
                                        phi_32018_ = _e2791;
                                        phi_32010_ = _e2790;
                                        continue;
                                    }
                                    phi_32021_ = (_e2743 + _e2773);
                                    phi_32020_ = (_e2745 + (_e2773 * f32((_e2779 & 255u))));
                                    phi_32018_ = _e2791;
                                    phi_32010_ = _e2790;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2801 = phi_32021_;
                                    let _e2803 = phi_32020_;
                                    let _e2805 = phi_32018_;
                                    let _e2807 = phi_32010_;
                                    phi_28912_ = _e2801;
                                    phi_28908_ = _e2803;
                                    phi_28903_ = _e2805;
                                    phi_28899_ = (_e2749 + 1i);
                                    phi_32009_ = _e2807;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e10560 = local_112;
                            phi_28897_ = _e10560;
                            let _e10563 = local_113;
                            phi_28896_ = _e10563;
                            let _e10566 = local_114;
                            phi_28895_ = _e10566;
                            phi_28894_ = (_e2738 + 1i);
                            let _e10570 = local_115;
                            phi_28904_ = _e10570;
                        }
                    }
                    let _e2811 = local_52;
                    if (_e2811 > 0f) {
                        let _e2814 = local_53;
                        let _e2817 = local_54;
                        phi_28898_ = (_e2817 / (255f * _e2814));
                    } else {
                        let _e2820 = local_55;
                        phi_28898_ = (_e2820 * 0.003921569f);
                    }
                    let _e2823 = phi_28898_;
                    phi_28917_ = mix(1f, _e2823, _e2700);
                    break;
                }
            }
            let _e2826 = phi_28917_;
            phi_30115_ = (_e2696 * _e2826);
        }
        let _e2829 = phi_30115_;
        phi_30114_ = _e2829;
        phi_29759_ = (_e2018 * _e2694);
    }
    let _e2832 = phi_30114_;
    let _e2834 = phi_29759_;
    let _e2836 = global.member_5;
    let _e2840 = global.member_4[3u];
    let _e2841 = (_e2836.xyz * _e2840);
    let _e2842 = (_e974 > 0.5f);
    if _e2842 {
        phi_29416_ = 1f;
    } else {
        let _e2845 = global_15.member_4[3u];
        if _e373 {
            phi_29287_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e523.x > 0f) {
                let _e2850 = textureSampleGrad(global_27, global_12, _e521, _e519.xy, _e519.zw);
                phi_29287_ = (_e2850 * _e523.x);
            }
            let _e2853 = phi_29287_;
            phi_29413_ = _e2853;
            if (_e523.y > 0f) {
                let _e2858 = textureSampleGrad(global_27, global_12, _e517, _e515.xy, _e515.zw);
                phi_29413_ = (_e2853 + (_e2858 * _e523.y));
            }
            let _e2862 = phi_29413_;
            phi_29414_ = _e2862;
            if (_e523.z > 0f) {
                let _e2867 = textureSampleGrad(global_27, global_12, _e513, _e511.xy, _e511.zw);
                phi_29414_ = (_e2862 + (_e2867 * _e523.z));
            }
            let _e2871 = phi_29414_;
            phi_29415_ = _e2871;
        } else {
            let _e2872 = textureSample(global_27, global_12, _e369);
            phi_29415_ = _e2872;
        }
        let _e2874 = phi_29415_;
        phi_29416_ = (1f + (_e2845 * (_e2874.x - 1f)));
    }
    let _e2880 = phi_29416_;
    phi_29534_ = _e2880;
    if _e975 {
        let _e2883 = global_15.member_4[3u];
        if _e373 {
            phi_29441_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e523.x > 0f) {
                let _e2888 = textureSampleGrad(global_32, global_12, _e521, _e519.xy, _e519.zw);
                phi_29441_ = (_e2888 * _e523.x);
            }
            let _e2891 = phi_29441_;
            phi_29453_ = _e2891;
            if (_e523.y > 0f) {
                let _e2896 = textureSampleGrad(global_32, global_12, _e517, _e515.xy, _e515.zw);
                phi_29453_ = (_e2891 + (_e2896 * _e523.y));
            }
            let _e2900 = phi_29453_;
            phi_29454_ = _e2900;
            if (_e523.z > 0f) {
                let _e2905 = textureSampleGrad(global_32, global_12, _e513, _e511.xy, _e511.zw);
                phi_29454_ = (_e2900 + (_e2905 * _e523.z));
            }
            let _e2909 = phi_29454_;
            phi_29455_ = _e2909;
        } else {
            let _e2910 = textureSample(global_32, global_12, _e369);
            phi_29455_ = _e2910;
        }
        let _e2912 = phi_29455_;
        phi_29534_ = ((1f + (_e2883 * (_e2912.x - 1f))) * _e1018.w);
    }
    let _e2920 = phi_29534_;
    let _e2922 = global_16[3u];
    let _e2923 = abs(_e2922);
    phi_30218_ = _e2920;
    if (_e2923 > 0f) {
        phi_30218_ = (_e2920 * min(_e2923, 1f));
    }
    let _e2928 = phi_30218_;
    if !(_e2024) {
        let _e2931 = (_e2834 * mix(1f, 0.55f, _e2016));
        let _e2932 = dot(_e2039, _e2043);
        let _e2939 = global_15.member_1[3u];
        let _e2943 = global_15.member_1[2u];
        let _e2950 = global.member_29[0u];
        if (_e2950 > 0.5f) {
            let _e2953 = global.member_29;
            let _e2960 = ((_e2953.z * _e2039.x) - (_e2953.w * _e2039.z));
            let _e2964 = ((_e2953.w * _e2039.x) + (_e2953.z * _e2039.z));
            let _e2968 = (1.092548f * _e2960);
            local_20 = array<f32, 9>(0.282095f, (0.488603f * _e2039.y), (0.488603f * _e2964), (0.488603f * _e2960), (_e2968 * _e2039.y), ((1.092548f * _e2039.y) * _e2964), (0.315392f * (((3f * _e2964) * _e2964) - 1f)), (_e2968 * _e2964), (0.546274f * ((_e2960 * _e2960) - (_e2039.y * _e2039.y))));
            phi_31296_ = vec3<f32>(0f, 0f, 0f);
            phi_31295_ = 0i;
            loop {
                let _e2983 = phi_31296_;
                let _e2985 = phi_31295_;
                local_56 = _e2983;
                if (_e2985 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2989 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e2985, 0i)), 0i);
                    let _e2992 = local_20[_e2985];
                    phi_31296_ = (_e2983 + (_e2989.xyz * _e2992));
                    phi_31295_ = (_e2985 + 1i);
                }
            }
            let _e2997 = local_56;
            let _e3001 = global.member_29[1u];
            phi_31297_ = (max(_e2997, vec3<f32>(0f, 0f, 0f)) * _e3001);
        } else {
            let _e3004 = global.member_9;
            let _e3007 = global.member_8;
            let _e3016 = global.member_8[3u];
            phi_31297_ = (mix(_e3004.xyz, _e3007.xyz, vec3(((_e2039.y * 0.5f) + 0.5f))) * _e3016);
        }
        let _e3019 = phi_31297_;
        let _e3025 = ((_e2931 * ((_e3019 * _e2928) + ((_e2841 * max(_e2932, 0f)) * _e2832))) + ((_e2841 * ((pow(max(dot(_e2039, _e2051), 0f), _e2939) * _e2943) * step(0f, _e2932))) * _e2832));
        let _e3028 = global.member_34[1u];
        phi_31456_ = _e3025;
        phi_31426_ = _e3019;
        if (_e3028 > 0.5f) {
            let _e3033 = global.member_34[0u];
            phi_31307_ = _e3019;
            phi_31306_ = 0i;
            loop {
                let _e3036 = phi_31307_;
                let _e3038 = phi_31306_;
                local_57 = _e3036;
                local_116 = _e3036;
                if (_e3038 < i32(_e3028)) {
                    let _e3041 = (8i * (i32(_e3033) + _e3038));
                    let _e3045 = global_6.member[(_e3041 + 3i)];
                    let _e3046 = bitcast<vec4<f32>>(_e3045);
                    let _e3049 = global_6.member[_e3041];
                    let _e3050 = bitcast<vec4<f32>>(_e3049);
                    let _e3054 = global_6.member[(_e3041 + 1i)];
                    let _e3055 = bitcast<vec4<f32>>(_e3054);
                    let _e3059 = global_6.member[(_e3041 + 2i)];
                    let _e3060 = bitcast<vec4<f32>>(_e3059);
                    let _e3061 = _e3050.xyz;
                    let _e3065 = _e3055.xyz;
                    let _e3069 = _e3060.xyz;
                    let _e3073 = vec3<f32>((dot(_e3061, _e2047) + _e3050.w), (dot(_e3065, _e2047) + _e3055.w), (dot(_e3069, _e2047) + _e3060.w));
                    let _e3074 = _e3046.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e3078 = (_e3074 - abs(_e3073));
                            let _e3083 = min(_e3078.x, min(_e3078.y, _e3078.z));
                            if (_e3083 <= 0f) {
                                phi_32002_ = 0f;
                                break;
                            }
                            if (_e3046.w <= 0f) {
                                phi_32002_ = 1f;
                                break;
                            }
                            let _e3087 = min((_e3083 / _e3046.w), 1f);
                            phi_32002_ = ((_e3087 * _e3087) * (3f - (2f * _e3087)));
                            break;
                        }
                    }
                    let _e3093 = phi_32002_;
                    if (_e3093 <= 0f) {
                        phi_32084_ = _e3036;
                        continue;
                    }
                    let _e3098 = global_6.member[(_e3041 + 4i)];
                    let _e3100 = bitcast<vec4<f32>>(_e3098).xyz;
                    let _e3104 = global_6.member[(_e3041 + 5i)];
                    let _e3105 = bitcast<vec4<f32>>(_e3104);
                    let _e3110 = global_6.member[(_e3041 + 6i)][0u];
                    let _e3111 = bitcast<i32>(_e3110);
                    let _e3112 = dot(_e3061, _e2039);
                    let _e3113 = dot(_e3065, _e2039);
                    let _e3114 = dot(_e3069, _e2039);
                    let _e3115 = vec3<f32>(_e3112, _e3113, _e3114);
                    let _e3121 = ((_e2047 + (_e2039 * _e3105.x)) + (_e2049 * _e3105.y));
                    let _e3136 = clamp(((((vec3<f32>((dot(_e3061, _e3121) + _e3050.w), (dot(_e3065, _e3121) + _e3055.w), (dot(_e3069, _e3121) + _e3060.w)) + _e3074) / max((_e3074 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e3100) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e3100 - vec3<f32>(1f, 1f, 1f)));
                    let _e3137 = vec3<i32>(_e3100);
                    let _e3141 = min(vec3<i32>(_e3136), max((_e3137 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e3143 = (_e3136 - vec3<f32>(_e3141));
                    let _e3144 = (0.488603f * _e3113);
                    let _e3145 = (0.488603f * _e3114);
                    let _e3146 = (0.488603f * _e3112);
                    let _e3147 = (1.092548f * _e3112);
                    let _e3148 = (_e3147 * _e3113);
                    let _e3150 = ((1.092548f * _e3113) * _e3114);
                    let _e3154 = (0.315392f * (((3f * _e3114) * _e3114) - 1f));
                    let _e3155 = (_e3147 * _e3114);
                    let _e3159 = (0.546274f * ((_e3112 * _e3112) - (_e3113 * _e3113)));
                    let _e3160 = (_e3137 - vec3<i32>(1i, 1i, 1i));
                    let _e3161 = min(_e3141, _e3160);
                    let _e3172 = (_e3111 + ((_e3161.x + (_e3137.x * (_e3161.y + (_e3137.y * _e3161.z)))) * 4i));
                    let _e3173 = (vec3<f32>(1f, 1f, 1f) - _e3143);
                    let _e3180 = ((((((vec3<f32>(_e3161) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3100) * _e3074) * 2f) - _e3074) - _e3073);
                    let _e3186 = (dot((_e3180 * inverseSqrt(max(dot(_e3180, _e3180), 0.0000000001f))), _e3115) + 1f);
                    let _e3189 = (_e3173.x * _e3173.y);
                    let _e3196 = (_e3172 + 3i);
                    let _e3200 = global_6.member[_e3196][1u];
                    let _e3205 = (((_e3189 * _e3173.z) * ((0.25f * (_e3186 * _e3186)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3200).y > 0.5f)));
                    let _e3208 = global_6.member[_e3172];
                    let _e3212 = global_6.member[(_e3172 + 1i)];
                    let _e3216 = global_6.member[(_e3172 + 2i)];
                    let _e3219 = global_6.member[_e3196];
                    let _e3221 = unpack2x16float(_e3208.x);
                    let _e3223 = unpack2x16float(_e3208.y);
                    let _e3225 = unpack2x16float(_e3208.z);
                    let _e3227 = unpack2x16float(_e3208.w);
                    let _e3229 = unpack2x16float(_e3212.x);
                    let _e3231 = unpack2x16float(_e3212.y);
                    let _e3233 = unpack2x16float(_e3212.z);
                    let _e3235 = unpack2x16float(_e3212.w);
                    let _e3237 = unpack2x16float(_e3216.x);
                    let _e3239 = unpack2x16float(_e3216.y);
                    let _e3241 = unpack2x16float(_e3216.z);
                    let _e3243 = unpack2x16float(_e3216.w);
                    let _e3245 = unpack2x16float(_e3219.x);
                    let _e3301 = ((((((((((vec3<f32>(_e3221.x, _e3221.y, _e3223.x) * 0.282095f) + (vec3<f32>(_e3223.y, _e3225.x, _e3225.y) * _e3144)) + (vec3<f32>(_e3227.x, _e3227.y, _e3229.x) * _e3145)) + (vec3<f32>(_e3229.y, _e3231.x, _e3231.y) * _e3146)) + (vec3<f32>(_e3233.x, _e3233.y, _e3235.x) * _e3148)) + (vec3<f32>(_e3235.y, _e3237.x, _e3237.y) * _e3150)) + (vec3<f32>(_e3239.x, _e3239.y, _e3241.x) * _e3154)) + (vec3<f32>(_e3241.y, _e3243.x, _e3243.y) * _e3155)) + (vec3<f32>(_e3245.x, _e3245.y, unpack2x16float(_e3219.y).x) * _e3159)) * _e3205);
                    let _e3307 = min((_e3141 + vec3<i32>(1i, 0i, 0i)), _e3160);
                    let _e3316 = (_e3111 + ((_e3307.x + (_e3137.x * (_e3307.y + (_e3137.y * _e3307.z)))) * 4i));
                    let _e3323 = ((((((vec3<f32>(_e3307) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3100) * _e3074) * 2f) - _e3074) - _e3073);
                    let _e3329 = (dot((_e3323 * inverseSqrt(max(dot(_e3323, _e3323), 0.0000000001f))), _e3115) + 1f);
                    let _e3331 = (_e3143.x * _e3173.y);
                    let _e3337 = (_e3316 + 3i);
                    let _e3341 = global_6.member[_e3337][1u];
                    let _e3346 = (((_e3331 * _e3173.z) * ((0.25f * (_e3329 * _e3329)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3341).y > 0.5f)));
                    let _e3349 = global_6.member[_e3316];
                    let _e3353 = global_6.member[(_e3316 + 1i)];
                    let _e3357 = global_6.member[(_e3316 + 2i)];
                    let _e3360 = global_6.member[_e3337];
                    let _e3362 = unpack2x16float(_e3349.x);
                    let _e3364 = unpack2x16float(_e3349.y);
                    let _e3366 = unpack2x16float(_e3349.z);
                    let _e3368 = unpack2x16float(_e3349.w);
                    let _e3370 = unpack2x16float(_e3353.x);
                    let _e3372 = unpack2x16float(_e3353.y);
                    let _e3374 = unpack2x16float(_e3353.z);
                    let _e3376 = unpack2x16float(_e3353.w);
                    let _e3378 = unpack2x16float(_e3357.x);
                    let _e3380 = unpack2x16float(_e3357.y);
                    let _e3382 = unpack2x16float(_e3357.z);
                    let _e3384 = unpack2x16float(_e3357.w);
                    let _e3386 = unpack2x16float(_e3360.x);
                    let _e3442 = ((((((((((vec3<f32>(_e3362.x, _e3362.y, _e3364.x) * 0.282095f) + (vec3<f32>(_e3364.y, _e3366.x, _e3366.y) * _e3144)) + (vec3<f32>(_e3368.x, _e3368.y, _e3370.x) * _e3145)) + (vec3<f32>(_e3370.y, _e3372.x, _e3372.y) * _e3146)) + (vec3<f32>(_e3374.x, _e3374.y, _e3376.x) * _e3148)) + (vec3<f32>(_e3376.y, _e3378.x, _e3378.y) * _e3150)) + (vec3<f32>(_e3380.x, _e3380.y, _e3382.x) * _e3154)) + (vec3<f32>(_e3382.y, _e3384.x, _e3384.y) * _e3155)) + (vec3<f32>(_e3386.x, _e3386.y, unpack2x16float(_e3360.y).x) * _e3159)) * _e3346);
                    let _e3449 = min((_e3141 + vec3<i32>(0i, 1i, 0i)), _e3160);
                    let _e3458 = (_e3111 + ((_e3449.x + (_e3137.x * (_e3449.y + (_e3137.y * _e3449.z)))) * 4i));
                    let _e3465 = ((((((vec3<f32>(_e3449) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3100) * _e3074) * 2f) - _e3074) - _e3073);
                    let _e3471 = (dot((_e3465 * inverseSqrt(max(dot(_e3465, _e3465), 0.0000000001f))), _e3115) + 1f);
                    let _e3473 = (_e3173.x * _e3143.y);
                    let _e3479 = (_e3458 + 3i);
                    let _e3483 = global_6.member[_e3479][1u];
                    let _e3488 = (((_e3473 * _e3173.z) * ((0.25f * (_e3471 * _e3471)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3483).y > 0.5f)));
                    let _e3491 = global_6.member[_e3458];
                    let _e3495 = global_6.member[(_e3458 + 1i)];
                    let _e3499 = global_6.member[(_e3458 + 2i)];
                    let _e3502 = global_6.member[_e3479];
                    let _e3504 = unpack2x16float(_e3491.x);
                    let _e3506 = unpack2x16float(_e3491.y);
                    let _e3508 = unpack2x16float(_e3491.z);
                    let _e3510 = unpack2x16float(_e3491.w);
                    let _e3512 = unpack2x16float(_e3495.x);
                    let _e3514 = unpack2x16float(_e3495.y);
                    let _e3516 = unpack2x16float(_e3495.z);
                    let _e3518 = unpack2x16float(_e3495.w);
                    let _e3520 = unpack2x16float(_e3499.x);
                    let _e3522 = unpack2x16float(_e3499.y);
                    let _e3524 = unpack2x16float(_e3499.z);
                    let _e3526 = unpack2x16float(_e3499.w);
                    let _e3528 = unpack2x16float(_e3502.x);
                    let _e3584 = ((((((((((vec3<f32>(_e3504.x, _e3504.y, _e3506.x) * 0.282095f) + (vec3<f32>(_e3506.y, _e3508.x, _e3508.y) * _e3144)) + (vec3<f32>(_e3510.x, _e3510.y, _e3512.x) * _e3145)) + (vec3<f32>(_e3512.y, _e3514.x, _e3514.y) * _e3146)) + (vec3<f32>(_e3516.x, _e3516.y, _e3518.x) * _e3148)) + (vec3<f32>(_e3518.y, _e3520.x, _e3520.y) * _e3150)) + (vec3<f32>(_e3522.x, _e3522.y, _e3524.x) * _e3154)) + (vec3<f32>(_e3524.y, _e3526.x, _e3526.y) * _e3155)) + (vec3<f32>(_e3528.x, _e3528.y, unpack2x16float(_e3502.y).x) * _e3159)) * _e3488);
                    let _e3591 = min((_e3141 + vec3<i32>(1i, 1i, 0i)), _e3160);
                    let _e3600 = (_e3111 + ((_e3591.x + (_e3137.x * (_e3591.y + (_e3137.y * _e3591.z)))) * 4i));
                    let _e3607 = ((((((vec3<f32>(_e3591) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3100) * _e3074) * 2f) - _e3074) - _e3073);
                    let _e3613 = (dot((_e3607 * inverseSqrt(max(dot(_e3607, _e3607), 0.0000000001f))), _e3115) + 1f);
                    let _e3614 = (_e3143.x * _e3143.y);
                    let _e3620 = (_e3600 + 3i);
                    let _e3624 = global_6.member[_e3620][1u];
                    let _e3629 = (((_e3614 * _e3173.z) * ((0.25f * (_e3613 * _e3613)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3624).y > 0.5f)));
                    let _e3632 = global_6.member[_e3600];
                    let _e3636 = global_6.member[(_e3600 + 1i)];
                    let _e3640 = global_6.member[(_e3600 + 2i)];
                    let _e3643 = global_6.member[_e3620];
                    let _e3645 = unpack2x16float(_e3632.x);
                    let _e3647 = unpack2x16float(_e3632.y);
                    let _e3649 = unpack2x16float(_e3632.z);
                    let _e3651 = unpack2x16float(_e3632.w);
                    let _e3653 = unpack2x16float(_e3636.x);
                    let _e3655 = unpack2x16float(_e3636.y);
                    let _e3657 = unpack2x16float(_e3636.z);
                    let _e3659 = unpack2x16float(_e3636.w);
                    let _e3661 = unpack2x16float(_e3640.x);
                    let _e3663 = unpack2x16float(_e3640.y);
                    let _e3665 = unpack2x16float(_e3640.z);
                    let _e3667 = unpack2x16float(_e3640.w);
                    let _e3669 = unpack2x16float(_e3643.x);
                    let _e3725 = ((((((((((vec3<f32>(_e3645.x, _e3645.y, _e3647.x) * 0.282095f) + (vec3<f32>(_e3647.y, _e3649.x, _e3649.y) * _e3144)) + (vec3<f32>(_e3651.x, _e3651.y, _e3653.x) * _e3145)) + (vec3<f32>(_e3653.y, _e3655.x, _e3655.y) * _e3146)) + (vec3<f32>(_e3657.x, _e3657.y, _e3659.x) * _e3148)) + (vec3<f32>(_e3659.y, _e3661.x, _e3661.y) * _e3150)) + (vec3<f32>(_e3663.x, _e3663.y, _e3665.x) * _e3154)) + (vec3<f32>(_e3665.y, _e3667.x, _e3667.y) * _e3155)) + (vec3<f32>(_e3669.x, _e3669.y, unpack2x16float(_e3643.y).x) * _e3159)) * _e3629);
                    let _e3732 = min((_e3141 + vec3<i32>(0i, 0i, 1i)), _e3160);
                    let _e3741 = (_e3111 + ((_e3732.x + (_e3137.x * (_e3732.y + (_e3137.y * _e3732.z)))) * 4i));
                    let _e3748 = ((((((vec3<f32>(_e3732) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3100) * _e3074) * 2f) - _e3074) - _e3073);
                    let _e3754 = (dot((_e3748 * inverseSqrt(max(dot(_e3748, _e3748), 0.0000000001f))), _e3115) + 1f);
                    let _e3761 = (_e3741 + 3i);
                    let _e3765 = global_6.member[_e3761][1u];
                    let _e3770 = (((_e3189 * _e3143.z) * ((0.25f * (_e3754 * _e3754)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3765).y > 0.5f)));
                    let _e3773 = global_6.member[_e3741];
                    let _e3777 = global_6.member[(_e3741 + 1i)];
                    let _e3781 = global_6.member[(_e3741 + 2i)];
                    let _e3784 = global_6.member[_e3761];
                    let _e3786 = unpack2x16float(_e3773.x);
                    let _e3788 = unpack2x16float(_e3773.y);
                    let _e3790 = unpack2x16float(_e3773.z);
                    let _e3792 = unpack2x16float(_e3773.w);
                    let _e3794 = unpack2x16float(_e3777.x);
                    let _e3796 = unpack2x16float(_e3777.y);
                    let _e3798 = unpack2x16float(_e3777.z);
                    let _e3800 = unpack2x16float(_e3777.w);
                    let _e3802 = unpack2x16float(_e3781.x);
                    let _e3804 = unpack2x16float(_e3781.y);
                    let _e3806 = unpack2x16float(_e3781.z);
                    let _e3808 = unpack2x16float(_e3781.w);
                    let _e3810 = unpack2x16float(_e3784.x);
                    let _e3866 = ((((((((((vec3<f32>(_e3786.x, _e3786.y, _e3788.x) * 0.282095f) + (vec3<f32>(_e3788.y, _e3790.x, _e3790.y) * _e3144)) + (vec3<f32>(_e3792.x, _e3792.y, _e3794.x) * _e3145)) + (vec3<f32>(_e3794.y, _e3796.x, _e3796.y) * _e3146)) + (vec3<f32>(_e3798.x, _e3798.y, _e3800.x) * _e3148)) + (vec3<f32>(_e3800.y, _e3802.x, _e3802.y) * _e3150)) + (vec3<f32>(_e3804.x, _e3804.y, _e3806.x) * _e3154)) + (vec3<f32>(_e3806.y, _e3808.x, _e3808.y) * _e3155)) + (vec3<f32>(_e3810.x, _e3810.y, unpack2x16float(_e3784.y).x) * _e3159)) * _e3770);
                    let _e3873 = min((_e3141 + vec3<i32>(1i, 0i, 1i)), _e3160);
                    let _e3882 = (_e3111 + ((_e3873.x + (_e3137.x * (_e3873.y + (_e3137.y * _e3873.z)))) * 4i));
                    let _e3889 = ((((((vec3<f32>(_e3873) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3100) * _e3074) * 2f) - _e3074) - _e3073);
                    let _e3895 = (dot((_e3889 * inverseSqrt(max(dot(_e3889, _e3889), 0.0000000001f))), _e3115) + 1f);
                    let _e3901 = (_e3882 + 3i);
                    let _e3905 = global_6.member[_e3901][1u];
                    let _e3910 = (((_e3331 * _e3143.z) * ((0.25f * (_e3895 * _e3895)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3905).y > 0.5f)));
                    let _e3913 = global_6.member[_e3882];
                    let _e3917 = global_6.member[(_e3882 + 1i)];
                    let _e3921 = global_6.member[(_e3882 + 2i)];
                    let _e3924 = global_6.member[_e3901];
                    let _e3926 = unpack2x16float(_e3913.x);
                    let _e3928 = unpack2x16float(_e3913.y);
                    let _e3930 = unpack2x16float(_e3913.z);
                    let _e3932 = unpack2x16float(_e3913.w);
                    let _e3934 = unpack2x16float(_e3917.x);
                    let _e3936 = unpack2x16float(_e3917.y);
                    let _e3938 = unpack2x16float(_e3917.z);
                    let _e3940 = unpack2x16float(_e3917.w);
                    let _e3942 = unpack2x16float(_e3921.x);
                    let _e3944 = unpack2x16float(_e3921.y);
                    let _e3946 = unpack2x16float(_e3921.z);
                    let _e3948 = unpack2x16float(_e3921.w);
                    let _e3950 = unpack2x16float(_e3924.x);
                    let _e4006 = ((((((((((vec3<f32>(_e3926.x, _e3926.y, _e3928.x) * 0.282095f) + (vec3<f32>(_e3928.y, _e3930.x, _e3930.y) * _e3144)) + (vec3<f32>(_e3932.x, _e3932.y, _e3934.x) * _e3145)) + (vec3<f32>(_e3934.y, _e3936.x, _e3936.y) * _e3146)) + (vec3<f32>(_e3938.x, _e3938.y, _e3940.x) * _e3148)) + (vec3<f32>(_e3940.y, _e3942.x, _e3942.y) * _e3150)) + (vec3<f32>(_e3944.x, _e3944.y, _e3946.x) * _e3154)) + (vec3<f32>(_e3946.y, _e3948.x, _e3948.y) * _e3155)) + (vec3<f32>(_e3950.x, _e3950.y, unpack2x16float(_e3924.y).x) * _e3159)) * _e3910);
                    let _e4013 = min((_e3141 + vec3<i32>(0i, 1i, 1i)), _e3160);
                    let _e4022 = (_e3111 + ((_e4013.x + (_e3137.x * (_e4013.y + (_e3137.y * _e4013.z)))) * 4i));
                    let _e4029 = ((((((vec3<f32>(_e4013) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3100) * _e3074) * 2f) - _e3074) - _e3073);
                    let _e4035 = (dot((_e4029 * inverseSqrt(max(dot(_e4029, _e4029), 0.0000000001f))), _e3115) + 1f);
                    let _e4041 = (_e4022 + 3i);
                    let _e4045 = global_6.member[_e4041][1u];
                    let _e4050 = (((_e3473 * _e3143.z) * ((0.25f * (_e4035 * _e4035)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4045).y > 0.5f)));
                    let _e4053 = global_6.member[_e4022];
                    let _e4057 = global_6.member[(_e4022 + 1i)];
                    let _e4061 = global_6.member[(_e4022 + 2i)];
                    let _e4064 = global_6.member[_e4041];
                    let _e4066 = unpack2x16float(_e4053.x);
                    let _e4068 = unpack2x16float(_e4053.y);
                    let _e4070 = unpack2x16float(_e4053.z);
                    let _e4072 = unpack2x16float(_e4053.w);
                    let _e4074 = unpack2x16float(_e4057.x);
                    let _e4076 = unpack2x16float(_e4057.y);
                    let _e4078 = unpack2x16float(_e4057.z);
                    let _e4080 = unpack2x16float(_e4057.w);
                    let _e4082 = unpack2x16float(_e4061.x);
                    let _e4084 = unpack2x16float(_e4061.y);
                    let _e4086 = unpack2x16float(_e4061.z);
                    let _e4088 = unpack2x16float(_e4061.w);
                    let _e4090 = unpack2x16float(_e4064.x);
                    let _e4146 = ((((((((((vec3<f32>(_e4066.x, _e4066.y, _e4068.x) * 0.282095f) + (vec3<f32>(_e4068.y, _e4070.x, _e4070.y) * _e3144)) + (vec3<f32>(_e4072.x, _e4072.y, _e4074.x) * _e3145)) + (vec3<f32>(_e4074.y, _e4076.x, _e4076.y) * _e3146)) + (vec3<f32>(_e4078.x, _e4078.y, _e4080.x) * _e3148)) + (vec3<f32>(_e4080.y, _e4082.x, _e4082.y) * _e3150)) + (vec3<f32>(_e4084.x, _e4084.y, _e4086.x) * _e3154)) + (vec3<f32>(_e4086.y, _e4088.x, _e4088.y) * _e3155)) + (vec3<f32>(_e4090.x, _e4090.y, unpack2x16float(_e4064.y).x) * _e3159)) * _e4050);
                    let _e4153 = min((_e3141 + vec3<i32>(1i, 1i, 1i)), _e3160);
                    let _e4162 = (_e3111 + ((_e4153.x + (_e3137.x * (_e4153.y + (_e3137.y * _e4153.z)))) * 4i));
                    let _e4169 = ((((((vec3<f32>(_e4153) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3100) * _e3074) * 2f) - _e3074) - _e3073);
                    let _e4175 = (dot((_e4169 * inverseSqrt(max(dot(_e4169, _e4169), 0.0000000001f))), _e3115) + 1f);
                    let _e4181 = (_e4162 + 3i);
                    let _e4185 = global_6.member[_e4181][1u];
                    let _e4190 = (((_e3614 * _e3143.z) * ((0.25f * (_e4175 * _e4175)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4185).y > 0.5f)));
                    let _e4193 = global_6.member[_e4162];
                    let _e4197 = global_6.member[(_e4162 + 1i)];
                    let _e4201 = global_6.member[(_e4162 + 2i)];
                    let _e4204 = global_6.member[_e4181];
                    let _e4206 = unpack2x16float(_e4193.x);
                    let _e4208 = unpack2x16float(_e4193.y);
                    let _e4210 = unpack2x16float(_e4193.z);
                    let _e4212 = unpack2x16float(_e4193.w);
                    let _e4214 = unpack2x16float(_e4197.x);
                    let _e4216 = unpack2x16float(_e4197.y);
                    let _e4218 = unpack2x16float(_e4197.z);
                    let _e4220 = unpack2x16float(_e4197.w);
                    let _e4222 = unpack2x16float(_e4201.x);
                    let _e4224 = unpack2x16float(_e4201.y);
                    let _e4226 = unpack2x16float(_e4201.z);
                    let _e4228 = unpack2x16float(_e4201.w);
                    let _e4230 = unpack2x16float(_e4204.x);
                    let _e4286 = ((((((((((vec3<f32>(_e4206.x, _e4206.y, _e4208.x) * 0.282095f) + (vec3<f32>(_e4208.y, _e4210.x, _e4210.y) * _e3144)) + (vec3<f32>(_e4212.x, _e4212.y, _e4214.x) * _e3145)) + (vec3<f32>(_e4214.y, _e4216.x, _e4216.y) * _e3146)) + (vec3<f32>(_e4218.x, _e4218.y, _e4220.x) * _e3148)) + (vec3<f32>(_e4220.y, _e4222.x, _e4222.y) * _e3150)) + (vec3<f32>(_e4224.x, _e4224.y, _e4226.x) * _e3154)) + (vec3<f32>(_e4226.y, _e4228.x, _e4228.y) * _e3155)) + (vec3<f32>(_e4230.x, _e4230.y, unpack2x16float(_e4204.y).x) * _e3159)) * _e4190);
                    let _e4291 = (((((((vec4<f32>(_e3301.x, _e3301.y, _e3301.z, _e3205) + vec4<f32>(_e3442.x, _e3442.y, _e3442.z, _e3346)) + vec4<f32>(_e3584.x, _e3584.y, _e3584.z, _e3488)) + vec4<f32>(_e3725.x, _e3725.y, _e3725.z, _e3629)) + vec4<f32>(_e3866.x, _e3866.y, _e3866.z, _e3770)) + vec4<f32>(_e4006.x, _e4006.y, _e4006.z, _e3910)) + vec4<f32>(_e4146.x, _e4146.y, _e4146.z, _e4050)) + vec4<f32>(_e4286.x, _e4286.y, _e4286.z, _e4190));
                    phi_32085_ = _e3036;
                    if (_e4291.w > 0.00001f) {
                        phi_32085_ = mix(_e3036, ((max(_e4291.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e4291.w)) * _e3105.z), vec3(_e3093));
                    }
                    let _e4303 = phi_32085_;
                    phi_32084_ = _e4303;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4305 = phi_32084_;
                    phi_31307_ = _e4305;
                    phi_31306_ = (_e3038 + 1i);
                }
            }
            let _e4308 = local_57;
            phi_31456_ = (_e3025 + ((_e2931 * (_e4308 - _e3019)) * _e2928));
            let _e10617 = local_116;
            phi_31426_ = _e10617;
        }
        let _e4314 = phi_31456_;
        let _e4316 = phi_31426_;
        switch bitcast<i32>(0u) {
            default: {
                let _e4320 = global.member_35[0u];
                if (_e4320 < 0.5f) {
                    phi_31404_ = 1f;
                    phi_31385_ = vec3<f32>(0f, 0f, 0f);
                    phi_31376_ = 1f;
                    phi_31353_ = false;
                    break;
                }
                let _e4322 = i32(_e4320);
                let _e4325 = global.member_35[1u];
                let _e4326 = i32(_e4325);
                let _e4327 = (_e4322 * _e4326);
                let _e4330 = global.member_35[3u];
                let _e4333 = global_3;
                let _e4339 = global.member_35[2u];
                let _e4343 = f32((1i << bitcast<u32>(i32(_e4339))));
                let _e4345 = (vec2<f32>(vec2<i32>(_e4333.xy)) / vec2(_e4343));
                let _e4347 = vec2<i32>(floor(_e4345));
                let _e4349 = (_e4345 - vec2<f32>(_e4347));
                let _e4350 = length(_e2048);
                let _e4353 = fwidth(_e4350);
                phi_31319_ = 0f;
                phi_31316_ = vec3<f32>(0f, 0f, 0f);
                phi_31313_ = 0f;
                phi_31312_ = 0f;
                phi_31311_ = 0i;
                loop {
                    let _e4358 = phi_31319_;
                    let _e4360 = phi_31316_;
                    let _e4362 = phi_31313_;
                    let _e4364 = phi_31312_;
                    let _e4366 = phi_31311_;
                    local_58 = _e4364;
                    local_59 = _e4364;
                    local_60 = _e4362;
                    local_61 = _e4364;
                    local_62 = _e4364;
                    local_63 = _e4364;
                    local_64 = _e4360;
                    local_65 = _e4358;
                    local_66 = _e4364;
                    if (_e4366 < 4i) {
                        let _e4371 = vec2<i32>((_e4366 & 1i), (_e4366 >> bitcast<u32>(1i)));
                        let _e4376 = min((_e4347 + _e4371), vec2<i32>((_e4322 - 1i), (_e4326 - 1i)));
                        let _e4380 = ((_e4376.y * _e4322) + _e4376.x);
                        let _e4383 = global_5.member[_e4380];
                        if (abs((bitcast<f32>((_e4383 & 4294967040u)) - _e4350)) > (((0.01f * _e4350) + 0.01f) + ((1.5f * _e4353) * _e4343))) {
                            phi_32112_ = _e4358;
                            phi_32109_ = _e4360;
                            phi_32100_ = _e4362;
                            phi_32095_ = _e4364;
                            continue;
                        }
                        let _e4391 = mix((vec2<f32>(1f, 1f) - _e4349), _e4349, vec2<f32>(_e4371));
                        let _e4395 = max((_e4391.x * _e4391.y), 0.01f);
                        phi_32114_ = _e4358;
                        phi_32111_ = _e4360;
                        if ((i32((_e4330 + 0.5f)) & 2i) != 0i) {
                            let _e4407 = global_5.member[((2i * _e4327) + _e4380)];
                            let _e4432 = global_5.member[((3i * _e4327) + _e4380)];
                            phi_32114_ = (_e4358 + (_e4395 * bitcast<f32>(_e4432)));
                            phi_32111_ = (_e4360 + ((vec3<f32>(f32((_e4407 & 511u)), f32(((_e4407 >> bitcast<u32>(9i)) & 511u)), f32(((_e4407 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e4407 >> bitcast<u32>(27i))) - 24i)))) * _e4395));
                        }
                        let _e4437 = phi_32114_;
                        let _e4439 = phi_32111_;
                        phi_32112_ = _e4437;
                        phi_32109_ = _e4439;
                        phi_32100_ = (_e4362 + (_e4395 * f32((_e4383 & 255u))));
                        phi_32095_ = (_e4364 + _e4395);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4441 = phi_32112_;
                        let _e4443 = phi_32109_;
                        let _e4445 = phi_32100_;
                        let _e4447 = phi_32095_;
                        phi_31319_ = _e4441;
                        phi_31316_ = _e4443;
                        phi_31313_ = _e4445;
                        phi_31312_ = _e4447;
                        phi_31311_ = (_e4366 + 1i);
                    }
                }
                let _e4450 = local_58;
                if (_e4450 < 0.0001f) {
                    phi_31404_ = 1f;
                    phi_31385_ = vec3<f32>(0f, 0f, 0f);
                    phi_31376_ = 1f;
                    phi_31353_ = false;
                    break;
                }
                let _e4453 = local_59;
                let _e4456 = local_60;
                let _e4459 = local_61;
                let _e4461 = local_62;
                let _e4463 = local_63;
                let _e4466 = local_64;
                let _e4469 = local_65;
                let _e4471 = local_66;
                phi_31404_ = (_e4456 / (255f * _e4453));
                phi_31385_ = (_e4466 / vec3<f32>(_e4459, _e4461, _e4463));
                phi_31376_ = (_e4469 / _e4471);
                phi_31353_ = true;
                break;
            }
        }
        let _e4474 = phi_31404_;
        let _e4476 = phi_31385_;
        let _e4478 = phi_31376_;
        let _e4480 = phi_31353_;
        phi_31469_ = _e4314;
        if _e4480 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4484 = global.member_35[3u];
                    let _e4486 = i32((_e4484 + 0.5f));
                    if ((_e4486 & 1i) != 0i) {
                        phi_31436_ = max(vec3(_e4474), (((((((_e2931 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e4474) + ((_e2931 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e4474) + ((_e2931 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e4474));
                    } else {
                        phi_31436_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e4503 = phi_31436_;
                    let _e4504 = (_e4316 * _e4503);
                    if ((_e4486 & 2i) == 0i) {
                        phi_31437_ = _e4504;
                        break;
                    }
                    let _e4511 = global.member_36[1u];
                    phi_31437_ = mix(_e4504, (_e4476 + (_e4504 * _e4478)), vec3(_e4511));
                    break;
                }
            }
            let _e4515 = phi_31437_;
            phi_31469_ = (_e4314 + ((_e2931 * (_e4515 - _e4316)) * _e2928));
        }
        let _e4521 = phi_31469_;
        let _e4524 = global.member_13[3u];
        phi_31468_ = _e4521;
        if (_e4524 > 0.5f) {
            let _e4527 = global.member_11;
            let _e4532 = global.member_11[3u];
            let _e4534 = global_3;
            let _e4535 = _e4534.xy;
            let _e4537 = global.member_12;
            let _e4542 = global.member_13;
            let _e4545 = clamp(floor((_e4535 * _e4537.xy)), vec2<f32>(0f, 0f), (_e4542.xy - vec2<f32>(1f, 1f)));
            let _e4550 = global.member_12[2u];
            let _e4554 = global.member_12[3u];
            let _e4559 = global.member_13[2u];
            let _e4564 = global.member_13[1u];
            let _e4570 = global.member_13[0u];
            let _e4574 = u32(((((clamp(floor(((log2(max((dot(_e4527.xyz, _e2047) + _e4532), 0.000001f)) * _e4550) + _e4554)), 0f, (_e4559 - 1f)) * _e4564) + _e4545.y) * _e4570) + _e4545.x));
            let _e4581 = global_25.member[(_e4574 >> bitcast<u32>(2i))][(_e4574 & 3u)];
            let _e4582 = (_e4581 & 65535u);
            phi_31470_ = _e4521;
            phi_31466_ = _e4582;
            loop {
                let _e4586 = phi_31470_;
                let _e4588 = phi_31466_;
                local_120 = _e4586;
                if (_e4588 < (_e4582 + (_e4581 >> bitcast<u32>(16i)))) {
                    let _e4591 = (_e4588 / 3u);
                    let _e4598 = global_26.member[(_e4591 >> bitcast<u32>(2i))][(_e4591 & 3u)];
                    let _e4604 = ((_e4598 >> bitcast<u32>(((_e4588 - (_e4591 * 3u)) * 10u))) & 1023u);
                    let _e4607 = global_22.member[_e4604];
                    let _e4609 = (_e4607.xyz - _e2047);
                    let _e4610 = dot(_e4609, _e4609);
                    let _e4612 = (_e4610 * _e4607.w);
                    let _e4615 = clamp((1f - (_e4612 * _e4612)), 0f, 1f);
                    let _e4618 = (_e4609 * inverseSqrt(max(_e4610, 0.00000001f)));
                    let _e4621 = global_23.member[_e4604];
                    let _e4624 = global_24.member[_e4604];
                    let _e4632 = clamp(((dot(-(_e4618), _e4624.xyz) * _e4621.w) + _e4624.w), 0f, 1f);
                    let _e4639 = (_e4621.xyz * ((((_e4615 * _e4615) * _e4632) * _e4632) / max(_e4610, 0.0001f)));
                    phi_31959_ = _e4639;
                    if _e2057 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4643 = global.member_21[2u];
                                let _e4644 = u32(_e4643);
                                if (_e4604 < _e4644) {
                                    let _e4648 = global.member_26[_e4604];
                                    let _e4651 = global.member_15[_e4604];
                                    let _e4660 = (_e4648.z * max((_e4651 * vec4<f32>(_e2047.x, _e2047.y, _e2047.z, 1f)).w, 0f));
                                    let _e4663 = global.member_25[0u];
                                    let _e4669 = global.member_25[1u];
                                    let _e4672 = ((_e2047 + (_e2054 * (_e4660 * _e4663))) + (_e4618 * (_e4660 * _e4669)));
                                    let _e4677 = (_e4651 * vec4<f32>(_e4672.x, _e4672.y, _e4672.z, 1f));
                                    if (_e4677.w <= 0f) {
                                        phi_31896_ = 1f;
                                        break;
                                    }
                                    let _e4682 = (_e4677.xyz / vec3(_e4677.w));
                                    let _e4684 = (_e4682.x < 0f);
                                    phi_15247_ = _e4684;
                                    if !(_e4684) {
                                        phi_15247_ = (_e4682.x > 1f);
                                    }
                                    let _e4688 = phi_15247_;
                                    phi_15254_ = _e4688;
                                    if !(_e4688) {
                                        phi_15254_ = (_e4682.y < 0f);
                                    }
                                    let _e4693 = phi_15254_;
                                    phi_15261_ = _e4693;
                                    if !(_e4693) {
                                        phi_15261_ = (_e4682.y > 1f);
                                    }
                                    let _e4698 = phi_15261_;
                                    phi_15268_ = _e4698;
                                    if !(_e4698) {
                                        phi_15268_ = (_e4682.z > 1f);
                                    }
                                    let _e4703 = phi_15268_;
                                    if _e4703 {
                                        phi_31896_ = 1f;
                                        break;
                                    }
                                    let _e4706 = _e4648.xy;
                                    let _e4708 = global.member_23;
                                    let _e4709 = _e4708.zw;
                                    let _e4712 = global.member_25[3u];
                                    let _e4714 = (_e4706 + (_e4682.xy * _e4709));
                                    let _e4716 = global.member_22;
                                    let _e4717 = _e4716.xy;
                                    let _e4718 = (_e4717 * 0.5f);
                                    let _e4719 = (_e4706 + _e4718);
                                    let _e4721 = ((_e4706 + _e4709) - _e4718);
                                    let _e4726 = vec4<f32>(_e4719.x, _e4719.y, _e4721.x, _e4721.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4730 = global.member_25[2u];
                                            let _e4731 = i32(_e4730);
                                            if (_e4731 > 0i) {
                                                let _e4736 = global.member_10[3u];
                                                let _e4744 = (fract((52.982918f * fract(dot((_e4535 + vec2((5.588238f * _e4736))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_31895_ = vec2<f32>(cos(_e4744), sin(_e4744));
                                                phi_31893_ = 0f;
                                                phi_31892_ = 0f;
                                                phi_31891_ = 0i;
                                                loop {
                                                    let _e4751 = phi_31895_;
                                                    let _e4753 = phi_31893_;
                                                    let _e4755 = phi_31892_;
                                                    let _e4757 = phi_31891_;
                                                    local_67 = _e4755;
                                                    local_68 = _e4753;
                                                    if (_e4757 < _e4731) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4761 = ((f32(_e4757) + 0.5f) * (1f / f32(_e4731)));
                                                        let _e4765 = (1f - (0.5f * _e4761));
                                                        let _e4770 = clamp((_e4714 + ((_e4751 * sqrt(_e4761)) * (_e4717 * _e4712))), _e4726.xy, _e4726.zw);
                                                        let _e4775 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4770.x, _e4770.y, _e4682.z).xy, _e4682.z);
                                                        phi_31895_ = vec2<f32>(((_e4751.x * -0.7373688f) - (_e4751.y * 0.6754903f)), ((_e4751.x * 0.6754903f) + (_e4751.y * -0.7373688f)));
                                                        phi_31893_ = (_e4753 + _e4765);
                                                        phi_31892_ = (_e4755 + (_e4765 * _e4775));
                                                        phi_31891_ = (_e4757 + 1i);
                                                    }
                                                }
                                                let _e4790 = local_67;
                                                let _e4792 = local_68;
                                                phi_31894_ = (_e4790 / _e4792);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4797 = global.member_22[2u];
                                                    let _e4798 = i32(_e4797);
                                                    if (_e4798 <= 0i) {
                                                        let _e4802 = clamp(_e4714, _e4726.xy, _e4726.zw);
                                                        let _e4807 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4802.x, _e4802.y, _e4682.z).xy, _e4682.z);
                                                        phi_31890_ = _e4807;
                                                        break;
                                                    }
                                                    let _e4809 = ((_e4714 / _e4717) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4810 = floor(_e4809);
                                                    let _e4811 = (_e4809 - _e4810);
                                                    let _e4813 = (_e4798 == 1i);
                                                    if _e4813 {
                                                        let _e4814 = (_e4811 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4814);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4814);
                                                        let _e4820 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4811) / _e4820) - vec2<f32>(1f, 1f));
                                                        let _e4824 = local_16[1i];
                                                        local_17[1i] = ((_e4811 / _e4824) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4828 = (_e4811 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4828);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4828);
                                                        let _e4836 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4811 * 2f)) / _e4836) - vec2<f32>(2f, 2f));
                                                        let _e4841 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4811) / _e4841);
                                                        let _e4844 = local_16[2i];
                                                        local_17[2i] = ((_e4811 / _e4844) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4849 = select(3i, 2i, _e4813);
                                                    phi_31883_ = 0f;
                                                    phi_31880_ = 0i;
                                                    loop {
                                                        let _e4851 = phi_31883_;
                                                        let _e4853 = phi_31880_;
                                                        local_69 = _e4851;
                                                        if (_e4853 < _e4849) {
                                                            phi_31889_ = _e4851;
                                                            phi_31886_ = 0i;
                                                            loop {
                                                                let _e4856 = phi_31889_;
                                                                let _e4858 = phi_31886_;
                                                                local_118 = _e4856;
                                                                if (_e4858 < _e4849) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4862 = local_17[_e4858][0u];
                                                                    let _e4865 = local_17[_e4853][1u];
                                                                    let _e4871 = clamp((_e4717 * ((_e4810 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4862, _e4865))), _e4726.xy, _e4726.zw);
                                                                    let _e4874 = local_16[_e4858][0u];
                                                                    let _e4877 = local_16[_e4853][1u];
                                                                    let _e4883 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4871.x, _e4871.y, _e4682.z).xy, _e4682.z);
                                                                    phi_31889_ = (_e4856 + ((_e4874 * _e4877) * _e4883));
                                                                    phi_31886_ = (_e4858 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10661 = local_118;
                                                            phi_31883_ = _e10661;
                                                            phi_31880_ = (_e4853 + 1i);
                                                        }
                                                    }
                                                    let _e4889 = local_69;
                                                    phi_31890_ = (_e4889 * select(0.0069444445f, 0.0625f, _e4813));
                                                    break;
                                                }
                                            }
                                            let _e4892 = phi_31890_;
                                            phi_31894_ = _e4892;
                                            break;
                                        }
                                    }
                                    let _e4894 = phi_31894_;
                                    phi_31896_ = _e4894;
                                    break;
                                }
                                let _e4895 = (_e4604 - _e4644);
                                let _e4898 = global.member_21[3u];
                                if (_e4895 >= u32(_e4898)) {
                                    phi_31896_ = 1f;
                                    break;
                                }
                                let _e4903 = global.member_27[_e4895];
                                let _e4906 = global.member_28[_e4895];
                                let _e4908 = _e4903.xyz;
                                let _e4911 = (_e4903.w * length((_e2047 - _e4908)));
                                let _e4914 = global.member_25[0u];
                                let _e4920 = global.member_25[1u];
                                let _e4924 = (((_e2047 + (_e2054 * (_e4911 * _e4914))) + (_e4618 * (_e4911 * _e4920))) - _e4908);
                                let _e4925 = abs(_e4924);
                                let _e4928 = (_e4925.x >= _e4925.y);
                                phi_15340_ = _e4928;
                                if _e4928 {
                                    phi_15340_ = (_e4925.x >= _e4925.z);
                                }
                                let _e4932 = phi_15340_;
                                if _e4932 {
                                    phi_31862_ = select(1i, 0i, (_e4924.x > 0f));
                                    phi_31860_ = _e4925.x;
                                } else {
                                    let _e4937 = (_e4925.y >= _e4925.z);
                                    if _e4937 {
                                        phi_31863_ = select(3i, 2i, (_e4924.y > 0f));
                                    } else {
                                        phi_31863_ = select(5i, 4i, (_e4924.z > 0f));
                                    }
                                    let _e4945 = phi_31863_;
                                    phi_31862_ = _e4945;
                                    phi_31860_ = select(_e4925.z, _e4925.y, _e4937);
                                }
                                let _e4948 = phi_31862_;
                                let _e4950 = phi_31860_;
                                if (_e4950 <= 0f) {
                                    phi_31896_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4953 = local_18[_e4948];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4956 = local_19[_e4948];
                                let _e4961 = global.member_24[2u];
                                let _e4964 = (vec2<f32>(dot(_e4924, _e4953), dot(_e4924, _e4956)) / vec2((_e4950 * _e4961)));
                                let _e4968 = (_e4906.z + (_e4906.w / _e4950));
                                if (_e4968 > 1f) {
                                    phi_31896_ = 1f;
                                    break;
                                }
                                let _e4983 = global.member_24;
                                let _e4984 = _e4983.xy;
                                let _e4986 = (_e4906.xy + (vec2<f32>(f32((_e4948 - (i32(floor((f32(_e4948) / f32(3i)))) * 3i))), f32((_e4948 / 3i))) * _e4984));
                                let _e4996 = global.member_25[3u];
                                let _e4998 = (_e4986 + (vec2<f32>((0.5f + (0.5f * _e4964.x)), (0.5f - (0.5f * _e4964.y))) * _e4984));
                                let _e5000 = global.member_22;
                                let _e5001 = _e5000.xy;
                                let _e5002 = (_e5001 * 0.5f);
                                let _e5003 = (_e4986 + _e5002);
                                let _e5005 = ((_e4986 + _e4984) - _e5002);
                                let _e5010 = vec4<f32>(_e5003.x, _e5003.y, _e5005.x, _e5005.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e5014 = global.member_25[2u];
                                        let _e5015 = i32(_e5014);
                                        if (_e5015 > 0i) {
                                            let _e5020 = global.member_10[3u];
                                            let _e5028 = (fract((52.982918f * fract(dot((_e4535 + vec2((5.588238f * _e5020))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_31879_ = vec2<f32>(cos(_e5028), sin(_e5028));
                                            phi_31877_ = 0f;
                                            phi_31876_ = 0f;
                                            phi_31875_ = 0i;
                                            loop {
                                                let _e5035 = phi_31879_;
                                                let _e5037 = phi_31877_;
                                                let _e5039 = phi_31876_;
                                                let _e5041 = phi_31875_;
                                                local_70 = _e5039;
                                                local_71 = _e5037;
                                                if (_e5041 < _e5015) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e5045 = ((f32(_e5041) + 0.5f) * (1f / f32(_e5015)));
                                                    let _e5049 = (1f - (0.5f * _e5045));
                                                    let _e5054 = clamp((_e4998 + ((_e5035 * sqrt(_e5045)) * (_e5001 * _e4996))), _e5010.xy, _e5010.zw);
                                                    let _e5059 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5054.x, _e5054.y, _e4968).xy, _e4968);
                                                    phi_31879_ = vec2<f32>(((_e5035.x * -0.7373688f) - (_e5035.y * 0.6754903f)), ((_e5035.x * 0.6754903f) + (_e5035.y * -0.7373688f)));
                                                    phi_31877_ = (_e5037 + _e5049);
                                                    phi_31876_ = (_e5039 + (_e5049 * _e5059));
                                                    phi_31875_ = (_e5041 + 1i);
                                                }
                                            }
                                            let _e5074 = local_70;
                                            let _e5076 = local_71;
                                            phi_31878_ = (_e5074 / _e5076);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e5081 = global.member_22[2u];
                                                let _e5082 = i32(_e5081);
                                                if (_e5082 <= 0i) {
                                                    let _e5086 = clamp(_e4998, _e5010.xy, _e5010.zw);
                                                    let _e5091 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5086.x, _e5086.y, _e4968).xy, _e4968);
                                                    phi_31874_ = _e5091;
                                                    break;
                                                }
                                                let _e5093 = ((_e4998 / _e5001) + vec2<f32>(0.5f, 0.5f));
                                                let _e5094 = floor(_e5093);
                                                let _e5095 = (_e5093 - _e5094);
                                                let _e5097 = (_e5082 == 1i);
                                                if _e5097 {
                                                    let _e5098 = (_e5095 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e5098);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e5098);
                                                    let _e5104 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e5095) / _e5104) - vec2<f32>(1f, 1f));
                                                    let _e5108 = local_14[1i];
                                                    local_15[1i] = ((_e5095 / _e5108) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e5112 = (_e5095 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e5112);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e5112);
                                                    let _e5120 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e5095 * 2f)) / _e5120) - vec2<f32>(2f, 2f));
                                                    let _e5125 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e5095) / _e5125);
                                                    let _e5128 = local_14[2i];
                                                    local_15[2i] = ((_e5095 / _e5128) + vec2<f32>(2f, 2f));
                                                }
                                                let _e5133 = select(3i, 2i, _e5097);
                                                phi_31867_ = 0f;
                                                phi_31864_ = 0i;
                                                loop {
                                                    let _e5135 = phi_31867_;
                                                    let _e5137 = phi_31864_;
                                                    local_72 = _e5135;
                                                    if (_e5137 < _e5133) {
                                                        phi_31873_ = _e5135;
                                                        phi_31870_ = 0i;
                                                        loop {
                                                            let _e5140 = phi_31873_;
                                                            let _e5142 = phi_31870_;
                                                            local_119 = _e5140;
                                                            if (_e5142 < _e5133) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e5146 = local_15[_e5142][0u];
                                                                let _e5149 = local_15[_e5137][1u];
                                                                let _e5155 = clamp((_e5001 * ((_e5094 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5146, _e5149))), _e5010.xy, _e5010.zw);
                                                                let _e5158 = local_14[_e5142][0u];
                                                                let _e5161 = local_14[_e5137][1u];
                                                                let _e5167 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5155.x, _e5155.y, _e4968).xy, _e4968);
                                                                phi_31873_ = (_e5140 + ((_e5158 * _e5161) * _e5167));
                                                                phi_31870_ = (_e5142 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10680 = local_119;
                                                        phi_31867_ = _e10680;
                                                        phi_31864_ = (_e5137 + 1i);
                                                    }
                                                }
                                                let _e5173 = local_72;
                                                phi_31874_ = (_e5173 * select(0.0069444445f, 0.0625f, _e5097));
                                                break;
                                            }
                                        }
                                        let _e5176 = phi_31874_;
                                        phi_31878_ = _e5176;
                                        break;
                                    }
                                }
                                let _e5178 = phi_31878_;
                                phi_31896_ = _e5178;
                                break;
                            }
                        }
                        let _e5180 = phi_31896_;
                        phi_31959_ = (_e4639 * _e5180);
                    }
                    let _e5183 = phi_31959_;
                    let _e5184 = dot(_e2039, _e4618);
                    local_117 = (_e4586 + (((_e2931 * max(_e5184, 0f)) * _e5183) + (_e5183 * ((pow(max(dot(_e2039, normalize((_e4618 + _e2049))), 0f), _e2939) * _e2943) * step(0f, _e5184)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10647 = local_117;
                    phi_31470_ = _e10647;
                    phi_31466_ = (_e4588 + bitcast<u32>(1i));
                }
            }
            let _e10691 = local_120;
            phi_31468_ = _e10691;
        }
        let _e5202 = phi_31468_;
        phi_31472_ = _e2931;
        phi_31467_ = _e5202;
    } else {
        if _e373 {
            phi_29564_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e523.x > 0f) {
                let _e5207 = textureSampleGrad(global_32, global_12, _e521, _e519.xy, _e519.zw);
                phi_29564_ = (_e5207 * _e523.x);
            }
            let _e5210 = phi_29564_;
            phi_29578_ = _e5210;
            if (_e523.y > 0f) {
                let _e5215 = textureSampleGrad(global_32, global_12, _e517, _e515.xy, _e515.zw);
                phi_29578_ = (_e5210 + (_e5215 * _e523.y));
            }
            let _e5219 = phi_29578_;
            phi_29579_ = _e5219;
            if (_e523.z > 0f) {
                let _e5224 = textureSampleGrad(global_32, global_12, _e513, _e511.xy, _e511.zw);
                phi_29579_ = (_e5219 + (_e5224 * _e523.z));
            }
            let _e5228 = phi_29579_;
            phi_29580_ = _e5228;
        } else {
            let _e5229 = textureSample(global_32, global_12, _e369);
            phi_29580_ = _e5229;
        }
        let _e5231 = phi_29580_;
        let _e5234 = global_15.member_4[0u];
        let _e5237 = clamp((_e5234 * _e5231.z), 0f, 1f);
        let _e5240 = global_15.member_4[1u];
        let _e5243 = clamp((_e5240 * _e5231.y), 0.045f, 1f);
        phi_29769_ = _e5243;
        phi_29768_ = _e5237;
        if (_e967 > 0f) {
            phi_29769_ = mix(_e5243, max(_e965.x, 0.045f), _e967);
            phi_29768_ = mix(_e5237, _e965.y, _e967);
        }
        let _e5251 = phi_29769_;
        let _e5253 = phi_29768_;
        switch bitcast<i32>(0u) {
            default: {
                if ((_e2016 + _e2014) <= 0f) {
                    phi_30069_ = _e5251;
                    phi_30068_ = _e5253;
                    phi_30067_ = _e2834;
                    break;
                }
                let _e5262 = mix(1f, 0.2f, ((1f - _e5253) * clamp(((_e5251 - 0.5f) * 2.5f), 0f, 1f)));
                let _e5267 = (_e5251 * mix(1f, _e5262, (0.5f * _e2016)));
                phi_30069_ = clamp(mix(mix(mix(_e5267, min(_e5267, 0.3f), (_e2016 * 0.6f)), 0.03f, _e2012), 0.75f, _e2014), 0.045f, 1f);
                phi_30068_ = mix(mix(_e5253, 0f, _e2012), 0f, _e2014);
                phi_30067_ = ((_e2834 * mix(1f, _e5262, _e2016)) * mix(1f, 0.7f, _e2012));
                break;
            }
        }
        let _e5279 = phi_30069_;
        let _e5281 = phi_30068_;
        let _e5283 = phi_30067_;
        let _e5284 = (_e5279 * _e5279);
        let _e5286 = (_e5283 * (1f - _e5281));
        let _e5288 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e5283, vec3(_e5281));
        let _e5289 = (_e2030 > 0f);
        phi_30097_ = _e2039;
        if _e5289 {
            let _e5290 = dpdx(_e2047);
            let _e5291 = dpdy(_e2047);
            let _e5292 = cross(_e5290, _e5291);
            phi_30098_ = _e2039;
            if (dot(_e5292, _e5292) > 0.00000000000000000001f) {
                phi_30098_ = normalize(((normalize(_e5292) * select(1f, -1f, (dot(_e5292, _e2049) < 0f))) + (_e2039 - _e971)));
            }
            let _e5304 = phi_30098_;
            phi_30097_ = _e5304;
        }
        let _e5306 = phi_30097_;
        let _e5308 = max(dot(_e5306, _e2049), 0.0001f);
        let _e5311 = dot(_e5306, _e2043);
        let _e5312 = clamp(_e5311, 0f, 1f);
        let _e5314 = clamp(dot(_e5306, _e2051), 0f, 1f);
        let _e5316 = clamp(dot(_e2049, _e2051), 0f, 1f);
        phi_30102_ = _e5308;
        phi_30101_ = _e5316;
        if _e5289 {
            phi_30102_ = max(_e5308, 0.5f);
            phi_30101_ = max(_e5316, 0.5f);
        }
        let _e5320 = phi_30102_;
        let _e5322 = phi_30101_;
        let _e5325 = (vec3<f32>(1f, 1f, 1f) - _e5288);
        let _e5327 = (_e5288 + (_e5325 * pow((1f - _e5322), 5f)));
        let _e5328 = (_e5284 * _e5284);
        let _e5330 = (_e5328 - 1f);
        let _e5332 = (((_e5314 * _e5314) * _e5330) + 1f);
        let _e5337 = (1f - _e5328);
        let _e5340 = sqrt((((_e5320 * _e5320) * _e5337) + _e5328));
        let _e5359 = ((((((vec3<f32>(1f, 1f, 1f) - _e5327) * _e5286) * clamp(dot(_e2039, _e2043), 0f, 1f)) + (((_e5327 * ((_e5328 / ((3.1415927f * _e5332) * _e5332)) * (0.5f / max(((_e5312 * _e5340) + (_e5320 * sqrt((((_e5312 * _e5312) * _e5337) + _e5328)))), 0.00001f)))) * 3.1415927f) * _e5312)) * _e2841) * _e2832);
        phi_30232_ = _e5359;
        if _e5289 {
            phi_30232_ = (_e5359 + (((((_e5286 * _e2841) * _e2832) * _e2030) * clamp(-(_e5311), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e2049), _e2043), 0f, 1f), 3f)))));
        }
        let _e5375 = phi_30232_;
        let _e5378 = global.member_29[0u];
        let _e5379 = (_e5378 > 0.5f);
        if _e5379 {
            let _e5384 = textureSample(global_13, global_14, (((vec2<f32>(_e5320, _e5279) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e5387 = global.member_29;
            let _e5394 = ((_e5387.z * _e2039.x) - (_e5387.w * _e2039.z));
            let _e5398 = ((_e5387.w * _e2039.x) + (_e5387.z * _e2039.z));
            let _e5402 = (1.092548f * _e5394);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e2039.y), (0.488603f * _e5398), (0.488603f * _e5394), (_e5402 * _e2039.y), ((1.092548f * _e2039.y) * _e5398), (0.315392f * (((3f * _e5398) * _e5398) - 1f)), (_e5402 * _e5398), (0.546274f * ((_e5394 * _e5394) - (_e2039.y * _e2039.y))));
            phi_30135_ = vec3<f32>(0f, 0f, 0f);
            phi_30134_ = 0i;
            loop {
                let _e5417 = phi_30135_;
                let _e5419 = phi_30134_;
                local_73 = _e5417;
                if (_e5419 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5423 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e5419, 0i)), 0i);
                    let _e5426 = local_13[_e5419];
                    phi_30135_ = (_e5417 + (_e5423.xyz * _e5426));
                    phi_30134_ = (_e5419 + 1i);
                }
            }
            let _e5431 = local_73;
            let _e5435 = global.member_29[1u];
            let _e5438 = reflect(-(_e2049), _e5306);
            let _e5455 = vec2<f32>(((atan2(((_e5387.z * _e5438.x) - (_e5387.w * _e5438.z)), -(((_e5387.w * _e5438.x) + (_e5387.z * _e5438.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5438.y, -1f, 1f)) * 0.31830987f));
            let _e5456 = (_e5279 * 5f);
            let _e5458 = min(i32(_e5456), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5460 = local_11[_e5458];
            let _e5464 = ((_e5455 * vec2<f32>(_e5460.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5465 = floor(_e5464);
            let _e5466 = (_e5464 - _e5465);
            let _e5468 = i32(_e5465.x);
            let _e5470 = i32(_e5465.y);
            phi_30138_ = _e5468;
            if (_e5468 < 0i) {
                phi_30138_ = (_e5468 + _e5460.z);
            }
            let _e5475 = phi_30138_;
            phi_30139_ = _e5475;
            if (_e5475 >= _e5460.z) {
                phi_30139_ = (_e5475 - _e5460.z);
            }
            let _e5480 = phi_30139_;
            let _e5481 = (_e5480 + 1i);
            let _e5483 = select(_e5481, 0i, (_e5481 == _e5460.z));
            let _e5487 = min((_e5470 + 1i), (_e5460.w - 1i));
            let _e5488 = max(_e5470, 0i);
            let _e5489 = _e5460.xy;
            let _e5492 = textureLoad(global_11, (_e5489 + vec2<i32>(_e5480, _e5488)), 0i);
            let _e5496 = textureLoad(global_11, (_e5489 + vec2<i32>(_e5483, _e5488)), 0i);
            let _e5500 = textureLoad(global_11, (_e5489 + vec2<i32>(_e5480, _e5487)), 0i);
            let _e5504 = textureLoad(global_11, (_e5489 + vec2<i32>(_e5483, _e5487)), 0i);
            let _e5507 = vec3(_e5466.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5515 = local_12[(_e5458 + 1i)];
            let _e5519 = ((_e5455 * vec2<f32>(_e5515.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5520 = floor(_e5519);
            let _e5521 = (_e5519 - _e5520);
            let _e5523 = i32(_e5520.x);
            let _e5525 = i32(_e5520.y);
            phi_30145_ = _e5523;
            if (_e5523 < 0i) {
                phi_30145_ = (_e5523 + _e5515.z);
            }
            let _e5530 = phi_30145_;
            phi_30146_ = _e5530;
            if (_e5530 >= _e5515.z) {
                phi_30146_ = (_e5530 - _e5515.z);
            }
            let _e5535 = phi_30146_;
            let _e5536 = (_e5535 + 1i);
            let _e5538 = select(_e5536, 0i, (_e5536 == _e5515.z));
            let _e5542 = min((_e5525 + 1i), (_e5515.w - 1i));
            let _e5543 = max(_e5525, 0i);
            let _e5544 = _e5515.xy;
            let _e5547 = textureLoad(global_11, (_e5544 + vec2<i32>(_e5535, _e5543)), 0i);
            let _e5551 = textureLoad(global_11, (_e5544 + vec2<i32>(_e5538, _e5543)), 0i);
            let _e5555 = textureLoad(global_11, (_e5544 + vec2<i32>(_e5535, _e5542)), 0i);
            let _e5559 = textureLoad(global_11, (_e5544 + vec2<i32>(_e5538, _e5542)), 0i);
            let _e5562 = vec3(_e5521.x);
            phi_30189_ = (max(_e5431, vec3<f32>(0f, 0f, 0f)) * _e5435);
            phi_30177_ = _e5384.xy;
            phi_30153_ = (mix(mix(mix(_e5492.xyz, _e5496.xyz, _e5507), mix(_e5500.xyz, _e5504.xyz, _e5507), vec3(_e5466.y)), mix(mix(_e5547.xyz, _e5551.xyz, _e5562), mix(_e5555.xyz, _e5559.xyz, _e5562), vec3(_e5521.y)), vec3((_e5456 - f32(_e5458)))) * _e5435);
        } else {
            let _e5574 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e5279) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e5587 = global.member_9;
            let _e5588 = _e5587.xyz;
            let _e5590 = global.member_8;
            let _e5591 = _e5590.xyz;
            let _e5599 = global.member_8[3u];
            let _e5600 = (mix(_e5588, _e5591, vec3(((_e2039.y * 0.5f) + 0.5f))) * _e5599);
            phi_30189_ = _e5600;
            phi_30177_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e5574.x * _e5574.x), exp2((-9.28f * _e5320))) * _e5574.x) + _e5574.y)) + _e5574.zw);
            phi_30153_ = mix((mix(_e5588, _e5591, vec3(((reflect(-(_e2049), _e5306).y * 0.5f) + 0.5f))) * _e5599), _e5600, vec3(_e5279));
        }
        let _e5612 = phi_30189_;
        let _e5614 = phi_30177_;
        let _e5616 = phi_30153_;
        phi_6727_ = _e2842;
        if _e2842 {
            let _e5619 = global.member_33[2u];
            phi_6727_ = (_e5619 > 0.5f);
        }
        let _e5622 = phi_6727_;
        phi_30198_ = _e5616;
        if _e5622 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5625 = global.member_31;
                    let _e5626 = _e5625.xyz;
                    let _e5629 = global.member_33[0u];
                    let _e5634 = global.member_31[3u];
                    let _e5643 = global.member_32[1u];
                    let _e5649 = global.member_32[0u];
                    let _e5652 = (((_e5649 * (1f - smoothstep((_e5629 * 0.5f), _e5629, abs((dot(_e5626, _e2047) - _e5634))))) * smoothstep(0.5f, 0.9f, dot(_e2054, _e5626))) * (1f - smoothstep((_e5643 * 0.5f), _e5643, _e5279)));
                    if (_e5652 <= 0f) {
                        phi_30174_ = _e5616;
                        break;
                    }
                    let _e5659 = global.member_32[3u];
                    let _e5661 = (_e2047 + ((_e2039 - (_e5626 * dot(_e2039, _e5626))) * _e5659));
                    let _e5663 = global.member_30;
                    let _e5668 = (_e5663 * vec4<f32>(_e5661.x, _e5661.y, _e5661.z, 1f));
                    let _e5680 = global.member_32[2u];
                    phi_30173_ = 0f;
                    phi_30172_ = vec3<f32>(0f, 0f, 0f);
                    phi_30171_ = 0i;
                    loop {
                        let _e5683 = phi_30173_;
                        let _e5685 = phi_30172_;
                        let _e5687 = phi_30171_;
                        local_74 = _e5685;
                        local_75 = _e5683;
                        if (_e5687 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e5689 = f32(_e5687);
                            let _e5694 = (_e5689 * 2.3999631f);
                            let _e5698 = global.member_33[1u];
                            let _e5703 = ((((vec2<f32>(_e5668.x, -(_e5668.y)) / vec2(_e5668.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e5694) * _e5698), sin(_e5694)) * (sqrt(((_e5689 + 0.5f) * 0.083333336f)) * (_e5680 * _e5279))));
                            let _e5705 = min(_e5703, (vec2<f32>(1f, 1f) - _e5703));
                            let _e5709 = smoothstep(0f, 0.04f, min(_e5705.x, _e5705.y));
                            let _e5711 = textureSampleLevel(global_27, global_12, clamp(_e5703, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e5712 = _e5711.xyz;
                            phi_30173_ = (_e5683 + (_e5711.w * _e5709));
                            phi_30172_ = (_e5685 + ((_e5712 / (vec3<f32>(1f, 1f, 1f) - min(_e5712, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e5709));
                            phi_30171_ = (_e5687 + 1i);
                        }
                    }
                    let _e5723 = local_74;
                    let _e5726 = local_75;
                    phi_30174_ = mix(_e5616, ((_e5723 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e5616 * (1f - (_e5726 * 0.083333336f)))), vec3(_e5652));
                    break;
                }
            }
            let _e5734 = phi_30174_;
            phi_30198_ = _e5734;
        }
        let _e5736 = phi_30198_;
        let _e5741 = ((_e5288 * _e5614.x) + vec3(_e5614.y));
        let _e5743 = ((vec3<f32>(1f, 1f, 1f) - _e5741) * _e5286);
        let _e5748 = (_e5375 + (((_e5743 * _e5612) + (_e5741 * _e5736)) * _e2928));
        let _e5751 = global.member_34[0u];
        let _e5754 = global.member_34[1u];
        phi_31045_ = _e5748;
        phi_30981_ = _e5736;
        phi_30908_ = _e5612;
        if ((_e5751 + _e5754) > 0.5f) {
            if (_e5754 > 0.5f) {
                phi_30239_ = _e5612;
                phi_30238_ = 0i;
                loop {
                    let _e5761 = phi_30239_;
                    let _e5763 = phi_30238_;
                    local_121 = _e5761;
                    if (_e5763 < i32(_e5754)) {
                        let _e5766 = (8i * (i32(_e5751) + _e5763));
                        let _e5770 = global_6.member[(_e5766 + 3i)];
                        let _e5771 = bitcast<vec4<f32>>(_e5770);
                        let _e5774 = global_6.member[_e5766];
                        let _e5775 = bitcast<vec4<f32>>(_e5774);
                        let _e5779 = global_6.member[(_e5766 + 1i)];
                        let _e5780 = bitcast<vec4<f32>>(_e5779);
                        let _e5784 = global_6.member[(_e5766 + 2i)];
                        let _e5785 = bitcast<vec4<f32>>(_e5784);
                        let _e5786 = _e5775.xyz;
                        let _e5790 = _e5780.xyz;
                        let _e5794 = _e5785.xyz;
                        let _e5798 = vec3<f32>((dot(_e5786, _e2047) + _e5775.w), (dot(_e5790, _e2047) + _e5780.w), (dot(_e5794, _e2047) + _e5785.w));
                        let _e5799 = _e5771.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5803 = (_e5799 - abs(_e5798));
                                let _e5808 = min(_e5803.x, min(_e5803.y, _e5803.z));
                                if (_e5808 <= 0f) {
                                    phi_31290_ = 0f;
                                    break;
                                }
                                if (_e5771.w <= 0f) {
                                    phi_31290_ = 1f;
                                    break;
                                }
                                let _e5812 = min((_e5808 / _e5771.w), 1f);
                                phi_31290_ = ((_e5812 * _e5812) * (3f - (2f * _e5812)));
                                break;
                            }
                        }
                        let _e5818 = phi_31290_;
                        if (_e5818 <= 0f) {
                            phi_32022_ = _e5761;
                            continue;
                        }
                        let _e5823 = global_6.member[(_e5766 + 4i)];
                        let _e5825 = bitcast<vec4<f32>>(_e5823).xyz;
                        let _e5829 = global_6.member[(_e5766 + 5i)];
                        let _e5830 = bitcast<vec4<f32>>(_e5829);
                        let _e5835 = global_6.member[(_e5766 + 6i)][0u];
                        let _e5836 = bitcast<i32>(_e5835);
                        let _e5837 = dot(_e5786, _e2039);
                        let _e5838 = dot(_e5790, _e2039);
                        let _e5839 = dot(_e5794, _e2039);
                        let _e5840 = vec3<f32>(_e5837, _e5838, _e5839);
                        let _e5846 = ((_e2047 + (_e2039 * _e5830.x)) + (_e2049 * _e5830.y));
                        let _e5861 = clamp(((((vec3<f32>((dot(_e5786, _e5846) + _e5775.w), (dot(_e5790, _e5846) + _e5780.w), (dot(_e5794, _e5846) + _e5785.w)) + _e5799) / max((_e5799 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5825) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5825 - vec3<f32>(1f, 1f, 1f)));
                        let _e5862 = vec3<i32>(_e5825);
                        let _e5866 = min(vec3<i32>(_e5861), max((_e5862 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5868 = (_e5861 - vec3<f32>(_e5866));
                        let _e5869 = (0.488603f * _e5838);
                        let _e5870 = (0.488603f * _e5839);
                        let _e5871 = (0.488603f * _e5837);
                        let _e5872 = (1.092548f * _e5837);
                        let _e5873 = (_e5872 * _e5838);
                        let _e5875 = ((1.092548f * _e5838) * _e5839);
                        let _e5879 = (0.315392f * (((3f * _e5839) * _e5839) - 1f));
                        let _e5880 = (_e5872 * _e5839);
                        let _e5884 = (0.546274f * ((_e5837 * _e5837) - (_e5838 * _e5838)));
                        let _e5885 = (_e5862 - vec3<i32>(1i, 1i, 1i));
                        let _e5886 = min(_e5866, _e5885);
                        let _e5897 = (_e5836 + ((_e5886.x + (_e5862.x * (_e5886.y + (_e5862.y * _e5886.z)))) * 4i));
                        let _e5898 = (vec3<f32>(1f, 1f, 1f) - _e5868);
                        let _e5905 = ((((((vec3<f32>(_e5886) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5825) * _e5799) * 2f) - _e5799) - _e5798);
                        let _e5911 = (dot((_e5905 * inverseSqrt(max(dot(_e5905, _e5905), 0.0000000001f))), _e5840) + 1f);
                        let _e5914 = (_e5898.x * _e5898.y);
                        let _e5921 = (_e5897 + 3i);
                        let _e5925 = global_6.member[_e5921][1u];
                        let _e5930 = (((_e5914 * _e5898.z) * ((0.25f * (_e5911 * _e5911)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5925).y > 0.5f)));
                        let _e5933 = global_6.member[_e5897];
                        let _e5937 = global_6.member[(_e5897 + 1i)];
                        let _e5941 = global_6.member[(_e5897 + 2i)];
                        let _e5944 = global_6.member[_e5921];
                        let _e5946 = unpack2x16float(_e5933.x);
                        let _e5948 = unpack2x16float(_e5933.y);
                        let _e5950 = unpack2x16float(_e5933.z);
                        let _e5952 = unpack2x16float(_e5933.w);
                        let _e5954 = unpack2x16float(_e5937.x);
                        let _e5956 = unpack2x16float(_e5937.y);
                        let _e5958 = unpack2x16float(_e5937.z);
                        let _e5960 = unpack2x16float(_e5937.w);
                        let _e5962 = unpack2x16float(_e5941.x);
                        let _e5964 = unpack2x16float(_e5941.y);
                        let _e5966 = unpack2x16float(_e5941.z);
                        let _e5968 = unpack2x16float(_e5941.w);
                        let _e5970 = unpack2x16float(_e5944.x);
                        let _e6026 = ((((((((((vec3<f32>(_e5946.x, _e5946.y, _e5948.x) * 0.282095f) + (vec3<f32>(_e5948.y, _e5950.x, _e5950.y) * _e5869)) + (vec3<f32>(_e5952.x, _e5952.y, _e5954.x) * _e5870)) + (vec3<f32>(_e5954.y, _e5956.x, _e5956.y) * _e5871)) + (vec3<f32>(_e5958.x, _e5958.y, _e5960.x) * _e5873)) + (vec3<f32>(_e5960.y, _e5962.x, _e5962.y) * _e5875)) + (vec3<f32>(_e5964.x, _e5964.y, _e5966.x) * _e5879)) + (vec3<f32>(_e5966.y, _e5968.x, _e5968.y) * _e5880)) + (vec3<f32>(_e5970.x, _e5970.y, unpack2x16float(_e5944.y).x) * _e5884)) * _e5930);
                        let _e6032 = min((_e5866 + vec3<i32>(1i, 0i, 0i)), _e5885);
                        let _e6041 = (_e5836 + ((_e6032.x + (_e5862.x * (_e6032.y + (_e5862.y * _e6032.z)))) * 4i));
                        let _e6048 = ((((((vec3<f32>(_e6032) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5825) * _e5799) * 2f) - _e5799) - _e5798);
                        let _e6054 = (dot((_e6048 * inverseSqrt(max(dot(_e6048, _e6048), 0.0000000001f))), _e5840) + 1f);
                        let _e6056 = (_e5868.x * _e5898.y);
                        let _e6062 = (_e6041 + 3i);
                        let _e6066 = global_6.member[_e6062][1u];
                        let _e6071 = (((_e6056 * _e5898.z) * ((0.25f * (_e6054 * _e6054)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6066).y > 0.5f)));
                        let _e6074 = global_6.member[_e6041];
                        let _e6078 = global_6.member[(_e6041 + 1i)];
                        let _e6082 = global_6.member[(_e6041 + 2i)];
                        let _e6085 = global_6.member[_e6062];
                        let _e6087 = unpack2x16float(_e6074.x);
                        let _e6089 = unpack2x16float(_e6074.y);
                        let _e6091 = unpack2x16float(_e6074.z);
                        let _e6093 = unpack2x16float(_e6074.w);
                        let _e6095 = unpack2x16float(_e6078.x);
                        let _e6097 = unpack2x16float(_e6078.y);
                        let _e6099 = unpack2x16float(_e6078.z);
                        let _e6101 = unpack2x16float(_e6078.w);
                        let _e6103 = unpack2x16float(_e6082.x);
                        let _e6105 = unpack2x16float(_e6082.y);
                        let _e6107 = unpack2x16float(_e6082.z);
                        let _e6109 = unpack2x16float(_e6082.w);
                        let _e6111 = unpack2x16float(_e6085.x);
                        let _e6167 = ((((((((((vec3<f32>(_e6087.x, _e6087.y, _e6089.x) * 0.282095f) + (vec3<f32>(_e6089.y, _e6091.x, _e6091.y) * _e5869)) + (vec3<f32>(_e6093.x, _e6093.y, _e6095.x) * _e5870)) + (vec3<f32>(_e6095.y, _e6097.x, _e6097.y) * _e5871)) + (vec3<f32>(_e6099.x, _e6099.y, _e6101.x) * _e5873)) + (vec3<f32>(_e6101.y, _e6103.x, _e6103.y) * _e5875)) + (vec3<f32>(_e6105.x, _e6105.y, _e6107.x) * _e5879)) + (vec3<f32>(_e6107.y, _e6109.x, _e6109.y) * _e5880)) + (vec3<f32>(_e6111.x, _e6111.y, unpack2x16float(_e6085.y).x) * _e5884)) * _e6071);
                        let _e6174 = min((_e5866 + vec3<i32>(0i, 1i, 0i)), _e5885);
                        let _e6183 = (_e5836 + ((_e6174.x + (_e5862.x * (_e6174.y + (_e5862.y * _e6174.z)))) * 4i));
                        let _e6190 = ((((((vec3<f32>(_e6174) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5825) * _e5799) * 2f) - _e5799) - _e5798);
                        let _e6196 = (dot((_e6190 * inverseSqrt(max(dot(_e6190, _e6190), 0.0000000001f))), _e5840) + 1f);
                        let _e6198 = (_e5898.x * _e5868.y);
                        let _e6204 = (_e6183 + 3i);
                        let _e6208 = global_6.member[_e6204][1u];
                        let _e6213 = (((_e6198 * _e5898.z) * ((0.25f * (_e6196 * _e6196)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6208).y > 0.5f)));
                        let _e6216 = global_6.member[_e6183];
                        let _e6220 = global_6.member[(_e6183 + 1i)];
                        let _e6224 = global_6.member[(_e6183 + 2i)];
                        let _e6227 = global_6.member[_e6204];
                        let _e6229 = unpack2x16float(_e6216.x);
                        let _e6231 = unpack2x16float(_e6216.y);
                        let _e6233 = unpack2x16float(_e6216.z);
                        let _e6235 = unpack2x16float(_e6216.w);
                        let _e6237 = unpack2x16float(_e6220.x);
                        let _e6239 = unpack2x16float(_e6220.y);
                        let _e6241 = unpack2x16float(_e6220.z);
                        let _e6243 = unpack2x16float(_e6220.w);
                        let _e6245 = unpack2x16float(_e6224.x);
                        let _e6247 = unpack2x16float(_e6224.y);
                        let _e6249 = unpack2x16float(_e6224.z);
                        let _e6251 = unpack2x16float(_e6224.w);
                        let _e6253 = unpack2x16float(_e6227.x);
                        let _e6309 = ((((((((((vec3<f32>(_e6229.x, _e6229.y, _e6231.x) * 0.282095f) + (vec3<f32>(_e6231.y, _e6233.x, _e6233.y) * _e5869)) + (vec3<f32>(_e6235.x, _e6235.y, _e6237.x) * _e5870)) + (vec3<f32>(_e6237.y, _e6239.x, _e6239.y) * _e5871)) + (vec3<f32>(_e6241.x, _e6241.y, _e6243.x) * _e5873)) + (vec3<f32>(_e6243.y, _e6245.x, _e6245.y) * _e5875)) + (vec3<f32>(_e6247.x, _e6247.y, _e6249.x) * _e5879)) + (vec3<f32>(_e6249.y, _e6251.x, _e6251.y) * _e5880)) + (vec3<f32>(_e6253.x, _e6253.y, unpack2x16float(_e6227.y).x) * _e5884)) * _e6213);
                        let _e6316 = min((_e5866 + vec3<i32>(1i, 1i, 0i)), _e5885);
                        let _e6325 = (_e5836 + ((_e6316.x + (_e5862.x * (_e6316.y + (_e5862.y * _e6316.z)))) * 4i));
                        let _e6332 = ((((((vec3<f32>(_e6316) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5825) * _e5799) * 2f) - _e5799) - _e5798);
                        let _e6338 = (dot((_e6332 * inverseSqrt(max(dot(_e6332, _e6332), 0.0000000001f))), _e5840) + 1f);
                        let _e6339 = (_e5868.x * _e5868.y);
                        let _e6345 = (_e6325 + 3i);
                        let _e6349 = global_6.member[_e6345][1u];
                        let _e6354 = (((_e6339 * _e5898.z) * ((0.25f * (_e6338 * _e6338)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6349).y > 0.5f)));
                        let _e6357 = global_6.member[_e6325];
                        let _e6361 = global_6.member[(_e6325 + 1i)];
                        let _e6365 = global_6.member[(_e6325 + 2i)];
                        let _e6368 = global_6.member[_e6345];
                        let _e6370 = unpack2x16float(_e6357.x);
                        let _e6372 = unpack2x16float(_e6357.y);
                        let _e6374 = unpack2x16float(_e6357.z);
                        let _e6376 = unpack2x16float(_e6357.w);
                        let _e6378 = unpack2x16float(_e6361.x);
                        let _e6380 = unpack2x16float(_e6361.y);
                        let _e6382 = unpack2x16float(_e6361.z);
                        let _e6384 = unpack2x16float(_e6361.w);
                        let _e6386 = unpack2x16float(_e6365.x);
                        let _e6388 = unpack2x16float(_e6365.y);
                        let _e6390 = unpack2x16float(_e6365.z);
                        let _e6392 = unpack2x16float(_e6365.w);
                        let _e6394 = unpack2x16float(_e6368.x);
                        let _e6450 = ((((((((((vec3<f32>(_e6370.x, _e6370.y, _e6372.x) * 0.282095f) + (vec3<f32>(_e6372.y, _e6374.x, _e6374.y) * _e5869)) + (vec3<f32>(_e6376.x, _e6376.y, _e6378.x) * _e5870)) + (vec3<f32>(_e6378.y, _e6380.x, _e6380.y) * _e5871)) + (vec3<f32>(_e6382.x, _e6382.y, _e6384.x) * _e5873)) + (vec3<f32>(_e6384.y, _e6386.x, _e6386.y) * _e5875)) + (vec3<f32>(_e6388.x, _e6388.y, _e6390.x) * _e5879)) + (vec3<f32>(_e6390.y, _e6392.x, _e6392.y) * _e5880)) + (vec3<f32>(_e6394.x, _e6394.y, unpack2x16float(_e6368.y).x) * _e5884)) * _e6354);
                        let _e6457 = min((_e5866 + vec3<i32>(0i, 0i, 1i)), _e5885);
                        let _e6466 = (_e5836 + ((_e6457.x + (_e5862.x * (_e6457.y + (_e5862.y * _e6457.z)))) * 4i));
                        let _e6473 = ((((((vec3<f32>(_e6457) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5825) * _e5799) * 2f) - _e5799) - _e5798);
                        let _e6479 = (dot((_e6473 * inverseSqrt(max(dot(_e6473, _e6473), 0.0000000001f))), _e5840) + 1f);
                        let _e6486 = (_e6466 + 3i);
                        let _e6490 = global_6.member[_e6486][1u];
                        let _e6495 = (((_e5914 * _e5868.z) * ((0.25f * (_e6479 * _e6479)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6490).y > 0.5f)));
                        let _e6498 = global_6.member[_e6466];
                        let _e6502 = global_6.member[(_e6466 + 1i)];
                        let _e6506 = global_6.member[(_e6466 + 2i)];
                        let _e6509 = global_6.member[_e6486];
                        let _e6511 = unpack2x16float(_e6498.x);
                        let _e6513 = unpack2x16float(_e6498.y);
                        let _e6515 = unpack2x16float(_e6498.z);
                        let _e6517 = unpack2x16float(_e6498.w);
                        let _e6519 = unpack2x16float(_e6502.x);
                        let _e6521 = unpack2x16float(_e6502.y);
                        let _e6523 = unpack2x16float(_e6502.z);
                        let _e6525 = unpack2x16float(_e6502.w);
                        let _e6527 = unpack2x16float(_e6506.x);
                        let _e6529 = unpack2x16float(_e6506.y);
                        let _e6531 = unpack2x16float(_e6506.z);
                        let _e6533 = unpack2x16float(_e6506.w);
                        let _e6535 = unpack2x16float(_e6509.x);
                        let _e6591 = ((((((((((vec3<f32>(_e6511.x, _e6511.y, _e6513.x) * 0.282095f) + (vec3<f32>(_e6513.y, _e6515.x, _e6515.y) * _e5869)) + (vec3<f32>(_e6517.x, _e6517.y, _e6519.x) * _e5870)) + (vec3<f32>(_e6519.y, _e6521.x, _e6521.y) * _e5871)) + (vec3<f32>(_e6523.x, _e6523.y, _e6525.x) * _e5873)) + (vec3<f32>(_e6525.y, _e6527.x, _e6527.y) * _e5875)) + (vec3<f32>(_e6529.x, _e6529.y, _e6531.x) * _e5879)) + (vec3<f32>(_e6531.y, _e6533.x, _e6533.y) * _e5880)) + (vec3<f32>(_e6535.x, _e6535.y, unpack2x16float(_e6509.y).x) * _e5884)) * _e6495);
                        let _e6598 = min((_e5866 + vec3<i32>(1i, 0i, 1i)), _e5885);
                        let _e6607 = (_e5836 + ((_e6598.x + (_e5862.x * (_e6598.y + (_e5862.y * _e6598.z)))) * 4i));
                        let _e6614 = ((((((vec3<f32>(_e6598) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5825) * _e5799) * 2f) - _e5799) - _e5798);
                        let _e6620 = (dot((_e6614 * inverseSqrt(max(dot(_e6614, _e6614), 0.0000000001f))), _e5840) + 1f);
                        let _e6626 = (_e6607 + 3i);
                        let _e6630 = global_6.member[_e6626][1u];
                        let _e6635 = (((_e6056 * _e5868.z) * ((0.25f * (_e6620 * _e6620)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6630).y > 0.5f)));
                        let _e6638 = global_6.member[_e6607];
                        let _e6642 = global_6.member[(_e6607 + 1i)];
                        let _e6646 = global_6.member[(_e6607 + 2i)];
                        let _e6649 = global_6.member[_e6626];
                        let _e6651 = unpack2x16float(_e6638.x);
                        let _e6653 = unpack2x16float(_e6638.y);
                        let _e6655 = unpack2x16float(_e6638.z);
                        let _e6657 = unpack2x16float(_e6638.w);
                        let _e6659 = unpack2x16float(_e6642.x);
                        let _e6661 = unpack2x16float(_e6642.y);
                        let _e6663 = unpack2x16float(_e6642.z);
                        let _e6665 = unpack2x16float(_e6642.w);
                        let _e6667 = unpack2x16float(_e6646.x);
                        let _e6669 = unpack2x16float(_e6646.y);
                        let _e6671 = unpack2x16float(_e6646.z);
                        let _e6673 = unpack2x16float(_e6646.w);
                        let _e6675 = unpack2x16float(_e6649.x);
                        let _e6731 = ((((((((((vec3<f32>(_e6651.x, _e6651.y, _e6653.x) * 0.282095f) + (vec3<f32>(_e6653.y, _e6655.x, _e6655.y) * _e5869)) + (vec3<f32>(_e6657.x, _e6657.y, _e6659.x) * _e5870)) + (vec3<f32>(_e6659.y, _e6661.x, _e6661.y) * _e5871)) + (vec3<f32>(_e6663.x, _e6663.y, _e6665.x) * _e5873)) + (vec3<f32>(_e6665.y, _e6667.x, _e6667.y) * _e5875)) + (vec3<f32>(_e6669.x, _e6669.y, _e6671.x) * _e5879)) + (vec3<f32>(_e6671.y, _e6673.x, _e6673.y) * _e5880)) + (vec3<f32>(_e6675.x, _e6675.y, unpack2x16float(_e6649.y).x) * _e5884)) * _e6635);
                        let _e6738 = min((_e5866 + vec3<i32>(0i, 1i, 1i)), _e5885);
                        let _e6747 = (_e5836 + ((_e6738.x + (_e5862.x * (_e6738.y + (_e5862.y * _e6738.z)))) * 4i));
                        let _e6754 = ((((((vec3<f32>(_e6738) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5825) * _e5799) * 2f) - _e5799) - _e5798);
                        let _e6760 = (dot((_e6754 * inverseSqrt(max(dot(_e6754, _e6754), 0.0000000001f))), _e5840) + 1f);
                        let _e6766 = (_e6747 + 3i);
                        let _e6770 = global_6.member[_e6766][1u];
                        let _e6775 = (((_e6198 * _e5868.z) * ((0.25f * (_e6760 * _e6760)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6770).y > 0.5f)));
                        let _e6778 = global_6.member[_e6747];
                        let _e6782 = global_6.member[(_e6747 + 1i)];
                        let _e6786 = global_6.member[(_e6747 + 2i)];
                        let _e6789 = global_6.member[_e6766];
                        let _e6791 = unpack2x16float(_e6778.x);
                        let _e6793 = unpack2x16float(_e6778.y);
                        let _e6795 = unpack2x16float(_e6778.z);
                        let _e6797 = unpack2x16float(_e6778.w);
                        let _e6799 = unpack2x16float(_e6782.x);
                        let _e6801 = unpack2x16float(_e6782.y);
                        let _e6803 = unpack2x16float(_e6782.z);
                        let _e6805 = unpack2x16float(_e6782.w);
                        let _e6807 = unpack2x16float(_e6786.x);
                        let _e6809 = unpack2x16float(_e6786.y);
                        let _e6811 = unpack2x16float(_e6786.z);
                        let _e6813 = unpack2x16float(_e6786.w);
                        let _e6815 = unpack2x16float(_e6789.x);
                        let _e6871 = ((((((((((vec3<f32>(_e6791.x, _e6791.y, _e6793.x) * 0.282095f) + (vec3<f32>(_e6793.y, _e6795.x, _e6795.y) * _e5869)) + (vec3<f32>(_e6797.x, _e6797.y, _e6799.x) * _e5870)) + (vec3<f32>(_e6799.y, _e6801.x, _e6801.y) * _e5871)) + (vec3<f32>(_e6803.x, _e6803.y, _e6805.x) * _e5873)) + (vec3<f32>(_e6805.y, _e6807.x, _e6807.y) * _e5875)) + (vec3<f32>(_e6809.x, _e6809.y, _e6811.x) * _e5879)) + (vec3<f32>(_e6811.y, _e6813.x, _e6813.y) * _e5880)) + (vec3<f32>(_e6815.x, _e6815.y, unpack2x16float(_e6789.y).x) * _e5884)) * _e6775);
                        let _e6878 = min((_e5866 + vec3<i32>(1i, 1i, 1i)), _e5885);
                        let _e6887 = (_e5836 + ((_e6878.x + (_e5862.x * (_e6878.y + (_e5862.y * _e6878.z)))) * 4i));
                        let _e6894 = ((((((vec3<f32>(_e6878) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5825) * _e5799) * 2f) - _e5799) - _e5798);
                        let _e6900 = (dot((_e6894 * inverseSqrt(max(dot(_e6894, _e6894), 0.0000000001f))), _e5840) + 1f);
                        let _e6906 = (_e6887 + 3i);
                        let _e6910 = global_6.member[_e6906][1u];
                        let _e6915 = (((_e6339 * _e5868.z) * ((0.25f * (_e6900 * _e6900)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6910).y > 0.5f)));
                        let _e6918 = global_6.member[_e6887];
                        let _e6922 = global_6.member[(_e6887 + 1i)];
                        let _e6926 = global_6.member[(_e6887 + 2i)];
                        let _e6929 = global_6.member[_e6906];
                        let _e6931 = unpack2x16float(_e6918.x);
                        let _e6933 = unpack2x16float(_e6918.y);
                        let _e6935 = unpack2x16float(_e6918.z);
                        let _e6937 = unpack2x16float(_e6918.w);
                        let _e6939 = unpack2x16float(_e6922.x);
                        let _e6941 = unpack2x16float(_e6922.y);
                        let _e6943 = unpack2x16float(_e6922.z);
                        let _e6945 = unpack2x16float(_e6922.w);
                        let _e6947 = unpack2x16float(_e6926.x);
                        let _e6949 = unpack2x16float(_e6926.y);
                        let _e6951 = unpack2x16float(_e6926.z);
                        let _e6953 = unpack2x16float(_e6926.w);
                        let _e6955 = unpack2x16float(_e6929.x);
                        let _e7011 = ((((((((((vec3<f32>(_e6931.x, _e6931.y, _e6933.x) * 0.282095f) + (vec3<f32>(_e6933.y, _e6935.x, _e6935.y) * _e5869)) + (vec3<f32>(_e6937.x, _e6937.y, _e6939.x) * _e5870)) + (vec3<f32>(_e6939.y, _e6941.x, _e6941.y) * _e5871)) + (vec3<f32>(_e6943.x, _e6943.y, _e6945.x) * _e5873)) + (vec3<f32>(_e6945.y, _e6947.x, _e6947.y) * _e5875)) + (vec3<f32>(_e6949.x, _e6949.y, _e6951.x) * _e5879)) + (vec3<f32>(_e6951.y, _e6953.x, _e6953.y) * _e5880)) + (vec3<f32>(_e6955.x, _e6955.y, unpack2x16float(_e6929.y).x) * _e5884)) * _e6915);
                        let _e7016 = (((((((vec4<f32>(_e6026.x, _e6026.y, _e6026.z, _e5930) + vec4<f32>(_e6167.x, _e6167.y, _e6167.z, _e6071)) + vec4<f32>(_e6309.x, _e6309.y, _e6309.z, _e6213)) + vec4<f32>(_e6450.x, _e6450.y, _e6450.z, _e6354)) + vec4<f32>(_e6591.x, _e6591.y, _e6591.z, _e6495)) + vec4<f32>(_e6731.x, _e6731.y, _e6731.z, _e6635)) + vec4<f32>(_e6871.x, _e6871.y, _e6871.z, _e6775)) + vec4<f32>(_e7011.x, _e7011.y, _e7011.z, _e6915));
                        phi_32023_ = _e5761;
                        if (_e7016.w > 0.00001f) {
                            phi_32023_ = mix(_e5761, ((max(_e7016.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7016.w)) * _e5830.z), vec3(_e5818));
                        }
                        let _e7028 = phi_32023_;
                        phi_32022_ = _e7028;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7030 = phi_32022_;
                        phi_30239_ = _e7030;
                        phi_30238_ = (_e5763 + 1i);
                    }
                }
                let _e10731 = local_121;
                phi_30240_ = _e10731;
            } else {
                phi_30240_ = _e5612;
            }
            let _e7033 = phi_30240_;
            phi_30468_ = _e5736;
            if (_e5751 > 0.5f) {
                if _e5379 {
                    let _e7036 = reflect(-(_e2049), _e5306);
                    let _e7038 = global.member_29;
                    let _e7057 = vec2<f32>(((atan2(((_e7038.z * _e7036.x) - (_e7038.w * _e7036.z)), -(((_e7038.w * _e7036.x) + (_e7038.z * _e7036.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e7036.y, -1f, 1f)) * 0.31830987f));
                    let _e7058 = (_e5279 * 5f);
                    let _e7060 = min(i32(_e7058), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7062 = local_9[_e7060];
                    let _e7066 = ((_e7057 * vec2<f32>(_e7062.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7067 = floor(_e7066);
                    let _e7068 = (_e7066 - _e7067);
                    let _e7070 = i32(_e7067.x);
                    let _e7072 = i32(_e7067.y);
                    phi_30263_ = _e7070;
                    if (_e7070 < 0i) {
                        phi_30263_ = (_e7070 + _e7062.z);
                    }
                    let _e7077 = phi_30263_;
                    phi_30264_ = _e7077;
                    if (_e7077 >= _e7062.z) {
                        phi_30264_ = (_e7077 - _e7062.z);
                    }
                    let _e7082 = phi_30264_;
                    let _e7083 = (_e7082 + 1i);
                    let _e7085 = select(_e7083, 0i, (_e7083 == _e7062.z));
                    let _e7089 = min((_e7072 + 1i), (_e7062.w - 1i));
                    let _e7090 = max(_e7072, 0i);
                    let _e7091 = _e7062.xy;
                    let _e7094 = textureLoad(global_11, (_e7091 + vec2<i32>(_e7082, _e7090)), 0i);
                    let _e7098 = textureLoad(global_11, (_e7091 + vec2<i32>(_e7085, _e7090)), 0i);
                    let _e7102 = textureLoad(global_11, (_e7091 + vec2<i32>(_e7082, _e7089)), 0i);
                    let _e7106 = textureLoad(global_11, (_e7091 + vec2<i32>(_e7085, _e7089)), 0i);
                    let _e7109 = vec3(_e7068.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7117 = local_10[(_e7060 + 1i)];
                    let _e7121 = ((_e7057 * vec2<f32>(_e7117.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7122 = floor(_e7121);
                    let _e7123 = (_e7121 - _e7122);
                    let _e7125 = i32(_e7122.x);
                    let _e7127 = i32(_e7122.y);
                    phi_30270_ = _e7125;
                    if (_e7125 < 0i) {
                        phi_30270_ = (_e7125 + _e7117.z);
                    }
                    let _e7132 = phi_30270_;
                    phi_30271_ = _e7132;
                    if (_e7132 >= _e7117.z) {
                        phi_30271_ = (_e7132 - _e7117.z);
                    }
                    let _e7137 = phi_30271_;
                    let _e7138 = (_e7137 + 1i);
                    let _e7140 = select(_e7138, 0i, (_e7138 == _e7117.z));
                    let _e7144 = min((_e7127 + 1i), (_e7117.w - 1i));
                    let _e7145 = max(_e7127, 0i);
                    let _e7146 = _e7117.xy;
                    let _e7149 = textureLoad(global_11, (_e7146 + vec2<i32>(_e7137, _e7145)), 0i);
                    let _e7153 = textureLoad(global_11, (_e7146 + vec2<i32>(_e7140, _e7145)), 0i);
                    let _e7157 = textureLoad(global_11, (_e7146 + vec2<i32>(_e7137, _e7144)), 0i);
                    let _e7161 = textureLoad(global_11, (_e7146 + vec2<i32>(_e7140, _e7144)), 0i);
                    let _e7164 = vec3(_e7123.x);
                    let _e7176 = global.member_29[1u];
                    phi_30277_ = (mix(mix(mix(_e7094.xyz, _e7098.xyz, _e7109), mix(_e7102.xyz, _e7106.xyz, _e7109), vec3(_e7068.y)), mix(mix(_e7149.xyz, _e7153.xyz, _e7164), mix(_e7157.xyz, _e7161.xyz, _e7164), vec3(_e7123.y)), vec3((_e7058 - f32(_e7060)))) * _e7176);
                } else {
                    let _e7181 = global.member_9;
                    let _e7184 = global.member_8;
                    let _e7193 = global.member_8[3u];
                    phi_30277_ = mix((mix(_e7181.xyz, _e7184.xyz, vec3(((reflect(-(_e2049), _e5306).y * 0.5f) + 0.5f))) * _e7193), _e5612, vec3(_e5279));
                }
                let _e7198 = phi_30277_;
                let _e7200 = reflect(-(_e2049), _e5306);
                phi_30359_ = vec3<f32>(0f, 0f, 0f);
                phi_30293_ = 0f;
                phi_30292_ = 0i;
                loop {
                    let _e7203 = phi_30359_;
                    let _e7205 = phi_30293_;
                    let _e7207 = phi_30292_;
                    local_76 = _e7205;
                    local_77 = _e7203;
                    if (_e7207 < i32(_e5751)) {
                        if (_e7205 > 0.999f) {
                            break;
                        }
                        let _e7210 = (_e7207 * 8i);
                        let _e7213 = global_6.member[_e7210];
                        let _e7214 = bitcast<vec4<f32>>(_e7213);
                        let _e7218 = global_6.member[(_e7210 + 1i)];
                        let _e7219 = bitcast<vec4<f32>>(_e7218);
                        let _e7223 = global_6.member[(_e7210 + 2i)];
                        let _e7224 = bitcast<vec4<f32>>(_e7223);
                        let _e7225 = _e7214.xyz;
                        let _e7229 = _e7219.xyz;
                        let _e7233 = _e7224.xyz;
                        let _e7237 = vec3<f32>((dot(_e7225, _e2047) + _e7214.w), (dot(_e7229, _e2047) + _e7219.w), (dot(_e7233, _e2047) + _e7224.w));
                        let _e7241 = global_6.member[(_e7210 + 3i)];
                        let _e7242 = bitcast<vec4<f32>>(_e7241);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7247 = (_e7242.xyz - abs(_e7237));
                                let _e7252 = min(_e7247.x, min(_e7247.y, _e7247.z));
                                if (_e7252 <= 0f) {
                                    phi_30294_ = 0f;
                                    break;
                                }
                                if (_e7242.w <= 0f) {
                                    phi_30294_ = 1f;
                                    break;
                                }
                                let _e7256 = min((_e7252 / _e7242.w), 1f);
                                phi_30294_ = ((_e7256 * _e7256) * (3f - (2f * _e7256)));
                                break;
                            }
                        }
                        let _e7262 = phi_30294_;
                        if (_e7262 <= 0f) {
                            phi_32037_ = _e7203;
                            phi_32036_ = _e7205;
                            continue;
                        }
                        let _e7267 = global_6.member[(_e7210 + 4i)];
                        let _e7268 = bitcast<vec4<f32>>(_e7267);
                        let _e7272 = global_6.member[(_e7210 + 5i)];
                        let _e7273 = bitcast<vec4<f32>>(_e7272);
                        let _e7277 = vec3<f32>(dot(_e7225, _e7200), dot(_e7229, _e7200), dot(_e7233, _e7200));
                        if (_e7268.w > 0.5f) {
                            let _e7280 = _e7268.xyz;
                            let _e7282 = -(_e7280);
                            let _e7283 = clamp(_e7237, _e7282, _e7280);
                            let _e7287 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7277));
                            let _e7291 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7282, _e7280, step(vec3<f32>(0f, 0f, 0f), _e7277)) - _e7283) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7277, _e7287)), _e7287);
                            let _e7300 = ((_e7283 + (_e7277 * max(min(_e7291.x, min(_e7291.y, _e7291.z)), 0f))) - _e7273.xyz);
                            if (dot(_e7300, _e7300) > 0.000000000001f) {
                                phi_30295_ = normalize(_e7300);
                            } else {
                                phi_30295_ = _e7277;
                            }
                            let _e7305 = phi_30295_;
                            phi_30296_ = _e7305;
                        } else {
                            phi_30296_ = _e7277;
                        }
                        let _e7307 = phi_30296_;
                        let _e7312 = global_6.member[(_e7210 + 6i)][0u];
                        let _e7313 = bitcast<i32>(_e7312);
                        let _e7324 = vec2<f32>(((atan2(_e7307.x, -(_e7307.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7307.y, -1f, 1f)) * 0.31830987f));
                        let _e7325 = (_e5279 * 5f);
                        let _e7327 = min(i32(_e7325), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7329 = local_8[_e7327];
                        let _e7331 = (_e7313 + _e7329.x);
                        let _e7335 = ((_e7324 * vec2<f32>(_e7329.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7336 = floor(_e7335);
                        let _e7337 = (_e7335 - _e7336);
                        let _e7339 = i32(_e7336.x);
                        let _e7341 = i32(_e7336.y);
                        phi_30297_ = _e7339;
                        if (_e7339 < 0i) {
                            phi_30297_ = (_e7339 + _e7329.y);
                        }
                        let _e7346 = phi_30297_;
                        phi_30298_ = _e7346;
                        if (_e7346 >= _e7329.y) {
                            phi_30298_ = (_e7346 - _e7329.y);
                        }
                        let _e7351 = phi_30298_;
                        let _e7352 = (_e7351 + 1i);
                        let _e7354 = select(_e7352, 0i, (_e7352 == _e7329.y));
                        let _e7361 = (_e7331 + (max(_e7341, 0i) * _e7329.y));
                        let _e7362 = (_e7361 + _e7351);
                        let _e7367 = global_6.member[(_e7362 >> bitcast<u32>(1i))];
                        if ((_e7362 & 1i) == 0i) {
                            phi_30304_ = _e7367.xy;
                        } else {
                            phi_30304_ = _e7367.zw;
                        }
                        let _e7373 = phi_30304_;
                        let _e7375 = unpack2x16float(_e7373.x);
                        let _e7382 = (_e7361 + _e7354);
                        let _e7387 = global_6.member[(_e7382 >> bitcast<u32>(1i))];
                        if ((_e7382 & 1i) == 0i) {
                            phi_30306_ = _e7387.xy;
                        } else {
                            phi_30306_ = _e7387.zw;
                        }
                        let _e7393 = phi_30306_;
                        let _e7395 = unpack2x16float(_e7393.x);
                        let _e7403 = (_e7331 + (min((_e7341 + 1i), (_e7329.z - 1i)) * _e7329.y));
                        let _e7404 = (_e7403 + _e7351);
                        let _e7409 = global_6.member[(_e7404 >> bitcast<u32>(1i))];
                        if ((_e7404 & 1i) == 0i) {
                            phi_30309_ = _e7409.xy;
                        } else {
                            phi_30309_ = _e7409.zw;
                        }
                        let _e7415 = phi_30309_;
                        let _e7417 = unpack2x16float(_e7415.x);
                        let _e7424 = (_e7403 + _e7354);
                        let _e7429 = global_6.member[(_e7424 >> bitcast<u32>(1i))];
                        if ((_e7424 & 1i) == 0i) {
                            phi_30310_ = _e7429.xy;
                        } else {
                            phi_30310_ = _e7429.zw;
                        }
                        let _e7435 = phi_30310_;
                        let _e7437 = unpack2x16float(_e7435.x);
                        let _e7445 = vec3(_e7337.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7453 = local_7[(_e7327 + 1i)];
                        let _e7455 = (_e7313 + _e7453.x);
                        let _e7459 = ((_e7324 * vec2<f32>(_e7453.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7460 = floor(_e7459);
                        let _e7461 = (_e7459 - _e7460);
                        let _e7463 = i32(_e7460.x);
                        let _e7465 = i32(_e7460.y);
                        phi_30311_ = _e7463;
                        if (_e7463 < 0i) {
                            phi_30311_ = (_e7463 + _e7453.y);
                        }
                        let _e7470 = phi_30311_;
                        phi_30312_ = _e7470;
                        if (_e7470 >= _e7453.y) {
                            phi_30312_ = (_e7470 - _e7453.y);
                        }
                        let _e7475 = phi_30312_;
                        let _e7476 = (_e7475 + 1i);
                        let _e7478 = select(_e7476, 0i, (_e7476 == _e7453.y));
                        let _e7485 = (_e7455 + (max(_e7465, 0i) * _e7453.y));
                        let _e7486 = (_e7485 + _e7475);
                        let _e7491 = global_6.member[(_e7486 >> bitcast<u32>(1i))];
                        if ((_e7486 & 1i) == 0i) {
                            phi_30318_ = _e7491.xy;
                        } else {
                            phi_30318_ = _e7491.zw;
                        }
                        let _e7497 = phi_30318_;
                        let _e7499 = unpack2x16float(_e7497.x);
                        let _e7506 = (_e7485 + _e7478);
                        let _e7511 = global_6.member[(_e7506 >> bitcast<u32>(1i))];
                        if ((_e7506 & 1i) == 0i) {
                            phi_30320_ = _e7511.xy;
                        } else {
                            phi_30320_ = _e7511.zw;
                        }
                        let _e7517 = phi_30320_;
                        let _e7519 = unpack2x16float(_e7517.x);
                        let _e7527 = (_e7455 + (min((_e7465 + 1i), (_e7453.z - 1i)) * _e7453.y));
                        let _e7528 = (_e7527 + _e7475);
                        let _e7533 = global_6.member[(_e7528 >> bitcast<u32>(1i))];
                        if ((_e7528 & 1i) == 0i) {
                            phi_30323_ = _e7533.xy;
                        } else {
                            phi_30323_ = _e7533.zw;
                        }
                        let _e7539 = phi_30323_;
                        let _e7541 = unpack2x16float(_e7539.x);
                        let _e7548 = (_e7527 + _e7478);
                        let _e7553 = global_6.member[(_e7548 >> bitcast<u32>(1i))];
                        if ((_e7548 & 1i) == 0i) {
                            phi_30324_ = _e7553.xy;
                        } else {
                            phi_30324_ = _e7553.zw;
                        }
                        let _e7559 = phi_30324_;
                        let _e7561 = unpack2x16float(_e7559.x);
                        let _e7569 = vec3(_e7461.x);
                        let _e7582 = (_e7262 * (1f - _e7205));
                        phi_32037_ = (_e7203 + ((mix(mix(mix(vec3<f32>(_e7375.x, _e7375.y, unpack2x16float(_e7373.y).x), vec3<f32>(_e7395.x, _e7395.y, unpack2x16float(_e7393.y).x), _e7445), mix(vec3<f32>(_e7417.x, _e7417.y, unpack2x16float(_e7415.y).x), vec3<f32>(_e7437.x, _e7437.y, unpack2x16float(_e7435.y).x), _e7445), vec3(_e7337.y)), mix(mix(vec3<f32>(_e7499.x, _e7499.y, unpack2x16float(_e7497.y).x), vec3<f32>(_e7519.x, _e7519.y, unpack2x16float(_e7517.y).x), _e7569), mix(vec3<f32>(_e7541.x, _e7541.y, unpack2x16float(_e7539.y).x), vec3<f32>(_e7561.x, _e7561.y, unpack2x16float(_e7559.y).x), _e7569), vec3(_e7461.y)), vec3((_e7325 - f32(_e7327)))) * _e7273.w) * _e7582));
                        phi_32036_ = (_e7205 + _e7582);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7587 = phi_32037_;
                        let _e7589 = phi_32036_;
                        phi_30359_ = _e7587;
                        phi_30293_ = _e7589;
                        phi_30292_ = (_e7207 + 1i);
                    }
                }
                let _e7592 = local_76;
                let _e7596 = local_77;
                let _e7597 = (_e7596 + (_e7198 * (1f - _e7592)));
                phi_6849_ = _e2842;
                if _e2842 {
                    let _e7600 = global.member_33[2u];
                    phi_6849_ = (_e7600 > 0.5f);
                }
                let _e7603 = phi_6849_;
                phi_30469_ = _e7597;
                if _e7603 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7606 = global.member_31;
                            let _e7607 = _e7606.xyz;
                            let _e7610 = global.member_33[0u];
                            let _e7615 = global.member_31[3u];
                            let _e7624 = global.member_32[1u];
                            let _e7630 = global.member_32[0u];
                            let _e7633 = (((_e7630 * (1f - smoothstep((_e7610 * 0.5f), _e7610, abs((dot(_e7607, _e2047) - _e7615))))) * smoothstep(0.5f, 0.9f, dot(_e2054, _e7607))) * (1f - smoothstep((_e7624 * 0.5f), _e7624, _e5279)));
                            if (_e7633 <= 0f) {
                                phi_30435_ = _e7597;
                                break;
                            }
                            let _e7640 = global.member_32[3u];
                            let _e7642 = (_e2047 + ((_e2039 - (_e7607 * dot(_e2039, _e7607))) * _e7640));
                            let _e7644 = global.member_30;
                            let _e7649 = (_e7644 * vec4<f32>(_e7642.x, _e7642.y, _e7642.z, 1f));
                            let _e7661 = global.member_32[2u];
                            phi_30434_ = 0f;
                            phi_30433_ = vec3<f32>(0f, 0f, 0f);
                            phi_30432_ = 0i;
                            loop {
                                let _e7664 = phi_30434_;
                                let _e7666 = phi_30433_;
                                let _e7668 = phi_30432_;
                                local_78 = _e7666;
                                local_79 = _e7664;
                                if (_e7668 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7670 = f32(_e7668);
                                    let _e7675 = (_e7670 * 2.3999631f);
                                    let _e7679 = global.member_33[1u];
                                    let _e7684 = ((((vec2<f32>(_e7649.x, -(_e7649.y)) / vec2(_e7649.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e7675) * _e7679), sin(_e7675)) * (sqrt(((_e7670 + 0.5f) * 0.083333336f)) * (_e7661 * _e5279))));
                                    let _e7686 = min(_e7684, (vec2<f32>(1f, 1f) - _e7684));
                                    let _e7690 = smoothstep(0f, 0.04f, min(_e7686.x, _e7686.y));
                                    let _e7692 = textureSampleLevel(global_27, global_12, clamp(_e7684, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e7693 = _e7692.xyz;
                                    phi_30434_ = (_e7664 + (_e7692.w * _e7690));
                                    phi_30433_ = (_e7666 + ((_e7693 / (vec3<f32>(1f, 1f, 1f) - min(_e7693, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e7690));
                                    phi_30432_ = (_e7668 + 1i);
                                }
                            }
                            let _e7704 = local_78;
                            let _e7707 = local_79;
                            phi_30435_ = mix(_e7597, ((_e7704 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e7597 * (1f - (_e7707 * 0.083333336f)))), vec3(_e7633));
                            break;
                        }
                    }
                    let _e7715 = phi_30435_;
                    phi_30469_ = _e7715;
                }
                let _e7717 = phi_30469_;
                phi_30468_ = _e7717;
            }
            let _e7719 = phi_30468_;
            phi_31045_ = (_e5748 + (((_e5743 * (_e7033 - _e5612)) + (_e5741 * (_e7719 - _e5736))) * _e2928));
            phi_30981_ = _e7719;
            phi_30908_ = _e7033;
        }
        let _e7728 = phi_31045_;
        let _e7730 = phi_30981_;
        let _e7732 = phi_30908_;
        switch bitcast<i32>(0u) {
            default: {
                let _e7736 = global.member_35[0u];
                local_99 = _e7736;
                if (_e7736 < 0.5f) {
                    phi_30663_ = 1f;
                    phi_30653_ = vec3<f32>(0f, 1f, 0f);
                    phi_30644_ = vec3<f32>(0f, 0f, 0f);
                    phi_30635_ = 1f;
                    phi_30627_ = vec3<f32>(0f, 0f, 0f);
                    phi_30620_ = vec3<f32>(0f, 0f, 0f);
                    phi_30613_ = vec2<f32>(0f, 0f);
                    phi_30612_ = false;
                    break;
                }
                let _e7738 = i32(_e7736);
                let _e7741 = global.member_35[1u];
                let _e7742 = i32(_e7741);
                let _e7743 = (_e7738 * _e7742);
                let _e7746 = global.member_35[3u];
                let _e7748 = i32((_e7746 + 0.5f));
                let _e7749 = global_3;
                let _e7755 = global.member_35[2u];
                let _e7759 = f32((1i << bitcast<u32>(i32(_e7755))));
                let _e7761 = (vec2<f32>(vec2<i32>(_e7749.xy)) / vec2(_e7759));
                let _e7763 = vec2<i32>(floor(_e7761));
                let _e7765 = (_e7761 - vec2<f32>(_e7763));
                let _e7766 = length(_e2048);
                let _e7769 = fwidth(_e7766);
                phi_30587_ = vec3<f32>(0f, 0f, 0f);
                phi_30582_ = vec3<f32>(0f, 0f, 0f);
                phi_30580_ = vec2<f32>(0f, 0f);
                phi_30578_ = 0f;
                phi_30575_ = vec3<f32>(0f, 0f, 0f);
                phi_30573_ = vec3<f32>(0f, 0f, 0f);
                phi_30572_ = 0f;
                phi_30571_ = 0f;
                phi_30570_ = 0i;
                loop {
                    let _e7774 = phi_30587_;
                    let _e7776 = phi_30582_;
                    let _e7778 = phi_30580_;
                    let _e7780 = phi_30578_;
                    let _e7782 = phi_30575_;
                    let _e7784 = phi_30573_;
                    let _e7786 = phi_30572_;
                    let _e7788 = phi_30571_;
                    let _e7790 = phi_30570_;
                    local_80 = _e7788;
                    local_81 = _e7788;
                    local_82 = _e7786;
                    local_83 = _e7784;
                    local_84 = _e7784;
                    local_85 = _e7784;
                    local_86 = _e7788;
                    local_87 = _e7788;
                    local_88 = _e7788;
                    local_89 = _e7782;
                    local_90 = _e7780;
                    local_91 = _e7788;
                    local_92 = _e7778;
                    local_93 = _e7776;
                    local_94 = _e7778;
                    local_95 = _e7774;
                    local_96 = _e7788;
                    local_97 = _e7788;
                    local_98 = _e7778;
                    if (_e7790 < 4i) {
                        let _e7795 = vec2<i32>((_e7790 & 1i), (_e7790 >> bitcast<u32>(1i)));
                        let _e7800 = min((_e7763 + _e7795), vec2<i32>((_e7738 - 1i), (_e7742 - 1i)));
                        let _e7804 = ((_e7800.y * _e7738) + _e7800.x);
                        let _e7807 = global_5.member[_e7804];
                        if (abs((bitcast<f32>((_e7807 & 4294967040u)) - _e7766)) > (((0.01f * _e7766) + 0.01f) + ((1.5f * _e7769) * _e7759))) {
                            phi_32071_ = _e7774;
                            phi_32069_ = _e7776;
                            phi_32067_ = _e7778;
                            phi_32064_ = _e7780;
                            phi_32061_ = _e7782;
                            phi_32057_ = _e7784;
                            phi_32052_ = _e7786;
                            phi_32047_ = _e7788;
                            continue;
                        }
                        let _e7815 = mix((vec2<f32>(1f, 1f) - _e7765), _e7765, vec2<f32>(_e7795));
                        let _e7819 = max((_e7815.x * _e7815.y), 0.01f);
                        phi_32060_ = _e7784;
                        if ((_e7748 & 1i) != 0i) {
                            let _e7830 = global_5.member[(_e7743 + _e7804)];
                            let _e7831 = unpack2x16snorm(_e7830);
                            let _e7837 = ((1f - abs(_e7831.x)) - abs(_e7831.y));
                            let _e7838 = vec3<f32>(_e7831.x, _e7831.y, _e7837);
                            phi_30592_ = _e7838;
                            if (_e7837 < 0f) {
                                let _e7848 = ((vec2<f32>(1f, 1f) - abs(_e7838.yx)) * vec2<f32>(select(-1f, 1f, (_e7831.x >= 0f)), select(-1f, 1f, (_e7831.y >= 0f))));
                                let _e7853 = vec3<f32>(_e7848.x, _e7838.y, _e7838.z);
                                phi_30592_ = vec3<f32>(_e7853.x, _e7848.y, _e7853.z);
                            }
                            let _e7860 = phi_30592_;
                            phi_32060_ = (_e7784 + (normalize(_e7860) * _e7819));
                        }
                        let _e7865 = phi_32060_;
                        phi_32066_ = _e7780;
                        phi_32063_ = _e7782;
                        if ((_e7748 & 2i) != 0i) {
                            let _e7872 = global_5.member[((2i * _e7743) + _e7804)];
                            let _e7897 = global_5.member[((3i * _e7743) + _e7804)];
                            phi_32066_ = (_e7780 + (_e7819 * bitcast<f32>(_e7897)));
                            phi_32063_ = (_e7782 + ((vec3<f32>(f32((_e7872 & 511u)), f32(((_e7872 >> bitcast<u32>(9i)) & 511u)), f32(((_e7872 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7872 >> bitcast<u32>(27i))) - 24i)))) * _e7819));
                        }
                        let _e7902 = phi_32066_;
                        let _e7904 = phi_32063_;
                        phi_32072_ = _e7774;
                        phi_32070_ = _e7776;
                        phi_32068_ = _e7778;
                        if ((_e7748 & 4i) != 0i) {
                            let _e7911 = global_5.member[((5i * _e7743) + _e7804)];
                            let _e7912 = unpack2x16float(_e7911);
                            let _e7919 = global_5.member[((4i * _e7743) + _e7804)];
                            let _e7946 = global_5.member[((6i * _e7743) + _e7804)];
                            phi_32072_ = (_e7774 + ((vec3<f32>(f32((_e7946 & 511u)), f32(((_e7946 >> bitcast<u32>(9i)) & 511u)), f32(((_e7946 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7946 >> bitcast<u32>(27i))) - 24i)))) * (_e7819 * _e7912.y)));
                            phi_32070_ = (_e7776 + ((vec3<f32>(f32((_e7919 & 511u)), f32(((_e7919 >> bitcast<u32>(9i)) & 511u)), f32(((_e7919 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7919 >> bitcast<u32>(27i))) - 24i)))) * (_e7819 * _e7912.x)));
                            phi_32068_ = (_e7778 + (_e7912 * _e7819));
                        }
                        let _e7970 = phi_32072_;
                        let _e7972 = phi_32070_;
                        let _e7974 = phi_32068_;
                        phi_32071_ = _e7970;
                        phi_32069_ = _e7972;
                        phi_32067_ = _e7974;
                        phi_32064_ = _e7902;
                        phi_32061_ = _e7904;
                        phi_32057_ = _e7865;
                        phi_32052_ = (_e7786 + (_e7819 * f32((_e7807 & 255u))));
                        phi_32047_ = (_e7788 + _e7819);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7976 = phi_32071_;
                        let _e7978 = phi_32069_;
                        let _e7980 = phi_32067_;
                        let _e7982 = phi_32064_;
                        let _e7984 = phi_32061_;
                        let _e7986 = phi_32057_;
                        let _e7988 = phi_32052_;
                        let _e7990 = phi_32047_;
                        phi_30587_ = _e7976;
                        phi_30582_ = _e7978;
                        phi_30580_ = _e7980;
                        phi_30578_ = _e7982;
                        phi_30575_ = _e7984;
                        phi_30573_ = _e7986;
                        phi_30572_ = _e7988;
                        phi_30571_ = _e7990;
                        phi_30570_ = (_e7790 + 1i);
                    }
                }
                let _e7993 = local_80;
                if (_e7993 < 0.0001f) {
                    phi_30663_ = 1f;
                    phi_30653_ = vec3<f32>(0f, 1f, 0f);
                    phi_30644_ = vec3<f32>(0f, 0f, 0f);
                    phi_30635_ = 1f;
                    phi_30627_ = vec3<f32>(0f, 0f, 0f);
                    phi_30620_ = vec3<f32>(0f, 0f, 0f);
                    phi_30613_ = vec2<f32>(0f, 0f);
                    phi_30612_ = false;
                    break;
                }
                let _e7996 = local_81;
                let _e7999 = local_82;
                let _e8002 = local_83;
                let _e8004 = local_84;
                phi_30662_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e8002, _e8004) > 0.00000001f) {
                    let _e8008 = local_85;
                    phi_30662_ = normalize(_e8008);
                }
                let _e8011 = phi_30662_;
                let _e8013 = local_86;
                let _e8015 = local_87;
                let _e8017 = local_88;
                let _e8020 = local_89;
                let _e8023 = local_90;
                let _e8025 = local_91;
                let _e8028 = local_92;
                if (_e8028.x > 0.00001f) {
                    let _e8033 = local_93;
                    phi_30583_ = (_e8033 / vec3(_e8028.x));
                } else {
                    phi_30583_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8036 = phi_30583_;
                let _e8038 = local_94;
                if (_e8038.y > 0.00001f) {
                    let _e8043 = local_95;
                    phi_30588_ = (_e8043 / vec3(_e8038.y));
                } else {
                    phi_30588_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8046 = phi_30588_;
                let _e8048 = local_96;
                let _e8050 = local_97;
                let _e8053 = local_98;
                phi_30663_ = (_e7999 / (255f * _e7996));
                phi_30653_ = _e8011;
                phi_30644_ = (_e8020 / vec3<f32>(_e8013, _e8015, _e8017));
                phi_30635_ = (_e8023 / _e8025);
                phi_30627_ = _e8036;
                phi_30620_ = _e8046;
                phi_30613_ = (_e8053 / vec2<f32>(_e8048, _e8050));
                phi_30612_ = true;
                break;
            }
        }
        let _e8056 = phi_30663_;
        let _e8058 = phi_30653_;
        let _e8060 = phi_30644_;
        let _e8062 = phi_30635_;
        let _e8064 = phi_30627_;
        let _e8066 = phi_30620_;
        let _e8068 = phi_30613_;
        let _e8070 = phi_30612_;
        phi_31248_ = _e7728;
        if _e8070 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8072 = (_e2012 <= 0f);
                    phi_21842_ = _e8072;
                    if !(_e8072) {
                        phi_21842_ = (dot(_e2010, _e2010) < 0.000001f);
                    }
                    let _e8077 = phi_21842_;
                    phi_21849_ = _e8077;
                    if !(_e8077) {
                        let _e8081 = global.member_35[3u];
                        phi_21849_ = ((i32((_e8081 + 0.5f)) & 4i) == 0i);
                    }
                    let _e8087 = phi_21849_;
                    if _e8087 {
                        phi_30901_ = _e8064;
                        phi_30900_ = _e8068;
                        break;
                    }
                    let _e8089 = local_99;
                    let _e8090 = i32(_e8089);
                    let _e8093 = global.member_35[1u];
                    let _e8094 = i32(_e8093);
                    let _e8095 = (_e8090 * _e8094);
                    let _e8096 = global_3;
                    let _e8102 = global.member_35[2u];
                    let _e8121 = clamp(vec2<i32>(floor((((vec2<f32>(vec2<i32>(_e8096.xy)) / vec2(f32((1i << bitcast<u32>(i32(_e8102)))))) + (vec2<f32>(_e2010.x, -(_e2010.y)) * 10f)) + vec2<f32>(0.5f, 0.5f)))), vec2<i32>(0i, 0i), vec2<i32>((_e8090 - 1i), (_e8094 - 1i)));
                    let _e8125 = ((_e8121.y * _e8090) + _e8121.x);
                    let _e8126 = length(_e2048);
                    let _e8131 = global_5.member[_e8125];
                    if (abs((bitcast<f32>((_e8131 & 4294967040u)) - _e8126)) > ((0.03f * _e8126) + 0.05f)) {
                        phi_30901_ = _e8064;
                        phi_30900_ = _e8068;
                        break;
                    }
                    let _e8141 = global_5.member[((5i * _e8095) + _e8125)];
                    if (unpack2x16float(_e8141).x <= 0.01f) {
                        phi_30901_ = _e8064;
                        phi_30900_ = _e8068;
                        break;
                    }
                    let _e8149 = global_5.member[((4i * _e8095) + _e8125)];
                    phi_30901_ = (vec3<f32>(f32((_e8149 & 511u)), f32(((_e8149 >> bitcast<u32>(9i)) & 511u)), f32(((_e8149 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e8149 >> bitcast<u32>(27i))) - 24i))));
                    phi_30900_ = vec2<f32>(unpack2x16float(_e8141).x, _e8068.y);
                    break;
                }
            }
            let _e8172 = phi_30901_;
            let _e8174 = phi_30900_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e8178 = global.member_35[3u];
                    let _e8180 = i32((_e8178 + 0.5f));
                    let _e8182 = ((_e8180 & 1i) != 0i);
                    local_100 = _e8182;
                    local_101 = _e8180;
                    if _e8182 {
                        phi_30918_ = max(vec3(_e8056), (((((((_e5286 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e8056) + ((_e5286 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e8056) + ((_e5286 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e8056));
                    } else {
                        phi_30918_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e8197 = phi_30918_;
                    let _e8198 = (_e7732 * _e8197);
                    if ((_e8180 & 2i) == 0i) {
                        phi_30919_ = _e8198;
                        break;
                    }
                    let _e8205 = global.member_36[1u];
                    phi_30919_ = mix(_e8198, (_e8060 + (_e8198 * _e8062)), vec3(_e8205));
                    break;
                }
            }
            let _e8209 = phi_30919_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e8214 = local_100;
                    phi_31011_ = _e7730;
                    if _e8214 {
                        let _e8217 = sqrt(clamp((1f - _e8056), 0f, 1f));
                        phi_31011_ = (_e7730 * smoothstep(((_e8217 - 0.2f) - _e5279), _e8217, dot(_e8058, reflect(-(_e2049), _e5306))));
                    }
                    let _e8224 = phi_31011_;
                    let _e8226 = local_101;
                    if ((_e8226 & 4i) == 0i) {
                        phi_31012_ = _e8224;
                        break;
                    }
                    let _e8231 = global.member_36[3u];
                    let _e8232 = max(_e8231, 0.01f);
                    let _e8235 = clamp((_e5279 / (0.5f * _e8232)), 0f, 1f);
                    let _e8247 = global.member_36[2u];
                    phi_31012_ = mix(_e8224, mix(_e8172, _e8066, vec3(_e8235)), vec3(clamp(((mix(_e8174.x, _e8174.y, _e8235) * (1f - smoothstep((0.6f * _e8232), _e8232, _e5279))) * _e8247), 0f, 1f)));
                    break;
                }
            }
            let _e8253 = phi_31012_;
            phi_31248_ = (_e7728 + (((_e5743 * (_e8209 - _e7732)) + (_e5741 * (_e8253 - _e7730))) * _e2928));
        }
        let _e8262 = phi_31248_;
        let _e8265 = global.member_13[3u];
        phi_31471_ = _e8262;
        if (_e8265 > 0.5f) {
            let _e8268 = global.member_11;
            let _e8273 = global.member_11[3u];
            let _e8275 = global_3;
            let _e8276 = _e8275.xy;
            let _e8278 = global.member_12;
            let _e8283 = global.member_13;
            let _e8286 = clamp(floor((_e8276 * _e8278.xy)), vec2<f32>(0f, 0f), (_e8283.xy - vec2<f32>(1f, 1f)));
            let _e8291 = global.member_12[2u];
            let _e8295 = global.member_12[3u];
            let _e8300 = global.member_13[2u];
            let _e8305 = global.member_13[1u];
            let _e8311 = global.member_13[0u];
            let _e8315 = u32(((((clamp(floor(((log2(max((dot(_e8268.xyz, _e2047) + _e8273), 0.000001f)) * _e8291) + _e8295)), 0f, (_e8300 - 1f)) * _e8305) + _e8286.y) * _e8311) + _e8286.x));
            let _e8322 = global_25.member[(_e8315 >> bitcast<u32>(2i))][(_e8315 & 3u)];
            let _e8323 = (_e8322 & 65535u);
            phi_31247_ = _e8262;
            phi_31055_ = _e8323;
            loop {
                let _e8327 = phi_31247_;
                let _e8329 = phi_31055_;
                local_125 = _e8327;
                if (_e8329 < (_e8323 + (_e8322 >> bitcast<u32>(16i)))) {
                    let _e8332 = (_e8329 / 3u);
                    let _e8339 = global_26.member[(_e8332 >> bitcast<u32>(2i))][(_e8332 & 3u)];
                    let _e8345 = ((_e8339 >> bitcast<u32>(((_e8329 - (_e8332 * 3u)) * 10u))) & 1023u);
                    let _e8348 = global_22.member[_e8345];
                    let _e8350 = (_e8348.xyz - _e2047);
                    let _e8351 = dot(_e8350, _e8350);
                    let _e8353 = (_e8351 * _e8348.w);
                    let _e8356 = clamp((1f - (_e8353 * _e8353)), 0f, 1f);
                    let _e8359 = (_e8350 * inverseSqrt(max(_e8351, 0.00000001f)));
                    let _e8362 = global_23.member[_e8345];
                    let _e8365 = global_24.member[_e8345];
                    let _e8373 = clamp(((dot(-(_e8359), _e8365.xyz) * _e8362.w) + _e8365.w), 0f, 1f);
                    let _e8380 = (_e8362.xyz * ((((_e8356 * _e8356) * _e8373) * _e8373) / max(_e8351, 0.0001f)));
                    phi_31245_ = _e8380;
                    if _e2057 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e8384 = global.member_21[2u];
                                let _e8385 = u32(_e8384);
                                if (_e8345 < _e8385) {
                                    let _e8389 = global.member_26[_e8345];
                                    let _e8392 = global.member_15[_e8345];
                                    let _e8401 = (_e8389.z * max((_e8392 * vec4<f32>(_e2047.x, _e2047.y, _e2047.z, 1f)).w, 0f));
                                    let _e8404 = global.member_25[0u];
                                    let _e8410 = global.member_25[1u];
                                    let _e8413 = ((_e2047 + (_e2054 * (_e8401 * _e8404))) + (_e8359 * (_e8401 * _e8410)));
                                    let _e8418 = (_e8392 * vec4<f32>(_e8413.x, _e8413.y, _e8413.z, 1f));
                                    if (_e8418.w <= 0f) {
                                        phi_31092_ = 1f;
                                        break;
                                    }
                                    let _e8423 = (_e8418.xyz / vec3(_e8418.w));
                                    let _e8425 = (_e8423.x < 0f);
                                    phi_22397_ = _e8425;
                                    if !(_e8425) {
                                        phi_22397_ = (_e8423.x > 1f);
                                    }
                                    let _e8429 = phi_22397_;
                                    phi_22404_ = _e8429;
                                    if !(_e8429) {
                                        phi_22404_ = (_e8423.y < 0f);
                                    }
                                    let _e8434 = phi_22404_;
                                    phi_22411_ = _e8434;
                                    if !(_e8434) {
                                        phi_22411_ = (_e8423.y > 1f);
                                    }
                                    let _e8439 = phi_22411_;
                                    phi_22418_ = _e8439;
                                    if !(_e8439) {
                                        phi_22418_ = (_e8423.z > 1f);
                                    }
                                    let _e8444 = phi_22418_;
                                    if _e8444 {
                                        phi_31092_ = 1f;
                                        break;
                                    }
                                    let _e8447 = _e8389.xy;
                                    let _e8449 = global.member_23;
                                    let _e8450 = _e8449.zw;
                                    let _e8453 = global.member_25[3u];
                                    let _e8455 = (_e8447 + (_e8423.xy * _e8450));
                                    let _e8457 = global.member_22;
                                    let _e8458 = _e8457.xy;
                                    let _e8459 = (_e8458 * 0.5f);
                                    let _e8460 = (_e8447 + _e8459);
                                    let _e8462 = ((_e8447 + _e8450) - _e8459);
                                    let _e8467 = vec4<f32>(_e8460.x, _e8460.y, _e8462.x, _e8462.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8471 = global.member_25[2u];
                                            let _e8472 = i32(_e8471);
                                            if (_e8472 > 0i) {
                                                let _e8477 = global.member_10[3u];
                                                let _e8485 = (fract((52.982918f * fract(dot((_e8276 + vec2((5.588238f * _e8477))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_31091_ = vec2<f32>(cos(_e8485), sin(_e8485));
                                                phi_31089_ = 0f;
                                                phi_31088_ = 0f;
                                                phi_31087_ = 0i;
                                                loop {
                                                    let _e8492 = phi_31091_;
                                                    let _e8494 = phi_31089_;
                                                    let _e8496 = phi_31088_;
                                                    let _e8498 = phi_31087_;
                                                    local_102 = _e8496;
                                                    local_103 = _e8494;
                                                    if (_e8498 < _e8472) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8502 = ((f32(_e8498) + 0.5f) * (1f / f32(_e8472)));
                                                        let _e8506 = (1f - (0.5f * _e8502));
                                                        let _e8511 = clamp((_e8455 + ((_e8492 * sqrt(_e8502)) * (_e8458 * _e8453))), _e8467.xy, _e8467.zw);
                                                        let _e8516 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8511.x, _e8511.y, _e8423.z).xy, _e8423.z);
                                                        phi_31091_ = vec2<f32>(((_e8492.x * -0.7373688f) - (_e8492.y * 0.6754903f)), ((_e8492.x * 0.6754903f) + (_e8492.y * -0.7373688f)));
                                                        phi_31089_ = (_e8494 + _e8506);
                                                        phi_31088_ = (_e8496 + (_e8506 * _e8516));
                                                        phi_31087_ = (_e8498 + 1i);
                                                    }
                                                }
                                                let _e8531 = local_102;
                                                let _e8533 = local_103;
                                                phi_31090_ = (_e8531 / _e8533);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e8538 = global.member_22[2u];
                                                    let _e8539 = i32(_e8538);
                                                    if (_e8539 <= 0i) {
                                                        let _e8543 = clamp(_e8455, _e8467.xy, _e8467.zw);
                                                        let _e8548 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8543.x, _e8543.y, _e8423.z).xy, _e8423.z);
                                                        phi_31086_ = _e8548;
                                                        break;
                                                    }
                                                    let _e8550 = ((_e8455 / _e8458) + vec2<f32>(0.5f, 0.5f));
                                                    let _e8551 = floor(_e8550);
                                                    let _e8552 = (_e8550 - _e8551);
                                                    let _e8554 = (_e8539 == 1i);
                                                    if _e8554 {
                                                        let _e8555 = (_e8552 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e8555);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e8555);
                                                        let _e8561 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e8552) / _e8561) - vec2<f32>(1f, 1f));
                                                        let _e8565 = local_3[1i];
                                                        local_4[1i] = ((_e8552 / _e8565) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e8569 = (_e8552 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e8569);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e8569);
                                                        let _e8577 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e8552 * 2f)) / _e8577) - vec2<f32>(2f, 2f));
                                                        let _e8582 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e8552) / _e8582);
                                                        let _e8585 = local_3[2i];
                                                        local_4[2i] = ((_e8552 / _e8585) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e8590 = select(3i, 2i, _e8554);
                                                    phi_31079_ = 0f;
                                                    phi_31076_ = 0i;
                                                    loop {
                                                        let _e8592 = phi_31079_;
                                                        let _e8594 = phi_31076_;
                                                        local_104 = _e8592;
                                                        if (_e8594 < _e8590) {
                                                            phi_31085_ = _e8592;
                                                            phi_31082_ = 0i;
                                                            loop {
                                                                let _e8597 = phi_31085_;
                                                                let _e8599 = phi_31082_;
                                                                local_123 = _e8597;
                                                                if (_e8599 < _e8590) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8603 = local_4[_e8599][0u];
                                                                    let _e8606 = local_4[_e8594][1u];
                                                                    let _e8612 = clamp((_e8458 * ((_e8551 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8603, _e8606))), _e8467.xy, _e8467.zw);
                                                                    let _e8615 = local_3[_e8599][0u];
                                                                    let _e8618 = local_3[_e8594][1u];
                                                                    let _e8624 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8612.x, _e8612.y, _e8423.z).xy, _e8423.z);
                                                                    phi_31085_ = (_e8597 + ((_e8615 * _e8618) * _e8624));
                                                                    phi_31082_ = (_e8599 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10853 = local_123;
                                                            phi_31079_ = _e10853;
                                                            phi_31076_ = (_e8594 + 1i);
                                                        }
                                                    }
                                                    let _e8630 = local_104;
                                                    phi_31086_ = (_e8630 * select(0.0069444445f, 0.0625f, _e8554));
                                                    break;
                                                }
                                            }
                                            let _e8633 = phi_31086_;
                                            phi_31090_ = _e8633;
                                            break;
                                        }
                                    }
                                    let _e8635 = phi_31090_;
                                    phi_31092_ = _e8635;
                                    break;
                                }
                                let _e8636 = (_e8345 - _e8385);
                                let _e8639 = global.member_21[3u];
                                if (_e8636 >= u32(_e8639)) {
                                    phi_31092_ = 1f;
                                    break;
                                }
                                let _e8644 = global.member_27[_e8636];
                                let _e8647 = global.member_28[_e8636];
                                let _e8649 = _e8644.xyz;
                                let _e8652 = (_e8644.w * length((_e2047 - _e8649)));
                                let _e8655 = global.member_25[0u];
                                let _e8661 = global.member_25[1u];
                                let _e8665 = (((_e2047 + (_e2054 * (_e8652 * _e8655))) + (_e8359 * (_e8652 * _e8661))) - _e8649);
                                let _e8666 = abs(_e8665);
                                let _e8669 = (_e8666.x >= _e8666.y);
                                phi_22490_ = _e8669;
                                if _e8669 {
                                    phi_22490_ = (_e8666.x >= _e8666.z);
                                }
                                let _e8673 = phi_22490_;
                                if _e8673 {
                                    phi_31058_ = select(1i, 0i, (_e8665.x > 0f));
                                    phi_31056_ = _e8666.x;
                                } else {
                                    let _e8678 = (_e8666.y >= _e8666.z);
                                    if _e8678 {
                                        phi_31059_ = select(3i, 2i, (_e8665.y > 0f));
                                    } else {
                                        phi_31059_ = select(5i, 4i, (_e8665.z > 0f));
                                    }
                                    let _e8686 = phi_31059_;
                                    phi_31058_ = _e8686;
                                    phi_31056_ = select(_e8666.z, _e8666.y, _e8678);
                                }
                                let _e8689 = phi_31058_;
                                let _e8691 = phi_31056_;
                                if (_e8691 <= 0f) {
                                    phi_31092_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e8694 = local_5[_e8689];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e8697 = local_6[_e8689];
                                let _e8702 = global.member_24[2u];
                                let _e8705 = (vec2<f32>(dot(_e8665, _e8694), dot(_e8665, _e8697)) / vec2((_e8691 * _e8702)));
                                let _e8709 = (_e8647.z + (_e8647.w / _e8691));
                                if (_e8709 > 1f) {
                                    phi_31092_ = 1f;
                                    break;
                                }
                                let _e8724 = global.member_24;
                                let _e8725 = _e8724.xy;
                                let _e8727 = (_e8647.xy + (vec2<f32>(f32((_e8689 - (i32(floor((f32(_e8689) / f32(3i)))) * 3i))), f32((_e8689 / 3i))) * _e8725));
                                let _e8737 = global.member_25[3u];
                                let _e8739 = (_e8727 + (vec2<f32>((0.5f + (0.5f * _e8705.x)), (0.5f - (0.5f * _e8705.y))) * _e8725));
                                let _e8741 = global.member_22;
                                let _e8742 = _e8741.xy;
                                let _e8743 = (_e8742 * 0.5f);
                                let _e8744 = (_e8727 + _e8743);
                                let _e8746 = ((_e8727 + _e8725) - _e8743);
                                let _e8751 = vec4<f32>(_e8744.x, _e8744.y, _e8746.x, _e8746.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e8755 = global.member_25[2u];
                                        let _e8756 = i32(_e8755);
                                        if (_e8756 > 0i) {
                                            let _e8761 = global.member_10[3u];
                                            let _e8769 = (fract((52.982918f * fract(dot((_e8276 + vec2((5.588238f * _e8761))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_31075_ = vec2<f32>(cos(_e8769), sin(_e8769));
                                            phi_31073_ = 0f;
                                            phi_31072_ = 0f;
                                            phi_31071_ = 0i;
                                            loop {
                                                let _e8776 = phi_31075_;
                                                let _e8778 = phi_31073_;
                                                let _e8780 = phi_31072_;
                                                let _e8782 = phi_31071_;
                                                local_105 = _e8780;
                                                local_106 = _e8778;
                                                if (_e8782 < _e8756) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8786 = ((f32(_e8782) + 0.5f) * (1f / f32(_e8756)));
                                                    let _e8790 = (1f - (0.5f * _e8786));
                                                    let _e8795 = clamp((_e8739 + ((_e8776 * sqrt(_e8786)) * (_e8742 * _e8737))), _e8751.xy, _e8751.zw);
                                                    let _e8800 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8795.x, _e8795.y, _e8709).xy, _e8709);
                                                    phi_31075_ = vec2<f32>(((_e8776.x * -0.7373688f) - (_e8776.y * 0.6754903f)), ((_e8776.x * 0.6754903f) + (_e8776.y * -0.7373688f)));
                                                    phi_31073_ = (_e8778 + _e8790);
                                                    phi_31072_ = (_e8780 + (_e8790 * _e8800));
                                                    phi_31071_ = (_e8782 + 1i);
                                                }
                                            }
                                            let _e8815 = local_105;
                                            let _e8817 = local_106;
                                            phi_31074_ = (_e8815 / _e8817);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8822 = global.member_22[2u];
                                                let _e8823 = i32(_e8822);
                                                if (_e8823 <= 0i) {
                                                    let _e8827 = clamp(_e8739, _e8751.xy, _e8751.zw);
                                                    let _e8832 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8827.x, _e8827.y, _e8709).xy, _e8709);
                                                    phi_31070_ = _e8832;
                                                    break;
                                                }
                                                let _e8834 = ((_e8739 / _e8742) + vec2<f32>(0.5f, 0.5f));
                                                let _e8835 = floor(_e8834);
                                                let _e8836 = (_e8834 - _e8835);
                                                let _e8838 = (_e8823 == 1i);
                                                if _e8838 {
                                                    let _e8839 = (_e8836 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e8839);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e8839);
                                                    let _e8845 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e8836) / _e8845) - vec2<f32>(1f, 1f));
                                                    let _e8849 = local_1[1i];
                                                    local_2[1i] = ((_e8836 / _e8849) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e8853 = (_e8836 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e8853);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e8853);
                                                    let _e8861 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e8836 * 2f)) / _e8861) - vec2<f32>(2f, 2f));
                                                    let _e8866 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e8836) / _e8866);
                                                    let _e8869 = local_1[2i];
                                                    local_2[2i] = ((_e8836 / _e8869) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8874 = select(3i, 2i, _e8838);
                                                phi_31063_ = 0f;
                                                phi_31060_ = 0i;
                                                loop {
                                                    let _e8876 = phi_31063_;
                                                    let _e8878 = phi_31060_;
                                                    local_107 = _e8876;
                                                    if (_e8878 < _e8874) {
                                                        phi_31069_ = _e8876;
                                                        phi_31066_ = 0i;
                                                        loop {
                                                            let _e8881 = phi_31069_;
                                                            let _e8883 = phi_31066_;
                                                            local_124 = _e8881;
                                                            if (_e8883 < _e8874) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8887 = local_2[_e8883][0u];
                                                                let _e8890 = local_2[_e8878][1u];
                                                                let _e8896 = clamp((_e8742 * ((_e8835 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8887, _e8890))), _e8751.xy, _e8751.zw);
                                                                let _e8899 = local_1[_e8883][0u];
                                                                let _e8902 = local_1[_e8878][1u];
                                                                let _e8908 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8896.x, _e8896.y, _e8709).xy, _e8709);
                                                                phi_31069_ = (_e8881 + ((_e8899 * _e8902) * _e8908));
                                                                phi_31066_ = (_e8883 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10872 = local_124;
                                                        phi_31063_ = _e10872;
                                                        phi_31060_ = (_e8878 + 1i);
                                                    }
                                                }
                                                let _e8914 = local_107;
                                                phi_31070_ = (_e8914 * select(0.0069444445f, 0.0625f, _e8838));
                                                break;
                                            }
                                        }
                                        let _e8917 = phi_31070_;
                                        phi_31074_ = _e8917;
                                        break;
                                    }
                                }
                                let _e8919 = phi_31074_;
                                phi_31092_ = _e8919;
                                break;
                            }
                        }
                        let _e8921 = phi_31092_;
                        phi_31245_ = (_e8380 * _e8921);
                    }
                    let _e8924 = phi_31245_;
                    let _e8926 = normalize((_e8359 + _e2049));
                    let _e8928 = clamp(dot(_e2039, _e8359), 0f, 1f);
                    let _e8930 = clamp(dot(_e2039, _e8926), 0f, 1f);
                    let _e8936 = (_e5288 + (_e5325 * pow((1f - clamp(dot(_e2049, _e8926), 0f, 1f)), 5f)));
                    let _e8939 = (((_e8930 * _e8930) * _e5330) + 1f);
                    local_122 = (_e8327 + (((((vec3<f32>(1f, 1f, 1f) - _e8936) * _e5286) + ((_e8936 * ((_e5328 / ((3.1415927f * _e8939) * _e8939)) * (0.5f / max(((_e8928 * _e5340) + (_e5320 * sqrt((((_e8928 * _e8928) * _e5337) + _e5328)))), 0.00001f)))) * 3.1415927f)) * _e8928) * _e8924));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10839 = local_122;
                    phi_31247_ = _e10839;
                    phi_31055_ = (_e8329 + bitcast<u32>(1i));
                }
            }
            let _e10883 = local_125;
            phi_31471_ = _e10883;
        }
        let _e8964 = phi_31471_;
        phi_31472_ = _e5283;
        phi_31467_ = _e8964;
    }
    let _e8966 = phi_31472_;
    let _e8968 = phi_31467_;
    let _e8971 = global_15.member_1[1u];
    let _e8975 = global_15.member_5;
    let _e8977 = textureSample(global_33, global_12, _e369);
    let _e8980 = global_31;
    let _e8986 = -(length(_e2048));
    let _e8989 = global.member_7[3u];
    let _e8995 = global.member_9[3u];
    phi_31576_ = (1f - exp((_e8986 * _e8989)));
    if (_e8995 != 0f) {
        let _e8999 = (_e8995 * (_e2047 - _e2046).y);
        if (abs(_e8999) < 0.0001f) {
            phi_31573_ = (1f - (0.5f * _e8999));
        } else {
            phi_31573_ = ((1f - exp(min(-(_e8999), 60f))) / _e8999);
        }
        let _e9010 = phi_31573_;
        let _e9014 = global.member_6[1u];
        let _e9017 = global.member_6[3u];
        phi_31576_ = (1f - exp(((_e8986 * (_e8989 * exp(min((-(_e8995) * (_e9014 - _e9017)), 30f)))) * _e9010)));
    }
    let _e9028 = phi_31576_;
    let _e9030 = global.member_7;
    let _e9036 = global.member_34[2u];
    phi_31640_ = mix((mix(_e8968, _e8966, vec3(_e8971)) + ((_e8975.xyz * _e8977.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8980.yzw))), _e9030.xyz, vec3(_e9028));
    if (_e9036 > 0.5f) {
        let _e9040 = global.member_29[0u];
        if (_e9040 > 0.5f) {
            let _e9043 = global.member_29;
            let _e9050 = ((_e9043.z * _e2039.x) - (_e9043.w * _e2039.z));
            let _e9054 = ((_e9043.w * _e2039.x) + (_e9043.z * _e2039.z));
            let _e9058 = (1.092548f * _e9050);
            local = array<f32, 9>(0.282095f, (0.488603f * _e2039.y), (0.488603f * _e9054), (0.488603f * _e9050), (_e9058 * _e2039.y), ((1.092548f * _e2039.y) * _e9054), (0.315392f * (((3f * _e9054) * _e9054) - 1f)), (_e9058 * _e9054), (0.546274f * ((_e9050 * _e9050) - (_e2039.y * _e2039.y))));
            phi_31599_ = vec3<f32>(0f, 0f, 0f);
            phi_31598_ = 0i;
            loop {
                let _e9073 = phi_31599_;
                let _e9075 = phi_31598_;
                local_108 = _e9073;
                if (_e9075 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9079 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e9075, 0i)), 0i);
                    let _e9082 = local[_e9075];
                    phi_31599_ = (_e9073 + (_e9079.xyz * _e9082));
                    phi_31598_ = (_e9075 + 1i);
                }
            }
            let _e9087 = local_108;
            let _e9091 = global.member_29[1u];
            phi_31600_ = (max(_e9087, vec3<f32>(0f, 0f, 0f)) * _e9091);
        } else {
            let _e9094 = global.member_9;
            let _e9097 = global.member_8;
            let _e9106 = global.member_8[3u];
            phi_31600_ = (mix(_e9094.xyz, _e9097.xyz, vec3(((_e2039.y * 0.5f) + 0.5f))) * _e9106);
        }
        let _e9109 = phi_31600_;
        let _e9112 = global.member_34[1u];
        phi_31605_ = _e9109;
        if (_e9112 > 0.5f) {
            let _e9117 = global.member_34[0u];
            phi_31604_ = _e9109;
            phi_31603_ = 0i;
            loop {
                let _e9120 = phi_31604_;
                let _e9122 = phi_31603_;
                local_126 = _e9120;
                if (_e9122 < i32(_e9112)) {
                    let _e9125 = (8i * (i32(_e9117) + _e9122));
                    let _e9129 = global_6.member[(_e9125 + 3i)];
                    let _e9130 = bitcast<vec4<f32>>(_e9129);
                    let _e9133 = global_6.member[_e9125];
                    let _e9134 = bitcast<vec4<f32>>(_e9133);
                    let _e9138 = global_6.member[(_e9125 + 1i)];
                    let _e9139 = bitcast<vec4<f32>>(_e9138);
                    let _e9143 = global_6.member[(_e9125 + 2i)];
                    let _e9144 = bitcast<vec4<f32>>(_e9143);
                    let _e9145 = _e9134.xyz;
                    let _e9149 = _e9139.xyz;
                    let _e9153 = _e9144.xyz;
                    let _e9157 = vec3<f32>((dot(_e9145, _e2047) + _e9134.w), (dot(_e9149, _e2047) + _e9139.w), (dot(_e9153, _e2047) + _e9144.w));
                    let _e9158 = _e9130.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e9162 = (_e9158 - abs(_e9157));
                            let _e9167 = min(_e9162.x, min(_e9162.y, _e9162.z));
                            if (_e9167 <= 0f) {
                                phi_31855_ = 0f;
                                break;
                            }
                            if (_e9130.w <= 0f) {
                                phi_31855_ = 1f;
                                break;
                            }
                            let _e9171 = min((_e9167 / _e9130.w), 1f);
                            phi_31855_ = ((_e9171 * _e9171) * (3f - (2f * _e9171)));
                            break;
                        }
                    }
                    let _e9177 = phi_31855_;
                    if (_e9177 <= 0f) {
                        phi_32124_ = _e9120;
                        continue;
                    }
                    let _e9182 = global_6.member[(_e9125 + 4i)];
                    let _e9184 = bitcast<vec4<f32>>(_e9182).xyz;
                    let _e9188 = global_6.member[(_e9125 + 5i)];
                    let _e9189 = bitcast<vec4<f32>>(_e9188);
                    let _e9194 = global_6.member[(_e9125 + 6i)][0u];
                    let _e9195 = bitcast<i32>(_e9194);
                    let _e9196 = dot(_e9145, _e2039);
                    let _e9197 = dot(_e9149, _e2039);
                    let _e9198 = dot(_e9153, _e2039);
                    let _e9199 = vec3<f32>(_e9196, _e9197, _e9198);
                    let _e9205 = ((_e2047 + (_e2039 * _e9189.x)) + (_e2049 * _e9189.y));
                    let _e9220 = clamp(((((vec3<f32>((dot(_e9145, _e9205) + _e9134.w), (dot(_e9149, _e9205) + _e9139.w), (dot(_e9153, _e9205) + _e9144.w)) + _e9158) / max((_e9158 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e9184) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e9184 - vec3<f32>(1f, 1f, 1f)));
                    let _e9221 = vec3<i32>(_e9184);
                    let _e9225 = min(vec3<i32>(_e9220), max((_e9221 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e9227 = (_e9220 - vec3<f32>(_e9225));
                    let _e9228 = (0.488603f * _e9197);
                    let _e9229 = (0.488603f * _e9198);
                    let _e9230 = (0.488603f * _e9196);
                    let _e9231 = (1.092548f * _e9196);
                    let _e9232 = (_e9231 * _e9197);
                    let _e9234 = ((1.092548f * _e9197) * _e9198);
                    let _e9238 = (0.315392f * (((3f * _e9198) * _e9198) - 1f));
                    let _e9239 = (_e9231 * _e9198);
                    let _e9243 = (0.546274f * ((_e9196 * _e9196) - (_e9197 * _e9197)));
                    let _e9244 = (_e9221 - vec3<i32>(1i, 1i, 1i));
                    let _e9245 = min(_e9225, _e9244);
                    let _e9256 = (_e9195 + ((_e9245.x + (_e9221.x * (_e9245.y + (_e9221.y * _e9245.z)))) * 4i));
                    let _e9257 = (vec3<f32>(1f, 1f, 1f) - _e9227);
                    let _e9264 = ((((((vec3<f32>(_e9245) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9184) * _e9158) * 2f) - _e9158) - _e9157);
                    let _e9270 = (dot((_e9264 * inverseSqrt(max(dot(_e9264, _e9264), 0.0000000001f))), _e9199) + 1f);
                    let _e9273 = (_e9257.x * _e9257.y);
                    let _e9280 = (_e9256 + 3i);
                    let _e9284 = global_6.member[_e9280][1u];
                    let _e9289 = (((_e9273 * _e9257.z) * ((0.25f * (_e9270 * _e9270)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9284).y > 0.5f)));
                    let _e9292 = global_6.member[_e9256];
                    let _e9296 = global_6.member[(_e9256 + 1i)];
                    let _e9300 = global_6.member[(_e9256 + 2i)];
                    let _e9303 = global_6.member[_e9280];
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
                    let _e9385 = ((((((((((vec3<f32>(_e9305.x, _e9305.y, _e9307.x) * 0.282095f) + (vec3<f32>(_e9307.y, _e9309.x, _e9309.y) * _e9228)) + (vec3<f32>(_e9311.x, _e9311.y, _e9313.x) * _e9229)) + (vec3<f32>(_e9313.y, _e9315.x, _e9315.y) * _e9230)) + (vec3<f32>(_e9317.x, _e9317.y, _e9319.x) * _e9232)) + (vec3<f32>(_e9319.y, _e9321.x, _e9321.y) * _e9234)) + (vec3<f32>(_e9323.x, _e9323.y, _e9325.x) * _e9238)) + (vec3<f32>(_e9325.y, _e9327.x, _e9327.y) * _e9239)) + (vec3<f32>(_e9329.x, _e9329.y, unpack2x16float(_e9303.y).x) * _e9243)) * _e9289);
                    let _e9391 = min((_e9225 + vec3<i32>(1i, 0i, 0i)), _e9244);
                    let _e9400 = (_e9195 + ((_e9391.x + (_e9221.x * (_e9391.y + (_e9221.y * _e9391.z)))) * 4i));
                    let _e9407 = ((((((vec3<f32>(_e9391) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9184) * _e9158) * 2f) - _e9158) - _e9157);
                    let _e9413 = (dot((_e9407 * inverseSqrt(max(dot(_e9407, _e9407), 0.0000000001f))), _e9199) + 1f);
                    let _e9415 = (_e9227.x * _e9257.y);
                    let _e9421 = (_e9400 + 3i);
                    let _e9425 = global_6.member[_e9421][1u];
                    let _e9430 = (((_e9415 * _e9257.z) * ((0.25f * (_e9413 * _e9413)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9425).y > 0.5f)));
                    let _e9433 = global_6.member[_e9400];
                    let _e9437 = global_6.member[(_e9400 + 1i)];
                    let _e9441 = global_6.member[(_e9400 + 2i)];
                    let _e9444 = global_6.member[_e9421];
                    let _e9446 = unpack2x16float(_e9433.x);
                    let _e9448 = unpack2x16float(_e9433.y);
                    let _e9450 = unpack2x16float(_e9433.z);
                    let _e9452 = unpack2x16float(_e9433.w);
                    let _e9454 = unpack2x16float(_e9437.x);
                    let _e9456 = unpack2x16float(_e9437.y);
                    let _e9458 = unpack2x16float(_e9437.z);
                    let _e9460 = unpack2x16float(_e9437.w);
                    let _e9462 = unpack2x16float(_e9441.x);
                    let _e9464 = unpack2x16float(_e9441.y);
                    let _e9466 = unpack2x16float(_e9441.z);
                    let _e9468 = unpack2x16float(_e9441.w);
                    let _e9470 = unpack2x16float(_e9444.x);
                    let _e9526 = ((((((((((vec3<f32>(_e9446.x, _e9446.y, _e9448.x) * 0.282095f) + (vec3<f32>(_e9448.y, _e9450.x, _e9450.y) * _e9228)) + (vec3<f32>(_e9452.x, _e9452.y, _e9454.x) * _e9229)) + (vec3<f32>(_e9454.y, _e9456.x, _e9456.y) * _e9230)) + (vec3<f32>(_e9458.x, _e9458.y, _e9460.x) * _e9232)) + (vec3<f32>(_e9460.y, _e9462.x, _e9462.y) * _e9234)) + (vec3<f32>(_e9464.x, _e9464.y, _e9466.x) * _e9238)) + (vec3<f32>(_e9466.y, _e9468.x, _e9468.y) * _e9239)) + (vec3<f32>(_e9470.x, _e9470.y, unpack2x16float(_e9444.y).x) * _e9243)) * _e9430);
                    let _e9533 = min((_e9225 + vec3<i32>(0i, 1i, 0i)), _e9244);
                    let _e9542 = (_e9195 + ((_e9533.x + (_e9221.x * (_e9533.y + (_e9221.y * _e9533.z)))) * 4i));
                    let _e9549 = ((((((vec3<f32>(_e9533) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9184) * _e9158) * 2f) - _e9158) - _e9157);
                    let _e9555 = (dot((_e9549 * inverseSqrt(max(dot(_e9549, _e9549), 0.0000000001f))), _e9199) + 1f);
                    let _e9557 = (_e9257.x * _e9227.y);
                    let _e9563 = (_e9542 + 3i);
                    let _e9567 = global_6.member[_e9563][1u];
                    let _e9572 = (((_e9557 * _e9257.z) * ((0.25f * (_e9555 * _e9555)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9567).y > 0.5f)));
                    let _e9575 = global_6.member[_e9542];
                    let _e9579 = global_6.member[(_e9542 + 1i)];
                    let _e9583 = global_6.member[(_e9542 + 2i)];
                    let _e9586 = global_6.member[_e9563];
                    let _e9588 = unpack2x16float(_e9575.x);
                    let _e9590 = unpack2x16float(_e9575.y);
                    let _e9592 = unpack2x16float(_e9575.z);
                    let _e9594 = unpack2x16float(_e9575.w);
                    let _e9596 = unpack2x16float(_e9579.x);
                    let _e9598 = unpack2x16float(_e9579.y);
                    let _e9600 = unpack2x16float(_e9579.z);
                    let _e9602 = unpack2x16float(_e9579.w);
                    let _e9604 = unpack2x16float(_e9583.x);
                    let _e9606 = unpack2x16float(_e9583.y);
                    let _e9608 = unpack2x16float(_e9583.z);
                    let _e9610 = unpack2x16float(_e9583.w);
                    let _e9612 = unpack2x16float(_e9586.x);
                    let _e9668 = ((((((((((vec3<f32>(_e9588.x, _e9588.y, _e9590.x) * 0.282095f) + (vec3<f32>(_e9590.y, _e9592.x, _e9592.y) * _e9228)) + (vec3<f32>(_e9594.x, _e9594.y, _e9596.x) * _e9229)) + (vec3<f32>(_e9596.y, _e9598.x, _e9598.y) * _e9230)) + (vec3<f32>(_e9600.x, _e9600.y, _e9602.x) * _e9232)) + (vec3<f32>(_e9602.y, _e9604.x, _e9604.y) * _e9234)) + (vec3<f32>(_e9606.x, _e9606.y, _e9608.x) * _e9238)) + (vec3<f32>(_e9608.y, _e9610.x, _e9610.y) * _e9239)) + (vec3<f32>(_e9612.x, _e9612.y, unpack2x16float(_e9586.y).x) * _e9243)) * _e9572);
                    let _e9675 = min((_e9225 + vec3<i32>(1i, 1i, 0i)), _e9244);
                    let _e9684 = (_e9195 + ((_e9675.x + (_e9221.x * (_e9675.y + (_e9221.y * _e9675.z)))) * 4i));
                    let _e9691 = ((((((vec3<f32>(_e9675) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9184) * _e9158) * 2f) - _e9158) - _e9157);
                    let _e9697 = (dot((_e9691 * inverseSqrt(max(dot(_e9691, _e9691), 0.0000000001f))), _e9199) + 1f);
                    let _e9698 = (_e9227.x * _e9227.y);
                    let _e9704 = (_e9684 + 3i);
                    let _e9708 = global_6.member[_e9704][1u];
                    let _e9713 = (((_e9698 * _e9257.z) * ((0.25f * (_e9697 * _e9697)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9708).y > 0.5f)));
                    let _e9716 = global_6.member[_e9684];
                    let _e9720 = global_6.member[(_e9684 + 1i)];
                    let _e9724 = global_6.member[(_e9684 + 2i)];
                    let _e9727 = global_6.member[_e9704];
                    let _e9729 = unpack2x16float(_e9716.x);
                    let _e9731 = unpack2x16float(_e9716.y);
                    let _e9733 = unpack2x16float(_e9716.z);
                    let _e9735 = unpack2x16float(_e9716.w);
                    let _e9737 = unpack2x16float(_e9720.x);
                    let _e9739 = unpack2x16float(_e9720.y);
                    let _e9741 = unpack2x16float(_e9720.z);
                    let _e9743 = unpack2x16float(_e9720.w);
                    let _e9745 = unpack2x16float(_e9724.x);
                    let _e9747 = unpack2x16float(_e9724.y);
                    let _e9749 = unpack2x16float(_e9724.z);
                    let _e9751 = unpack2x16float(_e9724.w);
                    let _e9753 = unpack2x16float(_e9727.x);
                    let _e9809 = ((((((((((vec3<f32>(_e9729.x, _e9729.y, _e9731.x) * 0.282095f) + (vec3<f32>(_e9731.y, _e9733.x, _e9733.y) * _e9228)) + (vec3<f32>(_e9735.x, _e9735.y, _e9737.x) * _e9229)) + (vec3<f32>(_e9737.y, _e9739.x, _e9739.y) * _e9230)) + (vec3<f32>(_e9741.x, _e9741.y, _e9743.x) * _e9232)) + (vec3<f32>(_e9743.y, _e9745.x, _e9745.y) * _e9234)) + (vec3<f32>(_e9747.x, _e9747.y, _e9749.x) * _e9238)) + (vec3<f32>(_e9749.y, _e9751.x, _e9751.y) * _e9239)) + (vec3<f32>(_e9753.x, _e9753.y, unpack2x16float(_e9727.y).x) * _e9243)) * _e9713);
                    let _e9816 = min((_e9225 + vec3<i32>(0i, 0i, 1i)), _e9244);
                    let _e9825 = (_e9195 + ((_e9816.x + (_e9221.x * (_e9816.y + (_e9221.y * _e9816.z)))) * 4i));
                    let _e9832 = ((((((vec3<f32>(_e9816) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9184) * _e9158) * 2f) - _e9158) - _e9157);
                    let _e9838 = (dot((_e9832 * inverseSqrt(max(dot(_e9832, _e9832), 0.0000000001f))), _e9199) + 1f);
                    let _e9845 = (_e9825 + 3i);
                    let _e9849 = global_6.member[_e9845][1u];
                    let _e9854 = (((_e9273 * _e9227.z) * ((0.25f * (_e9838 * _e9838)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9849).y > 0.5f)));
                    let _e9857 = global_6.member[_e9825];
                    let _e9861 = global_6.member[(_e9825 + 1i)];
                    let _e9865 = global_6.member[(_e9825 + 2i)];
                    let _e9868 = global_6.member[_e9845];
                    let _e9870 = unpack2x16float(_e9857.x);
                    let _e9872 = unpack2x16float(_e9857.y);
                    let _e9874 = unpack2x16float(_e9857.z);
                    let _e9876 = unpack2x16float(_e9857.w);
                    let _e9878 = unpack2x16float(_e9861.x);
                    let _e9880 = unpack2x16float(_e9861.y);
                    let _e9882 = unpack2x16float(_e9861.z);
                    let _e9884 = unpack2x16float(_e9861.w);
                    let _e9886 = unpack2x16float(_e9865.x);
                    let _e9888 = unpack2x16float(_e9865.y);
                    let _e9890 = unpack2x16float(_e9865.z);
                    let _e9892 = unpack2x16float(_e9865.w);
                    let _e9894 = unpack2x16float(_e9868.x);
                    let _e9950 = ((((((((((vec3<f32>(_e9870.x, _e9870.y, _e9872.x) * 0.282095f) + (vec3<f32>(_e9872.y, _e9874.x, _e9874.y) * _e9228)) + (vec3<f32>(_e9876.x, _e9876.y, _e9878.x) * _e9229)) + (vec3<f32>(_e9878.y, _e9880.x, _e9880.y) * _e9230)) + (vec3<f32>(_e9882.x, _e9882.y, _e9884.x) * _e9232)) + (vec3<f32>(_e9884.y, _e9886.x, _e9886.y) * _e9234)) + (vec3<f32>(_e9888.x, _e9888.y, _e9890.x) * _e9238)) + (vec3<f32>(_e9890.y, _e9892.x, _e9892.y) * _e9239)) + (vec3<f32>(_e9894.x, _e9894.y, unpack2x16float(_e9868.y).x) * _e9243)) * _e9854);
                    let _e9957 = min((_e9225 + vec3<i32>(1i, 0i, 1i)), _e9244);
                    let _e9966 = (_e9195 + ((_e9957.x + (_e9221.x * (_e9957.y + (_e9221.y * _e9957.z)))) * 4i));
                    let _e9973 = ((((((vec3<f32>(_e9957) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9184) * _e9158) * 2f) - _e9158) - _e9157);
                    let _e9979 = (dot((_e9973 * inverseSqrt(max(dot(_e9973, _e9973), 0.0000000001f))), _e9199) + 1f);
                    let _e9985 = (_e9966 + 3i);
                    let _e9989 = global_6.member[_e9985][1u];
                    let _e9994 = (((_e9415 * _e9227.z) * ((0.25f * (_e9979 * _e9979)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9989).y > 0.5f)));
                    let _e9997 = global_6.member[_e9966];
                    let _e10001 = global_6.member[(_e9966 + 1i)];
                    let _e10005 = global_6.member[(_e9966 + 2i)];
                    let _e10008 = global_6.member[_e9985];
                    let _e10010 = unpack2x16float(_e9997.x);
                    let _e10012 = unpack2x16float(_e9997.y);
                    let _e10014 = unpack2x16float(_e9997.z);
                    let _e10016 = unpack2x16float(_e9997.w);
                    let _e10018 = unpack2x16float(_e10001.x);
                    let _e10020 = unpack2x16float(_e10001.y);
                    let _e10022 = unpack2x16float(_e10001.z);
                    let _e10024 = unpack2x16float(_e10001.w);
                    let _e10026 = unpack2x16float(_e10005.x);
                    let _e10028 = unpack2x16float(_e10005.y);
                    let _e10030 = unpack2x16float(_e10005.z);
                    let _e10032 = unpack2x16float(_e10005.w);
                    let _e10034 = unpack2x16float(_e10008.x);
                    let _e10090 = ((((((((((vec3<f32>(_e10010.x, _e10010.y, _e10012.x) * 0.282095f) + (vec3<f32>(_e10012.y, _e10014.x, _e10014.y) * _e9228)) + (vec3<f32>(_e10016.x, _e10016.y, _e10018.x) * _e9229)) + (vec3<f32>(_e10018.y, _e10020.x, _e10020.y) * _e9230)) + (vec3<f32>(_e10022.x, _e10022.y, _e10024.x) * _e9232)) + (vec3<f32>(_e10024.y, _e10026.x, _e10026.y) * _e9234)) + (vec3<f32>(_e10028.x, _e10028.y, _e10030.x) * _e9238)) + (vec3<f32>(_e10030.y, _e10032.x, _e10032.y) * _e9239)) + (vec3<f32>(_e10034.x, _e10034.y, unpack2x16float(_e10008.y).x) * _e9243)) * _e9994);
                    let _e10097 = min((_e9225 + vec3<i32>(0i, 1i, 1i)), _e9244);
                    let _e10106 = (_e9195 + ((_e10097.x + (_e9221.x * (_e10097.y + (_e9221.y * _e10097.z)))) * 4i));
                    let _e10113 = ((((((vec3<f32>(_e10097) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9184) * _e9158) * 2f) - _e9158) - _e9157);
                    let _e10119 = (dot((_e10113 * inverseSqrt(max(dot(_e10113, _e10113), 0.0000000001f))), _e9199) + 1f);
                    let _e10125 = (_e10106 + 3i);
                    let _e10129 = global_6.member[_e10125][1u];
                    let _e10134 = (((_e9557 * _e9227.z) * ((0.25f * (_e10119 * _e10119)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10129).y > 0.5f)));
                    let _e10137 = global_6.member[_e10106];
                    let _e10141 = global_6.member[(_e10106 + 1i)];
                    let _e10145 = global_6.member[(_e10106 + 2i)];
                    let _e10148 = global_6.member[_e10125];
                    let _e10150 = unpack2x16float(_e10137.x);
                    let _e10152 = unpack2x16float(_e10137.y);
                    let _e10154 = unpack2x16float(_e10137.z);
                    let _e10156 = unpack2x16float(_e10137.w);
                    let _e10158 = unpack2x16float(_e10141.x);
                    let _e10160 = unpack2x16float(_e10141.y);
                    let _e10162 = unpack2x16float(_e10141.z);
                    let _e10164 = unpack2x16float(_e10141.w);
                    let _e10166 = unpack2x16float(_e10145.x);
                    let _e10168 = unpack2x16float(_e10145.y);
                    let _e10170 = unpack2x16float(_e10145.z);
                    let _e10172 = unpack2x16float(_e10145.w);
                    let _e10174 = unpack2x16float(_e10148.x);
                    let _e10230 = ((((((((((vec3<f32>(_e10150.x, _e10150.y, _e10152.x) * 0.282095f) + (vec3<f32>(_e10152.y, _e10154.x, _e10154.y) * _e9228)) + (vec3<f32>(_e10156.x, _e10156.y, _e10158.x) * _e9229)) + (vec3<f32>(_e10158.y, _e10160.x, _e10160.y) * _e9230)) + (vec3<f32>(_e10162.x, _e10162.y, _e10164.x) * _e9232)) + (vec3<f32>(_e10164.y, _e10166.x, _e10166.y) * _e9234)) + (vec3<f32>(_e10168.x, _e10168.y, _e10170.x) * _e9238)) + (vec3<f32>(_e10170.y, _e10172.x, _e10172.y) * _e9239)) + (vec3<f32>(_e10174.x, _e10174.y, unpack2x16float(_e10148.y).x) * _e9243)) * _e10134);
                    let _e10237 = min((_e9225 + vec3<i32>(1i, 1i, 1i)), _e9244);
                    let _e10246 = (_e9195 + ((_e10237.x + (_e9221.x * (_e10237.y + (_e9221.y * _e10237.z)))) * 4i));
                    let _e10253 = ((((((vec3<f32>(_e10237) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9184) * _e9158) * 2f) - _e9158) - _e9157);
                    let _e10259 = (dot((_e10253 * inverseSqrt(max(dot(_e10253, _e10253), 0.0000000001f))), _e9199) + 1f);
                    let _e10265 = (_e10246 + 3i);
                    let _e10269 = global_6.member[_e10265][1u];
                    let _e10274 = (((_e9698 * _e9227.z) * ((0.25f * (_e10259 * _e10259)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10269).y > 0.5f)));
                    let _e10277 = global_6.member[_e10246];
                    let _e10281 = global_6.member[(_e10246 + 1i)];
                    let _e10285 = global_6.member[(_e10246 + 2i)];
                    let _e10288 = global_6.member[_e10265];
                    let _e10290 = unpack2x16float(_e10277.x);
                    let _e10292 = unpack2x16float(_e10277.y);
                    let _e10294 = unpack2x16float(_e10277.z);
                    let _e10296 = unpack2x16float(_e10277.w);
                    let _e10298 = unpack2x16float(_e10281.x);
                    let _e10300 = unpack2x16float(_e10281.y);
                    let _e10302 = unpack2x16float(_e10281.z);
                    let _e10304 = unpack2x16float(_e10281.w);
                    let _e10306 = unpack2x16float(_e10285.x);
                    let _e10308 = unpack2x16float(_e10285.y);
                    let _e10310 = unpack2x16float(_e10285.z);
                    let _e10312 = unpack2x16float(_e10285.w);
                    let _e10314 = unpack2x16float(_e10288.x);
                    let _e10370 = ((((((((((vec3<f32>(_e10290.x, _e10290.y, _e10292.x) * 0.282095f) + (vec3<f32>(_e10292.y, _e10294.x, _e10294.y) * _e9228)) + (vec3<f32>(_e10296.x, _e10296.y, _e10298.x) * _e9229)) + (vec3<f32>(_e10298.y, _e10300.x, _e10300.y) * _e9230)) + (vec3<f32>(_e10302.x, _e10302.y, _e10304.x) * _e9232)) + (vec3<f32>(_e10304.y, _e10306.x, _e10306.y) * _e9234)) + (vec3<f32>(_e10308.x, _e10308.y, _e10310.x) * _e9238)) + (vec3<f32>(_e10310.y, _e10312.x, _e10312.y) * _e9239)) + (vec3<f32>(_e10314.x, _e10314.y, unpack2x16float(_e10288.y).x) * _e9243)) * _e10274);
                    let _e10375 = (((((((vec4<f32>(_e9385.x, _e9385.y, _e9385.z, _e9289) + vec4<f32>(_e9526.x, _e9526.y, _e9526.z, _e9430)) + vec4<f32>(_e9668.x, _e9668.y, _e9668.z, _e9572)) + vec4<f32>(_e9809.x, _e9809.y, _e9809.z, _e9713)) + vec4<f32>(_e9950.x, _e9950.y, _e9950.z, _e9854)) + vec4<f32>(_e10090.x, _e10090.y, _e10090.z, _e9994)) + vec4<f32>(_e10230.x, _e10230.y, _e10230.z, _e10134)) + vec4<f32>(_e10370.x, _e10370.y, _e10370.z, _e10274));
                    phi_32125_ = _e9120;
                    if (_e10375.w > 0.00001f) {
                        phi_32125_ = mix(_e9120, ((max(_e10375.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e10375.w)) * _e9189.z), vec3(_e9177));
                    }
                    let _e10387 = phi_32125_;
                    phi_32124_ = _e10387;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10389 = phi_32124_;
                    phi_31604_ = _e10389;
                    phi_31603_ = (_e9122 + 1i);
                }
            }
            let _e10899 = local_126;
            phi_31605_ = _e10899;
        }
        let _e10392 = phi_31605_;
        phi_31640_ = (_e10392 * _e2928);
    }
    let _e10395 = phi_31640_;
    let _e10398 = global.member_33[3u];
    phi_31641_ = _e10395;
    if (_e10398 > 0.5f) {
        phi_31641_ = (_e10395 / (vec3<f32>(1f, 1f, 1f) + _e10395));
    }
    let _e10403 = phi_31641_;
    global_34 = vec4<f32>(_e10403.x, _e10403.y, _e10403.z, _e546);
    let _e10408 = global_36;
    let _e10409 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e10409.w <= 0f) {
                phi_31854_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_31854_ = (((_e10409.xy / vec2(_e10409.w)) - (_e10408.xy / vec2(_e10408.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e10423 = phi_31854_;
    global_35 = _e10423;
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
