// Generated from mesh_paint_mask_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 315e8e7e1ecd6b98
// glsl-fnv1a64: 9b1bbad6afc604e2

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
    var phi_28518_: vec2<f32>;
    var phi_28519_: vec2<f32>;
    var phi_28520_: vec2<f32>;
    var phi_28521_: vec2<f32>;
    var phi_28522_: vec2<f32>;
    var phi_28523_: vec2<f32>;
    var phi_28524_: vec2<f32>;
    var phi_28525_: vec2<f32>;
    var phi_28526_: vec2<f32>;
    var phi_28527_: vec4<f32>;
    var phi_28528_: vec4<f32>;
    var phi_28529_: vec4<f32>;
    var phi_28700_: vec4<f32>;
    var phi_28678_: vec2<f32>;
    var phi_28651_: vec4<f32>;
    var phi_28631_: vec2<f32>;
    var phi_28606_: vec4<f32>;
    var phi_28587_: vec2<f32>;
    var phi_28568_: vec3<f32>;
    var phi_28548_: vec3<f32>;
    var phi_28530_: vec4<f32>;
    var phi_28533_: vec3<f32>;
    var phi_28531_: f32;
    var local_28: vec3<f32>;
    var phi_29702_: vec2<f32>;
    var phi_29617_: f32;
    var phi_28728_: vec3<f32>;
    var phi_28536_: vec3<f32>;
    var phi_28563_: vec3<f32>;
    var phi_29489_: vec4<f32>;
    var phi_28545_: vec3<f32>;
    var phi_28537_: vec3<f32>;
    var phi_28618_: vec2<f32>;
    var phi_28619_: vec3<f32>;
    var phi_28669_: vec3<f32>;
    var phi_28662_: vec2<f32>;
    var phi_28663_: vec3<f32>;
    var phi_28718_: vec3<f32>;
    var phi_28711_: vec2<f32>;
    var phi_28712_: vec3<f32>;
    var phi_28719_: vec3<f32>;
    var phi_28539_: vec2<f32>;
    var phi_28540_: vec3<f32>;
    var phi_28722_: vec3<f32>;
    var phi_28721_: vec3<f32>;
    var phi_28720_: vec3<f32>;
    var phi_9143_: bool;
    var phi_9150_: bool;
    var phi_9157_: bool;
    var phi_28741_: i32;
    var phi_28742_: f32;
    var phi_28749_: vec2<f32>;
    var phi_28748_: i32;
    var local_29: vec2<f32>;
    var phi_28750_: vec2<f32>;
    var phi_30822_: vec2<f32>;
    var phi_28758_: vec3<f32>;
    var phi_28759_: vec3<f32>;
    var phi_28774_: vec3<f32>;
    var phi_28771_: vec3<f32>;
    var phi_30782_: vec2<f32>;
    var phi_29999_: f32;
    var phi_29902_: f32;
    var phi_29801_: f32;
    var phi_28773_: vec3<f32>;
    var phi_28770_: vec3<f32>;
    var phi_28775_: f32;
    var phi_6150_: bool;
    var phi_28887_: vec3<f32>;
    var phi_28778_: i32;
    var phi_10196_: bool;
    var local_30: i32;
    var local_31: i32;
    var phi_28780_: f32;
    var local_32: i32;
    var local_33: i32;
    var phi_10386_: bool;
    var phi_10393_: bool;
    var phi_10400_: bool;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: f32;
    var phi_28797_: vec2<f32>;
    var phi_28795_: f32;
    var phi_28794_: f32;
    var phi_28793_: i32;
    var local_38: f32;
    var local_39: f32;
    var phi_28785_: f32;
    var phi_28782_: i32;
    var phi_28791_: f32;
    var phi_28788_: i32;
    var local_40: f32;
    var phi_28792_: f32;
    var phi_28796_: f32;
    var phi_28798_: f32;
    var local_41: i32;
    var local_42: i32;
    var local_43: i32;
    var local_44: bool;
    var phi_28809_: f32;
    var phi_10872_: bool;
    var phi_10879_: bool;
    var phi_10886_: bool;
    var local_45: f32;
    var phi_28827_: vec2<f32>;
    var phi_28825_: f32;
    var phi_28824_: f32;
    var phi_28823_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_28815_: f32;
    var phi_28812_: i32;
    var phi_28821_: f32;
    var phi_28818_: i32;
    var local_48: f32;
    var phi_28822_: f32;
    var phi_28826_: f32;
    var phi_28828_: f32;
    var phi_28854_: f32;
    var phi_28851_: vec3<f32>;
    var phi_28853_: f32;
    var phi_28850_: vec3<f32>;
    var phi_28856_: vec3<f32>;
    var phi_28855_: f32;
    var local_49: f32;
    var local_50: f32;
    var phi_28916_: f32;
    var phi_28915_: f32;
    var phi_28914_: f32;
    var phi_28913_: i32;
    var phi_28923_: f32;
    var phi_28931_: f32;
    var phi_28927_: f32;
    var phi_28922_: f32;
    var phi_28918_: i32;
    var phi_32028_: f32;
    var phi_11375_: bool;
    var phi_11383_: bool;
    var local_51: f32;
    var phi_32032_: f32;
    var phi_32040_: f32;
    var phi_32039_: f32;
    var phi_32037_: f32;
    var phi_32029_: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var phi_28917_: f32;
    var phi_28936_: f32;
    var phi_30134_: f32;
    var phi_30133_: f32;
    var phi_29778_: vec3<f32>;
    var phi_29306_: vec4<f32>;
    var phi_29432_: vec4<f32>;
    var phi_29433_: vec4<f32>;
    var phi_29434_: vec4<f32>;
    var phi_29435_: f32;
    var phi_29460_: vec4<f32>;
    var phi_29472_: vec4<f32>;
    var phi_29473_: vec4<f32>;
    var phi_29474_: vec4<f32>;
    var phi_29553_: f32;
    var phi_30237_: f32;
    var phi_31315_: vec3<f32>;
    var phi_31314_: i32;
    var local_56: vec3<f32>;
    var phi_31316_: vec3<f32>;
    var phi_31326_: vec3<f32>;
    var phi_31325_: i32;
    var phi_32021_: f32;
    var phi_32104_: vec3<f32>;
    var phi_32103_: vec3<f32>;
    var local_57: vec3<f32>;
    var phi_31475_: vec3<f32>;
    var phi_31445_: vec3<f32>;
    var phi_31338_: f32;
    var phi_31335_: vec3<f32>;
    var phi_31332_: f32;
    var phi_31331_: f32;
    var phi_31330_: i32;
    var phi_32133_: f32;
    var phi_32130_: vec3<f32>;
    var phi_32131_: f32;
    var phi_32128_: vec3<f32>;
    var phi_32119_: f32;
    var phi_32114_: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: f32;
    var local_63: f32;
    var local_64: vec3<f32>;
    var local_65: f32;
    var local_66: f32;
    var phi_31423_: f32;
    var phi_31404_: vec3<f32>;
    var phi_31395_: f32;
    var phi_31372_: bool;
    var phi_31455_: vec3<f32>;
    var phi_31456_: vec3<f32>;
    var phi_31488_: vec3<f32>;
    var phi_31489_: vec3<f32>;
    var phi_31485_: u32;
    var phi_15266_: bool;
    var phi_15273_: bool;
    var phi_15280_: bool;
    var phi_15287_: bool;
    var phi_31914_: vec2<f32>;
    var phi_31912_: f32;
    var phi_31911_: f32;
    var phi_31910_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_31902_: f32;
    var phi_31899_: i32;
    var phi_31908_: f32;
    var phi_31905_: i32;
    var local_69: f32;
    var phi_31909_: f32;
    var phi_31913_: f32;
    var phi_15359_: bool;
    var phi_31882_: i32;
    var phi_31881_: i32;
    var phi_31879_: f32;
    var phi_31898_: vec2<f32>;
    var phi_31896_: f32;
    var phi_31895_: f32;
    var phi_31894_: i32;
    var local_70: f32;
    var local_71: f32;
    var phi_31886_: f32;
    var phi_31883_: i32;
    var phi_31892_: f32;
    var phi_31889_: i32;
    var local_72: f32;
    var phi_31893_: f32;
    var phi_31897_: f32;
    var phi_31915_: f32;
    var phi_31978_: vec3<f32>;
    var phi_31487_: vec3<f32>;
    var phi_29583_: vec4<f32>;
    var phi_29597_: vec4<f32>;
    var phi_29598_: vec4<f32>;
    var phi_29599_: vec4<f32>;
    var phi_29788_: f32;
    var phi_29787_: f32;
    var phi_30088_: f32;
    var phi_30087_: f32;
    var phi_30086_: vec3<f32>;
    var phi_30117_: vec3<f32>;
    var phi_30116_: vec3<f32>;
    var phi_30121_: f32;
    var phi_30120_: f32;
    var phi_30251_: vec3<f32>;
    var phi_30154_: vec3<f32>;
    var phi_30153_: i32;
    var local_73: vec3<f32>;
    var phi_30157_: i32;
    var phi_30158_: i32;
    var phi_30164_: i32;
    var phi_30165_: i32;
    var phi_30208_: vec3<f32>;
    var phi_30196_: vec2<f32>;
    var phi_30172_: vec3<f32>;
    var phi_6743_: bool;
    var phi_30192_: f32;
    var phi_30191_: vec3<f32>;
    var phi_30190_: i32;
    var local_74: vec3<f32>;
    var local_75: f32;
    var phi_30193_: vec3<f32>;
    var phi_30217_: vec3<f32>;
    var phi_30258_: vec3<f32>;
    var phi_30257_: i32;
    var phi_31309_: f32;
    var phi_32042_: vec3<f32>;
    var phi_32041_: vec3<f32>;
    var phi_30259_: vec3<f32>;
    var phi_30282_: i32;
    var phi_30283_: i32;
    var phi_30289_: i32;
    var phi_30290_: i32;
    var phi_30296_: vec3<f32>;
    var phi_30378_: vec3<f32>;
    var phi_30312_: f32;
    var phi_30311_: i32;
    var phi_30313_: f32;
    var phi_30314_: vec3<f32>;
    var phi_30315_: vec3<f32>;
    var phi_30316_: i32;
    var phi_30317_: i32;
    var phi_30323_: vec2<u32>;
    var phi_30325_: vec2<u32>;
    var phi_30328_: vec2<u32>;
    var phi_30329_: vec2<u32>;
    var phi_30330_: i32;
    var phi_30331_: i32;
    var phi_30337_: vec2<u32>;
    var phi_30339_: vec2<u32>;
    var phi_30342_: vec2<u32>;
    var phi_30343_: vec2<u32>;
    var phi_32056_: vec3<f32>;
    var phi_32055_: f32;
    var local_76: f32;
    var local_77: vec3<f32>;
    var phi_6865_: bool;
    var phi_30453_: f32;
    var phi_30452_: vec3<f32>;
    var phi_30451_: i32;
    var local_78: vec3<f32>;
    var local_79: f32;
    var phi_30454_: vec3<f32>;
    var phi_30488_: vec3<f32>;
    var phi_30487_: vec3<f32>;
    var phi_31064_: vec3<f32>;
    var phi_31000_: vec3<f32>;
    var phi_30927_: vec3<f32>;
    var phi_30606_: vec3<f32>;
    var phi_30601_: vec3<f32>;
    var phi_30599_: vec2<f32>;
    var phi_30597_: f32;
    var phi_30594_: vec3<f32>;
    var phi_30592_: vec3<f32>;
    var phi_30591_: f32;
    var phi_30590_: f32;
    var phi_30589_: i32;
    var phi_30611_: vec3<f32>;
    var phi_32079_: vec3<f32>;
    var phi_32085_: f32;
    var phi_32082_: vec3<f32>;
    var phi_32091_: vec3<f32>;
    var phi_32089_: vec3<f32>;
    var phi_32087_: vec2<f32>;
    var phi_32090_: vec3<f32>;
    var phi_32088_: vec3<f32>;
    var phi_32086_: vec2<f32>;
    var phi_32083_: f32;
    var phi_32080_: vec3<f32>;
    var phi_32076_: vec3<f32>;
    var phi_32071_: f32;
    var phi_32066_: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: f32;
    var local_83: vec3<f32>;
    var local_84: vec3<f32>;
    var local_85: vec3<f32>;
    var phi_30681_: vec3<f32>;
    var local_86: f32;
    var local_87: f32;
    var local_88: f32;
    var local_89: vec3<f32>;
    var local_90: f32;
    var local_91: f32;
    var local_92: vec2<f32>;
    var local_93: vec3<f32>;
    var phi_30602_: vec3<f32>;
    var local_94: vec2<f32>;
    var local_95: vec3<f32>;
    var phi_30607_: vec3<f32>;
    var local_96: f32;
    var local_97: f32;
    var local_98: vec2<f32>;
    var phi_30682_: f32;
    var phi_30672_: vec3<f32>;
    var phi_30663_: vec3<f32>;
    var phi_30654_: f32;
    var phi_30646_: vec3<f32>;
    var phi_30639_: vec3<f32>;
    var phi_30632_: vec2<f32>;
    var phi_30631_: bool;
    var phi_21861_: bool;
    var phi_21868_: bool;
    var local_99: f32;
    var phi_30920_: vec3<f32>;
    var phi_30919_: vec2<f32>;
    var phi_30937_: vec3<f32>;
    var phi_30938_: vec3<f32>;
    var local_100: bool;
    var phi_31030_: vec3<f32>;
    var local_101: i32;
    var phi_31031_: vec3<f32>;
    var phi_31267_: vec3<f32>;
    var phi_31266_: vec3<f32>;
    var phi_31074_: u32;
    var phi_22416_: bool;
    var phi_22423_: bool;
    var phi_22430_: bool;
    var phi_22437_: bool;
    var phi_31110_: vec2<f32>;
    var phi_31108_: f32;
    var phi_31107_: f32;
    var phi_31106_: i32;
    var local_102: f32;
    var local_103: f32;
    var phi_31098_: f32;
    var phi_31095_: i32;
    var phi_31104_: f32;
    var phi_31101_: i32;
    var local_104: f32;
    var phi_31105_: f32;
    var phi_31109_: f32;
    var phi_22509_: bool;
    var phi_31078_: i32;
    var phi_31077_: i32;
    var phi_31075_: f32;
    var phi_31094_: vec2<f32>;
    var phi_31092_: f32;
    var phi_31091_: f32;
    var phi_31090_: i32;
    var local_105: f32;
    var local_106: f32;
    var phi_31082_: f32;
    var phi_31079_: i32;
    var phi_31088_: f32;
    var phi_31085_: i32;
    var local_107: f32;
    var phi_31089_: f32;
    var phi_31093_: f32;
    var phi_31111_: f32;
    var phi_31264_: vec3<f32>;
    var phi_31490_: vec3<f32>;
    var phi_31491_: vec3<f32>;
    var phi_31486_: vec3<f32>;
    var phi_31592_: f32;
    var phi_31595_: f32;
    var phi_31618_: vec3<f32>;
    var phi_31617_: i32;
    var local_108: vec3<f32>;
    var phi_31619_: vec3<f32>;
    var phi_31623_: vec3<f32>;
    var phi_31622_: i32;
    var phi_31874_: f32;
    var phi_32144_: vec3<f32>;
    var phi_32143_: vec3<f32>;
    var phi_31624_: vec3<f32>;
    var phi_31659_: vec3<f32>;
    var phi_31660_: vec3<f32>;
    var phi_31873_: vec2<f32>;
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

    let _e355 = global_15.member_2;
    let _e357 = global_28;
    let _e361 = global_15.member_2[2u];
    let _e364 = global_15.member_3;
    let _e369 = global_15.member_3[2u];
    let _e371 = vec2<f32>((dot(_e355.xy, _e357) + _e361), (dot(_e364.xy, _e357) + _e369));
    let _e374 = global_15.member_7[0u];
    let _e375 = (_e374 > 0f);
    if _e375 {
        let _e378 = global_15.member_7[1u];
        let _e379 = global_18;
        let _e380 = global_19;
        let _e381 = global_20;
        let _e384 = global_8;
        let _e387 = normalize((transpose(mat3x3<f32>(_e379, _e380, _e381)) * normalize(_e384)));
        let _e390 = max((abs(_e387) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e391 = (_e390 * _e390);
        let _e399 = (_e391 / vec3(max(((_e391.x + _e391.y) + _e391.z), 0.00000001f)));
        let _e400 = global_17;
        let _e401 = (_e400 * _e374);
        let _e402 = dpdx(_e400);
        let _e403 = (_e402 * _e374);
        let _e404 = dpdy(_e400);
        let _e405 = (_e404 * _e374);
        let _e407 = global_15.member_7;
        let _e408 = _e407.zw;
        let _e411 = ((_e378 > 0.5f) && (_e378 < 1.5f));
        if _e411 {
            phi_28518_ = _e401.yz;
        } else {
            phi_28518_ = vec2<f32>(_e401.z, -(_e401.y));
        }
        let _e418 = phi_28518_;
        let _e419 = (_e418 + _e408);
        let _e420 = (_e378 > 1.5f);
        if _e420 {
            phi_28519_ = _e401.zx;
        } else {
            phi_28519_ = _e401.xz;
        }
        let _e424 = phi_28519_;
        let _e425 = (_e424 + _e408);
        if _e411 {
            phi_28520_ = _e401.yx;
        } else {
            phi_28520_ = vec2<f32>(_e401.x, -(_e401.y));
        }
        let _e432 = phi_28520_;
        let _e433 = (_e432 + _e408);
        if _e411 {
            phi_28521_ = _e403.yz;
        } else {
            phi_28521_ = vec2<f32>(_e403.z, -(_e403.y));
        }
        let _e440 = phi_28521_;
        if _e411 {
            phi_28522_ = _e405.yz;
        } else {
            phi_28522_ = vec2<f32>(_e405.z, -(_e405.y));
        }
        let _e447 = phi_28522_;
        let _e452 = vec4<f32>(_e440.x, _e440.y, _e447.x, _e447.y);
        if _e420 {
            phi_28523_ = _e403.zx;
        } else {
            phi_28523_ = _e403.xz;
        }
        let _e456 = phi_28523_;
        if _e420 {
            phi_28524_ = _e405.zx;
        } else {
            phi_28524_ = _e405.xz;
        }
        let _e460 = phi_28524_;
        let _e465 = vec4<f32>(_e456.x, _e456.y, _e460.x, _e460.y);
        if _e411 {
            phi_28525_ = _e403.yx;
        } else {
            phi_28525_ = vec2<f32>(_e403.x, -(_e403.y));
        }
        let _e472 = phi_28525_;
        if _e411 {
            phi_28526_ = _e405.yx;
        } else {
            phi_28526_ = vec2<f32>(_e405.x, -(_e405.y));
        }
        let _e479 = phi_28526_;
        let _e484 = vec4<f32>(_e472.x, _e472.y, _e479.x, _e479.y);
        phi_28527_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e399.x > 0f) {
            let _e489 = textureSampleGrad(global_29, global_12, _e419, _e452.xy, _e452.zw);
            phi_28527_ = (_e489 * _e399.x);
        }
        let _e492 = phi_28527_;
        phi_28528_ = _e492;
        if (_e399.y > 0f) {
            let _e497 = textureSampleGrad(global_29, global_12, _e425, _e465.xy, _e465.zw);
            phi_28528_ = (_e492 + (_e497 * _e399.y));
        }
        let _e501 = phi_28528_;
        phi_28529_ = _e501;
        if (_e399.z > 0f) {
            let _e506 = textureSampleGrad(global_29, global_12, _e433, _e484.xy, _e484.zw);
            phi_28529_ = (_e501 + (_e506 * _e399.z));
        }
        let _e510 = phi_28529_;
        phi_28700_ = _e484;
        phi_28678_ = _e433;
        phi_28651_ = _e465;
        phi_28631_ = _e425;
        phi_28606_ = _e452;
        phi_28587_ = _e419;
        phi_28568_ = _e399;
        phi_28548_ = _e387;
        phi_28530_ = _e510;
    } else {
        let _e511 = textureSample(global_29, global_12, _e371);
        phi_28700_ = vec4<f32>();
        phi_28678_ = vec2<f32>();
        phi_28651_ = vec4<f32>();
        phi_28631_ = vec2<f32>();
        phi_28606_ = vec4<f32>();
        phi_28587_ = vec2<f32>();
        phi_28568_ = vec3<f32>();
        phi_28548_ = vec3<f32>();
        phi_28530_ = _e511;
    }
    let _e513 = phi_28700_;
    let _e515 = phi_28678_;
    let _e517 = phi_28651_;
    let _e519 = phi_28631_;
    let _e521 = phi_28606_;
    let _e523 = phi_28587_;
    let _e525 = phi_28568_;
    let _e527 = phi_28548_;
    let _e529 = phi_28530_;
    let _e530 = global_30;
    let _e531 = _e530.xyz;
    let _e533 = global_15.member;
    let _e536 = _e529.xyz;
    let _e540 = global_15.member[3u];
    let _e545 = global_15.member_6[0u];
    if ((_e540 * _e529.w) < _e545) {
        discard;
    }
    let _e548 = global_30[3u];
    let _e549 = global_31;
    let _e551 = (((_e531 * _e533.xyz) * _e536) * _e549.xyz);
    let _e553 = global_31[3u];
    let _e557 = global_15.member_1[0u];
    phi_28533_ = _e551;
    if (_e557 > 0.5f) {
        let _e559 = global_10;
        let _e562 = floor((_e559.xz * vec2<f32>(0.5f, 0.5f)));
        let _e566 = abs((_e562.x + _e562.y));
        phi_28533_ = (_e551 * select(0.75f, 1f, ((_e566 - (floor((_e566 / 2f)) * 2f)) < 0.5f)));
    }
    let _e575 = phi_28533_;
    let _e578 = global_15.member_3[3u];
    phi_29702_ = vec2<f32>(0f, 0f);
    phi_29617_ = 0f;
    phi_28728_ = _e575;
    if (_e578 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e583 = global_15.member_2[3u];
                let _e585 = vec4<f32>(_e583, _e578, 0f, 0f).xyy;
                let _e587 = floor((_e585 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e589 = (_e585 - (_e587 * 65536f));
                let _e591 = floor((_e589 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e593 = (_e589 - (_e591 * 256f));
                let _e605 = (_e587.y - 128f);
                let _e612 = (floor((_e605 * 0.03125f)) * 0.33333334f);
                let _e616 = global_8;
                let _e617 = normalize(_e616);
                let _e618 = global_16;
                let _e619 = _e618.xyz;
                let _e620 = dot(_e617, _e619);
                let _e626 = ((_e620 / max(length((_e619 - (_e617 * _e620))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e593.x, _e591.x, _e587.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_109 = (vec2<f32>(_e593.y, _e591.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e626) < -2f) {
                    phi_28531_ = 0f;
                    break;
                }
                let _e629 = global_17;
                let _e630 = (_e629 * (4f * exp2(((_e605 - (floor((_e605 / 32f)) * 32f)) * 0.33333334f))));
                let _e631 = floor(_e630);
                let _e632 = (_e630 - _e631);
                let _e636 = ((_e632 * _e632) * (vec3<f32>(3f, 3f, 3f) - (_e632 * 2f)));
                let _e638 = bitcast<vec3<u32>>(vec3<i32>(_e631));
                let _e647 = ((((_e638.x * 1597334677u) ^ (_e638.y * 3812015801u)) ^ (_e638.z * 2798796415u)) * 1597334677u);
                let _e656 = bitcast<vec3<u32>>(vec3<i32>((_e631 + vec3<f32>(1f, 0f, 0f))));
                let _e665 = ((((_e656.x * 1597334677u) ^ (_e656.y * 3812015801u)) ^ (_e656.z * 2798796415u)) * 1597334677u);
                let _e676 = bitcast<vec3<u32>>(vec3<i32>((_e631 + vec3<f32>(0f, 1f, 0f))));
                let _e685 = ((((_e676.x * 1597334677u) ^ (_e676.y * 3812015801u)) ^ (_e676.z * 2798796415u)) * 1597334677u);
                let _e694 = bitcast<vec3<u32>>(vec3<i32>((_e631 + vec3<f32>(1f, 1f, 0f))));
                let _e703 = ((((_e694.x * 1597334677u) ^ (_e694.y * 3812015801u)) ^ (_e694.z * 2798796415u)) * 1597334677u);
                let _e715 = bitcast<vec3<u32>>(vec3<i32>((_e631 + vec3<f32>(0f, 0f, 1f))));
                let _e724 = ((((_e715.x * 1597334677u) ^ (_e715.y * 3812015801u)) ^ (_e715.z * 2798796415u)) * 1597334677u);
                let _e733 = bitcast<vec3<u32>>(vec3<i32>((_e631 + vec3<f32>(1f, 0f, 1f))));
                let _e742 = ((((_e733.x * 1597334677u) ^ (_e733.y * 3812015801u)) ^ (_e733.z * 2798796415u)) * 1597334677u);
                let _e752 = bitcast<vec3<u32>>(vec3<i32>((_e631 + vec3<f32>(0f, 1f, 1f))));
                let _e761 = ((((_e752.x * 1597334677u) ^ (_e752.y * 3812015801u)) ^ (_e752.z * 2798796415u)) * 1597334677u);
                let _e770 = bitcast<vec3<u32>>(vec3<i32>((_e631 + vec3<f32>(1f, 1f, 1f))));
                let _e779 = ((((_e770.x * 1597334677u) ^ (_e770.y * 3812015801u)) ^ (_e770.z * 2798796415u)) * 1597334677u);
                let _e792 = ((_e630 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e793 = floor(_e792);
                let _e794 = (_e792 - _e793);
                let _e798 = ((_e794 * _e794) * (vec3<f32>(3f, 3f, 3f) - (_e794 * 2f)));
                let _e800 = bitcast<vec3<u32>>(vec3<i32>(_e793));
                let _e809 = ((((_e800.x * 1597334677u) ^ (_e800.y * 3812015801u)) ^ (_e800.z * 2798796415u)) * 1597334677u);
                let _e818 = bitcast<vec3<u32>>(vec3<i32>((_e793 + vec3<f32>(1f, 0f, 0f))));
                let _e827 = ((((_e818.x * 1597334677u) ^ (_e818.y * 3812015801u)) ^ (_e818.z * 2798796415u)) * 1597334677u);
                let _e838 = bitcast<vec3<u32>>(vec3<i32>((_e793 + vec3<f32>(0f, 1f, 0f))));
                let _e847 = ((((_e838.x * 1597334677u) ^ (_e838.y * 3812015801u)) ^ (_e838.z * 2798796415u)) * 1597334677u);
                let _e856 = bitcast<vec3<u32>>(vec3<i32>((_e793 + vec3<f32>(1f, 1f, 0f))));
                let _e865 = ((((_e856.x * 1597334677u) ^ (_e856.y * 3812015801u)) ^ (_e856.z * 2798796415u)) * 1597334677u);
                let _e877 = bitcast<vec3<u32>>(vec3<i32>((_e793 + vec3<f32>(0f, 0f, 1f))));
                let _e886 = ((((_e877.x * 1597334677u) ^ (_e877.y * 3812015801u)) ^ (_e877.z * 2798796415u)) * 1597334677u);
                let _e895 = bitcast<vec3<u32>>(vec3<i32>((_e793 + vec3<f32>(1f, 0f, 1f))));
                let _e904 = ((((_e895.x * 1597334677u) ^ (_e895.y * 3812015801u)) ^ (_e895.z * 2798796415u)) * 1597334677u);
                let _e914 = bitcast<vec3<u32>>(vec3<i32>((_e793 + vec3<f32>(0f, 1f, 1f))));
                let _e923 = ((((_e914.x * 1597334677u) ^ (_e914.y * 3812015801u)) ^ (_e914.z * 2798796415u)) * 1597334677u);
                let _e932 = bitcast<vec3<u32>>(vec3<i32>((_e793 + vec3<f32>(1f, 1f, 1f))));
                let _e941 = ((((_e932.x * 1597334677u) ^ (_e932.y * 3812015801u)) ^ (_e932.z * 2798796415u)) * 1597334677u);
                let _e954 = mix(0.45f, 0.05f, _e612);
                phi_28531_ = smoothstep(-(_e954), _e954, ((_e626 + -24.45f) + ((((mix(mix(mix((f32(((_e647 ^ (_e647 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e665 ^ (_e665 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e636.x), mix((f32(((_e685 ^ (_e685 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e703 ^ (_e703 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e636.x), _e636.y), mix(mix((f32(((_e724 ^ (_e724 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e742 ^ (_e742 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e636.x), mix((f32(((_e761 ^ (_e761 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e779 ^ (_e779 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e636.x), _e636.y), _e636.z) * 0.65f) + (mix(mix(mix((f32(((_e809 ^ (_e809 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e827 ^ (_e827 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e798.x), mix((f32(((_e847 ^ (_e847 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e865 ^ (_e865 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e798.x), _e798.y), mix(mix((f32(((_e886 ^ (_e886 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e904 ^ (_e904 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e798.x), mix((f32(((_e923 ^ (_e923 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e941 ^ (_e941 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e798.x), _e798.y), _e798.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e612))));
                break;
            }
        }
        let _e963 = phi_28531_;
        let _e965 = local_28;
        let _e10467 = local_109;
        phi_29702_ = _e10467;
        phi_29617_ = _e963;
        phi_28728_ = mix(_e575, ((_e531 * _e965) * mix(vec3<f32>(1f, 1f, 1f), (_e536 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e963));
    }
    let _e973 = phi_29702_;
    let _e975 = phi_29617_;
    let _e977 = phi_28728_;
    let _e978 = global_8;
    let _e979 = normalize(_e978);
    let _e982 = global_15.member_6[3u];
    let _e983 = (_e982 < -0.5f);
    phi_29489_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_28545_ = _e527;
    phi_28537_ = _e979;
    if _e983 {
        let _e984 = textureSample(global_27, global_12, _e357);
        let _e985 = global_16;
        let _e986 = _e985.xyz;
        let _e989 = (_e986 - (_e979 * dot(_e979, _e986)));
        phi_28536_ = _e979;
        if (dot(_e989, _e989) > 0.000000000001f) {
            let _e992 = normalize(_e989);
            let _e995 = global_16[3u];
            phi_28536_ = normalize((((_e992 * ((_e984.x * 2f) - 1f)) + ((cross(_e979, _e992) * select(1f, -1f, (_e995 < 0f))) * ((_e984.y * 2f) - 1f))) + (_e979 * ((_e984.z * 2f) - 1f))));
        }
        let _e1015 = phi_28536_;
        phi_28563_ = _e527;
        if _e375 {
            let _e1016 = global_18;
            let _e1017 = global_19;
            let _e1018 = global_20;
            phi_28563_ = normalize((transpose(mat3x3<f32>(_e1016, _e1017, _e1018)) * _e1015));
        }
        let _e1024 = phi_28563_;
        phi_29489_ = _e984;
        phi_28545_ = _e1024;
        phi_28537_ = _e1015;
    }
    let _e1026 = phi_29489_;
    let _e1028 = phi_28545_;
    let _e1030 = phi_28537_;
    let _e1033 = global_15.member_6[1u];
    let _e1034 = (_e1033 > 0.5f);
    if (_e1034 && _e375) {
        let _e1038 = global_15.member_7[1u];
        let _e1041 = ((_e1038 > 0.5f) && (_e1038 < 1.5f));
        let _e1043 = sign((_e1028 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_28669_ = vec3<f32>(0f, 0f, 0f);
        if (_e525.x > 0f) {
            let _e1046 = vec3(_e1041);
            let _e1047 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1046);
            let _e1048 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1046);
            let _e1050 = vec3<f32>(_e1043.x, 0f, 0f);
            let _e1053 = textureSampleGrad(global_21, global_12, _e523, _e521.xy, _e521.zw);
            let _e1056 = global_15.member_6[2u];
            if (_e1056 > 0.5f) {
                if (_e1056 > 1.5f) {
                    phi_28618_ = _e1053.xw;
                } else {
                    phi_28618_ = _e1053.xy;
                }
                let _e1062 = phi_28618_;
                let _e1064 = ((_e1062 * 2f) - vec2<f32>(1f, 1f));
                phi_28619_ = vec3<f32>(_e1064.x, _e1064.y, sqrt(clamp((1f - dot(_e1064, _e1064)), 0f, 1f)));
            } else {
                phi_28619_ = ((_e1053.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1076 = phi_28619_;
            let _e1079 = global_15.member_4[2u];
            let _e1081 = (_e1076.xy * _e1079);
            let _e1086 = vec3<f32>(_e1081.x, _e1076.y, _e1076.z);
            let _e1096 = (vec3<f32>(dot(_e1028, _e1047), dot(_e1028, _e1048), dot(_e1028, _e1050)) + vec3<f32>(0f, 0f, 1f));
            let _e1097 = (vec3<f32>(_e1086.x, _e1081.y, _e1086.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1103 = (((_e1096 * dot(_e1096, _e1097)) / vec3(_e1096.z)) - _e1097);
            phi_28669_ = ((((_e1047 * _e1103.x) + (_e1048 * _e1103.y)) + (_e1050 * _e1103.z)) * _e525.x);
        }
        let _e1114 = phi_28669_;
        phi_28718_ = _e1114;
        if (_e525.y > 0f) {
            let _e1118 = vec3((_e1038 > 1.5f));
            let _e1119 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1118);
            let _e1120 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1118);
            let _e1122 = vec3<f32>(0f, _e1043.y, 0f);
            let _e1125 = textureSampleGrad(global_21, global_12, _e519, _e517.xy, _e517.zw);
            let _e1128 = global_15.member_6[2u];
            if (_e1128 > 0.5f) {
                if (_e1128 > 1.5f) {
                    phi_28662_ = _e1125.xw;
                } else {
                    phi_28662_ = _e1125.xy;
                }
                let _e1134 = phi_28662_;
                let _e1136 = ((_e1134 * 2f) - vec2<f32>(1f, 1f));
                phi_28663_ = vec3<f32>(_e1136.x, _e1136.y, sqrt(clamp((1f - dot(_e1136, _e1136)), 0f, 1f)));
            } else {
                phi_28663_ = ((_e1125.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1148 = phi_28663_;
            let _e1151 = global_15.member_4[2u];
            let _e1153 = (_e1148.xy * _e1151);
            let _e1158 = vec3<f32>(_e1153.x, _e1148.y, _e1148.z);
            let _e1168 = (vec3<f32>(dot(_e1028, _e1119), dot(_e1028, _e1120), dot(_e1028, _e1122)) + vec3<f32>(0f, 0f, 1f));
            let _e1169 = (vec3<f32>(_e1158.x, _e1153.y, _e1158.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1175 = (((_e1168 * dot(_e1168, _e1169)) / vec3(_e1168.z)) - _e1169);
            phi_28718_ = (_e1114 + ((((_e1119 * _e1175.x) + (_e1120 * _e1175.y)) + (_e1122 * _e1175.z)) * _e525.y));
        }
        let _e1187 = phi_28718_;
        phi_28719_ = _e1187;
        if (_e525.z > 0f) {
            let _e1190 = vec3(_e1041);
            let _e1191 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1190);
            let _e1192 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1190);
            let _e1194 = vec3<f32>(0f, 0f, _e1043.z);
            let _e1197 = textureSampleGrad(global_21, global_12, _e515, _e513.xy, _e513.zw);
            let _e1200 = global_15.member_6[2u];
            if (_e1200 > 0.5f) {
                if (_e1200 > 1.5f) {
                    phi_28711_ = _e1197.xw;
                } else {
                    phi_28711_ = _e1197.xy;
                }
                let _e1206 = phi_28711_;
                let _e1208 = ((_e1206 * 2f) - vec2<f32>(1f, 1f));
                phi_28712_ = vec3<f32>(_e1208.x, _e1208.y, sqrt(clamp((1f - dot(_e1208, _e1208)), 0f, 1f)));
            } else {
                phi_28712_ = ((_e1197.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1220 = phi_28712_;
            let _e1223 = global_15.member_4[2u];
            let _e1225 = (_e1220.xy * _e1223);
            let _e1230 = vec3<f32>(_e1225.x, _e1220.y, _e1220.z);
            let _e1240 = (vec3<f32>(dot(_e1028, _e1191), dot(_e1028, _e1192), dot(_e1028, _e1194)) + vec3<f32>(0f, 0f, 1f));
            let _e1241 = (vec3<f32>(_e1230.x, _e1225.y, _e1230.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1247 = (((_e1240 * dot(_e1240, _e1241)) / vec3(_e1240.z)) - _e1241);
            phi_28719_ = (_e1187 + ((((_e1191 * _e1247.x) + (_e1192 * _e1247.y)) + (_e1194 * _e1247.z)) * _e525.z));
        }
        let _e1259 = phi_28719_;
        let _e1260 = global_18;
        let _e1261 = global_19;
        let _e1262 = global_20;
        let _e1265 = cross(_e1260, _e1261);
        phi_28720_ = normalize(((mat3x3<f32>(cross(_e1261, _e1262), cross(_e1262, _e1260), _e1265) * _e1259) * select(1f, -1f, (dot(_e1265, _e1262) < 0f))));
    } else {
        phi_28721_ = _e1030;
        if _e1034 {
            let _e1273 = global_16;
            let _e1274 = _e1273.xyz;
            let _e1277 = (_e1274 - (_e1030 * dot(_e1030, _e1274)));
            phi_28722_ = _e1030;
            if (dot(_e1277, _e1277) > 0.000000000001f) {
                let _e1280 = normalize(_e1277);
                let _e1283 = global_16[3u];
                let _e1287 = textureSample(global_21, global_12, _e371);
                let _e1290 = global_15.member_6[2u];
                if (_e1290 > 0.5f) {
                    if (_e1290 > 1.5f) {
                        phi_28539_ = _e1287.xw;
                    } else {
                        phi_28539_ = _e1287.xy;
                    }
                    let _e1296 = phi_28539_;
                    let _e1298 = ((_e1296 * 2f) - vec2<f32>(1f, 1f));
                    phi_28540_ = vec3<f32>(_e1298.x, _e1298.y, sqrt(clamp((1f - dot(_e1298, _e1298)), 0f, 1f)));
                } else {
                    phi_28540_ = ((_e1287.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1310 = phi_28540_;
                let _e1313 = global_15.member_4[2u];
                let _e1315 = (_e1310.xy * _e1313);
                phi_28722_ = normalize((((_e1280 * _e1315.x) + ((cross(_e1030, _e1280) * select(1f, -1f, (_e1283 < 0f))) * _e1315.y)) + (_e1030 * _e1310.z)));
            }
            let _e1326 = phi_28722_;
            phi_28721_ = _e1326;
        }
        let _e1328 = phi_28721_;
        phi_28720_ = _e1328;
    }
    let _e1330 = phi_28720_;
    switch bitcast<i32>(0u) {
        default: {
            let _e1334 = global.member_38[0u];
            let _e1337 = global.member_38[1u];
            let _e1340 = global.member_38[2u];
            if (((_e1334 + _e1337) + _e1340) <= 0f) {
                phi_30782_ = vec2<f32>(0f, 0f);
                phi_29999_ = 0f;
                phi_29902_ = 0f;
                phi_29801_ = 0f;
                phi_28773_ = _e977;
                phi_28770_ = _e1330;
                break;
            }
            let _e1344 = global_9;
            let _e1346 = (_e979 * select(-1f, 1f, _e1344));
            let _e1347 = fwidth(_e1346);
            let _e1349 = global_10;
            let _e1350 = fwidth(_e1349);
            switch bitcast<i32>(0u) {
                default: {
                    let _e1357 = global.member_39[0u];
                    if (_e1357 < 0.5f) {
                        phi_28742_ = 1f;
                        break;
                    }
                    let _e1360 = global.member_37;
                    let _e1362 = (_e1349 + (_e1346 * 0.04f));
                    let _e1367 = (_e1360 * vec4<f32>(_e1362.x, _e1362.y, _e1362.z, 1f));
                    let _e1369 = (_e1367.x <= 0f);
                    phi_9143_ = _e1369;
                    if !(_e1369) {
                        phi_9143_ = (_e1367.y <= 0f);
                    }
                    let _e1374 = phi_9143_;
                    phi_9150_ = _e1374;
                    if !(_e1374) {
                        phi_9150_ = (_e1367.x >= 1f);
                    }
                    let _e1378 = phi_9150_;
                    phi_9157_ = _e1378;
                    if !(_e1378) {
                        phi_9157_ = (_e1367.y >= 1f);
                    }
                    let _e1383 = phi_9157_;
                    if _e1383 {
                        phi_28742_ = 1f;
                        break;
                    }
                    let _e1386 = ((_e1367.xy * _e1357) - vec2<f32>(0.5f, 0.5f));
                    let _e1387 = floor(_e1386);
                    let _e1388 = (_e1386 - _e1387);
                    let _e1389 = i32(_e1357);
                    phi_28741_ = 0i;
                    loop {
                        let _e1391 = phi_28741_;
                        if (_e1391 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1401 = clamp((vec2<i32>(_e1387) + vec2<i32>((_e1391 & 1i), (_e1391 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1389 - 1i)));
                            let _e1408 = global_7.member[((_e1401.y * _e1389) + _e1401.x)];
                            let _e1412 = global.member_39[3u];
                            local_27[_e1391] = select(0f, 1f, (_e1367.z <= (_e1408 + _e1412)));
                            phi_28741_ = (_e1391 + 1i);
                        }
                    }
                    let _e1419 = local_27[0i];
                    let _e1421 = local_27[1i];
                    let _e1425 = local_27[2i];
                    let _e1427 = local_27[3i];
                    phi_28742_ = mix(mix(_e1419, _e1421, _e1388.x), mix(_e1425, _e1427, _e1388.x), _e1388.y);
                    break;
                }
            }
            let _e1432 = phi_28742_;
            if (_e1432 <= 0f) {
                phi_30782_ = vec2<f32>(0f, 0f);
                phi_29999_ = 0f;
                phi_29902_ = 0f;
                phi_29801_ = 0f;
                phi_28773_ = _e977;
                phi_28770_ = _e1330;
                break;
            }
            let _e1435 = _e1349.xz;
            let _e1436 = (_e1435 * 1.3f);
            let _e1437 = floor(_e1436);
            let _e1438 = (_e1436 - _e1437);
            let _e1442 = ((_e1438 * _e1438) * (vec2<f32>(3f, 3f) - (_e1438 * 2f)));
            let _e1446 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1437)) + vec2<i32>(32768i, 32768i)));
            let _e1452 = (((_e1446.x * 1597334677u) ^ (_e1446.y * 3812015801u)) * 1597334677u);
            let _e1463 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1437 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1469 = (((_e1463.x * 1597334677u) ^ (_e1463.y * 3812015801u)) * 1597334677u);
            let _e1482 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1437 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1488 = (((_e1482.x * 1597334677u) ^ (_e1482.y * 3812015801u)) * 1597334677u);
            let _e1499 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1437 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1505 = (((_e1499.x * 1597334677u) ^ (_e1499.y * 3812015801u)) * 1597334677u);
            let _e1516 = (_e1435 * 6.1f);
            let _e1517 = floor(_e1516);
            let _e1518 = (_e1516 - _e1517);
            let _e1522 = ((_e1518 * _e1518) * (vec2<f32>(3f, 3f) - (_e1518 * 2f)));
            let _e1526 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1517)) + vec2<i32>(32768i, 32768i)));
            let _e1532 = (((_e1526.x * 1597334677u) ^ (_e1526.y * 3812015801u)) * 1597334677u);
            let _e1543 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1517 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1549 = (((_e1543.x * 1597334677u) ^ (_e1543.y * 3812015801u)) * 1597334677u);
            let _e1562 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1517 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1568 = (((_e1562.x * 1597334677u) ^ (_e1562.y * 3812015801u)) * 1597334677u);
            let _e1579 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1517 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1585 = (((_e1579.x * 1597334677u) ^ (_e1579.y * 3812015801u)) * 1597334677u);
            let _e1599 = (((mix(mix((f32(((_e1452 ^ (_e1452 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1469 ^ (_e1469 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1442.x), mix((f32(((_e1488 ^ (_e1488 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1505 ^ (_e1505 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1442.x), _e1442.y) * 0.65f) + (mix(mix((f32(((_e1532 ^ (_e1532 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1549 ^ (_e1549 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1522.x), mix((f32(((_e1568 ^ (_e1568 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1585 ^ (_e1585 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1522.x), _e1522.y) * 0.35f)) - 0.5f);
            let _e1606 = ((_e1340 * _e1432) * smoothstep(0f, 0.18f, ((mix(_e1346.y, _e1330.y, 0.35f) + (_e1599 * 0.4f)) - mix(1.05f, 0.05f, _e1340))));
            let _e1611 = (1f - _e1606);
            let _e1613 = (_e1435 * 0.35f);
            let _e1614 = floor(_e1613);
            let _e1615 = (_e1613 - _e1614);
            let _e1619 = ((_e1615 * _e1615) * (vec2<f32>(3f, 3f) - (_e1615 * 2f)));
            let _e1623 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1614)) + vec2<i32>(32768i, 32768i)));
            let _e1629 = (((_e1623.x * 1597334677u) ^ (_e1623.y * 3812015801u)) * 1597334677u);
            let _e1640 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1614 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1646 = (((_e1640.x * 1597334677u) ^ (_e1640.y * 3812015801u)) * 1597334677u);
            let _e1659 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1614 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1665 = (((_e1659.x * 1597334677u) ^ (_e1659.y * 3812015801u)) * 1597334677u);
            let _e1676 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1614 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1682 = (((_e1676.x * 1597334677u) ^ (_e1676.y * 3812015801u)) * 1597334677u);
            let _e1693 = (_e1435 * 1.4f);
            let _e1694 = floor(_e1693);
            let _e1695 = (_e1693 - _e1694);
            let _e1699 = ((_e1695 * _e1695) * (vec2<f32>(3f, 3f) - (_e1695 * 2f)));
            let _e1703 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1694)) + vec2<i32>(32768i, 32768i)));
            let _e1709 = (((_e1703.x * 1597334677u) ^ (_e1703.y * 3812015801u)) * 1597334677u);
            let _e1720 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1694 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1726 = (((_e1720.x * 1597334677u) ^ (_e1720.y * 3812015801u)) * 1597334677u);
            let _e1739 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1694 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1745 = (((_e1739.x * 1597334677u) ^ (_e1739.y * 3812015801u)) * 1597334677u);
            let _e1756 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1694 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1762 = (((_e1756.x * 1597334677u) ^ (_e1756.y * 3812015801u)) * 1597334677u);
            let _e1784 = ((((clamp((((_e1337 * 0.85f) - ((mix(mix((f32(((_e1629 ^ (_e1629 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1646 ^ (_e1646 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1619.x), mix((f32(((_e1665 ^ (_e1665 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1682 ^ (_e1682 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1619.x), _e1619.y) * 0.7f) + (mix(mix((f32(((_e1709 ^ (_e1709 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1726 ^ (_e1726 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1699.x), mix((f32(((_e1745 ^ (_e1745 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1762 ^ (_e1762 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1699.x), _e1699.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e1346.y)) * _e1432) * _e1611) * (1f - smoothstep(0.08f, 0.15f, (length(_e1347) / max(length(_e1350), 0.000001f)))));
            phi_30822_ = vec2<f32>(0f, 0f);
            phi_28758_ = _e1330;
            if (_e1784 > 0f) {
                let _e1789 = global.member_39[1u];
                if (_e1789 > 0f) {
                    let _e1793 = global.member_38[3u];
                    phi_28749_ = vec2<f32>(0f, 0f);
                    phi_28748_ = 0i;
                    loop {
                        let _e1795 = phi_28749_;
                        let _e1797 = phi_28748_;
                        local_29 = _e1795;
                        if (_e1797 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1799 = f32(_e1797);
                            let _e1802 = ((_e1435 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e1799));
                            let _e1803 = floor(_e1802);
                            let _e1811 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1803 + vec2<f32>(3.1f, 3.1f)) + vec2((_e1799 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1817 = (((_e1811.x * 1597334677u) ^ (_e1811.y * 3812015801u)) * 1597334677u);
                            let _e1831 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1803 + vec2<f32>(5.7f, 5.7f)) + vec2((_e1799 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1837 = (((_e1831.x * 1597334677u) ^ (_e1831.y * 3812015801u)) * 1597334677u);
                            let _e1848 = (fract(_e1802) - ((vec2<f32>((f32(((_e1817 ^ (_e1817 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1837 ^ (_e1837 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e1849 = length(_e1848);
                            let _e1852 = clamp((1f - (_e1849 * 2.6f)), 0f, 1f);
                            let _e1859 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1803 + vec2((_e1799 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1865 = (((_e1859.x * 1597334677u) ^ (_e1859.y * 3812015801u)) * 1597334677u);
                            let _e1876 = fract(((f32(((_e1865 ^ (_e1865 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e1793 * (1f + (0.13f * _e1799)))));
                            phi_28749_ = (_e1795 + (((_e1848 / vec2(max(_e1849, 0.0001f))) * ((clamp(((0.2f + (_e1789 * 0.8f)) - _e1876), 0f, 1f) * _e1852) * sin((clamp((((_e1876 - 1f) + _e1852) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_28748_ = (_e1797 + 1i);
                        }
                    }
                    let _e1897 = local_29;
                    phi_28750_ = (_e1897 * _e1789);
                } else {
                    phi_28750_ = vec2<f32>(0f, 0f);
                }
                let _e1900 = phi_28750_;
                phi_30822_ = (_e1900 * _e1784);
                phi_28758_ = normalize(mix(_e1330, normalize((_e1346 + vec3<f32>(_e1900.x, 0f, _e1900.y))), vec3(_e1784)));
            }
            let _e1911 = phi_30822_;
            let _e1913 = phi_28758_;
            phi_28774_ = _e977;
            phi_28771_ = _e1913;
            if (_e1606 > 0f) {
                let _e1915 = (_e1516 + vec2<f32>(7f, 7f));
                let _e1916 = floor(_e1915);
                let _e1917 = (_e1915 - _e1916);
                let _e1921 = ((_e1917 * _e1917) * (vec2<f32>(3f, 3f) - (_e1917 * 2f)));
                let _e1925 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1916)) + vec2<i32>(32768i, 32768i)));
                let _e1931 = (((_e1925.x * 1597334677u) ^ (_e1925.y * 3812015801u)) * 1597334677u);
                let _e1942 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1916 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1948 = (((_e1942.x * 1597334677u) ^ (_e1942.y * 3812015801u)) * 1597334677u);
                let _e1961 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1916 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1967 = (((_e1961.x * 1597334677u) ^ (_e1961.y * 3812015801u)) * 1597334677u);
                let _e1978 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1916 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1984 = (((_e1978.x * 1597334677u) ^ (_e1978.y * 3812015801u)) * 1597334677u);
                let _e2005 = global.member_39[2u];
                if (_e2005 > 0f) {
                    phi_28759_ = (vec3(_e2005) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_28759_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e2010 = phi_28759_;
                phi_28774_ = mix(_e977, _e2010, vec3(_e1606));
                phi_28771_ = normalize(mix(_e1913, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e1599, 0f, (mix(mix((f32(((_e1931 ^ (_e1931 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1948 ^ (_e1948 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1921.x), mix((f32(((_e1967 ^ (_e1967 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1984 ^ (_e1984 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1921.x), _e1921.y) - 0.5f)) * 0.25f))), vec3((_e1606 * 0.85f))));
            }
            let _e2014 = phi_28774_;
            let _e2016 = phi_28771_;
            phi_30782_ = _e1911;
            phi_29999_ = _e1784;
            phi_29902_ = _e1606;
            phi_29801_ = max((((_e1334 * _e1432) * mix(0.55f, 1f, clamp(_e1346.y, 0f, 1f))) * _e1611), _e1784);
            phi_28773_ = _e2014;
            phi_28770_ = _e2016;
            break;
        }
    }
    let _e2018 = phi_30782_;
    let _e2020 = phi_29999_;
    let _e2022 = phi_29902_;
    let _e2024 = phi_29801_;
    let _e2026 = phi_28773_;
    let _e2028 = phi_28770_;
    let _e2031 = global_15.member_5[3u];
    let _e2032 = (_e2031 > 0.5f);
    if _e2032 {
        let _e2035 = global_15.member_1[2u];
        phi_28775_ = clamp(_e2035, 0f, 1f);
    } else {
        phi_28775_ = 0f;
    }
    let _e2038 = phi_28775_;
    phi_6150_ = _e2032;
    if _e2032 {
        let _e2039 = global_9;
        phi_6150_ = !(_e2039);
    }
    let _e2042 = phi_6150_;
    phi_28887_ = _e2028;
    if (_e2042 && (_e2038 <= 0f)) {
        phi_28887_ = -(_e2028);
    }
    let _e2047 = phi_28887_;
    let _e2049 = global.member_4;
    let _e2051 = normalize(_e2049.xyz);
    let _e2053 = global.member_6;
    let _e2054 = _e2053.xyz;
    let _e2055 = global_10;
    let _e2056 = (_e2054 - _e2055);
    let _e2057 = normalize(_e2056);
    let _e2059 = normalize((_e2051 + _e2057));
    let _e2060 = global_9;
    let _e2062 = (_e979 * select(-1f, 1f, _e2060));
    let _e2064 = global_32[0u];
    let _e2065 = (_e2064 > 0.5f);
    let _e2068 = global.member_5[3u];
    phi_30133_ = 1f;
    phi_29778_ = _e2026;
    if ((_e2068 > 0.5f) && _e2065) {
        switch bitcast<i32>(0u) {
            default: {
                let _e2074 = global.member_21[0u];
                let _e2075 = i32(_e2074);
                let _e2077 = global.member_20;
                let _e2082 = global.member_20[3u];
                let _e2083 = (dot(_e2077.xyz, _e2055) + _e2082);
                phi_28778_ = 0i;
                local_49 = _e2083;
                local_50 = _e2083;
                local_51 = _e2083;
                loop {
                    let _e2085 = phi_28778_;
                    local_30 = _e2085;
                    local_31 = _e2085;
                    local_32 = _e2085;
                    local_33 = _e2085;
                    local_34 = _e2085;
                    local_35 = _e2085;
                    local_36 = _e2085;
                    local_41 = _e2085;
                    local_42 = _e2085;
                    local_43 = _e2085;
                    let _e2087 = (_e2085 < (_e2075 - 1i));
                    phi_10196_ = _e2087;
                    if _e2087 {
                        let _e2090 = global.member_16[_e2085];
                        phi_10196_ = (_e2083 > _e2090);
                    }
                    let _e2093 = phi_10196_;
                    if _e2093 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_28778_ = (_e2085 + 1i);
                    }
                }
                let _e2097 = local_30;
                let _e2099 = global.member_16[_e2097];
                if (_e2083 > _e2099) {
                    phi_28856_ = vec3<f32>(1f, 1f, 1f);
                    phi_28855_ = 1f;
                    break;
                }
                let _e2101 = dot(_e2062, _e2051);
                let _e2105 = sqrt(max((1f - (_e2101 * _e2101)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2109 = global.member_25[2u];
                        let _e2110 = (_e2109 <= 0f);
                        local_37 = _e2109;
                        local_44 = _e2110;
                        local_45 = _e2109;
                        if _e2110 {
                            let _e2113 = global.member_22[2u];
                            phi_28780_ = _e2113;
                            break;
                        }
                        let _e2116 = global.member_14[0i];
                        let _e2119 = local_31;
                        let _e2121 = global.member_14[_e2119];
                        let _e2141 = global.member_25[3u];
                        phi_28780_ = max((_e2141 * (length(vec3<f32>(_e2121[0].x, _e2121[1].x, _e2121[2].x)) / length(vec3<f32>(_e2116[0].x, _e2116[1].x, _e2116[2].x)))), min(_e2141, 1f));
                        break;
                    }
                }
                let _e2146 = phi_28780_;
                let _e2149 = local_32;
                let _e2151 = global.member_18[_e2149];
                let _e2156 = (_e2055 + (_e2062 * (_e2151 * (1f + (_e2146 * _e2105)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2160 = local_33;
                        let _e2162 = global.member_14[_e2160];
                        let _e2167 = (_e2162 * vec4<f32>(_e2156.x, _e2156.y, _e2156.z, 1f));
                        let _e2169 = (_e2167.x < 0f);
                        phi_10386_ = _e2169;
                        if !(_e2169) {
                            phi_10386_ = (_e2167.x > 1f);
                        }
                        let _e2173 = phi_10386_;
                        phi_10393_ = _e2173;
                        if !(_e2173) {
                            phi_10393_ = (_e2167.y < 0f);
                        }
                        let _e2178 = phi_10393_;
                        phi_10400_ = _e2178;
                        if !(_e2178) {
                            phi_10400_ = (_e2167.y > 1f);
                        }
                        let _e2183 = phi_10400_;
                        if _e2183 {
                            phi_28798_ = 1f;
                            break;
                        }
                        let _e2185 = local_34;
                        let _e2189 = local_35;
                        let _e2195 = global.member_23;
                        let _e2196 = _e2195.xy;
                        let _e2197 = (vec2<f32>(f32((_e2185 & 1i)), f32((_e2189 >> bitcast<u32>(1i)))) * _e2196);
                        let _e2202 = local_36;
                        let _e2204 = global.member_19[_e2202];
                        let _e2205 = (min(_e2167.z, 1f) - _e2204);
                        let _e2208 = (_e2197 + (_e2167.xy * _e2196));
                        let _e2210 = global.member_22;
                        let _e2211 = _e2210.xy;
                        let _e2212 = (_e2211 * 0.5f);
                        let _e2213 = (_e2197 + _e2212);
                        let _e2215 = ((_e2197 + _e2196) - _e2212);
                        let _e2220 = vec4<f32>(_e2213.x, _e2213.y, _e2215.x, _e2215.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2223 = local_37;
                                let _e2224 = i32(_e2223);
                                if (_e2224 > 0i) {
                                    let _e2227 = global_3;
                                    let _e2231 = global.member_10[3u];
                                    let _e2239 = (fract((52.982918f * fract(dot((_e2227.xy + vec2((5.588238f * _e2231))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_28797_ = vec2<f32>(cos(_e2239), sin(_e2239));
                                    phi_28795_ = 0f;
                                    phi_28794_ = 0f;
                                    phi_28793_ = 0i;
                                    loop {
                                        let _e2246 = phi_28797_;
                                        let _e2248 = phi_28795_;
                                        let _e2250 = phi_28794_;
                                        let _e2252 = phi_28793_;
                                        local_38 = _e2250;
                                        local_39 = _e2248;
                                        if (_e2252 < _e2224) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e2256 = ((f32(_e2252) + 0.5f) * (1f / f32(_e2224)));
                                            let _e2260 = (1f - (0.5f * _e2256));
                                            let _e2265 = clamp((_e2208 + ((_e2246 * sqrt(_e2256)) * (_e2211 * _e2146))), _e2220.xy, _e2220.zw);
                                            let _e2270 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2265.x, _e2265.y, _e2205).xy, _e2205);
                                            phi_28797_ = vec2<f32>(((_e2246.x * -0.7373688f) - (_e2246.y * 0.6754903f)), ((_e2246.x * 0.6754903f) + (_e2246.y * -0.7373688f)));
                                            phi_28795_ = (_e2248 + _e2260);
                                            phi_28794_ = (_e2250 + (_e2260 * _e2270));
                                            phi_28793_ = (_e2252 + 1i);
                                        }
                                    }
                                    let _e2285 = local_38;
                                    let _e2287 = local_39;
                                    phi_28796_ = (_e2285 / _e2287);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2292 = global.member_22[2u];
                                        let _e2293 = i32(_e2292);
                                        if (_e2293 <= 0i) {
                                            let _e2297 = clamp(_e2208, _e2220.xy, _e2220.zw);
                                            let _e2302 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2297.x, _e2297.y, _e2205).xy, _e2205);
                                            phi_28792_ = _e2302;
                                            break;
                                        }
                                        let _e2304 = ((_e2208 / _e2211) + vec2<f32>(0.5f, 0.5f));
                                        let _e2305 = floor(_e2304);
                                        let _e2306 = (_e2304 - _e2305);
                                        let _e2308 = (_e2293 == 1i);
                                        if _e2308 {
                                            let _e2309 = (_e2306 * 2f);
                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e2309);
                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e2309);
                                            let _e2315 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e2306) / _e2315) - vec2<f32>(1f, 1f));
                                            let _e2319 = local_23[1i];
                                            local_24[1i] = ((_e2306 / _e2319) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2323 = (_e2306 * 3f);
                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e2323);
                                            local_23[1i] = vec2<f32>(7f, 7f);
                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e2323);
                                            let _e2331 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e2306 * 2f)) / _e2331) - vec2<f32>(2f, 2f));
                                            let _e2336 = local_23[1i];
                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e2306) / _e2336);
                                            let _e2339 = local_23[2i];
                                            local_24[2i] = ((_e2306 / _e2339) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2344 = select(3i, 2i, _e2308);
                                        phi_28785_ = 0f;
                                        phi_28782_ = 0i;
                                        loop {
                                            let _e2346 = phi_28785_;
                                            let _e2348 = phi_28782_;
                                            local_40 = _e2346;
                                            if (_e2348 < _e2344) {
                                                phi_28791_ = _e2346;
                                                phi_28788_ = 0i;
                                                loop {
                                                    let _e2351 = phi_28791_;
                                                    let _e2353 = phi_28788_;
                                                    local_110 = _e2351;
                                                    if (_e2353 < _e2344) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2357 = local_24[_e2353][0u];
                                                        let _e2360 = local_24[_e2348][1u];
                                                        let _e2366 = clamp((_e2211 * ((_e2305 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2357, _e2360))), _e2220.xy, _e2220.zw);
                                                        let _e2369 = local_23[_e2353][0u];
                                                        let _e2372 = local_23[_e2348][1u];
                                                        let _e2378 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2366.x, _e2366.y, _e2205).xy, _e2205);
                                                        phi_28791_ = (_e2351 + ((_e2369 * _e2372) * _e2378));
                                                        phi_28788_ = (_e2353 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e10534 = local_110;
                                                phi_28785_ = _e10534;
                                                phi_28782_ = (_e2348 + 1i);
                                            }
                                        }
                                        let _e2384 = local_40;
                                        phi_28792_ = (_e2384 * select(0.0069444445f, 0.0625f, _e2308));
                                        break;
                                    }
                                }
                                let _e2387 = phi_28792_;
                                phi_28796_ = _e2387;
                                break;
                            }
                        }
                        let _e2389 = phi_28796_;
                        phi_28798_ = _e2389;
                        break;
                    }
                }
                let _e2391 = phi_28798_;
                local_25 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e2393 = local_41;
                let _e2395 = local_25[_e2393];
                let _e2398 = local_42;
                let _e2400 = global.member_17[_e2398];
                phi_28853_ = _e2391;
                phi_28850_ = _e2395;
                if (_e2083 > _e2400) {
                    let _e2404 = ((_e2083 - _e2400) / (_e2099 - _e2400));
                    let _e2406 = local_43;
                    let _e2407 = (_e2406 + 1i);
                    if (_e2407 < _e2075) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2411 = local_44;
                                if _e2411 {
                                    let _e2414 = global.member_22[2u];
                                    phi_28809_ = _e2414;
                                    break;
                                }
                                let _e2417 = global.member_14[0i];
                                let _e2420 = global.member_14[_e2407];
                                let _e2440 = global.member_25[3u];
                                phi_28809_ = max((_e2440 * (length(vec3<f32>(_e2420[0].x, _e2420[1].x, _e2420[2].x)) / length(vec3<f32>(_e2417[0].x, _e2417[1].x, _e2417[2].x)))), min(_e2440, 1f));
                                break;
                            }
                        }
                        let _e2445 = phi_28809_;
                        let _e2448 = global.member_18[_e2407];
                        let _e2453 = (_e2055 + (_e2062 * (_e2448 * (1f + (_e2445 * _e2105)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2457 = global.member_14[_e2407];
                                let _e2462 = (_e2457 * vec4<f32>(_e2453.x, _e2453.y, _e2453.z, 1f));
                                let _e2464 = (_e2462.x < 0f);
                                phi_10872_ = _e2464;
                                if !(_e2464) {
                                    phi_10872_ = (_e2462.x > 1f);
                                }
                                let _e2468 = phi_10872_;
                                phi_10879_ = _e2468;
                                if !(_e2468) {
                                    phi_10879_ = (_e2462.y < 0f);
                                }
                                let _e2473 = phi_10879_;
                                phi_10886_ = _e2473;
                                if !(_e2473) {
                                    phi_10886_ = (_e2462.y > 1f);
                                }
                                let _e2478 = phi_10886_;
                                if _e2478 {
                                    phi_28828_ = 1f;
                                    break;
                                }
                                let _e2486 = global.member_23;
                                let _e2487 = _e2486.xy;
                                let _e2488 = (vec2<f32>(f32((_e2407 & 1i)), f32((_e2407 >> bitcast<u32>(1i)))) * _e2487);
                                let _e2493 = global.member_19[_e2407];
                                let _e2494 = (min(_e2462.z, 1f) - _e2493);
                                let _e2497 = (_e2488 + (_e2462.xy * _e2487));
                                let _e2499 = global.member_22;
                                let _e2500 = _e2499.xy;
                                let _e2501 = (_e2500 * 0.5f);
                                let _e2502 = (_e2488 + _e2501);
                                let _e2504 = ((_e2488 + _e2487) - _e2501);
                                let _e2509 = vec4<f32>(_e2502.x, _e2502.y, _e2504.x, _e2504.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2512 = local_45;
                                        let _e2513 = i32(_e2512);
                                        if (_e2513 > 0i) {
                                            let _e2516 = global_3;
                                            let _e2520 = global.member_10[3u];
                                            let _e2528 = (fract((52.982918f * fract(dot((_e2516.xy + vec2((5.588238f * _e2520))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28827_ = vec2<f32>(cos(_e2528), sin(_e2528));
                                            phi_28825_ = 0f;
                                            phi_28824_ = 0f;
                                            phi_28823_ = 0i;
                                            loop {
                                                let _e2535 = phi_28827_;
                                                let _e2537 = phi_28825_;
                                                let _e2539 = phi_28824_;
                                                let _e2541 = phi_28823_;
                                                local_46 = _e2539;
                                                local_47 = _e2537;
                                                if (_e2541 < _e2513) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2545 = ((f32(_e2541) + 0.5f) * (1f / f32(_e2513)));
                                                    let _e2549 = (1f - (0.5f * _e2545));
                                                    let _e2554 = clamp((_e2497 + ((_e2535 * sqrt(_e2545)) * (_e2500 * _e2445))), _e2509.xy, _e2509.zw);
                                                    let _e2559 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2554.x, _e2554.y, _e2494).xy, _e2494);
                                                    phi_28827_ = vec2<f32>(((_e2535.x * -0.7373688f) - (_e2535.y * 0.6754903f)), ((_e2535.x * 0.6754903f) + (_e2535.y * -0.7373688f)));
                                                    phi_28825_ = (_e2537 + _e2549);
                                                    phi_28824_ = (_e2539 + (_e2549 * _e2559));
                                                    phi_28823_ = (_e2541 + 1i);
                                                }
                                            }
                                            let _e2574 = local_46;
                                            let _e2576 = local_47;
                                            phi_28826_ = (_e2574 / _e2576);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2581 = global.member_22[2u];
                                                let _e2582 = i32(_e2581);
                                                if (_e2582 <= 0i) {
                                                    let _e2586 = clamp(_e2497, _e2509.xy, _e2509.zw);
                                                    let _e2591 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2586.x, _e2586.y, _e2494).xy, _e2494);
                                                    phi_28822_ = _e2591;
                                                    break;
                                                }
                                                let _e2593 = ((_e2497 / _e2500) + vec2<f32>(0.5f, 0.5f));
                                                let _e2594 = floor(_e2593);
                                                let _e2595 = (_e2593 - _e2594);
                                                let _e2597 = (_e2582 == 1i);
                                                if _e2597 {
                                                    let _e2598 = (_e2595 * 2f);
                                                    local_21[0i] = (vec2<f32>(3f, 3f) - _e2598);
                                                    local_21[1i] = (vec2<f32>(1f, 1f) + _e2598);
                                                    let _e2604 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(2f, 2f) - _e2595) / _e2604) - vec2<f32>(1f, 1f));
                                                    let _e2608 = local_21[1i];
                                                    local_22[1i] = ((_e2595 / _e2608) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2612 = (_e2595 * 3f);
                                                    local_21[0i] = (vec2<f32>(4f, 4f) - _e2612);
                                                    local_21[1i] = vec2<f32>(7f, 7f);
                                                    local_21[2i] = (vec2<f32>(1f, 1f) + _e2612);
                                                    let _e2620 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(3f, 3f) - (_e2595 * 2f)) / _e2620) - vec2<f32>(2f, 2f));
                                                    let _e2625 = local_21[1i];
                                                    local_22[1i] = ((vec2<f32>(3f, 3f) + _e2595) / _e2625);
                                                    let _e2628 = local_21[2i];
                                                    local_22[2i] = ((_e2595 / _e2628) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2633 = select(3i, 2i, _e2597);
                                                phi_28815_ = 0f;
                                                phi_28812_ = 0i;
                                                loop {
                                                    let _e2635 = phi_28815_;
                                                    let _e2637 = phi_28812_;
                                                    local_48 = _e2635;
                                                    if (_e2637 < _e2633) {
                                                        phi_28821_ = _e2635;
                                                        phi_28818_ = 0i;
                                                        loop {
                                                            let _e2640 = phi_28821_;
                                                            let _e2642 = phi_28818_;
                                                            local_111 = _e2640;
                                                            if (_e2642 < _e2633) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2646 = local_22[_e2642][0u];
                                                                let _e2649 = local_22[_e2637][1u];
                                                                let _e2655 = clamp((_e2500 * ((_e2594 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2646, _e2649))), _e2509.xy, _e2509.zw);
                                                                let _e2658 = local_21[_e2642][0u];
                                                                let _e2661 = local_21[_e2637][1u];
                                                                let _e2667 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2655.x, _e2655.y, _e2494).xy, _e2494);
                                                                phi_28821_ = (_e2640 + ((_e2658 * _e2661) * _e2667));
                                                                phi_28818_ = (_e2642 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10559 = local_111;
                                                        phi_28815_ = _e10559;
                                                        phi_28812_ = (_e2637 + 1i);
                                                    }
                                                }
                                                let _e2673 = local_48;
                                                phi_28822_ = (_e2673 * select(0.0069444445f, 0.0625f, _e2597));
                                                break;
                                            }
                                        }
                                        let _e2676 = phi_28822_;
                                        phi_28826_ = _e2676;
                                        break;
                                    }
                                }
                                let _e2678 = phi_28826_;
                                phi_28828_ = _e2678;
                                break;
                            }
                        }
                        let _e2680 = phi_28828_;
                        local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2683 = local_26[_e2407];
                        phi_28854_ = mix(_e2391, _e2680, _e2404);
                        phi_28851_ = mix(_e2395, _e2683, vec3(_e2404));
                    } else {
                        phi_28854_ = mix(_e2391, 1f, _e2404);
                        phi_28851_ = _e2395;
                    }
                    let _e2688 = phi_28854_;
                    let _e2690 = phi_28851_;
                    phi_28853_ = _e2688;
                    phi_28850_ = _e2690;
                }
                let _e2692 = phi_28853_;
                let _e2694 = phi_28850_;
                let _e2697 = global.member_22[3u];
                phi_28856_ = select(vec3<f32>(1f, 1f, 1f), _e2694, vec3((_e2697 > 0.5f)));
                phi_28855_ = _e2692;
                break;
            }
        }
        let _e2702 = phi_28856_;
        let _e2704 = phi_28855_;
        phi_30134_ = _e2704;
        if (_e2704 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2708 = smoothstep(0f, 0.05f, dot(_e2047, _e2051));
                    let _e2711 = global.member_21[1u];
                    if ((_e2711 < 0.5f) || (_e2708 <= 0f)) {
                        phi_28936_ = 1f;
                        break;
                    }
                    let _e2717 = global.member_24[3u];
                    let _e2718 = i32(_e2717);
                    let _e2719 = global_3;
                    let _e2721 = vec2<i32>(_e2719.xy);
                    let _e2731 = i32(_e2711);
                    let _e2733 = local_49;
                    let _e2737 = local_50;
                    phi_28916_ = 0f;
                    phi_28915_ = 255f;
                    phi_28914_ = 0f;
                    phi_28913_ = -1i;
                    phi_28923_ = (0.1f * _e2737);
                    loop {
                        let _e2740 = phi_28916_;
                        let _e2742 = phi_28915_;
                        let _e2744 = phi_28914_;
                        let _e2746 = phi_28913_;
                        let _e2748 = phi_28923_;
                        local_52 = _e2744;
                        local_53 = _e2744;
                        local_54 = _e2740;
                        local_55 = _e2742;
                        if (_e2746 <= 1i) {
                            phi_28931_ = _e2744;
                            phi_28927_ = _e2740;
                            phi_28922_ = _e2748;
                            phi_28918_ = -1i;
                            phi_32028_ = _e2742;
                            loop {
                                let _e2751 = phi_28931_;
                                let _e2753 = phi_28927_;
                                let _e2755 = phi_28922_;
                                let _e2757 = phi_28918_;
                                let _e2759 = phi_32028_;
                                local_112 = _e2753;
                                local_113 = _e2759;
                                local_114 = _e2751;
                                local_115 = _e2755;
                                if (_e2757 <= 1i) {
                                    let _e2762 = ((_e2721 >> bitcast<vec2<u32>>(vec2(_e2718))) + vec2<i32>(_e2757, _e2746));
                                    let _e2764 = (_e2762.x < 0i);
                                    phi_11375_ = _e2764;
                                    if !(_e2764) {
                                        phi_11375_ = (_e2762.y < 0i);
                                    }
                                    let _e2769 = phi_11375_;
                                    phi_11383_ = _e2769;
                                    if !(_e2769) {
                                        phi_11383_ = (_e2762.x >= _e2731);
                                    }
                                    let _e2773 = phi_11383_;
                                    if _e2773 {
                                        phi_32040_ = _e2751;
                                        phi_32039_ = _e2753;
                                        phi_32037_ = _e2755;
                                        phi_32029_ = _e2759;
                                        continue;
                                    }
                                    let _e2778 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2721) / vec2(f32((1i << bitcast<u32>(_e2718))))) - vec2<f32>(_e2762)))), vec2<f32>(0f, 0f));
                                    let _e2781 = (_e2778.x * _e2778.y);
                                    let _e2787 = global_4.member[((_e2762.y * _e2731) + _e2762.x)];
                                    let _e2791 = local_51;
                                    let _e2793 = abs((bitcast<f32>((_e2787 & 4294967040u)) - _e2791));
                                    let _e2794 = (_e2793 < _e2755);
                                    phi_32032_ = _e2759;
                                    if _e2794 {
                                        phi_32032_ = f32((_e2787 & 255u));
                                    }
                                    let _e2798 = phi_32032_;
                                    let _e2799 = select(_e2755, _e2793, _e2794);
                                    if ((_e2781 <= 0f) || (_e2793 > ((0.005f * _e2733) + 0.001f))) {
                                        phi_32040_ = _e2751;
                                        phi_32039_ = _e2753;
                                        phi_32037_ = _e2799;
                                        phi_32029_ = _e2798;
                                        continue;
                                    }
                                    phi_32040_ = (_e2751 + _e2781);
                                    phi_32039_ = (_e2753 + (_e2781 * f32((_e2787 & 255u))));
                                    phi_32037_ = _e2799;
                                    phi_32029_ = _e2798;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2809 = phi_32040_;
                                    let _e2811 = phi_32039_;
                                    let _e2813 = phi_32037_;
                                    let _e2815 = phi_32029_;
                                    phi_28931_ = _e2809;
                                    phi_28927_ = _e2811;
                                    phi_28922_ = _e2813;
                                    phi_28918_ = (_e2757 + 1i);
                                    phi_32028_ = _e2815;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e10577 = local_112;
                            phi_28916_ = _e10577;
                            let _e10580 = local_113;
                            phi_28915_ = _e10580;
                            let _e10583 = local_114;
                            phi_28914_ = _e10583;
                            phi_28913_ = (_e2746 + 1i);
                            let _e10587 = local_115;
                            phi_28923_ = _e10587;
                        }
                    }
                    let _e2819 = local_52;
                    if (_e2819 > 0f) {
                        let _e2822 = local_53;
                        let _e2825 = local_54;
                        phi_28917_ = (_e2825 / (255f * _e2822));
                    } else {
                        let _e2828 = local_55;
                        phi_28917_ = (_e2828 * 0.003921569f);
                    }
                    let _e2831 = phi_28917_;
                    phi_28936_ = mix(1f, _e2831, _e2708);
                    break;
                }
            }
            let _e2834 = phi_28936_;
            phi_30134_ = (_e2704 * _e2834);
        }
        let _e2837 = phi_30134_;
        phi_30133_ = _e2837;
        phi_29778_ = (_e2026 * _e2702);
    }
    let _e2840 = phi_30133_;
    let _e2842 = phi_29778_;
    let _e2844 = global.member_5;
    let _e2848 = global.member_4[3u];
    let _e2849 = (_e2844.xyz * _e2848);
    let _e2850 = (_e982 > 0.5f);
    if _e2850 {
        phi_29435_ = 1f;
    } else {
        let _e2853 = global_15.member_4[3u];
        if _e375 {
            phi_29306_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e525.x > 0f) {
                let _e2858 = textureSampleGrad(global_27, global_12, _e523, _e521.xy, _e521.zw);
                phi_29306_ = (_e2858 * _e525.x);
            }
            let _e2861 = phi_29306_;
            phi_29432_ = _e2861;
            if (_e525.y > 0f) {
                let _e2866 = textureSampleGrad(global_27, global_12, _e519, _e517.xy, _e517.zw);
                phi_29432_ = (_e2861 + (_e2866 * _e525.y));
            }
            let _e2870 = phi_29432_;
            phi_29433_ = _e2870;
            if (_e525.z > 0f) {
                let _e2875 = textureSampleGrad(global_27, global_12, _e515, _e513.xy, _e513.zw);
                phi_29433_ = (_e2870 + (_e2875 * _e525.z));
            }
            let _e2879 = phi_29433_;
            phi_29434_ = _e2879;
        } else {
            let _e2880 = textureSample(global_27, global_12, _e371);
            phi_29434_ = _e2880;
        }
        let _e2882 = phi_29434_;
        phi_29435_ = (1f + (_e2853 * (_e2882.x - 1f)));
    }
    let _e2888 = phi_29435_;
    phi_29553_ = _e2888;
    if _e983 {
        let _e2891 = global_15.member_4[3u];
        if _e375 {
            phi_29460_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e525.x > 0f) {
                let _e2896 = textureSampleGrad(global_33, global_12, _e523, _e521.xy, _e521.zw);
                phi_29460_ = (_e2896 * _e525.x);
            }
            let _e2899 = phi_29460_;
            phi_29472_ = _e2899;
            if (_e525.y > 0f) {
                let _e2904 = textureSampleGrad(global_33, global_12, _e519, _e517.xy, _e517.zw);
                phi_29472_ = (_e2899 + (_e2904 * _e525.y));
            }
            let _e2908 = phi_29472_;
            phi_29473_ = _e2908;
            if (_e525.z > 0f) {
                let _e2913 = textureSampleGrad(global_33, global_12, _e515, _e513.xy, _e513.zw);
                phi_29473_ = (_e2908 + (_e2913 * _e525.z));
            }
            let _e2917 = phi_29473_;
            phi_29474_ = _e2917;
        } else {
            let _e2918 = textureSample(global_33, global_12, _e371);
            phi_29474_ = _e2918;
        }
        let _e2920 = phi_29474_;
        phi_29553_ = ((1f + (_e2891 * (_e2920.x - 1f))) * _e1026.w);
    }
    let _e2928 = phi_29553_;
    let _e2930 = global_16[3u];
    let _e2931 = abs(_e2930);
    phi_30237_ = _e2928;
    if (_e2931 > 0f) {
        phi_30237_ = (_e2928 * min(_e2931, 1f));
    }
    let _e2936 = phi_30237_;
    if !(_e2032) {
        let _e2939 = (_e2842 * mix(1f, 0.55f, _e2024));
        let _e2940 = dot(_e2047, _e2051);
        let _e2947 = global_15.member_1[3u];
        let _e2951 = global_15.member_1[2u];
        let _e2958 = global.member_29[0u];
        if (_e2958 > 0.5f) {
            let _e2961 = global.member_29;
            let _e2968 = ((_e2961.z * _e2047.x) - (_e2961.w * _e2047.z));
            let _e2972 = ((_e2961.w * _e2047.x) + (_e2961.z * _e2047.z));
            let _e2976 = (1.092548f * _e2968);
            local_20 = array<f32, 9>(0.282095f, (0.488603f * _e2047.y), (0.488603f * _e2972), (0.488603f * _e2968), (_e2976 * _e2047.y), ((1.092548f * _e2047.y) * _e2972), (0.315392f * (((3f * _e2972) * _e2972) - 1f)), (_e2976 * _e2972), (0.546274f * ((_e2968 * _e2968) - (_e2047.y * _e2047.y))));
            phi_31315_ = vec3<f32>(0f, 0f, 0f);
            phi_31314_ = 0i;
            loop {
                let _e2991 = phi_31315_;
                let _e2993 = phi_31314_;
                local_56 = _e2991;
                if (_e2993 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2997 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e2993, 0i)), 0i);
                    let _e3000 = local_20[_e2993];
                    phi_31315_ = (_e2991 + (_e2997.xyz * _e3000));
                    phi_31314_ = (_e2993 + 1i);
                }
            }
            let _e3005 = local_56;
            let _e3009 = global.member_29[1u];
            phi_31316_ = (max(_e3005, vec3<f32>(0f, 0f, 0f)) * _e3009);
        } else {
            let _e3012 = global.member_9;
            let _e3015 = global.member_8;
            let _e3024 = global.member_8[3u];
            phi_31316_ = (mix(_e3012.xyz, _e3015.xyz, vec3(((_e2047.y * 0.5f) + 0.5f))) * _e3024);
        }
        let _e3027 = phi_31316_;
        let _e3033 = ((_e2939 * ((_e3027 * _e2936) + ((_e2849 * max(_e2940, 0f)) * _e2840))) + ((_e2849 * ((pow(max(dot(_e2047, _e2059), 0f), _e2947) * _e2951) * step(0f, _e2940))) * _e2840));
        let _e3036 = global.member_34[1u];
        phi_31475_ = _e3033;
        phi_31445_ = _e3027;
        if (_e3036 > 0.5f) {
            let _e3041 = global.member_34[0u];
            phi_31326_ = _e3027;
            phi_31325_ = 0i;
            loop {
                let _e3044 = phi_31326_;
                let _e3046 = phi_31325_;
                local_57 = _e3044;
                local_116 = _e3044;
                if (_e3046 < i32(_e3036)) {
                    let _e3049 = (8i * (i32(_e3041) + _e3046));
                    let _e3053 = global_6.member[(_e3049 + 3i)];
                    let _e3054 = bitcast<vec4<f32>>(_e3053);
                    let _e3057 = global_6.member[_e3049];
                    let _e3058 = bitcast<vec4<f32>>(_e3057);
                    let _e3062 = global_6.member[(_e3049 + 1i)];
                    let _e3063 = bitcast<vec4<f32>>(_e3062);
                    let _e3067 = global_6.member[(_e3049 + 2i)];
                    let _e3068 = bitcast<vec4<f32>>(_e3067);
                    let _e3069 = _e3058.xyz;
                    let _e3073 = _e3063.xyz;
                    let _e3077 = _e3068.xyz;
                    let _e3081 = vec3<f32>((dot(_e3069, _e2055) + _e3058.w), (dot(_e3073, _e2055) + _e3063.w), (dot(_e3077, _e2055) + _e3068.w));
                    let _e3082 = _e3054.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e3086 = (_e3082 - abs(_e3081));
                            let _e3091 = min(_e3086.x, min(_e3086.y, _e3086.z));
                            if (_e3091 <= 0f) {
                                phi_32021_ = 0f;
                                break;
                            }
                            if (_e3054.w <= 0f) {
                                phi_32021_ = 1f;
                                break;
                            }
                            let _e3095 = min((_e3091 / _e3054.w), 1f);
                            phi_32021_ = ((_e3095 * _e3095) * (3f - (2f * _e3095)));
                            break;
                        }
                    }
                    let _e3101 = phi_32021_;
                    if (_e3101 <= 0f) {
                        phi_32103_ = _e3044;
                        continue;
                    }
                    let _e3106 = global_6.member[(_e3049 + 4i)];
                    let _e3108 = bitcast<vec4<f32>>(_e3106).xyz;
                    let _e3112 = global_6.member[(_e3049 + 5i)];
                    let _e3113 = bitcast<vec4<f32>>(_e3112);
                    let _e3118 = global_6.member[(_e3049 + 6i)][0u];
                    let _e3119 = bitcast<i32>(_e3118);
                    let _e3120 = dot(_e3069, _e2047);
                    let _e3121 = dot(_e3073, _e2047);
                    let _e3122 = dot(_e3077, _e2047);
                    let _e3123 = vec3<f32>(_e3120, _e3121, _e3122);
                    let _e3129 = ((_e2055 + (_e2047 * _e3113.x)) + (_e2057 * _e3113.y));
                    let _e3144 = clamp(((((vec3<f32>((dot(_e3069, _e3129) + _e3058.w), (dot(_e3073, _e3129) + _e3063.w), (dot(_e3077, _e3129) + _e3068.w)) + _e3082) / max((_e3082 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e3108) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e3108 - vec3<f32>(1f, 1f, 1f)));
                    let _e3145 = vec3<i32>(_e3108);
                    let _e3149 = min(vec3<i32>(_e3144), max((_e3145 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e3151 = (_e3144 - vec3<f32>(_e3149));
                    let _e3152 = (0.488603f * _e3121);
                    let _e3153 = (0.488603f * _e3122);
                    let _e3154 = (0.488603f * _e3120);
                    let _e3155 = (1.092548f * _e3120);
                    let _e3156 = (_e3155 * _e3121);
                    let _e3158 = ((1.092548f * _e3121) * _e3122);
                    let _e3162 = (0.315392f * (((3f * _e3122) * _e3122) - 1f));
                    let _e3163 = (_e3155 * _e3122);
                    let _e3167 = (0.546274f * ((_e3120 * _e3120) - (_e3121 * _e3121)));
                    let _e3168 = (_e3145 - vec3<i32>(1i, 1i, 1i));
                    let _e3169 = min(_e3149, _e3168);
                    let _e3180 = (_e3119 + ((_e3169.x + (_e3145.x * (_e3169.y + (_e3145.y * _e3169.z)))) * 4i));
                    let _e3181 = (vec3<f32>(1f, 1f, 1f) - _e3151);
                    let _e3188 = ((((((vec3<f32>(_e3169) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3108) * _e3082) * 2f) - _e3082) - _e3081);
                    let _e3194 = (dot((_e3188 * inverseSqrt(max(dot(_e3188, _e3188), 0.0000000001f))), _e3123) + 1f);
                    let _e3197 = (_e3181.x * _e3181.y);
                    let _e3204 = (_e3180 + 3i);
                    let _e3208 = global_6.member[_e3204][1u];
                    let _e3213 = (((_e3197 * _e3181.z) * ((0.25f * (_e3194 * _e3194)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3208).y > 0.5f)));
                    let _e3216 = global_6.member[_e3180];
                    let _e3220 = global_6.member[(_e3180 + 1i)];
                    let _e3224 = global_6.member[(_e3180 + 2i)];
                    let _e3227 = global_6.member[_e3204];
                    let _e3229 = unpack2x16float(_e3216.x);
                    let _e3231 = unpack2x16float(_e3216.y);
                    let _e3233 = unpack2x16float(_e3216.z);
                    let _e3235 = unpack2x16float(_e3216.w);
                    let _e3237 = unpack2x16float(_e3220.x);
                    let _e3239 = unpack2x16float(_e3220.y);
                    let _e3241 = unpack2x16float(_e3220.z);
                    let _e3243 = unpack2x16float(_e3220.w);
                    let _e3245 = unpack2x16float(_e3224.x);
                    let _e3247 = unpack2x16float(_e3224.y);
                    let _e3249 = unpack2x16float(_e3224.z);
                    let _e3251 = unpack2x16float(_e3224.w);
                    let _e3253 = unpack2x16float(_e3227.x);
                    let _e3309 = ((((((((((vec3<f32>(_e3229.x, _e3229.y, _e3231.x) * 0.282095f) + (vec3<f32>(_e3231.y, _e3233.x, _e3233.y) * _e3152)) + (vec3<f32>(_e3235.x, _e3235.y, _e3237.x) * _e3153)) + (vec3<f32>(_e3237.y, _e3239.x, _e3239.y) * _e3154)) + (vec3<f32>(_e3241.x, _e3241.y, _e3243.x) * _e3156)) + (vec3<f32>(_e3243.y, _e3245.x, _e3245.y) * _e3158)) + (vec3<f32>(_e3247.x, _e3247.y, _e3249.x) * _e3162)) + (vec3<f32>(_e3249.y, _e3251.x, _e3251.y) * _e3163)) + (vec3<f32>(_e3253.x, _e3253.y, unpack2x16float(_e3227.y).x) * _e3167)) * _e3213);
                    let _e3315 = min((_e3149 + vec3<i32>(1i, 0i, 0i)), _e3168);
                    let _e3324 = (_e3119 + ((_e3315.x + (_e3145.x * (_e3315.y + (_e3145.y * _e3315.z)))) * 4i));
                    let _e3331 = ((((((vec3<f32>(_e3315) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3108) * _e3082) * 2f) - _e3082) - _e3081);
                    let _e3337 = (dot((_e3331 * inverseSqrt(max(dot(_e3331, _e3331), 0.0000000001f))), _e3123) + 1f);
                    let _e3339 = (_e3151.x * _e3181.y);
                    let _e3345 = (_e3324 + 3i);
                    let _e3349 = global_6.member[_e3345][1u];
                    let _e3354 = (((_e3339 * _e3181.z) * ((0.25f * (_e3337 * _e3337)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3349).y > 0.5f)));
                    let _e3357 = global_6.member[_e3324];
                    let _e3361 = global_6.member[(_e3324 + 1i)];
                    let _e3365 = global_6.member[(_e3324 + 2i)];
                    let _e3368 = global_6.member[_e3345];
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
                    let _e3450 = ((((((((((vec3<f32>(_e3370.x, _e3370.y, _e3372.x) * 0.282095f) + (vec3<f32>(_e3372.y, _e3374.x, _e3374.y) * _e3152)) + (vec3<f32>(_e3376.x, _e3376.y, _e3378.x) * _e3153)) + (vec3<f32>(_e3378.y, _e3380.x, _e3380.y) * _e3154)) + (vec3<f32>(_e3382.x, _e3382.y, _e3384.x) * _e3156)) + (vec3<f32>(_e3384.y, _e3386.x, _e3386.y) * _e3158)) + (vec3<f32>(_e3388.x, _e3388.y, _e3390.x) * _e3162)) + (vec3<f32>(_e3390.y, _e3392.x, _e3392.y) * _e3163)) + (vec3<f32>(_e3394.x, _e3394.y, unpack2x16float(_e3368.y).x) * _e3167)) * _e3354);
                    let _e3457 = min((_e3149 + vec3<i32>(0i, 1i, 0i)), _e3168);
                    let _e3466 = (_e3119 + ((_e3457.x + (_e3145.x * (_e3457.y + (_e3145.y * _e3457.z)))) * 4i));
                    let _e3473 = ((((((vec3<f32>(_e3457) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3108) * _e3082) * 2f) - _e3082) - _e3081);
                    let _e3479 = (dot((_e3473 * inverseSqrt(max(dot(_e3473, _e3473), 0.0000000001f))), _e3123) + 1f);
                    let _e3481 = (_e3181.x * _e3151.y);
                    let _e3487 = (_e3466 + 3i);
                    let _e3491 = global_6.member[_e3487][1u];
                    let _e3496 = (((_e3481 * _e3181.z) * ((0.25f * (_e3479 * _e3479)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3491).y > 0.5f)));
                    let _e3499 = global_6.member[_e3466];
                    let _e3503 = global_6.member[(_e3466 + 1i)];
                    let _e3507 = global_6.member[(_e3466 + 2i)];
                    let _e3510 = global_6.member[_e3487];
                    let _e3512 = unpack2x16float(_e3499.x);
                    let _e3514 = unpack2x16float(_e3499.y);
                    let _e3516 = unpack2x16float(_e3499.z);
                    let _e3518 = unpack2x16float(_e3499.w);
                    let _e3520 = unpack2x16float(_e3503.x);
                    let _e3522 = unpack2x16float(_e3503.y);
                    let _e3524 = unpack2x16float(_e3503.z);
                    let _e3526 = unpack2x16float(_e3503.w);
                    let _e3528 = unpack2x16float(_e3507.x);
                    let _e3530 = unpack2x16float(_e3507.y);
                    let _e3532 = unpack2x16float(_e3507.z);
                    let _e3534 = unpack2x16float(_e3507.w);
                    let _e3536 = unpack2x16float(_e3510.x);
                    let _e3592 = ((((((((((vec3<f32>(_e3512.x, _e3512.y, _e3514.x) * 0.282095f) + (vec3<f32>(_e3514.y, _e3516.x, _e3516.y) * _e3152)) + (vec3<f32>(_e3518.x, _e3518.y, _e3520.x) * _e3153)) + (vec3<f32>(_e3520.y, _e3522.x, _e3522.y) * _e3154)) + (vec3<f32>(_e3524.x, _e3524.y, _e3526.x) * _e3156)) + (vec3<f32>(_e3526.y, _e3528.x, _e3528.y) * _e3158)) + (vec3<f32>(_e3530.x, _e3530.y, _e3532.x) * _e3162)) + (vec3<f32>(_e3532.y, _e3534.x, _e3534.y) * _e3163)) + (vec3<f32>(_e3536.x, _e3536.y, unpack2x16float(_e3510.y).x) * _e3167)) * _e3496);
                    let _e3599 = min((_e3149 + vec3<i32>(1i, 1i, 0i)), _e3168);
                    let _e3608 = (_e3119 + ((_e3599.x + (_e3145.x * (_e3599.y + (_e3145.y * _e3599.z)))) * 4i));
                    let _e3615 = ((((((vec3<f32>(_e3599) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3108) * _e3082) * 2f) - _e3082) - _e3081);
                    let _e3621 = (dot((_e3615 * inverseSqrt(max(dot(_e3615, _e3615), 0.0000000001f))), _e3123) + 1f);
                    let _e3622 = (_e3151.x * _e3151.y);
                    let _e3628 = (_e3608 + 3i);
                    let _e3632 = global_6.member[_e3628][1u];
                    let _e3637 = (((_e3622 * _e3181.z) * ((0.25f * (_e3621 * _e3621)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3632).y > 0.5f)));
                    let _e3640 = global_6.member[_e3608];
                    let _e3644 = global_6.member[(_e3608 + 1i)];
                    let _e3648 = global_6.member[(_e3608 + 2i)];
                    let _e3651 = global_6.member[_e3628];
                    let _e3653 = unpack2x16float(_e3640.x);
                    let _e3655 = unpack2x16float(_e3640.y);
                    let _e3657 = unpack2x16float(_e3640.z);
                    let _e3659 = unpack2x16float(_e3640.w);
                    let _e3661 = unpack2x16float(_e3644.x);
                    let _e3663 = unpack2x16float(_e3644.y);
                    let _e3665 = unpack2x16float(_e3644.z);
                    let _e3667 = unpack2x16float(_e3644.w);
                    let _e3669 = unpack2x16float(_e3648.x);
                    let _e3671 = unpack2x16float(_e3648.y);
                    let _e3673 = unpack2x16float(_e3648.z);
                    let _e3675 = unpack2x16float(_e3648.w);
                    let _e3677 = unpack2x16float(_e3651.x);
                    let _e3733 = ((((((((((vec3<f32>(_e3653.x, _e3653.y, _e3655.x) * 0.282095f) + (vec3<f32>(_e3655.y, _e3657.x, _e3657.y) * _e3152)) + (vec3<f32>(_e3659.x, _e3659.y, _e3661.x) * _e3153)) + (vec3<f32>(_e3661.y, _e3663.x, _e3663.y) * _e3154)) + (vec3<f32>(_e3665.x, _e3665.y, _e3667.x) * _e3156)) + (vec3<f32>(_e3667.y, _e3669.x, _e3669.y) * _e3158)) + (vec3<f32>(_e3671.x, _e3671.y, _e3673.x) * _e3162)) + (vec3<f32>(_e3673.y, _e3675.x, _e3675.y) * _e3163)) + (vec3<f32>(_e3677.x, _e3677.y, unpack2x16float(_e3651.y).x) * _e3167)) * _e3637);
                    let _e3740 = min((_e3149 + vec3<i32>(0i, 0i, 1i)), _e3168);
                    let _e3749 = (_e3119 + ((_e3740.x + (_e3145.x * (_e3740.y + (_e3145.y * _e3740.z)))) * 4i));
                    let _e3756 = ((((((vec3<f32>(_e3740) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3108) * _e3082) * 2f) - _e3082) - _e3081);
                    let _e3762 = (dot((_e3756 * inverseSqrt(max(dot(_e3756, _e3756), 0.0000000001f))), _e3123) + 1f);
                    let _e3769 = (_e3749 + 3i);
                    let _e3773 = global_6.member[_e3769][1u];
                    let _e3778 = (((_e3197 * _e3151.z) * ((0.25f * (_e3762 * _e3762)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3773).y > 0.5f)));
                    let _e3781 = global_6.member[_e3749];
                    let _e3785 = global_6.member[(_e3749 + 1i)];
                    let _e3789 = global_6.member[(_e3749 + 2i)];
                    let _e3792 = global_6.member[_e3769];
                    let _e3794 = unpack2x16float(_e3781.x);
                    let _e3796 = unpack2x16float(_e3781.y);
                    let _e3798 = unpack2x16float(_e3781.z);
                    let _e3800 = unpack2x16float(_e3781.w);
                    let _e3802 = unpack2x16float(_e3785.x);
                    let _e3804 = unpack2x16float(_e3785.y);
                    let _e3806 = unpack2x16float(_e3785.z);
                    let _e3808 = unpack2x16float(_e3785.w);
                    let _e3810 = unpack2x16float(_e3789.x);
                    let _e3812 = unpack2x16float(_e3789.y);
                    let _e3814 = unpack2x16float(_e3789.z);
                    let _e3816 = unpack2x16float(_e3789.w);
                    let _e3818 = unpack2x16float(_e3792.x);
                    let _e3874 = ((((((((((vec3<f32>(_e3794.x, _e3794.y, _e3796.x) * 0.282095f) + (vec3<f32>(_e3796.y, _e3798.x, _e3798.y) * _e3152)) + (vec3<f32>(_e3800.x, _e3800.y, _e3802.x) * _e3153)) + (vec3<f32>(_e3802.y, _e3804.x, _e3804.y) * _e3154)) + (vec3<f32>(_e3806.x, _e3806.y, _e3808.x) * _e3156)) + (vec3<f32>(_e3808.y, _e3810.x, _e3810.y) * _e3158)) + (vec3<f32>(_e3812.x, _e3812.y, _e3814.x) * _e3162)) + (vec3<f32>(_e3814.y, _e3816.x, _e3816.y) * _e3163)) + (vec3<f32>(_e3818.x, _e3818.y, unpack2x16float(_e3792.y).x) * _e3167)) * _e3778);
                    let _e3881 = min((_e3149 + vec3<i32>(1i, 0i, 1i)), _e3168);
                    let _e3890 = (_e3119 + ((_e3881.x + (_e3145.x * (_e3881.y + (_e3145.y * _e3881.z)))) * 4i));
                    let _e3897 = ((((((vec3<f32>(_e3881) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3108) * _e3082) * 2f) - _e3082) - _e3081);
                    let _e3903 = (dot((_e3897 * inverseSqrt(max(dot(_e3897, _e3897), 0.0000000001f))), _e3123) + 1f);
                    let _e3909 = (_e3890 + 3i);
                    let _e3913 = global_6.member[_e3909][1u];
                    let _e3918 = (((_e3339 * _e3151.z) * ((0.25f * (_e3903 * _e3903)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3913).y > 0.5f)));
                    let _e3921 = global_6.member[_e3890];
                    let _e3925 = global_6.member[(_e3890 + 1i)];
                    let _e3929 = global_6.member[(_e3890 + 2i)];
                    let _e3932 = global_6.member[_e3909];
                    let _e3934 = unpack2x16float(_e3921.x);
                    let _e3936 = unpack2x16float(_e3921.y);
                    let _e3938 = unpack2x16float(_e3921.z);
                    let _e3940 = unpack2x16float(_e3921.w);
                    let _e3942 = unpack2x16float(_e3925.x);
                    let _e3944 = unpack2x16float(_e3925.y);
                    let _e3946 = unpack2x16float(_e3925.z);
                    let _e3948 = unpack2x16float(_e3925.w);
                    let _e3950 = unpack2x16float(_e3929.x);
                    let _e3952 = unpack2x16float(_e3929.y);
                    let _e3954 = unpack2x16float(_e3929.z);
                    let _e3956 = unpack2x16float(_e3929.w);
                    let _e3958 = unpack2x16float(_e3932.x);
                    let _e4014 = ((((((((((vec3<f32>(_e3934.x, _e3934.y, _e3936.x) * 0.282095f) + (vec3<f32>(_e3936.y, _e3938.x, _e3938.y) * _e3152)) + (vec3<f32>(_e3940.x, _e3940.y, _e3942.x) * _e3153)) + (vec3<f32>(_e3942.y, _e3944.x, _e3944.y) * _e3154)) + (vec3<f32>(_e3946.x, _e3946.y, _e3948.x) * _e3156)) + (vec3<f32>(_e3948.y, _e3950.x, _e3950.y) * _e3158)) + (vec3<f32>(_e3952.x, _e3952.y, _e3954.x) * _e3162)) + (vec3<f32>(_e3954.y, _e3956.x, _e3956.y) * _e3163)) + (vec3<f32>(_e3958.x, _e3958.y, unpack2x16float(_e3932.y).x) * _e3167)) * _e3918);
                    let _e4021 = min((_e3149 + vec3<i32>(0i, 1i, 1i)), _e3168);
                    let _e4030 = (_e3119 + ((_e4021.x + (_e3145.x * (_e4021.y + (_e3145.y * _e4021.z)))) * 4i));
                    let _e4037 = ((((((vec3<f32>(_e4021) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3108) * _e3082) * 2f) - _e3082) - _e3081);
                    let _e4043 = (dot((_e4037 * inverseSqrt(max(dot(_e4037, _e4037), 0.0000000001f))), _e3123) + 1f);
                    let _e4049 = (_e4030 + 3i);
                    let _e4053 = global_6.member[_e4049][1u];
                    let _e4058 = (((_e3481 * _e3151.z) * ((0.25f * (_e4043 * _e4043)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4053).y > 0.5f)));
                    let _e4061 = global_6.member[_e4030];
                    let _e4065 = global_6.member[(_e4030 + 1i)];
                    let _e4069 = global_6.member[(_e4030 + 2i)];
                    let _e4072 = global_6.member[_e4049];
                    let _e4074 = unpack2x16float(_e4061.x);
                    let _e4076 = unpack2x16float(_e4061.y);
                    let _e4078 = unpack2x16float(_e4061.z);
                    let _e4080 = unpack2x16float(_e4061.w);
                    let _e4082 = unpack2x16float(_e4065.x);
                    let _e4084 = unpack2x16float(_e4065.y);
                    let _e4086 = unpack2x16float(_e4065.z);
                    let _e4088 = unpack2x16float(_e4065.w);
                    let _e4090 = unpack2x16float(_e4069.x);
                    let _e4092 = unpack2x16float(_e4069.y);
                    let _e4094 = unpack2x16float(_e4069.z);
                    let _e4096 = unpack2x16float(_e4069.w);
                    let _e4098 = unpack2x16float(_e4072.x);
                    let _e4154 = ((((((((((vec3<f32>(_e4074.x, _e4074.y, _e4076.x) * 0.282095f) + (vec3<f32>(_e4076.y, _e4078.x, _e4078.y) * _e3152)) + (vec3<f32>(_e4080.x, _e4080.y, _e4082.x) * _e3153)) + (vec3<f32>(_e4082.y, _e4084.x, _e4084.y) * _e3154)) + (vec3<f32>(_e4086.x, _e4086.y, _e4088.x) * _e3156)) + (vec3<f32>(_e4088.y, _e4090.x, _e4090.y) * _e3158)) + (vec3<f32>(_e4092.x, _e4092.y, _e4094.x) * _e3162)) + (vec3<f32>(_e4094.y, _e4096.x, _e4096.y) * _e3163)) + (vec3<f32>(_e4098.x, _e4098.y, unpack2x16float(_e4072.y).x) * _e3167)) * _e4058);
                    let _e4161 = min((_e3149 + vec3<i32>(1i, 1i, 1i)), _e3168);
                    let _e4170 = (_e3119 + ((_e4161.x + (_e3145.x * (_e4161.y + (_e3145.y * _e4161.z)))) * 4i));
                    let _e4177 = ((((((vec3<f32>(_e4161) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3108) * _e3082) * 2f) - _e3082) - _e3081);
                    let _e4183 = (dot((_e4177 * inverseSqrt(max(dot(_e4177, _e4177), 0.0000000001f))), _e3123) + 1f);
                    let _e4189 = (_e4170 + 3i);
                    let _e4193 = global_6.member[_e4189][1u];
                    let _e4198 = (((_e3622 * _e3151.z) * ((0.25f * (_e4183 * _e4183)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4193).y > 0.5f)));
                    let _e4201 = global_6.member[_e4170];
                    let _e4205 = global_6.member[(_e4170 + 1i)];
                    let _e4209 = global_6.member[(_e4170 + 2i)];
                    let _e4212 = global_6.member[_e4189];
                    let _e4214 = unpack2x16float(_e4201.x);
                    let _e4216 = unpack2x16float(_e4201.y);
                    let _e4218 = unpack2x16float(_e4201.z);
                    let _e4220 = unpack2x16float(_e4201.w);
                    let _e4222 = unpack2x16float(_e4205.x);
                    let _e4224 = unpack2x16float(_e4205.y);
                    let _e4226 = unpack2x16float(_e4205.z);
                    let _e4228 = unpack2x16float(_e4205.w);
                    let _e4230 = unpack2x16float(_e4209.x);
                    let _e4232 = unpack2x16float(_e4209.y);
                    let _e4234 = unpack2x16float(_e4209.z);
                    let _e4236 = unpack2x16float(_e4209.w);
                    let _e4238 = unpack2x16float(_e4212.x);
                    let _e4294 = ((((((((((vec3<f32>(_e4214.x, _e4214.y, _e4216.x) * 0.282095f) + (vec3<f32>(_e4216.y, _e4218.x, _e4218.y) * _e3152)) + (vec3<f32>(_e4220.x, _e4220.y, _e4222.x) * _e3153)) + (vec3<f32>(_e4222.y, _e4224.x, _e4224.y) * _e3154)) + (vec3<f32>(_e4226.x, _e4226.y, _e4228.x) * _e3156)) + (vec3<f32>(_e4228.y, _e4230.x, _e4230.y) * _e3158)) + (vec3<f32>(_e4232.x, _e4232.y, _e4234.x) * _e3162)) + (vec3<f32>(_e4234.y, _e4236.x, _e4236.y) * _e3163)) + (vec3<f32>(_e4238.x, _e4238.y, unpack2x16float(_e4212.y).x) * _e3167)) * _e4198);
                    let _e4299 = (((((((vec4<f32>(_e3309.x, _e3309.y, _e3309.z, _e3213) + vec4<f32>(_e3450.x, _e3450.y, _e3450.z, _e3354)) + vec4<f32>(_e3592.x, _e3592.y, _e3592.z, _e3496)) + vec4<f32>(_e3733.x, _e3733.y, _e3733.z, _e3637)) + vec4<f32>(_e3874.x, _e3874.y, _e3874.z, _e3778)) + vec4<f32>(_e4014.x, _e4014.y, _e4014.z, _e3918)) + vec4<f32>(_e4154.x, _e4154.y, _e4154.z, _e4058)) + vec4<f32>(_e4294.x, _e4294.y, _e4294.z, _e4198));
                    phi_32104_ = _e3044;
                    if (_e4299.w > 0.00001f) {
                        phi_32104_ = mix(_e3044, ((max(_e4299.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e4299.w)) * _e3113.z), vec3(_e3101));
                    }
                    let _e4311 = phi_32104_;
                    phi_32103_ = _e4311;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4313 = phi_32103_;
                    phi_31326_ = _e4313;
                    phi_31325_ = (_e3046 + 1i);
                }
            }
            let _e4316 = local_57;
            phi_31475_ = (_e3033 + ((_e2939 * (_e4316 - _e3027)) * _e2936));
            let _e10634 = local_116;
            phi_31445_ = _e10634;
        }
        let _e4322 = phi_31475_;
        let _e4324 = phi_31445_;
        switch bitcast<i32>(0u) {
            default: {
                let _e4328 = global.member_35[0u];
                if (_e4328 < 0.5f) {
                    phi_31423_ = 1f;
                    phi_31404_ = vec3<f32>(0f, 0f, 0f);
                    phi_31395_ = 1f;
                    phi_31372_ = false;
                    break;
                }
                let _e4330 = i32(_e4328);
                let _e4333 = global.member_35[1u];
                let _e4334 = i32(_e4333);
                let _e4335 = (_e4330 * _e4334);
                let _e4338 = global.member_35[3u];
                let _e4341 = global_3;
                let _e4347 = global.member_35[2u];
                let _e4351 = f32((1i << bitcast<u32>(i32(_e4347))));
                let _e4353 = (vec2<f32>(vec2<i32>(_e4341.xy)) / vec2(_e4351));
                let _e4355 = vec2<i32>(floor(_e4353));
                let _e4357 = (_e4353 - vec2<f32>(_e4355));
                let _e4358 = length(_e2056);
                let _e4361 = fwidth(_e4358);
                phi_31338_ = 0f;
                phi_31335_ = vec3<f32>(0f, 0f, 0f);
                phi_31332_ = 0f;
                phi_31331_ = 0f;
                phi_31330_ = 0i;
                loop {
                    let _e4366 = phi_31338_;
                    let _e4368 = phi_31335_;
                    let _e4370 = phi_31332_;
                    let _e4372 = phi_31331_;
                    let _e4374 = phi_31330_;
                    local_58 = _e4372;
                    local_59 = _e4372;
                    local_60 = _e4370;
                    local_61 = _e4372;
                    local_62 = _e4372;
                    local_63 = _e4372;
                    local_64 = _e4368;
                    local_65 = _e4366;
                    local_66 = _e4372;
                    if (_e4374 < 4i) {
                        let _e4379 = vec2<i32>((_e4374 & 1i), (_e4374 >> bitcast<u32>(1i)));
                        let _e4384 = min((_e4355 + _e4379), vec2<i32>((_e4330 - 1i), (_e4334 - 1i)));
                        let _e4388 = ((_e4384.y * _e4330) + _e4384.x);
                        let _e4391 = global_5.member[_e4388];
                        if (abs((bitcast<f32>((_e4391 & 4294967040u)) - _e4358)) > (((0.01f * _e4358) + 0.01f) + ((1.5f * _e4361) * _e4351))) {
                            phi_32131_ = _e4366;
                            phi_32128_ = _e4368;
                            phi_32119_ = _e4370;
                            phi_32114_ = _e4372;
                            continue;
                        }
                        let _e4399 = mix((vec2<f32>(1f, 1f) - _e4357), _e4357, vec2<f32>(_e4379));
                        let _e4403 = max((_e4399.x * _e4399.y), 0.01f);
                        phi_32133_ = _e4366;
                        phi_32130_ = _e4368;
                        if ((i32((_e4338 + 0.5f)) & 2i) != 0i) {
                            let _e4415 = global_5.member[((2i * _e4335) + _e4388)];
                            let _e4440 = global_5.member[((3i * _e4335) + _e4388)];
                            phi_32133_ = (_e4366 + (_e4403 * bitcast<f32>(_e4440)));
                            phi_32130_ = (_e4368 + ((vec3<f32>(f32((_e4415 & 511u)), f32(((_e4415 >> bitcast<u32>(9i)) & 511u)), f32(((_e4415 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e4415 >> bitcast<u32>(27i))) - 24i)))) * _e4403));
                        }
                        let _e4445 = phi_32133_;
                        let _e4447 = phi_32130_;
                        phi_32131_ = _e4445;
                        phi_32128_ = _e4447;
                        phi_32119_ = (_e4370 + (_e4403 * f32((_e4391 & 255u))));
                        phi_32114_ = (_e4372 + _e4403);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4449 = phi_32131_;
                        let _e4451 = phi_32128_;
                        let _e4453 = phi_32119_;
                        let _e4455 = phi_32114_;
                        phi_31338_ = _e4449;
                        phi_31335_ = _e4451;
                        phi_31332_ = _e4453;
                        phi_31331_ = _e4455;
                        phi_31330_ = (_e4374 + 1i);
                    }
                }
                let _e4458 = local_58;
                if (_e4458 < 0.0001f) {
                    phi_31423_ = 1f;
                    phi_31404_ = vec3<f32>(0f, 0f, 0f);
                    phi_31395_ = 1f;
                    phi_31372_ = false;
                    break;
                }
                let _e4461 = local_59;
                let _e4464 = local_60;
                let _e4467 = local_61;
                let _e4469 = local_62;
                let _e4471 = local_63;
                let _e4474 = local_64;
                let _e4477 = local_65;
                let _e4479 = local_66;
                phi_31423_ = (_e4464 / (255f * _e4461));
                phi_31404_ = (_e4474 / vec3<f32>(_e4467, _e4469, _e4471));
                phi_31395_ = (_e4477 / _e4479);
                phi_31372_ = true;
                break;
            }
        }
        let _e4482 = phi_31423_;
        let _e4484 = phi_31404_;
        let _e4486 = phi_31395_;
        let _e4488 = phi_31372_;
        phi_31488_ = _e4322;
        if _e4488 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4492 = global.member_35[3u];
                    let _e4494 = i32((_e4492 + 0.5f));
                    if ((_e4494 & 1i) != 0i) {
                        phi_31455_ = max(vec3(_e4482), (((((((_e2939 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e4482) + ((_e2939 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e4482) + ((_e2939 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e4482));
                    } else {
                        phi_31455_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e4511 = phi_31455_;
                    let _e4512 = (_e4324 * _e4511);
                    if ((_e4494 & 2i) == 0i) {
                        phi_31456_ = _e4512;
                        break;
                    }
                    let _e4519 = global.member_36[1u];
                    phi_31456_ = mix(_e4512, (_e4484 + (_e4512 * _e4486)), vec3(_e4519));
                    break;
                }
            }
            let _e4523 = phi_31456_;
            phi_31488_ = (_e4322 + ((_e2939 * (_e4523 - _e4324)) * _e2936));
        }
        let _e4529 = phi_31488_;
        let _e4532 = global.member_13[3u];
        phi_31487_ = _e4529;
        if (_e4532 > 0.5f) {
            let _e4535 = global.member_11;
            let _e4540 = global.member_11[3u];
            let _e4542 = global_3;
            let _e4543 = _e4542.xy;
            let _e4545 = global.member_12;
            let _e4550 = global.member_13;
            let _e4553 = clamp(floor((_e4543 * _e4545.xy)), vec2<f32>(0f, 0f), (_e4550.xy - vec2<f32>(1f, 1f)));
            let _e4558 = global.member_12[2u];
            let _e4562 = global.member_12[3u];
            let _e4567 = global.member_13[2u];
            let _e4572 = global.member_13[1u];
            let _e4578 = global.member_13[0u];
            let _e4582 = u32(((((clamp(floor(((log2(max((dot(_e4535.xyz, _e2055) + _e4540), 0.000001f)) * _e4558) + _e4562)), 0f, (_e4567 - 1f)) * _e4572) + _e4553.y) * _e4578) + _e4553.x));
            let _e4589 = global_25.member[(_e4582 >> bitcast<u32>(2i))][(_e4582 & 3u)];
            let _e4590 = (_e4589 & 65535u);
            phi_31489_ = _e4529;
            phi_31485_ = _e4590;
            loop {
                let _e4594 = phi_31489_;
                let _e4596 = phi_31485_;
                local_120 = _e4594;
                if (_e4596 < (_e4590 + (_e4589 >> bitcast<u32>(16i)))) {
                    let _e4599 = (_e4596 / 3u);
                    let _e4606 = global_26.member[(_e4599 >> bitcast<u32>(2i))][(_e4599 & 3u)];
                    let _e4612 = ((_e4606 >> bitcast<u32>(((_e4596 - (_e4599 * 3u)) * 10u))) & 1023u);
                    let _e4615 = global_22.member[_e4612];
                    let _e4617 = (_e4615.xyz - _e2055);
                    let _e4618 = dot(_e4617, _e4617);
                    let _e4620 = (_e4618 * _e4615.w);
                    let _e4623 = clamp((1f - (_e4620 * _e4620)), 0f, 1f);
                    let _e4626 = (_e4617 * inverseSqrt(max(_e4618, 0.00000001f)));
                    let _e4629 = global_23.member[_e4612];
                    let _e4632 = global_24.member[_e4612];
                    let _e4640 = clamp(((dot(-(_e4626), _e4632.xyz) * _e4629.w) + _e4632.w), 0f, 1f);
                    let _e4647 = (_e4629.xyz * ((((_e4623 * _e4623) * _e4640) * _e4640) / max(_e4618, 0.0001f)));
                    phi_31978_ = _e4647;
                    if _e2065 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4651 = global.member_21[2u];
                                let _e4652 = u32(_e4651);
                                if (_e4612 < _e4652) {
                                    let _e4656 = global.member_26[_e4612];
                                    let _e4659 = global.member_15[_e4612];
                                    let _e4668 = (_e4656.z * max((_e4659 * vec4<f32>(_e2055.x, _e2055.y, _e2055.z, 1f)).w, 0f));
                                    let _e4671 = global.member_25[0u];
                                    let _e4677 = global.member_25[1u];
                                    let _e4680 = ((_e2055 + (_e2062 * (_e4668 * _e4671))) + (_e4626 * (_e4668 * _e4677)));
                                    let _e4685 = (_e4659 * vec4<f32>(_e4680.x, _e4680.y, _e4680.z, 1f));
                                    if (_e4685.w <= 0f) {
                                        phi_31915_ = 1f;
                                        break;
                                    }
                                    let _e4690 = (_e4685.xyz / vec3(_e4685.w));
                                    let _e4692 = (_e4690.x < 0f);
                                    phi_15266_ = _e4692;
                                    if !(_e4692) {
                                        phi_15266_ = (_e4690.x > 1f);
                                    }
                                    let _e4696 = phi_15266_;
                                    phi_15273_ = _e4696;
                                    if !(_e4696) {
                                        phi_15273_ = (_e4690.y < 0f);
                                    }
                                    let _e4701 = phi_15273_;
                                    phi_15280_ = _e4701;
                                    if !(_e4701) {
                                        phi_15280_ = (_e4690.y > 1f);
                                    }
                                    let _e4706 = phi_15280_;
                                    phi_15287_ = _e4706;
                                    if !(_e4706) {
                                        phi_15287_ = (_e4690.z > 1f);
                                    }
                                    let _e4711 = phi_15287_;
                                    if _e4711 {
                                        phi_31915_ = 1f;
                                        break;
                                    }
                                    let _e4714 = _e4656.xy;
                                    let _e4716 = global.member_23;
                                    let _e4717 = _e4716.zw;
                                    let _e4720 = global.member_25[3u];
                                    let _e4722 = (_e4714 + (_e4690.xy * _e4717));
                                    let _e4724 = global.member_22;
                                    let _e4725 = _e4724.xy;
                                    let _e4726 = (_e4725 * 0.5f);
                                    let _e4727 = (_e4714 + _e4726);
                                    let _e4729 = ((_e4714 + _e4717) - _e4726);
                                    let _e4734 = vec4<f32>(_e4727.x, _e4727.y, _e4729.x, _e4729.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4738 = global.member_25[2u];
                                            let _e4739 = i32(_e4738);
                                            if (_e4739 > 0i) {
                                                let _e4744 = global.member_10[3u];
                                                let _e4752 = (fract((52.982918f * fract(dot((_e4543 + vec2((5.588238f * _e4744))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_31914_ = vec2<f32>(cos(_e4752), sin(_e4752));
                                                phi_31912_ = 0f;
                                                phi_31911_ = 0f;
                                                phi_31910_ = 0i;
                                                loop {
                                                    let _e4759 = phi_31914_;
                                                    let _e4761 = phi_31912_;
                                                    let _e4763 = phi_31911_;
                                                    let _e4765 = phi_31910_;
                                                    local_67 = _e4763;
                                                    local_68 = _e4761;
                                                    if (_e4765 < _e4739) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4769 = ((f32(_e4765) + 0.5f) * (1f / f32(_e4739)));
                                                        let _e4773 = (1f - (0.5f * _e4769));
                                                        let _e4778 = clamp((_e4722 + ((_e4759 * sqrt(_e4769)) * (_e4725 * _e4720))), _e4734.xy, _e4734.zw);
                                                        let _e4783 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4778.x, _e4778.y, _e4690.z).xy, _e4690.z);
                                                        phi_31914_ = vec2<f32>(((_e4759.x * -0.7373688f) - (_e4759.y * 0.6754903f)), ((_e4759.x * 0.6754903f) + (_e4759.y * -0.7373688f)));
                                                        phi_31912_ = (_e4761 + _e4773);
                                                        phi_31911_ = (_e4763 + (_e4773 * _e4783));
                                                        phi_31910_ = (_e4765 + 1i);
                                                    }
                                                }
                                                let _e4798 = local_67;
                                                let _e4800 = local_68;
                                                phi_31913_ = (_e4798 / _e4800);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4805 = global.member_22[2u];
                                                    let _e4806 = i32(_e4805);
                                                    if (_e4806 <= 0i) {
                                                        let _e4810 = clamp(_e4722, _e4734.xy, _e4734.zw);
                                                        let _e4815 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4810.x, _e4810.y, _e4690.z).xy, _e4690.z);
                                                        phi_31909_ = _e4815;
                                                        break;
                                                    }
                                                    let _e4817 = ((_e4722 / _e4725) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4818 = floor(_e4817);
                                                    let _e4819 = (_e4817 - _e4818);
                                                    let _e4821 = (_e4806 == 1i);
                                                    if _e4821 {
                                                        let _e4822 = (_e4819 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4822);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4822);
                                                        let _e4828 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4819) / _e4828) - vec2<f32>(1f, 1f));
                                                        let _e4832 = local_16[1i];
                                                        local_17[1i] = ((_e4819 / _e4832) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4836 = (_e4819 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4836);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4836);
                                                        let _e4844 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4819 * 2f)) / _e4844) - vec2<f32>(2f, 2f));
                                                        let _e4849 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4819) / _e4849);
                                                        let _e4852 = local_16[2i];
                                                        local_17[2i] = ((_e4819 / _e4852) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4857 = select(3i, 2i, _e4821);
                                                    phi_31902_ = 0f;
                                                    phi_31899_ = 0i;
                                                    loop {
                                                        let _e4859 = phi_31902_;
                                                        let _e4861 = phi_31899_;
                                                        local_69 = _e4859;
                                                        if (_e4861 < _e4857) {
                                                            phi_31908_ = _e4859;
                                                            phi_31905_ = 0i;
                                                            loop {
                                                                let _e4864 = phi_31908_;
                                                                let _e4866 = phi_31905_;
                                                                local_118 = _e4864;
                                                                if (_e4866 < _e4857) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4870 = local_17[_e4866][0u];
                                                                    let _e4873 = local_17[_e4861][1u];
                                                                    let _e4879 = clamp((_e4725 * ((_e4818 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4870, _e4873))), _e4734.xy, _e4734.zw);
                                                                    let _e4882 = local_16[_e4866][0u];
                                                                    let _e4885 = local_16[_e4861][1u];
                                                                    let _e4891 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4879.x, _e4879.y, _e4690.z).xy, _e4690.z);
                                                                    phi_31908_ = (_e4864 + ((_e4882 * _e4885) * _e4891));
                                                                    phi_31905_ = (_e4866 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10678 = local_118;
                                                            phi_31902_ = _e10678;
                                                            phi_31899_ = (_e4861 + 1i);
                                                        }
                                                    }
                                                    let _e4897 = local_69;
                                                    phi_31909_ = (_e4897 * select(0.0069444445f, 0.0625f, _e4821));
                                                    break;
                                                }
                                            }
                                            let _e4900 = phi_31909_;
                                            phi_31913_ = _e4900;
                                            break;
                                        }
                                    }
                                    let _e4902 = phi_31913_;
                                    phi_31915_ = _e4902;
                                    break;
                                }
                                let _e4903 = (_e4612 - _e4652);
                                let _e4906 = global.member_21[3u];
                                if (_e4903 >= u32(_e4906)) {
                                    phi_31915_ = 1f;
                                    break;
                                }
                                let _e4911 = global.member_27[_e4903];
                                let _e4914 = global.member_28[_e4903];
                                let _e4916 = _e4911.xyz;
                                let _e4919 = (_e4911.w * length((_e2055 - _e4916)));
                                let _e4922 = global.member_25[0u];
                                let _e4928 = global.member_25[1u];
                                let _e4932 = (((_e2055 + (_e2062 * (_e4919 * _e4922))) + (_e4626 * (_e4919 * _e4928))) - _e4916);
                                let _e4933 = abs(_e4932);
                                let _e4936 = (_e4933.x >= _e4933.y);
                                phi_15359_ = _e4936;
                                if _e4936 {
                                    phi_15359_ = (_e4933.x >= _e4933.z);
                                }
                                let _e4940 = phi_15359_;
                                if _e4940 {
                                    phi_31881_ = select(1i, 0i, (_e4932.x > 0f));
                                    phi_31879_ = _e4933.x;
                                } else {
                                    let _e4945 = (_e4933.y >= _e4933.z);
                                    if _e4945 {
                                        phi_31882_ = select(3i, 2i, (_e4932.y > 0f));
                                    } else {
                                        phi_31882_ = select(5i, 4i, (_e4932.z > 0f));
                                    }
                                    let _e4953 = phi_31882_;
                                    phi_31881_ = _e4953;
                                    phi_31879_ = select(_e4933.z, _e4933.y, _e4945);
                                }
                                let _e4956 = phi_31881_;
                                let _e4958 = phi_31879_;
                                if (_e4958 <= 0f) {
                                    phi_31915_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4961 = local_18[_e4956];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4964 = local_19[_e4956];
                                let _e4969 = global.member_24[2u];
                                let _e4972 = (vec2<f32>(dot(_e4932, _e4961), dot(_e4932, _e4964)) / vec2((_e4958 * _e4969)));
                                let _e4976 = (_e4914.z + (_e4914.w / _e4958));
                                if (_e4976 > 1f) {
                                    phi_31915_ = 1f;
                                    break;
                                }
                                let _e4991 = global.member_24;
                                let _e4992 = _e4991.xy;
                                let _e4994 = (_e4914.xy + (vec2<f32>(f32((_e4956 - (i32(floor((f32(_e4956) / f32(3i)))) * 3i))), f32((_e4956 / 3i))) * _e4992));
                                let _e5004 = global.member_25[3u];
                                let _e5006 = (_e4994 + (vec2<f32>((0.5f + (0.5f * _e4972.x)), (0.5f - (0.5f * _e4972.y))) * _e4992));
                                let _e5008 = global.member_22;
                                let _e5009 = _e5008.xy;
                                let _e5010 = (_e5009 * 0.5f);
                                let _e5011 = (_e4994 + _e5010);
                                let _e5013 = ((_e4994 + _e4992) - _e5010);
                                let _e5018 = vec4<f32>(_e5011.x, _e5011.y, _e5013.x, _e5013.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e5022 = global.member_25[2u];
                                        let _e5023 = i32(_e5022);
                                        if (_e5023 > 0i) {
                                            let _e5028 = global.member_10[3u];
                                            let _e5036 = (fract((52.982918f * fract(dot((_e4543 + vec2((5.588238f * _e5028))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_31898_ = vec2<f32>(cos(_e5036), sin(_e5036));
                                            phi_31896_ = 0f;
                                            phi_31895_ = 0f;
                                            phi_31894_ = 0i;
                                            loop {
                                                let _e5043 = phi_31898_;
                                                let _e5045 = phi_31896_;
                                                let _e5047 = phi_31895_;
                                                let _e5049 = phi_31894_;
                                                local_70 = _e5047;
                                                local_71 = _e5045;
                                                if (_e5049 < _e5023) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e5053 = ((f32(_e5049) + 0.5f) * (1f / f32(_e5023)));
                                                    let _e5057 = (1f - (0.5f * _e5053));
                                                    let _e5062 = clamp((_e5006 + ((_e5043 * sqrt(_e5053)) * (_e5009 * _e5004))), _e5018.xy, _e5018.zw);
                                                    let _e5067 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5062.x, _e5062.y, _e4976).xy, _e4976);
                                                    phi_31898_ = vec2<f32>(((_e5043.x * -0.7373688f) - (_e5043.y * 0.6754903f)), ((_e5043.x * 0.6754903f) + (_e5043.y * -0.7373688f)));
                                                    phi_31896_ = (_e5045 + _e5057);
                                                    phi_31895_ = (_e5047 + (_e5057 * _e5067));
                                                    phi_31894_ = (_e5049 + 1i);
                                                }
                                            }
                                            let _e5082 = local_70;
                                            let _e5084 = local_71;
                                            phi_31897_ = (_e5082 / _e5084);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e5089 = global.member_22[2u];
                                                let _e5090 = i32(_e5089);
                                                if (_e5090 <= 0i) {
                                                    let _e5094 = clamp(_e5006, _e5018.xy, _e5018.zw);
                                                    let _e5099 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5094.x, _e5094.y, _e4976).xy, _e4976);
                                                    phi_31893_ = _e5099;
                                                    break;
                                                }
                                                let _e5101 = ((_e5006 / _e5009) + vec2<f32>(0.5f, 0.5f));
                                                let _e5102 = floor(_e5101);
                                                let _e5103 = (_e5101 - _e5102);
                                                let _e5105 = (_e5090 == 1i);
                                                if _e5105 {
                                                    let _e5106 = (_e5103 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e5106);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e5106);
                                                    let _e5112 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e5103) / _e5112) - vec2<f32>(1f, 1f));
                                                    let _e5116 = local_14[1i];
                                                    local_15[1i] = ((_e5103 / _e5116) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e5120 = (_e5103 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e5120);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e5120);
                                                    let _e5128 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e5103 * 2f)) / _e5128) - vec2<f32>(2f, 2f));
                                                    let _e5133 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e5103) / _e5133);
                                                    let _e5136 = local_14[2i];
                                                    local_15[2i] = ((_e5103 / _e5136) + vec2<f32>(2f, 2f));
                                                }
                                                let _e5141 = select(3i, 2i, _e5105);
                                                phi_31886_ = 0f;
                                                phi_31883_ = 0i;
                                                loop {
                                                    let _e5143 = phi_31886_;
                                                    let _e5145 = phi_31883_;
                                                    local_72 = _e5143;
                                                    if (_e5145 < _e5141) {
                                                        phi_31892_ = _e5143;
                                                        phi_31889_ = 0i;
                                                        loop {
                                                            let _e5148 = phi_31892_;
                                                            let _e5150 = phi_31889_;
                                                            local_119 = _e5148;
                                                            if (_e5150 < _e5141) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e5154 = local_15[_e5150][0u];
                                                                let _e5157 = local_15[_e5145][1u];
                                                                let _e5163 = clamp((_e5009 * ((_e5102 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5154, _e5157))), _e5018.xy, _e5018.zw);
                                                                let _e5166 = local_14[_e5150][0u];
                                                                let _e5169 = local_14[_e5145][1u];
                                                                let _e5175 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5163.x, _e5163.y, _e4976).xy, _e4976);
                                                                phi_31892_ = (_e5148 + ((_e5166 * _e5169) * _e5175));
                                                                phi_31889_ = (_e5150 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10697 = local_119;
                                                        phi_31886_ = _e10697;
                                                        phi_31883_ = (_e5145 + 1i);
                                                    }
                                                }
                                                let _e5181 = local_72;
                                                phi_31893_ = (_e5181 * select(0.0069444445f, 0.0625f, _e5105));
                                                break;
                                            }
                                        }
                                        let _e5184 = phi_31893_;
                                        phi_31897_ = _e5184;
                                        break;
                                    }
                                }
                                let _e5186 = phi_31897_;
                                phi_31915_ = _e5186;
                                break;
                            }
                        }
                        let _e5188 = phi_31915_;
                        phi_31978_ = (_e4647 * _e5188);
                    }
                    let _e5191 = phi_31978_;
                    let _e5192 = dot(_e2047, _e4626);
                    local_117 = (_e4594 + (((_e2939 * max(_e5192, 0f)) * _e5191) + (_e5191 * ((pow(max(dot(_e2047, normalize((_e4626 + _e2057))), 0f), _e2947) * _e2951) * step(0f, _e5192)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10664 = local_117;
                    phi_31489_ = _e10664;
                    phi_31485_ = (_e4596 + bitcast<u32>(1i));
                }
            }
            let _e10708 = local_120;
            phi_31487_ = _e10708;
        }
        let _e5210 = phi_31487_;
        phi_31491_ = _e2939;
        phi_31486_ = _e5210;
    } else {
        if _e375 {
            phi_29583_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e525.x > 0f) {
                let _e5215 = textureSampleGrad(global_33, global_12, _e523, _e521.xy, _e521.zw);
                phi_29583_ = (_e5215 * _e525.x);
            }
            let _e5218 = phi_29583_;
            phi_29597_ = _e5218;
            if (_e525.y > 0f) {
                let _e5223 = textureSampleGrad(global_33, global_12, _e519, _e517.xy, _e517.zw);
                phi_29597_ = (_e5218 + (_e5223 * _e525.y));
            }
            let _e5227 = phi_29597_;
            phi_29598_ = _e5227;
            if (_e525.z > 0f) {
                let _e5232 = textureSampleGrad(global_33, global_12, _e515, _e513.xy, _e513.zw);
                phi_29598_ = (_e5227 + (_e5232 * _e525.z));
            }
            let _e5236 = phi_29598_;
            phi_29599_ = _e5236;
        } else {
            let _e5237 = textureSample(global_33, global_12, _e371);
            phi_29599_ = _e5237;
        }
        let _e5239 = phi_29599_;
        let _e5242 = global_15.member_4[0u];
        let _e5246 = global_34[1u];
        let _e5248 = clamp(((_e5242 * _e5239.z) * _e5246), 0f, 1f);
        let _e5251 = global_15.member_4[1u];
        let _e5255 = global_34[0u];
        let _e5257 = clamp(((_e5251 * _e5239.y) * _e5255), 0.045f, 1f);
        phi_29788_ = _e5257;
        phi_29787_ = _e5248;
        if (_e975 > 0f) {
            phi_29788_ = mix(_e5257, max(_e973.x, 0.045f), _e975);
            phi_29787_ = mix(_e5248, _e973.y, _e975);
        }
        let _e5265 = phi_29788_;
        let _e5267 = phi_29787_;
        switch bitcast<i32>(0u) {
            default: {
                if ((_e2024 + _e2022) <= 0f) {
                    phi_30088_ = _e5265;
                    phi_30087_ = _e5267;
                    phi_30086_ = _e2842;
                    break;
                }
                let _e5276 = mix(1f, 0.2f, ((1f - _e5267) * clamp(((_e5265 - 0.5f) * 2.5f), 0f, 1f)));
                let _e5281 = (_e5265 * mix(1f, _e5276, (0.5f * _e2024)));
                phi_30088_ = clamp(mix(mix(mix(_e5281, min(_e5281, 0.3f), (_e2024 * 0.6f)), 0.03f, _e2020), 0.75f, _e2022), 0.045f, 1f);
                phi_30087_ = mix(mix(_e5267, 0f, _e2020), 0f, _e2022);
                phi_30086_ = ((_e2842 * mix(1f, _e5276, _e2024)) * mix(1f, 0.7f, _e2020));
                break;
            }
        }
        let _e5293 = phi_30088_;
        let _e5295 = phi_30087_;
        let _e5297 = phi_30086_;
        let _e5298 = (_e5293 * _e5293);
        let _e5300 = (_e5297 * (1f - _e5295));
        let _e5302 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e5297, vec3(_e5295));
        let _e5303 = (_e2038 > 0f);
        phi_30116_ = _e2047;
        if _e5303 {
            let _e5304 = dpdx(_e2055);
            let _e5305 = dpdy(_e2055);
            let _e5306 = cross(_e5304, _e5305);
            phi_30117_ = _e2047;
            if (dot(_e5306, _e5306) > 0.00000000000000000001f) {
                phi_30117_ = normalize(((normalize(_e5306) * select(1f, -1f, (dot(_e5306, _e2057) < 0f))) + (_e2047 - _e979)));
            }
            let _e5318 = phi_30117_;
            phi_30116_ = _e5318;
        }
        let _e5320 = phi_30116_;
        let _e5322 = max(dot(_e5320, _e2057), 0.0001f);
        let _e5325 = dot(_e5320, _e2051);
        let _e5326 = clamp(_e5325, 0f, 1f);
        let _e5328 = clamp(dot(_e5320, _e2059), 0f, 1f);
        let _e5330 = clamp(dot(_e2057, _e2059), 0f, 1f);
        phi_30121_ = _e5322;
        phi_30120_ = _e5330;
        if _e5303 {
            phi_30121_ = max(_e5322, 0.5f);
            phi_30120_ = max(_e5330, 0.5f);
        }
        let _e5334 = phi_30121_;
        let _e5336 = phi_30120_;
        let _e5339 = (vec3<f32>(1f, 1f, 1f) - _e5302);
        let _e5341 = (_e5302 + (_e5339 * pow((1f - _e5336), 5f)));
        let _e5342 = (_e5298 * _e5298);
        let _e5344 = (_e5342 - 1f);
        let _e5346 = (((_e5328 * _e5328) * _e5344) + 1f);
        let _e5351 = (1f - _e5342);
        let _e5354 = sqrt((((_e5334 * _e5334) * _e5351) + _e5342));
        let _e5373 = ((((((vec3<f32>(1f, 1f, 1f) - _e5341) * _e5300) * clamp(dot(_e2047, _e2051), 0f, 1f)) + (((_e5341 * ((_e5342 / ((3.1415927f * _e5346) * _e5346)) * (0.5f / max(((_e5326 * _e5354) + (_e5334 * sqrt((((_e5326 * _e5326) * _e5351) + _e5342)))), 0.00001f)))) * 3.1415927f) * _e5326)) * _e2849) * _e2840);
        phi_30251_ = _e5373;
        if _e5303 {
            phi_30251_ = (_e5373 + (((((_e5300 * _e2849) * _e2840) * _e2038) * clamp(-(_e5325), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e2057), _e2051), 0f, 1f), 3f)))));
        }
        let _e5389 = phi_30251_;
        let _e5392 = global.member_29[0u];
        let _e5393 = (_e5392 > 0.5f);
        if _e5393 {
            let _e5398 = textureSample(global_13, global_14, (((vec2<f32>(_e5334, _e5293) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e5401 = global.member_29;
            let _e5408 = ((_e5401.z * _e2047.x) - (_e5401.w * _e2047.z));
            let _e5412 = ((_e5401.w * _e2047.x) + (_e5401.z * _e2047.z));
            let _e5416 = (1.092548f * _e5408);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e2047.y), (0.488603f * _e5412), (0.488603f * _e5408), (_e5416 * _e2047.y), ((1.092548f * _e2047.y) * _e5412), (0.315392f * (((3f * _e5412) * _e5412) - 1f)), (_e5416 * _e5412), (0.546274f * ((_e5408 * _e5408) - (_e2047.y * _e2047.y))));
            phi_30154_ = vec3<f32>(0f, 0f, 0f);
            phi_30153_ = 0i;
            loop {
                let _e5431 = phi_30154_;
                let _e5433 = phi_30153_;
                local_73 = _e5431;
                if (_e5433 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5437 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e5433, 0i)), 0i);
                    let _e5440 = local_13[_e5433];
                    phi_30154_ = (_e5431 + (_e5437.xyz * _e5440));
                    phi_30153_ = (_e5433 + 1i);
                }
            }
            let _e5445 = local_73;
            let _e5449 = global.member_29[1u];
            let _e5452 = reflect(-(_e2057), _e5320);
            let _e5469 = vec2<f32>(((atan2(((_e5401.z * _e5452.x) - (_e5401.w * _e5452.z)), -(((_e5401.w * _e5452.x) + (_e5401.z * _e5452.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5452.y, -1f, 1f)) * 0.31830987f));
            let _e5470 = (_e5293 * 5f);
            let _e5472 = min(i32(_e5470), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5474 = local_11[_e5472];
            let _e5478 = ((_e5469 * vec2<f32>(_e5474.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5479 = floor(_e5478);
            let _e5480 = (_e5478 - _e5479);
            let _e5482 = i32(_e5479.x);
            let _e5484 = i32(_e5479.y);
            phi_30157_ = _e5482;
            if (_e5482 < 0i) {
                phi_30157_ = (_e5482 + _e5474.z);
            }
            let _e5489 = phi_30157_;
            phi_30158_ = _e5489;
            if (_e5489 >= _e5474.z) {
                phi_30158_ = (_e5489 - _e5474.z);
            }
            let _e5494 = phi_30158_;
            let _e5495 = (_e5494 + 1i);
            let _e5497 = select(_e5495, 0i, (_e5495 == _e5474.z));
            let _e5501 = min((_e5484 + 1i), (_e5474.w - 1i));
            let _e5502 = max(_e5484, 0i);
            let _e5503 = _e5474.xy;
            let _e5506 = textureLoad(global_11, (_e5503 + vec2<i32>(_e5494, _e5502)), 0i);
            let _e5510 = textureLoad(global_11, (_e5503 + vec2<i32>(_e5497, _e5502)), 0i);
            let _e5514 = textureLoad(global_11, (_e5503 + vec2<i32>(_e5494, _e5501)), 0i);
            let _e5518 = textureLoad(global_11, (_e5503 + vec2<i32>(_e5497, _e5501)), 0i);
            let _e5521 = vec3(_e5480.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5529 = local_12[(_e5472 + 1i)];
            let _e5533 = ((_e5469 * vec2<f32>(_e5529.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5534 = floor(_e5533);
            let _e5535 = (_e5533 - _e5534);
            let _e5537 = i32(_e5534.x);
            let _e5539 = i32(_e5534.y);
            phi_30164_ = _e5537;
            if (_e5537 < 0i) {
                phi_30164_ = (_e5537 + _e5529.z);
            }
            let _e5544 = phi_30164_;
            phi_30165_ = _e5544;
            if (_e5544 >= _e5529.z) {
                phi_30165_ = (_e5544 - _e5529.z);
            }
            let _e5549 = phi_30165_;
            let _e5550 = (_e5549 + 1i);
            let _e5552 = select(_e5550, 0i, (_e5550 == _e5529.z));
            let _e5556 = min((_e5539 + 1i), (_e5529.w - 1i));
            let _e5557 = max(_e5539, 0i);
            let _e5558 = _e5529.xy;
            let _e5561 = textureLoad(global_11, (_e5558 + vec2<i32>(_e5549, _e5557)), 0i);
            let _e5565 = textureLoad(global_11, (_e5558 + vec2<i32>(_e5552, _e5557)), 0i);
            let _e5569 = textureLoad(global_11, (_e5558 + vec2<i32>(_e5549, _e5556)), 0i);
            let _e5573 = textureLoad(global_11, (_e5558 + vec2<i32>(_e5552, _e5556)), 0i);
            let _e5576 = vec3(_e5535.x);
            phi_30208_ = (max(_e5445, vec3<f32>(0f, 0f, 0f)) * _e5449);
            phi_30196_ = _e5398.xy;
            phi_30172_ = (mix(mix(mix(_e5506.xyz, _e5510.xyz, _e5521), mix(_e5514.xyz, _e5518.xyz, _e5521), vec3(_e5480.y)), mix(mix(_e5561.xyz, _e5565.xyz, _e5576), mix(_e5569.xyz, _e5573.xyz, _e5576), vec3(_e5535.y)), vec3((_e5470 - f32(_e5472)))) * _e5449);
        } else {
            let _e5588 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e5293) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e5601 = global.member_9;
            let _e5602 = _e5601.xyz;
            let _e5604 = global.member_8;
            let _e5605 = _e5604.xyz;
            let _e5613 = global.member_8[3u];
            let _e5614 = (mix(_e5602, _e5605, vec3(((_e2047.y * 0.5f) + 0.5f))) * _e5613);
            phi_30208_ = _e5614;
            phi_30196_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e5588.x * _e5588.x), exp2((-9.28f * _e5334))) * _e5588.x) + _e5588.y)) + _e5588.zw);
            phi_30172_ = mix((mix(_e5602, _e5605, vec3(((reflect(-(_e2057), _e5320).y * 0.5f) + 0.5f))) * _e5613), _e5614, vec3(_e5293));
        }
        let _e5626 = phi_30208_;
        let _e5628 = phi_30196_;
        let _e5630 = phi_30172_;
        phi_6743_ = _e2850;
        if _e2850 {
            let _e5633 = global.member_33[2u];
            phi_6743_ = (_e5633 > 0.5f);
        }
        let _e5636 = phi_6743_;
        phi_30217_ = _e5630;
        if _e5636 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5639 = global.member_31;
                    let _e5640 = _e5639.xyz;
                    let _e5643 = global.member_33[0u];
                    let _e5648 = global.member_31[3u];
                    let _e5657 = global.member_32[1u];
                    let _e5663 = global.member_32[0u];
                    let _e5666 = (((_e5663 * (1f - smoothstep((_e5643 * 0.5f), _e5643, abs((dot(_e5640, _e2055) - _e5648))))) * smoothstep(0.5f, 0.9f, dot(_e2062, _e5640))) * (1f - smoothstep((_e5657 * 0.5f), _e5657, _e5293)));
                    if (_e5666 <= 0f) {
                        phi_30193_ = _e5630;
                        break;
                    }
                    let _e5673 = global.member_32[3u];
                    let _e5675 = (_e2055 + ((_e2047 - (_e5640 * dot(_e2047, _e5640))) * _e5673));
                    let _e5677 = global.member_30;
                    let _e5682 = (_e5677 * vec4<f32>(_e5675.x, _e5675.y, _e5675.z, 1f));
                    let _e5694 = global.member_32[2u];
                    phi_30192_ = 0f;
                    phi_30191_ = vec3<f32>(0f, 0f, 0f);
                    phi_30190_ = 0i;
                    loop {
                        let _e5697 = phi_30192_;
                        let _e5699 = phi_30191_;
                        let _e5701 = phi_30190_;
                        local_74 = _e5699;
                        local_75 = _e5697;
                        if (_e5701 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e5703 = f32(_e5701);
                            let _e5708 = (_e5703 * 2.3999631f);
                            let _e5712 = global.member_33[1u];
                            let _e5717 = ((((vec2<f32>(_e5682.x, -(_e5682.y)) / vec2(_e5682.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e5708) * _e5712), sin(_e5708)) * (sqrt(((_e5703 + 0.5f) * 0.083333336f)) * (_e5694 * _e5293))));
                            let _e5719 = min(_e5717, (vec2<f32>(1f, 1f) - _e5717));
                            let _e5723 = smoothstep(0f, 0.04f, min(_e5719.x, _e5719.y));
                            let _e5725 = textureSampleLevel(global_27, global_12, clamp(_e5717, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e5726 = _e5725.xyz;
                            phi_30192_ = (_e5697 + (_e5725.w * _e5723));
                            phi_30191_ = (_e5699 + ((_e5726 / (vec3<f32>(1f, 1f, 1f) - min(_e5726, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e5723));
                            phi_30190_ = (_e5701 + 1i);
                        }
                    }
                    let _e5737 = local_74;
                    let _e5740 = local_75;
                    phi_30193_ = mix(_e5630, ((_e5737 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e5630 * (1f - (_e5740 * 0.083333336f)))), vec3(_e5666));
                    break;
                }
            }
            let _e5748 = phi_30193_;
            phi_30217_ = _e5748;
        }
        let _e5750 = phi_30217_;
        let _e5755 = ((_e5302 * _e5628.x) + vec3(_e5628.y));
        let _e5757 = ((vec3<f32>(1f, 1f, 1f) - _e5755) * _e5300);
        let _e5762 = (_e5389 + (((_e5757 * _e5626) + (_e5755 * _e5750)) * _e2936));
        let _e5765 = global.member_34[0u];
        let _e5768 = global.member_34[1u];
        phi_31064_ = _e5762;
        phi_31000_ = _e5750;
        phi_30927_ = _e5626;
        if ((_e5765 + _e5768) > 0.5f) {
            if (_e5768 > 0.5f) {
                phi_30258_ = _e5626;
                phi_30257_ = 0i;
                loop {
                    let _e5775 = phi_30258_;
                    let _e5777 = phi_30257_;
                    local_121 = _e5775;
                    if (_e5777 < i32(_e5768)) {
                        let _e5780 = (8i * (i32(_e5765) + _e5777));
                        let _e5784 = global_6.member[(_e5780 + 3i)];
                        let _e5785 = bitcast<vec4<f32>>(_e5784);
                        let _e5788 = global_6.member[_e5780];
                        let _e5789 = bitcast<vec4<f32>>(_e5788);
                        let _e5793 = global_6.member[(_e5780 + 1i)];
                        let _e5794 = bitcast<vec4<f32>>(_e5793);
                        let _e5798 = global_6.member[(_e5780 + 2i)];
                        let _e5799 = bitcast<vec4<f32>>(_e5798);
                        let _e5800 = _e5789.xyz;
                        let _e5804 = _e5794.xyz;
                        let _e5808 = _e5799.xyz;
                        let _e5812 = vec3<f32>((dot(_e5800, _e2055) + _e5789.w), (dot(_e5804, _e2055) + _e5794.w), (dot(_e5808, _e2055) + _e5799.w));
                        let _e5813 = _e5785.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5817 = (_e5813 - abs(_e5812));
                                let _e5822 = min(_e5817.x, min(_e5817.y, _e5817.z));
                                if (_e5822 <= 0f) {
                                    phi_31309_ = 0f;
                                    break;
                                }
                                if (_e5785.w <= 0f) {
                                    phi_31309_ = 1f;
                                    break;
                                }
                                let _e5826 = min((_e5822 / _e5785.w), 1f);
                                phi_31309_ = ((_e5826 * _e5826) * (3f - (2f * _e5826)));
                                break;
                            }
                        }
                        let _e5832 = phi_31309_;
                        if (_e5832 <= 0f) {
                            phi_32041_ = _e5775;
                            continue;
                        }
                        let _e5837 = global_6.member[(_e5780 + 4i)];
                        let _e5839 = bitcast<vec4<f32>>(_e5837).xyz;
                        let _e5843 = global_6.member[(_e5780 + 5i)];
                        let _e5844 = bitcast<vec4<f32>>(_e5843);
                        let _e5849 = global_6.member[(_e5780 + 6i)][0u];
                        let _e5850 = bitcast<i32>(_e5849);
                        let _e5851 = dot(_e5800, _e2047);
                        let _e5852 = dot(_e5804, _e2047);
                        let _e5853 = dot(_e5808, _e2047);
                        let _e5854 = vec3<f32>(_e5851, _e5852, _e5853);
                        let _e5860 = ((_e2055 + (_e2047 * _e5844.x)) + (_e2057 * _e5844.y));
                        let _e5875 = clamp(((((vec3<f32>((dot(_e5800, _e5860) + _e5789.w), (dot(_e5804, _e5860) + _e5794.w), (dot(_e5808, _e5860) + _e5799.w)) + _e5813) / max((_e5813 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5839) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5839 - vec3<f32>(1f, 1f, 1f)));
                        let _e5876 = vec3<i32>(_e5839);
                        let _e5880 = min(vec3<i32>(_e5875), max((_e5876 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5882 = (_e5875 - vec3<f32>(_e5880));
                        let _e5883 = (0.488603f * _e5852);
                        let _e5884 = (0.488603f * _e5853);
                        let _e5885 = (0.488603f * _e5851);
                        let _e5886 = (1.092548f * _e5851);
                        let _e5887 = (_e5886 * _e5852);
                        let _e5889 = ((1.092548f * _e5852) * _e5853);
                        let _e5893 = (0.315392f * (((3f * _e5853) * _e5853) - 1f));
                        let _e5894 = (_e5886 * _e5853);
                        let _e5898 = (0.546274f * ((_e5851 * _e5851) - (_e5852 * _e5852)));
                        let _e5899 = (_e5876 - vec3<i32>(1i, 1i, 1i));
                        let _e5900 = min(_e5880, _e5899);
                        let _e5911 = (_e5850 + ((_e5900.x + (_e5876.x * (_e5900.y + (_e5876.y * _e5900.z)))) * 4i));
                        let _e5912 = (vec3<f32>(1f, 1f, 1f) - _e5882);
                        let _e5919 = ((((((vec3<f32>(_e5900) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5839) * _e5813) * 2f) - _e5813) - _e5812);
                        let _e5925 = (dot((_e5919 * inverseSqrt(max(dot(_e5919, _e5919), 0.0000000001f))), _e5854) + 1f);
                        let _e5928 = (_e5912.x * _e5912.y);
                        let _e5935 = (_e5911 + 3i);
                        let _e5939 = global_6.member[_e5935][1u];
                        let _e5944 = (((_e5928 * _e5912.z) * ((0.25f * (_e5925 * _e5925)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5939).y > 0.5f)));
                        let _e5947 = global_6.member[_e5911];
                        let _e5951 = global_6.member[(_e5911 + 1i)];
                        let _e5955 = global_6.member[(_e5911 + 2i)];
                        let _e5958 = global_6.member[_e5935];
                        let _e5960 = unpack2x16float(_e5947.x);
                        let _e5962 = unpack2x16float(_e5947.y);
                        let _e5964 = unpack2x16float(_e5947.z);
                        let _e5966 = unpack2x16float(_e5947.w);
                        let _e5968 = unpack2x16float(_e5951.x);
                        let _e5970 = unpack2x16float(_e5951.y);
                        let _e5972 = unpack2x16float(_e5951.z);
                        let _e5974 = unpack2x16float(_e5951.w);
                        let _e5976 = unpack2x16float(_e5955.x);
                        let _e5978 = unpack2x16float(_e5955.y);
                        let _e5980 = unpack2x16float(_e5955.z);
                        let _e5982 = unpack2x16float(_e5955.w);
                        let _e5984 = unpack2x16float(_e5958.x);
                        let _e6040 = ((((((((((vec3<f32>(_e5960.x, _e5960.y, _e5962.x) * 0.282095f) + (vec3<f32>(_e5962.y, _e5964.x, _e5964.y) * _e5883)) + (vec3<f32>(_e5966.x, _e5966.y, _e5968.x) * _e5884)) + (vec3<f32>(_e5968.y, _e5970.x, _e5970.y) * _e5885)) + (vec3<f32>(_e5972.x, _e5972.y, _e5974.x) * _e5887)) + (vec3<f32>(_e5974.y, _e5976.x, _e5976.y) * _e5889)) + (vec3<f32>(_e5978.x, _e5978.y, _e5980.x) * _e5893)) + (vec3<f32>(_e5980.y, _e5982.x, _e5982.y) * _e5894)) + (vec3<f32>(_e5984.x, _e5984.y, unpack2x16float(_e5958.y).x) * _e5898)) * _e5944);
                        let _e6046 = min((_e5880 + vec3<i32>(1i, 0i, 0i)), _e5899);
                        let _e6055 = (_e5850 + ((_e6046.x + (_e5876.x * (_e6046.y + (_e5876.y * _e6046.z)))) * 4i));
                        let _e6062 = ((((((vec3<f32>(_e6046) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5839) * _e5813) * 2f) - _e5813) - _e5812);
                        let _e6068 = (dot((_e6062 * inverseSqrt(max(dot(_e6062, _e6062), 0.0000000001f))), _e5854) + 1f);
                        let _e6070 = (_e5882.x * _e5912.y);
                        let _e6076 = (_e6055 + 3i);
                        let _e6080 = global_6.member[_e6076][1u];
                        let _e6085 = (((_e6070 * _e5912.z) * ((0.25f * (_e6068 * _e6068)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6080).y > 0.5f)));
                        let _e6088 = global_6.member[_e6055];
                        let _e6092 = global_6.member[(_e6055 + 1i)];
                        let _e6096 = global_6.member[(_e6055 + 2i)];
                        let _e6099 = global_6.member[_e6076];
                        let _e6101 = unpack2x16float(_e6088.x);
                        let _e6103 = unpack2x16float(_e6088.y);
                        let _e6105 = unpack2x16float(_e6088.z);
                        let _e6107 = unpack2x16float(_e6088.w);
                        let _e6109 = unpack2x16float(_e6092.x);
                        let _e6111 = unpack2x16float(_e6092.y);
                        let _e6113 = unpack2x16float(_e6092.z);
                        let _e6115 = unpack2x16float(_e6092.w);
                        let _e6117 = unpack2x16float(_e6096.x);
                        let _e6119 = unpack2x16float(_e6096.y);
                        let _e6121 = unpack2x16float(_e6096.z);
                        let _e6123 = unpack2x16float(_e6096.w);
                        let _e6125 = unpack2x16float(_e6099.x);
                        let _e6181 = ((((((((((vec3<f32>(_e6101.x, _e6101.y, _e6103.x) * 0.282095f) + (vec3<f32>(_e6103.y, _e6105.x, _e6105.y) * _e5883)) + (vec3<f32>(_e6107.x, _e6107.y, _e6109.x) * _e5884)) + (vec3<f32>(_e6109.y, _e6111.x, _e6111.y) * _e5885)) + (vec3<f32>(_e6113.x, _e6113.y, _e6115.x) * _e5887)) + (vec3<f32>(_e6115.y, _e6117.x, _e6117.y) * _e5889)) + (vec3<f32>(_e6119.x, _e6119.y, _e6121.x) * _e5893)) + (vec3<f32>(_e6121.y, _e6123.x, _e6123.y) * _e5894)) + (vec3<f32>(_e6125.x, _e6125.y, unpack2x16float(_e6099.y).x) * _e5898)) * _e6085);
                        let _e6188 = min((_e5880 + vec3<i32>(0i, 1i, 0i)), _e5899);
                        let _e6197 = (_e5850 + ((_e6188.x + (_e5876.x * (_e6188.y + (_e5876.y * _e6188.z)))) * 4i));
                        let _e6204 = ((((((vec3<f32>(_e6188) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5839) * _e5813) * 2f) - _e5813) - _e5812);
                        let _e6210 = (dot((_e6204 * inverseSqrt(max(dot(_e6204, _e6204), 0.0000000001f))), _e5854) + 1f);
                        let _e6212 = (_e5912.x * _e5882.y);
                        let _e6218 = (_e6197 + 3i);
                        let _e6222 = global_6.member[_e6218][1u];
                        let _e6227 = (((_e6212 * _e5912.z) * ((0.25f * (_e6210 * _e6210)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6222).y > 0.5f)));
                        let _e6230 = global_6.member[_e6197];
                        let _e6234 = global_6.member[(_e6197 + 1i)];
                        let _e6238 = global_6.member[(_e6197 + 2i)];
                        let _e6241 = global_6.member[_e6218];
                        let _e6243 = unpack2x16float(_e6230.x);
                        let _e6245 = unpack2x16float(_e6230.y);
                        let _e6247 = unpack2x16float(_e6230.z);
                        let _e6249 = unpack2x16float(_e6230.w);
                        let _e6251 = unpack2x16float(_e6234.x);
                        let _e6253 = unpack2x16float(_e6234.y);
                        let _e6255 = unpack2x16float(_e6234.z);
                        let _e6257 = unpack2x16float(_e6234.w);
                        let _e6259 = unpack2x16float(_e6238.x);
                        let _e6261 = unpack2x16float(_e6238.y);
                        let _e6263 = unpack2x16float(_e6238.z);
                        let _e6265 = unpack2x16float(_e6238.w);
                        let _e6267 = unpack2x16float(_e6241.x);
                        let _e6323 = ((((((((((vec3<f32>(_e6243.x, _e6243.y, _e6245.x) * 0.282095f) + (vec3<f32>(_e6245.y, _e6247.x, _e6247.y) * _e5883)) + (vec3<f32>(_e6249.x, _e6249.y, _e6251.x) * _e5884)) + (vec3<f32>(_e6251.y, _e6253.x, _e6253.y) * _e5885)) + (vec3<f32>(_e6255.x, _e6255.y, _e6257.x) * _e5887)) + (vec3<f32>(_e6257.y, _e6259.x, _e6259.y) * _e5889)) + (vec3<f32>(_e6261.x, _e6261.y, _e6263.x) * _e5893)) + (vec3<f32>(_e6263.y, _e6265.x, _e6265.y) * _e5894)) + (vec3<f32>(_e6267.x, _e6267.y, unpack2x16float(_e6241.y).x) * _e5898)) * _e6227);
                        let _e6330 = min((_e5880 + vec3<i32>(1i, 1i, 0i)), _e5899);
                        let _e6339 = (_e5850 + ((_e6330.x + (_e5876.x * (_e6330.y + (_e5876.y * _e6330.z)))) * 4i));
                        let _e6346 = ((((((vec3<f32>(_e6330) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5839) * _e5813) * 2f) - _e5813) - _e5812);
                        let _e6352 = (dot((_e6346 * inverseSqrt(max(dot(_e6346, _e6346), 0.0000000001f))), _e5854) + 1f);
                        let _e6353 = (_e5882.x * _e5882.y);
                        let _e6359 = (_e6339 + 3i);
                        let _e6363 = global_6.member[_e6359][1u];
                        let _e6368 = (((_e6353 * _e5912.z) * ((0.25f * (_e6352 * _e6352)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6363).y > 0.5f)));
                        let _e6371 = global_6.member[_e6339];
                        let _e6375 = global_6.member[(_e6339 + 1i)];
                        let _e6379 = global_6.member[(_e6339 + 2i)];
                        let _e6382 = global_6.member[_e6359];
                        let _e6384 = unpack2x16float(_e6371.x);
                        let _e6386 = unpack2x16float(_e6371.y);
                        let _e6388 = unpack2x16float(_e6371.z);
                        let _e6390 = unpack2x16float(_e6371.w);
                        let _e6392 = unpack2x16float(_e6375.x);
                        let _e6394 = unpack2x16float(_e6375.y);
                        let _e6396 = unpack2x16float(_e6375.z);
                        let _e6398 = unpack2x16float(_e6375.w);
                        let _e6400 = unpack2x16float(_e6379.x);
                        let _e6402 = unpack2x16float(_e6379.y);
                        let _e6404 = unpack2x16float(_e6379.z);
                        let _e6406 = unpack2x16float(_e6379.w);
                        let _e6408 = unpack2x16float(_e6382.x);
                        let _e6464 = ((((((((((vec3<f32>(_e6384.x, _e6384.y, _e6386.x) * 0.282095f) + (vec3<f32>(_e6386.y, _e6388.x, _e6388.y) * _e5883)) + (vec3<f32>(_e6390.x, _e6390.y, _e6392.x) * _e5884)) + (vec3<f32>(_e6392.y, _e6394.x, _e6394.y) * _e5885)) + (vec3<f32>(_e6396.x, _e6396.y, _e6398.x) * _e5887)) + (vec3<f32>(_e6398.y, _e6400.x, _e6400.y) * _e5889)) + (vec3<f32>(_e6402.x, _e6402.y, _e6404.x) * _e5893)) + (vec3<f32>(_e6404.y, _e6406.x, _e6406.y) * _e5894)) + (vec3<f32>(_e6408.x, _e6408.y, unpack2x16float(_e6382.y).x) * _e5898)) * _e6368);
                        let _e6471 = min((_e5880 + vec3<i32>(0i, 0i, 1i)), _e5899);
                        let _e6480 = (_e5850 + ((_e6471.x + (_e5876.x * (_e6471.y + (_e5876.y * _e6471.z)))) * 4i));
                        let _e6487 = ((((((vec3<f32>(_e6471) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5839) * _e5813) * 2f) - _e5813) - _e5812);
                        let _e6493 = (dot((_e6487 * inverseSqrt(max(dot(_e6487, _e6487), 0.0000000001f))), _e5854) + 1f);
                        let _e6500 = (_e6480 + 3i);
                        let _e6504 = global_6.member[_e6500][1u];
                        let _e6509 = (((_e5928 * _e5882.z) * ((0.25f * (_e6493 * _e6493)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6504).y > 0.5f)));
                        let _e6512 = global_6.member[_e6480];
                        let _e6516 = global_6.member[(_e6480 + 1i)];
                        let _e6520 = global_6.member[(_e6480 + 2i)];
                        let _e6523 = global_6.member[_e6500];
                        let _e6525 = unpack2x16float(_e6512.x);
                        let _e6527 = unpack2x16float(_e6512.y);
                        let _e6529 = unpack2x16float(_e6512.z);
                        let _e6531 = unpack2x16float(_e6512.w);
                        let _e6533 = unpack2x16float(_e6516.x);
                        let _e6535 = unpack2x16float(_e6516.y);
                        let _e6537 = unpack2x16float(_e6516.z);
                        let _e6539 = unpack2x16float(_e6516.w);
                        let _e6541 = unpack2x16float(_e6520.x);
                        let _e6543 = unpack2x16float(_e6520.y);
                        let _e6545 = unpack2x16float(_e6520.z);
                        let _e6547 = unpack2x16float(_e6520.w);
                        let _e6549 = unpack2x16float(_e6523.x);
                        let _e6605 = ((((((((((vec3<f32>(_e6525.x, _e6525.y, _e6527.x) * 0.282095f) + (vec3<f32>(_e6527.y, _e6529.x, _e6529.y) * _e5883)) + (vec3<f32>(_e6531.x, _e6531.y, _e6533.x) * _e5884)) + (vec3<f32>(_e6533.y, _e6535.x, _e6535.y) * _e5885)) + (vec3<f32>(_e6537.x, _e6537.y, _e6539.x) * _e5887)) + (vec3<f32>(_e6539.y, _e6541.x, _e6541.y) * _e5889)) + (vec3<f32>(_e6543.x, _e6543.y, _e6545.x) * _e5893)) + (vec3<f32>(_e6545.y, _e6547.x, _e6547.y) * _e5894)) + (vec3<f32>(_e6549.x, _e6549.y, unpack2x16float(_e6523.y).x) * _e5898)) * _e6509);
                        let _e6612 = min((_e5880 + vec3<i32>(1i, 0i, 1i)), _e5899);
                        let _e6621 = (_e5850 + ((_e6612.x + (_e5876.x * (_e6612.y + (_e5876.y * _e6612.z)))) * 4i));
                        let _e6628 = ((((((vec3<f32>(_e6612) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5839) * _e5813) * 2f) - _e5813) - _e5812);
                        let _e6634 = (dot((_e6628 * inverseSqrt(max(dot(_e6628, _e6628), 0.0000000001f))), _e5854) + 1f);
                        let _e6640 = (_e6621 + 3i);
                        let _e6644 = global_6.member[_e6640][1u];
                        let _e6649 = (((_e6070 * _e5882.z) * ((0.25f * (_e6634 * _e6634)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6644).y > 0.5f)));
                        let _e6652 = global_6.member[_e6621];
                        let _e6656 = global_6.member[(_e6621 + 1i)];
                        let _e6660 = global_6.member[(_e6621 + 2i)];
                        let _e6663 = global_6.member[_e6640];
                        let _e6665 = unpack2x16float(_e6652.x);
                        let _e6667 = unpack2x16float(_e6652.y);
                        let _e6669 = unpack2x16float(_e6652.z);
                        let _e6671 = unpack2x16float(_e6652.w);
                        let _e6673 = unpack2x16float(_e6656.x);
                        let _e6675 = unpack2x16float(_e6656.y);
                        let _e6677 = unpack2x16float(_e6656.z);
                        let _e6679 = unpack2x16float(_e6656.w);
                        let _e6681 = unpack2x16float(_e6660.x);
                        let _e6683 = unpack2x16float(_e6660.y);
                        let _e6685 = unpack2x16float(_e6660.z);
                        let _e6687 = unpack2x16float(_e6660.w);
                        let _e6689 = unpack2x16float(_e6663.x);
                        let _e6745 = ((((((((((vec3<f32>(_e6665.x, _e6665.y, _e6667.x) * 0.282095f) + (vec3<f32>(_e6667.y, _e6669.x, _e6669.y) * _e5883)) + (vec3<f32>(_e6671.x, _e6671.y, _e6673.x) * _e5884)) + (vec3<f32>(_e6673.y, _e6675.x, _e6675.y) * _e5885)) + (vec3<f32>(_e6677.x, _e6677.y, _e6679.x) * _e5887)) + (vec3<f32>(_e6679.y, _e6681.x, _e6681.y) * _e5889)) + (vec3<f32>(_e6683.x, _e6683.y, _e6685.x) * _e5893)) + (vec3<f32>(_e6685.y, _e6687.x, _e6687.y) * _e5894)) + (vec3<f32>(_e6689.x, _e6689.y, unpack2x16float(_e6663.y).x) * _e5898)) * _e6649);
                        let _e6752 = min((_e5880 + vec3<i32>(0i, 1i, 1i)), _e5899);
                        let _e6761 = (_e5850 + ((_e6752.x + (_e5876.x * (_e6752.y + (_e5876.y * _e6752.z)))) * 4i));
                        let _e6768 = ((((((vec3<f32>(_e6752) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5839) * _e5813) * 2f) - _e5813) - _e5812);
                        let _e6774 = (dot((_e6768 * inverseSqrt(max(dot(_e6768, _e6768), 0.0000000001f))), _e5854) + 1f);
                        let _e6780 = (_e6761 + 3i);
                        let _e6784 = global_6.member[_e6780][1u];
                        let _e6789 = (((_e6212 * _e5882.z) * ((0.25f * (_e6774 * _e6774)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6784).y > 0.5f)));
                        let _e6792 = global_6.member[_e6761];
                        let _e6796 = global_6.member[(_e6761 + 1i)];
                        let _e6800 = global_6.member[(_e6761 + 2i)];
                        let _e6803 = global_6.member[_e6780];
                        let _e6805 = unpack2x16float(_e6792.x);
                        let _e6807 = unpack2x16float(_e6792.y);
                        let _e6809 = unpack2x16float(_e6792.z);
                        let _e6811 = unpack2x16float(_e6792.w);
                        let _e6813 = unpack2x16float(_e6796.x);
                        let _e6815 = unpack2x16float(_e6796.y);
                        let _e6817 = unpack2x16float(_e6796.z);
                        let _e6819 = unpack2x16float(_e6796.w);
                        let _e6821 = unpack2x16float(_e6800.x);
                        let _e6823 = unpack2x16float(_e6800.y);
                        let _e6825 = unpack2x16float(_e6800.z);
                        let _e6827 = unpack2x16float(_e6800.w);
                        let _e6829 = unpack2x16float(_e6803.x);
                        let _e6885 = ((((((((((vec3<f32>(_e6805.x, _e6805.y, _e6807.x) * 0.282095f) + (vec3<f32>(_e6807.y, _e6809.x, _e6809.y) * _e5883)) + (vec3<f32>(_e6811.x, _e6811.y, _e6813.x) * _e5884)) + (vec3<f32>(_e6813.y, _e6815.x, _e6815.y) * _e5885)) + (vec3<f32>(_e6817.x, _e6817.y, _e6819.x) * _e5887)) + (vec3<f32>(_e6819.y, _e6821.x, _e6821.y) * _e5889)) + (vec3<f32>(_e6823.x, _e6823.y, _e6825.x) * _e5893)) + (vec3<f32>(_e6825.y, _e6827.x, _e6827.y) * _e5894)) + (vec3<f32>(_e6829.x, _e6829.y, unpack2x16float(_e6803.y).x) * _e5898)) * _e6789);
                        let _e6892 = min((_e5880 + vec3<i32>(1i, 1i, 1i)), _e5899);
                        let _e6901 = (_e5850 + ((_e6892.x + (_e5876.x * (_e6892.y + (_e5876.y * _e6892.z)))) * 4i));
                        let _e6908 = ((((((vec3<f32>(_e6892) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5839) * _e5813) * 2f) - _e5813) - _e5812);
                        let _e6914 = (dot((_e6908 * inverseSqrt(max(dot(_e6908, _e6908), 0.0000000001f))), _e5854) + 1f);
                        let _e6920 = (_e6901 + 3i);
                        let _e6924 = global_6.member[_e6920][1u];
                        let _e6929 = (((_e6353 * _e5882.z) * ((0.25f * (_e6914 * _e6914)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6924).y > 0.5f)));
                        let _e6932 = global_6.member[_e6901];
                        let _e6936 = global_6.member[(_e6901 + 1i)];
                        let _e6940 = global_6.member[(_e6901 + 2i)];
                        let _e6943 = global_6.member[_e6920];
                        let _e6945 = unpack2x16float(_e6932.x);
                        let _e6947 = unpack2x16float(_e6932.y);
                        let _e6949 = unpack2x16float(_e6932.z);
                        let _e6951 = unpack2x16float(_e6932.w);
                        let _e6953 = unpack2x16float(_e6936.x);
                        let _e6955 = unpack2x16float(_e6936.y);
                        let _e6957 = unpack2x16float(_e6936.z);
                        let _e6959 = unpack2x16float(_e6936.w);
                        let _e6961 = unpack2x16float(_e6940.x);
                        let _e6963 = unpack2x16float(_e6940.y);
                        let _e6965 = unpack2x16float(_e6940.z);
                        let _e6967 = unpack2x16float(_e6940.w);
                        let _e6969 = unpack2x16float(_e6943.x);
                        let _e7025 = ((((((((((vec3<f32>(_e6945.x, _e6945.y, _e6947.x) * 0.282095f) + (vec3<f32>(_e6947.y, _e6949.x, _e6949.y) * _e5883)) + (vec3<f32>(_e6951.x, _e6951.y, _e6953.x) * _e5884)) + (vec3<f32>(_e6953.y, _e6955.x, _e6955.y) * _e5885)) + (vec3<f32>(_e6957.x, _e6957.y, _e6959.x) * _e5887)) + (vec3<f32>(_e6959.y, _e6961.x, _e6961.y) * _e5889)) + (vec3<f32>(_e6963.x, _e6963.y, _e6965.x) * _e5893)) + (vec3<f32>(_e6965.y, _e6967.x, _e6967.y) * _e5894)) + (vec3<f32>(_e6969.x, _e6969.y, unpack2x16float(_e6943.y).x) * _e5898)) * _e6929);
                        let _e7030 = (((((((vec4<f32>(_e6040.x, _e6040.y, _e6040.z, _e5944) + vec4<f32>(_e6181.x, _e6181.y, _e6181.z, _e6085)) + vec4<f32>(_e6323.x, _e6323.y, _e6323.z, _e6227)) + vec4<f32>(_e6464.x, _e6464.y, _e6464.z, _e6368)) + vec4<f32>(_e6605.x, _e6605.y, _e6605.z, _e6509)) + vec4<f32>(_e6745.x, _e6745.y, _e6745.z, _e6649)) + vec4<f32>(_e6885.x, _e6885.y, _e6885.z, _e6789)) + vec4<f32>(_e7025.x, _e7025.y, _e7025.z, _e6929));
                        phi_32042_ = _e5775;
                        if (_e7030.w > 0.00001f) {
                            phi_32042_ = mix(_e5775, ((max(_e7030.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7030.w)) * _e5844.z), vec3(_e5832));
                        }
                        let _e7042 = phi_32042_;
                        phi_32041_ = _e7042;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7044 = phi_32041_;
                        phi_30258_ = _e7044;
                        phi_30257_ = (_e5777 + 1i);
                    }
                }
                let _e10748 = local_121;
                phi_30259_ = _e10748;
            } else {
                phi_30259_ = _e5626;
            }
            let _e7047 = phi_30259_;
            phi_30487_ = _e5750;
            if (_e5765 > 0.5f) {
                if _e5393 {
                    let _e7050 = reflect(-(_e2057), _e5320);
                    let _e7052 = global.member_29;
                    let _e7071 = vec2<f32>(((atan2(((_e7052.z * _e7050.x) - (_e7052.w * _e7050.z)), -(((_e7052.w * _e7050.x) + (_e7052.z * _e7050.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e7050.y, -1f, 1f)) * 0.31830987f));
                    let _e7072 = (_e5293 * 5f);
                    let _e7074 = min(i32(_e7072), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7076 = local_9[_e7074];
                    let _e7080 = ((_e7071 * vec2<f32>(_e7076.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7081 = floor(_e7080);
                    let _e7082 = (_e7080 - _e7081);
                    let _e7084 = i32(_e7081.x);
                    let _e7086 = i32(_e7081.y);
                    phi_30282_ = _e7084;
                    if (_e7084 < 0i) {
                        phi_30282_ = (_e7084 + _e7076.z);
                    }
                    let _e7091 = phi_30282_;
                    phi_30283_ = _e7091;
                    if (_e7091 >= _e7076.z) {
                        phi_30283_ = (_e7091 - _e7076.z);
                    }
                    let _e7096 = phi_30283_;
                    let _e7097 = (_e7096 + 1i);
                    let _e7099 = select(_e7097, 0i, (_e7097 == _e7076.z));
                    let _e7103 = min((_e7086 + 1i), (_e7076.w - 1i));
                    let _e7104 = max(_e7086, 0i);
                    let _e7105 = _e7076.xy;
                    let _e7108 = textureLoad(global_11, (_e7105 + vec2<i32>(_e7096, _e7104)), 0i);
                    let _e7112 = textureLoad(global_11, (_e7105 + vec2<i32>(_e7099, _e7104)), 0i);
                    let _e7116 = textureLoad(global_11, (_e7105 + vec2<i32>(_e7096, _e7103)), 0i);
                    let _e7120 = textureLoad(global_11, (_e7105 + vec2<i32>(_e7099, _e7103)), 0i);
                    let _e7123 = vec3(_e7082.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7131 = local_10[(_e7074 + 1i)];
                    let _e7135 = ((_e7071 * vec2<f32>(_e7131.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7136 = floor(_e7135);
                    let _e7137 = (_e7135 - _e7136);
                    let _e7139 = i32(_e7136.x);
                    let _e7141 = i32(_e7136.y);
                    phi_30289_ = _e7139;
                    if (_e7139 < 0i) {
                        phi_30289_ = (_e7139 + _e7131.z);
                    }
                    let _e7146 = phi_30289_;
                    phi_30290_ = _e7146;
                    if (_e7146 >= _e7131.z) {
                        phi_30290_ = (_e7146 - _e7131.z);
                    }
                    let _e7151 = phi_30290_;
                    let _e7152 = (_e7151 + 1i);
                    let _e7154 = select(_e7152, 0i, (_e7152 == _e7131.z));
                    let _e7158 = min((_e7141 + 1i), (_e7131.w - 1i));
                    let _e7159 = max(_e7141, 0i);
                    let _e7160 = _e7131.xy;
                    let _e7163 = textureLoad(global_11, (_e7160 + vec2<i32>(_e7151, _e7159)), 0i);
                    let _e7167 = textureLoad(global_11, (_e7160 + vec2<i32>(_e7154, _e7159)), 0i);
                    let _e7171 = textureLoad(global_11, (_e7160 + vec2<i32>(_e7151, _e7158)), 0i);
                    let _e7175 = textureLoad(global_11, (_e7160 + vec2<i32>(_e7154, _e7158)), 0i);
                    let _e7178 = vec3(_e7137.x);
                    let _e7190 = global.member_29[1u];
                    phi_30296_ = (mix(mix(mix(_e7108.xyz, _e7112.xyz, _e7123), mix(_e7116.xyz, _e7120.xyz, _e7123), vec3(_e7082.y)), mix(mix(_e7163.xyz, _e7167.xyz, _e7178), mix(_e7171.xyz, _e7175.xyz, _e7178), vec3(_e7137.y)), vec3((_e7072 - f32(_e7074)))) * _e7190);
                } else {
                    let _e7195 = global.member_9;
                    let _e7198 = global.member_8;
                    let _e7207 = global.member_8[3u];
                    phi_30296_ = mix((mix(_e7195.xyz, _e7198.xyz, vec3(((reflect(-(_e2057), _e5320).y * 0.5f) + 0.5f))) * _e7207), _e5626, vec3(_e5293));
                }
                let _e7212 = phi_30296_;
                let _e7214 = reflect(-(_e2057), _e5320);
                phi_30378_ = vec3<f32>(0f, 0f, 0f);
                phi_30312_ = 0f;
                phi_30311_ = 0i;
                loop {
                    let _e7217 = phi_30378_;
                    let _e7219 = phi_30312_;
                    let _e7221 = phi_30311_;
                    local_76 = _e7219;
                    local_77 = _e7217;
                    if (_e7221 < i32(_e5765)) {
                        if (_e7219 > 0.999f) {
                            break;
                        }
                        let _e7224 = (_e7221 * 8i);
                        let _e7227 = global_6.member[_e7224];
                        let _e7228 = bitcast<vec4<f32>>(_e7227);
                        let _e7232 = global_6.member[(_e7224 + 1i)];
                        let _e7233 = bitcast<vec4<f32>>(_e7232);
                        let _e7237 = global_6.member[(_e7224 + 2i)];
                        let _e7238 = bitcast<vec4<f32>>(_e7237);
                        let _e7239 = _e7228.xyz;
                        let _e7243 = _e7233.xyz;
                        let _e7247 = _e7238.xyz;
                        let _e7251 = vec3<f32>((dot(_e7239, _e2055) + _e7228.w), (dot(_e7243, _e2055) + _e7233.w), (dot(_e7247, _e2055) + _e7238.w));
                        let _e7255 = global_6.member[(_e7224 + 3i)];
                        let _e7256 = bitcast<vec4<f32>>(_e7255);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7261 = (_e7256.xyz - abs(_e7251));
                                let _e7266 = min(_e7261.x, min(_e7261.y, _e7261.z));
                                if (_e7266 <= 0f) {
                                    phi_30313_ = 0f;
                                    break;
                                }
                                if (_e7256.w <= 0f) {
                                    phi_30313_ = 1f;
                                    break;
                                }
                                let _e7270 = min((_e7266 / _e7256.w), 1f);
                                phi_30313_ = ((_e7270 * _e7270) * (3f - (2f * _e7270)));
                                break;
                            }
                        }
                        let _e7276 = phi_30313_;
                        if (_e7276 <= 0f) {
                            phi_32056_ = _e7217;
                            phi_32055_ = _e7219;
                            continue;
                        }
                        let _e7281 = global_6.member[(_e7224 + 4i)];
                        let _e7282 = bitcast<vec4<f32>>(_e7281);
                        let _e7286 = global_6.member[(_e7224 + 5i)];
                        let _e7287 = bitcast<vec4<f32>>(_e7286);
                        let _e7291 = vec3<f32>(dot(_e7239, _e7214), dot(_e7243, _e7214), dot(_e7247, _e7214));
                        if (_e7282.w > 0.5f) {
                            let _e7294 = _e7282.xyz;
                            let _e7296 = -(_e7294);
                            let _e7297 = clamp(_e7251, _e7296, _e7294);
                            let _e7301 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7291));
                            let _e7305 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7296, _e7294, step(vec3<f32>(0f, 0f, 0f), _e7291)) - _e7297) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7291, _e7301)), _e7301);
                            let _e7314 = ((_e7297 + (_e7291 * max(min(_e7305.x, min(_e7305.y, _e7305.z)), 0f))) - _e7287.xyz);
                            if (dot(_e7314, _e7314) > 0.000000000001f) {
                                phi_30314_ = normalize(_e7314);
                            } else {
                                phi_30314_ = _e7291;
                            }
                            let _e7319 = phi_30314_;
                            phi_30315_ = _e7319;
                        } else {
                            phi_30315_ = _e7291;
                        }
                        let _e7321 = phi_30315_;
                        let _e7326 = global_6.member[(_e7224 + 6i)][0u];
                        let _e7327 = bitcast<i32>(_e7326);
                        let _e7338 = vec2<f32>(((atan2(_e7321.x, -(_e7321.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7321.y, -1f, 1f)) * 0.31830987f));
                        let _e7339 = (_e5293 * 5f);
                        let _e7341 = min(i32(_e7339), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7343 = local_8[_e7341];
                        let _e7345 = (_e7327 + _e7343.x);
                        let _e7349 = ((_e7338 * vec2<f32>(_e7343.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7350 = floor(_e7349);
                        let _e7351 = (_e7349 - _e7350);
                        let _e7353 = i32(_e7350.x);
                        let _e7355 = i32(_e7350.y);
                        phi_30316_ = _e7353;
                        if (_e7353 < 0i) {
                            phi_30316_ = (_e7353 + _e7343.y);
                        }
                        let _e7360 = phi_30316_;
                        phi_30317_ = _e7360;
                        if (_e7360 >= _e7343.y) {
                            phi_30317_ = (_e7360 - _e7343.y);
                        }
                        let _e7365 = phi_30317_;
                        let _e7366 = (_e7365 + 1i);
                        let _e7368 = select(_e7366, 0i, (_e7366 == _e7343.y));
                        let _e7375 = (_e7345 + (max(_e7355, 0i) * _e7343.y));
                        let _e7376 = (_e7375 + _e7365);
                        let _e7381 = global_6.member[(_e7376 >> bitcast<u32>(1i))];
                        if ((_e7376 & 1i) == 0i) {
                            phi_30323_ = _e7381.xy;
                        } else {
                            phi_30323_ = _e7381.zw;
                        }
                        let _e7387 = phi_30323_;
                        let _e7389 = unpack2x16float(_e7387.x);
                        let _e7396 = (_e7375 + _e7368);
                        let _e7401 = global_6.member[(_e7396 >> bitcast<u32>(1i))];
                        if ((_e7396 & 1i) == 0i) {
                            phi_30325_ = _e7401.xy;
                        } else {
                            phi_30325_ = _e7401.zw;
                        }
                        let _e7407 = phi_30325_;
                        let _e7409 = unpack2x16float(_e7407.x);
                        let _e7417 = (_e7345 + (min((_e7355 + 1i), (_e7343.z - 1i)) * _e7343.y));
                        let _e7418 = (_e7417 + _e7365);
                        let _e7423 = global_6.member[(_e7418 >> bitcast<u32>(1i))];
                        if ((_e7418 & 1i) == 0i) {
                            phi_30328_ = _e7423.xy;
                        } else {
                            phi_30328_ = _e7423.zw;
                        }
                        let _e7429 = phi_30328_;
                        let _e7431 = unpack2x16float(_e7429.x);
                        let _e7438 = (_e7417 + _e7368);
                        let _e7443 = global_6.member[(_e7438 >> bitcast<u32>(1i))];
                        if ((_e7438 & 1i) == 0i) {
                            phi_30329_ = _e7443.xy;
                        } else {
                            phi_30329_ = _e7443.zw;
                        }
                        let _e7449 = phi_30329_;
                        let _e7451 = unpack2x16float(_e7449.x);
                        let _e7459 = vec3(_e7351.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7467 = local_7[(_e7341 + 1i)];
                        let _e7469 = (_e7327 + _e7467.x);
                        let _e7473 = ((_e7338 * vec2<f32>(_e7467.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7474 = floor(_e7473);
                        let _e7475 = (_e7473 - _e7474);
                        let _e7477 = i32(_e7474.x);
                        let _e7479 = i32(_e7474.y);
                        phi_30330_ = _e7477;
                        if (_e7477 < 0i) {
                            phi_30330_ = (_e7477 + _e7467.y);
                        }
                        let _e7484 = phi_30330_;
                        phi_30331_ = _e7484;
                        if (_e7484 >= _e7467.y) {
                            phi_30331_ = (_e7484 - _e7467.y);
                        }
                        let _e7489 = phi_30331_;
                        let _e7490 = (_e7489 + 1i);
                        let _e7492 = select(_e7490, 0i, (_e7490 == _e7467.y));
                        let _e7499 = (_e7469 + (max(_e7479, 0i) * _e7467.y));
                        let _e7500 = (_e7499 + _e7489);
                        let _e7505 = global_6.member[(_e7500 >> bitcast<u32>(1i))];
                        if ((_e7500 & 1i) == 0i) {
                            phi_30337_ = _e7505.xy;
                        } else {
                            phi_30337_ = _e7505.zw;
                        }
                        let _e7511 = phi_30337_;
                        let _e7513 = unpack2x16float(_e7511.x);
                        let _e7520 = (_e7499 + _e7492);
                        let _e7525 = global_6.member[(_e7520 >> bitcast<u32>(1i))];
                        if ((_e7520 & 1i) == 0i) {
                            phi_30339_ = _e7525.xy;
                        } else {
                            phi_30339_ = _e7525.zw;
                        }
                        let _e7531 = phi_30339_;
                        let _e7533 = unpack2x16float(_e7531.x);
                        let _e7541 = (_e7469 + (min((_e7479 + 1i), (_e7467.z - 1i)) * _e7467.y));
                        let _e7542 = (_e7541 + _e7489);
                        let _e7547 = global_6.member[(_e7542 >> bitcast<u32>(1i))];
                        if ((_e7542 & 1i) == 0i) {
                            phi_30342_ = _e7547.xy;
                        } else {
                            phi_30342_ = _e7547.zw;
                        }
                        let _e7553 = phi_30342_;
                        let _e7555 = unpack2x16float(_e7553.x);
                        let _e7562 = (_e7541 + _e7492);
                        let _e7567 = global_6.member[(_e7562 >> bitcast<u32>(1i))];
                        if ((_e7562 & 1i) == 0i) {
                            phi_30343_ = _e7567.xy;
                        } else {
                            phi_30343_ = _e7567.zw;
                        }
                        let _e7573 = phi_30343_;
                        let _e7575 = unpack2x16float(_e7573.x);
                        let _e7583 = vec3(_e7475.x);
                        let _e7596 = (_e7276 * (1f - _e7219));
                        phi_32056_ = (_e7217 + ((mix(mix(mix(vec3<f32>(_e7389.x, _e7389.y, unpack2x16float(_e7387.y).x), vec3<f32>(_e7409.x, _e7409.y, unpack2x16float(_e7407.y).x), _e7459), mix(vec3<f32>(_e7431.x, _e7431.y, unpack2x16float(_e7429.y).x), vec3<f32>(_e7451.x, _e7451.y, unpack2x16float(_e7449.y).x), _e7459), vec3(_e7351.y)), mix(mix(vec3<f32>(_e7513.x, _e7513.y, unpack2x16float(_e7511.y).x), vec3<f32>(_e7533.x, _e7533.y, unpack2x16float(_e7531.y).x), _e7583), mix(vec3<f32>(_e7555.x, _e7555.y, unpack2x16float(_e7553.y).x), vec3<f32>(_e7575.x, _e7575.y, unpack2x16float(_e7573.y).x), _e7583), vec3(_e7475.y)), vec3((_e7339 - f32(_e7341)))) * _e7287.w) * _e7596));
                        phi_32055_ = (_e7219 + _e7596);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7601 = phi_32056_;
                        let _e7603 = phi_32055_;
                        phi_30378_ = _e7601;
                        phi_30312_ = _e7603;
                        phi_30311_ = (_e7221 + 1i);
                    }
                }
                let _e7606 = local_76;
                let _e7610 = local_77;
                let _e7611 = (_e7610 + (_e7212 * (1f - _e7606)));
                phi_6865_ = _e2850;
                if _e2850 {
                    let _e7614 = global.member_33[2u];
                    phi_6865_ = (_e7614 > 0.5f);
                }
                let _e7617 = phi_6865_;
                phi_30488_ = _e7611;
                if _e7617 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7620 = global.member_31;
                            let _e7621 = _e7620.xyz;
                            let _e7624 = global.member_33[0u];
                            let _e7629 = global.member_31[3u];
                            let _e7638 = global.member_32[1u];
                            let _e7644 = global.member_32[0u];
                            let _e7647 = (((_e7644 * (1f - smoothstep((_e7624 * 0.5f), _e7624, abs((dot(_e7621, _e2055) - _e7629))))) * smoothstep(0.5f, 0.9f, dot(_e2062, _e7621))) * (1f - smoothstep((_e7638 * 0.5f), _e7638, _e5293)));
                            if (_e7647 <= 0f) {
                                phi_30454_ = _e7611;
                                break;
                            }
                            let _e7654 = global.member_32[3u];
                            let _e7656 = (_e2055 + ((_e2047 - (_e7621 * dot(_e2047, _e7621))) * _e7654));
                            let _e7658 = global.member_30;
                            let _e7663 = (_e7658 * vec4<f32>(_e7656.x, _e7656.y, _e7656.z, 1f));
                            let _e7675 = global.member_32[2u];
                            phi_30453_ = 0f;
                            phi_30452_ = vec3<f32>(0f, 0f, 0f);
                            phi_30451_ = 0i;
                            loop {
                                let _e7678 = phi_30453_;
                                let _e7680 = phi_30452_;
                                let _e7682 = phi_30451_;
                                local_78 = _e7680;
                                local_79 = _e7678;
                                if (_e7682 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7684 = f32(_e7682);
                                    let _e7689 = (_e7684 * 2.3999631f);
                                    let _e7693 = global.member_33[1u];
                                    let _e7698 = ((((vec2<f32>(_e7663.x, -(_e7663.y)) / vec2(_e7663.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e7689) * _e7693), sin(_e7689)) * (sqrt(((_e7684 + 0.5f) * 0.083333336f)) * (_e7675 * _e5293))));
                                    let _e7700 = min(_e7698, (vec2<f32>(1f, 1f) - _e7698));
                                    let _e7704 = smoothstep(0f, 0.04f, min(_e7700.x, _e7700.y));
                                    let _e7706 = textureSampleLevel(global_27, global_12, clamp(_e7698, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e7707 = _e7706.xyz;
                                    phi_30453_ = (_e7678 + (_e7706.w * _e7704));
                                    phi_30452_ = (_e7680 + ((_e7707 / (vec3<f32>(1f, 1f, 1f) - min(_e7707, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e7704));
                                    phi_30451_ = (_e7682 + 1i);
                                }
                            }
                            let _e7718 = local_78;
                            let _e7721 = local_79;
                            phi_30454_ = mix(_e7611, ((_e7718 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e7611 * (1f - (_e7721 * 0.083333336f)))), vec3(_e7647));
                            break;
                        }
                    }
                    let _e7729 = phi_30454_;
                    phi_30488_ = _e7729;
                }
                let _e7731 = phi_30488_;
                phi_30487_ = _e7731;
            }
            let _e7733 = phi_30487_;
            phi_31064_ = (_e5762 + (((_e5757 * (_e7047 - _e5626)) + (_e5755 * (_e7733 - _e5750))) * _e2936));
            phi_31000_ = _e7733;
            phi_30927_ = _e7047;
        }
        let _e7742 = phi_31064_;
        let _e7744 = phi_31000_;
        let _e7746 = phi_30927_;
        switch bitcast<i32>(0u) {
            default: {
                let _e7750 = global.member_35[0u];
                local_99 = _e7750;
                if (_e7750 < 0.5f) {
                    phi_30682_ = 1f;
                    phi_30672_ = vec3<f32>(0f, 1f, 0f);
                    phi_30663_ = vec3<f32>(0f, 0f, 0f);
                    phi_30654_ = 1f;
                    phi_30646_ = vec3<f32>(0f, 0f, 0f);
                    phi_30639_ = vec3<f32>(0f, 0f, 0f);
                    phi_30632_ = vec2<f32>(0f, 0f);
                    phi_30631_ = false;
                    break;
                }
                let _e7752 = i32(_e7750);
                let _e7755 = global.member_35[1u];
                let _e7756 = i32(_e7755);
                let _e7757 = (_e7752 * _e7756);
                let _e7760 = global.member_35[3u];
                let _e7762 = i32((_e7760 + 0.5f));
                let _e7763 = global_3;
                let _e7769 = global.member_35[2u];
                let _e7773 = f32((1i << bitcast<u32>(i32(_e7769))));
                let _e7775 = (vec2<f32>(vec2<i32>(_e7763.xy)) / vec2(_e7773));
                let _e7777 = vec2<i32>(floor(_e7775));
                let _e7779 = (_e7775 - vec2<f32>(_e7777));
                let _e7780 = length(_e2056);
                let _e7783 = fwidth(_e7780);
                phi_30606_ = vec3<f32>(0f, 0f, 0f);
                phi_30601_ = vec3<f32>(0f, 0f, 0f);
                phi_30599_ = vec2<f32>(0f, 0f);
                phi_30597_ = 0f;
                phi_30594_ = vec3<f32>(0f, 0f, 0f);
                phi_30592_ = vec3<f32>(0f, 0f, 0f);
                phi_30591_ = 0f;
                phi_30590_ = 0f;
                phi_30589_ = 0i;
                loop {
                    let _e7788 = phi_30606_;
                    let _e7790 = phi_30601_;
                    let _e7792 = phi_30599_;
                    let _e7794 = phi_30597_;
                    let _e7796 = phi_30594_;
                    let _e7798 = phi_30592_;
                    let _e7800 = phi_30591_;
                    let _e7802 = phi_30590_;
                    let _e7804 = phi_30589_;
                    local_80 = _e7802;
                    local_81 = _e7802;
                    local_82 = _e7800;
                    local_83 = _e7798;
                    local_84 = _e7798;
                    local_85 = _e7798;
                    local_86 = _e7802;
                    local_87 = _e7802;
                    local_88 = _e7802;
                    local_89 = _e7796;
                    local_90 = _e7794;
                    local_91 = _e7802;
                    local_92 = _e7792;
                    local_93 = _e7790;
                    local_94 = _e7792;
                    local_95 = _e7788;
                    local_96 = _e7802;
                    local_97 = _e7802;
                    local_98 = _e7792;
                    if (_e7804 < 4i) {
                        let _e7809 = vec2<i32>((_e7804 & 1i), (_e7804 >> bitcast<u32>(1i)));
                        let _e7814 = min((_e7777 + _e7809), vec2<i32>((_e7752 - 1i), (_e7756 - 1i)));
                        let _e7818 = ((_e7814.y * _e7752) + _e7814.x);
                        let _e7821 = global_5.member[_e7818];
                        if (abs((bitcast<f32>((_e7821 & 4294967040u)) - _e7780)) > (((0.01f * _e7780) + 0.01f) + ((1.5f * _e7783) * _e7773))) {
                            phi_32090_ = _e7788;
                            phi_32088_ = _e7790;
                            phi_32086_ = _e7792;
                            phi_32083_ = _e7794;
                            phi_32080_ = _e7796;
                            phi_32076_ = _e7798;
                            phi_32071_ = _e7800;
                            phi_32066_ = _e7802;
                            continue;
                        }
                        let _e7829 = mix((vec2<f32>(1f, 1f) - _e7779), _e7779, vec2<f32>(_e7809));
                        let _e7833 = max((_e7829.x * _e7829.y), 0.01f);
                        phi_32079_ = _e7798;
                        if ((_e7762 & 1i) != 0i) {
                            let _e7844 = global_5.member[(_e7757 + _e7818)];
                            let _e7845 = unpack2x16snorm(_e7844);
                            let _e7851 = ((1f - abs(_e7845.x)) - abs(_e7845.y));
                            let _e7852 = vec3<f32>(_e7845.x, _e7845.y, _e7851);
                            phi_30611_ = _e7852;
                            if (_e7851 < 0f) {
                                let _e7862 = ((vec2<f32>(1f, 1f) - abs(_e7852.yx)) * vec2<f32>(select(-1f, 1f, (_e7845.x >= 0f)), select(-1f, 1f, (_e7845.y >= 0f))));
                                let _e7867 = vec3<f32>(_e7862.x, _e7852.y, _e7852.z);
                                phi_30611_ = vec3<f32>(_e7867.x, _e7862.y, _e7867.z);
                            }
                            let _e7874 = phi_30611_;
                            phi_32079_ = (_e7798 + (normalize(_e7874) * _e7833));
                        }
                        let _e7879 = phi_32079_;
                        phi_32085_ = _e7794;
                        phi_32082_ = _e7796;
                        if ((_e7762 & 2i) != 0i) {
                            let _e7886 = global_5.member[((2i * _e7757) + _e7818)];
                            let _e7911 = global_5.member[((3i * _e7757) + _e7818)];
                            phi_32085_ = (_e7794 + (_e7833 * bitcast<f32>(_e7911)));
                            phi_32082_ = (_e7796 + ((vec3<f32>(f32((_e7886 & 511u)), f32(((_e7886 >> bitcast<u32>(9i)) & 511u)), f32(((_e7886 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7886 >> bitcast<u32>(27i))) - 24i)))) * _e7833));
                        }
                        let _e7916 = phi_32085_;
                        let _e7918 = phi_32082_;
                        phi_32091_ = _e7788;
                        phi_32089_ = _e7790;
                        phi_32087_ = _e7792;
                        if ((_e7762 & 4i) != 0i) {
                            let _e7925 = global_5.member[((5i * _e7757) + _e7818)];
                            let _e7926 = unpack2x16float(_e7925);
                            let _e7933 = global_5.member[((4i * _e7757) + _e7818)];
                            let _e7960 = global_5.member[((6i * _e7757) + _e7818)];
                            phi_32091_ = (_e7788 + ((vec3<f32>(f32((_e7960 & 511u)), f32(((_e7960 >> bitcast<u32>(9i)) & 511u)), f32(((_e7960 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7960 >> bitcast<u32>(27i))) - 24i)))) * (_e7833 * _e7926.y)));
                            phi_32089_ = (_e7790 + ((vec3<f32>(f32((_e7933 & 511u)), f32(((_e7933 >> bitcast<u32>(9i)) & 511u)), f32(((_e7933 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7933 >> bitcast<u32>(27i))) - 24i)))) * (_e7833 * _e7926.x)));
                            phi_32087_ = (_e7792 + (_e7926 * _e7833));
                        }
                        let _e7984 = phi_32091_;
                        let _e7986 = phi_32089_;
                        let _e7988 = phi_32087_;
                        phi_32090_ = _e7984;
                        phi_32088_ = _e7986;
                        phi_32086_ = _e7988;
                        phi_32083_ = _e7916;
                        phi_32080_ = _e7918;
                        phi_32076_ = _e7879;
                        phi_32071_ = (_e7800 + (_e7833 * f32((_e7821 & 255u))));
                        phi_32066_ = (_e7802 + _e7833);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7990 = phi_32090_;
                        let _e7992 = phi_32088_;
                        let _e7994 = phi_32086_;
                        let _e7996 = phi_32083_;
                        let _e7998 = phi_32080_;
                        let _e8000 = phi_32076_;
                        let _e8002 = phi_32071_;
                        let _e8004 = phi_32066_;
                        phi_30606_ = _e7990;
                        phi_30601_ = _e7992;
                        phi_30599_ = _e7994;
                        phi_30597_ = _e7996;
                        phi_30594_ = _e7998;
                        phi_30592_ = _e8000;
                        phi_30591_ = _e8002;
                        phi_30590_ = _e8004;
                        phi_30589_ = (_e7804 + 1i);
                    }
                }
                let _e8007 = local_80;
                if (_e8007 < 0.0001f) {
                    phi_30682_ = 1f;
                    phi_30672_ = vec3<f32>(0f, 1f, 0f);
                    phi_30663_ = vec3<f32>(0f, 0f, 0f);
                    phi_30654_ = 1f;
                    phi_30646_ = vec3<f32>(0f, 0f, 0f);
                    phi_30639_ = vec3<f32>(0f, 0f, 0f);
                    phi_30632_ = vec2<f32>(0f, 0f);
                    phi_30631_ = false;
                    break;
                }
                let _e8010 = local_81;
                let _e8013 = local_82;
                let _e8016 = local_83;
                let _e8018 = local_84;
                phi_30681_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e8016, _e8018) > 0.00000001f) {
                    let _e8022 = local_85;
                    phi_30681_ = normalize(_e8022);
                }
                let _e8025 = phi_30681_;
                let _e8027 = local_86;
                let _e8029 = local_87;
                let _e8031 = local_88;
                let _e8034 = local_89;
                let _e8037 = local_90;
                let _e8039 = local_91;
                let _e8042 = local_92;
                if (_e8042.x > 0.00001f) {
                    let _e8047 = local_93;
                    phi_30602_ = (_e8047 / vec3(_e8042.x));
                } else {
                    phi_30602_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8050 = phi_30602_;
                let _e8052 = local_94;
                if (_e8052.y > 0.00001f) {
                    let _e8057 = local_95;
                    phi_30607_ = (_e8057 / vec3(_e8052.y));
                } else {
                    phi_30607_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8060 = phi_30607_;
                let _e8062 = local_96;
                let _e8064 = local_97;
                let _e8067 = local_98;
                phi_30682_ = (_e8013 / (255f * _e8010));
                phi_30672_ = _e8025;
                phi_30663_ = (_e8034 / vec3<f32>(_e8027, _e8029, _e8031));
                phi_30654_ = (_e8037 / _e8039);
                phi_30646_ = _e8050;
                phi_30639_ = _e8060;
                phi_30632_ = (_e8067 / vec2<f32>(_e8062, _e8064));
                phi_30631_ = true;
                break;
            }
        }
        let _e8070 = phi_30682_;
        let _e8072 = phi_30672_;
        let _e8074 = phi_30663_;
        let _e8076 = phi_30654_;
        let _e8078 = phi_30646_;
        let _e8080 = phi_30639_;
        let _e8082 = phi_30632_;
        let _e8084 = phi_30631_;
        phi_31267_ = _e7742;
        if _e8084 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8086 = (_e2020 <= 0f);
                    phi_21861_ = _e8086;
                    if !(_e8086) {
                        phi_21861_ = (dot(_e2018, _e2018) < 0.000001f);
                    }
                    let _e8091 = phi_21861_;
                    phi_21868_ = _e8091;
                    if !(_e8091) {
                        let _e8095 = global.member_35[3u];
                        phi_21868_ = ((i32((_e8095 + 0.5f)) & 4i) == 0i);
                    }
                    let _e8101 = phi_21868_;
                    if _e8101 {
                        phi_30920_ = _e8078;
                        phi_30919_ = _e8082;
                        break;
                    }
                    let _e8103 = local_99;
                    let _e8104 = i32(_e8103);
                    let _e8107 = global.member_35[1u];
                    let _e8108 = i32(_e8107);
                    let _e8109 = (_e8104 * _e8108);
                    let _e8110 = global_3;
                    let _e8116 = global.member_35[2u];
                    let _e8135 = clamp(vec2<i32>(floor((((vec2<f32>(vec2<i32>(_e8110.xy)) / vec2(f32((1i << bitcast<u32>(i32(_e8116)))))) + (vec2<f32>(_e2018.x, -(_e2018.y)) * 10f)) + vec2<f32>(0.5f, 0.5f)))), vec2<i32>(0i, 0i), vec2<i32>((_e8104 - 1i), (_e8108 - 1i)));
                    let _e8139 = ((_e8135.y * _e8104) + _e8135.x);
                    let _e8140 = length(_e2056);
                    let _e8145 = global_5.member[_e8139];
                    if (abs((bitcast<f32>((_e8145 & 4294967040u)) - _e8140)) > ((0.03f * _e8140) + 0.05f)) {
                        phi_30920_ = _e8078;
                        phi_30919_ = _e8082;
                        break;
                    }
                    let _e8155 = global_5.member[((5i * _e8109) + _e8139)];
                    if (unpack2x16float(_e8155).x <= 0.01f) {
                        phi_30920_ = _e8078;
                        phi_30919_ = _e8082;
                        break;
                    }
                    let _e8163 = global_5.member[((4i * _e8109) + _e8139)];
                    phi_30920_ = (vec3<f32>(f32((_e8163 & 511u)), f32(((_e8163 >> bitcast<u32>(9i)) & 511u)), f32(((_e8163 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e8163 >> bitcast<u32>(27i))) - 24i))));
                    phi_30919_ = vec2<f32>(unpack2x16float(_e8155).x, _e8082.y);
                    break;
                }
            }
            let _e8186 = phi_30920_;
            let _e8188 = phi_30919_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e8192 = global.member_35[3u];
                    let _e8194 = i32((_e8192 + 0.5f));
                    let _e8196 = ((_e8194 & 1i) != 0i);
                    local_100 = _e8196;
                    local_101 = _e8194;
                    if _e8196 {
                        phi_30937_ = max(vec3(_e8070), (((((((_e5300 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e8070) + ((_e5300 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e8070) + ((_e5300 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e8070));
                    } else {
                        phi_30937_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e8211 = phi_30937_;
                    let _e8212 = (_e7746 * _e8211);
                    if ((_e8194 & 2i) == 0i) {
                        phi_30938_ = _e8212;
                        break;
                    }
                    let _e8219 = global.member_36[1u];
                    phi_30938_ = mix(_e8212, (_e8074 + (_e8212 * _e8076)), vec3(_e8219));
                    break;
                }
            }
            let _e8223 = phi_30938_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e8228 = local_100;
                    phi_31030_ = _e7744;
                    if _e8228 {
                        let _e8231 = sqrt(clamp((1f - _e8070), 0f, 1f));
                        phi_31030_ = (_e7744 * smoothstep(((_e8231 - 0.2f) - _e5293), _e8231, dot(_e8072, reflect(-(_e2057), _e5320))));
                    }
                    let _e8238 = phi_31030_;
                    let _e8240 = local_101;
                    if ((_e8240 & 4i) == 0i) {
                        phi_31031_ = _e8238;
                        break;
                    }
                    let _e8245 = global.member_36[3u];
                    let _e8246 = max(_e8245, 0.01f);
                    let _e8249 = clamp((_e5293 / (0.5f * _e8246)), 0f, 1f);
                    let _e8261 = global.member_36[2u];
                    phi_31031_ = mix(_e8238, mix(_e8186, _e8080, vec3(_e8249)), vec3(clamp(((mix(_e8188.x, _e8188.y, _e8249) * (1f - smoothstep((0.6f * _e8246), _e8246, _e5293))) * _e8261), 0f, 1f)));
                    break;
                }
            }
            let _e8267 = phi_31031_;
            phi_31267_ = (_e7742 + (((_e5757 * (_e8223 - _e7746)) + (_e5755 * (_e8267 - _e7744))) * _e2936));
        }
        let _e8276 = phi_31267_;
        let _e8279 = global.member_13[3u];
        phi_31490_ = _e8276;
        if (_e8279 > 0.5f) {
            let _e8282 = global.member_11;
            let _e8287 = global.member_11[3u];
            let _e8289 = global_3;
            let _e8290 = _e8289.xy;
            let _e8292 = global.member_12;
            let _e8297 = global.member_13;
            let _e8300 = clamp(floor((_e8290 * _e8292.xy)), vec2<f32>(0f, 0f), (_e8297.xy - vec2<f32>(1f, 1f)));
            let _e8305 = global.member_12[2u];
            let _e8309 = global.member_12[3u];
            let _e8314 = global.member_13[2u];
            let _e8319 = global.member_13[1u];
            let _e8325 = global.member_13[0u];
            let _e8329 = u32(((((clamp(floor(((log2(max((dot(_e8282.xyz, _e2055) + _e8287), 0.000001f)) * _e8305) + _e8309)), 0f, (_e8314 - 1f)) * _e8319) + _e8300.y) * _e8325) + _e8300.x));
            let _e8336 = global_25.member[(_e8329 >> bitcast<u32>(2i))][(_e8329 & 3u)];
            let _e8337 = (_e8336 & 65535u);
            phi_31266_ = _e8276;
            phi_31074_ = _e8337;
            loop {
                let _e8341 = phi_31266_;
                let _e8343 = phi_31074_;
                local_125 = _e8341;
                if (_e8343 < (_e8337 + (_e8336 >> bitcast<u32>(16i)))) {
                    let _e8346 = (_e8343 / 3u);
                    let _e8353 = global_26.member[(_e8346 >> bitcast<u32>(2i))][(_e8346 & 3u)];
                    let _e8359 = ((_e8353 >> bitcast<u32>(((_e8343 - (_e8346 * 3u)) * 10u))) & 1023u);
                    let _e8362 = global_22.member[_e8359];
                    let _e8364 = (_e8362.xyz - _e2055);
                    let _e8365 = dot(_e8364, _e8364);
                    let _e8367 = (_e8365 * _e8362.w);
                    let _e8370 = clamp((1f - (_e8367 * _e8367)), 0f, 1f);
                    let _e8373 = (_e8364 * inverseSqrt(max(_e8365, 0.00000001f)));
                    let _e8376 = global_23.member[_e8359];
                    let _e8379 = global_24.member[_e8359];
                    let _e8387 = clamp(((dot(-(_e8373), _e8379.xyz) * _e8376.w) + _e8379.w), 0f, 1f);
                    let _e8394 = (_e8376.xyz * ((((_e8370 * _e8370) * _e8387) * _e8387) / max(_e8365, 0.0001f)));
                    phi_31264_ = _e8394;
                    if _e2065 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e8398 = global.member_21[2u];
                                let _e8399 = u32(_e8398);
                                if (_e8359 < _e8399) {
                                    let _e8403 = global.member_26[_e8359];
                                    let _e8406 = global.member_15[_e8359];
                                    let _e8415 = (_e8403.z * max((_e8406 * vec4<f32>(_e2055.x, _e2055.y, _e2055.z, 1f)).w, 0f));
                                    let _e8418 = global.member_25[0u];
                                    let _e8424 = global.member_25[1u];
                                    let _e8427 = ((_e2055 + (_e2062 * (_e8415 * _e8418))) + (_e8373 * (_e8415 * _e8424)));
                                    let _e8432 = (_e8406 * vec4<f32>(_e8427.x, _e8427.y, _e8427.z, 1f));
                                    if (_e8432.w <= 0f) {
                                        phi_31111_ = 1f;
                                        break;
                                    }
                                    let _e8437 = (_e8432.xyz / vec3(_e8432.w));
                                    let _e8439 = (_e8437.x < 0f);
                                    phi_22416_ = _e8439;
                                    if !(_e8439) {
                                        phi_22416_ = (_e8437.x > 1f);
                                    }
                                    let _e8443 = phi_22416_;
                                    phi_22423_ = _e8443;
                                    if !(_e8443) {
                                        phi_22423_ = (_e8437.y < 0f);
                                    }
                                    let _e8448 = phi_22423_;
                                    phi_22430_ = _e8448;
                                    if !(_e8448) {
                                        phi_22430_ = (_e8437.y > 1f);
                                    }
                                    let _e8453 = phi_22430_;
                                    phi_22437_ = _e8453;
                                    if !(_e8453) {
                                        phi_22437_ = (_e8437.z > 1f);
                                    }
                                    let _e8458 = phi_22437_;
                                    if _e8458 {
                                        phi_31111_ = 1f;
                                        break;
                                    }
                                    let _e8461 = _e8403.xy;
                                    let _e8463 = global.member_23;
                                    let _e8464 = _e8463.zw;
                                    let _e8467 = global.member_25[3u];
                                    let _e8469 = (_e8461 + (_e8437.xy * _e8464));
                                    let _e8471 = global.member_22;
                                    let _e8472 = _e8471.xy;
                                    let _e8473 = (_e8472 * 0.5f);
                                    let _e8474 = (_e8461 + _e8473);
                                    let _e8476 = ((_e8461 + _e8464) - _e8473);
                                    let _e8481 = vec4<f32>(_e8474.x, _e8474.y, _e8476.x, _e8476.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8485 = global.member_25[2u];
                                            let _e8486 = i32(_e8485);
                                            if (_e8486 > 0i) {
                                                let _e8491 = global.member_10[3u];
                                                let _e8499 = (fract((52.982918f * fract(dot((_e8290 + vec2((5.588238f * _e8491))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_31110_ = vec2<f32>(cos(_e8499), sin(_e8499));
                                                phi_31108_ = 0f;
                                                phi_31107_ = 0f;
                                                phi_31106_ = 0i;
                                                loop {
                                                    let _e8506 = phi_31110_;
                                                    let _e8508 = phi_31108_;
                                                    let _e8510 = phi_31107_;
                                                    let _e8512 = phi_31106_;
                                                    local_102 = _e8510;
                                                    local_103 = _e8508;
                                                    if (_e8512 < _e8486) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8516 = ((f32(_e8512) + 0.5f) * (1f / f32(_e8486)));
                                                        let _e8520 = (1f - (0.5f * _e8516));
                                                        let _e8525 = clamp((_e8469 + ((_e8506 * sqrt(_e8516)) * (_e8472 * _e8467))), _e8481.xy, _e8481.zw);
                                                        let _e8530 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8525.x, _e8525.y, _e8437.z).xy, _e8437.z);
                                                        phi_31110_ = vec2<f32>(((_e8506.x * -0.7373688f) - (_e8506.y * 0.6754903f)), ((_e8506.x * 0.6754903f) + (_e8506.y * -0.7373688f)));
                                                        phi_31108_ = (_e8508 + _e8520);
                                                        phi_31107_ = (_e8510 + (_e8520 * _e8530));
                                                        phi_31106_ = (_e8512 + 1i);
                                                    }
                                                }
                                                let _e8545 = local_102;
                                                let _e8547 = local_103;
                                                phi_31109_ = (_e8545 / _e8547);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e8552 = global.member_22[2u];
                                                    let _e8553 = i32(_e8552);
                                                    if (_e8553 <= 0i) {
                                                        let _e8557 = clamp(_e8469, _e8481.xy, _e8481.zw);
                                                        let _e8562 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8557.x, _e8557.y, _e8437.z).xy, _e8437.z);
                                                        phi_31105_ = _e8562;
                                                        break;
                                                    }
                                                    let _e8564 = ((_e8469 / _e8472) + vec2<f32>(0.5f, 0.5f));
                                                    let _e8565 = floor(_e8564);
                                                    let _e8566 = (_e8564 - _e8565);
                                                    let _e8568 = (_e8553 == 1i);
                                                    if _e8568 {
                                                        let _e8569 = (_e8566 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e8569);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e8569);
                                                        let _e8575 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e8566) / _e8575) - vec2<f32>(1f, 1f));
                                                        let _e8579 = local_3[1i];
                                                        local_4[1i] = ((_e8566 / _e8579) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e8583 = (_e8566 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e8583);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e8583);
                                                        let _e8591 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e8566 * 2f)) / _e8591) - vec2<f32>(2f, 2f));
                                                        let _e8596 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e8566) / _e8596);
                                                        let _e8599 = local_3[2i];
                                                        local_4[2i] = ((_e8566 / _e8599) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e8604 = select(3i, 2i, _e8568);
                                                    phi_31098_ = 0f;
                                                    phi_31095_ = 0i;
                                                    loop {
                                                        let _e8606 = phi_31098_;
                                                        let _e8608 = phi_31095_;
                                                        local_104 = _e8606;
                                                        if (_e8608 < _e8604) {
                                                            phi_31104_ = _e8606;
                                                            phi_31101_ = 0i;
                                                            loop {
                                                                let _e8611 = phi_31104_;
                                                                let _e8613 = phi_31101_;
                                                                local_123 = _e8611;
                                                                if (_e8613 < _e8604) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8617 = local_4[_e8613][0u];
                                                                    let _e8620 = local_4[_e8608][1u];
                                                                    let _e8626 = clamp((_e8472 * ((_e8565 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8617, _e8620))), _e8481.xy, _e8481.zw);
                                                                    let _e8629 = local_3[_e8613][0u];
                                                                    let _e8632 = local_3[_e8608][1u];
                                                                    let _e8638 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8626.x, _e8626.y, _e8437.z).xy, _e8437.z);
                                                                    phi_31104_ = (_e8611 + ((_e8629 * _e8632) * _e8638));
                                                                    phi_31101_ = (_e8613 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10870 = local_123;
                                                            phi_31098_ = _e10870;
                                                            phi_31095_ = (_e8608 + 1i);
                                                        }
                                                    }
                                                    let _e8644 = local_104;
                                                    phi_31105_ = (_e8644 * select(0.0069444445f, 0.0625f, _e8568));
                                                    break;
                                                }
                                            }
                                            let _e8647 = phi_31105_;
                                            phi_31109_ = _e8647;
                                            break;
                                        }
                                    }
                                    let _e8649 = phi_31109_;
                                    phi_31111_ = _e8649;
                                    break;
                                }
                                let _e8650 = (_e8359 - _e8399);
                                let _e8653 = global.member_21[3u];
                                if (_e8650 >= u32(_e8653)) {
                                    phi_31111_ = 1f;
                                    break;
                                }
                                let _e8658 = global.member_27[_e8650];
                                let _e8661 = global.member_28[_e8650];
                                let _e8663 = _e8658.xyz;
                                let _e8666 = (_e8658.w * length((_e2055 - _e8663)));
                                let _e8669 = global.member_25[0u];
                                let _e8675 = global.member_25[1u];
                                let _e8679 = (((_e2055 + (_e2062 * (_e8666 * _e8669))) + (_e8373 * (_e8666 * _e8675))) - _e8663);
                                let _e8680 = abs(_e8679);
                                let _e8683 = (_e8680.x >= _e8680.y);
                                phi_22509_ = _e8683;
                                if _e8683 {
                                    phi_22509_ = (_e8680.x >= _e8680.z);
                                }
                                let _e8687 = phi_22509_;
                                if _e8687 {
                                    phi_31077_ = select(1i, 0i, (_e8679.x > 0f));
                                    phi_31075_ = _e8680.x;
                                } else {
                                    let _e8692 = (_e8680.y >= _e8680.z);
                                    if _e8692 {
                                        phi_31078_ = select(3i, 2i, (_e8679.y > 0f));
                                    } else {
                                        phi_31078_ = select(5i, 4i, (_e8679.z > 0f));
                                    }
                                    let _e8700 = phi_31078_;
                                    phi_31077_ = _e8700;
                                    phi_31075_ = select(_e8680.z, _e8680.y, _e8692);
                                }
                                let _e8703 = phi_31077_;
                                let _e8705 = phi_31075_;
                                if (_e8705 <= 0f) {
                                    phi_31111_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e8708 = local_5[_e8703];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e8711 = local_6[_e8703];
                                let _e8716 = global.member_24[2u];
                                let _e8719 = (vec2<f32>(dot(_e8679, _e8708), dot(_e8679, _e8711)) / vec2((_e8705 * _e8716)));
                                let _e8723 = (_e8661.z + (_e8661.w / _e8705));
                                if (_e8723 > 1f) {
                                    phi_31111_ = 1f;
                                    break;
                                }
                                let _e8738 = global.member_24;
                                let _e8739 = _e8738.xy;
                                let _e8741 = (_e8661.xy + (vec2<f32>(f32((_e8703 - (i32(floor((f32(_e8703) / f32(3i)))) * 3i))), f32((_e8703 / 3i))) * _e8739));
                                let _e8751 = global.member_25[3u];
                                let _e8753 = (_e8741 + (vec2<f32>((0.5f + (0.5f * _e8719.x)), (0.5f - (0.5f * _e8719.y))) * _e8739));
                                let _e8755 = global.member_22;
                                let _e8756 = _e8755.xy;
                                let _e8757 = (_e8756 * 0.5f);
                                let _e8758 = (_e8741 + _e8757);
                                let _e8760 = ((_e8741 + _e8739) - _e8757);
                                let _e8765 = vec4<f32>(_e8758.x, _e8758.y, _e8760.x, _e8760.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e8769 = global.member_25[2u];
                                        let _e8770 = i32(_e8769);
                                        if (_e8770 > 0i) {
                                            let _e8775 = global.member_10[3u];
                                            let _e8783 = (fract((52.982918f * fract(dot((_e8290 + vec2((5.588238f * _e8775))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_31094_ = vec2<f32>(cos(_e8783), sin(_e8783));
                                            phi_31092_ = 0f;
                                            phi_31091_ = 0f;
                                            phi_31090_ = 0i;
                                            loop {
                                                let _e8790 = phi_31094_;
                                                let _e8792 = phi_31092_;
                                                let _e8794 = phi_31091_;
                                                let _e8796 = phi_31090_;
                                                local_105 = _e8794;
                                                local_106 = _e8792;
                                                if (_e8796 < _e8770) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8800 = ((f32(_e8796) + 0.5f) * (1f / f32(_e8770)));
                                                    let _e8804 = (1f - (0.5f * _e8800));
                                                    let _e8809 = clamp((_e8753 + ((_e8790 * sqrt(_e8800)) * (_e8756 * _e8751))), _e8765.xy, _e8765.zw);
                                                    let _e8814 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8809.x, _e8809.y, _e8723).xy, _e8723);
                                                    phi_31094_ = vec2<f32>(((_e8790.x * -0.7373688f) - (_e8790.y * 0.6754903f)), ((_e8790.x * 0.6754903f) + (_e8790.y * -0.7373688f)));
                                                    phi_31092_ = (_e8792 + _e8804);
                                                    phi_31091_ = (_e8794 + (_e8804 * _e8814));
                                                    phi_31090_ = (_e8796 + 1i);
                                                }
                                            }
                                            let _e8829 = local_105;
                                            let _e8831 = local_106;
                                            phi_31093_ = (_e8829 / _e8831);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8836 = global.member_22[2u];
                                                let _e8837 = i32(_e8836);
                                                if (_e8837 <= 0i) {
                                                    let _e8841 = clamp(_e8753, _e8765.xy, _e8765.zw);
                                                    let _e8846 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8841.x, _e8841.y, _e8723).xy, _e8723);
                                                    phi_31089_ = _e8846;
                                                    break;
                                                }
                                                let _e8848 = ((_e8753 / _e8756) + vec2<f32>(0.5f, 0.5f));
                                                let _e8849 = floor(_e8848);
                                                let _e8850 = (_e8848 - _e8849);
                                                let _e8852 = (_e8837 == 1i);
                                                if _e8852 {
                                                    let _e8853 = (_e8850 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e8853);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e8853);
                                                    let _e8859 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e8850) / _e8859) - vec2<f32>(1f, 1f));
                                                    let _e8863 = local_1[1i];
                                                    local_2[1i] = ((_e8850 / _e8863) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e8867 = (_e8850 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e8867);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e8867);
                                                    let _e8875 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e8850 * 2f)) / _e8875) - vec2<f32>(2f, 2f));
                                                    let _e8880 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e8850) / _e8880);
                                                    let _e8883 = local_1[2i];
                                                    local_2[2i] = ((_e8850 / _e8883) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8888 = select(3i, 2i, _e8852);
                                                phi_31082_ = 0f;
                                                phi_31079_ = 0i;
                                                loop {
                                                    let _e8890 = phi_31082_;
                                                    let _e8892 = phi_31079_;
                                                    local_107 = _e8890;
                                                    if (_e8892 < _e8888) {
                                                        phi_31088_ = _e8890;
                                                        phi_31085_ = 0i;
                                                        loop {
                                                            let _e8895 = phi_31088_;
                                                            let _e8897 = phi_31085_;
                                                            local_124 = _e8895;
                                                            if (_e8897 < _e8888) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8901 = local_2[_e8897][0u];
                                                                let _e8904 = local_2[_e8892][1u];
                                                                let _e8910 = clamp((_e8756 * ((_e8849 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8901, _e8904))), _e8765.xy, _e8765.zw);
                                                                let _e8913 = local_1[_e8897][0u];
                                                                let _e8916 = local_1[_e8892][1u];
                                                                let _e8922 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8910.x, _e8910.y, _e8723).xy, _e8723);
                                                                phi_31088_ = (_e8895 + ((_e8913 * _e8916) * _e8922));
                                                                phi_31085_ = (_e8897 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10889 = local_124;
                                                        phi_31082_ = _e10889;
                                                        phi_31079_ = (_e8892 + 1i);
                                                    }
                                                }
                                                let _e8928 = local_107;
                                                phi_31089_ = (_e8928 * select(0.0069444445f, 0.0625f, _e8852));
                                                break;
                                            }
                                        }
                                        let _e8931 = phi_31089_;
                                        phi_31093_ = _e8931;
                                        break;
                                    }
                                }
                                let _e8933 = phi_31093_;
                                phi_31111_ = _e8933;
                                break;
                            }
                        }
                        let _e8935 = phi_31111_;
                        phi_31264_ = (_e8394 * _e8935);
                    }
                    let _e8938 = phi_31264_;
                    let _e8940 = normalize((_e8373 + _e2057));
                    let _e8942 = clamp(dot(_e2047, _e8373), 0f, 1f);
                    let _e8944 = clamp(dot(_e2047, _e8940), 0f, 1f);
                    let _e8950 = (_e5302 + (_e5339 * pow((1f - clamp(dot(_e2057, _e8940), 0f, 1f)), 5f)));
                    let _e8953 = (((_e8944 * _e8944) * _e5344) + 1f);
                    local_122 = (_e8341 + (((((vec3<f32>(1f, 1f, 1f) - _e8950) * _e5300) + ((_e8950 * ((_e5342 / ((3.1415927f * _e8953) * _e8953)) * (0.5f / max(((_e8942 * _e5354) + (_e5334 * sqrt((((_e8942 * _e8942) * _e5351) + _e5342)))), 0.00001f)))) * 3.1415927f)) * _e8942) * _e8938));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10856 = local_122;
                    phi_31266_ = _e10856;
                    phi_31074_ = (_e8343 + bitcast<u32>(1i));
                }
            }
            let _e10900 = local_125;
            phi_31490_ = _e10900;
        }
        let _e8978 = phi_31490_;
        phi_31491_ = _e5297;
        phi_31486_ = _e8978;
    }
    let _e8980 = phi_31491_;
    let _e8982 = phi_31486_;
    let _e8985 = global_15.member_1[1u];
    let _e8989 = global_15.member_5;
    let _e8991 = textureSample(global_35, global_12, _e371);
    let _e8994 = global_32;
    let _e8999 = global_34[2u];
    let _e9003 = -(length(_e2056));
    let _e9006 = global.member_7[3u];
    let _e9012 = global.member_9[3u];
    phi_31595_ = (1f - exp((_e9003 * _e9006)));
    if (_e9012 != 0f) {
        let _e9016 = (_e9012 * (_e2055 - _e2054).y);
        if (abs(_e9016) < 0.0001f) {
            phi_31592_ = (1f - (0.5f * _e9016));
        } else {
            phi_31592_ = ((1f - exp(min(-(_e9016), 60f))) / _e9016);
        }
        let _e9027 = phi_31592_;
        let _e9031 = global.member_6[1u];
        let _e9034 = global.member_6[3u];
        phi_31595_ = (1f - exp(((_e9003 * (_e9006 * exp(min((-(_e9012) * (_e9031 - _e9034)), 30f)))) * _e9027)));
    }
    let _e9045 = phi_31595_;
    let _e9047 = global.member_7;
    let _e9053 = global.member_34[2u];
    phi_31659_ = mix((mix(_e8982, _e8980, vec3(_e8985)) + (((_e8989.xyz * _e8991.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8994.yzw)) * _e8999)), _e9047.xyz, vec3(_e9045));
    if (_e9053 > 0.5f) {
        let _e9057 = global.member_29[0u];
        if (_e9057 > 0.5f) {
            let _e9060 = global.member_29;
            let _e9067 = ((_e9060.z * _e2047.x) - (_e9060.w * _e2047.z));
            let _e9071 = ((_e9060.w * _e2047.x) + (_e9060.z * _e2047.z));
            let _e9075 = (1.092548f * _e9067);
            local = array<f32, 9>(0.282095f, (0.488603f * _e2047.y), (0.488603f * _e9071), (0.488603f * _e9067), (_e9075 * _e2047.y), ((1.092548f * _e2047.y) * _e9071), (0.315392f * (((3f * _e9071) * _e9071) - 1f)), (_e9075 * _e9071), (0.546274f * ((_e9067 * _e9067) - (_e2047.y * _e2047.y))));
            phi_31618_ = vec3<f32>(0f, 0f, 0f);
            phi_31617_ = 0i;
            loop {
                let _e9090 = phi_31618_;
                let _e9092 = phi_31617_;
                local_108 = _e9090;
                if (_e9092 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9096 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e9092, 0i)), 0i);
                    let _e9099 = local[_e9092];
                    phi_31618_ = (_e9090 + (_e9096.xyz * _e9099));
                    phi_31617_ = (_e9092 + 1i);
                }
            }
            let _e9104 = local_108;
            let _e9108 = global.member_29[1u];
            phi_31619_ = (max(_e9104, vec3<f32>(0f, 0f, 0f)) * _e9108);
        } else {
            let _e9111 = global.member_9;
            let _e9114 = global.member_8;
            let _e9123 = global.member_8[3u];
            phi_31619_ = (mix(_e9111.xyz, _e9114.xyz, vec3(((_e2047.y * 0.5f) + 0.5f))) * _e9123);
        }
        let _e9126 = phi_31619_;
        let _e9129 = global.member_34[1u];
        phi_31624_ = _e9126;
        if (_e9129 > 0.5f) {
            let _e9134 = global.member_34[0u];
            phi_31623_ = _e9126;
            phi_31622_ = 0i;
            loop {
                let _e9137 = phi_31623_;
                let _e9139 = phi_31622_;
                local_126 = _e9137;
                if (_e9139 < i32(_e9129)) {
                    let _e9142 = (8i * (i32(_e9134) + _e9139));
                    let _e9146 = global_6.member[(_e9142 + 3i)];
                    let _e9147 = bitcast<vec4<f32>>(_e9146);
                    let _e9150 = global_6.member[_e9142];
                    let _e9151 = bitcast<vec4<f32>>(_e9150);
                    let _e9155 = global_6.member[(_e9142 + 1i)];
                    let _e9156 = bitcast<vec4<f32>>(_e9155);
                    let _e9160 = global_6.member[(_e9142 + 2i)];
                    let _e9161 = bitcast<vec4<f32>>(_e9160);
                    let _e9162 = _e9151.xyz;
                    let _e9166 = _e9156.xyz;
                    let _e9170 = _e9161.xyz;
                    let _e9174 = vec3<f32>((dot(_e9162, _e2055) + _e9151.w), (dot(_e9166, _e2055) + _e9156.w), (dot(_e9170, _e2055) + _e9161.w));
                    let _e9175 = _e9147.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e9179 = (_e9175 - abs(_e9174));
                            let _e9184 = min(_e9179.x, min(_e9179.y, _e9179.z));
                            if (_e9184 <= 0f) {
                                phi_31874_ = 0f;
                                break;
                            }
                            if (_e9147.w <= 0f) {
                                phi_31874_ = 1f;
                                break;
                            }
                            let _e9188 = min((_e9184 / _e9147.w), 1f);
                            phi_31874_ = ((_e9188 * _e9188) * (3f - (2f * _e9188)));
                            break;
                        }
                    }
                    let _e9194 = phi_31874_;
                    if (_e9194 <= 0f) {
                        phi_32143_ = _e9137;
                        continue;
                    }
                    let _e9199 = global_6.member[(_e9142 + 4i)];
                    let _e9201 = bitcast<vec4<f32>>(_e9199).xyz;
                    let _e9205 = global_6.member[(_e9142 + 5i)];
                    let _e9206 = bitcast<vec4<f32>>(_e9205);
                    let _e9211 = global_6.member[(_e9142 + 6i)][0u];
                    let _e9212 = bitcast<i32>(_e9211);
                    let _e9213 = dot(_e9162, _e2047);
                    let _e9214 = dot(_e9166, _e2047);
                    let _e9215 = dot(_e9170, _e2047);
                    let _e9216 = vec3<f32>(_e9213, _e9214, _e9215);
                    let _e9222 = ((_e2055 + (_e2047 * _e9206.x)) + (_e2057 * _e9206.y));
                    let _e9237 = clamp(((((vec3<f32>((dot(_e9162, _e9222) + _e9151.w), (dot(_e9166, _e9222) + _e9156.w), (dot(_e9170, _e9222) + _e9161.w)) + _e9175) / max((_e9175 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e9201) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e9201 - vec3<f32>(1f, 1f, 1f)));
                    let _e9238 = vec3<i32>(_e9201);
                    let _e9242 = min(vec3<i32>(_e9237), max((_e9238 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e9244 = (_e9237 - vec3<f32>(_e9242));
                    let _e9245 = (0.488603f * _e9214);
                    let _e9246 = (0.488603f * _e9215);
                    let _e9247 = (0.488603f * _e9213);
                    let _e9248 = (1.092548f * _e9213);
                    let _e9249 = (_e9248 * _e9214);
                    let _e9251 = ((1.092548f * _e9214) * _e9215);
                    let _e9255 = (0.315392f * (((3f * _e9215) * _e9215) - 1f));
                    let _e9256 = (_e9248 * _e9215);
                    let _e9260 = (0.546274f * ((_e9213 * _e9213) - (_e9214 * _e9214)));
                    let _e9261 = (_e9238 - vec3<i32>(1i, 1i, 1i));
                    let _e9262 = min(_e9242, _e9261);
                    let _e9273 = (_e9212 + ((_e9262.x + (_e9238.x * (_e9262.y + (_e9238.y * _e9262.z)))) * 4i));
                    let _e9274 = (vec3<f32>(1f, 1f, 1f) - _e9244);
                    let _e9281 = ((((((vec3<f32>(_e9262) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9201) * _e9175) * 2f) - _e9175) - _e9174);
                    let _e9287 = (dot((_e9281 * inverseSqrt(max(dot(_e9281, _e9281), 0.0000000001f))), _e9216) + 1f);
                    let _e9290 = (_e9274.x * _e9274.y);
                    let _e9297 = (_e9273 + 3i);
                    let _e9301 = global_6.member[_e9297][1u];
                    let _e9306 = (((_e9290 * _e9274.z) * ((0.25f * (_e9287 * _e9287)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9301).y > 0.5f)));
                    let _e9309 = global_6.member[_e9273];
                    let _e9313 = global_6.member[(_e9273 + 1i)];
                    let _e9317 = global_6.member[(_e9273 + 2i)];
                    let _e9320 = global_6.member[_e9297];
                    let _e9322 = unpack2x16float(_e9309.x);
                    let _e9324 = unpack2x16float(_e9309.y);
                    let _e9326 = unpack2x16float(_e9309.z);
                    let _e9328 = unpack2x16float(_e9309.w);
                    let _e9330 = unpack2x16float(_e9313.x);
                    let _e9332 = unpack2x16float(_e9313.y);
                    let _e9334 = unpack2x16float(_e9313.z);
                    let _e9336 = unpack2x16float(_e9313.w);
                    let _e9338 = unpack2x16float(_e9317.x);
                    let _e9340 = unpack2x16float(_e9317.y);
                    let _e9342 = unpack2x16float(_e9317.z);
                    let _e9344 = unpack2x16float(_e9317.w);
                    let _e9346 = unpack2x16float(_e9320.x);
                    let _e9402 = ((((((((((vec3<f32>(_e9322.x, _e9322.y, _e9324.x) * 0.282095f) + (vec3<f32>(_e9324.y, _e9326.x, _e9326.y) * _e9245)) + (vec3<f32>(_e9328.x, _e9328.y, _e9330.x) * _e9246)) + (vec3<f32>(_e9330.y, _e9332.x, _e9332.y) * _e9247)) + (vec3<f32>(_e9334.x, _e9334.y, _e9336.x) * _e9249)) + (vec3<f32>(_e9336.y, _e9338.x, _e9338.y) * _e9251)) + (vec3<f32>(_e9340.x, _e9340.y, _e9342.x) * _e9255)) + (vec3<f32>(_e9342.y, _e9344.x, _e9344.y) * _e9256)) + (vec3<f32>(_e9346.x, _e9346.y, unpack2x16float(_e9320.y).x) * _e9260)) * _e9306);
                    let _e9408 = min((_e9242 + vec3<i32>(1i, 0i, 0i)), _e9261);
                    let _e9417 = (_e9212 + ((_e9408.x + (_e9238.x * (_e9408.y + (_e9238.y * _e9408.z)))) * 4i));
                    let _e9424 = ((((((vec3<f32>(_e9408) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9201) * _e9175) * 2f) - _e9175) - _e9174);
                    let _e9430 = (dot((_e9424 * inverseSqrt(max(dot(_e9424, _e9424), 0.0000000001f))), _e9216) + 1f);
                    let _e9432 = (_e9244.x * _e9274.y);
                    let _e9438 = (_e9417 + 3i);
                    let _e9442 = global_6.member[_e9438][1u];
                    let _e9447 = (((_e9432 * _e9274.z) * ((0.25f * (_e9430 * _e9430)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9442).y > 0.5f)));
                    let _e9450 = global_6.member[_e9417];
                    let _e9454 = global_6.member[(_e9417 + 1i)];
                    let _e9458 = global_6.member[(_e9417 + 2i)];
                    let _e9461 = global_6.member[_e9438];
                    let _e9463 = unpack2x16float(_e9450.x);
                    let _e9465 = unpack2x16float(_e9450.y);
                    let _e9467 = unpack2x16float(_e9450.z);
                    let _e9469 = unpack2x16float(_e9450.w);
                    let _e9471 = unpack2x16float(_e9454.x);
                    let _e9473 = unpack2x16float(_e9454.y);
                    let _e9475 = unpack2x16float(_e9454.z);
                    let _e9477 = unpack2x16float(_e9454.w);
                    let _e9479 = unpack2x16float(_e9458.x);
                    let _e9481 = unpack2x16float(_e9458.y);
                    let _e9483 = unpack2x16float(_e9458.z);
                    let _e9485 = unpack2x16float(_e9458.w);
                    let _e9487 = unpack2x16float(_e9461.x);
                    let _e9543 = ((((((((((vec3<f32>(_e9463.x, _e9463.y, _e9465.x) * 0.282095f) + (vec3<f32>(_e9465.y, _e9467.x, _e9467.y) * _e9245)) + (vec3<f32>(_e9469.x, _e9469.y, _e9471.x) * _e9246)) + (vec3<f32>(_e9471.y, _e9473.x, _e9473.y) * _e9247)) + (vec3<f32>(_e9475.x, _e9475.y, _e9477.x) * _e9249)) + (vec3<f32>(_e9477.y, _e9479.x, _e9479.y) * _e9251)) + (vec3<f32>(_e9481.x, _e9481.y, _e9483.x) * _e9255)) + (vec3<f32>(_e9483.y, _e9485.x, _e9485.y) * _e9256)) + (vec3<f32>(_e9487.x, _e9487.y, unpack2x16float(_e9461.y).x) * _e9260)) * _e9447);
                    let _e9550 = min((_e9242 + vec3<i32>(0i, 1i, 0i)), _e9261);
                    let _e9559 = (_e9212 + ((_e9550.x + (_e9238.x * (_e9550.y + (_e9238.y * _e9550.z)))) * 4i));
                    let _e9566 = ((((((vec3<f32>(_e9550) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9201) * _e9175) * 2f) - _e9175) - _e9174);
                    let _e9572 = (dot((_e9566 * inverseSqrt(max(dot(_e9566, _e9566), 0.0000000001f))), _e9216) + 1f);
                    let _e9574 = (_e9274.x * _e9244.y);
                    let _e9580 = (_e9559 + 3i);
                    let _e9584 = global_6.member[_e9580][1u];
                    let _e9589 = (((_e9574 * _e9274.z) * ((0.25f * (_e9572 * _e9572)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9584).y > 0.5f)));
                    let _e9592 = global_6.member[_e9559];
                    let _e9596 = global_6.member[(_e9559 + 1i)];
                    let _e9600 = global_6.member[(_e9559 + 2i)];
                    let _e9603 = global_6.member[_e9580];
                    let _e9605 = unpack2x16float(_e9592.x);
                    let _e9607 = unpack2x16float(_e9592.y);
                    let _e9609 = unpack2x16float(_e9592.z);
                    let _e9611 = unpack2x16float(_e9592.w);
                    let _e9613 = unpack2x16float(_e9596.x);
                    let _e9615 = unpack2x16float(_e9596.y);
                    let _e9617 = unpack2x16float(_e9596.z);
                    let _e9619 = unpack2x16float(_e9596.w);
                    let _e9621 = unpack2x16float(_e9600.x);
                    let _e9623 = unpack2x16float(_e9600.y);
                    let _e9625 = unpack2x16float(_e9600.z);
                    let _e9627 = unpack2x16float(_e9600.w);
                    let _e9629 = unpack2x16float(_e9603.x);
                    let _e9685 = ((((((((((vec3<f32>(_e9605.x, _e9605.y, _e9607.x) * 0.282095f) + (vec3<f32>(_e9607.y, _e9609.x, _e9609.y) * _e9245)) + (vec3<f32>(_e9611.x, _e9611.y, _e9613.x) * _e9246)) + (vec3<f32>(_e9613.y, _e9615.x, _e9615.y) * _e9247)) + (vec3<f32>(_e9617.x, _e9617.y, _e9619.x) * _e9249)) + (vec3<f32>(_e9619.y, _e9621.x, _e9621.y) * _e9251)) + (vec3<f32>(_e9623.x, _e9623.y, _e9625.x) * _e9255)) + (vec3<f32>(_e9625.y, _e9627.x, _e9627.y) * _e9256)) + (vec3<f32>(_e9629.x, _e9629.y, unpack2x16float(_e9603.y).x) * _e9260)) * _e9589);
                    let _e9692 = min((_e9242 + vec3<i32>(1i, 1i, 0i)), _e9261);
                    let _e9701 = (_e9212 + ((_e9692.x + (_e9238.x * (_e9692.y + (_e9238.y * _e9692.z)))) * 4i));
                    let _e9708 = ((((((vec3<f32>(_e9692) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9201) * _e9175) * 2f) - _e9175) - _e9174);
                    let _e9714 = (dot((_e9708 * inverseSqrt(max(dot(_e9708, _e9708), 0.0000000001f))), _e9216) + 1f);
                    let _e9715 = (_e9244.x * _e9244.y);
                    let _e9721 = (_e9701 + 3i);
                    let _e9725 = global_6.member[_e9721][1u];
                    let _e9730 = (((_e9715 * _e9274.z) * ((0.25f * (_e9714 * _e9714)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9725).y > 0.5f)));
                    let _e9733 = global_6.member[_e9701];
                    let _e9737 = global_6.member[(_e9701 + 1i)];
                    let _e9741 = global_6.member[(_e9701 + 2i)];
                    let _e9744 = global_6.member[_e9721];
                    let _e9746 = unpack2x16float(_e9733.x);
                    let _e9748 = unpack2x16float(_e9733.y);
                    let _e9750 = unpack2x16float(_e9733.z);
                    let _e9752 = unpack2x16float(_e9733.w);
                    let _e9754 = unpack2x16float(_e9737.x);
                    let _e9756 = unpack2x16float(_e9737.y);
                    let _e9758 = unpack2x16float(_e9737.z);
                    let _e9760 = unpack2x16float(_e9737.w);
                    let _e9762 = unpack2x16float(_e9741.x);
                    let _e9764 = unpack2x16float(_e9741.y);
                    let _e9766 = unpack2x16float(_e9741.z);
                    let _e9768 = unpack2x16float(_e9741.w);
                    let _e9770 = unpack2x16float(_e9744.x);
                    let _e9826 = ((((((((((vec3<f32>(_e9746.x, _e9746.y, _e9748.x) * 0.282095f) + (vec3<f32>(_e9748.y, _e9750.x, _e9750.y) * _e9245)) + (vec3<f32>(_e9752.x, _e9752.y, _e9754.x) * _e9246)) + (vec3<f32>(_e9754.y, _e9756.x, _e9756.y) * _e9247)) + (vec3<f32>(_e9758.x, _e9758.y, _e9760.x) * _e9249)) + (vec3<f32>(_e9760.y, _e9762.x, _e9762.y) * _e9251)) + (vec3<f32>(_e9764.x, _e9764.y, _e9766.x) * _e9255)) + (vec3<f32>(_e9766.y, _e9768.x, _e9768.y) * _e9256)) + (vec3<f32>(_e9770.x, _e9770.y, unpack2x16float(_e9744.y).x) * _e9260)) * _e9730);
                    let _e9833 = min((_e9242 + vec3<i32>(0i, 0i, 1i)), _e9261);
                    let _e9842 = (_e9212 + ((_e9833.x + (_e9238.x * (_e9833.y + (_e9238.y * _e9833.z)))) * 4i));
                    let _e9849 = ((((((vec3<f32>(_e9833) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9201) * _e9175) * 2f) - _e9175) - _e9174);
                    let _e9855 = (dot((_e9849 * inverseSqrt(max(dot(_e9849, _e9849), 0.0000000001f))), _e9216) + 1f);
                    let _e9862 = (_e9842 + 3i);
                    let _e9866 = global_6.member[_e9862][1u];
                    let _e9871 = (((_e9290 * _e9244.z) * ((0.25f * (_e9855 * _e9855)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9866).y > 0.5f)));
                    let _e9874 = global_6.member[_e9842];
                    let _e9878 = global_6.member[(_e9842 + 1i)];
                    let _e9882 = global_6.member[(_e9842 + 2i)];
                    let _e9885 = global_6.member[_e9862];
                    let _e9887 = unpack2x16float(_e9874.x);
                    let _e9889 = unpack2x16float(_e9874.y);
                    let _e9891 = unpack2x16float(_e9874.z);
                    let _e9893 = unpack2x16float(_e9874.w);
                    let _e9895 = unpack2x16float(_e9878.x);
                    let _e9897 = unpack2x16float(_e9878.y);
                    let _e9899 = unpack2x16float(_e9878.z);
                    let _e9901 = unpack2x16float(_e9878.w);
                    let _e9903 = unpack2x16float(_e9882.x);
                    let _e9905 = unpack2x16float(_e9882.y);
                    let _e9907 = unpack2x16float(_e9882.z);
                    let _e9909 = unpack2x16float(_e9882.w);
                    let _e9911 = unpack2x16float(_e9885.x);
                    let _e9967 = ((((((((((vec3<f32>(_e9887.x, _e9887.y, _e9889.x) * 0.282095f) + (vec3<f32>(_e9889.y, _e9891.x, _e9891.y) * _e9245)) + (vec3<f32>(_e9893.x, _e9893.y, _e9895.x) * _e9246)) + (vec3<f32>(_e9895.y, _e9897.x, _e9897.y) * _e9247)) + (vec3<f32>(_e9899.x, _e9899.y, _e9901.x) * _e9249)) + (vec3<f32>(_e9901.y, _e9903.x, _e9903.y) * _e9251)) + (vec3<f32>(_e9905.x, _e9905.y, _e9907.x) * _e9255)) + (vec3<f32>(_e9907.y, _e9909.x, _e9909.y) * _e9256)) + (vec3<f32>(_e9911.x, _e9911.y, unpack2x16float(_e9885.y).x) * _e9260)) * _e9871);
                    let _e9974 = min((_e9242 + vec3<i32>(1i, 0i, 1i)), _e9261);
                    let _e9983 = (_e9212 + ((_e9974.x + (_e9238.x * (_e9974.y + (_e9238.y * _e9974.z)))) * 4i));
                    let _e9990 = ((((((vec3<f32>(_e9974) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9201) * _e9175) * 2f) - _e9175) - _e9174);
                    let _e9996 = (dot((_e9990 * inverseSqrt(max(dot(_e9990, _e9990), 0.0000000001f))), _e9216) + 1f);
                    let _e10002 = (_e9983 + 3i);
                    let _e10006 = global_6.member[_e10002][1u];
                    let _e10011 = (((_e9432 * _e9244.z) * ((0.25f * (_e9996 * _e9996)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10006).y > 0.5f)));
                    let _e10014 = global_6.member[_e9983];
                    let _e10018 = global_6.member[(_e9983 + 1i)];
                    let _e10022 = global_6.member[(_e9983 + 2i)];
                    let _e10025 = global_6.member[_e10002];
                    let _e10027 = unpack2x16float(_e10014.x);
                    let _e10029 = unpack2x16float(_e10014.y);
                    let _e10031 = unpack2x16float(_e10014.z);
                    let _e10033 = unpack2x16float(_e10014.w);
                    let _e10035 = unpack2x16float(_e10018.x);
                    let _e10037 = unpack2x16float(_e10018.y);
                    let _e10039 = unpack2x16float(_e10018.z);
                    let _e10041 = unpack2x16float(_e10018.w);
                    let _e10043 = unpack2x16float(_e10022.x);
                    let _e10045 = unpack2x16float(_e10022.y);
                    let _e10047 = unpack2x16float(_e10022.z);
                    let _e10049 = unpack2x16float(_e10022.w);
                    let _e10051 = unpack2x16float(_e10025.x);
                    let _e10107 = ((((((((((vec3<f32>(_e10027.x, _e10027.y, _e10029.x) * 0.282095f) + (vec3<f32>(_e10029.y, _e10031.x, _e10031.y) * _e9245)) + (vec3<f32>(_e10033.x, _e10033.y, _e10035.x) * _e9246)) + (vec3<f32>(_e10035.y, _e10037.x, _e10037.y) * _e9247)) + (vec3<f32>(_e10039.x, _e10039.y, _e10041.x) * _e9249)) + (vec3<f32>(_e10041.y, _e10043.x, _e10043.y) * _e9251)) + (vec3<f32>(_e10045.x, _e10045.y, _e10047.x) * _e9255)) + (vec3<f32>(_e10047.y, _e10049.x, _e10049.y) * _e9256)) + (vec3<f32>(_e10051.x, _e10051.y, unpack2x16float(_e10025.y).x) * _e9260)) * _e10011);
                    let _e10114 = min((_e9242 + vec3<i32>(0i, 1i, 1i)), _e9261);
                    let _e10123 = (_e9212 + ((_e10114.x + (_e9238.x * (_e10114.y + (_e9238.y * _e10114.z)))) * 4i));
                    let _e10130 = ((((((vec3<f32>(_e10114) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9201) * _e9175) * 2f) - _e9175) - _e9174);
                    let _e10136 = (dot((_e10130 * inverseSqrt(max(dot(_e10130, _e10130), 0.0000000001f))), _e9216) + 1f);
                    let _e10142 = (_e10123 + 3i);
                    let _e10146 = global_6.member[_e10142][1u];
                    let _e10151 = (((_e9574 * _e9244.z) * ((0.25f * (_e10136 * _e10136)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10146).y > 0.5f)));
                    let _e10154 = global_6.member[_e10123];
                    let _e10158 = global_6.member[(_e10123 + 1i)];
                    let _e10162 = global_6.member[(_e10123 + 2i)];
                    let _e10165 = global_6.member[_e10142];
                    let _e10167 = unpack2x16float(_e10154.x);
                    let _e10169 = unpack2x16float(_e10154.y);
                    let _e10171 = unpack2x16float(_e10154.z);
                    let _e10173 = unpack2x16float(_e10154.w);
                    let _e10175 = unpack2x16float(_e10158.x);
                    let _e10177 = unpack2x16float(_e10158.y);
                    let _e10179 = unpack2x16float(_e10158.z);
                    let _e10181 = unpack2x16float(_e10158.w);
                    let _e10183 = unpack2x16float(_e10162.x);
                    let _e10185 = unpack2x16float(_e10162.y);
                    let _e10187 = unpack2x16float(_e10162.z);
                    let _e10189 = unpack2x16float(_e10162.w);
                    let _e10191 = unpack2x16float(_e10165.x);
                    let _e10247 = ((((((((((vec3<f32>(_e10167.x, _e10167.y, _e10169.x) * 0.282095f) + (vec3<f32>(_e10169.y, _e10171.x, _e10171.y) * _e9245)) + (vec3<f32>(_e10173.x, _e10173.y, _e10175.x) * _e9246)) + (vec3<f32>(_e10175.y, _e10177.x, _e10177.y) * _e9247)) + (vec3<f32>(_e10179.x, _e10179.y, _e10181.x) * _e9249)) + (vec3<f32>(_e10181.y, _e10183.x, _e10183.y) * _e9251)) + (vec3<f32>(_e10185.x, _e10185.y, _e10187.x) * _e9255)) + (vec3<f32>(_e10187.y, _e10189.x, _e10189.y) * _e9256)) + (vec3<f32>(_e10191.x, _e10191.y, unpack2x16float(_e10165.y).x) * _e9260)) * _e10151);
                    let _e10254 = min((_e9242 + vec3<i32>(1i, 1i, 1i)), _e9261);
                    let _e10263 = (_e9212 + ((_e10254.x + (_e9238.x * (_e10254.y + (_e9238.y * _e10254.z)))) * 4i));
                    let _e10270 = ((((((vec3<f32>(_e10254) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9201) * _e9175) * 2f) - _e9175) - _e9174);
                    let _e10276 = (dot((_e10270 * inverseSqrt(max(dot(_e10270, _e10270), 0.0000000001f))), _e9216) + 1f);
                    let _e10282 = (_e10263 + 3i);
                    let _e10286 = global_6.member[_e10282][1u];
                    let _e10291 = (((_e9715 * _e9244.z) * ((0.25f * (_e10276 * _e10276)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10286).y > 0.5f)));
                    let _e10294 = global_6.member[_e10263];
                    let _e10298 = global_6.member[(_e10263 + 1i)];
                    let _e10302 = global_6.member[(_e10263 + 2i)];
                    let _e10305 = global_6.member[_e10282];
                    let _e10307 = unpack2x16float(_e10294.x);
                    let _e10309 = unpack2x16float(_e10294.y);
                    let _e10311 = unpack2x16float(_e10294.z);
                    let _e10313 = unpack2x16float(_e10294.w);
                    let _e10315 = unpack2x16float(_e10298.x);
                    let _e10317 = unpack2x16float(_e10298.y);
                    let _e10319 = unpack2x16float(_e10298.z);
                    let _e10321 = unpack2x16float(_e10298.w);
                    let _e10323 = unpack2x16float(_e10302.x);
                    let _e10325 = unpack2x16float(_e10302.y);
                    let _e10327 = unpack2x16float(_e10302.z);
                    let _e10329 = unpack2x16float(_e10302.w);
                    let _e10331 = unpack2x16float(_e10305.x);
                    let _e10387 = ((((((((((vec3<f32>(_e10307.x, _e10307.y, _e10309.x) * 0.282095f) + (vec3<f32>(_e10309.y, _e10311.x, _e10311.y) * _e9245)) + (vec3<f32>(_e10313.x, _e10313.y, _e10315.x) * _e9246)) + (vec3<f32>(_e10315.y, _e10317.x, _e10317.y) * _e9247)) + (vec3<f32>(_e10319.x, _e10319.y, _e10321.x) * _e9249)) + (vec3<f32>(_e10321.y, _e10323.x, _e10323.y) * _e9251)) + (vec3<f32>(_e10325.x, _e10325.y, _e10327.x) * _e9255)) + (vec3<f32>(_e10327.y, _e10329.x, _e10329.y) * _e9256)) + (vec3<f32>(_e10331.x, _e10331.y, unpack2x16float(_e10305.y).x) * _e9260)) * _e10291);
                    let _e10392 = (((((((vec4<f32>(_e9402.x, _e9402.y, _e9402.z, _e9306) + vec4<f32>(_e9543.x, _e9543.y, _e9543.z, _e9447)) + vec4<f32>(_e9685.x, _e9685.y, _e9685.z, _e9589)) + vec4<f32>(_e9826.x, _e9826.y, _e9826.z, _e9730)) + vec4<f32>(_e9967.x, _e9967.y, _e9967.z, _e9871)) + vec4<f32>(_e10107.x, _e10107.y, _e10107.z, _e10011)) + vec4<f32>(_e10247.x, _e10247.y, _e10247.z, _e10151)) + vec4<f32>(_e10387.x, _e10387.y, _e10387.z, _e10291));
                    phi_32144_ = _e9137;
                    if (_e10392.w > 0.00001f) {
                        phi_32144_ = mix(_e9137, ((max(_e10392.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e10392.w)) * _e9206.z), vec3(_e9194));
                    }
                    let _e10404 = phi_32144_;
                    phi_32143_ = _e10404;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10406 = phi_32143_;
                    phi_31623_ = _e10406;
                    phi_31622_ = (_e9139 + 1i);
                }
            }
            let _e10916 = local_126;
            phi_31624_ = _e10916;
        }
        let _e10409 = phi_31624_;
        phi_31659_ = (_e10409 * _e2936);
    }
    let _e10412 = phi_31659_;
    let _e10415 = global.member_33[3u];
    phi_31660_ = _e10412;
    if (_e10415 > 0.5f) {
        phi_31660_ = (_e10412 / (vec3<f32>(1f, 1f, 1f) + _e10412));
    }
    let _e10420 = phi_31660_;
    global_36 = vec4<f32>(_e10420.x, _e10420.y, _e10420.z, (_e548 * _e553));
    let _e10425 = global_38;
    let _e10426 = global_39;
    switch bitcast<i32>(0u) {
        default: {
            if (_e10426.w <= 0f) {
                phi_31873_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_31873_ = (((_e10426.xy / vec2(_e10426.w)) - (_e10425.xy / vec2(_e10425.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e10440 = phi_31873_;
    global_37 = _e10440;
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
