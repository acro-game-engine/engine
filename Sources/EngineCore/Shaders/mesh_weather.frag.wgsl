// Generated from mesh_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 72ba81dee127bcd2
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
    var phi_28485_: vec2<f32>;
    var phi_28486_: vec2<f32>;
    var phi_28487_: vec2<f32>;
    var phi_28488_: vec2<f32>;
    var phi_28489_: vec2<f32>;
    var phi_28490_: vec2<f32>;
    var phi_28491_: vec2<f32>;
    var phi_28492_: vec2<f32>;
    var phi_28493_: vec2<f32>;
    var phi_28494_: vec4<f32>;
    var phi_28495_: vec4<f32>;
    var phi_28496_: vec4<f32>;
    var phi_28667_: vec4<f32>;
    var phi_28645_: vec2<f32>;
    var phi_28618_: vec4<f32>;
    var phi_28598_: vec2<f32>;
    var phi_28573_: vec4<f32>;
    var phi_28554_: vec2<f32>;
    var phi_28535_: vec3<f32>;
    var phi_28515_: vec3<f32>;
    var phi_28497_: vec4<f32>;
    var phi_28500_: vec3<f32>;
    var phi_28498_: f32;
    var local_28: vec3<f32>;
    var phi_29669_: vec2<f32>;
    var phi_29584_: f32;
    var phi_28695_: vec3<f32>;
    var phi_28503_: vec3<f32>;
    var phi_28530_: vec3<f32>;
    var phi_29456_: vec4<f32>;
    var phi_28512_: vec3<f32>;
    var phi_28504_: vec3<f32>;
    var phi_28585_: vec2<f32>;
    var phi_28586_: vec3<f32>;
    var phi_28636_: vec3<f32>;
    var phi_28629_: vec2<f32>;
    var phi_28630_: vec3<f32>;
    var phi_28685_: vec3<f32>;
    var phi_28678_: vec2<f32>;
    var phi_28679_: vec3<f32>;
    var phi_28686_: vec3<f32>;
    var phi_28506_: vec2<f32>;
    var phi_28507_: vec3<f32>;
    var phi_28689_: vec3<f32>;
    var phi_28688_: vec3<f32>;
    var phi_28687_: vec3<f32>;
    var phi_9111_: bool;
    var phi_9118_: bool;
    var phi_9125_: bool;
    var phi_28708_: i32;
    var phi_28709_: f32;
    var phi_28716_: vec2<f32>;
    var phi_28715_: i32;
    var local_29: vec2<f32>;
    var phi_28717_: vec2<f32>;
    var phi_30789_: vec2<f32>;
    var phi_28725_: vec3<f32>;
    var phi_28726_: vec3<f32>;
    var phi_28741_: vec3<f32>;
    var phi_28738_: vec3<f32>;
    var phi_30749_: vec2<f32>;
    var phi_29966_: f32;
    var phi_29869_: f32;
    var phi_29768_: f32;
    var phi_28740_: vec3<f32>;
    var phi_28737_: vec3<f32>;
    var phi_28742_: f32;
    var phi_6128_: bool;
    var phi_28854_: vec3<f32>;
    var phi_28745_: i32;
    var phi_10164_: bool;
    var local_30: i32;
    var local_31: i32;
    var phi_28747_: f32;
    var local_32: i32;
    var local_33: i32;
    var phi_10354_: bool;
    var phi_10361_: bool;
    var phi_10368_: bool;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: f32;
    var phi_28764_: vec2<f32>;
    var phi_28762_: f32;
    var phi_28761_: f32;
    var phi_28760_: i32;
    var local_38: f32;
    var local_39: f32;
    var phi_28752_: f32;
    var phi_28749_: i32;
    var phi_28758_: f32;
    var phi_28755_: i32;
    var local_40: f32;
    var phi_28759_: f32;
    var phi_28763_: f32;
    var phi_28765_: f32;
    var local_41: i32;
    var local_42: i32;
    var local_43: i32;
    var local_44: bool;
    var phi_28776_: f32;
    var phi_10840_: bool;
    var phi_10847_: bool;
    var phi_10854_: bool;
    var local_45: f32;
    var phi_28794_: vec2<f32>;
    var phi_28792_: f32;
    var phi_28791_: f32;
    var phi_28790_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_28782_: f32;
    var phi_28779_: i32;
    var phi_28788_: f32;
    var phi_28785_: i32;
    var local_48: f32;
    var phi_28789_: f32;
    var phi_28793_: f32;
    var phi_28795_: f32;
    var phi_28821_: f32;
    var phi_28818_: vec3<f32>;
    var phi_28820_: f32;
    var phi_28817_: vec3<f32>;
    var phi_28823_: vec3<f32>;
    var phi_28822_: f32;
    var local_49: f32;
    var local_50: f32;
    var phi_28883_: f32;
    var phi_28882_: f32;
    var phi_28881_: f32;
    var phi_28880_: i32;
    var phi_28890_: f32;
    var phi_28898_: f32;
    var phi_28894_: f32;
    var phi_28889_: f32;
    var phi_28885_: i32;
    var phi_31783_: f32;
    var phi_11343_: bool;
    var phi_11351_: bool;
    var local_51: f32;
    var phi_31787_: f32;
    var phi_31795_: f32;
    var phi_31794_: f32;
    var phi_31792_: f32;
    var phi_31784_: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var phi_28884_: f32;
    var phi_28903_: f32;
    var phi_30101_: f32;
    var phi_30100_: f32;
    var phi_29745_: vec3<f32>;
    var phi_29273_: vec4<f32>;
    var phi_29399_: vec4<f32>;
    var phi_29400_: vec4<f32>;
    var phi_29401_: vec4<f32>;
    var phi_29402_: f32;
    var phi_29427_: vec4<f32>;
    var phi_29439_: vec4<f32>;
    var phi_29440_: vec4<f32>;
    var phi_29441_: vec4<f32>;
    var phi_29520_: f32;
    var phi_30204_: f32;
    var phi_31282_: vec3<f32>;
    var phi_31281_: i32;
    var local_56: vec3<f32>;
    var phi_31283_: vec3<f32>;
    var phi_31293_: vec3<f32>;
    var phi_31292_: i32;
    var phi_31776_: f32;
    var phi_31859_: vec3<f32>;
    var phi_31858_: vec3<f32>;
    var local_57: vec3<f32>;
    var phi_31442_: vec3<f32>;
    var phi_31412_: vec3<f32>;
    var phi_31305_: f32;
    var phi_31302_: vec3<f32>;
    var phi_31299_: f32;
    var phi_31298_: f32;
    var phi_31297_: i32;
    var phi_31888_: f32;
    var phi_31885_: vec3<f32>;
    var phi_31886_: f32;
    var phi_31883_: vec3<f32>;
    var phi_31874_: f32;
    var phi_31869_: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: f32;
    var local_63: f32;
    var local_64: vec3<f32>;
    var local_65: f32;
    var local_66: f32;
    var phi_31390_: f32;
    var phi_31371_: vec3<f32>;
    var phi_31362_: f32;
    var phi_31339_: bool;
    var phi_31422_: vec3<f32>;
    var phi_31423_: vec3<f32>;
    var phi_31455_: vec3<f32>;
    var phi_31456_: vec3<f32>;
    var phi_31452_: u32;
    var phi_15234_: bool;
    var phi_15241_: bool;
    var phi_15248_: bool;
    var phi_15255_: bool;
    var phi_31669_: vec2<f32>;
    var phi_31667_: f32;
    var phi_31666_: f32;
    var phi_31665_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_31657_: f32;
    var phi_31654_: i32;
    var phi_31663_: f32;
    var phi_31660_: i32;
    var local_69: f32;
    var phi_31664_: f32;
    var phi_31668_: f32;
    var phi_15327_: bool;
    var phi_31637_: i32;
    var phi_31636_: i32;
    var phi_31634_: f32;
    var phi_31653_: vec2<f32>;
    var phi_31651_: f32;
    var phi_31650_: f32;
    var phi_31649_: i32;
    var local_70: f32;
    var local_71: f32;
    var phi_31641_: f32;
    var phi_31638_: i32;
    var phi_31647_: f32;
    var phi_31644_: i32;
    var local_72: f32;
    var phi_31648_: f32;
    var phi_31652_: f32;
    var phi_31670_: f32;
    var phi_31733_: vec3<f32>;
    var phi_31454_: vec3<f32>;
    var phi_29550_: vec4<f32>;
    var phi_29564_: vec4<f32>;
    var phi_29565_: vec4<f32>;
    var phi_29566_: vec4<f32>;
    var phi_29755_: f32;
    var phi_29754_: f32;
    var phi_30055_: f32;
    var phi_30054_: f32;
    var phi_30053_: vec3<f32>;
    var phi_30084_: vec3<f32>;
    var phi_30083_: vec3<f32>;
    var phi_30088_: f32;
    var phi_30087_: f32;
    var phi_30218_: vec3<f32>;
    var phi_30121_: vec3<f32>;
    var phi_30120_: i32;
    var local_73: vec3<f32>;
    var phi_30124_: i32;
    var phi_30125_: i32;
    var phi_30131_: i32;
    var phi_30132_: i32;
    var phi_30175_: vec3<f32>;
    var phi_30163_: vec2<f32>;
    var phi_30139_: vec3<f32>;
    var phi_6714_: bool;
    var phi_30159_: f32;
    var phi_30158_: vec3<f32>;
    var phi_30157_: i32;
    var local_74: vec3<f32>;
    var local_75: f32;
    var phi_30160_: vec3<f32>;
    var phi_30184_: vec3<f32>;
    var phi_30225_: vec3<f32>;
    var phi_30224_: i32;
    var phi_31276_: f32;
    var phi_31797_: vec3<f32>;
    var phi_31796_: vec3<f32>;
    var phi_30226_: vec3<f32>;
    var phi_30249_: i32;
    var phi_30250_: i32;
    var phi_30256_: i32;
    var phi_30257_: i32;
    var phi_30263_: vec3<f32>;
    var phi_30345_: vec3<f32>;
    var phi_30279_: f32;
    var phi_30278_: i32;
    var phi_30280_: f32;
    var phi_30281_: vec3<f32>;
    var phi_30282_: vec3<f32>;
    var phi_30283_: i32;
    var phi_30284_: i32;
    var phi_30290_: vec2<u32>;
    var phi_30292_: vec2<u32>;
    var phi_30295_: vec2<u32>;
    var phi_30296_: vec2<u32>;
    var phi_30297_: i32;
    var phi_30298_: i32;
    var phi_30304_: vec2<u32>;
    var phi_30306_: vec2<u32>;
    var phi_30309_: vec2<u32>;
    var phi_30310_: vec2<u32>;
    var phi_31811_: vec3<f32>;
    var phi_31810_: f32;
    var local_76: f32;
    var local_77: vec3<f32>;
    var phi_6836_: bool;
    var phi_30420_: f32;
    var phi_30419_: vec3<f32>;
    var phi_30418_: i32;
    var local_78: vec3<f32>;
    var local_79: f32;
    var phi_30421_: vec3<f32>;
    var phi_30455_: vec3<f32>;
    var phi_30454_: vec3<f32>;
    var phi_31031_: vec3<f32>;
    var phi_30967_: vec3<f32>;
    var phi_30894_: vec3<f32>;
    var phi_30573_: vec3<f32>;
    var phi_30568_: vec3<f32>;
    var phi_30566_: vec2<f32>;
    var phi_30564_: f32;
    var phi_30561_: vec3<f32>;
    var phi_30559_: vec3<f32>;
    var phi_30558_: f32;
    var phi_30557_: f32;
    var phi_30556_: i32;
    var phi_30578_: vec3<f32>;
    var phi_31834_: vec3<f32>;
    var phi_31840_: f32;
    var phi_31837_: vec3<f32>;
    var phi_31846_: vec3<f32>;
    var phi_31844_: vec3<f32>;
    var phi_31842_: vec2<f32>;
    var phi_31845_: vec3<f32>;
    var phi_31843_: vec3<f32>;
    var phi_31841_: vec2<f32>;
    var phi_31838_: f32;
    var phi_31835_: vec3<f32>;
    var phi_31831_: vec3<f32>;
    var phi_31826_: f32;
    var phi_31821_: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: f32;
    var local_83: vec3<f32>;
    var local_84: vec3<f32>;
    var local_85: vec3<f32>;
    var phi_30648_: vec3<f32>;
    var local_86: f32;
    var local_87: f32;
    var local_88: f32;
    var local_89: vec3<f32>;
    var local_90: f32;
    var local_91: f32;
    var local_92: vec2<f32>;
    var local_93: vec3<f32>;
    var phi_30569_: vec3<f32>;
    var local_94: vec2<f32>;
    var local_95: vec3<f32>;
    var phi_30574_: vec3<f32>;
    var local_96: f32;
    var local_97: f32;
    var local_98: vec2<f32>;
    var phi_30649_: f32;
    var phi_30639_: vec3<f32>;
    var phi_30630_: vec3<f32>;
    var phi_30621_: f32;
    var phi_30613_: vec3<f32>;
    var phi_30606_: vec3<f32>;
    var phi_30599_: vec2<f32>;
    var phi_30598_: bool;
    var phi_21829_: bool;
    var phi_21836_: bool;
    var local_99: f32;
    var phi_30887_: vec3<f32>;
    var phi_30886_: vec2<f32>;
    var phi_30904_: vec3<f32>;
    var phi_30905_: vec3<f32>;
    var local_100: bool;
    var phi_30997_: vec3<f32>;
    var local_101: i32;
    var phi_30998_: vec3<f32>;
    var phi_31234_: vec3<f32>;
    var phi_31233_: vec3<f32>;
    var phi_31041_: u32;
    var phi_22384_: bool;
    var phi_22391_: bool;
    var phi_22398_: bool;
    var phi_22405_: bool;
    var phi_31077_: vec2<f32>;
    var phi_31075_: f32;
    var phi_31074_: f32;
    var phi_31073_: i32;
    var local_102: f32;
    var local_103: f32;
    var phi_31065_: f32;
    var phi_31062_: i32;
    var phi_31071_: f32;
    var phi_31068_: i32;
    var local_104: f32;
    var phi_31072_: f32;
    var phi_31076_: f32;
    var phi_22477_: bool;
    var phi_31045_: i32;
    var phi_31044_: i32;
    var phi_31042_: f32;
    var phi_31061_: vec2<f32>;
    var phi_31059_: f32;
    var phi_31058_: f32;
    var phi_31057_: i32;
    var local_105: f32;
    var local_106: f32;
    var phi_31049_: f32;
    var phi_31046_: i32;
    var phi_31055_: f32;
    var phi_31052_: i32;
    var local_107: f32;
    var phi_31056_: f32;
    var phi_31060_: f32;
    var phi_31078_: f32;
    var phi_31231_: vec3<f32>;
    var phi_31457_: vec3<f32>;
    var phi_31458_: vec3<f32>;
    var phi_31453_: vec3<f32>;
    var phi_31559_: f32;
    var phi_31562_: f32;
    var phi_31585_: vec3<f32>;
    var phi_31584_: i32;
    var local_108: vec3<f32>;
    var phi_31586_: vec3<f32>;
    var phi_31590_: vec3<f32>;
    var phi_31589_: i32;
    var phi_31629_: f32;
    var phi_31899_: vec3<f32>;
    var phi_31898_: vec3<f32>;
    var phi_31591_: vec3<f32>;
    var phi_31626_: vec3<f32>;
    var phi_31627_: vec3<f32>;
    var phi_31628_: vec2<f32>;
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
            phi_28485_ = _e399.yz;
        } else {
            phi_28485_ = vec2<f32>(_e399.z, -(_e399.y));
        }
        let _e416 = phi_28485_;
        let _e417 = (_e416 + _e406);
        let _e418 = (_e376 > 1.5f);
        if _e418 {
            phi_28486_ = _e399.zx;
        } else {
            phi_28486_ = _e399.xz;
        }
        let _e422 = phi_28486_;
        let _e423 = (_e422 + _e406);
        if _e409 {
            phi_28487_ = _e399.yx;
        } else {
            phi_28487_ = vec2<f32>(_e399.x, -(_e399.y));
        }
        let _e430 = phi_28487_;
        let _e431 = (_e430 + _e406);
        if _e409 {
            phi_28488_ = _e401.yz;
        } else {
            phi_28488_ = vec2<f32>(_e401.z, -(_e401.y));
        }
        let _e438 = phi_28488_;
        if _e409 {
            phi_28489_ = _e403.yz;
        } else {
            phi_28489_ = vec2<f32>(_e403.z, -(_e403.y));
        }
        let _e445 = phi_28489_;
        let _e450 = vec4<f32>(_e438.x, _e438.y, _e445.x, _e445.y);
        if _e418 {
            phi_28490_ = _e401.zx;
        } else {
            phi_28490_ = _e401.xz;
        }
        let _e454 = phi_28490_;
        if _e418 {
            phi_28491_ = _e403.zx;
        } else {
            phi_28491_ = _e403.xz;
        }
        let _e458 = phi_28491_;
        let _e463 = vec4<f32>(_e454.x, _e454.y, _e458.x, _e458.y);
        if _e409 {
            phi_28492_ = _e401.yx;
        } else {
            phi_28492_ = vec2<f32>(_e401.x, -(_e401.y));
        }
        let _e470 = phi_28492_;
        if _e409 {
            phi_28493_ = _e403.yx;
        } else {
            phi_28493_ = vec2<f32>(_e403.x, -(_e403.y));
        }
        let _e477 = phi_28493_;
        let _e482 = vec4<f32>(_e470.x, _e470.y, _e477.x, _e477.y);
        phi_28494_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e397.x > 0f) {
            let _e487 = textureSampleGrad(global_29, global_12, _e417, _e450.xy, _e450.zw);
            phi_28494_ = (_e487 * _e397.x);
        }
        let _e490 = phi_28494_;
        phi_28495_ = _e490;
        if (_e397.y > 0f) {
            let _e495 = textureSampleGrad(global_29, global_12, _e423, _e463.xy, _e463.zw);
            phi_28495_ = (_e490 + (_e495 * _e397.y));
        }
        let _e499 = phi_28495_;
        phi_28496_ = _e499;
        if (_e397.z > 0f) {
            let _e504 = textureSampleGrad(global_29, global_12, _e431, _e482.xy, _e482.zw);
            phi_28496_ = (_e499 + (_e504 * _e397.z));
        }
        let _e508 = phi_28496_;
        phi_28667_ = _e482;
        phi_28645_ = _e431;
        phi_28618_ = _e463;
        phi_28598_ = _e423;
        phi_28573_ = _e450;
        phi_28554_ = _e417;
        phi_28535_ = _e397;
        phi_28515_ = _e385;
        phi_28497_ = _e508;
    } else {
        let _e509 = textureSample(global_29, global_12, _e369);
        phi_28667_ = vec4<f32>();
        phi_28645_ = vec2<f32>();
        phi_28618_ = vec4<f32>();
        phi_28598_ = vec2<f32>();
        phi_28573_ = vec4<f32>();
        phi_28554_ = vec2<f32>();
        phi_28535_ = vec3<f32>();
        phi_28515_ = vec3<f32>();
        phi_28497_ = _e509;
    }
    let _e511 = phi_28667_;
    let _e513 = phi_28645_;
    let _e515 = phi_28618_;
    let _e517 = phi_28598_;
    let _e519 = phi_28573_;
    let _e521 = phi_28554_;
    let _e523 = phi_28535_;
    let _e525 = phi_28515_;
    let _e527 = phi_28497_;
    let _e528 = global_30;
    let _e529 = _e528.xyz;
    let _e531 = global_15.member;
    let _e534 = _e527.xyz;
    let _e535 = ((_e529 * _e531.xyz) * _e534);
    let _e537 = global_30[3u];
    let _e540 = global_15.member[3u];
    let _e546 = global_15.member_1[0u];
    phi_28500_ = _e535;
    if (_e546 > 0.5f) {
        let _e548 = global_10;
        let _e551 = floor((_e548.xz * vec2<f32>(0.5f, 0.5f)));
        let _e555 = abs((_e551.x + _e551.y));
        phi_28500_ = (_e535 * select(0.75f, 1f, ((_e555 - (floor((_e555 / 2f)) * 2f)) < 0.5f)));
    }
    let _e564 = phi_28500_;
    let _e567 = global_15.member_3[3u];
    phi_29669_ = vec2<f32>(0f, 0f);
    phi_29584_ = 0f;
    phi_28695_ = _e564;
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
                local_109 = (vec2<f32>(_e582.y, _e580.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e615) < -2f) {
                    phi_28498_ = 0f;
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
                phi_28498_ = smoothstep(-(_e943), _e943, ((_e615 + -24.45f) + ((((mix(mix(mix((f32(((_e636 ^ (_e636 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e654 ^ (_e654 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e625.x), mix((f32(((_e674 ^ (_e674 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e692 ^ (_e692 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e625.x), _e625.y), mix(mix((f32(((_e713 ^ (_e713 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e731 ^ (_e731 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e625.x), mix((f32(((_e750 ^ (_e750 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e768 ^ (_e768 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e625.x), _e625.y), _e625.z) * 0.65f) + (mix(mix(mix((f32(((_e798 ^ (_e798 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e816 ^ (_e816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e787.x), mix((f32(((_e836 ^ (_e836 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e854 ^ (_e854 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e787.x), _e787.y), mix(mix((f32(((_e875 ^ (_e875 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e893 ^ (_e893 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e787.x), mix((f32(((_e912 ^ (_e912 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e930 ^ (_e930 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e787.x), _e787.y), _e787.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e601))));
                break;
            }
        }
        let _e952 = phi_28498_;
        let _e954 = local_28;
        let _e10447 = local_109;
        phi_29669_ = _e10447;
        phi_29584_ = _e952;
        phi_28695_ = mix(_e564, ((_e529 * _e954) * mix(vec3<f32>(1f, 1f, 1f), (_e534 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e952));
    }
    let _e962 = phi_29669_;
    let _e964 = phi_29584_;
    let _e966 = phi_28695_;
    let _e967 = global_8;
    let _e968 = normalize(_e967);
    let _e971 = global_15.member_6[3u];
    let _e972 = (_e971 < -0.5f);
    phi_29456_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_28512_ = _e525;
    phi_28504_ = _e968;
    if _e972 {
        let _e973 = textureSample(global_27, global_12, _e355);
        let _e974 = global_16;
        let _e975 = _e974.xyz;
        let _e978 = (_e975 - (_e968 * dot(_e968, _e975)));
        phi_28503_ = _e968;
        if (dot(_e978, _e978) > 0.000000000001f) {
            let _e981 = normalize(_e978);
            let _e984 = global_16[3u];
            phi_28503_ = normalize((((_e981 * ((_e973.x * 2f) - 1f)) + ((cross(_e968, _e981) * select(1f, -1f, (_e984 < 0f))) * ((_e973.y * 2f) - 1f))) + (_e968 * ((_e973.z * 2f) - 1f))));
        }
        let _e1004 = phi_28503_;
        phi_28530_ = _e525;
        if _e373 {
            let _e1005 = global_18;
            let _e1006 = global_19;
            let _e1007 = global_20;
            phi_28530_ = normalize((transpose(mat3x3<f32>(_e1005, _e1006, _e1007)) * _e1004));
        }
        let _e1013 = phi_28530_;
        phi_29456_ = _e973;
        phi_28512_ = _e1013;
        phi_28504_ = _e1004;
    }
    let _e1015 = phi_29456_;
    let _e1017 = phi_28512_;
    let _e1019 = phi_28504_;
    let _e1022 = global_15.member_6[1u];
    let _e1023 = (_e1022 > 0.5f);
    if (_e1023 && _e373) {
        let _e1027 = global_15.member_7[1u];
        let _e1030 = ((_e1027 > 0.5f) && (_e1027 < 1.5f));
        let _e1032 = sign((_e1017 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_28636_ = vec3<f32>(0f, 0f, 0f);
        if (_e523.x > 0f) {
            let _e1035 = vec3(_e1030);
            let _e1036 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1035);
            let _e1037 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1035);
            let _e1039 = vec3<f32>(_e1032.x, 0f, 0f);
            let _e1042 = textureSampleGrad(global_21, global_12, _e521, _e519.xy, _e519.zw);
            let _e1045 = global_15.member_6[2u];
            if (_e1045 > 0.5f) {
                if (_e1045 > 1.5f) {
                    phi_28585_ = _e1042.xw;
                } else {
                    phi_28585_ = _e1042.xy;
                }
                let _e1051 = phi_28585_;
                let _e1053 = ((_e1051 * 2f) - vec2<f32>(1f, 1f));
                phi_28586_ = vec3<f32>(_e1053.x, _e1053.y, sqrt(clamp((1f - dot(_e1053, _e1053)), 0f, 1f)));
            } else {
                phi_28586_ = ((_e1042.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1065 = phi_28586_;
            let _e1068 = global_15.member_4[2u];
            let _e1070 = (_e1065.xy * _e1068);
            let _e1075 = vec3<f32>(_e1070.x, _e1065.y, _e1065.z);
            let _e1085 = (vec3<f32>(dot(_e1017, _e1036), dot(_e1017, _e1037), dot(_e1017, _e1039)) + vec3<f32>(0f, 0f, 1f));
            let _e1086 = (vec3<f32>(_e1075.x, _e1070.y, _e1075.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1092 = (((_e1085 * dot(_e1085, _e1086)) / vec3(_e1085.z)) - _e1086);
            phi_28636_ = ((((_e1036 * _e1092.x) + (_e1037 * _e1092.y)) + (_e1039 * _e1092.z)) * _e523.x);
        }
        let _e1103 = phi_28636_;
        phi_28685_ = _e1103;
        if (_e523.y > 0f) {
            let _e1107 = vec3((_e1027 > 1.5f));
            let _e1108 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1107);
            let _e1109 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1107);
            let _e1111 = vec3<f32>(0f, _e1032.y, 0f);
            let _e1114 = textureSampleGrad(global_21, global_12, _e517, _e515.xy, _e515.zw);
            let _e1117 = global_15.member_6[2u];
            if (_e1117 > 0.5f) {
                if (_e1117 > 1.5f) {
                    phi_28629_ = _e1114.xw;
                } else {
                    phi_28629_ = _e1114.xy;
                }
                let _e1123 = phi_28629_;
                let _e1125 = ((_e1123 * 2f) - vec2<f32>(1f, 1f));
                phi_28630_ = vec3<f32>(_e1125.x, _e1125.y, sqrt(clamp((1f - dot(_e1125, _e1125)), 0f, 1f)));
            } else {
                phi_28630_ = ((_e1114.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1137 = phi_28630_;
            let _e1140 = global_15.member_4[2u];
            let _e1142 = (_e1137.xy * _e1140);
            let _e1147 = vec3<f32>(_e1142.x, _e1137.y, _e1137.z);
            let _e1157 = (vec3<f32>(dot(_e1017, _e1108), dot(_e1017, _e1109), dot(_e1017, _e1111)) + vec3<f32>(0f, 0f, 1f));
            let _e1158 = (vec3<f32>(_e1147.x, _e1142.y, _e1147.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1164 = (((_e1157 * dot(_e1157, _e1158)) / vec3(_e1157.z)) - _e1158);
            phi_28685_ = (_e1103 + ((((_e1108 * _e1164.x) + (_e1109 * _e1164.y)) + (_e1111 * _e1164.z)) * _e523.y));
        }
        let _e1176 = phi_28685_;
        phi_28686_ = _e1176;
        if (_e523.z > 0f) {
            let _e1179 = vec3(_e1030);
            let _e1180 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1179);
            let _e1181 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1179);
            let _e1183 = vec3<f32>(0f, 0f, _e1032.z);
            let _e1186 = textureSampleGrad(global_21, global_12, _e513, _e511.xy, _e511.zw);
            let _e1189 = global_15.member_6[2u];
            if (_e1189 > 0.5f) {
                if (_e1189 > 1.5f) {
                    phi_28678_ = _e1186.xw;
                } else {
                    phi_28678_ = _e1186.xy;
                }
                let _e1195 = phi_28678_;
                let _e1197 = ((_e1195 * 2f) - vec2<f32>(1f, 1f));
                phi_28679_ = vec3<f32>(_e1197.x, _e1197.y, sqrt(clamp((1f - dot(_e1197, _e1197)), 0f, 1f)));
            } else {
                phi_28679_ = ((_e1186.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1209 = phi_28679_;
            let _e1212 = global_15.member_4[2u];
            let _e1214 = (_e1209.xy * _e1212);
            let _e1219 = vec3<f32>(_e1214.x, _e1209.y, _e1209.z);
            let _e1229 = (vec3<f32>(dot(_e1017, _e1180), dot(_e1017, _e1181), dot(_e1017, _e1183)) + vec3<f32>(0f, 0f, 1f));
            let _e1230 = (vec3<f32>(_e1219.x, _e1214.y, _e1219.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1236 = (((_e1229 * dot(_e1229, _e1230)) / vec3(_e1229.z)) - _e1230);
            phi_28686_ = (_e1176 + ((((_e1180 * _e1236.x) + (_e1181 * _e1236.y)) + (_e1183 * _e1236.z)) * _e523.z));
        }
        let _e1248 = phi_28686_;
        let _e1249 = global_18;
        let _e1250 = global_19;
        let _e1251 = global_20;
        let _e1254 = cross(_e1249, _e1250);
        phi_28687_ = normalize(((mat3x3<f32>(cross(_e1250, _e1251), cross(_e1251, _e1249), _e1254) * _e1248) * select(1f, -1f, (dot(_e1254, _e1251) < 0f))));
    } else {
        phi_28688_ = _e1019;
        if _e1023 {
            let _e1262 = global_16;
            let _e1263 = _e1262.xyz;
            let _e1266 = (_e1263 - (_e1019 * dot(_e1019, _e1263)));
            phi_28689_ = _e1019;
            if (dot(_e1266, _e1266) > 0.000000000001f) {
                let _e1269 = normalize(_e1266);
                let _e1272 = global_16[3u];
                let _e1276 = textureSample(global_21, global_12, _e369);
                let _e1279 = global_15.member_6[2u];
                if (_e1279 > 0.5f) {
                    if (_e1279 > 1.5f) {
                        phi_28506_ = _e1276.xw;
                    } else {
                        phi_28506_ = _e1276.xy;
                    }
                    let _e1285 = phi_28506_;
                    let _e1287 = ((_e1285 * 2f) - vec2<f32>(1f, 1f));
                    phi_28507_ = vec3<f32>(_e1287.x, _e1287.y, sqrt(clamp((1f - dot(_e1287, _e1287)), 0f, 1f)));
                } else {
                    phi_28507_ = ((_e1276.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1299 = phi_28507_;
                let _e1302 = global_15.member_4[2u];
                let _e1304 = (_e1299.xy * _e1302);
                phi_28689_ = normalize((((_e1269 * _e1304.x) + ((cross(_e1019, _e1269) * select(1f, -1f, (_e1272 < 0f))) * _e1304.y)) + (_e1019 * _e1299.z)));
            }
            let _e1315 = phi_28689_;
            phi_28688_ = _e1315;
        }
        let _e1317 = phi_28688_;
        phi_28687_ = _e1317;
    }
    let _e1319 = phi_28687_;
    switch bitcast<i32>(0u) {
        default: {
            let _e1323 = global.member_38[0u];
            let _e1326 = global.member_38[1u];
            let _e1329 = global.member_38[2u];
            if (((_e1323 + _e1326) + _e1329) <= 0f) {
                phi_30749_ = vec2<f32>(0f, 0f);
                phi_29966_ = 0f;
                phi_29869_ = 0f;
                phi_29768_ = 0f;
                phi_28740_ = _e966;
                phi_28737_ = _e1319;
                break;
            }
            let _e1333 = global_9;
            let _e1335 = (_e968 * select(-1f, 1f, _e1333));
            let _e1336 = fwidth(_e1335);
            let _e1338 = global_10;
            let _e1339 = fwidth(_e1338);
            switch bitcast<i32>(0u) {
                default: {
                    let _e1346 = global.member_39[0u];
                    if (_e1346 < 0.5f) {
                        phi_28709_ = 1f;
                        break;
                    }
                    let _e1349 = global.member_37;
                    let _e1351 = (_e1338 + (_e1335 * 0.04f));
                    let _e1356 = (_e1349 * vec4<f32>(_e1351.x, _e1351.y, _e1351.z, 1f));
                    let _e1358 = (_e1356.x <= 0f);
                    phi_9111_ = _e1358;
                    if !(_e1358) {
                        phi_9111_ = (_e1356.y <= 0f);
                    }
                    let _e1363 = phi_9111_;
                    phi_9118_ = _e1363;
                    if !(_e1363) {
                        phi_9118_ = (_e1356.x >= 1f);
                    }
                    let _e1367 = phi_9118_;
                    phi_9125_ = _e1367;
                    if !(_e1367) {
                        phi_9125_ = (_e1356.y >= 1f);
                    }
                    let _e1372 = phi_9125_;
                    if _e1372 {
                        phi_28709_ = 1f;
                        break;
                    }
                    let _e1375 = ((_e1356.xy * _e1346) - vec2<f32>(0.5f, 0.5f));
                    let _e1376 = floor(_e1375);
                    let _e1377 = (_e1375 - _e1376);
                    let _e1378 = i32(_e1346);
                    phi_28708_ = 0i;
                    loop {
                        let _e1380 = phi_28708_;
                        if (_e1380 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1390 = clamp((vec2<i32>(_e1376) + vec2<i32>((_e1380 & 1i), (_e1380 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1378 - 1i)));
                            let _e1397 = global_7.member[((_e1390.y * _e1378) + _e1390.x)];
                            let _e1401 = global.member_39[3u];
                            local_27[_e1380] = select(0f, 1f, (_e1356.z <= (_e1397 + _e1401)));
                            phi_28708_ = (_e1380 + 1i);
                        }
                    }
                    let _e1408 = local_27[0i];
                    let _e1410 = local_27[1i];
                    let _e1414 = local_27[2i];
                    let _e1416 = local_27[3i];
                    phi_28709_ = mix(mix(_e1408, _e1410, _e1377.x), mix(_e1414, _e1416, _e1377.x), _e1377.y);
                    break;
                }
            }
            let _e1421 = phi_28709_;
            if (_e1421 <= 0f) {
                phi_30749_ = vec2<f32>(0f, 0f);
                phi_29966_ = 0f;
                phi_29869_ = 0f;
                phi_29768_ = 0f;
                phi_28740_ = _e966;
                phi_28737_ = _e1319;
                break;
            }
            let _e1424 = _e1338.xz;
            let _e1425 = (_e1424 * 1.3f);
            let _e1426 = floor(_e1425);
            let _e1427 = (_e1425 - _e1426);
            let _e1431 = ((_e1427 * _e1427) * (vec2<f32>(3f, 3f) - (_e1427 * 2f)));
            let _e1435 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1426)) + vec2<i32>(32768i, 32768i)));
            let _e1441 = (((_e1435.x * 1597334677u) ^ (_e1435.y * 3812015801u)) * 1597334677u);
            let _e1452 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1426 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1458 = (((_e1452.x * 1597334677u) ^ (_e1452.y * 3812015801u)) * 1597334677u);
            let _e1471 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1426 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1477 = (((_e1471.x * 1597334677u) ^ (_e1471.y * 3812015801u)) * 1597334677u);
            let _e1488 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1426 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1494 = (((_e1488.x * 1597334677u) ^ (_e1488.y * 3812015801u)) * 1597334677u);
            let _e1505 = (_e1424 * 6.1f);
            let _e1506 = floor(_e1505);
            let _e1507 = (_e1505 - _e1506);
            let _e1511 = ((_e1507 * _e1507) * (vec2<f32>(3f, 3f) - (_e1507 * 2f)));
            let _e1515 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1506)) + vec2<i32>(32768i, 32768i)));
            let _e1521 = (((_e1515.x * 1597334677u) ^ (_e1515.y * 3812015801u)) * 1597334677u);
            let _e1532 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1506 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1538 = (((_e1532.x * 1597334677u) ^ (_e1532.y * 3812015801u)) * 1597334677u);
            let _e1551 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1506 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1557 = (((_e1551.x * 1597334677u) ^ (_e1551.y * 3812015801u)) * 1597334677u);
            let _e1568 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1506 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1574 = (((_e1568.x * 1597334677u) ^ (_e1568.y * 3812015801u)) * 1597334677u);
            let _e1588 = (((mix(mix((f32(((_e1441 ^ (_e1441 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1458 ^ (_e1458 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1431.x), mix((f32(((_e1477 ^ (_e1477 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1494 ^ (_e1494 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1431.x), _e1431.y) * 0.65f) + (mix(mix((f32(((_e1521 ^ (_e1521 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1538 ^ (_e1538 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1511.x), mix((f32(((_e1557 ^ (_e1557 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1574 ^ (_e1574 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1511.x), _e1511.y) * 0.35f)) - 0.5f);
            let _e1595 = ((_e1329 * _e1421) * smoothstep(0f, 0.18f, ((mix(_e1335.y, _e1319.y, 0.35f) + (_e1588 * 0.4f)) - mix(1.05f, 0.05f, _e1329))));
            let _e1600 = (1f - _e1595);
            let _e1602 = (_e1424 * 0.35f);
            let _e1603 = floor(_e1602);
            let _e1604 = (_e1602 - _e1603);
            let _e1608 = ((_e1604 * _e1604) * (vec2<f32>(3f, 3f) - (_e1604 * 2f)));
            let _e1612 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1603)) + vec2<i32>(32768i, 32768i)));
            let _e1618 = (((_e1612.x * 1597334677u) ^ (_e1612.y * 3812015801u)) * 1597334677u);
            let _e1629 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1603 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1635 = (((_e1629.x * 1597334677u) ^ (_e1629.y * 3812015801u)) * 1597334677u);
            let _e1648 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1603 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1654 = (((_e1648.x * 1597334677u) ^ (_e1648.y * 3812015801u)) * 1597334677u);
            let _e1665 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1603 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1671 = (((_e1665.x * 1597334677u) ^ (_e1665.y * 3812015801u)) * 1597334677u);
            let _e1682 = (_e1424 * 1.4f);
            let _e1683 = floor(_e1682);
            let _e1684 = (_e1682 - _e1683);
            let _e1688 = ((_e1684 * _e1684) * (vec2<f32>(3f, 3f) - (_e1684 * 2f)));
            let _e1692 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1683)) + vec2<i32>(32768i, 32768i)));
            let _e1698 = (((_e1692.x * 1597334677u) ^ (_e1692.y * 3812015801u)) * 1597334677u);
            let _e1709 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1683 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1715 = (((_e1709.x * 1597334677u) ^ (_e1709.y * 3812015801u)) * 1597334677u);
            let _e1728 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1683 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1734 = (((_e1728.x * 1597334677u) ^ (_e1728.y * 3812015801u)) * 1597334677u);
            let _e1745 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1683 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1751 = (((_e1745.x * 1597334677u) ^ (_e1745.y * 3812015801u)) * 1597334677u);
            let _e1773 = ((((clamp((((_e1326 * 0.85f) - ((mix(mix((f32(((_e1618 ^ (_e1618 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1635 ^ (_e1635 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1608.x), mix((f32(((_e1654 ^ (_e1654 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1671 ^ (_e1671 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1608.x), _e1608.y) * 0.7f) + (mix(mix((f32(((_e1698 ^ (_e1698 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1715 ^ (_e1715 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1688.x), mix((f32(((_e1734 ^ (_e1734 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1751 ^ (_e1751 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1688.x), _e1688.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e1335.y)) * _e1421) * _e1600) * (1f - smoothstep(0.08f, 0.15f, (length(_e1336) / max(length(_e1339), 0.000001f)))));
            phi_30789_ = vec2<f32>(0f, 0f);
            phi_28725_ = _e1319;
            if (_e1773 > 0f) {
                let _e1778 = global.member_39[1u];
                if (_e1778 > 0f) {
                    let _e1782 = global.member_38[3u];
                    phi_28716_ = vec2<f32>(0f, 0f);
                    phi_28715_ = 0i;
                    loop {
                        let _e1784 = phi_28716_;
                        let _e1786 = phi_28715_;
                        local_29 = _e1784;
                        if (_e1786 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1788 = f32(_e1786);
                            let _e1791 = ((_e1424 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e1788));
                            let _e1792 = floor(_e1791);
                            let _e1800 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1792 + vec2<f32>(3.1f, 3.1f)) + vec2((_e1788 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1806 = (((_e1800.x * 1597334677u) ^ (_e1800.y * 3812015801u)) * 1597334677u);
                            let _e1820 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1792 + vec2<f32>(5.7f, 5.7f)) + vec2((_e1788 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1826 = (((_e1820.x * 1597334677u) ^ (_e1820.y * 3812015801u)) * 1597334677u);
                            let _e1837 = (fract(_e1791) - ((vec2<f32>((f32(((_e1806 ^ (_e1806 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1826 ^ (_e1826 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e1838 = length(_e1837);
                            let _e1841 = clamp((1f - (_e1838 * 2.6f)), 0f, 1f);
                            let _e1848 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1792 + vec2((_e1788 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1854 = (((_e1848.x * 1597334677u) ^ (_e1848.y * 3812015801u)) * 1597334677u);
                            let _e1865 = fract(((f32(((_e1854 ^ (_e1854 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e1782 * (1f + (0.13f * _e1788)))));
                            phi_28716_ = (_e1784 + (((_e1837 / vec2(max(_e1838, 0.0001f))) * ((clamp(((0.2f + (_e1778 * 0.8f)) - _e1865), 0f, 1f) * _e1841) * sin((clamp((((_e1865 - 1f) + _e1841) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_28715_ = (_e1786 + 1i);
                        }
                    }
                    let _e1886 = local_29;
                    phi_28717_ = (_e1886 * _e1778);
                } else {
                    phi_28717_ = vec2<f32>(0f, 0f);
                }
                let _e1889 = phi_28717_;
                phi_30789_ = (_e1889 * _e1773);
                phi_28725_ = normalize(mix(_e1319, normalize((_e1335 + vec3<f32>(_e1889.x, 0f, _e1889.y))), vec3(_e1773)));
            }
            let _e1900 = phi_30789_;
            let _e1902 = phi_28725_;
            phi_28741_ = _e966;
            phi_28738_ = _e1902;
            if (_e1595 > 0f) {
                let _e1904 = (_e1505 + vec2<f32>(7f, 7f));
                let _e1905 = floor(_e1904);
                let _e1906 = (_e1904 - _e1905);
                let _e1910 = ((_e1906 * _e1906) * (vec2<f32>(3f, 3f) - (_e1906 * 2f)));
                let _e1914 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1905)) + vec2<i32>(32768i, 32768i)));
                let _e1920 = (((_e1914.x * 1597334677u) ^ (_e1914.y * 3812015801u)) * 1597334677u);
                let _e1931 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1905 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1937 = (((_e1931.x * 1597334677u) ^ (_e1931.y * 3812015801u)) * 1597334677u);
                let _e1950 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1905 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1956 = (((_e1950.x * 1597334677u) ^ (_e1950.y * 3812015801u)) * 1597334677u);
                let _e1967 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1905 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1973 = (((_e1967.x * 1597334677u) ^ (_e1967.y * 3812015801u)) * 1597334677u);
                let _e1994 = global.member_39[2u];
                if (_e1994 > 0f) {
                    phi_28726_ = (vec3(_e1994) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_28726_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e1999 = phi_28726_;
                phi_28741_ = mix(_e966, _e1999, vec3(_e1595));
                phi_28738_ = normalize(mix(_e1902, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e1588, 0f, (mix(mix((f32(((_e1920 ^ (_e1920 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1937 ^ (_e1937 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1910.x), mix((f32(((_e1956 ^ (_e1956 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1973 ^ (_e1973 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1910.x), _e1910.y) - 0.5f)) * 0.25f))), vec3((_e1595 * 0.85f))));
            }
            let _e2003 = phi_28741_;
            let _e2005 = phi_28738_;
            phi_30749_ = _e1900;
            phi_29966_ = _e1773;
            phi_29869_ = _e1595;
            phi_29768_ = max((((_e1323 * _e1421) * mix(0.55f, 1f, clamp(_e1335.y, 0f, 1f))) * _e1600), _e1773);
            phi_28740_ = _e2003;
            phi_28737_ = _e2005;
            break;
        }
    }
    let _e2007 = phi_30749_;
    let _e2009 = phi_29966_;
    let _e2011 = phi_29869_;
    let _e2013 = phi_29768_;
    let _e2015 = phi_28740_;
    let _e2017 = phi_28737_;
    let _e2020 = global_15.member_5[3u];
    let _e2021 = (_e2020 > 0.5f);
    if _e2021 {
        let _e2024 = global_15.member_1[2u];
        phi_28742_ = clamp(_e2024, 0f, 1f);
    } else {
        phi_28742_ = 0f;
    }
    let _e2027 = phi_28742_;
    phi_6128_ = _e2021;
    if _e2021 {
        let _e2028 = global_9;
        phi_6128_ = !(_e2028);
    }
    let _e2031 = phi_6128_;
    phi_28854_ = _e2017;
    if (_e2031 && (_e2027 <= 0f)) {
        phi_28854_ = -(_e2017);
    }
    let _e2036 = phi_28854_;
    let _e2038 = global.member_4;
    let _e2040 = normalize(_e2038.xyz);
    let _e2042 = global.member_6;
    let _e2043 = _e2042.xyz;
    let _e2044 = global_10;
    let _e2045 = (_e2043 - _e2044);
    let _e2046 = normalize(_e2045);
    let _e2048 = normalize((_e2040 + _e2046));
    let _e2049 = global_9;
    let _e2051 = (_e968 * select(-1f, 1f, _e2049));
    let _e2053 = global_31[0u];
    let _e2054 = (_e2053 > 0.5f);
    let _e2057 = global.member_5[3u];
    phi_30100_ = 1f;
    phi_29745_ = _e2015;
    if ((_e2057 > 0.5f) && _e2054) {
        switch bitcast<i32>(0u) {
            default: {
                let _e2063 = global.member_21[0u];
                let _e2064 = i32(_e2063);
                let _e2066 = global.member_20;
                let _e2071 = global.member_20[3u];
                let _e2072 = (dot(_e2066.xyz, _e2044) + _e2071);
                phi_28745_ = 0i;
                local_49 = _e2072;
                local_50 = _e2072;
                local_51 = _e2072;
                loop {
                    let _e2074 = phi_28745_;
                    local_30 = _e2074;
                    local_31 = _e2074;
                    local_32 = _e2074;
                    local_33 = _e2074;
                    local_34 = _e2074;
                    local_35 = _e2074;
                    local_36 = _e2074;
                    local_41 = _e2074;
                    local_42 = _e2074;
                    local_43 = _e2074;
                    let _e2076 = (_e2074 < (_e2064 - 1i));
                    phi_10164_ = _e2076;
                    if _e2076 {
                        let _e2079 = global.member_16[_e2074];
                        phi_10164_ = (_e2072 > _e2079);
                    }
                    let _e2082 = phi_10164_;
                    if _e2082 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_28745_ = (_e2074 + 1i);
                    }
                }
                let _e2086 = local_30;
                let _e2088 = global.member_16[_e2086];
                if (_e2072 > _e2088) {
                    phi_28823_ = vec3<f32>(1f, 1f, 1f);
                    phi_28822_ = 1f;
                    break;
                }
                let _e2090 = dot(_e2051, _e2040);
                let _e2094 = sqrt(max((1f - (_e2090 * _e2090)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2098 = global.member_25[2u];
                        let _e2099 = (_e2098 <= 0f);
                        local_37 = _e2098;
                        local_44 = _e2099;
                        local_45 = _e2098;
                        if _e2099 {
                            let _e2102 = global.member_22[2u];
                            phi_28747_ = _e2102;
                            break;
                        }
                        let _e2105 = global.member_14[0i];
                        let _e2108 = local_31;
                        let _e2110 = global.member_14[_e2108];
                        let _e2130 = global.member_25[3u];
                        phi_28747_ = max((_e2130 * (length(vec3<f32>(_e2110[0].x, _e2110[1].x, _e2110[2].x)) / length(vec3<f32>(_e2105[0].x, _e2105[1].x, _e2105[2].x)))), min(_e2130, 1f));
                        break;
                    }
                }
                let _e2135 = phi_28747_;
                let _e2138 = local_32;
                let _e2140 = global.member_18[_e2138];
                let _e2145 = (_e2044 + (_e2051 * (_e2140 * (1f + (_e2135 * _e2094)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2149 = local_33;
                        let _e2151 = global.member_14[_e2149];
                        let _e2156 = (_e2151 * vec4<f32>(_e2145.x, _e2145.y, _e2145.z, 1f));
                        let _e2158 = (_e2156.x < 0f);
                        phi_10354_ = _e2158;
                        if !(_e2158) {
                            phi_10354_ = (_e2156.x > 1f);
                        }
                        let _e2162 = phi_10354_;
                        phi_10361_ = _e2162;
                        if !(_e2162) {
                            phi_10361_ = (_e2156.y < 0f);
                        }
                        let _e2167 = phi_10361_;
                        phi_10368_ = _e2167;
                        if !(_e2167) {
                            phi_10368_ = (_e2156.y > 1f);
                        }
                        let _e2172 = phi_10368_;
                        if _e2172 {
                            phi_28765_ = 1f;
                            break;
                        }
                        let _e2174 = local_34;
                        let _e2178 = local_35;
                        let _e2184 = global.member_23;
                        let _e2185 = _e2184.xy;
                        let _e2186 = (vec2<f32>(f32((_e2174 & 1i)), f32((_e2178 >> bitcast<u32>(1i)))) * _e2185);
                        let _e2191 = local_36;
                        let _e2193 = global.member_19[_e2191];
                        let _e2194 = (min(_e2156.z, 1f) - _e2193);
                        let _e2197 = (_e2186 + (_e2156.xy * _e2185));
                        let _e2199 = global.member_22;
                        let _e2200 = _e2199.xy;
                        let _e2201 = (_e2200 * 0.5f);
                        let _e2202 = (_e2186 + _e2201);
                        let _e2204 = ((_e2186 + _e2185) - _e2201);
                        let _e2209 = vec4<f32>(_e2202.x, _e2202.y, _e2204.x, _e2204.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2212 = local_37;
                                let _e2213 = i32(_e2212);
                                if (_e2213 > 0i) {
                                    let _e2216 = global_3;
                                    let _e2220 = global.member_10[3u];
                                    let _e2228 = (fract((52.982918f * fract(dot((_e2216.xy + vec2((5.588238f * _e2220))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_28764_ = vec2<f32>(cos(_e2228), sin(_e2228));
                                    phi_28762_ = 0f;
                                    phi_28761_ = 0f;
                                    phi_28760_ = 0i;
                                    loop {
                                        let _e2235 = phi_28764_;
                                        let _e2237 = phi_28762_;
                                        let _e2239 = phi_28761_;
                                        let _e2241 = phi_28760_;
                                        local_38 = _e2239;
                                        local_39 = _e2237;
                                        if (_e2241 < _e2213) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e2245 = ((f32(_e2241) + 0.5f) * (1f / f32(_e2213)));
                                            let _e2249 = (1f - (0.5f * _e2245));
                                            let _e2254 = clamp((_e2197 + ((_e2235 * sqrt(_e2245)) * (_e2200 * _e2135))), _e2209.xy, _e2209.zw);
                                            let _e2259 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2254.x, _e2254.y, _e2194).xy, _e2194);
                                            phi_28764_ = vec2<f32>(((_e2235.x * -0.7373688f) - (_e2235.y * 0.6754903f)), ((_e2235.x * 0.6754903f) + (_e2235.y * -0.7373688f)));
                                            phi_28762_ = (_e2237 + _e2249);
                                            phi_28761_ = (_e2239 + (_e2249 * _e2259));
                                            phi_28760_ = (_e2241 + 1i);
                                        }
                                    }
                                    let _e2274 = local_38;
                                    let _e2276 = local_39;
                                    phi_28763_ = (_e2274 / _e2276);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2281 = global.member_22[2u];
                                        let _e2282 = i32(_e2281);
                                        if (_e2282 <= 0i) {
                                            let _e2286 = clamp(_e2197, _e2209.xy, _e2209.zw);
                                            let _e2291 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2286.x, _e2286.y, _e2194).xy, _e2194);
                                            phi_28759_ = _e2291;
                                            break;
                                        }
                                        let _e2293 = ((_e2197 / _e2200) + vec2<f32>(0.5f, 0.5f));
                                        let _e2294 = floor(_e2293);
                                        let _e2295 = (_e2293 - _e2294);
                                        let _e2297 = (_e2282 == 1i);
                                        if _e2297 {
                                            let _e2298 = (_e2295 * 2f);
                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e2298);
                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e2298);
                                            let _e2304 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e2295) / _e2304) - vec2<f32>(1f, 1f));
                                            let _e2308 = local_23[1i];
                                            local_24[1i] = ((_e2295 / _e2308) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2312 = (_e2295 * 3f);
                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e2312);
                                            local_23[1i] = vec2<f32>(7f, 7f);
                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e2312);
                                            let _e2320 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e2295 * 2f)) / _e2320) - vec2<f32>(2f, 2f));
                                            let _e2325 = local_23[1i];
                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e2295) / _e2325);
                                            let _e2328 = local_23[2i];
                                            local_24[2i] = ((_e2295 / _e2328) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2333 = select(3i, 2i, _e2297);
                                        phi_28752_ = 0f;
                                        phi_28749_ = 0i;
                                        loop {
                                            let _e2335 = phi_28752_;
                                            let _e2337 = phi_28749_;
                                            local_40 = _e2335;
                                            if (_e2337 < _e2333) {
                                                phi_28758_ = _e2335;
                                                phi_28755_ = 0i;
                                                loop {
                                                    let _e2340 = phi_28758_;
                                                    let _e2342 = phi_28755_;
                                                    local_110 = _e2340;
                                                    if (_e2342 < _e2333) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2346 = local_24[_e2342][0u];
                                                        let _e2349 = local_24[_e2337][1u];
                                                        let _e2355 = clamp((_e2200 * ((_e2294 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2346, _e2349))), _e2209.xy, _e2209.zw);
                                                        let _e2358 = local_23[_e2342][0u];
                                                        let _e2361 = local_23[_e2337][1u];
                                                        let _e2367 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2355.x, _e2355.y, _e2194).xy, _e2194);
                                                        phi_28758_ = (_e2340 + ((_e2358 * _e2361) * _e2367));
                                                        phi_28755_ = (_e2342 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e10514 = local_110;
                                                phi_28752_ = _e10514;
                                                phi_28749_ = (_e2337 + 1i);
                                            }
                                        }
                                        let _e2373 = local_40;
                                        phi_28759_ = (_e2373 * select(0.0069444445f, 0.0625f, _e2297));
                                        break;
                                    }
                                }
                                let _e2376 = phi_28759_;
                                phi_28763_ = _e2376;
                                break;
                            }
                        }
                        let _e2378 = phi_28763_;
                        phi_28765_ = _e2378;
                        break;
                    }
                }
                let _e2380 = phi_28765_;
                local_25 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e2382 = local_41;
                let _e2384 = local_25[_e2382];
                let _e2387 = local_42;
                let _e2389 = global.member_17[_e2387];
                phi_28820_ = _e2380;
                phi_28817_ = _e2384;
                if (_e2072 > _e2389) {
                    let _e2393 = ((_e2072 - _e2389) / (_e2088 - _e2389));
                    let _e2395 = local_43;
                    let _e2396 = (_e2395 + 1i);
                    if (_e2396 < _e2064) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2400 = local_44;
                                if _e2400 {
                                    let _e2403 = global.member_22[2u];
                                    phi_28776_ = _e2403;
                                    break;
                                }
                                let _e2406 = global.member_14[0i];
                                let _e2409 = global.member_14[_e2396];
                                let _e2429 = global.member_25[3u];
                                phi_28776_ = max((_e2429 * (length(vec3<f32>(_e2409[0].x, _e2409[1].x, _e2409[2].x)) / length(vec3<f32>(_e2406[0].x, _e2406[1].x, _e2406[2].x)))), min(_e2429, 1f));
                                break;
                            }
                        }
                        let _e2434 = phi_28776_;
                        let _e2437 = global.member_18[_e2396];
                        let _e2442 = (_e2044 + (_e2051 * (_e2437 * (1f + (_e2434 * _e2094)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2446 = global.member_14[_e2396];
                                let _e2451 = (_e2446 * vec4<f32>(_e2442.x, _e2442.y, _e2442.z, 1f));
                                let _e2453 = (_e2451.x < 0f);
                                phi_10840_ = _e2453;
                                if !(_e2453) {
                                    phi_10840_ = (_e2451.x > 1f);
                                }
                                let _e2457 = phi_10840_;
                                phi_10847_ = _e2457;
                                if !(_e2457) {
                                    phi_10847_ = (_e2451.y < 0f);
                                }
                                let _e2462 = phi_10847_;
                                phi_10854_ = _e2462;
                                if !(_e2462) {
                                    phi_10854_ = (_e2451.y > 1f);
                                }
                                let _e2467 = phi_10854_;
                                if _e2467 {
                                    phi_28795_ = 1f;
                                    break;
                                }
                                let _e2475 = global.member_23;
                                let _e2476 = _e2475.xy;
                                let _e2477 = (vec2<f32>(f32((_e2396 & 1i)), f32((_e2396 >> bitcast<u32>(1i)))) * _e2476);
                                let _e2482 = global.member_19[_e2396];
                                let _e2483 = (min(_e2451.z, 1f) - _e2482);
                                let _e2486 = (_e2477 + (_e2451.xy * _e2476));
                                let _e2488 = global.member_22;
                                let _e2489 = _e2488.xy;
                                let _e2490 = (_e2489 * 0.5f);
                                let _e2491 = (_e2477 + _e2490);
                                let _e2493 = ((_e2477 + _e2476) - _e2490);
                                let _e2498 = vec4<f32>(_e2491.x, _e2491.y, _e2493.x, _e2493.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2501 = local_45;
                                        let _e2502 = i32(_e2501);
                                        if (_e2502 > 0i) {
                                            let _e2505 = global_3;
                                            let _e2509 = global.member_10[3u];
                                            let _e2517 = (fract((52.982918f * fract(dot((_e2505.xy + vec2((5.588238f * _e2509))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28794_ = vec2<f32>(cos(_e2517), sin(_e2517));
                                            phi_28792_ = 0f;
                                            phi_28791_ = 0f;
                                            phi_28790_ = 0i;
                                            loop {
                                                let _e2524 = phi_28794_;
                                                let _e2526 = phi_28792_;
                                                let _e2528 = phi_28791_;
                                                let _e2530 = phi_28790_;
                                                local_46 = _e2528;
                                                local_47 = _e2526;
                                                if (_e2530 < _e2502) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2534 = ((f32(_e2530) + 0.5f) * (1f / f32(_e2502)));
                                                    let _e2538 = (1f - (0.5f * _e2534));
                                                    let _e2543 = clamp((_e2486 + ((_e2524 * sqrt(_e2534)) * (_e2489 * _e2434))), _e2498.xy, _e2498.zw);
                                                    let _e2548 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2543.x, _e2543.y, _e2483).xy, _e2483);
                                                    phi_28794_ = vec2<f32>(((_e2524.x * -0.7373688f) - (_e2524.y * 0.6754903f)), ((_e2524.x * 0.6754903f) + (_e2524.y * -0.7373688f)));
                                                    phi_28792_ = (_e2526 + _e2538);
                                                    phi_28791_ = (_e2528 + (_e2538 * _e2548));
                                                    phi_28790_ = (_e2530 + 1i);
                                                }
                                            }
                                            let _e2563 = local_46;
                                            let _e2565 = local_47;
                                            phi_28793_ = (_e2563 / _e2565);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2570 = global.member_22[2u];
                                                let _e2571 = i32(_e2570);
                                                if (_e2571 <= 0i) {
                                                    let _e2575 = clamp(_e2486, _e2498.xy, _e2498.zw);
                                                    let _e2580 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2575.x, _e2575.y, _e2483).xy, _e2483);
                                                    phi_28789_ = _e2580;
                                                    break;
                                                }
                                                let _e2582 = ((_e2486 / _e2489) + vec2<f32>(0.5f, 0.5f));
                                                let _e2583 = floor(_e2582);
                                                let _e2584 = (_e2582 - _e2583);
                                                let _e2586 = (_e2571 == 1i);
                                                if _e2586 {
                                                    let _e2587 = (_e2584 * 2f);
                                                    local_21[0i] = (vec2<f32>(3f, 3f) - _e2587);
                                                    local_21[1i] = (vec2<f32>(1f, 1f) + _e2587);
                                                    let _e2593 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(2f, 2f) - _e2584) / _e2593) - vec2<f32>(1f, 1f));
                                                    let _e2597 = local_21[1i];
                                                    local_22[1i] = ((_e2584 / _e2597) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2601 = (_e2584 * 3f);
                                                    local_21[0i] = (vec2<f32>(4f, 4f) - _e2601);
                                                    local_21[1i] = vec2<f32>(7f, 7f);
                                                    local_21[2i] = (vec2<f32>(1f, 1f) + _e2601);
                                                    let _e2609 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(3f, 3f) - (_e2584 * 2f)) / _e2609) - vec2<f32>(2f, 2f));
                                                    let _e2614 = local_21[1i];
                                                    local_22[1i] = ((vec2<f32>(3f, 3f) + _e2584) / _e2614);
                                                    let _e2617 = local_21[2i];
                                                    local_22[2i] = ((_e2584 / _e2617) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2622 = select(3i, 2i, _e2586);
                                                phi_28782_ = 0f;
                                                phi_28779_ = 0i;
                                                loop {
                                                    let _e2624 = phi_28782_;
                                                    let _e2626 = phi_28779_;
                                                    local_48 = _e2624;
                                                    if (_e2626 < _e2622) {
                                                        phi_28788_ = _e2624;
                                                        phi_28785_ = 0i;
                                                        loop {
                                                            let _e2629 = phi_28788_;
                                                            let _e2631 = phi_28785_;
                                                            local_111 = _e2629;
                                                            if (_e2631 < _e2622) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2635 = local_22[_e2631][0u];
                                                                let _e2638 = local_22[_e2626][1u];
                                                                let _e2644 = clamp((_e2489 * ((_e2583 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2635, _e2638))), _e2498.xy, _e2498.zw);
                                                                let _e2647 = local_21[_e2631][0u];
                                                                let _e2650 = local_21[_e2626][1u];
                                                                let _e2656 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2644.x, _e2644.y, _e2483).xy, _e2483);
                                                                phi_28788_ = (_e2629 + ((_e2647 * _e2650) * _e2656));
                                                                phi_28785_ = (_e2631 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10539 = local_111;
                                                        phi_28782_ = _e10539;
                                                        phi_28779_ = (_e2626 + 1i);
                                                    }
                                                }
                                                let _e2662 = local_48;
                                                phi_28789_ = (_e2662 * select(0.0069444445f, 0.0625f, _e2586));
                                                break;
                                            }
                                        }
                                        let _e2665 = phi_28789_;
                                        phi_28793_ = _e2665;
                                        break;
                                    }
                                }
                                let _e2667 = phi_28793_;
                                phi_28795_ = _e2667;
                                break;
                            }
                        }
                        let _e2669 = phi_28795_;
                        local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2672 = local_26[_e2396];
                        phi_28821_ = mix(_e2380, _e2669, _e2393);
                        phi_28818_ = mix(_e2384, _e2672, vec3(_e2393));
                    } else {
                        phi_28821_ = mix(_e2380, 1f, _e2393);
                        phi_28818_ = _e2384;
                    }
                    let _e2677 = phi_28821_;
                    let _e2679 = phi_28818_;
                    phi_28820_ = _e2677;
                    phi_28817_ = _e2679;
                }
                let _e2681 = phi_28820_;
                let _e2683 = phi_28817_;
                let _e2686 = global.member_22[3u];
                phi_28823_ = select(vec3<f32>(1f, 1f, 1f), _e2683, vec3((_e2686 > 0.5f)));
                phi_28822_ = _e2681;
                break;
            }
        }
        let _e2691 = phi_28823_;
        let _e2693 = phi_28822_;
        phi_30101_ = _e2693;
        if (_e2693 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2697 = smoothstep(0f, 0.05f, dot(_e2036, _e2040));
                    let _e2700 = global.member_21[1u];
                    if ((_e2700 < 0.5f) || (_e2697 <= 0f)) {
                        phi_28903_ = 1f;
                        break;
                    }
                    let _e2706 = global.member_24[3u];
                    let _e2707 = i32(_e2706);
                    let _e2708 = global_3;
                    let _e2710 = vec2<i32>(_e2708.xy);
                    let _e2720 = i32(_e2700);
                    let _e2722 = local_49;
                    let _e2726 = local_50;
                    phi_28883_ = 0f;
                    phi_28882_ = 255f;
                    phi_28881_ = 0f;
                    phi_28880_ = -1i;
                    phi_28890_ = (0.1f * _e2726);
                    loop {
                        let _e2729 = phi_28883_;
                        let _e2731 = phi_28882_;
                        let _e2733 = phi_28881_;
                        let _e2735 = phi_28880_;
                        let _e2737 = phi_28890_;
                        local_52 = _e2733;
                        local_53 = _e2733;
                        local_54 = _e2729;
                        local_55 = _e2731;
                        if (_e2735 <= 1i) {
                            phi_28898_ = _e2733;
                            phi_28894_ = _e2729;
                            phi_28889_ = _e2737;
                            phi_28885_ = -1i;
                            phi_31783_ = _e2731;
                            loop {
                                let _e2740 = phi_28898_;
                                let _e2742 = phi_28894_;
                                let _e2744 = phi_28889_;
                                let _e2746 = phi_28885_;
                                let _e2748 = phi_31783_;
                                local_112 = _e2742;
                                local_113 = _e2748;
                                local_114 = _e2740;
                                local_115 = _e2744;
                                if (_e2746 <= 1i) {
                                    let _e2751 = ((_e2710 >> bitcast<vec2<u32>>(vec2(_e2707))) + vec2<i32>(_e2746, _e2735));
                                    let _e2753 = (_e2751.x < 0i);
                                    phi_11343_ = _e2753;
                                    if !(_e2753) {
                                        phi_11343_ = (_e2751.y < 0i);
                                    }
                                    let _e2758 = phi_11343_;
                                    phi_11351_ = _e2758;
                                    if !(_e2758) {
                                        phi_11351_ = (_e2751.x >= _e2720);
                                    }
                                    let _e2762 = phi_11351_;
                                    if _e2762 {
                                        phi_31795_ = _e2740;
                                        phi_31794_ = _e2742;
                                        phi_31792_ = _e2744;
                                        phi_31784_ = _e2748;
                                        continue;
                                    }
                                    let _e2767 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2710) / vec2(f32((1i << bitcast<u32>(_e2707))))) - vec2<f32>(_e2751)))), vec2<f32>(0f, 0f));
                                    let _e2770 = (_e2767.x * _e2767.y);
                                    let _e2776 = global_4.member[((_e2751.y * _e2720) + _e2751.x)];
                                    let _e2780 = local_51;
                                    let _e2782 = abs((bitcast<f32>((_e2776 & 4294967040u)) - _e2780));
                                    let _e2783 = (_e2782 < _e2744);
                                    phi_31787_ = _e2748;
                                    if _e2783 {
                                        phi_31787_ = f32((_e2776 & 255u));
                                    }
                                    let _e2787 = phi_31787_;
                                    let _e2788 = select(_e2744, _e2782, _e2783);
                                    if ((_e2770 <= 0f) || (_e2782 > ((0.005f * _e2722) + 0.001f))) {
                                        phi_31795_ = _e2740;
                                        phi_31794_ = _e2742;
                                        phi_31792_ = _e2788;
                                        phi_31784_ = _e2787;
                                        continue;
                                    }
                                    phi_31795_ = (_e2740 + _e2770);
                                    phi_31794_ = (_e2742 + (_e2770 * f32((_e2776 & 255u))));
                                    phi_31792_ = _e2788;
                                    phi_31784_ = _e2787;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2798 = phi_31795_;
                                    let _e2800 = phi_31794_;
                                    let _e2802 = phi_31792_;
                                    let _e2804 = phi_31784_;
                                    phi_28898_ = _e2798;
                                    phi_28894_ = _e2800;
                                    phi_28889_ = _e2802;
                                    phi_28885_ = (_e2746 + 1i);
                                    phi_31783_ = _e2804;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e10557 = local_112;
                            phi_28883_ = _e10557;
                            let _e10560 = local_113;
                            phi_28882_ = _e10560;
                            let _e10563 = local_114;
                            phi_28881_ = _e10563;
                            phi_28880_ = (_e2735 + 1i);
                            let _e10567 = local_115;
                            phi_28890_ = _e10567;
                        }
                    }
                    let _e2808 = local_52;
                    if (_e2808 > 0f) {
                        let _e2811 = local_53;
                        let _e2814 = local_54;
                        phi_28884_ = (_e2814 / (255f * _e2811));
                    } else {
                        let _e2817 = local_55;
                        phi_28884_ = (_e2817 * 0.003921569f);
                    }
                    let _e2820 = phi_28884_;
                    phi_28903_ = mix(1f, _e2820, _e2697);
                    break;
                }
            }
            let _e2823 = phi_28903_;
            phi_30101_ = (_e2693 * _e2823);
        }
        let _e2826 = phi_30101_;
        phi_30100_ = _e2826;
        phi_29745_ = (_e2015 * _e2691);
    }
    let _e2829 = phi_30100_;
    let _e2831 = phi_29745_;
    let _e2833 = global.member_5;
    let _e2837 = global.member_4[3u];
    let _e2838 = (_e2833.xyz * _e2837);
    let _e2839 = (_e971 > 0.5f);
    if _e2839 {
        phi_29402_ = 1f;
    } else {
        let _e2842 = global_15.member_4[3u];
        if _e373 {
            phi_29273_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e523.x > 0f) {
                let _e2847 = textureSampleGrad(global_27, global_12, _e521, _e519.xy, _e519.zw);
                phi_29273_ = (_e2847 * _e523.x);
            }
            let _e2850 = phi_29273_;
            phi_29399_ = _e2850;
            if (_e523.y > 0f) {
                let _e2855 = textureSampleGrad(global_27, global_12, _e517, _e515.xy, _e515.zw);
                phi_29399_ = (_e2850 + (_e2855 * _e523.y));
            }
            let _e2859 = phi_29399_;
            phi_29400_ = _e2859;
            if (_e523.z > 0f) {
                let _e2864 = textureSampleGrad(global_27, global_12, _e513, _e511.xy, _e511.zw);
                phi_29400_ = (_e2859 + (_e2864 * _e523.z));
            }
            let _e2868 = phi_29400_;
            phi_29401_ = _e2868;
        } else {
            let _e2869 = textureSample(global_27, global_12, _e369);
            phi_29401_ = _e2869;
        }
        let _e2871 = phi_29401_;
        phi_29402_ = (1f + (_e2842 * (_e2871.x - 1f)));
    }
    let _e2877 = phi_29402_;
    phi_29520_ = _e2877;
    if _e972 {
        let _e2880 = global_15.member_4[3u];
        if _e373 {
            phi_29427_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e523.x > 0f) {
                let _e2885 = textureSampleGrad(global_32, global_12, _e521, _e519.xy, _e519.zw);
                phi_29427_ = (_e2885 * _e523.x);
            }
            let _e2888 = phi_29427_;
            phi_29439_ = _e2888;
            if (_e523.y > 0f) {
                let _e2893 = textureSampleGrad(global_32, global_12, _e517, _e515.xy, _e515.zw);
                phi_29439_ = (_e2888 + (_e2893 * _e523.y));
            }
            let _e2897 = phi_29439_;
            phi_29440_ = _e2897;
            if (_e523.z > 0f) {
                let _e2902 = textureSampleGrad(global_32, global_12, _e513, _e511.xy, _e511.zw);
                phi_29440_ = (_e2897 + (_e2902 * _e523.z));
            }
            let _e2906 = phi_29440_;
            phi_29441_ = _e2906;
        } else {
            let _e2907 = textureSample(global_32, global_12, _e369);
            phi_29441_ = _e2907;
        }
        let _e2909 = phi_29441_;
        phi_29520_ = ((1f + (_e2880 * (_e2909.x - 1f))) * _e1015.w);
    }
    let _e2917 = phi_29520_;
    let _e2919 = global_16[3u];
    let _e2920 = abs(_e2919);
    phi_30204_ = _e2917;
    if (_e2920 > 0f) {
        phi_30204_ = (_e2917 * min(_e2920, 1f));
    }
    let _e2925 = phi_30204_;
    if !(_e2021) {
        let _e2928 = (_e2831 * mix(1f, 0.55f, _e2013));
        let _e2929 = dot(_e2036, _e2040);
        let _e2936 = global_15.member_1[3u];
        let _e2940 = global_15.member_1[2u];
        let _e2947 = global.member_29[0u];
        if (_e2947 > 0.5f) {
            let _e2950 = global.member_29;
            let _e2957 = ((_e2950.z * _e2036.x) - (_e2950.w * _e2036.z));
            let _e2961 = ((_e2950.w * _e2036.x) + (_e2950.z * _e2036.z));
            let _e2965 = (1.092548f * _e2957);
            local_20 = array<f32, 9>(0.282095f, (0.488603f * _e2036.y), (0.488603f * _e2961), (0.488603f * _e2957), (_e2965 * _e2036.y), ((1.092548f * _e2036.y) * _e2961), (0.315392f * (((3f * _e2961) * _e2961) - 1f)), (_e2965 * _e2961), (0.546274f * ((_e2957 * _e2957) - (_e2036.y * _e2036.y))));
            phi_31282_ = vec3<f32>(0f, 0f, 0f);
            phi_31281_ = 0i;
            loop {
                let _e2980 = phi_31282_;
                let _e2982 = phi_31281_;
                local_56 = _e2980;
                if (_e2982 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2986 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e2982, 0i)), 0i);
                    let _e2989 = local_20[_e2982];
                    phi_31282_ = (_e2980 + (_e2986.xyz * _e2989));
                    phi_31281_ = (_e2982 + 1i);
                }
            }
            let _e2994 = local_56;
            let _e2998 = global.member_29[1u];
            phi_31283_ = (max(_e2994, vec3<f32>(0f, 0f, 0f)) * _e2998);
        } else {
            let _e3001 = global.member_9;
            let _e3004 = global.member_8;
            let _e3013 = global.member_8[3u];
            phi_31283_ = (mix(_e3001.xyz, _e3004.xyz, vec3(((_e2036.y * 0.5f) + 0.5f))) * _e3013);
        }
        let _e3016 = phi_31283_;
        let _e3022 = ((_e2928 * ((_e3016 * _e2925) + ((_e2838 * max(_e2929, 0f)) * _e2829))) + ((_e2838 * ((pow(max(dot(_e2036, _e2048), 0f), _e2936) * _e2940) * step(0f, _e2929))) * _e2829));
        let _e3025 = global.member_34[1u];
        phi_31442_ = _e3022;
        phi_31412_ = _e3016;
        if (_e3025 > 0.5f) {
            let _e3030 = global.member_34[0u];
            phi_31293_ = _e3016;
            phi_31292_ = 0i;
            loop {
                let _e3033 = phi_31293_;
                let _e3035 = phi_31292_;
                local_57 = _e3033;
                local_116 = _e3033;
                if (_e3035 < i32(_e3025)) {
                    let _e3038 = (8i * (i32(_e3030) + _e3035));
                    let _e3042 = global_6.member[(_e3038 + 3i)];
                    let _e3043 = bitcast<vec4<f32>>(_e3042);
                    let _e3046 = global_6.member[_e3038];
                    let _e3047 = bitcast<vec4<f32>>(_e3046);
                    let _e3051 = global_6.member[(_e3038 + 1i)];
                    let _e3052 = bitcast<vec4<f32>>(_e3051);
                    let _e3056 = global_6.member[(_e3038 + 2i)];
                    let _e3057 = bitcast<vec4<f32>>(_e3056);
                    let _e3058 = _e3047.xyz;
                    let _e3062 = _e3052.xyz;
                    let _e3066 = _e3057.xyz;
                    let _e3070 = vec3<f32>((dot(_e3058, _e2044) + _e3047.w), (dot(_e3062, _e2044) + _e3052.w), (dot(_e3066, _e2044) + _e3057.w));
                    let _e3071 = _e3043.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e3075 = (_e3071 - abs(_e3070));
                            let _e3080 = min(_e3075.x, min(_e3075.y, _e3075.z));
                            if (_e3080 <= 0f) {
                                phi_31776_ = 0f;
                                break;
                            }
                            if (_e3043.w <= 0f) {
                                phi_31776_ = 1f;
                                break;
                            }
                            let _e3084 = min((_e3080 / _e3043.w), 1f);
                            phi_31776_ = ((_e3084 * _e3084) * (3f - (2f * _e3084)));
                            break;
                        }
                    }
                    let _e3090 = phi_31776_;
                    if (_e3090 <= 0f) {
                        phi_31858_ = _e3033;
                        continue;
                    }
                    let _e3095 = global_6.member[(_e3038 + 4i)];
                    let _e3097 = bitcast<vec4<f32>>(_e3095).xyz;
                    let _e3101 = global_6.member[(_e3038 + 5i)];
                    let _e3102 = bitcast<vec4<f32>>(_e3101);
                    let _e3107 = global_6.member[(_e3038 + 6i)][0u];
                    let _e3108 = bitcast<i32>(_e3107);
                    let _e3109 = dot(_e3058, _e2036);
                    let _e3110 = dot(_e3062, _e2036);
                    let _e3111 = dot(_e3066, _e2036);
                    let _e3112 = vec3<f32>(_e3109, _e3110, _e3111);
                    let _e3118 = ((_e2044 + (_e2036 * _e3102.x)) + (_e2046 * _e3102.y));
                    let _e3133 = clamp(((((vec3<f32>((dot(_e3058, _e3118) + _e3047.w), (dot(_e3062, _e3118) + _e3052.w), (dot(_e3066, _e3118) + _e3057.w)) + _e3071) / max((_e3071 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e3097) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e3097 - vec3<f32>(1f, 1f, 1f)));
                    let _e3134 = vec3<i32>(_e3097);
                    let _e3138 = min(vec3<i32>(_e3133), max((_e3134 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e3140 = (_e3133 - vec3<f32>(_e3138));
                    let _e3141 = (0.488603f * _e3110);
                    let _e3142 = (0.488603f * _e3111);
                    let _e3143 = (0.488603f * _e3109);
                    let _e3144 = (1.092548f * _e3109);
                    let _e3145 = (_e3144 * _e3110);
                    let _e3147 = ((1.092548f * _e3110) * _e3111);
                    let _e3151 = (0.315392f * (((3f * _e3111) * _e3111) - 1f));
                    let _e3152 = (_e3144 * _e3111);
                    let _e3156 = (0.546274f * ((_e3109 * _e3109) - (_e3110 * _e3110)));
                    let _e3157 = (_e3134 - vec3<i32>(1i, 1i, 1i));
                    let _e3158 = min(_e3138, _e3157);
                    let _e3169 = (_e3108 + ((_e3158.x + (_e3134.x * (_e3158.y + (_e3134.y * _e3158.z)))) * 4i));
                    let _e3170 = (vec3<f32>(1f, 1f, 1f) - _e3140);
                    let _e3177 = ((((((vec3<f32>(_e3158) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3097) * _e3071) * 2f) - _e3071) - _e3070);
                    let _e3183 = (dot((_e3177 * inverseSqrt(max(dot(_e3177, _e3177), 0.0000000001f))), _e3112) + 1f);
                    let _e3186 = (_e3170.x * _e3170.y);
                    let _e3193 = (_e3169 + 3i);
                    let _e3197 = global_6.member[_e3193][1u];
                    let _e3202 = (((_e3186 * _e3170.z) * ((0.25f * (_e3183 * _e3183)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3197).y > 0.5f)));
                    let _e3205 = global_6.member[_e3169];
                    let _e3209 = global_6.member[(_e3169 + 1i)];
                    let _e3213 = global_6.member[(_e3169 + 2i)];
                    let _e3216 = global_6.member[_e3193];
                    let _e3218 = unpack2x16float(_e3205.x);
                    let _e3220 = unpack2x16float(_e3205.y);
                    let _e3222 = unpack2x16float(_e3205.z);
                    let _e3224 = unpack2x16float(_e3205.w);
                    let _e3226 = unpack2x16float(_e3209.x);
                    let _e3228 = unpack2x16float(_e3209.y);
                    let _e3230 = unpack2x16float(_e3209.z);
                    let _e3232 = unpack2x16float(_e3209.w);
                    let _e3234 = unpack2x16float(_e3213.x);
                    let _e3236 = unpack2x16float(_e3213.y);
                    let _e3238 = unpack2x16float(_e3213.z);
                    let _e3240 = unpack2x16float(_e3213.w);
                    let _e3242 = unpack2x16float(_e3216.x);
                    let _e3298 = ((((((((((vec3<f32>(_e3218.x, _e3218.y, _e3220.x) * 0.282095f) + (vec3<f32>(_e3220.y, _e3222.x, _e3222.y) * _e3141)) + (vec3<f32>(_e3224.x, _e3224.y, _e3226.x) * _e3142)) + (vec3<f32>(_e3226.y, _e3228.x, _e3228.y) * _e3143)) + (vec3<f32>(_e3230.x, _e3230.y, _e3232.x) * _e3145)) + (vec3<f32>(_e3232.y, _e3234.x, _e3234.y) * _e3147)) + (vec3<f32>(_e3236.x, _e3236.y, _e3238.x) * _e3151)) + (vec3<f32>(_e3238.y, _e3240.x, _e3240.y) * _e3152)) + (vec3<f32>(_e3242.x, _e3242.y, unpack2x16float(_e3216.y).x) * _e3156)) * _e3202);
                    let _e3304 = min((_e3138 + vec3<i32>(1i, 0i, 0i)), _e3157);
                    let _e3313 = (_e3108 + ((_e3304.x + (_e3134.x * (_e3304.y + (_e3134.y * _e3304.z)))) * 4i));
                    let _e3320 = ((((((vec3<f32>(_e3304) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3097) * _e3071) * 2f) - _e3071) - _e3070);
                    let _e3326 = (dot((_e3320 * inverseSqrt(max(dot(_e3320, _e3320), 0.0000000001f))), _e3112) + 1f);
                    let _e3328 = (_e3140.x * _e3170.y);
                    let _e3334 = (_e3313 + 3i);
                    let _e3338 = global_6.member[_e3334][1u];
                    let _e3343 = (((_e3328 * _e3170.z) * ((0.25f * (_e3326 * _e3326)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3338).y > 0.5f)));
                    let _e3346 = global_6.member[_e3313];
                    let _e3350 = global_6.member[(_e3313 + 1i)];
                    let _e3354 = global_6.member[(_e3313 + 2i)];
                    let _e3357 = global_6.member[_e3334];
                    let _e3359 = unpack2x16float(_e3346.x);
                    let _e3361 = unpack2x16float(_e3346.y);
                    let _e3363 = unpack2x16float(_e3346.z);
                    let _e3365 = unpack2x16float(_e3346.w);
                    let _e3367 = unpack2x16float(_e3350.x);
                    let _e3369 = unpack2x16float(_e3350.y);
                    let _e3371 = unpack2x16float(_e3350.z);
                    let _e3373 = unpack2x16float(_e3350.w);
                    let _e3375 = unpack2x16float(_e3354.x);
                    let _e3377 = unpack2x16float(_e3354.y);
                    let _e3379 = unpack2x16float(_e3354.z);
                    let _e3381 = unpack2x16float(_e3354.w);
                    let _e3383 = unpack2x16float(_e3357.x);
                    let _e3439 = ((((((((((vec3<f32>(_e3359.x, _e3359.y, _e3361.x) * 0.282095f) + (vec3<f32>(_e3361.y, _e3363.x, _e3363.y) * _e3141)) + (vec3<f32>(_e3365.x, _e3365.y, _e3367.x) * _e3142)) + (vec3<f32>(_e3367.y, _e3369.x, _e3369.y) * _e3143)) + (vec3<f32>(_e3371.x, _e3371.y, _e3373.x) * _e3145)) + (vec3<f32>(_e3373.y, _e3375.x, _e3375.y) * _e3147)) + (vec3<f32>(_e3377.x, _e3377.y, _e3379.x) * _e3151)) + (vec3<f32>(_e3379.y, _e3381.x, _e3381.y) * _e3152)) + (vec3<f32>(_e3383.x, _e3383.y, unpack2x16float(_e3357.y).x) * _e3156)) * _e3343);
                    let _e3446 = min((_e3138 + vec3<i32>(0i, 1i, 0i)), _e3157);
                    let _e3455 = (_e3108 + ((_e3446.x + (_e3134.x * (_e3446.y + (_e3134.y * _e3446.z)))) * 4i));
                    let _e3462 = ((((((vec3<f32>(_e3446) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3097) * _e3071) * 2f) - _e3071) - _e3070);
                    let _e3468 = (dot((_e3462 * inverseSqrt(max(dot(_e3462, _e3462), 0.0000000001f))), _e3112) + 1f);
                    let _e3470 = (_e3170.x * _e3140.y);
                    let _e3476 = (_e3455 + 3i);
                    let _e3480 = global_6.member[_e3476][1u];
                    let _e3485 = (((_e3470 * _e3170.z) * ((0.25f * (_e3468 * _e3468)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3480).y > 0.5f)));
                    let _e3488 = global_6.member[_e3455];
                    let _e3492 = global_6.member[(_e3455 + 1i)];
                    let _e3496 = global_6.member[(_e3455 + 2i)];
                    let _e3499 = global_6.member[_e3476];
                    let _e3501 = unpack2x16float(_e3488.x);
                    let _e3503 = unpack2x16float(_e3488.y);
                    let _e3505 = unpack2x16float(_e3488.z);
                    let _e3507 = unpack2x16float(_e3488.w);
                    let _e3509 = unpack2x16float(_e3492.x);
                    let _e3511 = unpack2x16float(_e3492.y);
                    let _e3513 = unpack2x16float(_e3492.z);
                    let _e3515 = unpack2x16float(_e3492.w);
                    let _e3517 = unpack2x16float(_e3496.x);
                    let _e3519 = unpack2x16float(_e3496.y);
                    let _e3521 = unpack2x16float(_e3496.z);
                    let _e3523 = unpack2x16float(_e3496.w);
                    let _e3525 = unpack2x16float(_e3499.x);
                    let _e3581 = ((((((((((vec3<f32>(_e3501.x, _e3501.y, _e3503.x) * 0.282095f) + (vec3<f32>(_e3503.y, _e3505.x, _e3505.y) * _e3141)) + (vec3<f32>(_e3507.x, _e3507.y, _e3509.x) * _e3142)) + (vec3<f32>(_e3509.y, _e3511.x, _e3511.y) * _e3143)) + (vec3<f32>(_e3513.x, _e3513.y, _e3515.x) * _e3145)) + (vec3<f32>(_e3515.y, _e3517.x, _e3517.y) * _e3147)) + (vec3<f32>(_e3519.x, _e3519.y, _e3521.x) * _e3151)) + (vec3<f32>(_e3521.y, _e3523.x, _e3523.y) * _e3152)) + (vec3<f32>(_e3525.x, _e3525.y, unpack2x16float(_e3499.y).x) * _e3156)) * _e3485);
                    let _e3588 = min((_e3138 + vec3<i32>(1i, 1i, 0i)), _e3157);
                    let _e3597 = (_e3108 + ((_e3588.x + (_e3134.x * (_e3588.y + (_e3134.y * _e3588.z)))) * 4i));
                    let _e3604 = ((((((vec3<f32>(_e3588) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3097) * _e3071) * 2f) - _e3071) - _e3070);
                    let _e3610 = (dot((_e3604 * inverseSqrt(max(dot(_e3604, _e3604), 0.0000000001f))), _e3112) + 1f);
                    let _e3611 = (_e3140.x * _e3140.y);
                    let _e3617 = (_e3597 + 3i);
                    let _e3621 = global_6.member[_e3617][1u];
                    let _e3626 = (((_e3611 * _e3170.z) * ((0.25f * (_e3610 * _e3610)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3621).y > 0.5f)));
                    let _e3629 = global_6.member[_e3597];
                    let _e3633 = global_6.member[(_e3597 + 1i)];
                    let _e3637 = global_6.member[(_e3597 + 2i)];
                    let _e3640 = global_6.member[_e3617];
                    let _e3642 = unpack2x16float(_e3629.x);
                    let _e3644 = unpack2x16float(_e3629.y);
                    let _e3646 = unpack2x16float(_e3629.z);
                    let _e3648 = unpack2x16float(_e3629.w);
                    let _e3650 = unpack2x16float(_e3633.x);
                    let _e3652 = unpack2x16float(_e3633.y);
                    let _e3654 = unpack2x16float(_e3633.z);
                    let _e3656 = unpack2x16float(_e3633.w);
                    let _e3658 = unpack2x16float(_e3637.x);
                    let _e3660 = unpack2x16float(_e3637.y);
                    let _e3662 = unpack2x16float(_e3637.z);
                    let _e3664 = unpack2x16float(_e3637.w);
                    let _e3666 = unpack2x16float(_e3640.x);
                    let _e3722 = ((((((((((vec3<f32>(_e3642.x, _e3642.y, _e3644.x) * 0.282095f) + (vec3<f32>(_e3644.y, _e3646.x, _e3646.y) * _e3141)) + (vec3<f32>(_e3648.x, _e3648.y, _e3650.x) * _e3142)) + (vec3<f32>(_e3650.y, _e3652.x, _e3652.y) * _e3143)) + (vec3<f32>(_e3654.x, _e3654.y, _e3656.x) * _e3145)) + (vec3<f32>(_e3656.y, _e3658.x, _e3658.y) * _e3147)) + (vec3<f32>(_e3660.x, _e3660.y, _e3662.x) * _e3151)) + (vec3<f32>(_e3662.y, _e3664.x, _e3664.y) * _e3152)) + (vec3<f32>(_e3666.x, _e3666.y, unpack2x16float(_e3640.y).x) * _e3156)) * _e3626);
                    let _e3729 = min((_e3138 + vec3<i32>(0i, 0i, 1i)), _e3157);
                    let _e3738 = (_e3108 + ((_e3729.x + (_e3134.x * (_e3729.y + (_e3134.y * _e3729.z)))) * 4i));
                    let _e3745 = ((((((vec3<f32>(_e3729) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3097) * _e3071) * 2f) - _e3071) - _e3070);
                    let _e3751 = (dot((_e3745 * inverseSqrt(max(dot(_e3745, _e3745), 0.0000000001f))), _e3112) + 1f);
                    let _e3758 = (_e3738 + 3i);
                    let _e3762 = global_6.member[_e3758][1u];
                    let _e3767 = (((_e3186 * _e3140.z) * ((0.25f * (_e3751 * _e3751)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3762).y > 0.5f)));
                    let _e3770 = global_6.member[_e3738];
                    let _e3774 = global_6.member[(_e3738 + 1i)];
                    let _e3778 = global_6.member[(_e3738 + 2i)];
                    let _e3781 = global_6.member[_e3758];
                    let _e3783 = unpack2x16float(_e3770.x);
                    let _e3785 = unpack2x16float(_e3770.y);
                    let _e3787 = unpack2x16float(_e3770.z);
                    let _e3789 = unpack2x16float(_e3770.w);
                    let _e3791 = unpack2x16float(_e3774.x);
                    let _e3793 = unpack2x16float(_e3774.y);
                    let _e3795 = unpack2x16float(_e3774.z);
                    let _e3797 = unpack2x16float(_e3774.w);
                    let _e3799 = unpack2x16float(_e3778.x);
                    let _e3801 = unpack2x16float(_e3778.y);
                    let _e3803 = unpack2x16float(_e3778.z);
                    let _e3805 = unpack2x16float(_e3778.w);
                    let _e3807 = unpack2x16float(_e3781.x);
                    let _e3863 = ((((((((((vec3<f32>(_e3783.x, _e3783.y, _e3785.x) * 0.282095f) + (vec3<f32>(_e3785.y, _e3787.x, _e3787.y) * _e3141)) + (vec3<f32>(_e3789.x, _e3789.y, _e3791.x) * _e3142)) + (vec3<f32>(_e3791.y, _e3793.x, _e3793.y) * _e3143)) + (vec3<f32>(_e3795.x, _e3795.y, _e3797.x) * _e3145)) + (vec3<f32>(_e3797.y, _e3799.x, _e3799.y) * _e3147)) + (vec3<f32>(_e3801.x, _e3801.y, _e3803.x) * _e3151)) + (vec3<f32>(_e3803.y, _e3805.x, _e3805.y) * _e3152)) + (vec3<f32>(_e3807.x, _e3807.y, unpack2x16float(_e3781.y).x) * _e3156)) * _e3767);
                    let _e3870 = min((_e3138 + vec3<i32>(1i, 0i, 1i)), _e3157);
                    let _e3879 = (_e3108 + ((_e3870.x + (_e3134.x * (_e3870.y + (_e3134.y * _e3870.z)))) * 4i));
                    let _e3886 = ((((((vec3<f32>(_e3870) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3097) * _e3071) * 2f) - _e3071) - _e3070);
                    let _e3892 = (dot((_e3886 * inverseSqrt(max(dot(_e3886, _e3886), 0.0000000001f))), _e3112) + 1f);
                    let _e3898 = (_e3879 + 3i);
                    let _e3902 = global_6.member[_e3898][1u];
                    let _e3907 = (((_e3328 * _e3140.z) * ((0.25f * (_e3892 * _e3892)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3902).y > 0.5f)));
                    let _e3910 = global_6.member[_e3879];
                    let _e3914 = global_6.member[(_e3879 + 1i)];
                    let _e3918 = global_6.member[(_e3879 + 2i)];
                    let _e3921 = global_6.member[_e3898];
                    let _e3923 = unpack2x16float(_e3910.x);
                    let _e3925 = unpack2x16float(_e3910.y);
                    let _e3927 = unpack2x16float(_e3910.z);
                    let _e3929 = unpack2x16float(_e3910.w);
                    let _e3931 = unpack2x16float(_e3914.x);
                    let _e3933 = unpack2x16float(_e3914.y);
                    let _e3935 = unpack2x16float(_e3914.z);
                    let _e3937 = unpack2x16float(_e3914.w);
                    let _e3939 = unpack2x16float(_e3918.x);
                    let _e3941 = unpack2x16float(_e3918.y);
                    let _e3943 = unpack2x16float(_e3918.z);
                    let _e3945 = unpack2x16float(_e3918.w);
                    let _e3947 = unpack2x16float(_e3921.x);
                    let _e4003 = ((((((((((vec3<f32>(_e3923.x, _e3923.y, _e3925.x) * 0.282095f) + (vec3<f32>(_e3925.y, _e3927.x, _e3927.y) * _e3141)) + (vec3<f32>(_e3929.x, _e3929.y, _e3931.x) * _e3142)) + (vec3<f32>(_e3931.y, _e3933.x, _e3933.y) * _e3143)) + (vec3<f32>(_e3935.x, _e3935.y, _e3937.x) * _e3145)) + (vec3<f32>(_e3937.y, _e3939.x, _e3939.y) * _e3147)) + (vec3<f32>(_e3941.x, _e3941.y, _e3943.x) * _e3151)) + (vec3<f32>(_e3943.y, _e3945.x, _e3945.y) * _e3152)) + (vec3<f32>(_e3947.x, _e3947.y, unpack2x16float(_e3921.y).x) * _e3156)) * _e3907);
                    let _e4010 = min((_e3138 + vec3<i32>(0i, 1i, 1i)), _e3157);
                    let _e4019 = (_e3108 + ((_e4010.x + (_e3134.x * (_e4010.y + (_e3134.y * _e4010.z)))) * 4i));
                    let _e4026 = ((((((vec3<f32>(_e4010) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3097) * _e3071) * 2f) - _e3071) - _e3070);
                    let _e4032 = (dot((_e4026 * inverseSqrt(max(dot(_e4026, _e4026), 0.0000000001f))), _e3112) + 1f);
                    let _e4038 = (_e4019 + 3i);
                    let _e4042 = global_6.member[_e4038][1u];
                    let _e4047 = (((_e3470 * _e3140.z) * ((0.25f * (_e4032 * _e4032)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4042).y > 0.5f)));
                    let _e4050 = global_6.member[_e4019];
                    let _e4054 = global_6.member[(_e4019 + 1i)];
                    let _e4058 = global_6.member[(_e4019 + 2i)];
                    let _e4061 = global_6.member[_e4038];
                    let _e4063 = unpack2x16float(_e4050.x);
                    let _e4065 = unpack2x16float(_e4050.y);
                    let _e4067 = unpack2x16float(_e4050.z);
                    let _e4069 = unpack2x16float(_e4050.w);
                    let _e4071 = unpack2x16float(_e4054.x);
                    let _e4073 = unpack2x16float(_e4054.y);
                    let _e4075 = unpack2x16float(_e4054.z);
                    let _e4077 = unpack2x16float(_e4054.w);
                    let _e4079 = unpack2x16float(_e4058.x);
                    let _e4081 = unpack2x16float(_e4058.y);
                    let _e4083 = unpack2x16float(_e4058.z);
                    let _e4085 = unpack2x16float(_e4058.w);
                    let _e4087 = unpack2x16float(_e4061.x);
                    let _e4143 = ((((((((((vec3<f32>(_e4063.x, _e4063.y, _e4065.x) * 0.282095f) + (vec3<f32>(_e4065.y, _e4067.x, _e4067.y) * _e3141)) + (vec3<f32>(_e4069.x, _e4069.y, _e4071.x) * _e3142)) + (vec3<f32>(_e4071.y, _e4073.x, _e4073.y) * _e3143)) + (vec3<f32>(_e4075.x, _e4075.y, _e4077.x) * _e3145)) + (vec3<f32>(_e4077.y, _e4079.x, _e4079.y) * _e3147)) + (vec3<f32>(_e4081.x, _e4081.y, _e4083.x) * _e3151)) + (vec3<f32>(_e4083.y, _e4085.x, _e4085.y) * _e3152)) + (vec3<f32>(_e4087.x, _e4087.y, unpack2x16float(_e4061.y).x) * _e3156)) * _e4047);
                    let _e4150 = min((_e3138 + vec3<i32>(1i, 1i, 1i)), _e3157);
                    let _e4159 = (_e3108 + ((_e4150.x + (_e3134.x * (_e4150.y + (_e3134.y * _e4150.z)))) * 4i));
                    let _e4166 = ((((((vec3<f32>(_e4150) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3097) * _e3071) * 2f) - _e3071) - _e3070);
                    let _e4172 = (dot((_e4166 * inverseSqrt(max(dot(_e4166, _e4166), 0.0000000001f))), _e3112) + 1f);
                    let _e4178 = (_e4159 + 3i);
                    let _e4182 = global_6.member[_e4178][1u];
                    let _e4187 = (((_e3611 * _e3140.z) * ((0.25f * (_e4172 * _e4172)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4182).y > 0.5f)));
                    let _e4190 = global_6.member[_e4159];
                    let _e4194 = global_6.member[(_e4159 + 1i)];
                    let _e4198 = global_6.member[(_e4159 + 2i)];
                    let _e4201 = global_6.member[_e4178];
                    let _e4203 = unpack2x16float(_e4190.x);
                    let _e4205 = unpack2x16float(_e4190.y);
                    let _e4207 = unpack2x16float(_e4190.z);
                    let _e4209 = unpack2x16float(_e4190.w);
                    let _e4211 = unpack2x16float(_e4194.x);
                    let _e4213 = unpack2x16float(_e4194.y);
                    let _e4215 = unpack2x16float(_e4194.z);
                    let _e4217 = unpack2x16float(_e4194.w);
                    let _e4219 = unpack2x16float(_e4198.x);
                    let _e4221 = unpack2x16float(_e4198.y);
                    let _e4223 = unpack2x16float(_e4198.z);
                    let _e4225 = unpack2x16float(_e4198.w);
                    let _e4227 = unpack2x16float(_e4201.x);
                    let _e4283 = ((((((((((vec3<f32>(_e4203.x, _e4203.y, _e4205.x) * 0.282095f) + (vec3<f32>(_e4205.y, _e4207.x, _e4207.y) * _e3141)) + (vec3<f32>(_e4209.x, _e4209.y, _e4211.x) * _e3142)) + (vec3<f32>(_e4211.y, _e4213.x, _e4213.y) * _e3143)) + (vec3<f32>(_e4215.x, _e4215.y, _e4217.x) * _e3145)) + (vec3<f32>(_e4217.y, _e4219.x, _e4219.y) * _e3147)) + (vec3<f32>(_e4221.x, _e4221.y, _e4223.x) * _e3151)) + (vec3<f32>(_e4223.y, _e4225.x, _e4225.y) * _e3152)) + (vec3<f32>(_e4227.x, _e4227.y, unpack2x16float(_e4201.y).x) * _e3156)) * _e4187);
                    let _e4288 = (((((((vec4<f32>(_e3298.x, _e3298.y, _e3298.z, _e3202) + vec4<f32>(_e3439.x, _e3439.y, _e3439.z, _e3343)) + vec4<f32>(_e3581.x, _e3581.y, _e3581.z, _e3485)) + vec4<f32>(_e3722.x, _e3722.y, _e3722.z, _e3626)) + vec4<f32>(_e3863.x, _e3863.y, _e3863.z, _e3767)) + vec4<f32>(_e4003.x, _e4003.y, _e4003.z, _e3907)) + vec4<f32>(_e4143.x, _e4143.y, _e4143.z, _e4047)) + vec4<f32>(_e4283.x, _e4283.y, _e4283.z, _e4187));
                    phi_31859_ = _e3033;
                    if (_e4288.w > 0.00001f) {
                        phi_31859_ = mix(_e3033, ((max(_e4288.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e4288.w)) * _e3102.z), vec3(_e3090));
                    }
                    let _e4300 = phi_31859_;
                    phi_31858_ = _e4300;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4302 = phi_31858_;
                    phi_31293_ = _e4302;
                    phi_31292_ = (_e3035 + 1i);
                }
            }
            let _e4305 = local_57;
            phi_31442_ = (_e3022 + ((_e2928 * (_e4305 - _e3016)) * _e2925));
            let _e10614 = local_116;
            phi_31412_ = _e10614;
        }
        let _e4311 = phi_31442_;
        let _e4313 = phi_31412_;
        switch bitcast<i32>(0u) {
            default: {
                let _e4317 = global.member_35[0u];
                if (_e4317 < 0.5f) {
                    phi_31390_ = 1f;
                    phi_31371_ = vec3<f32>(0f, 0f, 0f);
                    phi_31362_ = 1f;
                    phi_31339_ = false;
                    break;
                }
                let _e4319 = i32(_e4317);
                let _e4322 = global.member_35[1u];
                let _e4323 = i32(_e4322);
                let _e4324 = (_e4319 * _e4323);
                let _e4327 = global.member_35[3u];
                let _e4330 = global_3;
                let _e4336 = global.member_35[2u];
                let _e4340 = f32((1i << bitcast<u32>(i32(_e4336))));
                let _e4342 = (vec2<f32>(vec2<i32>(_e4330.xy)) / vec2(_e4340));
                let _e4344 = vec2<i32>(floor(_e4342));
                let _e4346 = (_e4342 - vec2<f32>(_e4344));
                let _e4347 = length(_e2045);
                let _e4350 = fwidth(_e4347);
                phi_31305_ = 0f;
                phi_31302_ = vec3<f32>(0f, 0f, 0f);
                phi_31299_ = 0f;
                phi_31298_ = 0f;
                phi_31297_ = 0i;
                loop {
                    let _e4355 = phi_31305_;
                    let _e4357 = phi_31302_;
                    let _e4359 = phi_31299_;
                    let _e4361 = phi_31298_;
                    let _e4363 = phi_31297_;
                    local_58 = _e4361;
                    local_59 = _e4361;
                    local_60 = _e4359;
                    local_61 = _e4361;
                    local_62 = _e4361;
                    local_63 = _e4361;
                    local_64 = _e4357;
                    local_65 = _e4355;
                    local_66 = _e4361;
                    if (_e4363 < 4i) {
                        let _e4368 = vec2<i32>((_e4363 & 1i), (_e4363 >> bitcast<u32>(1i)));
                        let _e4373 = min((_e4344 + _e4368), vec2<i32>((_e4319 - 1i), (_e4323 - 1i)));
                        let _e4377 = ((_e4373.y * _e4319) + _e4373.x);
                        let _e4380 = global_5.member[_e4377];
                        if (abs((bitcast<f32>((_e4380 & 4294967040u)) - _e4347)) > (((0.01f * _e4347) + 0.01f) + ((1.5f * _e4350) * _e4340))) {
                            phi_31886_ = _e4355;
                            phi_31883_ = _e4357;
                            phi_31874_ = _e4359;
                            phi_31869_ = _e4361;
                            continue;
                        }
                        let _e4388 = mix((vec2<f32>(1f, 1f) - _e4346), _e4346, vec2<f32>(_e4368));
                        let _e4392 = max((_e4388.x * _e4388.y), 0.01f);
                        phi_31888_ = _e4355;
                        phi_31885_ = _e4357;
                        if ((i32((_e4327 + 0.5f)) & 2i) != 0i) {
                            let _e4404 = global_5.member[((2i * _e4324) + _e4377)];
                            let _e4429 = global_5.member[((3i * _e4324) + _e4377)];
                            phi_31888_ = (_e4355 + (_e4392 * bitcast<f32>(_e4429)));
                            phi_31885_ = (_e4357 + ((vec3<f32>(f32((_e4404 & 511u)), f32(((_e4404 >> bitcast<u32>(9i)) & 511u)), f32(((_e4404 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e4404 >> bitcast<u32>(27i))) - 24i)))) * _e4392));
                        }
                        let _e4434 = phi_31888_;
                        let _e4436 = phi_31885_;
                        phi_31886_ = _e4434;
                        phi_31883_ = _e4436;
                        phi_31874_ = (_e4359 + (_e4392 * f32((_e4380 & 255u))));
                        phi_31869_ = (_e4361 + _e4392);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4438 = phi_31886_;
                        let _e4440 = phi_31883_;
                        let _e4442 = phi_31874_;
                        let _e4444 = phi_31869_;
                        phi_31305_ = _e4438;
                        phi_31302_ = _e4440;
                        phi_31299_ = _e4442;
                        phi_31298_ = _e4444;
                        phi_31297_ = (_e4363 + 1i);
                    }
                }
                let _e4447 = local_58;
                if (_e4447 < 0.0001f) {
                    phi_31390_ = 1f;
                    phi_31371_ = vec3<f32>(0f, 0f, 0f);
                    phi_31362_ = 1f;
                    phi_31339_ = false;
                    break;
                }
                let _e4450 = local_59;
                let _e4453 = local_60;
                let _e4456 = local_61;
                let _e4458 = local_62;
                let _e4460 = local_63;
                let _e4463 = local_64;
                let _e4466 = local_65;
                let _e4468 = local_66;
                phi_31390_ = (_e4453 / (255f * _e4450));
                phi_31371_ = (_e4463 / vec3<f32>(_e4456, _e4458, _e4460));
                phi_31362_ = (_e4466 / _e4468);
                phi_31339_ = true;
                break;
            }
        }
        let _e4471 = phi_31390_;
        let _e4473 = phi_31371_;
        let _e4475 = phi_31362_;
        let _e4477 = phi_31339_;
        phi_31455_ = _e4311;
        if _e4477 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4481 = global.member_35[3u];
                    let _e4483 = i32((_e4481 + 0.5f));
                    if ((_e4483 & 1i) != 0i) {
                        phi_31422_ = max(vec3(_e4471), (((((((_e2928 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e4471) + ((_e2928 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e4471) + ((_e2928 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e4471));
                    } else {
                        phi_31422_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e4500 = phi_31422_;
                    let _e4501 = (_e4313 * _e4500);
                    if ((_e4483 & 2i) == 0i) {
                        phi_31423_ = _e4501;
                        break;
                    }
                    let _e4508 = global.member_36[1u];
                    phi_31423_ = mix(_e4501, (_e4473 + (_e4501 * _e4475)), vec3(_e4508));
                    break;
                }
            }
            let _e4512 = phi_31423_;
            phi_31455_ = (_e4311 + ((_e2928 * (_e4512 - _e4313)) * _e2925));
        }
        let _e4518 = phi_31455_;
        let _e4521 = global.member_13[3u];
        phi_31454_ = _e4518;
        if (_e4521 > 0.5f) {
            let _e4524 = global.member_11;
            let _e4529 = global.member_11[3u];
            let _e4531 = global_3;
            let _e4532 = _e4531.xy;
            let _e4534 = global.member_12;
            let _e4539 = global.member_13;
            let _e4542 = clamp(floor((_e4532 * _e4534.xy)), vec2<f32>(0f, 0f), (_e4539.xy - vec2<f32>(1f, 1f)));
            let _e4547 = global.member_12[2u];
            let _e4551 = global.member_12[3u];
            let _e4556 = global.member_13[2u];
            let _e4561 = global.member_13[1u];
            let _e4567 = global.member_13[0u];
            let _e4571 = u32(((((clamp(floor(((log2(max((dot(_e4524.xyz, _e2044) + _e4529), 0.000001f)) * _e4547) + _e4551)), 0f, (_e4556 - 1f)) * _e4561) + _e4542.y) * _e4567) + _e4542.x));
            let _e4578 = global_25.member[(_e4571 >> bitcast<u32>(2i))][(_e4571 & 3u)];
            let _e4579 = (_e4578 & 65535u);
            phi_31456_ = _e4518;
            phi_31452_ = _e4579;
            loop {
                let _e4583 = phi_31456_;
                let _e4585 = phi_31452_;
                local_120 = _e4583;
                if (_e4585 < (_e4579 + (_e4578 >> bitcast<u32>(16i)))) {
                    let _e4588 = (_e4585 / 3u);
                    let _e4595 = global_26.member[(_e4588 >> bitcast<u32>(2i))][(_e4588 & 3u)];
                    let _e4601 = ((_e4595 >> bitcast<u32>(((_e4585 - (_e4588 * 3u)) * 10u))) & 1023u);
                    let _e4604 = global_22.member[_e4601];
                    let _e4606 = (_e4604.xyz - _e2044);
                    let _e4607 = dot(_e4606, _e4606);
                    let _e4609 = (_e4607 * _e4604.w);
                    let _e4612 = clamp((1f - (_e4609 * _e4609)), 0f, 1f);
                    let _e4615 = (_e4606 * inverseSqrt(max(_e4607, 0.00000001f)));
                    let _e4618 = global_23.member[_e4601];
                    let _e4621 = global_24.member[_e4601];
                    let _e4629 = clamp(((dot(-(_e4615), _e4621.xyz) * _e4618.w) + _e4621.w), 0f, 1f);
                    let _e4636 = (_e4618.xyz * ((((_e4612 * _e4612) * _e4629) * _e4629) / max(_e4607, 0.0001f)));
                    phi_31733_ = _e4636;
                    if _e2054 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4640 = global.member_21[2u];
                                let _e4641 = u32(_e4640);
                                if (_e4601 < _e4641) {
                                    let _e4645 = global.member_26[_e4601];
                                    let _e4648 = global.member_15[_e4601];
                                    let _e4657 = (_e4645.z * max((_e4648 * vec4<f32>(_e2044.x, _e2044.y, _e2044.z, 1f)).w, 0f));
                                    let _e4660 = global.member_25[0u];
                                    let _e4666 = global.member_25[1u];
                                    let _e4669 = ((_e2044 + (_e2051 * (_e4657 * _e4660))) + (_e4615 * (_e4657 * _e4666)));
                                    let _e4674 = (_e4648 * vec4<f32>(_e4669.x, _e4669.y, _e4669.z, 1f));
                                    if (_e4674.w <= 0f) {
                                        phi_31670_ = 1f;
                                        break;
                                    }
                                    let _e4679 = (_e4674.xyz / vec3(_e4674.w));
                                    let _e4681 = (_e4679.x < 0f);
                                    phi_15234_ = _e4681;
                                    if !(_e4681) {
                                        phi_15234_ = (_e4679.x > 1f);
                                    }
                                    let _e4685 = phi_15234_;
                                    phi_15241_ = _e4685;
                                    if !(_e4685) {
                                        phi_15241_ = (_e4679.y < 0f);
                                    }
                                    let _e4690 = phi_15241_;
                                    phi_15248_ = _e4690;
                                    if !(_e4690) {
                                        phi_15248_ = (_e4679.y > 1f);
                                    }
                                    let _e4695 = phi_15248_;
                                    phi_15255_ = _e4695;
                                    if !(_e4695) {
                                        phi_15255_ = (_e4679.z > 1f);
                                    }
                                    let _e4700 = phi_15255_;
                                    if _e4700 {
                                        phi_31670_ = 1f;
                                        break;
                                    }
                                    let _e4703 = _e4645.xy;
                                    let _e4705 = global.member_23;
                                    let _e4706 = _e4705.zw;
                                    let _e4709 = global.member_25[3u];
                                    let _e4711 = (_e4703 + (_e4679.xy * _e4706));
                                    let _e4713 = global.member_22;
                                    let _e4714 = _e4713.xy;
                                    let _e4715 = (_e4714 * 0.5f);
                                    let _e4716 = (_e4703 + _e4715);
                                    let _e4718 = ((_e4703 + _e4706) - _e4715);
                                    let _e4723 = vec4<f32>(_e4716.x, _e4716.y, _e4718.x, _e4718.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4727 = global.member_25[2u];
                                            let _e4728 = i32(_e4727);
                                            if (_e4728 > 0i) {
                                                let _e4733 = global.member_10[3u];
                                                let _e4741 = (fract((52.982918f * fract(dot((_e4532 + vec2((5.588238f * _e4733))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_31669_ = vec2<f32>(cos(_e4741), sin(_e4741));
                                                phi_31667_ = 0f;
                                                phi_31666_ = 0f;
                                                phi_31665_ = 0i;
                                                loop {
                                                    let _e4748 = phi_31669_;
                                                    let _e4750 = phi_31667_;
                                                    let _e4752 = phi_31666_;
                                                    let _e4754 = phi_31665_;
                                                    local_67 = _e4752;
                                                    local_68 = _e4750;
                                                    if (_e4754 < _e4728) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4758 = ((f32(_e4754) + 0.5f) * (1f / f32(_e4728)));
                                                        let _e4762 = (1f - (0.5f * _e4758));
                                                        let _e4767 = clamp((_e4711 + ((_e4748 * sqrt(_e4758)) * (_e4714 * _e4709))), _e4723.xy, _e4723.zw);
                                                        let _e4772 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4767.x, _e4767.y, _e4679.z).xy, _e4679.z);
                                                        phi_31669_ = vec2<f32>(((_e4748.x * -0.7373688f) - (_e4748.y * 0.6754903f)), ((_e4748.x * 0.6754903f) + (_e4748.y * -0.7373688f)));
                                                        phi_31667_ = (_e4750 + _e4762);
                                                        phi_31666_ = (_e4752 + (_e4762 * _e4772));
                                                        phi_31665_ = (_e4754 + 1i);
                                                    }
                                                }
                                                let _e4787 = local_67;
                                                let _e4789 = local_68;
                                                phi_31668_ = (_e4787 / _e4789);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4794 = global.member_22[2u];
                                                    let _e4795 = i32(_e4794);
                                                    if (_e4795 <= 0i) {
                                                        let _e4799 = clamp(_e4711, _e4723.xy, _e4723.zw);
                                                        let _e4804 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4799.x, _e4799.y, _e4679.z).xy, _e4679.z);
                                                        phi_31664_ = _e4804;
                                                        break;
                                                    }
                                                    let _e4806 = ((_e4711 / _e4714) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4807 = floor(_e4806);
                                                    let _e4808 = (_e4806 - _e4807);
                                                    let _e4810 = (_e4795 == 1i);
                                                    if _e4810 {
                                                        let _e4811 = (_e4808 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4811);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4811);
                                                        let _e4817 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4808) / _e4817) - vec2<f32>(1f, 1f));
                                                        let _e4821 = local_16[1i];
                                                        local_17[1i] = ((_e4808 / _e4821) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4825 = (_e4808 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4825);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4825);
                                                        let _e4833 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4808 * 2f)) / _e4833) - vec2<f32>(2f, 2f));
                                                        let _e4838 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4808) / _e4838);
                                                        let _e4841 = local_16[2i];
                                                        local_17[2i] = ((_e4808 / _e4841) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4846 = select(3i, 2i, _e4810);
                                                    phi_31657_ = 0f;
                                                    phi_31654_ = 0i;
                                                    loop {
                                                        let _e4848 = phi_31657_;
                                                        let _e4850 = phi_31654_;
                                                        local_69 = _e4848;
                                                        if (_e4850 < _e4846) {
                                                            phi_31663_ = _e4848;
                                                            phi_31660_ = 0i;
                                                            loop {
                                                                let _e4853 = phi_31663_;
                                                                let _e4855 = phi_31660_;
                                                                local_118 = _e4853;
                                                                if (_e4855 < _e4846) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4859 = local_17[_e4855][0u];
                                                                    let _e4862 = local_17[_e4850][1u];
                                                                    let _e4868 = clamp((_e4714 * ((_e4807 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4859, _e4862))), _e4723.xy, _e4723.zw);
                                                                    let _e4871 = local_16[_e4855][0u];
                                                                    let _e4874 = local_16[_e4850][1u];
                                                                    let _e4880 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4868.x, _e4868.y, _e4679.z).xy, _e4679.z);
                                                                    phi_31663_ = (_e4853 + ((_e4871 * _e4874) * _e4880));
                                                                    phi_31660_ = (_e4855 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10658 = local_118;
                                                            phi_31657_ = _e10658;
                                                            phi_31654_ = (_e4850 + 1i);
                                                        }
                                                    }
                                                    let _e4886 = local_69;
                                                    phi_31664_ = (_e4886 * select(0.0069444445f, 0.0625f, _e4810));
                                                    break;
                                                }
                                            }
                                            let _e4889 = phi_31664_;
                                            phi_31668_ = _e4889;
                                            break;
                                        }
                                    }
                                    let _e4891 = phi_31668_;
                                    phi_31670_ = _e4891;
                                    break;
                                }
                                let _e4892 = (_e4601 - _e4641);
                                let _e4895 = global.member_21[3u];
                                if (_e4892 >= u32(_e4895)) {
                                    phi_31670_ = 1f;
                                    break;
                                }
                                let _e4900 = global.member_27[_e4892];
                                let _e4903 = global.member_28[_e4892];
                                let _e4905 = _e4900.xyz;
                                let _e4908 = (_e4900.w * length((_e2044 - _e4905)));
                                let _e4911 = global.member_25[0u];
                                let _e4917 = global.member_25[1u];
                                let _e4921 = (((_e2044 + (_e2051 * (_e4908 * _e4911))) + (_e4615 * (_e4908 * _e4917))) - _e4905);
                                let _e4922 = abs(_e4921);
                                let _e4925 = (_e4922.x >= _e4922.y);
                                phi_15327_ = _e4925;
                                if _e4925 {
                                    phi_15327_ = (_e4922.x >= _e4922.z);
                                }
                                let _e4929 = phi_15327_;
                                if _e4929 {
                                    phi_31636_ = select(1i, 0i, (_e4921.x > 0f));
                                    phi_31634_ = _e4922.x;
                                } else {
                                    let _e4934 = (_e4922.y >= _e4922.z);
                                    if _e4934 {
                                        phi_31637_ = select(3i, 2i, (_e4921.y > 0f));
                                    } else {
                                        phi_31637_ = select(5i, 4i, (_e4921.z > 0f));
                                    }
                                    let _e4942 = phi_31637_;
                                    phi_31636_ = _e4942;
                                    phi_31634_ = select(_e4922.z, _e4922.y, _e4934);
                                }
                                let _e4945 = phi_31636_;
                                let _e4947 = phi_31634_;
                                if (_e4947 <= 0f) {
                                    phi_31670_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4950 = local_18[_e4945];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4953 = local_19[_e4945];
                                let _e4958 = global.member_24[2u];
                                let _e4961 = (vec2<f32>(dot(_e4921, _e4950), dot(_e4921, _e4953)) / vec2((_e4947 * _e4958)));
                                let _e4965 = (_e4903.z + (_e4903.w / _e4947));
                                if (_e4965 > 1f) {
                                    phi_31670_ = 1f;
                                    break;
                                }
                                let _e4980 = global.member_24;
                                let _e4981 = _e4980.xy;
                                let _e4983 = (_e4903.xy + (vec2<f32>(f32((_e4945 - (i32(floor((f32(_e4945) / f32(3i)))) * 3i))), f32((_e4945 / 3i))) * _e4981));
                                let _e4993 = global.member_25[3u];
                                let _e4995 = (_e4983 + (vec2<f32>((0.5f + (0.5f * _e4961.x)), (0.5f - (0.5f * _e4961.y))) * _e4981));
                                let _e4997 = global.member_22;
                                let _e4998 = _e4997.xy;
                                let _e4999 = (_e4998 * 0.5f);
                                let _e5000 = (_e4983 + _e4999);
                                let _e5002 = ((_e4983 + _e4981) - _e4999);
                                let _e5007 = vec4<f32>(_e5000.x, _e5000.y, _e5002.x, _e5002.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e5011 = global.member_25[2u];
                                        let _e5012 = i32(_e5011);
                                        if (_e5012 > 0i) {
                                            let _e5017 = global.member_10[3u];
                                            let _e5025 = (fract((52.982918f * fract(dot((_e4532 + vec2((5.588238f * _e5017))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_31653_ = vec2<f32>(cos(_e5025), sin(_e5025));
                                            phi_31651_ = 0f;
                                            phi_31650_ = 0f;
                                            phi_31649_ = 0i;
                                            loop {
                                                let _e5032 = phi_31653_;
                                                let _e5034 = phi_31651_;
                                                let _e5036 = phi_31650_;
                                                let _e5038 = phi_31649_;
                                                local_70 = _e5036;
                                                local_71 = _e5034;
                                                if (_e5038 < _e5012) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e5042 = ((f32(_e5038) + 0.5f) * (1f / f32(_e5012)));
                                                    let _e5046 = (1f - (0.5f * _e5042));
                                                    let _e5051 = clamp((_e4995 + ((_e5032 * sqrt(_e5042)) * (_e4998 * _e4993))), _e5007.xy, _e5007.zw);
                                                    let _e5056 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5051.x, _e5051.y, _e4965).xy, _e4965);
                                                    phi_31653_ = vec2<f32>(((_e5032.x * -0.7373688f) - (_e5032.y * 0.6754903f)), ((_e5032.x * 0.6754903f) + (_e5032.y * -0.7373688f)));
                                                    phi_31651_ = (_e5034 + _e5046);
                                                    phi_31650_ = (_e5036 + (_e5046 * _e5056));
                                                    phi_31649_ = (_e5038 + 1i);
                                                }
                                            }
                                            let _e5071 = local_70;
                                            let _e5073 = local_71;
                                            phi_31652_ = (_e5071 / _e5073);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e5078 = global.member_22[2u];
                                                let _e5079 = i32(_e5078);
                                                if (_e5079 <= 0i) {
                                                    let _e5083 = clamp(_e4995, _e5007.xy, _e5007.zw);
                                                    let _e5088 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5083.x, _e5083.y, _e4965).xy, _e4965);
                                                    phi_31648_ = _e5088;
                                                    break;
                                                }
                                                let _e5090 = ((_e4995 / _e4998) + vec2<f32>(0.5f, 0.5f));
                                                let _e5091 = floor(_e5090);
                                                let _e5092 = (_e5090 - _e5091);
                                                let _e5094 = (_e5079 == 1i);
                                                if _e5094 {
                                                    let _e5095 = (_e5092 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e5095);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e5095);
                                                    let _e5101 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e5092) / _e5101) - vec2<f32>(1f, 1f));
                                                    let _e5105 = local_14[1i];
                                                    local_15[1i] = ((_e5092 / _e5105) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e5109 = (_e5092 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e5109);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e5109);
                                                    let _e5117 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e5092 * 2f)) / _e5117) - vec2<f32>(2f, 2f));
                                                    let _e5122 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e5092) / _e5122);
                                                    let _e5125 = local_14[2i];
                                                    local_15[2i] = ((_e5092 / _e5125) + vec2<f32>(2f, 2f));
                                                }
                                                let _e5130 = select(3i, 2i, _e5094);
                                                phi_31641_ = 0f;
                                                phi_31638_ = 0i;
                                                loop {
                                                    let _e5132 = phi_31641_;
                                                    let _e5134 = phi_31638_;
                                                    local_72 = _e5132;
                                                    if (_e5134 < _e5130) {
                                                        phi_31647_ = _e5132;
                                                        phi_31644_ = 0i;
                                                        loop {
                                                            let _e5137 = phi_31647_;
                                                            let _e5139 = phi_31644_;
                                                            local_119 = _e5137;
                                                            if (_e5139 < _e5130) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e5143 = local_15[_e5139][0u];
                                                                let _e5146 = local_15[_e5134][1u];
                                                                let _e5152 = clamp((_e4998 * ((_e5091 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5143, _e5146))), _e5007.xy, _e5007.zw);
                                                                let _e5155 = local_14[_e5139][0u];
                                                                let _e5158 = local_14[_e5134][1u];
                                                                let _e5164 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5152.x, _e5152.y, _e4965).xy, _e4965);
                                                                phi_31647_ = (_e5137 + ((_e5155 * _e5158) * _e5164));
                                                                phi_31644_ = (_e5139 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10677 = local_119;
                                                        phi_31641_ = _e10677;
                                                        phi_31638_ = (_e5134 + 1i);
                                                    }
                                                }
                                                let _e5170 = local_72;
                                                phi_31648_ = (_e5170 * select(0.0069444445f, 0.0625f, _e5094));
                                                break;
                                            }
                                        }
                                        let _e5173 = phi_31648_;
                                        phi_31652_ = _e5173;
                                        break;
                                    }
                                }
                                let _e5175 = phi_31652_;
                                phi_31670_ = _e5175;
                                break;
                            }
                        }
                        let _e5177 = phi_31670_;
                        phi_31733_ = (_e4636 * _e5177);
                    }
                    let _e5180 = phi_31733_;
                    let _e5181 = dot(_e2036, _e4615);
                    local_117 = (_e4583 + (((_e2928 * max(_e5181, 0f)) * _e5180) + (_e5180 * ((pow(max(dot(_e2036, normalize((_e4615 + _e2046))), 0f), _e2936) * _e2940) * step(0f, _e5181)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10644 = local_117;
                    phi_31456_ = _e10644;
                    phi_31452_ = (_e4585 + bitcast<u32>(1i));
                }
            }
            let _e10688 = local_120;
            phi_31454_ = _e10688;
        }
        let _e5199 = phi_31454_;
        phi_31458_ = _e2928;
        phi_31453_ = _e5199;
    } else {
        if _e373 {
            phi_29550_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e523.x > 0f) {
                let _e5204 = textureSampleGrad(global_32, global_12, _e521, _e519.xy, _e519.zw);
                phi_29550_ = (_e5204 * _e523.x);
            }
            let _e5207 = phi_29550_;
            phi_29564_ = _e5207;
            if (_e523.y > 0f) {
                let _e5212 = textureSampleGrad(global_32, global_12, _e517, _e515.xy, _e515.zw);
                phi_29564_ = (_e5207 + (_e5212 * _e523.y));
            }
            let _e5216 = phi_29564_;
            phi_29565_ = _e5216;
            if (_e523.z > 0f) {
                let _e5221 = textureSampleGrad(global_32, global_12, _e513, _e511.xy, _e511.zw);
                phi_29565_ = (_e5216 + (_e5221 * _e523.z));
            }
            let _e5225 = phi_29565_;
            phi_29566_ = _e5225;
        } else {
            let _e5226 = textureSample(global_32, global_12, _e369);
            phi_29566_ = _e5226;
        }
        let _e5228 = phi_29566_;
        let _e5231 = global_15.member_4[0u];
        let _e5234 = clamp((_e5231 * _e5228.z), 0f, 1f);
        let _e5237 = global_15.member_4[1u];
        let _e5240 = clamp((_e5237 * _e5228.y), 0.045f, 1f);
        phi_29755_ = _e5240;
        phi_29754_ = _e5234;
        if (_e964 > 0f) {
            phi_29755_ = mix(_e5240, max(_e962.x, 0.045f), _e964);
            phi_29754_ = mix(_e5234, _e962.y, _e964);
        }
        let _e5248 = phi_29755_;
        let _e5250 = phi_29754_;
        switch bitcast<i32>(0u) {
            default: {
                if ((_e2013 + _e2011) <= 0f) {
                    phi_30055_ = _e5248;
                    phi_30054_ = _e5250;
                    phi_30053_ = _e2831;
                    break;
                }
                let _e5259 = mix(1f, 0.2f, ((1f - _e5250) * clamp(((_e5248 - 0.5f) * 2.5f), 0f, 1f)));
                let _e5264 = (_e5248 * mix(1f, _e5259, (0.5f * _e2013)));
                phi_30055_ = clamp(mix(mix(mix(_e5264, min(_e5264, 0.3f), (_e2013 * 0.6f)), 0.03f, _e2009), 0.75f, _e2011), 0.045f, 1f);
                phi_30054_ = mix(mix(_e5250, 0f, _e2009), 0f, _e2011);
                phi_30053_ = ((_e2831 * mix(1f, _e5259, _e2013)) * mix(1f, 0.7f, _e2009));
                break;
            }
        }
        let _e5276 = phi_30055_;
        let _e5278 = phi_30054_;
        let _e5280 = phi_30053_;
        let _e5281 = (_e5276 * _e5276);
        let _e5283 = (_e5280 * (1f - _e5278));
        let _e5285 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e5280, vec3(_e5278));
        let _e5286 = (_e2027 > 0f);
        phi_30083_ = _e2036;
        if _e5286 {
            let _e5287 = dpdx(_e2044);
            let _e5288 = dpdy(_e2044);
            let _e5289 = cross(_e5287, _e5288);
            phi_30084_ = _e2036;
            if (dot(_e5289, _e5289) > 0.00000000000000000001f) {
                phi_30084_ = normalize(((normalize(_e5289) * select(1f, -1f, (dot(_e5289, _e2046) < 0f))) + (_e2036 - _e968)));
            }
            let _e5301 = phi_30084_;
            phi_30083_ = _e5301;
        }
        let _e5303 = phi_30083_;
        let _e5305 = max(dot(_e5303, _e2046), 0.0001f);
        let _e5308 = dot(_e5303, _e2040);
        let _e5309 = clamp(_e5308, 0f, 1f);
        let _e5311 = clamp(dot(_e5303, _e2048), 0f, 1f);
        let _e5313 = clamp(dot(_e2046, _e2048), 0f, 1f);
        phi_30088_ = _e5305;
        phi_30087_ = _e5313;
        if _e5286 {
            phi_30088_ = max(_e5305, 0.5f);
            phi_30087_ = max(_e5313, 0.5f);
        }
        let _e5317 = phi_30088_;
        let _e5319 = phi_30087_;
        let _e5322 = (vec3<f32>(1f, 1f, 1f) - _e5285);
        let _e5324 = (_e5285 + (_e5322 * pow((1f - _e5319), 5f)));
        let _e5325 = (_e5281 * _e5281);
        let _e5327 = (_e5325 - 1f);
        let _e5329 = (((_e5311 * _e5311) * _e5327) + 1f);
        let _e5334 = (1f - _e5325);
        let _e5337 = sqrt((((_e5317 * _e5317) * _e5334) + _e5325));
        let _e5356 = ((((((vec3<f32>(1f, 1f, 1f) - _e5324) * _e5283) * clamp(dot(_e2036, _e2040), 0f, 1f)) + (((_e5324 * ((_e5325 / ((3.1415927f * _e5329) * _e5329)) * (0.5f / max(((_e5309 * _e5337) + (_e5317 * sqrt((((_e5309 * _e5309) * _e5334) + _e5325)))), 0.00001f)))) * 3.1415927f) * _e5309)) * _e2838) * _e2829);
        phi_30218_ = _e5356;
        if _e5286 {
            phi_30218_ = (_e5356 + (((((_e5283 * _e2838) * _e2829) * _e2027) * clamp(-(_e5308), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e2046), _e2040), 0f, 1f), 3f)))));
        }
        let _e5372 = phi_30218_;
        let _e5375 = global.member_29[0u];
        let _e5376 = (_e5375 > 0.5f);
        if _e5376 {
            let _e5381 = textureSample(global_13, global_14, (((vec2<f32>(_e5317, _e5276) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e5384 = global.member_29;
            let _e5391 = ((_e5384.z * _e2036.x) - (_e5384.w * _e2036.z));
            let _e5395 = ((_e5384.w * _e2036.x) + (_e5384.z * _e2036.z));
            let _e5399 = (1.092548f * _e5391);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e2036.y), (0.488603f * _e5395), (0.488603f * _e5391), (_e5399 * _e2036.y), ((1.092548f * _e2036.y) * _e5395), (0.315392f * (((3f * _e5395) * _e5395) - 1f)), (_e5399 * _e5395), (0.546274f * ((_e5391 * _e5391) - (_e2036.y * _e2036.y))));
            phi_30121_ = vec3<f32>(0f, 0f, 0f);
            phi_30120_ = 0i;
            loop {
                let _e5414 = phi_30121_;
                let _e5416 = phi_30120_;
                local_73 = _e5414;
                if (_e5416 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5420 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e5416, 0i)), 0i);
                    let _e5423 = local_13[_e5416];
                    phi_30121_ = (_e5414 + (_e5420.xyz * _e5423));
                    phi_30120_ = (_e5416 + 1i);
                }
            }
            let _e5428 = local_73;
            let _e5432 = global.member_29[1u];
            let _e5435 = reflect(-(_e2046), _e5303);
            let _e5452 = vec2<f32>(((atan2(((_e5384.z * _e5435.x) - (_e5384.w * _e5435.z)), -(((_e5384.w * _e5435.x) + (_e5384.z * _e5435.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5435.y, -1f, 1f)) * 0.31830987f));
            let _e5453 = (_e5276 * 5f);
            let _e5455 = min(i32(_e5453), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5457 = local_11[_e5455];
            let _e5461 = ((_e5452 * vec2<f32>(_e5457.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5462 = floor(_e5461);
            let _e5463 = (_e5461 - _e5462);
            let _e5465 = i32(_e5462.x);
            let _e5467 = i32(_e5462.y);
            phi_30124_ = _e5465;
            if (_e5465 < 0i) {
                phi_30124_ = (_e5465 + _e5457.z);
            }
            let _e5472 = phi_30124_;
            phi_30125_ = _e5472;
            if (_e5472 >= _e5457.z) {
                phi_30125_ = (_e5472 - _e5457.z);
            }
            let _e5477 = phi_30125_;
            let _e5478 = (_e5477 + 1i);
            let _e5480 = select(_e5478, 0i, (_e5478 == _e5457.z));
            let _e5484 = min((_e5467 + 1i), (_e5457.w - 1i));
            let _e5485 = max(_e5467, 0i);
            let _e5486 = _e5457.xy;
            let _e5489 = textureLoad(global_11, (_e5486 + vec2<i32>(_e5477, _e5485)), 0i);
            let _e5493 = textureLoad(global_11, (_e5486 + vec2<i32>(_e5480, _e5485)), 0i);
            let _e5497 = textureLoad(global_11, (_e5486 + vec2<i32>(_e5477, _e5484)), 0i);
            let _e5501 = textureLoad(global_11, (_e5486 + vec2<i32>(_e5480, _e5484)), 0i);
            let _e5504 = vec3(_e5463.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5512 = local_12[(_e5455 + 1i)];
            let _e5516 = ((_e5452 * vec2<f32>(_e5512.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5517 = floor(_e5516);
            let _e5518 = (_e5516 - _e5517);
            let _e5520 = i32(_e5517.x);
            let _e5522 = i32(_e5517.y);
            phi_30131_ = _e5520;
            if (_e5520 < 0i) {
                phi_30131_ = (_e5520 + _e5512.z);
            }
            let _e5527 = phi_30131_;
            phi_30132_ = _e5527;
            if (_e5527 >= _e5512.z) {
                phi_30132_ = (_e5527 - _e5512.z);
            }
            let _e5532 = phi_30132_;
            let _e5533 = (_e5532 + 1i);
            let _e5535 = select(_e5533, 0i, (_e5533 == _e5512.z));
            let _e5539 = min((_e5522 + 1i), (_e5512.w - 1i));
            let _e5540 = max(_e5522, 0i);
            let _e5541 = _e5512.xy;
            let _e5544 = textureLoad(global_11, (_e5541 + vec2<i32>(_e5532, _e5540)), 0i);
            let _e5548 = textureLoad(global_11, (_e5541 + vec2<i32>(_e5535, _e5540)), 0i);
            let _e5552 = textureLoad(global_11, (_e5541 + vec2<i32>(_e5532, _e5539)), 0i);
            let _e5556 = textureLoad(global_11, (_e5541 + vec2<i32>(_e5535, _e5539)), 0i);
            let _e5559 = vec3(_e5518.x);
            phi_30175_ = (max(_e5428, vec3<f32>(0f, 0f, 0f)) * _e5432);
            phi_30163_ = _e5381.xy;
            phi_30139_ = (mix(mix(mix(_e5489.xyz, _e5493.xyz, _e5504), mix(_e5497.xyz, _e5501.xyz, _e5504), vec3(_e5463.y)), mix(mix(_e5544.xyz, _e5548.xyz, _e5559), mix(_e5552.xyz, _e5556.xyz, _e5559), vec3(_e5518.y)), vec3((_e5453 - f32(_e5455)))) * _e5432);
        } else {
            let _e5571 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e5276) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e5584 = global.member_9;
            let _e5585 = _e5584.xyz;
            let _e5587 = global.member_8;
            let _e5588 = _e5587.xyz;
            let _e5596 = global.member_8[3u];
            let _e5597 = (mix(_e5585, _e5588, vec3(((_e2036.y * 0.5f) + 0.5f))) * _e5596);
            phi_30175_ = _e5597;
            phi_30163_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e5571.x * _e5571.x), exp2((-9.28f * _e5317))) * _e5571.x) + _e5571.y)) + _e5571.zw);
            phi_30139_ = mix((mix(_e5585, _e5588, vec3(((reflect(-(_e2046), _e5303).y * 0.5f) + 0.5f))) * _e5596), _e5597, vec3(_e5276));
        }
        let _e5609 = phi_30175_;
        let _e5611 = phi_30163_;
        let _e5613 = phi_30139_;
        phi_6714_ = _e2839;
        if _e2839 {
            let _e5616 = global.member_33[2u];
            phi_6714_ = (_e5616 > 0.5f);
        }
        let _e5619 = phi_6714_;
        phi_30184_ = _e5613;
        if _e5619 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5622 = global.member_31;
                    let _e5623 = _e5622.xyz;
                    let _e5626 = global.member_33[0u];
                    let _e5631 = global.member_31[3u];
                    let _e5640 = global.member_32[1u];
                    let _e5646 = global.member_32[0u];
                    let _e5649 = (((_e5646 * (1f - smoothstep((_e5626 * 0.5f), _e5626, abs((dot(_e5623, _e2044) - _e5631))))) * smoothstep(0.5f, 0.9f, dot(_e2051, _e5623))) * (1f - smoothstep((_e5640 * 0.5f), _e5640, _e5276)));
                    if (_e5649 <= 0f) {
                        phi_30160_ = _e5613;
                        break;
                    }
                    let _e5656 = global.member_32[3u];
                    let _e5658 = (_e2044 + ((_e2036 - (_e5623 * dot(_e2036, _e5623))) * _e5656));
                    let _e5660 = global.member_30;
                    let _e5665 = (_e5660 * vec4<f32>(_e5658.x, _e5658.y, _e5658.z, 1f));
                    let _e5677 = global.member_32[2u];
                    phi_30159_ = 0f;
                    phi_30158_ = vec3<f32>(0f, 0f, 0f);
                    phi_30157_ = 0i;
                    loop {
                        let _e5680 = phi_30159_;
                        let _e5682 = phi_30158_;
                        let _e5684 = phi_30157_;
                        local_74 = _e5682;
                        local_75 = _e5680;
                        if (_e5684 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e5686 = f32(_e5684);
                            let _e5691 = (_e5686 * 2.3999631f);
                            let _e5695 = global.member_33[1u];
                            let _e5700 = ((((vec2<f32>(_e5665.x, -(_e5665.y)) / vec2(_e5665.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e5691) * _e5695), sin(_e5691)) * (sqrt(((_e5686 + 0.5f) * 0.083333336f)) * (_e5677 * _e5276))));
                            let _e5702 = min(_e5700, (vec2<f32>(1f, 1f) - _e5700));
                            let _e5706 = smoothstep(0f, 0.04f, min(_e5702.x, _e5702.y));
                            let _e5708 = textureSampleLevel(global_27, global_12, clamp(_e5700, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e5709 = _e5708.xyz;
                            phi_30159_ = (_e5680 + (_e5708.w * _e5706));
                            phi_30158_ = (_e5682 + ((_e5709 / (vec3<f32>(1f, 1f, 1f) - min(_e5709, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e5706));
                            phi_30157_ = (_e5684 + 1i);
                        }
                    }
                    let _e5720 = local_74;
                    let _e5723 = local_75;
                    phi_30160_ = mix(_e5613, ((_e5720 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e5613 * (1f - (_e5723 * 0.083333336f)))), vec3(_e5649));
                    break;
                }
            }
            let _e5731 = phi_30160_;
            phi_30184_ = _e5731;
        }
        let _e5733 = phi_30184_;
        let _e5738 = ((_e5285 * _e5611.x) + vec3(_e5611.y));
        let _e5740 = ((vec3<f32>(1f, 1f, 1f) - _e5738) * _e5283);
        let _e5745 = (_e5372 + (((_e5740 * _e5609) + (_e5738 * _e5733)) * _e2925));
        let _e5748 = global.member_34[0u];
        let _e5751 = global.member_34[1u];
        phi_31031_ = _e5745;
        phi_30967_ = _e5733;
        phi_30894_ = _e5609;
        if ((_e5748 + _e5751) > 0.5f) {
            if (_e5751 > 0.5f) {
                phi_30225_ = _e5609;
                phi_30224_ = 0i;
                loop {
                    let _e5758 = phi_30225_;
                    let _e5760 = phi_30224_;
                    local_121 = _e5758;
                    if (_e5760 < i32(_e5751)) {
                        let _e5763 = (8i * (i32(_e5748) + _e5760));
                        let _e5767 = global_6.member[(_e5763 + 3i)];
                        let _e5768 = bitcast<vec4<f32>>(_e5767);
                        let _e5771 = global_6.member[_e5763];
                        let _e5772 = bitcast<vec4<f32>>(_e5771);
                        let _e5776 = global_6.member[(_e5763 + 1i)];
                        let _e5777 = bitcast<vec4<f32>>(_e5776);
                        let _e5781 = global_6.member[(_e5763 + 2i)];
                        let _e5782 = bitcast<vec4<f32>>(_e5781);
                        let _e5783 = _e5772.xyz;
                        let _e5787 = _e5777.xyz;
                        let _e5791 = _e5782.xyz;
                        let _e5795 = vec3<f32>((dot(_e5783, _e2044) + _e5772.w), (dot(_e5787, _e2044) + _e5777.w), (dot(_e5791, _e2044) + _e5782.w));
                        let _e5796 = _e5768.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5800 = (_e5796 - abs(_e5795));
                                let _e5805 = min(_e5800.x, min(_e5800.y, _e5800.z));
                                if (_e5805 <= 0f) {
                                    phi_31276_ = 0f;
                                    break;
                                }
                                if (_e5768.w <= 0f) {
                                    phi_31276_ = 1f;
                                    break;
                                }
                                let _e5809 = min((_e5805 / _e5768.w), 1f);
                                phi_31276_ = ((_e5809 * _e5809) * (3f - (2f * _e5809)));
                                break;
                            }
                        }
                        let _e5815 = phi_31276_;
                        if (_e5815 <= 0f) {
                            phi_31796_ = _e5758;
                            continue;
                        }
                        let _e5820 = global_6.member[(_e5763 + 4i)];
                        let _e5822 = bitcast<vec4<f32>>(_e5820).xyz;
                        let _e5826 = global_6.member[(_e5763 + 5i)];
                        let _e5827 = bitcast<vec4<f32>>(_e5826);
                        let _e5832 = global_6.member[(_e5763 + 6i)][0u];
                        let _e5833 = bitcast<i32>(_e5832);
                        let _e5834 = dot(_e5783, _e2036);
                        let _e5835 = dot(_e5787, _e2036);
                        let _e5836 = dot(_e5791, _e2036);
                        let _e5837 = vec3<f32>(_e5834, _e5835, _e5836);
                        let _e5843 = ((_e2044 + (_e2036 * _e5827.x)) + (_e2046 * _e5827.y));
                        let _e5858 = clamp(((((vec3<f32>((dot(_e5783, _e5843) + _e5772.w), (dot(_e5787, _e5843) + _e5777.w), (dot(_e5791, _e5843) + _e5782.w)) + _e5796) / max((_e5796 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5822) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5822 - vec3<f32>(1f, 1f, 1f)));
                        let _e5859 = vec3<i32>(_e5822);
                        let _e5863 = min(vec3<i32>(_e5858), max((_e5859 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5865 = (_e5858 - vec3<f32>(_e5863));
                        let _e5866 = (0.488603f * _e5835);
                        let _e5867 = (0.488603f * _e5836);
                        let _e5868 = (0.488603f * _e5834);
                        let _e5869 = (1.092548f * _e5834);
                        let _e5870 = (_e5869 * _e5835);
                        let _e5872 = ((1.092548f * _e5835) * _e5836);
                        let _e5876 = (0.315392f * (((3f * _e5836) * _e5836) - 1f));
                        let _e5877 = (_e5869 * _e5836);
                        let _e5881 = (0.546274f * ((_e5834 * _e5834) - (_e5835 * _e5835)));
                        let _e5882 = (_e5859 - vec3<i32>(1i, 1i, 1i));
                        let _e5883 = min(_e5863, _e5882);
                        let _e5894 = (_e5833 + ((_e5883.x + (_e5859.x * (_e5883.y + (_e5859.y * _e5883.z)))) * 4i));
                        let _e5895 = (vec3<f32>(1f, 1f, 1f) - _e5865);
                        let _e5902 = ((((((vec3<f32>(_e5883) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5822) * _e5796) * 2f) - _e5796) - _e5795);
                        let _e5908 = (dot((_e5902 * inverseSqrt(max(dot(_e5902, _e5902), 0.0000000001f))), _e5837) + 1f);
                        let _e5911 = (_e5895.x * _e5895.y);
                        let _e5918 = (_e5894 + 3i);
                        let _e5922 = global_6.member[_e5918][1u];
                        let _e5927 = (((_e5911 * _e5895.z) * ((0.25f * (_e5908 * _e5908)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5922).y > 0.5f)));
                        let _e5930 = global_6.member[_e5894];
                        let _e5934 = global_6.member[(_e5894 + 1i)];
                        let _e5938 = global_6.member[(_e5894 + 2i)];
                        let _e5941 = global_6.member[_e5918];
                        let _e5943 = unpack2x16float(_e5930.x);
                        let _e5945 = unpack2x16float(_e5930.y);
                        let _e5947 = unpack2x16float(_e5930.z);
                        let _e5949 = unpack2x16float(_e5930.w);
                        let _e5951 = unpack2x16float(_e5934.x);
                        let _e5953 = unpack2x16float(_e5934.y);
                        let _e5955 = unpack2x16float(_e5934.z);
                        let _e5957 = unpack2x16float(_e5934.w);
                        let _e5959 = unpack2x16float(_e5938.x);
                        let _e5961 = unpack2x16float(_e5938.y);
                        let _e5963 = unpack2x16float(_e5938.z);
                        let _e5965 = unpack2x16float(_e5938.w);
                        let _e5967 = unpack2x16float(_e5941.x);
                        let _e6023 = ((((((((((vec3<f32>(_e5943.x, _e5943.y, _e5945.x) * 0.282095f) + (vec3<f32>(_e5945.y, _e5947.x, _e5947.y) * _e5866)) + (vec3<f32>(_e5949.x, _e5949.y, _e5951.x) * _e5867)) + (vec3<f32>(_e5951.y, _e5953.x, _e5953.y) * _e5868)) + (vec3<f32>(_e5955.x, _e5955.y, _e5957.x) * _e5870)) + (vec3<f32>(_e5957.y, _e5959.x, _e5959.y) * _e5872)) + (vec3<f32>(_e5961.x, _e5961.y, _e5963.x) * _e5876)) + (vec3<f32>(_e5963.y, _e5965.x, _e5965.y) * _e5877)) + (vec3<f32>(_e5967.x, _e5967.y, unpack2x16float(_e5941.y).x) * _e5881)) * _e5927);
                        let _e6029 = min((_e5863 + vec3<i32>(1i, 0i, 0i)), _e5882);
                        let _e6038 = (_e5833 + ((_e6029.x + (_e5859.x * (_e6029.y + (_e5859.y * _e6029.z)))) * 4i));
                        let _e6045 = ((((((vec3<f32>(_e6029) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5822) * _e5796) * 2f) - _e5796) - _e5795);
                        let _e6051 = (dot((_e6045 * inverseSqrt(max(dot(_e6045, _e6045), 0.0000000001f))), _e5837) + 1f);
                        let _e6053 = (_e5865.x * _e5895.y);
                        let _e6059 = (_e6038 + 3i);
                        let _e6063 = global_6.member[_e6059][1u];
                        let _e6068 = (((_e6053 * _e5895.z) * ((0.25f * (_e6051 * _e6051)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6063).y > 0.5f)));
                        let _e6071 = global_6.member[_e6038];
                        let _e6075 = global_6.member[(_e6038 + 1i)];
                        let _e6079 = global_6.member[(_e6038 + 2i)];
                        let _e6082 = global_6.member[_e6059];
                        let _e6084 = unpack2x16float(_e6071.x);
                        let _e6086 = unpack2x16float(_e6071.y);
                        let _e6088 = unpack2x16float(_e6071.z);
                        let _e6090 = unpack2x16float(_e6071.w);
                        let _e6092 = unpack2x16float(_e6075.x);
                        let _e6094 = unpack2x16float(_e6075.y);
                        let _e6096 = unpack2x16float(_e6075.z);
                        let _e6098 = unpack2x16float(_e6075.w);
                        let _e6100 = unpack2x16float(_e6079.x);
                        let _e6102 = unpack2x16float(_e6079.y);
                        let _e6104 = unpack2x16float(_e6079.z);
                        let _e6106 = unpack2x16float(_e6079.w);
                        let _e6108 = unpack2x16float(_e6082.x);
                        let _e6164 = ((((((((((vec3<f32>(_e6084.x, _e6084.y, _e6086.x) * 0.282095f) + (vec3<f32>(_e6086.y, _e6088.x, _e6088.y) * _e5866)) + (vec3<f32>(_e6090.x, _e6090.y, _e6092.x) * _e5867)) + (vec3<f32>(_e6092.y, _e6094.x, _e6094.y) * _e5868)) + (vec3<f32>(_e6096.x, _e6096.y, _e6098.x) * _e5870)) + (vec3<f32>(_e6098.y, _e6100.x, _e6100.y) * _e5872)) + (vec3<f32>(_e6102.x, _e6102.y, _e6104.x) * _e5876)) + (vec3<f32>(_e6104.y, _e6106.x, _e6106.y) * _e5877)) + (vec3<f32>(_e6108.x, _e6108.y, unpack2x16float(_e6082.y).x) * _e5881)) * _e6068);
                        let _e6171 = min((_e5863 + vec3<i32>(0i, 1i, 0i)), _e5882);
                        let _e6180 = (_e5833 + ((_e6171.x + (_e5859.x * (_e6171.y + (_e5859.y * _e6171.z)))) * 4i));
                        let _e6187 = ((((((vec3<f32>(_e6171) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5822) * _e5796) * 2f) - _e5796) - _e5795);
                        let _e6193 = (dot((_e6187 * inverseSqrt(max(dot(_e6187, _e6187), 0.0000000001f))), _e5837) + 1f);
                        let _e6195 = (_e5895.x * _e5865.y);
                        let _e6201 = (_e6180 + 3i);
                        let _e6205 = global_6.member[_e6201][1u];
                        let _e6210 = (((_e6195 * _e5895.z) * ((0.25f * (_e6193 * _e6193)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6205).y > 0.5f)));
                        let _e6213 = global_6.member[_e6180];
                        let _e6217 = global_6.member[(_e6180 + 1i)];
                        let _e6221 = global_6.member[(_e6180 + 2i)];
                        let _e6224 = global_6.member[_e6201];
                        let _e6226 = unpack2x16float(_e6213.x);
                        let _e6228 = unpack2x16float(_e6213.y);
                        let _e6230 = unpack2x16float(_e6213.z);
                        let _e6232 = unpack2x16float(_e6213.w);
                        let _e6234 = unpack2x16float(_e6217.x);
                        let _e6236 = unpack2x16float(_e6217.y);
                        let _e6238 = unpack2x16float(_e6217.z);
                        let _e6240 = unpack2x16float(_e6217.w);
                        let _e6242 = unpack2x16float(_e6221.x);
                        let _e6244 = unpack2x16float(_e6221.y);
                        let _e6246 = unpack2x16float(_e6221.z);
                        let _e6248 = unpack2x16float(_e6221.w);
                        let _e6250 = unpack2x16float(_e6224.x);
                        let _e6306 = ((((((((((vec3<f32>(_e6226.x, _e6226.y, _e6228.x) * 0.282095f) + (vec3<f32>(_e6228.y, _e6230.x, _e6230.y) * _e5866)) + (vec3<f32>(_e6232.x, _e6232.y, _e6234.x) * _e5867)) + (vec3<f32>(_e6234.y, _e6236.x, _e6236.y) * _e5868)) + (vec3<f32>(_e6238.x, _e6238.y, _e6240.x) * _e5870)) + (vec3<f32>(_e6240.y, _e6242.x, _e6242.y) * _e5872)) + (vec3<f32>(_e6244.x, _e6244.y, _e6246.x) * _e5876)) + (vec3<f32>(_e6246.y, _e6248.x, _e6248.y) * _e5877)) + (vec3<f32>(_e6250.x, _e6250.y, unpack2x16float(_e6224.y).x) * _e5881)) * _e6210);
                        let _e6313 = min((_e5863 + vec3<i32>(1i, 1i, 0i)), _e5882);
                        let _e6322 = (_e5833 + ((_e6313.x + (_e5859.x * (_e6313.y + (_e5859.y * _e6313.z)))) * 4i));
                        let _e6329 = ((((((vec3<f32>(_e6313) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5822) * _e5796) * 2f) - _e5796) - _e5795);
                        let _e6335 = (dot((_e6329 * inverseSqrt(max(dot(_e6329, _e6329), 0.0000000001f))), _e5837) + 1f);
                        let _e6336 = (_e5865.x * _e5865.y);
                        let _e6342 = (_e6322 + 3i);
                        let _e6346 = global_6.member[_e6342][1u];
                        let _e6351 = (((_e6336 * _e5895.z) * ((0.25f * (_e6335 * _e6335)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6346).y > 0.5f)));
                        let _e6354 = global_6.member[_e6322];
                        let _e6358 = global_6.member[(_e6322 + 1i)];
                        let _e6362 = global_6.member[(_e6322 + 2i)];
                        let _e6365 = global_6.member[_e6342];
                        let _e6367 = unpack2x16float(_e6354.x);
                        let _e6369 = unpack2x16float(_e6354.y);
                        let _e6371 = unpack2x16float(_e6354.z);
                        let _e6373 = unpack2x16float(_e6354.w);
                        let _e6375 = unpack2x16float(_e6358.x);
                        let _e6377 = unpack2x16float(_e6358.y);
                        let _e6379 = unpack2x16float(_e6358.z);
                        let _e6381 = unpack2x16float(_e6358.w);
                        let _e6383 = unpack2x16float(_e6362.x);
                        let _e6385 = unpack2x16float(_e6362.y);
                        let _e6387 = unpack2x16float(_e6362.z);
                        let _e6389 = unpack2x16float(_e6362.w);
                        let _e6391 = unpack2x16float(_e6365.x);
                        let _e6447 = ((((((((((vec3<f32>(_e6367.x, _e6367.y, _e6369.x) * 0.282095f) + (vec3<f32>(_e6369.y, _e6371.x, _e6371.y) * _e5866)) + (vec3<f32>(_e6373.x, _e6373.y, _e6375.x) * _e5867)) + (vec3<f32>(_e6375.y, _e6377.x, _e6377.y) * _e5868)) + (vec3<f32>(_e6379.x, _e6379.y, _e6381.x) * _e5870)) + (vec3<f32>(_e6381.y, _e6383.x, _e6383.y) * _e5872)) + (vec3<f32>(_e6385.x, _e6385.y, _e6387.x) * _e5876)) + (vec3<f32>(_e6387.y, _e6389.x, _e6389.y) * _e5877)) + (vec3<f32>(_e6391.x, _e6391.y, unpack2x16float(_e6365.y).x) * _e5881)) * _e6351);
                        let _e6454 = min((_e5863 + vec3<i32>(0i, 0i, 1i)), _e5882);
                        let _e6463 = (_e5833 + ((_e6454.x + (_e5859.x * (_e6454.y + (_e5859.y * _e6454.z)))) * 4i));
                        let _e6470 = ((((((vec3<f32>(_e6454) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5822) * _e5796) * 2f) - _e5796) - _e5795);
                        let _e6476 = (dot((_e6470 * inverseSqrt(max(dot(_e6470, _e6470), 0.0000000001f))), _e5837) + 1f);
                        let _e6483 = (_e6463 + 3i);
                        let _e6487 = global_6.member[_e6483][1u];
                        let _e6492 = (((_e5911 * _e5865.z) * ((0.25f * (_e6476 * _e6476)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6487).y > 0.5f)));
                        let _e6495 = global_6.member[_e6463];
                        let _e6499 = global_6.member[(_e6463 + 1i)];
                        let _e6503 = global_6.member[(_e6463 + 2i)];
                        let _e6506 = global_6.member[_e6483];
                        let _e6508 = unpack2x16float(_e6495.x);
                        let _e6510 = unpack2x16float(_e6495.y);
                        let _e6512 = unpack2x16float(_e6495.z);
                        let _e6514 = unpack2x16float(_e6495.w);
                        let _e6516 = unpack2x16float(_e6499.x);
                        let _e6518 = unpack2x16float(_e6499.y);
                        let _e6520 = unpack2x16float(_e6499.z);
                        let _e6522 = unpack2x16float(_e6499.w);
                        let _e6524 = unpack2x16float(_e6503.x);
                        let _e6526 = unpack2x16float(_e6503.y);
                        let _e6528 = unpack2x16float(_e6503.z);
                        let _e6530 = unpack2x16float(_e6503.w);
                        let _e6532 = unpack2x16float(_e6506.x);
                        let _e6588 = ((((((((((vec3<f32>(_e6508.x, _e6508.y, _e6510.x) * 0.282095f) + (vec3<f32>(_e6510.y, _e6512.x, _e6512.y) * _e5866)) + (vec3<f32>(_e6514.x, _e6514.y, _e6516.x) * _e5867)) + (vec3<f32>(_e6516.y, _e6518.x, _e6518.y) * _e5868)) + (vec3<f32>(_e6520.x, _e6520.y, _e6522.x) * _e5870)) + (vec3<f32>(_e6522.y, _e6524.x, _e6524.y) * _e5872)) + (vec3<f32>(_e6526.x, _e6526.y, _e6528.x) * _e5876)) + (vec3<f32>(_e6528.y, _e6530.x, _e6530.y) * _e5877)) + (vec3<f32>(_e6532.x, _e6532.y, unpack2x16float(_e6506.y).x) * _e5881)) * _e6492);
                        let _e6595 = min((_e5863 + vec3<i32>(1i, 0i, 1i)), _e5882);
                        let _e6604 = (_e5833 + ((_e6595.x + (_e5859.x * (_e6595.y + (_e5859.y * _e6595.z)))) * 4i));
                        let _e6611 = ((((((vec3<f32>(_e6595) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5822) * _e5796) * 2f) - _e5796) - _e5795);
                        let _e6617 = (dot((_e6611 * inverseSqrt(max(dot(_e6611, _e6611), 0.0000000001f))), _e5837) + 1f);
                        let _e6623 = (_e6604 + 3i);
                        let _e6627 = global_6.member[_e6623][1u];
                        let _e6632 = (((_e6053 * _e5865.z) * ((0.25f * (_e6617 * _e6617)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6627).y > 0.5f)));
                        let _e6635 = global_6.member[_e6604];
                        let _e6639 = global_6.member[(_e6604 + 1i)];
                        let _e6643 = global_6.member[(_e6604 + 2i)];
                        let _e6646 = global_6.member[_e6623];
                        let _e6648 = unpack2x16float(_e6635.x);
                        let _e6650 = unpack2x16float(_e6635.y);
                        let _e6652 = unpack2x16float(_e6635.z);
                        let _e6654 = unpack2x16float(_e6635.w);
                        let _e6656 = unpack2x16float(_e6639.x);
                        let _e6658 = unpack2x16float(_e6639.y);
                        let _e6660 = unpack2x16float(_e6639.z);
                        let _e6662 = unpack2x16float(_e6639.w);
                        let _e6664 = unpack2x16float(_e6643.x);
                        let _e6666 = unpack2x16float(_e6643.y);
                        let _e6668 = unpack2x16float(_e6643.z);
                        let _e6670 = unpack2x16float(_e6643.w);
                        let _e6672 = unpack2x16float(_e6646.x);
                        let _e6728 = ((((((((((vec3<f32>(_e6648.x, _e6648.y, _e6650.x) * 0.282095f) + (vec3<f32>(_e6650.y, _e6652.x, _e6652.y) * _e5866)) + (vec3<f32>(_e6654.x, _e6654.y, _e6656.x) * _e5867)) + (vec3<f32>(_e6656.y, _e6658.x, _e6658.y) * _e5868)) + (vec3<f32>(_e6660.x, _e6660.y, _e6662.x) * _e5870)) + (vec3<f32>(_e6662.y, _e6664.x, _e6664.y) * _e5872)) + (vec3<f32>(_e6666.x, _e6666.y, _e6668.x) * _e5876)) + (vec3<f32>(_e6668.y, _e6670.x, _e6670.y) * _e5877)) + (vec3<f32>(_e6672.x, _e6672.y, unpack2x16float(_e6646.y).x) * _e5881)) * _e6632);
                        let _e6735 = min((_e5863 + vec3<i32>(0i, 1i, 1i)), _e5882);
                        let _e6744 = (_e5833 + ((_e6735.x + (_e5859.x * (_e6735.y + (_e5859.y * _e6735.z)))) * 4i));
                        let _e6751 = ((((((vec3<f32>(_e6735) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5822) * _e5796) * 2f) - _e5796) - _e5795);
                        let _e6757 = (dot((_e6751 * inverseSqrt(max(dot(_e6751, _e6751), 0.0000000001f))), _e5837) + 1f);
                        let _e6763 = (_e6744 + 3i);
                        let _e6767 = global_6.member[_e6763][1u];
                        let _e6772 = (((_e6195 * _e5865.z) * ((0.25f * (_e6757 * _e6757)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6767).y > 0.5f)));
                        let _e6775 = global_6.member[_e6744];
                        let _e6779 = global_6.member[(_e6744 + 1i)];
                        let _e6783 = global_6.member[(_e6744 + 2i)];
                        let _e6786 = global_6.member[_e6763];
                        let _e6788 = unpack2x16float(_e6775.x);
                        let _e6790 = unpack2x16float(_e6775.y);
                        let _e6792 = unpack2x16float(_e6775.z);
                        let _e6794 = unpack2x16float(_e6775.w);
                        let _e6796 = unpack2x16float(_e6779.x);
                        let _e6798 = unpack2x16float(_e6779.y);
                        let _e6800 = unpack2x16float(_e6779.z);
                        let _e6802 = unpack2x16float(_e6779.w);
                        let _e6804 = unpack2x16float(_e6783.x);
                        let _e6806 = unpack2x16float(_e6783.y);
                        let _e6808 = unpack2x16float(_e6783.z);
                        let _e6810 = unpack2x16float(_e6783.w);
                        let _e6812 = unpack2x16float(_e6786.x);
                        let _e6868 = ((((((((((vec3<f32>(_e6788.x, _e6788.y, _e6790.x) * 0.282095f) + (vec3<f32>(_e6790.y, _e6792.x, _e6792.y) * _e5866)) + (vec3<f32>(_e6794.x, _e6794.y, _e6796.x) * _e5867)) + (vec3<f32>(_e6796.y, _e6798.x, _e6798.y) * _e5868)) + (vec3<f32>(_e6800.x, _e6800.y, _e6802.x) * _e5870)) + (vec3<f32>(_e6802.y, _e6804.x, _e6804.y) * _e5872)) + (vec3<f32>(_e6806.x, _e6806.y, _e6808.x) * _e5876)) + (vec3<f32>(_e6808.y, _e6810.x, _e6810.y) * _e5877)) + (vec3<f32>(_e6812.x, _e6812.y, unpack2x16float(_e6786.y).x) * _e5881)) * _e6772);
                        let _e6875 = min((_e5863 + vec3<i32>(1i, 1i, 1i)), _e5882);
                        let _e6884 = (_e5833 + ((_e6875.x + (_e5859.x * (_e6875.y + (_e5859.y * _e6875.z)))) * 4i));
                        let _e6891 = ((((((vec3<f32>(_e6875) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5822) * _e5796) * 2f) - _e5796) - _e5795);
                        let _e6897 = (dot((_e6891 * inverseSqrt(max(dot(_e6891, _e6891), 0.0000000001f))), _e5837) + 1f);
                        let _e6903 = (_e6884 + 3i);
                        let _e6907 = global_6.member[_e6903][1u];
                        let _e6912 = (((_e6336 * _e5865.z) * ((0.25f * (_e6897 * _e6897)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6907).y > 0.5f)));
                        let _e6915 = global_6.member[_e6884];
                        let _e6919 = global_6.member[(_e6884 + 1i)];
                        let _e6923 = global_6.member[(_e6884 + 2i)];
                        let _e6926 = global_6.member[_e6903];
                        let _e6928 = unpack2x16float(_e6915.x);
                        let _e6930 = unpack2x16float(_e6915.y);
                        let _e6932 = unpack2x16float(_e6915.z);
                        let _e6934 = unpack2x16float(_e6915.w);
                        let _e6936 = unpack2x16float(_e6919.x);
                        let _e6938 = unpack2x16float(_e6919.y);
                        let _e6940 = unpack2x16float(_e6919.z);
                        let _e6942 = unpack2x16float(_e6919.w);
                        let _e6944 = unpack2x16float(_e6923.x);
                        let _e6946 = unpack2x16float(_e6923.y);
                        let _e6948 = unpack2x16float(_e6923.z);
                        let _e6950 = unpack2x16float(_e6923.w);
                        let _e6952 = unpack2x16float(_e6926.x);
                        let _e7008 = ((((((((((vec3<f32>(_e6928.x, _e6928.y, _e6930.x) * 0.282095f) + (vec3<f32>(_e6930.y, _e6932.x, _e6932.y) * _e5866)) + (vec3<f32>(_e6934.x, _e6934.y, _e6936.x) * _e5867)) + (vec3<f32>(_e6936.y, _e6938.x, _e6938.y) * _e5868)) + (vec3<f32>(_e6940.x, _e6940.y, _e6942.x) * _e5870)) + (vec3<f32>(_e6942.y, _e6944.x, _e6944.y) * _e5872)) + (vec3<f32>(_e6946.x, _e6946.y, _e6948.x) * _e5876)) + (vec3<f32>(_e6948.y, _e6950.x, _e6950.y) * _e5877)) + (vec3<f32>(_e6952.x, _e6952.y, unpack2x16float(_e6926.y).x) * _e5881)) * _e6912);
                        let _e7013 = (((((((vec4<f32>(_e6023.x, _e6023.y, _e6023.z, _e5927) + vec4<f32>(_e6164.x, _e6164.y, _e6164.z, _e6068)) + vec4<f32>(_e6306.x, _e6306.y, _e6306.z, _e6210)) + vec4<f32>(_e6447.x, _e6447.y, _e6447.z, _e6351)) + vec4<f32>(_e6588.x, _e6588.y, _e6588.z, _e6492)) + vec4<f32>(_e6728.x, _e6728.y, _e6728.z, _e6632)) + vec4<f32>(_e6868.x, _e6868.y, _e6868.z, _e6772)) + vec4<f32>(_e7008.x, _e7008.y, _e7008.z, _e6912));
                        phi_31797_ = _e5758;
                        if (_e7013.w > 0.00001f) {
                            phi_31797_ = mix(_e5758, ((max(_e7013.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7013.w)) * _e5827.z), vec3(_e5815));
                        }
                        let _e7025 = phi_31797_;
                        phi_31796_ = _e7025;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7027 = phi_31796_;
                        phi_30225_ = _e7027;
                        phi_30224_ = (_e5760 + 1i);
                    }
                }
                let _e10728 = local_121;
                phi_30226_ = _e10728;
            } else {
                phi_30226_ = _e5609;
            }
            let _e7030 = phi_30226_;
            phi_30454_ = _e5733;
            if (_e5748 > 0.5f) {
                if _e5376 {
                    let _e7033 = reflect(-(_e2046), _e5303);
                    let _e7035 = global.member_29;
                    let _e7054 = vec2<f32>(((atan2(((_e7035.z * _e7033.x) - (_e7035.w * _e7033.z)), -(((_e7035.w * _e7033.x) + (_e7035.z * _e7033.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e7033.y, -1f, 1f)) * 0.31830987f));
                    let _e7055 = (_e5276 * 5f);
                    let _e7057 = min(i32(_e7055), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7059 = local_9[_e7057];
                    let _e7063 = ((_e7054 * vec2<f32>(_e7059.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7064 = floor(_e7063);
                    let _e7065 = (_e7063 - _e7064);
                    let _e7067 = i32(_e7064.x);
                    let _e7069 = i32(_e7064.y);
                    phi_30249_ = _e7067;
                    if (_e7067 < 0i) {
                        phi_30249_ = (_e7067 + _e7059.z);
                    }
                    let _e7074 = phi_30249_;
                    phi_30250_ = _e7074;
                    if (_e7074 >= _e7059.z) {
                        phi_30250_ = (_e7074 - _e7059.z);
                    }
                    let _e7079 = phi_30250_;
                    let _e7080 = (_e7079 + 1i);
                    let _e7082 = select(_e7080, 0i, (_e7080 == _e7059.z));
                    let _e7086 = min((_e7069 + 1i), (_e7059.w - 1i));
                    let _e7087 = max(_e7069, 0i);
                    let _e7088 = _e7059.xy;
                    let _e7091 = textureLoad(global_11, (_e7088 + vec2<i32>(_e7079, _e7087)), 0i);
                    let _e7095 = textureLoad(global_11, (_e7088 + vec2<i32>(_e7082, _e7087)), 0i);
                    let _e7099 = textureLoad(global_11, (_e7088 + vec2<i32>(_e7079, _e7086)), 0i);
                    let _e7103 = textureLoad(global_11, (_e7088 + vec2<i32>(_e7082, _e7086)), 0i);
                    let _e7106 = vec3(_e7065.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7114 = local_10[(_e7057 + 1i)];
                    let _e7118 = ((_e7054 * vec2<f32>(_e7114.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7119 = floor(_e7118);
                    let _e7120 = (_e7118 - _e7119);
                    let _e7122 = i32(_e7119.x);
                    let _e7124 = i32(_e7119.y);
                    phi_30256_ = _e7122;
                    if (_e7122 < 0i) {
                        phi_30256_ = (_e7122 + _e7114.z);
                    }
                    let _e7129 = phi_30256_;
                    phi_30257_ = _e7129;
                    if (_e7129 >= _e7114.z) {
                        phi_30257_ = (_e7129 - _e7114.z);
                    }
                    let _e7134 = phi_30257_;
                    let _e7135 = (_e7134 + 1i);
                    let _e7137 = select(_e7135, 0i, (_e7135 == _e7114.z));
                    let _e7141 = min((_e7124 + 1i), (_e7114.w - 1i));
                    let _e7142 = max(_e7124, 0i);
                    let _e7143 = _e7114.xy;
                    let _e7146 = textureLoad(global_11, (_e7143 + vec2<i32>(_e7134, _e7142)), 0i);
                    let _e7150 = textureLoad(global_11, (_e7143 + vec2<i32>(_e7137, _e7142)), 0i);
                    let _e7154 = textureLoad(global_11, (_e7143 + vec2<i32>(_e7134, _e7141)), 0i);
                    let _e7158 = textureLoad(global_11, (_e7143 + vec2<i32>(_e7137, _e7141)), 0i);
                    let _e7161 = vec3(_e7120.x);
                    let _e7173 = global.member_29[1u];
                    phi_30263_ = (mix(mix(mix(_e7091.xyz, _e7095.xyz, _e7106), mix(_e7099.xyz, _e7103.xyz, _e7106), vec3(_e7065.y)), mix(mix(_e7146.xyz, _e7150.xyz, _e7161), mix(_e7154.xyz, _e7158.xyz, _e7161), vec3(_e7120.y)), vec3((_e7055 - f32(_e7057)))) * _e7173);
                } else {
                    let _e7178 = global.member_9;
                    let _e7181 = global.member_8;
                    let _e7190 = global.member_8[3u];
                    phi_30263_ = mix((mix(_e7178.xyz, _e7181.xyz, vec3(((reflect(-(_e2046), _e5303).y * 0.5f) + 0.5f))) * _e7190), _e5609, vec3(_e5276));
                }
                let _e7195 = phi_30263_;
                let _e7197 = reflect(-(_e2046), _e5303);
                phi_30345_ = vec3<f32>(0f, 0f, 0f);
                phi_30279_ = 0f;
                phi_30278_ = 0i;
                loop {
                    let _e7200 = phi_30345_;
                    let _e7202 = phi_30279_;
                    let _e7204 = phi_30278_;
                    local_76 = _e7202;
                    local_77 = _e7200;
                    if (_e7204 < i32(_e5748)) {
                        if (_e7202 > 0.999f) {
                            break;
                        }
                        let _e7207 = (_e7204 * 8i);
                        let _e7210 = global_6.member[_e7207];
                        let _e7211 = bitcast<vec4<f32>>(_e7210);
                        let _e7215 = global_6.member[(_e7207 + 1i)];
                        let _e7216 = bitcast<vec4<f32>>(_e7215);
                        let _e7220 = global_6.member[(_e7207 + 2i)];
                        let _e7221 = bitcast<vec4<f32>>(_e7220);
                        let _e7222 = _e7211.xyz;
                        let _e7226 = _e7216.xyz;
                        let _e7230 = _e7221.xyz;
                        let _e7234 = vec3<f32>((dot(_e7222, _e2044) + _e7211.w), (dot(_e7226, _e2044) + _e7216.w), (dot(_e7230, _e2044) + _e7221.w));
                        let _e7238 = global_6.member[(_e7207 + 3i)];
                        let _e7239 = bitcast<vec4<f32>>(_e7238);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7244 = (_e7239.xyz - abs(_e7234));
                                let _e7249 = min(_e7244.x, min(_e7244.y, _e7244.z));
                                if (_e7249 <= 0f) {
                                    phi_30280_ = 0f;
                                    break;
                                }
                                if (_e7239.w <= 0f) {
                                    phi_30280_ = 1f;
                                    break;
                                }
                                let _e7253 = min((_e7249 / _e7239.w), 1f);
                                phi_30280_ = ((_e7253 * _e7253) * (3f - (2f * _e7253)));
                                break;
                            }
                        }
                        let _e7259 = phi_30280_;
                        if (_e7259 <= 0f) {
                            phi_31811_ = _e7200;
                            phi_31810_ = _e7202;
                            continue;
                        }
                        let _e7264 = global_6.member[(_e7207 + 4i)];
                        let _e7265 = bitcast<vec4<f32>>(_e7264);
                        let _e7269 = global_6.member[(_e7207 + 5i)];
                        let _e7270 = bitcast<vec4<f32>>(_e7269);
                        let _e7274 = vec3<f32>(dot(_e7222, _e7197), dot(_e7226, _e7197), dot(_e7230, _e7197));
                        if (_e7265.w > 0.5f) {
                            let _e7277 = _e7265.xyz;
                            let _e7279 = -(_e7277);
                            let _e7280 = clamp(_e7234, _e7279, _e7277);
                            let _e7284 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7274));
                            let _e7288 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7279, _e7277, step(vec3<f32>(0f, 0f, 0f), _e7274)) - _e7280) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7274, _e7284)), _e7284);
                            let _e7297 = ((_e7280 + (_e7274 * max(min(_e7288.x, min(_e7288.y, _e7288.z)), 0f))) - _e7270.xyz);
                            if (dot(_e7297, _e7297) > 0.000000000001f) {
                                phi_30281_ = normalize(_e7297);
                            } else {
                                phi_30281_ = _e7274;
                            }
                            let _e7302 = phi_30281_;
                            phi_30282_ = _e7302;
                        } else {
                            phi_30282_ = _e7274;
                        }
                        let _e7304 = phi_30282_;
                        let _e7309 = global_6.member[(_e7207 + 6i)][0u];
                        let _e7310 = bitcast<i32>(_e7309);
                        let _e7321 = vec2<f32>(((atan2(_e7304.x, -(_e7304.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7304.y, -1f, 1f)) * 0.31830987f));
                        let _e7322 = (_e5276 * 5f);
                        let _e7324 = min(i32(_e7322), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7326 = local_8[_e7324];
                        let _e7328 = (_e7310 + _e7326.x);
                        let _e7332 = ((_e7321 * vec2<f32>(_e7326.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7333 = floor(_e7332);
                        let _e7334 = (_e7332 - _e7333);
                        let _e7336 = i32(_e7333.x);
                        let _e7338 = i32(_e7333.y);
                        phi_30283_ = _e7336;
                        if (_e7336 < 0i) {
                            phi_30283_ = (_e7336 + _e7326.y);
                        }
                        let _e7343 = phi_30283_;
                        phi_30284_ = _e7343;
                        if (_e7343 >= _e7326.y) {
                            phi_30284_ = (_e7343 - _e7326.y);
                        }
                        let _e7348 = phi_30284_;
                        let _e7349 = (_e7348 + 1i);
                        let _e7351 = select(_e7349, 0i, (_e7349 == _e7326.y));
                        let _e7358 = (_e7328 + (max(_e7338, 0i) * _e7326.y));
                        let _e7359 = (_e7358 + _e7348);
                        let _e7364 = global_6.member[(_e7359 >> bitcast<u32>(1i))];
                        if ((_e7359 & 1i) == 0i) {
                            phi_30290_ = _e7364.xy;
                        } else {
                            phi_30290_ = _e7364.zw;
                        }
                        let _e7370 = phi_30290_;
                        let _e7372 = unpack2x16float(_e7370.x);
                        let _e7379 = (_e7358 + _e7351);
                        let _e7384 = global_6.member[(_e7379 >> bitcast<u32>(1i))];
                        if ((_e7379 & 1i) == 0i) {
                            phi_30292_ = _e7384.xy;
                        } else {
                            phi_30292_ = _e7384.zw;
                        }
                        let _e7390 = phi_30292_;
                        let _e7392 = unpack2x16float(_e7390.x);
                        let _e7400 = (_e7328 + (min((_e7338 + 1i), (_e7326.z - 1i)) * _e7326.y));
                        let _e7401 = (_e7400 + _e7348);
                        let _e7406 = global_6.member[(_e7401 >> bitcast<u32>(1i))];
                        if ((_e7401 & 1i) == 0i) {
                            phi_30295_ = _e7406.xy;
                        } else {
                            phi_30295_ = _e7406.zw;
                        }
                        let _e7412 = phi_30295_;
                        let _e7414 = unpack2x16float(_e7412.x);
                        let _e7421 = (_e7400 + _e7351);
                        let _e7426 = global_6.member[(_e7421 >> bitcast<u32>(1i))];
                        if ((_e7421 & 1i) == 0i) {
                            phi_30296_ = _e7426.xy;
                        } else {
                            phi_30296_ = _e7426.zw;
                        }
                        let _e7432 = phi_30296_;
                        let _e7434 = unpack2x16float(_e7432.x);
                        let _e7442 = vec3(_e7334.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7450 = local_7[(_e7324 + 1i)];
                        let _e7452 = (_e7310 + _e7450.x);
                        let _e7456 = ((_e7321 * vec2<f32>(_e7450.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7457 = floor(_e7456);
                        let _e7458 = (_e7456 - _e7457);
                        let _e7460 = i32(_e7457.x);
                        let _e7462 = i32(_e7457.y);
                        phi_30297_ = _e7460;
                        if (_e7460 < 0i) {
                            phi_30297_ = (_e7460 + _e7450.y);
                        }
                        let _e7467 = phi_30297_;
                        phi_30298_ = _e7467;
                        if (_e7467 >= _e7450.y) {
                            phi_30298_ = (_e7467 - _e7450.y);
                        }
                        let _e7472 = phi_30298_;
                        let _e7473 = (_e7472 + 1i);
                        let _e7475 = select(_e7473, 0i, (_e7473 == _e7450.y));
                        let _e7482 = (_e7452 + (max(_e7462, 0i) * _e7450.y));
                        let _e7483 = (_e7482 + _e7472);
                        let _e7488 = global_6.member[(_e7483 >> bitcast<u32>(1i))];
                        if ((_e7483 & 1i) == 0i) {
                            phi_30304_ = _e7488.xy;
                        } else {
                            phi_30304_ = _e7488.zw;
                        }
                        let _e7494 = phi_30304_;
                        let _e7496 = unpack2x16float(_e7494.x);
                        let _e7503 = (_e7482 + _e7475);
                        let _e7508 = global_6.member[(_e7503 >> bitcast<u32>(1i))];
                        if ((_e7503 & 1i) == 0i) {
                            phi_30306_ = _e7508.xy;
                        } else {
                            phi_30306_ = _e7508.zw;
                        }
                        let _e7514 = phi_30306_;
                        let _e7516 = unpack2x16float(_e7514.x);
                        let _e7524 = (_e7452 + (min((_e7462 + 1i), (_e7450.z - 1i)) * _e7450.y));
                        let _e7525 = (_e7524 + _e7472);
                        let _e7530 = global_6.member[(_e7525 >> bitcast<u32>(1i))];
                        if ((_e7525 & 1i) == 0i) {
                            phi_30309_ = _e7530.xy;
                        } else {
                            phi_30309_ = _e7530.zw;
                        }
                        let _e7536 = phi_30309_;
                        let _e7538 = unpack2x16float(_e7536.x);
                        let _e7545 = (_e7524 + _e7475);
                        let _e7550 = global_6.member[(_e7545 >> bitcast<u32>(1i))];
                        if ((_e7545 & 1i) == 0i) {
                            phi_30310_ = _e7550.xy;
                        } else {
                            phi_30310_ = _e7550.zw;
                        }
                        let _e7556 = phi_30310_;
                        let _e7558 = unpack2x16float(_e7556.x);
                        let _e7566 = vec3(_e7458.x);
                        let _e7579 = (_e7259 * (1f - _e7202));
                        phi_31811_ = (_e7200 + ((mix(mix(mix(vec3<f32>(_e7372.x, _e7372.y, unpack2x16float(_e7370.y).x), vec3<f32>(_e7392.x, _e7392.y, unpack2x16float(_e7390.y).x), _e7442), mix(vec3<f32>(_e7414.x, _e7414.y, unpack2x16float(_e7412.y).x), vec3<f32>(_e7434.x, _e7434.y, unpack2x16float(_e7432.y).x), _e7442), vec3(_e7334.y)), mix(mix(vec3<f32>(_e7496.x, _e7496.y, unpack2x16float(_e7494.y).x), vec3<f32>(_e7516.x, _e7516.y, unpack2x16float(_e7514.y).x), _e7566), mix(vec3<f32>(_e7538.x, _e7538.y, unpack2x16float(_e7536.y).x), vec3<f32>(_e7558.x, _e7558.y, unpack2x16float(_e7556.y).x), _e7566), vec3(_e7458.y)), vec3((_e7322 - f32(_e7324)))) * _e7270.w) * _e7579));
                        phi_31810_ = (_e7202 + _e7579);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7584 = phi_31811_;
                        let _e7586 = phi_31810_;
                        phi_30345_ = _e7584;
                        phi_30279_ = _e7586;
                        phi_30278_ = (_e7204 + 1i);
                    }
                }
                let _e7589 = local_76;
                let _e7593 = local_77;
                let _e7594 = (_e7593 + (_e7195 * (1f - _e7589)));
                phi_6836_ = _e2839;
                if _e2839 {
                    let _e7597 = global.member_33[2u];
                    phi_6836_ = (_e7597 > 0.5f);
                }
                let _e7600 = phi_6836_;
                phi_30455_ = _e7594;
                if _e7600 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7603 = global.member_31;
                            let _e7604 = _e7603.xyz;
                            let _e7607 = global.member_33[0u];
                            let _e7612 = global.member_31[3u];
                            let _e7621 = global.member_32[1u];
                            let _e7627 = global.member_32[0u];
                            let _e7630 = (((_e7627 * (1f - smoothstep((_e7607 * 0.5f), _e7607, abs((dot(_e7604, _e2044) - _e7612))))) * smoothstep(0.5f, 0.9f, dot(_e2051, _e7604))) * (1f - smoothstep((_e7621 * 0.5f), _e7621, _e5276)));
                            if (_e7630 <= 0f) {
                                phi_30421_ = _e7594;
                                break;
                            }
                            let _e7637 = global.member_32[3u];
                            let _e7639 = (_e2044 + ((_e2036 - (_e7604 * dot(_e2036, _e7604))) * _e7637));
                            let _e7641 = global.member_30;
                            let _e7646 = (_e7641 * vec4<f32>(_e7639.x, _e7639.y, _e7639.z, 1f));
                            let _e7658 = global.member_32[2u];
                            phi_30420_ = 0f;
                            phi_30419_ = vec3<f32>(0f, 0f, 0f);
                            phi_30418_ = 0i;
                            loop {
                                let _e7661 = phi_30420_;
                                let _e7663 = phi_30419_;
                                let _e7665 = phi_30418_;
                                local_78 = _e7663;
                                local_79 = _e7661;
                                if (_e7665 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7667 = f32(_e7665);
                                    let _e7672 = (_e7667 * 2.3999631f);
                                    let _e7676 = global.member_33[1u];
                                    let _e7681 = ((((vec2<f32>(_e7646.x, -(_e7646.y)) / vec2(_e7646.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e7672) * _e7676), sin(_e7672)) * (sqrt(((_e7667 + 0.5f) * 0.083333336f)) * (_e7658 * _e5276))));
                                    let _e7683 = min(_e7681, (vec2<f32>(1f, 1f) - _e7681));
                                    let _e7687 = smoothstep(0f, 0.04f, min(_e7683.x, _e7683.y));
                                    let _e7689 = textureSampleLevel(global_27, global_12, clamp(_e7681, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e7690 = _e7689.xyz;
                                    phi_30420_ = (_e7661 + (_e7689.w * _e7687));
                                    phi_30419_ = (_e7663 + ((_e7690 / (vec3<f32>(1f, 1f, 1f) - min(_e7690, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e7687));
                                    phi_30418_ = (_e7665 + 1i);
                                }
                            }
                            let _e7701 = local_78;
                            let _e7704 = local_79;
                            phi_30421_ = mix(_e7594, ((_e7701 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e7594 * (1f - (_e7704 * 0.083333336f)))), vec3(_e7630));
                            break;
                        }
                    }
                    let _e7712 = phi_30421_;
                    phi_30455_ = _e7712;
                }
                let _e7714 = phi_30455_;
                phi_30454_ = _e7714;
            }
            let _e7716 = phi_30454_;
            phi_31031_ = (_e5745 + (((_e5740 * (_e7030 - _e5609)) + (_e5738 * (_e7716 - _e5733))) * _e2925));
            phi_30967_ = _e7716;
            phi_30894_ = _e7030;
        }
        let _e7725 = phi_31031_;
        let _e7727 = phi_30967_;
        let _e7729 = phi_30894_;
        switch bitcast<i32>(0u) {
            default: {
                let _e7733 = global.member_35[0u];
                local_99 = _e7733;
                if (_e7733 < 0.5f) {
                    phi_30649_ = 1f;
                    phi_30639_ = vec3<f32>(0f, 1f, 0f);
                    phi_30630_ = vec3<f32>(0f, 0f, 0f);
                    phi_30621_ = 1f;
                    phi_30613_ = vec3<f32>(0f, 0f, 0f);
                    phi_30606_ = vec3<f32>(0f, 0f, 0f);
                    phi_30599_ = vec2<f32>(0f, 0f);
                    phi_30598_ = false;
                    break;
                }
                let _e7735 = i32(_e7733);
                let _e7738 = global.member_35[1u];
                let _e7739 = i32(_e7738);
                let _e7740 = (_e7735 * _e7739);
                let _e7743 = global.member_35[3u];
                let _e7745 = i32((_e7743 + 0.5f));
                let _e7746 = global_3;
                let _e7752 = global.member_35[2u];
                let _e7756 = f32((1i << bitcast<u32>(i32(_e7752))));
                let _e7758 = (vec2<f32>(vec2<i32>(_e7746.xy)) / vec2(_e7756));
                let _e7760 = vec2<i32>(floor(_e7758));
                let _e7762 = (_e7758 - vec2<f32>(_e7760));
                let _e7763 = length(_e2045);
                let _e7766 = fwidth(_e7763);
                phi_30573_ = vec3<f32>(0f, 0f, 0f);
                phi_30568_ = vec3<f32>(0f, 0f, 0f);
                phi_30566_ = vec2<f32>(0f, 0f);
                phi_30564_ = 0f;
                phi_30561_ = vec3<f32>(0f, 0f, 0f);
                phi_30559_ = vec3<f32>(0f, 0f, 0f);
                phi_30558_ = 0f;
                phi_30557_ = 0f;
                phi_30556_ = 0i;
                loop {
                    let _e7771 = phi_30573_;
                    let _e7773 = phi_30568_;
                    let _e7775 = phi_30566_;
                    let _e7777 = phi_30564_;
                    let _e7779 = phi_30561_;
                    let _e7781 = phi_30559_;
                    let _e7783 = phi_30558_;
                    let _e7785 = phi_30557_;
                    let _e7787 = phi_30556_;
                    local_80 = _e7785;
                    local_81 = _e7785;
                    local_82 = _e7783;
                    local_83 = _e7781;
                    local_84 = _e7781;
                    local_85 = _e7781;
                    local_86 = _e7785;
                    local_87 = _e7785;
                    local_88 = _e7785;
                    local_89 = _e7779;
                    local_90 = _e7777;
                    local_91 = _e7785;
                    local_92 = _e7775;
                    local_93 = _e7773;
                    local_94 = _e7775;
                    local_95 = _e7771;
                    local_96 = _e7785;
                    local_97 = _e7785;
                    local_98 = _e7775;
                    if (_e7787 < 4i) {
                        let _e7792 = vec2<i32>((_e7787 & 1i), (_e7787 >> bitcast<u32>(1i)));
                        let _e7797 = min((_e7760 + _e7792), vec2<i32>((_e7735 - 1i), (_e7739 - 1i)));
                        let _e7801 = ((_e7797.y * _e7735) + _e7797.x);
                        let _e7804 = global_5.member[_e7801];
                        if (abs((bitcast<f32>((_e7804 & 4294967040u)) - _e7763)) > (((0.01f * _e7763) + 0.01f) + ((1.5f * _e7766) * _e7756))) {
                            phi_31845_ = _e7771;
                            phi_31843_ = _e7773;
                            phi_31841_ = _e7775;
                            phi_31838_ = _e7777;
                            phi_31835_ = _e7779;
                            phi_31831_ = _e7781;
                            phi_31826_ = _e7783;
                            phi_31821_ = _e7785;
                            continue;
                        }
                        let _e7812 = mix((vec2<f32>(1f, 1f) - _e7762), _e7762, vec2<f32>(_e7792));
                        let _e7816 = max((_e7812.x * _e7812.y), 0.01f);
                        phi_31834_ = _e7781;
                        if ((_e7745 & 1i) != 0i) {
                            let _e7827 = global_5.member[(_e7740 + _e7801)];
                            let _e7828 = unpack2x16snorm(_e7827);
                            let _e7834 = ((1f - abs(_e7828.x)) - abs(_e7828.y));
                            let _e7835 = vec3<f32>(_e7828.x, _e7828.y, _e7834);
                            phi_30578_ = _e7835;
                            if (_e7834 < 0f) {
                                let _e7845 = ((vec2<f32>(1f, 1f) - abs(_e7835.yx)) * vec2<f32>(select(-1f, 1f, (_e7828.x >= 0f)), select(-1f, 1f, (_e7828.y >= 0f))));
                                let _e7850 = vec3<f32>(_e7845.x, _e7835.y, _e7835.z);
                                phi_30578_ = vec3<f32>(_e7850.x, _e7845.y, _e7850.z);
                            }
                            let _e7857 = phi_30578_;
                            phi_31834_ = (_e7781 + (normalize(_e7857) * _e7816));
                        }
                        let _e7862 = phi_31834_;
                        phi_31840_ = _e7777;
                        phi_31837_ = _e7779;
                        if ((_e7745 & 2i) != 0i) {
                            let _e7869 = global_5.member[((2i * _e7740) + _e7801)];
                            let _e7894 = global_5.member[((3i * _e7740) + _e7801)];
                            phi_31840_ = (_e7777 + (_e7816 * bitcast<f32>(_e7894)));
                            phi_31837_ = (_e7779 + ((vec3<f32>(f32((_e7869 & 511u)), f32(((_e7869 >> bitcast<u32>(9i)) & 511u)), f32(((_e7869 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7869 >> bitcast<u32>(27i))) - 24i)))) * _e7816));
                        }
                        let _e7899 = phi_31840_;
                        let _e7901 = phi_31837_;
                        phi_31846_ = _e7771;
                        phi_31844_ = _e7773;
                        phi_31842_ = _e7775;
                        if ((_e7745 & 4i) != 0i) {
                            let _e7908 = global_5.member[((5i * _e7740) + _e7801)];
                            let _e7909 = unpack2x16float(_e7908);
                            let _e7916 = global_5.member[((4i * _e7740) + _e7801)];
                            let _e7943 = global_5.member[((6i * _e7740) + _e7801)];
                            phi_31846_ = (_e7771 + ((vec3<f32>(f32((_e7943 & 511u)), f32(((_e7943 >> bitcast<u32>(9i)) & 511u)), f32(((_e7943 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7943 >> bitcast<u32>(27i))) - 24i)))) * (_e7816 * _e7909.y)));
                            phi_31844_ = (_e7773 + ((vec3<f32>(f32((_e7916 & 511u)), f32(((_e7916 >> bitcast<u32>(9i)) & 511u)), f32(((_e7916 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7916 >> bitcast<u32>(27i))) - 24i)))) * (_e7816 * _e7909.x)));
                            phi_31842_ = (_e7775 + (_e7909 * _e7816));
                        }
                        let _e7967 = phi_31846_;
                        let _e7969 = phi_31844_;
                        let _e7971 = phi_31842_;
                        phi_31845_ = _e7967;
                        phi_31843_ = _e7969;
                        phi_31841_ = _e7971;
                        phi_31838_ = _e7899;
                        phi_31835_ = _e7901;
                        phi_31831_ = _e7862;
                        phi_31826_ = (_e7783 + (_e7816 * f32((_e7804 & 255u))));
                        phi_31821_ = (_e7785 + _e7816);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7973 = phi_31845_;
                        let _e7975 = phi_31843_;
                        let _e7977 = phi_31841_;
                        let _e7979 = phi_31838_;
                        let _e7981 = phi_31835_;
                        let _e7983 = phi_31831_;
                        let _e7985 = phi_31826_;
                        let _e7987 = phi_31821_;
                        phi_30573_ = _e7973;
                        phi_30568_ = _e7975;
                        phi_30566_ = _e7977;
                        phi_30564_ = _e7979;
                        phi_30561_ = _e7981;
                        phi_30559_ = _e7983;
                        phi_30558_ = _e7985;
                        phi_30557_ = _e7987;
                        phi_30556_ = (_e7787 + 1i);
                    }
                }
                let _e7990 = local_80;
                if (_e7990 < 0.0001f) {
                    phi_30649_ = 1f;
                    phi_30639_ = vec3<f32>(0f, 1f, 0f);
                    phi_30630_ = vec3<f32>(0f, 0f, 0f);
                    phi_30621_ = 1f;
                    phi_30613_ = vec3<f32>(0f, 0f, 0f);
                    phi_30606_ = vec3<f32>(0f, 0f, 0f);
                    phi_30599_ = vec2<f32>(0f, 0f);
                    phi_30598_ = false;
                    break;
                }
                let _e7993 = local_81;
                let _e7996 = local_82;
                let _e7999 = local_83;
                let _e8001 = local_84;
                phi_30648_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e7999, _e8001) > 0.00000001f) {
                    let _e8005 = local_85;
                    phi_30648_ = normalize(_e8005);
                }
                let _e8008 = phi_30648_;
                let _e8010 = local_86;
                let _e8012 = local_87;
                let _e8014 = local_88;
                let _e8017 = local_89;
                let _e8020 = local_90;
                let _e8022 = local_91;
                let _e8025 = local_92;
                if (_e8025.x > 0.00001f) {
                    let _e8030 = local_93;
                    phi_30569_ = (_e8030 / vec3(_e8025.x));
                } else {
                    phi_30569_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8033 = phi_30569_;
                let _e8035 = local_94;
                if (_e8035.y > 0.00001f) {
                    let _e8040 = local_95;
                    phi_30574_ = (_e8040 / vec3(_e8035.y));
                } else {
                    phi_30574_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8043 = phi_30574_;
                let _e8045 = local_96;
                let _e8047 = local_97;
                let _e8050 = local_98;
                phi_30649_ = (_e7996 / (255f * _e7993));
                phi_30639_ = _e8008;
                phi_30630_ = (_e8017 / vec3<f32>(_e8010, _e8012, _e8014));
                phi_30621_ = (_e8020 / _e8022);
                phi_30613_ = _e8033;
                phi_30606_ = _e8043;
                phi_30599_ = (_e8050 / vec2<f32>(_e8045, _e8047));
                phi_30598_ = true;
                break;
            }
        }
        let _e8053 = phi_30649_;
        let _e8055 = phi_30639_;
        let _e8057 = phi_30630_;
        let _e8059 = phi_30621_;
        let _e8061 = phi_30613_;
        let _e8063 = phi_30606_;
        let _e8065 = phi_30599_;
        let _e8067 = phi_30598_;
        phi_31234_ = _e7725;
        if _e8067 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8069 = (_e2009 <= 0f);
                    phi_21829_ = _e8069;
                    if !(_e8069) {
                        phi_21829_ = (dot(_e2007, _e2007) < 0.000001f);
                    }
                    let _e8074 = phi_21829_;
                    phi_21836_ = _e8074;
                    if !(_e8074) {
                        let _e8078 = global.member_35[3u];
                        phi_21836_ = ((i32((_e8078 + 0.5f)) & 4i) == 0i);
                    }
                    let _e8084 = phi_21836_;
                    if _e8084 {
                        phi_30887_ = _e8061;
                        phi_30886_ = _e8065;
                        break;
                    }
                    let _e8086 = local_99;
                    let _e8087 = i32(_e8086);
                    let _e8090 = global.member_35[1u];
                    let _e8091 = i32(_e8090);
                    let _e8092 = (_e8087 * _e8091);
                    let _e8093 = global_3;
                    let _e8099 = global.member_35[2u];
                    let _e8118 = clamp(vec2<i32>(floor((((vec2<f32>(vec2<i32>(_e8093.xy)) / vec2(f32((1i << bitcast<u32>(i32(_e8099)))))) + (vec2<f32>(_e2007.x, -(_e2007.y)) * 10f)) + vec2<f32>(0.5f, 0.5f)))), vec2<i32>(0i, 0i), vec2<i32>((_e8087 - 1i), (_e8091 - 1i)));
                    let _e8122 = ((_e8118.y * _e8087) + _e8118.x);
                    let _e8123 = length(_e2045);
                    let _e8128 = global_5.member[_e8122];
                    if (abs((bitcast<f32>((_e8128 & 4294967040u)) - _e8123)) > ((0.03f * _e8123) + 0.05f)) {
                        phi_30887_ = _e8061;
                        phi_30886_ = _e8065;
                        break;
                    }
                    let _e8138 = global_5.member[((5i * _e8092) + _e8122)];
                    if (unpack2x16float(_e8138).x <= 0.01f) {
                        phi_30887_ = _e8061;
                        phi_30886_ = _e8065;
                        break;
                    }
                    let _e8146 = global_5.member[((4i * _e8092) + _e8122)];
                    phi_30887_ = (vec3<f32>(f32((_e8146 & 511u)), f32(((_e8146 >> bitcast<u32>(9i)) & 511u)), f32(((_e8146 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e8146 >> bitcast<u32>(27i))) - 24i))));
                    phi_30886_ = vec2<f32>(unpack2x16float(_e8138).x, _e8065.y);
                    break;
                }
            }
            let _e8169 = phi_30887_;
            let _e8171 = phi_30886_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e8175 = global.member_35[3u];
                    let _e8177 = i32((_e8175 + 0.5f));
                    let _e8179 = ((_e8177 & 1i) != 0i);
                    local_100 = _e8179;
                    local_101 = _e8177;
                    if _e8179 {
                        phi_30904_ = max(vec3(_e8053), (((((((_e5283 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e8053) + ((_e5283 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e8053) + ((_e5283 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e8053));
                    } else {
                        phi_30904_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e8194 = phi_30904_;
                    let _e8195 = (_e7729 * _e8194);
                    if ((_e8177 & 2i) == 0i) {
                        phi_30905_ = _e8195;
                        break;
                    }
                    let _e8202 = global.member_36[1u];
                    phi_30905_ = mix(_e8195, (_e8057 + (_e8195 * _e8059)), vec3(_e8202));
                    break;
                }
            }
            let _e8206 = phi_30905_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e8211 = local_100;
                    phi_30997_ = _e7727;
                    if _e8211 {
                        let _e8214 = sqrt(clamp((1f - _e8053), 0f, 1f));
                        phi_30997_ = (_e7727 * smoothstep(((_e8214 - 0.2f) - _e5276), _e8214, dot(_e8055, reflect(-(_e2046), _e5303))));
                    }
                    let _e8221 = phi_30997_;
                    let _e8223 = local_101;
                    if ((_e8223 & 4i) == 0i) {
                        phi_30998_ = _e8221;
                        break;
                    }
                    let _e8228 = global.member_36[3u];
                    let _e8229 = max(_e8228, 0.01f);
                    let _e8232 = clamp((_e5276 / (0.5f * _e8229)), 0f, 1f);
                    let _e8244 = global.member_36[2u];
                    phi_30998_ = mix(_e8221, mix(_e8169, _e8063, vec3(_e8232)), vec3(clamp(((mix(_e8171.x, _e8171.y, _e8232) * (1f - smoothstep((0.6f * _e8229), _e8229, _e5276))) * _e8244), 0f, 1f)));
                    break;
                }
            }
            let _e8250 = phi_30998_;
            phi_31234_ = (_e7725 + (((_e5740 * (_e8206 - _e7729)) + (_e5738 * (_e8250 - _e7727))) * _e2925));
        }
        let _e8259 = phi_31234_;
        let _e8262 = global.member_13[3u];
        phi_31457_ = _e8259;
        if (_e8262 > 0.5f) {
            let _e8265 = global.member_11;
            let _e8270 = global.member_11[3u];
            let _e8272 = global_3;
            let _e8273 = _e8272.xy;
            let _e8275 = global.member_12;
            let _e8280 = global.member_13;
            let _e8283 = clamp(floor((_e8273 * _e8275.xy)), vec2<f32>(0f, 0f), (_e8280.xy - vec2<f32>(1f, 1f)));
            let _e8288 = global.member_12[2u];
            let _e8292 = global.member_12[3u];
            let _e8297 = global.member_13[2u];
            let _e8302 = global.member_13[1u];
            let _e8308 = global.member_13[0u];
            let _e8312 = u32(((((clamp(floor(((log2(max((dot(_e8265.xyz, _e2044) + _e8270), 0.000001f)) * _e8288) + _e8292)), 0f, (_e8297 - 1f)) * _e8302) + _e8283.y) * _e8308) + _e8283.x));
            let _e8319 = global_25.member[(_e8312 >> bitcast<u32>(2i))][(_e8312 & 3u)];
            let _e8320 = (_e8319 & 65535u);
            phi_31233_ = _e8259;
            phi_31041_ = _e8320;
            loop {
                let _e8324 = phi_31233_;
                let _e8326 = phi_31041_;
                local_125 = _e8324;
                if (_e8326 < (_e8320 + (_e8319 >> bitcast<u32>(16i)))) {
                    let _e8329 = (_e8326 / 3u);
                    let _e8336 = global_26.member[(_e8329 >> bitcast<u32>(2i))][(_e8329 & 3u)];
                    let _e8342 = ((_e8336 >> bitcast<u32>(((_e8326 - (_e8329 * 3u)) * 10u))) & 1023u);
                    let _e8345 = global_22.member[_e8342];
                    let _e8347 = (_e8345.xyz - _e2044);
                    let _e8348 = dot(_e8347, _e8347);
                    let _e8350 = (_e8348 * _e8345.w);
                    let _e8353 = clamp((1f - (_e8350 * _e8350)), 0f, 1f);
                    let _e8356 = (_e8347 * inverseSqrt(max(_e8348, 0.00000001f)));
                    let _e8359 = global_23.member[_e8342];
                    let _e8362 = global_24.member[_e8342];
                    let _e8370 = clamp(((dot(-(_e8356), _e8362.xyz) * _e8359.w) + _e8362.w), 0f, 1f);
                    let _e8377 = (_e8359.xyz * ((((_e8353 * _e8353) * _e8370) * _e8370) / max(_e8348, 0.0001f)));
                    phi_31231_ = _e8377;
                    if _e2054 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e8381 = global.member_21[2u];
                                let _e8382 = u32(_e8381);
                                if (_e8342 < _e8382) {
                                    let _e8386 = global.member_26[_e8342];
                                    let _e8389 = global.member_15[_e8342];
                                    let _e8398 = (_e8386.z * max((_e8389 * vec4<f32>(_e2044.x, _e2044.y, _e2044.z, 1f)).w, 0f));
                                    let _e8401 = global.member_25[0u];
                                    let _e8407 = global.member_25[1u];
                                    let _e8410 = ((_e2044 + (_e2051 * (_e8398 * _e8401))) + (_e8356 * (_e8398 * _e8407)));
                                    let _e8415 = (_e8389 * vec4<f32>(_e8410.x, _e8410.y, _e8410.z, 1f));
                                    if (_e8415.w <= 0f) {
                                        phi_31078_ = 1f;
                                        break;
                                    }
                                    let _e8420 = (_e8415.xyz / vec3(_e8415.w));
                                    let _e8422 = (_e8420.x < 0f);
                                    phi_22384_ = _e8422;
                                    if !(_e8422) {
                                        phi_22384_ = (_e8420.x > 1f);
                                    }
                                    let _e8426 = phi_22384_;
                                    phi_22391_ = _e8426;
                                    if !(_e8426) {
                                        phi_22391_ = (_e8420.y < 0f);
                                    }
                                    let _e8431 = phi_22391_;
                                    phi_22398_ = _e8431;
                                    if !(_e8431) {
                                        phi_22398_ = (_e8420.y > 1f);
                                    }
                                    let _e8436 = phi_22398_;
                                    phi_22405_ = _e8436;
                                    if !(_e8436) {
                                        phi_22405_ = (_e8420.z > 1f);
                                    }
                                    let _e8441 = phi_22405_;
                                    if _e8441 {
                                        phi_31078_ = 1f;
                                        break;
                                    }
                                    let _e8444 = _e8386.xy;
                                    let _e8446 = global.member_23;
                                    let _e8447 = _e8446.zw;
                                    let _e8450 = global.member_25[3u];
                                    let _e8452 = (_e8444 + (_e8420.xy * _e8447));
                                    let _e8454 = global.member_22;
                                    let _e8455 = _e8454.xy;
                                    let _e8456 = (_e8455 * 0.5f);
                                    let _e8457 = (_e8444 + _e8456);
                                    let _e8459 = ((_e8444 + _e8447) - _e8456);
                                    let _e8464 = vec4<f32>(_e8457.x, _e8457.y, _e8459.x, _e8459.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8468 = global.member_25[2u];
                                            let _e8469 = i32(_e8468);
                                            if (_e8469 > 0i) {
                                                let _e8474 = global.member_10[3u];
                                                let _e8482 = (fract((52.982918f * fract(dot((_e8273 + vec2((5.588238f * _e8474))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_31077_ = vec2<f32>(cos(_e8482), sin(_e8482));
                                                phi_31075_ = 0f;
                                                phi_31074_ = 0f;
                                                phi_31073_ = 0i;
                                                loop {
                                                    let _e8489 = phi_31077_;
                                                    let _e8491 = phi_31075_;
                                                    let _e8493 = phi_31074_;
                                                    let _e8495 = phi_31073_;
                                                    local_102 = _e8493;
                                                    local_103 = _e8491;
                                                    if (_e8495 < _e8469) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8499 = ((f32(_e8495) + 0.5f) * (1f / f32(_e8469)));
                                                        let _e8503 = (1f - (0.5f * _e8499));
                                                        let _e8508 = clamp((_e8452 + ((_e8489 * sqrt(_e8499)) * (_e8455 * _e8450))), _e8464.xy, _e8464.zw);
                                                        let _e8513 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8508.x, _e8508.y, _e8420.z).xy, _e8420.z);
                                                        phi_31077_ = vec2<f32>(((_e8489.x * -0.7373688f) - (_e8489.y * 0.6754903f)), ((_e8489.x * 0.6754903f) + (_e8489.y * -0.7373688f)));
                                                        phi_31075_ = (_e8491 + _e8503);
                                                        phi_31074_ = (_e8493 + (_e8503 * _e8513));
                                                        phi_31073_ = (_e8495 + 1i);
                                                    }
                                                }
                                                let _e8528 = local_102;
                                                let _e8530 = local_103;
                                                phi_31076_ = (_e8528 / _e8530);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e8535 = global.member_22[2u];
                                                    let _e8536 = i32(_e8535);
                                                    if (_e8536 <= 0i) {
                                                        let _e8540 = clamp(_e8452, _e8464.xy, _e8464.zw);
                                                        let _e8545 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8540.x, _e8540.y, _e8420.z).xy, _e8420.z);
                                                        phi_31072_ = _e8545;
                                                        break;
                                                    }
                                                    let _e8547 = ((_e8452 / _e8455) + vec2<f32>(0.5f, 0.5f));
                                                    let _e8548 = floor(_e8547);
                                                    let _e8549 = (_e8547 - _e8548);
                                                    let _e8551 = (_e8536 == 1i);
                                                    if _e8551 {
                                                        let _e8552 = (_e8549 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e8552);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e8552);
                                                        let _e8558 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e8549) / _e8558) - vec2<f32>(1f, 1f));
                                                        let _e8562 = local_3[1i];
                                                        local_4[1i] = ((_e8549 / _e8562) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e8566 = (_e8549 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e8566);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e8566);
                                                        let _e8574 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e8549 * 2f)) / _e8574) - vec2<f32>(2f, 2f));
                                                        let _e8579 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e8549) / _e8579);
                                                        let _e8582 = local_3[2i];
                                                        local_4[2i] = ((_e8549 / _e8582) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e8587 = select(3i, 2i, _e8551);
                                                    phi_31065_ = 0f;
                                                    phi_31062_ = 0i;
                                                    loop {
                                                        let _e8589 = phi_31065_;
                                                        let _e8591 = phi_31062_;
                                                        local_104 = _e8589;
                                                        if (_e8591 < _e8587) {
                                                            phi_31071_ = _e8589;
                                                            phi_31068_ = 0i;
                                                            loop {
                                                                let _e8594 = phi_31071_;
                                                                let _e8596 = phi_31068_;
                                                                local_123 = _e8594;
                                                                if (_e8596 < _e8587) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8600 = local_4[_e8596][0u];
                                                                    let _e8603 = local_4[_e8591][1u];
                                                                    let _e8609 = clamp((_e8455 * ((_e8548 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8600, _e8603))), _e8464.xy, _e8464.zw);
                                                                    let _e8612 = local_3[_e8596][0u];
                                                                    let _e8615 = local_3[_e8591][1u];
                                                                    let _e8621 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8609.x, _e8609.y, _e8420.z).xy, _e8420.z);
                                                                    phi_31071_ = (_e8594 + ((_e8612 * _e8615) * _e8621));
                                                                    phi_31068_ = (_e8596 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10850 = local_123;
                                                            phi_31065_ = _e10850;
                                                            phi_31062_ = (_e8591 + 1i);
                                                        }
                                                    }
                                                    let _e8627 = local_104;
                                                    phi_31072_ = (_e8627 * select(0.0069444445f, 0.0625f, _e8551));
                                                    break;
                                                }
                                            }
                                            let _e8630 = phi_31072_;
                                            phi_31076_ = _e8630;
                                            break;
                                        }
                                    }
                                    let _e8632 = phi_31076_;
                                    phi_31078_ = _e8632;
                                    break;
                                }
                                let _e8633 = (_e8342 - _e8382);
                                let _e8636 = global.member_21[3u];
                                if (_e8633 >= u32(_e8636)) {
                                    phi_31078_ = 1f;
                                    break;
                                }
                                let _e8641 = global.member_27[_e8633];
                                let _e8644 = global.member_28[_e8633];
                                let _e8646 = _e8641.xyz;
                                let _e8649 = (_e8641.w * length((_e2044 - _e8646)));
                                let _e8652 = global.member_25[0u];
                                let _e8658 = global.member_25[1u];
                                let _e8662 = (((_e2044 + (_e2051 * (_e8649 * _e8652))) + (_e8356 * (_e8649 * _e8658))) - _e8646);
                                let _e8663 = abs(_e8662);
                                let _e8666 = (_e8663.x >= _e8663.y);
                                phi_22477_ = _e8666;
                                if _e8666 {
                                    phi_22477_ = (_e8663.x >= _e8663.z);
                                }
                                let _e8670 = phi_22477_;
                                if _e8670 {
                                    phi_31044_ = select(1i, 0i, (_e8662.x > 0f));
                                    phi_31042_ = _e8663.x;
                                } else {
                                    let _e8675 = (_e8663.y >= _e8663.z);
                                    if _e8675 {
                                        phi_31045_ = select(3i, 2i, (_e8662.y > 0f));
                                    } else {
                                        phi_31045_ = select(5i, 4i, (_e8662.z > 0f));
                                    }
                                    let _e8683 = phi_31045_;
                                    phi_31044_ = _e8683;
                                    phi_31042_ = select(_e8663.z, _e8663.y, _e8675);
                                }
                                let _e8686 = phi_31044_;
                                let _e8688 = phi_31042_;
                                if (_e8688 <= 0f) {
                                    phi_31078_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e8691 = local_5[_e8686];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e8694 = local_6[_e8686];
                                let _e8699 = global.member_24[2u];
                                let _e8702 = (vec2<f32>(dot(_e8662, _e8691), dot(_e8662, _e8694)) / vec2((_e8688 * _e8699)));
                                let _e8706 = (_e8644.z + (_e8644.w / _e8688));
                                if (_e8706 > 1f) {
                                    phi_31078_ = 1f;
                                    break;
                                }
                                let _e8721 = global.member_24;
                                let _e8722 = _e8721.xy;
                                let _e8724 = (_e8644.xy + (vec2<f32>(f32((_e8686 - (i32(floor((f32(_e8686) / f32(3i)))) * 3i))), f32((_e8686 / 3i))) * _e8722));
                                let _e8734 = global.member_25[3u];
                                let _e8736 = (_e8724 + (vec2<f32>((0.5f + (0.5f * _e8702.x)), (0.5f - (0.5f * _e8702.y))) * _e8722));
                                let _e8738 = global.member_22;
                                let _e8739 = _e8738.xy;
                                let _e8740 = (_e8739 * 0.5f);
                                let _e8741 = (_e8724 + _e8740);
                                let _e8743 = ((_e8724 + _e8722) - _e8740);
                                let _e8748 = vec4<f32>(_e8741.x, _e8741.y, _e8743.x, _e8743.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e8752 = global.member_25[2u];
                                        let _e8753 = i32(_e8752);
                                        if (_e8753 > 0i) {
                                            let _e8758 = global.member_10[3u];
                                            let _e8766 = (fract((52.982918f * fract(dot((_e8273 + vec2((5.588238f * _e8758))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_31061_ = vec2<f32>(cos(_e8766), sin(_e8766));
                                            phi_31059_ = 0f;
                                            phi_31058_ = 0f;
                                            phi_31057_ = 0i;
                                            loop {
                                                let _e8773 = phi_31061_;
                                                let _e8775 = phi_31059_;
                                                let _e8777 = phi_31058_;
                                                let _e8779 = phi_31057_;
                                                local_105 = _e8777;
                                                local_106 = _e8775;
                                                if (_e8779 < _e8753) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8783 = ((f32(_e8779) + 0.5f) * (1f / f32(_e8753)));
                                                    let _e8787 = (1f - (0.5f * _e8783));
                                                    let _e8792 = clamp((_e8736 + ((_e8773 * sqrt(_e8783)) * (_e8739 * _e8734))), _e8748.xy, _e8748.zw);
                                                    let _e8797 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8792.x, _e8792.y, _e8706).xy, _e8706);
                                                    phi_31061_ = vec2<f32>(((_e8773.x * -0.7373688f) - (_e8773.y * 0.6754903f)), ((_e8773.x * 0.6754903f) + (_e8773.y * -0.7373688f)));
                                                    phi_31059_ = (_e8775 + _e8787);
                                                    phi_31058_ = (_e8777 + (_e8787 * _e8797));
                                                    phi_31057_ = (_e8779 + 1i);
                                                }
                                            }
                                            let _e8812 = local_105;
                                            let _e8814 = local_106;
                                            phi_31060_ = (_e8812 / _e8814);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8819 = global.member_22[2u];
                                                let _e8820 = i32(_e8819);
                                                if (_e8820 <= 0i) {
                                                    let _e8824 = clamp(_e8736, _e8748.xy, _e8748.zw);
                                                    let _e8829 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8824.x, _e8824.y, _e8706).xy, _e8706);
                                                    phi_31056_ = _e8829;
                                                    break;
                                                }
                                                let _e8831 = ((_e8736 / _e8739) + vec2<f32>(0.5f, 0.5f));
                                                let _e8832 = floor(_e8831);
                                                let _e8833 = (_e8831 - _e8832);
                                                let _e8835 = (_e8820 == 1i);
                                                if _e8835 {
                                                    let _e8836 = (_e8833 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e8836);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e8836);
                                                    let _e8842 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e8833) / _e8842) - vec2<f32>(1f, 1f));
                                                    let _e8846 = local_1[1i];
                                                    local_2[1i] = ((_e8833 / _e8846) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e8850 = (_e8833 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e8850);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e8850);
                                                    let _e8858 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e8833 * 2f)) / _e8858) - vec2<f32>(2f, 2f));
                                                    let _e8863 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e8833) / _e8863);
                                                    let _e8866 = local_1[2i];
                                                    local_2[2i] = ((_e8833 / _e8866) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8871 = select(3i, 2i, _e8835);
                                                phi_31049_ = 0f;
                                                phi_31046_ = 0i;
                                                loop {
                                                    let _e8873 = phi_31049_;
                                                    let _e8875 = phi_31046_;
                                                    local_107 = _e8873;
                                                    if (_e8875 < _e8871) {
                                                        phi_31055_ = _e8873;
                                                        phi_31052_ = 0i;
                                                        loop {
                                                            let _e8878 = phi_31055_;
                                                            let _e8880 = phi_31052_;
                                                            local_124 = _e8878;
                                                            if (_e8880 < _e8871) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8884 = local_2[_e8880][0u];
                                                                let _e8887 = local_2[_e8875][1u];
                                                                let _e8893 = clamp((_e8739 * ((_e8832 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8884, _e8887))), _e8748.xy, _e8748.zw);
                                                                let _e8896 = local_1[_e8880][0u];
                                                                let _e8899 = local_1[_e8875][1u];
                                                                let _e8905 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8893.x, _e8893.y, _e8706).xy, _e8706);
                                                                phi_31055_ = (_e8878 + ((_e8896 * _e8899) * _e8905));
                                                                phi_31052_ = (_e8880 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10869 = local_124;
                                                        phi_31049_ = _e10869;
                                                        phi_31046_ = (_e8875 + 1i);
                                                    }
                                                }
                                                let _e8911 = local_107;
                                                phi_31056_ = (_e8911 * select(0.0069444445f, 0.0625f, _e8835));
                                                break;
                                            }
                                        }
                                        let _e8914 = phi_31056_;
                                        phi_31060_ = _e8914;
                                        break;
                                    }
                                }
                                let _e8916 = phi_31060_;
                                phi_31078_ = _e8916;
                                break;
                            }
                        }
                        let _e8918 = phi_31078_;
                        phi_31231_ = (_e8377 * _e8918);
                    }
                    let _e8921 = phi_31231_;
                    let _e8923 = normalize((_e8356 + _e2046));
                    let _e8925 = clamp(dot(_e2036, _e8356), 0f, 1f);
                    let _e8927 = clamp(dot(_e2036, _e8923), 0f, 1f);
                    let _e8933 = (_e5285 + (_e5322 * pow((1f - clamp(dot(_e2046, _e8923), 0f, 1f)), 5f)));
                    let _e8936 = (((_e8927 * _e8927) * _e5327) + 1f);
                    local_122 = (_e8324 + (((((vec3<f32>(1f, 1f, 1f) - _e8933) * _e5283) + ((_e8933 * ((_e5325 / ((3.1415927f * _e8936) * _e8936)) * (0.5f / max(((_e8925 * _e5337) + (_e5317 * sqrt((((_e8925 * _e8925) * _e5334) + _e5325)))), 0.00001f)))) * 3.1415927f)) * _e8925) * _e8921));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10836 = local_122;
                    phi_31233_ = _e10836;
                    phi_31041_ = (_e8326 + bitcast<u32>(1i));
                }
            }
            let _e10880 = local_125;
            phi_31457_ = _e10880;
        }
        let _e8961 = phi_31457_;
        phi_31458_ = _e5280;
        phi_31453_ = _e8961;
    }
    let _e8963 = phi_31458_;
    let _e8965 = phi_31453_;
    let _e8968 = global_15.member_1[1u];
    let _e8972 = global_15.member_5;
    let _e8974 = textureSample(global_33, global_12, _e369);
    let _e8977 = global_31;
    let _e8983 = -(length(_e2045));
    let _e8986 = global.member_7[3u];
    let _e8992 = global.member_9[3u];
    phi_31562_ = (1f - exp((_e8983 * _e8986)));
    if (_e8992 != 0f) {
        let _e8996 = (_e8992 * (_e2044 - _e2043).y);
        if (abs(_e8996) < 0.0001f) {
            phi_31559_ = (1f - (0.5f * _e8996));
        } else {
            phi_31559_ = ((1f - exp(min(-(_e8996), 60f))) / _e8996);
        }
        let _e9007 = phi_31559_;
        let _e9011 = global.member_6[1u];
        let _e9014 = global.member_6[3u];
        phi_31562_ = (1f - exp(((_e8983 * (_e8986 * exp(min((-(_e8992) * (_e9011 - _e9014)), 30f)))) * _e9007)));
    }
    let _e9025 = phi_31562_;
    let _e9027 = global.member_7;
    let _e9033 = global.member_34[2u];
    phi_31626_ = mix((mix(_e8965, _e8963, vec3(_e8968)) + ((_e8972.xyz * _e8974.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8977.yzw))), _e9027.xyz, vec3(_e9025));
    if (_e9033 > 0.5f) {
        let _e9037 = global.member_29[0u];
        if (_e9037 > 0.5f) {
            let _e9040 = global.member_29;
            let _e9047 = ((_e9040.z * _e2036.x) - (_e9040.w * _e2036.z));
            let _e9051 = ((_e9040.w * _e2036.x) + (_e9040.z * _e2036.z));
            let _e9055 = (1.092548f * _e9047);
            local = array<f32, 9>(0.282095f, (0.488603f * _e2036.y), (0.488603f * _e9051), (0.488603f * _e9047), (_e9055 * _e2036.y), ((1.092548f * _e2036.y) * _e9051), (0.315392f * (((3f * _e9051) * _e9051) - 1f)), (_e9055 * _e9051), (0.546274f * ((_e9047 * _e9047) - (_e2036.y * _e2036.y))));
            phi_31585_ = vec3<f32>(0f, 0f, 0f);
            phi_31584_ = 0i;
            loop {
                let _e9070 = phi_31585_;
                let _e9072 = phi_31584_;
                local_108 = _e9070;
                if (_e9072 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9076 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e9072, 0i)), 0i);
                    let _e9079 = local[_e9072];
                    phi_31585_ = (_e9070 + (_e9076.xyz * _e9079));
                    phi_31584_ = (_e9072 + 1i);
                }
            }
            let _e9084 = local_108;
            let _e9088 = global.member_29[1u];
            phi_31586_ = (max(_e9084, vec3<f32>(0f, 0f, 0f)) * _e9088);
        } else {
            let _e9091 = global.member_9;
            let _e9094 = global.member_8;
            let _e9103 = global.member_8[3u];
            phi_31586_ = (mix(_e9091.xyz, _e9094.xyz, vec3(((_e2036.y * 0.5f) + 0.5f))) * _e9103);
        }
        let _e9106 = phi_31586_;
        let _e9109 = global.member_34[1u];
        phi_31591_ = _e9106;
        if (_e9109 > 0.5f) {
            let _e9114 = global.member_34[0u];
            phi_31590_ = _e9106;
            phi_31589_ = 0i;
            loop {
                let _e9117 = phi_31590_;
                let _e9119 = phi_31589_;
                local_126 = _e9117;
                if (_e9119 < i32(_e9109)) {
                    let _e9122 = (8i * (i32(_e9114) + _e9119));
                    let _e9126 = global_6.member[(_e9122 + 3i)];
                    let _e9127 = bitcast<vec4<f32>>(_e9126);
                    let _e9130 = global_6.member[_e9122];
                    let _e9131 = bitcast<vec4<f32>>(_e9130);
                    let _e9135 = global_6.member[(_e9122 + 1i)];
                    let _e9136 = bitcast<vec4<f32>>(_e9135);
                    let _e9140 = global_6.member[(_e9122 + 2i)];
                    let _e9141 = bitcast<vec4<f32>>(_e9140);
                    let _e9142 = _e9131.xyz;
                    let _e9146 = _e9136.xyz;
                    let _e9150 = _e9141.xyz;
                    let _e9154 = vec3<f32>((dot(_e9142, _e2044) + _e9131.w), (dot(_e9146, _e2044) + _e9136.w), (dot(_e9150, _e2044) + _e9141.w));
                    let _e9155 = _e9127.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e9159 = (_e9155 - abs(_e9154));
                            let _e9164 = min(_e9159.x, min(_e9159.y, _e9159.z));
                            if (_e9164 <= 0f) {
                                phi_31629_ = 0f;
                                break;
                            }
                            if (_e9127.w <= 0f) {
                                phi_31629_ = 1f;
                                break;
                            }
                            let _e9168 = min((_e9164 / _e9127.w), 1f);
                            phi_31629_ = ((_e9168 * _e9168) * (3f - (2f * _e9168)));
                            break;
                        }
                    }
                    let _e9174 = phi_31629_;
                    if (_e9174 <= 0f) {
                        phi_31898_ = _e9117;
                        continue;
                    }
                    let _e9179 = global_6.member[(_e9122 + 4i)];
                    let _e9181 = bitcast<vec4<f32>>(_e9179).xyz;
                    let _e9185 = global_6.member[(_e9122 + 5i)];
                    let _e9186 = bitcast<vec4<f32>>(_e9185);
                    let _e9191 = global_6.member[(_e9122 + 6i)][0u];
                    let _e9192 = bitcast<i32>(_e9191);
                    let _e9193 = dot(_e9142, _e2036);
                    let _e9194 = dot(_e9146, _e2036);
                    let _e9195 = dot(_e9150, _e2036);
                    let _e9196 = vec3<f32>(_e9193, _e9194, _e9195);
                    let _e9202 = ((_e2044 + (_e2036 * _e9186.x)) + (_e2046 * _e9186.y));
                    let _e9217 = clamp(((((vec3<f32>((dot(_e9142, _e9202) + _e9131.w), (dot(_e9146, _e9202) + _e9136.w), (dot(_e9150, _e9202) + _e9141.w)) + _e9155) / max((_e9155 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e9181) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e9181 - vec3<f32>(1f, 1f, 1f)));
                    let _e9218 = vec3<i32>(_e9181);
                    let _e9222 = min(vec3<i32>(_e9217), max((_e9218 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e9224 = (_e9217 - vec3<f32>(_e9222));
                    let _e9225 = (0.488603f * _e9194);
                    let _e9226 = (0.488603f * _e9195);
                    let _e9227 = (0.488603f * _e9193);
                    let _e9228 = (1.092548f * _e9193);
                    let _e9229 = (_e9228 * _e9194);
                    let _e9231 = ((1.092548f * _e9194) * _e9195);
                    let _e9235 = (0.315392f * (((3f * _e9195) * _e9195) - 1f));
                    let _e9236 = (_e9228 * _e9195);
                    let _e9240 = (0.546274f * ((_e9193 * _e9193) - (_e9194 * _e9194)));
                    let _e9241 = (_e9218 - vec3<i32>(1i, 1i, 1i));
                    let _e9242 = min(_e9222, _e9241);
                    let _e9253 = (_e9192 + ((_e9242.x + (_e9218.x * (_e9242.y + (_e9218.y * _e9242.z)))) * 4i));
                    let _e9254 = (vec3<f32>(1f, 1f, 1f) - _e9224);
                    let _e9261 = ((((((vec3<f32>(_e9242) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9181) * _e9155) * 2f) - _e9155) - _e9154);
                    let _e9267 = (dot((_e9261 * inverseSqrt(max(dot(_e9261, _e9261), 0.0000000001f))), _e9196) + 1f);
                    let _e9270 = (_e9254.x * _e9254.y);
                    let _e9277 = (_e9253 + 3i);
                    let _e9281 = global_6.member[_e9277][1u];
                    let _e9286 = (((_e9270 * _e9254.z) * ((0.25f * (_e9267 * _e9267)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9281).y > 0.5f)));
                    let _e9289 = global_6.member[_e9253];
                    let _e9293 = global_6.member[(_e9253 + 1i)];
                    let _e9297 = global_6.member[(_e9253 + 2i)];
                    let _e9300 = global_6.member[_e9277];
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
                    let _e9382 = ((((((((((vec3<f32>(_e9302.x, _e9302.y, _e9304.x) * 0.282095f) + (vec3<f32>(_e9304.y, _e9306.x, _e9306.y) * _e9225)) + (vec3<f32>(_e9308.x, _e9308.y, _e9310.x) * _e9226)) + (vec3<f32>(_e9310.y, _e9312.x, _e9312.y) * _e9227)) + (vec3<f32>(_e9314.x, _e9314.y, _e9316.x) * _e9229)) + (vec3<f32>(_e9316.y, _e9318.x, _e9318.y) * _e9231)) + (vec3<f32>(_e9320.x, _e9320.y, _e9322.x) * _e9235)) + (vec3<f32>(_e9322.y, _e9324.x, _e9324.y) * _e9236)) + (vec3<f32>(_e9326.x, _e9326.y, unpack2x16float(_e9300.y).x) * _e9240)) * _e9286);
                    let _e9388 = min((_e9222 + vec3<i32>(1i, 0i, 0i)), _e9241);
                    let _e9397 = (_e9192 + ((_e9388.x + (_e9218.x * (_e9388.y + (_e9218.y * _e9388.z)))) * 4i));
                    let _e9404 = ((((((vec3<f32>(_e9388) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9181) * _e9155) * 2f) - _e9155) - _e9154);
                    let _e9410 = (dot((_e9404 * inverseSqrt(max(dot(_e9404, _e9404), 0.0000000001f))), _e9196) + 1f);
                    let _e9412 = (_e9224.x * _e9254.y);
                    let _e9418 = (_e9397 + 3i);
                    let _e9422 = global_6.member[_e9418][1u];
                    let _e9427 = (((_e9412 * _e9254.z) * ((0.25f * (_e9410 * _e9410)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9422).y > 0.5f)));
                    let _e9430 = global_6.member[_e9397];
                    let _e9434 = global_6.member[(_e9397 + 1i)];
                    let _e9438 = global_6.member[(_e9397 + 2i)];
                    let _e9441 = global_6.member[_e9418];
                    let _e9443 = unpack2x16float(_e9430.x);
                    let _e9445 = unpack2x16float(_e9430.y);
                    let _e9447 = unpack2x16float(_e9430.z);
                    let _e9449 = unpack2x16float(_e9430.w);
                    let _e9451 = unpack2x16float(_e9434.x);
                    let _e9453 = unpack2x16float(_e9434.y);
                    let _e9455 = unpack2x16float(_e9434.z);
                    let _e9457 = unpack2x16float(_e9434.w);
                    let _e9459 = unpack2x16float(_e9438.x);
                    let _e9461 = unpack2x16float(_e9438.y);
                    let _e9463 = unpack2x16float(_e9438.z);
                    let _e9465 = unpack2x16float(_e9438.w);
                    let _e9467 = unpack2x16float(_e9441.x);
                    let _e9523 = ((((((((((vec3<f32>(_e9443.x, _e9443.y, _e9445.x) * 0.282095f) + (vec3<f32>(_e9445.y, _e9447.x, _e9447.y) * _e9225)) + (vec3<f32>(_e9449.x, _e9449.y, _e9451.x) * _e9226)) + (vec3<f32>(_e9451.y, _e9453.x, _e9453.y) * _e9227)) + (vec3<f32>(_e9455.x, _e9455.y, _e9457.x) * _e9229)) + (vec3<f32>(_e9457.y, _e9459.x, _e9459.y) * _e9231)) + (vec3<f32>(_e9461.x, _e9461.y, _e9463.x) * _e9235)) + (vec3<f32>(_e9463.y, _e9465.x, _e9465.y) * _e9236)) + (vec3<f32>(_e9467.x, _e9467.y, unpack2x16float(_e9441.y).x) * _e9240)) * _e9427);
                    let _e9530 = min((_e9222 + vec3<i32>(0i, 1i, 0i)), _e9241);
                    let _e9539 = (_e9192 + ((_e9530.x + (_e9218.x * (_e9530.y + (_e9218.y * _e9530.z)))) * 4i));
                    let _e9546 = ((((((vec3<f32>(_e9530) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9181) * _e9155) * 2f) - _e9155) - _e9154);
                    let _e9552 = (dot((_e9546 * inverseSqrt(max(dot(_e9546, _e9546), 0.0000000001f))), _e9196) + 1f);
                    let _e9554 = (_e9254.x * _e9224.y);
                    let _e9560 = (_e9539 + 3i);
                    let _e9564 = global_6.member[_e9560][1u];
                    let _e9569 = (((_e9554 * _e9254.z) * ((0.25f * (_e9552 * _e9552)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9564).y > 0.5f)));
                    let _e9572 = global_6.member[_e9539];
                    let _e9576 = global_6.member[(_e9539 + 1i)];
                    let _e9580 = global_6.member[(_e9539 + 2i)];
                    let _e9583 = global_6.member[_e9560];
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
                    let _e9665 = ((((((((((vec3<f32>(_e9585.x, _e9585.y, _e9587.x) * 0.282095f) + (vec3<f32>(_e9587.y, _e9589.x, _e9589.y) * _e9225)) + (vec3<f32>(_e9591.x, _e9591.y, _e9593.x) * _e9226)) + (vec3<f32>(_e9593.y, _e9595.x, _e9595.y) * _e9227)) + (vec3<f32>(_e9597.x, _e9597.y, _e9599.x) * _e9229)) + (vec3<f32>(_e9599.y, _e9601.x, _e9601.y) * _e9231)) + (vec3<f32>(_e9603.x, _e9603.y, _e9605.x) * _e9235)) + (vec3<f32>(_e9605.y, _e9607.x, _e9607.y) * _e9236)) + (vec3<f32>(_e9609.x, _e9609.y, unpack2x16float(_e9583.y).x) * _e9240)) * _e9569);
                    let _e9672 = min((_e9222 + vec3<i32>(1i, 1i, 0i)), _e9241);
                    let _e9681 = (_e9192 + ((_e9672.x + (_e9218.x * (_e9672.y + (_e9218.y * _e9672.z)))) * 4i));
                    let _e9688 = ((((((vec3<f32>(_e9672) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9181) * _e9155) * 2f) - _e9155) - _e9154);
                    let _e9694 = (dot((_e9688 * inverseSqrt(max(dot(_e9688, _e9688), 0.0000000001f))), _e9196) + 1f);
                    let _e9695 = (_e9224.x * _e9224.y);
                    let _e9701 = (_e9681 + 3i);
                    let _e9705 = global_6.member[_e9701][1u];
                    let _e9710 = (((_e9695 * _e9254.z) * ((0.25f * (_e9694 * _e9694)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9705).y > 0.5f)));
                    let _e9713 = global_6.member[_e9681];
                    let _e9717 = global_6.member[(_e9681 + 1i)];
                    let _e9721 = global_6.member[(_e9681 + 2i)];
                    let _e9724 = global_6.member[_e9701];
                    let _e9726 = unpack2x16float(_e9713.x);
                    let _e9728 = unpack2x16float(_e9713.y);
                    let _e9730 = unpack2x16float(_e9713.z);
                    let _e9732 = unpack2x16float(_e9713.w);
                    let _e9734 = unpack2x16float(_e9717.x);
                    let _e9736 = unpack2x16float(_e9717.y);
                    let _e9738 = unpack2x16float(_e9717.z);
                    let _e9740 = unpack2x16float(_e9717.w);
                    let _e9742 = unpack2x16float(_e9721.x);
                    let _e9744 = unpack2x16float(_e9721.y);
                    let _e9746 = unpack2x16float(_e9721.z);
                    let _e9748 = unpack2x16float(_e9721.w);
                    let _e9750 = unpack2x16float(_e9724.x);
                    let _e9806 = ((((((((((vec3<f32>(_e9726.x, _e9726.y, _e9728.x) * 0.282095f) + (vec3<f32>(_e9728.y, _e9730.x, _e9730.y) * _e9225)) + (vec3<f32>(_e9732.x, _e9732.y, _e9734.x) * _e9226)) + (vec3<f32>(_e9734.y, _e9736.x, _e9736.y) * _e9227)) + (vec3<f32>(_e9738.x, _e9738.y, _e9740.x) * _e9229)) + (vec3<f32>(_e9740.y, _e9742.x, _e9742.y) * _e9231)) + (vec3<f32>(_e9744.x, _e9744.y, _e9746.x) * _e9235)) + (vec3<f32>(_e9746.y, _e9748.x, _e9748.y) * _e9236)) + (vec3<f32>(_e9750.x, _e9750.y, unpack2x16float(_e9724.y).x) * _e9240)) * _e9710);
                    let _e9813 = min((_e9222 + vec3<i32>(0i, 0i, 1i)), _e9241);
                    let _e9822 = (_e9192 + ((_e9813.x + (_e9218.x * (_e9813.y + (_e9218.y * _e9813.z)))) * 4i));
                    let _e9829 = ((((((vec3<f32>(_e9813) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9181) * _e9155) * 2f) - _e9155) - _e9154);
                    let _e9835 = (dot((_e9829 * inverseSqrt(max(dot(_e9829, _e9829), 0.0000000001f))), _e9196) + 1f);
                    let _e9842 = (_e9822 + 3i);
                    let _e9846 = global_6.member[_e9842][1u];
                    let _e9851 = (((_e9270 * _e9224.z) * ((0.25f * (_e9835 * _e9835)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9846).y > 0.5f)));
                    let _e9854 = global_6.member[_e9822];
                    let _e9858 = global_6.member[(_e9822 + 1i)];
                    let _e9862 = global_6.member[(_e9822 + 2i)];
                    let _e9865 = global_6.member[_e9842];
                    let _e9867 = unpack2x16float(_e9854.x);
                    let _e9869 = unpack2x16float(_e9854.y);
                    let _e9871 = unpack2x16float(_e9854.z);
                    let _e9873 = unpack2x16float(_e9854.w);
                    let _e9875 = unpack2x16float(_e9858.x);
                    let _e9877 = unpack2x16float(_e9858.y);
                    let _e9879 = unpack2x16float(_e9858.z);
                    let _e9881 = unpack2x16float(_e9858.w);
                    let _e9883 = unpack2x16float(_e9862.x);
                    let _e9885 = unpack2x16float(_e9862.y);
                    let _e9887 = unpack2x16float(_e9862.z);
                    let _e9889 = unpack2x16float(_e9862.w);
                    let _e9891 = unpack2x16float(_e9865.x);
                    let _e9947 = ((((((((((vec3<f32>(_e9867.x, _e9867.y, _e9869.x) * 0.282095f) + (vec3<f32>(_e9869.y, _e9871.x, _e9871.y) * _e9225)) + (vec3<f32>(_e9873.x, _e9873.y, _e9875.x) * _e9226)) + (vec3<f32>(_e9875.y, _e9877.x, _e9877.y) * _e9227)) + (vec3<f32>(_e9879.x, _e9879.y, _e9881.x) * _e9229)) + (vec3<f32>(_e9881.y, _e9883.x, _e9883.y) * _e9231)) + (vec3<f32>(_e9885.x, _e9885.y, _e9887.x) * _e9235)) + (vec3<f32>(_e9887.y, _e9889.x, _e9889.y) * _e9236)) + (vec3<f32>(_e9891.x, _e9891.y, unpack2x16float(_e9865.y).x) * _e9240)) * _e9851);
                    let _e9954 = min((_e9222 + vec3<i32>(1i, 0i, 1i)), _e9241);
                    let _e9963 = (_e9192 + ((_e9954.x + (_e9218.x * (_e9954.y + (_e9218.y * _e9954.z)))) * 4i));
                    let _e9970 = ((((((vec3<f32>(_e9954) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9181) * _e9155) * 2f) - _e9155) - _e9154);
                    let _e9976 = (dot((_e9970 * inverseSqrt(max(dot(_e9970, _e9970), 0.0000000001f))), _e9196) + 1f);
                    let _e9982 = (_e9963 + 3i);
                    let _e9986 = global_6.member[_e9982][1u];
                    let _e9991 = (((_e9412 * _e9224.z) * ((0.25f * (_e9976 * _e9976)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9986).y > 0.5f)));
                    let _e9994 = global_6.member[_e9963];
                    let _e9998 = global_6.member[(_e9963 + 1i)];
                    let _e10002 = global_6.member[(_e9963 + 2i)];
                    let _e10005 = global_6.member[_e9982];
                    let _e10007 = unpack2x16float(_e9994.x);
                    let _e10009 = unpack2x16float(_e9994.y);
                    let _e10011 = unpack2x16float(_e9994.z);
                    let _e10013 = unpack2x16float(_e9994.w);
                    let _e10015 = unpack2x16float(_e9998.x);
                    let _e10017 = unpack2x16float(_e9998.y);
                    let _e10019 = unpack2x16float(_e9998.z);
                    let _e10021 = unpack2x16float(_e9998.w);
                    let _e10023 = unpack2x16float(_e10002.x);
                    let _e10025 = unpack2x16float(_e10002.y);
                    let _e10027 = unpack2x16float(_e10002.z);
                    let _e10029 = unpack2x16float(_e10002.w);
                    let _e10031 = unpack2x16float(_e10005.x);
                    let _e10087 = ((((((((((vec3<f32>(_e10007.x, _e10007.y, _e10009.x) * 0.282095f) + (vec3<f32>(_e10009.y, _e10011.x, _e10011.y) * _e9225)) + (vec3<f32>(_e10013.x, _e10013.y, _e10015.x) * _e9226)) + (vec3<f32>(_e10015.y, _e10017.x, _e10017.y) * _e9227)) + (vec3<f32>(_e10019.x, _e10019.y, _e10021.x) * _e9229)) + (vec3<f32>(_e10021.y, _e10023.x, _e10023.y) * _e9231)) + (vec3<f32>(_e10025.x, _e10025.y, _e10027.x) * _e9235)) + (vec3<f32>(_e10027.y, _e10029.x, _e10029.y) * _e9236)) + (vec3<f32>(_e10031.x, _e10031.y, unpack2x16float(_e10005.y).x) * _e9240)) * _e9991);
                    let _e10094 = min((_e9222 + vec3<i32>(0i, 1i, 1i)), _e9241);
                    let _e10103 = (_e9192 + ((_e10094.x + (_e9218.x * (_e10094.y + (_e9218.y * _e10094.z)))) * 4i));
                    let _e10110 = ((((((vec3<f32>(_e10094) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9181) * _e9155) * 2f) - _e9155) - _e9154);
                    let _e10116 = (dot((_e10110 * inverseSqrt(max(dot(_e10110, _e10110), 0.0000000001f))), _e9196) + 1f);
                    let _e10122 = (_e10103 + 3i);
                    let _e10126 = global_6.member[_e10122][1u];
                    let _e10131 = (((_e9554 * _e9224.z) * ((0.25f * (_e10116 * _e10116)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10126).y > 0.5f)));
                    let _e10134 = global_6.member[_e10103];
                    let _e10138 = global_6.member[(_e10103 + 1i)];
                    let _e10142 = global_6.member[(_e10103 + 2i)];
                    let _e10145 = global_6.member[_e10122];
                    let _e10147 = unpack2x16float(_e10134.x);
                    let _e10149 = unpack2x16float(_e10134.y);
                    let _e10151 = unpack2x16float(_e10134.z);
                    let _e10153 = unpack2x16float(_e10134.w);
                    let _e10155 = unpack2x16float(_e10138.x);
                    let _e10157 = unpack2x16float(_e10138.y);
                    let _e10159 = unpack2x16float(_e10138.z);
                    let _e10161 = unpack2x16float(_e10138.w);
                    let _e10163 = unpack2x16float(_e10142.x);
                    let _e10165 = unpack2x16float(_e10142.y);
                    let _e10167 = unpack2x16float(_e10142.z);
                    let _e10169 = unpack2x16float(_e10142.w);
                    let _e10171 = unpack2x16float(_e10145.x);
                    let _e10227 = ((((((((((vec3<f32>(_e10147.x, _e10147.y, _e10149.x) * 0.282095f) + (vec3<f32>(_e10149.y, _e10151.x, _e10151.y) * _e9225)) + (vec3<f32>(_e10153.x, _e10153.y, _e10155.x) * _e9226)) + (vec3<f32>(_e10155.y, _e10157.x, _e10157.y) * _e9227)) + (vec3<f32>(_e10159.x, _e10159.y, _e10161.x) * _e9229)) + (vec3<f32>(_e10161.y, _e10163.x, _e10163.y) * _e9231)) + (vec3<f32>(_e10165.x, _e10165.y, _e10167.x) * _e9235)) + (vec3<f32>(_e10167.y, _e10169.x, _e10169.y) * _e9236)) + (vec3<f32>(_e10171.x, _e10171.y, unpack2x16float(_e10145.y).x) * _e9240)) * _e10131);
                    let _e10234 = min((_e9222 + vec3<i32>(1i, 1i, 1i)), _e9241);
                    let _e10243 = (_e9192 + ((_e10234.x + (_e9218.x * (_e10234.y + (_e9218.y * _e10234.z)))) * 4i));
                    let _e10250 = ((((((vec3<f32>(_e10234) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9181) * _e9155) * 2f) - _e9155) - _e9154);
                    let _e10256 = (dot((_e10250 * inverseSqrt(max(dot(_e10250, _e10250), 0.0000000001f))), _e9196) + 1f);
                    let _e10262 = (_e10243 + 3i);
                    let _e10266 = global_6.member[_e10262][1u];
                    let _e10271 = (((_e9695 * _e9224.z) * ((0.25f * (_e10256 * _e10256)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10266).y > 0.5f)));
                    let _e10274 = global_6.member[_e10243];
                    let _e10278 = global_6.member[(_e10243 + 1i)];
                    let _e10282 = global_6.member[(_e10243 + 2i)];
                    let _e10285 = global_6.member[_e10262];
                    let _e10287 = unpack2x16float(_e10274.x);
                    let _e10289 = unpack2x16float(_e10274.y);
                    let _e10291 = unpack2x16float(_e10274.z);
                    let _e10293 = unpack2x16float(_e10274.w);
                    let _e10295 = unpack2x16float(_e10278.x);
                    let _e10297 = unpack2x16float(_e10278.y);
                    let _e10299 = unpack2x16float(_e10278.z);
                    let _e10301 = unpack2x16float(_e10278.w);
                    let _e10303 = unpack2x16float(_e10282.x);
                    let _e10305 = unpack2x16float(_e10282.y);
                    let _e10307 = unpack2x16float(_e10282.z);
                    let _e10309 = unpack2x16float(_e10282.w);
                    let _e10311 = unpack2x16float(_e10285.x);
                    let _e10367 = ((((((((((vec3<f32>(_e10287.x, _e10287.y, _e10289.x) * 0.282095f) + (vec3<f32>(_e10289.y, _e10291.x, _e10291.y) * _e9225)) + (vec3<f32>(_e10293.x, _e10293.y, _e10295.x) * _e9226)) + (vec3<f32>(_e10295.y, _e10297.x, _e10297.y) * _e9227)) + (vec3<f32>(_e10299.x, _e10299.y, _e10301.x) * _e9229)) + (vec3<f32>(_e10301.y, _e10303.x, _e10303.y) * _e9231)) + (vec3<f32>(_e10305.x, _e10305.y, _e10307.x) * _e9235)) + (vec3<f32>(_e10307.y, _e10309.x, _e10309.y) * _e9236)) + (vec3<f32>(_e10311.x, _e10311.y, unpack2x16float(_e10285.y).x) * _e9240)) * _e10271);
                    let _e10372 = (((((((vec4<f32>(_e9382.x, _e9382.y, _e9382.z, _e9286) + vec4<f32>(_e9523.x, _e9523.y, _e9523.z, _e9427)) + vec4<f32>(_e9665.x, _e9665.y, _e9665.z, _e9569)) + vec4<f32>(_e9806.x, _e9806.y, _e9806.z, _e9710)) + vec4<f32>(_e9947.x, _e9947.y, _e9947.z, _e9851)) + vec4<f32>(_e10087.x, _e10087.y, _e10087.z, _e9991)) + vec4<f32>(_e10227.x, _e10227.y, _e10227.z, _e10131)) + vec4<f32>(_e10367.x, _e10367.y, _e10367.z, _e10271));
                    phi_31899_ = _e9117;
                    if (_e10372.w > 0.00001f) {
                        phi_31899_ = mix(_e9117, ((max(_e10372.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e10372.w)) * _e9186.z), vec3(_e9174));
                    }
                    let _e10384 = phi_31899_;
                    phi_31898_ = _e10384;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10386 = phi_31898_;
                    phi_31590_ = _e10386;
                    phi_31589_ = (_e9119 + 1i);
                }
            }
            let _e10896 = local_126;
            phi_31591_ = _e10896;
        }
        let _e10389 = phi_31591_;
        phi_31626_ = (_e10389 * _e2925);
    }
    let _e10392 = phi_31626_;
    let _e10395 = global.member_33[3u];
    phi_31627_ = _e10392;
    if (_e10395 > 0.5f) {
        phi_31627_ = (_e10392 / (vec3<f32>(1f, 1f, 1f) + _e10392));
    }
    let _e10400 = phi_31627_;
    global_34 = vec4<f32>(_e10400.x, _e10400.y, _e10400.z, ((_e537 * _e540) * _e527.w));
    let _e10405 = global_36;
    let _e10406 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e10406.w <= 0f) {
                phi_31628_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_31628_ = (((_e10406.xy / vec2(_e10406.w)) - (_e10405.xy / vec2(_e10405.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e10420 = phi_31628_;
    global_35 = _e10420;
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
