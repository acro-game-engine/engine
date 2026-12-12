// Generated from mesh_skin_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: f9bcba7932d48363
// glsl-fnv1a64: 8bb6ea71ab4562e0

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
    member_35: vec4<f32>,
    member_36: vec4<f32>,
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

struct type_56 {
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
var<uniform> global: type_21;
@group(1) @binding(1) 
var global_1: sampler_comparison;
@group(1) @binding(0) 
var global_2: texture_depth_2d;
var<private> global_3: vec4<f32>;
@group(2) @binding(26) 
var<storage> global_4: type_36;
@group(2) @binding(28) 
var<storage> global_5: type_36;
@group(2) @binding(14) 
var global_6: texture_2d<f32>;
@group(2) @binding(17) 
var global_7: sampler;
@group(2) @binding(15) 
var global_8: texture_2d<f32>;
@group(2) @binding(23) 
var global_9: sampler;
@group(2) @binding(2) 
var<uniform> global_10: type_43;
var<private> global_11: vec3<f32>;
var<private> global_12: vec4<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
var<private> global_16: vec3<f32>;
@group(2) @binding(11) 
var global_17: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_18: type_49;
var<private> global_19: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_20: type_49;
@group(2) @binding(5) 
var<uniform> global_21: type_49;
@group(2) @binding(6) 
var<uniform> global_22: type_53;
@group(2) @binding(7) 
var<uniform> global_23: type_53;
@group(3) @binding(0) 
var<uniform> global_24: type_56;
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
    var local_4: array<vec4<i32>, 6>;
    var local_5: array<vec4<i32>, 6>;
    var local_6: array<f32, 9>;
    var local_7: array<vec2<f32>, 3>;
    var local_8: array<vec2<f32>, 3>;
    var local_9: array<vec2<f32>, 3>;
    var local_10: array<vec2<f32>, 3>;
    var local_11: array<vec3<f32>, 6>;
    var local_12: array<vec3<f32>, 6>;
    var local_13: array<vec2<f32>, 3>;
    var local_14: array<vec2<f32>, 3>;
    var local_15: array<vec2<f32>, 3>;
    var local_16: array<vec2<f32>, 3>;
    var local_17: array<vec3<f32>, 6>;
    var local_18: array<vec3<f32>, 6>;
    var local_19: array<f32, 4>;
    var local_20: array<f32, 4>;
    var local_21: array<vec2<f32>, 3>;
    var local_22: array<vec2<f32>, 3>;
    var local_23: array<vec2<f32>, 3>;
    var local_24: array<vec2<f32>, 3>;
    var local_25: array<vec3<f32>, 6>;
    var local_26: array<vec3<f32>, 6>;
    var local_27: array<vec2<f32>, 3>;
    var local_28: array<vec2<f32>, 3>;
    var local_29: array<vec2<f32>, 3>;
    var local_30: array<vec2<f32>, 3>;
    var local_31: array<f32, 4>;
    var local_32: array<f32, 4>;
    var local_33: array<f32, 9>;
    var local_34: array<vec2<f32>, 3>;
    var local_35: array<vec2<f32>, 3>;
    var local_36: array<vec2<f32>, 3>;
    var local_37: array<vec2<f32>, 3>;
    var local_38: array<vec3<f32>, 6>;
    var local_39: array<vec3<f32>, 6>;
    var local_40: array<f32, 9>;
    var local_41: array<vec2<f32>, 3>;
    var local_42: array<vec2<f32>, 3>;
    var local_43: array<vec2<f32>, 3>;
    var local_44: array<vec2<f32>, 3>;
    var local_45: array<vec3<f32>, 4>;
    var local_46: array<vec3<f32>, 4>;
    var phi_24393_: vec2<f32>;
    var phi_24394_: vec2<f32>;
    var phi_24395_: vec2<f32>;
    var phi_24396_: vec2<f32>;
    var phi_24397_: vec2<f32>;
    var phi_24398_: vec2<f32>;
    var phi_24399_: vec2<f32>;
    var phi_24400_: vec2<f32>;
    var phi_24401_: vec2<f32>;
    var phi_24402_: vec4<f32>;
    var phi_24403_: vec4<f32>;
    var phi_24404_: vec4<f32>;
    var phi_24575_: vec4<f32>;
    var phi_24553_: vec2<f32>;
    var phi_24526_: vec4<f32>;
    var phi_24506_: vec2<f32>;
    var phi_24481_: vec4<f32>;
    var phi_24462_: vec2<f32>;
    var phi_24443_: vec3<f32>;
    var phi_24423_: vec3<f32>;
    var phi_24405_: vec4<f32>;
    var phi_24408_: vec3<f32>;
    var phi_24406_: f32;
    var local_47: vec3<f32>;
    var phi_25443_: vec2<f32>;
    var phi_25369_: f32;
    var phi_24780_: vec3<f32>;
    var phi_24411_: vec3<f32>;
    var phi_24438_: vec3<f32>;
    var phi_25252_: vec4<f32>;
    var phi_24420_: vec3<f32>;
    var phi_24412_: vec3<f32>;
    var phi_24493_: vec2<f32>;
    var phi_24494_: vec3<f32>;
    var phi_24544_: vec3<f32>;
    var phi_24537_: vec2<f32>;
    var phi_24538_: vec3<f32>;
    var phi_24593_: vec3<f32>;
    var phi_24586_: vec2<f32>;
    var phi_24587_: vec3<f32>;
    var phi_24594_: vec3<f32>;
    var phi_24414_: vec2<f32>;
    var phi_24415_: vec3<f32>;
    var phi_24600_: vec3<f32>;
    var phi_24599_: vec3<f32>;
    var phi_24598_: vec3<f32>;
    var phi_24595_: f32;
    var phi_6289_: bool;
    var phi_24710_: vec3<f32>;
    var phi_24601_: i32;
    var phi_8586_: bool;
    var local_48: i32;
    var local_49: i32;
    var phi_24603_: f32;
    var local_50: i32;
    var local_51: i32;
    var phi_8776_: bool;
    var phi_8783_: bool;
    var phi_8790_: bool;
    var local_52: i32;
    var local_53: i32;
    var local_54: i32;
    var local_55: f32;
    var phi_24620_: vec2<f32>;
    var phi_24618_: f32;
    var phi_24617_: f32;
    var phi_24616_: i32;
    var local_56: f32;
    var local_57: f32;
    var phi_24608_: f32;
    var phi_24605_: i32;
    var phi_24614_: f32;
    var phi_24611_: i32;
    var local_58: f32;
    var phi_24615_: f32;
    var phi_24619_: f32;
    var phi_24621_: f32;
    var local_59: i32;
    var local_60: i32;
    var local_61: i32;
    var local_62: bool;
    var phi_24632_: f32;
    var phi_9262_: bool;
    var phi_9269_: bool;
    var phi_9276_: bool;
    var local_63: f32;
    var phi_24650_: vec2<f32>;
    var phi_24648_: f32;
    var phi_24647_: f32;
    var phi_24646_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_24638_: f32;
    var phi_24635_: i32;
    var phi_24644_: f32;
    var phi_24641_: i32;
    var local_66: f32;
    var phi_24645_: f32;
    var phi_24649_: f32;
    var phi_24651_: f32;
    var phi_24677_: f32;
    var phi_24674_: vec3<f32>;
    var phi_24676_: f32;
    var phi_24673_: vec3<f32>;
    var phi_24679_: vec3<f32>;
    var phi_24678_: f32;
    var local_67: f32;
    var local_68: f32;
    var phi_24739_: f32;
    var phi_24738_: f32;
    var phi_24737_: f32;
    var phi_24736_: i32;
    var phi_24746_: f32;
    var phi_24754_: f32;
    var phi_24750_: f32;
    var phi_24745_: f32;
    var phi_24741_: i32;
    var phi_27007_: f32;
    var phi_9765_: bool;
    var phi_9773_: bool;
    var local_69: f32;
    var phi_27011_: f32;
    var phi_27019_: f32;
    var phi_27018_: f32;
    var phi_27016_: f32;
    var phi_27008_: f32;
    var local_70: f32;
    var local_71: f32;
    var local_72: f32;
    var local_73: f32;
    var phi_24740_: f32;
    var phi_24759_: f32;
    var phi_25553_: f32;
    var phi_25552_: f32;
    var phi_25509_: vec3<f32>;
    var phi_25092_: vec4<f32>;
    var phi_25196_: vec4<f32>;
    var phi_25197_: vec4<f32>;
    var phi_25198_: vec4<f32>;
    var phi_25199_: f32;
    var phi_25224_: vec4<f32>;
    var phi_25236_: vec4<f32>;
    var phi_25237_: vec4<f32>;
    var phi_25238_: vec4<f32>;
    var phi_25306_: f32;
    var phi_25567_: f32;
    var phi_26267_: vec3<f32>;
    var phi_26266_: i32;
    var local_74: vec3<f32>;
    var phi_26268_: vec3<f32>;
    var phi_26283_: f32;
    var phi_26280_: vec3<f32>;
    var phi_26277_: f32;
    var phi_26276_: f32;
    var phi_26275_: i32;
    var phi_27151_: f32;
    var phi_27148_: vec3<f32>;
    var phi_27149_: f32;
    var phi_27146_: vec3<f32>;
    var phi_27137_: f32;
    var phi_27132_: f32;
    var local_75: f32;
    var local_76: f32;
    var local_77: f32;
    var local_78: f32;
    var local_79: f32;
    var local_80: f32;
    var local_81: vec3<f32>;
    var local_82: f32;
    var local_83: f32;
    var phi_26368_: f32;
    var phi_26349_: vec3<f32>;
    var phi_26340_: f32;
    var phi_26317_: bool;
    var phi_26388_: vec3<f32>;
    var phi_26389_: vec3<f32>;
    var phi_26417_: vec3<f32>;
    var phi_26418_: vec3<f32>;
    var phi_26414_: u32;
    var phi_10887_: bool;
    var phi_10894_: bool;
    var phi_10901_: bool;
    var phi_10908_: bool;
    var phi_26882_: vec2<f32>;
    var phi_26880_: f32;
    var phi_26879_: f32;
    var phi_26878_: i32;
    var local_84: f32;
    var local_85: f32;
    var phi_26870_: f32;
    var phi_26867_: i32;
    var phi_26876_: f32;
    var phi_26873_: i32;
    var local_86: f32;
    var phi_26877_: f32;
    var phi_26881_: f32;
    var phi_10980_: bool;
    var phi_26850_: i32;
    var phi_26849_: i32;
    var phi_26847_: f32;
    var phi_26866_: vec2<f32>;
    var phi_26864_: f32;
    var phi_26863_: f32;
    var phi_26862_: i32;
    var local_87: f32;
    var local_88: f32;
    var phi_26854_: f32;
    var phi_26851_: i32;
    var phi_26860_: f32;
    var phi_26857_: i32;
    var local_89: f32;
    var phi_26861_: f32;
    var phi_26865_: f32;
    var phi_26883_: f32;
    var phi_26962_: vec3<f32>;
    var phi_26416_: vec3<f32>;
    var phi_25336_: vec4<f32>;
    var phi_25350_: vec4<f32>;
    var phi_25351_: vec4<f32>;
    var phi_25352_: vec4<f32>;
    var phi_25569_: f32;
    var phi_25568_: f32;
    var phi_26168_: vec2<f32>;
    var phi_26169_: vec3<f32>;
    var phi_26170_: vec3<f32>;
    var phi_26171_: vec3<f32>;
    var phi_26175_: vec3<f32>;
    var phi_26174_: vec3<f32>;
    var phi_26173_: vec3<f32>;
    var local_90: vec3<f32>;
    var phi_12092_: bool;
    var local_91: vec3<f32>;
    var local_92: vec3<f32>;
    var local_93: vec3<f32>;
    var phi_26179_: vec2<f32>;
    var phi_26186_: f32;
    var phi_26184_: f32;
    var phi_26180_: vec3<f32>;
    var phi_26189_: vec3<f32>;
    var phi_26188_: i32;
    var local_94: vec3<f32>;
    var phi_26190_: i32;
    var phi_26191_: i32;
    var phi_26197_: i32;
    var phi_26198_: i32;
    var phi_26211_: vec3<f32>;
    var phi_26204_: vec3<f32>;
    var phi_26238_: vec3<f32>;
    var phi_26224_: vec3<f32>;
    var phi_26220_: u32;
    var phi_26237_: vec3<f32>;
    var phi_26223_: vec3<f32>;
    var phi_26221_: vec2<f32>;
    var phi_25570_: vec3<f32>;
    var phi_15979_: bool;
    var phi_25571_: f32;
    var phi_25572_: f32;
    var phi_25573_: i32;
    var phi_25579_: vec3<f32>;
    var phi_25581_: vec3<f32>;
    var phi_25583_: vec3<f32>;
    var phi_25585_: vec3<f32>;
    var phi_25584_: i32;
    var local_95: vec3<f32>;
    var phi_25586_: vec3<f32>;
    var phi_25592_: f32;
    var phi_25593_: vec3<f32>;
    var phi_16108_: bool;
    var phi_16114_: bool;
    var phi_25598_: i32;
    var phi_17799_: bool;
    var local_96: i32;
    var local_97: i32;
    var local_98: i32;
    var phi_17988_: bool;
    var phi_17995_: bool;
    var phi_18002_: bool;
    var local_99: i32;
    var local_100: i32;
    var phi_25600_: f32;
    var local_101: f32;
    var phi_25616_: vec2<f32>;
    var phi_25614_: f32;
    var phi_25613_: f32;
    var phi_25612_: i32;
    var local_102: f32;
    var local_103: f32;
    var phi_25604_: f32;
    var phi_25601_: i32;
    var phi_25610_: f32;
    var phi_25607_: i32;
    var local_104: f32;
    var phi_25611_: f32;
    var phi_25615_: f32;
    var phi_25617_: f32;
    var phi_25620_: vec3<f32>;
    var phi_25619_: vec3<f32>;
    var phi_25618_: i32;
    var local_105: mat4x4<f32>;
    var phi_18517_: bool;
    var phi_18524_: bool;
    var phi_18531_: bool;
    var local_106: i32;
    var local_107: i32;
    var local_108: mat4x4<f32>;
    var local_109: mat4x4<f32>;
    var local_110: mat4x4<f32>;
    var phi_25633_: f32;
    var local_111: f32;
    var phi_25649_: vec2<f32>;
    var phi_25647_: f32;
    var phi_25646_: f32;
    var phi_25645_: i32;
    var local_112: f32;
    var local_113: f32;
    var phi_25637_: f32;
    var phi_25634_: i32;
    var phi_25643_: f32;
    var phi_25640_: i32;
    var local_114: f32;
    var phi_25644_: f32;
    var phi_25648_: f32;
    var phi_25650_: f32;
    var phi_25673_: vec3<f32>;
    var phi_25674_: vec3<f32>;
    var phi_25776_: vec3<f32>;
    var phi_25818_: vec3<f32>;
    var phi_25777_: vec3<f32>;
    var phi_25706_: u32;
    var phi_19276_: bool;
    var phi_19283_: bool;
    var phi_19290_: bool;
    var phi_19297_: bool;
    var phi_25854_: vec2<f32>;
    var phi_25852_: f32;
    var phi_25851_: f32;
    var phi_25850_: i32;
    var local_115: f32;
    var local_116: f32;
    var phi_25842_: f32;
    var phi_25839_: i32;
    var phi_25848_: f32;
    var phi_25845_: i32;
    var local_117: f32;
    var phi_25849_: f32;
    var phi_25853_: f32;
    var phi_19369_: bool;
    var phi_25822_: i32;
    var phi_25821_: i32;
    var phi_25819_: f32;
    var phi_25838_: vec2<f32>;
    var phi_25836_: f32;
    var phi_25835_: f32;
    var phi_25834_: i32;
    var local_118: f32;
    var local_119: f32;
    var phi_25826_: f32;
    var phi_25823_: i32;
    var phi_25832_: f32;
    var phi_25829_: i32;
    var local_120: f32;
    var phi_25833_: f32;
    var phi_25837_: f32;
    var phi_25855_: f32;
    var phi_25856_: f32;
    var phi_25858_: vec3<f32>;
    var phi_25857_: i32;
    var local_121: vec3<f32>;
    var phi_25859_: vec3<f32>;
    var phi_25906_: f32;
    var phi_25907_: vec3<f32>;
    var phi_16226_: bool;
    var phi_20743_: bool;
    var phi_20750_: bool;
    var phi_20757_: bool;
    var phi_20764_: bool;
    var phi_25968_: vec2<f32>;
    var phi_25966_: f32;
    var phi_25965_: f32;
    var phi_25964_: i32;
    var local_122: f32;
    var local_123: f32;
    var phi_25956_: f32;
    var phi_25953_: i32;
    var phi_25962_: f32;
    var phi_25959_: i32;
    var local_124: f32;
    var phi_25963_: f32;
    var phi_25967_: f32;
    var phi_20836_: bool;
    var phi_25936_: i32;
    var phi_25935_: i32;
    var phi_25933_: f32;
    var phi_25952_: vec2<f32>;
    var phi_25950_: f32;
    var phi_25949_: f32;
    var phi_25948_: i32;
    var local_125: f32;
    var local_126: f32;
    var phi_25940_: f32;
    var phi_25937_: i32;
    var phi_25946_: f32;
    var phi_25943_: i32;
    var local_127: f32;
    var phi_25947_: f32;
    var phi_25951_: f32;
    var phi_25969_: f32;
    var phi_25972_: vec3<f32>;
    var phi_25971_: vec3<f32>;
    var phi_25970_: i32;
    var local_128: bool;
    var phi_21806_: bool;
    var phi_21813_: bool;
    var phi_21820_: bool;
    var phi_21827_: bool;
    var phi_26008_: vec2<f32>;
    var phi_26006_: f32;
    var phi_26005_: f32;
    var phi_26004_: i32;
    var local_129: f32;
    var local_130: f32;
    var phi_25996_: f32;
    var phi_25993_: i32;
    var phi_26002_: f32;
    var phi_25999_: i32;
    var local_131: f32;
    var phi_26003_: f32;
    var phi_26007_: f32;
    var local_132: u32;
    var phi_21899_: bool;
    var phi_25976_: i32;
    var phi_25975_: i32;
    var phi_25973_: f32;
    var phi_25992_: vec2<f32>;
    var phi_25990_: f32;
    var phi_25989_: f32;
    var phi_25988_: i32;
    var local_133: f32;
    var local_134: f32;
    var phi_25980_: f32;
    var phi_25977_: i32;
    var phi_25986_: f32;
    var phi_25983_: i32;
    var local_135: f32;
    var phi_25987_: f32;
    var phi_25991_: f32;
    var phi_26009_: f32;
    var phi_26050_: vec3<f32>;
    var phi_26051_: vec3<f32>;
    var phi_27080_: vec3<f32>;
    var phi_25787_: vec3<f32>;
    var phi_25775_: vec3<f32>;
    var phi_25742_: vec3<f32>;
    var phi_25741_: i32;
    var local_136: vec3<f32>;
    var phi_25743_: i32;
    var phi_25744_: i32;
    var phi_25750_: i32;
    var phi_25751_: i32;
    var phi_25764_: vec3<f32>;
    var phi_25757_: vec3<f32>;
    var phi_25765_: vec2<f32>;
    var phi_26595_: vec3<f32>;
    var phi_26419_: vec3<f32>;
    var phi_26577_: vec3<f32>;
    var phi_26415_: vec3<f32>;
    var phi_26570_: f32;
    var phi_26573_: f32;
    var phi_26601_: vec3<f32>;
    var phi_6819_: bool;
    var phi_26602_: f32;
    var phi_26846_: vec2<f32>;
    var local_137: vec2<f32>;
    var local_138: f32;
    var local_139: f32;
    var local_140: f32;
    var local_141: f32;
    var local_142: f32;
    var local_143: f32;
    var local_144: vec3<f32>;
    var local_145: f32;
    var local_146: f32;
    var local_147: vec3<f32>;
    var local_148: vec3<f32>;
    var local_149: vec3<f32>;
    var local_150: f32;
    var local_151: vec3<f32>;
    var local_152: vec3<f32>;
    var local_153: f32;
    var local_154: vec3<f32>;
    var local_155: vec3<f32>;
    var local_156: vec3<f32>;
    var local_157: f32;
    var local_158: f32;
    var local_159: f32;
    var local_160: f32;
    var local_161: vec3<f32>;
    var local_162: vec3<f32>;
    var local_163: f32;
    var local_164: f32;
    var local_165: vec3<f32>;
    var local_166: vec3<f32>;
    var local_167: vec3<f32>;

    let _e420 = global_10.member_2;
    let _e422 = global_26;
    let _e426 = global_10.member_2[2u];
    let _e429 = global_10.member_3;
    let _e434 = global_10.member_3[2u];
    let _e436 = vec2<f32>((dot(_e420.xy, _e422) + _e426), (dot(_e429.xy, _e422) + _e434));
    let _e439 = global_10.member_7[0u];
    let _e440 = (_e439 > 0f);
    if _e440 {
        let _e443 = global_10.member_7[1u];
        let _e444 = global_14;
        let _e445 = global_15;
        let _e446 = global_16;
        let _e449 = global_11;
        let _e452 = normalize((transpose(mat3x3<f32>(_e444, _e445, _e446)) * normalize(_e449)));
        let _e455 = max((abs(_e452) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e456 = (_e455 * _e455);
        let _e464 = (_e456 / vec3(max(((_e456.x + _e456.y) + _e456.z), 0.00000001f)));
        let _e465 = global_13;
        let _e466 = (_e465 * _e439);
        let _e467 = dpdx(_e465);
        let _e468 = (_e467 * _e439);
        let _e469 = dpdy(_e465);
        let _e470 = (_e469 * _e439);
        let _e472 = global_10.member_7;
        let _e473 = _e472.zw;
        let _e476 = ((_e443 > 0.5f) && (_e443 < 1.5f));
        if _e476 {
            phi_24393_ = _e466.yz;
        } else {
            phi_24393_ = vec2<f32>(_e466.z, -(_e466.y));
        }
        let _e483 = phi_24393_;
        let _e484 = (_e483 + _e473);
        let _e485 = (_e443 > 1.5f);
        if _e485 {
            phi_24394_ = _e466.zx;
        } else {
            phi_24394_ = _e466.xz;
        }
        let _e489 = phi_24394_;
        let _e490 = (_e489 + _e473);
        if _e476 {
            phi_24395_ = _e466.yx;
        } else {
            phi_24395_ = vec2<f32>(_e466.x, -(_e466.y));
        }
        let _e497 = phi_24395_;
        let _e498 = (_e497 + _e473);
        if _e476 {
            phi_24396_ = _e468.yz;
        } else {
            phi_24396_ = vec2<f32>(_e468.z, -(_e468.y));
        }
        let _e505 = phi_24396_;
        if _e476 {
            phi_24397_ = _e470.yz;
        } else {
            phi_24397_ = vec2<f32>(_e470.z, -(_e470.y));
        }
        let _e512 = phi_24397_;
        let _e517 = vec4<f32>(_e505.x, _e505.y, _e512.x, _e512.y);
        if _e485 {
            phi_24398_ = _e468.zx;
        } else {
            phi_24398_ = _e468.xz;
        }
        let _e521 = phi_24398_;
        if _e485 {
            phi_24399_ = _e470.zx;
        } else {
            phi_24399_ = _e470.xz;
        }
        let _e525 = phi_24399_;
        let _e530 = vec4<f32>(_e521.x, _e521.y, _e525.x, _e525.y);
        if _e476 {
            phi_24400_ = _e468.yx;
        } else {
            phi_24400_ = vec2<f32>(_e468.x, -(_e468.y));
        }
        let _e537 = phi_24400_;
        if _e476 {
            phi_24401_ = _e470.yx;
        } else {
            phi_24401_ = vec2<f32>(_e470.x, -(_e470.y));
        }
        let _e544 = phi_24401_;
        let _e549 = vec4<f32>(_e537.x, _e537.y, _e544.x, _e544.y);
        phi_24402_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e464.x > 0f) {
            let _e554 = textureSampleGrad(global_27, global_7, _e484, _e517.xy, _e517.zw);
            phi_24402_ = (_e554 * _e464.x);
        }
        let _e557 = phi_24402_;
        phi_24403_ = _e557;
        if (_e464.y > 0f) {
            let _e562 = textureSampleGrad(global_27, global_7, _e490, _e530.xy, _e530.zw);
            phi_24403_ = (_e557 + (_e562 * _e464.y));
        }
        let _e566 = phi_24403_;
        phi_24404_ = _e566;
        if (_e464.z > 0f) {
            let _e571 = textureSampleGrad(global_27, global_7, _e498, _e549.xy, _e549.zw);
            phi_24404_ = (_e566 + (_e571 * _e464.z));
        }
        let _e575 = phi_24404_;
        phi_24575_ = _e549;
        phi_24553_ = _e498;
        phi_24526_ = _e530;
        phi_24506_ = _e490;
        phi_24481_ = _e517;
        phi_24462_ = _e484;
        phi_24443_ = _e464;
        phi_24423_ = _e452;
        phi_24405_ = _e575;
    } else {
        let _e576 = textureSample(global_27, global_7, _e436);
        phi_24575_ = vec4<f32>();
        phi_24553_ = vec2<f32>();
        phi_24526_ = vec4<f32>();
        phi_24506_ = vec2<f32>();
        phi_24481_ = vec4<f32>();
        phi_24462_ = vec2<f32>();
        phi_24443_ = vec3<f32>();
        phi_24423_ = vec3<f32>();
        phi_24405_ = _e576;
    }
    let _e578 = phi_24575_;
    let _e580 = phi_24553_;
    let _e582 = phi_24526_;
    let _e584 = phi_24506_;
    let _e586 = phi_24481_;
    let _e588 = phi_24462_;
    let _e590 = phi_24443_;
    let _e592 = phi_24423_;
    let _e594 = phi_24405_;
    let _e595 = global_28;
    let _e596 = _e595.xyz;
    let _e598 = global_10.member;
    let _e601 = _e594.xyz;
    let _e604 = global_28[3u];
    let _e607 = global_10.member[3u];
    let _e611 = global_29;
    let _e613 = (((_e596 * _e598.xyz) * _e601) * _e611.xyz);
    let _e615 = global_29[3u];
    let _e619 = global_10.member_1[0u];
    phi_24408_ = _e613;
    if (_e619 > 0.5f) {
        let _e621 = global_19;
        let _e624 = floor((_e621.xz * vec2<f32>(0.5f, 0.5f)));
        let _e628 = abs((_e624.x + _e624.y));
        phi_24408_ = (_e613 * select(0.75f, 1f, ((_e628 - (floor((_e628 / 2f)) * 2f)) < 0.5f)));
    }
    let _e637 = phi_24408_;
    let _e640 = global_10.member_3[3u];
    phi_25443_ = vec2<f32>(0f, 0f);
    phi_25369_ = 0f;
    phi_24780_ = _e637;
    if (_e640 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e645 = global_10.member_2[3u];
                let _e647 = vec4<f32>(_e645, _e640, 0f, 0f).xyy;
                let _e649 = floor((_e647 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e651 = (_e647 - (_e649 * 65536f));
                let _e653 = floor((_e651 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e655 = (_e651 - (_e653 * 256f));
                let _e667 = (_e649.y - 128f);
                let _e674 = (floor((_e667 * 0.03125f)) * 0.33333334f);
                let _e678 = global_11;
                let _e679 = normalize(_e678);
                let _e680 = global_12;
                let _e681 = _e680.xyz;
                let _e682 = dot(_e679, _e681);
                let _e688 = ((_e682 / max(length((_e681 - (_e679 * _e682))), 0.000001f)) * 25.5f);
                local_47 = ((vec3<f32>(_e655.x, _e653.x, _e649.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_137 = (vec2<f32>(_e655.y, _e653.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e688) < -2f) {
                    phi_24406_ = 0f;
                    break;
                }
                let _e691 = global_13;
                let _e692 = (_e691 * (4f * exp2(((_e667 - (floor((_e667 / 32f)) * 32f)) * 0.33333334f))));
                let _e693 = floor(_e692);
                let _e694 = (_e692 - _e693);
                let _e698 = ((_e694 * _e694) * (vec3<f32>(3f, 3f, 3f) - (_e694 * 2f)));
                let _e700 = bitcast<vec3<u32>>(vec3<i32>(_e693));
                let _e709 = ((((_e700.x * 1597334677u) ^ (_e700.y * 3812015801u)) ^ (_e700.z * 2798796415u)) * 1597334677u);
                let _e718 = bitcast<vec3<u32>>(vec3<i32>((_e693 + vec3<f32>(1f, 0f, 0f))));
                let _e727 = ((((_e718.x * 1597334677u) ^ (_e718.y * 3812015801u)) ^ (_e718.z * 2798796415u)) * 1597334677u);
                let _e738 = bitcast<vec3<u32>>(vec3<i32>((_e693 + vec3<f32>(0f, 1f, 0f))));
                let _e747 = ((((_e738.x * 1597334677u) ^ (_e738.y * 3812015801u)) ^ (_e738.z * 2798796415u)) * 1597334677u);
                let _e756 = bitcast<vec3<u32>>(vec3<i32>((_e693 + vec3<f32>(1f, 1f, 0f))));
                let _e765 = ((((_e756.x * 1597334677u) ^ (_e756.y * 3812015801u)) ^ (_e756.z * 2798796415u)) * 1597334677u);
                let _e777 = bitcast<vec3<u32>>(vec3<i32>((_e693 + vec3<f32>(0f, 0f, 1f))));
                let _e786 = ((((_e777.x * 1597334677u) ^ (_e777.y * 3812015801u)) ^ (_e777.z * 2798796415u)) * 1597334677u);
                let _e795 = bitcast<vec3<u32>>(vec3<i32>((_e693 + vec3<f32>(1f, 0f, 1f))));
                let _e804 = ((((_e795.x * 1597334677u) ^ (_e795.y * 3812015801u)) ^ (_e795.z * 2798796415u)) * 1597334677u);
                let _e814 = bitcast<vec3<u32>>(vec3<i32>((_e693 + vec3<f32>(0f, 1f, 1f))));
                let _e823 = ((((_e814.x * 1597334677u) ^ (_e814.y * 3812015801u)) ^ (_e814.z * 2798796415u)) * 1597334677u);
                let _e832 = bitcast<vec3<u32>>(vec3<i32>((_e693 + vec3<f32>(1f, 1f, 1f))));
                let _e841 = ((((_e832.x * 1597334677u) ^ (_e832.y * 3812015801u)) ^ (_e832.z * 2798796415u)) * 1597334677u);
                let _e854 = ((_e692 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e855 = floor(_e854);
                let _e856 = (_e854 - _e855);
                let _e860 = ((_e856 * _e856) * (vec3<f32>(3f, 3f, 3f) - (_e856 * 2f)));
                let _e862 = bitcast<vec3<u32>>(vec3<i32>(_e855));
                let _e871 = ((((_e862.x * 1597334677u) ^ (_e862.y * 3812015801u)) ^ (_e862.z * 2798796415u)) * 1597334677u);
                let _e880 = bitcast<vec3<u32>>(vec3<i32>((_e855 + vec3<f32>(1f, 0f, 0f))));
                let _e889 = ((((_e880.x * 1597334677u) ^ (_e880.y * 3812015801u)) ^ (_e880.z * 2798796415u)) * 1597334677u);
                let _e900 = bitcast<vec3<u32>>(vec3<i32>((_e855 + vec3<f32>(0f, 1f, 0f))));
                let _e909 = ((((_e900.x * 1597334677u) ^ (_e900.y * 3812015801u)) ^ (_e900.z * 2798796415u)) * 1597334677u);
                let _e918 = bitcast<vec3<u32>>(vec3<i32>((_e855 + vec3<f32>(1f, 1f, 0f))));
                let _e927 = ((((_e918.x * 1597334677u) ^ (_e918.y * 3812015801u)) ^ (_e918.z * 2798796415u)) * 1597334677u);
                let _e939 = bitcast<vec3<u32>>(vec3<i32>((_e855 + vec3<f32>(0f, 0f, 1f))));
                let _e948 = ((((_e939.x * 1597334677u) ^ (_e939.y * 3812015801u)) ^ (_e939.z * 2798796415u)) * 1597334677u);
                let _e957 = bitcast<vec3<u32>>(vec3<i32>((_e855 + vec3<f32>(1f, 0f, 1f))));
                let _e966 = ((((_e957.x * 1597334677u) ^ (_e957.y * 3812015801u)) ^ (_e957.z * 2798796415u)) * 1597334677u);
                let _e976 = bitcast<vec3<u32>>(vec3<i32>((_e855 + vec3<f32>(0f, 1f, 1f))));
                let _e985 = ((((_e976.x * 1597334677u) ^ (_e976.y * 3812015801u)) ^ (_e976.z * 2798796415u)) * 1597334677u);
                let _e994 = bitcast<vec3<u32>>(vec3<i32>((_e855 + vec3<f32>(1f, 1f, 1f))));
                let _e1003 = ((((_e994.x * 1597334677u) ^ (_e994.y * 3812015801u)) ^ (_e994.z * 2798796415u)) * 1597334677u);
                let _e1016 = mix(0.45f, 0.05f, _e674);
                phi_24406_ = smoothstep(-(_e1016), _e1016, ((_e688 + -24.45f) + ((((mix(mix(mix((f32(((_e709 ^ (_e709 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e727 ^ (_e727 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e698.x), mix((f32(((_e747 ^ (_e747 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e765 ^ (_e765 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e698.x), _e698.y), mix(mix((f32(((_e786 ^ (_e786 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e804 ^ (_e804 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e698.x), mix((f32(((_e823 ^ (_e823 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e841 ^ (_e841 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e698.x), _e698.y), _e698.z) * 0.65f) + (mix(mix(mix((f32(((_e871 ^ (_e871 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e889 ^ (_e889 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e860.x), mix((f32(((_e909 ^ (_e909 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e927 ^ (_e927 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e860.x), _e860.y), mix(mix((f32(((_e948 ^ (_e948 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e966 ^ (_e966 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e860.x), mix((f32(((_e985 ^ (_e985 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1003 ^ (_e1003 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e860.x), _e860.y), _e860.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e674))));
                break;
            }
        }
        let _e1025 = phi_24406_;
        let _e1027 = local_47;
        let _e9144 = local_137;
        phi_25443_ = _e9144;
        phi_25369_ = _e1025;
        phi_24780_ = mix(_e637, ((_e596 * _e1027) * mix(vec3<f32>(1f, 1f, 1f), (_e601 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1025));
    }
    let _e1035 = phi_25443_;
    let _e1037 = phi_25369_;
    let _e1039 = phi_24780_;
    let _e1040 = global_11;
    let _e1041 = normalize(_e1040);
    let _e1044 = global_10.member_6[3u];
    let _e1045 = (_e1044 < -0.5f);
    phi_25252_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_24420_ = _e592;
    phi_24412_ = _e1041;
    if _e1045 {
        let _e1046 = textureSample(global_30, global_7, _e422);
        let _e1047 = global_12;
        let _e1048 = _e1047.xyz;
        let _e1051 = (_e1048 - (_e1041 * dot(_e1041, _e1048)));
        phi_24411_ = _e1041;
        if (dot(_e1051, _e1051) > 0.000000000001f) {
            let _e1054 = normalize(_e1051);
            let _e1057 = global_12[3u];
            phi_24411_ = normalize((((_e1054 * ((_e1046.x * 2f) - 1f)) + ((cross(_e1041, _e1054) * select(1f, -1f, (_e1057 < 0f))) * ((_e1046.y * 2f) - 1f))) + (_e1041 * ((_e1046.z * 2f) - 1f))));
        }
        let _e1077 = phi_24411_;
        phi_24438_ = _e592;
        if _e440 {
            let _e1078 = global_14;
            let _e1079 = global_15;
            let _e1080 = global_16;
            phi_24438_ = normalize((transpose(mat3x3<f32>(_e1078, _e1079, _e1080)) * _e1077));
        }
        let _e1086 = phi_24438_;
        phi_25252_ = _e1046;
        phi_24420_ = _e1086;
        phi_24412_ = _e1077;
    }
    let _e1088 = phi_25252_;
    let _e1090 = phi_24420_;
    let _e1092 = phi_24412_;
    let _e1095 = global_10.member_6[1u];
    let _e1096 = (_e1095 > 0.5f);
    if (_e1096 && _e440) {
        let _e1100 = global_10.member_7[1u];
        let _e1103 = ((_e1100 > 0.5f) && (_e1100 < 1.5f));
        let _e1105 = sign((_e1090 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24544_ = vec3<f32>(0f, 0f, 0f);
        if (_e590.x > 0f) {
            let _e1108 = vec3(_e1103);
            let _e1109 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1108);
            let _e1110 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1108);
            let _e1112 = vec3<f32>(_e1105.x, 0f, 0f);
            let _e1115 = textureSampleGrad(global_17, global_7, _e588, _e586.xy, _e586.zw);
            let _e1118 = global_10.member_6[2u];
            if (_e1118 > 0.5f) {
                if (_e1118 > 1.5f) {
                    phi_24493_ = _e1115.xw;
                } else {
                    phi_24493_ = _e1115.xy;
                }
                let _e1124 = phi_24493_;
                let _e1126 = ((_e1124 * 2f) - vec2<f32>(1f, 1f));
                phi_24494_ = vec3<f32>(_e1126.x, _e1126.y, sqrt(clamp((1f - dot(_e1126, _e1126)), 0f, 1f)));
            } else {
                phi_24494_ = ((_e1115.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1138 = phi_24494_;
            let _e1141 = global_10.member_4[2u];
            let _e1143 = (_e1138.xy * _e1141);
            let _e1148 = vec3<f32>(_e1143.x, _e1138.y, _e1138.z);
            let _e1158 = (vec3<f32>(dot(_e1090, _e1109), dot(_e1090, _e1110), dot(_e1090, _e1112)) + vec3<f32>(0f, 0f, 1f));
            let _e1159 = (vec3<f32>(_e1148.x, _e1143.y, _e1148.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1165 = (((_e1158 * dot(_e1158, _e1159)) / vec3(_e1158.z)) - _e1159);
            phi_24544_ = ((((_e1109 * _e1165.x) + (_e1110 * _e1165.y)) + (_e1112 * _e1165.z)) * _e590.x);
        }
        let _e1176 = phi_24544_;
        phi_24593_ = _e1176;
        if (_e590.y > 0f) {
            let _e1180 = vec3((_e1100 > 1.5f));
            let _e1181 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1180);
            let _e1182 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1180);
            let _e1184 = vec3<f32>(0f, _e1105.y, 0f);
            let _e1187 = textureSampleGrad(global_17, global_7, _e584, _e582.xy, _e582.zw);
            let _e1190 = global_10.member_6[2u];
            if (_e1190 > 0.5f) {
                if (_e1190 > 1.5f) {
                    phi_24537_ = _e1187.xw;
                } else {
                    phi_24537_ = _e1187.xy;
                }
                let _e1196 = phi_24537_;
                let _e1198 = ((_e1196 * 2f) - vec2<f32>(1f, 1f));
                phi_24538_ = vec3<f32>(_e1198.x, _e1198.y, sqrt(clamp((1f - dot(_e1198, _e1198)), 0f, 1f)));
            } else {
                phi_24538_ = ((_e1187.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1210 = phi_24538_;
            let _e1213 = global_10.member_4[2u];
            let _e1215 = (_e1210.xy * _e1213);
            let _e1220 = vec3<f32>(_e1215.x, _e1210.y, _e1210.z);
            let _e1230 = (vec3<f32>(dot(_e1090, _e1181), dot(_e1090, _e1182), dot(_e1090, _e1184)) + vec3<f32>(0f, 0f, 1f));
            let _e1231 = (vec3<f32>(_e1220.x, _e1215.y, _e1220.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1237 = (((_e1230 * dot(_e1230, _e1231)) / vec3(_e1230.z)) - _e1231);
            phi_24593_ = (_e1176 + ((((_e1181 * _e1237.x) + (_e1182 * _e1237.y)) + (_e1184 * _e1237.z)) * _e590.y));
        }
        let _e1249 = phi_24593_;
        phi_24594_ = _e1249;
        if (_e590.z > 0f) {
            let _e1252 = vec3(_e1103);
            let _e1253 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1252);
            let _e1254 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1252);
            let _e1256 = vec3<f32>(0f, 0f, _e1105.z);
            let _e1259 = textureSampleGrad(global_17, global_7, _e580, _e578.xy, _e578.zw);
            let _e1262 = global_10.member_6[2u];
            if (_e1262 > 0.5f) {
                if (_e1262 > 1.5f) {
                    phi_24586_ = _e1259.xw;
                } else {
                    phi_24586_ = _e1259.xy;
                }
                let _e1268 = phi_24586_;
                let _e1270 = ((_e1268 * 2f) - vec2<f32>(1f, 1f));
                phi_24587_ = vec3<f32>(_e1270.x, _e1270.y, sqrt(clamp((1f - dot(_e1270, _e1270)), 0f, 1f)));
            } else {
                phi_24587_ = ((_e1259.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1282 = phi_24587_;
            let _e1285 = global_10.member_4[2u];
            let _e1287 = (_e1282.xy * _e1285);
            let _e1292 = vec3<f32>(_e1287.x, _e1282.y, _e1282.z);
            let _e1302 = (vec3<f32>(dot(_e1090, _e1253), dot(_e1090, _e1254), dot(_e1090, _e1256)) + vec3<f32>(0f, 0f, 1f));
            let _e1303 = (vec3<f32>(_e1292.x, _e1287.y, _e1292.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1309 = (((_e1302 * dot(_e1302, _e1303)) / vec3(_e1302.z)) - _e1303);
            phi_24594_ = (_e1249 + ((((_e1253 * _e1309.x) + (_e1254 * _e1309.y)) + (_e1256 * _e1309.z)) * _e590.z));
        }
        let _e1321 = phi_24594_;
        let _e1322 = global_14;
        let _e1323 = global_15;
        let _e1324 = global_16;
        let _e1327 = cross(_e1322, _e1323);
        phi_24598_ = normalize(((mat3x3<f32>(cross(_e1323, _e1324), cross(_e1324, _e1322), _e1327) * _e1321) * select(1f, -1f, (dot(_e1327, _e1324) < 0f))));
    } else {
        phi_24599_ = _e1092;
        if _e1096 {
            let _e1335 = global_12;
            let _e1336 = _e1335.xyz;
            let _e1339 = (_e1336 - (_e1092 * dot(_e1092, _e1336)));
            phi_24600_ = _e1092;
            if (dot(_e1339, _e1339) > 0.000000000001f) {
                let _e1342 = normalize(_e1339);
                let _e1345 = global_12[3u];
                let _e1349 = textureSample(global_17, global_7, _e436);
                let _e1352 = global_10.member_6[2u];
                if (_e1352 > 0.5f) {
                    if (_e1352 > 1.5f) {
                        phi_24414_ = _e1349.xw;
                    } else {
                        phi_24414_ = _e1349.xy;
                    }
                    let _e1358 = phi_24414_;
                    let _e1360 = ((_e1358 * 2f) - vec2<f32>(1f, 1f));
                    phi_24415_ = vec3<f32>(_e1360.x, _e1360.y, sqrt(clamp((1f - dot(_e1360, _e1360)), 0f, 1f)));
                } else {
                    phi_24415_ = ((_e1349.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1372 = phi_24415_;
                let _e1375 = global_10.member_4[2u];
                let _e1377 = (_e1372.xy * _e1375);
                phi_24600_ = normalize((((_e1342 * _e1377.x) + ((cross(_e1092, _e1342) * select(1f, -1f, (_e1345 < 0f))) * _e1377.y)) + (_e1092 * _e1372.z)));
            }
            let _e1388 = phi_24600_;
            phi_24599_ = _e1388;
        }
        let _e1390 = phi_24599_;
        phi_24598_ = _e1390;
    }
    let _e1392 = phi_24598_;
    let _e1395 = global_10.member_5[3u];
    let _e1396 = (_e1395 > 0.5f);
    if _e1396 {
        let _e1399 = global_10.member_1[2u];
        phi_24595_ = clamp(_e1399, 0f, 1f);
    } else {
        phi_24595_ = 0f;
    }
    let _e1402 = phi_24595_;
    phi_6289_ = _e1396;
    if _e1396 {
        let _e1403 = global_25;
        phi_6289_ = !(_e1403);
    }
    let _e1406 = phi_6289_;
    phi_24710_ = _e1392;
    if (_e1406 && (_e1402 <= 0f)) {
        phi_24710_ = -(_e1392);
    }
    let _e1411 = phi_24710_;
    let _e1413 = global.member_4;
    let _e1415 = normalize(_e1413.xyz);
    let _e1417 = global.member_6;
    let _e1418 = _e1417.xyz;
    let _e1419 = global_19;
    let _e1420 = (_e1418 - _e1419);
    let _e1421 = normalize(_e1420);
    let _e1423 = normalize((_e1415 + _e1421));
    let _e1424 = global_25;
    let _e1426 = (_e1041 * select(-1f, 1f, _e1424));
    let _e1428 = global_31[0u];
    let _e1429 = (_e1428 > 0.5f);
    let _e1432 = global.member_5[3u];
    phi_25552_ = 1f;
    phi_25509_ = _e1039;
    if ((_e1432 > 0.5f) && _e1429) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1438 = global.member_21[0u];
                let _e1439 = i32(_e1438);
                let _e1441 = global.member_20;
                let _e1446 = global.member_20[3u];
                let _e1447 = (dot(_e1441.xyz, _e1419) + _e1446);
                phi_24601_ = 0i;
                local_67 = _e1447;
                local_68 = _e1447;
                local_69 = _e1447;
                loop {
                    let _e1449 = phi_24601_;
                    local_48 = _e1449;
                    local_49 = _e1449;
                    local_50 = _e1449;
                    local_51 = _e1449;
                    local_52 = _e1449;
                    local_53 = _e1449;
                    local_54 = _e1449;
                    local_59 = _e1449;
                    local_60 = _e1449;
                    local_61 = _e1449;
                    let _e1451 = (_e1449 < (_e1439 - 1i));
                    phi_8586_ = _e1451;
                    if _e1451 {
                        let _e1454 = global.member_16[_e1449];
                        phi_8586_ = (_e1447 > _e1454);
                    }
                    let _e1457 = phi_8586_;
                    if _e1457 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24601_ = (_e1449 + 1i);
                    }
                }
                let _e1461 = local_48;
                let _e1463 = global.member_16[_e1461];
                if (_e1447 > _e1463) {
                    phi_24679_ = vec3<f32>(1f, 1f, 1f);
                    phi_24678_ = 1f;
                    break;
                }
                let _e1465 = dot(_e1426, _e1415);
                let _e1469 = sqrt(max((1f - (_e1465 * _e1465)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1473 = global.member_25[2u];
                        let _e1474 = (_e1473 <= 0f);
                        local_55 = _e1473;
                        local_62 = _e1474;
                        local_63 = _e1473;
                        if _e1474 {
                            let _e1477 = global.member_22[2u];
                            phi_24603_ = _e1477;
                            break;
                        }
                        let _e1480 = global.member_14[0i];
                        let _e1483 = local_49;
                        let _e1485 = global.member_14[_e1483];
                        let _e1505 = global.member_25[3u];
                        phi_24603_ = max((_e1505 * (length(vec3<f32>(_e1485[0].x, _e1485[1].x, _e1485[2].x)) / length(vec3<f32>(_e1480[0].x, _e1480[1].x, _e1480[2].x)))), min(_e1505, 1f));
                        break;
                    }
                }
                let _e1510 = phi_24603_;
                let _e1513 = local_50;
                let _e1515 = global.member_18[_e1513];
                let _e1520 = (_e1419 + (_e1426 * (_e1515 * (1f + (_e1510 * _e1469)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1524 = local_51;
                        let _e1526 = global.member_14[_e1524];
                        let _e1531 = (_e1526 * vec4<f32>(_e1520.x, _e1520.y, _e1520.z, 1f));
                        let _e1533 = (_e1531.x < 0f);
                        phi_8776_ = _e1533;
                        if !(_e1533) {
                            phi_8776_ = (_e1531.x > 1f);
                        }
                        let _e1537 = phi_8776_;
                        phi_8783_ = _e1537;
                        if !(_e1537) {
                            phi_8783_ = (_e1531.y < 0f);
                        }
                        let _e1542 = phi_8783_;
                        phi_8790_ = _e1542;
                        if !(_e1542) {
                            phi_8790_ = (_e1531.y > 1f);
                        }
                        let _e1547 = phi_8790_;
                        if _e1547 {
                            phi_24621_ = 1f;
                            break;
                        }
                        let _e1549 = local_52;
                        let _e1553 = local_53;
                        let _e1559 = global.member_23;
                        let _e1560 = _e1559.xy;
                        let _e1561 = (vec2<f32>(f32((_e1549 & 1i)), f32((_e1553 >> bitcast<u32>(1i)))) * _e1560);
                        let _e1566 = local_54;
                        let _e1568 = global.member_19[_e1566];
                        let _e1569 = (min(_e1531.z, 1f) - _e1568);
                        let _e1572 = (_e1561 + (_e1531.xy * _e1560));
                        let _e1574 = global.member_22;
                        let _e1575 = _e1574.xy;
                        let _e1576 = (_e1575 * 0.5f);
                        let _e1577 = (_e1561 + _e1576);
                        let _e1579 = ((_e1561 + _e1560) - _e1576);
                        let _e1584 = vec4<f32>(_e1577.x, _e1577.y, _e1579.x, _e1579.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1587 = local_55;
                                let _e1588 = i32(_e1587);
                                if (_e1588 > 0i) {
                                    let _e1591 = global_3;
                                    let _e1595 = global.member_10[3u];
                                    let _e1603 = (fract((52.982918f * fract(dot((_e1591.xy + vec2((5.588238f * _e1595))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24620_ = vec2<f32>(cos(_e1603), sin(_e1603));
                                    phi_24618_ = 0f;
                                    phi_24617_ = 0f;
                                    phi_24616_ = 0i;
                                    loop {
                                        let _e1610 = phi_24620_;
                                        let _e1612 = phi_24618_;
                                        let _e1614 = phi_24617_;
                                        let _e1616 = phi_24616_;
                                        local_56 = _e1614;
                                        local_57 = _e1612;
                                        if (_e1616 < _e1588) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1620 = ((f32(_e1616) + 0.5f) * (1f / f32(_e1588)));
                                            let _e1624 = (1f - (0.5f * _e1620));
                                            let _e1629 = clamp((_e1572 + ((_e1610 * sqrt(_e1620)) * (_e1575 * _e1510))), _e1584.xy, _e1584.zw);
                                            let _e1634 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1629.x, _e1629.y, _e1569).xy, _e1569);
                                            phi_24620_ = vec2<f32>(((_e1610.x * -0.7373688f) - (_e1610.y * 0.6754903f)), ((_e1610.x * 0.6754903f) + (_e1610.y * -0.7373688f)));
                                            phi_24618_ = (_e1612 + _e1624);
                                            phi_24617_ = (_e1614 + (_e1624 * _e1634));
                                            phi_24616_ = (_e1616 + 1i);
                                        }
                                    }
                                    let _e1649 = local_56;
                                    let _e1651 = local_57;
                                    phi_24619_ = (_e1649 / _e1651);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1656 = global.member_22[2u];
                                        let _e1657 = i32(_e1656);
                                        if (_e1657 <= 0i) {
                                            let _e1661 = clamp(_e1572, _e1584.xy, _e1584.zw);
                                            let _e1666 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1661.x, _e1661.y, _e1569).xy, _e1569);
                                            phi_24615_ = _e1666;
                                            break;
                                        }
                                        let _e1668 = ((_e1572 / _e1575) + vec2<f32>(0.5f, 0.5f));
                                        let _e1669 = floor(_e1668);
                                        let _e1670 = (_e1668 - _e1669);
                                        let _e1672 = (_e1657 == 1i);
                                        if _e1672 {
                                            let _e1673 = (_e1670 * 2f);
                                            local_43[0i] = (vec2<f32>(3f, 3f) - _e1673);
                                            local_43[1i] = (vec2<f32>(1f, 1f) + _e1673);
                                            let _e1679 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(2f, 2f) - _e1670) / _e1679) - vec2<f32>(1f, 1f));
                                            let _e1683 = local_43[1i];
                                            local_44[1i] = ((_e1670 / _e1683) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1687 = (_e1670 * 3f);
                                            local_43[0i] = (vec2<f32>(4f, 4f) - _e1687);
                                            local_43[1i] = vec2<f32>(7f, 7f);
                                            local_43[2i] = (vec2<f32>(1f, 1f) + _e1687);
                                            let _e1695 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(3f, 3f) - (_e1670 * 2f)) / _e1695) - vec2<f32>(2f, 2f));
                                            let _e1700 = local_43[1i];
                                            local_44[1i] = ((vec2<f32>(3f, 3f) + _e1670) / _e1700);
                                            let _e1703 = local_43[2i];
                                            local_44[2i] = ((_e1670 / _e1703) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1708 = select(3i, 2i, _e1672);
                                        phi_24608_ = 0f;
                                        phi_24605_ = 0i;
                                        loop {
                                            let _e1710 = phi_24608_;
                                            let _e1712 = phi_24605_;
                                            local_58 = _e1710;
                                            if (_e1712 < _e1708) {
                                                phi_24614_ = _e1710;
                                                phi_24611_ = 0i;
                                                loop {
                                                    let _e1715 = phi_24614_;
                                                    let _e1717 = phi_24611_;
                                                    local_138 = _e1715;
                                                    if (_e1717 < _e1708) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1721 = local_44[_e1717][0u];
                                                        let _e1724 = local_44[_e1712][1u];
                                                        let _e1730 = clamp((_e1575 * ((_e1669 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1721, _e1724))), _e1584.xy, _e1584.zw);
                                                        let _e1733 = local_43[_e1717][0u];
                                                        let _e1736 = local_43[_e1712][1u];
                                                        let _e1742 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1730.x, _e1730.y, _e1569).xy, _e1569);
                                                        phi_24614_ = (_e1715 + ((_e1733 * _e1736) * _e1742));
                                                        phi_24611_ = (_e1717 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9191 = local_138;
                                                phi_24608_ = _e9191;
                                                phi_24605_ = (_e1712 + 1i);
                                            }
                                        }
                                        let _e1748 = local_58;
                                        phi_24615_ = (_e1748 * select(0.0069444445f, 0.0625f, _e1672));
                                        break;
                                    }
                                }
                                let _e1751 = phi_24615_;
                                phi_24619_ = _e1751;
                                break;
                            }
                        }
                        let _e1753 = phi_24619_;
                        phi_24621_ = _e1753;
                        break;
                    }
                }
                let _e1755 = phi_24621_;
                local_45 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1757 = local_59;
                let _e1759 = local_45[_e1757];
                let _e1762 = local_60;
                let _e1764 = global.member_17[_e1762];
                phi_24676_ = _e1755;
                phi_24673_ = _e1759;
                if (_e1447 > _e1764) {
                    let _e1768 = ((_e1447 - _e1764) / (_e1463 - _e1764));
                    let _e1770 = local_61;
                    let _e1771 = (_e1770 + 1i);
                    if (_e1771 < _e1439) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1775 = local_62;
                                if _e1775 {
                                    let _e1778 = global.member_22[2u];
                                    phi_24632_ = _e1778;
                                    break;
                                }
                                let _e1781 = global.member_14[0i];
                                let _e1784 = global.member_14[_e1771];
                                let _e1804 = global.member_25[3u];
                                phi_24632_ = max((_e1804 * (length(vec3<f32>(_e1784[0].x, _e1784[1].x, _e1784[2].x)) / length(vec3<f32>(_e1781[0].x, _e1781[1].x, _e1781[2].x)))), min(_e1804, 1f));
                                break;
                            }
                        }
                        let _e1809 = phi_24632_;
                        let _e1812 = global.member_18[_e1771];
                        let _e1817 = (_e1419 + (_e1426 * (_e1812 * (1f + (_e1809 * _e1469)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1821 = global.member_14[_e1771];
                                let _e1826 = (_e1821 * vec4<f32>(_e1817.x, _e1817.y, _e1817.z, 1f));
                                let _e1828 = (_e1826.x < 0f);
                                phi_9262_ = _e1828;
                                if !(_e1828) {
                                    phi_9262_ = (_e1826.x > 1f);
                                }
                                let _e1832 = phi_9262_;
                                phi_9269_ = _e1832;
                                if !(_e1832) {
                                    phi_9269_ = (_e1826.y < 0f);
                                }
                                let _e1837 = phi_9269_;
                                phi_9276_ = _e1837;
                                if !(_e1837) {
                                    phi_9276_ = (_e1826.y > 1f);
                                }
                                let _e1842 = phi_9276_;
                                if _e1842 {
                                    phi_24651_ = 1f;
                                    break;
                                }
                                let _e1850 = global.member_23;
                                let _e1851 = _e1850.xy;
                                let _e1852 = (vec2<f32>(f32((_e1771 & 1i)), f32((_e1771 >> bitcast<u32>(1i)))) * _e1851);
                                let _e1857 = global.member_19[_e1771];
                                let _e1858 = (min(_e1826.z, 1f) - _e1857);
                                let _e1861 = (_e1852 + (_e1826.xy * _e1851));
                                let _e1863 = global.member_22;
                                let _e1864 = _e1863.xy;
                                let _e1865 = (_e1864 * 0.5f);
                                let _e1866 = (_e1852 + _e1865);
                                let _e1868 = ((_e1852 + _e1851) - _e1865);
                                let _e1873 = vec4<f32>(_e1866.x, _e1866.y, _e1868.x, _e1868.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1876 = local_63;
                                        let _e1877 = i32(_e1876);
                                        if (_e1877 > 0i) {
                                            let _e1880 = global_3;
                                            let _e1884 = global.member_10[3u];
                                            let _e1892 = (fract((52.982918f * fract(dot((_e1880.xy + vec2((5.588238f * _e1884))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24650_ = vec2<f32>(cos(_e1892), sin(_e1892));
                                            phi_24648_ = 0f;
                                            phi_24647_ = 0f;
                                            phi_24646_ = 0i;
                                            loop {
                                                let _e1899 = phi_24650_;
                                                let _e1901 = phi_24648_;
                                                let _e1903 = phi_24647_;
                                                let _e1905 = phi_24646_;
                                                local_64 = _e1903;
                                                local_65 = _e1901;
                                                if (_e1905 < _e1877) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1909 = ((f32(_e1905) + 0.5f) * (1f / f32(_e1877)));
                                                    let _e1913 = (1f - (0.5f * _e1909));
                                                    let _e1918 = clamp((_e1861 + ((_e1899 * sqrt(_e1909)) * (_e1864 * _e1809))), _e1873.xy, _e1873.zw);
                                                    let _e1923 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1918.x, _e1918.y, _e1858).xy, _e1858);
                                                    phi_24650_ = vec2<f32>(((_e1899.x * -0.7373688f) - (_e1899.y * 0.6754903f)), ((_e1899.x * 0.6754903f) + (_e1899.y * -0.7373688f)));
                                                    phi_24648_ = (_e1901 + _e1913);
                                                    phi_24647_ = (_e1903 + (_e1913 * _e1923));
                                                    phi_24646_ = (_e1905 + 1i);
                                                }
                                            }
                                            let _e1938 = local_64;
                                            let _e1940 = local_65;
                                            phi_24649_ = (_e1938 / _e1940);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1945 = global.member_22[2u];
                                                let _e1946 = i32(_e1945);
                                                if (_e1946 <= 0i) {
                                                    let _e1950 = clamp(_e1861, _e1873.xy, _e1873.zw);
                                                    let _e1955 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1950.x, _e1950.y, _e1858).xy, _e1858);
                                                    phi_24645_ = _e1955;
                                                    break;
                                                }
                                                let _e1957 = ((_e1861 / _e1864) + vec2<f32>(0.5f, 0.5f));
                                                let _e1958 = floor(_e1957);
                                                let _e1959 = (_e1957 - _e1958);
                                                let _e1961 = (_e1946 == 1i);
                                                if _e1961 {
                                                    let _e1962 = (_e1959 * 2f);
                                                    local_41[0i] = (vec2<f32>(3f, 3f) - _e1962);
                                                    local_41[1i] = (vec2<f32>(1f, 1f) + _e1962);
                                                    let _e1968 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(2f, 2f) - _e1959) / _e1968) - vec2<f32>(1f, 1f));
                                                    let _e1972 = local_41[1i];
                                                    local_42[1i] = ((_e1959 / _e1972) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1976 = (_e1959 * 3f);
                                                    local_41[0i] = (vec2<f32>(4f, 4f) - _e1976);
                                                    local_41[1i] = vec2<f32>(7f, 7f);
                                                    local_41[2i] = (vec2<f32>(1f, 1f) + _e1976);
                                                    let _e1984 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(3f, 3f) - (_e1959 * 2f)) / _e1984) - vec2<f32>(2f, 2f));
                                                    let _e1989 = local_41[1i];
                                                    local_42[1i] = ((vec2<f32>(3f, 3f) + _e1959) / _e1989);
                                                    let _e1992 = local_41[2i];
                                                    local_42[2i] = ((_e1959 / _e1992) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1997 = select(3i, 2i, _e1961);
                                                phi_24638_ = 0f;
                                                phi_24635_ = 0i;
                                                loop {
                                                    let _e1999 = phi_24638_;
                                                    let _e2001 = phi_24635_;
                                                    local_66 = _e1999;
                                                    if (_e2001 < _e1997) {
                                                        phi_24644_ = _e1999;
                                                        phi_24641_ = 0i;
                                                        loop {
                                                            let _e2004 = phi_24644_;
                                                            let _e2006 = phi_24641_;
                                                            local_139 = _e2004;
                                                            if (_e2006 < _e1997) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2010 = local_42[_e2006][0u];
                                                                let _e2013 = local_42[_e2001][1u];
                                                                let _e2019 = clamp((_e1864 * ((_e1958 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2010, _e2013))), _e1873.xy, _e1873.zw);
                                                                let _e2022 = local_41[_e2006][0u];
                                                                let _e2025 = local_41[_e2001][1u];
                                                                let _e2031 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2019.x, _e2019.y, _e1858).xy, _e1858);
                                                                phi_24644_ = (_e2004 + ((_e2022 * _e2025) * _e2031));
                                                                phi_24641_ = (_e2006 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9216 = local_139;
                                                        phi_24638_ = _e9216;
                                                        phi_24635_ = (_e2001 + 1i);
                                                    }
                                                }
                                                let _e2037 = local_66;
                                                phi_24645_ = (_e2037 * select(0.0069444445f, 0.0625f, _e1961));
                                                break;
                                            }
                                        }
                                        let _e2040 = phi_24645_;
                                        phi_24649_ = _e2040;
                                        break;
                                    }
                                }
                                let _e2042 = phi_24649_;
                                phi_24651_ = _e2042;
                                break;
                            }
                        }
                        let _e2044 = phi_24651_;
                        local_46 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2047 = local_46[_e1771];
                        phi_24677_ = mix(_e1755, _e2044, _e1768);
                        phi_24674_ = mix(_e1759, _e2047, vec3(_e1768));
                    } else {
                        phi_24677_ = mix(_e1755, 1f, _e1768);
                        phi_24674_ = _e1759;
                    }
                    let _e2052 = phi_24677_;
                    let _e2054 = phi_24674_;
                    phi_24676_ = _e2052;
                    phi_24673_ = _e2054;
                }
                let _e2056 = phi_24676_;
                let _e2058 = phi_24673_;
                let _e2061 = global.member_22[3u];
                phi_24679_ = select(vec3<f32>(1f, 1f, 1f), _e2058, vec3((_e2061 > 0.5f)));
                phi_24678_ = _e2056;
                break;
            }
        }
        let _e2066 = phi_24679_;
        let _e2068 = phi_24678_;
        phi_25553_ = _e2068;
        if (_e2068 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2072 = smoothstep(0f, 0.05f, dot(_e1411, _e1415));
                    let _e2075 = global.member_21[1u];
                    if ((_e2075 < 0.5f) || (_e2072 <= 0f)) {
                        phi_24759_ = 1f;
                        break;
                    }
                    let _e2081 = global.member_24[3u];
                    let _e2082 = i32(_e2081);
                    let _e2083 = global_3;
                    let _e2085 = vec2<i32>(_e2083.xy);
                    let _e2095 = i32(_e2075);
                    let _e2097 = local_67;
                    let _e2101 = local_68;
                    phi_24739_ = 0f;
                    phi_24738_ = 255f;
                    phi_24737_ = 0f;
                    phi_24736_ = -1i;
                    phi_24746_ = (0.1f * _e2101);
                    loop {
                        let _e2104 = phi_24739_;
                        let _e2106 = phi_24738_;
                        let _e2108 = phi_24737_;
                        let _e2110 = phi_24736_;
                        let _e2112 = phi_24746_;
                        local_70 = _e2108;
                        local_71 = _e2108;
                        local_72 = _e2104;
                        local_73 = _e2106;
                        if (_e2110 <= 1i) {
                            phi_24754_ = _e2108;
                            phi_24750_ = _e2104;
                            phi_24745_ = _e2112;
                            phi_24741_ = -1i;
                            phi_27007_ = _e2106;
                            loop {
                                let _e2115 = phi_24754_;
                                let _e2117 = phi_24750_;
                                let _e2119 = phi_24745_;
                                let _e2121 = phi_24741_;
                                let _e2123 = phi_27007_;
                                local_140 = _e2117;
                                local_141 = _e2123;
                                local_142 = _e2115;
                                local_143 = _e2119;
                                if (_e2121 <= 1i) {
                                    let _e2126 = ((_e2085 >> bitcast<vec2<u32>>(vec2(_e2082))) + vec2<i32>(_e2121, _e2110));
                                    let _e2128 = (_e2126.x < 0i);
                                    phi_9765_ = _e2128;
                                    if !(_e2128) {
                                        phi_9765_ = (_e2126.y < 0i);
                                    }
                                    let _e2133 = phi_9765_;
                                    phi_9773_ = _e2133;
                                    if !(_e2133) {
                                        phi_9773_ = (_e2126.x >= _e2095);
                                    }
                                    let _e2137 = phi_9773_;
                                    if _e2137 {
                                        phi_27019_ = _e2115;
                                        phi_27018_ = _e2117;
                                        phi_27016_ = _e2119;
                                        phi_27008_ = _e2123;
                                        continue;
                                    }
                                    let _e2142 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2085) / vec2(f32((1i << bitcast<u32>(_e2082))))) - vec2<f32>(_e2126)))), vec2<f32>(0f, 0f));
                                    let _e2145 = (_e2142.x * _e2142.y);
                                    let _e2151 = global_4.member[((_e2126.y * _e2095) + _e2126.x)];
                                    let _e2155 = local_69;
                                    let _e2157 = abs((bitcast<f32>((_e2151 & 4294967040u)) - _e2155));
                                    let _e2158 = (_e2157 < _e2119);
                                    phi_27011_ = _e2123;
                                    if _e2158 {
                                        phi_27011_ = f32((_e2151 & 255u));
                                    }
                                    let _e2162 = phi_27011_;
                                    let _e2163 = select(_e2119, _e2157, _e2158);
                                    if ((_e2145 <= 0f) || (_e2157 > ((0.005f * _e2097) + 0.001f))) {
                                        phi_27019_ = _e2115;
                                        phi_27018_ = _e2117;
                                        phi_27016_ = _e2163;
                                        phi_27008_ = _e2162;
                                        continue;
                                    }
                                    phi_27019_ = (_e2115 + _e2145);
                                    phi_27018_ = (_e2117 + (_e2145 * f32((_e2151 & 255u))));
                                    phi_27016_ = _e2163;
                                    phi_27008_ = _e2162;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2173 = phi_27019_;
                                    let _e2175 = phi_27018_;
                                    let _e2177 = phi_27016_;
                                    let _e2179 = phi_27008_;
                                    phi_24754_ = _e2173;
                                    phi_24750_ = _e2175;
                                    phi_24745_ = _e2177;
                                    phi_24741_ = (_e2121 + 1i);
                                    phi_27007_ = _e2179;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9234 = local_140;
                            phi_24739_ = _e9234;
                            let _e9237 = local_141;
                            phi_24738_ = _e9237;
                            let _e9240 = local_142;
                            phi_24737_ = _e9240;
                            phi_24736_ = (_e2110 + 1i);
                            let _e9244 = local_143;
                            phi_24746_ = _e9244;
                        }
                    }
                    let _e2183 = local_70;
                    if (_e2183 > 0f) {
                        let _e2186 = local_71;
                        let _e2189 = local_72;
                        phi_24740_ = (_e2189 / (255f * _e2186));
                    } else {
                        let _e2192 = local_73;
                        phi_24740_ = (_e2192 * 0.003921569f);
                    }
                    let _e2195 = phi_24740_;
                    phi_24759_ = mix(1f, _e2195, _e2072);
                    break;
                }
            }
            let _e2198 = phi_24759_;
            phi_25553_ = (_e2068 * _e2198);
        }
        let _e2201 = phi_25553_;
        phi_25552_ = _e2201;
        phi_25509_ = (_e1039 * _e2066);
    }
    let _e2204 = phi_25552_;
    let _e2206 = phi_25509_;
    let _e2208 = global.member_5;
    let _e2212 = global.member_4[3u];
    let _e2213 = (_e2208.xyz * _e2212);
    if (_e1044 > 0.5f) {
        phi_25199_ = 1f;
    } else {
        let _e2217 = global_10.member_4[3u];
        if _e440 {
            phi_25092_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e590.x > 0f) {
                let _e2222 = textureSampleGrad(global_30, global_7, _e588, _e586.xy, _e586.zw);
                phi_25092_ = (_e2222 * _e590.x);
            }
            let _e2225 = phi_25092_;
            phi_25196_ = _e2225;
            if (_e590.y > 0f) {
                let _e2230 = textureSampleGrad(global_30, global_7, _e584, _e582.xy, _e582.zw);
                phi_25196_ = (_e2225 + (_e2230 * _e590.y));
            }
            let _e2234 = phi_25196_;
            phi_25197_ = _e2234;
            if (_e590.z > 0f) {
                let _e2239 = textureSampleGrad(global_30, global_7, _e580, _e578.xy, _e578.zw);
                phi_25197_ = (_e2234 + (_e2239 * _e590.z));
            }
            let _e2243 = phi_25197_;
            phi_25198_ = _e2243;
        } else {
            let _e2244 = textureSample(global_30, global_7, _e436);
            phi_25198_ = _e2244;
        }
        let _e2246 = phi_25198_;
        phi_25199_ = (1f + (_e2217 * (_e2246.x - 1f)));
    }
    let _e2252 = phi_25199_;
    phi_25306_ = _e2252;
    if _e1045 {
        let _e2255 = global_10.member_4[3u];
        if _e440 {
            phi_25224_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e590.x > 0f) {
                let _e2260 = textureSampleGrad(global_32, global_7, _e588, _e586.xy, _e586.zw);
                phi_25224_ = (_e2260 * _e590.x);
            }
            let _e2263 = phi_25224_;
            phi_25236_ = _e2263;
            if (_e590.y > 0f) {
                let _e2268 = textureSampleGrad(global_32, global_7, _e584, _e582.xy, _e582.zw);
                phi_25236_ = (_e2263 + (_e2268 * _e590.y));
            }
            let _e2272 = phi_25236_;
            phi_25237_ = _e2272;
            if (_e590.z > 0f) {
                let _e2277 = textureSampleGrad(global_32, global_7, _e580, _e578.xy, _e578.zw);
                phi_25237_ = (_e2272 + (_e2277 * _e590.z));
            }
            let _e2281 = phi_25237_;
            phi_25238_ = _e2281;
        } else {
            let _e2282 = textureSample(global_32, global_7, _e436);
            phi_25238_ = _e2282;
        }
        let _e2284 = phi_25238_;
        phi_25306_ = ((1f + (_e2255 * (_e2284.x - 1f))) * _e1088.w);
    }
    let _e2292 = phi_25306_;
    let _e2294 = global_12[3u];
    let _e2295 = abs(_e2294);
    phi_25567_ = _e2292;
    if (_e2295 > 0f) {
        phi_25567_ = (_e2292 * min(_e2295, 1f));
    }
    let _e2300 = phi_25567_;
    if !(_e1396) {
        let _e2302 = dot(_e1411, _e1415);
        let _e2309 = global_10.member_1[3u];
        let _e2313 = global_10.member_1[2u];
        let _e2320 = global.member_29[0u];
        if (_e2320 > 0.5f) {
            let _e2323 = global.member_29;
            let _e2330 = ((_e2323.z * _e1411.x) - (_e2323.w * _e1411.z));
            let _e2334 = ((_e2323.w * _e1411.x) + (_e2323.z * _e1411.z));
            let _e2338 = (1.092548f * _e2330);
            local_40 = array<f32, 9>(0.282095f, (0.488603f * _e1411.y), (0.488603f * _e2334), (0.488603f * _e2330), (_e2338 * _e1411.y), ((1.092548f * _e1411.y) * _e2334), (0.315392f * (((3f * _e2334) * _e2334) - 1f)), (_e2338 * _e2334), (0.546274f * ((_e2330 * _e2330) - (_e1411.y * _e1411.y))));
            phi_26267_ = vec3<f32>(0f, 0f, 0f);
            phi_26266_ = 0i;
            loop {
                let _e2353 = phi_26267_;
                let _e2355 = phi_26266_;
                local_74 = _e2353;
                if (_e2355 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2359 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2355, 0i)), 0i);
                    let _e2362 = local_40[_e2355];
                    phi_26267_ = (_e2353 + (_e2359.xyz * _e2362));
                    phi_26266_ = (_e2355 + 1i);
                }
            }
            let _e2367 = local_74;
            let _e2371 = global.member_29[1u];
            phi_26268_ = (max(_e2367, vec3<f32>(0f, 0f, 0f)) * _e2371);
        } else {
            let _e2374 = global.member_9;
            let _e2377 = global.member_8;
            let _e2386 = global.member_8[3u];
            phi_26268_ = (mix(_e2374.xyz, _e2377.xyz, vec3(((_e1411.y * 0.5f) + 0.5f))) * _e2386);
        }
        let _e2389 = phi_26268_;
        let _e2395 = ((_e2206 * ((_e2389 * _e2300) + ((_e2213 * max(_e2302, 0f)) * _e2204))) + ((_e2213 * ((pow(max(dot(_e1411, _e1423), 0f), _e2309) * _e2313) * step(0f, _e2302))) * _e2204));
        switch bitcast<i32>(0u) {
            default: {
                let _e2399 = global.member_35[0u];
                if (_e2399 < 0.5f) {
                    phi_26368_ = 1f;
                    phi_26349_ = vec3<f32>(0f, 0f, 0f);
                    phi_26340_ = 1f;
                    phi_26317_ = false;
                    break;
                }
                let _e2401 = i32(_e2399);
                let _e2404 = global.member_35[1u];
                let _e2405 = i32(_e2404);
                let _e2406 = (_e2401 * _e2405);
                let _e2409 = global.member_35[3u];
                let _e2412 = global_3;
                let _e2418 = global.member_35[2u];
                let _e2422 = f32((1i << bitcast<u32>(i32(_e2418))));
                let _e2424 = (vec2<f32>(vec2<i32>(_e2412.xy)) / vec2(_e2422));
                let _e2426 = vec2<i32>(floor(_e2424));
                let _e2428 = (_e2424 - vec2<f32>(_e2426));
                let _e2429 = length(_e1420);
                let _e2432 = fwidth(_e2429);
                phi_26283_ = 0f;
                phi_26280_ = vec3<f32>(0f, 0f, 0f);
                phi_26277_ = 0f;
                phi_26276_ = 0f;
                phi_26275_ = 0i;
                loop {
                    let _e2437 = phi_26283_;
                    let _e2439 = phi_26280_;
                    let _e2441 = phi_26277_;
                    let _e2443 = phi_26276_;
                    let _e2445 = phi_26275_;
                    local_75 = _e2443;
                    local_76 = _e2443;
                    local_77 = _e2441;
                    local_78 = _e2443;
                    local_79 = _e2443;
                    local_80 = _e2443;
                    local_81 = _e2439;
                    local_82 = _e2437;
                    local_83 = _e2443;
                    if (_e2445 < 4i) {
                        let _e2450 = vec2<i32>((_e2445 & 1i), (_e2445 >> bitcast<u32>(1i)));
                        let _e2455 = min((_e2426 + _e2450), vec2<i32>((_e2401 - 1i), (_e2405 - 1i)));
                        let _e2459 = ((_e2455.y * _e2401) + _e2455.x);
                        let _e2462 = global_5.member[_e2459];
                        if (abs((bitcast<f32>((_e2462 & 4294967040u)) - _e2429)) > (((0.01f * _e2429) + 0.01f) + ((1.5f * _e2432) * _e2422))) {
                            phi_27149_ = _e2437;
                            phi_27146_ = _e2439;
                            phi_27137_ = _e2441;
                            phi_27132_ = _e2443;
                            continue;
                        }
                        let _e2470 = mix((vec2<f32>(1f, 1f) - _e2428), _e2428, vec2<f32>(_e2450));
                        let _e2474 = max((_e2470.x * _e2470.y), 0.01f);
                        phi_27151_ = _e2437;
                        phi_27148_ = _e2439;
                        if ((i32((_e2409 + 0.5f)) & 2i) != 0i) {
                            let _e2486 = global_5.member[((2i * _e2406) + _e2459)];
                            let _e2511 = global_5.member[((3i * _e2406) + _e2459)];
                            phi_27151_ = (_e2437 + (_e2474 * bitcast<f32>(_e2511)));
                            phi_27148_ = (_e2439 + ((vec3<f32>(f32((_e2486 & 511u)), f32(((_e2486 >> bitcast<u32>(9i)) & 511u)), f32(((_e2486 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2486 >> bitcast<u32>(27i))) - 24i)))) * _e2474));
                        }
                        let _e2516 = phi_27151_;
                        let _e2518 = phi_27148_;
                        phi_27149_ = _e2516;
                        phi_27146_ = _e2518;
                        phi_27137_ = (_e2441 + (_e2474 * f32((_e2462 & 255u))));
                        phi_27132_ = (_e2443 + _e2474);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2520 = phi_27149_;
                        let _e2522 = phi_27146_;
                        let _e2524 = phi_27137_;
                        let _e2526 = phi_27132_;
                        phi_26283_ = _e2520;
                        phi_26280_ = _e2522;
                        phi_26277_ = _e2524;
                        phi_26276_ = _e2526;
                        phi_26275_ = (_e2445 + 1i);
                    }
                }
                let _e2529 = local_75;
                if (_e2529 < 0.0001f) {
                    phi_26368_ = 1f;
                    phi_26349_ = vec3<f32>(0f, 0f, 0f);
                    phi_26340_ = 1f;
                    phi_26317_ = false;
                    break;
                }
                let _e2532 = local_76;
                let _e2535 = local_77;
                let _e2538 = local_78;
                let _e2540 = local_79;
                let _e2542 = local_80;
                let _e2545 = local_81;
                let _e2548 = local_82;
                let _e2550 = local_83;
                phi_26368_ = (_e2535 / (255f * _e2532));
                phi_26349_ = (_e2545 / vec3<f32>(_e2538, _e2540, _e2542));
                phi_26340_ = (_e2548 / _e2550);
                phi_26317_ = true;
                break;
            }
        }
        let _e2553 = phi_26368_;
        let _e2555 = phi_26349_;
        let _e2557 = phi_26340_;
        let _e2559 = phi_26317_;
        phi_26417_ = _e2395;
        if _e2559 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2563 = global.member_35[3u];
                    let _e2565 = i32((_e2563 + 0.5f));
                    if ((_e2565 & 1i) != 0i) {
                        phi_26388_ = max(vec3(_e2553), (((((((_e2206 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e2553) + ((_e2206 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e2553) + ((_e2206 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e2553));
                    } else {
                        phi_26388_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e2582 = phi_26388_;
                    let _e2583 = (_e2389 * _e2582);
                    if ((_e2565 & 2i) == 0i) {
                        phi_26389_ = _e2583;
                        break;
                    }
                    let _e2590 = global.member_36[1u];
                    phi_26389_ = mix(_e2583, (_e2555 + (_e2583 * _e2557)), vec3(_e2590));
                    break;
                }
            }
            let _e2594 = phi_26389_;
            phi_26417_ = (_e2395 + ((_e2206 * (_e2594 - _e2389)) * _e2300));
        }
        let _e2600 = phi_26417_;
        let _e2603 = global.member_13[3u];
        phi_26416_ = _e2600;
        if (_e2603 > 0.5f) {
            let _e2606 = global.member_11;
            let _e2611 = global.member_11[3u];
            let _e2613 = global_3;
            let _e2614 = _e2613.xy;
            let _e2616 = global.member_12;
            let _e2621 = global.member_13;
            let _e2624 = clamp(floor((_e2614 * _e2616.xy)), vec2<f32>(0f, 0f), (_e2621.xy - vec2<f32>(1f, 1f)));
            let _e2629 = global.member_12[2u];
            let _e2633 = global.member_12[3u];
            let _e2638 = global.member_13[2u];
            let _e2643 = global.member_13[1u];
            let _e2649 = global.member_13[0u];
            let _e2653 = u32(((((clamp(floor(((log2(max((dot(_e2606.xyz, _e1419) + _e2611), 0.000001f)) * _e2629) + _e2633)), 0f, (_e2638 - 1f)) * _e2643) + _e2624.y) * _e2649) + _e2624.x));
            let _e2660 = global_22.member[(_e2653 >> bitcast<u32>(2i))][(_e2653 & 3u)];
            let _e2661 = (_e2660 & 65535u);
            phi_26418_ = _e2600;
            phi_26414_ = _e2661;
            loop {
                let _e2665 = phi_26418_;
                let _e2667 = phi_26414_;
                local_147 = _e2665;
                if (_e2667 < (_e2661 + (_e2660 >> bitcast<u32>(16i)))) {
                    let _e2670 = (_e2667 / 3u);
                    let _e2677 = global_23.member[(_e2670 >> bitcast<u32>(2i))][(_e2670 & 3u)];
                    let _e2683 = ((_e2677 >> bitcast<u32>(((_e2667 - (_e2670 * 3u)) * 10u))) & 1023u);
                    let _e2686 = global_18.member[_e2683];
                    let _e2688 = (_e2686.xyz - _e1419);
                    let _e2689 = dot(_e2688, _e2688);
                    let _e2691 = (_e2689 * _e2686.w);
                    let _e2694 = clamp((1f - (_e2691 * _e2691)), 0f, 1f);
                    let _e2697 = (_e2688 * inverseSqrt(max(_e2689, 0.00000001f)));
                    let _e2700 = global_20.member[_e2683];
                    let _e2703 = global_21.member[_e2683];
                    let _e2711 = clamp(((dot(-(_e2697), _e2703.xyz) * _e2700.w) + _e2703.w), 0f, 1f);
                    let _e2718 = (_e2700.xyz * ((((_e2694 * _e2694) * _e2711) * _e2711) / max(_e2689, 0.0001f)));
                    phi_26962_ = _e2718;
                    if _e1429 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2722 = global.member_21[2u];
                                let _e2723 = u32(_e2722);
                                if (_e2683 < _e2723) {
                                    let _e2727 = global.member_26[_e2683];
                                    let _e2730 = global.member_15[_e2683];
                                    let _e2739 = (_e2727.z * max((_e2730 * vec4<f32>(_e1419.x, _e1419.y, _e1419.z, 1f)).w, 0f));
                                    let _e2742 = global.member_25[0u];
                                    let _e2748 = global.member_25[1u];
                                    let _e2751 = ((_e1419 + (_e1426 * (_e2739 * _e2742))) + (_e2697 * (_e2739 * _e2748)));
                                    let _e2756 = (_e2730 * vec4<f32>(_e2751.x, _e2751.y, _e2751.z, 1f));
                                    if (_e2756.w <= 0f) {
                                        phi_26883_ = 1f;
                                        break;
                                    }
                                    let _e2761 = (_e2756.xyz / vec3(_e2756.w));
                                    let _e2763 = (_e2761.x < 0f);
                                    phi_10887_ = _e2763;
                                    if !(_e2763) {
                                        phi_10887_ = (_e2761.x > 1f);
                                    }
                                    let _e2767 = phi_10887_;
                                    phi_10894_ = _e2767;
                                    if !(_e2767) {
                                        phi_10894_ = (_e2761.y < 0f);
                                    }
                                    let _e2772 = phi_10894_;
                                    phi_10901_ = _e2772;
                                    if !(_e2772) {
                                        phi_10901_ = (_e2761.y > 1f);
                                    }
                                    let _e2777 = phi_10901_;
                                    phi_10908_ = _e2777;
                                    if !(_e2777) {
                                        phi_10908_ = (_e2761.z > 1f);
                                    }
                                    let _e2782 = phi_10908_;
                                    if _e2782 {
                                        phi_26883_ = 1f;
                                        break;
                                    }
                                    let _e2785 = _e2727.xy;
                                    let _e2787 = global.member_23;
                                    let _e2788 = _e2787.zw;
                                    let _e2791 = global.member_25[3u];
                                    let _e2793 = (_e2785 + (_e2761.xy * _e2788));
                                    let _e2795 = global.member_22;
                                    let _e2796 = _e2795.xy;
                                    let _e2797 = (_e2796 * 0.5f);
                                    let _e2798 = (_e2785 + _e2797);
                                    let _e2800 = ((_e2785 + _e2788) - _e2797);
                                    let _e2805 = vec4<f32>(_e2798.x, _e2798.y, _e2800.x, _e2800.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2809 = global.member_25[2u];
                                            let _e2810 = i32(_e2809);
                                            if (_e2810 > 0i) {
                                                let _e2815 = global.member_10[3u];
                                                let _e2823 = (fract((52.982918f * fract(dot((_e2614 + vec2((5.588238f * _e2815))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26882_ = vec2<f32>(cos(_e2823), sin(_e2823));
                                                phi_26880_ = 0f;
                                                phi_26879_ = 0f;
                                                phi_26878_ = 0i;
                                                loop {
                                                    let _e2830 = phi_26882_;
                                                    let _e2832 = phi_26880_;
                                                    let _e2834 = phi_26879_;
                                                    let _e2836 = phi_26878_;
                                                    local_84 = _e2834;
                                                    local_85 = _e2832;
                                                    if (_e2836 < _e2810) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2840 = ((f32(_e2836) + 0.5f) * (1f / f32(_e2810)));
                                                        let _e2844 = (1f - (0.5f * _e2840));
                                                        let _e2849 = clamp((_e2793 + ((_e2830 * sqrt(_e2840)) * (_e2796 * _e2791))), _e2805.xy, _e2805.zw);
                                                        let _e2854 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2849.x, _e2849.y, _e2761.z).xy, _e2761.z);
                                                        phi_26882_ = vec2<f32>(((_e2830.x * -0.7373688f) - (_e2830.y * 0.6754903f)), ((_e2830.x * 0.6754903f) + (_e2830.y * -0.7373688f)));
                                                        phi_26880_ = (_e2832 + _e2844);
                                                        phi_26879_ = (_e2834 + (_e2844 * _e2854));
                                                        phi_26878_ = (_e2836 + 1i);
                                                    }
                                                }
                                                let _e2869 = local_84;
                                                let _e2871 = local_85;
                                                phi_26881_ = (_e2869 / _e2871);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2876 = global.member_22[2u];
                                                    let _e2877 = i32(_e2876);
                                                    if (_e2877 <= 0i) {
                                                        let _e2881 = clamp(_e2793, _e2805.xy, _e2805.zw);
                                                        let _e2886 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2881.x, _e2881.y, _e2761.z).xy, _e2761.z);
                                                        phi_26877_ = _e2886;
                                                        break;
                                                    }
                                                    let _e2888 = ((_e2793 / _e2796) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2889 = floor(_e2888);
                                                    let _e2890 = (_e2888 - _e2889);
                                                    let _e2892 = (_e2877 == 1i);
                                                    if _e2892 {
                                                        let _e2893 = (_e2890 * 2f);
                                                        local_36[0i] = (vec2<f32>(3f, 3f) - _e2893);
                                                        local_36[1i] = (vec2<f32>(1f, 1f) + _e2893);
                                                        let _e2899 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(2f, 2f) - _e2890) / _e2899) - vec2<f32>(1f, 1f));
                                                        let _e2903 = local_36[1i];
                                                        local_37[1i] = ((_e2890 / _e2903) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2907 = (_e2890 * 3f);
                                                        local_36[0i] = (vec2<f32>(4f, 4f) - _e2907);
                                                        local_36[1i] = vec2<f32>(7f, 7f);
                                                        local_36[2i] = (vec2<f32>(1f, 1f) + _e2907);
                                                        let _e2915 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(3f, 3f) - (_e2890 * 2f)) / _e2915) - vec2<f32>(2f, 2f));
                                                        let _e2920 = local_36[1i];
                                                        local_37[1i] = ((vec2<f32>(3f, 3f) + _e2890) / _e2920);
                                                        let _e2923 = local_36[2i];
                                                        local_37[2i] = ((_e2890 / _e2923) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2928 = select(3i, 2i, _e2892);
                                                    phi_26870_ = 0f;
                                                    phi_26867_ = 0i;
                                                    loop {
                                                        let _e2930 = phi_26870_;
                                                        let _e2932 = phi_26867_;
                                                        local_86 = _e2930;
                                                        if (_e2932 < _e2928) {
                                                            phi_26876_ = _e2930;
                                                            phi_26873_ = 0i;
                                                            loop {
                                                                let _e2935 = phi_26876_;
                                                                let _e2937 = phi_26873_;
                                                                local_145 = _e2935;
                                                                if (_e2937 < _e2928) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2941 = local_37[_e2937][0u];
                                                                    let _e2944 = local_37[_e2932][1u];
                                                                    let _e2950 = clamp((_e2796 * ((_e2889 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2941, _e2944))), _e2805.xy, _e2805.zw);
                                                                    let _e2953 = local_36[_e2937][0u];
                                                                    let _e2956 = local_36[_e2932][1u];
                                                                    let _e2962 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2950.x, _e2950.y, _e2761.z).xy, _e2761.z);
                                                                    phi_26876_ = (_e2935 + ((_e2953 * _e2956) * _e2962));
                                                                    phi_26873_ = (_e2937 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9325 = local_145;
                                                            phi_26870_ = _e9325;
                                                            phi_26867_ = (_e2932 + 1i);
                                                        }
                                                    }
                                                    let _e2968 = local_86;
                                                    phi_26877_ = (_e2968 * select(0.0069444445f, 0.0625f, _e2892));
                                                    break;
                                                }
                                            }
                                            let _e2971 = phi_26877_;
                                            phi_26881_ = _e2971;
                                            break;
                                        }
                                    }
                                    let _e2973 = phi_26881_;
                                    phi_26883_ = _e2973;
                                    break;
                                }
                                let _e2974 = (_e2683 - _e2723);
                                let _e2977 = global.member_21[3u];
                                if (_e2974 >= u32(_e2977)) {
                                    phi_26883_ = 1f;
                                    break;
                                }
                                let _e2982 = global.member_27[_e2974];
                                let _e2985 = global.member_28[_e2974];
                                let _e2987 = _e2982.xyz;
                                let _e2990 = (_e2982.w * length((_e1419 - _e2987)));
                                let _e2993 = global.member_25[0u];
                                let _e2999 = global.member_25[1u];
                                let _e3003 = (((_e1419 + (_e1426 * (_e2990 * _e2993))) + (_e2697 * (_e2990 * _e2999))) - _e2987);
                                let _e3004 = abs(_e3003);
                                let _e3007 = (_e3004.x >= _e3004.y);
                                phi_10980_ = _e3007;
                                if _e3007 {
                                    phi_10980_ = (_e3004.x >= _e3004.z);
                                }
                                let _e3011 = phi_10980_;
                                if _e3011 {
                                    phi_26849_ = select(1i, 0i, (_e3003.x > 0f));
                                    phi_26847_ = _e3004.x;
                                } else {
                                    let _e3016 = (_e3004.y >= _e3004.z);
                                    if _e3016 {
                                        phi_26850_ = select(3i, 2i, (_e3003.y > 0f));
                                    } else {
                                        phi_26850_ = select(5i, 4i, (_e3003.z > 0f));
                                    }
                                    let _e3024 = phi_26850_;
                                    phi_26849_ = _e3024;
                                    phi_26847_ = select(_e3004.z, _e3004.y, _e3016);
                                }
                                let _e3027 = phi_26849_;
                                let _e3029 = phi_26847_;
                                if (_e3029 <= 0f) {
                                    phi_26883_ = 1f;
                                    break;
                                }
                                local_38 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3032 = local_38[_e3027];
                                local_39 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3035 = local_39[_e3027];
                                let _e3040 = global.member_24[2u];
                                let _e3043 = (vec2<f32>(dot(_e3003, _e3032), dot(_e3003, _e3035)) / vec2((_e3029 * _e3040)));
                                let _e3047 = (_e2985.z + (_e2985.w / _e3029));
                                if (_e3047 > 1f) {
                                    phi_26883_ = 1f;
                                    break;
                                }
                                let _e3062 = global.member_24;
                                let _e3063 = _e3062.xy;
                                let _e3065 = (_e2985.xy + (vec2<f32>(f32((_e3027 - (i32(floor((f32(_e3027) / f32(3i)))) * 3i))), f32((_e3027 / 3i))) * _e3063));
                                let _e3075 = global.member_25[3u];
                                let _e3077 = (_e3065 + (vec2<f32>((0.5f + (0.5f * _e3043.x)), (0.5f - (0.5f * _e3043.y))) * _e3063));
                                let _e3079 = global.member_22;
                                let _e3080 = _e3079.xy;
                                let _e3081 = (_e3080 * 0.5f);
                                let _e3082 = (_e3065 + _e3081);
                                let _e3084 = ((_e3065 + _e3063) - _e3081);
                                let _e3089 = vec4<f32>(_e3082.x, _e3082.y, _e3084.x, _e3084.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3093 = global.member_25[2u];
                                        let _e3094 = i32(_e3093);
                                        if (_e3094 > 0i) {
                                            let _e3099 = global.member_10[3u];
                                            let _e3107 = (fract((52.982918f * fract(dot((_e2614 + vec2((5.588238f * _e3099))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26866_ = vec2<f32>(cos(_e3107), sin(_e3107));
                                            phi_26864_ = 0f;
                                            phi_26863_ = 0f;
                                            phi_26862_ = 0i;
                                            loop {
                                                let _e3114 = phi_26866_;
                                                let _e3116 = phi_26864_;
                                                let _e3118 = phi_26863_;
                                                let _e3120 = phi_26862_;
                                                local_87 = _e3118;
                                                local_88 = _e3116;
                                                if (_e3120 < _e3094) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3124 = ((f32(_e3120) + 0.5f) * (1f / f32(_e3094)));
                                                    let _e3128 = (1f - (0.5f * _e3124));
                                                    let _e3133 = clamp((_e3077 + ((_e3114 * sqrt(_e3124)) * (_e3080 * _e3075))), _e3089.xy, _e3089.zw);
                                                    let _e3138 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3133.x, _e3133.y, _e3047).xy, _e3047);
                                                    phi_26866_ = vec2<f32>(((_e3114.x * -0.7373688f) - (_e3114.y * 0.6754903f)), ((_e3114.x * 0.6754903f) + (_e3114.y * -0.7373688f)));
                                                    phi_26864_ = (_e3116 + _e3128);
                                                    phi_26863_ = (_e3118 + (_e3128 * _e3138));
                                                    phi_26862_ = (_e3120 + 1i);
                                                }
                                            }
                                            let _e3153 = local_87;
                                            let _e3155 = local_88;
                                            phi_26865_ = (_e3153 / _e3155);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3160 = global.member_22[2u];
                                                let _e3161 = i32(_e3160);
                                                if (_e3161 <= 0i) {
                                                    let _e3165 = clamp(_e3077, _e3089.xy, _e3089.zw);
                                                    let _e3170 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3165.x, _e3165.y, _e3047).xy, _e3047);
                                                    phi_26861_ = _e3170;
                                                    break;
                                                }
                                                let _e3172 = ((_e3077 / _e3080) + vec2<f32>(0.5f, 0.5f));
                                                let _e3173 = floor(_e3172);
                                                let _e3174 = (_e3172 - _e3173);
                                                let _e3176 = (_e3161 == 1i);
                                                if _e3176 {
                                                    let _e3177 = (_e3174 * 2f);
                                                    local_34[0i] = (vec2<f32>(3f, 3f) - _e3177);
                                                    local_34[1i] = (vec2<f32>(1f, 1f) + _e3177);
                                                    let _e3183 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(2f, 2f) - _e3174) / _e3183) - vec2<f32>(1f, 1f));
                                                    let _e3187 = local_34[1i];
                                                    local_35[1i] = ((_e3174 / _e3187) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3191 = (_e3174 * 3f);
                                                    local_34[0i] = (vec2<f32>(4f, 4f) - _e3191);
                                                    local_34[1i] = vec2<f32>(7f, 7f);
                                                    local_34[2i] = (vec2<f32>(1f, 1f) + _e3191);
                                                    let _e3199 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(3f, 3f) - (_e3174 * 2f)) / _e3199) - vec2<f32>(2f, 2f));
                                                    let _e3204 = local_34[1i];
                                                    local_35[1i] = ((vec2<f32>(3f, 3f) + _e3174) / _e3204);
                                                    let _e3207 = local_34[2i];
                                                    local_35[2i] = ((_e3174 / _e3207) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3212 = select(3i, 2i, _e3176);
                                                phi_26854_ = 0f;
                                                phi_26851_ = 0i;
                                                loop {
                                                    let _e3214 = phi_26854_;
                                                    let _e3216 = phi_26851_;
                                                    local_89 = _e3214;
                                                    if (_e3216 < _e3212) {
                                                        phi_26860_ = _e3214;
                                                        phi_26857_ = 0i;
                                                        loop {
                                                            let _e3219 = phi_26860_;
                                                            let _e3221 = phi_26857_;
                                                            local_146 = _e3219;
                                                            if (_e3221 < _e3212) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3225 = local_35[_e3221][0u];
                                                                let _e3228 = local_35[_e3216][1u];
                                                                let _e3234 = clamp((_e3080 * ((_e3173 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3225, _e3228))), _e3089.xy, _e3089.zw);
                                                                let _e3237 = local_34[_e3221][0u];
                                                                let _e3240 = local_34[_e3216][1u];
                                                                let _e3246 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3234.x, _e3234.y, _e3047).xy, _e3047);
                                                                phi_26860_ = (_e3219 + ((_e3237 * _e3240) * _e3246));
                                                                phi_26857_ = (_e3221 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9344 = local_146;
                                                        phi_26854_ = _e9344;
                                                        phi_26851_ = (_e3216 + 1i);
                                                    }
                                                }
                                                let _e3252 = local_89;
                                                phi_26861_ = (_e3252 * select(0.0069444445f, 0.0625f, _e3176));
                                                break;
                                            }
                                        }
                                        let _e3255 = phi_26861_;
                                        phi_26865_ = _e3255;
                                        break;
                                    }
                                }
                                let _e3257 = phi_26865_;
                                phi_26883_ = _e3257;
                                break;
                            }
                        }
                        let _e3259 = phi_26883_;
                        phi_26962_ = (_e2718 * _e3259);
                    }
                    let _e3262 = phi_26962_;
                    let _e3263 = dot(_e1411, _e2697);
                    local_144 = (_e2665 + (((_e2206 * max(_e3263, 0f)) * _e3262) + (_e3262 * ((pow(max(dot(_e1411, normalize((_e2697 + _e1421))), 0f), _e2309) * _e2313) * step(0f, _e3263)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9311 = local_144;
                    phi_26418_ = _e9311;
                    phi_26414_ = (_e2667 + bitcast<u32>(1i));
                }
            }
            let _e9355 = local_147;
            phi_26416_ = _e9355;
        }
        let _e3281 = phi_26416_;
        phi_26577_ = vec3<f32>(0f, 0f, 0f);
        phi_26415_ = _e3281;
    } else {
        if _e440 {
            phi_25336_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e590.x > 0f) {
                let _e3286 = textureSampleGrad(global_32, global_7, _e588, _e586.xy, _e586.zw);
                phi_25336_ = (_e3286 * _e590.x);
            }
            let _e3289 = phi_25336_;
            phi_25350_ = _e3289;
            if (_e590.y > 0f) {
                let _e3294 = textureSampleGrad(global_32, global_7, _e584, _e582.xy, _e582.zw);
                phi_25350_ = (_e3289 + (_e3294 * _e590.y));
            }
            let _e3298 = phi_25350_;
            phi_25351_ = _e3298;
            if (_e590.z > 0f) {
                let _e3303 = textureSampleGrad(global_32, global_7, _e580, _e578.xy, _e578.zw);
                phi_25351_ = (_e3298 + (_e3303 * _e590.z));
            }
            let _e3307 = phi_25351_;
            phi_25352_ = _e3307;
        } else {
            let _e3308 = textureSample(global_32, global_7, _e436);
            phi_25352_ = _e3308;
        }
        let _e3310 = phi_25352_;
        let _e3313 = global_10.member_4[0u];
        let _e3317 = global_33[1u];
        let _e3319 = clamp(((_e3313 * _e3310.z) * _e3317), 0f, 1f);
        let _e3322 = global_10.member_4[1u];
        let _e3326 = global_33[0u];
        let _e3328 = clamp(((_e3322 * _e3310.y) * _e3326), 0.045f, 1f);
        phi_25569_ = _e3319;
        phi_25568_ = _e3328;
        if (_e1037 > 0f) {
            phi_25569_ = mix(_e3319, _e1035.y, _e1037);
            phi_25568_ = mix(_e3328, max(_e1035.x, 0.045f), _e1037);
        }
        let _e3336 = phi_25569_;
        let _e3338 = phi_25568_;
        let _e3341 = global_24.member_1[2u];
        if (_e3341 > 0.5f) {
            let _e3344 = ((_e422 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e3345 = length(_e3344);
            let _e3348 = global_24.member_4[3u];
            let _e3351 = global_24.member_5[3u];
            let _e3352 = (_e3345 > 1f);
            if _e3352 {
                phi_26168_ = (_e3344 / vec2(_e3345));
            } else {
                phi_26168_ = _e3344;
            }
            let _e3356 = phi_26168_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e3360 = asin(min(length(_e3356), 1f));
                    let _e3362 = asin(clamp(_e3348, 0.05f, 0.95f));
                    let _e3364 = min((_e3360 / _e3362), 1f);
                    let _e3366 = (1f - (_e3364 * _e3364));
                    let _e3372 = atan2(_e3356.y, (_e3356.x + 0.000000001f));
                    let _e3373 = sin(_e3360);
                    let _e3374 = cos(_e3372);
                    let _e3376 = sin(_e3372);
                    let _e3378 = cos(_e3360);
                    let _e3379 = vec3<f32>((_e3373 * _e3374), (_e3373 * _e3376), _e3378);
                    let _e3380 = (1f + ((0.08f * _e3366) * _e3366));
                    let _e3381 = (_e3379 * _e3380);
                    local_90 = _e3381;
                    local_91 = _e3381;
                    local_92 = _e3381;
                    local_93 = _e3381;
                    if (_e3360 >= _e3362) {
                        phi_26169_ = _e3379;
                        break;
                    }
                    phi_26169_ = normalize((_e3379 + ((vec3<f32>((_e3378 * _e3374), (_e3378 * _e3376), -(_e3373)) * (((0.32f * _e3364) * _e3366) / _e3362)) / vec3(_e3380))));
                    break;
                }
            }
            let _e3396 = phi_26169_;
            phi_26170_ = _e3396;
            if _e3352 {
                phi_26170_ = vec3<f32>(_e3396.x, _e3396.y, -(_e3396.z));
            }
            let _e3403 = phi_26170_;
            let _e3404 = global_12;
            let _e3405 = _e3404.xyz;
            if (dot(_e3405, _e3405) < 0.000000000001f) {
                let _e3410 = normalize((cross(_e1426, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_26175_ = _e1426;
                phi_26174_ = _e3410;
                phi_26173_ = cross(_e3410, _e1426);
            } else {
                let _e3412 = normalize(_e3405);
                let _e3415 = (_e1426 - (_e3412 * _e3403.x));
                let _e3416 = length(_e3415);
                let _e3417 = _e3403.yz;
                let _e3421 = (_e3417 / vec2(max(length(_e3417), 0.000001f)));
                if (_e3416 > 0.000001f) {
                    phi_26171_ = (_e3415 / vec3(_e3416));
                } else {
                    phi_26171_ = _e1426;
                }
                let _e3426 = phi_26171_;
                let _e3427 = cross(_e3412, _e3426);
                phi_26175_ = ((_e3426 * _e3421.y) + (_e3427 * _e3421.x));
                phi_26174_ = ((_e3426 * _e3421.x) - (_e3427 * _e3421.y));
                phi_26173_ = _e3412;
            }
            let _e3437 = phi_26175_;
            let _e3439 = phi_26174_;
            let _e3441 = phi_26173_;
            let _e3448 = global_24.member_6[2u];
            let _e3449 = (1.08f - _e3448);
            let _e3450 = (_e3345 < 1f);
            phi_12092_ = _e3450;
            if _e3450 {
                let _e3452 = local_90;
                phi_12092_ = (_e3452.z > _e3449);
            }
            let _e3456 = phi_12092_;
            if _e3456 {
                let _e3458 = refract(-(vec3<f32>(dot(_e1421, _e3441), dot(_e1421, _e3439), dot(_e1421, _e3437))), _e3403, 0.74850297f);
                phi_26179_ = _e3344;
                if (_e3458.z < -0.001f) {
                    let _e3462 = local_91;
                    let _e3468 = local_93;
                    phi_26179_ = (_e3462.xy + (_e3458.xy * ((_e3449 - _e3468.z) / _e3458.z)));
                }
                let _e3475 = phi_26179_;
                let _e3478 = length(_e3475);
                let _e3479 = smoothstep((_e3348 - 0.035f), (_e3348 + 0.015f), _e3478);
                let _e3481 = global_24.member_4;
                let _e3482 = _e3481.xyz;
                let _e3483 = (_e3478 / _e3348);
                let _e3487 = atan2(_e3475.y, (_e3475.x + 0.000000001f));
                let _e3490 = vec2<f32>(cos(_e3487), sin(_e3487));
                let _e3491 = (_e3490 * 26f);
                let _e3495 = vec3<f32>(_e3491.x, _e3491.y, (_e3483 * 2.2f));
                let _e3496 = floor(_e3495);
                let _e3497 = (_e3495 - _e3496);
                let _e3501 = ((_e3497 * _e3497) * (vec3<f32>(3f, 3f, 3f) - (_e3497 * 2f)));
                let _e3503 = bitcast<vec3<u32>>(vec3<i32>(_e3496));
                let _e3512 = ((((_e3503.x * 1597334677u) ^ (_e3503.y * 3812015801u)) ^ (_e3503.z * 2798796415u)) * 1597334677u);
                let _e3521 = bitcast<vec3<u32>>(vec3<i32>((_e3496 + vec3<f32>(1f, 0f, 0f))));
                let _e3530 = ((((_e3521.x * 1597334677u) ^ (_e3521.y * 3812015801u)) ^ (_e3521.z * 2798796415u)) * 1597334677u);
                let _e3541 = bitcast<vec3<u32>>(vec3<i32>((_e3496 + vec3<f32>(0f, 1f, 0f))));
                let _e3550 = ((((_e3541.x * 1597334677u) ^ (_e3541.y * 3812015801u)) ^ (_e3541.z * 2798796415u)) * 1597334677u);
                let _e3559 = bitcast<vec3<u32>>(vec3<i32>((_e3496 + vec3<f32>(1f, 1f, 0f))));
                let _e3568 = ((((_e3559.x * 1597334677u) ^ (_e3559.y * 3812015801u)) ^ (_e3559.z * 2798796415u)) * 1597334677u);
                let _e3580 = bitcast<vec3<u32>>(vec3<i32>((_e3496 + vec3<f32>(0f, 0f, 1f))));
                let _e3589 = ((((_e3580.x * 1597334677u) ^ (_e3580.y * 3812015801u)) ^ (_e3580.z * 2798796415u)) * 1597334677u);
                let _e3598 = bitcast<vec3<u32>>(vec3<i32>((_e3496 + vec3<f32>(1f, 0f, 1f))));
                let _e3607 = ((((_e3598.x * 1597334677u) ^ (_e3598.y * 3812015801u)) ^ (_e3598.z * 2798796415u)) * 1597334677u);
                let _e3617 = bitcast<vec3<u32>>(vec3<i32>((_e3496 + vec3<f32>(0f, 1f, 1f))));
                let _e3626 = ((((_e3617.x * 1597334677u) ^ (_e3617.y * 3812015801u)) ^ (_e3617.z * 2798796415u)) * 1597334677u);
                let _e3635 = bitcast<vec3<u32>>(vec3<i32>((_e3496 + vec3<f32>(1f, 1f, 1f))));
                let _e3644 = ((((_e3635.x * 1597334677u) ^ (_e3635.y * 3812015801u)) ^ (_e3635.z * 2798796415u)) * 1597334677u);
                let _e3656 = (_e3490 * 61f);
                let _e3661 = vec3<f32>(_e3656.x, _e3656.y, ((_e3483 * 4f) + 7f));
                let _e3662 = floor(_e3661);
                let _e3663 = (_e3661 - _e3662);
                let _e3667 = ((_e3663 * _e3663) * (vec3<f32>(3f, 3f, 3f) - (_e3663 * 2f)));
                let _e3669 = bitcast<vec3<u32>>(vec3<i32>(_e3662));
                let _e3678 = ((((_e3669.x * 1597334677u) ^ (_e3669.y * 3812015801u)) ^ (_e3669.z * 2798796415u)) * 1597334677u);
                let _e3687 = bitcast<vec3<u32>>(vec3<i32>((_e3662 + vec3<f32>(1f, 0f, 0f))));
                let _e3696 = ((((_e3687.x * 1597334677u) ^ (_e3687.y * 3812015801u)) ^ (_e3687.z * 2798796415u)) * 1597334677u);
                let _e3707 = bitcast<vec3<u32>>(vec3<i32>((_e3662 + vec3<f32>(0f, 1f, 0f))));
                let _e3716 = ((((_e3707.x * 1597334677u) ^ (_e3707.y * 3812015801u)) ^ (_e3707.z * 2798796415u)) * 1597334677u);
                let _e3725 = bitcast<vec3<u32>>(vec3<i32>((_e3662 + vec3<f32>(1f, 1f, 0f))));
                let _e3734 = ((((_e3725.x * 1597334677u) ^ (_e3725.y * 3812015801u)) ^ (_e3725.z * 2798796415u)) * 1597334677u);
                let _e3746 = bitcast<vec3<u32>>(vec3<i32>((_e3662 + vec3<f32>(0f, 0f, 1f))));
                let _e3755 = ((((_e3746.x * 1597334677u) ^ (_e3746.y * 3812015801u)) ^ (_e3746.z * 2798796415u)) * 1597334677u);
                let _e3764 = bitcast<vec3<u32>>(vec3<i32>((_e3662 + vec3<f32>(1f, 0f, 1f))));
                let _e3773 = ((((_e3764.x * 1597334677u) ^ (_e3764.y * 3812015801u)) ^ (_e3764.z * 2798796415u)) * 1597334677u);
                let _e3783 = bitcast<vec3<u32>>(vec3<i32>((_e3662 + vec3<f32>(0f, 1f, 1f))));
                let _e3792 = ((((_e3783.x * 1597334677u) ^ (_e3783.y * 3812015801u)) ^ (_e3783.z * 2798796415u)) * 1597334677u);
                let _e3801 = bitcast<vec3<u32>>(vec3<i32>((_e3662 + vec3<f32>(1f, 1f, 1f))));
                let _e3810 = ((((_e3801.x * 1597334677u) ^ (_e3801.y * 3812015801u)) ^ (_e3801.z * 2798796415u)) * 1597334677u);
                let _e3823 = (_e3490 * 9f);
                let _e3828 = vec3<f32>(_e3823.x, _e3823.y, ((_e3483 * 7f) + 3f));
                let _e3829 = floor(_e3828);
                let _e3830 = (_e3828 - _e3829);
                let _e3834 = ((_e3830 * _e3830) * (vec3<f32>(3f, 3f, 3f) - (_e3830 * 2f)));
                let _e3836 = bitcast<vec3<u32>>(vec3<i32>(_e3829));
                let _e3845 = ((((_e3836.x * 1597334677u) ^ (_e3836.y * 3812015801u)) ^ (_e3836.z * 2798796415u)) * 1597334677u);
                let _e3854 = bitcast<vec3<u32>>(vec3<i32>((_e3829 + vec3<f32>(1f, 0f, 0f))));
                let _e3863 = ((((_e3854.x * 1597334677u) ^ (_e3854.y * 3812015801u)) ^ (_e3854.z * 2798796415u)) * 1597334677u);
                let _e3874 = bitcast<vec3<u32>>(vec3<i32>((_e3829 + vec3<f32>(0f, 1f, 0f))));
                let _e3883 = ((((_e3874.x * 1597334677u) ^ (_e3874.y * 3812015801u)) ^ (_e3874.z * 2798796415u)) * 1597334677u);
                let _e3892 = bitcast<vec3<u32>>(vec3<i32>((_e3829 + vec3<f32>(1f, 1f, 0f))));
                let _e3901 = ((((_e3892.x * 1597334677u) ^ (_e3892.y * 3812015801u)) ^ (_e3892.z * 2798796415u)) * 1597334677u);
                let _e3913 = bitcast<vec3<u32>>(vec3<i32>((_e3829 + vec3<f32>(0f, 0f, 1f))));
                let _e3922 = ((((_e3913.x * 1597334677u) ^ (_e3913.y * 3812015801u)) ^ (_e3913.z * 2798796415u)) * 1597334677u);
                let _e3931 = bitcast<vec3<u32>>(vec3<i32>((_e3829 + vec3<f32>(1f, 0f, 1f))));
                let _e3940 = ((((_e3931.x * 1597334677u) ^ (_e3931.y * 3812015801u)) ^ (_e3931.z * 2798796415u)) * 1597334677u);
                let _e3950 = bitcast<vec3<u32>>(vec3<i32>((_e3829 + vec3<f32>(0f, 1f, 1f))));
                let _e3959 = ((((_e3950.x * 1597334677u) ^ (_e3950.y * 3812015801u)) ^ (_e3950.z * 2798796415u)) * 1597334677u);
                let _e3968 = bitcast<vec3<u32>>(vec3<i32>((_e3829 + vec3<f32>(1f, 1f, 1f))));
                let _e3977 = ((((_e3968.x * 1597334677u) ^ (_e3968.y * 3812015801u)) ^ (_e3968.z * 2798796415u)) * 1597334677u);
                let _e4007 = global_24.member_6[0u];
                let _e4019 = global_24.member_5;
                let _e4027 = (_e3344 / vec2(max(_e3345, 0.0001f)));
                let _e4028 = (_e4027 * 6f);
                let _e4033 = vec3<f32>(_e4028.x, _e4028.y, ((_e3345 * 2.2f) + 1.7f));
                let _e4034 = floor(_e4033);
                let _e4035 = (_e4033 - _e4034);
                let _e4039 = ((_e4035 * _e4035) * (vec3<f32>(3f, 3f, 3f) - (_e4035 * 2f)));
                let _e4041 = bitcast<vec3<u32>>(vec3<i32>(_e4034));
                let _e4050 = ((((_e4041.x * 1597334677u) ^ (_e4041.y * 3812015801u)) ^ (_e4041.z * 2798796415u)) * 1597334677u);
                let _e4059 = bitcast<vec3<u32>>(vec3<i32>((_e4034 + vec3<f32>(1f, 0f, 0f))));
                let _e4068 = ((((_e4059.x * 1597334677u) ^ (_e4059.y * 3812015801u)) ^ (_e4059.z * 2798796415u)) * 1597334677u);
                let _e4079 = bitcast<vec3<u32>>(vec3<i32>((_e4034 + vec3<f32>(0f, 1f, 0f))));
                let _e4088 = ((((_e4079.x * 1597334677u) ^ (_e4079.y * 3812015801u)) ^ (_e4079.z * 2798796415u)) * 1597334677u);
                let _e4097 = bitcast<vec3<u32>>(vec3<i32>((_e4034 + vec3<f32>(1f, 1f, 0f))));
                let _e4106 = ((((_e4097.x * 1597334677u) ^ (_e4097.y * 3812015801u)) ^ (_e4097.z * 2798796415u)) * 1597334677u);
                let _e4118 = bitcast<vec3<u32>>(vec3<i32>((_e4034 + vec3<f32>(0f, 0f, 1f))));
                let _e4127 = ((((_e4118.x * 1597334677u) ^ (_e4118.y * 3812015801u)) ^ (_e4118.z * 2798796415u)) * 1597334677u);
                let _e4136 = bitcast<vec3<u32>>(vec3<i32>((_e4034 + vec3<f32>(1f, 0f, 1f))));
                let _e4145 = ((((_e4136.x * 1597334677u) ^ (_e4136.y * 3812015801u)) ^ (_e4136.z * 2798796415u)) * 1597334677u);
                let _e4155 = bitcast<vec3<u32>>(vec3<i32>((_e4034 + vec3<f32>(0f, 1f, 1f))));
                let _e4164 = ((((_e4155.x * 1597334677u) ^ (_e4155.y * 3812015801u)) ^ (_e4155.z * 2798796415u)) * 1597334677u);
                let _e4173 = bitcast<vec3<u32>>(vec3<i32>((_e4034 + vec3<f32>(1f, 1f, 1f))));
                let _e4182 = ((((_e4173.x * 1597334677u) ^ (_e4173.y * 3812015801u)) ^ (_e4173.z * 2798796415u)) * 1597334677u);
                let _e4193 = (_e4027 * 15f);
                let _e4198 = vec3<f32>(_e4193.x, _e4193.y, ((_e3345 * 5f) + 9.3f));
                let _e4199 = floor(_e4198);
                let _e4200 = (_e4198 - _e4199);
                let _e4204 = ((_e4200 * _e4200) * (vec3<f32>(3f, 3f, 3f) - (_e4200 * 2f)));
                let _e4206 = bitcast<vec3<u32>>(vec3<i32>(_e4199));
                let _e4215 = ((((_e4206.x * 1597334677u) ^ (_e4206.y * 3812015801u)) ^ (_e4206.z * 2798796415u)) * 1597334677u);
                let _e4224 = bitcast<vec3<u32>>(vec3<i32>((_e4199 + vec3<f32>(1f, 0f, 0f))));
                let _e4233 = ((((_e4224.x * 1597334677u) ^ (_e4224.y * 3812015801u)) ^ (_e4224.z * 2798796415u)) * 1597334677u);
                let _e4244 = bitcast<vec3<u32>>(vec3<i32>((_e4199 + vec3<f32>(0f, 1f, 0f))));
                let _e4253 = ((((_e4244.x * 1597334677u) ^ (_e4244.y * 3812015801u)) ^ (_e4244.z * 2798796415u)) * 1597334677u);
                let _e4262 = bitcast<vec3<u32>>(vec3<i32>((_e4199 + vec3<f32>(1f, 1f, 0f))));
                let _e4271 = ((((_e4262.x * 1597334677u) ^ (_e4262.y * 3812015801u)) ^ (_e4262.z * 2798796415u)) * 1597334677u);
                let _e4283 = bitcast<vec3<u32>>(vec3<i32>((_e4199 + vec3<f32>(0f, 0f, 1f))));
                let _e4292 = ((((_e4283.x * 1597334677u) ^ (_e4283.y * 3812015801u)) ^ (_e4283.z * 2798796415u)) * 1597334677u);
                let _e4301 = bitcast<vec3<u32>>(vec3<i32>((_e4199 + vec3<f32>(1f, 0f, 1f))));
                let _e4310 = ((((_e4301.x * 1597334677u) ^ (_e4301.y * 3812015801u)) ^ (_e4301.z * 2798796415u)) * 1597334677u);
                let _e4320 = bitcast<vec3<u32>>(vec3<i32>((_e4199 + vec3<f32>(0f, 1f, 1f))));
                let _e4329 = ((((_e4320.x * 1597334677u) ^ (_e4320.y * 3812015801u)) ^ (_e4320.z * 2798796415u)) * 1597334677u);
                let _e4338 = bitcast<vec3<u32>>(vec3<i32>((_e4199 + vec3<f32>(1f, 1f, 1f))));
                let _e4347 = ((((_e4338.x * 1597334677u) ^ (_e4338.y * 3812015801u)) ^ (_e4338.z * 2798796415u)) * 1597334677u);
                let _e4377 = global_24.member_6[1u];
                phi_26186_ = _e3479;
                phi_26184_ = (1f - _e3479);
                phi_26180_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e3482 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e3512 ^ (_e3512 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3530 ^ (_e3530 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3501.x), mix((f32(((_e3550 ^ (_e3550 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3568 ^ (_e3568 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3501.x), _e3501.y), mix(mix((f32(((_e3589 ^ (_e3589 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3607 ^ (_e3607 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3501.x), mix((f32(((_e3626 ^ (_e3626 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3644 ^ (_e3644 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3501.x), _e3501.y), _e3501.z) * 0.65f) + (mix(mix(mix((f32(((_e3678 ^ (_e3678 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3696 ^ (_e3696 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3667.x), mix((f32(((_e3716 ^ (_e3716 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3734 ^ (_e3734 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3667.x), _e3667.y), mix(mix((f32(((_e3755 ^ (_e3755 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3773 ^ (_e3773 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3667.x), mix((f32(((_e3792 ^ (_e3792 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3810 ^ (_e3810 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3667.x), _e3667.y), _e3667.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e3845 ^ (_e3845 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3863 ^ (_e3863 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3834.x), mix((f32(((_e3883 ^ (_e3883 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3901 ^ (_e3901 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3834.x), _e3834.y), mix(mix((f32(((_e3922 ^ (_e3922 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3940 ^ (_e3940 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3834.x), mix((f32(((_e3959 ^ (_e3959 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3977 ^ (_e3977 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3834.x), _e3834.y), _e3834.z)))), ((_e3482 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e3483 - (_e3351 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e4007 * 0.85f) * smoothstep(0.72f, 1f, _e3483)))), vec3(smoothstep((_e3351 - 0.025f), (_e3351 + 0.025f), _e3483))), (mix((_e4019.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3345)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e4050 ^ (_e4050 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4068 ^ (_e4068 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4039.x), mix((f32(((_e4088 ^ (_e4088 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4106 ^ (_e4106 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4039.x), _e4039.y), mix(mix((f32(((_e4127 ^ (_e4127 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4145 ^ (_e4145 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4039.x), mix((f32(((_e4164 ^ (_e4164 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4182 ^ (_e4182 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4039.x), _e4039.y), _e4039.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e4215 ^ (_e4215 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4233 ^ (_e4233 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4204.x), mix((f32(((_e4253 ^ (_e4253 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4271 ^ (_e4271 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4204.x), _e4204.y), mix(mix((f32(((_e4292 ^ (_e4292 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4310 ^ (_e4310 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4204.x), mix((f32(((_e4329 ^ (_e4329 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4347 ^ (_e4347 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4204.x), _e4204.y), _e4204.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3345))) * smoothstep((_e3348 + 0.08f), 0.95f, _e3345)) * _e4377) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e4007))), vec3(_e3479));
            } else {
                let _e4390 = global_24.member_5;
                let _e4398 = (_e3344 / vec2(max(_e3345, 0.0001f)));
                let _e4399 = (_e4398 * 6f);
                let _e4404 = vec3<f32>(_e4399.x, _e4399.y, ((_e3345 * 2.2f) + 1.7f));
                let _e4405 = floor(_e4404);
                let _e4406 = (_e4404 - _e4405);
                let _e4410 = ((_e4406 * _e4406) * (vec3<f32>(3f, 3f, 3f) - (_e4406 * 2f)));
                let _e4412 = bitcast<vec3<u32>>(vec3<i32>(_e4405));
                let _e4421 = ((((_e4412.x * 1597334677u) ^ (_e4412.y * 3812015801u)) ^ (_e4412.z * 2798796415u)) * 1597334677u);
                let _e4430 = bitcast<vec3<u32>>(vec3<i32>((_e4405 + vec3<f32>(1f, 0f, 0f))));
                let _e4439 = ((((_e4430.x * 1597334677u) ^ (_e4430.y * 3812015801u)) ^ (_e4430.z * 2798796415u)) * 1597334677u);
                let _e4450 = bitcast<vec3<u32>>(vec3<i32>((_e4405 + vec3<f32>(0f, 1f, 0f))));
                let _e4459 = ((((_e4450.x * 1597334677u) ^ (_e4450.y * 3812015801u)) ^ (_e4450.z * 2798796415u)) * 1597334677u);
                let _e4468 = bitcast<vec3<u32>>(vec3<i32>((_e4405 + vec3<f32>(1f, 1f, 0f))));
                let _e4477 = ((((_e4468.x * 1597334677u) ^ (_e4468.y * 3812015801u)) ^ (_e4468.z * 2798796415u)) * 1597334677u);
                let _e4489 = bitcast<vec3<u32>>(vec3<i32>((_e4405 + vec3<f32>(0f, 0f, 1f))));
                let _e4498 = ((((_e4489.x * 1597334677u) ^ (_e4489.y * 3812015801u)) ^ (_e4489.z * 2798796415u)) * 1597334677u);
                let _e4507 = bitcast<vec3<u32>>(vec3<i32>((_e4405 + vec3<f32>(1f, 0f, 1f))));
                let _e4516 = ((((_e4507.x * 1597334677u) ^ (_e4507.y * 3812015801u)) ^ (_e4507.z * 2798796415u)) * 1597334677u);
                let _e4526 = bitcast<vec3<u32>>(vec3<i32>((_e4405 + vec3<f32>(0f, 1f, 1f))));
                let _e4535 = ((((_e4526.x * 1597334677u) ^ (_e4526.y * 3812015801u)) ^ (_e4526.z * 2798796415u)) * 1597334677u);
                let _e4544 = bitcast<vec3<u32>>(vec3<i32>((_e4405 + vec3<f32>(1f, 1f, 1f))));
                let _e4553 = ((((_e4544.x * 1597334677u) ^ (_e4544.y * 3812015801u)) ^ (_e4544.z * 2798796415u)) * 1597334677u);
                let _e4564 = (_e4398 * 15f);
                let _e4569 = vec3<f32>(_e4564.x, _e4564.y, ((_e3345 * 5f) + 9.3f));
                let _e4570 = floor(_e4569);
                let _e4571 = (_e4569 - _e4570);
                let _e4575 = ((_e4571 * _e4571) * (vec3<f32>(3f, 3f, 3f) - (_e4571 * 2f)));
                let _e4577 = bitcast<vec3<u32>>(vec3<i32>(_e4570));
                let _e4586 = ((((_e4577.x * 1597334677u) ^ (_e4577.y * 3812015801u)) ^ (_e4577.z * 2798796415u)) * 1597334677u);
                let _e4595 = bitcast<vec3<u32>>(vec3<i32>((_e4570 + vec3<f32>(1f, 0f, 0f))));
                let _e4604 = ((((_e4595.x * 1597334677u) ^ (_e4595.y * 3812015801u)) ^ (_e4595.z * 2798796415u)) * 1597334677u);
                let _e4615 = bitcast<vec3<u32>>(vec3<i32>((_e4570 + vec3<f32>(0f, 1f, 0f))));
                let _e4624 = ((((_e4615.x * 1597334677u) ^ (_e4615.y * 3812015801u)) ^ (_e4615.z * 2798796415u)) * 1597334677u);
                let _e4633 = bitcast<vec3<u32>>(vec3<i32>((_e4570 + vec3<f32>(1f, 1f, 0f))));
                let _e4642 = ((((_e4633.x * 1597334677u) ^ (_e4633.y * 3812015801u)) ^ (_e4633.z * 2798796415u)) * 1597334677u);
                let _e4654 = bitcast<vec3<u32>>(vec3<i32>((_e4570 + vec3<f32>(0f, 0f, 1f))));
                let _e4663 = ((((_e4654.x * 1597334677u) ^ (_e4654.y * 3812015801u)) ^ (_e4654.z * 2798796415u)) * 1597334677u);
                let _e4672 = bitcast<vec3<u32>>(vec3<i32>((_e4570 + vec3<f32>(1f, 0f, 1f))));
                let _e4681 = ((((_e4672.x * 1597334677u) ^ (_e4672.y * 3812015801u)) ^ (_e4672.z * 2798796415u)) * 1597334677u);
                let _e4691 = bitcast<vec3<u32>>(vec3<i32>((_e4570 + vec3<f32>(0f, 1f, 1f))));
                let _e4700 = ((((_e4691.x * 1597334677u) ^ (_e4691.y * 3812015801u)) ^ (_e4691.z * 2798796415u)) * 1597334677u);
                let _e4709 = bitcast<vec3<u32>>(vec3<i32>((_e4570 + vec3<f32>(1f, 1f, 1f))));
                let _e4718 = ((((_e4709.x * 1597334677u) ^ (_e4709.y * 3812015801u)) ^ (_e4709.z * 2798796415u)) * 1597334677u);
                let _e4748 = global_24.member_6[1u];
                let _e4756 = global_24.member_6[0u];
                phi_26186_ = 1f;
                phi_26184_ = 0f;
                phi_26180_ = (mix((_e4390.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3345)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e4421 ^ (_e4421 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4439 ^ (_e4439 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4410.x), mix((f32(((_e4459 ^ (_e4459 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4477 ^ (_e4477 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4410.x), _e4410.y), mix(mix((f32(((_e4498 ^ (_e4498 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4516 ^ (_e4516 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4410.x), mix((f32(((_e4535 ^ (_e4535 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4553 ^ (_e4553 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4410.x), _e4410.y), _e4410.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e4586 ^ (_e4586 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4604 ^ (_e4604 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4575.x), mix((f32(((_e4624 ^ (_e4624 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4642 ^ (_e4642 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4575.x), _e4575.y), mix(mix((f32(((_e4663 ^ (_e4663 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4681 ^ (_e4681 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4575.x), mix((f32(((_e4700 ^ (_e4700 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4718 ^ (_e4718 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4575.x), _e4575.y), _e4575.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3345))) * smoothstep((_e3348 + 0.08f), 0.95f, _e3345)) * _e4748) * 1.4f), 0f, 0.8f))) * (1f - ((_e4756 * 0.35f) * (1f - smoothstep(_e3348, (_e3348 + 0.07f), _e3345)))));
            }
            let _e4765 = phi_26186_;
            let _e4767 = phi_26184_;
            let _e4769 = phi_26180_;
            let _e4786 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e3344.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e3344.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e3344.y))))), 0.2f, _e3352);
            let _e4787 = mix(1f, _e4786, 0.6f);
            let _e4788 = dot(_e1426, _e1415);
            let _e4805 = mix(_e1426, _e3437, vec3(_e4767));
            let _e4807 = reflect(-(_e1421), _e1426);
            let _e4810 = global.member_29[0u];
            let _e4811 = (_e4810 > 0.5f);
            if _e4811 {
                let _e4813 = global.member_29;
                let _e4820 = ((_e4813.z * _e4805.x) - (_e4813.w * _e4805.z));
                let _e4824 = ((_e4813.w * _e4805.x) + (_e4813.z * _e4805.z));
                let _e4828 = (1.092548f * _e4820);
                local_33 = array<f32, 9>(0.282095f, (0.488603f * _e4805.y), (0.488603f * _e4824), (0.488603f * _e4820), (_e4828 * _e4805.y), ((1.092548f * _e4805.y) * _e4824), (0.315392f * (((3f * _e4824) * _e4824) - 1f)), (_e4828 * _e4824), (0.546274f * ((_e4820 * _e4820) - (_e4805.y * _e4805.y))));
                phi_26189_ = vec3<f32>(0f, 0f, 0f);
                phi_26188_ = 0i;
                loop {
                    let _e4843 = phi_26189_;
                    let _e4845 = phi_26188_;
                    local_94 = _e4843;
                    if (_e4845 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4849 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e4845, 0i)), 0i);
                        let _e4852 = local_33[_e4845];
                        phi_26189_ = (_e4843 + (_e4849.xyz * _e4852));
                        phi_26188_ = (_e4845 + 1i);
                    }
                }
                let _e4857 = local_94;
                let _e4861 = global.member_29[1u];
                let _e4879 = vec2<f32>(((atan2(((_e4813.z * _e4807.x) - (_e4813.w * _e4807.z)), -(((_e4813.w * _e4807.x) + (_e4813.z * _e4807.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4807.y, -1f, 1f)) * 0.31830987f));
                let _e4881 = ((_e4879 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e4882 = floor(_e4881);
                let _e4883 = (_e4881 - _e4882);
                let _e4885 = i32(_e4882.x);
                let _e4887 = i32(_e4882.y);
                phi_26190_ = _e4885;
                if (_e4885 < 0i) {
                    phi_26190_ = (_e4885 + 512i);
                }
                let _e4891 = phi_26190_;
                phi_26191_ = _e4891;
                if (_e4891 >= 512i) {
                    phi_26191_ = (_e4891 - 512i);
                }
                let _e4895 = phi_26191_;
                let _e4896 = (_e4895 + 1i);
                let _e4898 = select(_e4896, 0i, (_e4896 == 512i));
                let _e4900 = min((_e4887 + 1i), 255i);
                let _e4901 = max(_e4887, 0i);
                let _e4903 = textureLoad(global_6, vec2<i32>(_e4895, _e4901), 0i);
                let _e4906 = textureLoad(global_6, vec2<i32>(_e4898, _e4901), 0i);
                let _e4909 = textureLoad(global_6, vec2<i32>(_e4895, _e4900), 0i);
                let _e4912 = textureLoad(global_6, vec2<i32>(_e4898, _e4900), 0i);
                let _e4915 = vec3(_e4883.x);
                let _e4922 = ((_e4879 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e4923 = floor(_e4922);
                let _e4924 = (_e4922 - _e4923);
                let _e4926 = i32(_e4923.x);
                let _e4928 = i32(_e4923.y);
                phi_26197_ = _e4926;
                if (_e4926 < 0i) {
                    phi_26197_ = (_e4926 + 256i);
                }
                let _e4932 = phi_26197_;
                phi_26198_ = _e4932;
                if (_e4932 >= 256i) {
                    phi_26198_ = (_e4932 - 256i);
                }
                let _e4936 = phi_26198_;
                let _e4937 = (_e4936 + 1i);
                let _e4939 = select(_e4937, 0i, (_e4937 == 256i));
                let _e4941 = min((_e4928 + 1i), 127i);
                let _e4942 = max(_e4928, 0i);
                let _e4945 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e4936, _e4942)), 0i);
                let _e4949 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e4939, _e4942)), 0i);
                let _e4953 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e4936, _e4941)), 0i);
                let _e4957 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e4939, _e4941)), 0i);
                let _e4960 = vec3(_e4924.x);
                phi_26211_ = (mix(mix(mix(_e4903.xyz, _e4906.xyz, _e4915), mix(_e4909.xyz, _e4912.xyz, _e4915), vec3(_e4883.y)), mix(mix(_e4945.xyz, _e4949.xyz, _e4960), mix(_e4953.xyz, _e4957.xyz, _e4960), vec3(_e4924.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e4861);
                phi_26204_ = (max(_e4857, vec3<f32>(0f, 0f, 0f)) * _e4861);
            } else {
                let _e4969 = global.member_9;
                let _e4970 = _e4969.xyz;
                let _e4972 = global.member_8;
                let _e4973 = _e4972.xyz;
                let _e4981 = global.member_8[3u];
                let _e4982 = (mix(_e4970, _e4973, vec3(((_e4805.y * 0.5f) + 0.5f))) * _e4981);
                phi_26211_ = mix((mix(_e4970, _e4973, vec3(((_e4807.y * 0.5f) + 0.5f))) * _e4981), _e4982, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_26204_ = _e4982;
            }
            let _e4991 = phi_26211_;
            let _e4993 = phi_26204_;
            let _e4996 = ((((vec3(((max(((dot(_e3437, _e1415) * 0.65f) + (_e4788 * 0.35f)), 0f) * _e4767) + (max(((_e4788 + 0.3f) * 0.7692308f), 0f) * _e4765))) * _e2213) * _e2204) * _e4787) + ((_e4993 * _e2300) * _e4786));
            let _e4998 = max(dot(_e1426, _e1421), 0.0001f);
            let _e4999 = clamp(_e4788, 0f, 1f);
            let _e5007 = clamp(dot(_e1426, _e1423), 0f, 1f);
            let _e5010 = (((_e5007 * _e5007) * -0.999976f) + 1f);
            let _e5016 = sqrt((((_e4998 * _e4998) * 0.999976f) + 0.00002401f));
            let _e5032 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1421, _e1423), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e5010) * _e5010) * max(((_e4999 * _e5016) + (_e4998 * sqrt((((_e4999 * _e4999) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4999) * _e2213) * _e2204) * _e4787);
            let _e5035 = global.member_13[3u];
            phi_26237_ = _e4996;
            phi_26223_ = _e5032;
            if (_e5035 > 0.5f) {
                let _e5038 = global.member_11;
                let _e5043 = global.member_11[3u];
                let _e5045 = global_3;
                let _e5048 = global.member_12;
                let _e5053 = global.member_13;
                let _e5056 = clamp(floor((_e5045.xy * _e5048.xy)), vec2<f32>(0f, 0f), (_e5053.xy - vec2<f32>(1f, 1f)));
                let _e5061 = global.member_12[2u];
                let _e5065 = global.member_12[3u];
                let _e5070 = global.member_13[2u];
                let _e5075 = global.member_13[1u];
                let _e5081 = global.member_13[0u];
                let _e5085 = u32(((((clamp(floor(((log2(max((dot(_e5038.xyz, _e1419) + _e5043), 0.000001f)) * _e5061) + _e5065)), 0f, (_e5070 - 1f)) * _e5075) + _e5056.y) * _e5081) + _e5056.x));
                let _e5092 = global_22.member[(_e5085 >> bitcast<u32>(2i))][(_e5085 & 3u)];
                let _e5093 = (_e5092 & 65535u);
                phi_26238_ = _e4996;
                phi_26224_ = _e5032;
                phi_26220_ = _e5093;
                loop {
                    let _e5097 = phi_26238_;
                    let _e5099 = phi_26224_;
                    let _e5101 = phi_26220_;
                    local_148 = _e5097;
                    local_149 = _e5099;
                    if (_e5101 < (_e5093 + (_e5092 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5104 = (_e5101 / 3u);
                        let _e5111 = global_23.member[(_e5104 >> bitcast<u32>(2i))][(_e5104 & 3u)];
                        let _e5117 = ((_e5111 >> bitcast<u32>(((_e5101 - (_e5104 * 3u)) * 10u))) & 1023u);
                        let _e5120 = global_18.member[_e5117];
                        let _e5122 = (_e5120.xyz - _e1419);
                        let _e5123 = dot(_e5122, _e5122);
                        let _e5125 = (_e5123 * _e5120.w);
                        let _e5128 = clamp((1f - (_e5125 * _e5125)), 0f, 1f);
                        let _e5131 = (_e5122 * inverseSqrt(max(_e5123, 0.00000001f)));
                        let _e5134 = global_20.member[_e5117];
                        let _e5137 = global_21.member[_e5117];
                        let _e5145 = clamp(((dot(-(_e5131), _e5137.xyz) * _e5134.w) + _e5137.w), 0f, 1f);
                        let _e5153 = ((_e5134.xyz * ((((_e5128 * _e5128) * _e5145) * _e5145) / max(_e5123, 0.0001f))) * _e4787);
                        let _e5154 = dot(_e1426, _e5131);
                        let _e5170 = normalize((_e5131 + _e1421));
                        let _e5171 = clamp(_e5154, 0f, 1f);
                        let _e5179 = clamp(dot(_e1426, _e5170), 0f, 1f);
                        let _e5182 = (((_e5179 * _e5179) * -0.999976f) + 1f);
                        phi_26238_ = (_e5097 + (vec3(((max(((dot(_e3437, _e5131) * 0.65f) + (_e5154 * 0.35f)), 0f) * _e4767) + (max(((_e5154 + 0.3f) * 0.7692308f), 0f) * _e4765))) * _e5153));
                        phi_26224_ = (_e5099 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1421, _e5170), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e5182) * _e5182) * max(((_e5171 * _e5016) + (_e4998 * sqrt((((_e5171 * _e5171) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e5171) * _e5153));
                        phi_26220_ = (_e5101 + bitcast<u32>(1i));
                    }
                }
                let _e9392 = local_148;
                phi_26237_ = _e9392;
                let _e9395 = local_149;
                phi_26223_ = _e9395;
            }
            let _e5203 = phi_26237_;
            let _e5205 = phi_26223_;
            if _e4811 {
                let _e5210 = textureSample(global_8, global_9, (((vec2<f32>(_e4998, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_26221_ = _e5210.xy;
            } else {
                phi_26221_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e4998))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e5220 = phi_26221_;
            let _e5225 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e5220.x) + vec3(_e5220.y));
            let _e5229 = (_e5205 + ((_e5225 * _e4991) * mix(1f, _e4786, 0.7f)));
            phi_26595_ = _e5229;
            phi_26419_ = ((((_e4769 * _e2206) * _e5203) * (vec3<f32>(1f, 1f, 1f) - _e5225)) + _e5229);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5237 = global_24.member_3[1u];
                    let _e5240 = global_24.member_3[0u];
                    if ((_e5240 <= 0f) || (_e5237 <= 0f)) {
                        phi_25570_ = _e1411;
                        break;
                    }
                    let _e5244 = global_13;
                    let _e5245 = dpdx(_e5244);
                    let _e5246 = dpdy(_e5244);
                    let _e5250 = (max(length(_e5245), length(_e5246)) * _e5237);
                    let _e5252 = (1f - smoothstep(0.25f, 0.7f, _e5250));
                    if (_e5252 <= 0f) {
                        phi_25570_ = _e1411;
                        break;
                    }
                    let _e5254 = (_e5244 * _e5237);
                    let _e5255 = floor(_e5254);
                    let _e5256 = (_e5254 - _e5255);
                    let _e5260 = ((_e5256 * _e5256) * (vec3<f32>(3f, 3f, 3f) - (_e5256 * 2f)));
                    let _e5265 = bitcast<vec3<u32>>(vec3<i32>(_e5255));
                    let _e5274 = ((((_e5265.x * 1597334677u) ^ (_e5265.y * 3812015801u)) ^ (_e5265.z * 2798796415u)) * 1597334677u);
                    let _e5279 = f32(((_e5274 ^ (_e5274 >> bitcast<u32>(16i))) & 65535u));
                    let _e5280 = (_e5279 * 0.000015259022f);
                    let _e5283 = bitcast<vec3<u32>>(vec3<i32>((_e5255 + vec3<f32>(1f, 0f, 0f))));
                    let _e5292 = ((((_e5283.x * 1597334677u) ^ (_e5283.y * 3812015801u)) ^ (_e5283.z * 2798796415u)) * 1597334677u);
                    let _e5298 = (f32(((_e5292 ^ (_e5292 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5301 = bitcast<vec3<u32>>(vec3<i32>((_e5255 + vec3<f32>(0f, 1f, 0f))));
                    let _e5310 = ((((_e5301.x * 1597334677u) ^ (_e5301.y * 3812015801u)) ^ (_e5301.z * 2798796415u)) * 1597334677u);
                    let _e5316 = (f32(((_e5310 ^ (_e5310 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5319 = bitcast<vec3<u32>>(vec3<i32>((_e5255 + vec3<f32>(1f, 1f, 0f))));
                    let _e5328 = ((((_e5319.x * 1597334677u) ^ (_e5319.y * 3812015801u)) ^ (_e5319.z * 2798796415u)) * 1597334677u);
                    let _e5334 = (f32(((_e5328 ^ (_e5328 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5337 = bitcast<vec3<u32>>(vec3<i32>((_e5255 + vec3<f32>(0f, 0f, 1f))));
                    let _e5346 = ((((_e5337.x * 1597334677u) ^ (_e5337.y * 3812015801u)) ^ (_e5337.z * 2798796415u)) * 1597334677u);
                    let _e5352 = (f32(((_e5346 ^ (_e5346 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5355 = bitcast<vec3<u32>>(vec3<i32>((_e5255 + vec3<f32>(1f, 0f, 1f))));
                    let _e5364 = ((((_e5355.x * 1597334677u) ^ (_e5355.y * 3812015801u)) ^ (_e5355.z * 2798796415u)) * 1597334677u);
                    let _e5370 = (f32(((_e5364 ^ (_e5364 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5373 = bitcast<vec3<u32>>(vec3<i32>((_e5255 + vec3<f32>(0f, 1f, 1f))));
                    let _e5382 = ((((_e5373.x * 1597334677u) ^ (_e5373.y * 3812015801u)) ^ (_e5373.z * 2798796415u)) * 1597334677u);
                    let _e5388 = (f32(((_e5382 ^ (_e5382 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5391 = bitcast<vec3<u32>>(vec3<i32>((_e5255 + vec3<f32>(1f, 1f, 1f))));
                    let _e5400 = ((((_e5391.x * 1597334677u) ^ (_e5391.y * 3812015801u)) ^ (_e5391.z * 2798796415u)) * 1597334677u);
                    let _e5407 = (_e5298 - _e5280);
                    let _e5408 = (_e5316 - _e5280);
                    let _e5409 = (_e5352 - _e5280);
                    let _e5410 = (_e5280 - _e5298);
                    let _e5412 = ((_e5410 - _e5316) + _e5334);
                    let _e5415 = (((_e5280 - _e5316) - _e5352) + _e5388);
                    let _e5417 = ((_e5410 - _e5352) + _e5370);
                    let _e5425 = ((((((((_e5279 * -0.000015259022f) + _e5298) + _e5316) - _e5334) + _e5352) - _e5370) - _e5388) + (f32(((_e5400 ^ (_e5400 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5435 = (_e5412 * _e5260.x);
                    let _e5438 = (_e5415 * _e5260.y);
                    let _e5441 = (_e5417 * _e5260.z);
                    let _e5445 = ((_e5425 * _e5260.x) * _e5260.y);
                    let _e5447 = (((((((_e5280 + (_e5407 * _e5260.x)) + (_e5408 * _e5260.y)) + (_e5409 * _e5260.z)) + (_e5435 * _e5260.y)) + (_e5438 * _e5260.z)) + (_e5441 * _e5260.x)) + (_e5445 * _e5260.z));
                    let _e5465 = (((_e5256 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e5256)) * vec3<f32>((((_e5407 + (_e5412 * _e5260.y)) + _e5441) + ((_e5425 * _e5260.y) * _e5260.z)), (((_e5408 + (_e5415 * _e5260.z)) + _e5435) + ((_e5425 * _e5260.z) * _e5260.x)), (((_e5409 + (_e5417 * _e5260.x)) + _e5438) + _e5445)));
                    let _e5470 = (1f - _e5447);
                    let _e5477 = ((_e5254 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e5478 = floor(_e5477);
                    let _e5479 = (_e5477 - _e5478);
                    let _e5483 = ((_e5479 * _e5479) * (vec3<f32>(3f, 3f, 3f) - (_e5479 * 2f)));
                    let _e5488 = bitcast<vec3<u32>>(vec3<i32>(_e5478));
                    let _e5497 = ((((_e5488.x * 1597334677u) ^ (_e5488.y * 3812015801u)) ^ (_e5488.z * 2798796415u)) * 1597334677u);
                    let _e5502 = f32(((_e5497 ^ (_e5497 >> bitcast<u32>(16i))) & 65535u));
                    let _e5503 = (_e5502 * 0.000015259022f);
                    let _e5506 = bitcast<vec3<u32>>(vec3<i32>((_e5478 + vec3<f32>(1f, 0f, 0f))));
                    let _e5515 = ((((_e5506.x * 1597334677u) ^ (_e5506.y * 3812015801u)) ^ (_e5506.z * 2798796415u)) * 1597334677u);
                    let _e5521 = (f32(((_e5515 ^ (_e5515 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5524 = bitcast<vec3<u32>>(vec3<i32>((_e5478 + vec3<f32>(0f, 1f, 0f))));
                    let _e5533 = ((((_e5524.x * 1597334677u) ^ (_e5524.y * 3812015801u)) ^ (_e5524.z * 2798796415u)) * 1597334677u);
                    let _e5539 = (f32(((_e5533 ^ (_e5533 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5542 = bitcast<vec3<u32>>(vec3<i32>((_e5478 + vec3<f32>(1f, 1f, 0f))));
                    let _e5551 = ((((_e5542.x * 1597334677u) ^ (_e5542.y * 3812015801u)) ^ (_e5542.z * 2798796415u)) * 1597334677u);
                    let _e5557 = (f32(((_e5551 ^ (_e5551 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5560 = bitcast<vec3<u32>>(vec3<i32>((_e5478 + vec3<f32>(0f, 0f, 1f))));
                    let _e5569 = ((((_e5560.x * 1597334677u) ^ (_e5560.y * 3812015801u)) ^ (_e5560.z * 2798796415u)) * 1597334677u);
                    let _e5575 = (f32(((_e5569 ^ (_e5569 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5578 = bitcast<vec3<u32>>(vec3<i32>((_e5478 + vec3<f32>(1f, 0f, 1f))));
                    let _e5587 = ((((_e5578.x * 1597334677u) ^ (_e5578.y * 3812015801u)) ^ (_e5578.z * 2798796415u)) * 1597334677u);
                    let _e5593 = (f32(((_e5587 ^ (_e5587 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5596 = bitcast<vec3<u32>>(vec3<i32>((_e5478 + vec3<f32>(0f, 1f, 1f))));
                    let _e5605 = ((((_e5596.x * 1597334677u) ^ (_e5596.y * 3812015801u)) ^ (_e5596.z * 2798796415u)) * 1597334677u);
                    let _e5611 = (f32(((_e5605 ^ (_e5605 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5614 = bitcast<vec3<u32>>(vec3<i32>((_e5478 + vec3<f32>(1f, 1f, 1f))));
                    let _e5623 = ((((_e5614.x * 1597334677u) ^ (_e5614.y * 3812015801u)) ^ (_e5614.z * 2798796415u)) * 1597334677u);
                    let _e5633 = (_e5503 - _e5521);
                    let _e5635 = ((_e5633 - _e5539) + _e5557);
                    let _e5638 = (((_e5503 - _e5539) - _e5575) + _e5611);
                    let _e5640 = ((_e5633 - _e5575) + _e5593);
                    let _e5648 = ((((((((_e5502 * -0.000015259022f) + _e5521) + _e5539) - _e5557) + _e5575) - _e5593) - _e5611) + (f32(((_e5623 ^ (_e5623 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5674 = (((_e5479 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e5479)) * vec3<f32>(((((_e5521 - _e5503) + (_e5635 * _e5483.y)) + (_e5640 * _e5483.z)) + ((_e5648 * _e5483.y) * _e5483.z)), ((((_e5539 - _e5503) + (_e5638 * _e5483.z)) + (_e5635 * _e5483.x)) + ((_e5648 * _e5483.z) * _e5483.x)), ((((_e5575 - _e5503) + (_e5640 * _e5483.x)) + (_e5638 * _e5483.y)) + ((_e5648 * _e5483.x) * _e5483.y))));
                    let _e5688 = (((vec4<f32>(_e5447, _e5465.x, _e5465.y, _e5465.z).yzw * (((4f * _e5470) * _e5470) * _e5470)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e5674.x, _e5674.y, _e5674.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e5250 * 2.9f))))) * ((0.25f * _e5240) * _e5252));
                    let _e5691 = dpdx(_e1419);
                    let _e5692 = dpdy(_e1419);
                    let _e5693 = cross(_e5692, _e1411);
                    let _e5695 = dot(_e5691, _e5693);
                    let _e5696 = abs(_e5695);
                    if (_e5696 < 0.00000000000000000001f) {
                        phi_25570_ = _e1411;
                        break;
                    }
                    phi_25570_ = normalize(((_e1411 * _e5696) - (((_e5693 * dot(_e5688, _e5245)) + (cross(_e1411, _e5691) * dot(_e5688, _e5246))) * sign(_e5695))));
                    break;
                }
            }
            let _e5707 = phi_25570_;
            let _e5709 = max(dot(_e5707, _e1421), 0.0001f);
            let _e5713 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2206, vec3(_e3336));
            let _e5716 = global_24.member[3u];
            let _e5718 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e5716), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e5719 = (_e5716 > 0f);
            phi_15979_ = _e5719;
            if _e5719 {
                let _e5722 = global_24.member_1[0u];
                phi_15979_ = (_e5722 > 0f);
            }
            let _e5725 = phi_15979_;
            let _e5728 = global_24.member_1[3u];
            let _e5730 = (_e5725 && (_e5728 <= 0.5f));
            if _e5725 {
                let _e5733 = global_24.member_1[1u];
                phi_25571_ = _e5733;
            } else {
                phi_25571_ = 0f;
            }
            let _e5735 = phi_25571_;
            let _e5736 = (_e5735 > 0f);
            phi_25572_ = 0f;
            if (_e5730 || _e5736) {
                let _e5738 = fwidth(_e1426);
                let _e5740 = fwidth(_e1419);
                phi_25572_ = clamp((length(_e5738) / max(length(_e5740), 0.0000001f)), 0f, 400f);
            }
            let _e5746 = phi_25572_;
            let _e5747 = max(_e5746, 2f);
            if _e5730 {
                let _e5749 = global_24.member;
                let _e5753 = global_24.member_1[0u];
                phi_25573_ = 0i;
                loop {
                    let _e5758 = phi_25573_;
                    if (_e5758 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5762 = (((_e5749.xyz * (_e5753 * 0.5f)) * _e5746) * select(1.72f, 0.52f, (_e5758 == 0i)));
                        let _e5763 = (_e5762 * 1.3556262f);
                        local_3[_e5758] = cos(_e5763);
                        local_2[_e5758] = sin(_e5763);
                        let _e5768 = (_e5762 * 2.85697f);
                        local_1[_e5758] = cos(_e5768);
                        local[_e5758] = sin(_e5768);
                        phi_25573_ = (_e5758 + 1i);
                    }
                }
            }
            if _e5730 {
                phi_25579_ = normalize(mix(_e5707, _e1426, vec3(_e5718.x)));
            } else {
                phi_25579_ = _e5707;
            }
            let _e5779 = phi_25579_;
            if _e5730 {
                phi_25581_ = normalize(mix(_e5707, _e1426, vec3((_e5718.y * 0.6f))));
            } else {
                phi_25581_ = _e5707;
            }
            let _e5786 = phi_25581_;
            if _e5730 {
                phi_25583_ = normalize(mix(_e5707, _e1426, vec3((_e5718.z * 0.4f))));
            } else {
                phi_25583_ = _e5707;
            }
            let _e5793 = phi_25583_;
            let _e5795 = dot(_e5786, _e1415);
            let _e5797 = vec3<f32>(dot(_e5779, _e1415), _e5795, dot(_e5793, _e1415));
            if _e5730 {
                let _e5798 = clamp(_e5797, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e5802 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e5798 * _e5798)), vec3<f32>(0f, 0f, 0f)));
                phi_25585_ = vec3<f32>(0f, 0f, 0f);
                phi_25584_ = 0i;
                loop {
                    let _e5804 = phi_25585_;
                    let _e5806 = phi_25584_;
                    local_95 = _e5804;
                    if (_e5806 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5811 = local_3[_e5806];
                        let _e5814 = local_2[_e5806];
                        let _e5818 = local_3[_e5806];
                        let _e5820 = local_2[_e5806];
                        let _e5828 = local_1[_e5806];
                        let _e5831 = local[_e5806];
                        let _e5835 = local_1[_e5806];
                        let _e5837 = local[_e5806];
                        phi_25585_ = (_e5804 + ((((max(_e5798, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e5798 * _e5811) - (_e5802 * _e5814)), vec3<f32>(0f, 0f, 0f)) + max(((_e5798 * _e5818) + (_e5802 * _e5820)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e5798 * _e5828) - (_e5802 * _e5831)), vec3<f32>(0f, 0f, 0f)) + max(((_e5798 * _e5835) + (_e5802 * _e5837)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e5806 == 0i))));
                        phi_25584_ = (_e5806 + 1i);
                    }
                }
                let _e5851 = local_95;
                phi_25586_ = mix(max(_e5797, vec3<f32>(0f, 0f, 0f)), _e5851, _e5718);
            } else {
                phi_25586_ = vec3(max(_e5795, 0f));
            }
            let _e5856 = phi_25586_;
            let _e5858 = ((_e5856 * _e2213) * _e2204);
            switch bitcast<i32>(0u) {
                default: {
                    let _e5861 = clamp(dot(_e5707, _e1415), 0f, 1f);
                    if (_e5861 <= 0f) {
                        phi_25593_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e5864 = clamp(dot(_e5707, _e1423), 0f, 1f);
                    let _e5874 = global_24.member_2[0u];
                    let _e5876 = clamp((_e3338 * _e5874), 0.045f, 1f);
                    let _e5877 = (_e5876 * _e5876);
                    let _e5878 = (_e5877 * _e5877);
                    let _e5879 = (_e5864 * _e5864);
                    let _e5882 = ((_e5879 * (_e5878 - 1f)) + 1f);
                    let _e5886 = (_e5709 * _e5709);
                    let _e5887 = (1f - _e5878);
                    let _e5892 = (_e5861 * _e5861);
                    let _e5900 = ((_e5878 / ((3.1415927f * _e5882) * _e5882)) * (0.5f / max(((_e5861 * sqrt(((_e5886 * _e5887) + _e5878))) + (_e5709 * sqrt(((_e5892 * _e5887) + _e5878)))), 0.00001f)));
                    let _e5903 = global_24.member_2[3u];
                    phi_25592_ = _e5900;
                    if (_e5903 > 0.5f) {
                        let _e5907 = global_24.member_2[1u];
                        let _e5909 = clamp((_e3338 * _e5907), 0.045f, 1f);
                        let _e5910 = (_e5909 * _e5909);
                        let _e5911 = (_e5910 * _e5910);
                        let _e5914 = ((_e5879 * (_e5911 - 1f)) + 1f);
                        let _e5918 = (1f - _e5911);
                        let _e5933 = global_24.member_2[2u];
                        phi_25592_ = mix(_e5900, ((_e5911 / ((3.1415927f * _e5914) * _e5914)) * (0.5f / max(((_e5861 * sqrt(((_e5886 * _e5918) + _e5911))) + (_e5709 * sqrt(((_e5892 * _e5918) + _e5911)))), 0.00001f))), _e5933);
                    }
                    let _e5936 = phi_25592_;
                    phi_25593_ = ((_e5713 + ((vec3<f32>(1f, 1f, 1f) - _e5713) * pow((1f - clamp(dot(_e1421, _e1423), 0f, 1f)), 5f))) * ((_e5936 * 3.1415927f) * _e5861));
                    break;
                }
            }
            let _e5941 = phi_25593_;
            let _e5943 = ((_e5941 * _e2213) * _e2204);
            phi_16108_ = _e5736;
            if _e5736 {
                phi_16108_ = (dot(_e1426, _e1415) < 0.1f);
            }
            let _e5947 = phi_16108_;
            phi_16114_ = _e5947;
            if _e5947 {
                phi_16114_ = (_e2212 > 0f);
            }
            let _e5950 = phi_16114_;
            phi_25776_ = _e5858;
            if _e5950 {
                if _e1429 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e5954 = global.member_21[0u];
                            let _e5955 = i32(_e5954);
                            if ((_e1432 < 0.5f) || (_e5955 == 0i)) {
                                let _e5962 = global_24.member_1[1u];
                                let _e5965 = ((1200f / _e5747) / (0.6f + (6f * _e5962)));
                                let _e5967 = (-(_e5965) * _e5965);
                                phi_25673_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5967 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5967 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5967 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5967 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5967 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5967 * 0.13495277f))));
                                break;
                            }
                            let _e5992 = global.member_20;
                            let _e5997 = global.member_20[3u];
                            let _e5998 = (dot(_e5992.xyz, _e1419) + _e5997);
                            phi_25598_ = 0i;
                            loop {
                                let _e6000 = phi_25598_;
                                local_96 = _e6000;
                                local_97 = _e6000;
                                local_98 = _e6000;
                                local_99 = _e6000;
                                local_100 = _e6000;
                                local_106 = _e6000;
                                local_107 = _e6000;
                                let _e6002 = (_e6000 < (_e5955 - 1i));
                                phi_17799_ = _e6002;
                                if _e6002 {
                                    let _e6005 = global.member_16[_e6000];
                                    phi_17799_ = (_e5998 > _e6005);
                                }
                                let _e6008 = phi_17799_;
                                if _e6008 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_25598_ = (_e6000 + 1i);
                                }
                            }
                            let _e6012 = local_96;
                            let _e6014 = global.member_16[_e6012];
                            if (_e5998 > _e6014) {
                                let _e6019 = global_24.member_1[1u];
                                let _e6022 = ((1200f / _e5747) / (0.6f + (6f * _e6019)));
                                let _e6024 = (-(_e6022) * _e6022);
                                phi_25673_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6024 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6024 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6024 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6024 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6024 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6024 * 0.13495277f))));
                                break;
                            }
                            let _e6050 = local_97;
                            let _e6052 = global.member_18[_e6050];
                            let _e6056 = (_e1419 - (_e1426 * max((_e6052 * 2f), 0.004f)));
                            let _e6058 = (_e6056 + (_e1415 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e6062 = local_98;
                                    let _e6064 = global.member_14[_e6062];
                                    let _e6069 = (_e6064 * vec4<f32>(_e6058.x, _e6058.y, _e6058.z, 1f));
                                    let _e6071 = (_e6069.x < 0f);
                                    phi_17988_ = _e6071;
                                    local_105 = _e6064;
                                    local_108 = _e6064;
                                    local_109 = _e6064;
                                    local_110 = _e6064;
                                    if !(_e6071) {
                                        phi_17988_ = (_e6069.x > 1f);
                                    }
                                    let _e6075 = phi_17988_;
                                    phi_17995_ = _e6075;
                                    if !(_e6075) {
                                        phi_17995_ = (_e6069.y < 0f);
                                    }
                                    let _e6080 = phi_17995_;
                                    phi_18002_ = _e6080;
                                    if !(_e6080) {
                                        phi_18002_ = (_e6069.y > 1f);
                                    }
                                    let _e6085 = phi_18002_;
                                    if _e6085 {
                                        phi_25617_ = 1f;
                                        break;
                                    }
                                    let _e6087 = local_99;
                                    let _e6091 = local_100;
                                    let _e6097 = global.member_23;
                                    let _e6098 = _e6097.xy;
                                    let _e6099 = (vec2<f32>(f32((_e6087 & 1i)), f32((_e6091 >> bitcast<u32>(1i)))) * _e6098);
                                    let _e6101 = min(_e6069.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6105 = global.member_25[2u];
                                            local_101 = _e6105;
                                            if (_e6105 <= 0f) {
                                                let _e6109 = global.member_22[2u];
                                                phi_25600_ = _e6109;
                                                break;
                                            }
                                            let _e6112 = global.member_14[0i];
                                            let _e6132 = global.member_25[3u];
                                            phi_25600_ = max((_e6132 * (length(vec3<f32>(_e6064[0].x, _e6064[1].x, _e6064[2].x)) / length(vec3<f32>(_e6112[0].x, _e6112[1].x, _e6112[2].x)))), min(_e6132, 1f));
                                            break;
                                        }
                                    }
                                    let _e6137 = phi_25600_;
                                    let _e6140 = (_e6099 + (_e6069.xy * _e6098));
                                    let _e6142 = global.member_22;
                                    let _e6143 = _e6142.xy;
                                    let _e6144 = (_e6143 * 0.5f);
                                    let _e6145 = (_e6099 + _e6144);
                                    let _e6147 = ((_e6099 + _e6098) - _e6144);
                                    let _e6152 = vec4<f32>(_e6145.x, _e6145.y, _e6147.x, _e6147.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6155 = local_101;
                                            let _e6156 = i32(_e6155);
                                            if (_e6156 > 0i) {
                                                let _e6159 = global_3;
                                                let _e6163 = global.member_10[3u];
                                                let _e6171 = (fract((52.982918f * fract(dot((_e6159.xy + vec2((5.588238f * _e6163))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25616_ = vec2<f32>(cos(_e6171), sin(_e6171));
                                                phi_25614_ = 0f;
                                                phi_25613_ = 0f;
                                                phi_25612_ = 0i;
                                                loop {
                                                    let _e6178 = phi_25616_;
                                                    let _e6180 = phi_25614_;
                                                    let _e6182 = phi_25613_;
                                                    let _e6184 = phi_25612_;
                                                    local_102 = _e6182;
                                                    local_103 = _e6180;
                                                    if (_e6184 < _e6156) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6188 = ((f32(_e6184) + 0.5f) * (1f / f32(_e6156)));
                                                        let _e6192 = (1f - (0.5f * _e6188));
                                                        let _e6197 = clamp((_e6140 + ((_e6178 * sqrt(_e6188)) * (_e6143 * _e6137))), _e6152.xy, _e6152.zw);
                                                        let _e6202 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6197.x, _e6197.y, _e6101).xy, _e6101);
                                                        phi_25616_ = vec2<f32>(((_e6178.x * -0.7373688f) - (_e6178.y * 0.6754903f)), ((_e6178.x * 0.6754903f) + (_e6178.y * -0.7373688f)));
                                                        phi_25614_ = (_e6180 + _e6192);
                                                        phi_25613_ = (_e6182 + (_e6192 * _e6202));
                                                        phi_25612_ = (_e6184 + 1i);
                                                    }
                                                }
                                                let _e6217 = local_102;
                                                let _e6219 = local_103;
                                                phi_25615_ = (_e6217 / _e6219);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6224 = global.member_22[2u];
                                                    let _e6225 = i32(_e6224);
                                                    if (_e6225 <= 0i) {
                                                        let _e6229 = clamp(_e6140, _e6152.xy, _e6152.zw);
                                                        let _e6234 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6229.x, _e6229.y, _e6101).xy, _e6101);
                                                        phi_25611_ = _e6234;
                                                        break;
                                                    }
                                                    let _e6236 = ((_e6140 / _e6143) + vec2<f32>(0.5f, 0.5f));
                                                    let _e6237 = floor(_e6236);
                                                    let _e6238 = (_e6236 - _e6237);
                                                    let _e6240 = (_e6225 == 1i);
                                                    if _e6240 {
                                                        let _e6241 = (_e6238 * 2f);
                                                        local_29[0i] = (vec2<f32>(3f, 3f) - _e6241);
                                                        local_29[1i] = (vec2<f32>(1f, 1f) + _e6241);
                                                        let _e6247 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(2f, 2f) - _e6238) / _e6247) - vec2<f32>(1f, 1f));
                                                        let _e6251 = local_29[1i];
                                                        local_30[1i] = ((_e6238 / _e6251) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e6255 = (_e6238 * 3f);
                                                        local_29[0i] = (vec2<f32>(4f, 4f) - _e6255);
                                                        local_29[1i] = vec2<f32>(7f, 7f);
                                                        local_29[2i] = (vec2<f32>(1f, 1f) + _e6255);
                                                        let _e6263 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(3f, 3f) - (_e6238 * 2f)) / _e6263) - vec2<f32>(2f, 2f));
                                                        let _e6268 = local_29[1i];
                                                        local_30[1i] = ((vec2<f32>(3f, 3f) + _e6238) / _e6268);
                                                        let _e6271 = local_29[2i];
                                                        local_30[2i] = ((_e6238 / _e6271) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e6276 = select(3i, 2i, _e6240);
                                                    phi_25604_ = 0f;
                                                    phi_25601_ = 0i;
                                                    loop {
                                                        let _e6278 = phi_25604_;
                                                        let _e6280 = phi_25601_;
                                                        local_104 = _e6278;
                                                        if (_e6280 < _e6276) {
                                                            phi_25610_ = _e6278;
                                                            phi_25607_ = 0i;
                                                            loop {
                                                                let _e6283 = phi_25610_;
                                                                let _e6285 = phi_25607_;
                                                                local_150 = _e6283;
                                                                if (_e6285 < _e6276) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e6289 = local_30[_e6285][0u];
                                                                    let _e6292 = local_30[_e6280][1u];
                                                                    let _e6298 = clamp((_e6143 * ((_e6237 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6289, _e6292))), _e6152.xy, _e6152.zw);
                                                                    let _e6301 = local_29[_e6285][0u];
                                                                    let _e6304 = local_29[_e6280][1u];
                                                                    let _e6310 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6298.x, _e6298.y, _e6101).xy, _e6101);
                                                                    phi_25610_ = (_e6283 + ((_e6301 * _e6304) * _e6310));
                                                                    phi_25607_ = (_e6285 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9433 = local_150;
                                                            phi_25604_ = _e9433;
                                                            phi_25601_ = (_e6280 + 1i);
                                                        }
                                                    }
                                                    let _e6316 = local_104;
                                                    phi_25611_ = (_e6316 * select(0.0069444445f, 0.0625f, _e6240));
                                                    break;
                                                }
                                            }
                                            let _e6319 = phi_25611_;
                                            phi_25615_ = _e6319;
                                            break;
                                        }
                                    }
                                    let _e6321 = phi_25615_;
                                    phi_25617_ = _e6321;
                                    break;
                                }
                            }
                            let _e6323 = phi_25617_;
                            if (_e6323 <= 0f) {
                                phi_25673_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_25620_ = vec3<f32>(1f, 1f, 1f);
                            phi_25619_ = vec3<f32>(0f, 0f, 0f);
                            phi_25618_ = 0i;
                            loop {
                                let _e6326 = phi_25620_;
                                let _e6328 = phi_25619_;
                                let _e6330 = phi_25618_;
                                local_154 = _e6328;
                                if (_e6330 < 4i) {
                                    local_31 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e6333 = local_31[_e6330];
                                    let _e6337 = global_24.member_1[1u];
                                    let _e6340 = ((_e6333 * 1000f) / (0.6f + (6f * _e6337)));
                                    let _e6342 = (-(_e6340) * _e6340);
                                    let _e6365 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6342 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6342 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6342 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6342 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6342 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6342 * 0.13495277f))));
                                    local_32 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e6368 = local_32[_e6330];
                                    let _e6370 = (_e6056 + (_e1415 * _e6368));
                                    local_151 = _e6365;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6377 = local_105;
                                            let _e6378 = (_e6377 * vec4<f32>(_e6370.x, _e6370.y, _e6370.z, 1f));
                                            let _e6380 = (_e6378.x < 0f);
                                            phi_18517_ = _e6380;
                                            if !(_e6380) {
                                                phi_18517_ = (_e6378.x > 1f);
                                            }
                                            let _e6384 = phi_18517_;
                                            phi_18524_ = _e6384;
                                            if !(_e6384) {
                                                phi_18524_ = (_e6378.y < 0f);
                                            }
                                            let _e6389 = phi_18524_;
                                            phi_18531_ = _e6389;
                                            if !(_e6389) {
                                                phi_18531_ = (_e6378.y > 1f);
                                            }
                                            let _e6394 = phi_18531_;
                                            if _e6394 {
                                                phi_25650_ = 1f;
                                                break;
                                            }
                                            let _e6396 = local_106;
                                            let _e6400 = local_107;
                                            let _e6406 = global.member_23;
                                            let _e6407 = _e6406.xy;
                                            let _e6408 = (vec2<f32>(f32((_e6396 & 1i)), f32((_e6400 >> bitcast<u32>(1i)))) * _e6407);
                                            let _e6410 = min(_e6378.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6414 = global.member_25[2u];
                                                    local_111 = _e6414;
                                                    if (_e6414 <= 0f) {
                                                        let _e6418 = global.member_22[2u];
                                                        phi_25633_ = _e6418;
                                                        break;
                                                    }
                                                    let _e6421 = global.member_14[0i];
                                                    let _e6423 = local_108;
                                                    let _e6427 = local_109;
                                                    let _e6431 = local_110;
                                                    let _e6447 = global.member_25[3u];
                                                    phi_25633_ = max((_e6447 * (length(vec3<f32>(_e6423[0].x, _e6427[1].x, _e6431[2].x)) / length(vec3<f32>(_e6421[0].x, _e6421[1].x, _e6421[2].x)))), min(_e6447, 1f));
                                                    break;
                                                }
                                            }
                                            let _e6452 = phi_25633_;
                                            let _e6455 = (_e6408 + (_e6378.xy * _e6407));
                                            let _e6457 = global.member_22;
                                            let _e6458 = _e6457.xy;
                                            let _e6459 = (_e6458 * 0.5f);
                                            let _e6460 = (_e6408 + _e6459);
                                            let _e6462 = ((_e6408 + _e6407) - _e6459);
                                            let _e6467 = vec4<f32>(_e6460.x, _e6460.y, _e6462.x, _e6462.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6470 = local_111;
                                                    let _e6471 = i32(_e6470);
                                                    if (_e6471 > 0i) {
                                                        let _e6474 = global_3;
                                                        let _e6478 = global.member_10[3u];
                                                        let _e6486 = (fract((52.982918f * fract(dot((_e6474.xy + vec2((5.588238f * _e6478))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_25649_ = vec2<f32>(cos(_e6486), sin(_e6486));
                                                        phi_25647_ = 0f;
                                                        phi_25646_ = 0f;
                                                        phi_25645_ = 0i;
                                                        loop {
                                                            let _e6493 = phi_25649_;
                                                            let _e6495 = phi_25647_;
                                                            let _e6497 = phi_25646_;
                                                            let _e6499 = phi_25645_;
                                                            local_112 = _e6497;
                                                            local_113 = _e6495;
                                                            if (_e6499 < _e6471) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e6503 = ((f32(_e6499) + 0.5f) * (1f / f32(_e6471)));
                                                                let _e6507 = (1f - (0.5f * _e6503));
                                                                let _e6512 = clamp((_e6455 + ((_e6493 * sqrt(_e6503)) * (_e6458 * _e6452))), _e6467.xy, _e6467.zw);
                                                                let _e6517 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6512.x, _e6512.y, _e6410).xy, _e6410);
                                                                phi_25649_ = vec2<f32>(((_e6493.x * -0.7373688f) - (_e6493.y * 0.6754903f)), ((_e6493.x * 0.6754903f) + (_e6493.y * -0.7373688f)));
                                                                phi_25647_ = (_e6495 + _e6507);
                                                                phi_25646_ = (_e6497 + (_e6507 * _e6517));
                                                                phi_25645_ = (_e6499 + 1i);
                                                            }
                                                        }
                                                        let _e6532 = local_112;
                                                        let _e6534 = local_113;
                                                        phi_25648_ = (_e6532 / _e6534);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e6539 = global.member_22[2u];
                                                            let _e6540 = i32(_e6539);
                                                            if (_e6540 <= 0i) {
                                                                let _e6544 = clamp(_e6455, _e6467.xy, _e6467.zw);
                                                                let _e6549 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6544.x, _e6544.y, _e6410).xy, _e6410);
                                                                phi_25644_ = _e6549;
                                                                break;
                                                            }
                                                            let _e6551 = ((_e6455 / _e6458) + vec2<f32>(0.5f, 0.5f));
                                                            let _e6552 = floor(_e6551);
                                                            let _e6553 = (_e6551 - _e6552);
                                                            let _e6555 = (_e6540 == 1i);
                                                            if _e6555 {
                                                                let _e6556 = (_e6553 * 2f);
                                                                local_27[0i] = (vec2<f32>(3f, 3f) - _e6556);
                                                                local_27[1i] = (vec2<f32>(1f, 1f) + _e6556);
                                                                let _e6562 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(2f, 2f) - _e6553) / _e6562) - vec2<f32>(1f, 1f));
                                                                let _e6566 = local_27[1i];
                                                                local_28[1i] = ((_e6553 / _e6566) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e6570 = (_e6553 * 3f);
                                                                local_27[0i] = (vec2<f32>(4f, 4f) - _e6570);
                                                                local_27[1i] = vec2<f32>(7f, 7f);
                                                                local_27[2i] = (vec2<f32>(1f, 1f) + _e6570);
                                                                let _e6578 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(3f, 3f) - (_e6553 * 2f)) / _e6578) - vec2<f32>(2f, 2f));
                                                                let _e6583 = local_27[1i];
                                                                local_28[1i] = ((vec2<f32>(3f, 3f) + _e6553) / _e6583);
                                                                let _e6586 = local_27[2i];
                                                                local_28[2i] = ((_e6553 / _e6586) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e6591 = select(3i, 2i, _e6555);
                                                            phi_25637_ = 0f;
                                                            phi_25634_ = 0i;
                                                            loop {
                                                                let _e6593 = phi_25637_;
                                                                let _e6595 = phi_25634_;
                                                                local_114 = _e6593;
                                                                if (_e6595 < _e6591) {
                                                                    phi_25643_ = _e6593;
                                                                    phi_25640_ = 0i;
                                                                    loop {
                                                                        let _e6598 = phi_25643_;
                                                                        let _e6600 = phi_25640_;
                                                                        local_153 = _e6598;
                                                                        if (_e6600 < _e6591) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e6604 = local_28[_e6600][0u];
                                                                            let _e6607 = local_28[_e6595][1u];
                                                                            let _e6613 = clamp((_e6458 * ((_e6552 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6604, _e6607))), _e6467.xy, _e6467.zw);
                                                                            let _e6616 = local_27[_e6600][0u];
                                                                            let _e6619 = local_27[_e6595][1u];
                                                                            let _e6625 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6613.x, _e6613.y, _e6410).xy, _e6410);
                                                                            phi_25643_ = (_e6598 + ((_e6616 * _e6619) * _e6625));
                                                                            phi_25640_ = (_e6600 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9467 = local_153;
                                                                    phi_25637_ = _e9467;
                                                                    phi_25634_ = (_e6595 + 1i);
                                                                }
                                                            }
                                                            let _e6631 = local_114;
                                                            phi_25644_ = (_e6631 * select(0.0069444445f, 0.0625f, _e6555));
                                                            break;
                                                        }
                                                    }
                                                    let _e6634 = phi_25644_;
                                                    phi_25648_ = _e6634;
                                                    break;
                                                }
                                            }
                                            let _e6636 = phi_25648_;
                                            phi_25650_ = _e6636;
                                            break;
                                        }
                                    }
                                    let _e6638 = phi_25650_;
                                    local_152 = (_e6328 + ((_e6326 - _e6365) * _e6638));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e9443 = local_151;
                                    phi_25620_ = _e9443;
                                    let _e9446 = local_152;
                                    phi_25619_ = _e9446;
                                    phi_25618_ = (_e6330 + 1i);
                                }
                            }
                            let _e9477 = local_154;
                            phi_25673_ = _e9477;
                            break;
                        }
                    }
                    let _e6643 = phi_25673_;
                    phi_25674_ = _e6643;
                } else {
                    let _e6647 = global_24.member_1[1u];
                    let _e6650 = ((1200f / _e5747) / (0.6f + (6f * _e6647)));
                    let _e6652 = (-(_e6650) * _e6650);
                    phi_25674_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6652 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6652 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6652 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6652 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6652 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6652 * 0.13495277f))));
                }
                let _e6677 = phi_25674_;
                let _e6678 = dot(_e1426, _e1415);
                phi_25776_ = (_e5858 + ((_e6677 * _e2213) * (((smoothstep(0.1f, -0.3f, _e6678) * clamp((0.3f - _e6678), 0f, 1f)) * _e5735) * 2f)));
            }
            let _e6689 = phi_25776_;
            let _e6692 = global.member_13[3u];
            phi_25787_ = _e5943;
            phi_25775_ = _e6689;
            if (_e6692 > 0.5f) {
                let _e6695 = global.member_11;
                let _e6700 = global.member_11[3u];
                let _e6702 = global_3;
                let _e6703 = _e6702.xy;
                let _e6705 = global.member_12;
                let _e6710 = global.member_13;
                let _e6713 = clamp(floor((_e6703 * _e6705.xy)), vec2<f32>(0f, 0f), (_e6710.xy - vec2<f32>(1f, 1f)));
                let _e6718 = global.member_12[2u];
                let _e6722 = global.member_12[3u];
                let _e6727 = global.member_13[2u];
                let _e6732 = global.member_13[1u];
                let _e6738 = global.member_13[0u];
                let _e6742 = u32(((((clamp(floor(((log2(max((dot(_e6695.xyz, _e1419) + _e6700), 0.000001f)) * _e6718) + _e6722)), 0f, (_e6727 - 1f)) * _e6732) + _e6713.y) * _e6738) + _e6713.x));
                let _e6749 = global_22.member[(_e6742 >> bitcast<u32>(2i))][(_e6742 & 3u)];
                let _e6750 = (_e6749 & 65535u);
                phi_25818_ = _e5943;
                phi_25777_ = _e6689;
                phi_25706_ = _e6750;
                loop {
                    let _e6754 = phi_25818_;
                    let _e6756 = phi_25777_;
                    let _e6758 = phi_25706_;
                    local_166 = _e6754;
                    local_167 = _e6756;
                    if (_e6758 < (_e6750 + (_e6749 >> bitcast<u32>(16i)))) {
                        let _e6761 = (_e6758 / 3u);
                        let _e6768 = global_23.member[(_e6761 >> bitcast<u32>(2i))][(_e6761 & 3u)];
                        let _e6774 = ((_e6768 >> bitcast<u32>(((_e6758 - (_e6761 * 3u)) * 10u))) & 1023u);
                        let _e6777 = global_18.member[_e6774];
                        let _e6779 = (_e6777.xyz - _e1419);
                        let _e6780 = dot(_e6779, _e6779);
                        let _e6782 = (_e6780 * _e6777.w);
                        let _e6785 = clamp((1f - (_e6782 * _e6782)), 0f, 1f);
                        let _e6788 = (_e6779 * inverseSqrt(max(_e6780, 0.00000001f)));
                        let _e6791 = global_20.member[_e6774];
                        let _e6794 = global_21.member[_e6774];
                        let _e6802 = clamp(((dot(-(_e6788), _e6794.xyz) * _e6791.w) + _e6794.w), 0f, 1f);
                        let _e6809 = (_e6791.xyz * ((((_e6785 * _e6785) * _e6802) * _e6802) / max(_e6780, 0.0001f)));
                        if _e1429 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e6813 = global.member_21[2u];
                                    let _e6814 = u32(_e6813);
                                    if (_e6774 < _e6814) {
                                        let _e6818 = global.member_26[_e6774];
                                        let _e6821 = global.member_15[_e6774];
                                        let _e6830 = (_e6818.z * max((_e6821 * vec4<f32>(_e1419.x, _e1419.y, _e1419.z, 1f)).w, 0f));
                                        let _e6833 = global.member_25[0u];
                                        let _e6839 = global.member_25[1u];
                                        let _e6842 = ((_e1419 + (_e1426 * (_e6830 * _e6833))) + (_e6788 * (_e6830 * _e6839)));
                                        let _e6847 = (_e6821 * vec4<f32>(_e6842.x, _e6842.y, _e6842.z, 1f));
                                        if (_e6847.w <= 0f) {
                                            phi_25855_ = 1f;
                                            break;
                                        }
                                        let _e6852 = (_e6847.xyz / vec3(_e6847.w));
                                        let _e6854 = (_e6852.x < 0f);
                                        phi_19276_ = _e6854;
                                        if !(_e6854) {
                                            phi_19276_ = (_e6852.x > 1f);
                                        }
                                        let _e6858 = phi_19276_;
                                        phi_19283_ = _e6858;
                                        if !(_e6858) {
                                            phi_19283_ = (_e6852.y < 0f);
                                        }
                                        let _e6863 = phi_19283_;
                                        phi_19290_ = _e6863;
                                        if !(_e6863) {
                                            phi_19290_ = (_e6852.y > 1f);
                                        }
                                        let _e6868 = phi_19290_;
                                        phi_19297_ = _e6868;
                                        if !(_e6868) {
                                            phi_19297_ = (_e6852.z > 1f);
                                        }
                                        let _e6873 = phi_19297_;
                                        if _e6873 {
                                            phi_25855_ = 1f;
                                            break;
                                        }
                                        let _e6876 = _e6818.xy;
                                        let _e6878 = global.member_23;
                                        let _e6879 = _e6878.zw;
                                        let _e6882 = global.member_25[3u];
                                        let _e6884 = (_e6876 + (_e6852.xy * _e6879));
                                        let _e6886 = global.member_22;
                                        let _e6887 = _e6886.xy;
                                        let _e6888 = (_e6887 * 0.5f);
                                        let _e6889 = (_e6876 + _e6888);
                                        let _e6891 = ((_e6876 + _e6879) - _e6888);
                                        let _e6896 = vec4<f32>(_e6889.x, _e6889.y, _e6891.x, _e6891.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e6900 = global.member_25[2u];
                                                let _e6901 = i32(_e6900);
                                                if (_e6901 > 0i) {
                                                    let _e6906 = global.member_10[3u];
                                                    let _e6914 = (fract((52.982918f * fract(dot((_e6703 + vec2((5.588238f * _e6906))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_25854_ = vec2<f32>(cos(_e6914), sin(_e6914));
                                                    phi_25852_ = 0f;
                                                    phi_25851_ = 0f;
                                                    phi_25850_ = 0i;
                                                    loop {
                                                        let _e6921 = phi_25854_;
                                                        let _e6923 = phi_25852_;
                                                        let _e6925 = phi_25851_;
                                                        let _e6927 = phi_25850_;
                                                        local_115 = _e6925;
                                                        local_116 = _e6923;
                                                        if (_e6927 < _e6901) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6931 = ((f32(_e6927) + 0.5f) * (1f / f32(_e6901)));
                                                            let _e6935 = (1f - (0.5f * _e6931));
                                                            let _e6940 = clamp((_e6884 + ((_e6921 * sqrt(_e6931)) * (_e6887 * _e6882))), _e6896.xy, _e6896.zw);
                                                            let _e6945 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6940.x, _e6940.y, _e6852.z).xy, _e6852.z);
                                                            phi_25854_ = vec2<f32>(((_e6921.x * -0.7373688f) - (_e6921.y * 0.6754903f)), ((_e6921.x * 0.6754903f) + (_e6921.y * -0.7373688f)));
                                                            phi_25852_ = (_e6923 + _e6935);
                                                            phi_25851_ = (_e6925 + (_e6935 * _e6945));
                                                            phi_25850_ = (_e6927 + 1i);
                                                        }
                                                    }
                                                    let _e6960 = local_115;
                                                    let _e6962 = local_116;
                                                    phi_25853_ = (_e6960 / _e6962);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e6967 = global.member_22[2u];
                                                        let _e6968 = i32(_e6967);
                                                        if (_e6968 <= 0i) {
                                                            let _e6972 = clamp(_e6884, _e6896.xy, _e6896.zw);
                                                            let _e6977 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6972.x, _e6972.y, _e6852.z).xy, _e6852.z);
                                                            phi_25849_ = _e6977;
                                                            break;
                                                        }
                                                        let _e6979 = ((_e6884 / _e6887) + vec2<f32>(0.5f, 0.5f));
                                                        let _e6980 = floor(_e6979);
                                                        let _e6981 = (_e6979 - _e6980);
                                                        let _e6983 = (_e6968 == 1i);
                                                        if _e6983 {
                                                            let _e6984 = (_e6981 * 2f);
                                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e6984);
                                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e6984);
                                                            let _e6990 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e6981) / _e6990) - vec2<f32>(1f, 1f));
                                                            let _e6994 = local_23[1i];
                                                            local_24[1i] = ((_e6981 / _e6994) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e6998 = (_e6981 * 3f);
                                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e6998);
                                                            local_23[1i] = vec2<f32>(7f, 7f);
                                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e6998);
                                                            let _e7006 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e6981 * 2f)) / _e7006) - vec2<f32>(2f, 2f));
                                                            let _e7011 = local_23[1i];
                                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e6981) / _e7011);
                                                            let _e7014 = local_23[2i];
                                                            local_24[2i] = ((_e6981 / _e7014) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e7019 = select(3i, 2i, _e6983);
                                                        phi_25842_ = 0f;
                                                        phi_25839_ = 0i;
                                                        loop {
                                                            let _e7021 = phi_25842_;
                                                            let _e7023 = phi_25839_;
                                                            local_117 = _e7021;
                                                            if (_e7023 < _e7019) {
                                                                phi_25848_ = _e7021;
                                                                phi_25845_ = 0i;
                                                                loop {
                                                                    let _e7026 = phi_25848_;
                                                                    let _e7028 = phi_25845_;
                                                                    local_157 = _e7026;
                                                                    if (_e7028 < _e7019) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e7032 = local_24[_e7028][0u];
                                                                        let _e7035 = local_24[_e7023][1u];
                                                                        let _e7041 = clamp((_e6887 * ((_e6980 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7032, _e7035))), _e6896.xy, _e6896.zw);
                                                                        let _e7044 = local_23[_e7028][0u];
                                                                        let _e7047 = local_23[_e7023][1u];
                                                                        let _e7053 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7041.x, _e7041.y, _e6852.z).xy, _e6852.z);
                                                                        phi_25848_ = (_e7026 + ((_e7044 * _e7047) * _e7053));
                                                                        phi_25845_ = (_e7028 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9499 = local_157;
                                                                phi_25842_ = _e9499;
                                                                phi_25839_ = (_e7023 + 1i);
                                                            }
                                                        }
                                                        let _e7059 = local_117;
                                                        phi_25849_ = (_e7059 * select(0.0069444445f, 0.0625f, _e6983));
                                                        break;
                                                    }
                                                }
                                                let _e7062 = phi_25849_;
                                                phi_25853_ = _e7062;
                                                break;
                                            }
                                        }
                                        let _e7064 = phi_25853_;
                                        phi_25855_ = _e7064;
                                        break;
                                    }
                                    let _e7065 = (_e6774 - _e6814);
                                    let _e7068 = global.member_21[3u];
                                    if (_e7065 >= u32(_e7068)) {
                                        phi_25855_ = 1f;
                                        break;
                                    }
                                    let _e7073 = global.member_27[_e7065];
                                    let _e7076 = global.member_28[_e7065];
                                    let _e7078 = _e7073.xyz;
                                    let _e7081 = (_e7073.w * length((_e1419 - _e7078)));
                                    let _e7084 = global.member_25[0u];
                                    let _e7090 = global.member_25[1u];
                                    let _e7094 = (((_e1419 + (_e1426 * (_e7081 * _e7084))) + (_e6788 * (_e7081 * _e7090))) - _e7078);
                                    let _e7095 = abs(_e7094);
                                    let _e7098 = (_e7095.x >= _e7095.y);
                                    phi_19369_ = _e7098;
                                    if _e7098 {
                                        phi_19369_ = (_e7095.x >= _e7095.z);
                                    }
                                    let _e7102 = phi_19369_;
                                    if _e7102 {
                                        phi_25821_ = select(1i, 0i, (_e7094.x > 0f));
                                        phi_25819_ = _e7095.x;
                                    } else {
                                        let _e7107 = (_e7095.y >= _e7095.z);
                                        if _e7107 {
                                            phi_25822_ = select(3i, 2i, (_e7094.y > 0f));
                                        } else {
                                            phi_25822_ = select(5i, 4i, (_e7094.z > 0f));
                                        }
                                        let _e7115 = phi_25822_;
                                        phi_25821_ = _e7115;
                                        phi_25819_ = select(_e7095.z, _e7095.y, _e7107);
                                    }
                                    let _e7118 = phi_25821_;
                                    let _e7120 = phi_25819_;
                                    if (_e7120 <= 0f) {
                                        phi_25855_ = 1f;
                                        break;
                                    }
                                    local_25 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e7123 = local_25[_e7118];
                                    local_26 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e7126 = local_26[_e7118];
                                    let _e7131 = global.member_24[2u];
                                    let _e7134 = (vec2<f32>(dot(_e7094, _e7123), dot(_e7094, _e7126)) / vec2((_e7120 * _e7131)));
                                    let _e7138 = (_e7076.z + (_e7076.w / _e7120));
                                    if (_e7138 > 1f) {
                                        phi_25855_ = 1f;
                                        break;
                                    }
                                    let _e7153 = global.member_24;
                                    let _e7154 = _e7153.xy;
                                    let _e7156 = (_e7076.xy + (vec2<f32>(f32((_e7118 - (i32(floor((f32(_e7118) / f32(3i)))) * 3i))), f32((_e7118 / 3i))) * _e7154));
                                    let _e7166 = global.member_25[3u];
                                    let _e7168 = (_e7156 + (vec2<f32>((0.5f + (0.5f * _e7134.x)), (0.5f - (0.5f * _e7134.y))) * _e7154));
                                    let _e7170 = global.member_22;
                                    let _e7171 = _e7170.xy;
                                    let _e7172 = (_e7171 * 0.5f);
                                    let _e7173 = (_e7156 + _e7172);
                                    let _e7175 = ((_e7156 + _e7154) - _e7172);
                                    let _e7180 = vec4<f32>(_e7173.x, _e7173.y, _e7175.x, _e7175.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7184 = global.member_25[2u];
                                            let _e7185 = i32(_e7184);
                                            if (_e7185 > 0i) {
                                                let _e7190 = global.member_10[3u];
                                                let _e7198 = (fract((52.982918f * fract(dot((_e6703 + vec2((5.588238f * _e7190))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25838_ = vec2<f32>(cos(_e7198), sin(_e7198));
                                                phi_25836_ = 0f;
                                                phi_25835_ = 0f;
                                                phi_25834_ = 0i;
                                                loop {
                                                    let _e7205 = phi_25838_;
                                                    let _e7207 = phi_25836_;
                                                    let _e7209 = phi_25835_;
                                                    let _e7211 = phi_25834_;
                                                    local_118 = _e7209;
                                                    local_119 = _e7207;
                                                    if (_e7211 < _e7185) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7215 = ((f32(_e7211) + 0.5f) * (1f / f32(_e7185)));
                                                        let _e7219 = (1f - (0.5f * _e7215));
                                                        let _e7224 = clamp((_e7168 + ((_e7205 * sqrt(_e7215)) * (_e7171 * _e7166))), _e7180.xy, _e7180.zw);
                                                        let _e7229 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7224.x, _e7224.y, _e7138).xy, _e7138);
                                                        phi_25838_ = vec2<f32>(((_e7205.x * -0.7373688f) - (_e7205.y * 0.6754903f)), ((_e7205.x * 0.6754903f) + (_e7205.y * -0.7373688f)));
                                                        phi_25836_ = (_e7207 + _e7219);
                                                        phi_25835_ = (_e7209 + (_e7219 * _e7229));
                                                        phi_25834_ = (_e7211 + 1i);
                                                    }
                                                }
                                                let _e7244 = local_118;
                                                let _e7246 = local_119;
                                                phi_25837_ = (_e7244 / _e7246);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7251 = global.member_22[2u];
                                                    let _e7252 = i32(_e7251);
                                                    if (_e7252 <= 0i) {
                                                        let _e7256 = clamp(_e7168, _e7180.xy, _e7180.zw);
                                                        let _e7261 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7256.x, _e7256.y, _e7138).xy, _e7138);
                                                        phi_25833_ = _e7261;
                                                        break;
                                                    }
                                                    let _e7263 = ((_e7168 / _e7171) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7264 = floor(_e7263);
                                                    let _e7265 = (_e7263 - _e7264);
                                                    let _e7267 = (_e7252 == 1i);
                                                    if _e7267 {
                                                        let _e7268 = (_e7265 * 2f);
                                                        local_21[0i] = (vec2<f32>(3f, 3f) - _e7268);
                                                        local_21[1i] = (vec2<f32>(1f, 1f) + _e7268);
                                                        let _e7274 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(2f, 2f) - _e7265) / _e7274) - vec2<f32>(1f, 1f));
                                                        let _e7278 = local_21[1i];
                                                        local_22[1i] = ((_e7265 / _e7278) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7282 = (_e7265 * 3f);
                                                        local_21[0i] = (vec2<f32>(4f, 4f) - _e7282);
                                                        local_21[1i] = vec2<f32>(7f, 7f);
                                                        local_21[2i] = (vec2<f32>(1f, 1f) + _e7282);
                                                        let _e7290 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(3f, 3f) - (_e7265 * 2f)) / _e7290) - vec2<f32>(2f, 2f));
                                                        let _e7295 = local_21[1i];
                                                        local_22[1i] = ((vec2<f32>(3f, 3f) + _e7265) / _e7295);
                                                        let _e7298 = local_21[2i];
                                                        local_22[2i] = ((_e7265 / _e7298) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7303 = select(3i, 2i, _e7267);
                                                    phi_25826_ = 0f;
                                                    phi_25823_ = 0i;
                                                    loop {
                                                        let _e7305 = phi_25826_;
                                                        let _e7307 = phi_25823_;
                                                        local_120 = _e7305;
                                                        if (_e7307 < _e7303) {
                                                            phi_25832_ = _e7305;
                                                            phi_25829_ = 0i;
                                                            loop {
                                                                let _e7310 = phi_25832_;
                                                                let _e7312 = phi_25829_;
                                                                local_158 = _e7310;
                                                                if (_e7312 < _e7303) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7316 = local_22[_e7312][0u];
                                                                    let _e7319 = local_22[_e7307][1u];
                                                                    let _e7325 = clamp((_e7171 * ((_e7264 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7316, _e7319))), _e7180.xy, _e7180.zw);
                                                                    let _e7328 = local_21[_e7312][0u];
                                                                    let _e7331 = local_21[_e7307][1u];
                                                                    let _e7337 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7325.x, _e7325.y, _e7138).xy, _e7138);
                                                                    phi_25832_ = (_e7310 + ((_e7328 * _e7331) * _e7337));
                                                                    phi_25829_ = (_e7312 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9518 = local_158;
                                                            phi_25826_ = _e9518;
                                                            phi_25823_ = (_e7307 + 1i);
                                                        }
                                                    }
                                                    let _e7343 = local_120;
                                                    phi_25833_ = (_e7343 * select(0.0069444445f, 0.0625f, _e7267));
                                                    break;
                                                }
                                            }
                                            let _e7346 = phi_25833_;
                                            phi_25837_ = _e7346;
                                            break;
                                        }
                                    }
                                    let _e7348 = phi_25837_;
                                    phi_25855_ = _e7348;
                                    break;
                                }
                            }
                            let _e7350 = phi_25855_;
                            phi_25856_ = _e7350;
                        } else {
                            phi_25856_ = 1f;
                        }
                        let _e7352 = phi_25856_;
                        let _e7354 = dot(_e5786, _e6788);
                        let _e7356 = vec3<f32>(dot(_e5779, _e6788), _e7354, dot(_e5793, _e6788));
                        if _e5730 {
                            let _e7357 = clamp(_e7356, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e7361 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e7357 * _e7357)), vec3<f32>(0f, 0f, 0f)));
                            phi_25858_ = vec3<f32>(0f, 0f, 0f);
                            phi_25857_ = 0i;
                            loop {
                                let _e7363 = phi_25858_;
                                let _e7365 = phi_25857_;
                                local_121 = _e7363;
                                if (_e7365 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7370 = local_3[_e7365];
                                    let _e7373 = local_2[_e7365];
                                    let _e7377 = local_3[_e7365];
                                    let _e7379 = local_2[_e7365];
                                    let _e7387 = local_1[_e7365];
                                    let _e7390 = local[_e7365];
                                    let _e7394 = local_1[_e7365];
                                    let _e7396 = local[_e7365];
                                    phi_25858_ = (_e7363 + ((((max(_e7357, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e7357 * _e7370) - (_e7361 * _e7373)), vec3<f32>(0f, 0f, 0f)) + max(((_e7357 * _e7377) + (_e7361 * _e7379)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e7357 * _e7387) - (_e7361 * _e7390)), vec3<f32>(0f, 0f, 0f)) + max(((_e7357 * _e7394) + (_e7361 * _e7396)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e7365 == 0i))));
                                    phi_25857_ = (_e7365 + 1i);
                                }
                            }
                            let _e7410 = local_121;
                            phi_25859_ = mix(max(_e7356, vec3<f32>(0f, 0f, 0f)), _e7410, _e5718);
                        } else {
                            phi_25859_ = vec3(max(_e7354, 0f));
                        }
                        let _e7415 = phi_25859_;
                        let _e7418 = (_e6756 + ((_e7415 * _e6809) * _e7352));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7421 = normalize((_e6788 + _e1421));
                                let _e7423 = clamp(dot(_e5707, _e6788), 0f, 1f);
                                if (_e7423 <= 0f) {
                                    phi_25907_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e7426 = clamp(dot(_e5707, _e7421), 0f, 1f);
                                let _e7436 = global_24.member_2[0u];
                                let _e7438 = clamp((_e3338 * _e7436), 0.045f, 1f);
                                let _e7439 = (_e7438 * _e7438);
                                let _e7440 = (_e7439 * _e7439);
                                let _e7441 = (_e7426 * _e7426);
                                let _e7444 = ((_e7441 * (_e7440 - 1f)) + 1f);
                                let _e7448 = (_e5709 * _e5709);
                                let _e7449 = (1f - _e7440);
                                let _e7454 = (_e7423 * _e7423);
                                let _e7462 = ((_e7440 / ((3.1415927f * _e7444) * _e7444)) * (0.5f / max(((_e7423 * sqrt(((_e7448 * _e7449) + _e7440))) + (_e5709 * sqrt(((_e7454 * _e7449) + _e7440)))), 0.00001f)));
                                let _e7465 = global_24.member_2[3u];
                                phi_25906_ = _e7462;
                                if (_e7465 > 0.5f) {
                                    let _e7469 = global_24.member_2[1u];
                                    let _e7471 = clamp((_e3338 * _e7469), 0.045f, 1f);
                                    let _e7472 = (_e7471 * _e7471);
                                    let _e7473 = (_e7472 * _e7472);
                                    let _e7476 = ((_e7441 * (_e7473 - 1f)) + 1f);
                                    let _e7480 = (1f - _e7473);
                                    let _e7495 = global_24.member_2[2u];
                                    phi_25906_ = mix(_e7462, ((_e7473 / ((3.1415927f * _e7476) * _e7476)) * (0.5f / max(((_e7423 * sqrt(((_e7448 * _e7480) + _e7473))) + (_e5709 * sqrt(((_e7454 * _e7480) + _e7473)))), 0.00001f))), _e7495);
                                }
                                let _e7498 = phi_25906_;
                                phi_25907_ = ((_e5713 + ((vec3<f32>(1f, 1f, 1f) - _e5713) * pow((1f - clamp(dot(_e1421, _e7421), 0f, 1f)), 5f))) * ((_e7498 * 3.1415927f) * _e7423));
                                break;
                            }
                        }
                        let _e7503 = phi_25907_;
                        local_155 = (_e6754 + ((_e7503 * _e6809) * _e7352));
                        phi_16226_ = _e5736;
                        if _e5736 {
                            phi_16226_ = (dot(_e1426, _e6788) < 0.1f);
                        }
                        let _e7510 = phi_16226_;
                        phi_27080_ = _e7418;
                        if _e7510 {
                            if _e1429 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7514 = global.member_21[2u];
                                        let _e7517 = global.member_21[3u];
                                        if (_e6774 >= u32((_e7514 + _e7517))) {
                                            let _e7524 = global_24.member_1[1u];
                                            let _e7527 = ((1200f / _e5747) / (0.6f + (6f * _e7524)));
                                            let _e7529 = (-(_e7527) * _e7527);
                                            phi_26050_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7529 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7529 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7529 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7529 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7529 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7529 * 0.13495277f))));
                                            break;
                                        }
                                        let _e7554 = (_e1419 - (_e1426 * 0.004f));
                                        let _e7556 = (_e7554 + (_e6788 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7558 = u32(_e7514);
                                                let _e7559 = (_e6774 < _e7558);
                                                local_128 = _e7559;
                                                local_132 = _e7558;
                                                if _e7559 {
                                                    let _e7562 = global.member_26[_e6774];
                                                    let _e7565 = global.member_15[_e6774];
                                                    let _e7574 = (_e7562.z * max((_e7565 * vec4<f32>(_e7556.x, _e7556.y, _e7556.z, 1f)).w, 0f));
                                                    let _e7577 = global.member_25[0u];
                                                    let _e7583 = global.member_25[1u];
                                                    let _e7586 = ((_e7556 + (_e1426 * (_e7574 * _e7577))) + (_e6788 * (_e7574 * _e7583)));
                                                    let _e7591 = (_e7565 * vec4<f32>(_e7586.x, _e7586.y, _e7586.z, 1f));
                                                    if (_e7591.w <= 0f) {
                                                        phi_25969_ = 1f;
                                                        break;
                                                    }
                                                    let _e7596 = (_e7591.xyz / vec3(_e7591.w));
                                                    let _e7598 = (_e7596.x < 0f);
                                                    phi_20743_ = _e7598;
                                                    if !(_e7598) {
                                                        phi_20743_ = (_e7596.x > 1f);
                                                    }
                                                    let _e7602 = phi_20743_;
                                                    phi_20750_ = _e7602;
                                                    if !(_e7602) {
                                                        phi_20750_ = (_e7596.y < 0f);
                                                    }
                                                    let _e7607 = phi_20750_;
                                                    phi_20757_ = _e7607;
                                                    if !(_e7607) {
                                                        phi_20757_ = (_e7596.y > 1f);
                                                    }
                                                    let _e7612 = phi_20757_;
                                                    phi_20764_ = _e7612;
                                                    if !(_e7612) {
                                                        phi_20764_ = (_e7596.z > 1f);
                                                    }
                                                    let _e7617 = phi_20764_;
                                                    if _e7617 {
                                                        phi_25969_ = 1f;
                                                        break;
                                                    }
                                                    let _e7620 = _e7562.xy;
                                                    let _e7622 = global.member_23;
                                                    let _e7623 = _e7622.zw;
                                                    let _e7626 = global.member_25[3u];
                                                    let _e7628 = (_e7620 + (_e7596.xy * _e7623));
                                                    let _e7630 = global.member_22;
                                                    let _e7631 = _e7630.xy;
                                                    let _e7632 = (_e7631 * 0.5f);
                                                    let _e7633 = (_e7620 + _e7632);
                                                    let _e7635 = ((_e7620 + _e7623) - _e7632);
                                                    let _e7640 = vec4<f32>(_e7633.x, _e7633.y, _e7635.x, _e7635.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e7644 = global.member_25[2u];
                                                            let _e7645 = i32(_e7644);
                                                            if (_e7645 > 0i) {
                                                                let _e7650 = global.member_10[3u];
                                                                let _e7658 = (fract((52.982918f * fract(dot((_e6703 + vec2((5.588238f * _e7650))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_25968_ = vec2<f32>(cos(_e7658), sin(_e7658));
                                                                phi_25966_ = 0f;
                                                                phi_25965_ = 0f;
                                                                phi_25964_ = 0i;
                                                                loop {
                                                                    let _e7665 = phi_25968_;
                                                                    let _e7667 = phi_25966_;
                                                                    let _e7669 = phi_25965_;
                                                                    let _e7671 = phi_25964_;
                                                                    local_122 = _e7669;
                                                                    local_123 = _e7667;
                                                                    if (_e7671 < _e7645) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e7675 = ((f32(_e7671) + 0.5f) * (1f / f32(_e7645)));
                                                                        let _e7679 = (1f - (0.5f * _e7675));
                                                                        let _e7684 = clamp((_e7628 + ((_e7665 * sqrt(_e7675)) * (_e7631 * _e7626))), _e7640.xy, _e7640.zw);
                                                                        let _e7689 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7684.x, _e7684.y, _e7596.z).xy, _e7596.z);
                                                                        phi_25968_ = vec2<f32>(((_e7665.x * -0.7373688f) - (_e7665.y * 0.6754903f)), ((_e7665.x * 0.6754903f) + (_e7665.y * -0.7373688f)));
                                                                        phi_25966_ = (_e7667 + _e7679);
                                                                        phi_25965_ = (_e7669 + (_e7679 * _e7689));
                                                                        phi_25964_ = (_e7671 + 1i);
                                                                    }
                                                                }
                                                                let _e7704 = local_122;
                                                                let _e7706 = local_123;
                                                                phi_25967_ = (_e7704 / _e7706);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e7711 = global.member_22[2u];
                                                                    let _e7712 = i32(_e7711);
                                                                    if (_e7712 <= 0i) {
                                                                        let _e7716 = clamp(_e7628, _e7640.xy, _e7640.zw);
                                                                        let _e7721 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7716.x, _e7716.y, _e7596.z).xy, _e7596.z);
                                                                        phi_25963_ = _e7721;
                                                                        break;
                                                                    }
                                                                    let _e7723 = ((_e7628 / _e7631) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e7724 = floor(_e7723);
                                                                    let _e7725 = (_e7723 - _e7724);
                                                                    let _e7727 = (_e7712 == 1i);
                                                                    if _e7727 {
                                                                        let _e7728 = (_e7725 * 2f);
                                                                        local_15[0i] = (vec2<f32>(3f, 3f) - _e7728);
                                                                        local_15[1i] = (vec2<f32>(1f, 1f) + _e7728);
                                                                        let _e7734 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(2f, 2f) - _e7725) / _e7734) - vec2<f32>(1f, 1f));
                                                                        let _e7738 = local_15[1i];
                                                                        local_16[1i] = ((_e7725 / _e7738) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e7742 = (_e7725 * 3f);
                                                                        local_15[0i] = (vec2<f32>(4f, 4f) - _e7742);
                                                                        local_15[1i] = vec2<f32>(7f, 7f);
                                                                        local_15[2i] = (vec2<f32>(1f, 1f) + _e7742);
                                                                        let _e7750 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(3f, 3f) - (_e7725 * 2f)) / _e7750) - vec2<f32>(2f, 2f));
                                                                        let _e7755 = local_15[1i];
                                                                        local_16[1i] = ((vec2<f32>(3f, 3f) + _e7725) / _e7755);
                                                                        let _e7758 = local_15[2i];
                                                                        local_16[2i] = ((_e7725 / _e7758) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e7763 = select(3i, 2i, _e7727);
                                                                    phi_25956_ = 0f;
                                                                    phi_25953_ = 0i;
                                                                    loop {
                                                                        let _e7765 = phi_25956_;
                                                                        let _e7767 = phi_25953_;
                                                                        local_124 = _e7765;
                                                                        if (_e7767 < _e7763) {
                                                                            phi_25962_ = _e7765;
                                                                            phi_25959_ = 0i;
                                                                            loop {
                                                                                let _e7770 = phi_25962_;
                                                                                let _e7772 = phi_25959_;
                                                                                local_159 = _e7770;
                                                                                if (_e7772 < _e7763) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e7776 = local_16[_e7772][0u];
                                                                                    let _e7779 = local_16[_e7767][1u];
                                                                                    let _e7785 = clamp((_e7631 * ((_e7724 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7776, _e7779))), _e7640.xy, _e7640.zw);
                                                                                    let _e7788 = local_15[_e7772][0u];
                                                                                    let _e7791 = local_15[_e7767][1u];
                                                                                    let _e7797 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7785.x, _e7785.y, _e7596.z).xy, _e7596.z);
                                                                                    phi_25962_ = (_e7770 + ((_e7788 * _e7791) * _e7797));
                                                                                    phi_25959_ = (_e7772 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9546 = local_159;
                                                                            phi_25956_ = _e9546;
                                                                            phi_25953_ = (_e7767 + 1i);
                                                                        }
                                                                    }
                                                                    let _e7803 = local_124;
                                                                    phi_25963_ = (_e7803 * select(0.0069444445f, 0.0625f, _e7727));
                                                                    break;
                                                                }
                                                            }
                                                            let _e7806 = phi_25963_;
                                                            phi_25967_ = _e7806;
                                                            break;
                                                        }
                                                    }
                                                    let _e7808 = phi_25967_;
                                                    phi_25969_ = _e7808;
                                                    break;
                                                }
                                                let _e7809 = (_e6774 - _e7558);
                                                if (_e7809 >= u32(_e7517)) {
                                                    phi_25969_ = 1f;
                                                    break;
                                                }
                                                let _e7814 = global.member_27[_e7809];
                                                let _e7817 = global.member_28[_e7809];
                                                let _e7819 = _e7814.xyz;
                                                let _e7822 = (_e7814.w * length((_e7556 - _e7819)));
                                                let _e7825 = global.member_25[0u];
                                                let _e7831 = global.member_25[1u];
                                                let _e7835 = (((_e7556 + (_e1426 * (_e7822 * _e7825))) + (_e6788 * (_e7822 * _e7831))) - _e7819);
                                                let _e7836 = abs(_e7835);
                                                let _e7839 = (_e7836.x >= _e7836.y);
                                                phi_20836_ = _e7839;
                                                if _e7839 {
                                                    phi_20836_ = (_e7836.x >= _e7836.z);
                                                }
                                                let _e7843 = phi_20836_;
                                                if _e7843 {
                                                    phi_25935_ = select(1i, 0i, (_e7835.x > 0f));
                                                    phi_25933_ = _e7836.x;
                                                } else {
                                                    let _e7848 = (_e7836.y >= _e7836.z);
                                                    if _e7848 {
                                                        phi_25936_ = select(3i, 2i, (_e7835.y > 0f));
                                                    } else {
                                                        phi_25936_ = select(5i, 4i, (_e7835.z > 0f));
                                                    }
                                                    let _e7856 = phi_25936_;
                                                    phi_25935_ = _e7856;
                                                    phi_25933_ = select(_e7836.z, _e7836.y, _e7848);
                                                }
                                                let _e7859 = phi_25935_;
                                                let _e7861 = phi_25933_;
                                                if (_e7861 <= 0f) {
                                                    phi_25969_ = 1f;
                                                    break;
                                                }
                                                local_17 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e7864 = local_17[_e7859];
                                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e7867 = local_18[_e7859];
                                                let _e7872 = global.member_24[2u];
                                                let _e7875 = (vec2<f32>(dot(_e7835, _e7864), dot(_e7835, _e7867)) / vec2((_e7861 * _e7872)));
                                                let _e7879 = (_e7817.z + (_e7817.w / _e7861));
                                                if (_e7879 > 1f) {
                                                    phi_25969_ = 1f;
                                                    break;
                                                }
                                                let _e7894 = global.member_24;
                                                let _e7895 = _e7894.xy;
                                                let _e7897 = (_e7817.xy + (vec2<f32>(f32((_e7859 - (i32(floor((f32(_e7859) / f32(3i)))) * 3i))), f32((_e7859 / 3i))) * _e7895));
                                                let _e7907 = global.member_25[3u];
                                                let _e7909 = (_e7897 + (vec2<f32>((0.5f + (0.5f * _e7875.x)), (0.5f - (0.5f * _e7875.y))) * _e7895));
                                                let _e7911 = global.member_22;
                                                let _e7912 = _e7911.xy;
                                                let _e7913 = (_e7912 * 0.5f);
                                                let _e7914 = (_e7897 + _e7913);
                                                let _e7916 = ((_e7897 + _e7895) - _e7913);
                                                let _e7921 = vec4<f32>(_e7914.x, _e7914.y, _e7916.x, _e7916.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7925 = global.member_25[2u];
                                                        let _e7926 = i32(_e7925);
                                                        if (_e7926 > 0i) {
                                                            let _e7931 = global.member_10[3u];
                                                            let _e7939 = (fract((52.982918f * fract(dot((_e6703 + vec2((5.588238f * _e7931))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_25952_ = vec2<f32>(cos(_e7939), sin(_e7939));
                                                            phi_25950_ = 0f;
                                                            phi_25949_ = 0f;
                                                            phi_25948_ = 0i;
                                                            loop {
                                                                let _e7946 = phi_25952_;
                                                                let _e7948 = phi_25950_;
                                                                let _e7950 = phi_25949_;
                                                                let _e7952 = phi_25948_;
                                                                local_125 = _e7950;
                                                                local_126 = _e7948;
                                                                if (_e7952 < _e7926) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7956 = ((f32(_e7952) + 0.5f) * (1f / f32(_e7926)));
                                                                    let _e7960 = (1f - (0.5f * _e7956));
                                                                    let _e7965 = clamp((_e7909 + ((_e7946 * sqrt(_e7956)) * (_e7912 * _e7907))), _e7921.xy, _e7921.zw);
                                                                    let _e7970 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7965.x, _e7965.y, _e7879).xy, _e7879);
                                                                    phi_25952_ = vec2<f32>(((_e7946.x * -0.7373688f) - (_e7946.y * 0.6754903f)), ((_e7946.x * 0.6754903f) + (_e7946.y * -0.7373688f)));
                                                                    phi_25950_ = (_e7948 + _e7960);
                                                                    phi_25949_ = (_e7950 + (_e7960 * _e7970));
                                                                    phi_25948_ = (_e7952 + 1i);
                                                                }
                                                            }
                                                            let _e7985 = local_125;
                                                            let _e7987 = local_126;
                                                            phi_25951_ = (_e7985 / _e7987);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e7992 = global.member_22[2u];
                                                                let _e7993 = i32(_e7992);
                                                                if (_e7993 <= 0i) {
                                                                    let _e7997 = clamp(_e7909, _e7921.xy, _e7921.zw);
                                                                    let _e8002 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7997.x, _e7997.y, _e7879).xy, _e7879);
                                                                    phi_25947_ = _e8002;
                                                                    break;
                                                                }
                                                                let _e8004 = ((_e7909 / _e7912) + vec2<f32>(0.5f, 0.5f));
                                                                let _e8005 = floor(_e8004);
                                                                let _e8006 = (_e8004 - _e8005);
                                                                let _e8008 = (_e7993 == 1i);
                                                                if _e8008 {
                                                                    let _e8009 = (_e8006 * 2f);
                                                                    local_13[0i] = (vec2<f32>(3f, 3f) - _e8009);
                                                                    local_13[1i] = (vec2<f32>(1f, 1f) + _e8009);
                                                                    let _e8015 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(2f, 2f) - _e8006) / _e8015) - vec2<f32>(1f, 1f));
                                                                    let _e8019 = local_13[1i];
                                                                    local_14[1i] = ((_e8006 / _e8019) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e8023 = (_e8006 * 3f);
                                                                    local_13[0i] = (vec2<f32>(4f, 4f) - _e8023);
                                                                    local_13[1i] = vec2<f32>(7f, 7f);
                                                                    local_13[2i] = (vec2<f32>(1f, 1f) + _e8023);
                                                                    let _e8031 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(3f, 3f) - (_e8006 * 2f)) / _e8031) - vec2<f32>(2f, 2f));
                                                                    let _e8036 = local_13[1i];
                                                                    local_14[1i] = ((vec2<f32>(3f, 3f) + _e8006) / _e8036);
                                                                    let _e8039 = local_13[2i];
                                                                    local_14[2i] = ((_e8006 / _e8039) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e8044 = select(3i, 2i, _e8008);
                                                                phi_25940_ = 0f;
                                                                phi_25937_ = 0i;
                                                                loop {
                                                                    let _e8046 = phi_25940_;
                                                                    let _e8048 = phi_25937_;
                                                                    local_127 = _e8046;
                                                                    if (_e8048 < _e8044) {
                                                                        phi_25946_ = _e8046;
                                                                        phi_25943_ = 0i;
                                                                        loop {
                                                                            let _e8051 = phi_25946_;
                                                                            let _e8053 = phi_25943_;
                                                                            local_160 = _e8051;
                                                                            if (_e8053 < _e8044) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e8057 = local_14[_e8053][0u];
                                                                                let _e8060 = local_14[_e8048][1u];
                                                                                let _e8066 = clamp((_e7912 * ((_e8005 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8057, _e8060))), _e7921.xy, _e7921.zw);
                                                                                let _e8069 = local_13[_e8053][0u];
                                                                                let _e8072 = local_13[_e8048][1u];
                                                                                let _e8078 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8066.x, _e8066.y, _e7879).xy, _e7879);
                                                                                phi_25946_ = (_e8051 + ((_e8069 * _e8072) * _e8078));
                                                                                phi_25943_ = (_e8053 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9565 = local_160;
                                                                        phi_25940_ = _e9565;
                                                                        phi_25937_ = (_e8048 + 1i);
                                                                    }
                                                                }
                                                                let _e8084 = local_127;
                                                                phi_25947_ = (_e8084 * select(0.0069444445f, 0.0625f, _e8008));
                                                                break;
                                                            }
                                                        }
                                                        let _e8087 = phi_25947_;
                                                        phi_25951_ = _e8087;
                                                        break;
                                                    }
                                                }
                                                let _e8089 = phi_25951_;
                                                phi_25969_ = _e8089;
                                                break;
                                            }
                                        }
                                        let _e8091 = phi_25969_;
                                        if (_e8091 <= 0f) {
                                            phi_26050_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_25972_ = vec3<f32>(1f, 1f, 1f);
                                        phi_25971_ = vec3<f32>(0f, 0f, 0f);
                                        phi_25970_ = 0i;
                                        loop {
                                            let _e8094 = phi_25972_;
                                            let _e8096 = phi_25971_;
                                            let _e8098 = phi_25970_;
                                            local_165 = _e8096;
                                            if (_e8098 < 4i) {
                                                local_19 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e8101 = local_19[_e8098];
                                                let _e8105 = global_24.member_1[1u];
                                                let _e8108 = ((_e8101 * 1000f) / (0.6f + (6f * _e8105)));
                                                let _e8110 = (-(_e8108) * _e8108);
                                                let _e8133 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8110 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8110 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8110 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8110 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8110 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8110 * 0.13495277f))));
                                                local_20 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e8136 = local_20[_e8098];
                                                let _e8138 = (_e7554 + (_e6788 * _e8136));
                                                local_161 = _e8133;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e8141 = local_128;
                                                        if _e8141 {
                                                            let _e8144 = global.member_26[_e6774];
                                                            let _e8147 = global.member_15[_e6774];
                                                            let _e8156 = (_e8144.z * max((_e8147 * vec4<f32>(_e8138.x, _e8138.y, _e8138.z, 1f)).w, 0f));
                                                            let _e8159 = global.member_25[0u];
                                                            let _e8165 = global.member_25[1u];
                                                            let _e8168 = ((_e8138 + (_e1426 * (_e8156 * _e8159))) + (_e6788 * (_e8156 * _e8165)));
                                                            let _e8173 = (_e8147 * vec4<f32>(_e8168.x, _e8168.y, _e8168.z, 1f));
                                                            if (_e8173.w <= 0f) {
                                                                phi_26009_ = 1f;
                                                                break;
                                                            }
                                                            let _e8178 = (_e8173.xyz / vec3(_e8173.w));
                                                            let _e8180 = (_e8178.x < 0f);
                                                            phi_21806_ = _e8180;
                                                            if !(_e8180) {
                                                                phi_21806_ = (_e8178.x > 1f);
                                                            }
                                                            let _e8184 = phi_21806_;
                                                            phi_21813_ = _e8184;
                                                            if !(_e8184) {
                                                                phi_21813_ = (_e8178.y < 0f);
                                                            }
                                                            let _e8189 = phi_21813_;
                                                            phi_21820_ = _e8189;
                                                            if !(_e8189) {
                                                                phi_21820_ = (_e8178.y > 1f);
                                                            }
                                                            let _e8194 = phi_21820_;
                                                            phi_21827_ = _e8194;
                                                            if !(_e8194) {
                                                                phi_21827_ = (_e8178.z > 1f);
                                                            }
                                                            let _e8199 = phi_21827_;
                                                            if _e8199 {
                                                                phi_26009_ = 1f;
                                                                break;
                                                            }
                                                            let _e8202 = _e8144.xy;
                                                            let _e8204 = global.member_23;
                                                            let _e8205 = _e8204.zw;
                                                            let _e8208 = global.member_25[3u];
                                                            let _e8210 = (_e8202 + (_e8178.xy * _e8205));
                                                            let _e8212 = global.member_22;
                                                            let _e8213 = _e8212.xy;
                                                            let _e8214 = (_e8213 * 0.5f);
                                                            let _e8215 = (_e8202 + _e8214);
                                                            let _e8217 = ((_e8202 + _e8205) - _e8214);
                                                            let _e8222 = vec4<f32>(_e8215.x, _e8215.y, _e8217.x, _e8217.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e8226 = global.member_25[2u];
                                                                    let _e8227 = i32(_e8226);
                                                                    if (_e8227 > 0i) {
                                                                        let _e8232 = global.member_10[3u];
                                                                        let _e8240 = (fract((52.982918f * fract(dot((_e6703 + vec2((5.588238f * _e8232))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_26008_ = vec2<f32>(cos(_e8240), sin(_e8240));
                                                                        phi_26006_ = 0f;
                                                                        phi_26005_ = 0f;
                                                                        phi_26004_ = 0i;
                                                                        loop {
                                                                            let _e8247 = phi_26008_;
                                                                            let _e8249 = phi_26006_;
                                                                            let _e8251 = phi_26005_;
                                                                            let _e8253 = phi_26004_;
                                                                            local_129 = _e8251;
                                                                            local_130 = _e8249;
                                                                            if (_e8253 < _e8227) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e8257 = ((f32(_e8253) + 0.5f) * (1f / f32(_e8227)));
                                                                                let _e8261 = (1f - (0.5f * _e8257));
                                                                                let _e8266 = clamp((_e8210 + ((_e8247 * sqrt(_e8257)) * (_e8213 * _e8208))), _e8222.xy, _e8222.zw);
                                                                                let _e8271 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8266.x, _e8266.y, _e8178.z).xy, _e8178.z);
                                                                                phi_26008_ = vec2<f32>(((_e8247.x * -0.7373688f) - (_e8247.y * 0.6754903f)), ((_e8247.x * 0.6754903f) + (_e8247.y * -0.7373688f)));
                                                                                phi_26006_ = (_e8249 + _e8261);
                                                                                phi_26005_ = (_e8251 + (_e8261 * _e8271));
                                                                                phi_26004_ = (_e8253 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8286 = local_129;
                                                                        let _e8288 = local_130;
                                                                        phi_26007_ = (_e8286 / _e8288);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e8293 = global.member_22[2u];
                                                                            let _e8294 = i32(_e8293);
                                                                            if (_e8294 <= 0i) {
                                                                                let _e8298 = clamp(_e8210, _e8222.xy, _e8222.zw);
                                                                                let _e8303 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8298.x, _e8298.y, _e8178.z).xy, _e8178.z);
                                                                                phi_26003_ = _e8303;
                                                                                break;
                                                                            }
                                                                            let _e8305 = ((_e8210 / _e8213) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e8306 = floor(_e8305);
                                                                            let _e8307 = (_e8305 - _e8306);
                                                                            let _e8309 = (_e8294 == 1i);
                                                                            if _e8309 {
                                                                                let _e8310 = (_e8307 * 2f);
                                                                                local_9[0i] = (vec2<f32>(3f, 3f) - _e8310);
                                                                                local_9[1i] = (vec2<f32>(1f, 1f) + _e8310);
                                                                                let _e8316 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(2f, 2f) - _e8307) / _e8316) - vec2<f32>(1f, 1f));
                                                                                let _e8320 = local_9[1i];
                                                                                local_10[1i] = ((_e8307 / _e8320) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e8324 = (_e8307 * 3f);
                                                                                local_9[0i] = (vec2<f32>(4f, 4f) - _e8324);
                                                                                local_9[1i] = vec2<f32>(7f, 7f);
                                                                                local_9[2i] = (vec2<f32>(1f, 1f) + _e8324);
                                                                                let _e8332 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(3f, 3f) - (_e8307 * 2f)) / _e8332) - vec2<f32>(2f, 2f));
                                                                                let _e8337 = local_9[1i];
                                                                                local_10[1i] = ((vec2<f32>(3f, 3f) + _e8307) / _e8337);
                                                                                let _e8340 = local_9[2i];
                                                                                local_10[2i] = ((_e8307 / _e8340) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e8345 = select(3i, 2i, _e8309);
                                                                            phi_25996_ = 0f;
                                                                            phi_25993_ = 0i;
                                                                            loop {
                                                                                let _e8347 = phi_25996_;
                                                                                let _e8349 = phi_25993_;
                                                                                local_131 = _e8347;
                                                                                if (_e8349 < _e8345) {
                                                                                    phi_26002_ = _e8347;
                                                                                    phi_25999_ = 0i;
                                                                                    loop {
                                                                                        let _e8352 = phi_26002_;
                                                                                        let _e8354 = phi_25999_;
                                                                                        local_163 = _e8352;
                                                                                        if (_e8354 < _e8345) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e8358 = local_10[_e8354][0u];
                                                                                            let _e8361 = local_10[_e8349][1u];
                                                                                            let _e8367 = clamp((_e8213 * ((_e8306 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8358, _e8361))), _e8222.xy, _e8222.zw);
                                                                                            let _e8370 = local_9[_e8354][0u];
                                                                                            let _e8373 = local_9[_e8349][1u];
                                                                                            let _e8379 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8367.x, _e8367.y, _e8178.z).xy, _e8178.z);
                                                                                            phi_26002_ = (_e8352 + ((_e8370 * _e8373) * _e8379));
                                                                                            phi_25999_ = (_e8354 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e9593 = local_163;
                                                                                    phi_25996_ = _e9593;
                                                                                    phi_25993_ = (_e8349 + 1i);
                                                                                }
                                                                            }
                                                                            let _e8385 = local_131;
                                                                            phi_26003_ = (_e8385 * select(0.0069444445f, 0.0625f, _e8309));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e8388 = phi_26003_;
                                                                    phi_26007_ = _e8388;
                                                                    break;
                                                                }
                                                            }
                                                            let _e8390 = phi_26007_;
                                                            phi_26009_ = _e8390;
                                                            break;
                                                        }
                                                        let _e8392 = local_132;
                                                        let _e8393 = (_e6774 - _e8392);
                                                        if (_e8393 >= u32(_e7517)) {
                                                            phi_26009_ = 1f;
                                                            break;
                                                        }
                                                        let _e8398 = global.member_27[_e8393];
                                                        let _e8401 = global.member_28[_e8393];
                                                        let _e8403 = _e8398.xyz;
                                                        let _e8406 = (_e8398.w * length((_e8138 - _e8403)));
                                                        let _e8409 = global.member_25[0u];
                                                        let _e8415 = global.member_25[1u];
                                                        let _e8419 = (((_e8138 + (_e1426 * (_e8406 * _e8409))) + (_e6788 * (_e8406 * _e8415))) - _e8403);
                                                        let _e8420 = abs(_e8419);
                                                        let _e8423 = (_e8420.x >= _e8420.y);
                                                        phi_21899_ = _e8423;
                                                        if _e8423 {
                                                            phi_21899_ = (_e8420.x >= _e8420.z);
                                                        }
                                                        let _e8427 = phi_21899_;
                                                        if _e8427 {
                                                            phi_25975_ = select(1i, 0i, (_e8419.x > 0f));
                                                            phi_25973_ = _e8420.x;
                                                        } else {
                                                            let _e8432 = (_e8420.y >= _e8420.z);
                                                            if _e8432 {
                                                                phi_25976_ = select(3i, 2i, (_e8419.y > 0f));
                                                            } else {
                                                                phi_25976_ = select(5i, 4i, (_e8419.z > 0f));
                                                            }
                                                            let _e8440 = phi_25976_;
                                                            phi_25975_ = _e8440;
                                                            phi_25973_ = select(_e8420.z, _e8420.y, _e8432);
                                                        }
                                                        let _e8443 = phi_25975_;
                                                        let _e8445 = phi_25973_;
                                                        if (_e8445 <= 0f) {
                                                            phi_26009_ = 1f;
                                                            break;
                                                        }
                                                        local_11 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e8448 = local_11[_e8443];
                                                        local_12 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e8451 = local_12[_e8443];
                                                        let _e8456 = global.member_24[2u];
                                                        let _e8459 = (vec2<f32>(dot(_e8419, _e8448), dot(_e8419, _e8451)) / vec2((_e8445 * _e8456)));
                                                        let _e8463 = (_e8401.z + (_e8401.w / _e8445));
                                                        if (_e8463 > 1f) {
                                                            phi_26009_ = 1f;
                                                            break;
                                                        }
                                                        let _e8478 = global.member_24;
                                                        let _e8479 = _e8478.xy;
                                                        let _e8481 = (_e8401.xy + (vec2<f32>(f32((_e8443 - (i32(floor((f32(_e8443) / f32(3i)))) * 3i))), f32((_e8443 / 3i))) * _e8479));
                                                        let _e8491 = global.member_25[3u];
                                                        let _e8493 = (_e8481 + (vec2<f32>((0.5f + (0.5f * _e8459.x)), (0.5f - (0.5f * _e8459.y))) * _e8479));
                                                        let _e8495 = global.member_22;
                                                        let _e8496 = _e8495.xy;
                                                        let _e8497 = (_e8496 * 0.5f);
                                                        let _e8498 = (_e8481 + _e8497);
                                                        let _e8500 = ((_e8481 + _e8479) - _e8497);
                                                        let _e8505 = vec4<f32>(_e8498.x, _e8498.y, _e8500.x, _e8500.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e8509 = global.member_25[2u];
                                                                let _e8510 = i32(_e8509);
                                                                if (_e8510 > 0i) {
                                                                    let _e8515 = global.member_10[3u];
                                                                    let _e8523 = (fract((52.982918f * fract(dot((_e6703 + vec2((5.588238f * _e8515))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_25992_ = vec2<f32>(cos(_e8523), sin(_e8523));
                                                                    phi_25990_ = 0f;
                                                                    phi_25989_ = 0f;
                                                                    phi_25988_ = 0i;
                                                                    loop {
                                                                        let _e8530 = phi_25992_;
                                                                        let _e8532 = phi_25990_;
                                                                        let _e8534 = phi_25989_;
                                                                        let _e8536 = phi_25988_;
                                                                        local_133 = _e8534;
                                                                        local_134 = _e8532;
                                                                        if (_e8536 < _e8510) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e8540 = ((f32(_e8536) + 0.5f) * (1f / f32(_e8510)));
                                                                            let _e8544 = (1f - (0.5f * _e8540));
                                                                            let _e8549 = clamp((_e8493 + ((_e8530 * sqrt(_e8540)) * (_e8496 * _e8491))), _e8505.xy, _e8505.zw);
                                                                            let _e8554 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8549.x, _e8549.y, _e8463).xy, _e8463);
                                                                            phi_25992_ = vec2<f32>(((_e8530.x * -0.7373688f) - (_e8530.y * 0.6754903f)), ((_e8530.x * 0.6754903f) + (_e8530.y * -0.7373688f)));
                                                                            phi_25990_ = (_e8532 + _e8544);
                                                                            phi_25989_ = (_e8534 + (_e8544 * _e8554));
                                                                            phi_25988_ = (_e8536 + 1i);
                                                                        }
                                                                    }
                                                                    let _e8569 = local_133;
                                                                    let _e8571 = local_134;
                                                                    phi_25991_ = (_e8569 / _e8571);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e8576 = global.member_22[2u];
                                                                        let _e8577 = i32(_e8576);
                                                                        if (_e8577 <= 0i) {
                                                                            let _e8581 = clamp(_e8493, _e8505.xy, _e8505.zw);
                                                                            let _e8586 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8581.x, _e8581.y, _e8463).xy, _e8463);
                                                                            phi_25987_ = _e8586;
                                                                            break;
                                                                        }
                                                                        let _e8588 = ((_e8493 / _e8496) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e8589 = floor(_e8588);
                                                                        let _e8590 = (_e8588 - _e8589);
                                                                        let _e8592 = (_e8577 == 1i);
                                                                        if _e8592 {
                                                                            let _e8593 = (_e8590 * 2f);
                                                                            local_7[0i] = (vec2<f32>(3f, 3f) - _e8593);
                                                                            local_7[1i] = (vec2<f32>(1f, 1f) + _e8593);
                                                                            let _e8599 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(2f, 2f) - _e8590) / _e8599) - vec2<f32>(1f, 1f));
                                                                            let _e8603 = local_7[1i];
                                                                            local_8[1i] = ((_e8590 / _e8603) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e8607 = (_e8590 * 3f);
                                                                            local_7[0i] = (vec2<f32>(4f, 4f) - _e8607);
                                                                            local_7[1i] = vec2<f32>(7f, 7f);
                                                                            local_7[2i] = (vec2<f32>(1f, 1f) + _e8607);
                                                                            let _e8615 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(3f, 3f) - (_e8590 * 2f)) / _e8615) - vec2<f32>(2f, 2f));
                                                                            let _e8620 = local_7[1i];
                                                                            local_8[1i] = ((vec2<f32>(3f, 3f) + _e8590) / _e8620);
                                                                            let _e8623 = local_7[2i];
                                                                            local_8[2i] = ((_e8590 / _e8623) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e8628 = select(3i, 2i, _e8592);
                                                                        phi_25980_ = 0f;
                                                                        phi_25977_ = 0i;
                                                                        loop {
                                                                            let _e8630 = phi_25980_;
                                                                            let _e8632 = phi_25977_;
                                                                            local_135 = _e8630;
                                                                            if (_e8632 < _e8628) {
                                                                                phi_25986_ = _e8630;
                                                                                phi_25983_ = 0i;
                                                                                loop {
                                                                                    let _e8635 = phi_25986_;
                                                                                    let _e8637 = phi_25983_;
                                                                                    local_164 = _e8635;
                                                                                    if (_e8637 < _e8628) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e8641 = local_8[_e8637][0u];
                                                                                        let _e8644 = local_8[_e8632][1u];
                                                                                        let _e8650 = clamp((_e8496 * ((_e8589 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8641, _e8644))), _e8505.xy, _e8505.zw);
                                                                                        let _e8653 = local_7[_e8637][0u];
                                                                                        let _e8656 = local_7[_e8632][1u];
                                                                                        let _e8662 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8650.x, _e8650.y, _e8463).xy, _e8463);
                                                                                        phi_25986_ = (_e8635 + ((_e8653 * _e8656) * _e8662));
                                                                                        phi_25983_ = (_e8637 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e9613 = local_164;
                                                                                phi_25980_ = _e9613;
                                                                                phi_25977_ = (_e8632 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8668 = local_135;
                                                                        phi_25987_ = (_e8668 * select(0.0069444445f, 0.0625f, _e8592));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e8671 = phi_25987_;
                                                                phi_25991_ = _e8671;
                                                                break;
                                                            }
                                                        }
                                                        let _e8673 = phi_25991_;
                                                        phi_26009_ = _e8673;
                                                        break;
                                                    }
                                                }
                                                let _e8675 = phi_26009_;
                                                local_162 = (_e8096 + ((_e8094 - _e8133) * _e8675));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9575 = local_161;
                                                phi_25972_ = _e9575;
                                                let _e9578 = local_162;
                                                phi_25971_ = _e9578;
                                                phi_25970_ = (_e8098 + 1i);
                                            }
                                        }
                                        let _e9623 = local_165;
                                        phi_26050_ = _e9623;
                                        break;
                                    }
                                }
                                let _e8680 = phi_26050_;
                                phi_26051_ = _e8680;
                            } else {
                                let _e8684 = global_24.member_1[1u];
                                let _e8687 = ((1200f / _e5747) / (0.6f + (6f * _e8684)));
                                let _e8689 = (-(_e8687) * _e8687);
                                phi_26051_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8689 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8689 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8689 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8689 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8689 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8689 * 0.13495277f))));
                            }
                            let _e8714 = phi_26051_;
                            let _e8715 = dot(_e1426, _e6788);
                            phi_27080_ = (_e7418 + ((_e8714 * _e6809) * (((smoothstep(0.1f, -0.3f, _e8715) * clamp((0.3f - _e8715), 0f, 1f)) * _e5735) * 2f)));
                        }
                        let _e8726 = phi_27080_;
                        local_156 = _e8726;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e9482 = local_155;
                        phi_25818_ = _e9482;
                        let _e9485 = local_156;
                        phi_25777_ = _e9485;
                        phi_25706_ = (_e6758 + bitcast<u32>(1i));
                    }
                }
                let _e9628 = local_166;
                phi_25787_ = _e9628;
                let _e9631 = local_167;
                phi_25775_ = _e9631;
            }
            let _e8730 = phi_25787_;
            let _e8732 = phi_25775_;
            let _e8735 = global_24.member_2[0u];
            let _e8738 = global_24.member_2[1u];
            let _e8741 = global_24.member_2[2u];
            let _e8744 = clamp((_e3338 * mix(_e8735, _e8738, _e8741)), 0.045f, 1f);
            let _e8746 = reflect(-(_e1421), _e5707);
            let _e8749 = global.member_29[0u];
            let _e8750 = (_e8749 > 0.5f);
            if _e8750 {
                let _e8752 = global.member_29;
                let _e8759 = ((_e8752.z * _e5707.x) - (_e8752.w * _e5707.z));
                let _e8763 = ((_e8752.w * _e5707.x) + (_e8752.z * _e5707.z));
                let _e8767 = (1.092548f * _e8759);
                local_6 = array<f32, 9>(0.282095f, (0.488603f * _e5707.y), (0.488603f * _e8763), (0.488603f * _e8759), (_e8767 * _e5707.y), ((1.092548f * _e5707.y) * _e8763), (0.315392f * (((3f * _e8763) * _e8763) - 1f)), (_e8767 * _e8763), (0.546274f * ((_e8759 * _e8759) - (_e5707.y * _e5707.y))));
                phi_25742_ = vec3<f32>(0f, 0f, 0f);
                phi_25741_ = 0i;
                loop {
                    let _e8782 = phi_25742_;
                    let _e8784 = phi_25741_;
                    local_136 = _e8782;
                    if (_e8784 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8788 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e8784, 0i)), 0i);
                        let _e8791 = local_6[_e8784];
                        phi_25742_ = (_e8782 + (_e8788.xyz * _e8791));
                        phi_25741_ = (_e8784 + 1i);
                    }
                }
                let _e8796 = local_136;
                let _e8800 = global.member_29[1u];
                let _e8818 = vec2<f32>(((atan2(((_e8752.z * _e8746.x) - (_e8752.w * _e8746.z)), -(((_e8752.w * _e8746.x) + (_e8752.z * _e8746.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e8746.y, -1f, 1f)) * 0.31830987f));
                let _e8819 = (_e8744 * 5f);
                let _e8821 = min(i32(_e8819), 4i);
                local_4 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8823 = local_4[_e8821];
                let _e8827 = ((_e8818 * vec2<f32>(_e8823.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8828 = floor(_e8827);
                let _e8829 = (_e8827 - _e8828);
                let _e8831 = i32(_e8828.x);
                let _e8833 = i32(_e8828.y);
                phi_25743_ = _e8831;
                if (_e8831 < 0i) {
                    phi_25743_ = (_e8831 + _e8823.z);
                }
                let _e8838 = phi_25743_;
                phi_25744_ = _e8838;
                if (_e8838 >= _e8823.z) {
                    phi_25744_ = (_e8838 - _e8823.z);
                }
                let _e8843 = phi_25744_;
                let _e8844 = (_e8843 + 1i);
                let _e8846 = select(_e8844, 0i, (_e8844 == _e8823.z));
                let _e8850 = min((_e8833 + 1i), (_e8823.w - 1i));
                let _e8851 = max(_e8833, 0i);
                let _e8852 = _e8823.xy;
                let _e8855 = textureLoad(global_6, (_e8852 + vec2<i32>(_e8843, _e8851)), 0i);
                let _e8859 = textureLoad(global_6, (_e8852 + vec2<i32>(_e8846, _e8851)), 0i);
                let _e8863 = textureLoad(global_6, (_e8852 + vec2<i32>(_e8843, _e8850)), 0i);
                let _e8867 = textureLoad(global_6, (_e8852 + vec2<i32>(_e8846, _e8850)), 0i);
                let _e8870 = vec3(_e8829.x);
                local_5 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8878 = local_5[(_e8821 + 1i)];
                let _e8882 = ((_e8818 * vec2<f32>(_e8878.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8883 = floor(_e8882);
                let _e8884 = (_e8882 - _e8883);
                let _e8886 = i32(_e8883.x);
                let _e8888 = i32(_e8883.y);
                phi_25750_ = _e8886;
                if (_e8886 < 0i) {
                    phi_25750_ = (_e8886 + _e8878.z);
                }
                let _e8893 = phi_25750_;
                phi_25751_ = _e8893;
                if (_e8893 >= _e8878.z) {
                    phi_25751_ = (_e8893 - _e8878.z);
                }
                let _e8898 = phi_25751_;
                let _e8899 = (_e8898 + 1i);
                let _e8901 = select(_e8899, 0i, (_e8899 == _e8878.z));
                let _e8905 = min((_e8888 + 1i), (_e8878.w - 1i));
                let _e8906 = max(_e8888, 0i);
                let _e8907 = _e8878.xy;
                let _e8910 = textureLoad(global_6, (_e8907 + vec2<i32>(_e8898, _e8906)), 0i);
                let _e8914 = textureLoad(global_6, (_e8907 + vec2<i32>(_e8901, _e8906)), 0i);
                let _e8918 = textureLoad(global_6, (_e8907 + vec2<i32>(_e8898, _e8905)), 0i);
                let _e8922 = textureLoad(global_6, (_e8907 + vec2<i32>(_e8901, _e8905)), 0i);
                let _e8925 = vec3(_e8884.x);
                phi_25764_ = (mix(mix(mix(_e8855.xyz, _e8859.xyz, _e8870), mix(_e8863.xyz, _e8867.xyz, _e8870), vec3(_e8829.y)), mix(mix(_e8910.xyz, _e8914.xyz, _e8925), mix(_e8918.xyz, _e8922.xyz, _e8925), vec3(_e8884.y)), vec3((_e8819 - f32(_e8821)))) * _e8800);
                phi_25757_ = (max(_e8796, vec3<f32>(0f, 0f, 0f)) * _e8800);
            } else {
                let _e8937 = global.member_9;
                let _e8938 = _e8937.xyz;
                let _e8940 = global.member_8;
                let _e8941 = _e8940.xyz;
                let _e8949 = global.member_8[3u];
                let _e8950 = (mix(_e8938, _e8941, vec3(((_e5707.y * 0.5f) + 0.5f))) * _e8949);
                phi_25764_ = mix((mix(_e8938, _e8941, vec3(((_e8746.y * 0.5f) + 0.5f))) * _e8949), _e8950, vec3(_e8744));
                phi_25757_ = _e8950;
            }
            let _e8960 = phi_25764_;
            let _e8962 = phi_25757_;
            if _e8750 {
                let _e8967 = textureSample(global_8, global_9, (((vec2<f32>(_e5709, _e8744) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_25765_ = _e8967.xy;
            } else {
                let _e8970 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e8744) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_25765_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e8970.x * _e8970.x), exp2((-9.28f * _e5709))) * _e8970.x) + _e8970.y)) + _e8970.zw);
            }
            let _e8983 = phi_25765_;
            let _e8988 = ((_e5713 * _e8983.x) + vec3(_e8983.y));
            let _e8997 = (_e8730 + ((_e8988 * _e8960) * _e2300));
            phi_26595_ = _e8997;
            phi_26419_ = (((_e2206 * (1f - _e3336)) * ((_e8732 * (vec3<f32>(1f, 1f, 1f) - _e5713)) + (((vec3<f32>(1f, 1f, 1f) - _e8988) * _e8962) * _e2300))) + _e8997);
        }
        let _e9001 = phi_26595_;
        let _e9003 = phi_26419_;
        phi_26577_ = _e9001;
        phi_26415_ = _e9003;
    }
    let _e9005 = phi_26577_;
    let _e9007 = phi_26415_;
    let _e9010 = global_10.member_1[1u];
    let _e9014 = global_10.member_5;
    let _e9016 = textureSample(global_34, global_7, _e436);
    let _e9019 = global_31;
    let _e9024 = global_33[2u];
    let _e9028 = -(length(_e1420));
    let _e9031 = global.member_7[3u];
    let _e9037 = global.member_9[3u];
    phi_26573_ = (1f - exp((_e9028 * _e9031)));
    if (_e9037 != 0f) {
        let _e9041 = (_e9037 * (_e1419 - _e1418).y);
        if (abs(_e9041) < 0.0001f) {
            phi_26570_ = (1f - (0.5f * _e9041));
        } else {
            phi_26570_ = ((1f - exp(min(-(_e9041), 60f))) / _e9041);
        }
        let _e9052 = phi_26570_;
        let _e9056 = global.member_6[1u];
        let _e9059 = global.member_6[3u];
        phi_26573_ = (1f - exp(((_e9028 * (_e9031 * exp(min((-(_e9037) * (_e9056 - _e9059)), 30f)))) * _e9052)));
    }
    let _e9070 = phi_26573_;
    let _e9072 = global.member_7;
    let _e9075 = mix((mix(_e9007, _e2206, vec3(_e9010)) + (((_e9014.xyz * _e9016.xyz) * (vec3<f32>(1f, 1f, 1f) + _e9019.yzw)) * _e9024)), _e9072.xyz, vec3(_e9070));
    let _e9078 = global.member_33[3u];
    phi_26601_ = _e9075;
    if (_e9078 > 0.5f) {
        phi_26601_ = (_e9075 / (vec3<f32>(1f, 1f, 1f) + _e9075));
    }
    let _e9083 = phi_26601_;
    let _e9086 = global_24.member_1[3u];
    let _e9087 = (_e9086 > 0.5f);
    phi_6819_ = _e9087;
    if _e9087 {
        phi_6819_ = (_e9078 < 0.5f);
    }
    let _e9090 = phi_6819_;
    phi_26602_ = (((_e604 * _e607) * _e594.w) * _e615);
    if _e9090 {
        phi_26602_ = (-1f - max(dot((_e9005 * (1f - _e9070)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e9097 = phi_26602_;
    global_35 = vec4<f32>(_e9083.x, _e9083.y, _e9083.z, _e9097);
    let _e9102 = global_37;
    let _e9103 = global_38;
    switch bitcast<i32>(0u) {
        default: {
            if (_e9103.w <= 0f) {
                phi_26846_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_26846_ = (((_e9103.xy / vec2(_e9103.w)) - (_e9102.xy / vec2(_e9102.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e9117 = phi_26846_;
    global_36 = _e9117;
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
