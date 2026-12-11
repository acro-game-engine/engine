// Generated from mesh_skin.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: fe49c71f2c8750f0
// glsl-fnv1a64: 89e3300a019dae6b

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
@group(2) @binding(14) 
var global_5: texture_2d<f32>;
@group(2) @binding(17) 
var global_6: sampler;
@group(2) @binding(15) 
var global_7: texture_2d<f32>;
@group(2) @binding(23) 
var global_8: sampler;
@group(2) @binding(2) 
var<uniform> global_9: type_43;
var<private> global_10: vec3<f32>;
var<private> global_11: vec4<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
@group(2) @binding(11) 
var global_16: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_17: type_49;
var<private> global_18: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_19: type_49;
@group(2) @binding(5) 
var<uniform> global_20: type_49;
@group(2) @binding(6) 
var<uniform> global_21: type_53;
@group(2) @binding(7) 
var<uniform> global_22: type_53;
@group(3) @binding(0) 
var<uniform> global_23: type_56;
var<private> global_24: bool;
var<private> global_25: vec2<f32>;
@group(2) @binding(9) 
var global_26: texture_2d<f32>;
var<private> global_27: vec4<f32>;
@group(2) @binding(12) 
var global_28: texture_2d<f32>;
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
    var phi_23294_: vec2<f32>;
    var phi_23295_: vec2<f32>;
    var phi_23296_: vec2<f32>;
    var phi_23297_: vec2<f32>;
    var phi_23298_: vec2<f32>;
    var phi_23299_: vec2<f32>;
    var phi_23300_: vec2<f32>;
    var phi_23301_: vec2<f32>;
    var phi_23302_: vec2<f32>;
    var phi_23303_: vec4<f32>;
    var phi_23304_: vec4<f32>;
    var phi_23305_: vec4<f32>;
    var phi_23476_: vec4<f32>;
    var phi_23454_: vec2<f32>;
    var phi_23427_: vec4<f32>;
    var phi_23407_: vec2<f32>;
    var phi_23382_: vec4<f32>;
    var phi_23363_: vec2<f32>;
    var phi_23344_: vec3<f32>;
    var phi_23324_: vec3<f32>;
    var phi_23306_: vec4<f32>;
    var phi_23309_: vec3<f32>;
    var phi_23307_: f32;
    var local_47: vec3<f32>;
    var phi_24344_: vec2<f32>;
    var phi_24270_: f32;
    var phi_23681_: vec3<f32>;
    var phi_23312_: vec3<f32>;
    var phi_23339_: vec3<f32>;
    var phi_24153_: vec4<f32>;
    var phi_23321_: vec3<f32>;
    var phi_23313_: vec3<f32>;
    var phi_23394_: vec2<f32>;
    var phi_23395_: vec3<f32>;
    var phi_23445_: vec3<f32>;
    var phi_23438_: vec2<f32>;
    var phi_23439_: vec3<f32>;
    var phi_23494_: vec3<f32>;
    var phi_23487_: vec2<f32>;
    var phi_23488_: vec3<f32>;
    var phi_23495_: vec3<f32>;
    var phi_23315_: vec2<f32>;
    var phi_23316_: vec3<f32>;
    var phi_23501_: vec3<f32>;
    var phi_23500_: vec3<f32>;
    var phi_23499_: vec3<f32>;
    var phi_23496_: f32;
    var phi_5785_: bool;
    var phi_23611_: vec3<f32>;
    var phi_23502_: i32;
    var phi_8039_: bool;
    var local_48: i32;
    var local_49: i32;
    var phi_23504_: f32;
    var local_50: i32;
    var local_51: i32;
    var phi_8229_: bool;
    var phi_8236_: bool;
    var phi_8243_: bool;
    var local_52: i32;
    var local_53: i32;
    var local_54: i32;
    var local_55: f32;
    var phi_23521_: vec2<f32>;
    var phi_23519_: f32;
    var phi_23518_: f32;
    var phi_23517_: i32;
    var local_56: f32;
    var local_57: f32;
    var phi_23509_: f32;
    var phi_23506_: i32;
    var phi_23515_: f32;
    var phi_23512_: i32;
    var local_58: f32;
    var phi_23516_: f32;
    var phi_23520_: f32;
    var phi_23522_: f32;
    var local_59: i32;
    var local_60: i32;
    var local_61: i32;
    var local_62: bool;
    var phi_23533_: f32;
    var phi_8715_: bool;
    var phi_8722_: bool;
    var phi_8729_: bool;
    var local_63: f32;
    var phi_23551_: vec2<f32>;
    var phi_23549_: f32;
    var phi_23548_: f32;
    var phi_23547_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_23539_: f32;
    var phi_23536_: i32;
    var phi_23545_: f32;
    var phi_23542_: i32;
    var local_66: f32;
    var phi_23546_: f32;
    var phi_23550_: f32;
    var phi_23552_: f32;
    var phi_23578_: f32;
    var phi_23575_: vec3<f32>;
    var phi_23577_: f32;
    var phi_23574_: vec3<f32>;
    var phi_23580_: vec3<f32>;
    var phi_23579_: f32;
    var local_67: f32;
    var local_68: f32;
    var phi_23640_: f32;
    var phi_23639_: f32;
    var phi_23638_: f32;
    var phi_23637_: i32;
    var phi_23647_: f32;
    var phi_23655_: f32;
    var phi_23651_: f32;
    var phi_23646_: f32;
    var phi_23642_: i32;
    var phi_25726_: f32;
    var phi_9218_: bool;
    var phi_9226_: bool;
    var local_69: f32;
    var phi_25730_: f32;
    var phi_25738_: f32;
    var phi_25737_: f32;
    var phi_25735_: f32;
    var phi_25727_: f32;
    var local_70: f32;
    var local_71: f32;
    var local_72: f32;
    var local_73: f32;
    var phi_23641_: f32;
    var phi_23660_: f32;
    var phi_24454_: f32;
    var phi_24453_: f32;
    var phi_24410_: vec3<f32>;
    var phi_23993_: vec4<f32>;
    var phi_24097_: vec4<f32>;
    var phi_24098_: vec4<f32>;
    var phi_24099_: vec4<f32>;
    var phi_24100_: f32;
    var phi_24125_: vec4<f32>;
    var phi_24137_: vec4<f32>;
    var phi_24138_: vec4<f32>;
    var phi_24139_: vec4<f32>;
    var phi_24207_: f32;
    var phi_24468_: f32;
    var phi_25168_: vec3<f32>;
    var phi_25167_: i32;
    var local_74: vec3<f32>;
    var phi_25169_: vec3<f32>;
    var phi_25179_: vec3<f32>;
    var phi_25176_: u32;
    var phi_9830_: bool;
    var phi_9837_: bool;
    var phi_9844_: bool;
    var phi_9851_: bool;
    var phi_25614_: vec2<f32>;
    var phi_25612_: f32;
    var phi_25611_: f32;
    var phi_25610_: i32;
    var local_75: f32;
    var local_76: f32;
    var phi_25602_: f32;
    var phi_25599_: i32;
    var phi_25608_: f32;
    var phi_25605_: i32;
    var local_77: f32;
    var phi_25609_: f32;
    var phi_25613_: f32;
    var phi_9923_: bool;
    var phi_25582_: i32;
    var phi_25581_: i32;
    var phi_25579_: f32;
    var phi_25598_: vec2<f32>;
    var phi_25596_: f32;
    var phi_25595_: f32;
    var phi_25594_: i32;
    var local_78: f32;
    var local_79: f32;
    var phi_25586_: f32;
    var phi_25583_: i32;
    var phi_25592_: f32;
    var phi_25589_: i32;
    var local_80: f32;
    var phi_25593_: f32;
    var phi_25597_: f32;
    var phi_25615_: f32;
    var phi_25681_: vec3<f32>;
    var phi_25178_: vec3<f32>;
    var phi_24237_: vec4<f32>;
    var phi_24251_: vec4<f32>;
    var phi_24252_: vec4<f32>;
    var phi_24253_: vec4<f32>;
    var phi_24470_: f32;
    var phi_24469_: f32;
    var phi_25069_: vec2<f32>;
    var phi_25070_: vec3<f32>;
    var phi_25071_: vec3<f32>;
    var phi_25072_: vec3<f32>;
    var phi_25076_: vec3<f32>;
    var phi_25075_: vec3<f32>;
    var phi_25074_: vec3<f32>;
    var local_81: vec3<f32>;
    var phi_11035_: bool;
    var local_82: vec3<f32>;
    var local_83: vec3<f32>;
    var local_84: vec3<f32>;
    var phi_25080_: vec2<f32>;
    var phi_25087_: f32;
    var phi_25085_: f32;
    var phi_25081_: vec3<f32>;
    var phi_25090_: vec3<f32>;
    var phi_25089_: i32;
    var local_85: vec3<f32>;
    var phi_25091_: i32;
    var phi_25092_: i32;
    var phi_25098_: i32;
    var phi_25099_: i32;
    var phi_25112_: vec3<f32>;
    var phi_25105_: vec3<f32>;
    var phi_25139_: vec3<f32>;
    var phi_25125_: vec3<f32>;
    var phi_25121_: u32;
    var phi_25138_: vec3<f32>;
    var phi_25124_: vec3<f32>;
    var phi_25122_: vec2<f32>;
    var phi_24471_: vec3<f32>;
    var phi_14922_: bool;
    var phi_24472_: f32;
    var phi_24473_: f32;
    var phi_24474_: i32;
    var phi_24480_: vec3<f32>;
    var phi_24482_: vec3<f32>;
    var phi_24484_: vec3<f32>;
    var phi_24486_: vec3<f32>;
    var phi_24485_: i32;
    var local_86: vec3<f32>;
    var phi_24487_: vec3<f32>;
    var phi_24493_: f32;
    var phi_24494_: vec3<f32>;
    var phi_15051_: bool;
    var phi_15057_: bool;
    var phi_24499_: i32;
    var phi_16742_: bool;
    var local_87: i32;
    var local_88: i32;
    var local_89: i32;
    var phi_16931_: bool;
    var phi_16938_: bool;
    var phi_16945_: bool;
    var local_90: i32;
    var local_91: i32;
    var phi_24501_: f32;
    var local_92: f32;
    var phi_24517_: vec2<f32>;
    var phi_24515_: f32;
    var phi_24514_: f32;
    var phi_24513_: i32;
    var local_93: f32;
    var local_94: f32;
    var phi_24505_: f32;
    var phi_24502_: i32;
    var phi_24511_: f32;
    var phi_24508_: i32;
    var local_95: f32;
    var phi_24512_: f32;
    var phi_24516_: f32;
    var phi_24518_: f32;
    var phi_24521_: vec3<f32>;
    var phi_24520_: vec3<f32>;
    var phi_24519_: i32;
    var local_96: mat4x4<f32>;
    var phi_17460_: bool;
    var phi_17467_: bool;
    var phi_17474_: bool;
    var local_97: i32;
    var local_98: i32;
    var local_99: mat4x4<f32>;
    var local_100: mat4x4<f32>;
    var local_101: mat4x4<f32>;
    var phi_24534_: f32;
    var local_102: f32;
    var phi_24550_: vec2<f32>;
    var phi_24548_: f32;
    var phi_24547_: f32;
    var phi_24546_: i32;
    var local_103: f32;
    var local_104: f32;
    var phi_24538_: f32;
    var phi_24535_: i32;
    var phi_24544_: f32;
    var phi_24541_: i32;
    var local_105: f32;
    var phi_24545_: f32;
    var phi_24549_: f32;
    var phi_24551_: f32;
    var phi_24574_: vec3<f32>;
    var phi_24575_: vec3<f32>;
    var phi_24677_: vec3<f32>;
    var phi_24719_: vec3<f32>;
    var phi_24678_: vec3<f32>;
    var phi_24607_: u32;
    var phi_18219_: bool;
    var phi_18226_: bool;
    var phi_18233_: bool;
    var phi_18240_: bool;
    var phi_24755_: vec2<f32>;
    var phi_24753_: f32;
    var phi_24752_: f32;
    var phi_24751_: i32;
    var local_106: f32;
    var local_107: f32;
    var phi_24743_: f32;
    var phi_24740_: i32;
    var phi_24749_: f32;
    var phi_24746_: i32;
    var local_108: f32;
    var phi_24750_: f32;
    var phi_24754_: f32;
    var phi_18312_: bool;
    var phi_24723_: i32;
    var phi_24722_: i32;
    var phi_24720_: f32;
    var phi_24739_: vec2<f32>;
    var phi_24737_: f32;
    var phi_24736_: f32;
    var phi_24735_: i32;
    var local_109: f32;
    var local_110: f32;
    var phi_24727_: f32;
    var phi_24724_: i32;
    var phi_24733_: f32;
    var phi_24730_: i32;
    var local_111: f32;
    var phi_24734_: f32;
    var phi_24738_: f32;
    var phi_24756_: f32;
    var phi_24757_: f32;
    var phi_24759_: vec3<f32>;
    var phi_24758_: i32;
    var local_112: vec3<f32>;
    var phi_24760_: vec3<f32>;
    var phi_24807_: f32;
    var phi_24808_: vec3<f32>;
    var phi_15169_: bool;
    var phi_19686_: bool;
    var phi_19693_: bool;
    var phi_19700_: bool;
    var phi_19707_: bool;
    var phi_24869_: vec2<f32>;
    var phi_24867_: f32;
    var phi_24866_: f32;
    var phi_24865_: i32;
    var local_113: f32;
    var local_114: f32;
    var phi_24857_: f32;
    var phi_24854_: i32;
    var phi_24863_: f32;
    var phi_24860_: i32;
    var local_115: f32;
    var phi_24864_: f32;
    var phi_24868_: f32;
    var phi_19779_: bool;
    var phi_24837_: i32;
    var phi_24836_: i32;
    var phi_24834_: f32;
    var phi_24853_: vec2<f32>;
    var phi_24851_: f32;
    var phi_24850_: f32;
    var phi_24849_: i32;
    var local_116: f32;
    var local_117: f32;
    var phi_24841_: f32;
    var phi_24838_: i32;
    var phi_24847_: f32;
    var phi_24844_: i32;
    var local_118: f32;
    var phi_24848_: f32;
    var phi_24852_: f32;
    var phi_24870_: f32;
    var phi_24873_: vec3<f32>;
    var phi_24872_: vec3<f32>;
    var phi_24871_: i32;
    var local_119: bool;
    var phi_20749_: bool;
    var phi_20756_: bool;
    var phi_20763_: bool;
    var phi_20770_: bool;
    var phi_24909_: vec2<f32>;
    var phi_24907_: f32;
    var phi_24906_: f32;
    var phi_24905_: i32;
    var local_120: f32;
    var local_121: f32;
    var phi_24897_: f32;
    var phi_24894_: i32;
    var phi_24903_: f32;
    var phi_24900_: i32;
    var local_122: f32;
    var phi_24904_: f32;
    var phi_24908_: f32;
    var local_123: u32;
    var phi_20842_: bool;
    var phi_24877_: i32;
    var phi_24876_: i32;
    var phi_24874_: f32;
    var phi_24893_: vec2<f32>;
    var phi_24891_: f32;
    var phi_24890_: f32;
    var phi_24889_: i32;
    var local_124: f32;
    var local_125: f32;
    var phi_24881_: f32;
    var phi_24878_: i32;
    var phi_24887_: f32;
    var phi_24884_: i32;
    var local_126: f32;
    var phi_24888_: f32;
    var phi_24892_: f32;
    var phi_24910_: f32;
    var phi_24951_: vec3<f32>;
    var phi_24952_: vec3<f32>;
    var phi_25799_: vec3<f32>;
    var phi_24688_: vec3<f32>;
    var phi_24676_: vec3<f32>;
    var phi_24643_: vec3<f32>;
    var phi_24642_: i32;
    var local_127: vec3<f32>;
    var phi_24644_: i32;
    var phi_24645_: i32;
    var phi_24651_: i32;
    var phi_24652_: i32;
    var phi_24665_: vec3<f32>;
    var phi_24658_: vec3<f32>;
    var phi_24666_: vec2<f32>;
    var phi_25340_: vec3<f32>;
    var phi_25180_: vec3<f32>;
    var phi_25335_: vec3<f32>;
    var phi_25177_: vec3<f32>;
    var phi_25328_: f32;
    var phi_25331_: f32;
    var phi_25346_: vec3<f32>;
    var phi_6280_: bool;
    var phi_25347_: f32;
    var phi_25578_: vec2<f32>;
    var local_128: vec2<f32>;
    var local_129: f32;
    var local_130: f32;
    var local_131: f32;
    var local_132: f32;
    var local_133: f32;
    var local_134: f32;
    var local_135: vec3<f32>;
    var local_136: f32;
    var local_137: f32;
    var local_138: vec3<f32>;
    var local_139: vec3<f32>;
    var local_140: vec3<f32>;
    var local_141: f32;
    var local_142: vec3<f32>;
    var local_143: vec3<f32>;
    var local_144: f32;
    var local_145: vec3<f32>;
    var local_146: vec3<f32>;
    var local_147: vec3<f32>;
    var local_148: f32;
    var local_149: f32;
    var local_150: f32;
    var local_151: f32;
    var local_152: vec3<f32>;
    var local_153: vec3<f32>;
    var local_154: f32;
    var local_155: f32;
    var local_156: vec3<f32>;
    var local_157: vec3<f32>;
    var local_158: vec3<f32>;

    let _e403 = global_9.member_2;
    let _e405 = global_25;
    let _e409 = global_9.member_2[2u];
    let _e412 = global_9.member_3;
    let _e417 = global_9.member_3[2u];
    let _e419 = vec2<f32>((dot(_e403.xy, _e405) + _e409), (dot(_e412.xy, _e405) + _e417));
    let _e422 = global_9.member_7[0u];
    let _e423 = (_e422 > 0f);
    if _e423 {
        let _e426 = global_9.member_7[1u];
        let _e427 = global_13;
        let _e428 = global_14;
        let _e429 = global_15;
        let _e432 = global_10;
        let _e435 = normalize((transpose(mat3x3<f32>(_e427, _e428, _e429)) * normalize(_e432)));
        let _e438 = max((abs(_e435) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e439 = (_e438 * _e438);
        let _e447 = (_e439 / vec3(max(((_e439.x + _e439.y) + _e439.z), 0.00000001f)));
        let _e448 = global_12;
        let _e449 = (_e448 * _e422);
        let _e450 = dpdx(_e448);
        let _e451 = (_e450 * _e422);
        let _e452 = dpdy(_e448);
        let _e453 = (_e452 * _e422);
        let _e455 = global_9.member_7;
        let _e456 = _e455.zw;
        let _e459 = ((_e426 > 0.5f) && (_e426 < 1.5f));
        if _e459 {
            phi_23294_ = _e449.yz;
        } else {
            phi_23294_ = vec2<f32>(_e449.z, -(_e449.y));
        }
        let _e466 = phi_23294_;
        let _e467 = (_e466 + _e456);
        let _e468 = (_e426 > 1.5f);
        if _e468 {
            phi_23295_ = _e449.zx;
        } else {
            phi_23295_ = _e449.xz;
        }
        let _e472 = phi_23295_;
        let _e473 = (_e472 + _e456);
        if _e459 {
            phi_23296_ = _e449.yx;
        } else {
            phi_23296_ = vec2<f32>(_e449.x, -(_e449.y));
        }
        let _e480 = phi_23296_;
        let _e481 = (_e480 + _e456);
        if _e459 {
            phi_23297_ = _e451.yz;
        } else {
            phi_23297_ = vec2<f32>(_e451.z, -(_e451.y));
        }
        let _e488 = phi_23297_;
        if _e459 {
            phi_23298_ = _e453.yz;
        } else {
            phi_23298_ = vec2<f32>(_e453.z, -(_e453.y));
        }
        let _e495 = phi_23298_;
        let _e500 = vec4<f32>(_e488.x, _e488.y, _e495.x, _e495.y);
        if _e468 {
            phi_23299_ = _e451.zx;
        } else {
            phi_23299_ = _e451.xz;
        }
        let _e504 = phi_23299_;
        if _e468 {
            phi_23300_ = _e453.zx;
        } else {
            phi_23300_ = _e453.xz;
        }
        let _e508 = phi_23300_;
        let _e513 = vec4<f32>(_e504.x, _e504.y, _e508.x, _e508.y);
        if _e459 {
            phi_23301_ = _e451.yx;
        } else {
            phi_23301_ = vec2<f32>(_e451.x, -(_e451.y));
        }
        let _e520 = phi_23301_;
        if _e459 {
            phi_23302_ = _e453.yx;
        } else {
            phi_23302_ = vec2<f32>(_e453.x, -(_e453.y));
        }
        let _e527 = phi_23302_;
        let _e532 = vec4<f32>(_e520.x, _e520.y, _e527.x, _e527.y);
        phi_23303_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e447.x > 0f) {
            let _e537 = textureSampleGrad(global_26, global_6, _e467, _e500.xy, _e500.zw);
            phi_23303_ = (_e537 * _e447.x);
        }
        let _e540 = phi_23303_;
        phi_23304_ = _e540;
        if (_e447.y > 0f) {
            let _e545 = textureSampleGrad(global_26, global_6, _e473, _e513.xy, _e513.zw);
            phi_23304_ = (_e540 + (_e545 * _e447.y));
        }
        let _e549 = phi_23304_;
        phi_23305_ = _e549;
        if (_e447.z > 0f) {
            let _e554 = textureSampleGrad(global_26, global_6, _e481, _e532.xy, _e532.zw);
            phi_23305_ = (_e549 + (_e554 * _e447.z));
        }
        let _e558 = phi_23305_;
        phi_23476_ = _e532;
        phi_23454_ = _e481;
        phi_23427_ = _e513;
        phi_23407_ = _e473;
        phi_23382_ = _e500;
        phi_23363_ = _e467;
        phi_23344_ = _e447;
        phi_23324_ = _e435;
        phi_23306_ = _e558;
    } else {
        let _e559 = textureSample(global_26, global_6, _e419);
        phi_23476_ = vec4<f32>();
        phi_23454_ = vec2<f32>();
        phi_23427_ = vec4<f32>();
        phi_23407_ = vec2<f32>();
        phi_23382_ = vec4<f32>();
        phi_23363_ = vec2<f32>();
        phi_23344_ = vec3<f32>();
        phi_23324_ = vec3<f32>();
        phi_23306_ = _e559;
    }
    let _e561 = phi_23476_;
    let _e563 = phi_23454_;
    let _e565 = phi_23427_;
    let _e567 = phi_23407_;
    let _e569 = phi_23382_;
    let _e571 = phi_23363_;
    let _e573 = phi_23344_;
    let _e575 = phi_23324_;
    let _e577 = phi_23306_;
    let _e578 = global_27;
    let _e579 = _e578.xyz;
    let _e581 = global_9.member;
    let _e584 = _e577.xyz;
    let _e585 = ((_e579 * _e581.xyz) * _e584);
    let _e587 = global_27[3u];
    let _e590 = global_9.member[3u];
    let _e596 = global_9.member_1[0u];
    phi_23309_ = _e585;
    if (_e596 > 0.5f) {
        let _e598 = global_18;
        let _e601 = floor((_e598.xz * vec2<f32>(0.5f, 0.5f)));
        let _e605 = abs((_e601.x + _e601.y));
        phi_23309_ = (_e585 * select(0.75f, 1f, ((_e605 - (floor((_e605 / 2f)) * 2f)) < 0.5f)));
    }
    let _e614 = phi_23309_;
    let _e617 = global_9.member_3[3u];
    phi_24344_ = vec2<f32>(0f, 0f);
    phi_24270_ = 0f;
    phi_23681_ = _e614;
    if (_e617 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e622 = global_9.member_2[3u];
                let _e624 = vec4<f32>(_e622, _e617, 0f, 0f).xyy;
                let _e626 = floor((_e624 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e628 = (_e624 - (_e626 * 65536f));
                let _e630 = floor((_e628 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e632 = (_e628 - (_e630 * 256f));
                let _e644 = (_e626.y - 128f);
                let _e651 = (floor((_e644 * 0.03125f)) * 0.33333334f);
                let _e655 = global_10;
                let _e656 = normalize(_e655);
                let _e657 = global_11;
                let _e658 = _e657.xyz;
                let _e659 = dot(_e656, _e658);
                let _e665 = ((_e659 / max(length((_e658 - (_e656 * _e659))), 0.000001f)) * 25.5f);
                local_47 = ((vec3<f32>(_e632.x, _e630.x, _e626.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_128 = (vec2<f32>(_e632.y, _e630.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e665) < -2f) {
                    phi_23307_ = 0f;
                    break;
                }
                let _e668 = global_12;
                let _e669 = (_e668 * (4f * exp2(((_e644 - (floor((_e644 / 32f)) * 32f)) * 0.33333334f))));
                let _e670 = floor(_e669);
                let _e671 = (_e669 - _e670);
                let _e675 = ((_e671 * _e671) * (vec3<f32>(3f, 3f, 3f) - (_e671 * 2f)));
                let _e677 = bitcast<vec3<u32>>(vec3<i32>(_e670));
                let _e686 = ((((_e677.x * 1597334677u) ^ (_e677.y * 3812015801u)) ^ (_e677.z * 2798796415u)) * 1597334677u);
                let _e695 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(1f, 0f, 0f))));
                let _e704 = ((((_e695.x * 1597334677u) ^ (_e695.y * 3812015801u)) ^ (_e695.z * 2798796415u)) * 1597334677u);
                let _e715 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(0f, 1f, 0f))));
                let _e724 = ((((_e715.x * 1597334677u) ^ (_e715.y * 3812015801u)) ^ (_e715.z * 2798796415u)) * 1597334677u);
                let _e733 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(1f, 1f, 0f))));
                let _e742 = ((((_e733.x * 1597334677u) ^ (_e733.y * 3812015801u)) ^ (_e733.z * 2798796415u)) * 1597334677u);
                let _e754 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(0f, 0f, 1f))));
                let _e763 = ((((_e754.x * 1597334677u) ^ (_e754.y * 3812015801u)) ^ (_e754.z * 2798796415u)) * 1597334677u);
                let _e772 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(1f, 0f, 1f))));
                let _e781 = ((((_e772.x * 1597334677u) ^ (_e772.y * 3812015801u)) ^ (_e772.z * 2798796415u)) * 1597334677u);
                let _e791 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(0f, 1f, 1f))));
                let _e800 = ((((_e791.x * 1597334677u) ^ (_e791.y * 3812015801u)) ^ (_e791.z * 2798796415u)) * 1597334677u);
                let _e809 = bitcast<vec3<u32>>(vec3<i32>((_e670 + vec3<f32>(1f, 1f, 1f))));
                let _e818 = ((((_e809.x * 1597334677u) ^ (_e809.y * 3812015801u)) ^ (_e809.z * 2798796415u)) * 1597334677u);
                let _e831 = ((_e669 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e832 = floor(_e831);
                let _e833 = (_e831 - _e832);
                let _e837 = ((_e833 * _e833) * (vec3<f32>(3f, 3f, 3f) - (_e833 * 2f)));
                let _e839 = bitcast<vec3<u32>>(vec3<i32>(_e832));
                let _e848 = ((((_e839.x * 1597334677u) ^ (_e839.y * 3812015801u)) ^ (_e839.z * 2798796415u)) * 1597334677u);
                let _e857 = bitcast<vec3<u32>>(vec3<i32>((_e832 + vec3<f32>(1f, 0f, 0f))));
                let _e866 = ((((_e857.x * 1597334677u) ^ (_e857.y * 3812015801u)) ^ (_e857.z * 2798796415u)) * 1597334677u);
                let _e877 = bitcast<vec3<u32>>(vec3<i32>((_e832 + vec3<f32>(0f, 1f, 0f))));
                let _e886 = ((((_e877.x * 1597334677u) ^ (_e877.y * 3812015801u)) ^ (_e877.z * 2798796415u)) * 1597334677u);
                let _e895 = bitcast<vec3<u32>>(vec3<i32>((_e832 + vec3<f32>(1f, 1f, 0f))));
                let _e904 = ((((_e895.x * 1597334677u) ^ (_e895.y * 3812015801u)) ^ (_e895.z * 2798796415u)) * 1597334677u);
                let _e916 = bitcast<vec3<u32>>(vec3<i32>((_e832 + vec3<f32>(0f, 0f, 1f))));
                let _e925 = ((((_e916.x * 1597334677u) ^ (_e916.y * 3812015801u)) ^ (_e916.z * 2798796415u)) * 1597334677u);
                let _e934 = bitcast<vec3<u32>>(vec3<i32>((_e832 + vec3<f32>(1f, 0f, 1f))));
                let _e943 = ((((_e934.x * 1597334677u) ^ (_e934.y * 3812015801u)) ^ (_e934.z * 2798796415u)) * 1597334677u);
                let _e953 = bitcast<vec3<u32>>(vec3<i32>((_e832 + vec3<f32>(0f, 1f, 1f))));
                let _e962 = ((((_e953.x * 1597334677u) ^ (_e953.y * 3812015801u)) ^ (_e953.z * 2798796415u)) * 1597334677u);
                let _e971 = bitcast<vec3<u32>>(vec3<i32>((_e832 + vec3<f32>(1f, 1f, 1f))));
                let _e980 = ((((_e971.x * 1597334677u) ^ (_e971.y * 3812015801u)) ^ (_e971.z * 2798796415u)) * 1597334677u);
                let _e993 = mix(0.45f, 0.05f, _e651);
                phi_23307_ = smoothstep(-(_e993), _e993, ((_e665 + -24.45f) + ((((mix(mix(mix((f32(((_e686 ^ (_e686 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e704 ^ (_e704 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e675.x), mix((f32(((_e724 ^ (_e724 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e742 ^ (_e742 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e675.x), _e675.y), mix(mix((f32(((_e763 ^ (_e763 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e781 ^ (_e781 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e675.x), mix((f32(((_e800 ^ (_e800 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e818 ^ (_e818 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e675.x), _e675.y), _e675.z) * 0.65f) + (mix(mix(mix((f32(((_e848 ^ (_e848 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e866 ^ (_e866 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e837.x), mix((f32(((_e886 ^ (_e886 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e904 ^ (_e904 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e837.x), _e837.y), mix(mix((f32(((_e925 ^ (_e925 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e943 ^ (_e943 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e837.x), mix((f32(((_e962 ^ (_e962 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e980 ^ (_e980 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e837.x), _e837.y), _e837.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e651))));
                break;
            }
        }
        let _e1002 = phi_23307_;
        let _e1004 = local_47;
        let _e8907 = local_128;
        phi_24344_ = _e8907;
        phi_24270_ = _e1002;
        phi_23681_ = mix(_e614, ((_e579 * _e1004) * mix(vec3<f32>(1f, 1f, 1f), (_e584 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1002));
    }
    let _e1012 = phi_24344_;
    let _e1014 = phi_24270_;
    let _e1016 = phi_23681_;
    let _e1017 = global_10;
    let _e1018 = normalize(_e1017);
    let _e1021 = global_9.member_6[3u];
    let _e1022 = (_e1021 < -0.5f);
    phi_24153_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_23321_ = _e575;
    phi_23313_ = _e1018;
    if _e1022 {
        let _e1023 = textureSample(global_28, global_6, _e405);
        let _e1024 = global_11;
        let _e1025 = _e1024.xyz;
        let _e1028 = (_e1025 - (_e1018 * dot(_e1018, _e1025)));
        phi_23312_ = _e1018;
        if (dot(_e1028, _e1028) > 0.000000000001f) {
            let _e1031 = normalize(_e1028);
            let _e1034 = global_11[3u];
            phi_23312_ = normalize((((_e1031 * ((_e1023.x * 2f) - 1f)) + ((cross(_e1018, _e1031) * select(1f, -1f, (_e1034 < 0f))) * ((_e1023.y * 2f) - 1f))) + (_e1018 * ((_e1023.z * 2f) - 1f))));
        }
        let _e1054 = phi_23312_;
        phi_23339_ = _e575;
        if _e423 {
            let _e1055 = global_13;
            let _e1056 = global_14;
            let _e1057 = global_15;
            phi_23339_ = normalize((transpose(mat3x3<f32>(_e1055, _e1056, _e1057)) * _e1054));
        }
        let _e1063 = phi_23339_;
        phi_24153_ = _e1023;
        phi_23321_ = _e1063;
        phi_23313_ = _e1054;
    }
    let _e1065 = phi_24153_;
    let _e1067 = phi_23321_;
    let _e1069 = phi_23313_;
    let _e1072 = global_9.member_6[1u];
    let _e1073 = (_e1072 > 0.5f);
    if (_e1073 && _e423) {
        let _e1077 = global_9.member_7[1u];
        let _e1080 = ((_e1077 > 0.5f) && (_e1077 < 1.5f));
        let _e1082 = sign((_e1067 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_23445_ = vec3<f32>(0f, 0f, 0f);
        if (_e573.x > 0f) {
            let _e1085 = vec3(_e1080);
            let _e1086 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1085);
            let _e1087 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1085);
            let _e1089 = vec3<f32>(_e1082.x, 0f, 0f);
            let _e1092 = textureSampleGrad(global_16, global_6, _e571, _e569.xy, _e569.zw);
            let _e1095 = global_9.member_6[2u];
            if (_e1095 > 0.5f) {
                if (_e1095 > 1.5f) {
                    phi_23394_ = _e1092.xw;
                } else {
                    phi_23394_ = _e1092.xy;
                }
                let _e1101 = phi_23394_;
                let _e1103 = ((_e1101 * 2f) - vec2<f32>(1f, 1f));
                phi_23395_ = vec3<f32>(_e1103.x, _e1103.y, sqrt(clamp((1f - dot(_e1103, _e1103)), 0f, 1f)));
            } else {
                phi_23395_ = ((_e1092.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1115 = phi_23395_;
            let _e1118 = global_9.member_4[2u];
            let _e1120 = (_e1115.xy * _e1118);
            let _e1125 = vec3<f32>(_e1120.x, _e1115.y, _e1115.z);
            let _e1135 = (vec3<f32>(dot(_e1067, _e1086), dot(_e1067, _e1087), dot(_e1067, _e1089)) + vec3<f32>(0f, 0f, 1f));
            let _e1136 = (vec3<f32>(_e1125.x, _e1120.y, _e1125.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1142 = (((_e1135 * dot(_e1135, _e1136)) / vec3(_e1135.z)) - _e1136);
            phi_23445_ = ((((_e1086 * _e1142.x) + (_e1087 * _e1142.y)) + (_e1089 * _e1142.z)) * _e573.x);
        }
        let _e1153 = phi_23445_;
        phi_23494_ = _e1153;
        if (_e573.y > 0f) {
            let _e1157 = vec3((_e1077 > 1.5f));
            let _e1158 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1157);
            let _e1159 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1157);
            let _e1161 = vec3<f32>(0f, _e1082.y, 0f);
            let _e1164 = textureSampleGrad(global_16, global_6, _e567, _e565.xy, _e565.zw);
            let _e1167 = global_9.member_6[2u];
            if (_e1167 > 0.5f) {
                if (_e1167 > 1.5f) {
                    phi_23438_ = _e1164.xw;
                } else {
                    phi_23438_ = _e1164.xy;
                }
                let _e1173 = phi_23438_;
                let _e1175 = ((_e1173 * 2f) - vec2<f32>(1f, 1f));
                phi_23439_ = vec3<f32>(_e1175.x, _e1175.y, sqrt(clamp((1f - dot(_e1175, _e1175)), 0f, 1f)));
            } else {
                phi_23439_ = ((_e1164.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1187 = phi_23439_;
            let _e1190 = global_9.member_4[2u];
            let _e1192 = (_e1187.xy * _e1190);
            let _e1197 = vec3<f32>(_e1192.x, _e1187.y, _e1187.z);
            let _e1207 = (vec3<f32>(dot(_e1067, _e1158), dot(_e1067, _e1159), dot(_e1067, _e1161)) + vec3<f32>(0f, 0f, 1f));
            let _e1208 = (vec3<f32>(_e1197.x, _e1192.y, _e1197.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1214 = (((_e1207 * dot(_e1207, _e1208)) / vec3(_e1207.z)) - _e1208);
            phi_23494_ = (_e1153 + ((((_e1158 * _e1214.x) + (_e1159 * _e1214.y)) + (_e1161 * _e1214.z)) * _e573.y));
        }
        let _e1226 = phi_23494_;
        phi_23495_ = _e1226;
        if (_e573.z > 0f) {
            let _e1229 = vec3(_e1080);
            let _e1230 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1229);
            let _e1231 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1229);
            let _e1233 = vec3<f32>(0f, 0f, _e1082.z);
            let _e1236 = textureSampleGrad(global_16, global_6, _e563, _e561.xy, _e561.zw);
            let _e1239 = global_9.member_6[2u];
            if (_e1239 > 0.5f) {
                if (_e1239 > 1.5f) {
                    phi_23487_ = _e1236.xw;
                } else {
                    phi_23487_ = _e1236.xy;
                }
                let _e1245 = phi_23487_;
                let _e1247 = ((_e1245 * 2f) - vec2<f32>(1f, 1f));
                phi_23488_ = vec3<f32>(_e1247.x, _e1247.y, sqrt(clamp((1f - dot(_e1247, _e1247)), 0f, 1f)));
            } else {
                phi_23488_ = ((_e1236.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1259 = phi_23488_;
            let _e1262 = global_9.member_4[2u];
            let _e1264 = (_e1259.xy * _e1262);
            let _e1269 = vec3<f32>(_e1264.x, _e1259.y, _e1259.z);
            let _e1279 = (vec3<f32>(dot(_e1067, _e1230), dot(_e1067, _e1231), dot(_e1067, _e1233)) + vec3<f32>(0f, 0f, 1f));
            let _e1280 = (vec3<f32>(_e1269.x, _e1264.y, _e1269.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1286 = (((_e1279 * dot(_e1279, _e1280)) / vec3(_e1279.z)) - _e1280);
            phi_23495_ = (_e1226 + ((((_e1230 * _e1286.x) + (_e1231 * _e1286.y)) + (_e1233 * _e1286.z)) * _e573.z));
        }
        let _e1298 = phi_23495_;
        let _e1299 = global_13;
        let _e1300 = global_14;
        let _e1301 = global_15;
        let _e1304 = cross(_e1299, _e1300);
        phi_23499_ = normalize(((mat3x3<f32>(cross(_e1300, _e1301), cross(_e1301, _e1299), _e1304) * _e1298) * select(1f, -1f, (dot(_e1304, _e1301) < 0f))));
    } else {
        phi_23500_ = _e1069;
        if _e1073 {
            let _e1312 = global_11;
            let _e1313 = _e1312.xyz;
            let _e1316 = (_e1313 - (_e1069 * dot(_e1069, _e1313)));
            phi_23501_ = _e1069;
            if (dot(_e1316, _e1316) > 0.000000000001f) {
                let _e1319 = normalize(_e1316);
                let _e1322 = global_11[3u];
                let _e1326 = textureSample(global_16, global_6, _e419);
                let _e1329 = global_9.member_6[2u];
                if (_e1329 > 0.5f) {
                    if (_e1329 > 1.5f) {
                        phi_23315_ = _e1326.xw;
                    } else {
                        phi_23315_ = _e1326.xy;
                    }
                    let _e1335 = phi_23315_;
                    let _e1337 = ((_e1335 * 2f) - vec2<f32>(1f, 1f));
                    phi_23316_ = vec3<f32>(_e1337.x, _e1337.y, sqrt(clamp((1f - dot(_e1337, _e1337)), 0f, 1f)));
                } else {
                    phi_23316_ = ((_e1326.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1349 = phi_23316_;
                let _e1352 = global_9.member_4[2u];
                let _e1354 = (_e1349.xy * _e1352);
                phi_23501_ = normalize((((_e1319 * _e1354.x) + ((cross(_e1069, _e1319) * select(1f, -1f, (_e1322 < 0f))) * _e1354.y)) + (_e1069 * _e1349.z)));
            }
            let _e1365 = phi_23501_;
            phi_23500_ = _e1365;
        }
        let _e1367 = phi_23500_;
        phi_23499_ = _e1367;
    }
    let _e1369 = phi_23499_;
    let _e1372 = global_9.member_5[3u];
    let _e1373 = (_e1372 > 0.5f);
    if _e1373 {
        let _e1376 = global_9.member_1[2u];
        phi_23496_ = clamp(_e1376, 0f, 1f);
    } else {
        phi_23496_ = 0f;
    }
    let _e1379 = phi_23496_;
    phi_5785_ = _e1373;
    if _e1373 {
        let _e1380 = global_24;
        phi_5785_ = !(_e1380);
    }
    let _e1383 = phi_5785_;
    phi_23611_ = _e1369;
    if (_e1383 && (_e1379 <= 0f)) {
        phi_23611_ = -(_e1369);
    }
    let _e1388 = phi_23611_;
    let _e1390 = global.member_4;
    let _e1392 = normalize(_e1390.xyz);
    let _e1394 = global.member_6;
    let _e1395 = _e1394.xyz;
    let _e1396 = global_18;
    let _e1397 = (_e1395 - _e1396);
    let _e1398 = normalize(_e1397);
    let _e1400 = normalize((_e1392 + _e1398));
    let _e1401 = global_24;
    let _e1403 = (_e1018 * select(-1f, 1f, _e1401));
    let _e1405 = global_29[0u];
    let _e1406 = (_e1405 > 0.5f);
    let _e1409 = global.member_5[3u];
    phi_24453_ = 1f;
    phi_24410_ = _e1016;
    if ((_e1409 > 0.5f) && _e1406) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1415 = global.member_21[0u];
                let _e1416 = i32(_e1415);
                let _e1418 = global.member_20;
                let _e1423 = global.member_20[3u];
                let _e1424 = (dot(_e1418.xyz, _e1396) + _e1423);
                phi_23502_ = 0i;
                local_67 = _e1424;
                local_68 = _e1424;
                local_69 = _e1424;
                loop {
                    let _e1426 = phi_23502_;
                    local_48 = _e1426;
                    local_49 = _e1426;
                    local_50 = _e1426;
                    local_51 = _e1426;
                    local_52 = _e1426;
                    local_53 = _e1426;
                    local_54 = _e1426;
                    local_59 = _e1426;
                    local_60 = _e1426;
                    local_61 = _e1426;
                    let _e1428 = (_e1426 < (_e1416 - 1i));
                    phi_8039_ = _e1428;
                    if _e1428 {
                        let _e1431 = global.member_16[_e1426];
                        phi_8039_ = (_e1424 > _e1431);
                    }
                    let _e1434 = phi_8039_;
                    if _e1434 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_23502_ = (_e1426 + 1i);
                    }
                }
                let _e1438 = local_48;
                let _e1440 = global.member_16[_e1438];
                if (_e1424 > _e1440) {
                    phi_23580_ = vec3<f32>(1f, 1f, 1f);
                    phi_23579_ = 1f;
                    break;
                }
                let _e1442 = dot(_e1403, _e1392);
                let _e1446 = sqrt(max((1f - (_e1442 * _e1442)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1450 = global.member_25[2u];
                        let _e1451 = (_e1450 <= 0f);
                        local_55 = _e1450;
                        local_62 = _e1451;
                        local_63 = _e1450;
                        if _e1451 {
                            let _e1454 = global.member_22[2u];
                            phi_23504_ = _e1454;
                            break;
                        }
                        let _e1457 = global.member_14[0i];
                        let _e1460 = local_49;
                        let _e1462 = global.member_14[_e1460];
                        let _e1482 = global.member_25[3u];
                        phi_23504_ = max((_e1482 * (length(vec3<f32>(_e1462[0].x, _e1462[1].x, _e1462[2].x)) / length(vec3<f32>(_e1457[0].x, _e1457[1].x, _e1457[2].x)))), min(_e1482, 1f));
                        break;
                    }
                }
                let _e1487 = phi_23504_;
                let _e1490 = local_50;
                let _e1492 = global.member_18[_e1490];
                let _e1497 = (_e1396 + (_e1403 * (_e1492 * (1f + (_e1487 * _e1446)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1501 = local_51;
                        let _e1503 = global.member_14[_e1501];
                        let _e1508 = (_e1503 * vec4<f32>(_e1497.x, _e1497.y, _e1497.z, 1f));
                        let _e1510 = (_e1508.x < 0f);
                        phi_8229_ = _e1510;
                        if !(_e1510) {
                            phi_8229_ = (_e1508.x > 1f);
                        }
                        let _e1514 = phi_8229_;
                        phi_8236_ = _e1514;
                        if !(_e1514) {
                            phi_8236_ = (_e1508.y < 0f);
                        }
                        let _e1519 = phi_8236_;
                        phi_8243_ = _e1519;
                        if !(_e1519) {
                            phi_8243_ = (_e1508.y > 1f);
                        }
                        let _e1524 = phi_8243_;
                        if _e1524 {
                            phi_23522_ = 1f;
                            break;
                        }
                        let _e1526 = local_52;
                        let _e1530 = local_53;
                        let _e1536 = global.member_23;
                        let _e1537 = _e1536.xy;
                        let _e1538 = (vec2<f32>(f32((_e1526 & 1i)), f32((_e1530 >> bitcast<u32>(1i)))) * _e1537);
                        let _e1543 = local_54;
                        let _e1545 = global.member_19[_e1543];
                        let _e1546 = (min(_e1508.z, 1f) - _e1545);
                        let _e1549 = (_e1538 + (_e1508.xy * _e1537));
                        let _e1551 = global.member_22;
                        let _e1552 = _e1551.xy;
                        let _e1553 = (_e1552 * 0.5f);
                        let _e1554 = (_e1538 + _e1553);
                        let _e1556 = ((_e1538 + _e1537) - _e1553);
                        let _e1561 = vec4<f32>(_e1554.x, _e1554.y, _e1556.x, _e1556.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1564 = local_55;
                                let _e1565 = i32(_e1564);
                                if (_e1565 > 0i) {
                                    let _e1568 = global_3;
                                    let _e1572 = global.member_10[3u];
                                    let _e1580 = (fract((52.982918f * fract(dot((_e1568.xy + vec2((5.588238f * _e1572))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_23521_ = vec2<f32>(cos(_e1580), sin(_e1580));
                                    phi_23519_ = 0f;
                                    phi_23518_ = 0f;
                                    phi_23517_ = 0i;
                                    loop {
                                        let _e1587 = phi_23521_;
                                        let _e1589 = phi_23519_;
                                        let _e1591 = phi_23518_;
                                        let _e1593 = phi_23517_;
                                        local_56 = _e1591;
                                        local_57 = _e1589;
                                        if (_e1593 < _e1565) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1597 = ((f32(_e1593) + 0.5f) * (1f / f32(_e1565)));
                                            let _e1601 = (1f - (0.5f * _e1597));
                                            let _e1606 = clamp((_e1549 + ((_e1587 * sqrt(_e1597)) * (_e1552 * _e1487))), _e1561.xy, _e1561.zw);
                                            let _e1611 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1606.x, _e1606.y, _e1546).xy, _e1546);
                                            phi_23521_ = vec2<f32>(((_e1587.x * -0.7373688f) - (_e1587.y * 0.6754903f)), ((_e1587.x * 0.6754903f) + (_e1587.y * -0.7373688f)));
                                            phi_23519_ = (_e1589 + _e1601);
                                            phi_23518_ = (_e1591 + (_e1601 * _e1611));
                                            phi_23517_ = (_e1593 + 1i);
                                        }
                                    }
                                    let _e1626 = local_56;
                                    let _e1628 = local_57;
                                    phi_23520_ = (_e1626 / _e1628);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1633 = global.member_22[2u];
                                        let _e1634 = i32(_e1633);
                                        if (_e1634 <= 0i) {
                                            let _e1638 = clamp(_e1549, _e1561.xy, _e1561.zw);
                                            let _e1643 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1638.x, _e1638.y, _e1546).xy, _e1546);
                                            phi_23516_ = _e1643;
                                            break;
                                        }
                                        let _e1645 = ((_e1549 / _e1552) + vec2<f32>(0.5f, 0.5f));
                                        let _e1646 = floor(_e1645);
                                        let _e1647 = (_e1645 - _e1646);
                                        let _e1649 = (_e1634 == 1i);
                                        if _e1649 {
                                            let _e1650 = (_e1647 * 2f);
                                            local_43[0i] = (vec2<f32>(3f, 3f) - _e1650);
                                            local_43[1i] = (vec2<f32>(1f, 1f) + _e1650);
                                            let _e1656 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(2f, 2f) - _e1647) / _e1656) - vec2<f32>(1f, 1f));
                                            let _e1660 = local_43[1i];
                                            local_44[1i] = ((_e1647 / _e1660) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1664 = (_e1647 * 3f);
                                            local_43[0i] = (vec2<f32>(4f, 4f) - _e1664);
                                            local_43[1i] = vec2<f32>(7f, 7f);
                                            local_43[2i] = (vec2<f32>(1f, 1f) + _e1664);
                                            let _e1672 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(3f, 3f) - (_e1647 * 2f)) / _e1672) - vec2<f32>(2f, 2f));
                                            let _e1677 = local_43[1i];
                                            local_44[1i] = ((vec2<f32>(3f, 3f) + _e1647) / _e1677);
                                            let _e1680 = local_43[2i];
                                            local_44[2i] = ((_e1647 / _e1680) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1685 = select(3i, 2i, _e1649);
                                        phi_23509_ = 0f;
                                        phi_23506_ = 0i;
                                        loop {
                                            let _e1687 = phi_23509_;
                                            let _e1689 = phi_23506_;
                                            local_58 = _e1687;
                                            if (_e1689 < _e1685) {
                                                phi_23515_ = _e1687;
                                                phi_23512_ = 0i;
                                                loop {
                                                    let _e1692 = phi_23515_;
                                                    let _e1694 = phi_23512_;
                                                    local_129 = _e1692;
                                                    if (_e1694 < _e1685) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1698 = local_44[_e1694][0u];
                                                        let _e1701 = local_44[_e1689][1u];
                                                        let _e1707 = clamp((_e1552 * ((_e1646 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1698, _e1701))), _e1561.xy, _e1561.zw);
                                                        let _e1710 = local_43[_e1694][0u];
                                                        let _e1713 = local_43[_e1689][1u];
                                                        let _e1719 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1707.x, _e1707.y, _e1546).xy, _e1546);
                                                        phi_23515_ = (_e1692 + ((_e1710 * _e1713) * _e1719));
                                                        phi_23512_ = (_e1694 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8954 = local_129;
                                                phi_23509_ = _e8954;
                                                phi_23506_ = (_e1689 + 1i);
                                            }
                                        }
                                        let _e1725 = local_58;
                                        phi_23516_ = (_e1725 * select(0.0069444445f, 0.0625f, _e1649));
                                        break;
                                    }
                                }
                                let _e1728 = phi_23516_;
                                phi_23520_ = _e1728;
                                break;
                            }
                        }
                        let _e1730 = phi_23520_;
                        phi_23522_ = _e1730;
                        break;
                    }
                }
                let _e1732 = phi_23522_;
                local_45 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1734 = local_59;
                let _e1736 = local_45[_e1734];
                let _e1739 = local_60;
                let _e1741 = global.member_17[_e1739];
                phi_23577_ = _e1732;
                phi_23574_ = _e1736;
                if (_e1424 > _e1741) {
                    let _e1745 = ((_e1424 - _e1741) / (_e1440 - _e1741));
                    let _e1747 = local_61;
                    let _e1748 = (_e1747 + 1i);
                    if (_e1748 < _e1416) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1752 = local_62;
                                if _e1752 {
                                    let _e1755 = global.member_22[2u];
                                    phi_23533_ = _e1755;
                                    break;
                                }
                                let _e1758 = global.member_14[0i];
                                let _e1761 = global.member_14[_e1748];
                                let _e1781 = global.member_25[3u];
                                phi_23533_ = max((_e1781 * (length(vec3<f32>(_e1761[0].x, _e1761[1].x, _e1761[2].x)) / length(vec3<f32>(_e1758[0].x, _e1758[1].x, _e1758[2].x)))), min(_e1781, 1f));
                                break;
                            }
                        }
                        let _e1786 = phi_23533_;
                        let _e1789 = global.member_18[_e1748];
                        let _e1794 = (_e1396 + (_e1403 * (_e1789 * (1f + (_e1786 * _e1446)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1798 = global.member_14[_e1748];
                                let _e1803 = (_e1798 * vec4<f32>(_e1794.x, _e1794.y, _e1794.z, 1f));
                                let _e1805 = (_e1803.x < 0f);
                                phi_8715_ = _e1805;
                                if !(_e1805) {
                                    phi_8715_ = (_e1803.x > 1f);
                                }
                                let _e1809 = phi_8715_;
                                phi_8722_ = _e1809;
                                if !(_e1809) {
                                    phi_8722_ = (_e1803.y < 0f);
                                }
                                let _e1814 = phi_8722_;
                                phi_8729_ = _e1814;
                                if !(_e1814) {
                                    phi_8729_ = (_e1803.y > 1f);
                                }
                                let _e1819 = phi_8729_;
                                if _e1819 {
                                    phi_23552_ = 1f;
                                    break;
                                }
                                let _e1827 = global.member_23;
                                let _e1828 = _e1827.xy;
                                let _e1829 = (vec2<f32>(f32((_e1748 & 1i)), f32((_e1748 >> bitcast<u32>(1i)))) * _e1828);
                                let _e1834 = global.member_19[_e1748];
                                let _e1835 = (min(_e1803.z, 1f) - _e1834);
                                let _e1838 = (_e1829 + (_e1803.xy * _e1828));
                                let _e1840 = global.member_22;
                                let _e1841 = _e1840.xy;
                                let _e1842 = (_e1841 * 0.5f);
                                let _e1843 = (_e1829 + _e1842);
                                let _e1845 = ((_e1829 + _e1828) - _e1842);
                                let _e1850 = vec4<f32>(_e1843.x, _e1843.y, _e1845.x, _e1845.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1853 = local_63;
                                        let _e1854 = i32(_e1853);
                                        if (_e1854 > 0i) {
                                            let _e1857 = global_3;
                                            let _e1861 = global.member_10[3u];
                                            let _e1869 = (fract((52.982918f * fract(dot((_e1857.xy + vec2((5.588238f * _e1861))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_23551_ = vec2<f32>(cos(_e1869), sin(_e1869));
                                            phi_23549_ = 0f;
                                            phi_23548_ = 0f;
                                            phi_23547_ = 0i;
                                            loop {
                                                let _e1876 = phi_23551_;
                                                let _e1878 = phi_23549_;
                                                let _e1880 = phi_23548_;
                                                let _e1882 = phi_23547_;
                                                local_64 = _e1880;
                                                local_65 = _e1878;
                                                if (_e1882 < _e1854) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1886 = ((f32(_e1882) + 0.5f) * (1f / f32(_e1854)));
                                                    let _e1890 = (1f - (0.5f * _e1886));
                                                    let _e1895 = clamp((_e1838 + ((_e1876 * sqrt(_e1886)) * (_e1841 * _e1786))), _e1850.xy, _e1850.zw);
                                                    let _e1900 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1895.x, _e1895.y, _e1835).xy, _e1835);
                                                    phi_23551_ = vec2<f32>(((_e1876.x * -0.7373688f) - (_e1876.y * 0.6754903f)), ((_e1876.x * 0.6754903f) + (_e1876.y * -0.7373688f)));
                                                    phi_23549_ = (_e1878 + _e1890);
                                                    phi_23548_ = (_e1880 + (_e1890 * _e1900));
                                                    phi_23547_ = (_e1882 + 1i);
                                                }
                                            }
                                            let _e1915 = local_64;
                                            let _e1917 = local_65;
                                            phi_23550_ = (_e1915 / _e1917);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1922 = global.member_22[2u];
                                                let _e1923 = i32(_e1922);
                                                if (_e1923 <= 0i) {
                                                    let _e1927 = clamp(_e1838, _e1850.xy, _e1850.zw);
                                                    let _e1932 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1927.x, _e1927.y, _e1835).xy, _e1835);
                                                    phi_23546_ = _e1932;
                                                    break;
                                                }
                                                let _e1934 = ((_e1838 / _e1841) + vec2<f32>(0.5f, 0.5f));
                                                let _e1935 = floor(_e1934);
                                                let _e1936 = (_e1934 - _e1935);
                                                let _e1938 = (_e1923 == 1i);
                                                if _e1938 {
                                                    let _e1939 = (_e1936 * 2f);
                                                    local_41[0i] = (vec2<f32>(3f, 3f) - _e1939);
                                                    local_41[1i] = (vec2<f32>(1f, 1f) + _e1939);
                                                    let _e1945 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(2f, 2f) - _e1936) / _e1945) - vec2<f32>(1f, 1f));
                                                    let _e1949 = local_41[1i];
                                                    local_42[1i] = ((_e1936 / _e1949) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1953 = (_e1936 * 3f);
                                                    local_41[0i] = (vec2<f32>(4f, 4f) - _e1953);
                                                    local_41[1i] = vec2<f32>(7f, 7f);
                                                    local_41[2i] = (vec2<f32>(1f, 1f) + _e1953);
                                                    let _e1961 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(3f, 3f) - (_e1936 * 2f)) / _e1961) - vec2<f32>(2f, 2f));
                                                    let _e1966 = local_41[1i];
                                                    local_42[1i] = ((vec2<f32>(3f, 3f) + _e1936) / _e1966);
                                                    let _e1969 = local_41[2i];
                                                    local_42[2i] = ((_e1936 / _e1969) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1974 = select(3i, 2i, _e1938);
                                                phi_23539_ = 0f;
                                                phi_23536_ = 0i;
                                                loop {
                                                    let _e1976 = phi_23539_;
                                                    let _e1978 = phi_23536_;
                                                    local_66 = _e1976;
                                                    if (_e1978 < _e1974) {
                                                        phi_23545_ = _e1976;
                                                        phi_23542_ = 0i;
                                                        loop {
                                                            let _e1981 = phi_23545_;
                                                            let _e1983 = phi_23542_;
                                                            local_130 = _e1981;
                                                            if (_e1983 < _e1974) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1987 = local_42[_e1983][0u];
                                                                let _e1990 = local_42[_e1978][1u];
                                                                let _e1996 = clamp((_e1841 * ((_e1935 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1987, _e1990))), _e1850.xy, _e1850.zw);
                                                                let _e1999 = local_41[_e1983][0u];
                                                                let _e2002 = local_41[_e1978][1u];
                                                                let _e2008 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1996.x, _e1996.y, _e1835).xy, _e1835);
                                                                phi_23545_ = (_e1981 + ((_e1999 * _e2002) * _e2008));
                                                                phi_23542_ = (_e1983 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8979 = local_130;
                                                        phi_23539_ = _e8979;
                                                        phi_23536_ = (_e1978 + 1i);
                                                    }
                                                }
                                                let _e2014 = local_66;
                                                phi_23546_ = (_e2014 * select(0.0069444445f, 0.0625f, _e1938));
                                                break;
                                            }
                                        }
                                        let _e2017 = phi_23546_;
                                        phi_23550_ = _e2017;
                                        break;
                                    }
                                }
                                let _e2019 = phi_23550_;
                                phi_23552_ = _e2019;
                                break;
                            }
                        }
                        let _e2021 = phi_23552_;
                        local_46 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2024 = local_46[_e1748];
                        phi_23578_ = mix(_e1732, _e2021, _e1745);
                        phi_23575_ = mix(_e1736, _e2024, vec3(_e1745));
                    } else {
                        phi_23578_ = mix(_e1732, 1f, _e1745);
                        phi_23575_ = _e1736;
                    }
                    let _e2029 = phi_23578_;
                    let _e2031 = phi_23575_;
                    phi_23577_ = _e2029;
                    phi_23574_ = _e2031;
                }
                let _e2033 = phi_23577_;
                let _e2035 = phi_23574_;
                let _e2038 = global.member_22[3u];
                phi_23580_ = select(vec3<f32>(1f, 1f, 1f), _e2035, vec3((_e2038 > 0.5f)));
                phi_23579_ = _e2033;
                break;
            }
        }
        let _e2043 = phi_23580_;
        let _e2045 = phi_23579_;
        phi_24454_ = _e2045;
        if (_e2045 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2049 = smoothstep(0f, 0.05f, dot(_e1388, _e1392));
                    let _e2052 = global.member_21[1u];
                    if ((_e2052 < 0.5f) || (_e2049 <= 0f)) {
                        phi_23660_ = 1f;
                        break;
                    }
                    let _e2058 = global.member_24[3u];
                    let _e2059 = i32(_e2058);
                    let _e2060 = global_3;
                    let _e2062 = vec2<i32>(_e2060.xy);
                    let _e2072 = i32(_e2052);
                    let _e2074 = local_67;
                    let _e2078 = local_68;
                    phi_23640_ = 0f;
                    phi_23639_ = 255f;
                    phi_23638_ = 0f;
                    phi_23637_ = -1i;
                    phi_23647_ = (0.1f * _e2078);
                    loop {
                        let _e2081 = phi_23640_;
                        let _e2083 = phi_23639_;
                        let _e2085 = phi_23638_;
                        let _e2087 = phi_23637_;
                        let _e2089 = phi_23647_;
                        local_70 = _e2085;
                        local_71 = _e2085;
                        local_72 = _e2081;
                        local_73 = _e2083;
                        if (_e2087 <= 1i) {
                            phi_23655_ = _e2085;
                            phi_23651_ = _e2081;
                            phi_23646_ = _e2089;
                            phi_23642_ = -1i;
                            phi_25726_ = _e2083;
                            loop {
                                let _e2092 = phi_23655_;
                                let _e2094 = phi_23651_;
                                let _e2096 = phi_23646_;
                                let _e2098 = phi_23642_;
                                let _e2100 = phi_25726_;
                                local_131 = _e2094;
                                local_132 = _e2100;
                                local_133 = _e2092;
                                local_134 = _e2096;
                                if (_e2098 <= 1i) {
                                    let _e2103 = ((_e2062 >> bitcast<vec2<u32>>(vec2(_e2059))) + vec2<i32>(_e2098, _e2087));
                                    let _e2105 = (_e2103.x < 0i);
                                    phi_9218_ = _e2105;
                                    if !(_e2105) {
                                        phi_9218_ = (_e2103.y < 0i);
                                    }
                                    let _e2110 = phi_9218_;
                                    phi_9226_ = _e2110;
                                    if !(_e2110) {
                                        phi_9226_ = (_e2103.x >= _e2072);
                                    }
                                    let _e2114 = phi_9226_;
                                    if _e2114 {
                                        phi_25738_ = _e2092;
                                        phi_25737_ = _e2094;
                                        phi_25735_ = _e2096;
                                        phi_25727_ = _e2100;
                                        continue;
                                    }
                                    let _e2119 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2062) / vec2(f32((1i << bitcast<u32>(_e2059))))) - vec2<f32>(_e2103)))), vec2<f32>(0f, 0f));
                                    let _e2122 = (_e2119.x * _e2119.y);
                                    let _e2128 = global_4.member[((_e2103.y * _e2072) + _e2103.x)];
                                    let _e2132 = local_69;
                                    let _e2134 = abs((bitcast<f32>((_e2128 & 4294967040u)) - _e2132));
                                    let _e2135 = (_e2134 < _e2096);
                                    phi_25730_ = _e2100;
                                    if _e2135 {
                                        phi_25730_ = f32((_e2128 & 255u));
                                    }
                                    let _e2139 = phi_25730_;
                                    let _e2140 = select(_e2096, _e2134, _e2135);
                                    if ((_e2122 <= 0f) || (_e2134 > ((0.005f * _e2074) + 0.001f))) {
                                        phi_25738_ = _e2092;
                                        phi_25737_ = _e2094;
                                        phi_25735_ = _e2140;
                                        phi_25727_ = _e2139;
                                        continue;
                                    }
                                    phi_25738_ = (_e2092 + _e2122);
                                    phi_25737_ = (_e2094 + (_e2122 * f32((_e2128 & 255u))));
                                    phi_25735_ = _e2140;
                                    phi_25727_ = _e2139;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2150 = phi_25738_;
                                    let _e2152 = phi_25737_;
                                    let _e2154 = phi_25735_;
                                    let _e2156 = phi_25727_;
                                    phi_23655_ = _e2150;
                                    phi_23651_ = _e2152;
                                    phi_23646_ = _e2154;
                                    phi_23642_ = (_e2098 + 1i);
                                    phi_25726_ = _e2156;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e8997 = local_131;
                            phi_23640_ = _e8997;
                            let _e9000 = local_132;
                            phi_23639_ = _e9000;
                            let _e9003 = local_133;
                            phi_23638_ = _e9003;
                            phi_23637_ = (_e2087 + 1i);
                            let _e9007 = local_134;
                            phi_23647_ = _e9007;
                        }
                    }
                    let _e2160 = local_70;
                    if (_e2160 > 0f) {
                        let _e2163 = local_71;
                        let _e2166 = local_72;
                        phi_23641_ = (_e2166 / (255f * _e2163));
                    } else {
                        let _e2169 = local_73;
                        phi_23641_ = (_e2169 * 0.003921569f);
                    }
                    let _e2172 = phi_23641_;
                    phi_23660_ = mix(1f, _e2172, _e2049);
                    break;
                }
            }
            let _e2175 = phi_23660_;
            phi_24454_ = (_e2045 * _e2175);
        }
        let _e2178 = phi_24454_;
        phi_24453_ = _e2178;
        phi_24410_ = (_e1016 * _e2043);
    }
    let _e2181 = phi_24453_;
    let _e2183 = phi_24410_;
    let _e2185 = global.member_5;
    let _e2189 = global.member_4[3u];
    let _e2190 = (_e2185.xyz * _e2189);
    if (_e1021 > 0.5f) {
        phi_24100_ = 1f;
    } else {
        let _e2194 = global_9.member_4[3u];
        if _e423 {
            phi_23993_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e573.x > 0f) {
                let _e2199 = textureSampleGrad(global_28, global_6, _e571, _e569.xy, _e569.zw);
                phi_23993_ = (_e2199 * _e573.x);
            }
            let _e2202 = phi_23993_;
            phi_24097_ = _e2202;
            if (_e573.y > 0f) {
                let _e2207 = textureSampleGrad(global_28, global_6, _e567, _e565.xy, _e565.zw);
                phi_24097_ = (_e2202 + (_e2207 * _e573.y));
            }
            let _e2211 = phi_24097_;
            phi_24098_ = _e2211;
            if (_e573.z > 0f) {
                let _e2216 = textureSampleGrad(global_28, global_6, _e563, _e561.xy, _e561.zw);
                phi_24098_ = (_e2211 + (_e2216 * _e573.z));
            }
            let _e2220 = phi_24098_;
            phi_24099_ = _e2220;
        } else {
            let _e2221 = textureSample(global_28, global_6, _e419);
            phi_24099_ = _e2221;
        }
        let _e2223 = phi_24099_;
        phi_24100_ = (1f + (_e2194 * (_e2223.x - 1f)));
    }
    let _e2229 = phi_24100_;
    phi_24207_ = _e2229;
    if _e1022 {
        let _e2232 = global_9.member_4[3u];
        if _e423 {
            phi_24125_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e573.x > 0f) {
                let _e2237 = textureSampleGrad(global_30, global_6, _e571, _e569.xy, _e569.zw);
                phi_24125_ = (_e2237 * _e573.x);
            }
            let _e2240 = phi_24125_;
            phi_24137_ = _e2240;
            if (_e573.y > 0f) {
                let _e2245 = textureSampleGrad(global_30, global_6, _e567, _e565.xy, _e565.zw);
                phi_24137_ = (_e2240 + (_e2245 * _e573.y));
            }
            let _e2249 = phi_24137_;
            phi_24138_ = _e2249;
            if (_e573.z > 0f) {
                let _e2254 = textureSampleGrad(global_30, global_6, _e563, _e561.xy, _e561.zw);
                phi_24138_ = (_e2249 + (_e2254 * _e573.z));
            }
            let _e2258 = phi_24138_;
            phi_24139_ = _e2258;
        } else {
            let _e2259 = textureSample(global_30, global_6, _e419);
            phi_24139_ = _e2259;
        }
        let _e2261 = phi_24139_;
        phi_24207_ = ((1f + (_e2232 * (_e2261.x - 1f))) * _e1065.w);
    }
    let _e2269 = phi_24207_;
    let _e2271 = global_11[3u];
    let _e2272 = abs(_e2271);
    phi_24468_ = _e2269;
    if (_e2272 > 0f) {
        phi_24468_ = (_e2269 * min(_e2272, 1f));
    }
    let _e2277 = phi_24468_;
    if !(_e1373) {
        let _e2279 = dot(_e1388, _e1392);
        let _e2286 = global_9.member_1[3u];
        let _e2290 = global_9.member_1[2u];
        let _e2297 = global.member_29[0u];
        if (_e2297 > 0.5f) {
            let _e2300 = global.member_29;
            let _e2307 = ((_e2300.z * _e1388.x) - (_e2300.w * _e1388.z));
            let _e2311 = ((_e2300.w * _e1388.x) + (_e2300.z * _e1388.z));
            let _e2315 = (1.092548f * _e2307);
            local_40 = array<f32, 9>(0.282095f, (0.488603f * _e1388.y), (0.488603f * _e2311), (0.488603f * _e2307), (_e2315 * _e1388.y), ((1.092548f * _e1388.y) * _e2311), (0.315392f * (((3f * _e2311) * _e2311) - 1f)), (_e2315 * _e2311), (0.546274f * ((_e2307 * _e2307) - (_e1388.y * _e1388.y))));
            phi_25168_ = vec3<f32>(0f, 0f, 0f);
            phi_25167_ = 0i;
            loop {
                let _e2330 = phi_25168_;
                let _e2332 = phi_25167_;
                local_74 = _e2330;
                if (_e2332 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2336 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2332, 0i)), 0i);
                    let _e2339 = local_40[_e2332];
                    phi_25168_ = (_e2330 + (_e2336.xyz * _e2339));
                    phi_25167_ = (_e2332 + 1i);
                }
            }
            let _e2344 = local_74;
            let _e2348 = global.member_29[1u];
            phi_25169_ = (max(_e2344, vec3<f32>(0f, 0f, 0f)) * _e2348);
        } else {
            let _e2351 = global.member_9;
            let _e2354 = global.member_8;
            let _e2363 = global.member_8[3u];
            phi_25169_ = (mix(_e2351.xyz, _e2354.xyz, vec3(((_e1388.y * 0.5f) + 0.5f))) * _e2363);
        }
        let _e2366 = phi_25169_;
        let _e2372 = ((_e2183 * ((_e2366 * _e2277) + ((_e2190 * max(_e2279, 0f)) * _e2181))) + ((_e2190 * ((pow(max(dot(_e1388, _e1400), 0f), _e2286) * _e2290) * step(0f, _e2279))) * _e2181));
        let _e2375 = global.member_13[3u];
        phi_25178_ = _e2372;
        if (_e2375 > 0.5f) {
            let _e2378 = global.member_11;
            let _e2383 = global.member_11[3u];
            let _e2385 = global_3;
            let _e2386 = _e2385.xy;
            let _e2388 = global.member_12;
            let _e2393 = global.member_13;
            let _e2396 = clamp(floor((_e2386 * _e2388.xy)), vec2<f32>(0f, 0f), (_e2393.xy - vec2<f32>(1f, 1f)));
            let _e2401 = global.member_12[2u];
            let _e2405 = global.member_12[3u];
            let _e2410 = global.member_13[2u];
            let _e2415 = global.member_13[1u];
            let _e2421 = global.member_13[0u];
            let _e2425 = u32(((((clamp(floor(((log2(max((dot(_e2378.xyz, _e1396) + _e2383), 0.000001f)) * _e2401) + _e2405)), 0f, (_e2410 - 1f)) * _e2415) + _e2396.y) * _e2421) + _e2396.x));
            let _e2432 = global_21.member[(_e2425 >> bitcast<u32>(2i))][(_e2425 & 3u)];
            let _e2433 = (_e2432 & 65535u);
            phi_25179_ = _e2372;
            phi_25176_ = _e2433;
            loop {
                let _e2437 = phi_25179_;
                let _e2439 = phi_25176_;
                local_138 = _e2437;
                if (_e2439 < (_e2433 + (_e2432 >> bitcast<u32>(16i)))) {
                    let _e2442 = (_e2439 / 3u);
                    let _e2449 = global_22.member[(_e2442 >> bitcast<u32>(2i))][(_e2442 & 3u)];
                    let _e2455 = ((_e2449 >> bitcast<u32>(((_e2439 - (_e2442 * 3u)) * 10u))) & 1023u);
                    let _e2458 = global_17.member[_e2455];
                    let _e2460 = (_e2458.xyz - _e1396);
                    let _e2461 = dot(_e2460, _e2460);
                    let _e2463 = (_e2461 * _e2458.w);
                    let _e2466 = clamp((1f - (_e2463 * _e2463)), 0f, 1f);
                    let _e2469 = (_e2460 * inverseSqrt(max(_e2461, 0.00000001f)));
                    let _e2472 = global_19.member[_e2455];
                    let _e2475 = global_20.member[_e2455];
                    let _e2483 = clamp(((dot(-(_e2469), _e2475.xyz) * _e2472.w) + _e2475.w), 0f, 1f);
                    let _e2490 = (_e2472.xyz * ((((_e2466 * _e2466) * _e2483) * _e2483) / max(_e2461, 0.0001f)));
                    phi_25681_ = _e2490;
                    if _e1406 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2494 = global.member_21[2u];
                                let _e2495 = u32(_e2494);
                                if (_e2455 < _e2495) {
                                    let _e2499 = global.member_26[_e2455];
                                    let _e2502 = global.member_15[_e2455];
                                    let _e2511 = (_e2499.z * max((_e2502 * vec4<f32>(_e1396.x, _e1396.y, _e1396.z, 1f)).w, 0f));
                                    let _e2514 = global.member_25[0u];
                                    let _e2520 = global.member_25[1u];
                                    let _e2523 = ((_e1396 + (_e1403 * (_e2511 * _e2514))) + (_e2469 * (_e2511 * _e2520)));
                                    let _e2528 = (_e2502 * vec4<f32>(_e2523.x, _e2523.y, _e2523.z, 1f));
                                    if (_e2528.w <= 0f) {
                                        phi_25615_ = 1f;
                                        break;
                                    }
                                    let _e2533 = (_e2528.xyz / vec3(_e2528.w));
                                    let _e2535 = (_e2533.x < 0f);
                                    phi_9830_ = _e2535;
                                    if !(_e2535) {
                                        phi_9830_ = (_e2533.x > 1f);
                                    }
                                    let _e2539 = phi_9830_;
                                    phi_9837_ = _e2539;
                                    if !(_e2539) {
                                        phi_9837_ = (_e2533.y < 0f);
                                    }
                                    let _e2544 = phi_9837_;
                                    phi_9844_ = _e2544;
                                    if !(_e2544) {
                                        phi_9844_ = (_e2533.y > 1f);
                                    }
                                    let _e2549 = phi_9844_;
                                    phi_9851_ = _e2549;
                                    if !(_e2549) {
                                        phi_9851_ = (_e2533.z > 1f);
                                    }
                                    let _e2554 = phi_9851_;
                                    if _e2554 {
                                        phi_25615_ = 1f;
                                        break;
                                    }
                                    let _e2557 = _e2499.xy;
                                    let _e2559 = global.member_23;
                                    let _e2560 = _e2559.zw;
                                    let _e2563 = global.member_25[3u];
                                    let _e2565 = (_e2557 + (_e2533.xy * _e2560));
                                    let _e2567 = global.member_22;
                                    let _e2568 = _e2567.xy;
                                    let _e2569 = (_e2568 * 0.5f);
                                    let _e2570 = (_e2557 + _e2569);
                                    let _e2572 = ((_e2557 + _e2560) - _e2569);
                                    let _e2577 = vec4<f32>(_e2570.x, _e2570.y, _e2572.x, _e2572.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2581 = global.member_25[2u];
                                            let _e2582 = i32(_e2581);
                                            if (_e2582 > 0i) {
                                                let _e2587 = global.member_10[3u];
                                                let _e2595 = (fract((52.982918f * fract(dot((_e2386 + vec2((5.588238f * _e2587))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25614_ = vec2<f32>(cos(_e2595), sin(_e2595));
                                                phi_25612_ = 0f;
                                                phi_25611_ = 0f;
                                                phi_25610_ = 0i;
                                                loop {
                                                    let _e2602 = phi_25614_;
                                                    let _e2604 = phi_25612_;
                                                    let _e2606 = phi_25611_;
                                                    let _e2608 = phi_25610_;
                                                    local_75 = _e2606;
                                                    local_76 = _e2604;
                                                    if (_e2608 < _e2582) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2612 = ((f32(_e2608) + 0.5f) * (1f / f32(_e2582)));
                                                        let _e2616 = (1f - (0.5f * _e2612));
                                                        let _e2621 = clamp((_e2565 + ((_e2602 * sqrt(_e2612)) * (_e2568 * _e2563))), _e2577.xy, _e2577.zw);
                                                        let _e2626 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2621.x, _e2621.y, _e2533.z).xy, _e2533.z);
                                                        phi_25614_ = vec2<f32>(((_e2602.x * -0.7373688f) - (_e2602.y * 0.6754903f)), ((_e2602.x * 0.6754903f) + (_e2602.y * -0.7373688f)));
                                                        phi_25612_ = (_e2604 + _e2616);
                                                        phi_25611_ = (_e2606 + (_e2616 * _e2626));
                                                        phi_25610_ = (_e2608 + 1i);
                                                    }
                                                }
                                                let _e2641 = local_75;
                                                let _e2643 = local_76;
                                                phi_25613_ = (_e2641 / _e2643);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2648 = global.member_22[2u];
                                                    let _e2649 = i32(_e2648);
                                                    if (_e2649 <= 0i) {
                                                        let _e2653 = clamp(_e2565, _e2577.xy, _e2577.zw);
                                                        let _e2658 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2653.x, _e2653.y, _e2533.z).xy, _e2533.z);
                                                        phi_25609_ = _e2658;
                                                        break;
                                                    }
                                                    let _e2660 = ((_e2565 / _e2568) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2661 = floor(_e2660);
                                                    let _e2662 = (_e2660 - _e2661);
                                                    let _e2664 = (_e2649 == 1i);
                                                    if _e2664 {
                                                        let _e2665 = (_e2662 * 2f);
                                                        local_36[0i] = (vec2<f32>(3f, 3f) - _e2665);
                                                        local_36[1i] = (vec2<f32>(1f, 1f) + _e2665);
                                                        let _e2671 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(2f, 2f) - _e2662) / _e2671) - vec2<f32>(1f, 1f));
                                                        let _e2675 = local_36[1i];
                                                        local_37[1i] = ((_e2662 / _e2675) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2679 = (_e2662 * 3f);
                                                        local_36[0i] = (vec2<f32>(4f, 4f) - _e2679);
                                                        local_36[1i] = vec2<f32>(7f, 7f);
                                                        local_36[2i] = (vec2<f32>(1f, 1f) + _e2679);
                                                        let _e2687 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(3f, 3f) - (_e2662 * 2f)) / _e2687) - vec2<f32>(2f, 2f));
                                                        let _e2692 = local_36[1i];
                                                        local_37[1i] = ((vec2<f32>(3f, 3f) + _e2662) / _e2692);
                                                        let _e2695 = local_36[2i];
                                                        local_37[2i] = ((_e2662 / _e2695) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2700 = select(3i, 2i, _e2664);
                                                    phi_25602_ = 0f;
                                                    phi_25599_ = 0i;
                                                    loop {
                                                        let _e2702 = phi_25602_;
                                                        let _e2704 = phi_25599_;
                                                        local_77 = _e2702;
                                                        if (_e2704 < _e2700) {
                                                            phi_25608_ = _e2702;
                                                            phi_25605_ = 0i;
                                                            loop {
                                                                let _e2707 = phi_25608_;
                                                                let _e2709 = phi_25605_;
                                                                local_136 = _e2707;
                                                                if (_e2709 < _e2700) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2713 = local_37[_e2709][0u];
                                                                    let _e2716 = local_37[_e2704][1u];
                                                                    let _e2722 = clamp((_e2568 * ((_e2661 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2713, _e2716))), _e2577.xy, _e2577.zw);
                                                                    let _e2725 = local_36[_e2709][0u];
                                                                    let _e2728 = local_36[_e2704][1u];
                                                                    let _e2734 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2722.x, _e2722.y, _e2533.z).xy, _e2533.z);
                                                                    phi_25608_ = (_e2707 + ((_e2725 * _e2728) * _e2734));
                                                                    phi_25605_ = (_e2709 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9061 = local_136;
                                                            phi_25602_ = _e9061;
                                                            phi_25599_ = (_e2704 + 1i);
                                                        }
                                                    }
                                                    let _e2740 = local_77;
                                                    phi_25609_ = (_e2740 * select(0.0069444445f, 0.0625f, _e2664));
                                                    break;
                                                }
                                            }
                                            let _e2743 = phi_25609_;
                                            phi_25613_ = _e2743;
                                            break;
                                        }
                                    }
                                    let _e2745 = phi_25613_;
                                    phi_25615_ = _e2745;
                                    break;
                                }
                                let _e2746 = (_e2455 - _e2495);
                                let _e2749 = global.member_21[3u];
                                if (_e2746 >= u32(_e2749)) {
                                    phi_25615_ = 1f;
                                    break;
                                }
                                let _e2754 = global.member_27[_e2746];
                                let _e2757 = global.member_28[_e2746];
                                let _e2759 = _e2754.xyz;
                                let _e2762 = (_e2754.w * length((_e1396 - _e2759)));
                                let _e2765 = global.member_25[0u];
                                let _e2771 = global.member_25[1u];
                                let _e2775 = (((_e1396 + (_e1403 * (_e2762 * _e2765))) + (_e2469 * (_e2762 * _e2771))) - _e2759);
                                let _e2776 = abs(_e2775);
                                let _e2779 = (_e2776.x >= _e2776.y);
                                phi_9923_ = _e2779;
                                if _e2779 {
                                    phi_9923_ = (_e2776.x >= _e2776.z);
                                }
                                let _e2783 = phi_9923_;
                                if _e2783 {
                                    phi_25581_ = select(1i, 0i, (_e2775.x > 0f));
                                    phi_25579_ = _e2776.x;
                                } else {
                                    let _e2788 = (_e2776.y >= _e2776.z);
                                    if _e2788 {
                                        phi_25582_ = select(3i, 2i, (_e2775.y > 0f));
                                    } else {
                                        phi_25582_ = select(5i, 4i, (_e2775.z > 0f));
                                    }
                                    let _e2796 = phi_25582_;
                                    phi_25581_ = _e2796;
                                    phi_25579_ = select(_e2776.z, _e2776.y, _e2788);
                                }
                                let _e2799 = phi_25581_;
                                let _e2801 = phi_25579_;
                                if (_e2801 <= 0f) {
                                    phi_25615_ = 1f;
                                    break;
                                }
                                local_38 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2804 = local_38[_e2799];
                                local_39 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2807 = local_39[_e2799];
                                let _e2812 = global.member_24[2u];
                                let _e2815 = (vec2<f32>(dot(_e2775, _e2804), dot(_e2775, _e2807)) / vec2((_e2801 * _e2812)));
                                let _e2819 = (_e2757.z + (_e2757.w / _e2801));
                                if (_e2819 > 1f) {
                                    phi_25615_ = 1f;
                                    break;
                                }
                                let _e2834 = global.member_24;
                                let _e2835 = _e2834.xy;
                                let _e2837 = (_e2757.xy + (vec2<f32>(f32((_e2799 - (i32(floor((f32(_e2799) / f32(3i)))) * 3i))), f32((_e2799 / 3i))) * _e2835));
                                let _e2847 = global.member_25[3u];
                                let _e2849 = (_e2837 + (vec2<f32>((0.5f + (0.5f * _e2815.x)), (0.5f - (0.5f * _e2815.y))) * _e2835));
                                let _e2851 = global.member_22;
                                let _e2852 = _e2851.xy;
                                let _e2853 = (_e2852 * 0.5f);
                                let _e2854 = (_e2837 + _e2853);
                                let _e2856 = ((_e2837 + _e2835) - _e2853);
                                let _e2861 = vec4<f32>(_e2854.x, _e2854.y, _e2856.x, _e2856.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2865 = global.member_25[2u];
                                        let _e2866 = i32(_e2865);
                                        if (_e2866 > 0i) {
                                            let _e2871 = global.member_10[3u];
                                            let _e2879 = (fract((52.982918f * fract(dot((_e2386 + vec2((5.588238f * _e2871))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25598_ = vec2<f32>(cos(_e2879), sin(_e2879));
                                            phi_25596_ = 0f;
                                            phi_25595_ = 0f;
                                            phi_25594_ = 0i;
                                            loop {
                                                let _e2886 = phi_25598_;
                                                let _e2888 = phi_25596_;
                                                let _e2890 = phi_25595_;
                                                let _e2892 = phi_25594_;
                                                local_78 = _e2890;
                                                local_79 = _e2888;
                                                if (_e2892 < _e2866) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2896 = ((f32(_e2892) + 0.5f) * (1f / f32(_e2866)));
                                                    let _e2900 = (1f - (0.5f * _e2896));
                                                    let _e2905 = clamp((_e2849 + ((_e2886 * sqrt(_e2896)) * (_e2852 * _e2847))), _e2861.xy, _e2861.zw);
                                                    let _e2910 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2905.x, _e2905.y, _e2819).xy, _e2819);
                                                    phi_25598_ = vec2<f32>(((_e2886.x * -0.7373688f) - (_e2886.y * 0.6754903f)), ((_e2886.x * 0.6754903f) + (_e2886.y * -0.7373688f)));
                                                    phi_25596_ = (_e2888 + _e2900);
                                                    phi_25595_ = (_e2890 + (_e2900 * _e2910));
                                                    phi_25594_ = (_e2892 + 1i);
                                                }
                                            }
                                            let _e2925 = local_78;
                                            let _e2927 = local_79;
                                            phi_25597_ = (_e2925 / _e2927);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2932 = global.member_22[2u];
                                                let _e2933 = i32(_e2932);
                                                if (_e2933 <= 0i) {
                                                    let _e2937 = clamp(_e2849, _e2861.xy, _e2861.zw);
                                                    let _e2942 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2937.x, _e2937.y, _e2819).xy, _e2819);
                                                    phi_25593_ = _e2942;
                                                    break;
                                                }
                                                let _e2944 = ((_e2849 / _e2852) + vec2<f32>(0.5f, 0.5f));
                                                let _e2945 = floor(_e2944);
                                                let _e2946 = (_e2944 - _e2945);
                                                let _e2948 = (_e2933 == 1i);
                                                if _e2948 {
                                                    let _e2949 = (_e2946 * 2f);
                                                    local_34[0i] = (vec2<f32>(3f, 3f) - _e2949);
                                                    local_34[1i] = (vec2<f32>(1f, 1f) + _e2949);
                                                    let _e2955 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(2f, 2f) - _e2946) / _e2955) - vec2<f32>(1f, 1f));
                                                    let _e2959 = local_34[1i];
                                                    local_35[1i] = ((_e2946 / _e2959) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2963 = (_e2946 * 3f);
                                                    local_34[0i] = (vec2<f32>(4f, 4f) - _e2963);
                                                    local_34[1i] = vec2<f32>(7f, 7f);
                                                    local_34[2i] = (vec2<f32>(1f, 1f) + _e2963);
                                                    let _e2971 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(3f, 3f) - (_e2946 * 2f)) / _e2971) - vec2<f32>(2f, 2f));
                                                    let _e2976 = local_34[1i];
                                                    local_35[1i] = ((vec2<f32>(3f, 3f) + _e2946) / _e2976);
                                                    let _e2979 = local_34[2i];
                                                    local_35[2i] = ((_e2946 / _e2979) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2984 = select(3i, 2i, _e2948);
                                                phi_25586_ = 0f;
                                                phi_25583_ = 0i;
                                                loop {
                                                    let _e2986 = phi_25586_;
                                                    let _e2988 = phi_25583_;
                                                    local_80 = _e2986;
                                                    if (_e2988 < _e2984) {
                                                        phi_25592_ = _e2986;
                                                        phi_25589_ = 0i;
                                                        loop {
                                                            let _e2991 = phi_25592_;
                                                            let _e2993 = phi_25589_;
                                                            local_137 = _e2991;
                                                            if (_e2993 < _e2984) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2997 = local_35[_e2993][0u];
                                                                let _e3000 = local_35[_e2988][1u];
                                                                let _e3006 = clamp((_e2852 * ((_e2945 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2997, _e3000))), _e2861.xy, _e2861.zw);
                                                                let _e3009 = local_34[_e2993][0u];
                                                                let _e3012 = local_34[_e2988][1u];
                                                                let _e3018 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3006.x, _e3006.y, _e2819).xy, _e2819);
                                                                phi_25592_ = (_e2991 + ((_e3009 * _e3012) * _e3018));
                                                                phi_25589_ = (_e2993 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9080 = local_137;
                                                        phi_25586_ = _e9080;
                                                        phi_25583_ = (_e2988 + 1i);
                                                    }
                                                }
                                                let _e3024 = local_80;
                                                phi_25593_ = (_e3024 * select(0.0069444445f, 0.0625f, _e2948));
                                                break;
                                            }
                                        }
                                        let _e3027 = phi_25593_;
                                        phi_25597_ = _e3027;
                                        break;
                                    }
                                }
                                let _e3029 = phi_25597_;
                                phi_25615_ = _e3029;
                                break;
                            }
                        }
                        let _e3031 = phi_25615_;
                        phi_25681_ = (_e2490 * _e3031);
                    }
                    let _e3034 = phi_25681_;
                    let _e3035 = dot(_e1388, _e2469);
                    local_135 = (_e2437 + (((_e2183 * max(_e3035, 0f)) * _e3034) + (_e3034 * ((pow(max(dot(_e1388, normalize((_e2469 + _e1398))), 0f), _e2286) * _e2290) * step(0f, _e3035)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9047 = local_135;
                    phi_25179_ = _e9047;
                    phi_25176_ = (_e2439 + bitcast<u32>(1i));
                }
            }
            let _e9091 = local_138;
            phi_25178_ = _e9091;
        }
        let _e3053 = phi_25178_;
        phi_25335_ = vec3<f32>(0f, 0f, 0f);
        phi_25177_ = _e3053;
    } else {
        if _e423 {
            phi_24237_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e573.x > 0f) {
                let _e3058 = textureSampleGrad(global_30, global_6, _e571, _e569.xy, _e569.zw);
                phi_24237_ = (_e3058 * _e573.x);
            }
            let _e3061 = phi_24237_;
            phi_24251_ = _e3061;
            if (_e573.y > 0f) {
                let _e3066 = textureSampleGrad(global_30, global_6, _e567, _e565.xy, _e565.zw);
                phi_24251_ = (_e3061 + (_e3066 * _e573.y));
            }
            let _e3070 = phi_24251_;
            phi_24252_ = _e3070;
            if (_e573.z > 0f) {
                let _e3075 = textureSampleGrad(global_30, global_6, _e563, _e561.xy, _e561.zw);
                phi_24252_ = (_e3070 + (_e3075 * _e573.z));
            }
            let _e3079 = phi_24252_;
            phi_24253_ = _e3079;
        } else {
            let _e3080 = textureSample(global_30, global_6, _e419);
            phi_24253_ = _e3080;
        }
        let _e3082 = phi_24253_;
        let _e3085 = global_9.member_4[0u];
        let _e3088 = clamp((_e3085 * _e3082.z), 0f, 1f);
        let _e3091 = global_9.member_4[1u];
        let _e3094 = clamp((_e3091 * _e3082.y), 0.045f, 1f);
        phi_24470_ = _e3088;
        phi_24469_ = _e3094;
        if (_e1014 > 0f) {
            phi_24470_ = mix(_e3088, _e1012.y, _e1014);
            phi_24469_ = mix(_e3094, max(_e1012.x, 0.045f), _e1014);
        }
        let _e3102 = phi_24470_;
        let _e3104 = phi_24469_;
        let _e3107 = global_23.member_1[2u];
        if (_e3107 > 0.5f) {
            let _e3110 = ((_e405 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e3111 = length(_e3110);
            let _e3114 = global_23.member_4[3u];
            let _e3117 = global_23.member_5[3u];
            let _e3118 = (_e3111 > 1f);
            if _e3118 {
                phi_25069_ = (_e3110 / vec2(_e3111));
            } else {
                phi_25069_ = _e3110;
            }
            let _e3122 = phi_25069_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e3126 = asin(min(length(_e3122), 1f));
                    let _e3128 = asin(clamp(_e3114, 0.05f, 0.95f));
                    let _e3130 = min((_e3126 / _e3128), 1f);
                    let _e3132 = (1f - (_e3130 * _e3130));
                    let _e3138 = atan2(_e3122.y, (_e3122.x + 0.000000001f));
                    let _e3139 = sin(_e3126);
                    let _e3140 = cos(_e3138);
                    let _e3142 = sin(_e3138);
                    let _e3144 = cos(_e3126);
                    let _e3145 = vec3<f32>((_e3139 * _e3140), (_e3139 * _e3142), _e3144);
                    let _e3146 = (1f + ((0.08f * _e3132) * _e3132));
                    let _e3147 = (_e3145 * _e3146);
                    local_81 = _e3147;
                    local_82 = _e3147;
                    local_83 = _e3147;
                    local_84 = _e3147;
                    if (_e3126 >= _e3128) {
                        phi_25070_ = _e3145;
                        break;
                    }
                    phi_25070_ = normalize((_e3145 + ((vec3<f32>((_e3144 * _e3140), (_e3144 * _e3142), -(_e3139)) * (((0.32f * _e3130) * _e3132) / _e3128)) / vec3(_e3146))));
                    break;
                }
            }
            let _e3162 = phi_25070_;
            phi_25071_ = _e3162;
            if _e3118 {
                phi_25071_ = vec3<f32>(_e3162.x, _e3162.y, -(_e3162.z));
            }
            let _e3169 = phi_25071_;
            let _e3170 = global_11;
            let _e3171 = _e3170.xyz;
            if (dot(_e3171, _e3171) < 0.000000000001f) {
                let _e3176 = normalize((cross(_e1403, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_25076_ = _e1403;
                phi_25075_ = _e3176;
                phi_25074_ = cross(_e3176, _e1403);
            } else {
                let _e3178 = normalize(_e3171);
                let _e3181 = (_e1403 - (_e3178 * _e3169.x));
                let _e3182 = length(_e3181);
                let _e3183 = _e3169.yz;
                let _e3187 = (_e3183 / vec2(max(length(_e3183), 0.000001f)));
                if (_e3182 > 0.000001f) {
                    phi_25072_ = (_e3181 / vec3(_e3182));
                } else {
                    phi_25072_ = _e1403;
                }
                let _e3192 = phi_25072_;
                let _e3193 = cross(_e3178, _e3192);
                phi_25076_ = ((_e3192 * _e3187.y) + (_e3193 * _e3187.x));
                phi_25075_ = ((_e3192 * _e3187.x) - (_e3193 * _e3187.y));
                phi_25074_ = _e3178;
            }
            let _e3203 = phi_25076_;
            let _e3205 = phi_25075_;
            let _e3207 = phi_25074_;
            let _e3214 = global_23.member_6[2u];
            let _e3215 = (1.08f - _e3214);
            let _e3216 = (_e3111 < 1f);
            phi_11035_ = _e3216;
            if _e3216 {
                let _e3218 = local_81;
                phi_11035_ = (_e3218.z > _e3215);
            }
            let _e3222 = phi_11035_;
            if _e3222 {
                let _e3224 = refract(-(vec3<f32>(dot(_e1398, _e3207), dot(_e1398, _e3205), dot(_e1398, _e3203))), _e3169, 0.74850297f);
                phi_25080_ = _e3110;
                if (_e3224.z < -0.001f) {
                    let _e3228 = local_82;
                    let _e3234 = local_84;
                    phi_25080_ = (_e3228.xy + (_e3224.xy * ((_e3215 - _e3234.z) / _e3224.z)));
                }
                let _e3241 = phi_25080_;
                let _e3244 = length(_e3241);
                let _e3245 = smoothstep((_e3114 - 0.035f), (_e3114 + 0.015f), _e3244);
                let _e3247 = global_23.member_4;
                let _e3248 = _e3247.xyz;
                let _e3249 = (_e3244 / _e3114);
                let _e3253 = atan2(_e3241.y, (_e3241.x + 0.000000001f));
                let _e3256 = vec2<f32>(cos(_e3253), sin(_e3253));
                let _e3257 = (_e3256 * 26f);
                let _e3261 = vec3<f32>(_e3257.x, _e3257.y, (_e3249 * 2.2f));
                let _e3262 = floor(_e3261);
                let _e3263 = (_e3261 - _e3262);
                let _e3267 = ((_e3263 * _e3263) * (vec3<f32>(3f, 3f, 3f) - (_e3263 * 2f)));
                let _e3269 = bitcast<vec3<u32>>(vec3<i32>(_e3262));
                let _e3278 = ((((_e3269.x * 1597334677u) ^ (_e3269.y * 3812015801u)) ^ (_e3269.z * 2798796415u)) * 1597334677u);
                let _e3287 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(1f, 0f, 0f))));
                let _e3296 = ((((_e3287.x * 1597334677u) ^ (_e3287.y * 3812015801u)) ^ (_e3287.z * 2798796415u)) * 1597334677u);
                let _e3307 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(0f, 1f, 0f))));
                let _e3316 = ((((_e3307.x * 1597334677u) ^ (_e3307.y * 3812015801u)) ^ (_e3307.z * 2798796415u)) * 1597334677u);
                let _e3325 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(1f, 1f, 0f))));
                let _e3334 = ((((_e3325.x * 1597334677u) ^ (_e3325.y * 3812015801u)) ^ (_e3325.z * 2798796415u)) * 1597334677u);
                let _e3346 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(0f, 0f, 1f))));
                let _e3355 = ((((_e3346.x * 1597334677u) ^ (_e3346.y * 3812015801u)) ^ (_e3346.z * 2798796415u)) * 1597334677u);
                let _e3364 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(1f, 0f, 1f))));
                let _e3373 = ((((_e3364.x * 1597334677u) ^ (_e3364.y * 3812015801u)) ^ (_e3364.z * 2798796415u)) * 1597334677u);
                let _e3383 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(0f, 1f, 1f))));
                let _e3392 = ((((_e3383.x * 1597334677u) ^ (_e3383.y * 3812015801u)) ^ (_e3383.z * 2798796415u)) * 1597334677u);
                let _e3401 = bitcast<vec3<u32>>(vec3<i32>((_e3262 + vec3<f32>(1f, 1f, 1f))));
                let _e3410 = ((((_e3401.x * 1597334677u) ^ (_e3401.y * 3812015801u)) ^ (_e3401.z * 2798796415u)) * 1597334677u);
                let _e3422 = (_e3256 * 61f);
                let _e3427 = vec3<f32>(_e3422.x, _e3422.y, ((_e3249 * 4f) + 7f));
                let _e3428 = floor(_e3427);
                let _e3429 = (_e3427 - _e3428);
                let _e3433 = ((_e3429 * _e3429) * (vec3<f32>(3f, 3f, 3f) - (_e3429 * 2f)));
                let _e3435 = bitcast<vec3<u32>>(vec3<i32>(_e3428));
                let _e3444 = ((((_e3435.x * 1597334677u) ^ (_e3435.y * 3812015801u)) ^ (_e3435.z * 2798796415u)) * 1597334677u);
                let _e3453 = bitcast<vec3<u32>>(vec3<i32>((_e3428 + vec3<f32>(1f, 0f, 0f))));
                let _e3462 = ((((_e3453.x * 1597334677u) ^ (_e3453.y * 3812015801u)) ^ (_e3453.z * 2798796415u)) * 1597334677u);
                let _e3473 = bitcast<vec3<u32>>(vec3<i32>((_e3428 + vec3<f32>(0f, 1f, 0f))));
                let _e3482 = ((((_e3473.x * 1597334677u) ^ (_e3473.y * 3812015801u)) ^ (_e3473.z * 2798796415u)) * 1597334677u);
                let _e3491 = bitcast<vec3<u32>>(vec3<i32>((_e3428 + vec3<f32>(1f, 1f, 0f))));
                let _e3500 = ((((_e3491.x * 1597334677u) ^ (_e3491.y * 3812015801u)) ^ (_e3491.z * 2798796415u)) * 1597334677u);
                let _e3512 = bitcast<vec3<u32>>(vec3<i32>((_e3428 + vec3<f32>(0f, 0f, 1f))));
                let _e3521 = ((((_e3512.x * 1597334677u) ^ (_e3512.y * 3812015801u)) ^ (_e3512.z * 2798796415u)) * 1597334677u);
                let _e3530 = bitcast<vec3<u32>>(vec3<i32>((_e3428 + vec3<f32>(1f, 0f, 1f))));
                let _e3539 = ((((_e3530.x * 1597334677u) ^ (_e3530.y * 3812015801u)) ^ (_e3530.z * 2798796415u)) * 1597334677u);
                let _e3549 = bitcast<vec3<u32>>(vec3<i32>((_e3428 + vec3<f32>(0f, 1f, 1f))));
                let _e3558 = ((((_e3549.x * 1597334677u) ^ (_e3549.y * 3812015801u)) ^ (_e3549.z * 2798796415u)) * 1597334677u);
                let _e3567 = bitcast<vec3<u32>>(vec3<i32>((_e3428 + vec3<f32>(1f, 1f, 1f))));
                let _e3576 = ((((_e3567.x * 1597334677u) ^ (_e3567.y * 3812015801u)) ^ (_e3567.z * 2798796415u)) * 1597334677u);
                let _e3589 = (_e3256 * 9f);
                let _e3594 = vec3<f32>(_e3589.x, _e3589.y, ((_e3249 * 7f) + 3f));
                let _e3595 = floor(_e3594);
                let _e3596 = (_e3594 - _e3595);
                let _e3600 = ((_e3596 * _e3596) * (vec3<f32>(3f, 3f, 3f) - (_e3596 * 2f)));
                let _e3602 = bitcast<vec3<u32>>(vec3<i32>(_e3595));
                let _e3611 = ((((_e3602.x * 1597334677u) ^ (_e3602.y * 3812015801u)) ^ (_e3602.z * 2798796415u)) * 1597334677u);
                let _e3620 = bitcast<vec3<u32>>(vec3<i32>((_e3595 + vec3<f32>(1f, 0f, 0f))));
                let _e3629 = ((((_e3620.x * 1597334677u) ^ (_e3620.y * 3812015801u)) ^ (_e3620.z * 2798796415u)) * 1597334677u);
                let _e3640 = bitcast<vec3<u32>>(vec3<i32>((_e3595 + vec3<f32>(0f, 1f, 0f))));
                let _e3649 = ((((_e3640.x * 1597334677u) ^ (_e3640.y * 3812015801u)) ^ (_e3640.z * 2798796415u)) * 1597334677u);
                let _e3658 = bitcast<vec3<u32>>(vec3<i32>((_e3595 + vec3<f32>(1f, 1f, 0f))));
                let _e3667 = ((((_e3658.x * 1597334677u) ^ (_e3658.y * 3812015801u)) ^ (_e3658.z * 2798796415u)) * 1597334677u);
                let _e3679 = bitcast<vec3<u32>>(vec3<i32>((_e3595 + vec3<f32>(0f, 0f, 1f))));
                let _e3688 = ((((_e3679.x * 1597334677u) ^ (_e3679.y * 3812015801u)) ^ (_e3679.z * 2798796415u)) * 1597334677u);
                let _e3697 = bitcast<vec3<u32>>(vec3<i32>((_e3595 + vec3<f32>(1f, 0f, 1f))));
                let _e3706 = ((((_e3697.x * 1597334677u) ^ (_e3697.y * 3812015801u)) ^ (_e3697.z * 2798796415u)) * 1597334677u);
                let _e3716 = bitcast<vec3<u32>>(vec3<i32>((_e3595 + vec3<f32>(0f, 1f, 1f))));
                let _e3725 = ((((_e3716.x * 1597334677u) ^ (_e3716.y * 3812015801u)) ^ (_e3716.z * 2798796415u)) * 1597334677u);
                let _e3734 = bitcast<vec3<u32>>(vec3<i32>((_e3595 + vec3<f32>(1f, 1f, 1f))));
                let _e3743 = ((((_e3734.x * 1597334677u) ^ (_e3734.y * 3812015801u)) ^ (_e3734.z * 2798796415u)) * 1597334677u);
                let _e3773 = global_23.member_6[0u];
                let _e3785 = global_23.member_5;
                let _e3793 = (_e3110 / vec2(max(_e3111, 0.0001f)));
                let _e3794 = (_e3793 * 6f);
                let _e3799 = vec3<f32>(_e3794.x, _e3794.y, ((_e3111 * 2.2f) + 1.7f));
                let _e3800 = floor(_e3799);
                let _e3801 = (_e3799 - _e3800);
                let _e3805 = ((_e3801 * _e3801) * (vec3<f32>(3f, 3f, 3f) - (_e3801 * 2f)));
                let _e3807 = bitcast<vec3<u32>>(vec3<i32>(_e3800));
                let _e3816 = ((((_e3807.x * 1597334677u) ^ (_e3807.y * 3812015801u)) ^ (_e3807.z * 2798796415u)) * 1597334677u);
                let _e3825 = bitcast<vec3<u32>>(vec3<i32>((_e3800 + vec3<f32>(1f, 0f, 0f))));
                let _e3834 = ((((_e3825.x * 1597334677u) ^ (_e3825.y * 3812015801u)) ^ (_e3825.z * 2798796415u)) * 1597334677u);
                let _e3845 = bitcast<vec3<u32>>(vec3<i32>((_e3800 + vec3<f32>(0f, 1f, 0f))));
                let _e3854 = ((((_e3845.x * 1597334677u) ^ (_e3845.y * 3812015801u)) ^ (_e3845.z * 2798796415u)) * 1597334677u);
                let _e3863 = bitcast<vec3<u32>>(vec3<i32>((_e3800 + vec3<f32>(1f, 1f, 0f))));
                let _e3872 = ((((_e3863.x * 1597334677u) ^ (_e3863.y * 3812015801u)) ^ (_e3863.z * 2798796415u)) * 1597334677u);
                let _e3884 = bitcast<vec3<u32>>(vec3<i32>((_e3800 + vec3<f32>(0f, 0f, 1f))));
                let _e3893 = ((((_e3884.x * 1597334677u) ^ (_e3884.y * 3812015801u)) ^ (_e3884.z * 2798796415u)) * 1597334677u);
                let _e3902 = bitcast<vec3<u32>>(vec3<i32>((_e3800 + vec3<f32>(1f, 0f, 1f))));
                let _e3911 = ((((_e3902.x * 1597334677u) ^ (_e3902.y * 3812015801u)) ^ (_e3902.z * 2798796415u)) * 1597334677u);
                let _e3921 = bitcast<vec3<u32>>(vec3<i32>((_e3800 + vec3<f32>(0f, 1f, 1f))));
                let _e3930 = ((((_e3921.x * 1597334677u) ^ (_e3921.y * 3812015801u)) ^ (_e3921.z * 2798796415u)) * 1597334677u);
                let _e3939 = bitcast<vec3<u32>>(vec3<i32>((_e3800 + vec3<f32>(1f, 1f, 1f))));
                let _e3948 = ((((_e3939.x * 1597334677u) ^ (_e3939.y * 3812015801u)) ^ (_e3939.z * 2798796415u)) * 1597334677u);
                let _e3959 = (_e3793 * 15f);
                let _e3964 = vec3<f32>(_e3959.x, _e3959.y, ((_e3111 * 5f) + 9.3f));
                let _e3965 = floor(_e3964);
                let _e3966 = (_e3964 - _e3965);
                let _e3970 = ((_e3966 * _e3966) * (vec3<f32>(3f, 3f, 3f) - (_e3966 * 2f)));
                let _e3972 = bitcast<vec3<u32>>(vec3<i32>(_e3965));
                let _e3981 = ((((_e3972.x * 1597334677u) ^ (_e3972.y * 3812015801u)) ^ (_e3972.z * 2798796415u)) * 1597334677u);
                let _e3990 = bitcast<vec3<u32>>(vec3<i32>((_e3965 + vec3<f32>(1f, 0f, 0f))));
                let _e3999 = ((((_e3990.x * 1597334677u) ^ (_e3990.y * 3812015801u)) ^ (_e3990.z * 2798796415u)) * 1597334677u);
                let _e4010 = bitcast<vec3<u32>>(vec3<i32>((_e3965 + vec3<f32>(0f, 1f, 0f))));
                let _e4019 = ((((_e4010.x * 1597334677u) ^ (_e4010.y * 3812015801u)) ^ (_e4010.z * 2798796415u)) * 1597334677u);
                let _e4028 = bitcast<vec3<u32>>(vec3<i32>((_e3965 + vec3<f32>(1f, 1f, 0f))));
                let _e4037 = ((((_e4028.x * 1597334677u) ^ (_e4028.y * 3812015801u)) ^ (_e4028.z * 2798796415u)) * 1597334677u);
                let _e4049 = bitcast<vec3<u32>>(vec3<i32>((_e3965 + vec3<f32>(0f, 0f, 1f))));
                let _e4058 = ((((_e4049.x * 1597334677u) ^ (_e4049.y * 3812015801u)) ^ (_e4049.z * 2798796415u)) * 1597334677u);
                let _e4067 = bitcast<vec3<u32>>(vec3<i32>((_e3965 + vec3<f32>(1f, 0f, 1f))));
                let _e4076 = ((((_e4067.x * 1597334677u) ^ (_e4067.y * 3812015801u)) ^ (_e4067.z * 2798796415u)) * 1597334677u);
                let _e4086 = bitcast<vec3<u32>>(vec3<i32>((_e3965 + vec3<f32>(0f, 1f, 1f))));
                let _e4095 = ((((_e4086.x * 1597334677u) ^ (_e4086.y * 3812015801u)) ^ (_e4086.z * 2798796415u)) * 1597334677u);
                let _e4104 = bitcast<vec3<u32>>(vec3<i32>((_e3965 + vec3<f32>(1f, 1f, 1f))));
                let _e4113 = ((((_e4104.x * 1597334677u) ^ (_e4104.y * 3812015801u)) ^ (_e4104.z * 2798796415u)) * 1597334677u);
                let _e4143 = global_23.member_6[1u];
                phi_25087_ = _e3245;
                phi_25085_ = (1f - _e3245);
                phi_25081_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e3248 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e3278 ^ (_e3278 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3296 ^ (_e3296 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3267.x), mix((f32(((_e3316 ^ (_e3316 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3334 ^ (_e3334 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3267.x), _e3267.y), mix(mix((f32(((_e3355 ^ (_e3355 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3373 ^ (_e3373 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3267.x), mix((f32(((_e3392 ^ (_e3392 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3410 ^ (_e3410 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3267.x), _e3267.y), _e3267.z) * 0.65f) + (mix(mix(mix((f32(((_e3444 ^ (_e3444 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3462 ^ (_e3462 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3433.x), mix((f32(((_e3482 ^ (_e3482 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3500 ^ (_e3500 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3433.x), _e3433.y), mix(mix((f32(((_e3521 ^ (_e3521 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3539 ^ (_e3539 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3433.x), mix((f32(((_e3558 ^ (_e3558 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3576 ^ (_e3576 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3433.x), _e3433.y), _e3433.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e3611 ^ (_e3611 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3629 ^ (_e3629 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3600.x), mix((f32(((_e3649 ^ (_e3649 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3667 ^ (_e3667 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3600.x), _e3600.y), mix(mix((f32(((_e3688 ^ (_e3688 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3706 ^ (_e3706 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3600.x), mix((f32(((_e3725 ^ (_e3725 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3743 ^ (_e3743 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3600.x), _e3600.y), _e3600.z)))), ((_e3248 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e3249 - (_e3117 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e3773 * 0.85f) * smoothstep(0.72f, 1f, _e3249)))), vec3(smoothstep((_e3117 - 0.025f), (_e3117 + 0.025f), _e3249))), (mix((_e3785.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3111)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e3816 ^ (_e3816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3834 ^ (_e3834 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3805.x), mix((f32(((_e3854 ^ (_e3854 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3872 ^ (_e3872 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3805.x), _e3805.y), mix(mix((f32(((_e3893 ^ (_e3893 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3911 ^ (_e3911 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3805.x), mix((f32(((_e3930 ^ (_e3930 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3948 ^ (_e3948 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3805.x), _e3805.y), _e3805.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e3981 ^ (_e3981 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3999 ^ (_e3999 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3970.x), mix((f32(((_e4019 ^ (_e4019 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4037 ^ (_e4037 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3970.x), _e3970.y), mix(mix((f32(((_e4058 ^ (_e4058 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4076 ^ (_e4076 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3970.x), mix((f32(((_e4095 ^ (_e4095 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4113 ^ (_e4113 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3970.x), _e3970.y), _e3970.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3111))) * smoothstep((_e3114 + 0.08f), 0.95f, _e3111)) * _e4143) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e3773))), vec3(_e3245));
            } else {
                let _e4156 = global_23.member_5;
                let _e4164 = (_e3110 / vec2(max(_e3111, 0.0001f)));
                let _e4165 = (_e4164 * 6f);
                let _e4170 = vec3<f32>(_e4165.x, _e4165.y, ((_e3111 * 2.2f) + 1.7f));
                let _e4171 = floor(_e4170);
                let _e4172 = (_e4170 - _e4171);
                let _e4176 = ((_e4172 * _e4172) * (vec3<f32>(3f, 3f, 3f) - (_e4172 * 2f)));
                let _e4178 = bitcast<vec3<u32>>(vec3<i32>(_e4171));
                let _e4187 = ((((_e4178.x * 1597334677u) ^ (_e4178.y * 3812015801u)) ^ (_e4178.z * 2798796415u)) * 1597334677u);
                let _e4196 = bitcast<vec3<u32>>(vec3<i32>((_e4171 + vec3<f32>(1f, 0f, 0f))));
                let _e4205 = ((((_e4196.x * 1597334677u) ^ (_e4196.y * 3812015801u)) ^ (_e4196.z * 2798796415u)) * 1597334677u);
                let _e4216 = bitcast<vec3<u32>>(vec3<i32>((_e4171 + vec3<f32>(0f, 1f, 0f))));
                let _e4225 = ((((_e4216.x * 1597334677u) ^ (_e4216.y * 3812015801u)) ^ (_e4216.z * 2798796415u)) * 1597334677u);
                let _e4234 = bitcast<vec3<u32>>(vec3<i32>((_e4171 + vec3<f32>(1f, 1f, 0f))));
                let _e4243 = ((((_e4234.x * 1597334677u) ^ (_e4234.y * 3812015801u)) ^ (_e4234.z * 2798796415u)) * 1597334677u);
                let _e4255 = bitcast<vec3<u32>>(vec3<i32>((_e4171 + vec3<f32>(0f, 0f, 1f))));
                let _e4264 = ((((_e4255.x * 1597334677u) ^ (_e4255.y * 3812015801u)) ^ (_e4255.z * 2798796415u)) * 1597334677u);
                let _e4273 = bitcast<vec3<u32>>(vec3<i32>((_e4171 + vec3<f32>(1f, 0f, 1f))));
                let _e4282 = ((((_e4273.x * 1597334677u) ^ (_e4273.y * 3812015801u)) ^ (_e4273.z * 2798796415u)) * 1597334677u);
                let _e4292 = bitcast<vec3<u32>>(vec3<i32>((_e4171 + vec3<f32>(0f, 1f, 1f))));
                let _e4301 = ((((_e4292.x * 1597334677u) ^ (_e4292.y * 3812015801u)) ^ (_e4292.z * 2798796415u)) * 1597334677u);
                let _e4310 = bitcast<vec3<u32>>(vec3<i32>((_e4171 + vec3<f32>(1f, 1f, 1f))));
                let _e4319 = ((((_e4310.x * 1597334677u) ^ (_e4310.y * 3812015801u)) ^ (_e4310.z * 2798796415u)) * 1597334677u);
                let _e4330 = (_e4164 * 15f);
                let _e4335 = vec3<f32>(_e4330.x, _e4330.y, ((_e3111 * 5f) + 9.3f));
                let _e4336 = floor(_e4335);
                let _e4337 = (_e4335 - _e4336);
                let _e4341 = ((_e4337 * _e4337) * (vec3<f32>(3f, 3f, 3f) - (_e4337 * 2f)));
                let _e4343 = bitcast<vec3<u32>>(vec3<i32>(_e4336));
                let _e4352 = ((((_e4343.x * 1597334677u) ^ (_e4343.y * 3812015801u)) ^ (_e4343.z * 2798796415u)) * 1597334677u);
                let _e4361 = bitcast<vec3<u32>>(vec3<i32>((_e4336 + vec3<f32>(1f, 0f, 0f))));
                let _e4370 = ((((_e4361.x * 1597334677u) ^ (_e4361.y * 3812015801u)) ^ (_e4361.z * 2798796415u)) * 1597334677u);
                let _e4381 = bitcast<vec3<u32>>(vec3<i32>((_e4336 + vec3<f32>(0f, 1f, 0f))));
                let _e4390 = ((((_e4381.x * 1597334677u) ^ (_e4381.y * 3812015801u)) ^ (_e4381.z * 2798796415u)) * 1597334677u);
                let _e4399 = bitcast<vec3<u32>>(vec3<i32>((_e4336 + vec3<f32>(1f, 1f, 0f))));
                let _e4408 = ((((_e4399.x * 1597334677u) ^ (_e4399.y * 3812015801u)) ^ (_e4399.z * 2798796415u)) * 1597334677u);
                let _e4420 = bitcast<vec3<u32>>(vec3<i32>((_e4336 + vec3<f32>(0f, 0f, 1f))));
                let _e4429 = ((((_e4420.x * 1597334677u) ^ (_e4420.y * 3812015801u)) ^ (_e4420.z * 2798796415u)) * 1597334677u);
                let _e4438 = bitcast<vec3<u32>>(vec3<i32>((_e4336 + vec3<f32>(1f, 0f, 1f))));
                let _e4447 = ((((_e4438.x * 1597334677u) ^ (_e4438.y * 3812015801u)) ^ (_e4438.z * 2798796415u)) * 1597334677u);
                let _e4457 = bitcast<vec3<u32>>(vec3<i32>((_e4336 + vec3<f32>(0f, 1f, 1f))));
                let _e4466 = ((((_e4457.x * 1597334677u) ^ (_e4457.y * 3812015801u)) ^ (_e4457.z * 2798796415u)) * 1597334677u);
                let _e4475 = bitcast<vec3<u32>>(vec3<i32>((_e4336 + vec3<f32>(1f, 1f, 1f))));
                let _e4484 = ((((_e4475.x * 1597334677u) ^ (_e4475.y * 3812015801u)) ^ (_e4475.z * 2798796415u)) * 1597334677u);
                let _e4514 = global_23.member_6[1u];
                let _e4522 = global_23.member_6[0u];
                phi_25087_ = 1f;
                phi_25085_ = 0f;
                phi_25081_ = (mix((_e4156.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3111)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e4187 ^ (_e4187 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4205 ^ (_e4205 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4176.x), mix((f32(((_e4225 ^ (_e4225 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4243 ^ (_e4243 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4176.x), _e4176.y), mix(mix((f32(((_e4264 ^ (_e4264 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4282 ^ (_e4282 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4176.x), mix((f32(((_e4301 ^ (_e4301 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4319 ^ (_e4319 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4176.x), _e4176.y), _e4176.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e4352 ^ (_e4352 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4370 ^ (_e4370 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4341.x), mix((f32(((_e4390 ^ (_e4390 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4408 ^ (_e4408 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4341.x), _e4341.y), mix(mix((f32(((_e4429 ^ (_e4429 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4447 ^ (_e4447 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4341.x), mix((f32(((_e4466 ^ (_e4466 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4484 ^ (_e4484 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4341.x), _e4341.y), _e4341.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3111))) * smoothstep((_e3114 + 0.08f), 0.95f, _e3111)) * _e4514) * 1.4f), 0f, 0.8f))) * (1f - ((_e4522 * 0.35f) * (1f - smoothstep(_e3114, (_e3114 + 0.07f), _e3111)))));
            }
            let _e4531 = phi_25087_;
            let _e4533 = phi_25085_;
            let _e4535 = phi_25081_;
            let _e4552 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e3110.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e3110.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e3110.y))))), 0.2f, _e3118);
            let _e4553 = mix(1f, _e4552, 0.6f);
            let _e4554 = dot(_e1403, _e1392);
            let _e4571 = mix(_e1403, _e3203, vec3(_e4533));
            let _e4573 = reflect(-(_e1398), _e1403);
            let _e4576 = global.member_29[0u];
            let _e4577 = (_e4576 > 0.5f);
            if _e4577 {
                let _e4579 = global.member_29;
                let _e4586 = ((_e4579.z * _e4571.x) - (_e4579.w * _e4571.z));
                let _e4590 = ((_e4579.w * _e4571.x) + (_e4579.z * _e4571.z));
                let _e4594 = (1.092548f * _e4586);
                local_33 = array<f32, 9>(0.282095f, (0.488603f * _e4571.y), (0.488603f * _e4590), (0.488603f * _e4586), (_e4594 * _e4571.y), ((1.092548f * _e4571.y) * _e4590), (0.315392f * (((3f * _e4590) * _e4590) - 1f)), (_e4594 * _e4590), (0.546274f * ((_e4586 * _e4586) - (_e4571.y * _e4571.y))));
                phi_25090_ = vec3<f32>(0f, 0f, 0f);
                phi_25089_ = 0i;
                loop {
                    let _e4609 = phi_25090_;
                    let _e4611 = phi_25089_;
                    local_85 = _e4609;
                    if (_e4611 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4615 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e4611, 0i)), 0i);
                        let _e4618 = local_33[_e4611];
                        phi_25090_ = (_e4609 + (_e4615.xyz * _e4618));
                        phi_25089_ = (_e4611 + 1i);
                    }
                }
                let _e4623 = local_85;
                let _e4627 = global.member_29[1u];
                let _e4645 = vec2<f32>(((atan2(((_e4579.z * _e4573.x) - (_e4579.w * _e4573.z)), -(((_e4579.w * _e4573.x) + (_e4579.z * _e4573.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4573.y, -1f, 1f)) * 0.31830987f));
                let _e4647 = ((_e4645 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e4648 = floor(_e4647);
                let _e4649 = (_e4647 - _e4648);
                let _e4651 = i32(_e4648.x);
                let _e4653 = i32(_e4648.y);
                phi_25091_ = _e4651;
                if (_e4651 < 0i) {
                    phi_25091_ = (_e4651 + 512i);
                }
                let _e4657 = phi_25091_;
                phi_25092_ = _e4657;
                if (_e4657 >= 512i) {
                    phi_25092_ = (_e4657 - 512i);
                }
                let _e4661 = phi_25092_;
                let _e4662 = (_e4661 + 1i);
                let _e4664 = select(_e4662, 0i, (_e4662 == 512i));
                let _e4666 = min((_e4653 + 1i), 255i);
                let _e4667 = max(_e4653, 0i);
                let _e4669 = textureLoad(global_5, vec2<i32>(_e4661, _e4667), 0i);
                let _e4672 = textureLoad(global_5, vec2<i32>(_e4664, _e4667), 0i);
                let _e4675 = textureLoad(global_5, vec2<i32>(_e4661, _e4666), 0i);
                let _e4678 = textureLoad(global_5, vec2<i32>(_e4664, _e4666), 0i);
                let _e4681 = vec3(_e4649.x);
                let _e4688 = ((_e4645 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e4689 = floor(_e4688);
                let _e4690 = (_e4688 - _e4689);
                let _e4692 = i32(_e4689.x);
                let _e4694 = i32(_e4689.y);
                phi_25098_ = _e4692;
                if (_e4692 < 0i) {
                    phi_25098_ = (_e4692 + 256i);
                }
                let _e4698 = phi_25098_;
                phi_25099_ = _e4698;
                if (_e4698 >= 256i) {
                    phi_25099_ = (_e4698 - 256i);
                }
                let _e4702 = phi_25099_;
                let _e4703 = (_e4702 + 1i);
                let _e4705 = select(_e4703, 0i, (_e4703 == 256i));
                let _e4707 = min((_e4694 + 1i), 127i);
                let _e4708 = max(_e4694, 0i);
                let _e4711 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4702, _e4708)), 0i);
                let _e4715 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4705, _e4708)), 0i);
                let _e4719 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4702, _e4707)), 0i);
                let _e4723 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4705, _e4707)), 0i);
                let _e4726 = vec3(_e4690.x);
                phi_25112_ = (mix(mix(mix(_e4669.xyz, _e4672.xyz, _e4681), mix(_e4675.xyz, _e4678.xyz, _e4681), vec3(_e4649.y)), mix(mix(_e4711.xyz, _e4715.xyz, _e4726), mix(_e4719.xyz, _e4723.xyz, _e4726), vec3(_e4690.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e4627);
                phi_25105_ = (max(_e4623, vec3<f32>(0f, 0f, 0f)) * _e4627);
            } else {
                let _e4735 = global.member_9;
                let _e4736 = _e4735.xyz;
                let _e4738 = global.member_8;
                let _e4739 = _e4738.xyz;
                let _e4747 = global.member_8[3u];
                let _e4748 = (mix(_e4736, _e4739, vec3(((_e4571.y * 0.5f) + 0.5f))) * _e4747);
                phi_25112_ = mix((mix(_e4736, _e4739, vec3(((_e4573.y * 0.5f) + 0.5f))) * _e4747), _e4748, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_25105_ = _e4748;
            }
            let _e4757 = phi_25112_;
            let _e4759 = phi_25105_;
            let _e4762 = ((((vec3(((max(((dot(_e3203, _e1392) * 0.65f) + (_e4554 * 0.35f)), 0f) * _e4533) + (max(((_e4554 + 0.3f) * 0.7692308f), 0f) * _e4531))) * _e2190) * _e2181) * _e4553) + ((_e4759 * _e2277) * _e4552));
            let _e4764 = max(dot(_e1403, _e1398), 0.0001f);
            let _e4765 = clamp(_e4554, 0f, 1f);
            let _e4773 = clamp(dot(_e1403, _e1400), 0f, 1f);
            let _e4776 = (((_e4773 * _e4773) * -0.999976f) + 1f);
            let _e4782 = sqrt((((_e4764 * _e4764) * 0.999976f) + 0.00002401f));
            let _e4798 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1398, _e1400), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4776) * _e4776) * max(((_e4765 * _e4782) + (_e4764 * sqrt((((_e4765 * _e4765) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4765) * _e2190) * _e2181) * _e4553);
            let _e4801 = global.member_13[3u];
            phi_25138_ = _e4762;
            phi_25124_ = _e4798;
            if (_e4801 > 0.5f) {
                let _e4804 = global.member_11;
                let _e4809 = global.member_11[3u];
                let _e4811 = global_3;
                let _e4814 = global.member_12;
                let _e4819 = global.member_13;
                let _e4822 = clamp(floor((_e4811.xy * _e4814.xy)), vec2<f32>(0f, 0f), (_e4819.xy - vec2<f32>(1f, 1f)));
                let _e4827 = global.member_12[2u];
                let _e4831 = global.member_12[3u];
                let _e4836 = global.member_13[2u];
                let _e4841 = global.member_13[1u];
                let _e4847 = global.member_13[0u];
                let _e4851 = u32(((((clamp(floor(((log2(max((dot(_e4804.xyz, _e1396) + _e4809), 0.000001f)) * _e4827) + _e4831)), 0f, (_e4836 - 1f)) * _e4841) + _e4822.y) * _e4847) + _e4822.x));
                let _e4858 = global_21.member[(_e4851 >> bitcast<u32>(2i))][(_e4851 & 3u)];
                let _e4859 = (_e4858 & 65535u);
                phi_25139_ = _e4762;
                phi_25125_ = _e4798;
                phi_25121_ = _e4859;
                loop {
                    let _e4863 = phi_25139_;
                    let _e4865 = phi_25125_;
                    let _e4867 = phi_25121_;
                    local_139 = _e4863;
                    local_140 = _e4865;
                    if (_e4867 < (_e4859 + (_e4858 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4870 = (_e4867 / 3u);
                        let _e4877 = global_22.member[(_e4870 >> bitcast<u32>(2i))][(_e4870 & 3u)];
                        let _e4883 = ((_e4877 >> bitcast<u32>(((_e4867 - (_e4870 * 3u)) * 10u))) & 1023u);
                        let _e4886 = global_17.member[_e4883];
                        let _e4888 = (_e4886.xyz - _e1396);
                        let _e4889 = dot(_e4888, _e4888);
                        let _e4891 = (_e4889 * _e4886.w);
                        let _e4894 = clamp((1f - (_e4891 * _e4891)), 0f, 1f);
                        let _e4897 = (_e4888 * inverseSqrt(max(_e4889, 0.00000001f)));
                        let _e4900 = global_19.member[_e4883];
                        let _e4903 = global_20.member[_e4883];
                        let _e4911 = clamp(((dot(-(_e4897), _e4903.xyz) * _e4900.w) + _e4903.w), 0f, 1f);
                        let _e4919 = ((_e4900.xyz * ((((_e4894 * _e4894) * _e4911) * _e4911) / max(_e4889, 0.0001f))) * _e4553);
                        let _e4920 = dot(_e1403, _e4897);
                        let _e4936 = normalize((_e4897 + _e1398));
                        let _e4937 = clamp(_e4920, 0f, 1f);
                        let _e4945 = clamp(dot(_e1403, _e4936), 0f, 1f);
                        let _e4948 = (((_e4945 * _e4945) * -0.999976f) + 1f);
                        phi_25139_ = (_e4863 + (vec3(((max(((dot(_e3203, _e4897) * 0.65f) + (_e4920 * 0.35f)), 0f) * _e4533) + (max(((_e4920 + 0.3f) * 0.7692308f), 0f) * _e4531))) * _e4919));
                        phi_25125_ = (_e4865 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1398, _e4936), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4948) * _e4948) * max(((_e4937 * _e4782) + (_e4764 * sqrt((((_e4937 * _e4937) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4937) * _e4919));
                        phi_25121_ = (_e4867 + bitcast<u32>(1i));
                    }
                }
                let _e9128 = local_139;
                phi_25138_ = _e9128;
                let _e9131 = local_140;
                phi_25124_ = _e9131;
            }
            let _e4969 = phi_25138_;
            let _e4971 = phi_25124_;
            if _e4577 {
                let _e4976 = textureSample(global_7, global_8, (((vec2<f32>(_e4764, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_25122_ = _e4976.xy;
            } else {
                phi_25122_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e4764))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e4986 = phi_25122_;
            let _e4991 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e4986.x) + vec3(_e4986.y));
            let _e4995 = (_e4971 + ((_e4991 * _e4757) * mix(1f, _e4552, 0.7f)));
            phi_25340_ = _e4995;
            phi_25180_ = ((((_e4535 * _e2183) * _e4969) * (vec3<f32>(1f, 1f, 1f) - _e4991)) + _e4995);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5003 = global_23.member_3[1u];
                    let _e5006 = global_23.member_3[0u];
                    if ((_e5006 <= 0f) || (_e5003 <= 0f)) {
                        phi_24471_ = _e1388;
                        break;
                    }
                    let _e5010 = global_12;
                    let _e5011 = dpdx(_e5010);
                    let _e5012 = dpdy(_e5010);
                    let _e5016 = (max(length(_e5011), length(_e5012)) * _e5003);
                    let _e5018 = (1f - smoothstep(0.25f, 0.7f, _e5016));
                    if (_e5018 <= 0f) {
                        phi_24471_ = _e1388;
                        break;
                    }
                    let _e5020 = (_e5010 * _e5003);
                    let _e5021 = floor(_e5020);
                    let _e5022 = (_e5020 - _e5021);
                    let _e5026 = ((_e5022 * _e5022) * (vec3<f32>(3f, 3f, 3f) - (_e5022 * 2f)));
                    let _e5031 = bitcast<vec3<u32>>(vec3<i32>(_e5021));
                    let _e5040 = ((((_e5031.x * 1597334677u) ^ (_e5031.y * 3812015801u)) ^ (_e5031.z * 2798796415u)) * 1597334677u);
                    let _e5045 = f32(((_e5040 ^ (_e5040 >> bitcast<u32>(16i))) & 65535u));
                    let _e5046 = (_e5045 * 0.000015259022f);
                    let _e5049 = bitcast<vec3<u32>>(vec3<i32>((_e5021 + vec3<f32>(1f, 0f, 0f))));
                    let _e5058 = ((((_e5049.x * 1597334677u) ^ (_e5049.y * 3812015801u)) ^ (_e5049.z * 2798796415u)) * 1597334677u);
                    let _e5064 = (f32(((_e5058 ^ (_e5058 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5067 = bitcast<vec3<u32>>(vec3<i32>((_e5021 + vec3<f32>(0f, 1f, 0f))));
                    let _e5076 = ((((_e5067.x * 1597334677u) ^ (_e5067.y * 3812015801u)) ^ (_e5067.z * 2798796415u)) * 1597334677u);
                    let _e5082 = (f32(((_e5076 ^ (_e5076 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5085 = bitcast<vec3<u32>>(vec3<i32>((_e5021 + vec3<f32>(1f, 1f, 0f))));
                    let _e5094 = ((((_e5085.x * 1597334677u) ^ (_e5085.y * 3812015801u)) ^ (_e5085.z * 2798796415u)) * 1597334677u);
                    let _e5100 = (f32(((_e5094 ^ (_e5094 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5103 = bitcast<vec3<u32>>(vec3<i32>((_e5021 + vec3<f32>(0f, 0f, 1f))));
                    let _e5112 = ((((_e5103.x * 1597334677u) ^ (_e5103.y * 3812015801u)) ^ (_e5103.z * 2798796415u)) * 1597334677u);
                    let _e5118 = (f32(((_e5112 ^ (_e5112 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5121 = bitcast<vec3<u32>>(vec3<i32>((_e5021 + vec3<f32>(1f, 0f, 1f))));
                    let _e5130 = ((((_e5121.x * 1597334677u) ^ (_e5121.y * 3812015801u)) ^ (_e5121.z * 2798796415u)) * 1597334677u);
                    let _e5136 = (f32(((_e5130 ^ (_e5130 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5139 = bitcast<vec3<u32>>(vec3<i32>((_e5021 + vec3<f32>(0f, 1f, 1f))));
                    let _e5148 = ((((_e5139.x * 1597334677u) ^ (_e5139.y * 3812015801u)) ^ (_e5139.z * 2798796415u)) * 1597334677u);
                    let _e5154 = (f32(((_e5148 ^ (_e5148 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5157 = bitcast<vec3<u32>>(vec3<i32>((_e5021 + vec3<f32>(1f, 1f, 1f))));
                    let _e5166 = ((((_e5157.x * 1597334677u) ^ (_e5157.y * 3812015801u)) ^ (_e5157.z * 2798796415u)) * 1597334677u);
                    let _e5173 = (_e5064 - _e5046);
                    let _e5174 = (_e5082 - _e5046);
                    let _e5175 = (_e5118 - _e5046);
                    let _e5176 = (_e5046 - _e5064);
                    let _e5178 = ((_e5176 - _e5082) + _e5100);
                    let _e5181 = (((_e5046 - _e5082) - _e5118) + _e5154);
                    let _e5183 = ((_e5176 - _e5118) + _e5136);
                    let _e5191 = ((((((((_e5045 * -0.000015259022f) + _e5064) + _e5082) - _e5100) + _e5118) - _e5136) - _e5154) + (f32(((_e5166 ^ (_e5166 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5201 = (_e5178 * _e5026.x);
                    let _e5204 = (_e5181 * _e5026.y);
                    let _e5207 = (_e5183 * _e5026.z);
                    let _e5211 = ((_e5191 * _e5026.x) * _e5026.y);
                    let _e5213 = (((((((_e5046 + (_e5173 * _e5026.x)) + (_e5174 * _e5026.y)) + (_e5175 * _e5026.z)) + (_e5201 * _e5026.y)) + (_e5204 * _e5026.z)) + (_e5207 * _e5026.x)) + (_e5211 * _e5026.z));
                    let _e5231 = (((_e5022 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e5022)) * vec3<f32>((((_e5173 + (_e5178 * _e5026.y)) + _e5207) + ((_e5191 * _e5026.y) * _e5026.z)), (((_e5174 + (_e5181 * _e5026.z)) + _e5201) + ((_e5191 * _e5026.z) * _e5026.x)), (((_e5175 + (_e5183 * _e5026.x)) + _e5204) + _e5211)));
                    let _e5236 = (1f - _e5213);
                    let _e5243 = ((_e5020 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e5244 = floor(_e5243);
                    let _e5245 = (_e5243 - _e5244);
                    let _e5249 = ((_e5245 * _e5245) * (vec3<f32>(3f, 3f, 3f) - (_e5245 * 2f)));
                    let _e5254 = bitcast<vec3<u32>>(vec3<i32>(_e5244));
                    let _e5263 = ((((_e5254.x * 1597334677u) ^ (_e5254.y * 3812015801u)) ^ (_e5254.z * 2798796415u)) * 1597334677u);
                    let _e5268 = f32(((_e5263 ^ (_e5263 >> bitcast<u32>(16i))) & 65535u));
                    let _e5269 = (_e5268 * 0.000015259022f);
                    let _e5272 = bitcast<vec3<u32>>(vec3<i32>((_e5244 + vec3<f32>(1f, 0f, 0f))));
                    let _e5281 = ((((_e5272.x * 1597334677u) ^ (_e5272.y * 3812015801u)) ^ (_e5272.z * 2798796415u)) * 1597334677u);
                    let _e5287 = (f32(((_e5281 ^ (_e5281 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5290 = bitcast<vec3<u32>>(vec3<i32>((_e5244 + vec3<f32>(0f, 1f, 0f))));
                    let _e5299 = ((((_e5290.x * 1597334677u) ^ (_e5290.y * 3812015801u)) ^ (_e5290.z * 2798796415u)) * 1597334677u);
                    let _e5305 = (f32(((_e5299 ^ (_e5299 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5308 = bitcast<vec3<u32>>(vec3<i32>((_e5244 + vec3<f32>(1f, 1f, 0f))));
                    let _e5317 = ((((_e5308.x * 1597334677u) ^ (_e5308.y * 3812015801u)) ^ (_e5308.z * 2798796415u)) * 1597334677u);
                    let _e5323 = (f32(((_e5317 ^ (_e5317 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5326 = bitcast<vec3<u32>>(vec3<i32>((_e5244 + vec3<f32>(0f, 0f, 1f))));
                    let _e5335 = ((((_e5326.x * 1597334677u) ^ (_e5326.y * 3812015801u)) ^ (_e5326.z * 2798796415u)) * 1597334677u);
                    let _e5341 = (f32(((_e5335 ^ (_e5335 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5344 = bitcast<vec3<u32>>(vec3<i32>((_e5244 + vec3<f32>(1f, 0f, 1f))));
                    let _e5353 = ((((_e5344.x * 1597334677u) ^ (_e5344.y * 3812015801u)) ^ (_e5344.z * 2798796415u)) * 1597334677u);
                    let _e5359 = (f32(((_e5353 ^ (_e5353 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5362 = bitcast<vec3<u32>>(vec3<i32>((_e5244 + vec3<f32>(0f, 1f, 1f))));
                    let _e5371 = ((((_e5362.x * 1597334677u) ^ (_e5362.y * 3812015801u)) ^ (_e5362.z * 2798796415u)) * 1597334677u);
                    let _e5377 = (f32(((_e5371 ^ (_e5371 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5380 = bitcast<vec3<u32>>(vec3<i32>((_e5244 + vec3<f32>(1f, 1f, 1f))));
                    let _e5389 = ((((_e5380.x * 1597334677u) ^ (_e5380.y * 3812015801u)) ^ (_e5380.z * 2798796415u)) * 1597334677u);
                    let _e5399 = (_e5269 - _e5287);
                    let _e5401 = ((_e5399 - _e5305) + _e5323);
                    let _e5404 = (((_e5269 - _e5305) - _e5341) + _e5377);
                    let _e5406 = ((_e5399 - _e5341) + _e5359);
                    let _e5414 = ((((((((_e5268 * -0.000015259022f) + _e5287) + _e5305) - _e5323) + _e5341) - _e5359) - _e5377) + (f32(((_e5389 ^ (_e5389 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5440 = (((_e5245 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e5245)) * vec3<f32>(((((_e5287 - _e5269) + (_e5401 * _e5249.y)) + (_e5406 * _e5249.z)) + ((_e5414 * _e5249.y) * _e5249.z)), ((((_e5305 - _e5269) + (_e5404 * _e5249.z)) + (_e5401 * _e5249.x)) + ((_e5414 * _e5249.z) * _e5249.x)), ((((_e5341 - _e5269) + (_e5406 * _e5249.x)) + (_e5404 * _e5249.y)) + ((_e5414 * _e5249.x) * _e5249.y))));
                    let _e5454 = (((vec4<f32>(_e5213, _e5231.x, _e5231.y, _e5231.z).yzw * (((4f * _e5236) * _e5236) * _e5236)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e5440.x, _e5440.y, _e5440.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e5016 * 2.9f))))) * ((0.25f * _e5006) * _e5018));
                    let _e5457 = dpdx(_e1396);
                    let _e5458 = dpdy(_e1396);
                    let _e5459 = cross(_e5458, _e1388);
                    let _e5461 = dot(_e5457, _e5459);
                    let _e5462 = abs(_e5461);
                    if (_e5462 < 0.00000000000000000001f) {
                        phi_24471_ = _e1388;
                        break;
                    }
                    phi_24471_ = normalize(((_e1388 * _e5462) - (((_e5459 * dot(_e5454, _e5011)) + (cross(_e1388, _e5457) * dot(_e5454, _e5012))) * sign(_e5461))));
                    break;
                }
            }
            let _e5473 = phi_24471_;
            let _e5475 = max(dot(_e5473, _e1398), 0.0001f);
            let _e5479 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2183, vec3(_e3102));
            let _e5482 = global_23.member[3u];
            let _e5484 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e5482), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e5485 = (_e5482 > 0f);
            phi_14922_ = _e5485;
            if _e5485 {
                let _e5488 = global_23.member_1[0u];
                phi_14922_ = (_e5488 > 0f);
            }
            let _e5491 = phi_14922_;
            let _e5494 = global_23.member_1[3u];
            let _e5496 = (_e5491 && (_e5494 <= 0.5f));
            if _e5491 {
                let _e5499 = global_23.member_1[1u];
                phi_24472_ = _e5499;
            } else {
                phi_24472_ = 0f;
            }
            let _e5501 = phi_24472_;
            let _e5502 = (_e5501 > 0f);
            phi_24473_ = 0f;
            if (_e5496 || _e5502) {
                let _e5504 = fwidth(_e1403);
                let _e5506 = fwidth(_e1396);
                phi_24473_ = clamp((length(_e5504) / max(length(_e5506), 0.0000001f)), 0f, 400f);
            }
            let _e5512 = phi_24473_;
            let _e5513 = max(_e5512, 2f);
            if _e5496 {
                let _e5515 = global_23.member;
                let _e5519 = global_23.member_1[0u];
                phi_24474_ = 0i;
                loop {
                    let _e5524 = phi_24474_;
                    if (_e5524 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5528 = (((_e5515.xyz * (_e5519 * 0.5f)) * _e5512) * select(1.72f, 0.52f, (_e5524 == 0i)));
                        let _e5529 = (_e5528 * 1.3556262f);
                        local_3[_e5524] = cos(_e5529);
                        local_2[_e5524] = sin(_e5529);
                        let _e5534 = (_e5528 * 2.85697f);
                        local_1[_e5524] = cos(_e5534);
                        local[_e5524] = sin(_e5534);
                        phi_24474_ = (_e5524 + 1i);
                    }
                }
            }
            if _e5496 {
                phi_24480_ = normalize(mix(_e5473, _e1403, vec3(_e5484.x)));
            } else {
                phi_24480_ = _e5473;
            }
            let _e5545 = phi_24480_;
            if _e5496 {
                phi_24482_ = normalize(mix(_e5473, _e1403, vec3((_e5484.y * 0.6f))));
            } else {
                phi_24482_ = _e5473;
            }
            let _e5552 = phi_24482_;
            if _e5496 {
                phi_24484_ = normalize(mix(_e5473, _e1403, vec3((_e5484.z * 0.4f))));
            } else {
                phi_24484_ = _e5473;
            }
            let _e5559 = phi_24484_;
            let _e5561 = dot(_e5552, _e1392);
            let _e5563 = vec3<f32>(dot(_e5545, _e1392), _e5561, dot(_e5559, _e1392));
            if _e5496 {
                let _e5564 = clamp(_e5563, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e5568 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e5564 * _e5564)), vec3<f32>(0f, 0f, 0f)));
                phi_24486_ = vec3<f32>(0f, 0f, 0f);
                phi_24485_ = 0i;
                loop {
                    let _e5570 = phi_24486_;
                    let _e5572 = phi_24485_;
                    local_86 = _e5570;
                    if (_e5572 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5577 = local_3[_e5572];
                        let _e5580 = local_2[_e5572];
                        let _e5584 = local_3[_e5572];
                        let _e5586 = local_2[_e5572];
                        let _e5594 = local_1[_e5572];
                        let _e5597 = local[_e5572];
                        let _e5601 = local_1[_e5572];
                        let _e5603 = local[_e5572];
                        phi_24486_ = (_e5570 + ((((max(_e5564, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e5564 * _e5577) - (_e5568 * _e5580)), vec3<f32>(0f, 0f, 0f)) + max(((_e5564 * _e5584) + (_e5568 * _e5586)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e5564 * _e5594) - (_e5568 * _e5597)), vec3<f32>(0f, 0f, 0f)) + max(((_e5564 * _e5601) + (_e5568 * _e5603)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e5572 == 0i))));
                        phi_24485_ = (_e5572 + 1i);
                    }
                }
                let _e5617 = local_86;
                phi_24487_ = mix(max(_e5563, vec3<f32>(0f, 0f, 0f)), _e5617, _e5484);
            } else {
                phi_24487_ = vec3(max(_e5561, 0f));
            }
            let _e5622 = phi_24487_;
            let _e5624 = ((_e5622 * _e2190) * _e2181);
            switch bitcast<i32>(0u) {
                default: {
                    let _e5627 = clamp(dot(_e5473, _e1392), 0f, 1f);
                    if (_e5627 <= 0f) {
                        phi_24494_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e5630 = clamp(dot(_e5473, _e1400), 0f, 1f);
                    let _e5640 = global_23.member_2[0u];
                    let _e5642 = clamp((_e3104 * _e5640), 0.045f, 1f);
                    let _e5643 = (_e5642 * _e5642);
                    let _e5644 = (_e5643 * _e5643);
                    let _e5645 = (_e5630 * _e5630);
                    let _e5648 = ((_e5645 * (_e5644 - 1f)) + 1f);
                    let _e5652 = (_e5475 * _e5475);
                    let _e5653 = (1f - _e5644);
                    let _e5658 = (_e5627 * _e5627);
                    let _e5666 = ((_e5644 / ((3.1415927f * _e5648) * _e5648)) * (0.5f / max(((_e5627 * sqrt(((_e5652 * _e5653) + _e5644))) + (_e5475 * sqrt(((_e5658 * _e5653) + _e5644)))), 0.00001f)));
                    let _e5669 = global_23.member_2[3u];
                    phi_24493_ = _e5666;
                    if (_e5669 > 0.5f) {
                        let _e5673 = global_23.member_2[1u];
                        let _e5675 = clamp((_e3104 * _e5673), 0.045f, 1f);
                        let _e5676 = (_e5675 * _e5675);
                        let _e5677 = (_e5676 * _e5676);
                        let _e5680 = ((_e5645 * (_e5677 - 1f)) + 1f);
                        let _e5684 = (1f - _e5677);
                        let _e5699 = global_23.member_2[2u];
                        phi_24493_ = mix(_e5666, ((_e5677 / ((3.1415927f * _e5680) * _e5680)) * (0.5f / max(((_e5627 * sqrt(((_e5652 * _e5684) + _e5677))) + (_e5475 * sqrt(((_e5658 * _e5684) + _e5677)))), 0.00001f))), _e5699);
                    }
                    let _e5702 = phi_24493_;
                    phi_24494_ = ((_e5479 + ((vec3<f32>(1f, 1f, 1f) - _e5479) * pow((1f - clamp(dot(_e1398, _e1400), 0f, 1f)), 5f))) * ((_e5702 * 3.1415927f) * _e5627));
                    break;
                }
            }
            let _e5707 = phi_24494_;
            let _e5709 = ((_e5707 * _e2190) * _e2181);
            phi_15051_ = _e5502;
            if _e5502 {
                phi_15051_ = (dot(_e1403, _e1392) < 0.1f);
            }
            let _e5713 = phi_15051_;
            phi_15057_ = _e5713;
            if _e5713 {
                phi_15057_ = (_e2189 > 0f);
            }
            let _e5716 = phi_15057_;
            phi_24677_ = _e5624;
            if _e5716 {
                if _e1406 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e5720 = global.member_21[0u];
                            let _e5721 = i32(_e5720);
                            if ((_e1409 < 0.5f) || (_e5721 == 0i)) {
                                let _e5728 = global_23.member_1[1u];
                                let _e5731 = ((1200f / _e5513) / (0.6f + (6f * _e5728)));
                                let _e5733 = (-(_e5731) * _e5731);
                                phi_24574_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5733 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5733 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5733 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5733 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5733 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5733 * 0.13495277f))));
                                break;
                            }
                            let _e5758 = global.member_20;
                            let _e5763 = global.member_20[3u];
                            let _e5764 = (dot(_e5758.xyz, _e1396) + _e5763);
                            phi_24499_ = 0i;
                            loop {
                                let _e5766 = phi_24499_;
                                local_87 = _e5766;
                                local_88 = _e5766;
                                local_89 = _e5766;
                                local_90 = _e5766;
                                local_91 = _e5766;
                                local_97 = _e5766;
                                local_98 = _e5766;
                                let _e5768 = (_e5766 < (_e5721 - 1i));
                                phi_16742_ = _e5768;
                                if _e5768 {
                                    let _e5771 = global.member_16[_e5766];
                                    phi_16742_ = (_e5764 > _e5771);
                                }
                                let _e5774 = phi_16742_;
                                if _e5774 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_24499_ = (_e5766 + 1i);
                                }
                            }
                            let _e5778 = local_87;
                            let _e5780 = global.member_16[_e5778];
                            if (_e5764 > _e5780) {
                                let _e5785 = global_23.member_1[1u];
                                let _e5788 = ((1200f / _e5513) / (0.6f + (6f * _e5785)));
                                let _e5790 = (-(_e5788) * _e5788);
                                phi_24574_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5790 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5790 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5790 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5790 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5790 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5790 * 0.13495277f))));
                                break;
                            }
                            let _e5816 = local_88;
                            let _e5818 = global.member_18[_e5816];
                            let _e5822 = (_e1396 - (_e1403 * max((_e5818 * 2f), 0.004f)));
                            let _e5824 = (_e5822 + (_e1392 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e5828 = local_89;
                                    let _e5830 = global.member_14[_e5828];
                                    let _e5835 = (_e5830 * vec4<f32>(_e5824.x, _e5824.y, _e5824.z, 1f));
                                    let _e5837 = (_e5835.x < 0f);
                                    phi_16931_ = _e5837;
                                    local_96 = _e5830;
                                    local_99 = _e5830;
                                    local_100 = _e5830;
                                    local_101 = _e5830;
                                    if !(_e5837) {
                                        phi_16931_ = (_e5835.x > 1f);
                                    }
                                    let _e5841 = phi_16931_;
                                    phi_16938_ = _e5841;
                                    if !(_e5841) {
                                        phi_16938_ = (_e5835.y < 0f);
                                    }
                                    let _e5846 = phi_16938_;
                                    phi_16945_ = _e5846;
                                    if !(_e5846) {
                                        phi_16945_ = (_e5835.y > 1f);
                                    }
                                    let _e5851 = phi_16945_;
                                    if _e5851 {
                                        phi_24518_ = 1f;
                                        break;
                                    }
                                    let _e5853 = local_90;
                                    let _e5857 = local_91;
                                    let _e5863 = global.member_23;
                                    let _e5864 = _e5863.xy;
                                    let _e5865 = (vec2<f32>(f32((_e5853 & 1i)), f32((_e5857 >> bitcast<u32>(1i)))) * _e5864);
                                    let _e5867 = min(_e5835.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5871 = global.member_25[2u];
                                            local_92 = _e5871;
                                            if (_e5871 <= 0f) {
                                                let _e5875 = global.member_22[2u];
                                                phi_24501_ = _e5875;
                                                break;
                                            }
                                            let _e5878 = global.member_14[0i];
                                            let _e5898 = global.member_25[3u];
                                            phi_24501_ = max((_e5898 * (length(vec3<f32>(_e5830[0].x, _e5830[1].x, _e5830[2].x)) / length(vec3<f32>(_e5878[0].x, _e5878[1].x, _e5878[2].x)))), min(_e5898, 1f));
                                            break;
                                        }
                                    }
                                    let _e5903 = phi_24501_;
                                    let _e5906 = (_e5865 + (_e5835.xy * _e5864));
                                    let _e5908 = global.member_22;
                                    let _e5909 = _e5908.xy;
                                    let _e5910 = (_e5909 * 0.5f);
                                    let _e5911 = (_e5865 + _e5910);
                                    let _e5913 = ((_e5865 + _e5864) - _e5910);
                                    let _e5918 = vec4<f32>(_e5911.x, _e5911.y, _e5913.x, _e5913.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5921 = local_92;
                                            let _e5922 = i32(_e5921);
                                            if (_e5922 > 0i) {
                                                let _e5925 = global_3;
                                                let _e5929 = global.member_10[3u];
                                                let _e5937 = (fract((52.982918f * fract(dot((_e5925.xy + vec2((5.588238f * _e5929))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_24517_ = vec2<f32>(cos(_e5937), sin(_e5937));
                                                phi_24515_ = 0f;
                                                phi_24514_ = 0f;
                                                phi_24513_ = 0i;
                                                loop {
                                                    let _e5944 = phi_24517_;
                                                    let _e5946 = phi_24515_;
                                                    let _e5948 = phi_24514_;
                                                    let _e5950 = phi_24513_;
                                                    local_93 = _e5948;
                                                    local_94 = _e5946;
                                                    if (_e5950 < _e5922) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5954 = ((f32(_e5950) + 0.5f) * (1f / f32(_e5922)));
                                                        let _e5958 = (1f - (0.5f * _e5954));
                                                        let _e5963 = clamp((_e5906 + ((_e5944 * sqrt(_e5954)) * (_e5909 * _e5903))), _e5918.xy, _e5918.zw);
                                                        let _e5968 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5963.x, _e5963.y, _e5867).xy, _e5867);
                                                        phi_24517_ = vec2<f32>(((_e5944.x * -0.7373688f) - (_e5944.y * 0.6754903f)), ((_e5944.x * 0.6754903f) + (_e5944.y * -0.7373688f)));
                                                        phi_24515_ = (_e5946 + _e5958);
                                                        phi_24514_ = (_e5948 + (_e5958 * _e5968));
                                                        phi_24513_ = (_e5950 + 1i);
                                                    }
                                                }
                                                let _e5983 = local_93;
                                                let _e5985 = local_94;
                                                phi_24516_ = (_e5983 / _e5985);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e5990 = global.member_22[2u];
                                                    let _e5991 = i32(_e5990);
                                                    if (_e5991 <= 0i) {
                                                        let _e5995 = clamp(_e5906, _e5918.xy, _e5918.zw);
                                                        let _e6000 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5995.x, _e5995.y, _e5867).xy, _e5867);
                                                        phi_24512_ = _e6000;
                                                        break;
                                                    }
                                                    let _e6002 = ((_e5906 / _e5909) + vec2<f32>(0.5f, 0.5f));
                                                    let _e6003 = floor(_e6002);
                                                    let _e6004 = (_e6002 - _e6003);
                                                    let _e6006 = (_e5991 == 1i);
                                                    if _e6006 {
                                                        let _e6007 = (_e6004 * 2f);
                                                        local_29[0i] = (vec2<f32>(3f, 3f) - _e6007);
                                                        local_29[1i] = (vec2<f32>(1f, 1f) + _e6007);
                                                        let _e6013 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(2f, 2f) - _e6004) / _e6013) - vec2<f32>(1f, 1f));
                                                        let _e6017 = local_29[1i];
                                                        local_30[1i] = ((_e6004 / _e6017) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e6021 = (_e6004 * 3f);
                                                        local_29[0i] = (vec2<f32>(4f, 4f) - _e6021);
                                                        local_29[1i] = vec2<f32>(7f, 7f);
                                                        local_29[2i] = (vec2<f32>(1f, 1f) + _e6021);
                                                        let _e6029 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(3f, 3f) - (_e6004 * 2f)) / _e6029) - vec2<f32>(2f, 2f));
                                                        let _e6034 = local_29[1i];
                                                        local_30[1i] = ((vec2<f32>(3f, 3f) + _e6004) / _e6034);
                                                        let _e6037 = local_29[2i];
                                                        local_30[2i] = ((_e6004 / _e6037) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e6042 = select(3i, 2i, _e6006);
                                                    phi_24505_ = 0f;
                                                    phi_24502_ = 0i;
                                                    loop {
                                                        let _e6044 = phi_24505_;
                                                        let _e6046 = phi_24502_;
                                                        local_95 = _e6044;
                                                        if (_e6046 < _e6042) {
                                                            phi_24511_ = _e6044;
                                                            phi_24508_ = 0i;
                                                            loop {
                                                                let _e6049 = phi_24511_;
                                                                let _e6051 = phi_24508_;
                                                                local_141 = _e6049;
                                                                if (_e6051 < _e6042) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e6055 = local_30[_e6051][0u];
                                                                    let _e6058 = local_30[_e6046][1u];
                                                                    let _e6064 = clamp((_e5909 * ((_e6003 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6055, _e6058))), _e5918.xy, _e5918.zw);
                                                                    let _e6067 = local_29[_e6051][0u];
                                                                    let _e6070 = local_29[_e6046][1u];
                                                                    let _e6076 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6064.x, _e6064.y, _e5867).xy, _e5867);
                                                                    phi_24511_ = (_e6049 + ((_e6067 * _e6070) * _e6076));
                                                                    phi_24508_ = (_e6051 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9169 = local_141;
                                                            phi_24505_ = _e9169;
                                                            phi_24502_ = (_e6046 + 1i);
                                                        }
                                                    }
                                                    let _e6082 = local_95;
                                                    phi_24512_ = (_e6082 * select(0.0069444445f, 0.0625f, _e6006));
                                                    break;
                                                }
                                            }
                                            let _e6085 = phi_24512_;
                                            phi_24516_ = _e6085;
                                            break;
                                        }
                                    }
                                    let _e6087 = phi_24516_;
                                    phi_24518_ = _e6087;
                                    break;
                                }
                            }
                            let _e6089 = phi_24518_;
                            if (_e6089 <= 0f) {
                                phi_24574_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_24521_ = vec3<f32>(1f, 1f, 1f);
                            phi_24520_ = vec3<f32>(0f, 0f, 0f);
                            phi_24519_ = 0i;
                            loop {
                                let _e6092 = phi_24521_;
                                let _e6094 = phi_24520_;
                                let _e6096 = phi_24519_;
                                local_145 = _e6094;
                                if (_e6096 < 4i) {
                                    local_31 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e6099 = local_31[_e6096];
                                    let _e6103 = global_23.member_1[1u];
                                    let _e6106 = ((_e6099 * 1000f) / (0.6f + (6f * _e6103)));
                                    let _e6108 = (-(_e6106) * _e6106);
                                    let _e6131 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6108 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6108 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6108 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6108 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6108 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6108 * 0.13495277f))));
                                    local_32 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e6134 = local_32[_e6096];
                                    let _e6136 = (_e5822 + (_e1392 * _e6134));
                                    local_142 = _e6131;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6143 = local_96;
                                            let _e6144 = (_e6143 * vec4<f32>(_e6136.x, _e6136.y, _e6136.z, 1f));
                                            let _e6146 = (_e6144.x < 0f);
                                            phi_17460_ = _e6146;
                                            if !(_e6146) {
                                                phi_17460_ = (_e6144.x > 1f);
                                            }
                                            let _e6150 = phi_17460_;
                                            phi_17467_ = _e6150;
                                            if !(_e6150) {
                                                phi_17467_ = (_e6144.y < 0f);
                                            }
                                            let _e6155 = phi_17467_;
                                            phi_17474_ = _e6155;
                                            if !(_e6155) {
                                                phi_17474_ = (_e6144.y > 1f);
                                            }
                                            let _e6160 = phi_17474_;
                                            if _e6160 {
                                                phi_24551_ = 1f;
                                                break;
                                            }
                                            let _e6162 = local_97;
                                            let _e6166 = local_98;
                                            let _e6172 = global.member_23;
                                            let _e6173 = _e6172.xy;
                                            let _e6174 = (vec2<f32>(f32((_e6162 & 1i)), f32((_e6166 >> bitcast<u32>(1i)))) * _e6173);
                                            let _e6176 = min(_e6144.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6180 = global.member_25[2u];
                                                    local_102 = _e6180;
                                                    if (_e6180 <= 0f) {
                                                        let _e6184 = global.member_22[2u];
                                                        phi_24534_ = _e6184;
                                                        break;
                                                    }
                                                    let _e6187 = global.member_14[0i];
                                                    let _e6189 = local_99;
                                                    let _e6193 = local_100;
                                                    let _e6197 = local_101;
                                                    let _e6213 = global.member_25[3u];
                                                    phi_24534_ = max((_e6213 * (length(vec3<f32>(_e6189[0].x, _e6193[1].x, _e6197[2].x)) / length(vec3<f32>(_e6187[0].x, _e6187[1].x, _e6187[2].x)))), min(_e6213, 1f));
                                                    break;
                                                }
                                            }
                                            let _e6218 = phi_24534_;
                                            let _e6221 = (_e6174 + (_e6144.xy * _e6173));
                                            let _e6223 = global.member_22;
                                            let _e6224 = _e6223.xy;
                                            let _e6225 = (_e6224 * 0.5f);
                                            let _e6226 = (_e6174 + _e6225);
                                            let _e6228 = ((_e6174 + _e6173) - _e6225);
                                            let _e6233 = vec4<f32>(_e6226.x, _e6226.y, _e6228.x, _e6228.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6236 = local_102;
                                                    let _e6237 = i32(_e6236);
                                                    if (_e6237 > 0i) {
                                                        let _e6240 = global_3;
                                                        let _e6244 = global.member_10[3u];
                                                        let _e6252 = (fract((52.982918f * fract(dot((_e6240.xy + vec2((5.588238f * _e6244))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_24550_ = vec2<f32>(cos(_e6252), sin(_e6252));
                                                        phi_24548_ = 0f;
                                                        phi_24547_ = 0f;
                                                        phi_24546_ = 0i;
                                                        loop {
                                                            let _e6259 = phi_24550_;
                                                            let _e6261 = phi_24548_;
                                                            let _e6263 = phi_24547_;
                                                            let _e6265 = phi_24546_;
                                                            local_103 = _e6263;
                                                            local_104 = _e6261;
                                                            if (_e6265 < _e6237) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e6269 = ((f32(_e6265) + 0.5f) * (1f / f32(_e6237)));
                                                                let _e6273 = (1f - (0.5f * _e6269));
                                                                let _e6278 = clamp((_e6221 + ((_e6259 * sqrt(_e6269)) * (_e6224 * _e6218))), _e6233.xy, _e6233.zw);
                                                                let _e6283 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6278.x, _e6278.y, _e6176).xy, _e6176);
                                                                phi_24550_ = vec2<f32>(((_e6259.x * -0.7373688f) - (_e6259.y * 0.6754903f)), ((_e6259.x * 0.6754903f) + (_e6259.y * -0.7373688f)));
                                                                phi_24548_ = (_e6261 + _e6273);
                                                                phi_24547_ = (_e6263 + (_e6273 * _e6283));
                                                                phi_24546_ = (_e6265 + 1i);
                                                            }
                                                        }
                                                        let _e6298 = local_103;
                                                        let _e6300 = local_104;
                                                        phi_24549_ = (_e6298 / _e6300);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e6305 = global.member_22[2u];
                                                            let _e6306 = i32(_e6305);
                                                            if (_e6306 <= 0i) {
                                                                let _e6310 = clamp(_e6221, _e6233.xy, _e6233.zw);
                                                                let _e6315 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6310.x, _e6310.y, _e6176).xy, _e6176);
                                                                phi_24545_ = _e6315;
                                                                break;
                                                            }
                                                            let _e6317 = ((_e6221 / _e6224) + vec2<f32>(0.5f, 0.5f));
                                                            let _e6318 = floor(_e6317);
                                                            let _e6319 = (_e6317 - _e6318);
                                                            let _e6321 = (_e6306 == 1i);
                                                            if _e6321 {
                                                                let _e6322 = (_e6319 * 2f);
                                                                local_27[0i] = (vec2<f32>(3f, 3f) - _e6322);
                                                                local_27[1i] = (vec2<f32>(1f, 1f) + _e6322);
                                                                let _e6328 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(2f, 2f) - _e6319) / _e6328) - vec2<f32>(1f, 1f));
                                                                let _e6332 = local_27[1i];
                                                                local_28[1i] = ((_e6319 / _e6332) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e6336 = (_e6319 * 3f);
                                                                local_27[0i] = (vec2<f32>(4f, 4f) - _e6336);
                                                                local_27[1i] = vec2<f32>(7f, 7f);
                                                                local_27[2i] = (vec2<f32>(1f, 1f) + _e6336);
                                                                let _e6344 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(3f, 3f) - (_e6319 * 2f)) / _e6344) - vec2<f32>(2f, 2f));
                                                                let _e6349 = local_27[1i];
                                                                local_28[1i] = ((vec2<f32>(3f, 3f) + _e6319) / _e6349);
                                                                let _e6352 = local_27[2i];
                                                                local_28[2i] = ((_e6319 / _e6352) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e6357 = select(3i, 2i, _e6321);
                                                            phi_24538_ = 0f;
                                                            phi_24535_ = 0i;
                                                            loop {
                                                                let _e6359 = phi_24538_;
                                                                let _e6361 = phi_24535_;
                                                                local_105 = _e6359;
                                                                if (_e6361 < _e6357) {
                                                                    phi_24544_ = _e6359;
                                                                    phi_24541_ = 0i;
                                                                    loop {
                                                                        let _e6364 = phi_24544_;
                                                                        let _e6366 = phi_24541_;
                                                                        local_144 = _e6364;
                                                                        if (_e6366 < _e6357) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e6370 = local_28[_e6366][0u];
                                                                            let _e6373 = local_28[_e6361][1u];
                                                                            let _e6379 = clamp((_e6224 * ((_e6318 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6370, _e6373))), _e6233.xy, _e6233.zw);
                                                                            let _e6382 = local_27[_e6366][0u];
                                                                            let _e6385 = local_27[_e6361][1u];
                                                                            let _e6391 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6379.x, _e6379.y, _e6176).xy, _e6176);
                                                                            phi_24544_ = (_e6364 + ((_e6382 * _e6385) * _e6391));
                                                                            phi_24541_ = (_e6366 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9203 = local_144;
                                                                    phi_24538_ = _e9203;
                                                                    phi_24535_ = (_e6361 + 1i);
                                                                }
                                                            }
                                                            let _e6397 = local_105;
                                                            phi_24545_ = (_e6397 * select(0.0069444445f, 0.0625f, _e6321));
                                                            break;
                                                        }
                                                    }
                                                    let _e6400 = phi_24545_;
                                                    phi_24549_ = _e6400;
                                                    break;
                                                }
                                            }
                                            let _e6402 = phi_24549_;
                                            phi_24551_ = _e6402;
                                            break;
                                        }
                                    }
                                    let _e6404 = phi_24551_;
                                    local_143 = (_e6094 + ((_e6092 - _e6131) * _e6404));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e9179 = local_142;
                                    phi_24521_ = _e9179;
                                    let _e9182 = local_143;
                                    phi_24520_ = _e9182;
                                    phi_24519_ = (_e6096 + 1i);
                                }
                            }
                            let _e9213 = local_145;
                            phi_24574_ = _e9213;
                            break;
                        }
                    }
                    let _e6409 = phi_24574_;
                    phi_24575_ = _e6409;
                } else {
                    let _e6413 = global_23.member_1[1u];
                    let _e6416 = ((1200f / _e5513) / (0.6f + (6f * _e6413)));
                    let _e6418 = (-(_e6416) * _e6416);
                    phi_24575_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6418 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6418 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6418 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6418 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6418 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6418 * 0.13495277f))));
                }
                let _e6443 = phi_24575_;
                let _e6444 = dot(_e1403, _e1392);
                phi_24677_ = (_e5624 + ((_e6443 * _e2190) * (((smoothstep(0.1f, -0.3f, _e6444) * clamp((0.3f - _e6444), 0f, 1f)) * _e5501) * 2f)));
            }
            let _e6455 = phi_24677_;
            let _e6458 = global.member_13[3u];
            phi_24688_ = _e5709;
            phi_24676_ = _e6455;
            if (_e6458 > 0.5f) {
                let _e6461 = global.member_11;
                let _e6466 = global.member_11[3u];
                let _e6468 = global_3;
                let _e6469 = _e6468.xy;
                let _e6471 = global.member_12;
                let _e6476 = global.member_13;
                let _e6479 = clamp(floor((_e6469 * _e6471.xy)), vec2<f32>(0f, 0f), (_e6476.xy - vec2<f32>(1f, 1f)));
                let _e6484 = global.member_12[2u];
                let _e6488 = global.member_12[3u];
                let _e6493 = global.member_13[2u];
                let _e6498 = global.member_13[1u];
                let _e6504 = global.member_13[0u];
                let _e6508 = u32(((((clamp(floor(((log2(max((dot(_e6461.xyz, _e1396) + _e6466), 0.000001f)) * _e6484) + _e6488)), 0f, (_e6493 - 1f)) * _e6498) + _e6479.y) * _e6504) + _e6479.x));
                let _e6515 = global_21.member[(_e6508 >> bitcast<u32>(2i))][(_e6508 & 3u)];
                let _e6516 = (_e6515 & 65535u);
                phi_24719_ = _e5709;
                phi_24678_ = _e6455;
                phi_24607_ = _e6516;
                loop {
                    let _e6520 = phi_24719_;
                    let _e6522 = phi_24678_;
                    let _e6524 = phi_24607_;
                    local_157 = _e6520;
                    local_158 = _e6522;
                    if (_e6524 < (_e6516 + (_e6515 >> bitcast<u32>(16i)))) {
                        let _e6527 = (_e6524 / 3u);
                        let _e6534 = global_22.member[(_e6527 >> bitcast<u32>(2i))][(_e6527 & 3u)];
                        let _e6540 = ((_e6534 >> bitcast<u32>(((_e6524 - (_e6527 * 3u)) * 10u))) & 1023u);
                        let _e6543 = global_17.member[_e6540];
                        let _e6545 = (_e6543.xyz - _e1396);
                        let _e6546 = dot(_e6545, _e6545);
                        let _e6548 = (_e6546 * _e6543.w);
                        let _e6551 = clamp((1f - (_e6548 * _e6548)), 0f, 1f);
                        let _e6554 = (_e6545 * inverseSqrt(max(_e6546, 0.00000001f)));
                        let _e6557 = global_19.member[_e6540];
                        let _e6560 = global_20.member[_e6540];
                        let _e6568 = clamp(((dot(-(_e6554), _e6560.xyz) * _e6557.w) + _e6560.w), 0f, 1f);
                        let _e6575 = (_e6557.xyz * ((((_e6551 * _e6551) * _e6568) * _e6568) / max(_e6546, 0.0001f)));
                        if _e1406 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e6579 = global.member_21[2u];
                                    let _e6580 = u32(_e6579);
                                    if (_e6540 < _e6580) {
                                        let _e6584 = global.member_26[_e6540];
                                        let _e6587 = global.member_15[_e6540];
                                        let _e6596 = (_e6584.z * max((_e6587 * vec4<f32>(_e1396.x, _e1396.y, _e1396.z, 1f)).w, 0f));
                                        let _e6599 = global.member_25[0u];
                                        let _e6605 = global.member_25[1u];
                                        let _e6608 = ((_e1396 + (_e1403 * (_e6596 * _e6599))) + (_e6554 * (_e6596 * _e6605)));
                                        let _e6613 = (_e6587 * vec4<f32>(_e6608.x, _e6608.y, _e6608.z, 1f));
                                        if (_e6613.w <= 0f) {
                                            phi_24756_ = 1f;
                                            break;
                                        }
                                        let _e6618 = (_e6613.xyz / vec3(_e6613.w));
                                        let _e6620 = (_e6618.x < 0f);
                                        phi_18219_ = _e6620;
                                        if !(_e6620) {
                                            phi_18219_ = (_e6618.x > 1f);
                                        }
                                        let _e6624 = phi_18219_;
                                        phi_18226_ = _e6624;
                                        if !(_e6624) {
                                            phi_18226_ = (_e6618.y < 0f);
                                        }
                                        let _e6629 = phi_18226_;
                                        phi_18233_ = _e6629;
                                        if !(_e6629) {
                                            phi_18233_ = (_e6618.y > 1f);
                                        }
                                        let _e6634 = phi_18233_;
                                        phi_18240_ = _e6634;
                                        if !(_e6634) {
                                            phi_18240_ = (_e6618.z > 1f);
                                        }
                                        let _e6639 = phi_18240_;
                                        if _e6639 {
                                            phi_24756_ = 1f;
                                            break;
                                        }
                                        let _e6642 = _e6584.xy;
                                        let _e6644 = global.member_23;
                                        let _e6645 = _e6644.zw;
                                        let _e6648 = global.member_25[3u];
                                        let _e6650 = (_e6642 + (_e6618.xy * _e6645));
                                        let _e6652 = global.member_22;
                                        let _e6653 = _e6652.xy;
                                        let _e6654 = (_e6653 * 0.5f);
                                        let _e6655 = (_e6642 + _e6654);
                                        let _e6657 = ((_e6642 + _e6645) - _e6654);
                                        let _e6662 = vec4<f32>(_e6655.x, _e6655.y, _e6657.x, _e6657.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e6666 = global.member_25[2u];
                                                let _e6667 = i32(_e6666);
                                                if (_e6667 > 0i) {
                                                    let _e6672 = global.member_10[3u];
                                                    let _e6680 = (fract((52.982918f * fract(dot((_e6469 + vec2((5.588238f * _e6672))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_24755_ = vec2<f32>(cos(_e6680), sin(_e6680));
                                                    phi_24753_ = 0f;
                                                    phi_24752_ = 0f;
                                                    phi_24751_ = 0i;
                                                    loop {
                                                        let _e6687 = phi_24755_;
                                                        let _e6689 = phi_24753_;
                                                        let _e6691 = phi_24752_;
                                                        let _e6693 = phi_24751_;
                                                        local_106 = _e6691;
                                                        local_107 = _e6689;
                                                        if (_e6693 < _e6667) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6697 = ((f32(_e6693) + 0.5f) * (1f / f32(_e6667)));
                                                            let _e6701 = (1f - (0.5f * _e6697));
                                                            let _e6706 = clamp((_e6650 + ((_e6687 * sqrt(_e6697)) * (_e6653 * _e6648))), _e6662.xy, _e6662.zw);
                                                            let _e6711 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6706.x, _e6706.y, _e6618.z).xy, _e6618.z);
                                                            phi_24755_ = vec2<f32>(((_e6687.x * -0.7373688f) - (_e6687.y * 0.6754903f)), ((_e6687.x * 0.6754903f) + (_e6687.y * -0.7373688f)));
                                                            phi_24753_ = (_e6689 + _e6701);
                                                            phi_24752_ = (_e6691 + (_e6701 * _e6711));
                                                            phi_24751_ = (_e6693 + 1i);
                                                        }
                                                    }
                                                    let _e6726 = local_106;
                                                    let _e6728 = local_107;
                                                    phi_24754_ = (_e6726 / _e6728);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e6733 = global.member_22[2u];
                                                        let _e6734 = i32(_e6733);
                                                        if (_e6734 <= 0i) {
                                                            let _e6738 = clamp(_e6650, _e6662.xy, _e6662.zw);
                                                            let _e6743 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6738.x, _e6738.y, _e6618.z).xy, _e6618.z);
                                                            phi_24750_ = _e6743;
                                                            break;
                                                        }
                                                        let _e6745 = ((_e6650 / _e6653) + vec2<f32>(0.5f, 0.5f));
                                                        let _e6746 = floor(_e6745);
                                                        let _e6747 = (_e6745 - _e6746);
                                                        let _e6749 = (_e6734 == 1i);
                                                        if _e6749 {
                                                            let _e6750 = (_e6747 * 2f);
                                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e6750);
                                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e6750);
                                                            let _e6756 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e6747) / _e6756) - vec2<f32>(1f, 1f));
                                                            let _e6760 = local_23[1i];
                                                            local_24[1i] = ((_e6747 / _e6760) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e6764 = (_e6747 * 3f);
                                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e6764);
                                                            local_23[1i] = vec2<f32>(7f, 7f);
                                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e6764);
                                                            let _e6772 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e6747 * 2f)) / _e6772) - vec2<f32>(2f, 2f));
                                                            let _e6777 = local_23[1i];
                                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e6747) / _e6777);
                                                            let _e6780 = local_23[2i];
                                                            local_24[2i] = ((_e6747 / _e6780) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e6785 = select(3i, 2i, _e6749);
                                                        phi_24743_ = 0f;
                                                        phi_24740_ = 0i;
                                                        loop {
                                                            let _e6787 = phi_24743_;
                                                            let _e6789 = phi_24740_;
                                                            local_108 = _e6787;
                                                            if (_e6789 < _e6785) {
                                                                phi_24749_ = _e6787;
                                                                phi_24746_ = 0i;
                                                                loop {
                                                                    let _e6792 = phi_24749_;
                                                                    let _e6794 = phi_24746_;
                                                                    local_148 = _e6792;
                                                                    if (_e6794 < _e6785) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e6798 = local_24[_e6794][0u];
                                                                        let _e6801 = local_24[_e6789][1u];
                                                                        let _e6807 = clamp((_e6653 * ((_e6746 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6798, _e6801))), _e6662.xy, _e6662.zw);
                                                                        let _e6810 = local_23[_e6794][0u];
                                                                        let _e6813 = local_23[_e6789][1u];
                                                                        let _e6819 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6807.x, _e6807.y, _e6618.z).xy, _e6618.z);
                                                                        phi_24749_ = (_e6792 + ((_e6810 * _e6813) * _e6819));
                                                                        phi_24746_ = (_e6794 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9235 = local_148;
                                                                phi_24743_ = _e9235;
                                                                phi_24740_ = (_e6789 + 1i);
                                                            }
                                                        }
                                                        let _e6825 = local_108;
                                                        phi_24750_ = (_e6825 * select(0.0069444445f, 0.0625f, _e6749));
                                                        break;
                                                    }
                                                }
                                                let _e6828 = phi_24750_;
                                                phi_24754_ = _e6828;
                                                break;
                                            }
                                        }
                                        let _e6830 = phi_24754_;
                                        phi_24756_ = _e6830;
                                        break;
                                    }
                                    let _e6831 = (_e6540 - _e6580);
                                    let _e6834 = global.member_21[3u];
                                    if (_e6831 >= u32(_e6834)) {
                                        phi_24756_ = 1f;
                                        break;
                                    }
                                    let _e6839 = global.member_27[_e6831];
                                    let _e6842 = global.member_28[_e6831];
                                    let _e6844 = _e6839.xyz;
                                    let _e6847 = (_e6839.w * length((_e1396 - _e6844)));
                                    let _e6850 = global.member_25[0u];
                                    let _e6856 = global.member_25[1u];
                                    let _e6860 = (((_e1396 + (_e1403 * (_e6847 * _e6850))) + (_e6554 * (_e6847 * _e6856))) - _e6844);
                                    let _e6861 = abs(_e6860);
                                    let _e6864 = (_e6861.x >= _e6861.y);
                                    phi_18312_ = _e6864;
                                    if _e6864 {
                                        phi_18312_ = (_e6861.x >= _e6861.z);
                                    }
                                    let _e6868 = phi_18312_;
                                    if _e6868 {
                                        phi_24722_ = select(1i, 0i, (_e6860.x > 0f));
                                        phi_24720_ = _e6861.x;
                                    } else {
                                        let _e6873 = (_e6861.y >= _e6861.z);
                                        if _e6873 {
                                            phi_24723_ = select(3i, 2i, (_e6860.y > 0f));
                                        } else {
                                            phi_24723_ = select(5i, 4i, (_e6860.z > 0f));
                                        }
                                        let _e6881 = phi_24723_;
                                        phi_24722_ = _e6881;
                                        phi_24720_ = select(_e6861.z, _e6861.y, _e6873);
                                    }
                                    let _e6884 = phi_24722_;
                                    let _e6886 = phi_24720_;
                                    if (_e6886 <= 0f) {
                                        phi_24756_ = 1f;
                                        break;
                                    }
                                    local_25 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e6889 = local_25[_e6884];
                                    local_26 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e6892 = local_26[_e6884];
                                    let _e6897 = global.member_24[2u];
                                    let _e6900 = (vec2<f32>(dot(_e6860, _e6889), dot(_e6860, _e6892)) / vec2((_e6886 * _e6897)));
                                    let _e6904 = (_e6842.z + (_e6842.w / _e6886));
                                    if (_e6904 > 1f) {
                                        phi_24756_ = 1f;
                                        break;
                                    }
                                    let _e6919 = global.member_24;
                                    let _e6920 = _e6919.xy;
                                    let _e6922 = (_e6842.xy + (vec2<f32>(f32((_e6884 - (i32(floor((f32(_e6884) / f32(3i)))) * 3i))), f32((_e6884 / 3i))) * _e6920));
                                    let _e6932 = global.member_25[3u];
                                    let _e6934 = (_e6922 + (vec2<f32>((0.5f + (0.5f * _e6900.x)), (0.5f - (0.5f * _e6900.y))) * _e6920));
                                    let _e6936 = global.member_22;
                                    let _e6937 = _e6936.xy;
                                    let _e6938 = (_e6937 * 0.5f);
                                    let _e6939 = (_e6922 + _e6938);
                                    let _e6941 = ((_e6922 + _e6920) - _e6938);
                                    let _e6946 = vec4<f32>(_e6939.x, _e6939.y, _e6941.x, _e6941.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6950 = global.member_25[2u];
                                            let _e6951 = i32(_e6950);
                                            if (_e6951 > 0i) {
                                                let _e6956 = global.member_10[3u];
                                                let _e6964 = (fract((52.982918f * fract(dot((_e6469 + vec2((5.588238f * _e6956))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_24739_ = vec2<f32>(cos(_e6964), sin(_e6964));
                                                phi_24737_ = 0f;
                                                phi_24736_ = 0f;
                                                phi_24735_ = 0i;
                                                loop {
                                                    let _e6971 = phi_24739_;
                                                    let _e6973 = phi_24737_;
                                                    let _e6975 = phi_24736_;
                                                    let _e6977 = phi_24735_;
                                                    local_109 = _e6975;
                                                    local_110 = _e6973;
                                                    if (_e6977 < _e6951) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6981 = ((f32(_e6977) + 0.5f) * (1f / f32(_e6951)));
                                                        let _e6985 = (1f - (0.5f * _e6981));
                                                        let _e6990 = clamp((_e6934 + ((_e6971 * sqrt(_e6981)) * (_e6937 * _e6932))), _e6946.xy, _e6946.zw);
                                                        let _e6995 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6990.x, _e6990.y, _e6904).xy, _e6904);
                                                        phi_24739_ = vec2<f32>(((_e6971.x * -0.7373688f) - (_e6971.y * 0.6754903f)), ((_e6971.x * 0.6754903f) + (_e6971.y * -0.7373688f)));
                                                        phi_24737_ = (_e6973 + _e6985);
                                                        phi_24736_ = (_e6975 + (_e6985 * _e6995));
                                                        phi_24735_ = (_e6977 + 1i);
                                                    }
                                                }
                                                let _e7010 = local_109;
                                                let _e7012 = local_110;
                                                phi_24738_ = (_e7010 / _e7012);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7017 = global.member_22[2u];
                                                    let _e7018 = i32(_e7017);
                                                    if (_e7018 <= 0i) {
                                                        let _e7022 = clamp(_e6934, _e6946.xy, _e6946.zw);
                                                        let _e7027 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7022.x, _e7022.y, _e6904).xy, _e6904);
                                                        phi_24734_ = _e7027;
                                                        break;
                                                    }
                                                    let _e7029 = ((_e6934 / _e6937) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7030 = floor(_e7029);
                                                    let _e7031 = (_e7029 - _e7030);
                                                    let _e7033 = (_e7018 == 1i);
                                                    if _e7033 {
                                                        let _e7034 = (_e7031 * 2f);
                                                        local_21[0i] = (vec2<f32>(3f, 3f) - _e7034);
                                                        local_21[1i] = (vec2<f32>(1f, 1f) + _e7034);
                                                        let _e7040 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(2f, 2f) - _e7031) / _e7040) - vec2<f32>(1f, 1f));
                                                        let _e7044 = local_21[1i];
                                                        local_22[1i] = ((_e7031 / _e7044) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7048 = (_e7031 * 3f);
                                                        local_21[0i] = (vec2<f32>(4f, 4f) - _e7048);
                                                        local_21[1i] = vec2<f32>(7f, 7f);
                                                        local_21[2i] = (vec2<f32>(1f, 1f) + _e7048);
                                                        let _e7056 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(3f, 3f) - (_e7031 * 2f)) / _e7056) - vec2<f32>(2f, 2f));
                                                        let _e7061 = local_21[1i];
                                                        local_22[1i] = ((vec2<f32>(3f, 3f) + _e7031) / _e7061);
                                                        let _e7064 = local_21[2i];
                                                        local_22[2i] = ((_e7031 / _e7064) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7069 = select(3i, 2i, _e7033);
                                                    phi_24727_ = 0f;
                                                    phi_24724_ = 0i;
                                                    loop {
                                                        let _e7071 = phi_24727_;
                                                        let _e7073 = phi_24724_;
                                                        local_111 = _e7071;
                                                        if (_e7073 < _e7069) {
                                                            phi_24733_ = _e7071;
                                                            phi_24730_ = 0i;
                                                            loop {
                                                                let _e7076 = phi_24733_;
                                                                let _e7078 = phi_24730_;
                                                                local_149 = _e7076;
                                                                if (_e7078 < _e7069) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7082 = local_22[_e7078][0u];
                                                                    let _e7085 = local_22[_e7073][1u];
                                                                    let _e7091 = clamp((_e6937 * ((_e7030 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7082, _e7085))), _e6946.xy, _e6946.zw);
                                                                    let _e7094 = local_21[_e7078][0u];
                                                                    let _e7097 = local_21[_e7073][1u];
                                                                    let _e7103 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7091.x, _e7091.y, _e6904).xy, _e6904);
                                                                    phi_24733_ = (_e7076 + ((_e7094 * _e7097) * _e7103));
                                                                    phi_24730_ = (_e7078 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9254 = local_149;
                                                            phi_24727_ = _e9254;
                                                            phi_24724_ = (_e7073 + 1i);
                                                        }
                                                    }
                                                    let _e7109 = local_111;
                                                    phi_24734_ = (_e7109 * select(0.0069444445f, 0.0625f, _e7033));
                                                    break;
                                                }
                                            }
                                            let _e7112 = phi_24734_;
                                            phi_24738_ = _e7112;
                                            break;
                                        }
                                    }
                                    let _e7114 = phi_24738_;
                                    phi_24756_ = _e7114;
                                    break;
                                }
                            }
                            let _e7116 = phi_24756_;
                            phi_24757_ = _e7116;
                        } else {
                            phi_24757_ = 1f;
                        }
                        let _e7118 = phi_24757_;
                        let _e7120 = dot(_e5552, _e6554);
                        let _e7122 = vec3<f32>(dot(_e5545, _e6554), _e7120, dot(_e5559, _e6554));
                        if _e5496 {
                            let _e7123 = clamp(_e7122, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e7127 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e7123 * _e7123)), vec3<f32>(0f, 0f, 0f)));
                            phi_24759_ = vec3<f32>(0f, 0f, 0f);
                            phi_24758_ = 0i;
                            loop {
                                let _e7129 = phi_24759_;
                                let _e7131 = phi_24758_;
                                local_112 = _e7129;
                                if (_e7131 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7136 = local_3[_e7131];
                                    let _e7139 = local_2[_e7131];
                                    let _e7143 = local_3[_e7131];
                                    let _e7145 = local_2[_e7131];
                                    let _e7153 = local_1[_e7131];
                                    let _e7156 = local[_e7131];
                                    let _e7160 = local_1[_e7131];
                                    let _e7162 = local[_e7131];
                                    phi_24759_ = (_e7129 + ((((max(_e7123, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e7123 * _e7136) - (_e7127 * _e7139)), vec3<f32>(0f, 0f, 0f)) + max(((_e7123 * _e7143) + (_e7127 * _e7145)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e7123 * _e7153) - (_e7127 * _e7156)), vec3<f32>(0f, 0f, 0f)) + max(((_e7123 * _e7160) + (_e7127 * _e7162)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e7131 == 0i))));
                                    phi_24758_ = (_e7131 + 1i);
                                }
                            }
                            let _e7176 = local_112;
                            phi_24760_ = mix(max(_e7122, vec3<f32>(0f, 0f, 0f)), _e7176, _e5484);
                        } else {
                            phi_24760_ = vec3(max(_e7120, 0f));
                        }
                        let _e7181 = phi_24760_;
                        let _e7184 = (_e6522 + ((_e7181 * _e6575) * _e7118));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7187 = normalize((_e6554 + _e1398));
                                let _e7189 = clamp(dot(_e5473, _e6554), 0f, 1f);
                                if (_e7189 <= 0f) {
                                    phi_24808_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e7192 = clamp(dot(_e5473, _e7187), 0f, 1f);
                                let _e7202 = global_23.member_2[0u];
                                let _e7204 = clamp((_e3104 * _e7202), 0.045f, 1f);
                                let _e7205 = (_e7204 * _e7204);
                                let _e7206 = (_e7205 * _e7205);
                                let _e7207 = (_e7192 * _e7192);
                                let _e7210 = ((_e7207 * (_e7206 - 1f)) + 1f);
                                let _e7214 = (_e5475 * _e5475);
                                let _e7215 = (1f - _e7206);
                                let _e7220 = (_e7189 * _e7189);
                                let _e7228 = ((_e7206 / ((3.1415927f * _e7210) * _e7210)) * (0.5f / max(((_e7189 * sqrt(((_e7214 * _e7215) + _e7206))) + (_e5475 * sqrt(((_e7220 * _e7215) + _e7206)))), 0.00001f)));
                                let _e7231 = global_23.member_2[3u];
                                phi_24807_ = _e7228;
                                if (_e7231 > 0.5f) {
                                    let _e7235 = global_23.member_2[1u];
                                    let _e7237 = clamp((_e3104 * _e7235), 0.045f, 1f);
                                    let _e7238 = (_e7237 * _e7237);
                                    let _e7239 = (_e7238 * _e7238);
                                    let _e7242 = ((_e7207 * (_e7239 - 1f)) + 1f);
                                    let _e7246 = (1f - _e7239);
                                    let _e7261 = global_23.member_2[2u];
                                    phi_24807_ = mix(_e7228, ((_e7239 / ((3.1415927f * _e7242) * _e7242)) * (0.5f / max(((_e7189 * sqrt(((_e7214 * _e7246) + _e7239))) + (_e5475 * sqrt(((_e7220 * _e7246) + _e7239)))), 0.00001f))), _e7261);
                                }
                                let _e7264 = phi_24807_;
                                phi_24808_ = ((_e5479 + ((vec3<f32>(1f, 1f, 1f) - _e5479) * pow((1f - clamp(dot(_e1398, _e7187), 0f, 1f)), 5f))) * ((_e7264 * 3.1415927f) * _e7189));
                                break;
                            }
                        }
                        let _e7269 = phi_24808_;
                        local_146 = (_e6520 + ((_e7269 * _e6575) * _e7118));
                        phi_15169_ = _e5502;
                        if _e5502 {
                            phi_15169_ = (dot(_e1403, _e6554) < 0.1f);
                        }
                        let _e7276 = phi_15169_;
                        phi_25799_ = _e7184;
                        if _e7276 {
                            if _e1406 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7280 = global.member_21[2u];
                                        let _e7283 = global.member_21[3u];
                                        if (_e6540 >= u32((_e7280 + _e7283))) {
                                            let _e7290 = global_23.member_1[1u];
                                            let _e7293 = ((1200f / _e5513) / (0.6f + (6f * _e7290)));
                                            let _e7295 = (-(_e7293) * _e7293);
                                            phi_24951_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7295 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7295 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7295 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7295 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7295 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7295 * 0.13495277f))));
                                            break;
                                        }
                                        let _e7320 = (_e1396 - (_e1403 * 0.004f));
                                        let _e7322 = (_e7320 + (_e6554 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7324 = u32(_e7280);
                                                let _e7325 = (_e6540 < _e7324);
                                                local_119 = _e7325;
                                                local_123 = _e7324;
                                                if _e7325 {
                                                    let _e7328 = global.member_26[_e6540];
                                                    let _e7331 = global.member_15[_e6540];
                                                    let _e7340 = (_e7328.z * max((_e7331 * vec4<f32>(_e7322.x, _e7322.y, _e7322.z, 1f)).w, 0f));
                                                    let _e7343 = global.member_25[0u];
                                                    let _e7349 = global.member_25[1u];
                                                    let _e7352 = ((_e7322 + (_e1403 * (_e7340 * _e7343))) + (_e6554 * (_e7340 * _e7349)));
                                                    let _e7357 = (_e7331 * vec4<f32>(_e7352.x, _e7352.y, _e7352.z, 1f));
                                                    if (_e7357.w <= 0f) {
                                                        phi_24870_ = 1f;
                                                        break;
                                                    }
                                                    let _e7362 = (_e7357.xyz / vec3(_e7357.w));
                                                    let _e7364 = (_e7362.x < 0f);
                                                    phi_19686_ = _e7364;
                                                    if !(_e7364) {
                                                        phi_19686_ = (_e7362.x > 1f);
                                                    }
                                                    let _e7368 = phi_19686_;
                                                    phi_19693_ = _e7368;
                                                    if !(_e7368) {
                                                        phi_19693_ = (_e7362.y < 0f);
                                                    }
                                                    let _e7373 = phi_19693_;
                                                    phi_19700_ = _e7373;
                                                    if !(_e7373) {
                                                        phi_19700_ = (_e7362.y > 1f);
                                                    }
                                                    let _e7378 = phi_19700_;
                                                    phi_19707_ = _e7378;
                                                    if !(_e7378) {
                                                        phi_19707_ = (_e7362.z > 1f);
                                                    }
                                                    let _e7383 = phi_19707_;
                                                    if _e7383 {
                                                        phi_24870_ = 1f;
                                                        break;
                                                    }
                                                    let _e7386 = _e7328.xy;
                                                    let _e7388 = global.member_23;
                                                    let _e7389 = _e7388.zw;
                                                    let _e7392 = global.member_25[3u];
                                                    let _e7394 = (_e7386 + (_e7362.xy * _e7389));
                                                    let _e7396 = global.member_22;
                                                    let _e7397 = _e7396.xy;
                                                    let _e7398 = (_e7397 * 0.5f);
                                                    let _e7399 = (_e7386 + _e7398);
                                                    let _e7401 = ((_e7386 + _e7389) - _e7398);
                                                    let _e7406 = vec4<f32>(_e7399.x, _e7399.y, _e7401.x, _e7401.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e7410 = global.member_25[2u];
                                                            let _e7411 = i32(_e7410);
                                                            if (_e7411 > 0i) {
                                                                let _e7416 = global.member_10[3u];
                                                                let _e7424 = (fract((52.982918f * fract(dot((_e6469 + vec2((5.588238f * _e7416))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_24869_ = vec2<f32>(cos(_e7424), sin(_e7424));
                                                                phi_24867_ = 0f;
                                                                phi_24866_ = 0f;
                                                                phi_24865_ = 0i;
                                                                loop {
                                                                    let _e7431 = phi_24869_;
                                                                    let _e7433 = phi_24867_;
                                                                    let _e7435 = phi_24866_;
                                                                    let _e7437 = phi_24865_;
                                                                    local_113 = _e7435;
                                                                    local_114 = _e7433;
                                                                    if (_e7437 < _e7411) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e7441 = ((f32(_e7437) + 0.5f) * (1f / f32(_e7411)));
                                                                        let _e7445 = (1f - (0.5f * _e7441));
                                                                        let _e7450 = clamp((_e7394 + ((_e7431 * sqrt(_e7441)) * (_e7397 * _e7392))), _e7406.xy, _e7406.zw);
                                                                        let _e7455 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7450.x, _e7450.y, _e7362.z).xy, _e7362.z);
                                                                        phi_24869_ = vec2<f32>(((_e7431.x * -0.7373688f) - (_e7431.y * 0.6754903f)), ((_e7431.x * 0.6754903f) + (_e7431.y * -0.7373688f)));
                                                                        phi_24867_ = (_e7433 + _e7445);
                                                                        phi_24866_ = (_e7435 + (_e7445 * _e7455));
                                                                        phi_24865_ = (_e7437 + 1i);
                                                                    }
                                                                }
                                                                let _e7470 = local_113;
                                                                let _e7472 = local_114;
                                                                phi_24868_ = (_e7470 / _e7472);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e7477 = global.member_22[2u];
                                                                    let _e7478 = i32(_e7477);
                                                                    if (_e7478 <= 0i) {
                                                                        let _e7482 = clamp(_e7394, _e7406.xy, _e7406.zw);
                                                                        let _e7487 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7482.x, _e7482.y, _e7362.z).xy, _e7362.z);
                                                                        phi_24864_ = _e7487;
                                                                        break;
                                                                    }
                                                                    let _e7489 = ((_e7394 / _e7397) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e7490 = floor(_e7489);
                                                                    let _e7491 = (_e7489 - _e7490);
                                                                    let _e7493 = (_e7478 == 1i);
                                                                    if _e7493 {
                                                                        let _e7494 = (_e7491 * 2f);
                                                                        local_15[0i] = (vec2<f32>(3f, 3f) - _e7494);
                                                                        local_15[1i] = (vec2<f32>(1f, 1f) + _e7494);
                                                                        let _e7500 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(2f, 2f) - _e7491) / _e7500) - vec2<f32>(1f, 1f));
                                                                        let _e7504 = local_15[1i];
                                                                        local_16[1i] = ((_e7491 / _e7504) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e7508 = (_e7491 * 3f);
                                                                        local_15[0i] = (vec2<f32>(4f, 4f) - _e7508);
                                                                        local_15[1i] = vec2<f32>(7f, 7f);
                                                                        local_15[2i] = (vec2<f32>(1f, 1f) + _e7508);
                                                                        let _e7516 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(3f, 3f) - (_e7491 * 2f)) / _e7516) - vec2<f32>(2f, 2f));
                                                                        let _e7521 = local_15[1i];
                                                                        local_16[1i] = ((vec2<f32>(3f, 3f) + _e7491) / _e7521);
                                                                        let _e7524 = local_15[2i];
                                                                        local_16[2i] = ((_e7491 / _e7524) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e7529 = select(3i, 2i, _e7493);
                                                                    phi_24857_ = 0f;
                                                                    phi_24854_ = 0i;
                                                                    loop {
                                                                        let _e7531 = phi_24857_;
                                                                        let _e7533 = phi_24854_;
                                                                        local_115 = _e7531;
                                                                        if (_e7533 < _e7529) {
                                                                            phi_24863_ = _e7531;
                                                                            phi_24860_ = 0i;
                                                                            loop {
                                                                                let _e7536 = phi_24863_;
                                                                                let _e7538 = phi_24860_;
                                                                                local_150 = _e7536;
                                                                                if (_e7538 < _e7529) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e7542 = local_16[_e7538][0u];
                                                                                    let _e7545 = local_16[_e7533][1u];
                                                                                    let _e7551 = clamp((_e7397 * ((_e7490 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7542, _e7545))), _e7406.xy, _e7406.zw);
                                                                                    let _e7554 = local_15[_e7538][0u];
                                                                                    let _e7557 = local_15[_e7533][1u];
                                                                                    let _e7563 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7551.x, _e7551.y, _e7362.z).xy, _e7362.z);
                                                                                    phi_24863_ = (_e7536 + ((_e7554 * _e7557) * _e7563));
                                                                                    phi_24860_ = (_e7538 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9282 = local_150;
                                                                            phi_24857_ = _e9282;
                                                                            phi_24854_ = (_e7533 + 1i);
                                                                        }
                                                                    }
                                                                    let _e7569 = local_115;
                                                                    phi_24864_ = (_e7569 * select(0.0069444445f, 0.0625f, _e7493));
                                                                    break;
                                                                }
                                                            }
                                                            let _e7572 = phi_24864_;
                                                            phi_24868_ = _e7572;
                                                            break;
                                                        }
                                                    }
                                                    let _e7574 = phi_24868_;
                                                    phi_24870_ = _e7574;
                                                    break;
                                                }
                                                let _e7575 = (_e6540 - _e7324);
                                                if (_e7575 >= u32(_e7283)) {
                                                    phi_24870_ = 1f;
                                                    break;
                                                }
                                                let _e7580 = global.member_27[_e7575];
                                                let _e7583 = global.member_28[_e7575];
                                                let _e7585 = _e7580.xyz;
                                                let _e7588 = (_e7580.w * length((_e7322 - _e7585)));
                                                let _e7591 = global.member_25[0u];
                                                let _e7597 = global.member_25[1u];
                                                let _e7601 = (((_e7322 + (_e1403 * (_e7588 * _e7591))) + (_e6554 * (_e7588 * _e7597))) - _e7585);
                                                let _e7602 = abs(_e7601);
                                                let _e7605 = (_e7602.x >= _e7602.y);
                                                phi_19779_ = _e7605;
                                                if _e7605 {
                                                    phi_19779_ = (_e7602.x >= _e7602.z);
                                                }
                                                let _e7609 = phi_19779_;
                                                if _e7609 {
                                                    phi_24836_ = select(1i, 0i, (_e7601.x > 0f));
                                                    phi_24834_ = _e7602.x;
                                                } else {
                                                    let _e7614 = (_e7602.y >= _e7602.z);
                                                    if _e7614 {
                                                        phi_24837_ = select(3i, 2i, (_e7601.y > 0f));
                                                    } else {
                                                        phi_24837_ = select(5i, 4i, (_e7601.z > 0f));
                                                    }
                                                    let _e7622 = phi_24837_;
                                                    phi_24836_ = _e7622;
                                                    phi_24834_ = select(_e7602.z, _e7602.y, _e7614);
                                                }
                                                let _e7625 = phi_24836_;
                                                let _e7627 = phi_24834_;
                                                if (_e7627 <= 0f) {
                                                    phi_24870_ = 1f;
                                                    break;
                                                }
                                                local_17 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e7630 = local_17[_e7625];
                                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e7633 = local_18[_e7625];
                                                let _e7638 = global.member_24[2u];
                                                let _e7641 = (vec2<f32>(dot(_e7601, _e7630), dot(_e7601, _e7633)) / vec2((_e7627 * _e7638)));
                                                let _e7645 = (_e7583.z + (_e7583.w / _e7627));
                                                if (_e7645 > 1f) {
                                                    phi_24870_ = 1f;
                                                    break;
                                                }
                                                let _e7660 = global.member_24;
                                                let _e7661 = _e7660.xy;
                                                let _e7663 = (_e7583.xy + (vec2<f32>(f32((_e7625 - (i32(floor((f32(_e7625) / f32(3i)))) * 3i))), f32((_e7625 / 3i))) * _e7661));
                                                let _e7673 = global.member_25[3u];
                                                let _e7675 = (_e7663 + (vec2<f32>((0.5f + (0.5f * _e7641.x)), (0.5f - (0.5f * _e7641.y))) * _e7661));
                                                let _e7677 = global.member_22;
                                                let _e7678 = _e7677.xy;
                                                let _e7679 = (_e7678 * 0.5f);
                                                let _e7680 = (_e7663 + _e7679);
                                                let _e7682 = ((_e7663 + _e7661) - _e7679);
                                                let _e7687 = vec4<f32>(_e7680.x, _e7680.y, _e7682.x, _e7682.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7691 = global.member_25[2u];
                                                        let _e7692 = i32(_e7691);
                                                        if (_e7692 > 0i) {
                                                            let _e7697 = global.member_10[3u];
                                                            let _e7705 = (fract((52.982918f * fract(dot((_e6469 + vec2((5.588238f * _e7697))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_24853_ = vec2<f32>(cos(_e7705), sin(_e7705));
                                                            phi_24851_ = 0f;
                                                            phi_24850_ = 0f;
                                                            phi_24849_ = 0i;
                                                            loop {
                                                                let _e7712 = phi_24853_;
                                                                let _e7714 = phi_24851_;
                                                                let _e7716 = phi_24850_;
                                                                let _e7718 = phi_24849_;
                                                                local_116 = _e7716;
                                                                local_117 = _e7714;
                                                                if (_e7718 < _e7692) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7722 = ((f32(_e7718) + 0.5f) * (1f / f32(_e7692)));
                                                                    let _e7726 = (1f - (0.5f * _e7722));
                                                                    let _e7731 = clamp((_e7675 + ((_e7712 * sqrt(_e7722)) * (_e7678 * _e7673))), _e7687.xy, _e7687.zw);
                                                                    let _e7736 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7731.x, _e7731.y, _e7645).xy, _e7645);
                                                                    phi_24853_ = vec2<f32>(((_e7712.x * -0.7373688f) - (_e7712.y * 0.6754903f)), ((_e7712.x * 0.6754903f) + (_e7712.y * -0.7373688f)));
                                                                    phi_24851_ = (_e7714 + _e7726);
                                                                    phi_24850_ = (_e7716 + (_e7726 * _e7736));
                                                                    phi_24849_ = (_e7718 + 1i);
                                                                }
                                                            }
                                                            let _e7751 = local_116;
                                                            let _e7753 = local_117;
                                                            phi_24852_ = (_e7751 / _e7753);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e7758 = global.member_22[2u];
                                                                let _e7759 = i32(_e7758);
                                                                if (_e7759 <= 0i) {
                                                                    let _e7763 = clamp(_e7675, _e7687.xy, _e7687.zw);
                                                                    let _e7768 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7763.x, _e7763.y, _e7645).xy, _e7645);
                                                                    phi_24848_ = _e7768;
                                                                    break;
                                                                }
                                                                let _e7770 = ((_e7675 / _e7678) + vec2<f32>(0.5f, 0.5f));
                                                                let _e7771 = floor(_e7770);
                                                                let _e7772 = (_e7770 - _e7771);
                                                                let _e7774 = (_e7759 == 1i);
                                                                if _e7774 {
                                                                    let _e7775 = (_e7772 * 2f);
                                                                    local_13[0i] = (vec2<f32>(3f, 3f) - _e7775);
                                                                    local_13[1i] = (vec2<f32>(1f, 1f) + _e7775);
                                                                    let _e7781 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(2f, 2f) - _e7772) / _e7781) - vec2<f32>(1f, 1f));
                                                                    let _e7785 = local_13[1i];
                                                                    local_14[1i] = ((_e7772 / _e7785) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e7789 = (_e7772 * 3f);
                                                                    local_13[0i] = (vec2<f32>(4f, 4f) - _e7789);
                                                                    local_13[1i] = vec2<f32>(7f, 7f);
                                                                    local_13[2i] = (vec2<f32>(1f, 1f) + _e7789);
                                                                    let _e7797 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(3f, 3f) - (_e7772 * 2f)) / _e7797) - vec2<f32>(2f, 2f));
                                                                    let _e7802 = local_13[1i];
                                                                    local_14[1i] = ((vec2<f32>(3f, 3f) + _e7772) / _e7802);
                                                                    let _e7805 = local_13[2i];
                                                                    local_14[2i] = ((_e7772 / _e7805) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e7810 = select(3i, 2i, _e7774);
                                                                phi_24841_ = 0f;
                                                                phi_24838_ = 0i;
                                                                loop {
                                                                    let _e7812 = phi_24841_;
                                                                    let _e7814 = phi_24838_;
                                                                    local_118 = _e7812;
                                                                    if (_e7814 < _e7810) {
                                                                        phi_24847_ = _e7812;
                                                                        phi_24844_ = 0i;
                                                                        loop {
                                                                            let _e7817 = phi_24847_;
                                                                            let _e7819 = phi_24844_;
                                                                            local_151 = _e7817;
                                                                            if (_e7819 < _e7810) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e7823 = local_14[_e7819][0u];
                                                                                let _e7826 = local_14[_e7814][1u];
                                                                                let _e7832 = clamp((_e7678 * ((_e7771 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7823, _e7826))), _e7687.xy, _e7687.zw);
                                                                                let _e7835 = local_13[_e7819][0u];
                                                                                let _e7838 = local_13[_e7814][1u];
                                                                                let _e7844 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7832.x, _e7832.y, _e7645).xy, _e7645);
                                                                                phi_24847_ = (_e7817 + ((_e7835 * _e7838) * _e7844));
                                                                                phi_24844_ = (_e7819 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9301 = local_151;
                                                                        phi_24841_ = _e9301;
                                                                        phi_24838_ = (_e7814 + 1i);
                                                                    }
                                                                }
                                                                let _e7850 = local_118;
                                                                phi_24848_ = (_e7850 * select(0.0069444445f, 0.0625f, _e7774));
                                                                break;
                                                            }
                                                        }
                                                        let _e7853 = phi_24848_;
                                                        phi_24852_ = _e7853;
                                                        break;
                                                    }
                                                }
                                                let _e7855 = phi_24852_;
                                                phi_24870_ = _e7855;
                                                break;
                                            }
                                        }
                                        let _e7857 = phi_24870_;
                                        if (_e7857 <= 0f) {
                                            phi_24951_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_24873_ = vec3<f32>(1f, 1f, 1f);
                                        phi_24872_ = vec3<f32>(0f, 0f, 0f);
                                        phi_24871_ = 0i;
                                        loop {
                                            let _e7860 = phi_24873_;
                                            let _e7862 = phi_24872_;
                                            let _e7864 = phi_24871_;
                                            local_156 = _e7862;
                                            if (_e7864 < 4i) {
                                                local_19 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e7867 = local_19[_e7864];
                                                let _e7871 = global_23.member_1[1u];
                                                let _e7874 = ((_e7867 * 1000f) / (0.6f + (6f * _e7871)));
                                                let _e7876 = (-(_e7874) * _e7874);
                                                let _e7899 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7876 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7876 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7876 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7876 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7876 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7876 * 0.13495277f))));
                                                local_20 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e7902 = local_20[_e7864];
                                                let _e7904 = (_e7320 + (_e6554 * _e7902));
                                                local_152 = _e7899;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7907 = local_119;
                                                        if _e7907 {
                                                            let _e7910 = global.member_26[_e6540];
                                                            let _e7913 = global.member_15[_e6540];
                                                            let _e7922 = (_e7910.z * max((_e7913 * vec4<f32>(_e7904.x, _e7904.y, _e7904.z, 1f)).w, 0f));
                                                            let _e7925 = global.member_25[0u];
                                                            let _e7931 = global.member_25[1u];
                                                            let _e7934 = ((_e7904 + (_e1403 * (_e7922 * _e7925))) + (_e6554 * (_e7922 * _e7931)));
                                                            let _e7939 = (_e7913 * vec4<f32>(_e7934.x, _e7934.y, _e7934.z, 1f));
                                                            if (_e7939.w <= 0f) {
                                                                phi_24910_ = 1f;
                                                                break;
                                                            }
                                                            let _e7944 = (_e7939.xyz / vec3(_e7939.w));
                                                            let _e7946 = (_e7944.x < 0f);
                                                            phi_20749_ = _e7946;
                                                            if !(_e7946) {
                                                                phi_20749_ = (_e7944.x > 1f);
                                                            }
                                                            let _e7950 = phi_20749_;
                                                            phi_20756_ = _e7950;
                                                            if !(_e7950) {
                                                                phi_20756_ = (_e7944.y < 0f);
                                                            }
                                                            let _e7955 = phi_20756_;
                                                            phi_20763_ = _e7955;
                                                            if !(_e7955) {
                                                                phi_20763_ = (_e7944.y > 1f);
                                                            }
                                                            let _e7960 = phi_20763_;
                                                            phi_20770_ = _e7960;
                                                            if !(_e7960) {
                                                                phi_20770_ = (_e7944.z > 1f);
                                                            }
                                                            let _e7965 = phi_20770_;
                                                            if _e7965 {
                                                                phi_24910_ = 1f;
                                                                break;
                                                            }
                                                            let _e7968 = _e7910.xy;
                                                            let _e7970 = global.member_23;
                                                            let _e7971 = _e7970.zw;
                                                            let _e7974 = global.member_25[3u];
                                                            let _e7976 = (_e7968 + (_e7944.xy * _e7971));
                                                            let _e7978 = global.member_22;
                                                            let _e7979 = _e7978.xy;
                                                            let _e7980 = (_e7979 * 0.5f);
                                                            let _e7981 = (_e7968 + _e7980);
                                                            let _e7983 = ((_e7968 + _e7971) - _e7980);
                                                            let _e7988 = vec4<f32>(_e7981.x, _e7981.y, _e7983.x, _e7983.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e7992 = global.member_25[2u];
                                                                    let _e7993 = i32(_e7992);
                                                                    if (_e7993 > 0i) {
                                                                        let _e7998 = global.member_10[3u];
                                                                        let _e8006 = (fract((52.982918f * fract(dot((_e6469 + vec2((5.588238f * _e7998))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_24909_ = vec2<f32>(cos(_e8006), sin(_e8006));
                                                                        phi_24907_ = 0f;
                                                                        phi_24906_ = 0f;
                                                                        phi_24905_ = 0i;
                                                                        loop {
                                                                            let _e8013 = phi_24909_;
                                                                            let _e8015 = phi_24907_;
                                                                            let _e8017 = phi_24906_;
                                                                            let _e8019 = phi_24905_;
                                                                            local_120 = _e8017;
                                                                            local_121 = _e8015;
                                                                            if (_e8019 < _e7993) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e8023 = ((f32(_e8019) + 0.5f) * (1f / f32(_e7993)));
                                                                                let _e8027 = (1f - (0.5f * _e8023));
                                                                                let _e8032 = clamp((_e7976 + ((_e8013 * sqrt(_e8023)) * (_e7979 * _e7974))), _e7988.xy, _e7988.zw);
                                                                                let _e8037 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8032.x, _e8032.y, _e7944.z).xy, _e7944.z);
                                                                                phi_24909_ = vec2<f32>(((_e8013.x * -0.7373688f) - (_e8013.y * 0.6754903f)), ((_e8013.x * 0.6754903f) + (_e8013.y * -0.7373688f)));
                                                                                phi_24907_ = (_e8015 + _e8027);
                                                                                phi_24906_ = (_e8017 + (_e8027 * _e8037));
                                                                                phi_24905_ = (_e8019 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8052 = local_120;
                                                                        let _e8054 = local_121;
                                                                        phi_24908_ = (_e8052 / _e8054);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e8059 = global.member_22[2u];
                                                                            let _e8060 = i32(_e8059);
                                                                            if (_e8060 <= 0i) {
                                                                                let _e8064 = clamp(_e7976, _e7988.xy, _e7988.zw);
                                                                                let _e8069 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8064.x, _e8064.y, _e7944.z).xy, _e7944.z);
                                                                                phi_24904_ = _e8069;
                                                                                break;
                                                                            }
                                                                            let _e8071 = ((_e7976 / _e7979) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e8072 = floor(_e8071);
                                                                            let _e8073 = (_e8071 - _e8072);
                                                                            let _e8075 = (_e8060 == 1i);
                                                                            if _e8075 {
                                                                                let _e8076 = (_e8073 * 2f);
                                                                                local_9[0i] = (vec2<f32>(3f, 3f) - _e8076);
                                                                                local_9[1i] = (vec2<f32>(1f, 1f) + _e8076);
                                                                                let _e8082 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(2f, 2f) - _e8073) / _e8082) - vec2<f32>(1f, 1f));
                                                                                let _e8086 = local_9[1i];
                                                                                local_10[1i] = ((_e8073 / _e8086) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e8090 = (_e8073 * 3f);
                                                                                local_9[0i] = (vec2<f32>(4f, 4f) - _e8090);
                                                                                local_9[1i] = vec2<f32>(7f, 7f);
                                                                                local_9[2i] = (vec2<f32>(1f, 1f) + _e8090);
                                                                                let _e8098 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(3f, 3f) - (_e8073 * 2f)) / _e8098) - vec2<f32>(2f, 2f));
                                                                                let _e8103 = local_9[1i];
                                                                                local_10[1i] = ((vec2<f32>(3f, 3f) + _e8073) / _e8103);
                                                                                let _e8106 = local_9[2i];
                                                                                local_10[2i] = ((_e8073 / _e8106) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e8111 = select(3i, 2i, _e8075);
                                                                            phi_24897_ = 0f;
                                                                            phi_24894_ = 0i;
                                                                            loop {
                                                                                let _e8113 = phi_24897_;
                                                                                let _e8115 = phi_24894_;
                                                                                local_122 = _e8113;
                                                                                if (_e8115 < _e8111) {
                                                                                    phi_24903_ = _e8113;
                                                                                    phi_24900_ = 0i;
                                                                                    loop {
                                                                                        let _e8118 = phi_24903_;
                                                                                        let _e8120 = phi_24900_;
                                                                                        local_154 = _e8118;
                                                                                        if (_e8120 < _e8111) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e8124 = local_10[_e8120][0u];
                                                                                            let _e8127 = local_10[_e8115][1u];
                                                                                            let _e8133 = clamp((_e7979 * ((_e8072 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8124, _e8127))), _e7988.xy, _e7988.zw);
                                                                                            let _e8136 = local_9[_e8120][0u];
                                                                                            let _e8139 = local_9[_e8115][1u];
                                                                                            let _e8145 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8133.x, _e8133.y, _e7944.z).xy, _e7944.z);
                                                                                            phi_24903_ = (_e8118 + ((_e8136 * _e8139) * _e8145));
                                                                                            phi_24900_ = (_e8120 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e9329 = local_154;
                                                                                    phi_24897_ = _e9329;
                                                                                    phi_24894_ = (_e8115 + 1i);
                                                                                }
                                                                            }
                                                                            let _e8151 = local_122;
                                                                            phi_24904_ = (_e8151 * select(0.0069444445f, 0.0625f, _e8075));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e8154 = phi_24904_;
                                                                    phi_24908_ = _e8154;
                                                                    break;
                                                                }
                                                            }
                                                            let _e8156 = phi_24908_;
                                                            phi_24910_ = _e8156;
                                                            break;
                                                        }
                                                        let _e8158 = local_123;
                                                        let _e8159 = (_e6540 - _e8158);
                                                        if (_e8159 >= u32(_e7283)) {
                                                            phi_24910_ = 1f;
                                                            break;
                                                        }
                                                        let _e8164 = global.member_27[_e8159];
                                                        let _e8167 = global.member_28[_e8159];
                                                        let _e8169 = _e8164.xyz;
                                                        let _e8172 = (_e8164.w * length((_e7904 - _e8169)));
                                                        let _e8175 = global.member_25[0u];
                                                        let _e8181 = global.member_25[1u];
                                                        let _e8185 = (((_e7904 + (_e1403 * (_e8172 * _e8175))) + (_e6554 * (_e8172 * _e8181))) - _e8169);
                                                        let _e8186 = abs(_e8185);
                                                        let _e8189 = (_e8186.x >= _e8186.y);
                                                        phi_20842_ = _e8189;
                                                        if _e8189 {
                                                            phi_20842_ = (_e8186.x >= _e8186.z);
                                                        }
                                                        let _e8193 = phi_20842_;
                                                        if _e8193 {
                                                            phi_24876_ = select(1i, 0i, (_e8185.x > 0f));
                                                            phi_24874_ = _e8186.x;
                                                        } else {
                                                            let _e8198 = (_e8186.y >= _e8186.z);
                                                            if _e8198 {
                                                                phi_24877_ = select(3i, 2i, (_e8185.y > 0f));
                                                            } else {
                                                                phi_24877_ = select(5i, 4i, (_e8185.z > 0f));
                                                            }
                                                            let _e8206 = phi_24877_;
                                                            phi_24876_ = _e8206;
                                                            phi_24874_ = select(_e8186.z, _e8186.y, _e8198);
                                                        }
                                                        let _e8209 = phi_24876_;
                                                        let _e8211 = phi_24874_;
                                                        if (_e8211 <= 0f) {
                                                            phi_24910_ = 1f;
                                                            break;
                                                        }
                                                        local_11 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e8214 = local_11[_e8209];
                                                        local_12 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e8217 = local_12[_e8209];
                                                        let _e8222 = global.member_24[2u];
                                                        let _e8225 = (vec2<f32>(dot(_e8185, _e8214), dot(_e8185, _e8217)) / vec2((_e8211 * _e8222)));
                                                        let _e8229 = (_e8167.z + (_e8167.w / _e8211));
                                                        if (_e8229 > 1f) {
                                                            phi_24910_ = 1f;
                                                            break;
                                                        }
                                                        let _e8244 = global.member_24;
                                                        let _e8245 = _e8244.xy;
                                                        let _e8247 = (_e8167.xy + (vec2<f32>(f32((_e8209 - (i32(floor((f32(_e8209) / f32(3i)))) * 3i))), f32((_e8209 / 3i))) * _e8245));
                                                        let _e8257 = global.member_25[3u];
                                                        let _e8259 = (_e8247 + (vec2<f32>((0.5f + (0.5f * _e8225.x)), (0.5f - (0.5f * _e8225.y))) * _e8245));
                                                        let _e8261 = global.member_22;
                                                        let _e8262 = _e8261.xy;
                                                        let _e8263 = (_e8262 * 0.5f);
                                                        let _e8264 = (_e8247 + _e8263);
                                                        let _e8266 = ((_e8247 + _e8245) - _e8263);
                                                        let _e8271 = vec4<f32>(_e8264.x, _e8264.y, _e8266.x, _e8266.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e8275 = global.member_25[2u];
                                                                let _e8276 = i32(_e8275);
                                                                if (_e8276 > 0i) {
                                                                    let _e8281 = global.member_10[3u];
                                                                    let _e8289 = (fract((52.982918f * fract(dot((_e6469 + vec2((5.588238f * _e8281))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_24893_ = vec2<f32>(cos(_e8289), sin(_e8289));
                                                                    phi_24891_ = 0f;
                                                                    phi_24890_ = 0f;
                                                                    phi_24889_ = 0i;
                                                                    loop {
                                                                        let _e8296 = phi_24893_;
                                                                        let _e8298 = phi_24891_;
                                                                        let _e8300 = phi_24890_;
                                                                        let _e8302 = phi_24889_;
                                                                        local_124 = _e8300;
                                                                        local_125 = _e8298;
                                                                        if (_e8302 < _e8276) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e8306 = ((f32(_e8302) + 0.5f) * (1f / f32(_e8276)));
                                                                            let _e8310 = (1f - (0.5f * _e8306));
                                                                            let _e8315 = clamp((_e8259 + ((_e8296 * sqrt(_e8306)) * (_e8262 * _e8257))), _e8271.xy, _e8271.zw);
                                                                            let _e8320 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8315.x, _e8315.y, _e8229).xy, _e8229);
                                                                            phi_24893_ = vec2<f32>(((_e8296.x * -0.7373688f) - (_e8296.y * 0.6754903f)), ((_e8296.x * 0.6754903f) + (_e8296.y * -0.7373688f)));
                                                                            phi_24891_ = (_e8298 + _e8310);
                                                                            phi_24890_ = (_e8300 + (_e8310 * _e8320));
                                                                            phi_24889_ = (_e8302 + 1i);
                                                                        }
                                                                    }
                                                                    let _e8335 = local_124;
                                                                    let _e8337 = local_125;
                                                                    phi_24892_ = (_e8335 / _e8337);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e8342 = global.member_22[2u];
                                                                        let _e8343 = i32(_e8342);
                                                                        if (_e8343 <= 0i) {
                                                                            let _e8347 = clamp(_e8259, _e8271.xy, _e8271.zw);
                                                                            let _e8352 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8347.x, _e8347.y, _e8229).xy, _e8229);
                                                                            phi_24888_ = _e8352;
                                                                            break;
                                                                        }
                                                                        let _e8354 = ((_e8259 / _e8262) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e8355 = floor(_e8354);
                                                                        let _e8356 = (_e8354 - _e8355);
                                                                        let _e8358 = (_e8343 == 1i);
                                                                        if _e8358 {
                                                                            let _e8359 = (_e8356 * 2f);
                                                                            local_7[0i] = (vec2<f32>(3f, 3f) - _e8359);
                                                                            local_7[1i] = (vec2<f32>(1f, 1f) + _e8359);
                                                                            let _e8365 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(2f, 2f) - _e8356) / _e8365) - vec2<f32>(1f, 1f));
                                                                            let _e8369 = local_7[1i];
                                                                            local_8[1i] = ((_e8356 / _e8369) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e8373 = (_e8356 * 3f);
                                                                            local_7[0i] = (vec2<f32>(4f, 4f) - _e8373);
                                                                            local_7[1i] = vec2<f32>(7f, 7f);
                                                                            local_7[2i] = (vec2<f32>(1f, 1f) + _e8373);
                                                                            let _e8381 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(3f, 3f) - (_e8356 * 2f)) / _e8381) - vec2<f32>(2f, 2f));
                                                                            let _e8386 = local_7[1i];
                                                                            local_8[1i] = ((vec2<f32>(3f, 3f) + _e8356) / _e8386);
                                                                            let _e8389 = local_7[2i];
                                                                            local_8[2i] = ((_e8356 / _e8389) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e8394 = select(3i, 2i, _e8358);
                                                                        phi_24881_ = 0f;
                                                                        phi_24878_ = 0i;
                                                                        loop {
                                                                            let _e8396 = phi_24881_;
                                                                            let _e8398 = phi_24878_;
                                                                            local_126 = _e8396;
                                                                            if (_e8398 < _e8394) {
                                                                                phi_24887_ = _e8396;
                                                                                phi_24884_ = 0i;
                                                                                loop {
                                                                                    let _e8401 = phi_24887_;
                                                                                    let _e8403 = phi_24884_;
                                                                                    local_155 = _e8401;
                                                                                    if (_e8403 < _e8394) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e8407 = local_8[_e8403][0u];
                                                                                        let _e8410 = local_8[_e8398][1u];
                                                                                        let _e8416 = clamp((_e8262 * ((_e8355 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8407, _e8410))), _e8271.xy, _e8271.zw);
                                                                                        let _e8419 = local_7[_e8403][0u];
                                                                                        let _e8422 = local_7[_e8398][1u];
                                                                                        let _e8428 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8416.x, _e8416.y, _e8229).xy, _e8229);
                                                                                        phi_24887_ = (_e8401 + ((_e8419 * _e8422) * _e8428));
                                                                                        phi_24884_ = (_e8403 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e9349 = local_155;
                                                                                phi_24881_ = _e9349;
                                                                                phi_24878_ = (_e8398 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8434 = local_126;
                                                                        phi_24888_ = (_e8434 * select(0.0069444445f, 0.0625f, _e8358));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e8437 = phi_24888_;
                                                                phi_24892_ = _e8437;
                                                                break;
                                                            }
                                                        }
                                                        let _e8439 = phi_24892_;
                                                        phi_24910_ = _e8439;
                                                        break;
                                                    }
                                                }
                                                let _e8441 = phi_24910_;
                                                local_153 = (_e7862 + ((_e7860 - _e7899) * _e8441));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9311 = local_152;
                                                phi_24873_ = _e9311;
                                                let _e9314 = local_153;
                                                phi_24872_ = _e9314;
                                                phi_24871_ = (_e7864 + 1i);
                                            }
                                        }
                                        let _e9359 = local_156;
                                        phi_24951_ = _e9359;
                                        break;
                                    }
                                }
                                let _e8446 = phi_24951_;
                                phi_24952_ = _e8446;
                            } else {
                                let _e8450 = global_23.member_1[1u];
                                let _e8453 = ((1200f / _e5513) / (0.6f + (6f * _e8450)));
                                let _e8455 = (-(_e8453) * _e8453);
                                phi_24952_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8455 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8455 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8455 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8455 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8455 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8455 * 0.13495277f))));
                            }
                            let _e8480 = phi_24952_;
                            let _e8481 = dot(_e1403, _e6554);
                            phi_25799_ = (_e7184 + ((_e8480 * _e6575) * (((smoothstep(0.1f, -0.3f, _e8481) * clamp((0.3f - _e8481), 0f, 1f)) * _e5501) * 2f)));
                        }
                        let _e8492 = phi_25799_;
                        local_147 = _e8492;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e9218 = local_146;
                        phi_24719_ = _e9218;
                        let _e9221 = local_147;
                        phi_24678_ = _e9221;
                        phi_24607_ = (_e6524 + bitcast<u32>(1i));
                    }
                }
                let _e9364 = local_157;
                phi_24688_ = _e9364;
                let _e9367 = local_158;
                phi_24676_ = _e9367;
            }
            let _e8496 = phi_24688_;
            let _e8498 = phi_24676_;
            let _e8501 = global_23.member_2[0u];
            let _e8504 = global_23.member_2[1u];
            let _e8507 = global_23.member_2[2u];
            let _e8510 = clamp((_e3104 * mix(_e8501, _e8504, _e8507)), 0.045f, 1f);
            let _e8512 = reflect(-(_e1398), _e5473);
            let _e8515 = global.member_29[0u];
            let _e8516 = (_e8515 > 0.5f);
            if _e8516 {
                let _e8518 = global.member_29;
                let _e8525 = ((_e8518.z * _e5473.x) - (_e8518.w * _e5473.z));
                let _e8529 = ((_e8518.w * _e5473.x) + (_e8518.z * _e5473.z));
                let _e8533 = (1.092548f * _e8525);
                local_6 = array<f32, 9>(0.282095f, (0.488603f * _e5473.y), (0.488603f * _e8529), (0.488603f * _e8525), (_e8533 * _e5473.y), ((1.092548f * _e5473.y) * _e8529), (0.315392f * (((3f * _e8529) * _e8529) - 1f)), (_e8533 * _e8529), (0.546274f * ((_e8525 * _e8525) - (_e5473.y * _e5473.y))));
                phi_24643_ = vec3<f32>(0f, 0f, 0f);
                phi_24642_ = 0i;
                loop {
                    let _e8548 = phi_24643_;
                    let _e8550 = phi_24642_;
                    local_127 = _e8548;
                    if (_e8550 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8554 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e8550, 0i)), 0i);
                        let _e8557 = local_6[_e8550];
                        phi_24643_ = (_e8548 + (_e8554.xyz * _e8557));
                        phi_24642_ = (_e8550 + 1i);
                    }
                }
                let _e8562 = local_127;
                let _e8566 = global.member_29[1u];
                let _e8584 = vec2<f32>(((atan2(((_e8518.z * _e8512.x) - (_e8518.w * _e8512.z)), -(((_e8518.w * _e8512.x) + (_e8518.z * _e8512.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e8512.y, -1f, 1f)) * 0.31830987f));
                let _e8585 = (_e8510 * 5f);
                let _e8587 = min(i32(_e8585), 4i);
                local_4 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8589 = local_4[_e8587];
                let _e8593 = ((_e8584 * vec2<f32>(_e8589.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8594 = floor(_e8593);
                let _e8595 = (_e8593 - _e8594);
                let _e8597 = i32(_e8594.x);
                let _e8599 = i32(_e8594.y);
                phi_24644_ = _e8597;
                if (_e8597 < 0i) {
                    phi_24644_ = (_e8597 + _e8589.z);
                }
                let _e8604 = phi_24644_;
                phi_24645_ = _e8604;
                if (_e8604 >= _e8589.z) {
                    phi_24645_ = (_e8604 - _e8589.z);
                }
                let _e8609 = phi_24645_;
                let _e8610 = (_e8609 + 1i);
                let _e8612 = select(_e8610, 0i, (_e8610 == _e8589.z));
                let _e8616 = min((_e8599 + 1i), (_e8589.w - 1i));
                let _e8617 = max(_e8599, 0i);
                let _e8618 = _e8589.xy;
                let _e8621 = textureLoad(global_5, (_e8618 + vec2<i32>(_e8609, _e8617)), 0i);
                let _e8625 = textureLoad(global_5, (_e8618 + vec2<i32>(_e8612, _e8617)), 0i);
                let _e8629 = textureLoad(global_5, (_e8618 + vec2<i32>(_e8609, _e8616)), 0i);
                let _e8633 = textureLoad(global_5, (_e8618 + vec2<i32>(_e8612, _e8616)), 0i);
                let _e8636 = vec3(_e8595.x);
                local_5 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8644 = local_5[(_e8587 + 1i)];
                let _e8648 = ((_e8584 * vec2<f32>(_e8644.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8649 = floor(_e8648);
                let _e8650 = (_e8648 - _e8649);
                let _e8652 = i32(_e8649.x);
                let _e8654 = i32(_e8649.y);
                phi_24651_ = _e8652;
                if (_e8652 < 0i) {
                    phi_24651_ = (_e8652 + _e8644.z);
                }
                let _e8659 = phi_24651_;
                phi_24652_ = _e8659;
                if (_e8659 >= _e8644.z) {
                    phi_24652_ = (_e8659 - _e8644.z);
                }
                let _e8664 = phi_24652_;
                let _e8665 = (_e8664 + 1i);
                let _e8667 = select(_e8665, 0i, (_e8665 == _e8644.z));
                let _e8671 = min((_e8654 + 1i), (_e8644.w - 1i));
                let _e8672 = max(_e8654, 0i);
                let _e8673 = _e8644.xy;
                let _e8676 = textureLoad(global_5, (_e8673 + vec2<i32>(_e8664, _e8672)), 0i);
                let _e8680 = textureLoad(global_5, (_e8673 + vec2<i32>(_e8667, _e8672)), 0i);
                let _e8684 = textureLoad(global_5, (_e8673 + vec2<i32>(_e8664, _e8671)), 0i);
                let _e8688 = textureLoad(global_5, (_e8673 + vec2<i32>(_e8667, _e8671)), 0i);
                let _e8691 = vec3(_e8650.x);
                phi_24665_ = (mix(mix(mix(_e8621.xyz, _e8625.xyz, _e8636), mix(_e8629.xyz, _e8633.xyz, _e8636), vec3(_e8595.y)), mix(mix(_e8676.xyz, _e8680.xyz, _e8691), mix(_e8684.xyz, _e8688.xyz, _e8691), vec3(_e8650.y)), vec3((_e8585 - f32(_e8587)))) * _e8566);
                phi_24658_ = (max(_e8562, vec3<f32>(0f, 0f, 0f)) * _e8566);
            } else {
                let _e8703 = global.member_9;
                let _e8704 = _e8703.xyz;
                let _e8706 = global.member_8;
                let _e8707 = _e8706.xyz;
                let _e8715 = global.member_8[3u];
                let _e8716 = (mix(_e8704, _e8707, vec3(((_e5473.y * 0.5f) + 0.5f))) * _e8715);
                phi_24665_ = mix((mix(_e8704, _e8707, vec3(((_e8512.y * 0.5f) + 0.5f))) * _e8715), _e8716, vec3(_e8510));
                phi_24658_ = _e8716;
            }
            let _e8726 = phi_24665_;
            let _e8728 = phi_24658_;
            if _e8516 {
                let _e8733 = textureSample(global_7, global_8, (((vec2<f32>(_e5475, _e8510) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_24666_ = _e8733.xy;
            } else {
                let _e8736 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e8510) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_24666_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e8736.x * _e8736.x), exp2((-9.28f * _e5475))) * _e8736.x) + _e8736.y)) + _e8736.zw);
            }
            let _e8749 = phi_24666_;
            let _e8754 = ((_e5479 * _e8749.x) + vec3(_e8749.y));
            let _e8763 = (_e8496 + ((_e8754 * _e8726) * _e2277));
            phi_25340_ = _e8763;
            phi_25180_ = (((_e2183 * (1f - _e3102)) * ((_e8498 * (vec3<f32>(1f, 1f, 1f) - _e5479)) + (((vec3<f32>(1f, 1f, 1f) - _e8754) * _e8728) * _e2277))) + _e8763);
        }
        let _e8767 = phi_25340_;
        let _e8769 = phi_25180_;
        phi_25335_ = _e8767;
        phi_25177_ = _e8769;
    }
    let _e8771 = phi_25335_;
    let _e8773 = phi_25177_;
    let _e8776 = global_9.member_1[1u];
    let _e8780 = global_9.member_5;
    let _e8782 = textureSample(global_31, global_6, _e419);
    let _e8785 = global_29;
    let _e8791 = -(length(_e1397));
    let _e8794 = global.member_7[3u];
    let _e8800 = global.member_9[3u];
    phi_25331_ = (1f - exp((_e8791 * _e8794)));
    if (_e8800 != 0f) {
        let _e8804 = (_e8800 * (_e1396 - _e1395).y);
        if (abs(_e8804) < 0.0001f) {
            phi_25328_ = (1f - (0.5f * _e8804));
        } else {
            phi_25328_ = ((1f - exp(min(-(_e8804), 60f))) / _e8804);
        }
        let _e8815 = phi_25328_;
        let _e8819 = global.member_6[1u];
        let _e8822 = global.member_6[3u];
        phi_25331_ = (1f - exp(((_e8791 * (_e8794 * exp(min((-(_e8800) * (_e8819 - _e8822)), 30f)))) * _e8815)));
    }
    let _e8833 = phi_25331_;
    let _e8835 = global.member_7;
    let _e8838 = mix((mix(_e8773, _e2183, vec3(_e8776)) + ((_e8780.xyz * _e8782.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8785.yzw))), _e8835.xyz, vec3(_e8833));
    let _e8841 = global.member_33[3u];
    phi_25346_ = _e8838;
    if (_e8841 > 0.5f) {
        phi_25346_ = (_e8838 / (vec3<f32>(1f, 1f, 1f) + _e8838));
    }
    let _e8846 = phi_25346_;
    let _e8849 = global_23.member_1[3u];
    let _e8850 = (_e8849 > 0.5f);
    phi_6280_ = _e8850;
    if _e8850 {
        phi_6280_ = (_e8841 < 0.5f);
    }
    let _e8853 = phi_6280_;
    phi_25347_ = ((_e587 * _e590) * _e577.w);
    if _e8853 {
        phi_25347_ = (-1f - max(dot((_e8771 * (1f - _e8833)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e8860 = phi_25347_;
    global_32 = vec4<f32>(_e8846.x, _e8846.y, _e8846.z, _e8860);
    let _e8865 = global_34;
    let _e8866 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8866.w <= 0f) {
                phi_25578_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_25578_ = (((_e8866.xy / vec2(_e8866.w)) - (_e8865.xy / vec2(_e8865.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8880 = phi_25578_;
    global_33 = _e8880;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_10 = param_1;
    global_11 = param_2;
    global_12 = param_3;
    global_13 = param_4;
    global_14 = param_5;
    global_15 = param_6;
    global_18 = param_7;
    global_24 = param_8;
    global_25 = param_9;
    global_27 = param_10;
    global_29 = param_11;
    global_34 = param_12;
    global_35 = param_13;
    function_();
    let _e30 = global_32;
    let _e31 = global_33;
    return FragmentOutput(_e30, _e31);
}
