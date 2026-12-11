// Generated from mesh_skin_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: c050e4de543b5fb7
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
var<private> global_28: vec4<f32>;
@group(2) @binding(12) 
var global_29: texture_2d<f32>;
var<private> global_30: vec4<f32>;
@group(2) @binding(10) 
var global_31: texture_2d<f32>;
var<private> global_32: vec4<f32>;
@group(2) @binding(13) 
var global_33: texture_2d<f32>;
var<private> global_34: vec4<f32>;
var<private> global_35: vec2<f32>;
var<private> global_36: vec4<f32>;
var<private> global_37: vec4<f32>;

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
    var phi_23313_: vec2<f32>;
    var phi_23314_: vec2<f32>;
    var phi_23315_: vec2<f32>;
    var phi_23316_: vec2<f32>;
    var phi_23317_: vec2<f32>;
    var phi_23318_: vec2<f32>;
    var phi_23319_: vec2<f32>;
    var phi_23320_: vec2<f32>;
    var phi_23321_: vec2<f32>;
    var phi_23322_: vec4<f32>;
    var phi_23323_: vec4<f32>;
    var phi_23324_: vec4<f32>;
    var phi_23495_: vec4<f32>;
    var phi_23473_: vec2<f32>;
    var phi_23446_: vec4<f32>;
    var phi_23426_: vec2<f32>;
    var phi_23401_: vec4<f32>;
    var phi_23382_: vec2<f32>;
    var phi_23363_: vec3<f32>;
    var phi_23343_: vec3<f32>;
    var phi_23325_: vec4<f32>;
    var phi_23328_: vec3<f32>;
    var phi_23326_: f32;
    var local_47: vec3<f32>;
    var phi_24363_: vec2<f32>;
    var phi_24289_: f32;
    var phi_23700_: vec3<f32>;
    var phi_23331_: vec3<f32>;
    var phi_23358_: vec3<f32>;
    var phi_24172_: vec4<f32>;
    var phi_23340_: vec3<f32>;
    var phi_23332_: vec3<f32>;
    var phi_23413_: vec2<f32>;
    var phi_23414_: vec3<f32>;
    var phi_23464_: vec3<f32>;
    var phi_23457_: vec2<f32>;
    var phi_23458_: vec3<f32>;
    var phi_23513_: vec3<f32>;
    var phi_23506_: vec2<f32>;
    var phi_23507_: vec3<f32>;
    var phi_23514_: vec3<f32>;
    var phi_23334_: vec2<f32>;
    var phi_23335_: vec3<f32>;
    var phi_23520_: vec3<f32>;
    var phi_23519_: vec3<f32>;
    var phi_23518_: vec3<f32>;
    var phi_23515_: f32;
    var phi_5794_: bool;
    var phi_23630_: vec3<f32>;
    var phi_23521_: i32;
    var phi_8058_: bool;
    var local_48: i32;
    var local_49: i32;
    var phi_23523_: f32;
    var local_50: i32;
    var local_51: i32;
    var phi_8248_: bool;
    var phi_8255_: bool;
    var phi_8262_: bool;
    var local_52: i32;
    var local_53: i32;
    var local_54: i32;
    var local_55: f32;
    var phi_23540_: vec2<f32>;
    var phi_23538_: f32;
    var phi_23537_: f32;
    var phi_23536_: i32;
    var local_56: f32;
    var local_57: f32;
    var phi_23528_: f32;
    var phi_23525_: i32;
    var phi_23534_: f32;
    var phi_23531_: i32;
    var local_58: f32;
    var phi_23535_: f32;
    var phi_23539_: f32;
    var phi_23541_: f32;
    var local_59: i32;
    var local_60: i32;
    var local_61: i32;
    var local_62: bool;
    var phi_23552_: f32;
    var phi_8734_: bool;
    var phi_8741_: bool;
    var phi_8748_: bool;
    var local_63: f32;
    var phi_23570_: vec2<f32>;
    var phi_23568_: f32;
    var phi_23567_: f32;
    var phi_23566_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_23558_: f32;
    var phi_23555_: i32;
    var phi_23564_: f32;
    var phi_23561_: i32;
    var local_66: f32;
    var phi_23565_: f32;
    var phi_23569_: f32;
    var phi_23571_: f32;
    var phi_23597_: f32;
    var phi_23594_: vec3<f32>;
    var phi_23596_: f32;
    var phi_23593_: vec3<f32>;
    var phi_23599_: vec3<f32>;
    var phi_23598_: f32;
    var local_67: f32;
    var local_68: f32;
    var phi_23659_: f32;
    var phi_23658_: f32;
    var phi_23657_: f32;
    var phi_23656_: i32;
    var phi_23666_: f32;
    var phi_23674_: f32;
    var phi_23670_: f32;
    var phi_23665_: f32;
    var phi_23661_: i32;
    var phi_25745_: f32;
    var phi_9237_: bool;
    var phi_9245_: bool;
    var local_69: f32;
    var phi_25749_: f32;
    var phi_25757_: f32;
    var phi_25756_: f32;
    var phi_25754_: f32;
    var phi_25746_: f32;
    var local_70: f32;
    var local_71: f32;
    var local_72: f32;
    var local_73: f32;
    var phi_23660_: f32;
    var phi_23679_: f32;
    var phi_24473_: f32;
    var phi_24472_: f32;
    var phi_24429_: vec3<f32>;
    var phi_24012_: vec4<f32>;
    var phi_24116_: vec4<f32>;
    var phi_24117_: vec4<f32>;
    var phi_24118_: vec4<f32>;
    var phi_24119_: f32;
    var phi_24144_: vec4<f32>;
    var phi_24156_: vec4<f32>;
    var phi_24157_: vec4<f32>;
    var phi_24158_: vec4<f32>;
    var phi_24226_: f32;
    var phi_24487_: f32;
    var phi_25187_: vec3<f32>;
    var phi_25186_: i32;
    var local_74: vec3<f32>;
    var phi_25188_: vec3<f32>;
    var phi_25198_: vec3<f32>;
    var phi_25195_: u32;
    var phi_9849_: bool;
    var phi_9856_: bool;
    var phi_9863_: bool;
    var phi_9870_: bool;
    var phi_25633_: vec2<f32>;
    var phi_25631_: f32;
    var phi_25630_: f32;
    var phi_25629_: i32;
    var local_75: f32;
    var local_76: f32;
    var phi_25621_: f32;
    var phi_25618_: i32;
    var phi_25627_: f32;
    var phi_25624_: i32;
    var local_77: f32;
    var phi_25628_: f32;
    var phi_25632_: f32;
    var phi_9942_: bool;
    var phi_25601_: i32;
    var phi_25600_: i32;
    var phi_25598_: f32;
    var phi_25617_: vec2<f32>;
    var phi_25615_: f32;
    var phi_25614_: f32;
    var phi_25613_: i32;
    var local_78: f32;
    var local_79: f32;
    var phi_25605_: f32;
    var phi_25602_: i32;
    var phi_25611_: f32;
    var phi_25608_: i32;
    var local_80: f32;
    var phi_25612_: f32;
    var phi_25616_: f32;
    var phi_25634_: f32;
    var phi_25700_: vec3<f32>;
    var phi_25197_: vec3<f32>;
    var phi_24256_: vec4<f32>;
    var phi_24270_: vec4<f32>;
    var phi_24271_: vec4<f32>;
    var phi_24272_: vec4<f32>;
    var phi_24489_: f32;
    var phi_24488_: f32;
    var phi_25088_: vec2<f32>;
    var phi_25089_: vec3<f32>;
    var phi_25090_: vec3<f32>;
    var phi_25091_: vec3<f32>;
    var phi_25095_: vec3<f32>;
    var phi_25094_: vec3<f32>;
    var phi_25093_: vec3<f32>;
    var local_81: vec3<f32>;
    var phi_11054_: bool;
    var local_82: vec3<f32>;
    var local_83: vec3<f32>;
    var local_84: vec3<f32>;
    var phi_25099_: vec2<f32>;
    var phi_25106_: f32;
    var phi_25104_: f32;
    var phi_25100_: vec3<f32>;
    var phi_25109_: vec3<f32>;
    var phi_25108_: i32;
    var local_85: vec3<f32>;
    var phi_25110_: i32;
    var phi_25111_: i32;
    var phi_25117_: i32;
    var phi_25118_: i32;
    var phi_25131_: vec3<f32>;
    var phi_25124_: vec3<f32>;
    var phi_25158_: vec3<f32>;
    var phi_25144_: vec3<f32>;
    var phi_25140_: u32;
    var phi_25157_: vec3<f32>;
    var phi_25143_: vec3<f32>;
    var phi_25141_: vec2<f32>;
    var phi_24490_: vec3<f32>;
    var phi_14941_: bool;
    var phi_24491_: f32;
    var phi_24492_: f32;
    var phi_24493_: i32;
    var phi_24499_: vec3<f32>;
    var phi_24501_: vec3<f32>;
    var phi_24503_: vec3<f32>;
    var phi_24505_: vec3<f32>;
    var phi_24504_: i32;
    var local_86: vec3<f32>;
    var phi_24506_: vec3<f32>;
    var phi_24512_: f32;
    var phi_24513_: vec3<f32>;
    var phi_15070_: bool;
    var phi_15076_: bool;
    var phi_24518_: i32;
    var phi_16761_: bool;
    var local_87: i32;
    var local_88: i32;
    var local_89: i32;
    var phi_16950_: bool;
    var phi_16957_: bool;
    var phi_16964_: bool;
    var local_90: i32;
    var local_91: i32;
    var phi_24520_: f32;
    var local_92: f32;
    var phi_24536_: vec2<f32>;
    var phi_24534_: f32;
    var phi_24533_: f32;
    var phi_24532_: i32;
    var local_93: f32;
    var local_94: f32;
    var phi_24524_: f32;
    var phi_24521_: i32;
    var phi_24530_: f32;
    var phi_24527_: i32;
    var local_95: f32;
    var phi_24531_: f32;
    var phi_24535_: f32;
    var phi_24537_: f32;
    var phi_24540_: vec3<f32>;
    var phi_24539_: vec3<f32>;
    var phi_24538_: i32;
    var local_96: mat4x4<f32>;
    var phi_17479_: bool;
    var phi_17486_: bool;
    var phi_17493_: bool;
    var local_97: i32;
    var local_98: i32;
    var local_99: mat4x4<f32>;
    var local_100: mat4x4<f32>;
    var local_101: mat4x4<f32>;
    var phi_24553_: f32;
    var local_102: f32;
    var phi_24569_: vec2<f32>;
    var phi_24567_: f32;
    var phi_24566_: f32;
    var phi_24565_: i32;
    var local_103: f32;
    var local_104: f32;
    var phi_24557_: f32;
    var phi_24554_: i32;
    var phi_24563_: f32;
    var phi_24560_: i32;
    var local_105: f32;
    var phi_24564_: f32;
    var phi_24568_: f32;
    var phi_24570_: f32;
    var phi_24593_: vec3<f32>;
    var phi_24594_: vec3<f32>;
    var phi_24696_: vec3<f32>;
    var phi_24738_: vec3<f32>;
    var phi_24697_: vec3<f32>;
    var phi_24626_: u32;
    var phi_18238_: bool;
    var phi_18245_: bool;
    var phi_18252_: bool;
    var phi_18259_: bool;
    var phi_24774_: vec2<f32>;
    var phi_24772_: f32;
    var phi_24771_: f32;
    var phi_24770_: i32;
    var local_106: f32;
    var local_107: f32;
    var phi_24762_: f32;
    var phi_24759_: i32;
    var phi_24768_: f32;
    var phi_24765_: i32;
    var local_108: f32;
    var phi_24769_: f32;
    var phi_24773_: f32;
    var phi_18331_: bool;
    var phi_24742_: i32;
    var phi_24741_: i32;
    var phi_24739_: f32;
    var phi_24758_: vec2<f32>;
    var phi_24756_: f32;
    var phi_24755_: f32;
    var phi_24754_: i32;
    var local_109: f32;
    var local_110: f32;
    var phi_24746_: f32;
    var phi_24743_: i32;
    var phi_24752_: f32;
    var phi_24749_: i32;
    var local_111: f32;
    var phi_24753_: f32;
    var phi_24757_: f32;
    var phi_24775_: f32;
    var phi_24776_: f32;
    var phi_24778_: vec3<f32>;
    var phi_24777_: i32;
    var local_112: vec3<f32>;
    var phi_24779_: vec3<f32>;
    var phi_24826_: f32;
    var phi_24827_: vec3<f32>;
    var phi_15188_: bool;
    var phi_19705_: bool;
    var phi_19712_: bool;
    var phi_19719_: bool;
    var phi_19726_: bool;
    var phi_24888_: vec2<f32>;
    var phi_24886_: f32;
    var phi_24885_: f32;
    var phi_24884_: i32;
    var local_113: f32;
    var local_114: f32;
    var phi_24876_: f32;
    var phi_24873_: i32;
    var phi_24882_: f32;
    var phi_24879_: i32;
    var local_115: f32;
    var phi_24883_: f32;
    var phi_24887_: f32;
    var phi_19798_: bool;
    var phi_24856_: i32;
    var phi_24855_: i32;
    var phi_24853_: f32;
    var phi_24872_: vec2<f32>;
    var phi_24870_: f32;
    var phi_24869_: f32;
    var phi_24868_: i32;
    var local_116: f32;
    var local_117: f32;
    var phi_24860_: f32;
    var phi_24857_: i32;
    var phi_24866_: f32;
    var phi_24863_: i32;
    var local_118: f32;
    var phi_24867_: f32;
    var phi_24871_: f32;
    var phi_24889_: f32;
    var phi_24892_: vec3<f32>;
    var phi_24891_: vec3<f32>;
    var phi_24890_: i32;
    var local_119: bool;
    var phi_20768_: bool;
    var phi_20775_: bool;
    var phi_20782_: bool;
    var phi_20789_: bool;
    var phi_24928_: vec2<f32>;
    var phi_24926_: f32;
    var phi_24925_: f32;
    var phi_24924_: i32;
    var local_120: f32;
    var local_121: f32;
    var phi_24916_: f32;
    var phi_24913_: i32;
    var phi_24922_: f32;
    var phi_24919_: i32;
    var local_122: f32;
    var phi_24923_: f32;
    var phi_24927_: f32;
    var local_123: u32;
    var phi_20861_: bool;
    var phi_24896_: i32;
    var phi_24895_: i32;
    var phi_24893_: f32;
    var phi_24912_: vec2<f32>;
    var phi_24910_: f32;
    var phi_24909_: f32;
    var phi_24908_: i32;
    var local_124: f32;
    var local_125: f32;
    var phi_24900_: f32;
    var phi_24897_: i32;
    var phi_24906_: f32;
    var phi_24903_: i32;
    var local_126: f32;
    var phi_24907_: f32;
    var phi_24911_: f32;
    var phi_24929_: f32;
    var phi_24970_: vec3<f32>;
    var phi_24971_: vec3<f32>;
    var phi_25818_: vec3<f32>;
    var phi_24707_: vec3<f32>;
    var phi_24695_: vec3<f32>;
    var phi_24662_: vec3<f32>;
    var phi_24661_: i32;
    var local_127: vec3<f32>;
    var phi_24663_: i32;
    var phi_24664_: i32;
    var phi_24670_: i32;
    var phi_24671_: i32;
    var phi_24684_: vec3<f32>;
    var phi_24677_: vec3<f32>;
    var phi_24685_: vec2<f32>;
    var phi_25359_: vec3<f32>;
    var phi_25199_: vec3<f32>;
    var phi_25354_: vec3<f32>;
    var phi_25196_: vec3<f32>;
    var phi_25347_: f32;
    var phi_25350_: f32;
    var phi_25365_: vec3<f32>;
    var phi_6299_: bool;
    var phi_25366_: f32;
    var phi_25597_: vec2<f32>;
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

    let _e405 = global_9.member_2;
    let _e407 = global_25;
    let _e411 = global_9.member_2[2u];
    let _e414 = global_9.member_3;
    let _e419 = global_9.member_3[2u];
    let _e421 = vec2<f32>((dot(_e405.xy, _e407) + _e411), (dot(_e414.xy, _e407) + _e419));
    let _e424 = global_9.member_7[0u];
    let _e425 = (_e424 > 0f);
    if _e425 {
        let _e428 = global_9.member_7[1u];
        let _e429 = global_13;
        let _e430 = global_14;
        let _e431 = global_15;
        let _e434 = global_10;
        let _e437 = normalize((transpose(mat3x3<f32>(_e429, _e430, _e431)) * normalize(_e434)));
        let _e440 = max((abs(_e437) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e441 = (_e440 * _e440);
        let _e449 = (_e441 / vec3(max(((_e441.x + _e441.y) + _e441.z), 0.00000001f)));
        let _e450 = global_12;
        let _e451 = (_e450 * _e424);
        let _e452 = dpdx(_e450);
        let _e453 = (_e452 * _e424);
        let _e454 = dpdy(_e450);
        let _e455 = (_e454 * _e424);
        let _e457 = global_9.member_7;
        let _e458 = _e457.zw;
        let _e461 = ((_e428 > 0.5f) && (_e428 < 1.5f));
        if _e461 {
            phi_23313_ = _e451.yz;
        } else {
            phi_23313_ = vec2<f32>(_e451.z, -(_e451.y));
        }
        let _e468 = phi_23313_;
        let _e469 = (_e468 + _e458);
        let _e470 = (_e428 > 1.5f);
        if _e470 {
            phi_23314_ = _e451.zx;
        } else {
            phi_23314_ = _e451.xz;
        }
        let _e474 = phi_23314_;
        let _e475 = (_e474 + _e458);
        if _e461 {
            phi_23315_ = _e451.yx;
        } else {
            phi_23315_ = vec2<f32>(_e451.x, -(_e451.y));
        }
        let _e482 = phi_23315_;
        let _e483 = (_e482 + _e458);
        if _e461 {
            phi_23316_ = _e453.yz;
        } else {
            phi_23316_ = vec2<f32>(_e453.z, -(_e453.y));
        }
        let _e490 = phi_23316_;
        if _e461 {
            phi_23317_ = _e455.yz;
        } else {
            phi_23317_ = vec2<f32>(_e455.z, -(_e455.y));
        }
        let _e497 = phi_23317_;
        let _e502 = vec4<f32>(_e490.x, _e490.y, _e497.x, _e497.y);
        if _e470 {
            phi_23318_ = _e453.zx;
        } else {
            phi_23318_ = _e453.xz;
        }
        let _e506 = phi_23318_;
        if _e470 {
            phi_23319_ = _e455.zx;
        } else {
            phi_23319_ = _e455.xz;
        }
        let _e510 = phi_23319_;
        let _e515 = vec4<f32>(_e506.x, _e506.y, _e510.x, _e510.y);
        if _e461 {
            phi_23320_ = _e453.yx;
        } else {
            phi_23320_ = vec2<f32>(_e453.x, -(_e453.y));
        }
        let _e522 = phi_23320_;
        if _e461 {
            phi_23321_ = _e455.yx;
        } else {
            phi_23321_ = vec2<f32>(_e455.x, -(_e455.y));
        }
        let _e529 = phi_23321_;
        let _e534 = vec4<f32>(_e522.x, _e522.y, _e529.x, _e529.y);
        phi_23322_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e449.x > 0f) {
            let _e539 = textureSampleGrad(global_26, global_6, _e469, _e502.xy, _e502.zw);
            phi_23322_ = (_e539 * _e449.x);
        }
        let _e542 = phi_23322_;
        phi_23323_ = _e542;
        if (_e449.y > 0f) {
            let _e547 = textureSampleGrad(global_26, global_6, _e475, _e515.xy, _e515.zw);
            phi_23323_ = (_e542 + (_e547 * _e449.y));
        }
        let _e551 = phi_23323_;
        phi_23324_ = _e551;
        if (_e449.z > 0f) {
            let _e556 = textureSampleGrad(global_26, global_6, _e483, _e534.xy, _e534.zw);
            phi_23324_ = (_e551 + (_e556 * _e449.z));
        }
        let _e560 = phi_23324_;
        phi_23495_ = _e534;
        phi_23473_ = _e483;
        phi_23446_ = _e515;
        phi_23426_ = _e475;
        phi_23401_ = _e502;
        phi_23382_ = _e469;
        phi_23363_ = _e449;
        phi_23343_ = _e437;
        phi_23325_ = _e560;
    } else {
        let _e561 = textureSample(global_26, global_6, _e421);
        phi_23495_ = vec4<f32>();
        phi_23473_ = vec2<f32>();
        phi_23446_ = vec4<f32>();
        phi_23426_ = vec2<f32>();
        phi_23401_ = vec4<f32>();
        phi_23382_ = vec2<f32>();
        phi_23363_ = vec3<f32>();
        phi_23343_ = vec3<f32>();
        phi_23325_ = _e561;
    }
    let _e563 = phi_23495_;
    let _e565 = phi_23473_;
    let _e567 = phi_23446_;
    let _e569 = phi_23426_;
    let _e571 = phi_23401_;
    let _e573 = phi_23382_;
    let _e575 = phi_23363_;
    let _e577 = phi_23343_;
    let _e579 = phi_23325_;
    let _e580 = global_27;
    let _e581 = _e580.xyz;
    let _e583 = global_9.member;
    let _e586 = _e579.xyz;
    let _e589 = global_27[3u];
    let _e592 = global_9.member[3u];
    let _e596 = global_28;
    let _e598 = (((_e581 * _e583.xyz) * _e586) * _e596.xyz);
    let _e600 = global_28[3u];
    let _e604 = global_9.member_1[0u];
    phi_23328_ = _e598;
    if (_e604 > 0.5f) {
        let _e606 = global_18;
        let _e609 = floor((_e606.xz * vec2<f32>(0.5f, 0.5f)));
        let _e613 = abs((_e609.x + _e609.y));
        phi_23328_ = (_e598 * select(0.75f, 1f, ((_e613 - (floor((_e613 / 2f)) * 2f)) < 0.5f)));
    }
    let _e622 = phi_23328_;
    let _e625 = global_9.member_3[3u];
    phi_24363_ = vec2<f32>(0f, 0f);
    phi_24289_ = 0f;
    phi_23700_ = _e622;
    if (_e625 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e630 = global_9.member_2[3u];
                let _e632 = vec4<f32>(_e630, _e625, 0f, 0f).xyy;
                let _e634 = floor((_e632 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e636 = (_e632 - (_e634 * 65536f));
                let _e638 = floor((_e636 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e640 = (_e636 - (_e638 * 256f));
                let _e652 = (_e634.y - 128f);
                let _e659 = (floor((_e652 * 0.03125f)) * 0.33333334f);
                let _e663 = global_10;
                let _e664 = normalize(_e663);
                let _e665 = global_11;
                let _e666 = _e665.xyz;
                let _e667 = dot(_e664, _e666);
                let _e673 = ((_e667 / max(length((_e666 - (_e664 * _e667))), 0.000001f)) * 25.5f);
                local_47 = ((vec3<f32>(_e640.x, _e638.x, _e634.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_128 = (vec2<f32>(_e640.y, _e638.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e673) < -2f) {
                    phi_23326_ = 0f;
                    break;
                }
                let _e676 = global_12;
                let _e677 = (_e676 * (4f * exp2(((_e652 - (floor((_e652 / 32f)) * 32f)) * 0.33333334f))));
                let _e678 = floor(_e677);
                let _e679 = (_e677 - _e678);
                let _e683 = ((_e679 * _e679) * (vec3<f32>(3f, 3f, 3f) - (_e679 * 2f)));
                let _e685 = bitcast<vec3<u32>>(vec3<i32>(_e678));
                let _e694 = ((((_e685.x * 1597334677u) ^ (_e685.y * 3812015801u)) ^ (_e685.z * 2798796415u)) * 1597334677u);
                let _e703 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(1f, 0f, 0f))));
                let _e712 = ((((_e703.x * 1597334677u) ^ (_e703.y * 3812015801u)) ^ (_e703.z * 2798796415u)) * 1597334677u);
                let _e723 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(0f, 1f, 0f))));
                let _e732 = ((((_e723.x * 1597334677u) ^ (_e723.y * 3812015801u)) ^ (_e723.z * 2798796415u)) * 1597334677u);
                let _e741 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(1f, 1f, 0f))));
                let _e750 = ((((_e741.x * 1597334677u) ^ (_e741.y * 3812015801u)) ^ (_e741.z * 2798796415u)) * 1597334677u);
                let _e762 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(0f, 0f, 1f))));
                let _e771 = ((((_e762.x * 1597334677u) ^ (_e762.y * 3812015801u)) ^ (_e762.z * 2798796415u)) * 1597334677u);
                let _e780 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(1f, 0f, 1f))));
                let _e789 = ((((_e780.x * 1597334677u) ^ (_e780.y * 3812015801u)) ^ (_e780.z * 2798796415u)) * 1597334677u);
                let _e799 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(0f, 1f, 1f))));
                let _e808 = ((((_e799.x * 1597334677u) ^ (_e799.y * 3812015801u)) ^ (_e799.z * 2798796415u)) * 1597334677u);
                let _e817 = bitcast<vec3<u32>>(vec3<i32>((_e678 + vec3<f32>(1f, 1f, 1f))));
                let _e826 = ((((_e817.x * 1597334677u) ^ (_e817.y * 3812015801u)) ^ (_e817.z * 2798796415u)) * 1597334677u);
                let _e839 = ((_e677 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e840 = floor(_e839);
                let _e841 = (_e839 - _e840);
                let _e845 = ((_e841 * _e841) * (vec3<f32>(3f, 3f, 3f) - (_e841 * 2f)));
                let _e847 = bitcast<vec3<u32>>(vec3<i32>(_e840));
                let _e856 = ((((_e847.x * 1597334677u) ^ (_e847.y * 3812015801u)) ^ (_e847.z * 2798796415u)) * 1597334677u);
                let _e865 = bitcast<vec3<u32>>(vec3<i32>((_e840 + vec3<f32>(1f, 0f, 0f))));
                let _e874 = ((((_e865.x * 1597334677u) ^ (_e865.y * 3812015801u)) ^ (_e865.z * 2798796415u)) * 1597334677u);
                let _e885 = bitcast<vec3<u32>>(vec3<i32>((_e840 + vec3<f32>(0f, 1f, 0f))));
                let _e894 = ((((_e885.x * 1597334677u) ^ (_e885.y * 3812015801u)) ^ (_e885.z * 2798796415u)) * 1597334677u);
                let _e903 = bitcast<vec3<u32>>(vec3<i32>((_e840 + vec3<f32>(1f, 1f, 0f))));
                let _e912 = ((((_e903.x * 1597334677u) ^ (_e903.y * 3812015801u)) ^ (_e903.z * 2798796415u)) * 1597334677u);
                let _e924 = bitcast<vec3<u32>>(vec3<i32>((_e840 + vec3<f32>(0f, 0f, 1f))));
                let _e933 = ((((_e924.x * 1597334677u) ^ (_e924.y * 3812015801u)) ^ (_e924.z * 2798796415u)) * 1597334677u);
                let _e942 = bitcast<vec3<u32>>(vec3<i32>((_e840 + vec3<f32>(1f, 0f, 1f))));
                let _e951 = ((((_e942.x * 1597334677u) ^ (_e942.y * 3812015801u)) ^ (_e942.z * 2798796415u)) * 1597334677u);
                let _e961 = bitcast<vec3<u32>>(vec3<i32>((_e840 + vec3<f32>(0f, 1f, 1f))));
                let _e970 = ((((_e961.x * 1597334677u) ^ (_e961.y * 3812015801u)) ^ (_e961.z * 2798796415u)) * 1597334677u);
                let _e979 = bitcast<vec3<u32>>(vec3<i32>((_e840 + vec3<f32>(1f, 1f, 1f))));
                let _e988 = ((((_e979.x * 1597334677u) ^ (_e979.y * 3812015801u)) ^ (_e979.z * 2798796415u)) * 1597334677u);
                let _e1001 = mix(0.45f, 0.05f, _e659);
                phi_23326_ = smoothstep(-(_e1001), _e1001, ((_e673 + -24.45f) + ((((mix(mix(mix((f32(((_e694 ^ (_e694 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e712 ^ (_e712 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e683.x), mix((f32(((_e732 ^ (_e732 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e750 ^ (_e750 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e683.x), _e683.y), mix(mix((f32(((_e771 ^ (_e771 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e789 ^ (_e789 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e683.x), mix((f32(((_e808 ^ (_e808 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e826 ^ (_e826 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e683.x), _e683.y), _e683.z) * 0.65f) + (mix(mix(mix((f32(((_e856 ^ (_e856 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e874 ^ (_e874 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e845.x), mix((f32(((_e894 ^ (_e894 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e912 ^ (_e912 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e845.x), _e845.y), mix(mix((f32(((_e933 ^ (_e933 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e951 ^ (_e951 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e845.x), mix((f32(((_e970 ^ (_e970 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e988 ^ (_e988 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e845.x), _e845.y), _e845.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e659))));
                break;
            }
        }
        let _e1010 = phi_23326_;
        let _e1012 = local_47;
        let _e8924 = local_128;
        phi_24363_ = _e8924;
        phi_24289_ = _e1010;
        phi_23700_ = mix(_e622, ((_e581 * _e1012) * mix(vec3<f32>(1f, 1f, 1f), (_e586 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1010));
    }
    let _e1020 = phi_24363_;
    let _e1022 = phi_24289_;
    let _e1024 = phi_23700_;
    let _e1025 = global_10;
    let _e1026 = normalize(_e1025);
    let _e1029 = global_9.member_6[3u];
    let _e1030 = (_e1029 < -0.5f);
    phi_24172_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_23340_ = _e577;
    phi_23332_ = _e1026;
    if _e1030 {
        let _e1031 = textureSample(global_29, global_6, _e407);
        let _e1032 = global_11;
        let _e1033 = _e1032.xyz;
        let _e1036 = (_e1033 - (_e1026 * dot(_e1026, _e1033)));
        phi_23331_ = _e1026;
        if (dot(_e1036, _e1036) > 0.000000000001f) {
            let _e1039 = normalize(_e1036);
            let _e1042 = global_11[3u];
            phi_23331_ = normalize((((_e1039 * ((_e1031.x * 2f) - 1f)) + ((cross(_e1026, _e1039) * select(1f, -1f, (_e1042 < 0f))) * ((_e1031.y * 2f) - 1f))) + (_e1026 * ((_e1031.z * 2f) - 1f))));
        }
        let _e1062 = phi_23331_;
        phi_23358_ = _e577;
        if _e425 {
            let _e1063 = global_13;
            let _e1064 = global_14;
            let _e1065 = global_15;
            phi_23358_ = normalize((transpose(mat3x3<f32>(_e1063, _e1064, _e1065)) * _e1062));
        }
        let _e1071 = phi_23358_;
        phi_24172_ = _e1031;
        phi_23340_ = _e1071;
        phi_23332_ = _e1062;
    }
    let _e1073 = phi_24172_;
    let _e1075 = phi_23340_;
    let _e1077 = phi_23332_;
    let _e1080 = global_9.member_6[1u];
    let _e1081 = (_e1080 > 0.5f);
    if (_e1081 && _e425) {
        let _e1085 = global_9.member_7[1u];
        let _e1088 = ((_e1085 > 0.5f) && (_e1085 < 1.5f));
        let _e1090 = sign((_e1075 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_23464_ = vec3<f32>(0f, 0f, 0f);
        if (_e575.x > 0f) {
            let _e1093 = vec3(_e1088);
            let _e1094 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1093);
            let _e1095 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1093);
            let _e1097 = vec3<f32>(_e1090.x, 0f, 0f);
            let _e1100 = textureSampleGrad(global_16, global_6, _e573, _e571.xy, _e571.zw);
            let _e1103 = global_9.member_6[2u];
            if (_e1103 > 0.5f) {
                if (_e1103 > 1.5f) {
                    phi_23413_ = _e1100.xw;
                } else {
                    phi_23413_ = _e1100.xy;
                }
                let _e1109 = phi_23413_;
                let _e1111 = ((_e1109 * 2f) - vec2<f32>(1f, 1f));
                phi_23414_ = vec3<f32>(_e1111.x, _e1111.y, sqrt(clamp((1f - dot(_e1111, _e1111)), 0f, 1f)));
            } else {
                phi_23414_ = ((_e1100.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1123 = phi_23414_;
            let _e1126 = global_9.member_4[2u];
            let _e1128 = (_e1123.xy * _e1126);
            let _e1133 = vec3<f32>(_e1128.x, _e1123.y, _e1123.z);
            let _e1143 = (vec3<f32>(dot(_e1075, _e1094), dot(_e1075, _e1095), dot(_e1075, _e1097)) + vec3<f32>(0f, 0f, 1f));
            let _e1144 = (vec3<f32>(_e1133.x, _e1128.y, _e1133.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1150 = (((_e1143 * dot(_e1143, _e1144)) / vec3(_e1143.z)) - _e1144);
            phi_23464_ = ((((_e1094 * _e1150.x) + (_e1095 * _e1150.y)) + (_e1097 * _e1150.z)) * _e575.x);
        }
        let _e1161 = phi_23464_;
        phi_23513_ = _e1161;
        if (_e575.y > 0f) {
            let _e1165 = vec3((_e1085 > 1.5f));
            let _e1166 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1165);
            let _e1167 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1165);
            let _e1169 = vec3<f32>(0f, _e1090.y, 0f);
            let _e1172 = textureSampleGrad(global_16, global_6, _e569, _e567.xy, _e567.zw);
            let _e1175 = global_9.member_6[2u];
            if (_e1175 > 0.5f) {
                if (_e1175 > 1.5f) {
                    phi_23457_ = _e1172.xw;
                } else {
                    phi_23457_ = _e1172.xy;
                }
                let _e1181 = phi_23457_;
                let _e1183 = ((_e1181 * 2f) - vec2<f32>(1f, 1f));
                phi_23458_ = vec3<f32>(_e1183.x, _e1183.y, sqrt(clamp((1f - dot(_e1183, _e1183)), 0f, 1f)));
            } else {
                phi_23458_ = ((_e1172.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1195 = phi_23458_;
            let _e1198 = global_9.member_4[2u];
            let _e1200 = (_e1195.xy * _e1198);
            let _e1205 = vec3<f32>(_e1200.x, _e1195.y, _e1195.z);
            let _e1215 = (vec3<f32>(dot(_e1075, _e1166), dot(_e1075, _e1167), dot(_e1075, _e1169)) + vec3<f32>(0f, 0f, 1f));
            let _e1216 = (vec3<f32>(_e1205.x, _e1200.y, _e1205.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1222 = (((_e1215 * dot(_e1215, _e1216)) / vec3(_e1215.z)) - _e1216);
            phi_23513_ = (_e1161 + ((((_e1166 * _e1222.x) + (_e1167 * _e1222.y)) + (_e1169 * _e1222.z)) * _e575.y));
        }
        let _e1234 = phi_23513_;
        phi_23514_ = _e1234;
        if (_e575.z > 0f) {
            let _e1237 = vec3(_e1088);
            let _e1238 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1237);
            let _e1239 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1237);
            let _e1241 = vec3<f32>(0f, 0f, _e1090.z);
            let _e1244 = textureSampleGrad(global_16, global_6, _e565, _e563.xy, _e563.zw);
            let _e1247 = global_9.member_6[2u];
            if (_e1247 > 0.5f) {
                if (_e1247 > 1.5f) {
                    phi_23506_ = _e1244.xw;
                } else {
                    phi_23506_ = _e1244.xy;
                }
                let _e1253 = phi_23506_;
                let _e1255 = ((_e1253 * 2f) - vec2<f32>(1f, 1f));
                phi_23507_ = vec3<f32>(_e1255.x, _e1255.y, sqrt(clamp((1f - dot(_e1255, _e1255)), 0f, 1f)));
            } else {
                phi_23507_ = ((_e1244.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1267 = phi_23507_;
            let _e1270 = global_9.member_4[2u];
            let _e1272 = (_e1267.xy * _e1270);
            let _e1277 = vec3<f32>(_e1272.x, _e1267.y, _e1267.z);
            let _e1287 = (vec3<f32>(dot(_e1075, _e1238), dot(_e1075, _e1239), dot(_e1075, _e1241)) + vec3<f32>(0f, 0f, 1f));
            let _e1288 = (vec3<f32>(_e1277.x, _e1272.y, _e1277.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1294 = (((_e1287 * dot(_e1287, _e1288)) / vec3(_e1287.z)) - _e1288);
            phi_23514_ = (_e1234 + ((((_e1238 * _e1294.x) + (_e1239 * _e1294.y)) + (_e1241 * _e1294.z)) * _e575.z));
        }
        let _e1306 = phi_23514_;
        let _e1307 = global_13;
        let _e1308 = global_14;
        let _e1309 = global_15;
        let _e1312 = cross(_e1307, _e1308);
        phi_23518_ = normalize(((mat3x3<f32>(cross(_e1308, _e1309), cross(_e1309, _e1307), _e1312) * _e1306) * select(1f, -1f, (dot(_e1312, _e1309) < 0f))));
    } else {
        phi_23519_ = _e1077;
        if _e1081 {
            let _e1320 = global_11;
            let _e1321 = _e1320.xyz;
            let _e1324 = (_e1321 - (_e1077 * dot(_e1077, _e1321)));
            phi_23520_ = _e1077;
            if (dot(_e1324, _e1324) > 0.000000000001f) {
                let _e1327 = normalize(_e1324);
                let _e1330 = global_11[3u];
                let _e1334 = textureSample(global_16, global_6, _e421);
                let _e1337 = global_9.member_6[2u];
                if (_e1337 > 0.5f) {
                    if (_e1337 > 1.5f) {
                        phi_23334_ = _e1334.xw;
                    } else {
                        phi_23334_ = _e1334.xy;
                    }
                    let _e1343 = phi_23334_;
                    let _e1345 = ((_e1343 * 2f) - vec2<f32>(1f, 1f));
                    phi_23335_ = vec3<f32>(_e1345.x, _e1345.y, sqrt(clamp((1f - dot(_e1345, _e1345)), 0f, 1f)));
                } else {
                    phi_23335_ = ((_e1334.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1357 = phi_23335_;
                let _e1360 = global_9.member_4[2u];
                let _e1362 = (_e1357.xy * _e1360);
                phi_23520_ = normalize((((_e1327 * _e1362.x) + ((cross(_e1077, _e1327) * select(1f, -1f, (_e1330 < 0f))) * _e1362.y)) + (_e1077 * _e1357.z)));
            }
            let _e1373 = phi_23520_;
            phi_23519_ = _e1373;
        }
        let _e1375 = phi_23519_;
        phi_23518_ = _e1375;
    }
    let _e1377 = phi_23518_;
    let _e1380 = global_9.member_5[3u];
    let _e1381 = (_e1380 > 0.5f);
    if _e1381 {
        let _e1384 = global_9.member_1[2u];
        phi_23515_ = clamp(_e1384, 0f, 1f);
    } else {
        phi_23515_ = 0f;
    }
    let _e1387 = phi_23515_;
    phi_5794_ = _e1381;
    if _e1381 {
        let _e1388 = global_24;
        phi_5794_ = !(_e1388);
    }
    let _e1391 = phi_5794_;
    phi_23630_ = _e1377;
    if (_e1391 && (_e1387 <= 0f)) {
        phi_23630_ = -(_e1377);
    }
    let _e1396 = phi_23630_;
    let _e1398 = global.member_4;
    let _e1400 = normalize(_e1398.xyz);
    let _e1402 = global.member_6;
    let _e1403 = _e1402.xyz;
    let _e1404 = global_18;
    let _e1405 = (_e1403 - _e1404);
    let _e1406 = normalize(_e1405);
    let _e1408 = normalize((_e1400 + _e1406));
    let _e1409 = global_24;
    let _e1411 = (_e1026 * select(-1f, 1f, _e1409));
    let _e1413 = global_30[0u];
    let _e1414 = (_e1413 > 0.5f);
    let _e1417 = global.member_5[3u];
    phi_24472_ = 1f;
    phi_24429_ = _e1024;
    if ((_e1417 > 0.5f) && _e1414) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1423 = global.member_21[0u];
                let _e1424 = i32(_e1423);
                let _e1426 = global.member_20;
                let _e1431 = global.member_20[3u];
                let _e1432 = (dot(_e1426.xyz, _e1404) + _e1431);
                phi_23521_ = 0i;
                local_67 = _e1432;
                local_68 = _e1432;
                local_69 = _e1432;
                loop {
                    let _e1434 = phi_23521_;
                    local_48 = _e1434;
                    local_49 = _e1434;
                    local_50 = _e1434;
                    local_51 = _e1434;
                    local_52 = _e1434;
                    local_53 = _e1434;
                    local_54 = _e1434;
                    local_59 = _e1434;
                    local_60 = _e1434;
                    local_61 = _e1434;
                    let _e1436 = (_e1434 < (_e1424 - 1i));
                    phi_8058_ = _e1436;
                    if _e1436 {
                        let _e1439 = global.member_16[_e1434];
                        phi_8058_ = (_e1432 > _e1439);
                    }
                    let _e1442 = phi_8058_;
                    if _e1442 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_23521_ = (_e1434 + 1i);
                    }
                }
                let _e1446 = local_48;
                let _e1448 = global.member_16[_e1446];
                if (_e1432 > _e1448) {
                    phi_23599_ = vec3<f32>(1f, 1f, 1f);
                    phi_23598_ = 1f;
                    break;
                }
                let _e1450 = dot(_e1411, _e1400);
                let _e1454 = sqrt(max((1f - (_e1450 * _e1450)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1458 = global.member_25[2u];
                        let _e1459 = (_e1458 <= 0f);
                        local_55 = _e1458;
                        local_62 = _e1459;
                        local_63 = _e1458;
                        if _e1459 {
                            let _e1462 = global.member_22[2u];
                            phi_23523_ = _e1462;
                            break;
                        }
                        let _e1465 = global.member_14[0i];
                        let _e1468 = local_49;
                        let _e1470 = global.member_14[_e1468];
                        let _e1490 = global.member_25[3u];
                        phi_23523_ = max((_e1490 * (length(vec3<f32>(_e1470[0].x, _e1470[1].x, _e1470[2].x)) / length(vec3<f32>(_e1465[0].x, _e1465[1].x, _e1465[2].x)))), min(_e1490, 1f));
                        break;
                    }
                }
                let _e1495 = phi_23523_;
                let _e1498 = local_50;
                let _e1500 = global.member_18[_e1498];
                let _e1505 = (_e1404 + (_e1411 * (_e1500 * (1f + (_e1495 * _e1454)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1509 = local_51;
                        let _e1511 = global.member_14[_e1509];
                        let _e1516 = (_e1511 * vec4<f32>(_e1505.x, _e1505.y, _e1505.z, 1f));
                        let _e1518 = (_e1516.x < 0f);
                        phi_8248_ = _e1518;
                        if !(_e1518) {
                            phi_8248_ = (_e1516.x > 1f);
                        }
                        let _e1522 = phi_8248_;
                        phi_8255_ = _e1522;
                        if !(_e1522) {
                            phi_8255_ = (_e1516.y < 0f);
                        }
                        let _e1527 = phi_8255_;
                        phi_8262_ = _e1527;
                        if !(_e1527) {
                            phi_8262_ = (_e1516.y > 1f);
                        }
                        let _e1532 = phi_8262_;
                        if _e1532 {
                            phi_23541_ = 1f;
                            break;
                        }
                        let _e1534 = local_52;
                        let _e1538 = local_53;
                        let _e1544 = global.member_23;
                        let _e1545 = _e1544.xy;
                        let _e1546 = (vec2<f32>(f32((_e1534 & 1i)), f32((_e1538 >> bitcast<u32>(1i)))) * _e1545);
                        let _e1551 = local_54;
                        let _e1553 = global.member_19[_e1551];
                        let _e1554 = (min(_e1516.z, 1f) - _e1553);
                        let _e1557 = (_e1546 + (_e1516.xy * _e1545));
                        let _e1559 = global.member_22;
                        let _e1560 = _e1559.xy;
                        let _e1561 = (_e1560 * 0.5f);
                        let _e1562 = (_e1546 + _e1561);
                        let _e1564 = ((_e1546 + _e1545) - _e1561);
                        let _e1569 = vec4<f32>(_e1562.x, _e1562.y, _e1564.x, _e1564.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1572 = local_55;
                                let _e1573 = i32(_e1572);
                                if (_e1573 > 0i) {
                                    let _e1576 = global_3;
                                    let _e1580 = global.member_10[3u];
                                    let _e1588 = (fract((52.982918f * fract(dot((_e1576.xy + vec2((5.588238f * _e1580))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_23540_ = vec2<f32>(cos(_e1588), sin(_e1588));
                                    phi_23538_ = 0f;
                                    phi_23537_ = 0f;
                                    phi_23536_ = 0i;
                                    loop {
                                        let _e1595 = phi_23540_;
                                        let _e1597 = phi_23538_;
                                        let _e1599 = phi_23537_;
                                        let _e1601 = phi_23536_;
                                        local_56 = _e1599;
                                        local_57 = _e1597;
                                        if (_e1601 < _e1573) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1605 = ((f32(_e1601) + 0.5f) * (1f / f32(_e1573)));
                                            let _e1609 = (1f - (0.5f * _e1605));
                                            let _e1614 = clamp((_e1557 + ((_e1595 * sqrt(_e1605)) * (_e1560 * _e1495))), _e1569.xy, _e1569.zw);
                                            let _e1619 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1614.x, _e1614.y, _e1554).xy, _e1554);
                                            phi_23540_ = vec2<f32>(((_e1595.x * -0.7373688f) - (_e1595.y * 0.6754903f)), ((_e1595.x * 0.6754903f) + (_e1595.y * -0.7373688f)));
                                            phi_23538_ = (_e1597 + _e1609);
                                            phi_23537_ = (_e1599 + (_e1609 * _e1619));
                                            phi_23536_ = (_e1601 + 1i);
                                        }
                                    }
                                    let _e1634 = local_56;
                                    let _e1636 = local_57;
                                    phi_23539_ = (_e1634 / _e1636);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1641 = global.member_22[2u];
                                        let _e1642 = i32(_e1641);
                                        if (_e1642 <= 0i) {
                                            let _e1646 = clamp(_e1557, _e1569.xy, _e1569.zw);
                                            let _e1651 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1646.x, _e1646.y, _e1554).xy, _e1554);
                                            phi_23535_ = _e1651;
                                            break;
                                        }
                                        let _e1653 = ((_e1557 / _e1560) + vec2<f32>(0.5f, 0.5f));
                                        let _e1654 = floor(_e1653);
                                        let _e1655 = (_e1653 - _e1654);
                                        let _e1657 = (_e1642 == 1i);
                                        if _e1657 {
                                            let _e1658 = (_e1655 * 2f);
                                            local_43[0i] = (vec2<f32>(3f, 3f) - _e1658);
                                            local_43[1i] = (vec2<f32>(1f, 1f) + _e1658);
                                            let _e1664 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(2f, 2f) - _e1655) / _e1664) - vec2<f32>(1f, 1f));
                                            let _e1668 = local_43[1i];
                                            local_44[1i] = ((_e1655 / _e1668) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1672 = (_e1655 * 3f);
                                            local_43[0i] = (vec2<f32>(4f, 4f) - _e1672);
                                            local_43[1i] = vec2<f32>(7f, 7f);
                                            local_43[2i] = (vec2<f32>(1f, 1f) + _e1672);
                                            let _e1680 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(3f, 3f) - (_e1655 * 2f)) / _e1680) - vec2<f32>(2f, 2f));
                                            let _e1685 = local_43[1i];
                                            local_44[1i] = ((vec2<f32>(3f, 3f) + _e1655) / _e1685);
                                            let _e1688 = local_43[2i];
                                            local_44[2i] = ((_e1655 / _e1688) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1693 = select(3i, 2i, _e1657);
                                        phi_23528_ = 0f;
                                        phi_23525_ = 0i;
                                        loop {
                                            let _e1695 = phi_23528_;
                                            let _e1697 = phi_23525_;
                                            local_58 = _e1695;
                                            if (_e1697 < _e1693) {
                                                phi_23534_ = _e1695;
                                                phi_23531_ = 0i;
                                                loop {
                                                    let _e1700 = phi_23534_;
                                                    let _e1702 = phi_23531_;
                                                    local_129 = _e1700;
                                                    if (_e1702 < _e1693) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1706 = local_44[_e1702][0u];
                                                        let _e1709 = local_44[_e1697][1u];
                                                        let _e1715 = clamp((_e1560 * ((_e1654 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1706, _e1709))), _e1569.xy, _e1569.zw);
                                                        let _e1718 = local_43[_e1702][0u];
                                                        let _e1721 = local_43[_e1697][1u];
                                                        let _e1727 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1715.x, _e1715.y, _e1554).xy, _e1554);
                                                        phi_23534_ = (_e1700 + ((_e1718 * _e1721) * _e1727));
                                                        phi_23531_ = (_e1702 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e8971 = local_129;
                                                phi_23528_ = _e8971;
                                                phi_23525_ = (_e1697 + 1i);
                                            }
                                        }
                                        let _e1733 = local_58;
                                        phi_23535_ = (_e1733 * select(0.0069444445f, 0.0625f, _e1657));
                                        break;
                                    }
                                }
                                let _e1736 = phi_23535_;
                                phi_23539_ = _e1736;
                                break;
                            }
                        }
                        let _e1738 = phi_23539_;
                        phi_23541_ = _e1738;
                        break;
                    }
                }
                let _e1740 = phi_23541_;
                local_45 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1742 = local_59;
                let _e1744 = local_45[_e1742];
                let _e1747 = local_60;
                let _e1749 = global.member_17[_e1747];
                phi_23596_ = _e1740;
                phi_23593_ = _e1744;
                if (_e1432 > _e1749) {
                    let _e1753 = ((_e1432 - _e1749) / (_e1448 - _e1749));
                    let _e1755 = local_61;
                    let _e1756 = (_e1755 + 1i);
                    if (_e1756 < _e1424) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1760 = local_62;
                                if _e1760 {
                                    let _e1763 = global.member_22[2u];
                                    phi_23552_ = _e1763;
                                    break;
                                }
                                let _e1766 = global.member_14[0i];
                                let _e1769 = global.member_14[_e1756];
                                let _e1789 = global.member_25[3u];
                                phi_23552_ = max((_e1789 * (length(vec3<f32>(_e1769[0].x, _e1769[1].x, _e1769[2].x)) / length(vec3<f32>(_e1766[0].x, _e1766[1].x, _e1766[2].x)))), min(_e1789, 1f));
                                break;
                            }
                        }
                        let _e1794 = phi_23552_;
                        let _e1797 = global.member_18[_e1756];
                        let _e1802 = (_e1404 + (_e1411 * (_e1797 * (1f + (_e1794 * _e1454)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1806 = global.member_14[_e1756];
                                let _e1811 = (_e1806 * vec4<f32>(_e1802.x, _e1802.y, _e1802.z, 1f));
                                let _e1813 = (_e1811.x < 0f);
                                phi_8734_ = _e1813;
                                if !(_e1813) {
                                    phi_8734_ = (_e1811.x > 1f);
                                }
                                let _e1817 = phi_8734_;
                                phi_8741_ = _e1817;
                                if !(_e1817) {
                                    phi_8741_ = (_e1811.y < 0f);
                                }
                                let _e1822 = phi_8741_;
                                phi_8748_ = _e1822;
                                if !(_e1822) {
                                    phi_8748_ = (_e1811.y > 1f);
                                }
                                let _e1827 = phi_8748_;
                                if _e1827 {
                                    phi_23571_ = 1f;
                                    break;
                                }
                                let _e1835 = global.member_23;
                                let _e1836 = _e1835.xy;
                                let _e1837 = (vec2<f32>(f32((_e1756 & 1i)), f32((_e1756 >> bitcast<u32>(1i)))) * _e1836);
                                let _e1842 = global.member_19[_e1756];
                                let _e1843 = (min(_e1811.z, 1f) - _e1842);
                                let _e1846 = (_e1837 + (_e1811.xy * _e1836));
                                let _e1848 = global.member_22;
                                let _e1849 = _e1848.xy;
                                let _e1850 = (_e1849 * 0.5f);
                                let _e1851 = (_e1837 + _e1850);
                                let _e1853 = ((_e1837 + _e1836) - _e1850);
                                let _e1858 = vec4<f32>(_e1851.x, _e1851.y, _e1853.x, _e1853.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1861 = local_63;
                                        let _e1862 = i32(_e1861);
                                        if (_e1862 > 0i) {
                                            let _e1865 = global_3;
                                            let _e1869 = global.member_10[3u];
                                            let _e1877 = (fract((52.982918f * fract(dot((_e1865.xy + vec2((5.588238f * _e1869))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_23570_ = vec2<f32>(cos(_e1877), sin(_e1877));
                                            phi_23568_ = 0f;
                                            phi_23567_ = 0f;
                                            phi_23566_ = 0i;
                                            loop {
                                                let _e1884 = phi_23570_;
                                                let _e1886 = phi_23568_;
                                                let _e1888 = phi_23567_;
                                                let _e1890 = phi_23566_;
                                                local_64 = _e1888;
                                                local_65 = _e1886;
                                                if (_e1890 < _e1862) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1894 = ((f32(_e1890) + 0.5f) * (1f / f32(_e1862)));
                                                    let _e1898 = (1f - (0.5f * _e1894));
                                                    let _e1903 = clamp((_e1846 + ((_e1884 * sqrt(_e1894)) * (_e1849 * _e1794))), _e1858.xy, _e1858.zw);
                                                    let _e1908 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1903.x, _e1903.y, _e1843).xy, _e1843);
                                                    phi_23570_ = vec2<f32>(((_e1884.x * -0.7373688f) - (_e1884.y * 0.6754903f)), ((_e1884.x * 0.6754903f) + (_e1884.y * -0.7373688f)));
                                                    phi_23568_ = (_e1886 + _e1898);
                                                    phi_23567_ = (_e1888 + (_e1898 * _e1908));
                                                    phi_23566_ = (_e1890 + 1i);
                                                }
                                            }
                                            let _e1923 = local_64;
                                            let _e1925 = local_65;
                                            phi_23569_ = (_e1923 / _e1925);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1930 = global.member_22[2u];
                                                let _e1931 = i32(_e1930);
                                                if (_e1931 <= 0i) {
                                                    let _e1935 = clamp(_e1846, _e1858.xy, _e1858.zw);
                                                    let _e1940 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1935.x, _e1935.y, _e1843).xy, _e1843);
                                                    phi_23565_ = _e1940;
                                                    break;
                                                }
                                                let _e1942 = ((_e1846 / _e1849) + vec2<f32>(0.5f, 0.5f));
                                                let _e1943 = floor(_e1942);
                                                let _e1944 = (_e1942 - _e1943);
                                                let _e1946 = (_e1931 == 1i);
                                                if _e1946 {
                                                    let _e1947 = (_e1944 * 2f);
                                                    local_41[0i] = (vec2<f32>(3f, 3f) - _e1947);
                                                    local_41[1i] = (vec2<f32>(1f, 1f) + _e1947);
                                                    let _e1953 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(2f, 2f) - _e1944) / _e1953) - vec2<f32>(1f, 1f));
                                                    let _e1957 = local_41[1i];
                                                    local_42[1i] = ((_e1944 / _e1957) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1961 = (_e1944 * 3f);
                                                    local_41[0i] = (vec2<f32>(4f, 4f) - _e1961);
                                                    local_41[1i] = vec2<f32>(7f, 7f);
                                                    local_41[2i] = (vec2<f32>(1f, 1f) + _e1961);
                                                    let _e1969 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(3f, 3f) - (_e1944 * 2f)) / _e1969) - vec2<f32>(2f, 2f));
                                                    let _e1974 = local_41[1i];
                                                    local_42[1i] = ((vec2<f32>(3f, 3f) + _e1944) / _e1974);
                                                    let _e1977 = local_41[2i];
                                                    local_42[2i] = ((_e1944 / _e1977) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1982 = select(3i, 2i, _e1946);
                                                phi_23558_ = 0f;
                                                phi_23555_ = 0i;
                                                loop {
                                                    let _e1984 = phi_23558_;
                                                    let _e1986 = phi_23555_;
                                                    local_66 = _e1984;
                                                    if (_e1986 < _e1982) {
                                                        phi_23564_ = _e1984;
                                                        phi_23561_ = 0i;
                                                        loop {
                                                            let _e1989 = phi_23564_;
                                                            let _e1991 = phi_23561_;
                                                            local_130 = _e1989;
                                                            if (_e1991 < _e1982) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1995 = local_42[_e1991][0u];
                                                                let _e1998 = local_42[_e1986][1u];
                                                                let _e2004 = clamp((_e1849 * ((_e1943 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1995, _e1998))), _e1858.xy, _e1858.zw);
                                                                let _e2007 = local_41[_e1991][0u];
                                                                let _e2010 = local_41[_e1986][1u];
                                                                let _e2016 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2004.x, _e2004.y, _e1843).xy, _e1843);
                                                                phi_23564_ = (_e1989 + ((_e2007 * _e2010) * _e2016));
                                                                phi_23561_ = (_e1991 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8996 = local_130;
                                                        phi_23558_ = _e8996;
                                                        phi_23555_ = (_e1986 + 1i);
                                                    }
                                                }
                                                let _e2022 = local_66;
                                                phi_23565_ = (_e2022 * select(0.0069444445f, 0.0625f, _e1946));
                                                break;
                                            }
                                        }
                                        let _e2025 = phi_23565_;
                                        phi_23569_ = _e2025;
                                        break;
                                    }
                                }
                                let _e2027 = phi_23569_;
                                phi_23571_ = _e2027;
                                break;
                            }
                        }
                        let _e2029 = phi_23571_;
                        local_46 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2032 = local_46[_e1756];
                        phi_23597_ = mix(_e1740, _e2029, _e1753);
                        phi_23594_ = mix(_e1744, _e2032, vec3(_e1753));
                    } else {
                        phi_23597_ = mix(_e1740, 1f, _e1753);
                        phi_23594_ = _e1744;
                    }
                    let _e2037 = phi_23597_;
                    let _e2039 = phi_23594_;
                    phi_23596_ = _e2037;
                    phi_23593_ = _e2039;
                }
                let _e2041 = phi_23596_;
                let _e2043 = phi_23593_;
                let _e2046 = global.member_22[3u];
                phi_23599_ = select(vec3<f32>(1f, 1f, 1f), _e2043, vec3((_e2046 > 0.5f)));
                phi_23598_ = _e2041;
                break;
            }
        }
        let _e2051 = phi_23599_;
        let _e2053 = phi_23598_;
        phi_24473_ = _e2053;
        if (_e2053 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2057 = smoothstep(0f, 0.05f, dot(_e1396, _e1400));
                    let _e2060 = global.member_21[1u];
                    if ((_e2060 < 0.5f) || (_e2057 <= 0f)) {
                        phi_23679_ = 1f;
                        break;
                    }
                    let _e2066 = global.member_24[3u];
                    let _e2067 = i32(_e2066);
                    let _e2068 = global_3;
                    let _e2070 = vec2<i32>(_e2068.xy);
                    let _e2080 = i32(_e2060);
                    let _e2082 = local_67;
                    let _e2086 = local_68;
                    phi_23659_ = 0f;
                    phi_23658_ = 255f;
                    phi_23657_ = 0f;
                    phi_23656_ = -1i;
                    phi_23666_ = (0.1f * _e2086);
                    loop {
                        let _e2089 = phi_23659_;
                        let _e2091 = phi_23658_;
                        let _e2093 = phi_23657_;
                        let _e2095 = phi_23656_;
                        let _e2097 = phi_23666_;
                        local_70 = _e2093;
                        local_71 = _e2093;
                        local_72 = _e2089;
                        local_73 = _e2091;
                        if (_e2095 <= 1i) {
                            phi_23674_ = _e2093;
                            phi_23670_ = _e2089;
                            phi_23665_ = _e2097;
                            phi_23661_ = -1i;
                            phi_25745_ = _e2091;
                            loop {
                                let _e2100 = phi_23674_;
                                let _e2102 = phi_23670_;
                                let _e2104 = phi_23665_;
                                let _e2106 = phi_23661_;
                                let _e2108 = phi_25745_;
                                local_131 = _e2102;
                                local_132 = _e2108;
                                local_133 = _e2100;
                                local_134 = _e2104;
                                if (_e2106 <= 1i) {
                                    let _e2111 = ((_e2070 >> bitcast<vec2<u32>>(vec2(_e2067))) + vec2<i32>(_e2106, _e2095));
                                    let _e2113 = (_e2111.x < 0i);
                                    phi_9237_ = _e2113;
                                    if !(_e2113) {
                                        phi_9237_ = (_e2111.y < 0i);
                                    }
                                    let _e2118 = phi_9237_;
                                    phi_9245_ = _e2118;
                                    if !(_e2118) {
                                        phi_9245_ = (_e2111.x >= _e2080);
                                    }
                                    let _e2122 = phi_9245_;
                                    if _e2122 {
                                        phi_25757_ = _e2100;
                                        phi_25756_ = _e2102;
                                        phi_25754_ = _e2104;
                                        phi_25746_ = _e2108;
                                        continue;
                                    }
                                    let _e2127 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2070) / vec2(f32((1i << bitcast<u32>(_e2067))))) - vec2<f32>(_e2111)))), vec2<f32>(0f, 0f));
                                    let _e2130 = (_e2127.x * _e2127.y);
                                    let _e2136 = global_4.member[((_e2111.y * _e2080) + _e2111.x)];
                                    let _e2140 = local_69;
                                    let _e2142 = abs((bitcast<f32>((_e2136 & 4294967040u)) - _e2140));
                                    let _e2143 = (_e2142 < _e2104);
                                    phi_25749_ = _e2108;
                                    if _e2143 {
                                        phi_25749_ = f32((_e2136 & 255u));
                                    }
                                    let _e2147 = phi_25749_;
                                    let _e2148 = select(_e2104, _e2142, _e2143);
                                    if ((_e2130 <= 0f) || (_e2142 > ((0.005f * _e2082) + 0.001f))) {
                                        phi_25757_ = _e2100;
                                        phi_25756_ = _e2102;
                                        phi_25754_ = _e2148;
                                        phi_25746_ = _e2147;
                                        continue;
                                    }
                                    phi_25757_ = (_e2100 + _e2130);
                                    phi_25756_ = (_e2102 + (_e2130 * f32((_e2136 & 255u))));
                                    phi_25754_ = _e2148;
                                    phi_25746_ = _e2147;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2158 = phi_25757_;
                                    let _e2160 = phi_25756_;
                                    let _e2162 = phi_25754_;
                                    let _e2164 = phi_25746_;
                                    phi_23674_ = _e2158;
                                    phi_23670_ = _e2160;
                                    phi_23665_ = _e2162;
                                    phi_23661_ = (_e2106 + 1i);
                                    phi_25745_ = _e2164;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9014 = local_131;
                            phi_23659_ = _e9014;
                            let _e9017 = local_132;
                            phi_23658_ = _e9017;
                            let _e9020 = local_133;
                            phi_23657_ = _e9020;
                            phi_23656_ = (_e2095 + 1i);
                            let _e9024 = local_134;
                            phi_23666_ = _e9024;
                        }
                    }
                    let _e2168 = local_70;
                    if (_e2168 > 0f) {
                        let _e2171 = local_71;
                        let _e2174 = local_72;
                        phi_23660_ = (_e2174 / (255f * _e2171));
                    } else {
                        let _e2177 = local_73;
                        phi_23660_ = (_e2177 * 0.003921569f);
                    }
                    let _e2180 = phi_23660_;
                    phi_23679_ = mix(1f, _e2180, _e2057);
                    break;
                }
            }
            let _e2183 = phi_23679_;
            phi_24473_ = (_e2053 * _e2183);
        }
        let _e2186 = phi_24473_;
        phi_24472_ = _e2186;
        phi_24429_ = (_e1024 * _e2051);
    }
    let _e2189 = phi_24472_;
    let _e2191 = phi_24429_;
    let _e2193 = global.member_5;
    let _e2197 = global.member_4[3u];
    let _e2198 = (_e2193.xyz * _e2197);
    if (_e1029 > 0.5f) {
        phi_24119_ = 1f;
    } else {
        let _e2202 = global_9.member_4[3u];
        if _e425 {
            phi_24012_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e575.x > 0f) {
                let _e2207 = textureSampleGrad(global_29, global_6, _e573, _e571.xy, _e571.zw);
                phi_24012_ = (_e2207 * _e575.x);
            }
            let _e2210 = phi_24012_;
            phi_24116_ = _e2210;
            if (_e575.y > 0f) {
                let _e2215 = textureSampleGrad(global_29, global_6, _e569, _e567.xy, _e567.zw);
                phi_24116_ = (_e2210 + (_e2215 * _e575.y));
            }
            let _e2219 = phi_24116_;
            phi_24117_ = _e2219;
            if (_e575.z > 0f) {
                let _e2224 = textureSampleGrad(global_29, global_6, _e565, _e563.xy, _e563.zw);
                phi_24117_ = (_e2219 + (_e2224 * _e575.z));
            }
            let _e2228 = phi_24117_;
            phi_24118_ = _e2228;
        } else {
            let _e2229 = textureSample(global_29, global_6, _e421);
            phi_24118_ = _e2229;
        }
        let _e2231 = phi_24118_;
        phi_24119_ = (1f + (_e2202 * (_e2231.x - 1f)));
    }
    let _e2237 = phi_24119_;
    phi_24226_ = _e2237;
    if _e1030 {
        let _e2240 = global_9.member_4[3u];
        if _e425 {
            phi_24144_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e575.x > 0f) {
                let _e2245 = textureSampleGrad(global_31, global_6, _e573, _e571.xy, _e571.zw);
                phi_24144_ = (_e2245 * _e575.x);
            }
            let _e2248 = phi_24144_;
            phi_24156_ = _e2248;
            if (_e575.y > 0f) {
                let _e2253 = textureSampleGrad(global_31, global_6, _e569, _e567.xy, _e567.zw);
                phi_24156_ = (_e2248 + (_e2253 * _e575.y));
            }
            let _e2257 = phi_24156_;
            phi_24157_ = _e2257;
            if (_e575.z > 0f) {
                let _e2262 = textureSampleGrad(global_31, global_6, _e565, _e563.xy, _e563.zw);
                phi_24157_ = (_e2257 + (_e2262 * _e575.z));
            }
            let _e2266 = phi_24157_;
            phi_24158_ = _e2266;
        } else {
            let _e2267 = textureSample(global_31, global_6, _e421);
            phi_24158_ = _e2267;
        }
        let _e2269 = phi_24158_;
        phi_24226_ = ((1f + (_e2240 * (_e2269.x - 1f))) * _e1073.w);
    }
    let _e2277 = phi_24226_;
    let _e2279 = global_11[3u];
    let _e2280 = abs(_e2279);
    phi_24487_ = _e2277;
    if (_e2280 > 0f) {
        phi_24487_ = (_e2277 * min(_e2280, 1f));
    }
    let _e2285 = phi_24487_;
    if !(_e1381) {
        let _e2287 = dot(_e1396, _e1400);
        let _e2294 = global_9.member_1[3u];
        let _e2298 = global_9.member_1[2u];
        let _e2305 = global.member_29[0u];
        if (_e2305 > 0.5f) {
            let _e2308 = global.member_29;
            let _e2315 = ((_e2308.z * _e1396.x) - (_e2308.w * _e1396.z));
            let _e2319 = ((_e2308.w * _e1396.x) + (_e2308.z * _e1396.z));
            let _e2323 = (1.092548f * _e2315);
            local_40 = array<f32, 9>(0.282095f, (0.488603f * _e1396.y), (0.488603f * _e2319), (0.488603f * _e2315), (_e2323 * _e1396.y), ((1.092548f * _e1396.y) * _e2319), (0.315392f * (((3f * _e2319) * _e2319) - 1f)), (_e2323 * _e2319), (0.546274f * ((_e2315 * _e2315) - (_e1396.y * _e1396.y))));
            phi_25187_ = vec3<f32>(0f, 0f, 0f);
            phi_25186_ = 0i;
            loop {
                let _e2338 = phi_25187_;
                let _e2340 = phi_25186_;
                local_74 = _e2338;
                if (_e2340 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2344 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2340, 0i)), 0i);
                    let _e2347 = local_40[_e2340];
                    phi_25187_ = (_e2338 + (_e2344.xyz * _e2347));
                    phi_25186_ = (_e2340 + 1i);
                }
            }
            let _e2352 = local_74;
            let _e2356 = global.member_29[1u];
            phi_25188_ = (max(_e2352, vec3<f32>(0f, 0f, 0f)) * _e2356);
        } else {
            let _e2359 = global.member_9;
            let _e2362 = global.member_8;
            let _e2371 = global.member_8[3u];
            phi_25188_ = (mix(_e2359.xyz, _e2362.xyz, vec3(((_e1396.y * 0.5f) + 0.5f))) * _e2371);
        }
        let _e2374 = phi_25188_;
        let _e2380 = ((_e2191 * ((_e2374 * _e2285) + ((_e2198 * max(_e2287, 0f)) * _e2189))) + ((_e2198 * ((pow(max(dot(_e1396, _e1408), 0f), _e2294) * _e2298) * step(0f, _e2287))) * _e2189));
        let _e2383 = global.member_13[3u];
        phi_25197_ = _e2380;
        if (_e2383 > 0.5f) {
            let _e2386 = global.member_11;
            let _e2391 = global.member_11[3u];
            let _e2393 = global_3;
            let _e2394 = _e2393.xy;
            let _e2396 = global.member_12;
            let _e2401 = global.member_13;
            let _e2404 = clamp(floor((_e2394 * _e2396.xy)), vec2<f32>(0f, 0f), (_e2401.xy - vec2<f32>(1f, 1f)));
            let _e2409 = global.member_12[2u];
            let _e2413 = global.member_12[3u];
            let _e2418 = global.member_13[2u];
            let _e2423 = global.member_13[1u];
            let _e2429 = global.member_13[0u];
            let _e2433 = u32(((((clamp(floor(((log2(max((dot(_e2386.xyz, _e1404) + _e2391), 0.000001f)) * _e2409) + _e2413)), 0f, (_e2418 - 1f)) * _e2423) + _e2404.y) * _e2429) + _e2404.x));
            let _e2440 = global_21.member[(_e2433 >> bitcast<u32>(2i))][(_e2433 & 3u)];
            let _e2441 = (_e2440 & 65535u);
            phi_25198_ = _e2380;
            phi_25195_ = _e2441;
            loop {
                let _e2445 = phi_25198_;
                let _e2447 = phi_25195_;
                local_138 = _e2445;
                if (_e2447 < (_e2441 + (_e2440 >> bitcast<u32>(16i)))) {
                    let _e2450 = (_e2447 / 3u);
                    let _e2457 = global_22.member[(_e2450 >> bitcast<u32>(2i))][(_e2450 & 3u)];
                    let _e2463 = ((_e2457 >> bitcast<u32>(((_e2447 - (_e2450 * 3u)) * 10u))) & 1023u);
                    let _e2466 = global_17.member[_e2463];
                    let _e2468 = (_e2466.xyz - _e1404);
                    let _e2469 = dot(_e2468, _e2468);
                    let _e2471 = (_e2469 * _e2466.w);
                    let _e2474 = clamp((1f - (_e2471 * _e2471)), 0f, 1f);
                    let _e2477 = (_e2468 * inverseSqrt(max(_e2469, 0.00000001f)));
                    let _e2480 = global_19.member[_e2463];
                    let _e2483 = global_20.member[_e2463];
                    let _e2491 = clamp(((dot(-(_e2477), _e2483.xyz) * _e2480.w) + _e2483.w), 0f, 1f);
                    let _e2498 = (_e2480.xyz * ((((_e2474 * _e2474) * _e2491) * _e2491) / max(_e2469, 0.0001f)));
                    phi_25700_ = _e2498;
                    if _e1414 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2502 = global.member_21[2u];
                                let _e2503 = u32(_e2502);
                                if (_e2463 < _e2503) {
                                    let _e2507 = global.member_26[_e2463];
                                    let _e2510 = global.member_15[_e2463];
                                    let _e2519 = (_e2507.z * max((_e2510 * vec4<f32>(_e1404.x, _e1404.y, _e1404.z, 1f)).w, 0f));
                                    let _e2522 = global.member_25[0u];
                                    let _e2528 = global.member_25[1u];
                                    let _e2531 = ((_e1404 + (_e1411 * (_e2519 * _e2522))) + (_e2477 * (_e2519 * _e2528)));
                                    let _e2536 = (_e2510 * vec4<f32>(_e2531.x, _e2531.y, _e2531.z, 1f));
                                    if (_e2536.w <= 0f) {
                                        phi_25634_ = 1f;
                                        break;
                                    }
                                    let _e2541 = (_e2536.xyz / vec3(_e2536.w));
                                    let _e2543 = (_e2541.x < 0f);
                                    phi_9849_ = _e2543;
                                    if !(_e2543) {
                                        phi_9849_ = (_e2541.x > 1f);
                                    }
                                    let _e2547 = phi_9849_;
                                    phi_9856_ = _e2547;
                                    if !(_e2547) {
                                        phi_9856_ = (_e2541.y < 0f);
                                    }
                                    let _e2552 = phi_9856_;
                                    phi_9863_ = _e2552;
                                    if !(_e2552) {
                                        phi_9863_ = (_e2541.y > 1f);
                                    }
                                    let _e2557 = phi_9863_;
                                    phi_9870_ = _e2557;
                                    if !(_e2557) {
                                        phi_9870_ = (_e2541.z > 1f);
                                    }
                                    let _e2562 = phi_9870_;
                                    if _e2562 {
                                        phi_25634_ = 1f;
                                        break;
                                    }
                                    let _e2565 = _e2507.xy;
                                    let _e2567 = global.member_23;
                                    let _e2568 = _e2567.zw;
                                    let _e2571 = global.member_25[3u];
                                    let _e2573 = (_e2565 + (_e2541.xy * _e2568));
                                    let _e2575 = global.member_22;
                                    let _e2576 = _e2575.xy;
                                    let _e2577 = (_e2576 * 0.5f);
                                    let _e2578 = (_e2565 + _e2577);
                                    let _e2580 = ((_e2565 + _e2568) - _e2577);
                                    let _e2585 = vec4<f32>(_e2578.x, _e2578.y, _e2580.x, _e2580.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2589 = global.member_25[2u];
                                            let _e2590 = i32(_e2589);
                                            if (_e2590 > 0i) {
                                                let _e2595 = global.member_10[3u];
                                                let _e2603 = (fract((52.982918f * fract(dot((_e2394 + vec2((5.588238f * _e2595))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25633_ = vec2<f32>(cos(_e2603), sin(_e2603));
                                                phi_25631_ = 0f;
                                                phi_25630_ = 0f;
                                                phi_25629_ = 0i;
                                                loop {
                                                    let _e2610 = phi_25633_;
                                                    let _e2612 = phi_25631_;
                                                    let _e2614 = phi_25630_;
                                                    let _e2616 = phi_25629_;
                                                    local_75 = _e2614;
                                                    local_76 = _e2612;
                                                    if (_e2616 < _e2590) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2620 = ((f32(_e2616) + 0.5f) * (1f / f32(_e2590)));
                                                        let _e2624 = (1f - (0.5f * _e2620));
                                                        let _e2629 = clamp((_e2573 + ((_e2610 * sqrt(_e2620)) * (_e2576 * _e2571))), _e2585.xy, _e2585.zw);
                                                        let _e2634 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2629.x, _e2629.y, _e2541.z).xy, _e2541.z);
                                                        phi_25633_ = vec2<f32>(((_e2610.x * -0.7373688f) - (_e2610.y * 0.6754903f)), ((_e2610.x * 0.6754903f) + (_e2610.y * -0.7373688f)));
                                                        phi_25631_ = (_e2612 + _e2624);
                                                        phi_25630_ = (_e2614 + (_e2624 * _e2634));
                                                        phi_25629_ = (_e2616 + 1i);
                                                    }
                                                }
                                                let _e2649 = local_75;
                                                let _e2651 = local_76;
                                                phi_25632_ = (_e2649 / _e2651);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2656 = global.member_22[2u];
                                                    let _e2657 = i32(_e2656);
                                                    if (_e2657 <= 0i) {
                                                        let _e2661 = clamp(_e2573, _e2585.xy, _e2585.zw);
                                                        let _e2666 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2661.x, _e2661.y, _e2541.z).xy, _e2541.z);
                                                        phi_25628_ = _e2666;
                                                        break;
                                                    }
                                                    let _e2668 = ((_e2573 / _e2576) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2669 = floor(_e2668);
                                                    let _e2670 = (_e2668 - _e2669);
                                                    let _e2672 = (_e2657 == 1i);
                                                    if _e2672 {
                                                        let _e2673 = (_e2670 * 2f);
                                                        local_36[0i] = (vec2<f32>(3f, 3f) - _e2673);
                                                        local_36[1i] = (vec2<f32>(1f, 1f) + _e2673);
                                                        let _e2679 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(2f, 2f) - _e2670) / _e2679) - vec2<f32>(1f, 1f));
                                                        let _e2683 = local_36[1i];
                                                        local_37[1i] = ((_e2670 / _e2683) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2687 = (_e2670 * 3f);
                                                        local_36[0i] = (vec2<f32>(4f, 4f) - _e2687);
                                                        local_36[1i] = vec2<f32>(7f, 7f);
                                                        local_36[2i] = (vec2<f32>(1f, 1f) + _e2687);
                                                        let _e2695 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(3f, 3f) - (_e2670 * 2f)) / _e2695) - vec2<f32>(2f, 2f));
                                                        let _e2700 = local_36[1i];
                                                        local_37[1i] = ((vec2<f32>(3f, 3f) + _e2670) / _e2700);
                                                        let _e2703 = local_36[2i];
                                                        local_37[2i] = ((_e2670 / _e2703) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2708 = select(3i, 2i, _e2672);
                                                    phi_25621_ = 0f;
                                                    phi_25618_ = 0i;
                                                    loop {
                                                        let _e2710 = phi_25621_;
                                                        let _e2712 = phi_25618_;
                                                        local_77 = _e2710;
                                                        if (_e2712 < _e2708) {
                                                            phi_25627_ = _e2710;
                                                            phi_25624_ = 0i;
                                                            loop {
                                                                let _e2715 = phi_25627_;
                                                                let _e2717 = phi_25624_;
                                                                local_136 = _e2715;
                                                                if (_e2717 < _e2708) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2721 = local_37[_e2717][0u];
                                                                    let _e2724 = local_37[_e2712][1u];
                                                                    let _e2730 = clamp((_e2576 * ((_e2669 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2721, _e2724))), _e2585.xy, _e2585.zw);
                                                                    let _e2733 = local_36[_e2717][0u];
                                                                    let _e2736 = local_36[_e2712][1u];
                                                                    let _e2742 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2730.x, _e2730.y, _e2541.z).xy, _e2541.z);
                                                                    phi_25627_ = (_e2715 + ((_e2733 * _e2736) * _e2742));
                                                                    phi_25624_ = (_e2717 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9078 = local_136;
                                                            phi_25621_ = _e9078;
                                                            phi_25618_ = (_e2712 + 1i);
                                                        }
                                                    }
                                                    let _e2748 = local_77;
                                                    phi_25628_ = (_e2748 * select(0.0069444445f, 0.0625f, _e2672));
                                                    break;
                                                }
                                            }
                                            let _e2751 = phi_25628_;
                                            phi_25632_ = _e2751;
                                            break;
                                        }
                                    }
                                    let _e2753 = phi_25632_;
                                    phi_25634_ = _e2753;
                                    break;
                                }
                                let _e2754 = (_e2463 - _e2503);
                                let _e2757 = global.member_21[3u];
                                if (_e2754 >= u32(_e2757)) {
                                    phi_25634_ = 1f;
                                    break;
                                }
                                let _e2762 = global.member_27[_e2754];
                                let _e2765 = global.member_28[_e2754];
                                let _e2767 = _e2762.xyz;
                                let _e2770 = (_e2762.w * length((_e1404 - _e2767)));
                                let _e2773 = global.member_25[0u];
                                let _e2779 = global.member_25[1u];
                                let _e2783 = (((_e1404 + (_e1411 * (_e2770 * _e2773))) + (_e2477 * (_e2770 * _e2779))) - _e2767);
                                let _e2784 = abs(_e2783);
                                let _e2787 = (_e2784.x >= _e2784.y);
                                phi_9942_ = _e2787;
                                if _e2787 {
                                    phi_9942_ = (_e2784.x >= _e2784.z);
                                }
                                let _e2791 = phi_9942_;
                                if _e2791 {
                                    phi_25600_ = select(1i, 0i, (_e2783.x > 0f));
                                    phi_25598_ = _e2784.x;
                                } else {
                                    let _e2796 = (_e2784.y >= _e2784.z);
                                    if _e2796 {
                                        phi_25601_ = select(3i, 2i, (_e2783.y > 0f));
                                    } else {
                                        phi_25601_ = select(5i, 4i, (_e2783.z > 0f));
                                    }
                                    let _e2804 = phi_25601_;
                                    phi_25600_ = _e2804;
                                    phi_25598_ = select(_e2784.z, _e2784.y, _e2796);
                                }
                                let _e2807 = phi_25600_;
                                let _e2809 = phi_25598_;
                                if (_e2809 <= 0f) {
                                    phi_25634_ = 1f;
                                    break;
                                }
                                local_38 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2812 = local_38[_e2807];
                                local_39 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2815 = local_39[_e2807];
                                let _e2820 = global.member_24[2u];
                                let _e2823 = (vec2<f32>(dot(_e2783, _e2812), dot(_e2783, _e2815)) / vec2((_e2809 * _e2820)));
                                let _e2827 = (_e2765.z + (_e2765.w / _e2809));
                                if (_e2827 > 1f) {
                                    phi_25634_ = 1f;
                                    break;
                                }
                                let _e2842 = global.member_24;
                                let _e2843 = _e2842.xy;
                                let _e2845 = (_e2765.xy + (vec2<f32>(f32((_e2807 - (i32(floor((f32(_e2807) / f32(3i)))) * 3i))), f32((_e2807 / 3i))) * _e2843));
                                let _e2855 = global.member_25[3u];
                                let _e2857 = (_e2845 + (vec2<f32>((0.5f + (0.5f * _e2823.x)), (0.5f - (0.5f * _e2823.y))) * _e2843));
                                let _e2859 = global.member_22;
                                let _e2860 = _e2859.xy;
                                let _e2861 = (_e2860 * 0.5f);
                                let _e2862 = (_e2845 + _e2861);
                                let _e2864 = ((_e2845 + _e2843) - _e2861);
                                let _e2869 = vec4<f32>(_e2862.x, _e2862.y, _e2864.x, _e2864.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2873 = global.member_25[2u];
                                        let _e2874 = i32(_e2873);
                                        if (_e2874 > 0i) {
                                            let _e2879 = global.member_10[3u];
                                            let _e2887 = (fract((52.982918f * fract(dot((_e2394 + vec2((5.588238f * _e2879))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_25617_ = vec2<f32>(cos(_e2887), sin(_e2887));
                                            phi_25615_ = 0f;
                                            phi_25614_ = 0f;
                                            phi_25613_ = 0i;
                                            loop {
                                                let _e2894 = phi_25617_;
                                                let _e2896 = phi_25615_;
                                                let _e2898 = phi_25614_;
                                                let _e2900 = phi_25613_;
                                                local_78 = _e2898;
                                                local_79 = _e2896;
                                                if (_e2900 < _e2874) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2904 = ((f32(_e2900) + 0.5f) * (1f / f32(_e2874)));
                                                    let _e2908 = (1f - (0.5f * _e2904));
                                                    let _e2913 = clamp((_e2857 + ((_e2894 * sqrt(_e2904)) * (_e2860 * _e2855))), _e2869.xy, _e2869.zw);
                                                    let _e2918 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2913.x, _e2913.y, _e2827).xy, _e2827);
                                                    phi_25617_ = vec2<f32>(((_e2894.x * -0.7373688f) - (_e2894.y * 0.6754903f)), ((_e2894.x * 0.6754903f) + (_e2894.y * -0.7373688f)));
                                                    phi_25615_ = (_e2896 + _e2908);
                                                    phi_25614_ = (_e2898 + (_e2908 * _e2918));
                                                    phi_25613_ = (_e2900 + 1i);
                                                }
                                            }
                                            let _e2933 = local_78;
                                            let _e2935 = local_79;
                                            phi_25616_ = (_e2933 / _e2935);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2940 = global.member_22[2u];
                                                let _e2941 = i32(_e2940);
                                                if (_e2941 <= 0i) {
                                                    let _e2945 = clamp(_e2857, _e2869.xy, _e2869.zw);
                                                    let _e2950 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2945.x, _e2945.y, _e2827).xy, _e2827);
                                                    phi_25612_ = _e2950;
                                                    break;
                                                }
                                                let _e2952 = ((_e2857 / _e2860) + vec2<f32>(0.5f, 0.5f));
                                                let _e2953 = floor(_e2952);
                                                let _e2954 = (_e2952 - _e2953);
                                                let _e2956 = (_e2941 == 1i);
                                                if _e2956 {
                                                    let _e2957 = (_e2954 * 2f);
                                                    local_34[0i] = (vec2<f32>(3f, 3f) - _e2957);
                                                    local_34[1i] = (vec2<f32>(1f, 1f) + _e2957);
                                                    let _e2963 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(2f, 2f) - _e2954) / _e2963) - vec2<f32>(1f, 1f));
                                                    let _e2967 = local_34[1i];
                                                    local_35[1i] = ((_e2954 / _e2967) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2971 = (_e2954 * 3f);
                                                    local_34[0i] = (vec2<f32>(4f, 4f) - _e2971);
                                                    local_34[1i] = vec2<f32>(7f, 7f);
                                                    local_34[2i] = (vec2<f32>(1f, 1f) + _e2971);
                                                    let _e2979 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(3f, 3f) - (_e2954 * 2f)) / _e2979) - vec2<f32>(2f, 2f));
                                                    let _e2984 = local_34[1i];
                                                    local_35[1i] = ((vec2<f32>(3f, 3f) + _e2954) / _e2984);
                                                    let _e2987 = local_34[2i];
                                                    local_35[2i] = ((_e2954 / _e2987) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2992 = select(3i, 2i, _e2956);
                                                phi_25605_ = 0f;
                                                phi_25602_ = 0i;
                                                loop {
                                                    let _e2994 = phi_25605_;
                                                    let _e2996 = phi_25602_;
                                                    local_80 = _e2994;
                                                    if (_e2996 < _e2992) {
                                                        phi_25611_ = _e2994;
                                                        phi_25608_ = 0i;
                                                        loop {
                                                            let _e2999 = phi_25611_;
                                                            let _e3001 = phi_25608_;
                                                            local_137 = _e2999;
                                                            if (_e3001 < _e2992) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3005 = local_35[_e3001][0u];
                                                                let _e3008 = local_35[_e2996][1u];
                                                                let _e3014 = clamp((_e2860 * ((_e2953 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3005, _e3008))), _e2869.xy, _e2869.zw);
                                                                let _e3017 = local_34[_e3001][0u];
                                                                let _e3020 = local_34[_e2996][1u];
                                                                let _e3026 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3014.x, _e3014.y, _e2827).xy, _e2827);
                                                                phi_25611_ = (_e2999 + ((_e3017 * _e3020) * _e3026));
                                                                phi_25608_ = (_e3001 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9097 = local_137;
                                                        phi_25605_ = _e9097;
                                                        phi_25602_ = (_e2996 + 1i);
                                                    }
                                                }
                                                let _e3032 = local_80;
                                                phi_25612_ = (_e3032 * select(0.0069444445f, 0.0625f, _e2956));
                                                break;
                                            }
                                        }
                                        let _e3035 = phi_25612_;
                                        phi_25616_ = _e3035;
                                        break;
                                    }
                                }
                                let _e3037 = phi_25616_;
                                phi_25634_ = _e3037;
                                break;
                            }
                        }
                        let _e3039 = phi_25634_;
                        phi_25700_ = (_e2498 * _e3039);
                    }
                    let _e3042 = phi_25700_;
                    let _e3043 = dot(_e1396, _e2477);
                    local_135 = (_e2445 + (((_e2191 * max(_e3043, 0f)) * _e3042) + (_e3042 * ((pow(max(dot(_e1396, normalize((_e2477 + _e1406))), 0f), _e2294) * _e2298) * step(0f, _e3043)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9064 = local_135;
                    phi_25198_ = _e9064;
                    phi_25195_ = (_e2447 + bitcast<u32>(1i));
                }
            }
            let _e9108 = local_138;
            phi_25197_ = _e9108;
        }
        let _e3061 = phi_25197_;
        phi_25354_ = vec3<f32>(0f, 0f, 0f);
        phi_25196_ = _e3061;
    } else {
        if _e425 {
            phi_24256_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e575.x > 0f) {
                let _e3066 = textureSampleGrad(global_31, global_6, _e573, _e571.xy, _e571.zw);
                phi_24256_ = (_e3066 * _e575.x);
            }
            let _e3069 = phi_24256_;
            phi_24270_ = _e3069;
            if (_e575.y > 0f) {
                let _e3074 = textureSampleGrad(global_31, global_6, _e569, _e567.xy, _e567.zw);
                phi_24270_ = (_e3069 + (_e3074 * _e575.y));
            }
            let _e3078 = phi_24270_;
            phi_24271_ = _e3078;
            if (_e575.z > 0f) {
                let _e3083 = textureSampleGrad(global_31, global_6, _e565, _e563.xy, _e563.zw);
                phi_24271_ = (_e3078 + (_e3083 * _e575.z));
            }
            let _e3087 = phi_24271_;
            phi_24272_ = _e3087;
        } else {
            let _e3088 = textureSample(global_31, global_6, _e421);
            phi_24272_ = _e3088;
        }
        let _e3090 = phi_24272_;
        let _e3093 = global_9.member_4[0u];
        let _e3097 = global_32[1u];
        let _e3099 = clamp(((_e3093 * _e3090.z) * _e3097), 0f, 1f);
        let _e3102 = global_9.member_4[1u];
        let _e3106 = global_32[0u];
        let _e3108 = clamp(((_e3102 * _e3090.y) * _e3106), 0.045f, 1f);
        phi_24489_ = _e3099;
        phi_24488_ = _e3108;
        if (_e1022 > 0f) {
            phi_24489_ = mix(_e3099, _e1020.y, _e1022);
            phi_24488_ = mix(_e3108, max(_e1020.x, 0.045f), _e1022);
        }
        let _e3116 = phi_24489_;
        let _e3118 = phi_24488_;
        let _e3121 = global_23.member_1[2u];
        if (_e3121 > 0.5f) {
            let _e3124 = ((_e407 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e3125 = length(_e3124);
            let _e3128 = global_23.member_4[3u];
            let _e3131 = global_23.member_5[3u];
            let _e3132 = (_e3125 > 1f);
            if _e3132 {
                phi_25088_ = (_e3124 / vec2(_e3125));
            } else {
                phi_25088_ = _e3124;
            }
            let _e3136 = phi_25088_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e3140 = asin(min(length(_e3136), 1f));
                    let _e3142 = asin(clamp(_e3128, 0.05f, 0.95f));
                    let _e3144 = min((_e3140 / _e3142), 1f);
                    let _e3146 = (1f - (_e3144 * _e3144));
                    let _e3152 = atan2(_e3136.y, (_e3136.x + 0.000000001f));
                    let _e3153 = sin(_e3140);
                    let _e3154 = cos(_e3152);
                    let _e3156 = sin(_e3152);
                    let _e3158 = cos(_e3140);
                    let _e3159 = vec3<f32>((_e3153 * _e3154), (_e3153 * _e3156), _e3158);
                    let _e3160 = (1f + ((0.08f * _e3146) * _e3146));
                    let _e3161 = (_e3159 * _e3160);
                    local_81 = _e3161;
                    local_82 = _e3161;
                    local_83 = _e3161;
                    local_84 = _e3161;
                    if (_e3140 >= _e3142) {
                        phi_25089_ = _e3159;
                        break;
                    }
                    phi_25089_ = normalize((_e3159 + ((vec3<f32>((_e3158 * _e3154), (_e3158 * _e3156), -(_e3153)) * (((0.32f * _e3144) * _e3146) / _e3142)) / vec3(_e3160))));
                    break;
                }
            }
            let _e3176 = phi_25089_;
            phi_25090_ = _e3176;
            if _e3132 {
                phi_25090_ = vec3<f32>(_e3176.x, _e3176.y, -(_e3176.z));
            }
            let _e3183 = phi_25090_;
            let _e3184 = global_11;
            let _e3185 = _e3184.xyz;
            if (dot(_e3185, _e3185) < 0.000000000001f) {
                let _e3190 = normalize((cross(_e1411, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_25095_ = _e1411;
                phi_25094_ = _e3190;
                phi_25093_ = cross(_e3190, _e1411);
            } else {
                let _e3192 = normalize(_e3185);
                let _e3195 = (_e1411 - (_e3192 * _e3183.x));
                let _e3196 = length(_e3195);
                let _e3197 = _e3183.yz;
                let _e3201 = (_e3197 / vec2(max(length(_e3197), 0.000001f)));
                if (_e3196 > 0.000001f) {
                    phi_25091_ = (_e3195 / vec3(_e3196));
                } else {
                    phi_25091_ = _e1411;
                }
                let _e3206 = phi_25091_;
                let _e3207 = cross(_e3192, _e3206);
                phi_25095_ = ((_e3206 * _e3201.y) + (_e3207 * _e3201.x));
                phi_25094_ = ((_e3206 * _e3201.x) - (_e3207 * _e3201.y));
                phi_25093_ = _e3192;
            }
            let _e3217 = phi_25095_;
            let _e3219 = phi_25094_;
            let _e3221 = phi_25093_;
            let _e3228 = global_23.member_6[2u];
            let _e3229 = (1.08f - _e3228);
            let _e3230 = (_e3125 < 1f);
            phi_11054_ = _e3230;
            if _e3230 {
                let _e3232 = local_81;
                phi_11054_ = (_e3232.z > _e3229);
            }
            let _e3236 = phi_11054_;
            if _e3236 {
                let _e3238 = refract(-(vec3<f32>(dot(_e1406, _e3221), dot(_e1406, _e3219), dot(_e1406, _e3217))), _e3183, 0.74850297f);
                phi_25099_ = _e3124;
                if (_e3238.z < -0.001f) {
                    let _e3242 = local_82;
                    let _e3248 = local_84;
                    phi_25099_ = (_e3242.xy + (_e3238.xy * ((_e3229 - _e3248.z) / _e3238.z)));
                }
                let _e3255 = phi_25099_;
                let _e3258 = length(_e3255);
                let _e3259 = smoothstep((_e3128 - 0.035f), (_e3128 + 0.015f), _e3258);
                let _e3261 = global_23.member_4;
                let _e3262 = _e3261.xyz;
                let _e3263 = (_e3258 / _e3128);
                let _e3267 = atan2(_e3255.y, (_e3255.x + 0.000000001f));
                let _e3270 = vec2<f32>(cos(_e3267), sin(_e3267));
                let _e3271 = (_e3270 * 26f);
                let _e3275 = vec3<f32>(_e3271.x, _e3271.y, (_e3263 * 2.2f));
                let _e3276 = floor(_e3275);
                let _e3277 = (_e3275 - _e3276);
                let _e3281 = ((_e3277 * _e3277) * (vec3<f32>(3f, 3f, 3f) - (_e3277 * 2f)));
                let _e3283 = bitcast<vec3<u32>>(vec3<i32>(_e3276));
                let _e3292 = ((((_e3283.x * 1597334677u) ^ (_e3283.y * 3812015801u)) ^ (_e3283.z * 2798796415u)) * 1597334677u);
                let _e3301 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(1f, 0f, 0f))));
                let _e3310 = ((((_e3301.x * 1597334677u) ^ (_e3301.y * 3812015801u)) ^ (_e3301.z * 2798796415u)) * 1597334677u);
                let _e3321 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(0f, 1f, 0f))));
                let _e3330 = ((((_e3321.x * 1597334677u) ^ (_e3321.y * 3812015801u)) ^ (_e3321.z * 2798796415u)) * 1597334677u);
                let _e3339 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(1f, 1f, 0f))));
                let _e3348 = ((((_e3339.x * 1597334677u) ^ (_e3339.y * 3812015801u)) ^ (_e3339.z * 2798796415u)) * 1597334677u);
                let _e3360 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(0f, 0f, 1f))));
                let _e3369 = ((((_e3360.x * 1597334677u) ^ (_e3360.y * 3812015801u)) ^ (_e3360.z * 2798796415u)) * 1597334677u);
                let _e3378 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(1f, 0f, 1f))));
                let _e3387 = ((((_e3378.x * 1597334677u) ^ (_e3378.y * 3812015801u)) ^ (_e3378.z * 2798796415u)) * 1597334677u);
                let _e3397 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(0f, 1f, 1f))));
                let _e3406 = ((((_e3397.x * 1597334677u) ^ (_e3397.y * 3812015801u)) ^ (_e3397.z * 2798796415u)) * 1597334677u);
                let _e3415 = bitcast<vec3<u32>>(vec3<i32>((_e3276 + vec3<f32>(1f, 1f, 1f))));
                let _e3424 = ((((_e3415.x * 1597334677u) ^ (_e3415.y * 3812015801u)) ^ (_e3415.z * 2798796415u)) * 1597334677u);
                let _e3436 = (_e3270 * 61f);
                let _e3441 = vec3<f32>(_e3436.x, _e3436.y, ((_e3263 * 4f) + 7f));
                let _e3442 = floor(_e3441);
                let _e3443 = (_e3441 - _e3442);
                let _e3447 = ((_e3443 * _e3443) * (vec3<f32>(3f, 3f, 3f) - (_e3443 * 2f)));
                let _e3449 = bitcast<vec3<u32>>(vec3<i32>(_e3442));
                let _e3458 = ((((_e3449.x * 1597334677u) ^ (_e3449.y * 3812015801u)) ^ (_e3449.z * 2798796415u)) * 1597334677u);
                let _e3467 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(1f, 0f, 0f))));
                let _e3476 = ((((_e3467.x * 1597334677u) ^ (_e3467.y * 3812015801u)) ^ (_e3467.z * 2798796415u)) * 1597334677u);
                let _e3487 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(0f, 1f, 0f))));
                let _e3496 = ((((_e3487.x * 1597334677u) ^ (_e3487.y * 3812015801u)) ^ (_e3487.z * 2798796415u)) * 1597334677u);
                let _e3505 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(1f, 1f, 0f))));
                let _e3514 = ((((_e3505.x * 1597334677u) ^ (_e3505.y * 3812015801u)) ^ (_e3505.z * 2798796415u)) * 1597334677u);
                let _e3526 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(0f, 0f, 1f))));
                let _e3535 = ((((_e3526.x * 1597334677u) ^ (_e3526.y * 3812015801u)) ^ (_e3526.z * 2798796415u)) * 1597334677u);
                let _e3544 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(1f, 0f, 1f))));
                let _e3553 = ((((_e3544.x * 1597334677u) ^ (_e3544.y * 3812015801u)) ^ (_e3544.z * 2798796415u)) * 1597334677u);
                let _e3563 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(0f, 1f, 1f))));
                let _e3572 = ((((_e3563.x * 1597334677u) ^ (_e3563.y * 3812015801u)) ^ (_e3563.z * 2798796415u)) * 1597334677u);
                let _e3581 = bitcast<vec3<u32>>(vec3<i32>((_e3442 + vec3<f32>(1f, 1f, 1f))));
                let _e3590 = ((((_e3581.x * 1597334677u) ^ (_e3581.y * 3812015801u)) ^ (_e3581.z * 2798796415u)) * 1597334677u);
                let _e3603 = (_e3270 * 9f);
                let _e3608 = vec3<f32>(_e3603.x, _e3603.y, ((_e3263 * 7f) + 3f));
                let _e3609 = floor(_e3608);
                let _e3610 = (_e3608 - _e3609);
                let _e3614 = ((_e3610 * _e3610) * (vec3<f32>(3f, 3f, 3f) - (_e3610 * 2f)));
                let _e3616 = bitcast<vec3<u32>>(vec3<i32>(_e3609));
                let _e3625 = ((((_e3616.x * 1597334677u) ^ (_e3616.y * 3812015801u)) ^ (_e3616.z * 2798796415u)) * 1597334677u);
                let _e3634 = bitcast<vec3<u32>>(vec3<i32>((_e3609 + vec3<f32>(1f, 0f, 0f))));
                let _e3643 = ((((_e3634.x * 1597334677u) ^ (_e3634.y * 3812015801u)) ^ (_e3634.z * 2798796415u)) * 1597334677u);
                let _e3654 = bitcast<vec3<u32>>(vec3<i32>((_e3609 + vec3<f32>(0f, 1f, 0f))));
                let _e3663 = ((((_e3654.x * 1597334677u) ^ (_e3654.y * 3812015801u)) ^ (_e3654.z * 2798796415u)) * 1597334677u);
                let _e3672 = bitcast<vec3<u32>>(vec3<i32>((_e3609 + vec3<f32>(1f, 1f, 0f))));
                let _e3681 = ((((_e3672.x * 1597334677u) ^ (_e3672.y * 3812015801u)) ^ (_e3672.z * 2798796415u)) * 1597334677u);
                let _e3693 = bitcast<vec3<u32>>(vec3<i32>((_e3609 + vec3<f32>(0f, 0f, 1f))));
                let _e3702 = ((((_e3693.x * 1597334677u) ^ (_e3693.y * 3812015801u)) ^ (_e3693.z * 2798796415u)) * 1597334677u);
                let _e3711 = bitcast<vec3<u32>>(vec3<i32>((_e3609 + vec3<f32>(1f, 0f, 1f))));
                let _e3720 = ((((_e3711.x * 1597334677u) ^ (_e3711.y * 3812015801u)) ^ (_e3711.z * 2798796415u)) * 1597334677u);
                let _e3730 = bitcast<vec3<u32>>(vec3<i32>((_e3609 + vec3<f32>(0f, 1f, 1f))));
                let _e3739 = ((((_e3730.x * 1597334677u) ^ (_e3730.y * 3812015801u)) ^ (_e3730.z * 2798796415u)) * 1597334677u);
                let _e3748 = bitcast<vec3<u32>>(vec3<i32>((_e3609 + vec3<f32>(1f, 1f, 1f))));
                let _e3757 = ((((_e3748.x * 1597334677u) ^ (_e3748.y * 3812015801u)) ^ (_e3748.z * 2798796415u)) * 1597334677u);
                let _e3787 = global_23.member_6[0u];
                let _e3799 = global_23.member_5;
                let _e3807 = (_e3124 / vec2(max(_e3125, 0.0001f)));
                let _e3808 = (_e3807 * 6f);
                let _e3813 = vec3<f32>(_e3808.x, _e3808.y, ((_e3125 * 2.2f) + 1.7f));
                let _e3814 = floor(_e3813);
                let _e3815 = (_e3813 - _e3814);
                let _e3819 = ((_e3815 * _e3815) * (vec3<f32>(3f, 3f, 3f) - (_e3815 * 2f)));
                let _e3821 = bitcast<vec3<u32>>(vec3<i32>(_e3814));
                let _e3830 = ((((_e3821.x * 1597334677u) ^ (_e3821.y * 3812015801u)) ^ (_e3821.z * 2798796415u)) * 1597334677u);
                let _e3839 = bitcast<vec3<u32>>(vec3<i32>((_e3814 + vec3<f32>(1f, 0f, 0f))));
                let _e3848 = ((((_e3839.x * 1597334677u) ^ (_e3839.y * 3812015801u)) ^ (_e3839.z * 2798796415u)) * 1597334677u);
                let _e3859 = bitcast<vec3<u32>>(vec3<i32>((_e3814 + vec3<f32>(0f, 1f, 0f))));
                let _e3868 = ((((_e3859.x * 1597334677u) ^ (_e3859.y * 3812015801u)) ^ (_e3859.z * 2798796415u)) * 1597334677u);
                let _e3877 = bitcast<vec3<u32>>(vec3<i32>((_e3814 + vec3<f32>(1f, 1f, 0f))));
                let _e3886 = ((((_e3877.x * 1597334677u) ^ (_e3877.y * 3812015801u)) ^ (_e3877.z * 2798796415u)) * 1597334677u);
                let _e3898 = bitcast<vec3<u32>>(vec3<i32>((_e3814 + vec3<f32>(0f, 0f, 1f))));
                let _e3907 = ((((_e3898.x * 1597334677u) ^ (_e3898.y * 3812015801u)) ^ (_e3898.z * 2798796415u)) * 1597334677u);
                let _e3916 = bitcast<vec3<u32>>(vec3<i32>((_e3814 + vec3<f32>(1f, 0f, 1f))));
                let _e3925 = ((((_e3916.x * 1597334677u) ^ (_e3916.y * 3812015801u)) ^ (_e3916.z * 2798796415u)) * 1597334677u);
                let _e3935 = bitcast<vec3<u32>>(vec3<i32>((_e3814 + vec3<f32>(0f, 1f, 1f))));
                let _e3944 = ((((_e3935.x * 1597334677u) ^ (_e3935.y * 3812015801u)) ^ (_e3935.z * 2798796415u)) * 1597334677u);
                let _e3953 = bitcast<vec3<u32>>(vec3<i32>((_e3814 + vec3<f32>(1f, 1f, 1f))));
                let _e3962 = ((((_e3953.x * 1597334677u) ^ (_e3953.y * 3812015801u)) ^ (_e3953.z * 2798796415u)) * 1597334677u);
                let _e3973 = (_e3807 * 15f);
                let _e3978 = vec3<f32>(_e3973.x, _e3973.y, ((_e3125 * 5f) + 9.3f));
                let _e3979 = floor(_e3978);
                let _e3980 = (_e3978 - _e3979);
                let _e3984 = ((_e3980 * _e3980) * (vec3<f32>(3f, 3f, 3f) - (_e3980 * 2f)));
                let _e3986 = bitcast<vec3<u32>>(vec3<i32>(_e3979));
                let _e3995 = ((((_e3986.x * 1597334677u) ^ (_e3986.y * 3812015801u)) ^ (_e3986.z * 2798796415u)) * 1597334677u);
                let _e4004 = bitcast<vec3<u32>>(vec3<i32>((_e3979 + vec3<f32>(1f, 0f, 0f))));
                let _e4013 = ((((_e4004.x * 1597334677u) ^ (_e4004.y * 3812015801u)) ^ (_e4004.z * 2798796415u)) * 1597334677u);
                let _e4024 = bitcast<vec3<u32>>(vec3<i32>((_e3979 + vec3<f32>(0f, 1f, 0f))));
                let _e4033 = ((((_e4024.x * 1597334677u) ^ (_e4024.y * 3812015801u)) ^ (_e4024.z * 2798796415u)) * 1597334677u);
                let _e4042 = bitcast<vec3<u32>>(vec3<i32>((_e3979 + vec3<f32>(1f, 1f, 0f))));
                let _e4051 = ((((_e4042.x * 1597334677u) ^ (_e4042.y * 3812015801u)) ^ (_e4042.z * 2798796415u)) * 1597334677u);
                let _e4063 = bitcast<vec3<u32>>(vec3<i32>((_e3979 + vec3<f32>(0f, 0f, 1f))));
                let _e4072 = ((((_e4063.x * 1597334677u) ^ (_e4063.y * 3812015801u)) ^ (_e4063.z * 2798796415u)) * 1597334677u);
                let _e4081 = bitcast<vec3<u32>>(vec3<i32>((_e3979 + vec3<f32>(1f, 0f, 1f))));
                let _e4090 = ((((_e4081.x * 1597334677u) ^ (_e4081.y * 3812015801u)) ^ (_e4081.z * 2798796415u)) * 1597334677u);
                let _e4100 = bitcast<vec3<u32>>(vec3<i32>((_e3979 + vec3<f32>(0f, 1f, 1f))));
                let _e4109 = ((((_e4100.x * 1597334677u) ^ (_e4100.y * 3812015801u)) ^ (_e4100.z * 2798796415u)) * 1597334677u);
                let _e4118 = bitcast<vec3<u32>>(vec3<i32>((_e3979 + vec3<f32>(1f, 1f, 1f))));
                let _e4127 = ((((_e4118.x * 1597334677u) ^ (_e4118.y * 3812015801u)) ^ (_e4118.z * 2798796415u)) * 1597334677u);
                let _e4157 = global_23.member_6[1u];
                phi_25106_ = _e3259;
                phi_25104_ = (1f - _e3259);
                phi_25100_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e3262 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e3292 ^ (_e3292 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3310 ^ (_e3310 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3281.x), mix((f32(((_e3330 ^ (_e3330 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3348 ^ (_e3348 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3281.x), _e3281.y), mix(mix((f32(((_e3369 ^ (_e3369 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3387 ^ (_e3387 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3281.x), mix((f32(((_e3406 ^ (_e3406 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3424 ^ (_e3424 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3281.x), _e3281.y), _e3281.z) * 0.65f) + (mix(mix(mix((f32(((_e3458 ^ (_e3458 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3476 ^ (_e3476 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3447.x), mix((f32(((_e3496 ^ (_e3496 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3514 ^ (_e3514 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3447.x), _e3447.y), mix(mix((f32(((_e3535 ^ (_e3535 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3553 ^ (_e3553 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3447.x), mix((f32(((_e3572 ^ (_e3572 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3590 ^ (_e3590 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3447.x), _e3447.y), _e3447.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e3625 ^ (_e3625 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3643 ^ (_e3643 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3614.x), mix((f32(((_e3663 ^ (_e3663 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3681 ^ (_e3681 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3614.x), _e3614.y), mix(mix((f32(((_e3702 ^ (_e3702 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3720 ^ (_e3720 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3614.x), mix((f32(((_e3739 ^ (_e3739 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3757 ^ (_e3757 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3614.x), _e3614.y), _e3614.z)))), ((_e3262 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e3263 - (_e3131 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e3787 * 0.85f) * smoothstep(0.72f, 1f, _e3263)))), vec3(smoothstep((_e3131 - 0.025f), (_e3131 + 0.025f), _e3263))), (mix((_e3799.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3125)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e3830 ^ (_e3830 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3848 ^ (_e3848 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3819.x), mix((f32(((_e3868 ^ (_e3868 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3886 ^ (_e3886 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3819.x), _e3819.y), mix(mix((f32(((_e3907 ^ (_e3907 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3925 ^ (_e3925 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3819.x), mix((f32(((_e3944 ^ (_e3944 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3962 ^ (_e3962 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3819.x), _e3819.y), _e3819.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e3995 ^ (_e3995 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4013 ^ (_e4013 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3984.x), mix((f32(((_e4033 ^ (_e4033 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4051 ^ (_e4051 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3984.x), _e3984.y), mix(mix((f32(((_e4072 ^ (_e4072 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4090 ^ (_e4090 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3984.x), mix((f32(((_e4109 ^ (_e4109 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4127 ^ (_e4127 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3984.x), _e3984.y), _e3984.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3125))) * smoothstep((_e3128 + 0.08f), 0.95f, _e3125)) * _e4157) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e3787))), vec3(_e3259));
            } else {
                let _e4170 = global_23.member_5;
                let _e4178 = (_e3124 / vec2(max(_e3125, 0.0001f)));
                let _e4179 = (_e4178 * 6f);
                let _e4184 = vec3<f32>(_e4179.x, _e4179.y, ((_e3125 * 2.2f) + 1.7f));
                let _e4185 = floor(_e4184);
                let _e4186 = (_e4184 - _e4185);
                let _e4190 = ((_e4186 * _e4186) * (vec3<f32>(3f, 3f, 3f) - (_e4186 * 2f)));
                let _e4192 = bitcast<vec3<u32>>(vec3<i32>(_e4185));
                let _e4201 = ((((_e4192.x * 1597334677u) ^ (_e4192.y * 3812015801u)) ^ (_e4192.z * 2798796415u)) * 1597334677u);
                let _e4210 = bitcast<vec3<u32>>(vec3<i32>((_e4185 + vec3<f32>(1f, 0f, 0f))));
                let _e4219 = ((((_e4210.x * 1597334677u) ^ (_e4210.y * 3812015801u)) ^ (_e4210.z * 2798796415u)) * 1597334677u);
                let _e4230 = bitcast<vec3<u32>>(vec3<i32>((_e4185 + vec3<f32>(0f, 1f, 0f))));
                let _e4239 = ((((_e4230.x * 1597334677u) ^ (_e4230.y * 3812015801u)) ^ (_e4230.z * 2798796415u)) * 1597334677u);
                let _e4248 = bitcast<vec3<u32>>(vec3<i32>((_e4185 + vec3<f32>(1f, 1f, 0f))));
                let _e4257 = ((((_e4248.x * 1597334677u) ^ (_e4248.y * 3812015801u)) ^ (_e4248.z * 2798796415u)) * 1597334677u);
                let _e4269 = bitcast<vec3<u32>>(vec3<i32>((_e4185 + vec3<f32>(0f, 0f, 1f))));
                let _e4278 = ((((_e4269.x * 1597334677u) ^ (_e4269.y * 3812015801u)) ^ (_e4269.z * 2798796415u)) * 1597334677u);
                let _e4287 = bitcast<vec3<u32>>(vec3<i32>((_e4185 + vec3<f32>(1f, 0f, 1f))));
                let _e4296 = ((((_e4287.x * 1597334677u) ^ (_e4287.y * 3812015801u)) ^ (_e4287.z * 2798796415u)) * 1597334677u);
                let _e4306 = bitcast<vec3<u32>>(vec3<i32>((_e4185 + vec3<f32>(0f, 1f, 1f))));
                let _e4315 = ((((_e4306.x * 1597334677u) ^ (_e4306.y * 3812015801u)) ^ (_e4306.z * 2798796415u)) * 1597334677u);
                let _e4324 = bitcast<vec3<u32>>(vec3<i32>((_e4185 + vec3<f32>(1f, 1f, 1f))));
                let _e4333 = ((((_e4324.x * 1597334677u) ^ (_e4324.y * 3812015801u)) ^ (_e4324.z * 2798796415u)) * 1597334677u);
                let _e4344 = (_e4178 * 15f);
                let _e4349 = vec3<f32>(_e4344.x, _e4344.y, ((_e3125 * 5f) + 9.3f));
                let _e4350 = floor(_e4349);
                let _e4351 = (_e4349 - _e4350);
                let _e4355 = ((_e4351 * _e4351) * (vec3<f32>(3f, 3f, 3f) - (_e4351 * 2f)));
                let _e4357 = bitcast<vec3<u32>>(vec3<i32>(_e4350));
                let _e4366 = ((((_e4357.x * 1597334677u) ^ (_e4357.y * 3812015801u)) ^ (_e4357.z * 2798796415u)) * 1597334677u);
                let _e4375 = bitcast<vec3<u32>>(vec3<i32>((_e4350 + vec3<f32>(1f, 0f, 0f))));
                let _e4384 = ((((_e4375.x * 1597334677u) ^ (_e4375.y * 3812015801u)) ^ (_e4375.z * 2798796415u)) * 1597334677u);
                let _e4395 = bitcast<vec3<u32>>(vec3<i32>((_e4350 + vec3<f32>(0f, 1f, 0f))));
                let _e4404 = ((((_e4395.x * 1597334677u) ^ (_e4395.y * 3812015801u)) ^ (_e4395.z * 2798796415u)) * 1597334677u);
                let _e4413 = bitcast<vec3<u32>>(vec3<i32>((_e4350 + vec3<f32>(1f, 1f, 0f))));
                let _e4422 = ((((_e4413.x * 1597334677u) ^ (_e4413.y * 3812015801u)) ^ (_e4413.z * 2798796415u)) * 1597334677u);
                let _e4434 = bitcast<vec3<u32>>(vec3<i32>((_e4350 + vec3<f32>(0f, 0f, 1f))));
                let _e4443 = ((((_e4434.x * 1597334677u) ^ (_e4434.y * 3812015801u)) ^ (_e4434.z * 2798796415u)) * 1597334677u);
                let _e4452 = bitcast<vec3<u32>>(vec3<i32>((_e4350 + vec3<f32>(1f, 0f, 1f))));
                let _e4461 = ((((_e4452.x * 1597334677u) ^ (_e4452.y * 3812015801u)) ^ (_e4452.z * 2798796415u)) * 1597334677u);
                let _e4471 = bitcast<vec3<u32>>(vec3<i32>((_e4350 + vec3<f32>(0f, 1f, 1f))));
                let _e4480 = ((((_e4471.x * 1597334677u) ^ (_e4471.y * 3812015801u)) ^ (_e4471.z * 2798796415u)) * 1597334677u);
                let _e4489 = bitcast<vec3<u32>>(vec3<i32>((_e4350 + vec3<f32>(1f, 1f, 1f))));
                let _e4498 = ((((_e4489.x * 1597334677u) ^ (_e4489.y * 3812015801u)) ^ (_e4489.z * 2798796415u)) * 1597334677u);
                let _e4528 = global_23.member_6[1u];
                let _e4536 = global_23.member_6[0u];
                phi_25106_ = 1f;
                phi_25104_ = 0f;
                phi_25100_ = (mix((_e4170.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3125)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e4201 ^ (_e4201 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4219 ^ (_e4219 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4190.x), mix((f32(((_e4239 ^ (_e4239 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4257 ^ (_e4257 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4190.x), _e4190.y), mix(mix((f32(((_e4278 ^ (_e4278 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4296 ^ (_e4296 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4190.x), mix((f32(((_e4315 ^ (_e4315 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4333 ^ (_e4333 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4190.x), _e4190.y), _e4190.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e4366 ^ (_e4366 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4384 ^ (_e4384 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4355.x), mix((f32(((_e4404 ^ (_e4404 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4422 ^ (_e4422 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4355.x), _e4355.y), mix(mix((f32(((_e4443 ^ (_e4443 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4461 ^ (_e4461 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4355.x), mix((f32(((_e4480 ^ (_e4480 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4498 ^ (_e4498 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4355.x), _e4355.y), _e4355.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3125))) * smoothstep((_e3128 + 0.08f), 0.95f, _e3125)) * _e4528) * 1.4f), 0f, 0.8f))) * (1f - ((_e4536 * 0.35f) * (1f - smoothstep(_e3128, (_e3128 + 0.07f), _e3125)))));
            }
            let _e4545 = phi_25106_;
            let _e4547 = phi_25104_;
            let _e4549 = phi_25100_;
            let _e4566 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e3124.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e3124.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e3124.y))))), 0.2f, _e3132);
            let _e4567 = mix(1f, _e4566, 0.6f);
            let _e4568 = dot(_e1411, _e1400);
            let _e4585 = mix(_e1411, _e3217, vec3(_e4547));
            let _e4587 = reflect(-(_e1406), _e1411);
            let _e4590 = global.member_29[0u];
            let _e4591 = (_e4590 > 0.5f);
            if _e4591 {
                let _e4593 = global.member_29;
                let _e4600 = ((_e4593.z * _e4585.x) - (_e4593.w * _e4585.z));
                let _e4604 = ((_e4593.w * _e4585.x) + (_e4593.z * _e4585.z));
                let _e4608 = (1.092548f * _e4600);
                local_33 = array<f32, 9>(0.282095f, (0.488603f * _e4585.y), (0.488603f * _e4604), (0.488603f * _e4600), (_e4608 * _e4585.y), ((1.092548f * _e4585.y) * _e4604), (0.315392f * (((3f * _e4604) * _e4604) - 1f)), (_e4608 * _e4604), (0.546274f * ((_e4600 * _e4600) - (_e4585.y * _e4585.y))));
                phi_25109_ = vec3<f32>(0f, 0f, 0f);
                phi_25108_ = 0i;
                loop {
                    let _e4623 = phi_25109_;
                    let _e4625 = phi_25108_;
                    local_85 = _e4623;
                    if (_e4625 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4629 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e4625, 0i)), 0i);
                        let _e4632 = local_33[_e4625];
                        phi_25109_ = (_e4623 + (_e4629.xyz * _e4632));
                        phi_25108_ = (_e4625 + 1i);
                    }
                }
                let _e4637 = local_85;
                let _e4641 = global.member_29[1u];
                let _e4659 = vec2<f32>(((atan2(((_e4593.z * _e4587.x) - (_e4593.w * _e4587.z)), -(((_e4593.w * _e4587.x) + (_e4593.z * _e4587.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4587.y, -1f, 1f)) * 0.31830987f));
                let _e4661 = ((_e4659 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e4662 = floor(_e4661);
                let _e4663 = (_e4661 - _e4662);
                let _e4665 = i32(_e4662.x);
                let _e4667 = i32(_e4662.y);
                phi_25110_ = _e4665;
                if (_e4665 < 0i) {
                    phi_25110_ = (_e4665 + 512i);
                }
                let _e4671 = phi_25110_;
                phi_25111_ = _e4671;
                if (_e4671 >= 512i) {
                    phi_25111_ = (_e4671 - 512i);
                }
                let _e4675 = phi_25111_;
                let _e4676 = (_e4675 + 1i);
                let _e4678 = select(_e4676, 0i, (_e4676 == 512i));
                let _e4680 = min((_e4667 + 1i), 255i);
                let _e4681 = max(_e4667, 0i);
                let _e4683 = textureLoad(global_5, vec2<i32>(_e4675, _e4681), 0i);
                let _e4686 = textureLoad(global_5, vec2<i32>(_e4678, _e4681), 0i);
                let _e4689 = textureLoad(global_5, vec2<i32>(_e4675, _e4680), 0i);
                let _e4692 = textureLoad(global_5, vec2<i32>(_e4678, _e4680), 0i);
                let _e4695 = vec3(_e4663.x);
                let _e4702 = ((_e4659 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e4703 = floor(_e4702);
                let _e4704 = (_e4702 - _e4703);
                let _e4706 = i32(_e4703.x);
                let _e4708 = i32(_e4703.y);
                phi_25117_ = _e4706;
                if (_e4706 < 0i) {
                    phi_25117_ = (_e4706 + 256i);
                }
                let _e4712 = phi_25117_;
                phi_25118_ = _e4712;
                if (_e4712 >= 256i) {
                    phi_25118_ = (_e4712 - 256i);
                }
                let _e4716 = phi_25118_;
                let _e4717 = (_e4716 + 1i);
                let _e4719 = select(_e4717, 0i, (_e4717 == 256i));
                let _e4721 = min((_e4708 + 1i), 127i);
                let _e4722 = max(_e4708, 0i);
                let _e4725 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4716, _e4722)), 0i);
                let _e4729 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4719, _e4722)), 0i);
                let _e4733 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4716, _e4721)), 0i);
                let _e4737 = textureLoad(global_5, (vec2<i32>(0i, 256i) + vec2<i32>(_e4719, _e4721)), 0i);
                let _e4740 = vec3(_e4704.x);
                phi_25131_ = (mix(mix(mix(_e4683.xyz, _e4686.xyz, _e4695), mix(_e4689.xyz, _e4692.xyz, _e4695), vec3(_e4663.y)), mix(mix(_e4725.xyz, _e4729.xyz, _e4740), mix(_e4733.xyz, _e4737.xyz, _e4740), vec3(_e4704.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e4641);
                phi_25124_ = (max(_e4637, vec3<f32>(0f, 0f, 0f)) * _e4641);
            } else {
                let _e4749 = global.member_9;
                let _e4750 = _e4749.xyz;
                let _e4752 = global.member_8;
                let _e4753 = _e4752.xyz;
                let _e4761 = global.member_8[3u];
                let _e4762 = (mix(_e4750, _e4753, vec3(((_e4585.y * 0.5f) + 0.5f))) * _e4761);
                phi_25131_ = mix((mix(_e4750, _e4753, vec3(((_e4587.y * 0.5f) + 0.5f))) * _e4761), _e4762, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_25124_ = _e4762;
            }
            let _e4771 = phi_25131_;
            let _e4773 = phi_25124_;
            let _e4776 = ((((vec3(((max(((dot(_e3217, _e1400) * 0.65f) + (_e4568 * 0.35f)), 0f) * _e4547) + (max(((_e4568 + 0.3f) * 0.7692308f), 0f) * _e4545))) * _e2198) * _e2189) * _e4567) + ((_e4773 * _e2285) * _e4566));
            let _e4778 = max(dot(_e1411, _e1406), 0.0001f);
            let _e4779 = clamp(_e4568, 0f, 1f);
            let _e4787 = clamp(dot(_e1411, _e1408), 0f, 1f);
            let _e4790 = (((_e4787 * _e4787) * -0.999976f) + 1f);
            let _e4796 = sqrt((((_e4778 * _e4778) * 0.999976f) + 0.00002401f));
            let _e4812 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1406, _e1408), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4790) * _e4790) * max(((_e4779 * _e4796) + (_e4778 * sqrt((((_e4779 * _e4779) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4779) * _e2198) * _e2189) * _e4567);
            let _e4815 = global.member_13[3u];
            phi_25157_ = _e4776;
            phi_25143_ = _e4812;
            if (_e4815 > 0.5f) {
                let _e4818 = global.member_11;
                let _e4823 = global.member_11[3u];
                let _e4825 = global_3;
                let _e4828 = global.member_12;
                let _e4833 = global.member_13;
                let _e4836 = clamp(floor((_e4825.xy * _e4828.xy)), vec2<f32>(0f, 0f), (_e4833.xy - vec2<f32>(1f, 1f)));
                let _e4841 = global.member_12[2u];
                let _e4845 = global.member_12[3u];
                let _e4850 = global.member_13[2u];
                let _e4855 = global.member_13[1u];
                let _e4861 = global.member_13[0u];
                let _e4865 = u32(((((clamp(floor(((log2(max((dot(_e4818.xyz, _e1404) + _e4823), 0.000001f)) * _e4841) + _e4845)), 0f, (_e4850 - 1f)) * _e4855) + _e4836.y) * _e4861) + _e4836.x));
                let _e4872 = global_21.member[(_e4865 >> bitcast<u32>(2i))][(_e4865 & 3u)];
                let _e4873 = (_e4872 & 65535u);
                phi_25158_ = _e4776;
                phi_25144_ = _e4812;
                phi_25140_ = _e4873;
                loop {
                    let _e4877 = phi_25158_;
                    let _e4879 = phi_25144_;
                    let _e4881 = phi_25140_;
                    local_139 = _e4877;
                    local_140 = _e4879;
                    if (_e4881 < (_e4873 + (_e4872 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4884 = (_e4881 / 3u);
                        let _e4891 = global_22.member[(_e4884 >> bitcast<u32>(2i))][(_e4884 & 3u)];
                        let _e4897 = ((_e4891 >> bitcast<u32>(((_e4881 - (_e4884 * 3u)) * 10u))) & 1023u);
                        let _e4900 = global_17.member[_e4897];
                        let _e4902 = (_e4900.xyz - _e1404);
                        let _e4903 = dot(_e4902, _e4902);
                        let _e4905 = (_e4903 * _e4900.w);
                        let _e4908 = clamp((1f - (_e4905 * _e4905)), 0f, 1f);
                        let _e4911 = (_e4902 * inverseSqrt(max(_e4903, 0.00000001f)));
                        let _e4914 = global_19.member[_e4897];
                        let _e4917 = global_20.member[_e4897];
                        let _e4925 = clamp(((dot(-(_e4911), _e4917.xyz) * _e4914.w) + _e4917.w), 0f, 1f);
                        let _e4933 = ((_e4914.xyz * ((((_e4908 * _e4908) * _e4925) * _e4925) / max(_e4903, 0.0001f))) * _e4567);
                        let _e4934 = dot(_e1411, _e4911);
                        let _e4950 = normalize((_e4911 + _e1406));
                        let _e4951 = clamp(_e4934, 0f, 1f);
                        let _e4959 = clamp(dot(_e1411, _e4950), 0f, 1f);
                        let _e4962 = (((_e4959 * _e4959) * -0.999976f) + 1f);
                        phi_25158_ = (_e4877 + (vec3(((max(((dot(_e3217, _e4911) * 0.65f) + (_e4934 * 0.35f)), 0f) * _e4547) + (max(((_e4934 + 0.3f) * 0.7692308f), 0f) * _e4545))) * _e4933));
                        phi_25144_ = (_e4879 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1406, _e4950), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4962) * _e4962) * max(((_e4951 * _e4796) + (_e4778 * sqrt((((_e4951 * _e4951) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4951) * _e4933));
                        phi_25140_ = (_e4881 + bitcast<u32>(1i));
                    }
                }
                let _e9145 = local_139;
                phi_25157_ = _e9145;
                let _e9148 = local_140;
                phi_25143_ = _e9148;
            }
            let _e4983 = phi_25157_;
            let _e4985 = phi_25143_;
            if _e4591 {
                let _e4990 = textureSample(global_7, global_8, (((vec2<f32>(_e4778, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_25141_ = _e4990.xy;
            } else {
                phi_25141_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e4778))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e5000 = phi_25141_;
            let _e5005 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e5000.x) + vec3(_e5000.y));
            let _e5009 = (_e4985 + ((_e5005 * _e4771) * mix(1f, _e4566, 0.7f)));
            phi_25359_ = _e5009;
            phi_25199_ = ((((_e4549 * _e2191) * _e4983) * (vec3<f32>(1f, 1f, 1f) - _e5005)) + _e5009);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5017 = global_23.member_3[1u];
                    let _e5020 = global_23.member_3[0u];
                    if ((_e5020 <= 0f) || (_e5017 <= 0f)) {
                        phi_24490_ = _e1396;
                        break;
                    }
                    let _e5024 = global_12;
                    let _e5025 = dpdx(_e5024);
                    let _e5026 = dpdy(_e5024);
                    let _e5030 = (max(length(_e5025), length(_e5026)) * _e5017);
                    let _e5032 = (1f - smoothstep(0.25f, 0.7f, _e5030));
                    if (_e5032 <= 0f) {
                        phi_24490_ = _e1396;
                        break;
                    }
                    let _e5034 = (_e5024 * _e5017);
                    let _e5035 = floor(_e5034);
                    let _e5036 = (_e5034 - _e5035);
                    let _e5040 = ((_e5036 * _e5036) * (vec3<f32>(3f, 3f, 3f) - (_e5036 * 2f)));
                    let _e5045 = bitcast<vec3<u32>>(vec3<i32>(_e5035));
                    let _e5054 = ((((_e5045.x * 1597334677u) ^ (_e5045.y * 3812015801u)) ^ (_e5045.z * 2798796415u)) * 1597334677u);
                    let _e5059 = f32(((_e5054 ^ (_e5054 >> bitcast<u32>(16i))) & 65535u));
                    let _e5060 = (_e5059 * 0.000015259022f);
                    let _e5063 = bitcast<vec3<u32>>(vec3<i32>((_e5035 + vec3<f32>(1f, 0f, 0f))));
                    let _e5072 = ((((_e5063.x * 1597334677u) ^ (_e5063.y * 3812015801u)) ^ (_e5063.z * 2798796415u)) * 1597334677u);
                    let _e5078 = (f32(((_e5072 ^ (_e5072 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5081 = bitcast<vec3<u32>>(vec3<i32>((_e5035 + vec3<f32>(0f, 1f, 0f))));
                    let _e5090 = ((((_e5081.x * 1597334677u) ^ (_e5081.y * 3812015801u)) ^ (_e5081.z * 2798796415u)) * 1597334677u);
                    let _e5096 = (f32(((_e5090 ^ (_e5090 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5099 = bitcast<vec3<u32>>(vec3<i32>((_e5035 + vec3<f32>(1f, 1f, 0f))));
                    let _e5108 = ((((_e5099.x * 1597334677u) ^ (_e5099.y * 3812015801u)) ^ (_e5099.z * 2798796415u)) * 1597334677u);
                    let _e5114 = (f32(((_e5108 ^ (_e5108 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5117 = bitcast<vec3<u32>>(vec3<i32>((_e5035 + vec3<f32>(0f, 0f, 1f))));
                    let _e5126 = ((((_e5117.x * 1597334677u) ^ (_e5117.y * 3812015801u)) ^ (_e5117.z * 2798796415u)) * 1597334677u);
                    let _e5132 = (f32(((_e5126 ^ (_e5126 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5135 = bitcast<vec3<u32>>(vec3<i32>((_e5035 + vec3<f32>(1f, 0f, 1f))));
                    let _e5144 = ((((_e5135.x * 1597334677u) ^ (_e5135.y * 3812015801u)) ^ (_e5135.z * 2798796415u)) * 1597334677u);
                    let _e5150 = (f32(((_e5144 ^ (_e5144 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5153 = bitcast<vec3<u32>>(vec3<i32>((_e5035 + vec3<f32>(0f, 1f, 1f))));
                    let _e5162 = ((((_e5153.x * 1597334677u) ^ (_e5153.y * 3812015801u)) ^ (_e5153.z * 2798796415u)) * 1597334677u);
                    let _e5168 = (f32(((_e5162 ^ (_e5162 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5171 = bitcast<vec3<u32>>(vec3<i32>((_e5035 + vec3<f32>(1f, 1f, 1f))));
                    let _e5180 = ((((_e5171.x * 1597334677u) ^ (_e5171.y * 3812015801u)) ^ (_e5171.z * 2798796415u)) * 1597334677u);
                    let _e5187 = (_e5078 - _e5060);
                    let _e5188 = (_e5096 - _e5060);
                    let _e5189 = (_e5132 - _e5060);
                    let _e5190 = (_e5060 - _e5078);
                    let _e5192 = ((_e5190 - _e5096) + _e5114);
                    let _e5195 = (((_e5060 - _e5096) - _e5132) + _e5168);
                    let _e5197 = ((_e5190 - _e5132) + _e5150);
                    let _e5205 = ((((((((_e5059 * -0.000015259022f) + _e5078) + _e5096) - _e5114) + _e5132) - _e5150) - _e5168) + (f32(((_e5180 ^ (_e5180 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5215 = (_e5192 * _e5040.x);
                    let _e5218 = (_e5195 * _e5040.y);
                    let _e5221 = (_e5197 * _e5040.z);
                    let _e5225 = ((_e5205 * _e5040.x) * _e5040.y);
                    let _e5227 = (((((((_e5060 + (_e5187 * _e5040.x)) + (_e5188 * _e5040.y)) + (_e5189 * _e5040.z)) + (_e5215 * _e5040.y)) + (_e5218 * _e5040.z)) + (_e5221 * _e5040.x)) + (_e5225 * _e5040.z));
                    let _e5245 = (((_e5036 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e5036)) * vec3<f32>((((_e5187 + (_e5192 * _e5040.y)) + _e5221) + ((_e5205 * _e5040.y) * _e5040.z)), (((_e5188 + (_e5195 * _e5040.z)) + _e5215) + ((_e5205 * _e5040.z) * _e5040.x)), (((_e5189 + (_e5197 * _e5040.x)) + _e5218) + _e5225)));
                    let _e5250 = (1f - _e5227);
                    let _e5257 = ((_e5034 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e5258 = floor(_e5257);
                    let _e5259 = (_e5257 - _e5258);
                    let _e5263 = ((_e5259 * _e5259) * (vec3<f32>(3f, 3f, 3f) - (_e5259 * 2f)));
                    let _e5268 = bitcast<vec3<u32>>(vec3<i32>(_e5258));
                    let _e5277 = ((((_e5268.x * 1597334677u) ^ (_e5268.y * 3812015801u)) ^ (_e5268.z * 2798796415u)) * 1597334677u);
                    let _e5282 = f32(((_e5277 ^ (_e5277 >> bitcast<u32>(16i))) & 65535u));
                    let _e5283 = (_e5282 * 0.000015259022f);
                    let _e5286 = bitcast<vec3<u32>>(vec3<i32>((_e5258 + vec3<f32>(1f, 0f, 0f))));
                    let _e5295 = ((((_e5286.x * 1597334677u) ^ (_e5286.y * 3812015801u)) ^ (_e5286.z * 2798796415u)) * 1597334677u);
                    let _e5301 = (f32(((_e5295 ^ (_e5295 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5304 = bitcast<vec3<u32>>(vec3<i32>((_e5258 + vec3<f32>(0f, 1f, 0f))));
                    let _e5313 = ((((_e5304.x * 1597334677u) ^ (_e5304.y * 3812015801u)) ^ (_e5304.z * 2798796415u)) * 1597334677u);
                    let _e5319 = (f32(((_e5313 ^ (_e5313 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5322 = bitcast<vec3<u32>>(vec3<i32>((_e5258 + vec3<f32>(1f, 1f, 0f))));
                    let _e5331 = ((((_e5322.x * 1597334677u) ^ (_e5322.y * 3812015801u)) ^ (_e5322.z * 2798796415u)) * 1597334677u);
                    let _e5337 = (f32(((_e5331 ^ (_e5331 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5340 = bitcast<vec3<u32>>(vec3<i32>((_e5258 + vec3<f32>(0f, 0f, 1f))));
                    let _e5349 = ((((_e5340.x * 1597334677u) ^ (_e5340.y * 3812015801u)) ^ (_e5340.z * 2798796415u)) * 1597334677u);
                    let _e5355 = (f32(((_e5349 ^ (_e5349 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5358 = bitcast<vec3<u32>>(vec3<i32>((_e5258 + vec3<f32>(1f, 0f, 1f))));
                    let _e5367 = ((((_e5358.x * 1597334677u) ^ (_e5358.y * 3812015801u)) ^ (_e5358.z * 2798796415u)) * 1597334677u);
                    let _e5373 = (f32(((_e5367 ^ (_e5367 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5376 = bitcast<vec3<u32>>(vec3<i32>((_e5258 + vec3<f32>(0f, 1f, 1f))));
                    let _e5385 = ((((_e5376.x * 1597334677u) ^ (_e5376.y * 3812015801u)) ^ (_e5376.z * 2798796415u)) * 1597334677u);
                    let _e5391 = (f32(((_e5385 ^ (_e5385 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5394 = bitcast<vec3<u32>>(vec3<i32>((_e5258 + vec3<f32>(1f, 1f, 1f))));
                    let _e5403 = ((((_e5394.x * 1597334677u) ^ (_e5394.y * 3812015801u)) ^ (_e5394.z * 2798796415u)) * 1597334677u);
                    let _e5413 = (_e5283 - _e5301);
                    let _e5415 = ((_e5413 - _e5319) + _e5337);
                    let _e5418 = (((_e5283 - _e5319) - _e5355) + _e5391);
                    let _e5420 = ((_e5413 - _e5355) + _e5373);
                    let _e5428 = ((((((((_e5282 * -0.000015259022f) + _e5301) + _e5319) - _e5337) + _e5355) - _e5373) - _e5391) + (f32(((_e5403 ^ (_e5403 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5454 = (((_e5259 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e5259)) * vec3<f32>(((((_e5301 - _e5283) + (_e5415 * _e5263.y)) + (_e5420 * _e5263.z)) + ((_e5428 * _e5263.y) * _e5263.z)), ((((_e5319 - _e5283) + (_e5418 * _e5263.z)) + (_e5415 * _e5263.x)) + ((_e5428 * _e5263.z) * _e5263.x)), ((((_e5355 - _e5283) + (_e5420 * _e5263.x)) + (_e5418 * _e5263.y)) + ((_e5428 * _e5263.x) * _e5263.y))));
                    let _e5468 = (((vec4<f32>(_e5227, _e5245.x, _e5245.y, _e5245.z).yzw * (((4f * _e5250) * _e5250) * _e5250)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e5454.x, _e5454.y, _e5454.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e5030 * 2.9f))))) * ((0.25f * _e5020) * _e5032));
                    let _e5471 = dpdx(_e1404);
                    let _e5472 = dpdy(_e1404);
                    let _e5473 = cross(_e5472, _e1396);
                    let _e5475 = dot(_e5471, _e5473);
                    let _e5476 = abs(_e5475);
                    if (_e5476 < 0.00000000000000000001f) {
                        phi_24490_ = _e1396;
                        break;
                    }
                    phi_24490_ = normalize(((_e1396 * _e5476) - (((_e5473 * dot(_e5468, _e5025)) + (cross(_e1396, _e5471) * dot(_e5468, _e5026))) * sign(_e5475))));
                    break;
                }
            }
            let _e5487 = phi_24490_;
            let _e5489 = max(dot(_e5487, _e1406), 0.0001f);
            let _e5493 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2191, vec3(_e3116));
            let _e5496 = global_23.member[3u];
            let _e5498 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e5496), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e5499 = (_e5496 > 0f);
            phi_14941_ = _e5499;
            if _e5499 {
                let _e5502 = global_23.member_1[0u];
                phi_14941_ = (_e5502 > 0f);
            }
            let _e5505 = phi_14941_;
            let _e5508 = global_23.member_1[3u];
            let _e5510 = (_e5505 && (_e5508 <= 0.5f));
            if _e5505 {
                let _e5513 = global_23.member_1[1u];
                phi_24491_ = _e5513;
            } else {
                phi_24491_ = 0f;
            }
            let _e5515 = phi_24491_;
            let _e5516 = (_e5515 > 0f);
            phi_24492_ = 0f;
            if (_e5510 || _e5516) {
                let _e5518 = fwidth(_e1411);
                let _e5520 = fwidth(_e1404);
                phi_24492_ = clamp((length(_e5518) / max(length(_e5520), 0.0000001f)), 0f, 400f);
            }
            let _e5526 = phi_24492_;
            let _e5527 = max(_e5526, 2f);
            if _e5510 {
                let _e5529 = global_23.member;
                let _e5533 = global_23.member_1[0u];
                phi_24493_ = 0i;
                loop {
                    let _e5538 = phi_24493_;
                    if (_e5538 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5542 = (((_e5529.xyz * (_e5533 * 0.5f)) * _e5526) * select(1.72f, 0.52f, (_e5538 == 0i)));
                        let _e5543 = (_e5542 * 1.3556262f);
                        local_3[_e5538] = cos(_e5543);
                        local_2[_e5538] = sin(_e5543);
                        let _e5548 = (_e5542 * 2.85697f);
                        local_1[_e5538] = cos(_e5548);
                        local[_e5538] = sin(_e5548);
                        phi_24493_ = (_e5538 + 1i);
                    }
                }
            }
            if _e5510 {
                phi_24499_ = normalize(mix(_e5487, _e1411, vec3(_e5498.x)));
            } else {
                phi_24499_ = _e5487;
            }
            let _e5559 = phi_24499_;
            if _e5510 {
                phi_24501_ = normalize(mix(_e5487, _e1411, vec3((_e5498.y * 0.6f))));
            } else {
                phi_24501_ = _e5487;
            }
            let _e5566 = phi_24501_;
            if _e5510 {
                phi_24503_ = normalize(mix(_e5487, _e1411, vec3((_e5498.z * 0.4f))));
            } else {
                phi_24503_ = _e5487;
            }
            let _e5573 = phi_24503_;
            let _e5575 = dot(_e5566, _e1400);
            let _e5577 = vec3<f32>(dot(_e5559, _e1400), _e5575, dot(_e5573, _e1400));
            if _e5510 {
                let _e5578 = clamp(_e5577, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e5582 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e5578 * _e5578)), vec3<f32>(0f, 0f, 0f)));
                phi_24505_ = vec3<f32>(0f, 0f, 0f);
                phi_24504_ = 0i;
                loop {
                    let _e5584 = phi_24505_;
                    let _e5586 = phi_24504_;
                    local_86 = _e5584;
                    if (_e5586 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5591 = local_3[_e5586];
                        let _e5594 = local_2[_e5586];
                        let _e5598 = local_3[_e5586];
                        let _e5600 = local_2[_e5586];
                        let _e5608 = local_1[_e5586];
                        let _e5611 = local[_e5586];
                        let _e5615 = local_1[_e5586];
                        let _e5617 = local[_e5586];
                        phi_24505_ = (_e5584 + ((((max(_e5578, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e5578 * _e5591) - (_e5582 * _e5594)), vec3<f32>(0f, 0f, 0f)) + max(((_e5578 * _e5598) + (_e5582 * _e5600)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e5578 * _e5608) - (_e5582 * _e5611)), vec3<f32>(0f, 0f, 0f)) + max(((_e5578 * _e5615) + (_e5582 * _e5617)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e5586 == 0i))));
                        phi_24504_ = (_e5586 + 1i);
                    }
                }
                let _e5631 = local_86;
                phi_24506_ = mix(max(_e5577, vec3<f32>(0f, 0f, 0f)), _e5631, _e5498);
            } else {
                phi_24506_ = vec3(max(_e5575, 0f));
            }
            let _e5636 = phi_24506_;
            let _e5638 = ((_e5636 * _e2198) * _e2189);
            switch bitcast<i32>(0u) {
                default: {
                    let _e5641 = clamp(dot(_e5487, _e1400), 0f, 1f);
                    if (_e5641 <= 0f) {
                        phi_24513_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e5644 = clamp(dot(_e5487, _e1408), 0f, 1f);
                    let _e5654 = global_23.member_2[0u];
                    let _e5656 = clamp((_e3118 * _e5654), 0.045f, 1f);
                    let _e5657 = (_e5656 * _e5656);
                    let _e5658 = (_e5657 * _e5657);
                    let _e5659 = (_e5644 * _e5644);
                    let _e5662 = ((_e5659 * (_e5658 - 1f)) + 1f);
                    let _e5666 = (_e5489 * _e5489);
                    let _e5667 = (1f - _e5658);
                    let _e5672 = (_e5641 * _e5641);
                    let _e5680 = ((_e5658 / ((3.1415927f * _e5662) * _e5662)) * (0.5f / max(((_e5641 * sqrt(((_e5666 * _e5667) + _e5658))) + (_e5489 * sqrt(((_e5672 * _e5667) + _e5658)))), 0.00001f)));
                    let _e5683 = global_23.member_2[3u];
                    phi_24512_ = _e5680;
                    if (_e5683 > 0.5f) {
                        let _e5687 = global_23.member_2[1u];
                        let _e5689 = clamp((_e3118 * _e5687), 0.045f, 1f);
                        let _e5690 = (_e5689 * _e5689);
                        let _e5691 = (_e5690 * _e5690);
                        let _e5694 = ((_e5659 * (_e5691 - 1f)) + 1f);
                        let _e5698 = (1f - _e5691);
                        let _e5713 = global_23.member_2[2u];
                        phi_24512_ = mix(_e5680, ((_e5691 / ((3.1415927f * _e5694) * _e5694)) * (0.5f / max(((_e5641 * sqrt(((_e5666 * _e5698) + _e5691))) + (_e5489 * sqrt(((_e5672 * _e5698) + _e5691)))), 0.00001f))), _e5713);
                    }
                    let _e5716 = phi_24512_;
                    phi_24513_ = ((_e5493 + ((vec3<f32>(1f, 1f, 1f) - _e5493) * pow((1f - clamp(dot(_e1406, _e1408), 0f, 1f)), 5f))) * ((_e5716 * 3.1415927f) * _e5641));
                    break;
                }
            }
            let _e5721 = phi_24513_;
            let _e5723 = ((_e5721 * _e2198) * _e2189);
            phi_15070_ = _e5516;
            if _e5516 {
                phi_15070_ = (dot(_e1411, _e1400) < 0.1f);
            }
            let _e5727 = phi_15070_;
            phi_15076_ = _e5727;
            if _e5727 {
                phi_15076_ = (_e2197 > 0f);
            }
            let _e5730 = phi_15076_;
            phi_24696_ = _e5638;
            if _e5730 {
                if _e1414 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e5734 = global.member_21[0u];
                            let _e5735 = i32(_e5734);
                            if ((_e1417 < 0.5f) || (_e5735 == 0i)) {
                                let _e5742 = global_23.member_1[1u];
                                let _e5745 = ((1200f / _e5527) / (0.6f + (6f * _e5742)));
                                let _e5747 = (-(_e5745) * _e5745);
                                phi_24593_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5747 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5747 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5747 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5747 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5747 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5747 * 0.13495277f))));
                                break;
                            }
                            let _e5772 = global.member_20;
                            let _e5777 = global.member_20[3u];
                            let _e5778 = (dot(_e5772.xyz, _e1404) + _e5777);
                            phi_24518_ = 0i;
                            loop {
                                let _e5780 = phi_24518_;
                                local_87 = _e5780;
                                local_88 = _e5780;
                                local_89 = _e5780;
                                local_90 = _e5780;
                                local_91 = _e5780;
                                local_97 = _e5780;
                                local_98 = _e5780;
                                let _e5782 = (_e5780 < (_e5735 - 1i));
                                phi_16761_ = _e5782;
                                if _e5782 {
                                    let _e5785 = global.member_16[_e5780];
                                    phi_16761_ = (_e5778 > _e5785);
                                }
                                let _e5788 = phi_16761_;
                                if _e5788 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_24518_ = (_e5780 + 1i);
                                }
                            }
                            let _e5792 = local_87;
                            let _e5794 = global.member_16[_e5792];
                            if (_e5778 > _e5794) {
                                let _e5799 = global_23.member_1[1u];
                                let _e5802 = ((1200f / _e5527) / (0.6f + (6f * _e5799)));
                                let _e5804 = (-(_e5802) * _e5802);
                                phi_24593_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5804 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5804 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5804 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5804 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5804 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5804 * 0.13495277f))));
                                break;
                            }
                            let _e5830 = local_88;
                            let _e5832 = global.member_18[_e5830];
                            let _e5836 = (_e1404 - (_e1411 * max((_e5832 * 2f), 0.004f)));
                            let _e5838 = (_e5836 + (_e1400 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e5842 = local_89;
                                    let _e5844 = global.member_14[_e5842];
                                    let _e5849 = (_e5844 * vec4<f32>(_e5838.x, _e5838.y, _e5838.z, 1f));
                                    let _e5851 = (_e5849.x < 0f);
                                    phi_16950_ = _e5851;
                                    local_96 = _e5844;
                                    local_99 = _e5844;
                                    local_100 = _e5844;
                                    local_101 = _e5844;
                                    if !(_e5851) {
                                        phi_16950_ = (_e5849.x > 1f);
                                    }
                                    let _e5855 = phi_16950_;
                                    phi_16957_ = _e5855;
                                    if !(_e5855) {
                                        phi_16957_ = (_e5849.y < 0f);
                                    }
                                    let _e5860 = phi_16957_;
                                    phi_16964_ = _e5860;
                                    if !(_e5860) {
                                        phi_16964_ = (_e5849.y > 1f);
                                    }
                                    let _e5865 = phi_16964_;
                                    if _e5865 {
                                        phi_24537_ = 1f;
                                        break;
                                    }
                                    let _e5867 = local_90;
                                    let _e5871 = local_91;
                                    let _e5877 = global.member_23;
                                    let _e5878 = _e5877.xy;
                                    let _e5879 = (vec2<f32>(f32((_e5867 & 1i)), f32((_e5871 >> bitcast<u32>(1i)))) * _e5878);
                                    let _e5881 = min(_e5849.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5885 = global.member_25[2u];
                                            local_92 = _e5885;
                                            if (_e5885 <= 0f) {
                                                let _e5889 = global.member_22[2u];
                                                phi_24520_ = _e5889;
                                                break;
                                            }
                                            let _e5892 = global.member_14[0i];
                                            let _e5912 = global.member_25[3u];
                                            phi_24520_ = max((_e5912 * (length(vec3<f32>(_e5844[0].x, _e5844[1].x, _e5844[2].x)) / length(vec3<f32>(_e5892[0].x, _e5892[1].x, _e5892[2].x)))), min(_e5912, 1f));
                                            break;
                                        }
                                    }
                                    let _e5917 = phi_24520_;
                                    let _e5920 = (_e5879 + (_e5849.xy * _e5878));
                                    let _e5922 = global.member_22;
                                    let _e5923 = _e5922.xy;
                                    let _e5924 = (_e5923 * 0.5f);
                                    let _e5925 = (_e5879 + _e5924);
                                    let _e5927 = ((_e5879 + _e5878) - _e5924);
                                    let _e5932 = vec4<f32>(_e5925.x, _e5925.y, _e5927.x, _e5927.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e5935 = local_92;
                                            let _e5936 = i32(_e5935);
                                            if (_e5936 > 0i) {
                                                let _e5939 = global_3;
                                                let _e5943 = global.member_10[3u];
                                                let _e5951 = (fract((52.982918f * fract(dot((_e5939.xy + vec2((5.588238f * _e5943))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_24536_ = vec2<f32>(cos(_e5951), sin(_e5951));
                                                phi_24534_ = 0f;
                                                phi_24533_ = 0f;
                                                phi_24532_ = 0i;
                                                loop {
                                                    let _e5958 = phi_24536_;
                                                    let _e5960 = phi_24534_;
                                                    let _e5962 = phi_24533_;
                                                    let _e5964 = phi_24532_;
                                                    local_93 = _e5962;
                                                    local_94 = _e5960;
                                                    if (_e5964 < _e5936) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5968 = ((f32(_e5964) + 0.5f) * (1f / f32(_e5936)));
                                                        let _e5972 = (1f - (0.5f * _e5968));
                                                        let _e5977 = clamp((_e5920 + ((_e5958 * sqrt(_e5968)) * (_e5923 * _e5917))), _e5932.xy, _e5932.zw);
                                                        let _e5982 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5977.x, _e5977.y, _e5881).xy, _e5881);
                                                        phi_24536_ = vec2<f32>(((_e5958.x * -0.7373688f) - (_e5958.y * 0.6754903f)), ((_e5958.x * 0.6754903f) + (_e5958.y * -0.7373688f)));
                                                        phi_24534_ = (_e5960 + _e5972);
                                                        phi_24533_ = (_e5962 + (_e5972 * _e5982));
                                                        phi_24532_ = (_e5964 + 1i);
                                                    }
                                                }
                                                let _e5997 = local_93;
                                                let _e5999 = local_94;
                                                phi_24535_ = (_e5997 / _e5999);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6004 = global.member_22[2u];
                                                    let _e6005 = i32(_e6004);
                                                    if (_e6005 <= 0i) {
                                                        let _e6009 = clamp(_e5920, _e5932.xy, _e5932.zw);
                                                        let _e6014 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6009.x, _e6009.y, _e5881).xy, _e5881);
                                                        phi_24531_ = _e6014;
                                                        break;
                                                    }
                                                    let _e6016 = ((_e5920 / _e5923) + vec2<f32>(0.5f, 0.5f));
                                                    let _e6017 = floor(_e6016);
                                                    let _e6018 = (_e6016 - _e6017);
                                                    let _e6020 = (_e6005 == 1i);
                                                    if _e6020 {
                                                        let _e6021 = (_e6018 * 2f);
                                                        local_29[0i] = (vec2<f32>(3f, 3f) - _e6021);
                                                        local_29[1i] = (vec2<f32>(1f, 1f) + _e6021);
                                                        let _e6027 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(2f, 2f) - _e6018) / _e6027) - vec2<f32>(1f, 1f));
                                                        let _e6031 = local_29[1i];
                                                        local_30[1i] = ((_e6018 / _e6031) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e6035 = (_e6018 * 3f);
                                                        local_29[0i] = (vec2<f32>(4f, 4f) - _e6035);
                                                        local_29[1i] = vec2<f32>(7f, 7f);
                                                        local_29[2i] = (vec2<f32>(1f, 1f) + _e6035);
                                                        let _e6043 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(3f, 3f) - (_e6018 * 2f)) / _e6043) - vec2<f32>(2f, 2f));
                                                        let _e6048 = local_29[1i];
                                                        local_30[1i] = ((vec2<f32>(3f, 3f) + _e6018) / _e6048);
                                                        let _e6051 = local_29[2i];
                                                        local_30[2i] = ((_e6018 / _e6051) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e6056 = select(3i, 2i, _e6020);
                                                    phi_24524_ = 0f;
                                                    phi_24521_ = 0i;
                                                    loop {
                                                        let _e6058 = phi_24524_;
                                                        let _e6060 = phi_24521_;
                                                        local_95 = _e6058;
                                                        if (_e6060 < _e6056) {
                                                            phi_24530_ = _e6058;
                                                            phi_24527_ = 0i;
                                                            loop {
                                                                let _e6063 = phi_24530_;
                                                                let _e6065 = phi_24527_;
                                                                local_141 = _e6063;
                                                                if (_e6065 < _e6056) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e6069 = local_30[_e6065][0u];
                                                                    let _e6072 = local_30[_e6060][1u];
                                                                    let _e6078 = clamp((_e5923 * ((_e6017 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6069, _e6072))), _e5932.xy, _e5932.zw);
                                                                    let _e6081 = local_29[_e6065][0u];
                                                                    let _e6084 = local_29[_e6060][1u];
                                                                    let _e6090 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6078.x, _e6078.y, _e5881).xy, _e5881);
                                                                    phi_24530_ = (_e6063 + ((_e6081 * _e6084) * _e6090));
                                                                    phi_24527_ = (_e6065 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9186 = local_141;
                                                            phi_24524_ = _e9186;
                                                            phi_24521_ = (_e6060 + 1i);
                                                        }
                                                    }
                                                    let _e6096 = local_95;
                                                    phi_24531_ = (_e6096 * select(0.0069444445f, 0.0625f, _e6020));
                                                    break;
                                                }
                                            }
                                            let _e6099 = phi_24531_;
                                            phi_24535_ = _e6099;
                                            break;
                                        }
                                    }
                                    let _e6101 = phi_24535_;
                                    phi_24537_ = _e6101;
                                    break;
                                }
                            }
                            let _e6103 = phi_24537_;
                            if (_e6103 <= 0f) {
                                phi_24593_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_24540_ = vec3<f32>(1f, 1f, 1f);
                            phi_24539_ = vec3<f32>(0f, 0f, 0f);
                            phi_24538_ = 0i;
                            loop {
                                let _e6106 = phi_24540_;
                                let _e6108 = phi_24539_;
                                let _e6110 = phi_24538_;
                                local_145 = _e6108;
                                if (_e6110 < 4i) {
                                    local_31 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e6113 = local_31[_e6110];
                                    let _e6117 = global_23.member_1[1u];
                                    let _e6120 = ((_e6113 * 1000f) / (0.6f + (6f * _e6117)));
                                    let _e6122 = (-(_e6120) * _e6120);
                                    let _e6145 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6122 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6122 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6122 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6122 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6122 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6122 * 0.13495277f))));
                                    local_32 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e6148 = local_32[_e6110];
                                    let _e6150 = (_e5836 + (_e1400 * _e6148));
                                    local_142 = _e6145;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6157 = local_96;
                                            let _e6158 = (_e6157 * vec4<f32>(_e6150.x, _e6150.y, _e6150.z, 1f));
                                            let _e6160 = (_e6158.x < 0f);
                                            phi_17479_ = _e6160;
                                            if !(_e6160) {
                                                phi_17479_ = (_e6158.x > 1f);
                                            }
                                            let _e6164 = phi_17479_;
                                            phi_17486_ = _e6164;
                                            if !(_e6164) {
                                                phi_17486_ = (_e6158.y < 0f);
                                            }
                                            let _e6169 = phi_17486_;
                                            phi_17493_ = _e6169;
                                            if !(_e6169) {
                                                phi_17493_ = (_e6158.y > 1f);
                                            }
                                            let _e6174 = phi_17493_;
                                            if _e6174 {
                                                phi_24570_ = 1f;
                                                break;
                                            }
                                            let _e6176 = local_97;
                                            let _e6180 = local_98;
                                            let _e6186 = global.member_23;
                                            let _e6187 = _e6186.xy;
                                            let _e6188 = (vec2<f32>(f32((_e6176 & 1i)), f32((_e6180 >> bitcast<u32>(1i)))) * _e6187);
                                            let _e6190 = min(_e6158.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6194 = global.member_25[2u];
                                                    local_102 = _e6194;
                                                    if (_e6194 <= 0f) {
                                                        let _e6198 = global.member_22[2u];
                                                        phi_24553_ = _e6198;
                                                        break;
                                                    }
                                                    let _e6201 = global.member_14[0i];
                                                    let _e6203 = local_99;
                                                    let _e6207 = local_100;
                                                    let _e6211 = local_101;
                                                    let _e6227 = global.member_25[3u];
                                                    phi_24553_ = max((_e6227 * (length(vec3<f32>(_e6203[0].x, _e6207[1].x, _e6211[2].x)) / length(vec3<f32>(_e6201[0].x, _e6201[1].x, _e6201[2].x)))), min(_e6227, 1f));
                                                    break;
                                                }
                                            }
                                            let _e6232 = phi_24553_;
                                            let _e6235 = (_e6188 + (_e6158.xy * _e6187));
                                            let _e6237 = global.member_22;
                                            let _e6238 = _e6237.xy;
                                            let _e6239 = (_e6238 * 0.5f);
                                            let _e6240 = (_e6188 + _e6239);
                                            let _e6242 = ((_e6188 + _e6187) - _e6239);
                                            let _e6247 = vec4<f32>(_e6240.x, _e6240.y, _e6242.x, _e6242.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6250 = local_102;
                                                    let _e6251 = i32(_e6250);
                                                    if (_e6251 > 0i) {
                                                        let _e6254 = global_3;
                                                        let _e6258 = global.member_10[3u];
                                                        let _e6266 = (fract((52.982918f * fract(dot((_e6254.xy + vec2((5.588238f * _e6258))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_24569_ = vec2<f32>(cos(_e6266), sin(_e6266));
                                                        phi_24567_ = 0f;
                                                        phi_24566_ = 0f;
                                                        phi_24565_ = 0i;
                                                        loop {
                                                            let _e6273 = phi_24569_;
                                                            let _e6275 = phi_24567_;
                                                            let _e6277 = phi_24566_;
                                                            let _e6279 = phi_24565_;
                                                            local_103 = _e6277;
                                                            local_104 = _e6275;
                                                            if (_e6279 < _e6251) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e6283 = ((f32(_e6279) + 0.5f) * (1f / f32(_e6251)));
                                                                let _e6287 = (1f - (0.5f * _e6283));
                                                                let _e6292 = clamp((_e6235 + ((_e6273 * sqrt(_e6283)) * (_e6238 * _e6232))), _e6247.xy, _e6247.zw);
                                                                let _e6297 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6292.x, _e6292.y, _e6190).xy, _e6190);
                                                                phi_24569_ = vec2<f32>(((_e6273.x * -0.7373688f) - (_e6273.y * 0.6754903f)), ((_e6273.x * 0.6754903f) + (_e6273.y * -0.7373688f)));
                                                                phi_24567_ = (_e6275 + _e6287);
                                                                phi_24566_ = (_e6277 + (_e6287 * _e6297));
                                                                phi_24565_ = (_e6279 + 1i);
                                                            }
                                                        }
                                                        let _e6312 = local_103;
                                                        let _e6314 = local_104;
                                                        phi_24568_ = (_e6312 / _e6314);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e6319 = global.member_22[2u];
                                                            let _e6320 = i32(_e6319);
                                                            if (_e6320 <= 0i) {
                                                                let _e6324 = clamp(_e6235, _e6247.xy, _e6247.zw);
                                                                let _e6329 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6324.x, _e6324.y, _e6190).xy, _e6190);
                                                                phi_24564_ = _e6329;
                                                                break;
                                                            }
                                                            let _e6331 = ((_e6235 / _e6238) + vec2<f32>(0.5f, 0.5f));
                                                            let _e6332 = floor(_e6331);
                                                            let _e6333 = (_e6331 - _e6332);
                                                            let _e6335 = (_e6320 == 1i);
                                                            if _e6335 {
                                                                let _e6336 = (_e6333 * 2f);
                                                                local_27[0i] = (vec2<f32>(3f, 3f) - _e6336);
                                                                local_27[1i] = (vec2<f32>(1f, 1f) + _e6336);
                                                                let _e6342 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(2f, 2f) - _e6333) / _e6342) - vec2<f32>(1f, 1f));
                                                                let _e6346 = local_27[1i];
                                                                local_28[1i] = ((_e6333 / _e6346) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e6350 = (_e6333 * 3f);
                                                                local_27[0i] = (vec2<f32>(4f, 4f) - _e6350);
                                                                local_27[1i] = vec2<f32>(7f, 7f);
                                                                local_27[2i] = (vec2<f32>(1f, 1f) + _e6350);
                                                                let _e6358 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(3f, 3f) - (_e6333 * 2f)) / _e6358) - vec2<f32>(2f, 2f));
                                                                let _e6363 = local_27[1i];
                                                                local_28[1i] = ((vec2<f32>(3f, 3f) + _e6333) / _e6363);
                                                                let _e6366 = local_27[2i];
                                                                local_28[2i] = ((_e6333 / _e6366) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e6371 = select(3i, 2i, _e6335);
                                                            phi_24557_ = 0f;
                                                            phi_24554_ = 0i;
                                                            loop {
                                                                let _e6373 = phi_24557_;
                                                                let _e6375 = phi_24554_;
                                                                local_105 = _e6373;
                                                                if (_e6375 < _e6371) {
                                                                    phi_24563_ = _e6373;
                                                                    phi_24560_ = 0i;
                                                                    loop {
                                                                        let _e6378 = phi_24563_;
                                                                        let _e6380 = phi_24560_;
                                                                        local_144 = _e6378;
                                                                        if (_e6380 < _e6371) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e6384 = local_28[_e6380][0u];
                                                                            let _e6387 = local_28[_e6375][1u];
                                                                            let _e6393 = clamp((_e6238 * ((_e6332 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6384, _e6387))), _e6247.xy, _e6247.zw);
                                                                            let _e6396 = local_27[_e6380][0u];
                                                                            let _e6399 = local_27[_e6375][1u];
                                                                            let _e6405 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6393.x, _e6393.y, _e6190).xy, _e6190);
                                                                            phi_24563_ = (_e6378 + ((_e6396 * _e6399) * _e6405));
                                                                            phi_24560_ = (_e6380 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9220 = local_144;
                                                                    phi_24557_ = _e9220;
                                                                    phi_24554_ = (_e6375 + 1i);
                                                                }
                                                            }
                                                            let _e6411 = local_105;
                                                            phi_24564_ = (_e6411 * select(0.0069444445f, 0.0625f, _e6335));
                                                            break;
                                                        }
                                                    }
                                                    let _e6414 = phi_24564_;
                                                    phi_24568_ = _e6414;
                                                    break;
                                                }
                                            }
                                            let _e6416 = phi_24568_;
                                            phi_24570_ = _e6416;
                                            break;
                                        }
                                    }
                                    let _e6418 = phi_24570_;
                                    local_143 = (_e6108 + ((_e6106 - _e6145) * _e6418));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e9196 = local_142;
                                    phi_24540_ = _e9196;
                                    let _e9199 = local_143;
                                    phi_24539_ = _e9199;
                                    phi_24538_ = (_e6110 + 1i);
                                }
                            }
                            let _e9230 = local_145;
                            phi_24593_ = _e9230;
                            break;
                        }
                    }
                    let _e6423 = phi_24593_;
                    phi_24594_ = _e6423;
                } else {
                    let _e6427 = global_23.member_1[1u];
                    let _e6430 = ((1200f / _e5527) / (0.6f + (6f * _e6427)));
                    let _e6432 = (-(_e6430) * _e6430);
                    phi_24594_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6432 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6432 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6432 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6432 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6432 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6432 * 0.13495277f))));
                }
                let _e6457 = phi_24594_;
                let _e6458 = dot(_e1411, _e1400);
                phi_24696_ = (_e5638 + ((_e6457 * _e2198) * (((smoothstep(0.1f, -0.3f, _e6458) * clamp((0.3f - _e6458), 0f, 1f)) * _e5515) * 2f)));
            }
            let _e6469 = phi_24696_;
            let _e6472 = global.member_13[3u];
            phi_24707_ = _e5723;
            phi_24695_ = _e6469;
            if (_e6472 > 0.5f) {
                let _e6475 = global.member_11;
                let _e6480 = global.member_11[3u];
                let _e6482 = global_3;
                let _e6483 = _e6482.xy;
                let _e6485 = global.member_12;
                let _e6490 = global.member_13;
                let _e6493 = clamp(floor((_e6483 * _e6485.xy)), vec2<f32>(0f, 0f), (_e6490.xy - vec2<f32>(1f, 1f)));
                let _e6498 = global.member_12[2u];
                let _e6502 = global.member_12[3u];
                let _e6507 = global.member_13[2u];
                let _e6512 = global.member_13[1u];
                let _e6518 = global.member_13[0u];
                let _e6522 = u32(((((clamp(floor(((log2(max((dot(_e6475.xyz, _e1404) + _e6480), 0.000001f)) * _e6498) + _e6502)), 0f, (_e6507 - 1f)) * _e6512) + _e6493.y) * _e6518) + _e6493.x));
                let _e6529 = global_21.member[(_e6522 >> bitcast<u32>(2i))][(_e6522 & 3u)];
                let _e6530 = (_e6529 & 65535u);
                phi_24738_ = _e5723;
                phi_24697_ = _e6469;
                phi_24626_ = _e6530;
                loop {
                    let _e6534 = phi_24738_;
                    let _e6536 = phi_24697_;
                    let _e6538 = phi_24626_;
                    local_157 = _e6534;
                    local_158 = _e6536;
                    if (_e6538 < (_e6530 + (_e6529 >> bitcast<u32>(16i)))) {
                        let _e6541 = (_e6538 / 3u);
                        let _e6548 = global_22.member[(_e6541 >> bitcast<u32>(2i))][(_e6541 & 3u)];
                        let _e6554 = ((_e6548 >> bitcast<u32>(((_e6538 - (_e6541 * 3u)) * 10u))) & 1023u);
                        let _e6557 = global_17.member[_e6554];
                        let _e6559 = (_e6557.xyz - _e1404);
                        let _e6560 = dot(_e6559, _e6559);
                        let _e6562 = (_e6560 * _e6557.w);
                        let _e6565 = clamp((1f - (_e6562 * _e6562)), 0f, 1f);
                        let _e6568 = (_e6559 * inverseSqrt(max(_e6560, 0.00000001f)));
                        let _e6571 = global_19.member[_e6554];
                        let _e6574 = global_20.member[_e6554];
                        let _e6582 = clamp(((dot(-(_e6568), _e6574.xyz) * _e6571.w) + _e6574.w), 0f, 1f);
                        let _e6589 = (_e6571.xyz * ((((_e6565 * _e6565) * _e6582) * _e6582) / max(_e6560, 0.0001f)));
                        if _e1414 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e6593 = global.member_21[2u];
                                    let _e6594 = u32(_e6593);
                                    if (_e6554 < _e6594) {
                                        let _e6598 = global.member_26[_e6554];
                                        let _e6601 = global.member_15[_e6554];
                                        let _e6610 = (_e6598.z * max((_e6601 * vec4<f32>(_e1404.x, _e1404.y, _e1404.z, 1f)).w, 0f));
                                        let _e6613 = global.member_25[0u];
                                        let _e6619 = global.member_25[1u];
                                        let _e6622 = ((_e1404 + (_e1411 * (_e6610 * _e6613))) + (_e6568 * (_e6610 * _e6619)));
                                        let _e6627 = (_e6601 * vec4<f32>(_e6622.x, _e6622.y, _e6622.z, 1f));
                                        if (_e6627.w <= 0f) {
                                            phi_24775_ = 1f;
                                            break;
                                        }
                                        let _e6632 = (_e6627.xyz / vec3(_e6627.w));
                                        let _e6634 = (_e6632.x < 0f);
                                        phi_18238_ = _e6634;
                                        if !(_e6634) {
                                            phi_18238_ = (_e6632.x > 1f);
                                        }
                                        let _e6638 = phi_18238_;
                                        phi_18245_ = _e6638;
                                        if !(_e6638) {
                                            phi_18245_ = (_e6632.y < 0f);
                                        }
                                        let _e6643 = phi_18245_;
                                        phi_18252_ = _e6643;
                                        if !(_e6643) {
                                            phi_18252_ = (_e6632.y > 1f);
                                        }
                                        let _e6648 = phi_18252_;
                                        phi_18259_ = _e6648;
                                        if !(_e6648) {
                                            phi_18259_ = (_e6632.z > 1f);
                                        }
                                        let _e6653 = phi_18259_;
                                        if _e6653 {
                                            phi_24775_ = 1f;
                                            break;
                                        }
                                        let _e6656 = _e6598.xy;
                                        let _e6658 = global.member_23;
                                        let _e6659 = _e6658.zw;
                                        let _e6662 = global.member_25[3u];
                                        let _e6664 = (_e6656 + (_e6632.xy * _e6659));
                                        let _e6666 = global.member_22;
                                        let _e6667 = _e6666.xy;
                                        let _e6668 = (_e6667 * 0.5f);
                                        let _e6669 = (_e6656 + _e6668);
                                        let _e6671 = ((_e6656 + _e6659) - _e6668);
                                        let _e6676 = vec4<f32>(_e6669.x, _e6669.y, _e6671.x, _e6671.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e6680 = global.member_25[2u];
                                                let _e6681 = i32(_e6680);
                                                if (_e6681 > 0i) {
                                                    let _e6686 = global.member_10[3u];
                                                    let _e6694 = (fract((52.982918f * fract(dot((_e6483 + vec2((5.588238f * _e6686))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_24774_ = vec2<f32>(cos(_e6694), sin(_e6694));
                                                    phi_24772_ = 0f;
                                                    phi_24771_ = 0f;
                                                    phi_24770_ = 0i;
                                                    loop {
                                                        let _e6701 = phi_24774_;
                                                        let _e6703 = phi_24772_;
                                                        let _e6705 = phi_24771_;
                                                        let _e6707 = phi_24770_;
                                                        local_106 = _e6705;
                                                        local_107 = _e6703;
                                                        if (_e6707 < _e6681) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6711 = ((f32(_e6707) + 0.5f) * (1f / f32(_e6681)));
                                                            let _e6715 = (1f - (0.5f * _e6711));
                                                            let _e6720 = clamp((_e6664 + ((_e6701 * sqrt(_e6711)) * (_e6667 * _e6662))), _e6676.xy, _e6676.zw);
                                                            let _e6725 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6720.x, _e6720.y, _e6632.z).xy, _e6632.z);
                                                            phi_24774_ = vec2<f32>(((_e6701.x * -0.7373688f) - (_e6701.y * 0.6754903f)), ((_e6701.x * 0.6754903f) + (_e6701.y * -0.7373688f)));
                                                            phi_24772_ = (_e6703 + _e6715);
                                                            phi_24771_ = (_e6705 + (_e6715 * _e6725));
                                                            phi_24770_ = (_e6707 + 1i);
                                                        }
                                                    }
                                                    let _e6740 = local_106;
                                                    let _e6742 = local_107;
                                                    phi_24773_ = (_e6740 / _e6742);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e6747 = global.member_22[2u];
                                                        let _e6748 = i32(_e6747);
                                                        if (_e6748 <= 0i) {
                                                            let _e6752 = clamp(_e6664, _e6676.xy, _e6676.zw);
                                                            let _e6757 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6752.x, _e6752.y, _e6632.z).xy, _e6632.z);
                                                            phi_24769_ = _e6757;
                                                            break;
                                                        }
                                                        let _e6759 = ((_e6664 / _e6667) + vec2<f32>(0.5f, 0.5f));
                                                        let _e6760 = floor(_e6759);
                                                        let _e6761 = (_e6759 - _e6760);
                                                        let _e6763 = (_e6748 == 1i);
                                                        if _e6763 {
                                                            let _e6764 = (_e6761 * 2f);
                                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e6764);
                                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e6764);
                                                            let _e6770 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e6761) / _e6770) - vec2<f32>(1f, 1f));
                                                            let _e6774 = local_23[1i];
                                                            local_24[1i] = ((_e6761 / _e6774) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e6778 = (_e6761 * 3f);
                                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e6778);
                                                            local_23[1i] = vec2<f32>(7f, 7f);
                                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e6778);
                                                            let _e6786 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e6761 * 2f)) / _e6786) - vec2<f32>(2f, 2f));
                                                            let _e6791 = local_23[1i];
                                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e6761) / _e6791);
                                                            let _e6794 = local_23[2i];
                                                            local_24[2i] = ((_e6761 / _e6794) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e6799 = select(3i, 2i, _e6763);
                                                        phi_24762_ = 0f;
                                                        phi_24759_ = 0i;
                                                        loop {
                                                            let _e6801 = phi_24762_;
                                                            let _e6803 = phi_24759_;
                                                            local_108 = _e6801;
                                                            if (_e6803 < _e6799) {
                                                                phi_24768_ = _e6801;
                                                                phi_24765_ = 0i;
                                                                loop {
                                                                    let _e6806 = phi_24768_;
                                                                    let _e6808 = phi_24765_;
                                                                    local_148 = _e6806;
                                                                    if (_e6808 < _e6799) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e6812 = local_24[_e6808][0u];
                                                                        let _e6815 = local_24[_e6803][1u];
                                                                        let _e6821 = clamp((_e6667 * ((_e6760 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6812, _e6815))), _e6676.xy, _e6676.zw);
                                                                        let _e6824 = local_23[_e6808][0u];
                                                                        let _e6827 = local_23[_e6803][1u];
                                                                        let _e6833 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6821.x, _e6821.y, _e6632.z).xy, _e6632.z);
                                                                        phi_24768_ = (_e6806 + ((_e6824 * _e6827) * _e6833));
                                                                        phi_24765_ = (_e6808 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9252 = local_148;
                                                                phi_24762_ = _e9252;
                                                                phi_24759_ = (_e6803 + 1i);
                                                            }
                                                        }
                                                        let _e6839 = local_108;
                                                        phi_24769_ = (_e6839 * select(0.0069444445f, 0.0625f, _e6763));
                                                        break;
                                                    }
                                                }
                                                let _e6842 = phi_24769_;
                                                phi_24773_ = _e6842;
                                                break;
                                            }
                                        }
                                        let _e6844 = phi_24773_;
                                        phi_24775_ = _e6844;
                                        break;
                                    }
                                    let _e6845 = (_e6554 - _e6594);
                                    let _e6848 = global.member_21[3u];
                                    if (_e6845 >= u32(_e6848)) {
                                        phi_24775_ = 1f;
                                        break;
                                    }
                                    let _e6853 = global.member_27[_e6845];
                                    let _e6856 = global.member_28[_e6845];
                                    let _e6858 = _e6853.xyz;
                                    let _e6861 = (_e6853.w * length((_e1404 - _e6858)));
                                    let _e6864 = global.member_25[0u];
                                    let _e6870 = global.member_25[1u];
                                    let _e6874 = (((_e1404 + (_e1411 * (_e6861 * _e6864))) + (_e6568 * (_e6861 * _e6870))) - _e6858);
                                    let _e6875 = abs(_e6874);
                                    let _e6878 = (_e6875.x >= _e6875.y);
                                    phi_18331_ = _e6878;
                                    if _e6878 {
                                        phi_18331_ = (_e6875.x >= _e6875.z);
                                    }
                                    let _e6882 = phi_18331_;
                                    if _e6882 {
                                        phi_24741_ = select(1i, 0i, (_e6874.x > 0f));
                                        phi_24739_ = _e6875.x;
                                    } else {
                                        let _e6887 = (_e6875.y >= _e6875.z);
                                        if _e6887 {
                                            phi_24742_ = select(3i, 2i, (_e6874.y > 0f));
                                        } else {
                                            phi_24742_ = select(5i, 4i, (_e6874.z > 0f));
                                        }
                                        let _e6895 = phi_24742_;
                                        phi_24741_ = _e6895;
                                        phi_24739_ = select(_e6875.z, _e6875.y, _e6887);
                                    }
                                    let _e6898 = phi_24741_;
                                    let _e6900 = phi_24739_;
                                    if (_e6900 <= 0f) {
                                        phi_24775_ = 1f;
                                        break;
                                    }
                                    local_25 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e6903 = local_25[_e6898];
                                    local_26 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e6906 = local_26[_e6898];
                                    let _e6911 = global.member_24[2u];
                                    let _e6914 = (vec2<f32>(dot(_e6874, _e6903), dot(_e6874, _e6906)) / vec2((_e6900 * _e6911)));
                                    let _e6918 = (_e6856.z + (_e6856.w / _e6900));
                                    if (_e6918 > 1f) {
                                        phi_24775_ = 1f;
                                        break;
                                    }
                                    let _e6933 = global.member_24;
                                    let _e6934 = _e6933.xy;
                                    let _e6936 = (_e6856.xy + (vec2<f32>(f32((_e6898 - (i32(floor((f32(_e6898) / f32(3i)))) * 3i))), f32((_e6898 / 3i))) * _e6934));
                                    let _e6946 = global.member_25[3u];
                                    let _e6948 = (_e6936 + (vec2<f32>((0.5f + (0.5f * _e6914.x)), (0.5f - (0.5f * _e6914.y))) * _e6934));
                                    let _e6950 = global.member_22;
                                    let _e6951 = _e6950.xy;
                                    let _e6952 = (_e6951 * 0.5f);
                                    let _e6953 = (_e6936 + _e6952);
                                    let _e6955 = ((_e6936 + _e6934) - _e6952);
                                    let _e6960 = vec4<f32>(_e6953.x, _e6953.y, _e6955.x, _e6955.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6964 = global.member_25[2u];
                                            let _e6965 = i32(_e6964);
                                            if (_e6965 > 0i) {
                                                let _e6970 = global.member_10[3u];
                                                let _e6978 = (fract((52.982918f * fract(dot((_e6483 + vec2((5.588238f * _e6970))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_24758_ = vec2<f32>(cos(_e6978), sin(_e6978));
                                                phi_24756_ = 0f;
                                                phi_24755_ = 0f;
                                                phi_24754_ = 0i;
                                                loop {
                                                    let _e6985 = phi_24758_;
                                                    let _e6987 = phi_24756_;
                                                    let _e6989 = phi_24755_;
                                                    let _e6991 = phi_24754_;
                                                    local_109 = _e6989;
                                                    local_110 = _e6987;
                                                    if (_e6991 < _e6965) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6995 = ((f32(_e6991) + 0.5f) * (1f / f32(_e6965)));
                                                        let _e6999 = (1f - (0.5f * _e6995));
                                                        let _e7004 = clamp((_e6948 + ((_e6985 * sqrt(_e6995)) * (_e6951 * _e6946))), _e6960.xy, _e6960.zw);
                                                        let _e7009 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7004.x, _e7004.y, _e6918).xy, _e6918);
                                                        phi_24758_ = vec2<f32>(((_e6985.x * -0.7373688f) - (_e6985.y * 0.6754903f)), ((_e6985.x * 0.6754903f) + (_e6985.y * -0.7373688f)));
                                                        phi_24756_ = (_e6987 + _e6999);
                                                        phi_24755_ = (_e6989 + (_e6999 * _e7009));
                                                        phi_24754_ = (_e6991 + 1i);
                                                    }
                                                }
                                                let _e7024 = local_109;
                                                let _e7026 = local_110;
                                                phi_24757_ = (_e7024 / _e7026);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7031 = global.member_22[2u];
                                                    let _e7032 = i32(_e7031);
                                                    if (_e7032 <= 0i) {
                                                        let _e7036 = clamp(_e6948, _e6960.xy, _e6960.zw);
                                                        let _e7041 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7036.x, _e7036.y, _e6918).xy, _e6918);
                                                        phi_24753_ = _e7041;
                                                        break;
                                                    }
                                                    let _e7043 = ((_e6948 / _e6951) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7044 = floor(_e7043);
                                                    let _e7045 = (_e7043 - _e7044);
                                                    let _e7047 = (_e7032 == 1i);
                                                    if _e7047 {
                                                        let _e7048 = (_e7045 * 2f);
                                                        local_21[0i] = (vec2<f32>(3f, 3f) - _e7048);
                                                        local_21[1i] = (vec2<f32>(1f, 1f) + _e7048);
                                                        let _e7054 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(2f, 2f) - _e7045) / _e7054) - vec2<f32>(1f, 1f));
                                                        let _e7058 = local_21[1i];
                                                        local_22[1i] = ((_e7045 / _e7058) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7062 = (_e7045 * 3f);
                                                        local_21[0i] = (vec2<f32>(4f, 4f) - _e7062);
                                                        local_21[1i] = vec2<f32>(7f, 7f);
                                                        local_21[2i] = (vec2<f32>(1f, 1f) + _e7062);
                                                        let _e7070 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(3f, 3f) - (_e7045 * 2f)) / _e7070) - vec2<f32>(2f, 2f));
                                                        let _e7075 = local_21[1i];
                                                        local_22[1i] = ((vec2<f32>(3f, 3f) + _e7045) / _e7075);
                                                        let _e7078 = local_21[2i];
                                                        local_22[2i] = ((_e7045 / _e7078) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7083 = select(3i, 2i, _e7047);
                                                    phi_24746_ = 0f;
                                                    phi_24743_ = 0i;
                                                    loop {
                                                        let _e7085 = phi_24746_;
                                                        let _e7087 = phi_24743_;
                                                        local_111 = _e7085;
                                                        if (_e7087 < _e7083) {
                                                            phi_24752_ = _e7085;
                                                            phi_24749_ = 0i;
                                                            loop {
                                                                let _e7090 = phi_24752_;
                                                                let _e7092 = phi_24749_;
                                                                local_149 = _e7090;
                                                                if (_e7092 < _e7083) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7096 = local_22[_e7092][0u];
                                                                    let _e7099 = local_22[_e7087][1u];
                                                                    let _e7105 = clamp((_e6951 * ((_e7044 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7096, _e7099))), _e6960.xy, _e6960.zw);
                                                                    let _e7108 = local_21[_e7092][0u];
                                                                    let _e7111 = local_21[_e7087][1u];
                                                                    let _e7117 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7105.x, _e7105.y, _e6918).xy, _e6918);
                                                                    phi_24752_ = (_e7090 + ((_e7108 * _e7111) * _e7117));
                                                                    phi_24749_ = (_e7092 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9271 = local_149;
                                                            phi_24746_ = _e9271;
                                                            phi_24743_ = (_e7087 + 1i);
                                                        }
                                                    }
                                                    let _e7123 = local_111;
                                                    phi_24753_ = (_e7123 * select(0.0069444445f, 0.0625f, _e7047));
                                                    break;
                                                }
                                            }
                                            let _e7126 = phi_24753_;
                                            phi_24757_ = _e7126;
                                            break;
                                        }
                                    }
                                    let _e7128 = phi_24757_;
                                    phi_24775_ = _e7128;
                                    break;
                                }
                            }
                            let _e7130 = phi_24775_;
                            phi_24776_ = _e7130;
                        } else {
                            phi_24776_ = 1f;
                        }
                        let _e7132 = phi_24776_;
                        let _e7134 = dot(_e5566, _e6568);
                        let _e7136 = vec3<f32>(dot(_e5559, _e6568), _e7134, dot(_e5573, _e6568));
                        if _e5510 {
                            let _e7137 = clamp(_e7136, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e7141 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e7137 * _e7137)), vec3<f32>(0f, 0f, 0f)));
                            phi_24778_ = vec3<f32>(0f, 0f, 0f);
                            phi_24777_ = 0i;
                            loop {
                                let _e7143 = phi_24778_;
                                let _e7145 = phi_24777_;
                                local_112 = _e7143;
                                if (_e7145 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7150 = local_3[_e7145];
                                    let _e7153 = local_2[_e7145];
                                    let _e7157 = local_3[_e7145];
                                    let _e7159 = local_2[_e7145];
                                    let _e7167 = local_1[_e7145];
                                    let _e7170 = local[_e7145];
                                    let _e7174 = local_1[_e7145];
                                    let _e7176 = local[_e7145];
                                    phi_24778_ = (_e7143 + ((((max(_e7137, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e7137 * _e7150) - (_e7141 * _e7153)), vec3<f32>(0f, 0f, 0f)) + max(((_e7137 * _e7157) + (_e7141 * _e7159)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e7137 * _e7167) - (_e7141 * _e7170)), vec3<f32>(0f, 0f, 0f)) + max(((_e7137 * _e7174) + (_e7141 * _e7176)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e7145 == 0i))));
                                    phi_24777_ = (_e7145 + 1i);
                                }
                            }
                            let _e7190 = local_112;
                            phi_24779_ = mix(max(_e7136, vec3<f32>(0f, 0f, 0f)), _e7190, _e5498);
                        } else {
                            phi_24779_ = vec3(max(_e7134, 0f));
                        }
                        let _e7195 = phi_24779_;
                        let _e7198 = (_e6536 + ((_e7195 * _e6589) * _e7132));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7201 = normalize((_e6568 + _e1406));
                                let _e7203 = clamp(dot(_e5487, _e6568), 0f, 1f);
                                if (_e7203 <= 0f) {
                                    phi_24827_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e7206 = clamp(dot(_e5487, _e7201), 0f, 1f);
                                let _e7216 = global_23.member_2[0u];
                                let _e7218 = clamp((_e3118 * _e7216), 0.045f, 1f);
                                let _e7219 = (_e7218 * _e7218);
                                let _e7220 = (_e7219 * _e7219);
                                let _e7221 = (_e7206 * _e7206);
                                let _e7224 = ((_e7221 * (_e7220 - 1f)) + 1f);
                                let _e7228 = (_e5489 * _e5489);
                                let _e7229 = (1f - _e7220);
                                let _e7234 = (_e7203 * _e7203);
                                let _e7242 = ((_e7220 / ((3.1415927f * _e7224) * _e7224)) * (0.5f / max(((_e7203 * sqrt(((_e7228 * _e7229) + _e7220))) + (_e5489 * sqrt(((_e7234 * _e7229) + _e7220)))), 0.00001f)));
                                let _e7245 = global_23.member_2[3u];
                                phi_24826_ = _e7242;
                                if (_e7245 > 0.5f) {
                                    let _e7249 = global_23.member_2[1u];
                                    let _e7251 = clamp((_e3118 * _e7249), 0.045f, 1f);
                                    let _e7252 = (_e7251 * _e7251);
                                    let _e7253 = (_e7252 * _e7252);
                                    let _e7256 = ((_e7221 * (_e7253 - 1f)) + 1f);
                                    let _e7260 = (1f - _e7253);
                                    let _e7275 = global_23.member_2[2u];
                                    phi_24826_ = mix(_e7242, ((_e7253 / ((3.1415927f * _e7256) * _e7256)) * (0.5f / max(((_e7203 * sqrt(((_e7228 * _e7260) + _e7253))) + (_e5489 * sqrt(((_e7234 * _e7260) + _e7253)))), 0.00001f))), _e7275);
                                }
                                let _e7278 = phi_24826_;
                                phi_24827_ = ((_e5493 + ((vec3<f32>(1f, 1f, 1f) - _e5493) * pow((1f - clamp(dot(_e1406, _e7201), 0f, 1f)), 5f))) * ((_e7278 * 3.1415927f) * _e7203));
                                break;
                            }
                        }
                        let _e7283 = phi_24827_;
                        local_146 = (_e6534 + ((_e7283 * _e6589) * _e7132));
                        phi_15188_ = _e5516;
                        if _e5516 {
                            phi_15188_ = (dot(_e1411, _e6568) < 0.1f);
                        }
                        let _e7290 = phi_15188_;
                        phi_25818_ = _e7198;
                        if _e7290 {
                            if _e1414 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7294 = global.member_21[2u];
                                        let _e7297 = global.member_21[3u];
                                        if (_e6554 >= u32((_e7294 + _e7297))) {
                                            let _e7304 = global_23.member_1[1u];
                                            let _e7307 = ((1200f / _e5527) / (0.6f + (6f * _e7304)));
                                            let _e7309 = (-(_e7307) * _e7307);
                                            phi_24970_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7309 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7309 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7309 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7309 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7309 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7309 * 0.13495277f))));
                                            break;
                                        }
                                        let _e7334 = (_e1404 - (_e1411 * 0.004f));
                                        let _e7336 = (_e7334 + (_e6568 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7338 = u32(_e7294);
                                                let _e7339 = (_e6554 < _e7338);
                                                local_119 = _e7339;
                                                local_123 = _e7338;
                                                if _e7339 {
                                                    let _e7342 = global.member_26[_e6554];
                                                    let _e7345 = global.member_15[_e6554];
                                                    let _e7354 = (_e7342.z * max((_e7345 * vec4<f32>(_e7336.x, _e7336.y, _e7336.z, 1f)).w, 0f));
                                                    let _e7357 = global.member_25[0u];
                                                    let _e7363 = global.member_25[1u];
                                                    let _e7366 = ((_e7336 + (_e1411 * (_e7354 * _e7357))) + (_e6568 * (_e7354 * _e7363)));
                                                    let _e7371 = (_e7345 * vec4<f32>(_e7366.x, _e7366.y, _e7366.z, 1f));
                                                    if (_e7371.w <= 0f) {
                                                        phi_24889_ = 1f;
                                                        break;
                                                    }
                                                    let _e7376 = (_e7371.xyz / vec3(_e7371.w));
                                                    let _e7378 = (_e7376.x < 0f);
                                                    phi_19705_ = _e7378;
                                                    if !(_e7378) {
                                                        phi_19705_ = (_e7376.x > 1f);
                                                    }
                                                    let _e7382 = phi_19705_;
                                                    phi_19712_ = _e7382;
                                                    if !(_e7382) {
                                                        phi_19712_ = (_e7376.y < 0f);
                                                    }
                                                    let _e7387 = phi_19712_;
                                                    phi_19719_ = _e7387;
                                                    if !(_e7387) {
                                                        phi_19719_ = (_e7376.y > 1f);
                                                    }
                                                    let _e7392 = phi_19719_;
                                                    phi_19726_ = _e7392;
                                                    if !(_e7392) {
                                                        phi_19726_ = (_e7376.z > 1f);
                                                    }
                                                    let _e7397 = phi_19726_;
                                                    if _e7397 {
                                                        phi_24889_ = 1f;
                                                        break;
                                                    }
                                                    let _e7400 = _e7342.xy;
                                                    let _e7402 = global.member_23;
                                                    let _e7403 = _e7402.zw;
                                                    let _e7406 = global.member_25[3u];
                                                    let _e7408 = (_e7400 + (_e7376.xy * _e7403));
                                                    let _e7410 = global.member_22;
                                                    let _e7411 = _e7410.xy;
                                                    let _e7412 = (_e7411 * 0.5f);
                                                    let _e7413 = (_e7400 + _e7412);
                                                    let _e7415 = ((_e7400 + _e7403) - _e7412);
                                                    let _e7420 = vec4<f32>(_e7413.x, _e7413.y, _e7415.x, _e7415.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e7424 = global.member_25[2u];
                                                            let _e7425 = i32(_e7424);
                                                            if (_e7425 > 0i) {
                                                                let _e7430 = global.member_10[3u];
                                                                let _e7438 = (fract((52.982918f * fract(dot((_e6483 + vec2((5.588238f * _e7430))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_24888_ = vec2<f32>(cos(_e7438), sin(_e7438));
                                                                phi_24886_ = 0f;
                                                                phi_24885_ = 0f;
                                                                phi_24884_ = 0i;
                                                                loop {
                                                                    let _e7445 = phi_24888_;
                                                                    let _e7447 = phi_24886_;
                                                                    let _e7449 = phi_24885_;
                                                                    let _e7451 = phi_24884_;
                                                                    local_113 = _e7449;
                                                                    local_114 = _e7447;
                                                                    if (_e7451 < _e7425) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e7455 = ((f32(_e7451) + 0.5f) * (1f / f32(_e7425)));
                                                                        let _e7459 = (1f - (0.5f * _e7455));
                                                                        let _e7464 = clamp((_e7408 + ((_e7445 * sqrt(_e7455)) * (_e7411 * _e7406))), _e7420.xy, _e7420.zw);
                                                                        let _e7469 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7464.x, _e7464.y, _e7376.z).xy, _e7376.z);
                                                                        phi_24888_ = vec2<f32>(((_e7445.x * -0.7373688f) - (_e7445.y * 0.6754903f)), ((_e7445.x * 0.6754903f) + (_e7445.y * -0.7373688f)));
                                                                        phi_24886_ = (_e7447 + _e7459);
                                                                        phi_24885_ = (_e7449 + (_e7459 * _e7469));
                                                                        phi_24884_ = (_e7451 + 1i);
                                                                    }
                                                                }
                                                                let _e7484 = local_113;
                                                                let _e7486 = local_114;
                                                                phi_24887_ = (_e7484 / _e7486);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e7491 = global.member_22[2u];
                                                                    let _e7492 = i32(_e7491);
                                                                    if (_e7492 <= 0i) {
                                                                        let _e7496 = clamp(_e7408, _e7420.xy, _e7420.zw);
                                                                        let _e7501 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7496.x, _e7496.y, _e7376.z).xy, _e7376.z);
                                                                        phi_24883_ = _e7501;
                                                                        break;
                                                                    }
                                                                    let _e7503 = ((_e7408 / _e7411) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e7504 = floor(_e7503);
                                                                    let _e7505 = (_e7503 - _e7504);
                                                                    let _e7507 = (_e7492 == 1i);
                                                                    if _e7507 {
                                                                        let _e7508 = (_e7505 * 2f);
                                                                        local_15[0i] = (vec2<f32>(3f, 3f) - _e7508);
                                                                        local_15[1i] = (vec2<f32>(1f, 1f) + _e7508);
                                                                        let _e7514 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(2f, 2f) - _e7505) / _e7514) - vec2<f32>(1f, 1f));
                                                                        let _e7518 = local_15[1i];
                                                                        local_16[1i] = ((_e7505 / _e7518) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e7522 = (_e7505 * 3f);
                                                                        local_15[0i] = (vec2<f32>(4f, 4f) - _e7522);
                                                                        local_15[1i] = vec2<f32>(7f, 7f);
                                                                        local_15[2i] = (vec2<f32>(1f, 1f) + _e7522);
                                                                        let _e7530 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(3f, 3f) - (_e7505 * 2f)) / _e7530) - vec2<f32>(2f, 2f));
                                                                        let _e7535 = local_15[1i];
                                                                        local_16[1i] = ((vec2<f32>(3f, 3f) + _e7505) / _e7535);
                                                                        let _e7538 = local_15[2i];
                                                                        local_16[2i] = ((_e7505 / _e7538) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e7543 = select(3i, 2i, _e7507);
                                                                    phi_24876_ = 0f;
                                                                    phi_24873_ = 0i;
                                                                    loop {
                                                                        let _e7545 = phi_24876_;
                                                                        let _e7547 = phi_24873_;
                                                                        local_115 = _e7545;
                                                                        if (_e7547 < _e7543) {
                                                                            phi_24882_ = _e7545;
                                                                            phi_24879_ = 0i;
                                                                            loop {
                                                                                let _e7550 = phi_24882_;
                                                                                let _e7552 = phi_24879_;
                                                                                local_150 = _e7550;
                                                                                if (_e7552 < _e7543) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e7556 = local_16[_e7552][0u];
                                                                                    let _e7559 = local_16[_e7547][1u];
                                                                                    let _e7565 = clamp((_e7411 * ((_e7504 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7556, _e7559))), _e7420.xy, _e7420.zw);
                                                                                    let _e7568 = local_15[_e7552][0u];
                                                                                    let _e7571 = local_15[_e7547][1u];
                                                                                    let _e7577 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7565.x, _e7565.y, _e7376.z).xy, _e7376.z);
                                                                                    phi_24882_ = (_e7550 + ((_e7568 * _e7571) * _e7577));
                                                                                    phi_24879_ = (_e7552 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9299 = local_150;
                                                                            phi_24876_ = _e9299;
                                                                            phi_24873_ = (_e7547 + 1i);
                                                                        }
                                                                    }
                                                                    let _e7583 = local_115;
                                                                    phi_24883_ = (_e7583 * select(0.0069444445f, 0.0625f, _e7507));
                                                                    break;
                                                                }
                                                            }
                                                            let _e7586 = phi_24883_;
                                                            phi_24887_ = _e7586;
                                                            break;
                                                        }
                                                    }
                                                    let _e7588 = phi_24887_;
                                                    phi_24889_ = _e7588;
                                                    break;
                                                }
                                                let _e7589 = (_e6554 - _e7338);
                                                if (_e7589 >= u32(_e7297)) {
                                                    phi_24889_ = 1f;
                                                    break;
                                                }
                                                let _e7594 = global.member_27[_e7589];
                                                let _e7597 = global.member_28[_e7589];
                                                let _e7599 = _e7594.xyz;
                                                let _e7602 = (_e7594.w * length((_e7336 - _e7599)));
                                                let _e7605 = global.member_25[0u];
                                                let _e7611 = global.member_25[1u];
                                                let _e7615 = (((_e7336 + (_e1411 * (_e7602 * _e7605))) + (_e6568 * (_e7602 * _e7611))) - _e7599);
                                                let _e7616 = abs(_e7615);
                                                let _e7619 = (_e7616.x >= _e7616.y);
                                                phi_19798_ = _e7619;
                                                if _e7619 {
                                                    phi_19798_ = (_e7616.x >= _e7616.z);
                                                }
                                                let _e7623 = phi_19798_;
                                                if _e7623 {
                                                    phi_24855_ = select(1i, 0i, (_e7615.x > 0f));
                                                    phi_24853_ = _e7616.x;
                                                } else {
                                                    let _e7628 = (_e7616.y >= _e7616.z);
                                                    if _e7628 {
                                                        phi_24856_ = select(3i, 2i, (_e7615.y > 0f));
                                                    } else {
                                                        phi_24856_ = select(5i, 4i, (_e7615.z > 0f));
                                                    }
                                                    let _e7636 = phi_24856_;
                                                    phi_24855_ = _e7636;
                                                    phi_24853_ = select(_e7616.z, _e7616.y, _e7628);
                                                }
                                                let _e7639 = phi_24855_;
                                                let _e7641 = phi_24853_;
                                                if (_e7641 <= 0f) {
                                                    phi_24889_ = 1f;
                                                    break;
                                                }
                                                local_17 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e7644 = local_17[_e7639];
                                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e7647 = local_18[_e7639];
                                                let _e7652 = global.member_24[2u];
                                                let _e7655 = (vec2<f32>(dot(_e7615, _e7644), dot(_e7615, _e7647)) / vec2((_e7641 * _e7652)));
                                                let _e7659 = (_e7597.z + (_e7597.w / _e7641));
                                                if (_e7659 > 1f) {
                                                    phi_24889_ = 1f;
                                                    break;
                                                }
                                                let _e7674 = global.member_24;
                                                let _e7675 = _e7674.xy;
                                                let _e7677 = (_e7597.xy + (vec2<f32>(f32((_e7639 - (i32(floor((f32(_e7639) / f32(3i)))) * 3i))), f32((_e7639 / 3i))) * _e7675));
                                                let _e7687 = global.member_25[3u];
                                                let _e7689 = (_e7677 + (vec2<f32>((0.5f + (0.5f * _e7655.x)), (0.5f - (0.5f * _e7655.y))) * _e7675));
                                                let _e7691 = global.member_22;
                                                let _e7692 = _e7691.xy;
                                                let _e7693 = (_e7692 * 0.5f);
                                                let _e7694 = (_e7677 + _e7693);
                                                let _e7696 = ((_e7677 + _e7675) - _e7693);
                                                let _e7701 = vec4<f32>(_e7694.x, _e7694.y, _e7696.x, _e7696.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7705 = global.member_25[2u];
                                                        let _e7706 = i32(_e7705);
                                                        if (_e7706 > 0i) {
                                                            let _e7711 = global.member_10[3u];
                                                            let _e7719 = (fract((52.982918f * fract(dot((_e6483 + vec2((5.588238f * _e7711))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_24872_ = vec2<f32>(cos(_e7719), sin(_e7719));
                                                            phi_24870_ = 0f;
                                                            phi_24869_ = 0f;
                                                            phi_24868_ = 0i;
                                                            loop {
                                                                let _e7726 = phi_24872_;
                                                                let _e7728 = phi_24870_;
                                                                let _e7730 = phi_24869_;
                                                                let _e7732 = phi_24868_;
                                                                local_116 = _e7730;
                                                                local_117 = _e7728;
                                                                if (_e7732 < _e7706) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7736 = ((f32(_e7732) + 0.5f) * (1f / f32(_e7706)));
                                                                    let _e7740 = (1f - (0.5f * _e7736));
                                                                    let _e7745 = clamp((_e7689 + ((_e7726 * sqrt(_e7736)) * (_e7692 * _e7687))), _e7701.xy, _e7701.zw);
                                                                    let _e7750 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7745.x, _e7745.y, _e7659).xy, _e7659);
                                                                    phi_24872_ = vec2<f32>(((_e7726.x * -0.7373688f) - (_e7726.y * 0.6754903f)), ((_e7726.x * 0.6754903f) + (_e7726.y * -0.7373688f)));
                                                                    phi_24870_ = (_e7728 + _e7740);
                                                                    phi_24869_ = (_e7730 + (_e7740 * _e7750));
                                                                    phi_24868_ = (_e7732 + 1i);
                                                                }
                                                            }
                                                            let _e7765 = local_116;
                                                            let _e7767 = local_117;
                                                            phi_24871_ = (_e7765 / _e7767);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e7772 = global.member_22[2u];
                                                                let _e7773 = i32(_e7772);
                                                                if (_e7773 <= 0i) {
                                                                    let _e7777 = clamp(_e7689, _e7701.xy, _e7701.zw);
                                                                    let _e7782 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7777.x, _e7777.y, _e7659).xy, _e7659);
                                                                    phi_24867_ = _e7782;
                                                                    break;
                                                                }
                                                                let _e7784 = ((_e7689 / _e7692) + vec2<f32>(0.5f, 0.5f));
                                                                let _e7785 = floor(_e7784);
                                                                let _e7786 = (_e7784 - _e7785);
                                                                let _e7788 = (_e7773 == 1i);
                                                                if _e7788 {
                                                                    let _e7789 = (_e7786 * 2f);
                                                                    local_13[0i] = (vec2<f32>(3f, 3f) - _e7789);
                                                                    local_13[1i] = (vec2<f32>(1f, 1f) + _e7789);
                                                                    let _e7795 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(2f, 2f) - _e7786) / _e7795) - vec2<f32>(1f, 1f));
                                                                    let _e7799 = local_13[1i];
                                                                    local_14[1i] = ((_e7786 / _e7799) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e7803 = (_e7786 * 3f);
                                                                    local_13[0i] = (vec2<f32>(4f, 4f) - _e7803);
                                                                    local_13[1i] = vec2<f32>(7f, 7f);
                                                                    local_13[2i] = (vec2<f32>(1f, 1f) + _e7803);
                                                                    let _e7811 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(3f, 3f) - (_e7786 * 2f)) / _e7811) - vec2<f32>(2f, 2f));
                                                                    let _e7816 = local_13[1i];
                                                                    local_14[1i] = ((vec2<f32>(3f, 3f) + _e7786) / _e7816);
                                                                    let _e7819 = local_13[2i];
                                                                    local_14[2i] = ((_e7786 / _e7819) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e7824 = select(3i, 2i, _e7788);
                                                                phi_24860_ = 0f;
                                                                phi_24857_ = 0i;
                                                                loop {
                                                                    let _e7826 = phi_24860_;
                                                                    let _e7828 = phi_24857_;
                                                                    local_118 = _e7826;
                                                                    if (_e7828 < _e7824) {
                                                                        phi_24866_ = _e7826;
                                                                        phi_24863_ = 0i;
                                                                        loop {
                                                                            let _e7831 = phi_24866_;
                                                                            let _e7833 = phi_24863_;
                                                                            local_151 = _e7831;
                                                                            if (_e7833 < _e7824) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e7837 = local_14[_e7833][0u];
                                                                                let _e7840 = local_14[_e7828][1u];
                                                                                let _e7846 = clamp((_e7692 * ((_e7785 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7837, _e7840))), _e7701.xy, _e7701.zw);
                                                                                let _e7849 = local_13[_e7833][0u];
                                                                                let _e7852 = local_13[_e7828][1u];
                                                                                let _e7858 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7846.x, _e7846.y, _e7659).xy, _e7659);
                                                                                phi_24866_ = (_e7831 + ((_e7849 * _e7852) * _e7858));
                                                                                phi_24863_ = (_e7833 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9318 = local_151;
                                                                        phi_24860_ = _e9318;
                                                                        phi_24857_ = (_e7828 + 1i);
                                                                    }
                                                                }
                                                                let _e7864 = local_118;
                                                                phi_24867_ = (_e7864 * select(0.0069444445f, 0.0625f, _e7788));
                                                                break;
                                                            }
                                                        }
                                                        let _e7867 = phi_24867_;
                                                        phi_24871_ = _e7867;
                                                        break;
                                                    }
                                                }
                                                let _e7869 = phi_24871_;
                                                phi_24889_ = _e7869;
                                                break;
                                            }
                                        }
                                        let _e7871 = phi_24889_;
                                        if (_e7871 <= 0f) {
                                            phi_24970_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_24892_ = vec3<f32>(1f, 1f, 1f);
                                        phi_24891_ = vec3<f32>(0f, 0f, 0f);
                                        phi_24890_ = 0i;
                                        loop {
                                            let _e7874 = phi_24892_;
                                            let _e7876 = phi_24891_;
                                            let _e7878 = phi_24890_;
                                            local_156 = _e7876;
                                            if (_e7878 < 4i) {
                                                local_19 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e7881 = local_19[_e7878];
                                                let _e7885 = global_23.member_1[1u];
                                                let _e7888 = ((_e7881 * 1000f) / (0.6f + (6f * _e7885)));
                                                let _e7890 = (-(_e7888) * _e7888);
                                                let _e7913 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7890 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7890 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7890 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7890 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7890 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7890 * 0.13495277f))));
                                                local_20 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e7916 = local_20[_e7878];
                                                let _e7918 = (_e7334 + (_e6568 * _e7916));
                                                local_152 = _e7913;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7921 = local_119;
                                                        if _e7921 {
                                                            let _e7924 = global.member_26[_e6554];
                                                            let _e7927 = global.member_15[_e6554];
                                                            let _e7936 = (_e7924.z * max((_e7927 * vec4<f32>(_e7918.x, _e7918.y, _e7918.z, 1f)).w, 0f));
                                                            let _e7939 = global.member_25[0u];
                                                            let _e7945 = global.member_25[1u];
                                                            let _e7948 = ((_e7918 + (_e1411 * (_e7936 * _e7939))) + (_e6568 * (_e7936 * _e7945)));
                                                            let _e7953 = (_e7927 * vec4<f32>(_e7948.x, _e7948.y, _e7948.z, 1f));
                                                            if (_e7953.w <= 0f) {
                                                                phi_24929_ = 1f;
                                                                break;
                                                            }
                                                            let _e7958 = (_e7953.xyz / vec3(_e7953.w));
                                                            let _e7960 = (_e7958.x < 0f);
                                                            phi_20768_ = _e7960;
                                                            if !(_e7960) {
                                                                phi_20768_ = (_e7958.x > 1f);
                                                            }
                                                            let _e7964 = phi_20768_;
                                                            phi_20775_ = _e7964;
                                                            if !(_e7964) {
                                                                phi_20775_ = (_e7958.y < 0f);
                                                            }
                                                            let _e7969 = phi_20775_;
                                                            phi_20782_ = _e7969;
                                                            if !(_e7969) {
                                                                phi_20782_ = (_e7958.y > 1f);
                                                            }
                                                            let _e7974 = phi_20782_;
                                                            phi_20789_ = _e7974;
                                                            if !(_e7974) {
                                                                phi_20789_ = (_e7958.z > 1f);
                                                            }
                                                            let _e7979 = phi_20789_;
                                                            if _e7979 {
                                                                phi_24929_ = 1f;
                                                                break;
                                                            }
                                                            let _e7982 = _e7924.xy;
                                                            let _e7984 = global.member_23;
                                                            let _e7985 = _e7984.zw;
                                                            let _e7988 = global.member_25[3u];
                                                            let _e7990 = (_e7982 + (_e7958.xy * _e7985));
                                                            let _e7992 = global.member_22;
                                                            let _e7993 = _e7992.xy;
                                                            let _e7994 = (_e7993 * 0.5f);
                                                            let _e7995 = (_e7982 + _e7994);
                                                            let _e7997 = ((_e7982 + _e7985) - _e7994);
                                                            let _e8002 = vec4<f32>(_e7995.x, _e7995.y, _e7997.x, _e7997.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e8006 = global.member_25[2u];
                                                                    let _e8007 = i32(_e8006);
                                                                    if (_e8007 > 0i) {
                                                                        let _e8012 = global.member_10[3u];
                                                                        let _e8020 = (fract((52.982918f * fract(dot((_e6483 + vec2((5.588238f * _e8012))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_24928_ = vec2<f32>(cos(_e8020), sin(_e8020));
                                                                        phi_24926_ = 0f;
                                                                        phi_24925_ = 0f;
                                                                        phi_24924_ = 0i;
                                                                        loop {
                                                                            let _e8027 = phi_24928_;
                                                                            let _e8029 = phi_24926_;
                                                                            let _e8031 = phi_24925_;
                                                                            let _e8033 = phi_24924_;
                                                                            local_120 = _e8031;
                                                                            local_121 = _e8029;
                                                                            if (_e8033 < _e8007) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e8037 = ((f32(_e8033) + 0.5f) * (1f / f32(_e8007)));
                                                                                let _e8041 = (1f - (0.5f * _e8037));
                                                                                let _e8046 = clamp((_e7990 + ((_e8027 * sqrt(_e8037)) * (_e7993 * _e7988))), _e8002.xy, _e8002.zw);
                                                                                let _e8051 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8046.x, _e8046.y, _e7958.z).xy, _e7958.z);
                                                                                phi_24928_ = vec2<f32>(((_e8027.x * -0.7373688f) - (_e8027.y * 0.6754903f)), ((_e8027.x * 0.6754903f) + (_e8027.y * -0.7373688f)));
                                                                                phi_24926_ = (_e8029 + _e8041);
                                                                                phi_24925_ = (_e8031 + (_e8041 * _e8051));
                                                                                phi_24924_ = (_e8033 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8066 = local_120;
                                                                        let _e8068 = local_121;
                                                                        phi_24927_ = (_e8066 / _e8068);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e8073 = global.member_22[2u];
                                                                            let _e8074 = i32(_e8073);
                                                                            if (_e8074 <= 0i) {
                                                                                let _e8078 = clamp(_e7990, _e8002.xy, _e8002.zw);
                                                                                let _e8083 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8078.x, _e8078.y, _e7958.z).xy, _e7958.z);
                                                                                phi_24923_ = _e8083;
                                                                                break;
                                                                            }
                                                                            let _e8085 = ((_e7990 / _e7993) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e8086 = floor(_e8085);
                                                                            let _e8087 = (_e8085 - _e8086);
                                                                            let _e8089 = (_e8074 == 1i);
                                                                            if _e8089 {
                                                                                let _e8090 = (_e8087 * 2f);
                                                                                local_9[0i] = (vec2<f32>(3f, 3f) - _e8090);
                                                                                local_9[1i] = (vec2<f32>(1f, 1f) + _e8090);
                                                                                let _e8096 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(2f, 2f) - _e8087) / _e8096) - vec2<f32>(1f, 1f));
                                                                                let _e8100 = local_9[1i];
                                                                                local_10[1i] = ((_e8087 / _e8100) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e8104 = (_e8087 * 3f);
                                                                                local_9[0i] = (vec2<f32>(4f, 4f) - _e8104);
                                                                                local_9[1i] = vec2<f32>(7f, 7f);
                                                                                local_9[2i] = (vec2<f32>(1f, 1f) + _e8104);
                                                                                let _e8112 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(3f, 3f) - (_e8087 * 2f)) / _e8112) - vec2<f32>(2f, 2f));
                                                                                let _e8117 = local_9[1i];
                                                                                local_10[1i] = ((vec2<f32>(3f, 3f) + _e8087) / _e8117);
                                                                                let _e8120 = local_9[2i];
                                                                                local_10[2i] = ((_e8087 / _e8120) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e8125 = select(3i, 2i, _e8089);
                                                                            phi_24916_ = 0f;
                                                                            phi_24913_ = 0i;
                                                                            loop {
                                                                                let _e8127 = phi_24916_;
                                                                                let _e8129 = phi_24913_;
                                                                                local_122 = _e8127;
                                                                                if (_e8129 < _e8125) {
                                                                                    phi_24922_ = _e8127;
                                                                                    phi_24919_ = 0i;
                                                                                    loop {
                                                                                        let _e8132 = phi_24922_;
                                                                                        let _e8134 = phi_24919_;
                                                                                        local_154 = _e8132;
                                                                                        if (_e8134 < _e8125) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e8138 = local_10[_e8134][0u];
                                                                                            let _e8141 = local_10[_e8129][1u];
                                                                                            let _e8147 = clamp((_e7993 * ((_e8086 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8138, _e8141))), _e8002.xy, _e8002.zw);
                                                                                            let _e8150 = local_9[_e8134][0u];
                                                                                            let _e8153 = local_9[_e8129][1u];
                                                                                            let _e8159 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8147.x, _e8147.y, _e7958.z).xy, _e7958.z);
                                                                                            phi_24922_ = (_e8132 + ((_e8150 * _e8153) * _e8159));
                                                                                            phi_24919_ = (_e8134 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e9346 = local_154;
                                                                                    phi_24916_ = _e9346;
                                                                                    phi_24913_ = (_e8129 + 1i);
                                                                                }
                                                                            }
                                                                            let _e8165 = local_122;
                                                                            phi_24923_ = (_e8165 * select(0.0069444445f, 0.0625f, _e8089));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e8168 = phi_24923_;
                                                                    phi_24927_ = _e8168;
                                                                    break;
                                                                }
                                                            }
                                                            let _e8170 = phi_24927_;
                                                            phi_24929_ = _e8170;
                                                            break;
                                                        }
                                                        let _e8172 = local_123;
                                                        let _e8173 = (_e6554 - _e8172);
                                                        if (_e8173 >= u32(_e7297)) {
                                                            phi_24929_ = 1f;
                                                            break;
                                                        }
                                                        let _e8178 = global.member_27[_e8173];
                                                        let _e8181 = global.member_28[_e8173];
                                                        let _e8183 = _e8178.xyz;
                                                        let _e8186 = (_e8178.w * length((_e7918 - _e8183)));
                                                        let _e8189 = global.member_25[0u];
                                                        let _e8195 = global.member_25[1u];
                                                        let _e8199 = (((_e7918 + (_e1411 * (_e8186 * _e8189))) + (_e6568 * (_e8186 * _e8195))) - _e8183);
                                                        let _e8200 = abs(_e8199);
                                                        let _e8203 = (_e8200.x >= _e8200.y);
                                                        phi_20861_ = _e8203;
                                                        if _e8203 {
                                                            phi_20861_ = (_e8200.x >= _e8200.z);
                                                        }
                                                        let _e8207 = phi_20861_;
                                                        if _e8207 {
                                                            phi_24895_ = select(1i, 0i, (_e8199.x > 0f));
                                                            phi_24893_ = _e8200.x;
                                                        } else {
                                                            let _e8212 = (_e8200.y >= _e8200.z);
                                                            if _e8212 {
                                                                phi_24896_ = select(3i, 2i, (_e8199.y > 0f));
                                                            } else {
                                                                phi_24896_ = select(5i, 4i, (_e8199.z > 0f));
                                                            }
                                                            let _e8220 = phi_24896_;
                                                            phi_24895_ = _e8220;
                                                            phi_24893_ = select(_e8200.z, _e8200.y, _e8212);
                                                        }
                                                        let _e8223 = phi_24895_;
                                                        let _e8225 = phi_24893_;
                                                        if (_e8225 <= 0f) {
                                                            phi_24929_ = 1f;
                                                            break;
                                                        }
                                                        local_11 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e8228 = local_11[_e8223];
                                                        local_12 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e8231 = local_12[_e8223];
                                                        let _e8236 = global.member_24[2u];
                                                        let _e8239 = (vec2<f32>(dot(_e8199, _e8228), dot(_e8199, _e8231)) / vec2((_e8225 * _e8236)));
                                                        let _e8243 = (_e8181.z + (_e8181.w / _e8225));
                                                        if (_e8243 > 1f) {
                                                            phi_24929_ = 1f;
                                                            break;
                                                        }
                                                        let _e8258 = global.member_24;
                                                        let _e8259 = _e8258.xy;
                                                        let _e8261 = (_e8181.xy + (vec2<f32>(f32((_e8223 - (i32(floor((f32(_e8223) / f32(3i)))) * 3i))), f32((_e8223 / 3i))) * _e8259));
                                                        let _e8271 = global.member_25[3u];
                                                        let _e8273 = (_e8261 + (vec2<f32>((0.5f + (0.5f * _e8239.x)), (0.5f - (0.5f * _e8239.y))) * _e8259));
                                                        let _e8275 = global.member_22;
                                                        let _e8276 = _e8275.xy;
                                                        let _e8277 = (_e8276 * 0.5f);
                                                        let _e8278 = (_e8261 + _e8277);
                                                        let _e8280 = ((_e8261 + _e8259) - _e8277);
                                                        let _e8285 = vec4<f32>(_e8278.x, _e8278.y, _e8280.x, _e8280.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e8289 = global.member_25[2u];
                                                                let _e8290 = i32(_e8289);
                                                                if (_e8290 > 0i) {
                                                                    let _e8295 = global.member_10[3u];
                                                                    let _e8303 = (fract((52.982918f * fract(dot((_e6483 + vec2((5.588238f * _e8295))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_24912_ = vec2<f32>(cos(_e8303), sin(_e8303));
                                                                    phi_24910_ = 0f;
                                                                    phi_24909_ = 0f;
                                                                    phi_24908_ = 0i;
                                                                    loop {
                                                                        let _e8310 = phi_24912_;
                                                                        let _e8312 = phi_24910_;
                                                                        let _e8314 = phi_24909_;
                                                                        let _e8316 = phi_24908_;
                                                                        local_124 = _e8314;
                                                                        local_125 = _e8312;
                                                                        if (_e8316 < _e8290) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e8320 = ((f32(_e8316) + 0.5f) * (1f / f32(_e8290)));
                                                                            let _e8324 = (1f - (0.5f * _e8320));
                                                                            let _e8329 = clamp((_e8273 + ((_e8310 * sqrt(_e8320)) * (_e8276 * _e8271))), _e8285.xy, _e8285.zw);
                                                                            let _e8334 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8329.x, _e8329.y, _e8243).xy, _e8243);
                                                                            phi_24912_ = vec2<f32>(((_e8310.x * -0.7373688f) - (_e8310.y * 0.6754903f)), ((_e8310.x * 0.6754903f) + (_e8310.y * -0.7373688f)));
                                                                            phi_24910_ = (_e8312 + _e8324);
                                                                            phi_24909_ = (_e8314 + (_e8324 * _e8334));
                                                                            phi_24908_ = (_e8316 + 1i);
                                                                        }
                                                                    }
                                                                    let _e8349 = local_124;
                                                                    let _e8351 = local_125;
                                                                    phi_24911_ = (_e8349 / _e8351);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e8356 = global.member_22[2u];
                                                                        let _e8357 = i32(_e8356);
                                                                        if (_e8357 <= 0i) {
                                                                            let _e8361 = clamp(_e8273, _e8285.xy, _e8285.zw);
                                                                            let _e8366 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8361.x, _e8361.y, _e8243).xy, _e8243);
                                                                            phi_24907_ = _e8366;
                                                                            break;
                                                                        }
                                                                        let _e8368 = ((_e8273 / _e8276) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e8369 = floor(_e8368);
                                                                        let _e8370 = (_e8368 - _e8369);
                                                                        let _e8372 = (_e8357 == 1i);
                                                                        if _e8372 {
                                                                            let _e8373 = (_e8370 * 2f);
                                                                            local_7[0i] = (vec2<f32>(3f, 3f) - _e8373);
                                                                            local_7[1i] = (vec2<f32>(1f, 1f) + _e8373);
                                                                            let _e8379 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(2f, 2f) - _e8370) / _e8379) - vec2<f32>(1f, 1f));
                                                                            let _e8383 = local_7[1i];
                                                                            local_8[1i] = ((_e8370 / _e8383) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e8387 = (_e8370 * 3f);
                                                                            local_7[0i] = (vec2<f32>(4f, 4f) - _e8387);
                                                                            local_7[1i] = vec2<f32>(7f, 7f);
                                                                            local_7[2i] = (vec2<f32>(1f, 1f) + _e8387);
                                                                            let _e8395 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(3f, 3f) - (_e8370 * 2f)) / _e8395) - vec2<f32>(2f, 2f));
                                                                            let _e8400 = local_7[1i];
                                                                            local_8[1i] = ((vec2<f32>(3f, 3f) + _e8370) / _e8400);
                                                                            let _e8403 = local_7[2i];
                                                                            local_8[2i] = ((_e8370 / _e8403) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e8408 = select(3i, 2i, _e8372);
                                                                        phi_24900_ = 0f;
                                                                        phi_24897_ = 0i;
                                                                        loop {
                                                                            let _e8410 = phi_24900_;
                                                                            let _e8412 = phi_24897_;
                                                                            local_126 = _e8410;
                                                                            if (_e8412 < _e8408) {
                                                                                phi_24906_ = _e8410;
                                                                                phi_24903_ = 0i;
                                                                                loop {
                                                                                    let _e8415 = phi_24906_;
                                                                                    let _e8417 = phi_24903_;
                                                                                    local_155 = _e8415;
                                                                                    if (_e8417 < _e8408) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e8421 = local_8[_e8417][0u];
                                                                                        let _e8424 = local_8[_e8412][1u];
                                                                                        let _e8430 = clamp((_e8276 * ((_e8369 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8421, _e8424))), _e8285.xy, _e8285.zw);
                                                                                        let _e8433 = local_7[_e8417][0u];
                                                                                        let _e8436 = local_7[_e8412][1u];
                                                                                        let _e8442 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8430.x, _e8430.y, _e8243).xy, _e8243);
                                                                                        phi_24906_ = (_e8415 + ((_e8433 * _e8436) * _e8442));
                                                                                        phi_24903_ = (_e8417 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e9366 = local_155;
                                                                                phi_24900_ = _e9366;
                                                                                phi_24897_ = (_e8412 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8448 = local_126;
                                                                        phi_24907_ = (_e8448 * select(0.0069444445f, 0.0625f, _e8372));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e8451 = phi_24907_;
                                                                phi_24911_ = _e8451;
                                                                break;
                                                            }
                                                        }
                                                        let _e8453 = phi_24911_;
                                                        phi_24929_ = _e8453;
                                                        break;
                                                    }
                                                }
                                                let _e8455 = phi_24929_;
                                                local_153 = (_e7876 + ((_e7874 - _e7913) * _e8455));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9328 = local_152;
                                                phi_24892_ = _e9328;
                                                let _e9331 = local_153;
                                                phi_24891_ = _e9331;
                                                phi_24890_ = (_e7878 + 1i);
                                            }
                                        }
                                        let _e9376 = local_156;
                                        phi_24970_ = _e9376;
                                        break;
                                    }
                                }
                                let _e8460 = phi_24970_;
                                phi_24971_ = _e8460;
                            } else {
                                let _e8464 = global_23.member_1[1u];
                                let _e8467 = ((1200f / _e5527) / (0.6f + (6f * _e8464)));
                                let _e8469 = (-(_e8467) * _e8467);
                                phi_24971_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8469 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8469 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8469 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8469 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8469 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8469 * 0.13495277f))));
                            }
                            let _e8494 = phi_24971_;
                            let _e8495 = dot(_e1411, _e6568);
                            phi_25818_ = (_e7198 + ((_e8494 * _e6589) * (((smoothstep(0.1f, -0.3f, _e8495) * clamp((0.3f - _e8495), 0f, 1f)) * _e5515) * 2f)));
                        }
                        let _e8506 = phi_25818_;
                        local_147 = _e8506;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e9235 = local_146;
                        phi_24738_ = _e9235;
                        let _e9238 = local_147;
                        phi_24697_ = _e9238;
                        phi_24626_ = (_e6538 + bitcast<u32>(1i));
                    }
                }
                let _e9381 = local_157;
                phi_24707_ = _e9381;
                let _e9384 = local_158;
                phi_24695_ = _e9384;
            }
            let _e8510 = phi_24707_;
            let _e8512 = phi_24695_;
            let _e8515 = global_23.member_2[0u];
            let _e8518 = global_23.member_2[1u];
            let _e8521 = global_23.member_2[2u];
            let _e8524 = clamp((_e3118 * mix(_e8515, _e8518, _e8521)), 0.045f, 1f);
            let _e8526 = reflect(-(_e1406), _e5487);
            let _e8529 = global.member_29[0u];
            let _e8530 = (_e8529 > 0.5f);
            if _e8530 {
                let _e8532 = global.member_29;
                let _e8539 = ((_e8532.z * _e5487.x) - (_e8532.w * _e5487.z));
                let _e8543 = ((_e8532.w * _e5487.x) + (_e8532.z * _e5487.z));
                let _e8547 = (1.092548f * _e8539);
                local_6 = array<f32, 9>(0.282095f, (0.488603f * _e5487.y), (0.488603f * _e8543), (0.488603f * _e8539), (_e8547 * _e5487.y), ((1.092548f * _e5487.y) * _e8543), (0.315392f * (((3f * _e8543) * _e8543) - 1f)), (_e8547 * _e8543), (0.546274f * ((_e8539 * _e8539) - (_e5487.y * _e5487.y))));
                phi_24662_ = vec3<f32>(0f, 0f, 0f);
                phi_24661_ = 0i;
                loop {
                    let _e8562 = phi_24662_;
                    let _e8564 = phi_24661_;
                    local_127 = _e8562;
                    if (_e8564 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8568 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e8564, 0i)), 0i);
                        let _e8571 = local_6[_e8564];
                        phi_24662_ = (_e8562 + (_e8568.xyz * _e8571));
                        phi_24661_ = (_e8564 + 1i);
                    }
                }
                let _e8576 = local_127;
                let _e8580 = global.member_29[1u];
                let _e8598 = vec2<f32>(((atan2(((_e8532.z * _e8526.x) - (_e8532.w * _e8526.z)), -(((_e8532.w * _e8526.x) + (_e8532.z * _e8526.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e8526.y, -1f, 1f)) * 0.31830987f));
                let _e8599 = (_e8524 * 5f);
                let _e8601 = min(i32(_e8599), 4i);
                local_4 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8603 = local_4[_e8601];
                let _e8607 = ((_e8598 * vec2<f32>(_e8603.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8608 = floor(_e8607);
                let _e8609 = (_e8607 - _e8608);
                let _e8611 = i32(_e8608.x);
                let _e8613 = i32(_e8608.y);
                phi_24663_ = _e8611;
                if (_e8611 < 0i) {
                    phi_24663_ = (_e8611 + _e8603.z);
                }
                let _e8618 = phi_24663_;
                phi_24664_ = _e8618;
                if (_e8618 >= _e8603.z) {
                    phi_24664_ = (_e8618 - _e8603.z);
                }
                let _e8623 = phi_24664_;
                let _e8624 = (_e8623 + 1i);
                let _e8626 = select(_e8624, 0i, (_e8624 == _e8603.z));
                let _e8630 = min((_e8613 + 1i), (_e8603.w - 1i));
                let _e8631 = max(_e8613, 0i);
                let _e8632 = _e8603.xy;
                let _e8635 = textureLoad(global_5, (_e8632 + vec2<i32>(_e8623, _e8631)), 0i);
                let _e8639 = textureLoad(global_5, (_e8632 + vec2<i32>(_e8626, _e8631)), 0i);
                let _e8643 = textureLoad(global_5, (_e8632 + vec2<i32>(_e8623, _e8630)), 0i);
                let _e8647 = textureLoad(global_5, (_e8632 + vec2<i32>(_e8626, _e8630)), 0i);
                let _e8650 = vec3(_e8609.x);
                local_5 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8658 = local_5[(_e8601 + 1i)];
                let _e8662 = ((_e8598 * vec2<f32>(_e8658.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8663 = floor(_e8662);
                let _e8664 = (_e8662 - _e8663);
                let _e8666 = i32(_e8663.x);
                let _e8668 = i32(_e8663.y);
                phi_24670_ = _e8666;
                if (_e8666 < 0i) {
                    phi_24670_ = (_e8666 + _e8658.z);
                }
                let _e8673 = phi_24670_;
                phi_24671_ = _e8673;
                if (_e8673 >= _e8658.z) {
                    phi_24671_ = (_e8673 - _e8658.z);
                }
                let _e8678 = phi_24671_;
                let _e8679 = (_e8678 + 1i);
                let _e8681 = select(_e8679, 0i, (_e8679 == _e8658.z));
                let _e8685 = min((_e8668 + 1i), (_e8658.w - 1i));
                let _e8686 = max(_e8668, 0i);
                let _e8687 = _e8658.xy;
                let _e8690 = textureLoad(global_5, (_e8687 + vec2<i32>(_e8678, _e8686)), 0i);
                let _e8694 = textureLoad(global_5, (_e8687 + vec2<i32>(_e8681, _e8686)), 0i);
                let _e8698 = textureLoad(global_5, (_e8687 + vec2<i32>(_e8678, _e8685)), 0i);
                let _e8702 = textureLoad(global_5, (_e8687 + vec2<i32>(_e8681, _e8685)), 0i);
                let _e8705 = vec3(_e8664.x);
                phi_24684_ = (mix(mix(mix(_e8635.xyz, _e8639.xyz, _e8650), mix(_e8643.xyz, _e8647.xyz, _e8650), vec3(_e8609.y)), mix(mix(_e8690.xyz, _e8694.xyz, _e8705), mix(_e8698.xyz, _e8702.xyz, _e8705), vec3(_e8664.y)), vec3((_e8599 - f32(_e8601)))) * _e8580);
                phi_24677_ = (max(_e8576, vec3<f32>(0f, 0f, 0f)) * _e8580);
            } else {
                let _e8717 = global.member_9;
                let _e8718 = _e8717.xyz;
                let _e8720 = global.member_8;
                let _e8721 = _e8720.xyz;
                let _e8729 = global.member_8[3u];
                let _e8730 = (mix(_e8718, _e8721, vec3(((_e5487.y * 0.5f) + 0.5f))) * _e8729);
                phi_24684_ = mix((mix(_e8718, _e8721, vec3(((_e8526.y * 0.5f) + 0.5f))) * _e8729), _e8730, vec3(_e8524));
                phi_24677_ = _e8730;
            }
            let _e8740 = phi_24684_;
            let _e8742 = phi_24677_;
            if _e8530 {
                let _e8747 = textureSample(global_7, global_8, (((vec2<f32>(_e5489, _e8524) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_24685_ = _e8747.xy;
            } else {
                let _e8750 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e8524) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_24685_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e8750.x * _e8750.x), exp2((-9.28f * _e5489))) * _e8750.x) + _e8750.y)) + _e8750.zw);
            }
            let _e8763 = phi_24685_;
            let _e8768 = ((_e5493 * _e8763.x) + vec3(_e8763.y));
            let _e8777 = (_e8510 + ((_e8768 * _e8740) * _e2285));
            phi_25359_ = _e8777;
            phi_25199_ = (((_e2191 * (1f - _e3116)) * ((_e8512 * (vec3<f32>(1f, 1f, 1f) - _e5493)) + (((vec3<f32>(1f, 1f, 1f) - _e8768) * _e8742) * _e2285))) + _e8777);
        }
        let _e8781 = phi_25359_;
        let _e8783 = phi_25199_;
        phi_25354_ = _e8781;
        phi_25196_ = _e8783;
    }
    let _e8785 = phi_25354_;
    let _e8787 = phi_25196_;
    let _e8790 = global_9.member_1[1u];
    let _e8794 = global_9.member_5;
    let _e8796 = textureSample(global_33, global_6, _e421);
    let _e8799 = global_30;
    let _e8804 = global_32[2u];
    let _e8808 = -(length(_e1405));
    let _e8811 = global.member_7[3u];
    let _e8817 = global.member_9[3u];
    phi_25350_ = (1f - exp((_e8808 * _e8811)));
    if (_e8817 != 0f) {
        let _e8821 = (_e8817 * (_e1404 - _e1403).y);
        if (abs(_e8821) < 0.0001f) {
            phi_25347_ = (1f - (0.5f * _e8821));
        } else {
            phi_25347_ = ((1f - exp(min(-(_e8821), 60f))) / _e8821);
        }
        let _e8832 = phi_25347_;
        let _e8836 = global.member_6[1u];
        let _e8839 = global.member_6[3u];
        phi_25350_ = (1f - exp(((_e8808 * (_e8811 * exp(min((-(_e8817) * (_e8836 - _e8839)), 30f)))) * _e8832)));
    }
    let _e8850 = phi_25350_;
    let _e8852 = global.member_7;
    let _e8855 = mix((mix(_e8787, _e2191, vec3(_e8790)) + (((_e8794.xyz * _e8796.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8799.yzw)) * _e8804)), _e8852.xyz, vec3(_e8850));
    let _e8858 = global.member_33[3u];
    phi_25365_ = _e8855;
    if (_e8858 > 0.5f) {
        phi_25365_ = (_e8855 / (vec3<f32>(1f, 1f, 1f) + _e8855));
    }
    let _e8863 = phi_25365_;
    let _e8866 = global_23.member_1[3u];
    let _e8867 = (_e8866 > 0.5f);
    phi_6299_ = _e8867;
    if _e8867 {
        phi_6299_ = (_e8858 < 0.5f);
    }
    let _e8870 = phi_6299_;
    phi_25366_ = (((_e589 * _e592) * _e579.w) * _e600);
    if _e8870 {
        phi_25366_ = (-1f - max(dot((_e8785 * (1f - _e8850)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e8877 = phi_25366_;
    global_34 = vec4<f32>(_e8863.x, _e8863.y, _e8863.z, _e8877);
    let _e8882 = global_36;
    let _e8883 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8883.w <= 0f) {
                phi_25597_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_25597_ = (((_e8883.xy / vec2(_e8883.w)) - (_e8882.xy / vec2(_e8882.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8897 = phi_25597_;
    global_35 = _e8897;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(9) param_11: vec4<f32>, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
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
    global_28 = param_11;
    global_30 = param_12;
    global_32 = param_13;
    global_36 = param_14;
    global_37 = param_15;
    function_();
    let _e34 = global_34;
    let _e35 = global_35;
    return FragmentOutput(_e34, _e35);
}
