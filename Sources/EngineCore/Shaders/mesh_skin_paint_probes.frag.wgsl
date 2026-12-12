// Generated from mesh_skin_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: d9e30ec1f2cd0e5a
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
    member_35: vec4<f32>,
    member_36: vec4<f32>,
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
@group(2) @binding(28) 
var<storage> global_5: type_39;
@group(2) @binding(25) 
var<storage> global_6: type_44;
@group(2) @binding(14) 
var global_7: texture_2d<f32>;
@group(2) @binding(17) 
var global_8: sampler;
@group(2) @binding(15) 
var global_9: texture_2d<f32>;
@group(2) @binding(23) 
var global_10: sampler;
@group(2) @binding(2) 
var<uniform> global_11: type_52;
var<private> global_12: vec3<f32>;
var<private> global_13: vec4<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
var<private> global_16: vec3<f32>;
var<private> global_17: vec3<f32>;
@group(2) @binding(11) 
var global_18: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_19: type_58;
var<private> global_20: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_21: type_58;
@group(2) @binding(5) 
var<uniform> global_22: type_58;
@group(2) @binding(6) 
var<uniform> global_23: type_61;
@group(2) @binding(7) 
var<uniform> global_24: type_61;
@group(3) @binding(0) 
var<uniform> global_25: type_64;
var<private> global_26: bool;
var<private> global_27: vec2<f32>;
@group(2) @binding(9) 
var global_28: texture_2d<f32>;
var<private> global_29: vec4<f32>;
var<private> global_30: vec4<f32>;
@group(2) @binding(12) 
var global_31: texture_2d<f32>;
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
    var local_44: array<vec2<f32>, 3>;
    var local_45: array<vec2<f32>, 3>;
    var local_46: array<vec2<f32>, 3>;
    var local_47: array<vec2<f32>, 3>;
    var local_48: array<vec3<f32>, 4>;
    var local_49: array<vec3<f32>, 4>;
    var phi_40958_: vec2<f32>;
    var phi_40959_: vec2<f32>;
    var phi_40960_: vec2<f32>;
    var phi_40961_: vec2<f32>;
    var phi_40962_: vec2<f32>;
    var phi_40963_: vec2<f32>;
    var phi_40964_: vec2<f32>;
    var phi_40965_: vec2<f32>;
    var phi_40966_: vec2<f32>;
    var phi_40967_: vec4<f32>;
    var phi_40968_: vec4<f32>;
    var phi_40969_: vec4<f32>;
    var phi_41140_: vec4<f32>;
    var phi_41118_: vec2<f32>;
    var phi_41091_: vec4<f32>;
    var phi_41071_: vec2<f32>;
    var phi_41046_: vec4<f32>;
    var phi_41027_: vec2<f32>;
    var phi_41008_: vec3<f32>;
    var phi_40988_: vec3<f32>;
    var phi_40970_: vec4<f32>;
    var phi_40973_: vec3<f32>;
    var phi_40971_: f32;
    var local_50: vec3<f32>;
    var phi_42008_: vec2<f32>;
    var phi_41934_: f32;
    var phi_41345_: vec3<f32>;
    var phi_40976_: vec3<f32>;
    var phi_41003_: vec3<f32>;
    var phi_41817_: vec4<f32>;
    var phi_40985_: vec3<f32>;
    var phi_40977_: vec3<f32>;
    var phi_41058_: vec2<f32>;
    var phi_41059_: vec3<f32>;
    var phi_41109_: vec3<f32>;
    var phi_41102_: vec2<f32>;
    var phi_41103_: vec3<f32>;
    var phi_41158_: vec3<f32>;
    var phi_41151_: vec2<f32>;
    var phi_41152_: vec3<f32>;
    var phi_41159_: vec3<f32>;
    var phi_40979_: vec2<f32>;
    var phi_40980_: vec3<f32>;
    var phi_41165_: vec3<f32>;
    var phi_41164_: vec3<f32>;
    var phi_41163_: vec3<f32>;
    var phi_41160_: f32;
    var phi_7606_: bool;
    var phi_41275_: vec3<f32>;
    var phi_41166_: i32;
    var phi_9951_: bool;
    var local_51: i32;
    var local_52: i32;
    var phi_41168_: f32;
    var local_53: i32;
    var local_54: i32;
    var phi_10141_: bool;
    var phi_10148_: bool;
    var phi_10155_: bool;
    var local_55: i32;
    var local_56: i32;
    var local_57: i32;
    var local_58: f32;
    var phi_41185_: vec2<f32>;
    var phi_41183_: f32;
    var phi_41182_: f32;
    var phi_41181_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_41173_: f32;
    var phi_41170_: i32;
    var phi_41179_: f32;
    var phi_41176_: i32;
    var local_61: f32;
    var phi_41180_: f32;
    var phi_41184_: f32;
    var phi_41186_: f32;
    var local_62: i32;
    var local_63: i32;
    var local_64: i32;
    var local_65: bool;
    var phi_41197_: f32;
    var phi_10627_: bool;
    var phi_10634_: bool;
    var phi_10641_: bool;
    var local_66: f32;
    var phi_41215_: vec2<f32>;
    var phi_41213_: f32;
    var phi_41212_: f32;
    var phi_41211_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_41203_: f32;
    var phi_41200_: i32;
    var phi_41209_: f32;
    var phi_41206_: i32;
    var local_69: f32;
    var phi_41210_: f32;
    var phi_41214_: f32;
    var phi_41216_: f32;
    var phi_41242_: f32;
    var phi_41239_: vec3<f32>;
    var phi_41241_: f32;
    var phi_41238_: vec3<f32>;
    var phi_41244_: vec3<f32>;
    var phi_41243_: f32;
    var local_70: f32;
    var local_71: f32;
    var phi_41304_: f32;
    var phi_41303_: f32;
    var phi_41302_: f32;
    var phi_41301_: i32;
    var phi_41311_: f32;
    var phi_41319_: f32;
    var phi_41315_: f32;
    var phi_41310_: f32;
    var phi_41306_: i32;
    var phi_44544_: f32;
    var phi_11130_: bool;
    var phi_11138_: bool;
    var local_72: f32;
    var phi_44548_: f32;
    var phi_44556_: f32;
    var phi_44555_: f32;
    var phi_44553_: f32;
    var phi_44545_: f32;
    var local_73: f32;
    var local_74: f32;
    var local_75: f32;
    var local_76: f32;
    var phi_41305_: f32;
    var phi_41324_: f32;
    var phi_42118_: f32;
    var phi_42117_: f32;
    var phi_42074_: vec3<f32>;
    var phi_41657_: vec4<f32>;
    var phi_41761_: vec4<f32>;
    var phi_41762_: vec4<f32>;
    var phi_41763_: vec4<f32>;
    var phi_41764_: f32;
    var phi_41789_: vec4<f32>;
    var phi_41801_: vec4<f32>;
    var phi_41802_: vec4<f32>;
    var phi_41803_: vec4<f32>;
    var phi_41871_: f32;
    var phi_42132_: f32;
    var phi_43233_: vec3<f32>;
    var phi_43232_: i32;
    var local_77: vec3<f32>;
    var phi_43234_: vec3<f32>;
    var phi_43244_: vec3<f32>;
    var phi_43243_: i32;
    var phi_44537_: f32;
    var phi_44705_: vec3<f32>;
    var phi_44704_: vec3<f32>;
    var local_78: vec3<f32>;
    var phi_43393_: vec3<f32>;
    var phi_43363_: vec3<f32>;
    var phi_43256_: f32;
    var phi_43253_: vec3<f32>;
    var phi_43250_: f32;
    var phi_43249_: f32;
    var phi_43248_: i32;
    var phi_44734_: f32;
    var phi_44731_: vec3<f32>;
    var phi_44732_: f32;
    var phi_44729_: vec3<f32>;
    var phi_44720_: f32;
    var phi_44715_: f32;
    var local_79: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: f32;
    var local_83: f32;
    var local_84: f32;
    var local_85: vec3<f32>;
    var local_86: f32;
    var local_87: f32;
    var phi_43341_: f32;
    var phi_43322_: vec3<f32>;
    var phi_43313_: f32;
    var phi_43290_: bool;
    var phi_43373_: vec3<f32>;
    var phi_43374_: vec3<f32>;
    var phi_43406_: vec3<f32>;
    var phi_43407_: vec3<f32>;
    var phi_43403_: u32;
    var phi_15016_: bool;
    var phi_15023_: bool;
    var phi_15030_: bool;
    var phi_15037_: bool;
    var phi_44430_: vec2<f32>;
    var phi_44428_: f32;
    var phi_44427_: f32;
    var phi_44426_: i32;
    var local_88: f32;
    var local_89: f32;
    var phi_44418_: f32;
    var phi_44415_: i32;
    var phi_44424_: f32;
    var phi_44421_: i32;
    var local_90: f32;
    var phi_44425_: f32;
    var phi_44429_: f32;
    var phi_15109_: bool;
    var phi_44398_: i32;
    var phi_44397_: i32;
    var phi_44395_: f32;
    var phi_44414_: vec2<f32>;
    var phi_44412_: f32;
    var phi_44411_: f32;
    var phi_44410_: i32;
    var local_91: f32;
    var local_92: f32;
    var phi_44402_: f32;
    var phi_44399_: i32;
    var phi_44408_: f32;
    var phi_44405_: i32;
    var local_93: f32;
    var phi_44409_: f32;
    var phi_44413_: f32;
    var phi_44431_: f32;
    var phi_44494_: vec3<f32>;
    var phi_43405_: vec3<f32>;
    var phi_41901_: vec4<f32>;
    var phi_41915_: vec4<f32>;
    var phi_41916_: vec4<f32>;
    var phi_41917_: vec4<f32>;
    var phi_42134_: f32;
    var phi_42133_: f32;
    var phi_42899_: vec2<f32>;
    var phi_42900_: vec3<f32>;
    var phi_42901_: vec3<f32>;
    var phi_42902_: vec3<f32>;
    var phi_42906_: vec3<f32>;
    var phi_42905_: vec3<f32>;
    var phi_42904_: vec3<f32>;
    var local_94: vec3<f32>;
    var phi_16221_: bool;
    var local_95: vec3<f32>;
    var local_96: vec3<f32>;
    var local_97: vec3<f32>;
    var phi_42910_: vec2<f32>;
    var phi_42917_: f32;
    var phi_42915_: f32;
    var phi_42911_: vec3<f32>;
    var phi_42920_: vec3<f32>;
    var phi_42919_: i32;
    var local_98: vec3<f32>;
    var phi_42921_: i32;
    var phi_42922_: i32;
    var phi_42928_: i32;
    var phi_42929_: i32;
    var phi_42945_: vec3<f32>;
    var phi_42935_: vec3<f32>;
    var phi_42943_: vec3<f32>;
    var phi_42942_: i32;
    var phi_43227_: f32;
    var phi_44683_: vec3<f32>;
    var phi_44682_: vec3<f32>;
    var phi_43036_: vec3<f32>;
    var phi_43014_: vec3<f32>;
    var phi_42948_: f32;
    var phi_42947_: i32;
    var phi_42949_: f32;
    var phi_42950_: vec3<f32>;
    var phi_42951_: vec3<f32>;
    var phi_42952_: i32;
    var phi_42953_: i32;
    var phi_42959_: vec2<u32>;
    var phi_42961_: vec2<u32>;
    var phi_42964_: vec2<u32>;
    var phi_42965_: vec2<u32>;
    var phi_42966_: i32;
    var phi_42967_: i32;
    var phi_42973_: vec2<u32>;
    var phi_42975_: vec2<u32>;
    var phi_42978_: vec2<u32>;
    var phi_42979_: vec2<u32>;
    var phi_44688_: vec3<f32>;
    var phi_44687_: f32;
    var local_99: f32;
    var local_100: vec3<f32>;
    var phi_43057_: vec3<f32>;
    var phi_43130_: vec3<f32>;
    var phi_43093_: vec3<f32>;
    var phi_43089_: u32;
    var phi_43129_: vec3<f32>;
    var phi_43092_: vec3<f32>;
    var phi_43090_: vec2<f32>;
    var phi_42135_: vec3<f32>;
    var phi_23868_: bool;
    var phi_42136_: f32;
    var phi_42137_: f32;
    var phi_42138_: i32;
    var phi_42144_: vec3<f32>;
    var phi_42146_: vec3<f32>;
    var phi_42148_: vec3<f32>;
    var phi_42150_: vec3<f32>;
    var phi_42149_: i32;
    var local_101: vec3<f32>;
    var phi_42151_: vec3<f32>;
    var phi_42157_: f32;
    var phi_42158_: vec3<f32>;
    var phi_23997_: bool;
    var phi_24003_: bool;
    var phi_42163_: i32;
    var phi_25688_: bool;
    var local_102: i32;
    var local_103: i32;
    var local_104: i32;
    var phi_25877_: bool;
    var phi_25884_: bool;
    var phi_25891_: bool;
    var local_105: i32;
    var local_106: i32;
    var phi_42165_: f32;
    var local_107: f32;
    var phi_42181_: vec2<f32>;
    var phi_42179_: f32;
    var phi_42178_: f32;
    var phi_42177_: i32;
    var local_108: f32;
    var local_109: f32;
    var phi_42169_: f32;
    var phi_42166_: i32;
    var phi_42175_: f32;
    var phi_42172_: i32;
    var local_110: f32;
    var phi_42176_: f32;
    var phi_42180_: f32;
    var phi_42182_: f32;
    var phi_42185_: vec3<f32>;
    var phi_42184_: vec3<f32>;
    var phi_42183_: i32;
    var local_111: mat4x4<f32>;
    var phi_26406_: bool;
    var phi_26413_: bool;
    var phi_26420_: bool;
    var local_112: i32;
    var local_113: i32;
    var local_114: mat4x4<f32>;
    var local_115: mat4x4<f32>;
    var local_116: mat4x4<f32>;
    var phi_42198_: f32;
    var local_117: f32;
    var phi_42214_: vec2<f32>;
    var phi_42212_: f32;
    var phi_42211_: f32;
    var phi_42210_: i32;
    var local_118: f32;
    var local_119: f32;
    var phi_42202_: f32;
    var phi_42199_: i32;
    var phi_42208_: f32;
    var phi_42205_: i32;
    var local_120: f32;
    var phi_42209_: f32;
    var phi_42213_: f32;
    var phi_42215_: f32;
    var phi_42238_: vec3<f32>;
    var phi_42239_: vec3<f32>;
    var phi_42458_: vec3<f32>;
    var phi_42523_: vec3<f32>;
    var phi_42459_: vec3<f32>;
    var phi_42271_: u32;
    var phi_27165_: bool;
    var phi_27172_: bool;
    var phi_27179_: bool;
    var phi_27186_: bool;
    var phi_42585_: vec2<f32>;
    var phi_42583_: f32;
    var phi_42582_: f32;
    var phi_42581_: i32;
    var local_121: f32;
    var local_122: f32;
    var phi_42573_: f32;
    var phi_42570_: i32;
    var phi_42579_: f32;
    var phi_42576_: i32;
    var local_123: f32;
    var phi_42580_: f32;
    var phi_42584_: f32;
    var phi_27258_: bool;
    var phi_42553_: i32;
    var phi_42552_: i32;
    var phi_42550_: f32;
    var phi_42569_: vec2<f32>;
    var phi_42567_: f32;
    var phi_42566_: f32;
    var phi_42565_: i32;
    var local_124: f32;
    var local_125: f32;
    var phi_42557_: f32;
    var phi_42554_: i32;
    var phi_42563_: f32;
    var phi_42560_: i32;
    var local_126: f32;
    var phi_42564_: f32;
    var phi_42568_: f32;
    var phi_42586_: f32;
    var phi_42587_: f32;
    var phi_42589_: vec3<f32>;
    var phi_42588_: i32;
    var local_127: vec3<f32>;
    var phi_42590_: vec3<f32>;
    var phi_42637_: f32;
    var phi_42638_: vec3<f32>;
    var phi_24115_: bool;
    var phi_28632_: bool;
    var phi_28639_: bool;
    var phi_28646_: bool;
    var phi_28653_: bool;
    var phi_42699_: vec2<f32>;
    var phi_42697_: f32;
    var phi_42696_: f32;
    var phi_42695_: i32;
    var local_128: f32;
    var local_129: f32;
    var phi_42687_: f32;
    var phi_42684_: i32;
    var phi_42693_: f32;
    var phi_42690_: i32;
    var local_130: f32;
    var phi_42694_: f32;
    var phi_42698_: f32;
    var phi_28725_: bool;
    var phi_42667_: i32;
    var phi_42666_: i32;
    var phi_42664_: f32;
    var phi_42683_: vec2<f32>;
    var phi_42681_: f32;
    var phi_42680_: f32;
    var phi_42679_: i32;
    var local_131: f32;
    var local_132: f32;
    var phi_42671_: f32;
    var phi_42668_: i32;
    var phi_42677_: f32;
    var phi_42674_: i32;
    var local_133: f32;
    var phi_42678_: f32;
    var phi_42682_: f32;
    var phi_42700_: f32;
    var phi_42703_: vec3<f32>;
    var phi_42702_: vec3<f32>;
    var phi_42701_: i32;
    var local_134: bool;
    var phi_29695_: bool;
    var phi_29702_: bool;
    var phi_29709_: bool;
    var phi_29716_: bool;
    var phi_42739_: vec2<f32>;
    var phi_42737_: f32;
    var phi_42736_: f32;
    var phi_42735_: i32;
    var local_135: f32;
    var local_136: f32;
    var phi_42727_: f32;
    var phi_42724_: i32;
    var phi_42733_: f32;
    var phi_42730_: i32;
    var local_137: f32;
    var phi_42734_: f32;
    var phi_42738_: f32;
    var local_138: u32;
    var phi_29788_: bool;
    var phi_42707_: i32;
    var phi_42706_: i32;
    var phi_42704_: f32;
    var phi_42723_: vec2<f32>;
    var phi_42721_: f32;
    var phi_42720_: f32;
    var phi_42719_: i32;
    var local_139: f32;
    var local_140: f32;
    var phi_42711_: f32;
    var phi_42708_: i32;
    var phi_42717_: f32;
    var phi_42714_: i32;
    var local_141: f32;
    var phi_42718_: f32;
    var phi_42722_: f32;
    var phi_42740_: f32;
    var phi_42781_: vec3<f32>;
    var phi_42782_: vec3<f32>;
    var phi_44624_: vec3<f32>;
    var phi_42492_: vec3<f32>;
    var phi_42457_: vec3<f32>;
    var phi_42307_: vec3<f32>;
    var phi_42306_: i32;
    var local_142: vec3<f32>;
    var phi_42308_: i32;
    var phi_42309_: i32;
    var phi_42315_: i32;
    var phi_42316_: i32;
    var phi_42332_: vec3<f32>;
    var phi_42322_: vec3<f32>;
    var phi_42330_: vec3<f32>;
    var phi_42329_: i32;
    var phi_42545_: f32;
    var phi_44618_: vec3<f32>;
    var phi_44617_: vec3<f32>;
    var phi_42423_: vec3<f32>;
    var phi_42401_: vec3<f32>;
    var phi_42335_: f32;
    var phi_42334_: i32;
    var phi_42336_: f32;
    var phi_42337_: vec3<f32>;
    var phi_42338_: vec3<f32>;
    var phi_42339_: i32;
    var phi_42340_: i32;
    var phi_42346_: vec2<u32>;
    var phi_42348_: vec2<u32>;
    var phi_42351_: vec2<u32>;
    var phi_42352_: vec2<u32>;
    var phi_42353_: i32;
    var phi_42354_: i32;
    var phi_42360_: vec2<u32>;
    var phi_42362_: vec2<u32>;
    var phi_42365_: vec2<u32>;
    var phi_42366_: vec2<u32>;
    var phi_44623_: vec3<f32>;
    var phi_44622_: f32;
    var local_143: f32;
    var local_144: vec3<f32>;
    var phi_42444_: vec3<f32>;
    var phi_42445_: vec2<f32>;
    var phi_44070_: vec3<f32>;
    var phi_43408_: vec3<f32>;
    var phi_44050_: vec3<f32>;
    var phi_43404_: vec3<f32>;
    var phi_43611_: f32;
    var phi_43614_: f32;
    var phi_43832_: vec3<f32>;
    var phi_43831_: i32;
    var local_145: vec3<f32>;
    var phi_43833_: vec3<f32>;
    var phi_43837_: vec3<f32>;
    var phi_43836_: i32;
    var phi_44390_: f32;
    var phi_44745_: vec3<f32>;
    var phi_44744_: vec3<f32>;
    var phi_43838_: vec3<f32>;
    var phi_44045_: vec3<f32>;
    var phi_44085_: vec3<f32>;
    var phi_8196_: bool;
    var phi_44086_: f32;
    var phi_44389_: vec2<f32>;
    var local_146: vec2<f32>;
    var local_147: f32;
    var local_148: f32;
    var local_149: f32;
    var local_150: f32;
    var local_151: f32;
    var local_152: f32;
    var local_153: vec3<f32>;
    var local_154: vec3<f32>;
    var local_155: f32;
    var local_156: f32;
    var local_157: vec3<f32>;
    var local_158: vec3<f32>;
    var local_159: vec3<f32>;
    var local_160: vec3<f32>;
    var local_161: f32;
    var local_162: vec3<f32>;
    var local_163: vec3<f32>;
    var local_164: f32;
    var local_165: vec3<f32>;
    var local_166: vec3<f32>;
    var local_167: vec3<f32>;
    var local_168: f32;
    var local_169: f32;
    var local_170: f32;
    var local_171: f32;
    var local_172: vec3<f32>;
    var local_173: vec3<f32>;
    var local_174: f32;
    var local_175: f32;
    var local_176: vec3<f32>;
    var local_177: vec3<f32>;
    var local_178: vec3<f32>;
    var local_179: vec3<f32>;
    var local_180: vec3<f32>;

    let _e453 = global_11.member_2;
    let _e455 = global_27;
    let _e459 = global_11.member_2[2u];
    let _e462 = global_11.member_3;
    let _e467 = global_11.member_3[2u];
    let _e469 = vec2<f32>((dot(_e453.xy, _e455) + _e459), (dot(_e462.xy, _e455) + _e467));
    let _e472 = global_11.member_7[0u];
    let _e473 = (_e472 > 0f);
    if _e473 {
        let _e476 = global_11.member_7[1u];
        let _e477 = global_15;
        let _e478 = global_16;
        let _e479 = global_17;
        let _e482 = global_12;
        let _e485 = normalize((transpose(mat3x3<f32>(_e477, _e478, _e479)) * normalize(_e482)));
        let _e488 = max((abs(_e485) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e489 = (_e488 * _e488);
        let _e497 = (_e489 / vec3(max(((_e489.x + _e489.y) + _e489.z), 0.00000001f)));
        let _e498 = global_14;
        let _e499 = (_e498 * _e472);
        let _e500 = dpdx(_e498);
        let _e501 = (_e500 * _e472);
        let _e502 = dpdy(_e498);
        let _e503 = (_e502 * _e472);
        let _e505 = global_11.member_7;
        let _e506 = _e505.zw;
        let _e509 = ((_e476 > 0.5f) && (_e476 < 1.5f));
        if _e509 {
            phi_40958_ = _e499.yz;
        } else {
            phi_40958_ = vec2<f32>(_e499.z, -(_e499.y));
        }
        let _e516 = phi_40958_;
        let _e517 = (_e516 + _e506);
        let _e518 = (_e476 > 1.5f);
        if _e518 {
            phi_40959_ = _e499.zx;
        } else {
            phi_40959_ = _e499.xz;
        }
        let _e522 = phi_40959_;
        let _e523 = (_e522 + _e506);
        if _e509 {
            phi_40960_ = _e499.yx;
        } else {
            phi_40960_ = vec2<f32>(_e499.x, -(_e499.y));
        }
        let _e530 = phi_40960_;
        let _e531 = (_e530 + _e506);
        if _e509 {
            phi_40961_ = _e501.yz;
        } else {
            phi_40961_ = vec2<f32>(_e501.z, -(_e501.y));
        }
        let _e538 = phi_40961_;
        if _e509 {
            phi_40962_ = _e503.yz;
        } else {
            phi_40962_ = vec2<f32>(_e503.z, -(_e503.y));
        }
        let _e545 = phi_40962_;
        let _e550 = vec4<f32>(_e538.x, _e538.y, _e545.x, _e545.y);
        if _e518 {
            phi_40963_ = _e501.zx;
        } else {
            phi_40963_ = _e501.xz;
        }
        let _e554 = phi_40963_;
        if _e518 {
            phi_40964_ = _e503.zx;
        } else {
            phi_40964_ = _e503.xz;
        }
        let _e558 = phi_40964_;
        let _e563 = vec4<f32>(_e554.x, _e554.y, _e558.x, _e558.y);
        if _e509 {
            phi_40965_ = _e501.yx;
        } else {
            phi_40965_ = vec2<f32>(_e501.x, -(_e501.y));
        }
        let _e570 = phi_40965_;
        if _e509 {
            phi_40966_ = _e503.yx;
        } else {
            phi_40966_ = vec2<f32>(_e503.x, -(_e503.y));
        }
        let _e577 = phi_40966_;
        let _e582 = vec4<f32>(_e570.x, _e570.y, _e577.x, _e577.y);
        phi_40967_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e497.x > 0f) {
            let _e587 = textureSampleGrad(global_28, global_8, _e517, _e550.xy, _e550.zw);
            phi_40967_ = (_e587 * _e497.x);
        }
        let _e590 = phi_40967_;
        phi_40968_ = _e590;
        if (_e497.y > 0f) {
            let _e595 = textureSampleGrad(global_28, global_8, _e523, _e563.xy, _e563.zw);
            phi_40968_ = (_e590 + (_e595 * _e497.y));
        }
        let _e599 = phi_40968_;
        phi_40969_ = _e599;
        if (_e497.z > 0f) {
            let _e604 = textureSampleGrad(global_28, global_8, _e531, _e582.xy, _e582.zw);
            phi_40969_ = (_e599 + (_e604 * _e497.z));
        }
        let _e608 = phi_40969_;
        phi_41140_ = _e582;
        phi_41118_ = _e531;
        phi_41091_ = _e563;
        phi_41071_ = _e523;
        phi_41046_ = _e550;
        phi_41027_ = _e517;
        phi_41008_ = _e497;
        phi_40988_ = _e485;
        phi_40970_ = _e608;
    } else {
        let _e609 = textureSample(global_28, global_8, _e469);
        phi_41140_ = vec4<f32>();
        phi_41118_ = vec2<f32>();
        phi_41091_ = vec4<f32>();
        phi_41071_ = vec2<f32>();
        phi_41046_ = vec4<f32>();
        phi_41027_ = vec2<f32>();
        phi_41008_ = vec3<f32>();
        phi_40988_ = vec3<f32>();
        phi_40970_ = _e609;
    }
    let _e611 = phi_41140_;
    let _e613 = phi_41118_;
    let _e615 = phi_41091_;
    let _e617 = phi_41071_;
    let _e619 = phi_41046_;
    let _e621 = phi_41027_;
    let _e623 = phi_41008_;
    let _e625 = phi_40988_;
    let _e627 = phi_40970_;
    let _e628 = global_29;
    let _e629 = _e628.xyz;
    let _e631 = global_11.member;
    let _e634 = _e627.xyz;
    let _e637 = global_29[3u];
    let _e640 = global_11.member[3u];
    let _e644 = global_30;
    let _e646 = (((_e629 * _e631.xyz) * _e634) * _e644.xyz);
    let _e648 = global_30[3u];
    let _e652 = global_11.member_1[0u];
    phi_40973_ = _e646;
    if (_e652 > 0.5f) {
        let _e654 = global_20;
        let _e657 = floor((_e654.xz * vec2<f32>(0.5f, 0.5f)));
        let _e661 = abs((_e657.x + _e657.y));
        phi_40973_ = (_e646 * select(0.75f, 1f, ((_e661 - (floor((_e661 / 2f)) * 2f)) < 0.5f)));
    }
    let _e670 = phi_40973_;
    let _e673 = global_11.member_3[3u];
    phi_42008_ = vec2<f32>(0f, 0f);
    phi_41934_ = 0f;
    phi_41345_ = _e670;
    if (_e673 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e678 = global_11.member_2[3u];
                let _e680 = vec4<f32>(_e678, _e673, 0f, 0f).xyy;
                let _e682 = floor((_e680 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e684 = (_e680 - (_e682 * 65536f));
                let _e686 = floor((_e684 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e688 = (_e684 - (_e686 * 256f));
                let _e700 = (_e682.y - 128f);
                let _e707 = (floor((_e700 * 0.03125f)) * 0.33333334f);
                let _e711 = global_12;
                let _e712 = normalize(_e711);
                let _e713 = global_13;
                let _e714 = _e713.xyz;
                let _e715 = dot(_e712, _e714);
                let _e721 = ((_e715 / max(length((_e714 - (_e712 * _e715))), 0.000001f)) * 25.5f);
                local_50 = ((vec3<f32>(_e688.x, _e686.x, _e682.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_146 = (vec2<f32>(_e688.y, _e686.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e721) < -2f) {
                    phi_40971_ = 0f;
                    break;
                }
                let _e724 = global_14;
                let _e725 = (_e724 * (4f * exp2(((_e700 - (floor((_e700 / 32f)) * 32f)) * 0.33333334f))));
                let _e726 = floor(_e725);
                let _e727 = (_e725 - _e726);
                let _e731 = ((_e727 * _e727) * (vec3<f32>(3f, 3f, 3f) - (_e727 * 2f)));
                let _e733 = bitcast<vec3<u32>>(vec3<i32>(_e726));
                let _e742 = ((((_e733.x * 1597334677u) ^ (_e733.y * 3812015801u)) ^ (_e733.z * 2798796415u)) * 1597334677u);
                let _e751 = bitcast<vec3<u32>>(vec3<i32>((_e726 + vec3<f32>(1f, 0f, 0f))));
                let _e760 = ((((_e751.x * 1597334677u) ^ (_e751.y * 3812015801u)) ^ (_e751.z * 2798796415u)) * 1597334677u);
                let _e771 = bitcast<vec3<u32>>(vec3<i32>((_e726 + vec3<f32>(0f, 1f, 0f))));
                let _e780 = ((((_e771.x * 1597334677u) ^ (_e771.y * 3812015801u)) ^ (_e771.z * 2798796415u)) * 1597334677u);
                let _e789 = bitcast<vec3<u32>>(vec3<i32>((_e726 + vec3<f32>(1f, 1f, 0f))));
                let _e798 = ((((_e789.x * 1597334677u) ^ (_e789.y * 3812015801u)) ^ (_e789.z * 2798796415u)) * 1597334677u);
                let _e810 = bitcast<vec3<u32>>(vec3<i32>((_e726 + vec3<f32>(0f, 0f, 1f))));
                let _e819 = ((((_e810.x * 1597334677u) ^ (_e810.y * 3812015801u)) ^ (_e810.z * 2798796415u)) * 1597334677u);
                let _e828 = bitcast<vec3<u32>>(vec3<i32>((_e726 + vec3<f32>(1f, 0f, 1f))));
                let _e837 = ((((_e828.x * 1597334677u) ^ (_e828.y * 3812015801u)) ^ (_e828.z * 2798796415u)) * 1597334677u);
                let _e847 = bitcast<vec3<u32>>(vec3<i32>((_e726 + vec3<f32>(0f, 1f, 1f))));
                let _e856 = ((((_e847.x * 1597334677u) ^ (_e847.y * 3812015801u)) ^ (_e847.z * 2798796415u)) * 1597334677u);
                let _e865 = bitcast<vec3<u32>>(vec3<i32>((_e726 + vec3<f32>(1f, 1f, 1f))));
                let _e874 = ((((_e865.x * 1597334677u) ^ (_e865.y * 3812015801u)) ^ (_e865.z * 2798796415u)) * 1597334677u);
                let _e887 = ((_e725 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e888 = floor(_e887);
                let _e889 = (_e887 - _e888);
                let _e893 = ((_e889 * _e889) * (vec3<f32>(3f, 3f, 3f) - (_e889 * 2f)));
                let _e895 = bitcast<vec3<u32>>(vec3<i32>(_e888));
                let _e904 = ((((_e895.x * 1597334677u) ^ (_e895.y * 3812015801u)) ^ (_e895.z * 2798796415u)) * 1597334677u);
                let _e913 = bitcast<vec3<u32>>(vec3<i32>((_e888 + vec3<f32>(1f, 0f, 0f))));
                let _e922 = ((((_e913.x * 1597334677u) ^ (_e913.y * 3812015801u)) ^ (_e913.z * 2798796415u)) * 1597334677u);
                let _e933 = bitcast<vec3<u32>>(vec3<i32>((_e888 + vec3<f32>(0f, 1f, 0f))));
                let _e942 = ((((_e933.x * 1597334677u) ^ (_e933.y * 3812015801u)) ^ (_e933.z * 2798796415u)) * 1597334677u);
                let _e951 = bitcast<vec3<u32>>(vec3<i32>((_e888 + vec3<f32>(1f, 1f, 0f))));
                let _e960 = ((((_e951.x * 1597334677u) ^ (_e951.y * 3812015801u)) ^ (_e951.z * 2798796415u)) * 1597334677u);
                let _e972 = bitcast<vec3<u32>>(vec3<i32>((_e888 + vec3<f32>(0f, 0f, 1f))));
                let _e981 = ((((_e972.x * 1597334677u) ^ (_e972.y * 3812015801u)) ^ (_e972.z * 2798796415u)) * 1597334677u);
                let _e990 = bitcast<vec3<u32>>(vec3<i32>((_e888 + vec3<f32>(1f, 0f, 1f))));
                let _e999 = ((((_e990.x * 1597334677u) ^ (_e990.y * 3812015801u)) ^ (_e990.z * 2798796415u)) * 1597334677u);
                let _e1009 = bitcast<vec3<u32>>(vec3<i32>((_e888 + vec3<f32>(0f, 1f, 1f))));
                let _e1018 = ((((_e1009.x * 1597334677u) ^ (_e1009.y * 3812015801u)) ^ (_e1009.z * 2798796415u)) * 1597334677u);
                let _e1027 = bitcast<vec3<u32>>(vec3<i32>((_e888 + vec3<f32>(1f, 1f, 1f))));
                let _e1036 = ((((_e1027.x * 1597334677u) ^ (_e1027.y * 3812015801u)) ^ (_e1027.z * 2798796415u)) * 1597334677u);
                let _e1049 = mix(0.45f, 0.05f, _e707);
                phi_40971_ = smoothstep(-(_e1049), _e1049, ((_e721 + -24.45f) + ((((mix(mix(mix((f32(((_e742 ^ (_e742 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e760 ^ (_e760 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e731.x), mix((f32(((_e780 ^ (_e780 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e798 ^ (_e798 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e731.x), _e731.y), mix(mix((f32(((_e819 ^ (_e819 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e837 ^ (_e837 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e731.x), mix((f32(((_e856 ^ (_e856 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e874 ^ (_e874 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e731.x), _e731.y), _e731.z) * 0.65f) + (mix(mix(mix((f32(((_e904 ^ (_e904 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e922 ^ (_e922 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e893.x), mix((f32(((_e942 ^ (_e942 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e960 ^ (_e960 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e893.x), _e893.y), mix(mix((f32(((_e981 ^ (_e981 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e999 ^ (_e999 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e893.x), mix((f32(((_e1018 ^ (_e1018 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1036 ^ (_e1036 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e893.x), _e893.y), _e893.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e707))));
                break;
            }
        }
        let _e1058 = phi_40971_;
        let _e1060 = local_50;
        let _e15176 = local_146;
        phi_42008_ = _e15176;
        phi_41934_ = _e1058;
        phi_41345_ = mix(_e670, ((_e629 * _e1060) * mix(vec3<f32>(1f, 1f, 1f), (_e634 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1058));
    }
    let _e1068 = phi_42008_;
    let _e1070 = phi_41934_;
    let _e1072 = phi_41345_;
    let _e1073 = global_12;
    let _e1074 = normalize(_e1073);
    let _e1077 = global_11.member_6[3u];
    let _e1078 = (_e1077 < -0.5f);
    phi_41817_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_40985_ = _e625;
    phi_40977_ = _e1074;
    if _e1078 {
        let _e1079 = textureSample(global_31, global_8, _e455);
        let _e1080 = global_13;
        let _e1081 = _e1080.xyz;
        let _e1084 = (_e1081 - (_e1074 * dot(_e1074, _e1081)));
        phi_40976_ = _e1074;
        if (dot(_e1084, _e1084) > 0.000000000001f) {
            let _e1087 = normalize(_e1084);
            let _e1090 = global_13[3u];
            phi_40976_ = normalize((((_e1087 * ((_e1079.x * 2f) - 1f)) + ((cross(_e1074, _e1087) * select(1f, -1f, (_e1090 < 0f))) * ((_e1079.y * 2f) - 1f))) + (_e1074 * ((_e1079.z * 2f) - 1f))));
        }
        let _e1110 = phi_40976_;
        phi_41003_ = _e625;
        if _e473 {
            let _e1111 = global_15;
            let _e1112 = global_16;
            let _e1113 = global_17;
            phi_41003_ = normalize((transpose(mat3x3<f32>(_e1111, _e1112, _e1113)) * _e1110));
        }
        let _e1119 = phi_41003_;
        phi_41817_ = _e1079;
        phi_40985_ = _e1119;
        phi_40977_ = _e1110;
    }
    let _e1121 = phi_41817_;
    let _e1123 = phi_40985_;
    let _e1125 = phi_40977_;
    let _e1128 = global_11.member_6[1u];
    let _e1129 = (_e1128 > 0.5f);
    if (_e1129 && _e473) {
        let _e1133 = global_11.member_7[1u];
        let _e1136 = ((_e1133 > 0.5f) && (_e1133 < 1.5f));
        let _e1138 = sign((_e1123 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_41109_ = vec3<f32>(0f, 0f, 0f);
        if (_e623.x > 0f) {
            let _e1141 = vec3(_e1136);
            let _e1142 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1141);
            let _e1143 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1141);
            let _e1145 = vec3<f32>(_e1138.x, 0f, 0f);
            let _e1148 = textureSampleGrad(global_18, global_8, _e621, _e619.xy, _e619.zw);
            let _e1151 = global_11.member_6[2u];
            if (_e1151 > 0.5f) {
                if (_e1151 > 1.5f) {
                    phi_41058_ = _e1148.xw;
                } else {
                    phi_41058_ = _e1148.xy;
                }
                let _e1157 = phi_41058_;
                let _e1159 = ((_e1157 * 2f) - vec2<f32>(1f, 1f));
                phi_41059_ = vec3<f32>(_e1159.x, _e1159.y, sqrt(clamp((1f - dot(_e1159, _e1159)), 0f, 1f)));
            } else {
                phi_41059_ = ((_e1148.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1171 = phi_41059_;
            let _e1174 = global_11.member_4[2u];
            let _e1176 = (_e1171.xy * _e1174);
            let _e1181 = vec3<f32>(_e1176.x, _e1171.y, _e1171.z);
            let _e1191 = (vec3<f32>(dot(_e1123, _e1142), dot(_e1123, _e1143), dot(_e1123, _e1145)) + vec3<f32>(0f, 0f, 1f));
            let _e1192 = (vec3<f32>(_e1181.x, _e1176.y, _e1181.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1198 = (((_e1191 * dot(_e1191, _e1192)) / vec3(_e1191.z)) - _e1192);
            phi_41109_ = ((((_e1142 * _e1198.x) + (_e1143 * _e1198.y)) + (_e1145 * _e1198.z)) * _e623.x);
        }
        let _e1209 = phi_41109_;
        phi_41158_ = _e1209;
        if (_e623.y > 0f) {
            let _e1213 = vec3((_e1133 > 1.5f));
            let _e1214 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1213);
            let _e1215 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1213);
            let _e1217 = vec3<f32>(0f, _e1138.y, 0f);
            let _e1220 = textureSampleGrad(global_18, global_8, _e617, _e615.xy, _e615.zw);
            let _e1223 = global_11.member_6[2u];
            if (_e1223 > 0.5f) {
                if (_e1223 > 1.5f) {
                    phi_41102_ = _e1220.xw;
                } else {
                    phi_41102_ = _e1220.xy;
                }
                let _e1229 = phi_41102_;
                let _e1231 = ((_e1229 * 2f) - vec2<f32>(1f, 1f));
                phi_41103_ = vec3<f32>(_e1231.x, _e1231.y, sqrt(clamp((1f - dot(_e1231, _e1231)), 0f, 1f)));
            } else {
                phi_41103_ = ((_e1220.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1243 = phi_41103_;
            let _e1246 = global_11.member_4[2u];
            let _e1248 = (_e1243.xy * _e1246);
            let _e1253 = vec3<f32>(_e1248.x, _e1243.y, _e1243.z);
            let _e1263 = (vec3<f32>(dot(_e1123, _e1214), dot(_e1123, _e1215), dot(_e1123, _e1217)) + vec3<f32>(0f, 0f, 1f));
            let _e1264 = (vec3<f32>(_e1253.x, _e1248.y, _e1253.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1270 = (((_e1263 * dot(_e1263, _e1264)) / vec3(_e1263.z)) - _e1264);
            phi_41158_ = (_e1209 + ((((_e1214 * _e1270.x) + (_e1215 * _e1270.y)) + (_e1217 * _e1270.z)) * _e623.y));
        }
        let _e1282 = phi_41158_;
        phi_41159_ = _e1282;
        if (_e623.z > 0f) {
            let _e1285 = vec3(_e1136);
            let _e1286 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1285);
            let _e1287 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1285);
            let _e1289 = vec3<f32>(0f, 0f, _e1138.z);
            let _e1292 = textureSampleGrad(global_18, global_8, _e613, _e611.xy, _e611.zw);
            let _e1295 = global_11.member_6[2u];
            if (_e1295 > 0.5f) {
                if (_e1295 > 1.5f) {
                    phi_41151_ = _e1292.xw;
                } else {
                    phi_41151_ = _e1292.xy;
                }
                let _e1301 = phi_41151_;
                let _e1303 = ((_e1301 * 2f) - vec2<f32>(1f, 1f));
                phi_41152_ = vec3<f32>(_e1303.x, _e1303.y, sqrt(clamp((1f - dot(_e1303, _e1303)), 0f, 1f)));
            } else {
                phi_41152_ = ((_e1292.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1315 = phi_41152_;
            let _e1318 = global_11.member_4[2u];
            let _e1320 = (_e1315.xy * _e1318);
            let _e1325 = vec3<f32>(_e1320.x, _e1315.y, _e1315.z);
            let _e1335 = (vec3<f32>(dot(_e1123, _e1286), dot(_e1123, _e1287), dot(_e1123, _e1289)) + vec3<f32>(0f, 0f, 1f));
            let _e1336 = (vec3<f32>(_e1325.x, _e1320.y, _e1325.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1342 = (((_e1335 * dot(_e1335, _e1336)) / vec3(_e1335.z)) - _e1336);
            phi_41159_ = (_e1282 + ((((_e1286 * _e1342.x) + (_e1287 * _e1342.y)) + (_e1289 * _e1342.z)) * _e623.z));
        }
        let _e1354 = phi_41159_;
        let _e1355 = global_15;
        let _e1356 = global_16;
        let _e1357 = global_17;
        let _e1360 = cross(_e1355, _e1356);
        phi_41163_ = normalize(((mat3x3<f32>(cross(_e1356, _e1357), cross(_e1357, _e1355), _e1360) * _e1354) * select(1f, -1f, (dot(_e1360, _e1357) < 0f))));
    } else {
        phi_41164_ = _e1125;
        if _e1129 {
            let _e1368 = global_13;
            let _e1369 = _e1368.xyz;
            let _e1372 = (_e1369 - (_e1125 * dot(_e1125, _e1369)));
            phi_41165_ = _e1125;
            if (dot(_e1372, _e1372) > 0.000000000001f) {
                let _e1375 = normalize(_e1372);
                let _e1378 = global_13[3u];
                let _e1382 = textureSample(global_18, global_8, _e469);
                let _e1385 = global_11.member_6[2u];
                if (_e1385 > 0.5f) {
                    if (_e1385 > 1.5f) {
                        phi_40979_ = _e1382.xw;
                    } else {
                        phi_40979_ = _e1382.xy;
                    }
                    let _e1391 = phi_40979_;
                    let _e1393 = ((_e1391 * 2f) - vec2<f32>(1f, 1f));
                    phi_40980_ = vec3<f32>(_e1393.x, _e1393.y, sqrt(clamp((1f - dot(_e1393, _e1393)), 0f, 1f)));
                } else {
                    phi_40980_ = ((_e1382.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1405 = phi_40980_;
                let _e1408 = global_11.member_4[2u];
                let _e1410 = (_e1405.xy * _e1408);
                phi_41165_ = normalize((((_e1375 * _e1410.x) + ((cross(_e1125, _e1375) * select(1f, -1f, (_e1378 < 0f))) * _e1410.y)) + (_e1125 * _e1405.z)));
            }
            let _e1421 = phi_41165_;
            phi_41164_ = _e1421;
        }
        let _e1423 = phi_41164_;
        phi_41163_ = _e1423;
    }
    let _e1425 = phi_41163_;
    let _e1428 = global_11.member_5[3u];
    let _e1429 = (_e1428 > 0.5f);
    if _e1429 {
        let _e1432 = global_11.member_1[2u];
        phi_41160_ = clamp(_e1432, 0f, 1f);
    } else {
        phi_41160_ = 0f;
    }
    let _e1435 = phi_41160_;
    phi_7606_ = _e1429;
    if _e1429 {
        let _e1436 = global_26;
        phi_7606_ = !(_e1436);
    }
    let _e1439 = phi_7606_;
    phi_41275_ = _e1425;
    if (_e1439 && (_e1435 <= 0f)) {
        phi_41275_ = -(_e1425);
    }
    let _e1444 = phi_41275_;
    let _e1446 = global.member_4;
    let _e1448 = normalize(_e1446.xyz);
    let _e1450 = global.member_6;
    let _e1451 = _e1450.xyz;
    let _e1452 = global_20;
    let _e1453 = (_e1451 - _e1452);
    let _e1454 = normalize(_e1453);
    let _e1456 = normalize((_e1448 + _e1454));
    let _e1457 = global_26;
    let _e1459 = (_e1074 * select(-1f, 1f, _e1457));
    let _e1461 = global_32[0u];
    let _e1462 = (_e1461 > 0.5f);
    let _e1465 = global.member_5[3u];
    phi_42117_ = 1f;
    phi_42074_ = _e1072;
    if ((_e1465 > 0.5f) && _e1462) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1471 = global.member_21[0u];
                let _e1472 = i32(_e1471);
                let _e1474 = global.member_20;
                let _e1479 = global.member_20[3u];
                let _e1480 = (dot(_e1474.xyz, _e1452) + _e1479);
                phi_41166_ = 0i;
                local_70 = _e1480;
                local_71 = _e1480;
                local_72 = _e1480;
                loop {
                    let _e1482 = phi_41166_;
                    local_51 = _e1482;
                    local_52 = _e1482;
                    local_53 = _e1482;
                    local_54 = _e1482;
                    local_55 = _e1482;
                    local_56 = _e1482;
                    local_57 = _e1482;
                    local_62 = _e1482;
                    local_63 = _e1482;
                    local_64 = _e1482;
                    let _e1484 = (_e1482 < (_e1472 - 1i));
                    phi_9951_ = _e1484;
                    if _e1484 {
                        let _e1487 = global.member_16[_e1482];
                        phi_9951_ = (_e1480 > _e1487);
                    }
                    let _e1490 = phi_9951_;
                    if _e1490 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_41166_ = (_e1482 + 1i);
                    }
                }
                let _e1494 = local_51;
                let _e1496 = global.member_16[_e1494];
                if (_e1480 > _e1496) {
                    phi_41244_ = vec3<f32>(1f, 1f, 1f);
                    phi_41243_ = 1f;
                    break;
                }
                let _e1498 = dot(_e1459, _e1448);
                let _e1502 = sqrt(max((1f - (_e1498 * _e1498)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1506 = global.member_25[2u];
                        let _e1507 = (_e1506 <= 0f);
                        local_58 = _e1506;
                        local_65 = _e1507;
                        local_66 = _e1506;
                        if _e1507 {
                            let _e1510 = global.member_22[2u];
                            phi_41168_ = _e1510;
                            break;
                        }
                        let _e1513 = global.member_14[0i];
                        let _e1516 = local_52;
                        let _e1518 = global.member_14[_e1516];
                        let _e1538 = global.member_25[3u];
                        phi_41168_ = max((_e1538 * (length(vec3<f32>(_e1518[0].x, _e1518[1].x, _e1518[2].x)) / length(vec3<f32>(_e1513[0].x, _e1513[1].x, _e1513[2].x)))), min(_e1538, 1f));
                        break;
                    }
                }
                let _e1543 = phi_41168_;
                let _e1546 = local_53;
                let _e1548 = global.member_18[_e1546];
                let _e1553 = (_e1452 + (_e1459 * (_e1548 * (1f + (_e1543 * _e1502)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1557 = local_54;
                        let _e1559 = global.member_14[_e1557];
                        let _e1564 = (_e1559 * vec4<f32>(_e1553.x, _e1553.y, _e1553.z, 1f));
                        let _e1566 = (_e1564.x < 0f);
                        phi_10141_ = _e1566;
                        if !(_e1566) {
                            phi_10141_ = (_e1564.x > 1f);
                        }
                        let _e1570 = phi_10141_;
                        phi_10148_ = _e1570;
                        if !(_e1570) {
                            phi_10148_ = (_e1564.y < 0f);
                        }
                        let _e1575 = phi_10148_;
                        phi_10155_ = _e1575;
                        if !(_e1575) {
                            phi_10155_ = (_e1564.y > 1f);
                        }
                        let _e1580 = phi_10155_;
                        if _e1580 {
                            phi_41186_ = 1f;
                            break;
                        }
                        let _e1582 = local_55;
                        let _e1586 = local_56;
                        let _e1592 = global.member_23;
                        let _e1593 = _e1592.xy;
                        let _e1594 = (vec2<f32>(f32((_e1582 & 1i)), f32((_e1586 >> bitcast<u32>(1i)))) * _e1593);
                        let _e1599 = local_57;
                        let _e1601 = global.member_19[_e1599];
                        let _e1602 = (min(_e1564.z, 1f) - _e1601);
                        let _e1605 = (_e1594 + (_e1564.xy * _e1593));
                        let _e1607 = global.member_22;
                        let _e1608 = _e1607.xy;
                        let _e1609 = (_e1608 * 0.5f);
                        let _e1610 = (_e1594 + _e1609);
                        let _e1612 = ((_e1594 + _e1593) - _e1609);
                        let _e1617 = vec4<f32>(_e1610.x, _e1610.y, _e1612.x, _e1612.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1620 = local_58;
                                let _e1621 = i32(_e1620);
                                if (_e1621 > 0i) {
                                    let _e1624 = global_3;
                                    let _e1628 = global.member_10[3u];
                                    let _e1636 = (fract((52.982918f * fract(dot((_e1624.xy + vec2((5.588238f * _e1628))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_41185_ = vec2<f32>(cos(_e1636), sin(_e1636));
                                    phi_41183_ = 0f;
                                    phi_41182_ = 0f;
                                    phi_41181_ = 0i;
                                    loop {
                                        let _e1643 = phi_41185_;
                                        let _e1645 = phi_41183_;
                                        let _e1647 = phi_41182_;
                                        let _e1649 = phi_41181_;
                                        local_59 = _e1647;
                                        local_60 = _e1645;
                                        if (_e1649 < _e1621) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1653 = ((f32(_e1649) + 0.5f) * (1f / f32(_e1621)));
                                            let _e1657 = (1f - (0.5f * _e1653));
                                            let _e1662 = clamp((_e1605 + ((_e1643 * sqrt(_e1653)) * (_e1608 * _e1543))), _e1617.xy, _e1617.zw);
                                            let _e1667 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1662.x, _e1662.y, _e1602).xy, _e1602);
                                            phi_41185_ = vec2<f32>(((_e1643.x * -0.7373688f) - (_e1643.y * 0.6754903f)), ((_e1643.x * 0.6754903f) + (_e1643.y * -0.7373688f)));
                                            phi_41183_ = (_e1645 + _e1657);
                                            phi_41182_ = (_e1647 + (_e1657 * _e1667));
                                            phi_41181_ = (_e1649 + 1i);
                                        }
                                    }
                                    let _e1682 = local_59;
                                    let _e1684 = local_60;
                                    phi_41184_ = (_e1682 / _e1684);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1689 = global.member_22[2u];
                                        let _e1690 = i32(_e1689);
                                        if (_e1690 <= 0i) {
                                            let _e1694 = clamp(_e1605, _e1617.xy, _e1617.zw);
                                            let _e1699 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1694.x, _e1694.y, _e1602).xy, _e1602);
                                            phi_41180_ = _e1699;
                                            break;
                                        }
                                        let _e1701 = ((_e1605 / _e1608) + vec2<f32>(0.5f, 0.5f));
                                        let _e1702 = floor(_e1701);
                                        let _e1703 = (_e1701 - _e1702);
                                        let _e1705 = (_e1690 == 1i);
                                        if _e1705 {
                                            let _e1706 = (_e1703 * 2f);
                                            local_46[0i] = (vec2<f32>(3f, 3f) - _e1706);
                                            local_46[1i] = (vec2<f32>(1f, 1f) + _e1706);
                                            let _e1712 = local_46[0i];
                                            local_47[0i] = (((vec2<f32>(2f, 2f) - _e1703) / _e1712) - vec2<f32>(1f, 1f));
                                            let _e1716 = local_46[1i];
                                            local_47[1i] = ((_e1703 / _e1716) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1720 = (_e1703 * 3f);
                                            local_46[0i] = (vec2<f32>(4f, 4f) - _e1720);
                                            local_46[1i] = vec2<f32>(7f, 7f);
                                            local_46[2i] = (vec2<f32>(1f, 1f) + _e1720);
                                            let _e1728 = local_46[0i];
                                            local_47[0i] = (((vec2<f32>(3f, 3f) - (_e1703 * 2f)) / _e1728) - vec2<f32>(2f, 2f));
                                            let _e1733 = local_46[1i];
                                            local_47[1i] = ((vec2<f32>(3f, 3f) + _e1703) / _e1733);
                                            let _e1736 = local_46[2i];
                                            local_47[2i] = ((_e1703 / _e1736) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1741 = select(3i, 2i, _e1705);
                                        phi_41173_ = 0f;
                                        phi_41170_ = 0i;
                                        loop {
                                            let _e1743 = phi_41173_;
                                            let _e1745 = phi_41170_;
                                            local_61 = _e1743;
                                            if (_e1745 < _e1741) {
                                                phi_41179_ = _e1743;
                                                phi_41176_ = 0i;
                                                loop {
                                                    let _e1748 = phi_41179_;
                                                    let _e1750 = phi_41176_;
                                                    local_147 = _e1748;
                                                    if (_e1750 < _e1741) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1754 = local_47[_e1750][0u];
                                                        let _e1757 = local_47[_e1745][1u];
                                                        let _e1763 = clamp((_e1608 * ((_e1702 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1754, _e1757))), _e1617.xy, _e1617.zw);
                                                        let _e1766 = local_46[_e1750][0u];
                                                        let _e1769 = local_46[_e1745][1u];
                                                        let _e1775 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1763.x, _e1763.y, _e1602).xy, _e1602);
                                                        phi_41179_ = (_e1748 + ((_e1766 * _e1769) * _e1775));
                                                        phi_41176_ = (_e1750 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15223 = local_147;
                                                phi_41173_ = _e15223;
                                                phi_41170_ = (_e1745 + 1i);
                                            }
                                        }
                                        let _e1781 = local_61;
                                        phi_41180_ = (_e1781 * select(0.0069444445f, 0.0625f, _e1705));
                                        break;
                                    }
                                }
                                let _e1784 = phi_41180_;
                                phi_41184_ = _e1784;
                                break;
                            }
                        }
                        let _e1786 = phi_41184_;
                        phi_41186_ = _e1786;
                        break;
                    }
                }
                let _e1788 = phi_41186_;
                local_48 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1790 = local_62;
                let _e1792 = local_48[_e1790];
                let _e1795 = local_63;
                let _e1797 = global.member_17[_e1795];
                phi_41241_ = _e1788;
                phi_41238_ = _e1792;
                if (_e1480 > _e1797) {
                    let _e1801 = ((_e1480 - _e1797) / (_e1496 - _e1797));
                    let _e1803 = local_64;
                    let _e1804 = (_e1803 + 1i);
                    if (_e1804 < _e1472) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1808 = local_65;
                                if _e1808 {
                                    let _e1811 = global.member_22[2u];
                                    phi_41197_ = _e1811;
                                    break;
                                }
                                let _e1814 = global.member_14[0i];
                                let _e1817 = global.member_14[_e1804];
                                let _e1837 = global.member_25[3u];
                                phi_41197_ = max((_e1837 * (length(vec3<f32>(_e1817[0].x, _e1817[1].x, _e1817[2].x)) / length(vec3<f32>(_e1814[0].x, _e1814[1].x, _e1814[2].x)))), min(_e1837, 1f));
                                break;
                            }
                        }
                        let _e1842 = phi_41197_;
                        let _e1845 = global.member_18[_e1804];
                        let _e1850 = (_e1452 + (_e1459 * (_e1845 * (1f + (_e1842 * _e1502)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1854 = global.member_14[_e1804];
                                let _e1859 = (_e1854 * vec4<f32>(_e1850.x, _e1850.y, _e1850.z, 1f));
                                let _e1861 = (_e1859.x < 0f);
                                phi_10627_ = _e1861;
                                if !(_e1861) {
                                    phi_10627_ = (_e1859.x > 1f);
                                }
                                let _e1865 = phi_10627_;
                                phi_10634_ = _e1865;
                                if !(_e1865) {
                                    phi_10634_ = (_e1859.y < 0f);
                                }
                                let _e1870 = phi_10634_;
                                phi_10641_ = _e1870;
                                if !(_e1870) {
                                    phi_10641_ = (_e1859.y > 1f);
                                }
                                let _e1875 = phi_10641_;
                                if _e1875 {
                                    phi_41216_ = 1f;
                                    break;
                                }
                                let _e1883 = global.member_23;
                                let _e1884 = _e1883.xy;
                                let _e1885 = (vec2<f32>(f32((_e1804 & 1i)), f32((_e1804 >> bitcast<u32>(1i)))) * _e1884);
                                let _e1890 = global.member_19[_e1804];
                                let _e1891 = (min(_e1859.z, 1f) - _e1890);
                                let _e1894 = (_e1885 + (_e1859.xy * _e1884));
                                let _e1896 = global.member_22;
                                let _e1897 = _e1896.xy;
                                let _e1898 = (_e1897 * 0.5f);
                                let _e1899 = (_e1885 + _e1898);
                                let _e1901 = ((_e1885 + _e1884) - _e1898);
                                let _e1906 = vec4<f32>(_e1899.x, _e1899.y, _e1901.x, _e1901.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1909 = local_66;
                                        let _e1910 = i32(_e1909);
                                        if (_e1910 > 0i) {
                                            let _e1913 = global_3;
                                            let _e1917 = global.member_10[3u];
                                            let _e1925 = (fract((52.982918f * fract(dot((_e1913.xy + vec2((5.588238f * _e1917))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_41215_ = vec2<f32>(cos(_e1925), sin(_e1925));
                                            phi_41213_ = 0f;
                                            phi_41212_ = 0f;
                                            phi_41211_ = 0i;
                                            loop {
                                                let _e1932 = phi_41215_;
                                                let _e1934 = phi_41213_;
                                                let _e1936 = phi_41212_;
                                                let _e1938 = phi_41211_;
                                                local_67 = _e1936;
                                                local_68 = _e1934;
                                                if (_e1938 < _e1910) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1942 = ((f32(_e1938) + 0.5f) * (1f / f32(_e1910)));
                                                    let _e1946 = (1f - (0.5f * _e1942));
                                                    let _e1951 = clamp((_e1894 + ((_e1932 * sqrt(_e1942)) * (_e1897 * _e1842))), _e1906.xy, _e1906.zw);
                                                    let _e1956 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1951.x, _e1951.y, _e1891).xy, _e1891);
                                                    phi_41215_ = vec2<f32>(((_e1932.x * -0.7373688f) - (_e1932.y * 0.6754903f)), ((_e1932.x * 0.6754903f) + (_e1932.y * -0.7373688f)));
                                                    phi_41213_ = (_e1934 + _e1946);
                                                    phi_41212_ = (_e1936 + (_e1946 * _e1956));
                                                    phi_41211_ = (_e1938 + 1i);
                                                }
                                            }
                                            let _e1971 = local_67;
                                            let _e1973 = local_68;
                                            phi_41214_ = (_e1971 / _e1973);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1978 = global.member_22[2u];
                                                let _e1979 = i32(_e1978);
                                                if (_e1979 <= 0i) {
                                                    let _e1983 = clamp(_e1894, _e1906.xy, _e1906.zw);
                                                    let _e1988 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1983.x, _e1983.y, _e1891).xy, _e1891);
                                                    phi_41210_ = _e1988;
                                                    break;
                                                }
                                                let _e1990 = ((_e1894 / _e1897) + vec2<f32>(0.5f, 0.5f));
                                                let _e1991 = floor(_e1990);
                                                let _e1992 = (_e1990 - _e1991);
                                                let _e1994 = (_e1979 == 1i);
                                                if _e1994 {
                                                    let _e1995 = (_e1992 * 2f);
                                                    local_44[0i] = (vec2<f32>(3f, 3f) - _e1995);
                                                    local_44[1i] = (vec2<f32>(1f, 1f) + _e1995);
                                                    let _e2001 = local_44[0i];
                                                    local_45[0i] = (((vec2<f32>(2f, 2f) - _e1992) / _e2001) - vec2<f32>(1f, 1f));
                                                    let _e2005 = local_44[1i];
                                                    local_45[1i] = ((_e1992 / _e2005) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2009 = (_e1992 * 3f);
                                                    local_44[0i] = (vec2<f32>(4f, 4f) - _e2009);
                                                    local_44[1i] = vec2<f32>(7f, 7f);
                                                    local_44[2i] = (vec2<f32>(1f, 1f) + _e2009);
                                                    let _e2017 = local_44[0i];
                                                    local_45[0i] = (((vec2<f32>(3f, 3f) - (_e1992 * 2f)) / _e2017) - vec2<f32>(2f, 2f));
                                                    let _e2022 = local_44[1i];
                                                    local_45[1i] = ((vec2<f32>(3f, 3f) + _e1992) / _e2022);
                                                    let _e2025 = local_44[2i];
                                                    local_45[2i] = ((_e1992 / _e2025) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2030 = select(3i, 2i, _e1994);
                                                phi_41203_ = 0f;
                                                phi_41200_ = 0i;
                                                loop {
                                                    let _e2032 = phi_41203_;
                                                    let _e2034 = phi_41200_;
                                                    local_69 = _e2032;
                                                    if (_e2034 < _e2030) {
                                                        phi_41209_ = _e2032;
                                                        phi_41206_ = 0i;
                                                        loop {
                                                            let _e2037 = phi_41209_;
                                                            let _e2039 = phi_41206_;
                                                            local_148 = _e2037;
                                                            if (_e2039 < _e2030) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2043 = local_45[_e2039][0u];
                                                                let _e2046 = local_45[_e2034][1u];
                                                                let _e2052 = clamp((_e1897 * ((_e1991 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2043, _e2046))), _e1906.xy, _e1906.zw);
                                                                let _e2055 = local_44[_e2039][0u];
                                                                let _e2058 = local_44[_e2034][1u];
                                                                let _e2064 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2052.x, _e2052.y, _e1891).xy, _e1891);
                                                                phi_41209_ = (_e2037 + ((_e2055 * _e2058) * _e2064));
                                                                phi_41206_ = (_e2039 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e15248 = local_148;
                                                        phi_41203_ = _e15248;
                                                        phi_41200_ = (_e2034 + 1i);
                                                    }
                                                }
                                                let _e2070 = local_69;
                                                phi_41210_ = (_e2070 * select(0.0069444445f, 0.0625f, _e1994));
                                                break;
                                            }
                                        }
                                        let _e2073 = phi_41210_;
                                        phi_41214_ = _e2073;
                                        break;
                                    }
                                }
                                let _e2075 = phi_41214_;
                                phi_41216_ = _e2075;
                                break;
                            }
                        }
                        let _e2077 = phi_41216_;
                        local_49 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2080 = local_49[_e1804];
                        phi_41242_ = mix(_e1788, _e2077, _e1801);
                        phi_41239_ = mix(_e1792, _e2080, vec3(_e1801));
                    } else {
                        phi_41242_ = mix(_e1788, 1f, _e1801);
                        phi_41239_ = _e1792;
                    }
                    let _e2085 = phi_41242_;
                    let _e2087 = phi_41239_;
                    phi_41241_ = _e2085;
                    phi_41238_ = _e2087;
                }
                let _e2089 = phi_41241_;
                let _e2091 = phi_41238_;
                let _e2094 = global.member_22[3u];
                phi_41244_ = select(vec3<f32>(1f, 1f, 1f), _e2091, vec3((_e2094 > 0.5f)));
                phi_41243_ = _e2089;
                break;
            }
        }
        let _e2099 = phi_41244_;
        let _e2101 = phi_41243_;
        phi_42118_ = _e2101;
        if (_e2101 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2105 = smoothstep(0f, 0.05f, dot(_e1444, _e1448));
                    let _e2108 = global.member_21[1u];
                    if ((_e2108 < 0.5f) || (_e2105 <= 0f)) {
                        phi_41324_ = 1f;
                        break;
                    }
                    let _e2114 = global.member_24[3u];
                    let _e2115 = i32(_e2114);
                    let _e2116 = global_3;
                    let _e2118 = vec2<i32>(_e2116.xy);
                    let _e2128 = i32(_e2108);
                    let _e2130 = local_70;
                    let _e2134 = local_71;
                    phi_41304_ = 0f;
                    phi_41303_ = 255f;
                    phi_41302_ = 0f;
                    phi_41301_ = -1i;
                    phi_41311_ = (0.1f * _e2134);
                    loop {
                        let _e2137 = phi_41304_;
                        let _e2139 = phi_41303_;
                        let _e2141 = phi_41302_;
                        let _e2143 = phi_41301_;
                        let _e2145 = phi_41311_;
                        local_73 = _e2141;
                        local_74 = _e2141;
                        local_75 = _e2137;
                        local_76 = _e2139;
                        if (_e2143 <= 1i) {
                            phi_41319_ = _e2141;
                            phi_41315_ = _e2137;
                            phi_41310_ = _e2145;
                            phi_41306_ = -1i;
                            phi_44544_ = _e2139;
                            loop {
                                let _e2148 = phi_41319_;
                                let _e2150 = phi_41315_;
                                let _e2152 = phi_41310_;
                                let _e2154 = phi_41306_;
                                let _e2156 = phi_44544_;
                                local_149 = _e2150;
                                local_150 = _e2156;
                                local_151 = _e2148;
                                local_152 = _e2152;
                                if (_e2154 <= 1i) {
                                    let _e2159 = ((_e2118 >> bitcast<vec2<u32>>(vec2(_e2115))) + vec2<i32>(_e2154, _e2143));
                                    let _e2161 = (_e2159.x < 0i);
                                    phi_11130_ = _e2161;
                                    if !(_e2161) {
                                        phi_11130_ = (_e2159.y < 0i);
                                    }
                                    let _e2166 = phi_11130_;
                                    phi_11138_ = _e2166;
                                    if !(_e2166) {
                                        phi_11138_ = (_e2159.x >= _e2128);
                                    }
                                    let _e2170 = phi_11138_;
                                    if _e2170 {
                                        phi_44556_ = _e2148;
                                        phi_44555_ = _e2150;
                                        phi_44553_ = _e2152;
                                        phi_44545_ = _e2156;
                                        continue;
                                    }
                                    let _e2175 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2118) / vec2(f32((1i << bitcast<u32>(_e2115))))) - vec2<f32>(_e2159)))), vec2<f32>(0f, 0f));
                                    let _e2178 = (_e2175.x * _e2175.y);
                                    let _e2184 = global_4.member[((_e2159.y * _e2128) + _e2159.x)];
                                    let _e2188 = local_72;
                                    let _e2190 = abs((bitcast<f32>((_e2184 & 4294967040u)) - _e2188));
                                    let _e2191 = (_e2190 < _e2152);
                                    phi_44548_ = _e2156;
                                    if _e2191 {
                                        phi_44548_ = f32((_e2184 & 255u));
                                    }
                                    let _e2195 = phi_44548_;
                                    let _e2196 = select(_e2152, _e2190, _e2191);
                                    if ((_e2178 <= 0f) || (_e2190 > ((0.005f * _e2130) + 0.001f))) {
                                        phi_44556_ = _e2148;
                                        phi_44555_ = _e2150;
                                        phi_44553_ = _e2196;
                                        phi_44545_ = _e2195;
                                        continue;
                                    }
                                    phi_44556_ = (_e2148 + _e2178);
                                    phi_44555_ = (_e2150 + (_e2178 * f32((_e2184 & 255u))));
                                    phi_44553_ = _e2196;
                                    phi_44545_ = _e2195;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2206 = phi_44556_;
                                    let _e2208 = phi_44555_;
                                    let _e2210 = phi_44553_;
                                    let _e2212 = phi_44545_;
                                    phi_41319_ = _e2206;
                                    phi_41315_ = _e2208;
                                    phi_41310_ = _e2210;
                                    phi_41306_ = (_e2154 + 1i);
                                    phi_44544_ = _e2212;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e15266 = local_149;
                            phi_41304_ = _e15266;
                            let _e15269 = local_150;
                            phi_41303_ = _e15269;
                            let _e15272 = local_151;
                            phi_41302_ = _e15272;
                            phi_41301_ = (_e2143 + 1i);
                            let _e15276 = local_152;
                            phi_41311_ = _e15276;
                        }
                    }
                    let _e2216 = local_73;
                    if (_e2216 > 0f) {
                        let _e2219 = local_74;
                        let _e2222 = local_75;
                        phi_41305_ = (_e2222 / (255f * _e2219));
                    } else {
                        let _e2225 = local_76;
                        phi_41305_ = (_e2225 * 0.003921569f);
                    }
                    let _e2228 = phi_41305_;
                    phi_41324_ = mix(1f, _e2228, _e2105);
                    break;
                }
            }
            let _e2231 = phi_41324_;
            phi_42118_ = (_e2101 * _e2231);
        }
        let _e2234 = phi_42118_;
        phi_42117_ = _e2234;
        phi_42074_ = (_e1072 * _e2099);
    }
    let _e2237 = phi_42117_;
    let _e2239 = phi_42074_;
    let _e2241 = global.member_5;
    let _e2245 = global.member_4[3u];
    let _e2246 = (_e2241.xyz * _e2245);
    if (_e1077 > 0.5f) {
        phi_41764_ = 1f;
    } else {
        let _e2250 = global_11.member_4[3u];
        if _e473 {
            phi_41657_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e623.x > 0f) {
                let _e2255 = textureSampleGrad(global_31, global_8, _e621, _e619.xy, _e619.zw);
                phi_41657_ = (_e2255 * _e623.x);
            }
            let _e2258 = phi_41657_;
            phi_41761_ = _e2258;
            if (_e623.y > 0f) {
                let _e2263 = textureSampleGrad(global_31, global_8, _e617, _e615.xy, _e615.zw);
                phi_41761_ = (_e2258 + (_e2263 * _e623.y));
            }
            let _e2267 = phi_41761_;
            phi_41762_ = _e2267;
            if (_e623.z > 0f) {
                let _e2272 = textureSampleGrad(global_31, global_8, _e613, _e611.xy, _e611.zw);
                phi_41762_ = (_e2267 + (_e2272 * _e623.z));
            }
            let _e2276 = phi_41762_;
            phi_41763_ = _e2276;
        } else {
            let _e2277 = textureSample(global_31, global_8, _e469);
            phi_41763_ = _e2277;
        }
        let _e2279 = phi_41763_;
        phi_41764_ = (1f + (_e2250 * (_e2279.x - 1f)));
    }
    let _e2285 = phi_41764_;
    phi_41871_ = _e2285;
    if _e1078 {
        let _e2288 = global_11.member_4[3u];
        if _e473 {
            phi_41789_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e623.x > 0f) {
                let _e2293 = textureSampleGrad(global_33, global_8, _e621, _e619.xy, _e619.zw);
                phi_41789_ = (_e2293 * _e623.x);
            }
            let _e2296 = phi_41789_;
            phi_41801_ = _e2296;
            if (_e623.y > 0f) {
                let _e2301 = textureSampleGrad(global_33, global_8, _e617, _e615.xy, _e615.zw);
                phi_41801_ = (_e2296 + (_e2301 * _e623.y));
            }
            let _e2305 = phi_41801_;
            phi_41802_ = _e2305;
            if (_e623.z > 0f) {
                let _e2310 = textureSampleGrad(global_33, global_8, _e613, _e611.xy, _e611.zw);
                phi_41802_ = (_e2305 + (_e2310 * _e623.z));
            }
            let _e2314 = phi_41802_;
            phi_41803_ = _e2314;
        } else {
            let _e2315 = textureSample(global_33, global_8, _e469);
            phi_41803_ = _e2315;
        }
        let _e2317 = phi_41803_;
        phi_41871_ = ((1f + (_e2288 * (_e2317.x - 1f))) * _e1121.w);
    }
    let _e2325 = phi_41871_;
    let _e2327 = global_13[3u];
    let _e2328 = abs(_e2327);
    phi_42132_ = _e2325;
    if (_e2328 > 0f) {
        phi_42132_ = (_e2325 * min(_e2328, 1f));
    }
    let _e2333 = phi_42132_;
    if !(_e1429) {
        let _e2335 = dot(_e1444, _e1448);
        let _e2342 = global_11.member_1[3u];
        let _e2346 = global_11.member_1[2u];
        let _e2353 = global.member_29[0u];
        if (_e2353 > 0.5f) {
            let _e2356 = global.member_29;
            let _e2363 = ((_e2356.z * _e1444.x) - (_e2356.w * _e1444.z));
            let _e2367 = ((_e2356.w * _e1444.x) + (_e2356.z * _e1444.z));
            let _e2371 = (1.092548f * _e2363);
            local_43 = array<f32, 9>(0.282095f, (0.488603f * _e1444.y), (0.488603f * _e2367), (0.488603f * _e2363), (_e2371 * _e1444.y), ((1.092548f * _e1444.y) * _e2367), (0.315392f * (((3f * _e2367) * _e2367) - 1f)), (_e2371 * _e2367), (0.546274f * ((_e2363 * _e2363) - (_e1444.y * _e1444.y))));
            phi_43233_ = vec3<f32>(0f, 0f, 0f);
            phi_43232_ = 0i;
            loop {
                let _e2386 = phi_43233_;
                let _e2388 = phi_43232_;
                local_77 = _e2386;
                if (_e2388 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2392 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e2388, 0i)), 0i);
                    let _e2395 = local_43[_e2388];
                    phi_43233_ = (_e2386 + (_e2392.xyz * _e2395));
                    phi_43232_ = (_e2388 + 1i);
                }
            }
            let _e2400 = local_77;
            let _e2404 = global.member_29[1u];
            phi_43234_ = (max(_e2400, vec3<f32>(0f, 0f, 0f)) * _e2404);
        } else {
            let _e2407 = global.member_9;
            let _e2410 = global.member_8;
            let _e2419 = global.member_8[3u];
            phi_43234_ = (mix(_e2407.xyz, _e2410.xyz, vec3(((_e1444.y * 0.5f) + 0.5f))) * _e2419);
        }
        let _e2422 = phi_43234_;
        let _e2428 = ((_e2239 * ((_e2422 * _e2333) + ((_e2246 * max(_e2335, 0f)) * _e2237))) + ((_e2246 * ((pow(max(dot(_e1444, _e1456), 0f), _e2342) * _e2346) * step(0f, _e2335))) * _e2237));
        let _e2431 = global.member_34[1u];
        phi_43393_ = _e2428;
        phi_43363_ = _e2422;
        if (_e2431 > 0.5f) {
            let _e2436 = global.member_34[0u];
            phi_43244_ = _e2422;
            phi_43243_ = 0i;
            loop {
                let _e2439 = phi_43244_;
                let _e2441 = phi_43243_;
                local_78 = _e2439;
                local_153 = _e2439;
                if (_e2441 < i32(_e2431)) {
                    let _e2444 = (8i * (i32(_e2436) + _e2441));
                    let _e2448 = global_6.member[(_e2444 + 3i)];
                    let _e2449 = bitcast<vec4<f32>>(_e2448);
                    let _e2452 = global_6.member[_e2444];
                    let _e2453 = bitcast<vec4<f32>>(_e2452);
                    let _e2457 = global_6.member[(_e2444 + 1i)];
                    let _e2458 = bitcast<vec4<f32>>(_e2457);
                    let _e2462 = global_6.member[(_e2444 + 2i)];
                    let _e2463 = bitcast<vec4<f32>>(_e2462);
                    let _e2464 = _e2453.xyz;
                    let _e2468 = _e2458.xyz;
                    let _e2472 = _e2463.xyz;
                    let _e2476 = vec3<f32>((dot(_e2464, _e1452) + _e2453.w), (dot(_e2468, _e1452) + _e2458.w), (dot(_e2472, _e1452) + _e2463.w));
                    let _e2477 = _e2449.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2481 = (_e2477 - abs(_e2476));
                            let _e2486 = min(_e2481.x, min(_e2481.y, _e2481.z));
                            if (_e2486 <= 0f) {
                                phi_44537_ = 0f;
                                break;
                            }
                            if (_e2449.w <= 0f) {
                                phi_44537_ = 1f;
                                break;
                            }
                            let _e2490 = min((_e2486 / _e2449.w), 1f);
                            phi_44537_ = ((_e2490 * _e2490) * (3f - (2f * _e2490)));
                            break;
                        }
                    }
                    let _e2496 = phi_44537_;
                    if (_e2496 <= 0f) {
                        phi_44704_ = _e2439;
                        continue;
                    }
                    let _e2501 = global_6.member[(_e2444 + 4i)];
                    let _e2503 = bitcast<vec4<f32>>(_e2501).xyz;
                    let _e2507 = global_6.member[(_e2444 + 5i)];
                    let _e2508 = bitcast<vec4<f32>>(_e2507);
                    let _e2513 = global_6.member[(_e2444 + 6i)][0u];
                    let _e2514 = bitcast<i32>(_e2513);
                    let _e2515 = dot(_e2464, _e1444);
                    let _e2516 = dot(_e2468, _e1444);
                    let _e2517 = dot(_e2472, _e1444);
                    let _e2518 = vec3<f32>(_e2515, _e2516, _e2517);
                    let _e2524 = ((_e1452 + (_e1444 * _e2508.x)) + (_e1454 * _e2508.y));
                    let _e2539 = clamp(((((vec3<f32>((dot(_e2464, _e2524) + _e2453.w), (dot(_e2468, _e2524) + _e2458.w), (dot(_e2472, _e2524) + _e2463.w)) + _e2477) / max((_e2477 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2503) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2503 - vec3<f32>(1f, 1f, 1f)));
                    let _e2540 = vec3<i32>(_e2503);
                    let _e2544 = min(vec3<i32>(_e2539), max((_e2540 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2546 = (_e2539 - vec3<f32>(_e2544));
                    let _e2547 = (0.488603f * _e2516);
                    let _e2548 = (0.488603f * _e2517);
                    let _e2549 = (0.488603f * _e2515);
                    let _e2550 = (1.092548f * _e2515);
                    let _e2551 = (_e2550 * _e2516);
                    let _e2553 = ((1.092548f * _e2516) * _e2517);
                    let _e2557 = (0.315392f * (((3f * _e2517) * _e2517) - 1f));
                    let _e2558 = (_e2550 * _e2517);
                    let _e2562 = (0.546274f * ((_e2515 * _e2515) - (_e2516 * _e2516)));
                    let _e2563 = (_e2540 - vec3<i32>(1i, 1i, 1i));
                    let _e2564 = min(_e2544, _e2563);
                    let _e2575 = (_e2514 + ((_e2564.x + (_e2540.x * (_e2564.y + (_e2540.y * _e2564.z)))) * 4i));
                    let _e2576 = (vec3<f32>(1f, 1f, 1f) - _e2546);
                    let _e2583 = ((((((vec3<f32>(_e2564) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2503) * _e2477) * 2f) - _e2477) - _e2476);
                    let _e2589 = (dot((_e2583 * inverseSqrt(max(dot(_e2583, _e2583), 0.0000000001f))), _e2518) + 1f);
                    let _e2592 = (_e2576.x * _e2576.y);
                    let _e2599 = (_e2575 + 3i);
                    let _e2603 = global_6.member[_e2599][1u];
                    let _e2608 = (((_e2592 * _e2576.z) * ((0.25f * (_e2589 * _e2589)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2603).y > 0.5f)));
                    let _e2611 = global_6.member[_e2575];
                    let _e2615 = global_6.member[(_e2575 + 1i)];
                    let _e2619 = global_6.member[(_e2575 + 2i)];
                    let _e2622 = global_6.member[_e2599];
                    let _e2624 = unpack2x16float(_e2611.x);
                    let _e2626 = unpack2x16float(_e2611.y);
                    let _e2628 = unpack2x16float(_e2611.z);
                    let _e2630 = unpack2x16float(_e2611.w);
                    let _e2632 = unpack2x16float(_e2615.x);
                    let _e2634 = unpack2x16float(_e2615.y);
                    let _e2636 = unpack2x16float(_e2615.z);
                    let _e2638 = unpack2x16float(_e2615.w);
                    let _e2640 = unpack2x16float(_e2619.x);
                    let _e2642 = unpack2x16float(_e2619.y);
                    let _e2644 = unpack2x16float(_e2619.z);
                    let _e2646 = unpack2x16float(_e2619.w);
                    let _e2648 = unpack2x16float(_e2622.x);
                    let _e2704 = ((((((((((vec3<f32>(_e2624.x, _e2624.y, _e2626.x) * 0.282095f) + (vec3<f32>(_e2626.y, _e2628.x, _e2628.y) * _e2547)) + (vec3<f32>(_e2630.x, _e2630.y, _e2632.x) * _e2548)) + (vec3<f32>(_e2632.y, _e2634.x, _e2634.y) * _e2549)) + (vec3<f32>(_e2636.x, _e2636.y, _e2638.x) * _e2551)) + (vec3<f32>(_e2638.y, _e2640.x, _e2640.y) * _e2553)) + (vec3<f32>(_e2642.x, _e2642.y, _e2644.x) * _e2557)) + (vec3<f32>(_e2644.y, _e2646.x, _e2646.y) * _e2558)) + (vec3<f32>(_e2648.x, _e2648.y, unpack2x16float(_e2622.y).x) * _e2562)) * _e2608);
                    let _e2710 = min((_e2544 + vec3<i32>(1i, 0i, 0i)), _e2563);
                    let _e2719 = (_e2514 + ((_e2710.x + (_e2540.x * (_e2710.y + (_e2540.y * _e2710.z)))) * 4i));
                    let _e2726 = ((((((vec3<f32>(_e2710) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2503) * _e2477) * 2f) - _e2477) - _e2476);
                    let _e2732 = (dot((_e2726 * inverseSqrt(max(dot(_e2726, _e2726), 0.0000000001f))), _e2518) + 1f);
                    let _e2734 = (_e2546.x * _e2576.y);
                    let _e2740 = (_e2719 + 3i);
                    let _e2744 = global_6.member[_e2740][1u];
                    let _e2749 = (((_e2734 * _e2576.z) * ((0.25f * (_e2732 * _e2732)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2744).y > 0.5f)));
                    let _e2752 = global_6.member[_e2719];
                    let _e2756 = global_6.member[(_e2719 + 1i)];
                    let _e2760 = global_6.member[(_e2719 + 2i)];
                    let _e2763 = global_6.member[_e2740];
                    let _e2765 = unpack2x16float(_e2752.x);
                    let _e2767 = unpack2x16float(_e2752.y);
                    let _e2769 = unpack2x16float(_e2752.z);
                    let _e2771 = unpack2x16float(_e2752.w);
                    let _e2773 = unpack2x16float(_e2756.x);
                    let _e2775 = unpack2x16float(_e2756.y);
                    let _e2777 = unpack2x16float(_e2756.z);
                    let _e2779 = unpack2x16float(_e2756.w);
                    let _e2781 = unpack2x16float(_e2760.x);
                    let _e2783 = unpack2x16float(_e2760.y);
                    let _e2785 = unpack2x16float(_e2760.z);
                    let _e2787 = unpack2x16float(_e2760.w);
                    let _e2789 = unpack2x16float(_e2763.x);
                    let _e2845 = ((((((((((vec3<f32>(_e2765.x, _e2765.y, _e2767.x) * 0.282095f) + (vec3<f32>(_e2767.y, _e2769.x, _e2769.y) * _e2547)) + (vec3<f32>(_e2771.x, _e2771.y, _e2773.x) * _e2548)) + (vec3<f32>(_e2773.y, _e2775.x, _e2775.y) * _e2549)) + (vec3<f32>(_e2777.x, _e2777.y, _e2779.x) * _e2551)) + (vec3<f32>(_e2779.y, _e2781.x, _e2781.y) * _e2553)) + (vec3<f32>(_e2783.x, _e2783.y, _e2785.x) * _e2557)) + (vec3<f32>(_e2785.y, _e2787.x, _e2787.y) * _e2558)) + (vec3<f32>(_e2789.x, _e2789.y, unpack2x16float(_e2763.y).x) * _e2562)) * _e2749);
                    let _e2852 = min((_e2544 + vec3<i32>(0i, 1i, 0i)), _e2563);
                    let _e2861 = (_e2514 + ((_e2852.x + (_e2540.x * (_e2852.y + (_e2540.y * _e2852.z)))) * 4i));
                    let _e2868 = ((((((vec3<f32>(_e2852) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2503) * _e2477) * 2f) - _e2477) - _e2476);
                    let _e2874 = (dot((_e2868 * inverseSqrt(max(dot(_e2868, _e2868), 0.0000000001f))), _e2518) + 1f);
                    let _e2876 = (_e2576.x * _e2546.y);
                    let _e2882 = (_e2861 + 3i);
                    let _e2886 = global_6.member[_e2882][1u];
                    let _e2891 = (((_e2876 * _e2576.z) * ((0.25f * (_e2874 * _e2874)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2886).y > 0.5f)));
                    let _e2894 = global_6.member[_e2861];
                    let _e2898 = global_6.member[(_e2861 + 1i)];
                    let _e2902 = global_6.member[(_e2861 + 2i)];
                    let _e2905 = global_6.member[_e2882];
                    let _e2907 = unpack2x16float(_e2894.x);
                    let _e2909 = unpack2x16float(_e2894.y);
                    let _e2911 = unpack2x16float(_e2894.z);
                    let _e2913 = unpack2x16float(_e2894.w);
                    let _e2915 = unpack2x16float(_e2898.x);
                    let _e2917 = unpack2x16float(_e2898.y);
                    let _e2919 = unpack2x16float(_e2898.z);
                    let _e2921 = unpack2x16float(_e2898.w);
                    let _e2923 = unpack2x16float(_e2902.x);
                    let _e2925 = unpack2x16float(_e2902.y);
                    let _e2927 = unpack2x16float(_e2902.z);
                    let _e2929 = unpack2x16float(_e2902.w);
                    let _e2931 = unpack2x16float(_e2905.x);
                    let _e2987 = ((((((((((vec3<f32>(_e2907.x, _e2907.y, _e2909.x) * 0.282095f) + (vec3<f32>(_e2909.y, _e2911.x, _e2911.y) * _e2547)) + (vec3<f32>(_e2913.x, _e2913.y, _e2915.x) * _e2548)) + (vec3<f32>(_e2915.y, _e2917.x, _e2917.y) * _e2549)) + (vec3<f32>(_e2919.x, _e2919.y, _e2921.x) * _e2551)) + (vec3<f32>(_e2921.y, _e2923.x, _e2923.y) * _e2553)) + (vec3<f32>(_e2925.x, _e2925.y, _e2927.x) * _e2557)) + (vec3<f32>(_e2927.y, _e2929.x, _e2929.y) * _e2558)) + (vec3<f32>(_e2931.x, _e2931.y, unpack2x16float(_e2905.y).x) * _e2562)) * _e2891);
                    let _e2994 = min((_e2544 + vec3<i32>(1i, 1i, 0i)), _e2563);
                    let _e3003 = (_e2514 + ((_e2994.x + (_e2540.x * (_e2994.y + (_e2540.y * _e2994.z)))) * 4i));
                    let _e3010 = ((((((vec3<f32>(_e2994) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2503) * _e2477) * 2f) - _e2477) - _e2476);
                    let _e3016 = (dot((_e3010 * inverseSqrt(max(dot(_e3010, _e3010), 0.0000000001f))), _e2518) + 1f);
                    let _e3017 = (_e2546.x * _e2546.y);
                    let _e3023 = (_e3003 + 3i);
                    let _e3027 = global_6.member[_e3023][1u];
                    let _e3032 = (((_e3017 * _e2576.z) * ((0.25f * (_e3016 * _e3016)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3027).y > 0.5f)));
                    let _e3035 = global_6.member[_e3003];
                    let _e3039 = global_6.member[(_e3003 + 1i)];
                    let _e3043 = global_6.member[(_e3003 + 2i)];
                    let _e3046 = global_6.member[_e3023];
                    let _e3048 = unpack2x16float(_e3035.x);
                    let _e3050 = unpack2x16float(_e3035.y);
                    let _e3052 = unpack2x16float(_e3035.z);
                    let _e3054 = unpack2x16float(_e3035.w);
                    let _e3056 = unpack2x16float(_e3039.x);
                    let _e3058 = unpack2x16float(_e3039.y);
                    let _e3060 = unpack2x16float(_e3039.z);
                    let _e3062 = unpack2x16float(_e3039.w);
                    let _e3064 = unpack2x16float(_e3043.x);
                    let _e3066 = unpack2x16float(_e3043.y);
                    let _e3068 = unpack2x16float(_e3043.z);
                    let _e3070 = unpack2x16float(_e3043.w);
                    let _e3072 = unpack2x16float(_e3046.x);
                    let _e3128 = ((((((((((vec3<f32>(_e3048.x, _e3048.y, _e3050.x) * 0.282095f) + (vec3<f32>(_e3050.y, _e3052.x, _e3052.y) * _e2547)) + (vec3<f32>(_e3054.x, _e3054.y, _e3056.x) * _e2548)) + (vec3<f32>(_e3056.y, _e3058.x, _e3058.y) * _e2549)) + (vec3<f32>(_e3060.x, _e3060.y, _e3062.x) * _e2551)) + (vec3<f32>(_e3062.y, _e3064.x, _e3064.y) * _e2553)) + (vec3<f32>(_e3066.x, _e3066.y, _e3068.x) * _e2557)) + (vec3<f32>(_e3068.y, _e3070.x, _e3070.y) * _e2558)) + (vec3<f32>(_e3072.x, _e3072.y, unpack2x16float(_e3046.y).x) * _e2562)) * _e3032);
                    let _e3135 = min((_e2544 + vec3<i32>(0i, 0i, 1i)), _e2563);
                    let _e3144 = (_e2514 + ((_e3135.x + (_e2540.x * (_e3135.y + (_e2540.y * _e3135.z)))) * 4i));
                    let _e3151 = ((((((vec3<f32>(_e3135) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2503) * _e2477) * 2f) - _e2477) - _e2476);
                    let _e3157 = (dot((_e3151 * inverseSqrt(max(dot(_e3151, _e3151), 0.0000000001f))), _e2518) + 1f);
                    let _e3164 = (_e3144 + 3i);
                    let _e3168 = global_6.member[_e3164][1u];
                    let _e3173 = (((_e2592 * _e2546.z) * ((0.25f * (_e3157 * _e3157)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3168).y > 0.5f)));
                    let _e3176 = global_6.member[_e3144];
                    let _e3180 = global_6.member[(_e3144 + 1i)];
                    let _e3184 = global_6.member[(_e3144 + 2i)];
                    let _e3187 = global_6.member[_e3164];
                    let _e3189 = unpack2x16float(_e3176.x);
                    let _e3191 = unpack2x16float(_e3176.y);
                    let _e3193 = unpack2x16float(_e3176.z);
                    let _e3195 = unpack2x16float(_e3176.w);
                    let _e3197 = unpack2x16float(_e3180.x);
                    let _e3199 = unpack2x16float(_e3180.y);
                    let _e3201 = unpack2x16float(_e3180.z);
                    let _e3203 = unpack2x16float(_e3180.w);
                    let _e3205 = unpack2x16float(_e3184.x);
                    let _e3207 = unpack2x16float(_e3184.y);
                    let _e3209 = unpack2x16float(_e3184.z);
                    let _e3211 = unpack2x16float(_e3184.w);
                    let _e3213 = unpack2x16float(_e3187.x);
                    let _e3269 = ((((((((((vec3<f32>(_e3189.x, _e3189.y, _e3191.x) * 0.282095f) + (vec3<f32>(_e3191.y, _e3193.x, _e3193.y) * _e2547)) + (vec3<f32>(_e3195.x, _e3195.y, _e3197.x) * _e2548)) + (vec3<f32>(_e3197.y, _e3199.x, _e3199.y) * _e2549)) + (vec3<f32>(_e3201.x, _e3201.y, _e3203.x) * _e2551)) + (vec3<f32>(_e3203.y, _e3205.x, _e3205.y) * _e2553)) + (vec3<f32>(_e3207.x, _e3207.y, _e3209.x) * _e2557)) + (vec3<f32>(_e3209.y, _e3211.x, _e3211.y) * _e2558)) + (vec3<f32>(_e3213.x, _e3213.y, unpack2x16float(_e3187.y).x) * _e2562)) * _e3173);
                    let _e3276 = min((_e2544 + vec3<i32>(1i, 0i, 1i)), _e2563);
                    let _e3285 = (_e2514 + ((_e3276.x + (_e2540.x * (_e3276.y + (_e2540.y * _e3276.z)))) * 4i));
                    let _e3292 = ((((((vec3<f32>(_e3276) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2503) * _e2477) * 2f) - _e2477) - _e2476);
                    let _e3298 = (dot((_e3292 * inverseSqrt(max(dot(_e3292, _e3292), 0.0000000001f))), _e2518) + 1f);
                    let _e3304 = (_e3285 + 3i);
                    let _e3308 = global_6.member[_e3304][1u];
                    let _e3313 = (((_e2734 * _e2546.z) * ((0.25f * (_e3298 * _e3298)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3308).y > 0.5f)));
                    let _e3316 = global_6.member[_e3285];
                    let _e3320 = global_6.member[(_e3285 + 1i)];
                    let _e3324 = global_6.member[(_e3285 + 2i)];
                    let _e3327 = global_6.member[_e3304];
                    let _e3329 = unpack2x16float(_e3316.x);
                    let _e3331 = unpack2x16float(_e3316.y);
                    let _e3333 = unpack2x16float(_e3316.z);
                    let _e3335 = unpack2x16float(_e3316.w);
                    let _e3337 = unpack2x16float(_e3320.x);
                    let _e3339 = unpack2x16float(_e3320.y);
                    let _e3341 = unpack2x16float(_e3320.z);
                    let _e3343 = unpack2x16float(_e3320.w);
                    let _e3345 = unpack2x16float(_e3324.x);
                    let _e3347 = unpack2x16float(_e3324.y);
                    let _e3349 = unpack2x16float(_e3324.z);
                    let _e3351 = unpack2x16float(_e3324.w);
                    let _e3353 = unpack2x16float(_e3327.x);
                    let _e3409 = ((((((((((vec3<f32>(_e3329.x, _e3329.y, _e3331.x) * 0.282095f) + (vec3<f32>(_e3331.y, _e3333.x, _e3333.y) * _e2547)) + (vec3<f32>(_e3335.x, _e3335.y, _e3337.x) * _e2548)) + (vec3<f32>(_e3337.y, _e3339.x, _e3339.y) * _e2549)) + (vec3<f32>(_e3341.x, _e3341.y, _e3343.x) * _e2551)) + (vec3<f32>(_e3343.y, _e3345.x, _e3345.y) * _e2553)) + (vec3<f32>(_e3347.x, _e3347.y, _e3349.x) * _e2557)) + (vec3<f32>(_e3349.y, _e3351.x, _e3351.y) * _e2558)) + (vec3<f32>(_e3353.x, _e3353.y, unpack2x16float(_e3327.y).x) * _e2562)) * _e3313);
                    let _e3416 = min((_e2544 + vec3<i32>(0i, 1i, 1i)), _e2563);
                    let _e3425 = (_e2514 + ((_e3416.x + (_e2540.x * (_e3416.y + (_e2540.y * _e3416.z)))) * 4i));
                    let _e3432 = ((((((vec3<f32>(_e3416) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2503) * _e2477) * 2f) - _e2477) - _e2476);
                    let _e3438 = (dot((_e3432 * inverseSqrt(max(dot(_e3432, _e3432), 0.0000000001f))), _e2518) + 1f);
                    let _e3444 = (_e3425 + 3i);
                    let _e3448 = global_6.member[_e3444][1u];
                    let _e3453 = (((_e2876 * _e2546.z) * ((0.25f * (_e3438 * _e3438)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3448).y > 0.5f)));
                    let _e3456 = global_6.member[_e3425];
                    let _e3460 = global_6.member[(_e3425 + 1i)];
                    let _e3464 = global_6.member[(_e3425 + 2i)];
                    let _e3467 = global_6.member[_e3444];
                    let _e3469 = unpack2x16float(_e3456.x);
                    let _e3471 = unpack2x16float(_e3456.y);
                    let _e3473 = unpack2x16float(_e3456.z);
                    let _e3475 = unpack2x16float(_e3456.w);
                    let _e3477 = unpack2x16float(_e3460.x);
                    let _e3479 = unpack2x16float(_e3460.y);
                    let _e3481 = unpack2x16float(_e3460.z);
                    let _e3483 = unpack2x16float(_e3460.w);
                    let _e3485 = unpack2x16float(_e3464.x);
                    let _e3487 = unpack2x16float(_e3464.y);
                    let _e3489 = unpack2x16float(_e3464.z);
                    let _e3491 = unpack2x16float(_e3464.w);
                    let _e3493 = unpack2x16float(_e3467.x);
                    let _e3549 = ((((((((((vec3<f32>(_e3469.x, _e3469.y, _e3471.x) * 0.282095f) + (vec3<f32>(_e3471.y, _e3473.x, _e3473.y) * _e2547)) + (vec3<f32>(_e3475.x, _e3475.y, _e3477.x) * _e2548)) + (vec3<f32>(_e3477.y, _e3479.x, _e3479.y) * _e2549)) + (vec3<f32>(_e3481.x, _e3481.y, _e3483.x) * _e2551)) + (vec3<f32>(_e3483.y, _e3485.x, _e3485.y) * _e2553)) + (vec3<f32>(_e3487.x, _e3487.y, _e3489.x) * _e2557)) + (vec3<f32>(_e3489.y, _e3491.x, _e3491.y) * _e2558)) + (vec3<f32>(_e3493.x, _e3493.y, unpack2x16float(_e3467.y).x) * _e2562)) * _e3453);
                    let _e3556 = min((_e2544 + vec3<i32>(1i, 1i, 1i)), _e2563);
                    let _e3565 = (_e2514 + ((_e3556.x + (_e2540.x * (_e3556.y + (_e2540.y * _e3556.z)))) * 4i));
                    let _e3572 = ((((((vec3<f32>(_e3556) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2503) * _e2477) * 2f) - _e2477) - _e2476);
                    let _e3578 = (dot((_e3572 * inverseSqrt(max(dot(_e3572, _e3572), 0.0000000001f))), _e2518) + 1f);
                    let _e3584 = (_e3565 + 3i);
                    let _e3588 = global_6.member[_e3584][1u];
                    let _e3593 = (((_e3017 * _e2546.z) * ((0.25f * (_e3578 * _e3578)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3588).y > 0.5f)));
                    let _e3596 = global_6.member[_e3565];
                    let _e3600 = global_6.member[(_e3565 + 1i)];
                    let _e3604 = global_6.member[(_e3565 + 2i)];
                    let _e3607 = global_6.member[_e3584];
                    let _e3609 = unpack2x16float(_e3596.x);
                    let _e3611 = unpack2x16float(_e3596.y);
                    let _e3613 = unpack2x16float(_e3596.z);
                    let _e3615 = unpack2x16float(_e3596.w);
                    let _e3617 = unpack2x16float(_e3600.x);
                    let _e3619 = unpack2x16float(_e3600.y);
                    let _e3621 = unpack2x16float(_e3600.z);
                    let _e3623 = unpack2x16float(_e3600.w);
                    let _e3625 = unpack2x16float(_e3604.x);
                    let _e3627 = unpack2x16float(_e3604.y);
                    let _e3629 = unpack2x16float(_e3604.z);
                    let _e3631 = unpack2x16float(_e3604.w);
                    let _e3633 = unpack2x16float(_e3607.x);
                    let _e3689 = ((((((((((vec3<f32>(_e3609.x, _e3609.y, _e3611.x) * 0.282095f) + (vec3<f32>(_e3611.y, _e3613.x, _e3613.y) * _e2547)) + (vec3<f32>(_e3615.x, _e3615.y, _e3617.x) * _e2548)) + (vec3<f32>(_e3617.y, _e3619.x, _e3619.y) * _e2549)) + (vec3<f32>(_e3621.x, _e3621.y, _e3623.x) * _e2551)) + (vec3<f32>(_e3623.y, _e3625.x, _e3625.y) * _e2553)) + (vec3<f32>(_e3627.x, _e3627.y, _e3629.x) * _e2557)) + (vec3<f32>(_e3629.y, _e3631.x, _e3631.y) * _e2558)) + (vec3<f32>(_e3633.x, _e3633.y, unpack2x16float(_e3607.y).x) * _e2562)) * _e3593);
                    let _e3694 = (((((((vec4<f32>(_e2704.x, _e2704.y, _e2704.z, _e2608) + vec4<f32>(_e2845.x, _e2845.y, _e2845.z, _e2749)) + vec4<f32>(_e2987.x, _e2987.y, _e2987.z, _e2891)) + vec4<f32>(_e3128.x, _e3128.y, _e3128.z, _e3032)) + vec4<f32>(_e3269.x, _e3269.y, _e3269.z, _e3173)) + vec4<f32>(_e3409.x, _e3409.y, _e3409.z, _e3313)) + vec4<f32>(_e3549.x, _e3549.y, _e3549.z, _e3453)) + vec4<f32>(_e3689.x, _e3689.y, _e3689.z, _e3593));
                    phi_44705_ = _e2439;
                    if (_e3694.w > 0.00001f) {
                        phi_44705_ = mix(_e2439, ((max(_e3694.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3694.w)) * _e2508.z), vec3(_e2496));
                    }
                    let _e3706 = phi_44705_;
                    phi_44704_ = _e3706;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3708 = phi_44704_;
                    phi_43244_ = _e3708;
                    phi_43243_ = (_e2441 + 1i);
                }
            }
            let _e3711 = local_78;
            phi_43393_ = (_e2428 + ((_e2239 * (_e3711 - _e2422)) * _e2333));
            let _e15323 = local_153;
            phi_43363_ = _e15323;
        }
        let _e3717 = phi_43393_;
        let _e3719 = phi_43363_;
        switch bitcast<i32>(0u) {
            default: {
                let _e3723 = global.member_35[0u];
                if (_e3723 < 0.5f) {
                    phi_43341_ = 1f;
                    phi_43322_ = vec3<f32>(0f, 0f, 0f);
                    phi_43313_ = 1f;
                    phi_43290_ = false;
                    break;
                }
                let _e3725 = i32(_e3723);
                let _e3728 = global.member_35[1u];
                let _e3729 = i32(_e3728);
                let _e3730 = (_e3725 * _e3729);
                let _e3733 = global.member_35[3u];
                let _e3736 = global_3;
                let _e3742 = global.member_35[2u];
                let _e3746 = f32((1i << bitcast<u32>(i32(_e3742))));
                let _e3748 = (vec2<f32>(vec2<i32>(_e3736.xy)) / vec2(_e3746));
                let _e3750 = vec2<i32>(floor(_e3748));
                let _e3752 = (_e3748 - vec2<f32>(_e3750));
                let _e3753 = length(_e1453);
                let _e3756 = fwidth(_e3753);
                phi_43256_ = 0f;
                phi_43253_ = vec3<f32>(0f, 0f, 0f);
                phi_43250_ = 0f;
                phi_43249_ = 0f;
                phi_43248_ = 0i;
                loop {
                    let _e3761 = phi_43256_;
                    let _e3763 = phi_43253_;
                    let _e3765 = phi_43250_;
                    let _e3767 = phi_43249_;
                    let _e3769 = phi_43248_;
                    local_79 = _e3767;
                    local_80 = _e3767;
                    local_81 = _e3765;
                    local_82 = _e3767;
                    local_83 = _e3767;
                    local_84 = _e3767;
                    local_85 = _e3763;
                    local_86 = _e3761;
                    local_87 = _e3767;
                    if (_e3769 < 4i) {
                        let _e3774 = vec2<i32>((_e3769 & 1i), (_e3769 >> bitcast<u32>(1i)));
                        let _e3779 = min((_e3750 + _e3774), vec2<i32>((_e3725 - 1i), (_e3729 - 1i)));
                        let _e3783 = ((_e3779.y * _e3725) + _e3779.x);
                        let _e3786 = global_5.member[_e3783];
                        if (abs((bitcast<f32>((_e3786 & 4294967040u)) - _e3753)) > (((0.01f * _e3753) + 0.01f) + ((1.5f * _e3756) * _e3746))) {
                            phi_44732_ = _e3761;
                            phi_44729_ = _e3763;
                            phi_44720_ = _e3765;
                            phi_44715_ = _e3767;
                            continue;
                        }
                        let _e3794 = mix((vec2<f32>(1f, 1f) - _e3752), _e3752, vec2<f32>(_e3774));
                        let _e3798 = max((_e3794.x * _e3794.y), 0.01f);
                        phi_44734_ = _e3761;
                        phi_44731_ = _e3763;
                        if ((i32((_e3733 + 0.5f)) & 2i) != 0i) {
                            let _e3810 = global_5.member[((2i * _e3730) + _e3783)];
                            let _e3835 = global_5.member[((3i * _e3730) + _e3783)];
                            phi_44734_ = (_e3761 + (_e3798 * bitcast<f32>(_e3835)));
                            phi_44731_ = (_e3763 + ((vec3<f32>(f32((_e3810 & 511u)), f32(((_e3810 >> bitcast<u32>(9i)) & 511u)), f32(((_e3810 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3810 >> bitcast<u32>(27i))) - 24i)))) * _e3798));
                        }
                        let _e3840 = phi_44734_;
                        let _e3842 = phi_44731_;
                        phi_44732_ = _e3840;
                        phi_44729_ = _e3842;
                        phi_44720_ = (_e3765 + (_e3798 * f32((_e3786 & 255u))));
                        phi_44715_ = (_e3767 + _e3798);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3844 = phi_44732_;
                        let _e3846 = phi_44729_;
                        let _e3848 = phi_44720_;
                        let _e3850 = phi_44715_;
                        phi_43256_ = _e3844;
                        phi_43253_ = _e3846;
                        phi_43250_ = _e3848;
                        phi_43249_ = _e3850;
                        phi_43248_ = (_e3769 + 1i);
                    }
                }
                let _e3853 = local_79;
                if (_e3853 < 0.0001f) {
                    phi_43341_ = 1f;
                    phi_43322_ = vec3<f32>(0f, 0f, 0f);
                    phi_43313_ = 1f;
                    phi_43290_ = false;
                    break;
                }
                let _e3856 = local_80;
                let _e3859 = local_81;
                let _e3862 = local_82;
                let _e3864 = local_83;
                let _e3866 = local_84;
                let _e3869 = local_85;
                let _e3872 = local_86;
                let _e3874 = local_87;
                phi_43341_ = (_e3859 / (255f * _e3856));
                phi_43322_ = (_e3869 / vec3<f32>(_e3862, _e3864, _e3866));
                phi_43313_ = (_e3872 / _e3874);
                phi_43290_ = true;
                break;
            }
        }
        let _e3877 = phi_43341_;
        let _e3879 = phi_43322_;
        let _e3881 = phi_43313_;
        let _e3883 = phi_43290_;
        phi_43406_ = _e3717;
        if _e3883 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3887 = global.member_35[3u];
                    let _e3889 = i32((_e3887 + 0.5f));
                    if ((_e3889 & 1i) != 0i) {
                        phi_43373_ = max(vec3(_e3877), (((((((_e2239 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3877) + ((_e2239 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3877) + ((_e2239 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3877));
                    } else {
                        phi_43373_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e3906 = phi_43373_;
                    let _e3907 = (_e3719 * _e3906);
                    if ((_e3889 & 2i) == 0i) {
                        phi_43374_ = _e3907;
                        break;
                    }
                    let _e3914 = global.member_36[1u];
                    phi_43374_ = mix(_e3907, (_e3879 + (_e3907 * _e3881)), vec3(_e3914));
                    break;
                }
            }
            let _e3918 = phi_43374_;
            phi_43406_ = (_e3717 + ((_e2239 * (_e3918 - _e3719)) * _e2333));
        }
        let _e3924 = phi_43406_;
        let _e3927 = global.member_13[3u];
        phi_43405_ = _e3924;
        if (_e3927 > 0.5f) {
            let _e3930 = global.member_11;
            let _e3935 = global.member_11[3u];
            let _e3937 = global_3;
            let _e3938 = _e3937.xy;
            let _e3940 = global.member_12;
            let _e3945 = global.member_13;
            let _e3948 = clamp(floor((_e3938 * _e3940.xy)), vec2<f32>(0f, 0f), (_e3945.xy - vec2<f32>(1f, 1f)));
            let _e3953 = global.member_12[2u];
            let _e3957 = global.member_12[3u];
            let _e3962 = global.member_13[2u];
            let _e3967 = global.member_13[1u];
            let _e3973 = global.member_13[0u];
            let _e3977 = u32(((((clamp(floor(((log2(max((dot(_e3930.xyz, _e1452) + _e3935), 0.000001f)) * _e3953) + _e3957)), 0f, (_e3962 - 1f)) * _e3967) + _e3948.y) * _e3973) + _e3948.x));
            let _e3984 = global_23.member[(_e3977 >> bitcast<u32>(2i))][(_e3977 & 3u)];
            let _e3985 = (_e3984 & 65535u);
            phi_43407_ = _e3924;
            phi_43403_ = _e3985;
            loop {
                let _e3989 = phi_43407_;
                let _e3991 = phi_43403_;
                local_157 = _e3989;
                if (_e3991 < (_e3985 + (_e3984 >> bitcast<u32>(16i)))) {
                    let _e3994 = (_e3991 / 3u);
                    let _e4001 = global_24.member[(_e3994 >> bitcast<u32>(2i))][(_e3994 & 3u)];
                    let _e4007 = ((_e4001 >> bitcast<u32>(((_e3991 - (_e3994 * 3u)) * 10u))) & 1023u);
                    let _e4010 = global_19.member[_e4007];
                    let _e4012 = (_e4010.xyz - _e1452);
                    let _e4013 = dot(_e4012, _e4012);
                    let _e4015 = (_e4013 * _e4010.w);
                    let _e4018 = clamp((1f - (_e4015 * _e4015)), 0f, 1f);
                    let _e4021 = (_e4012 * inverseSqrt(max(_e4013, 0.00000001f)));
                    let _e4024 = global_21.member[_e4007];
                    let _e4027 = global_22.member[_e4007];
                    let _e4035 = clamp(((dot(-(_e4021), _e4027.xyz) * _e4024.w) + _e4027.w), 0f, 1f);
                    let _e4042 = (_e4024.xyz * ((((_e4018 * _e4018) * _e4035) * _e4035) / max(_e4013, 0.0001f)));
                    phi_44494_ = _e4042;
                    if _e1462 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4046 = global.member_21[2u];
                                let _e4047 = u32(_e4046);
                                if (_e4007 < _e4047) {
                                    let _e4051 = global.member_26[_e4007];
                                    let _e4054 = global.member_15[_e4007];
                                    let _e4063 = (_e4051.z * max((_e4054 * vec4<f32>(_e1452.x, _e1452.y, _e1452.z, 1f)).w, 0f));
                                    let _e4066 = global.member_25[0u];
                                    let _e4072 = global.member_25[1u];
                                    let _e4075 = ((_e1452 + (_e1459 * (_e4063 * _e4066))) + (_e4021 * (_e4063 * _e4072)));
                                    let _e4080 = (_e4054 * vec4<f32>(_e4075.x, _e4075.y, _e4075.z, 1f));
                                    if (_e4080.w <= 0f) {
                                        phi_44431_ = 1f;
                                        break;
                                    }
                                    let _e4085 = (_e4080.xyz / vec3(_e4080.w));
                                    let _e4087 = (_e4085.x < 0f);
                                    phi_15016_ = _e4087;
                                    if !(_e4087) {
                                        phi_15016_ = (_e4085.x > 1f);
                                    }
                                    let _e4091 = phi_15016_;
                                    phi_15023_ = _e4091;
                                    if !(_e4091) {
                                        phi_15023_ = (_e4085.y < 0f);
                                    }
                                    let _e4096 = phi_15023_;
                                    phi_15030_ = _e4096;
                                    if !(_e4096) {
                                        phi_15030_ = (_e4085.y > 1f);
                                    }
                                    let _e4101 = phi_15030_;
                                    phi_15037_ = _e4101;
                                    if !(_e4101) {
                                        phi_15037_ = (_e4085.z > 1f);
                                    }
                                    let _e4106 = phi_15037_;
                                    if _e4106 {
                                        phi_44431_ = 1f;
                                        break;
                                    }
                                    let _e4109 = _e4051.xy;
                                    let _e4111 = global.member_23;
                                    let _e4112 = _e4111.zw;
                                    let _e4115 = global.member_25[3u];
                                    let _e4117 = (_e4109 + (_e4085.xy * _e4112));
                                    let _e4119 = global.member_22;
                                    let _e4120 = _e4119.xy;
                                    let _e4121 = (_e4120 * 0.5f);
                                    let _e4122 = (_e4109 + _e4121);
                                    let _e4124 = ((_e4109 + _e4112) - _e4121);
                                    let _e4129 = vec4<f32>(_e4122.x, _e4122.y, _e4124.x, _e4124.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4133 = global.member_25[2u];
                                            let _e4134 = i32(_e4133);
                                            if (_e4134 > 0i) {
                                                let _e4139 = global.member_10[3u];
                                                let _e4147 = (fract((52.982918f * fract(dot((_e3938 + vec2((5.588238f * _e4139))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_44430_ = vec2<f32>(cos(_e4147), sin(_e4147));
                                                phi_44428_ = 0f;
                                                phi_44427_ = 0f;
                                                phi_44426_ = 0i;
                                                loop {
                                                    let _e4154 = phi_44430_;
                                                    let _e4156 = phi_44428_;
                                                    let _e4158 = phi_44427_;
                                                    let _e4160 = phi_44426_;
                                                    local_88 = _e4158;
                                                    local_89 = _e4156;
                                                    if (_e4160 < _e4134) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4164 = ((f32(_e4160) + 0.5f) * (1f / f32(_e4134)));
                                                        let _e4168 = (1f - (0.5f * _e4164));
                                                        let _e4173 = clamp((_e4117 + ((_e4154 * sqrt(_e4164)) * (_e4120 * _e4115))), _e4129.xy, _e4129.zw);
                                                        let _e4178 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4173.x, _e4173.y, _e4085.z).xy, _e4085.z);
                                                        phi_44430_ = vec2<f32>(((_e4154.x * -0.7373688f) - (_e4154.y * 0.6754903f)), ((_e4154.x * 0.6754903f) + (_e4154.y * -0.7373688f)));
                                                        phi_44428_ = (_e4156 + _e4168);
                                                        phi_44427_ = (_e4158 + (_e4168 * _e4178));
                                                        phi_44426_ = (_e4160 + 1i);
                                                    }
                                                }
                                                let _e4193 = local_88;
                                                let _e4195 = local_89;
                                                phi_44429_ = (_e4193 / _e4195);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4200 = global.member_22[2u];
                                                    let _e4201 = i32(_e4200);
                                                    if (_e4201 <= 0i) {
                                                        let _e4205 = clamp(_e4117, _e4129.xy, _e4129.zw);
                                                        let _e4210 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4205.x, _e4205.y, _e4085.z).xy, _e4085.z);
                                                        phi_44425_ = _e4210;
                                                        break;
                                                    }
                                                    let _e4212 = ((_e4117 / _e4120) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4213 = floor(_e4212);
                                                    let _e4214 = (_e4212 - _e4213);
                                                    let _e4216 = (_e4201 == 1i);
                                                    if _e4216 {
                                                        let _e4217 = (_e4214 * 2f);
                                                        local_39[0i] = (vec2<f32>(3f, 3f) - _e4217);
                                                        local_39[1i] = (vec2<f32>(1f, 1f) + _e4217);
                                                        let _e4223 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(2f, 2f) - _e4214) / _e4223) - vec2<f32>(1f, 1f));
                                                        let _e4227 = local_39[1i];
                                                        local_40[1i] = ((_e4214 / _e4227) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4231 = (_e4214 * 3f);
                                                        local_39[0i] = (vec2<f32>(4f, 4f) - _e4231);
                                                        local_39[1i] = vec2<f32>(7f, 7f);
                                                        local_39[2i] = (vec2<f32>(1f, 1f) + _e4231);
                                                        let _e4239 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(3f, 3f) - (_e4214 * 2f)) / _e4239) - vec2<f32>(2f, 2f));
                                                        let _e4244 = local_39[1i];
                                                        local_40[1i] = ((vec2<f32>(3f, 3f) + _e4214) / _e4244);
                                                        let _e4247 = local_39[2i];
                                                        local_40[2i] = ((_e4214 / _e4247) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4252 = select(3i, 2i, _e4216);
                                                    phi_44418_ = 0f;
                                                    phi_44415_ = 0i;
                                                    loop {
                                                        let _e4254 = phi_44418_;
                                                        let _e4256 = phi_44415_;
                                                        local_90 = _e4254;
                                                        if (_e4256 < _e4252) {
                                                            phi_44424_ = _e4254;
                                                            phi_44421_ = 0i;
                                                            loop {
                                                                let _e4259 = phi_44424_;
                                                                let _e4261 = phi_44421_;
                                                                local_155 = _e4259;
                                                                if (_e4261 < _e4252) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4265 = local_40[_e4261][0u];
                                                                    let _e4268 = local_40[_e4256][1u];
                                                                    let _e4274 = clamp((_e4120 * ((_e4213 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4265, _e4268))), _e4129.xy, _e4129.zw);
                                                                    let _e4277 = local_39[_e4261][0u];
                                                                    let _e4280 = local_39[_e4256][1u];
                                                                    let _e4286 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4274.x, _e4274.y, _e4085.z).xy, _e4085.z);
                                                                    phi_44424_ = (_e4259 + ((_e4277 * _e4280) * _e4286));
                                                                    phi_44421_ = (_e4261 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15367 = local_155;
                                                            phi_44418_ = _e15367;
                                                            phi_44415_ = (_e4256 + 1i);
                                                        }
                                                    }
                                                    let _e4292 = local_90;
                                                    phi_44425_ = (_e4292 * select(0.0069444445f, 0.0625f, _e4216));
                                                    break;
                                                }
                                            }
                                            let _e4295 = phi_44425_;
                                            phi_44429_ = _e4295;
                                            break;
                                        }
                                    }
                                    let _e4297 = phi_44429_;
                                    phi_44431_ = _e4297;
                                    break;
                                }
                                let _e4298 = (_e4007 - _e4047);
                                let _e4301 = global.member_21[3u];
                                if (_e4298 >= u32(_e4301)) {
                                    phi_44431_ = 1f;
                                    break;
                                }
                                let _e4306 = global.member_27[_e4298];
                                let _e4309 = global.member_28[_e4298];
                                let _e4311 = _e4306.xyz;
                                let _e4314 = (_e4306.w * length((_e1452 - _e4311)));
                                let _e4317 = global.member_25[0u];
                                let _e4323 = global.member_25[1u];
                                let _e4327 = (((_e1452 + (_e1459 * (_e4314 * _e4317))) + (_e4021 * (_e4314 * _e4323))) - _e4311);
                                let _e4328 = abs(_e4327);
                                let _e4331 = (_e4328.x >= _e4328.y);
                                phi_15109_ = _e4331;
                                if _e4331 {
                                    phi_15109_ = (_e4328.x >= _e4328.z);
                                }
                                let _e4335 = phi_15109_;
                                if _e4335 {
                                    phi_44397_ = select(1i, 0i, (_e4327.x > 0f));
                                    phi_44395_ = _e4328.x;
                                } else {
                                    let _e4340 = (_e4328.y >= _e4328.z);
                                    if _e4340 {
                                        phi_44398_ = select(3i, 2i, (_e4327.y > 0f));
                                    } else {
                                        phi_44398_ = select(5i, 4i, (_e4327.z > 0f));
                                    }
                                    let _e4348 = phi_44398_;
                                    phi_44397_ = _e4348;
                                    phi_44395_ = select(_e4328.z, _e4328.y, _e4340);
                                }
                                let _e4351 = phi_44397_;
                                let _e4353 = phi_44395_;
                                if (_e4353 <= 0f) {
                                    phi_44431_ = 1f;
                                    break;
                                }
                                local_41 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4356 = local_41[_e4351];
                                local_42 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4359 = local_42[_e4351];
                                let _e4364 = global.member_24[2u];
                                let _e4367 = (vec2<f32>(dot(_e4327, _e4356), dot(_e4327, _e4359)) / vec2((_e4353 * _e4364)));
                                let _e4371 = (_e4309.z + (_e4309.w / _e4353));
                                if (_e4371 > 1f) {
                                    phi_44431_ = 1f;
                                    break;
                                }
                                let _e4386 = global.member_24;
                                let _e4387 = _e4386.xy;
                                let _e4389 = (_e4309.xy + (vec2<f32>(f32((_e4351 - (i32(floor((f32(_e4351) / f32(3i)))) * 3i))), f32((_e4351 / 3i))) * _e4387));
                                let _e4399 = global.member_25[3u];
                                let _e4401 = (_e4389 + (vec2<f32>((0.5f + (0.5f * _e4367.x)), (0.5f - (0.5f * _e4367.y))) * _e4387));
                                let _e4403 = global.member_22;
                                let _e4404 = _e4403.xy;
                                let _e4405 = (_e4404 * 0.5f);
                                let _e4406 = (_e4389 + _e4405);
                                let _e4408 = ((_e4389 + _e4387) - _e4405);
                                let _e4413 = vec4<f32>(_e4406.x, _e4406.y, _e4408.x, _e4408.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4417 = global.member_25[2u];
                                        let _e4418 = i32(_e4417);
                                        if (_e4418 > 0i) {
                                            let _e4423 = global.member_10[3u];
                                            let _e4431 = (fract((52.982918f * fract(dot((_e3938 + vec2((5.588238f * _e4423))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_44414_ = vec2<f32>(cos(_e4431), sin(_e4431));
                                            phi_44412_ = 0f;
                                            phi_44411_ = 0f;
                                            phi_44410_ = 0i;
                                            loop {
                                                let _e4438 = phi_44414_;
                                                let _e4440 = phi_44412_;
                                                let _e4442 = phi_44411_;
                                                let _e4444 = phi_44410_;
                                                local_91 = _e4442;
                                                local_92 = _e4440;
                                                if (_e4444 < _e4418) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4448 = ((f32(_e4444) + 0.5f) * (1f / f32(_e4418)));
                                                    let _e4452 = (1f - (0.5f * _e4448));
                                                    let _e4457 = clamp((_e4401 + ((_e4438 * sqrt(_e4448)) * (_e4404 * _e4399))), _e4413.xy, _e4413.zw);
                                                    let _e4462 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4457.x, _e4457.y, _e4371).xy, _e4371);
                                                    phi_44414_ = vec2<f32>(((_e4438.x * -0.7373688f) - (_e4438.y * 0.6754903f)), ((_e4438.x * 0.6754903f) + (_e4438.y * -0.7373688f)));
                                                    phi_44412_ = (_e4440 + _e4452);
                                                    phi_44411_ = (_e4442 + (_e4452 * _e4462));
                                                    phi_44410_ = (_e4444 + 1i);
                                                }
                                            }
                                            let _e4477 = local_91;
                                            let _e4479 = local_92;
                                            phi_44413_ = (_e4477 / _e4479);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4484 = global.member_22[2u];
                                                let _e4485 = i32(_e4484);
                                                if (_e4485 <= 0i) {
                                                    let _e4489 = clamp(_e4401, _e4413.xy, _e4413.zw);
                                                    let _e4494 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4489.x, _e4489.y, _e4371).xy, _e4371);
                                                    phi_44409_ = _e4494;
                                                    break;
                                                }
                                                let _e4496 = ((_e4401 / _e4404) + vec2<f32>(0.5f, 0.5f));
                                                let _e4497 = floor(_e4496);
                                                let _e4498 = (_e4496 - _e4497);
                                                let _e4500 = (_e4485 == 1i);
                                                if _e4500 {
                                                    let _e4501 = (_e4498 * 2f);
                                                    local_37[0i] = (vec2<f32>(3f, 3f) - _e4501);
                                                    local_37[1i] = (vec2<f32>(1f, 1f) + _e4501);
                                                    let _e4507 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(2f, 2f) - _e4498) / _e4507) - vec2<f32>(1f, 1f));
                                                    let _e4511 = local_37[1i];
                                                    local_38[1i] = ((_e4498 / _e4511) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4515 = (_e4498 * 3f);
                                                    local_37[0i] = (vec2<f32>(4f, 4f) - _e4515);
                                                    local_37[1i] = vec2<f32>(7f, 7f);
                                                    local_37[2i] = (vec2<f32>(1f, 1f) + _e4515);
                                                    let _e4523 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(3f, 3f) - (_e4498 * 2f)) / _e4523) - vec2<f32>(2f, 2f));
                                                    let _e4528 = local_37[1i];
                                                    local_38[1i] = ((vec2<f32>(3f, 3f) + _e4498) / _e4528);
                                                    let _e4531 = local_37[2i];
                                                    local_38[2i] = ((_e4498 / _e4531) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4536 = select(3i, 2i, _e4500);
                                                phi_44402_ = 0f;
                                                phi_44399_ = 0i;
                                                loop {
                                                    let _e4538 = phi_44402_;
                                                    let _e4540 = phi_44399_;
                                                    local_93 = _e4538;
                                                    if (_e4540 < _e4536) {
                                                        phi_44408_ = _e4538;
                                                        phi_44405_ = 0i;
                                                        loop {
                                                            let _e4543 = phi_44408_;
                                                            let _e4545 = phi_44405_;
                                                            local_156 = _e4543;
                                                            if (_e4545 < _e4536) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4549 = local_38[_e4545][0u];
                                                                let _e4552 = local_38[_e4540][1u];
                                                                let _e4558 = clamp((_e4404 * ((_e4497 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4549, _e4552))), _e4413.xy, _e4413.zw);
                                                                let _e4561 = local_37[_e4545][0u];
                                                                let _e4564 = local_37[_e4540][1u];
                                                                let _e4570 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4558.x, _e4558.y, _e4371).xy, _e4371);
                                                                phi_44408_ = (_e4543 + ((_e4561 * _e4564) * _e4570));
                                                                phi_44405_ = (_e4545 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e15386 = local_156;
                                                        phi_44402_ = _e15386;
                                                        phi_44399_ = (_e4540 + 1i);
                                                    }
                                                }
                                                let _e4576 = local_93;
                                                phi_44409_ = (_e4576 * select(0.0069444445f, 0.0625f, _e4500));
                                                break;
                                            }
                                        }
                                        let _e4579 = phi_44409_;
                                        phi_44413_ = _e4579;
                                        break;
                                    }
                                }
                                let _e4581 = phi_44413_;
                                phi_44431_ = _e4581;
                                break;
                            }
                        }
                        let _e4583 = phi_44431_;
                        phi_44494_ = (_e4042 * _e4583);
                    }
                    let _e4586 = phi_44494_;
                    let _e4587 = dot(_e1444, _e4021);
                    local_154 = (_e3989 + (((_e2239 * max(_e4587, 0f)) * _e4586) + (_e4586 * ((pow(max(dot(_e1444, normalize((_e4021 + _e1454))), 0f), _e2342) * _e2346) * step(0f, _e4587)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e15353 = local_154;
                    phi_43407_ = _e15353;
                    phi_43403_ = (_e3991 + bitcast<u32>(1i));
                }
            }
            let _e15397 = local_157;
            phi_43405_ = _e15397;
        }
        let _e4605 = phi_43405_;
        phi_44050_ = vec3<f32>(0f, 0f, 0f);
        phi_43404_ = _e4605;
    } else {
        if _e473 {
            phi_41901_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e623.x > 0f) {
                let _e4610 = textureSampleGrad(global_33, global_8, _e621, _e619.xy, _e619.zw);
                phi_41901_ = (_e4610 * _e623.x);
            }
            let _e4613 = phi_41901_;
            phi_41915_ = _e4613;
            if (_e623.y > 0f) {
                let _e4618 = textureSampleGrad(global_33, global_8, _e617, _e615.xy, _e615.zw);
                phi_41915_ = (_e4613 + (_e4618 * _e623.y));
            }
            let _e4622 = phi_41915_;
            phi_41916_ = _e4622;
            if (_e623.z > 0f) {
                let _e4627 = textureSampleGrad(global_33, global_8, _e613, _e611.xy, _e611.zw);
                phi_41916_ = (_e4622 + (_e4627 * _e623.z));
            }
            let _e4631 = phi_41916_;
            phi_41917_ = _e4631;
        } else {
            let _e4632 = textureSample(global_33, global_8, _e469);
            phi_41917_ = _e4632;
        }
        let _e4634 = phi_41917_;
        let _e4637 = global_11.member_4[0u];
        let _e4641 = global_34[1u];
        let _e4643 = clamp(((_e4637 * _e4634.z) * _e4641), 0f, 1f);
        let _e4646 = global_11.member_4[1u];
        let _e4650 = global_34[0u];
        let _e4652 = clamp(((_e4646 * _e4634.y) * _e4650), 0.045f, 1f);
        phi_42134_ = _e4643;
        phi_42133_ = _e4652;
        if (_e1070 > 0f) {
            phi_42134_ = mix(_e4643, _e1068.y, _e1070);
            phi_42133_ = mix(_e4652, max(_e1068.x, 0.045f), _e1070);
        }
        let _e4660 = phi_42134_;
        let _e4662 = phi_42133_;
        let _e4665 = global_25.member_1[2u];
        if (_e4665 > 0.5f) {
            let _e4668 = ((_e455 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e4669 = length(_e4668);
            let _e4672 = global_25.member_4[3u];
            let _e4675 = global_25.member_5[3u];
            let _e4676 = (_e4669 > 1f);
            if _e4676 {
                phi_42899_ = (_e4668 / vec2(_e4669));
            } else {
                phi_42899_ = _e4668;
            }
            let _e4680 = phi_42899_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e4684 = asin(min(length(_e4680), 1f));
                    let _e4686 = asin(clamp(_e4672, 0.05f, 0.95f));
                    let _e4688 = min((_e4684 / _e4686), 1f);
                    let _e4690 = (1f - (_e4688 * _e4688));
                    let _e4696 = atan2(_e4680.y, (_e4680.x + 0.000000001f));
                    let _e4697 = sin(_e4684);
                    let _e4698 = cos(_e4696);
                    let _e4700 = sin(_e4696);
                    let _e4702 = cos(_e4684);
                    let _e4703 = vec3<f32>((_e4697 * _e4698), (_e4697 * _e4700), _e4702);
                    let _e4704 = (1f + ((0.08f * _e4690) * _e4690));
                    let _e4705 = (_e4703 * _e4704);
                    local_94 = _e4705;
                    local_95 = _e4705;
                    local_96 = _e4705;
                    local_97 = _e4705;
                    if (_e4684 >= _e4686) {
                        phi_42900_ = _e4703;
                        break;
                    }
                    phi_42900_ = normalize((_e4703 + ((vec3<f32>((_e4702 * _e4698), (_e4702 * _e4700), -(_e4697)) * (((0.32f * _e4688) * _e4690) / _e4686)) / vec3(_e4704))));
                    break;
                }
            }
            let _e4720 = phi_42900_;
            phi_42901_ = _e4720;
            if _e4676 {
                phi_42901_ = vec3<f32>(_e4720.x, _e4720.y, -(_e4720.z));
            }
            let _e4727 = phi_42901_;
            let _e4728 = global_13;
            let _e4729 = _e4728.xyz;
            if (dot(_e4729, _e4729) < 0.000000000001f) {
                let _e4734 = normalize((cross(_e1459, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_42906_ = _e1459;
                phi_42905_ = _e4734;
                phi_42904_ = cross(_e4734, _e1459);
            } else {
                let _e4736 = normalize(_e4729);
                let _e4739 = (_e1459 - (_e4736 * _e4727.x));
                let _e4740 = length(_e4739);
                let _e4741 = _e4727.yz;
                let _e4745 = (_e4741 / vec2(max(length(_e4741), 0.000001f)));
                if (_e4740 > 0.000001f) {
                    phi_42902_ = (_e4739 / vec3(_e4740));
                } else {
                    phi_42902_ = _e1459;
                }
                let _e4750 = phi_42902_;
                let _e4751 = cross(_e4736, _e4750);
                phi_42906_ = ((_e4750 * _e4745.y) + (_e4751 * _e4745.x));
                phi_42905_ = ((_e4750 * _e4745.x) - (_e4751 * _e4745.y));
                phi_42904_ = _e4736;
            }
            let _e4761 = phi_42906_;
            let _e4763 = phi_42905_;
            let _e4765 = phi_42904_;
            let _e4772 = global_25.member_6[2u];
            let _e4773 = (1.08f - _e4772);
            let _e4774 = (_e4669 < 1f);
            phi_16221_ = _e4774;
            if _e4774 {
                let _e4776 = local_94;
                phi_16221_ = (_e4776.z > _e4773);
            }
            let _e4780 = phi_16221_;
            if _e4780 {
                let _e4782 = refract(-(vec3<f32>(dot(_e1454, _e4765), dot(_e1454, _e4763), dot(_e1454, _e4761))), _e4727, 0.74850297f);
                phi_42910_ = _e4668;
                if (_e4782.z < -0.001f) {
                    let _e4786 = local_95;
                    let _e4792 = local_97;
                    phi_42910_ = (_e4786.xy + (_e4782.xy * ((_e4773 - _e4792.z) / _e4782.z)));
                }
                let _e4799 = phi_42910_;
                let _e4802 = length(_e4799);
                let _e4803 = smoothstep((_e4672 - 0.035f), (_e4672 + 0.015f), _e4802);
                let _e4805 = global_25.member_4;
                let _e4806 = _e4805.xyz;
                let _e4807 = (_e4802 / _e4672);
                let _e4811 = atan2(_e4799.y, (_e4799.x + 0.000000001f));
                let _e4814 = vec2<f32>(cos(_e4811), sin(_e4811));
                let _e4815 = (_e4814 * 26f);
                let _e4819 = vec3<f32>(_e4815.x, _e4815.y, (_e4807 * 2.2f));
                let _e4820 = floor(_e4819);
                let _e4821 = (_e4819 - _e4820);
                let _e4825 = ((_e4821 * _e4821) * (vec3<f32>(3f, 3f, 3f) - (_e4821 * 2f)));
                let _e4827 = bitcast<vec3<u32>>(vec3<i32>(_e4820));
                let _e4836 = ((((_e4827.x * 1597334677u) ^ (_e4827.y * 3812015801u)) ^ (_e4827.z * 2798796415u)) * 1597334677u);
                let _e4845 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(1f, 0f, 0f))));
                let _e4854 = ((((_e4845.x * 1597334677u) ^ (_e4845.y * 3812015801u)) ^ (_e4845.z * 2798796415u)) * 1597334677u);
                let _e4865 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(0f, 1f, 0f))));
                let _e4874 = ((((_e4865.x * 1597334677u) ^ (_e4865.y * 3812015801u)) ^ (_e4865.z * 2798796415u)) * 1597334677u);
                let _e4883 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(1f, 1f, 0f))));
                let _e4892 = ((((_e4883.x * 1597334677u) ^ (_e4883.y * 3812015801u)) ^ (_e4883.z * 2798796415u)) * 1597334677u);
                let _e4904 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(0f, 0f, 1f))));
                let _e4913 = ((((_e4904.x * 1597334677u) ^ (_e4904.y * 3812015801u)) ^ (_e4904.z * 2798796415u)) * 1597334677u);
                let _e4922 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(1f, 0f, 1f))));
                let _e4931 = ((((_e4922.x * 1597334677u) ^ (_e4922.y * 3812015801u)) ^ (_e4922.z * 2798796415u)) * 1597334677u);
                let _e4941 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(0f, 1f, 1f))));
                let _e4950 = ((((_e4941.x * 1597334677u) ^ (_e4941.y * 3812015801u)) ^ (_e4941.z * 2798796415u)) * 1597334677u);
                let _e4959 = bitcast<vec3<u32>>(vec3<i32>((_e4820 + vec3<f32>(1f, 1f, 1f))));
                let _e4968 = ((((_e4959.x * 1597334677u) ^ (_e4959.y * 3812015801u)) ^ (_e4959.z * 2798796415u)) * 1597334677u);
                let _e4980 = (_e4814 * 61f);
                let _e4985 = vec3<f32>(_e4980.x, _e4980.y, ((_e4807 * 4f) + 7f));
                let _e4986 = floor(_e4985);
                let _e4987 = (_e4985 - _e4986);
                let _e4991 = ((_e4987 * _e4987) * (vec3<f32>(3f, 3f, 3f) - (_e4987 * 2f)));
                let _e4993 = bitcast<vec3<u32>>(vec3<i32>(_e4986));
                let _e5002 = ((((_e4993.x * 1597334677u) ^ (_e4993.y * 3812015801u)) ^ (_e4993.z * 2798796415u)) * 1597334677u);
                let _e5011 = bitcast<vec3<u32>>(vec3<i32>((_e4986 + vec3<f32>(1f, 0f, 0f))));
                let _e5020 = ((((_e5011.x * 1597334677u) ^ (_e5011.y * 3812015801u)) ^ (_e5011.z * 2798796415u)) * 1597334677u);
                let _e5031 = bitcast<vec3<u32>>(vec3<i32>((_e4986 + vec3<f32>(0f, 1f, 0f))));
                let _e5040 = ((((_e5031.x * 1597334677u) ^ (_e5031.y * 3812015801u)) ^ (_e5031.z * 2798796415u)) * 1597334677u);
                let _e5049 = bitcast<vec3<u32>>(vec3<i32>((_e4986 + vec3<f32>(1f, 1f, 0f))));
                let _e5058 = ((((_e5049.x * 1597334677u) ^ (_e5049.y * 3812015801u)) ^ (_e5049.z * 2798796415u)) * 1597334677u);
                let _e5070 = bitcast<vec3<u32>>(vec3<i32>((_e4986 + vec3<f32>(0f, 0f, 1f))));
                let _e5079 = ((((_e5070.x * 1597334677u) ^ (_e5070.y * 3812015801u)) ^ (_e5070.z * 2798796415u)) * 1597334677u);
                let _e5088 = bitcast<vec3<u32>>(vec3<i32>((_e4986 + vec3<f32>(1f, 0f, 1f))));
                let _e5097 = ((((_e5088.x * 1597334677u) ^ (_e5088.y * 3812015801u)) ^ (_e5088.z * 2798796415u)) * 1597334677u);
                let _e5107 = bitcast<vec3<u32>>(vec3<i32>((_e4986 + vec3<f32>(0f, 1f, 1f))));
                let _e5116 = ((((_e5107.x * 1597334677u) ^ (_e5107.y * 3812015801u)) ^ (_e5107.z * 2798796415u)) * 1597334677u);
                let _e5125 = bitcast<vec3<u32>>(vec3<i32>((_e4986 + vec3<f32>(1f, 1f, 1f))));
                let _e5134 = ((((_e5125.x * 1597334677u) ^ (_e5125.y * 3812015801u)) ^ (_e5125.z * 2798796415u)) * 1597334677u);
                let _e5147 = (_e4814 * 9f);
                let _e5152 = vec3<f32>(_e5147.x, _e5147.y, ((_e4807 * 7f) + 3f));
                let _e5153 = floor(_e5152);
                let _e5154 = (_e5152 - _e5153);
                let _e5158 = ((_e5154 * _e5154) * (vec3<f32>(3f, 3f, 3f) - (_e5154 * 2f)));
                let _e5160 = bitcast<vec3<u32>>(vec3<i32>(_e5153));
                let _e5169 = ((((_e5160.x * 1597334677u) ^ (_e5160.y * 3812015801u)) ^ (_e5160.z * 2798796415u)) * 1597334677u);
                let _e5178 = bitcast<vec3<u32>>(vec3<i32>((_e5153 + vec3<f32>(1f, 0f, 0f))));
                let _e5187 = ((((_e5178.x * 1597334677u) ^ (_e5178.y * 3812015801u)) ^ (_e5178.z * 2798796415u)) * 1597334677u);
                let _e5198 = bitcast<vec3<u32>>(vec3<i32>((_e5153 + vec3<f32>(0f, 1f, 0f))));
                let _e5207 = ((((_e5198.x * 1597334677u) ^ (_e5198.y * 3812015801u)) ^ (_e5198.z * 2798796415u)) * 1597334677u);
                let _e5216 = bitcast<vec3<u32>>(vec3<i32>((_e5153 + vec3<f32>(1f, 1f, 0f))));
                let _e5225 = ((((_e5216.x * 1597334677u) ^ (_e5216.y * 3812015801u)) ^ (_e5216.z * 2798796415u)) * 1597334677u);
                let _e5237 = bitcast<vec3<u32>>(vec3<i32>((_e5153 + vec3<f32>(0f, 0f, 1f))));
                let _e5246 = ((((_e5237.x * 1597334677u) ^ (_e5237.y * 3812015801u)) ^ (_e5237.z * 2798796415u)) * 1597334677u);
                let _e5255 = bitcast<vec3<u32>>(vec3<i32>((_e5153 + vec3<f32>(1f, 0f, 1f))));
                let _e5264 = ((((_e5255.x * 1597334677u) ^ (_e5255.y * 3812015801u)) ^ (_e5255.z * 2798796415u)) * 1597334677u);
                let _e5274 = bitcast<vec3<u32>>(vec3<i32>((_e5153 + vec3<f32>(0f, 1f, 1f))));
                let _e5283 = ((((_e5274.x * 1597334677u) ^ (_e5274.y * 3812015801u)) ^ (_e5274.z * 2798796415u)) * 1597334677u);
                let _e5292 = bitcast<vec3<u32>>(vec3<i32>((_e5153 + vec3<f32>(1f, 1f, 1f))));
                let _e5301 = ((((_e5292.x * 1597334677u) ^ (_e5292.y * 3812015801u)) ^ (_e5292.z * 2798796415u)) * 1597334677u);
                let _e5331 = global_25.member_6[0u];
                let _e5343 = global_25.member_5;
                let _e5351 = (_e4668 / vec2(max(_e4669, 0.0001f)));
                let _e5352 = (_e5351 * 6f);
                let _e5357 = vec3<f32>(_e5352.x, _e5352.y, ((_e4669 * 2.2f) + 1.7f));
                let _e5358 = floor(_e5357);
                let _e5359 = (_e5357 - _e5358);
                let _e5363 = ((_e5359 * _e5359) * (vec3<f32>(3f, 3f, 3f) - (_e5359 * 2f)));
                let _e5365 = bitcast<vec3<u32>>(vec3<i32>(_e5358));
                let _e5374 = ((((_e5365.x * 1597334677u) ^ (_e5365.y * 3812015801u)) ^ (_e5365.z * 2798796415u)) * 1597334677u);
                let _e5383 = bitcast<vec3<u32>>(vec3<i32>((_e5358 + vec3<f32>(1f, 0f, 0f))));
                let _e5392 = ((((_e5383.x * 1597334677u) ^ (_e5383.y * 3812015801u)) ^ (_e5383.z * 2798796415u)) * 1597334677u);
                let _e5403 = bitcast<vec3<u32>>(vec3<i32>((_e5358 + vec3<f32>(0f, 1f, 0f))));
                let _e5412 = ((((_e5403.x * 1597334677u) ^ (_e5403.y * 3812015801u)) ^ (_e5403.z * 2798796415u)) * 1597334677u);
                let _e5421 = bitcast<vec3<u32>>(vec3<i32>((_e5358 + vec3<f32>(1f, 1f, 0f))));
                let _e5430 = ((((_e5421.x * 1597334677u) ^ (_e5421.y * 3812015801u)) ^ (_e5421.z * 2798796415u)) * 1597334677u);
                let _e5442 = bitcast<vec3<u32>>(vec3<i32>((_e5358 + vec3<f32>(0f, 0f, 1f))));
                let _e5451 = ((((_e5442.x * 1597334677u) ^ (_e5442.y * 3812015801u)) ^ (_e5442.z * 2798796415u)) * 1597334677u);
                let _e5460 = bitcast<vec3<u32>>(vec3<i32>((_e5358 + vec3<f32>(1f, 0f, 1f))));
                let _e5469 = ((((_e5460.x * 1597334677u) ^ (_e5460.y * 3812015801u)) ^ (_e5460.z * 2798796415u)) * 1597334677u);
                let _e5479 = bitcast<vec3<u32>>(vec3<i32>((_e5358 + vec3<f32>(0f, 1f, 1f))));
                let _e5488 = ((((_e5479.x * 1597334677u) ^ (_e5479.y * 3812015801u)) ^ (_e5479.z * 2798796415u)) * 1597334677u);
                let _e5497 = bitcast<vec3<u32>>(vec3<i32>((_e5358 + vec3<f32>(1f, 1f, 1f))));
                let _e5506 = ((((_e5497.x * 1597334677u) ^ (_e5497.y * 3812015801u)) ^ (_e5497.z * 2798796415u)) * 1597334677u);
                let _e5517 = (_e5351 * 15f);
                let _e5522 = vec3<f32>(_e5517.x, _e5517.y, ((_e4669 * 5f) + 9.3f));
                let _e5523 = floor(_e5522);
                let _e5524 = (_e5522 - _e5523);
                let _e5528 = ((_e5524 * _e5524) * (vec3<f32>(3f, 3f, 3f) - (_e5524 * 2f)));
                let _e5530 = bitcast<vec3<u32>>(vec3<i32>(_e5523));
                let _e5539 = ((((_e5530.x * 1597334677u) ^ (_e5530.y * 3812015801u)) ^ (_e5530.z * 2798796415u)) * 1597334677u);
                let _e5548 = bitcast<vec3<u32>>(vec3<i32>((_e5523 + vec3<f32>(1f, 0f, 0f))));
                let _e5557 = ((((_e5548.x * 1597334677u) ^ (_e5548.y * 3812015801u)) ^ (_e5548.z * 2798796415u)) * 1597334677u);
                let _e5568 = bitcast<vec3<u32>>(vec3<i32>((_e5523 + vec3<f32>(0f, 1f, 0f))));
                let _e5577 = ((((_e5568.x * 1597334677u) ^ (_e5568.y * 3812015801u)) ^ (_e5568.z * 2798796415u)) * 1597334677u);
                let _e5586 = bitcast<vec3<u32>>(vec3<i32>((_e5523 + vec3<f32>(1f, 1f, 0f))));
                let _e5595 = ((((_e5586.x * 1597334677u) ^ (_e5586.y * 3812015801u)) ^ (_e5586.z * 2798796415u)) * 1597334677u);
                let _e5607 = bitcast<vec3<u32>>(vec3<i32>((_e5523 + vec3<f32>(0f, 0f, 1f))));
                let _e5616 = ((((_e5607.x * 1597334677u) ^ (_e5607.y * 3812015801u)) ^ (_e5607.z * 2798796415u)) * 1597334677u);
                let _e5625 = bitcast<vec3<u32>>(vec3<i32>((_e5523 + vec3<f32>(1f, 0f, 1f))));
                let _e5634 = ((((_e5625.x * 1597334677u) ^ (_e5625.y * 3812015801u)) ^ (_e5625.z * 2798796415u)) * 1597334677u);
                let _e5644 = bitcast<vec3<u32>>(vec3<i32>((_e5523 + vec3<f32>(0f, 1f, 1f))));
                let _e5653 = ((((_e5644.x * 1597334677u) ^ (_e5644.y * 3812015801u)) ^ (_e5644.z * 2798796415u)) * 1597334677u);
                let _e5662 = bitcast<vec3<u32>>(vec3<i32>((_e5523 + vec3<f32>(1f, 1f, 1f))));
                let _e5671 = ((((_e5662.x * 1597334677u) ^ (_e5662.y * 3812015801u)) ^ (_e5662.z * 2798796415u)) * 1597334677u);
                let _e5701 = global_25.member_6[1u];
                phi_42917_ = _e4803;
                phi_42915_ = (1f - _e4803);
                phi_42911_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e4806 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e4836 ^ (_e4836 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4854 ^ (_e4854 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4825.x), mix((f32(((_e4874 ^ (_e4874 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4892 ^ (_e4892 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4825.x), _e4825.y), mix(mix((f32(((_e4913 ^ (_e4913 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4931 ^ (_e4931 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4825.x), mix((f32(((_e4950 ^ (_e4950 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4968 ^ (_e4968 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4825.x), _e4825.y), _e4825.z) * 0.65f) + (mix(mix(mix((f32(((_e5002 ^ (_e5002 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5020 ^ (_e5020 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4991.x), mix((f32(((_e5040 ^ (_e5040 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5058 ^ (_e5058 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4991.x), _e4991.y), mix(mix((f32(((_e5079 ^ (_e5079 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5097 ^ (_e5097 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4991.x), mix((f32(((_e5116 ^ (_e5116 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5134 ^ (_e5134 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4991.x), _e4991.y), _e4991.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e5169 ^ (_e5169 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5187 ^ (_e5187 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5158.x), mix((f32(((_e5207 ^ (_e5207 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5225 ^ (_e5225 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5158.x), _e5158.y), mix(mix((f32(((_e5246 ^ (_e5246 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5264 ^ (_e5264 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5158.x), mix((f32(((_e5283 ^ (_e5283 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5301 ^ (_e5301 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5158.x), _e5158.y), _e5158.z)))), ((_e4806 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e4807 - (_e4675 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e5331 * 0.85f) * smoothstep(0.72f, 1f, _e4807)))), vec3(smoothstep((_e4675 - 0.025f), (_e4675 + 0.025f), _e4807))), (mix((_e5343.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4669)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5374 ^ (_e5374 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5392 ^ (_e5392 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5363.x), mix((f32(((_e5412 ^ (_e5412 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5430 ^ (_e5430 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5363.x), _e5363.y), mix(mix((f32(((_e5451 ^ (_e5451 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5469 ^ (_e5469 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5363.x), mix((f32(((_e5488 ^ (_e5488 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5506 ^ (_e5506 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5363.x), _e5363.y), _e5363.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5539 ^ (_e5539 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5557 ^ (_e5557 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5528.x), mix((f32(((_e5577 ^ (_e5577 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5595 ^ (_e5595 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5528.x), _e5528.y), mix(mix((f32(((_e5616 ^ (_e5616 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5634 ^ (_e5634 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5528.x), mix((f32(((_e5653 ^ (_e5653 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5671 ^ (_e5671 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5528.x), _e5528.y), _e5528.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4669))) * smoothstep((_e4672 + 0.08f), 0.95f, _e4669)) * _e5701) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e5331))), vec3(_e4803));
            } else {
                let _e5714 = global_25.member_5;
                let _e5722 = (_e4668 / vec2(max(_e4669, 0.0001f)));
                let _e5723 = (_e5722 * 6f);
                let _e5728 = vec3<f32>(_e5723.x, _e5723.y, ((_e4669 * 2.2f) + 1.7f));
                let _e5729 = floor(_e5728);
                let _e5730 = (_e5728 - _e5729);
                let _e5734 = ((_e5730 * _e5730) * (vec3<f32>(3f, 3f, 3f) - (_e5730 * 2f)));
                let _e5736 = bitcast<vec3<u32>>(vec3<i32>(_e5729));
                let _e5745 = ((((_e5736.x * 1597334677u) ^ (_e5736.y * 3812015801u)) ^ (_e5736.z * 2798796415u)) * 1597334677u);
                let _e5754 = bitcast<vec3<u32>>(vec3<i32>((_e5729 + vec3<f32>(1f, 0f, 0f))));
                let _e5763 = ((((_e5754.x * 1597334677u) ^ (_e5754.y * 3812015801u)) ^ (_e5754.z * 2798796415u)) * 1597334677u);
                let _e5774 = bitcast<vec3<u32>>(vec3<i32>((_e5729 + vec3<f32>(0f, 1f, 0f))));
                let _e5783 = ((((_e5774.x * 1597334677u) ^ (_e5774.y * 3812015801u)) ^ (_e5774.z * 2798796415u)) * 1597334677u);
                let _e5792 = bitcast<vec3<u32>>(vec3<i32>((_e5729 + vec3<f32>(1f, 1f, 0f))));
                let _e5801 = ((((_e5792.x * 1597334677u) ^ (_e5792.y * 3812015801u)) ^ (_e5792.z * 2798796415u)) * 1597334677u);
                let _e5813 = bitcast<vec3<u32>>(vec3<i32>((_e5729 + vec3<f32>(0f, 0f, 1f))));
                let _e5822 = ((((_e5813.x * 1597334677u) ^ (_e5813.y * 3812015801u)) ^ (_e5813.z * 2798796415u)) * 1597334677u);
                let _e5831 = bitcast<vec3<u32>>(vec3<i32>((_e5729 + vec3<f32>(1f, 0f, 1f))));
                let _e5840 = ((((_e5831.x * 1597334677u) ^ (_e5831.y * 3812015801u)) ^ (_e5831.z * 2798796415u)) * 1597334677u);
                let _e5850 = bitcast<vec3<u32>>(vec3<i32>((_e5729 + vec3<f32>(0f, 1f, 1f))));
                let _e5859 = ((((_e5850.x * 1597334677u) ^ (_e5850.y * 3812015801u)) ^ (_e5850.z * 2798796415u)) * 1597334677u);
                let _e5868 = bitcast<vec3<u32>>(vec3<i32>((_e5729 + vec3<f32>(1f, 1f, 1f))));
                let _e5877 = ((((_e5868.x * 1597334677u) ^ (_e5868.y * 3812015801u)) ^ (_e5868.z * 2798796415u)) * 1597334677u);
                let _e5888 = (_e5722 * 15f);
                let _e5893 = vec3<f32>(_e5888.x, _e5888.y, ((_e4669 * 5f) + 9.3f));
                let _e5894 = floor(_e5893);
                let _e5895 = (_e5893 - _e5894);
                let _e5899 = ((_e5895 * _e5895) * (vec3<f32>(3f, 3f, 3f) - (_e5895 * 2f)));
                let _e5901 = bitcast<vec3<u32>>(vec3<i32>(_e5894));
                let _e5910 = ((((_e5901.x * 1597334677u) ^ (_e5901.y * 3812015801u)) ^ (_e5901.z * 2798796415u)) * 1597334677u);
                let _e5919 = bitcast<vec3<u32>>(vec3<i32>((_e5894 + vec3<f32>(1f, 0f, 0f))));
                let _e5928 = ((((_e5919.x * 1597334677u) ^ (_e5919.y * 3812015801u)) ^ (_e5919.z * 2798796415u)) * 1597334677u);
                let _e5939 = bitcast<vec3<u32>>(vec3<i32>((_e5894 + vec3<f32>(0f, 1f, 0f))));
                let _e5948 = ((((_e5939.x * 1597334677u) ^ (_e5939.y * 3812015801u)) ^ (_e5939.z * 2798796415u)) * 1597334677u);
                let _e5957 = bitcast<vec3<u32>>(vec3<i32>((_e5894 + vec3<f32>(1f, 1f, 0f))));
                let _e5966 = ((((_e5957.x * 1597334677u) ^ (_e5957.y * 3812015801u)) ^ (_e5957.z * 2798796415u)) * 1597334677u);
                let _e5978 = bitcast<vec3<u32>>(vec3<i32>((_e5894 + vec3<f32>(0f, 0f, 1f))));
                let _e5987 = ((((_e5978.x * 1597334677u) ^ (_e5978.y * 3812015801u)) ^ (_e5978.z * 2798796415u)) * 1597334677u);
                let _e5996 = bitcast<vec3<u32>>(vec3<i32>((_e5894 + vec3<f32>(1f, 0f, 1f))));
                let _e6005 = ((((_e5996.x * 1597334677u) ^ (_e5996.y * 3812015801u)) ^ (_e5996.z * 2798796415u)) * 1597334677u);
                let _e6015 = bitcast<vec3<u32>>(vec3<i32>((_e5894 + vec3<f32>(0f, 1f, 1f))));
                let _e6024 = ((((_e6015.x * 1597334677u) ^ (_e6015.y * 3812015801u)) ^ (_e6015.z * 2798796415u)) * 1597334677u);
                let _e6033 = bitcast<vec3<u32>>(vec3<i32>((_e5894 + vec3<f32>(1f, 1f, 1f))));
                let _e6042 = ((((_e6033.x * 1597334677u) ^ (_e6033.y * 3812015801u)) ^ (_e6033.z * 2798796415u)) * 1597334677u);
                let _e6072 = global_25.member_6[1u];
                let _e6080 = global_25.member_6[0u];
                phi_42917_ = 1f;
                phi_42915_ = 0f;
                phi_42911_ = (mix((_e5714.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4669)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5745 ^ (_e5745 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5763 ^ (_e5763 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5734.x), mix((f32(((_e5783 ^ (_e5783 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5801 ^ (_e5801 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5734.x), _e5734.y), mix(mix((f32(((_e5822 ^ (_e5822 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5840 ^ (_e5840 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5734.x), mix((f32(((_e5859 ^ (_e5859 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5877 ^ (_e5877 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5734.x), _e5734.y), _e5734.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5910 ^ (_e5910 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5928 ^ (_e5928 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5899.x), mix((f32(((_e5948 ^ (_e5948 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5966 ^ (_e5966 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5899.x), _e5899.y), mix(mix((f32(((_e5987 ^ (_e5987 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e6005 ^ (_e6005 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5899.x), mix((f32(((_e6024 ^ (_e6024 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e6042 ^ (_e6042 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5899.x), _e5899.y), _e5899.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4669))) * smoothstep((_e4672 + 0.08f), 0.95f, _e4669)) * _e6072) * 1.4f), 0f, 0.8f))) * (1f - ((_e6080 * 0.35f) * (1f - smoothstep(_e4672, (_e4672 + 0.07f), _e4669)))));
            }
            let _e6089 = phi_42917_;
            let _e6091 = phi_42915_;
            let _e6093 = phi_42911_;
            let _e6110 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e4668.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e4668.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e4668.y))))), 0.2f, _e4676);
            let _e6111 = mix(1f, _e6110, 0.6f);
            let _e6112 = dot(_e1459, _e1448);
            let _e6129 = mix(_e1459, _e4761, vec3(_e6091));
            let _e6131 = reflect(-(_e1454), _e1459);
            let _e6134 = global.member_29[0u];
            let _e6135 = (_e6134 > 0.5f);
            if _e6135 {
                let _e6137 = global.member_29;
                let _e6144 = ((_e6137.z * _e6129.x) - (_e6137.w * _e6129.z));
                let _e6148 = ((_e6137.w * _e6129.x) + (_e6137.z * _e6129.z));
                let _e6152 = (1.092548f * _e6144);
                local_36 = array<f32, 9>(0.282095f, (0.488603f * _e6129.y), (0.488603f * _e6148), (0.488603f * _e6144), (_e6152 * _e6129.y), ((1.092548f * _e6129.y) * _e6148), (0.315392f * (((3f * _e6148) * _e6148) - 1f)), (_e6152 * _e6148), (0.546274f * ((_e6144 * _e6144) - (_e6129.y * _e6129.y))));
                phi_42920_ = vec3<f32>(0f, 0f, 0f);
                phi_42919_ = 0i;
                loop {
                    let _e6167 = phi_42920_;
                    let _e6169 = phi_42919_;
                    local_98 = _e6167;
                    if (_e6169 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6173 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e6169, 0i)), 0i);
                        let _e6176 = local_36[_e6169];
                        phi_42920_ = (_e6167 + (_e6173.xyz * _e6176));
                        phi_42919_ = (_e6169 + 1i);
                    }
                }
                let _e6181 = local_98;
                let _e6185 = global.member_29[1u];
                let _e6203 = vec2<f32>(((atan2(((_e6137.z * _e6131.x) - (_e6137.w * _e6131.z)), -(((_e6137.w * _e6131.x) + (_e6137.z * _e6131.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6131.y, -1f, 1f)) * 0.31830987f));
                let _e6205 = ((_e6203 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e6206 = floor(_e6205);
                let _e6207 = (_e6205 - _e6206);
                let _e6209 = i32(_e6206.x);
                let _e6211 = i32(_e6206.y);
                phi_42921_ = _e6209;
                if (_e6209 < 0i) {
                    phi_42921_ = (_e6209 + 512i);
                }
                let _e6215 = phi_42921_;
                phi_42922_ = _e6215;
                if (_e6215 >= 512i) {
                    phi_42922_ = (_e6215 - 512i);
                }
                let _e6219 = phi_42922_;
                let _e6220 = (_e6219 + 1i);
                let _e6222 = select(_e6220, 0i, (_e6220 == 512i));
                let _e6224 = min((_e6211 + 1i), 255i);
                let _e6225 = max(_e6211, 0i);
                let _e6227 = textureLoad(global_7, vec2<i32>(_e6219, _e6225), 0i);
                let _e6230 = textureLoad(global_7, vec2<i32>(_e6222, _e6225), 0i);
                let _e6233 = textureLoad(global_7, vec2<i32>(_e6219, _e6224), 0i);
                let _e6236 = textureLoad(global_7, vec2<i32>(_e6222, _e6224), 0i);
                let _e6239 = vec3(_e6207.x);
                let _e6246 = ((_e6203 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e6247 = floor(_e6246);
                let _e6248 = (_e6246 - _e6247);
                let _e6250 = i32(_e6247.x);
                let _e6252 = i32(_e6247.y);
                phi_42928_ = _e6250;
                if (_e6250 < 0i) {
                    phi_42928_ = (_e6250 + 256i);
                }
                let _e6256 = phi_42928_;
                phi_42929_ = _e6256;
                if (_e6256 >= 256i) {
                    phi_42929_ = (_e6256 - 256i);
                }
                let _e6260 = phi_42929_;
                let _e6261 = (_e6260 + 1i);
                let _e6263 = select(_e6261, 0i, (_e6261 == 256i));
                let _e6265 = min((_e6252 + 1i), 127i);
                let _e6266 = max(_e6252, 0i);
                let _e6269 = textureLoad(global_7, (vec2<i32>(0i, 256i) + vec2<i32>(_e6260, _e6266)), 0i);
                let _e6273 = textureLoad(global_7, (vec2<i32>(0i, 256i) + vec2<i32>(_e6263, _e6266)), 0i);
                let _e6277 = textureLoad(global_7, (vec2<i32>(0i, 256i) + vec2<i32>(_e6260, _e6265)), 0i);
                let _e6281 = textureLoad(global_7, (vec2<i32>(0i, 256i) + vec2<i32>(_e6263, _e6265)), 0i);
                let _e6284 = vec3(_e6248.x);
                phi_42945_ = (mix(mix(mix(_e6227.xyz, _e6230.xyz, _e6239), mix(_e6233.xyz, _e6236.xyz, _e6239), vec3(_e6207.y)), mix(mix(_e6269.xyz, _e6273.xyz, _e6284), mix(_e6277.xyz, _e6281.xyz, _e6284), vec3(_e6248.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e6185);
                phi_42935_ = (max(_e6181, vec3<f32>(0f, 0f, 0f)) * _e6185);
            } else {
                let _e6293 = global.member_9;
                let _e6294 = _e6293.xyz;
                let _e6296 = global.member_8;
                let _e6297 = _e6296.xyz;
                let _e6305 = global.member_8[3u];
                let _e6306 = (mix(_e6294, _e6297, vec3(((_e6129.y * 0.5f) + 0.5f))) * _e6305);
                phi_42945_ = mix((mix(_e6294, _e6297, vec3(((_e6131.y * 0.5f) + 0.5f))) * _e6305), _e6306, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_42935_ = _e6306;
            }
            let _e6315 = phi_42945_;
            let _e6317 = phi_42935_;
            let _e6320 = global.member_34[1u];
            phi_43036_ = _e6317;
            if (_e6320 > 0.5f) {
                let _e6325 = global.member_34[0u];
                phi_42943_ = _e6317;
                phi_42942_ = 0i;
                loop {
                    let _e6328 = phi_42943_;
                    let _e6330 = phi_42942_;
                    local_158 = _e6328;
                    if (_e6330 < i32(_e6320)) {
                        let _e6333 = (8i * (i32(_e6325) + _e6330));
                        let _e6337 = global_6.member[(_e6333 + 3i)];
                        let _e6338 = bitcast<vec4<f32>>(_e6337);
                        let _e6341 = global_6.member[_e6333];
                        let _e6342 = bitcast<vec4<f32>>(_e6341);
                        let _e6346 = global_6.member[(_e6333 + 1i)];
                        let _e6347 = bitcast<vec4<f32>>(_e6346);
                        let _e6351 = global_6.member[(_e6333 + 2i)];
                        let _e6352 = bitcast<vec4<f32>>(_e6351);
                        let _e6353 = _e6342.xyz;
                        let _e6357 = _e6347.xyz;
                        let _e6361 = _e6352.xyz;
                        let _e6365 = vec3<f32>((dot(_e6353, _e1452) + _e6342.w), (dot(_e6357, _e1452) + _e6347.w), (dot(_e6361, _e1452) + _e6352.w));
                        let _e6366 = _e6338.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6370 = (_e6366 - abs(_e6365));
                                let _e6375 = min(_e6370.x, min(_e6370.y, _e6370.z));
                                if (_e6375 <= 0f) {
                                    phi_43227_ = 0f;
                                    break;
                                }
                                if (_e6338.w <= 0f) {
                                    phi_43227_ = 1f;
                                    break;
                                }
                                let _e6379 = min((_e6375 / _e6338.w), 1f);
                                phi_43227_ = ((_e6379 * _e6379) * (3f - (2f * _e6379)));
                                break;
                            }
                        }
                        let _e6385 = phi_43227_;
                        if (_e6385 <= 0f) {
                            phi_44682_ = _e6328;
                            continue;
                        }
                        let _e6390 = global_6.member[(_e6333 + 4i)];
                        let _e6392 = bitcast<vec4<f32>>(_e6390).xyz;
                        let _e6396 = global_6.member[(_e6333 + 5i)];
                        let _e6397 = bitcast<vec4<f32>>(_e6396);
                        let _e6402 = global_6.member[(_e6333 + 6i)][0u];
                        let _e6403 = bitcast<i32>(_e6402);
                        let _e6404 = dot(_e6353, _e6129);
                        let _e6405 = dot(_e6357, _e6129);
                        let _e6406 = dot(_e6361, _e6129);
                        let _e6407 = vec3<f32>(_e6404, _e6405, _e6406);
                        let _e6413 = ((_e1452 + (_e6129 * _e6397.x)) + (_e1454 * _e6397.y));
                        let _e6428 = clamp(((((vec3<f32>((dot(_e6353, _e6413) + _e6342.w), (dot(_e6357, _e6413) + _e6347.w), (dot(_e6361, _e6413) + _e6352.w)) + _e6366) / max((_e6366 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e6392) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e6392 - vec3<f32>(1f, 1f, 1f)));
                        let _e6429 = vec3<i32>(_e6392);
                        let _e6433 = min(vec3<i32>(_e6428), max((_e6429 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e6435 = (_e6428 - vec3<f32>(_e6433));
                        let _e6436 = (0.488603f * _e6405);
                        let _e6437 = (0.488603f * _e6406);
                        let _e6438 = (0.488603f * _e6404);
                        let _e6439 = (1.092548f * _e6404);
                        let _e6440 = (_e6439 * _e6405);
                        let _e6442 = ((1.092548f * _e6405) * _e6406);
                        let _e6446 = (0.315392f * (((3f * _e6406) * _e6406) - 1f));
                        let _e6447 = (_e6439 * _e6406);
                        let _e6451 = (0.546274f * ((_e6404 * _e6404) - (_e6405 * _e6405)));
                        let _e6452 = (_e6429 - vec3<i32>(1i, 1i, 1i));
                        let _e6453 = min(_e6433, _e6452);
                        let _e6464 = (_e6403 + ((_e6453.x + (_e6429.x * (_e6453.y + (_e6429.y * _e6453.z)))) * 4i));
                        let _e6465 = (vec3<f32>(1f, 1f, 1f) - _e6435);
                        let _e6472 = ((((((vec3<f32>(_e6453) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6392) * _e6366) * 2f) - _e6366) - _e6365);
                        let _e6478 = (dot((_e6472 * inverseSqrt(max(dot(_e6472, _e6472), 0.0000000001f))), _e6407) + 1f);
                        let _e6481 = (_e6465.x * _e6465.y);
                        let _e6488 = (_e6464 + 3i);
                        let _e6492 = global_6.member[_e6488][1u];
                        let _e6497 = (((_e6481 * _e6465.z) * ((0.25f * (_e6478 * _e6478)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6492).y > 0.5f)));
                        let _e6500 = global_6.member[_e6464];
                        let _e6504 = global_6.member[(_e6464 + 1i)];
                        let _e6508 = global_6.member[(_e6464 + 2i)];
                        let _e6511 = global_6.member[_e6488];
                        let _e6513 = unpack2x16float(_e6500.x);
                        let _e6515 = unpack2x16float(_e6500.y);
                        let _e6517 = unpack2x16float(_e6500.z);
                        let _e6519 = unpack2x16float(_e6500.w);
                        let _e6521 = unpack2x16float(_e6504.x);
                        let _e6523 = unpack2x16float(_e6504.y);
                        let _e6525 = unpack2x16float(_e6504.z);
                        let _e6527 = unpack2x16float(_e6504.w);
                        let _e6529 = unpack2x16float(_e6508.x);
                        let _e6531 = unpack2x16float(_e6508.y);
                        let _e6533 = unpack2x16float(_e6508.z);
                        let _e6535 = unpack2x16float(_e6508.w);
                        let _e6537 = unpack2x16float(_e6511.x);
                        let _e6593 = ((((((((((vec3<f32>(_e6513.x, _e6513.y, _e6515.x) * 0.282095f) + (vec3<f32>(_e6515.y, _e6517.x, _e6517.y) * _e6436)) + (vec3<f32>(_e6519.x, _e6519.y, _e6521.x) * _e6437)) + (vec3<f32>(_e6521.y, _e6523.x, _e6523.y) * _e6438)) + (vec3<f32>(_e6525.x, _e6525.y, _e6527.x) * _e6440)) + (vec3<f32>(_e6527.y, _e6529.x, _e6529.y) * _e6442)) + (vec3<f32>(_e6531.x, _e6531.y, _e6533.x) * _e6446)) + (vec3<f32>(_e6533.y, _e6535.x, _e6535.y) * _e6447)) + (vec3<f32>(_e6537.x, _e6537.y, unpack2x16float(_e6511.y).x) * _e6451)) * _e6497);
                        let _e6599 = min((_e6433 + vec3<i32>(1i, 0i, 0i)), _e6452);
                        let _e6608 = (_e6403 + ((_e6599.x + (_e6429.x * (_e6599.y + (_e6429.y * _e6599.z)))) * 4i));
                        let _e6615 = ((((((vec3<f32>(_e6599) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6392) * _e6366) * 2f) - _e6366) - _e6365);
                        let _e6621 = (dot((_e6615 * inverseSqrt(max(dot(_e6615, _e6615), 0.0000000001f))), _e6407) + 1f);
                        let _e6623 = (_e6435.x * _e6465.y);
                        let _e6629 = (_e6608 + 3i);
                        let _e6633 = global_6.member[_e6629][1u];
                        let _e6638 = (((_e6623 * _e6465.z) * ((0.25f * (_e6621 * _e6621)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6633).y > 0.5f)));
                        let _e6641 = global_6.member[_e6608];
                        let _e6645 = global_6.member[(_e6608 + 1i)];
                        let _e6649 = global_6.member[(_e6608 + 2i)];
                        let _e6652 = global_6.member[_e6629];
                        let _e6654 = unpack2x16float(_e6641.x);
                        let _e6656 = unpack2x16float(_e6641.y);
                        let _e6658 = unpack2x16float(_e6641.z);
                        let _e6660 = unpack2x16float(_e6641.w);
                        let _e6662 = unpack2x16float(_e6645.x);
                        let _e6664 = unpack2x16float(_e6645.y);
                        let _e6666 = unpack2x16float(_e6645.z);
                        let _e6668 = unpack2x16float(_e6645.w);
                        let _e6670 = unpack2x16float(_e6649.x);
                        let _e6672 = unpack2x16float(_e6649.y);
                        let _e6674 = unpack2x16float(_e6649.z);
                        let _e6676 = unpack2x16float(_e6649.w);
                        let _e6678 = unpack2x16float(_e6652.x);
                        let _e6734 = ((((((((((vec3<f32>(_e6654.x, _e6654.y, _e6656.x) * 0.282095f) + (vec3<f32>(_e6656.y, _e6658.x, _e6658.y) * _e6436)) + (vec3<f32>(_e6660.x, _e6660.y, _e6662.x) * _e6437)) + (vec3<f32>(_e6662.y, _e6664.x, _e6664.y) * _e6438)) + (vec3<f32>(_e6666.x, _e6666.y, _e6668.x) * _e6440)) + (vec3<f32>(_e6668.y, _e6670.x, _e6670.y) * _e6442)) + (vec3<f32>(_e6672.x, _e6672.y, _e6674.x) * _e6446)) + (vec3<f32>(_e6674.y, _e6676.x, _e6676.y) * _e6447)) + (vec3<f32>(_e6678.x, _e6678.y, unpack2x16float(_e6652.y).x) * _e6451)) * _e6638);
                        let _e6741 = min((_e6433 + vec3<i32>(0i, 1i, 0i)), _e6452);
                        let _e6750 = (_e6403 + ((_e6741.x + (_e6429.x * (_e6741.y + (_e6429.y * _e6741.z)))) * 4i));
                        let _e6757 = ((((((vec3<f32>(_e6741) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6392) * _e6366) * 2f) - _e6366) - _e6365);
                        let _e6763 = (dot((_e6757 * inverseSqrt(max(dot(_e6757, _e6757), 0.0000000001f))), _e6407) + 1f);
                        let _e6765 = (_e6465.x * _e6435.y);
                        let _e6771 = (_e6750 + 3i);
                        let _e6775 = global_6.member[_e6771][1u];
                        let _e6780 = (((_e6765 * _e6465.z) * ((0.25f * (_e6763 * _e6763)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6775).y > 0.5f)));
                        let _e6783 = global_6.member[_e6750];
                        let _e6787 = global_6.member[(_e6750 + 1i)];
                        let _e6791 = global_6.member[(_e6750 + 2i)];
                        let _e6794 = global_6.member[_e6771];
                        let _e6796 = unpack2x16float(_e6783.x);
                        let _e6798 = unpack2x16float(_e6783.y);
                        let _e6800 = unpack2x16float(_e6783.z);
                        let _e6802 = unpack2x16float(_e6783.w);
                        let _e6804 = unpack2x16float(_e6787.x);
                        let _e6806 = unpack2x16float(_e6787.y);
                        let _e6808 = unpack2x16float(_e6787.z);
                        let _e6810 = unpack2x16float(_e6787.w);
                        let _e6812 = unpack2x16float(_e6791.x);
                        let _e6814 = unpack2x16float(_e6791.y);
                        let _e6816 = unpack2x16float(_e6791.z);
                        let _e6818 = unpack2x16float(_e6791.w);
                        let _e6820 = unpack2x16float(_e6794.x);
                        let _e6876 = ((((((((((vec3<f32>(_e6796.x, _e6796.y, _e6798.x) * 0.282095f) + (vec3<f32>(_e6798.y, _e6800.x, _e6800.y) * _e6436)) + (vec3<f32>(_e6802.x, _e6802.y, _e6804.x) * _e6437)) + (vec3<f32>(_e6804.y, _e6806.x, _e6806.y) * _e6438)) + (vec3<f32>(_e6808.x, _e6808.y, _e6810.x) * _e6440)) + (vec3<f32>(_e6810.y, _e6812.x, _e6812.y) * _e6442)) + (vec3<f32>(_e6814.x, _e6814.y, _e6816.x) * _e6446)) + (vec3<f32>(_e6816.y, _e6818.x, _e6818.y) * _e6447)) + (vec3<f32>(_e6820.x, _e6820.y, unpack2x16float(_e6794.y).x) * _e6451)) * _e6780);
                        let _e6883 = min((_e6433 + vec3<i32>(1i, 1i, 0i)), _e6452);
                        let _e6892 = (_e6403 + ((_e6883.x + (_e6429.x * (_e6883.y + (_e6429.y * _e6883.z)))) * 4i));
                        let _e6899 = ((((((vec3<f32>(_e6883) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6392) * _e6366) * 2f) - _e6366) - _e6365);
                        let _e6905 = (dot((_e6899 * inverseSqrt(max(dot(_e6899, _e6899), 0.0000000001f))), _e6407) + 1f);
                        let _e6906 = (_e6435.x * _e6435.y);
                        let _e6912 = (_e6892 + 3i);
                        let _e6916 = global_6.member[_e6912][1u];
                        let _e6921 = (((_e6906 * _e6465.z) * ((0.25f * (_e6905 * _e6905)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6916).y > 0.5f)));
                        let _e6924 = global_6.member[_e6892];
                        let _e6928 = global_6.member[(_e6892 + 1i)];
                        let _e6932 = global_6.member[(_e6892 + 2i)];
                        let _e6935 = global_6.member[_e6912];
                        let _e6937 = unpack2x16float(_e6924.x);
                        let _e6939 = unpack2x16float(_e6924.y);
                        let _e6941 = unpack2x16float(_e6924.z);
                        let _e6943 = unpack2x16float(_e6924.w);
                        let _e6945 = unpack2x16float(_e6928.x);
                        let _e6947 = unpack2x16float(_e6928.y);
                        let _e6949 = unpack2x16float(_e6928.z);
                        let _e6951 = unpack2x16float(_e6928.w);
                        let _e6953 = unpack2x16float(_e6932.x);
                        let _e6955 = unpack2x16float(_e6932.y);
                        let _e6957 = unpack2x16float(_e6932.z);
                        let _e6959 = unpack2x16float(_e6932.w);
                        let _e6961 = unpack2x16float(_e6935.x);
                        let _e7017 = ((((((((((vec3<f32>(_e6937.x, _e6937.y, _e6939.x) * 0.282095f) + (vec3<f32>(_e6939.y, _e6941.x, _e6941.y) * _e6436)) + (vec3<f32>(_e6943.x, _e6943.y, _e6945.x) * _e6437)) + (vec3<f32>(_e6945.y, _e6947.x, _e6947.y) * _e6438)) + (vec3<f32>(_e6949.x, _e6949.y, _e6951.x) * _e6440)) + (vec3<f32>(_e6951.y, _e6953.x, _e6953.y) * _e6442)) + (vec3<f32>(_e6955.x, _e6955.y, _e6957.x) * _e6446)) + (vec3<f32>(_e6957.y, _e6959.x, _e6959.y) * _e6447)) + (vec3<f32>(_e6961.x, _e6961.y, unpack2x16float(_e6935.y).x) * _e6451)) * _e6921);
                        let _e7024 = min((_e6433 + vec3<i32>(0i, 0i, 1i)), _e6452);
                        let _e7033 = (_e6403 + ((_e7024.x + (_e6429.x * (_e7024.y + (_e6429.y * _e7024.z)))) * 4i));
                        let _e7040 = ((((((vec3<f32>(_e7024) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6392) * _e6366) * 2f) - _e6366) - _e6365);
                        let _e7046 = (dot((_e7040 * inverseSqrt(max(dot(_e7040, _e7040), 0.0000000001f))), _e6407) + 1f);
                        let _e7053 = (_e7033 + 3i);
                        let _e7057 = global_6.member[_e7053][1u];
                        let _e7062 = (((_e6481 * _e6435.z) * ((0.25f * (_e7046 * _e7046)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7057).y > 0.5f)));
                        let _e7065 = global_6.member[_e7033];
                        let _e7069 = global_6.member[(_e7033 + 1i)];
                        let _e7073 = global_6.member[(_e7033 + 2i)];
                        let _e7076 = global_6.member[_e7053];
                        let _e7078 = unpack2x16float(_e7065.x);
                        let _e7080 = unpack2x16float(_e7065.y);
                        let _e7082 = unpack2x16float(_e7065.z);
                        let _e7084 = unpack2x16float(_e7065.w);
                        let _e7086 = unpack2x16float(_e7069.x);
                        let _e7088 = unpack2x16float(_e7069.y);
                        let _e7090 = unpack2x16float(_e7069.z);
                        let _e7092 = unpack2x16float(_e7069.w);
                        let _e7094 = unpack2x16float(_e7073.x);
                        let _e7096 = unpack2x16float(_e7073.y);
                        let _e7098 = unpack2x16float(_e7073.z);
                        let _e7100 = unpack2x16float(_e7073.w);
                        let _e7102 = unpack2x16float(_e7076.x);
                        let _e7158 = ((((((((((vec3<f32>(_e7078.x, _e7078.y, _e7080.x) * 0.282095f) + (vec3<f32>(_e7080.y, _e7082.x, _e7082.y) * _e6436)) + (vec3<f32>(_e7084.x, _e7084.y, _e7086.x) * _e6437)) + (vec3<f32>(_e7086.y, _e7088.x, _e7088.y) * _e6438)) + (vec3<f32>(_e7090.x, _e7090.y, _e7092.x) * _e6440)) + (vec3<f32>(_e7092.y, _e7094.x, _e7094.y) * _e6442)) + (vec3<f32>(_e7096.x, _e7096.y, _e7098.x) * _e6446)) + (vec3<f32>(_e7098.y, _e7100.x, _e7100.y) * _e6447)) + (vec3<f32>(_e7102.x, _e7102.y, unpack2x16float(_e7076.y).x) * _e6451)) * _e7062);
                        let _e7165 = min((_e6433 + vec3<i32>(1i, 0i, 1i)), _e6452);
                        let _e7174 = (_e6403 + ((_e7165.x + (_e6429.x * (_e7165.y + (_e6429.y * _e7165.z)))) * 4i));
                        let _e7181 = ((((((vec3<f32>(_e7165) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6392) * _e6366) * 2f) - _e6366) - _e6365);
                        let _e7187 = (dot((_e7181 * inverseSqrt(max(dot(_e7181, _e7181), 0.0000000001f))), _e6407) + 1f);
                        let _e7193 = (_e7174 + 3i);
                        let _e7197 = global_6.member[_e7193][1u];
                        let _e7202 = (((_e6623 * _e6435.z) * ((0.25f * (_e7187 * _e7187)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7197).y > 0.5f)));
                        let _e7205 = global_6.member[_e7174];
                        let _e7209 = global_6.member[(_e7174 + 1i)];
                        let _e7213 = global_6.member[(_e7174 + 2i)];
                        let _e7216 = global_6.member[_e7193];
                        let _e7218 = unpack2x16float(_e7205.x);
                        let _e7220 = unpack2x16float(_e7205.y);
                        let _e7222 = unpack2x16float(_e7205.z);
                        let _e7224 = unpack2x16float(_e7205.w);
                        let _e7226 = unpack2x16float(_e7209.x);
                        let _e7228 = unpack2x16float(_e7209.y);
                        let _e7230 = unpack2x16float(_e7209.z);
                        let _e7232 = unpack2x16float(_e7209.w);
                        let _e7234 = unpack2x16float(_e7213.x);
                        let _e7236 = unpack2x16float(_e7213.y);
                        let _e7238 = unpack2x16float(_e7213.z);
                        let _e7240 = unpack2x16float(_e7213.w);
                        let _e7242 = unpack2x16float(_e7216.x);
                        let _e7298 = ((((((((((vec3<f32>(_e7218.x, _e7218.y, _e7220.x) * 0.282095f) + (vec3<f32>(_e7220.y, _e7222.x, _e7222.y) * _e6436)) + (vec3<f32>(_e7224.x, _e7224.y, _e7226.x) * _e6437)) + (vec3<f32>(_e7226.y, _e7228.x, _e7228.y) * _e6438)) + (vec3<f32>(_e7230.x, _e7230.y, _e7232.x) * _e6440)) + (vec3<f32>(_e7232.y, _e7234.x, _e7234.y) * _e6442)) + (vec3<f32>(_e7236.x, _e7236.y, _e7238.x) * _e6446)) + (vec3<f32>(_e7238.y, _e7240.x, _e7240.y) * _e6447)) + (vec3<f32>(_e7242.x, _e7242.y, unpack2x16float(_e7216.y).x) * _e6451)) * _e7202);
                        let _e7305 = min((_e6433 + vec3<i32>(0i, 1i, 1i)), _e6452);
                        let _e7314 = (_e6403 + ((_e7305.x + (_e6429.x * (_e7305.y + (_e6429.y * _e7305.z)))) * 4i));
                        let _e7321 = ((((((vec3<f32>(_e7305) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6392) * _e6366) * 2f) - _e6366) - _e6365);
                        let _e7327 = (dot((_e7321 * inverseSqrt(max(dot(_e7321, _e7321), 0.0000000001f))), _e6407) + 1f);
                        let _e7333 = (_e7314 + 3i);
                        let _e7337 = global_6.member[_e7333][1u];
                        let _e7342 = (((_e6765 * _e6435.z) * ((0.25f * (_e7327 * _e7327)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7337).y > 0.5f)));
                        let _e7345 = global_6.member[_e7314];
                        let _e7349 = global_6.member[(_e7314 + 1i)];
                        let _e7353 = global_6.member[(_e7314 + 2i)];
                        let _e7356 = global_6.member[_e7333];
                        let _e7358 = unpack2x16float(_e7345.x);
                        let _e7360 = unpack2x16float(_e7345.y);
                        let _e7362 = unpack2x16float(_e7345.z);
                        let _e7364 = unpack2x16float(_e7345.w);
                        let _e7366 = unpack2x16float(_e7349.x);
                        let _e7368 = unpack2x16float(_e7349.y);
                        let _e7370 = unpack2x16float(_e7349.z);
                        let _e7372 = unpack2x16float(_e7349.w);
                        let _e7374 = unpack2x16float(_e7353.x);
                        let _e7376 = unpack2x16float(_e7353.y);
                        let _e7378 = unpack2x16float(_e7353.z);
                        let _e7380 = unpack2x16float(_e7353.w);
                        let _e7382 = unpack2x16float(_e7356.x);
                        let _e7438 = ((((((((((vec3<f32>(_e7358.x, _e7358.y, _e7360.x) * 0.282095f) + (vec3<f32>(_e7360.y, _e7362.x, _e7362.y) * _e6436)) + (vec3<f32>(_e7364.x, _e7364.y, _e7366.x) * _e6437)) + (vec3<f32>(_e7366.y, _e7368.x, _e7368.y) * _e6438)) + (vec3<f32>(_e7370.x, _e7370.y, _e7372.x) * _e6440)) + (vec3<f32>(_e7372.y, _e7374.x, _e7374.y) * _e6442)) + (vec3<f32>(_e7376.x, _e7376.y, _e7378.x) * _e6446)) + (vec3<f32>(_e7378.y, _e7380.x, _e7380.y) * _e6447)) + (vec3<f32>(_e7382.x, _e7382.y, unpack2x16float(_e7356.y).x) * _e6451)) * _e7342);
                        let _e7445 = min((_e6433 + vec3<i32>(1i, 1i, 1i)), _e6452);
                        let _e7454 = (_e6403 + ((_e7445.x + (_e6429.x * (_e7445.y + (_e6429.y * _e7445.z)))) * 4i));
                        let _e7461 = ((((((vec3<f32>(_e7445) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6392) * _e6366) * 2f) - _e6366) - _e6365);
                        let _e7467 = (dot((_e7461 * inverseSqrt(max(dot(_e7461, _e7461), 0.0000000001f))), _e6407) + 1f);
                        let _e7473 = (_e7454 + 3i);
                        let _e7477 = global_6.member[_e7473][1u];
                        let _e7482 = (((_e6906 * _e6435.z) * ((0.25f * (_e7467 * _e7467)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7477).y > 0.5f)));
                        let _e7485 = global_6.member[_e7454];
                        let _e7489 = global_6.member[(_e7454 + 1i)];
                        let _e7493 = global_6.member[(_e7454 + 2i)];
                        let _e7496 = global_6.member[_e7473];
                        let _e7498 = unpack2x16float(_e7485.x);
                        let _e7500 = unpack2x16float(_e7485.y);
                        let _e7502 = unpack2x16float(_e7485.z);
                        let _e7504 = unpack2x16float(_e7485.w);
                        let _e7506 = unpack2x16float(_e7489.x);
                        let _e7508 = unpack2x16float(_e7489.y);
                        let _e7510 = unpack2x16float(_e7489.z);
                        let _e7512 = unpack2x16float(_e7489.w);
                        let _e7514 = unpack2x16float(_e7493.x);
                        let _e7516 = unpack2x16float(_e7493.y);
                        let _e7518 = unpack2x16float(_e7493.z);
                        let _e7520 = unpack2x16float(_e7493.w);
                        let _e7522 = unpack2x16float(_e7496.x);
                        let _e7578 = ((((((((((vec3<f32>(_e7498.x, _e7498.y, _e7500.x) * 0.282095f) + (vec3<f32>(_e7500.y, _e7502.x, _e7502.y) * _e6436)) + (vec3<f32>(_e7504.x, _e7504.y, _e7506.x) * _e6437)) + (vec3<f32>(_e7506.y, _e7508.x, _e7508.y) * _e6438)) + (vec3<f32>(_e7510.x, _e7510.y, _e7512.x) * _e6440)) + (vec3<f32>(_e7512.y, _e7514.x, _e7514.y) * _e6442)) + (vec3<f32>(_e7516.x, _e7516.y, _e7518.x) * _e6446)) + (vec3<f32>(_e7518.y, _e7520.x, _e7520.y) * _e6447)) + (vec3<f32>(_e7522.x, _e7522.y, unpack2x16float(_e7496.y).x) * _e6451)) * _e7482);
                        let _e7583 = (((((((vec4<f32>(_e6593.x, _e6593.y, _e6593.z, _e6497) + vec4<f32>(_e6734.x, _e6734.y, _e6734.z, _e6638)) + vec4<f32>(_e6876.x, _e6876.y, _e6876.z, _e6780)) + vec4<f32>(_e7017.x, _e7017.y, _e7017.z, _e6921)) + vec4<f32>(_e7158.x, _e7158.y, _e7158.z, _e7062)) + vec4<f32>(_e7298.x, _e7298.y, _e7298.z, _e7202)) + vec4<f32>(_e7438.x, _e7438.y, _e7438.z, _e7342)) + vec4<f32>(_e7578.x, _e7578.y, _e7578.z, _e7482));
                        phi_44683_ = _e6328;
                        if (_e7583.w > 0.00001f) {
                            phi_44683_ = mix(_e6328, ((max(_e7583.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7583.w)) * _e6397.z), vec3(_e6385));
                        }
                        let _e7595 = phi_44683_;
                        phi_44682_ = _e7595;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7597 = phi_44682_;
                        phi_42943_ = _e7597;
                        phi_42942_ = (_e6330 + 1i);
                    }
                }
                let _e15436 = local_158;
                phi_43036_ = _e15436;
            }
            let _e7600 = phi_43036_;
            let _e7603 = global.member_34[0u];
            phi_43057_ = _e6315;
            if (_e7603 > 0.5f) {
                phi_43014_ = vec3<f32>(0f, 0f, 0f);
                phi_42948_ = 0f;
                phi_42947_ = 0i;
                loop {
                    let _e7607 = phi_43014_;
                    let _e7609 = phi_42948_;
                    let _e7611 = phi_42947_;
                    local_99 = _e7609;
                    local_100 = _e7607;
                    if (_e7611 < i32(_e7603)) {
                        if (_e7609 > 0.999f) {
                            break;
                        }
                        let _e7614 = (_e7611 * 8i);
                        let _e7617 = global_6.member[_e7614];
                        let _e7618 = bitcast<vec4<f32>>(_e7617);
                        let _e7622 = global_6.member[(_e7614 + 1i)];
                        let _e7623 = bitcast<vec4<f32>>(_e7622);
                        let _e7627 = global_6.member[(_e7614 + 2i)];
                        let _e7628 = bitcast<vec4<f32>>(_e7627);
                        let _e7629 = _e7618.xyz;
                        let _e7633 = _e7623.xyz;
                        let _e7637 = _e7628.xyz;
                        let _e7641 = vec3<f32>((dot(_e7629, _e1452) + _e7618.w), (dot(_e7633, _e1452) + _e7623.w), (dot(_e7637, _e1452) + _e7628.w));
                        let _e7645 = global_6.member[(_e7614 + 3i)];
                        let _e7646 = bitcast<vec4<f32>>(_e7645);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7651 = (_e7646.xyz - abs(_e7641));
                                let _e7656 = min(_e7651.x, min(_e7651.y, _e7651.z));
                                if (_e7656 <= 0f) {
                                    phi_42949_ = 0f;
                                    break;
                                }
                                if (_e7646.w <= 0f) {
                                    phi_42949_ = 1f;
                                    break;
                                }
                                let _e7660 = min((_e7656 / _e7646.w), 1f);
                                phi_42949_ = ((_e7660 * _e7660) * (3f - (2f * _e7660)));
                                break;
                            }
                        }
                        let _e7666 = phi_42949_;
                        if (_e7666 <= 0f) {
                            phi_44688_ = _e7607;
                            phi_44687_ = _e7609;
                            continue;
                        }
                        let _e7671 = global_6.member[(_e7614 + 4i)];
                        let _e7672 = bitcast<vec4<f32>>(_e7671);
                        let _e7676 = global_6.member[(_e7614 + 5i)];
                        let _e7677 = bitcast<vec4<f32>>(_e7676);
                        let _e7681 = vec3<f32>(dot(_e7629, _e6131), dot(_e7633, _e6131), dot(_e7637, _e6131));
                        if (_e7672.w > 0.5f) {
                            let _e7684 = _e7672.xyz;
                            let _e7686 = -(_e7684);
                            let _e7687 = clamp(_e7641, _e7686, _e7684);
                            let _e7691 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7681));
                            let _e7695 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7686, _e7684, step(vec3<f32>(0f, 0f, 0f), _e7681)) - _e7687) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7681, _e7691)), _e7691);
                            let _e7704 = ((_e7687 + (_e7681 * max(min(_e7695.x, min(_e7695.y, _e7695.z)), 0f))) - _e7677.xyz);
                            if (dot(_e7704, _e7704) > 0.000000000001f) {
                                phi_42950_ = normalize(_e7704);
                            } else {
                                phi_42950_ = _e7681;
                            }
                            let _e7709 = phi_42950_;
                            phi_42951_ = _e7709;
                        } else {
                            phi_42951_ = _e7681;
                        }
                        let _e7711 = phi_42951_;
                        let _e7716 = global_6.member[(_e7614 + 6i)][0u];
                        let _e7717 = bitcast<i32>(_e7716);
                        let _e7728 = vec2<f32>(((atan2(_e7711.x, -(_e7711.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7711.y, -1f, 1f)) * 0.31830987f));
                        let _e7730 = ((_e7728 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7731 = floor(_e7730);
                        let _e7732 = (_e7730 - _e7731);
                        let _e7734 = i32(_e7731.x);
                        let _e7736 = i32(_e7731.y);
                        phi_42952_ = _e7734;
                        if (_e7734 < 0i) {
                            phi_42952_ = (_e7734 + 256i);
                        }
                        let _e7740 = phi_42952_;
                        phi_42953_ = _e7740;
                        if (_e7740 >= 256i) {
                            phi_42953_ = (_e7740 - 256i);
                        }
                        let _e7744 = phi_42953_;
                        let _e7745 = (_e7744 + 1i);
                        let _e7747 = select(_e7745, 0i, (_e7745 == 256i));
                        let _e7752 = (_e7717 + (max(_e7736, 0i) * 256i));
                        let _e7753 = (_e7752 + _e7744);
                        let _e7758 = global_6.member[(_e7753 >> bitcast<u32>(1i))];
                        if ((_e7753 & 1i) == 0i) {
                            phi_42959_ = _e7758.xy;
                        } else {
                            phi_42959_ = _e7758.zw;
                        }
                        let _e7764 = phi_42959_;
                        let _e7766 = unpack2x16float(_e7764.x);
                        let _e7773 = (_e7752 + _e7747);
                        let _e7778 = global_6.member[(_e7773 >> bitcast<u32>(1i))];
                        if ((_e7773 & 1i) == 0i) {
                            phi_42961_ = _e7778.xy;
                        } else {
                            phi_42961_ = _e7778.zw;
                        }
                        let _e7784 = phi_42961_;
                        let _e7786 = unpack2x16float(_e7784.x);
                        let _e7794 = (_e7717 + (min((_e7736 + 1i), 127i) * 256i));
                        let _e7795 = (_e7794 + _e7744);
                        let _e7800 = global_6.member[(_e7795 >> bitcast<u32>(1i))];
                        if ((_e7795 & 1i) == 0i) {
                            phi_42964_ = _e7800.xy;
                        } else {
                            phi_42964_ = _e7800.zw;
                        }
                        let _e7806 = phi_42964_;
                        let _e7808 = unpack2x16float(_e7806.x);
                        let _e7815 = (_e7794 + _e7747);
                        let _e7820 = global_6.member[(_e7815 >> bitcast<u32>(1i))];
                        if ((_e7815 & 1i) == 0i) {
                            phi_42965_ = _e7820.xy;
                        } else {
                            phi_42965_ = _e7820.zw;
                        }
                        let _e7826 = phi_42965_;
                        let _e7828 = unpack2x16float(_e7826.x);
                        let _e7836 = vec3(_e7732.x);
                        let _e7842 = (_e7717 + 32768i);
                        let _e7844 = ((_e7728 * vec2<f32>(128f, 64f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7845 = floor(_e7844);
                        let _e7846 = (_e7844 - _e7845);
                        let _e7848 = i32(_e7845.x);
                        let _e7850 = i32(_e7845.y);
                        phi_42966_ = _e7848;
                        if (_e7848 < 0i) {
                            phi_42966_ = (_e7848 + 128i);
                        }
                        let _e7854 = phi_42966_;
                        phi_42967_ = _e7854;
                        if (_e7854 >= 128i) {
                            phi_42967_ = (_e7854 - 128i);
                        }
                        let _e7858 = phi_42967_;
                        let _e7859 = (_e7858 + 1i);
                        let _e7861 = select(_e7859, 0i, (_e7859 == 128i));
                        let _e7866 = (_e7842 + (max(_e7850, 0i) * 128i));
                        let _e7867 = (_e7866 + _e7858);
                        let _e7872 = global_6.member[(_e7867 >> bitcast<u32>(1i))];
                        if ((_e7867 & 1i) == 0i) {
                            phi_42973_ = _e7872.xy;
                        } else {
                            phi_42973_ = _e7872.zw;
                        }
                        let _e7878 = phi_42973_;
                        let _e7880 = unpack2x16float(_e7878.x);
                        let _e7887 = (_e7866 + _e7861);
                        let _e7892 = global_6.member[(_e7887 >> bitcast<u32>(1i))];
                        if ((_e7887 & 1i) == 0i) {
                            phi_42975_ = _e7892.xy;
                        } else {
                            phi_42975_ = _e7892.zw;
                        }
                        let _e7898 = phi_42975_;
                        let _e7900 = unpack2x16float(_e7898.x);
                        let _e7908 = (_e7842 + (min((_e7850 + 1i), 63i) * 128i));
                        let _e7909 = (_e7908 + _e7858);
                        let _e7914 = global_6.member[(_e7909 >> bitcast<u32>(1i))];
                        if ((_e7909 & 1i) == 0i) {
                            phi_42978_ = _e7914.xy;
                        } else {
                            phi_42978_ = _e7914.zw;
                        }
                        let _e7920 = phi_42978_;
                        let _e7922 = unpack2x16float(_e7920.x);
                        let _e7929 = (_e7908 + _e7861);
                        let _e7934 = global_6.member[(_e7929 >> bitcast<u32>(1i))];
                        if ((_e7929 & 1i) == 0i) {
                            phi_42979_ = _e7934.xy;
                        } else {
                            phi_42979_ = _e7934.zw;
                        }
                        let _e7940 = phi_42979_;
                        let _e7942 = unpack2x16float(_e7940.x);
                        let _e7950 = vec3(_e7846.x);
                        let _e7960 = (_e7666 * (1f - _e7609));
                        phi_44688_ = (_e7607 + ((mix(mix(mix(vec3<f32>(_e7766.x, _e7766.y, unpack2x16float(_e7764.y).x), vec3<f32>(_e7786.x, _e7786.y, unpack2x16float(_e7784.y).x), _e7836), mix(vec3<f32>(_e7808.x, _e7808.y, unpack2x16float(_e7806.y).x), vec3<f32>(_e7828.x, _e7828.y, unpack2x16float(_e7826.y).x), _e7836), vec3(_e7732.y)), mix(mix(vec3<f32>(_e7880.x, _e7880.y, unpack2x16float(_e7878.y).x), vec3<f32>(_e7900.x, _e7900.y, unpack2x16float(_e7898.y).x), _e7950), mix(vec3<f32>(_e7922.x, _e7922.y, unpack2x16float(_e7920.y).x), vec3<f32>(_e7942.x, _e7942.y, unpack2x16float(_e7940.y).x), _e7950), vec3(_e7846.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e7677.w) * _e7960));
                        phi_44687_ = (_e7609 + _e7960);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7965 = phi_44688_;
                        let _e7967 = phi_44687_;
                        phi_43014_ = _e7965;
                        phi_42948_ = _e7967;
                        phi_42947_ = (_e7611 + 1i);
                    }
                }
                let _e7970 = local_99;
                let _e7974 = local_100;
                phi_43057_ = (_e7974 + (_e6315 * (1f - _e7970)));
            }
            let _e7977 = phi_43057_;
            let _e7980 = ((((vec3(((max(((dot(_e4761, _e1448) * 0.65f) + (_e6112 * 0.35f)), 0f) * _e6091) + (max(((_e6112 + 0.3f) * 0.7692308f), 0f) * _e6089))) * _e2246) * _e2237) * _e6111) + ((_e7600 * _e2333) * _e6110));
            let _e7982 = max(dot(_e1459, _e1454), 0.0001f);
            let _e7983 = clamp(_e6112, 0f, 1f);
            let _e7991 = clamp(dot(_e1459, _e1456), 0f, 1f);
            let _e7994 = (((_e7991 * _e7991) * -0.999976f) + 1f);
            let _e8000 = sqrt((((_e7982 * _e7982) * 0.999976f) + 0.00002401f));
            let _e8016 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1454, _e1456), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7994) * _e7994) * max(((_e7983 * _e8000) + (_e7982 * sqrt((((_e7983 * _e7983) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7983) * _e2246) * _e2237) * _e6111);
            let _e8019 = global.member_13[3u];
            phi_43129_ = _e7980;
            phi_43092_ = _e8016;
            if (_e8019 > 0.5f) {
                let _e8022 = global.member_11;
                let _e8027 = global.member_11[3u];
                let _e8029 = global_3;
                let _e8032 = global.member_12;
                let _e8037 = global.member_13;
                let _e8040 = clamp(floor((_e8029.xy * _e8032.xy)), vec2<f32>(0f, 0f), (_e8037.xy - vec2<f32>(1f, 1f)));
                let _e8045 = global.member_12[2u];
                let _e8049 = global.member_12[3u];
                let _e8054 = global.member_13[2u];
                let _e8059 = global.member_13[1u];
                let _e8065 = global.member_13[0u];
                let _e8069 = u32(((((clamp(floor(((log2(max((dot(_e8022.xyz, _e1452) + _e8027), 0.000001f)) * _e8045) + _e8049)), 0f, (_e8054 - 1f)) * _e8059) + _e8040.y) * _e8065) + _e8040.x));
                let _e8076 = global_23.member[(_e8069 >> bitcast<u32>(2i))][(_e8069 & 3u)];
                let _e8077 = (_e8076 & 65535u);
                phi_43130_ = _e7980;
                phi_43093_ = _e8016;
                phi_43089_ = _e8077;
                loop {
                    let _e8081 = phi_43130_;
                    let _e8083 = phi_43093_;
                    let _e8085 = phi_43089_;
                    local_159 = _e8081;
                    local_160 = _e8083;
                    if (_e8085 < (_e8077 + (_e8076 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8088 = (_e8085 / 3u);
                        let _e8095 = global_24.member[(_e8088 >> bitcast<u32>(2i))][(_e8088 & 3u)];
                        let _e8101 = ((_e8095 >> bitcast<u32>(((_e8085 - (_e8088 * 3u)) * 10u))) & 1023u);
                        let _e8104 = global_19.member[_e8101];
                        let _e8106 = (_e8104.xyz - _e1452);
                        let _e8107 = dot(_e8106, _e8106);
                        let _e8109 = (_e8107 * _e8104.w);
                        let _e8112 = clamp((1f - (_e8109 * _e8109)), 0f, 1f);
                        let _e8115 = (_e8106 * inverseSqrt(max(_e8107, 0.00000001f)));
                        let _e8118 = global_21.member[_e8101];
                        let _e8121 = global_22.member[_e8101];
                        let _e8129 = clamp(((dot(-(_e8115), _e8121.xyz) * _e8118.w) + _e8121.w), 0f, 1f);
                        let _e8137 = ((_e8118.xyz * ((((_e8112 * _e8112) * _e8129) * _e8129) / max(_e8107, 0.0001f))) * _e6111);
                        let _e8138 = dot(_e1459, _e8115);
                        let _e8154 = normalize((_e8115 + _e1454));
                        let _e8155 = clamp(_e8138, 0f, 1f);
                        let _e8163 = clamp(dot(_e1459, _e8154), 0f, 1f);
                        let _e8166 = (((_e8163 * _e8163) * -0.999976f) + 1f);
                        phi_43130_ = (_e8081 + (vec3(((max(((dot(_e4761, _e8115) * 0.65f) + (_e8138 * 0.35f)), 0f) * _e6091) + (max(((_e8138 + 0.3f) * 0.7692308f), 0f) * _e6089))) * _e8137));
                        phi_43093_ = (_e8083 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1454, _e8154), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e8166) * _e8166) * max(((_e8155 * _e8000) + (_e7982 * sqrt((((_e8155 * _e8155) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e8155) * _e8137));
                        phi_43089_ = (_e8085 + bitcast<u32>(1i));
                    }
                }
                let _e15465 = local_159;
                phi_43129_ = _e15465;
                let _e15468 = local_160;
                phi_43092_ = _e15468;
            }
            let _e8187 = phi_43129_;
            let _e8189 = phi_43092_;
            if _e6135 {
                let _e8194 = textureSample(global_9, global_10, (((vec2<f32>(_e7982, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_43090_ = _e8194.xy;
            } else {
                phi_43090_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e7982))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e8204 = phi_43090_;
            let _e8209 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e8204.x) + vec3(_e8204.y));
            let _e8213 = (_e8189 + ((_e8209 * _e7977) * mix(1f, _e6110, 0.7f)));
            phi_44070_ = _e8213;
            phi_43408_ = ((((_e6093 * _e2239) * _e8187) * (vec3<f32>(1f, 1f, 1f) - _e8209)) + _e8213);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8221 = global_25.member_3[1u];
                    let _e8224 = global_25.member_3[0u];
                    if ((_e8224 <= 0f) || (_e8221 <= 0f)) {
                        phi_42135_ = _e1444;
                        break;
                    }
                    let _e8228 = global_14;
                    let _e8229 = dpdx(_e8228);
                    let _e8230 = dpdy(_e8228);
                    let _e8234 = (max(length(_e8229), length(_e8230)) * _e8221);
                    let _e8236 = (1f - smoothstep(0.25f, 0.7f, _e8234));
                    if (_e8236 <= 0f) {
                        phi_42135_ = _e1444;
                        break;
                    }
                    let _e8238 = (_e8228 * _e8221);
                    let _e8239 = floor(_e8238);
                    let _e8240 = (_e8238 - _e8239);
                    let _e8244 = ((_e8240 * _e8240) * (vec3<f32>(3f, 3f, 3f) - (_e8240 * 2f)));
                    let _e8249 = bitcast<vec3<u32>>(vec3<i32>(_e8239));
                    let _e8258 = ((((_e8249.x * 1597334677u) ^ (_e8249.y * 3812015801u)) ^ (_e8249.z * 2798796415u)) * 1597334677u);
                    let _e8263 = f32(((_e8258 ^ (_e8258 >> bitcast<u32>(16i))) & 65535u));
                    let _e8264 = (_e8263 * 0.000015259022f);
                    let _e8267 = bitcast<vec3<u32>>(vec3<i32>((_e8239 + vec3<f32>(1f, 0f, 0f))));
                    let _e8276 = ((((_e8267.x * 1597334677u) ^ (_e8267.y * 3812015801u)) ^ (_e8267.z * 2798796415u)) * 1597334677u);
                    let _e8282 = (f32(((_e8276 ^ (_e8276 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8285 = bitcast<vec3<u32>>(vec3<i32>((_e8239 + vec3<f32>(0f, 1f, 0f))));
                    let _e8294 = ((((_e8285.x * 1597334677u) ^ (_e8285.y * 3812015801u)) ^ (_e8285.z * 2798796415u)) * 1597334677u);
                    let _e8300 = (f32(((_e8294 ^ (_e8294 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8303 = bitcast<vec3<u32>>(vec3<i32>((_e8239 + vec3<f32>(1f, 1f, 0f))));
                    let _e8312 = ((((_e8303.x * 1597334677u) ^ (_e8303.y * 3812015801u)) ^ (_e8303.z * 2798796415u)) * 1597334677u);
                    let _e8318 = (f32(((_e8312 ^ (_e8312 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8321 = bitcast<vec3<u32>>(vec3<i32>((_e8239 + vec3<f32>(0f, 0f, 1f))));
                    let _e8330 = ((((_e8321.x * 1597334677u) ^ (_e8321.y * 3812015801u)) ^ (_e8321.z * 2798796415u)) * 1597334677u);
                    let _e8336 = (f32(((_e8330 ^ (_e8330 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8339 = bitcast<vec3<u32>>(vec3<i32>((_e8239 + vec3<f32>(1f, 0f, 1f))));
                    let _e8348 = ((((_e8339.x * 1597334677u) ^ (_e8339.y * 3812015801u)) ^ (_e8339.z * 2798796415u)) * 1597334677u);
                    let _e8354 = (f32(((_e8348 ^ (_e8348 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8357 = bitcast<vec3<u32>>(vec3<i32>((_e8239 + vec3<f32>(0f, 1f, 1f))));
                    let _e8366 = ((((_e8357.x * 1597334677u) ^ (_e8357.y * 3812015801u)) ^ (_e8357.z * 2798796415u)) * 1597334677u);
                    let _e8372 = (f32(((_e8366 ^ (_e8366 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8375 = bitcast<vec3<u32>>(vec3<i32>((_e8239 + vec3<f32>(1f, 1f, 1f))));
                    let _e8384 = ((((_e8375.x * 1597334677u) ^ (_e8375.y * 3812015801u)) ^ (_e8375.z * 2798796415u)) * 1597334677u);
                    let _e8391 = (_e8282 - _e8264);
                    let _e8392 = (_e8300 - _e8264);
                    let _e8393 = (_e8336 - _e8264);
                    let _e8394 = (_e8264 - _e8282);
                    let _e8396 = ((_e8394 - _e8300) + _e8318);
                    let _e8399 = (((_e8264 - _e8300) - _e8336) + _e8372);
                    let _e8401 = ((_e8394 - _e8336) + _e8354);
                    let _e8409 = ((((((((_e8263 * -0.000015259022f) + _e8282) + _e8300) - _e8318) + _e8336) - _e8354) - _e8372) + (f32(((_e8384 ^ (_e8384 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8419 = (_e8396 * _e8244.x);
                    let _e8422 = (_e8399 * _e8244.y);
                    let _e8425 = (_e8401 * _e8244.z);
                    let _e8429 = ((_e8409 * _e8244.x) * _e8244.y);
                    let _e8431 = (((((((_e8264 + (_e8391 * _e8244.x)) + (_e8392 * _e8244.y)) + (_e8393 * _e8244.z)) + (_e8419 * _e8244.y)) + (_e8422 * _e8244.z)) + (_e8425 * _e8244.x)) + (_e8429 * _e8244.z));
                    let _e8449 = (((_e8240 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8240)) * vec3<f32>((((_e8391 + (_e8396 * _e8244.y)) + _e8425) + ((_e8409 * _e8244.y) * _e8244.z)), (((_e8392 + (_e8399 * _e8244.z)) + _e8419) + ((_e8409 * _e8244.z) * _e8244.x)), (((_e8393 + (_e8401 * _e8244.x)) + _e8422) + _e8429)));
                    let _e8454 = (1f - _e8431);
                    let _e8461 = ((_e8238 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e8462 = floor(_e8461);
                    let _e8463 = (_e8461 - _e8462);
                    let _e8467 = ((_e8463 * _e8463) * (vec3<f32>(3f, 3f, 3f) - (_e8463 * 2f)));
                    let _e8472 = bitcast<vec3<u32>>(vec3<i32>(_e8462));
                    let _e8481 = ((((_e8472.x * 1597334677u) ^ (_e8472.y * 3812015801u)) ^ (_e8472.z * 2798796415u)) * 1597334677u);
                    let _e8486 = f32(((_e8481 ^ (_e8481 >> bitcast<u32>(16i))) & 65535u));
                    let _e8487 = (_e8486 * 0.000015259022f);
                    let _e8490 = bitcast<vec3<u32>>(vec3<i32>((_e8462 + vec3<f32>(1f, 0f, 0f))));
                    let _e8499 = ((((_e8490.x * 1597334677u) ^ (_e8490.y * 3812015801u)) ^ (_e8490.z * 2798796415u)) * 1597334677u);
                    let _e8505 = (f32(((_e8499 ^ (_e8499 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8508 = bitcast<vec3<u32>>(vec3<i32>((_e8462 + vec3<f32>(0f, 1f, 0f))));
                    let _e8517 = ((((_e8508.x * 1597334677u) ^ (_e8508.y * 3812015801u)) ^ (_e8508.z * 2798796415u)) * 1597334677u);
                    let _e8523 = (f32(((_e8517 ^ (_e8517 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8526 = bitcast<vec3<u32>>(vec3<i32>((_e8462 + vec3<f32>(1f, 1f, 0f))));
                    let _e8535 = ((((_e8526.x * 1597334677u) ^ (_e8526.y * 3812015801u)) ^ (_e8526.z * 2798796415u)) * 1597334677u);
                    let _e8541 = (f32(((_e8535 ^ (_e8535 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8544 = bitcast<vec3<u32>>(vec3<i32>((_e8462 + vec3<f32>(0f, 0f, 1f))));
                    let _e8553 = ((((_e8544.x * 1597334677u) ^ (_e8544.y * 3812015801u)) ^ (_e8544.z * 2798796415u)) * 1597334677u);
                    let _e8559 = (f32(((_e8553 ^ (_e8553 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8562 = bitcast<vec3<u32>>(vec3<i32>((_e8462 + vec3<f32>(1f, 0f, 1f))));
                    let _e8571 = ((((_e8562.x * 1597334677u) ^ (_e8562.y * 3812015801u)) ^ (_e8562.z * 2798796415u)) * 1597334677u);
                    let _e8577 = (f32(((_e8571 ^ (_e8571 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8580 = bitcast<vec3<u32>>(vec3<i32>((_e8462 + vec3<f32>(0f, 1f, 1f))));
                    let _e8589 = ((((_e8580.x * 1597334677u) ^ (_e8580.y * 3812015801u)) ^ (_e8580.z * 2798796415u)) * 1597334677u);
                    let _e8595 = (f32(((_e8589 ^ (_e8589 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8598 = bitcast<vec3<u32>>(vec3<i32>((_e8462 + vec3<f32>(1f, 1f, 1f))));
                    let _e8607 = ((((_e8598.x * 1597334677u) ^ (_e8598.y * 3812015801u)) ^ (_e8598.z * 2798796415u)) * 1597334677u);
                    let _e8617 = (_e8487 - _e8505);
                    let _e8619 = ((_e8617 - _e8523) + _e8541);
                    let _e8622 = (((_e8487 - _e8523) - _e8559) + _e8595);
                    let _e8624 = ((_e8617 - _e8559) + _e8577);
                    let _e8632 = ((((((((_e8486 * -0.000015259022f) + _e8505) + _e8523) - _e8541) + _e8559) - _e8577) - _e8595) + (f32(((_e8607 ^ (_e8607 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8658 = (((_e8463 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8463)) * vec3<f32>(((((_e8505 - _e8487) + (_e8619 * _e8467.y)) + (_e8624 * _e8467.z)) + ((_e8632 * _e8467.y) * _e8467.z)), ((((_e8523 - _e8487) + (_e8622 * _e8467.z)) + (_e8619 * _e8467.x)) + ((_e8632 * _e8467.z) * _e8467.x)), ((((_e8559 - _e8487) + (_e8624 * _e8467.x)) + (_e8622 * _e8467.y)) + ((_e8632 * _e8467.x) * _e8467.y))));
                    let _e8672 = (((vec4<f32>(_e8431, _e8449.x, _e8449.y, _e8449.z).yzw * (((4f * _e8454) * _e8454) * _e8454)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e8658.x, _e8658.y, _e8658.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e8234 * 2.9f))))) * ((0.25f * _e8224) * _e8236));
                    let _e8675 = dpdx(_e1452);
                    let _e8676 = dpdy(_e1452);
                    let _e8677 = cross(_e8676, _e1444);
                    let _e8679 = dot(_e8675, _e8677);
                    let _e8680 = abs(_e8679);
                    if (_e8680 < 0.00000000000000000001f) {
                        phi_42135_ = _e1444;
                        break;
                    }
                    phi_42135_ = normalize(((_e1444 * _e8680) - (((_e8677 * dot(_e8672, _e8229)) + (cross(_e1444, _e8675) * dot(_e8672, _e8230))) * sign(_e8679))));
                    break;
                }
            }
            let _e8691 = phi_42135_;
            let _e8693 = max(dot(_e8691, _e1454), 0.0001f);
            let _e8697 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2239, vec3(_e4660));
            let _e8700 = global_25.member[3u];
            let _e8702 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e8700), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e8703 = (_e8700 > 0f);
            phi_23868_ = _e8703;
            if _e8703 {
                let _e8706 = global_25.member_1[0u];
                phi_23868_ = (_e8706 > 0f);
            }
            let _e8709 = phi_23868_;
            let _e8712 = global_25.member_1[3u];
            let _e8714 = (_e8709 && (_e8712 <= 0.5f));
            if _e8709 {
                let _e8717 = global_25.member_1[1u];
                phi_42136_ = _e8717;
            } else {
                phi_42136_ = 0f;
            }
            let _e8719 = phi_42136_;
            let _e8720 = (_e8719 > 0f);
            phi_42137_ = 0f;
            if (_e8714 || _e8720) {
                let _e8722 = fwidth(_e1459);
                let _e8724 = fwidth(_e1452);
                phi_42137_ = clamp((length(_e8722) / max(length(_e8724), 0.0000001f)), 0f, 400f);
            }
            let _e8730 = phi_42137_;
            let _e8731 = max(_e8730, 2f);
            if _e8714 {
                let _e8733 = global_25.member;
                let _e8737 = global_25.member_1[0u];
                phi_42138_ = 0i;
                loop {
                    let _e8742 = phi_42138_;
                    if (_e8742 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8746 = (((_e8733.xyz * (_e8737 * 0.5f)) * _e8730) * select(1.72f, 0.52f, (_e8742 == 0i)));
                        let _e8747 = (_e8746 * 1.3556262f);
                        local_3[_e8742] = cos(_e8747);
                        local_2[_e8742] = sin(_e8747);
                        let _e8752 = (_e8746 * 2.85697f);
                        local_1[_e8742] = cos(_e8752);
                        local[_e8742] = sin(_e8752);
                        phi_42138_ = (_e8742 + 1i);
                    }
                }
            }
            if _e8714 {
                phi_42144_ = normalize(mix(_e8691, _e1459, vec3(_e8702.x)));
            } else {
                phi_42144_ = _e8691;
            }
            let _e8763 = phi_42144_;
            if _e8714 {
                phi_42146_ = normalize(mix(_e8691, _e1459, vec3((_e8702.y * 0.6f))));
            } else {
                phi_42146_ = _e8691;
            }
            let _e8770 = phi_42146_;
            if _e8714 {
                phi_42148_ = normalize(mix(_e8691, _e1459, vec3((_e8702.z * 0.4f))));
            } else {
                phi_42148_ = _e8691;
            }
            let _e8777 = phi_42148_;
            let _e8779 = dot(_e8770, _e1448);
            let _e8781 = vec3<f32>(dot(_e8763, _e1448), _e8779, dot(_e8777, _e1448));
            if _e8714 {
                let _e8782 = clamp(_e8781, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e8786 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e8782 * _e8782)), vec3<f32>(0f, 0f, 0f)));
                phi_42150_ = vec3<f32>(0f, 0f, 0f);
                phi_42149_ = 0i;
                loop {
                    let _e8788 = phi_42150_;
                    let _e8790 = phi_42149_;
                    local_101 = _e8788;
                    if (_e8790 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8795 = local_3[_e8790];
                        let _e8798 = local_2[_e8790];
                        let _e8802 = local_3[_e8790];
                        let _e8804 = local_2[_e8790];
                        let _e8812 = local_1[_e8790];
                        let _e8815 = local[_e8790];
                        let _e8819 = local_1[_e8790];
                        let _e8821 = local[_e8790];
                        phi_42150_ = (_e8788 + ((((max(_e8782, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e8782 * _e8795) - (_e8786 * _e8798)), vec3<f32>(0f, 0f, 0f)) + max(((_e8782 * _e8802) + (_e8786 * _e8804)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e8782 * _e8812) - (_e8786 * _e8815)), vec3<f32>(0f, 0f, 0f)) + max(((_e8782 * _e8819) + (_e8786 * _e8821)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e8790 == 0i))));
                        phi_42149_ = (_e8790 + 1i);
                    }
                }
                let _e8835 = local_101;
                phi_42151_ = mix(max(_e8781, vec3<f32>(0f, 0f, 0f)), _e8835, _e8702);
            } else {
                phi_42151_ = vec3(max(_e8779, 0f));
            }
            let _e8840 = phi_42151_;
            let _e8842 = ((_e8840 * _e2246) * _e2237);
            switch bitcast<i32>(0u) {
                default: {
                    let _e8845 = clamp(dot(_e8691, _e1448), 0f, 1f);
                    if (_e8845 <= 0f) {
                        phi_42158_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e8848 = clamp(dot(_e8691, _e1456), 0f, 1f);
                    let _e8858 = global_25.member_2[0u];
                    let _e8860 = clamp((_e4662 * _e8858), 0.045f, 1f);
                    let _e8861 = (_e8860 * _e8860);
                    let _e8862 = (_e8861 * _e8861);
                    let _e8863 = (_e8848 * _e8848);
                    let _e8866 = ((_e8863 * (_e8862 - 1f)) + 1f);
                    let _e8870 = (_e8693 * _e8693);
                    let _e8871 = (1f - _e8862);
                    let _e8876 = (_e8845 * _e8845);
                    let _e8884 = ((_e8862 / ((3.1415927f * _e8866) * _e8866)) * (0.5f / max(((_e8845 * sqrt(((_e8870 * _e8871) + _e8862))) + (_e8693 * sqrt(((_e8876 * _e8871) + _e8862)))), 0.00001f)));
                    let _e8887 = global_25.member_2[3u];
                    phi_42157_ = _e8884;
                    if (_e8887 > 0.5f) {
                        let _e8891 = global_25.member_2[1u];
                        let _e8893 = clamp((_e4662 * _e8891), 0.045f, 1f);
                        let _e8894 = (_e8893 * _e8893);
                        let _e8895 = (_e8894 * _e8894);
                        let _e8898 = ((_e8863 * (_e8895 - 1f)) + 1f);
                        let _e8902 = (1f - _e8895);
                        let _e8917 = global_25.member_2[2u];
                        phi_42157_ = mix(_e8884, ((_e8895 / ((3.1415927f * _e8898) * _e8898)) * (0.5f / max(((_e8845 * sqrt(((_e8870 * _e8902) + _e8895))) + (_e8693 * sqrt(((_e8876 * _e8902) + _e8895)))), 0.00001f))), _e8917);
                    }
                    let _e8920 = phi_42157_;
                    phi_42158_ = ((_e8697 + ((vec3<f32>(1f, 1f, 1f) - _e8697) * pow((1f - clamp(dot(_e1454, _e1456), 0f, 1f)), 5f))) * ((_e8920 * 3.1415927f) * _e8845));
                    break;
                }
            }
            let _e8925 = phi_42158_;
            let _e8927 = ((_e8925 * _e2246) * _e2237);
            phi_23997_ = _e8720;
            if _e8720 {
                phi_23997_ = (dot(_e1459, _e1448) < 0.1f);
            }
            let _e8931 = phi_23997_;
            phi_24003_ = _e8931;
            if _e8931 {
                phi_24003_ = (_e2245 > 0f);
            }
            let _e8934 = phi_24003_;
            phi_42458_ = _e8842;
            if _e8934 {
                if _e1462 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8938 = global.member_21[0u];
                            let _e8939 = i32(_e8938);
                            if ((_e1465 < 0.5f) || (_e8939 == 0i)) {
                                let _e8946 = global_25.member_1[1u];
                                let _e8949 = ((1200f / _e8731) / (0.6f + (6f * _e8946)));
                                let _e8951 = (-(_e8949) * _e8949);
                                phi_42238_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8951 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8951 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8951 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8951 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8951 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8951 * 0.13495277f))));
                                break;
                            }
                            let _e8976 = global.member_20;
                            let _e8981 = global.member_20[3u];
                            let _e8982 = (dot(_e8976.xyz, _e1452) + _e8981);
                            phi_42163_ = 0i;
                            loop {
                                let _e8984 = phi_42163_;
                                local_102 = _e8984;
                                local_103 = _e8984;
                                local_104 = _e8984;
                                local_105 = _e8984;
                                local_106 = _e8984;
                                local_112 = _e8984;
                                local_113 = _e8984;
                                let _e8986 = (_e8984 < (_e8939 - 1i));
                                phi_25688_ = _e8986;
                                if _e8986 {
                                    let _e8989 = global.member_16[_e8984];
                                    phi_25688_ = (_e8982 > _e8989);
                                }
                                let _e8992 = phi_25688_;
                                if _e8992 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_42163_ = (_e8984 + 1i);
                                }
                            }
                            let _e8996 = local_102;
                            let _e8998 = global.member_16[_e8996];
                            if (_e8982 > _e8998) {
                                let _e9003 = global_25.member_1[1u];
                                let _e9006 = ((1200f / _e8731) / (0.6f + (6f * _e9003)));
                                let _e9008 = (-(_e9006) * _e9006);
                                phi_42238_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9008 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9008 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9008 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9008 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9008 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9008 * 0.13495277f))));
                                break;
                            }
                            let _e9034 = local_103;
                            let _e9036 = global.member_18[_e9034];
                            let _e9040 = (_e1452 - (_e1459 * max((_e9036 * 2f), 0.004f)));
                            let _e9042 = (_e9040 + (_e1448 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e9046 = local_104;
                                    let _e9048 = global.member_14[_e9046];
                                    let _e9053 = (_e9048 * vec4<f32>(_e9042.x, _e9042.y, _e9042.z, 1f));
                                    let _e9055 = (_e9053.x < 0f);
                                    phi_25877_ = _e9055;
                                    local_111 = _e9048;
                                    local_114 = _e9048;
                                    local_115 = _e9048;
                                    local_116 = _e9048;
                                    if !(_e9055) {
                                        phi_25877_ = (_e9053.x > 1f);
                                    }
                                    let _e9059 = phi_25877_;
                                    phi_25884_ = _e9059;
                                    if !(_e9059) {
                                        phi_25884_ = (_e9053.y < 0f);
                                    }
                                    let _e9064 = phi_25884_;
                                    phi_25891_ = _e9064;
                                    if !(_e9064) {
                                        phi_25891_ = (_e9053.y > 1f);
                                    }
                                    let _e9069 = phi_25891_;
                                    if _e9069 {
                                        phi_42182_ = 1f;
                                        break;
                                    }
                                    let _e9071 = local_105;
                                    let _e9075 = local_106;
                                    let _e9081 = global.member_23;
                                    let _e9082 = _e9081.xy;
                                    let _e9083 = (vec2<f32>(f32((_e9071 & 1i)), f32((_e9075 >> bitcast<u32>(1i)))) * _e9082);
                                    let _e9085 = min(_e9053.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9089 = global.member_25[2u];
                                            local_107 = _e9089;
                                            if (_e9089 <= 0f) {
                                                let _e9093 = global.member_22[2u];
                                                phi_42165_ = _e9093;
                                                break;
                                            }
                                            let _e9096 = global.member_14[0i];
                                            let _e9116 = global.member_25[3u];
                                            phi_42165_ = max((_e9116 * (length(vec3<f32>(_e9048[0].x, _e9048[1].x, _e9048[2].x)) / length(vec3<f32>(_e9096[0].x, _e9096[1].x, _e9096[2].x)))), min(_e9116, 1f));
                                            break;
                                        }
                                    }
                                    let _e9121 = phi_42165_;
                                    let _e9124 = (_e9083 + (_e9053.xy * _e9082));
                                    let _e9126 = global.member_22;
                                    let _e9127 = _e9126.xy;
                                    let _e9128 = (_e9127 * 0.5f);
                                    let _e9129 = (_e9083 + _e9128);
                                    let _e9131 = ((_e9083 + _e9082) - _e9128);
                                    let _e9136 = vec4<f32>(_e9129.x, _e9129.y, _e9131.x, _e9131.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9139 = local_107;
                                            let _e9140 = i32(_e9139);
                                            if (_e9140 > 0i) {
                                                let _e9143 = global_3;
                                                let _e9147 = global.member_10[3u];
                                                let _e9155 = (fract((52.982918f * fract(dot((_e9143.xy + vec2((5.588238f * _e9147))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_42181_ = vec2<f32>(cos(_e9155), sin(_e9155));
                                                phi_42179_ = 0f;
                                                phi_42178_ = 0f;
                                                phi_42177_ = 0i;
                                                loop {
                                                    let _e9162 = phi_42181_;
                                                    let _e9164 = phi_42179_;
                                                    let _e9166 = phi_42178_;
                                                    let _e9168 = phi_42177_;
                                                    local_108 = _e9166;
                                                    local_109 = _e9164;
                                                    if (_e9168 < _e9140) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9172 = ((f32(_e9168) + 0.5f) * (1f / f32(_e9140)));
                                                        let _e9176 = (1f - (0.5f * _e9172));
                                                        let _e9181 = clamp((_e9124 + ((_e9162 * sqrt(_e9172)) * (_e9127 * _e9121))), _e9136.xy, _e9136.zw);
                                                        let _e9186 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9181.x, _e9181.y, _e9085).xy, _e9085);
                                                        phi_42181_ = vec2<f32>(((_e9162.x * -0.7373688f) - (_e9162.y * 0.6754903f)), ((_e9162.x * 0.6754903f) + (_e9162.y * -0.7373688f)));
                                                        phi_42179_ = (_e9164 + _e9176);
                                                        phi_42178_ = (_e9166 + (_e9176 * _e9186));
                                                        phi_42177_ = (_e9168 + 1i);
                                                    }
                                                }
                                                let _e9201 = local_108;
                                                let _e9203 = local_109;
                                                phi_42180_ = (_e9201 / _e9203);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9208 = global.member_22[2u];
                                                    let _e9209 = i32(_e9208);
                                                    if (_e9209 <= 0i) {
                                                        let _e9213 = clamp(_e9124, _e9136.xy, _e9136.zw);
                                                        let _e9218 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9213.x, _e9213.y, _e9085).xy, _e9085);
                                                        phi_42176_ = _e9218;
                                                        break;
                                                    }
                                                    let _e9220 = ((_e9124 / _e9127) + vec2<f32>(0.5f, 0.5f));
                                                    let _e9221 = floor(_e9220);
                                                    let _e9222 = (_e9220 - _e9221);
                                                    let _e9224 = (_e9209 == 1i);
                                                    if _e9224 {
                                                        let _e9225 = (_e9222 * 2f);
                                                        local_32[0i] = (vec2<f32>(3f, 3f) - _e9225);
                                                        local_32[1i] = (vec2<f32>(1f, 1f) + _e9225);
                                                        let _e9231 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(2f, 2f) - _e9222) / _e9231) - vec2<f32>(1f, 1f));
                                                        let _e9235 = local_32[1i];
                                                        local_33[1i] = ((_e9222 / _e9235) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e9239 = (_e9222 * 3f);
                                                        local_32[0i] = (vec2<f32>(4f, 4f) - _e9239);
                                                        local_32[1i] = vec2<f32>(7f, 7f);
                                                        local_32[2i] = (vec2<f32>(1f, 1f) + _e9239);
                                                        let _e9247 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(3f, 3f) - (_e9222 * 2f)) / _e9247) - vec2<f32>(2f, 2f));
                                                        let _e9252 = local_32[1i];
                                                        local_33[1i] = ((vec2<f32>(3f, 3f) + _e9222) / _e9252);
                                                        let _e9255 = local_32[2i];
                                                        local_33[2i] = ((_e9222 / _e9255) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e9260 = select(3i, 2i, _e9224);
                                                    phi_42169_ = 0f;
                                                    phi_42166_ = 0i;
                                                    loop {
                                                        let _e9262 = phi_42169_;
                                                        let _e9264 = phi_42166_;
                                                        local_110 = _e9262;
                                                        if (_e9264 < _e9260) {
                                                            phi_42175_ = _e9262;
                                                            phi_42172_ = 0i;
                                                            loop {
                                                                let _e9267 = phi_42175_;
                                                                let _e9269 = phi_42172_;
                                                                local_161 = _e9267;
                                                                if (_e9269 < _e9260) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9273 = local_33[_e9269][0u];
                                                                    let _e9276 = local_33[_e9264][1u];
                                                                    let _e9282 = clamp((_e9127 * ((_e9221 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9273, _e9276))), _e9136.xy, _e9136.zw);
                                                                    let _e9285 = local_32[_e9269][0u];
                                                                    let _e9288 = local_32[_e9264][1u];
                                                                    let _e9294 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9282.x, _e9282.y, _e9085).xy, _e9085);
                                                                    phi_42175_ = (_e9267 + ((_e9285 * _e9288) * _e9294));
                                                                    phi_42172_ = (_e9269 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15506 = local_161;
                                                            phi_42169_ = _e15506;
                                                            phi_42166_ = (_e9264 + 1i);
                                                        }
                                                    }
                                                    let _e9300 = local_110;
                                                    phi_42176_ = (_e9300 * select(0.0069444445f, 0.0625f, _e9224));
                                                    break;
                                                }
                                            }
                                            let _e9303 = phi_42176_;
                                            phi_42180_ = _e9303;
                                            break;
                                        }
                                    }
                                    let _e9305 = phi_42180_;
                                    phi_42182_ = _e9305;
                                    break;
                                }
                            }
                            let _e9307 = phi_42182_;
                            if (_e9307 <= 0f) {
                                phi_42238_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_42185_ = vec3<f32>(1f, 1f, 1f);
                            phi_42184_ = vec3<f32>(0f, 0f, 0f);
                            phi_42183_ = 0i;
                            loop {
                                let _e9310 = phi_42185_;
                                let _e9312 = phi_42184_;
                                let _e9314 = phi_42183_;
                                local_165 = _e9312;
                                if (_e9314 < 4i) {
                                    local_34 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9317 = local_34[_e9314];
                                    let _e9321 = global_25.member_1[1u];
                                    let _e9324 = ((_e9317 * 1000f) / (0.6f + (6f * _e9321)));
                                    let _e9326 = (-(_e9324) * _e9324);
                                    let _e9349 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9326 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9326 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9326 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9326 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9326 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9326 * 0.13495277f))));
                                    local_35 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9352 = local_35[_e9314];
                                    let _e9354 = (_e9040 + (_e1448 * _e9352));
                                    local_162 = _e9349;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9361 = local_111;
                                            let _e9362 = (_e9361 * vec4<f32>(_e9354.x, _e9354.y, _e9354.z, 1f));
                                            let _e9364 = (_e9362.x < 0f);
                                            phi_26406_ = _e9364;
                                            if !(_e9364) {
                                                phi_26406_ = (_e9362.x > 1f);
                                            }
                                            let _e9368 = phi_26406_;
                                            phi_26413_ = _e9368;
                                            if !(_e9368) {
                                                phi_26413_ = (_e9362.y < 0f);
                                            }
                                            let _e9373 = phi_26413_;
                                            phi_26420_ = _e9373;
                                            if !(_e9373) {
                                                phi_26420_ = (_e9362.y > 1f);
                                            }
                                            let _e9378 = phi_26420_;
                                            if _e9378 {
                                                phi_42215_ = 1f;
                                                break;
                                            }
                                            let _e9380 = local_112;
                                            let _e9384 = local_113;
                                            let _e9390 = global.member_23;
                                            let _e9391 = _e9390.xy;
                                            let _e9392 = (vec2<f32>(f32((_e9380 & 1i)), f32((_e9384 >> bitcast<u32>(1i)))) * _e9391);
                                            let _e9394 = min(_e9362.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9398 = global.member_25[2u];
                                                    local_117 = _e9398;
                                                    if (_e9398 <= 0f) {
                                                        let _e9402 = global.member_22[2u];
                                                        phi_42198_ = _e9402;
                                                        break;
                                                    }
                                                    let _e9405 = global.member_14[0i];
                                                    let _e9407 = local_114;
                                                    let _e9411 = local_115;
                                                    let _e9415 = local_116;
                                                    let _e9431 = global.member_25[3u];
                                                    phi_42198_ = max((_e9431 * (length(vec3<f32>(_e9407[0].x, _e9411[1].x, _e9415[2].x)) / length(vec3<f32>(_e9405[0].x, _e9405[1].x, _e9405[2].x)))), min(_e9431, 1f));
                                                    break;
                                                }
                                            }
                                            let _e9436 = phi_42198_;
                                            let _e9439 = (_e9392 + (_e9362.xy * _e9391));
                                            let _e9441 = global.member_22;
                                            let _e9442 = _e9441.xy;
                                            let _e9443 = (_e9442 * 0.5f);
                                            let _e9444 = (_e9392 + _e9443);
                                            let _e9446 = ((_e9392 + _e9391) - _e9443);
                                            let _e9451 = vec4<f32>(_e9444.x, _e9444.y, _e9446.x, _e9446.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9454 = local_117;
                                                    let _e9455 = i32(_e9454);
                                                    if (_e9455 > 0i) {
                                                        let _e9458 = global_3;
                                                        let _e9462 = global.member_10[3u];
                                                        let _e9470 = (fract((52.982918f * fract(dot((_e9458.xy + vec2((5.588238f * _e9462))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_42214_ = vec2<f32>(cos(_e9470), sin(_e9470));
                                                        phi_42212_ = 0f;
                                                        phi_42211_ = 0f;
                                                        phi_42210_ = 0i;
                                                        loop {
                                                            let _e9477 = phi_42214_;
                                                            let _e9479 = phi_42212_;
                                                            let _e9481 = phi_42211_;
                                                            let _e9483 = phi_42210_;
                                                            local_118 = _e9481;
                                                            local_119 = _e9479;
                                                            if (_e9483 < _e9455) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9487 = ((f32(_e9483) + 0.5f) * (1f / f32(_e9455)));
                                                                let _e9491 = (1f - (0.5f * _e9487));
                                                                let _e9496 = clamp((_e9439 + ((_e9477 * sqrt(_e9487)) * (_e9442 * _e9436))), _e9451.xy, _e9451.zw);
                                                                let _e9501 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9496.x, _e9496.y, _e9394).xy, _e9394);
                                                                phi_42214_ = vec2<f32>(((_e9477.x * -0.7373688f) - (_e9477.y * 0.6754903f)), ((_e9477.x * 0.6754903f) + (_e9477.y * -0.7373688f)));
                                                                phi_42212_ = (_e9479 + _e9491);
                                                                phi_42211_ = (_e9481 + (_e9491 * _e9501));
                                                                phi_42210_ = (_e9483 + 1i);
                                                            }
                                                        }
                                                        let _e9516 = local_118;
                                                        let _e9518 = local_119;
                                                        phi_42213_ = (_e9516 / _e9518);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e9523 = global.member_22[2u];
                                                            let _e9524 = i32(_e9523);
                                                            if (_e9524 <= 0i) {
                                                                let _e9528 = clamp(_e9439, _e9451.xy, _e9451.zw);
                                                                let _e9533 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9528.x, _e9528.y, _e9394).xy, _e9394);
                                                                phi_42209_ = _e9533;
                                                                break;
                                                            }
                                                            let _e9535 = ((_e9439 / _e9442) + vec2<f32>(0.5f, 0.5f));
                                                            let _e9536 = floor(_e9535);
                                                            let _e9537 = (_e9535 - _e9536);
                                                            let _e9539 = (_e9524 == 1i);
                                                            if _e9539 {
                                                                let _e9540 = (_e9537 * 2f);
                                                                local_30[0i] = (vec2<f32>(3f, 3f) - _e9540);
                                                                local_30[1i] = (vec2<f32>(1f, 1f) + _e9540);
                                                                let _e9546 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(2f, 2f) - _e9537) / _e9546) - vec2<f32>(1f, 1f));
                                                                let _e9550 = local_30[1i];
                                                                local_31[1i] = ((_e9537 / _e9550) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e9554 = (_e9537 * 3f);
                                                                local_30[0i] = (vec2<f32>(4f, 4f) - _e9554);
                                                                local_30[1i] = vec2<f32>(7f, 7f);
                                                                local_30[2i] = (vec2<f32>(1f, 1f) + _e9554);
                                                                let _e9562 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(3f, 3f) - (_e9537 * 2f)) / _e9562) - vec2<f32>(2f, 2f));
                                                                let _e9567 = local_30[1i];
                                                                local_31[1i] = ((vec2<f32>(3f, 3f) + _e9537) / _e9567);
                                                                let _e9570 = local_30[2i];
                                                                local_31[2i] = ((_e9537 / _e9570) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e9575 = select(3i, 2i, _e9539);
                                                            phi_42202_ = 0f;
                                                            phi_42199_ = 0i;
                                                            loop {
                                                                let _e9577 = phi_42202_;
                                                                let _e9579 = phi_42199_;
                                                                local_120 = _e9577;
                                                                if (_e9579 < _e9575) {
                                                                    phi_42208_ = _e9577;
                                                                    phi_42205_ = 0i;
                                                                    loop {
                                                                        let _e9582 = phi_42208_;
                                                                        let _e9584 = phi_42205_;
                                                                        local_164 = _e9582;
                                                                        if (_e9584 < _e9575) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9588 = local_31[_e9584][0u];
                                                                            let _e9591 = local_31[_e9579][1u];
                                                                            let _e9597 = clamp((_e9442 * ((_e9536 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9588, _e9591))), _e9451.xy, _e9451.zw);
                                                                            let _e9600 = local_30[_e9584][0u];
                                                                            let _e9603 = local_30[_e9579][1u];
                                                                            let _e9609 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9597.x, _e9597.y, _e9394).xy, _e9394);
                                                                            phi_42208_ = (_e9582 + ((_e9600 * _e9603) * _e9609));
                                                                            phi_42205_ = (_e9584 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e15540 = local_164;
                                                                    phi_42202_ = _e15540;
                                                                    phi_42199_ = (_e9579 + 1i);
                                                                }
                                                            }
                                                            let _e9615 = local_120;
                                                            phi_42209_ = (_e9615 * select(0.0069444445f, 0.0625f, _e9539));
                                                            break;
                                                        }
                                                    }
                                                    let _e9618 = phi_42209_;
                                                    phi_42213_ = _e9618;
                                                    break;
                                                }
                                            }
                                            let _e9620 = phi_42213_;
                                            phi_42215_ = _e9620;
                                            break;
                                        }
                                    }
                                    let _e9622 = phi_42215_;
                                    local_163 = (_e9312 + ((_e9310 - _e9349) * _e9622));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e15516 = local_162;
                                    phi_42185_ = _e15516;
                                    let _e15519 = local_163;
                                    phi_42184_ = _e15519;
                                    phi_42183_ = (_e9314 + 1i);
                                }
                            }
                            let _e15550 = local_165;
                            phi_42238_ = _e15550;
                            break;
                        }
                    }
                    let _e9627 = phi_42238_;
                    phi_42239_ = _e9627;
                } else {
                    let _e9631 = global_25.member_1[1u];
                    let _e9634 = ((1200f / _e8731) / (0.6f + (6f * _e9631)));
                    let _e9636 = (-(_e9634) * _e9634);
                    phi_42239_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9636 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9636 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9636 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9636 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9636 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9636 * 0.13495277f))));
                }
                let _e9661 = phi_42239_;
                let _e9662 = dot(_e1459, _e1448);
                phi_42458_ = (_e8842 + ((_e9661 * _e2246) * (((smoothstep(0.1f, -0.3f, _e9662) * clamp((0.3f - _e9662), 0f, 1f)) * _e8719) * 2f)));
            }
            let _e9673 = phi_42458_;
            let _e9676 = global.member_13[3u];
            phi_42492_ = _e8927;
            phi_42457_ = _e9673;
            if (_e9676 > 0.5f) {
                let _e9679 = global.member_11;
                let _e9684 = global.member_11[3u];
                let _e9686 = global_3;
                let _e9687 = _e9686.xy;
                let _e9689 = global.member_12;
                let _e9694 = global.member_13;
                let _e9697 = clamp(floor((_e9687 * _e9689.xy)), vec2<f32>(0f, 0f), (_e9694.xy - vec2<f32>(1f, 1f)));
                let _e9702 = global.member_12[2u];
                let _e9706 = global.member_12[3u];
                let _e9711 = global.member_13[2u];
                let _e9716 = global.member_13[1u];
                let _e9722 = global.member_13[0u];
                let _e9726 = u32(((((clamp(floor(((log2(max((dot(_e9679.xyz, _e1452) + _e9684), 0.000001f)) * _e9702) + _e9706)), 0f, (_e9711 - 1f)) * _e9716) + _e9697.y) * _e9722) + _e9697.x));
                let _e9733 = global_23.member[(_e9726 >> bitcast<u32>(2i))][(_e9726 & 3u)];
                let _e9734 = (_e9733 & 65535u);
                phi_42523_ = _e8927;
                phi_42459_ = _e9673;
                phi_42271_ = _e9734;
                loop {
                    let _e9738 = phi_42523_;
                    let _e9740 = phi_42459_;
                    let _e9742 = phi_42271_;
                    local_177 = _e9738;
                    local_178 = _e9740;
                    if (_e9742 < (_e9734 + (_e9733 >> bitcast<u32>(16i)))) {
                        let _e9745 = (_e9742 / 3u);
                        let _e9752 = global_24.member[(_e9745 >> bitcast<u32>(2i))][(_e9745 & 3u)];
                        let _e9758 = ((_e9752 >> bitcast<u32>(((_e9742 - (_e9745 * 3u)) * 10u))) & 1023u);
                        let _e9761 = global_19.member[_e9758];
                        let _e9763 = (_e9761.xyz - _e1452);
                        let _e9764 = dot(_e9763, _e9763);
                        let _e9766 = (_e9764 * _e9761.w);
                        let _e9769 = clamp((1f - (_e9766 * _e9766)), 0f, 1f);
                        let _e9772 = (_e9763 * inverseSqrt(max(_e9764, 0.00000001f)));
                        let _e9775 = global_21.member[_e9758];
                        let _e9778 = global_22.member[_e9758];
                        let _e9786 = clamp(((dot(-(_e9772), _e9778.xyz) * _e9775.w) + _e9778.w), 0f, 1f);
                        let _e9793 = (_e9775.xyz * ((((_e9769 * _e9769) * _e9786) * _e9786) / max(_e9764, 0.0001f)));
                        if _e1462 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e9797 = global.member_21[2u];
                                    let _e9798 = u32(_e9797);
                                    if (_e9758 < _e9798) {
                                        let _e9802 = global.member_26[_e9758];
                                        let _e9805 = global.member_15[_e9758];
                                        let _e9814 = (_e9802.z * max((_e9805 * vec4<f32>(_e1452.x, _e1452.y, _e1452.z, 1f)).w, 0f));
                                        let _e9817 = global.member_25[0u];
                                        let _e9823 = global.member_25[1u];
                                        let _e9826 = ((_e1452 + (_e1459 * (_e9814 * _e9817))) + (_e9772 * (_e9814 * _e9823)));
                                        let _e9831 = (_e9805 * vec4<f32>(_e9826.x, _e9826.y, _e9826.z, 1f));
                                        if (_e9831.w <= 0f) {
                                            phi_42586_ = 1f;
                                            break;
                                        }
                                        let _e9836 = (_e9831.xyz / vec3(_e9831.w));
                                        let _e9838 = (_e9836.x < 0f);
                                        phi_27165_ = _e9838;
                                        if !(_e9838) {
                                            phi_27165_ = (_e9836.x > 1f);
                                        }
                                        let _e9842 = phi_27165_;
                                        phi_27172_ = _e9842;
                                        if !(_e9842) {
                                            phi_27172_ = (_e9836.y < 0f);
                                        }
                                        let _e9847 = phi_27172_;
                                        phi_27179_ = _e9847;
                                        if !(_e9847) {
                                            phi_27179_ = (_e9836.y > 1f);
                                        }
                                        let _e9852 = phi_27179_;
                                        phi_27186_ = _e9852;
                                        if !(_e9852) {
                                            phi_27186_ = (_e9836.z > 1f);
                                        }
                                        let _e9857 = phi_27186_;
                                        if _e9857 {
                                            phi_42586_ = 1f;
                                            break;
                                        }
                                        let _e9860 = _e9802.xy;
                                        let _e9862 = global.member_23;
                                        let _e9863 = _e9862.zw;
                                        let _e9866 = global.member_25[3u];
                                        let _e9868 = (_e9860 + (_e9836.xy * _e9863));
                                        let _e9870 = global.member_22;
                                        let _e9871 = _e9870.xy;
                                        let _e9872 = (_e9871 * 0.5f);
                                        let _e9873 = (_e9860 + _e9872);
                                        let _e9875 = ((_e9860 + _e9863) - _e9872);
                                        let _e9880 = vec4<f32>(_e9873.x, _e9873.y, _e9875.x, _e9875.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e9884 = global.member_25[2u];
                                                let _e9885 = i32(_e9884);
                                                if (_e9885 > 0i) {
                                                    let _e9890 = global.member_10[3u];
                                                    let _e9898 = (fract((52.982918f * fract(dot((_e9687 + vec2((5.588238f * _e9890))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_42585_ = vec2<f32>(cos(_e9898), sin(_e9898));
                                                    phi_42583_ = 0f;
                                                    phi_42582_ = 0f;
                                                    phi_42581_ = 0i;
                                                    loop {
                                                        let _e9905 = phi_42585_;
                                                        let _e9907 = phi_42583_;
                                                        let _e9909 = phi_42582_;
                                                        let _e9911 = phi_42581_;
                                                        local_121 = _e9909;
                                                        local_122 = _e9907;
                                                        if (_e9911 < _e9885) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9915 = ((f32(_e9911) + 0.5f) * (1f / f32(_e9885)));
                                                            let _e9919 = (1f - (0.5f * _e9915));
                                                            let _e9924 = clamp((_e9868 + ((_e9905 * sqrt(_e9915)) * (_e9871 * _e9866))), _e9880.xy, _e9880.zw);
                                                            let _e9929 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9924.x, _e9924.y, _e9836.z).xy, _e9836.z);
                                                            phi_42585_ = vec2<f32>(((_e9905.x * -0.7373688f) - (_e9905.y * 0.6754903f)), ((_e9905.x * 0.6754903f) + (_e9905.y * -0.7373688f)));
                                                            phi_42583_ = (_e9907 + _e9919);
                                                            phi_42582_ = (_e9909 + (_e9919 * _e9929));
                                                            phi_42581_ = (_e9911 + 1i);
                                                        }
                                                    }
                                                    let _e9944 = local_121;
                                                    let _e9946 = local_122;
                                                    phi_42584_ = (_e9944 / _e9946);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e9951 = global.member_22[2u];
                                                        let _e9952 = i32(_e9951);
                                                        if (_e9952 <= 0i) {
                                                            let _e9956 = clamp(_e9868, _e9880.xy, _e9880.zw);
                                                            let _e9961 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9956.x, _e9956.y, _e9836.z).xy, _e9836.z);
                                                            phi_42580_ = _e9961;
                                                            break;
                                                        }
                                                        let _e9963 = ((_e9868 / _e9871) + vec2<f32>(0.5f, 0.5f));
                                                        let _e9964 = floor(_e9963);
                                                        let _e9965 = (_e9963 - _e9964);
                                                        let _e9967 = (_e9952 == 1i);
                                                        if _e9967 {
                                                            let _e9968 = (_e9965 * 2f);
                                                            local_26[0i] = (vec2<f32>(3f, 3f) - _e9968);
                                                            local_26[1i] = (vec2<f32>(1f, 1f) + _e9968);
                                                            let _e9974 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(2f, 2f) - _e9965) / _e9974) - vec2<f32>(1f, 1f));
                                                            let _e9978 = local_26[1i];
                                                            local_27[1i] = ((_e9965 / _e9978) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e9982 = (_e9965 * 3f);
                                                            local_26[0i] = (vec2<f32>(4f, 4f) - _e9982);
                                                            local_26[1i] = vec2<f32>(7f, 7f);
                                                            local_26[2i] = (vec2<f32>(1f, 1f) + _e9982);
                                                            let _e9990 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(3f, 3f) - (_e9965 * 2f)) / _e9990) - vec2<f32>(2f, 2f));
                                                            let _e9995 = local_26[1i];
                                                            local_27[1i] = ((vec2<f32>(3f, 3f) + _e9965) / _e9995);
                                                            let _e9998 = local_26[2i];
                                                            local_27[2i] = ((_e9965 / _e9998) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e10003 = select(3i, 2i, _e9967);
                                                        phi_42573_ = 0f;
                                                        phi_42570_ = 0i;
                                                        loop {
                                                            let _e10005 = phi_42573_;
                                                            let _e10007 = phi_42570_;
                                                            local_123 = _e10005;
                                                            if (_e10007 < _e10003) {
                                                                phi_42579_ = _e10005;
                                                                phi_42576_ = 0i;
                                                                loop {
                                                                    let _e10010 = phi_42579_;
                                                                    let _e10012 = phi_42576_;
                                                                    local_168 = _e10010;
                                                                    if (_e10012 < _e10003) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e10016 = local_27[_e10012][0u];
                                                                        let _e10019 = local_27[_e10007][1u];
                                                                        let _e10025 = clamp((_e9871 * ((_e9964 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10016, _e10019))), _e9880.xy, _e9880.zw);
                                                                        let _e10028 = local_26[_e10012][0u];
                                                                        let _e10031 = local_26[_e10007][1u];
                                                                        let _e10037 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10025.x, _e10025.y, _e9836.z).xy, _e9836.z);
                                                                        phi_42579_ = (_e10010 + ((_e10028 * _e10031) * _e10037));
                                                                        phi_42576_ = (_e10012 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e15572 = local_168;
                                                                phi_42573_ = _e15572;
                                                                phi_42570_ = (_e10007 + 1i);
                                                            }
                                                        }
                                                        let _e10043 = local_123;
                                                        phi_42580_ = (_e10043 * select(0.0069444445f, 0.0625f, _e9967));
                                                        break;
                                                    }
                                                }
                                                let _e10046 = phi_42580_;
                                                phi_42584_ = _e10046;
                                                break;
                                            }
                                        }
                                        let _e10048 = phi_42584_;
                                        phi_42586_ = _e10048;
                                        break;
                                    }
                                    let _e10049 = (_e9758 - _e9798);
                                    let _e10052 = global.member_21[3u];
                                    if (_e10049 >= u32(_e10052)) {
                                        phi_42586_ = 1f;
                                        break;
                                    }
                                    let _e10057 = global.member_27[_e10049];
                                    let _e10060 = global.member_28[_e10049];
                                    let _e10062 = _e10057.xyz;
                                    let _e10065 = (_e10057.w * length((_e1452 - _e10062)));
                                    let _e10068 = global.member_25[0u];
                                    let _e10074 = global.member_25[1u];
                                    let _e10078 = (((_e1452 + (_e1459 * (_e10065 * _e10068))) + (_e9772 * (_e10065 * _e10074))) - _e10062);
                                    let _e10079 = abs(_e10078);
                                    let _e10082 = (_e10079.x >= _e10079.y);
                                    phi_27258_ = _e10082;
                                    if _e10082 {
                                        phi_27258_ = (_e10079.x >= _e10079.z);
                                    }
                                    let _e10086 = phi_27258_;
                                    if _e10086 {
                                        phi_42552_ = select(1i, 0i, (_e10078.x > 0f));
                                        phi_42550_ = _e10079.x;
                                    } else {
                                        let _e10091 = (_e10079.y >= _e10079.z);
                                        if _e10091 {
                                            phi_42553_ = select(3i, 2i, (_e10078.y > 0f));
                                        } else {
                                            phi_42553_ = select(5i, 4i, (_e10078.z > 0f));
                                        }
                                        let _e10099 = phi_42553_;
                                        phi_42552_ = _e10099;
                                        phi_42550_ = select(_e10079.z, _e10079.y, _e10091);
                                    }
                                    let _e10102 = phi_42552_;
                                    let _e10104 = phi_42550_;
                                    if (_e10104 <= 0f) {
                                        phi_42586_ = 1f;
                                        break;
                                    }
                                    local_28 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e10107 = local_28[_e10102];
                                    local_29 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e10110 = local_29[_e10102];
                                    let _e10115 = global.member_24[2u];
                                    let _e10118 = (vec2<f32>(dot(_e10078, _e10107), dot(_e10078, _e10110)) / vec2((_e10104 * _e10115)));
                                    let _e10122 = (_e10060.z + (_e10060.w / _e10104));
                                    if (_e10122 > 1f) {
                                        phi_42586_ = 1f;
                                        break;
                                    }
                                    let _e10137 = global.member_24;
                                    let _e10138 = _e10137.xy;
                                    let _e10140 = (_e10060.xy + (vec2<f32>(f32((_e10102 - (i32(floor((f32(_e10102) / f32(3i)))) * 3i))), f32((_e10102 / 3i))) * _e10138));
                                    let _e10150 = global.member_25[3u];
                                    let _e10152 = (_e10140 + (vec2<f32>((0.5f + (0.5f * _e10118.x)), (0.5f - (0.5f * _e10118.y))) * _e10138));
                                    let _e10154 = global.member_22;
                                    let _e10155 = _e10154.xy;
                                    let _e10156 = (_e10155 * 0.5f);
                                    let _e10157 = (_e10140 + _e10156);
                                    let _e10159 = ((_e10140 + _e10138) - _e10156);
                                    let _e10164 = vec4<f32>(_e10157.x, _e10157.y, _e10159.x, _e10159.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e10168 = global.member_25[2u];
                                            let _e10169 = i32(_e10168);
                                            if (_e10169 > 0i) {
                                                let _e10174 = global.member_10[3u];
                                                let _e10182 = (fract((52.982918f * fract(dot((_e9687 + vec2((5.588238f * _e10174))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_42569_ = vec2<f32>(cos(_e10182), sin(_e10182));
                                                phi_42567_ = 0f;
                                                phi_42566_ = 0f;
                                                phi_42565_ = 0i;
                                                loop {
                                                    let _e10189 = phi_42569_;
                                                    let _e10191 = phi_42567_;
                                                    let _e10193 = phi_42566_;
                                                    let _e10195 = phi_42565_;
                                                    local_124 = _e10193;
                                                    local_125 = _e10191;
                                                    if (_e10195 < _e10169) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10199 = ((f32(_e10195) + 0.5f) * (1f / f32(_e10169)));
                                                        let _e10203 = (1f - (0.5f * _e10199));
                                                        let _e10208 = clamp((_e10152 + ((_e10189 * sqrt(_e10199)) * (_e10155 * _e10150))), _e10164.xy, _e10164.zw);
                                                        let _e10213 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10208.x, _e10208.y, _e10122).xy, _e10122);
                                                        phi_42569_ = vec2<f32>(((_e10189.x * -0.7373688f) - (_e10189.y * 0.6754903f)), ((_e10189.x * 0.6754903f) + (_e10189.y * -0.7373688f)));
                                                        phi_42567_ = (_e10191 + _e10203);
                                                        phi_42566_ = (_e10193 + (_e10203 * _e10213));
                                                        phi_42565_ = (_e10195 + 1i);
                                                    }
                                                }
                                                let _e10228 = local_124;
                                                let _e10230 = local_125;
                                                phi_42568_ = (_e10228 / _e10230);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e10235 = global.member_22[2u];
                                                    let _e10236 = i32(_e10235);
                                                    if (_e10236 <= 0i) {
                                                        let _e10240 = clamp(_e10152, _e10164.xy, _e10164.zw);
                                                        let _e10245 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10240.x, _e10240.y, _e10122).xy, _e10122);
                                                        phi_42564_ = _e10245;
                                                        break;
                                                    }
                                                    let _e10247 = ((_e10152 / _e10155) + vec2<f32>(0.5f, 0.5f));
                                                    let _e10248 = floor(_e10247);
                                                    let _e10249 = (_e10247 - _e10248);
                                                    let _e10251 = (_e10236 == 1i);
                                                    if _e10251 {
                                                        let _e10252 = (_e10249 * 2f);
                                                        local_24[0i] = (vec2<f32>(3f, 3f) - _e10252);
                                                        local_24[1i] = (vec2<f32>(1f, 1f) + _e10252);
                                                        let _e10258 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(2f, 2f) - _e10249) / _e10258) - vec2<f32>(1f, 1f));
                                                        let _e10262 = local_24[1i];
                                                        local_25[1i] = ((_e10249 / _e10262) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e10266 = (_e10249 * 3f);
                                                        local_24[0i] = (vec2<f32>(4f, 4f) - _e10266);
                                                        local_24[1i] = vec2<f32>(7f, 7f);
                                                        local_24[2i] = (vec2<f32>(1f, 1f) + _e10266);
                                                        let _e10274 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(3f, 3f) - (_e10249 * 2f)) / _e10274) - vec2<f32>(2f, 2f));
                                                        let _e10279 = local_24[1i];
                                                        local_25[1i] = ((vec2<f32>(3f, 3f) + _e10249) / _e10279);
                                                        let _e10282 = local_24[2i];
                                                        local_25[2i] = ((_e10249 / _e10282) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e10287 = select(3i, 2i, _e10251);
                                                    phi_42557_ = 0f;
                                                    phi_42554_ = 0i;
                                                    loop {
                                                        let _e10289 = phi_42557_;
                                                        let _e10291 = phi_42554_;
                                                        local_126 = _e10289;
                                                        if (_e10291 < _e10287) {
                                                            phi_42563_ = _e10289;
                                                            phi_42560_ = 0i;
                                                            loop {
                                                                let _e10294 = phi_42563_;
                                                                let _e10296 = phi_42560_;
                                                                local_169 = _e10294;
                                                                if (_e10296 < _e10287) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10300 = local_25[_e10296][0u];
                                                                    let _e10303 = local_25[_e10291][1u];
                                                                    let _e10309 = clamp((_e10155 * ((_e10248 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10300, _e10303))), _e10164.xy, _e10164.zw);
                                                                    let _e10312 = local_24[_e10296][0u];
                                                                    let _e10315 = local_24[_e10291][1u];
                                                                    let _e10321 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10309.x, _e10309.y, _e10122).xy, _e10122);
                                                                    phi_42563_ = (_e10294 + ((_e10312 * _e10315) * _e10321));
                                                                    phi_42560_ = (_e10296 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15591 = local_169;
                                                            phi_42557_ = _e15591;
                                                            phi_42554_ = (_e10291 + 1i);
                                                        }
                                                    }
                                                    let _e10327 = local_126;
                                                    phi_42564_ = (_e10327 * select(0.0069444445f, 0.0625f, _e10251));
                                                    break;
                                                }
                                            }
                                            let _e10330 = phi_42564_;
                                            phi_42568_ = _e10330;
                                            break;
                                        }
                                    }
                                    let _e10332 = phi_42568_;
                                    phi_42586_ = _e10332;
                                    break;
                                }
                            }
                            let _e10334 = phi_42586_;
                            phi_42587_ = _e10334;
                        } else {
                            phi_42587_ = 1f;
                        }
                        let _e10336 = phi_42587_;
                        let _e10338 = dot(_e8770, _e9772);
                        let _e10340 = vec3<f32>(dot(_e8763, _e9772), _e10338, dot(_e8777, _e9772));
                        if _e8714 {
                            let _e10341 = clamp(_e10340, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e10345 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e10341 * _e10341)), vec3<f32>(0f, 0f, 0f)));
                            phi_42589_ = vec3<f32>(0f, 0f, 0f);
                            phi_42588_ = 0i;
                            loop {
                                let _e10347 = phi_42589_;
                                let _e10349 = phi_42588_;
                                local_127 = _e10347;
                                if (_e10349 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e10354 = local_3[_e10349];
                                    let _e10357 = local_2[_e10349];
                                    let _e10361 = local_3[_e10349];
                                    let _e10363 = local_2[_e10349];
                                    let _e10371 = local_1[_e10349];
                                    let _e10374 = local[_e10349];
                                    let _e10378 = local_1[_e10349];
                                    let _e10380 = local[_e10349];
                                    phi_42589_ = (_e10347 + ((((max(_e10341, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e10341 * _e10354) - (_e10345 * _e10357)), vec3<f32>(0f, 0f, 0f)) + max(((_e10341 * _e10361) + (_e10345 * _e10363)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e10341 * _e10371) - (_e10345 * _e10374)), vec3<f32>(0f, 0f, 0f)) + max(((_e10341 * _e10378) + (_e10345 * _e10380)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e10349 == 0i))));
                                    phi_42588_ = (_e10349 + 1i);
                                }
                            }
                            let _e10394 = local_127;
                            phi_42590_ = mix(max(_e10340, vec3<f32>(0f, 0f, 0f)), _e10394, _e8702);
                        } else {
                            phi_42590_ = vec3(max(_e10338, 0f));
                        }
                        let _e10399 = phi_42590_;
                        let _e10402 = (_e9740 + ((_e10399 * _e9793) * _e10336));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e10405 = normalize((_e9772 + _e1454));
                                let _e10407 = clamp(dot(_e8691, _e9772), 0f, 1f);
                                if (_e10407 <= 0f) {
                                    phi_42638_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e10410 = clamp(dot(_e8691, _e10405), 0f, 1f);
                                let _e10420 = global_25.member_2[0u];
                                let _e10422 = clamp((_e4662 * _e10420), 0.045f, 1f);
                                let _e10423 = (_e10422 * _e10422);
                                let _e10424 = (_e10423 * _e10423);
                                let _e10425 = (_e10410 * _e10410);
                                let _e10428 = ((_e10425 * (_e10424 - 1f)) + 1f);
                                let _e10432 = (_e8693 * _e8693);
                                let _e10433 = (1f - _e10424);
                                let _e10438 = (_e10407 * _e10407);
                                let _e10446 = ((_e10424 / ((3.1415927f * _e10428) * _e10428)) * (0.5f / max(((_e10407 * sqrt(((_e10432 * _e10433) + _e10424))) + (_e8693 * sqrt(((_e10438 * _e10433) + _e10424)))), 0.00001f)));
                                let _e10449 = global_25.member_2[3u];
                                phi_42637_ = _e10446;
                                if (_e10449 > 0.5f) {
                                    let _e10453 = global_25.member_2[1u];
                                    let _e10455 = clamp((_e4662 * _e10453), 0.045f, 1f);
                                    let _e10456 = (_e10455 * _e10455);
                                    let _e10457 = (_e10456 * _e10456);
                                    let _e10460 = ((_e10425 * (_e10457 - 1f)) + 1f);
                                    let _e10464 = (1f - _e10457);
                                    let _e10479 = global_25.member_2[2u];
                                    phi_42637_ = mix(_e10446, ((_e10457 / ((3.1415927f * _e10460) * _e10460)) * (0.5f / max(((_e10407 * sqrt(((_e10432 * _e10464) + _e10457))) + (_e8693 * sqrt(((_e10438 * _e10464) + _e10457)))), 0.00001f))), _e10479);
                                }
                                let _e10482 = phi_42637_;
                                phi_42638_ = ((_e8697 + ((vec3<f32>(1f, 1f, 1f) - _e8697) * pow((1f - clamp(dot(_e1454, _e10405), 0f, 1f)), 5f))) * ((_e10482 * 3.1415927f) * _e10407));
                                break;
                            }
                        }
                        let _e10487 = phi_42638_;
                        local_166 = (_e9738 + ((_e10487 * _e9793) * _e10336));
                        phi_24115_ = _e8720;
                        if _e8720 {
                            phi_24115_ = (dot(_e1459, _e9772) < 0.1f);
                        }
                        let _e10494 = phi_24115_;
                        phi_44624_ = _e10402;
                        if _e10494 {
                            if _e1462 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e10498 = global.member_21[2u];
                                        let _e10501 = global.member_21[3u];
                                        if (_e9758 >= u32((_e10498 + _e10501))) {
                                            let _e10508 = global_25.member_1[1u];
                                            let _e10511 = ((1200f / _e8731) / (0.6f + (6f * _e10508)));
                                            let _e10513 = (-(_e10511) * _e10511);
                                            phi_42781_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10513 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10513 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10513 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10513 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10513 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10513 * 0.13495277f))));
                                            break;
                                        }
                                        let _e10538 = (_e1452 - (_e1459 * 0.004f));
                                        let _e10540 = (_e10538 + (_e9772 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e10542 = u32(_e10498);
                                                let _e10543 = (_e9758 < _e10542);
                                                local_134 = _e10543;
                                                local_138 = _e10542;
                                                if _e10543 {
                                                    let _e10546 = global.member_26[_e9758];
                                                    let _e10549 = global.member_15[_e9758];
                                                    let _e10558 = (_e10546.z * max((_e10549 * vec4<f32>(_e10540.x, _e10540.y, _e10540.z, 1f)).w, 0f));
                                                    let _e10561 = global.member_25[0u];
                                                    let _e10567 = global.member_25[1u];
                                                    let _e10570 = ((_e10540 + (_e1459 * (_e10558 * _e10561))) + (_e9772 * (_e10558 * _e10567)));
                                                    let _e10575 = (_e10549 * vec4<f32>(_e10570.x, _e10570.y, _e10570.z, 1f));
                                                    if (_e10575.w <= 0f) {
                                                        phi_42700_ = 1f;
                                                        break;
                                                    }
                                                    let _e10580 = (_e10575.xyz / vec3(_e10575.w));
                                                    let _e10582 = (_e10580.x < 0f);
                                                    phi_28632_ = _e10582;
                                                    if !(_e10582) {
                                                        phi_28632_ = (_e10580.x > 1f);
                                                    }
                                                    let _e10586 = phi_28632_;
                                                    phi_28639_ = _e10586;
                                                    if !(_e10586) {
                                                        phi_28639_ = (_e10580.y < 0f);
                                                    }
                                                    let _e10591 = phi_28639_;
                                                    phi_28646_ = _e10591;
                                                    if !(_e10591) {
                                                        phi_28646_ = (_e10580.y > 1f);
                                                    }
                                                    let _e10596 = phi_28646_;
                                                    phi_28653_ = _e10596;
                                                    if !(_e10596) {
                                                        phi_28653_ = (_e10580.z > 1f);
                                                    }
                                                    let _e10601 = phi_28653_;
                                                    if _e10601 {
                                                        phi_42700_ = 1f;
                                                        break;
                                                    }
                                                    let _e10604 = _e10546.xy;
                                                    let _e10606 = global.member_23;
                                                    let _e10607 = _e10606.zw;
                                                    let _e10610 = global.member_25[3u];
                                                    let _e10612 = (_e10604 + (_e10580.xy * _e10607));
                                                    let _e10614 = global.member_22;
                                                    let _e10615 = _e10614.xy;
                                                    let _e10616 = (_e10615 * 0.5f);
                                                    let _e10617 = (_e10604 + _e10616);
                                                    let _e10619 = ((_e10604 + _e10607) - _e10616);
                                                    let _e10624 = vec4<f32>(_e10617.x, _e10617.y, _e10619.x, _e10619.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e10628 = global.member_25[2u];
                                                            let _e10629 = i32(_e10628);
                                                            if (_e10629 > 0i) {
                                                                let _e10634 = global.member_10[3u];
                                                                let _e10642 = (fract((52.982918f * fract(dot((_e9687 + vec2((5.588238f * _e10634))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_42699_ = vec2<f32>(cos(_e10642), sin(_e10642));
                                                                phi_42697_ = 0f;
                                                                phi_42696_ = 0f;
                                                                phi_42695_ = 0i;
                                                                loop {
                                                                    let _e10649 = phi_42699_;
                                                                    let _e10651 = phi_42697_;
                                                                    let _e10653 = phi_42696_;
                                                                    let _e10655 = phi_42695_;
                                                                    local_128 = _e10653;
                                                                    local_129 = _e10651;
                                                                    if (_e10655 < _e10629) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e10659 = ((f32(_e10655) + 0.5f) * (1f / f32(_e10629)));
                                                                        let _e10663 = (1f - (0.5f * _e10659));
                                                                        let _e10668 = clamp((_e10612 + ((_e10649 * sqrt(_e10659)) * (_e10615 * _e10610))), _e10624.xy, _e10624.zw);
                                                                        let _e10673 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10668.x, _e10668.y, _e10580.z).xy, _e10580.z);
                                                                        phi_42699_ = vec2<f32>(((_e10649.x * -0.7373688f) - (_e10649.y * 0.6754903f)), ((_e10649.x * 0.6754903f) + (_e10649.y * -0.7373688f)));
                                                                        phi_42697_ = (_e10651 + _e10663);
                                                                        phi_42696_ = (_e10653 + (_e10663 * _e10673));
                                                                        phi_42695_ = (_e10655 + 1i);
                                                                    }
                                                                }
                                                                let _e10688 = local_128;
                                                                let _e10690 = local_129;
                                                                phi_42698_ = (_e10688 / _e10690);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e10695 = global.member_22[2u];
                                                                    let _e10696 = i32(_e10695);
                                                                    if (_e10696 <= 0i) {
                                                                        let _e10700 = clamp(_e10612, _e10624.xy, _e10624.zw);
                                                                        let _e10705 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10700.x, _e10700.y, _e10580.z).xy, _e10580.z);
                                                                        phi_42694_ = _e10705;
                                                                        break;
                                                                    }
                                                                    let _e10707 = ((_e10612 / _e10615) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e10708 = floor(_e10707);
                                                                    let _e10709 = (_e10707 - _e10708);
                                                                    let _e10711 = (_e10696 == 1i);
                                                                    if _e10711 {
                                                                        let _e10712 = (_e10709 * 2f);
                                                                        local_18[0i] = (vec2<f32>(3f, 3f) - _e10712);
                                                                        local_18[1i] = (vec2<f32>(1f, 1f) + _e10712);
                                                                        let _e10718 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(2f, 2f) - _e10709) / _e10718) - vec2<f32>(1f, 1f));
                                                                        let _e10722 = local_18[1i];
                                                                        local_19[1i] = ((_e10709 / _e10722) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e10726 = (_e10709 * 3f);
                                                                        local_18[0i] = (vec2<f32>(4f, 4f) - _e10726);
                                                                        local_18[1i] = vec2<f32>(7f, 7f);
                                                                        local_18[2i] = (vec2<f32>(1f, 1f) + _e10726);
                                                                        let _e10734 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(3f, 3f) - (_e10709 * 2f)) / _e10734) - vec2<f32>(2f, 2f));
                                                                        let _e10739 = local_18[1i];
                                                                        local_19[1i] = ((vec2<f32>(3f, 3f) + _e10709) / _e10739);
                                                                        let _e10742 = local_18[2i];
                                                                        local_19[2i] = ((_e10709 / _e10742) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e10747 = select(3i, 2i, _e10711);
                                                                    phi_42687_ = 0f;
                                                                    phi_42684_ = 0i;
                                                                    loop {
                                                                        let _e10749 = phi_42687_;
                                                                        let _e10751 = phi_42684_;
                                                                        local_130 = _e10749;
                                                                        if (_e10751 < _e10747) {
                                                                            phi_42693_ = _e10749;
                                                                            phi_42690_ = 0i;
                                                                            loop {
                                                                                let _e10754 = phi_42693_;
                                                                                let _e10756 = phi_42690_;
                                                                                local_170 = _e10754;
                                                                                if (_e10756 < _e10747) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e10760 = local_19[_e10756][0u];
                                                                                    let _e10763 = local_19[_e10751][1u];
                                                                                    let _e10769 = clamp((_e10615 * ((_e10708 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10760, _e10763))), _e10624.xy, _e10624.zw);
                                                                                    let _e10772 = local_18[_e10756][0u];
                                                                                    let _e10775 = local_18[_e10751][1u];
                                                                                    let _e10781 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10769.x, _e10769.y, _e10580.z).xy, _e10580.z);
                                                                                    phi_42693_ = (_e10754 + ((_e10772 * _e10775) * _e10781));
                                                                                    phi_42690_ = (_e10756 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e15619 = local_170;
                                                                            phi_42687_ = _e15619;
                                                                            phi_42684_ = (_e10751 + 1i);
                                                                        }
                                                                    }
                                                                    let _e10787 = local_130;
                                                                    phi_42694_ = (_e10787 * select(0.0069444445f, 0.0625f, _e10711));
                                                                    break;
                                                                }
                                                            }
                                                            let _e10790 = phi_42694_;
                                                            phi_42698_ = _e10790;
                                                            break;
                                                        }
                                                    }
                                                    let _e10792 = phi_42698_;
                                                    phi_42700_ = _e10792;
                                                    break;
                                                }
                                                let _e10793 = (_e9758 - _e10542);
                                                if (_e10793 >= u32(_e10501)) {
                                                    phi_42700_ = 1f;
                                                    break;
                                                }
                                                let _e10798 = global.member_27[_e10793];
                                                let _e10801 = global.member_28[_e10793];
                                                let _e10803 = _e10798.xyz;
                                                let _e10806 = (_e10798.w * length((_e10540 - _e10803)));
                                                let _e10809 = global.member_25[0u];
                                                let _e10815 = global.member_25[1u];
                                                let _e10819 = (((_e10540 + (_e1459 * (_e10806 * _e10809))) + (_e9772 * (_e10806 * _e10815))) - _e10803);
                                                let _e10820 = abs(_e10819);
                                                let _e10823 = (_e10820.x >= _e10820.y);
                                                phi_28725_ = _e10823;
                                                if _e10823 {
                                                    phi_28725_ = (_e10820.x >= _e10820.z);
                                                }
                                                let _e10827 = phi_28725_;
                                                if _e10827 {
                                                    phi_42666_ = select(1i, 0i, (_e10819.x > 0f));
                                                    phi_42664_ = _e10820.x;
                                                } else {
                                                    let _e10832 = (_e10820.y >= _e10820.z);
                                                    if _e10832 {
                                                        phi_42667_ = select(3i, 2i, (_e10819.y > 0f));
                                                    } else {
                                                        phi_42667_ = select(5i, 4i, (_e10819.z > 0f));
                                                    }
                                                    let _e10840 = phi_42667_;
                                                    phi_42666_ = _e10840;
                                                    phi_42664_ = select(_e10820.z, _e10820.y, _e10832);
                                                }
                                                let _e10843 = phi_42666_;
                                                let _e10845 = phi_42664_;
                                                if (_e10845 <= 0f) {
                                                    phi_42700_ = 1f;
                                                    break;
                                                }
                                                local_20 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e10848 = local_20[_e10843];
                                                local_21 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e10851 = local_21[_e10843];
                                                let _e10856 = global.member_24[2u];
                                                let _e10859 = (vec2<f32>(dot(_e10819, _e10848), dot(_e10819, _e10851)) / vec2((_e10845 * _e10856)));
                                                let _e10863 = (_e10801.z + (_e10801.w / _e10845));
                                                if (_e10863 > 1f) {
                                                    phi_42700_ = 1f;
                                                    break;
                                                }
                                                let _e10878 = global.member_24;
                                                let _e10879 = _e10878.xy;
                                                let _e10881 = (_e10801.xy + (vec2<f32>(f32((_e10843 - (i32(floor((f32(_e10843) / f32(3i)))) * 3i))), f32((_e10843 / 3i))) * _e10879));
                                                let _e10891 = global.member_25[3u];
                                                let _e10893 = (_e10881 + (vec2<f32>((0.5f + (0.5f * _e10859.x)), (0.5f - (0.5f * _e10859.y))) * _e10879));
                                                let _e10895 = global.member_22;
                                                let _e10896 = _e10895.xy;
                                                let _e10897 = (_e10896 * 0.5f);
                                                let _e10898 = (_e10881 + _e10897);
                                                let _e10900 = ((_e10881 + _e10879) - _e10897);
                                                let _e10905 = vec4<f32>(_e10898.x, _e10898.y, _e10900.x, _e10900.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10909 = global.member_25[2u];
                                                        let _e10910 = i32(_e10909);
                                                        if (_e10910 > 0i) {
                                                            let _e10915 = global.member_10[3u];
                                                            let _e10923 = (fract((52.982918f * fract(dot((_e9687 + vec2((5.588238f * _e10915))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_42683_ = vec2<f32>(cos(_e10923), sin(_e10923));
                                                            phi_42681_ = 0f;
                                                            phi_42680_ = 0f;
                                                            phi_42679_ = 0i;
                                                            loop {
                                                                let _e10930 = phi_42683_;
                                                                let _e10932 = phi_42681_;
                                                                let _e10934 = phi_42680_;
                                                                let _e10936 = phi_42679_;
                                                                local_131 = _e10934;
                                                                local_132 = _e10932;
                                                                if (_e10936 < _e10910) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10940 = ((f32(_e10936) + 0.5f) * (1f / f32(_e10910)));
                                                                    let _e10944 = (1f - (0.5f * _e10940));
                                                                    let _e10949 = clamp((_e10893 + ((_e10930 * sqrt(_e10940)) * (_e10896 * _e10891))), _e10905.xy, _e10905.zw);
                                                                    let _e10954 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10949.x, _e10949.y, _e10863).xy, _e10863);
                                                                    phi_42683_ = vec2<f32>(((_e10930.x * -0.7373688f) - (_e10930.y * 0.6754903f)), ((_e10930.x * 0.6754903f) + (_e10930.y * -0.7373688f)));
                                                                    phi_42681_ = (_e10932 + _e10944);
                                                                    phi_42680_ = (_e10934 + (_e10944 * _e10954));
                                                                    phi_42679_ = (_e10936 + 1i);
                                                                }
                                                            }
                                                            let _e10969 = local_131;
                                                            let _e10971 = local_132;
                                                            phi_42682_ = (_e10969 / _e10971);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e10976 = global.member_22[2u];
                                                                let _e10977 = i32(_e10976);
                                                                if (_e10977 <= 0i) {
                                                                    let _e10981 = clamp(_e10893, _e10905.xy, _e10905.zw);
                                                                    let _e10986 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10981.x, _e10981.y, _e10863).xy, _e10863);
                                                                    phi_42678_ = _e10986;
                                                                    break;
                                                                }
                                                                let _e10988 = ((_e10893 / _e10896) + vec2<f32>(0.5f, 0.5f));
                                                                let _e10989 = floor(_e10988);
                                                                let _e10990 = (_e10988 - _e10989);
                                                                let _e10992 = (_e10977 == 1i);
                                                                if _e10992 {
                                                                    let _e10993 = (_e10990 * 2f);
                                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e10993);
                                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e10993);
                                                                    let _e10999 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e10990) / _e10999) - vec2<f32>(1f, 1f));
                                                                    let _e11003 = local_16[1i];
                                                                    local_17[1i] = ((_e10990 / _e11003) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e11007 = (_e10990 * 3f);
                                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e11007);
                                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e11007);
                                                                    let _e11015 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e10990 * 2f)) / _e11015) - vec2<f32>(2f, 2f));
                                                                    let _e11020 = local_16[1i];
                                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e10990) / _e11020);
                                                                    let _e11023 = local_16[2i];
                                                                    local_17[2i] = ((_e10990 / _e11023) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e11028 = select(3i, 2i, _e10992);
                                                                phi_42671_ = 0f;
                                                                phi_42668_ = 0i;
                                                                loop {
                                                                    let _e11030 = phi_42671_;
                                                                    let _e11032 = phi_42668_;
                                                                    local_133 = _e11030;
                                                                    if (_e11032 < _e11028) {
                                                                        phi_42677_ = _e11030;
                                                                        phi_42674_ = 0i;
                                                                        loop {
                                                                            let _e11035 = phi_42677_;
                                                                            let _e11037 = phi_42674_;
                                                                            local_171 = _e11035;
                                                                            if (_e11037 < _e11028) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e11041 = local_17[_e11037][0u];
                                                                                let _e11044 = local_17[_e11032][1u];
                                                                                let _e11050 = clamp((_e10896 * ((_e10989 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11041, _e11044))), _e10905.xy, _e10905.zw);
                                                                                let _e11053 = local_16[_e11037][0u];
                                                                                let _e11056 = local_16[_e11032][1u];
                                                                                let _e11062 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11050.x, _e11050.y, _e10863).xy, _e10863);
                                                                                phi_42677_ = (_e11035 + ((_e11053 * _e11056) * _e11062));
                                                                                phi_42674_ = (_e11037 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e15638 = local_171;
                                                                        phi_42671_ = _e15638;
                                                                        phi_42668_ = (_e11032 + 1i);
                                                                    }
                                                                }
                                                                let _e11068 = local_133;
                                                                phi_42678_ = (_e11068 * select(0.0069444445f, 0.0625f, _e10992));
                                                                break;
                                                            }
                                                        }
                                                        let _e11071 = phi_42678_;
                                                        phi_42682_ = _e11071;
                                                        break;
                                                    }
                                                }
                                                let _e11073 = phi_42682_;
                                                phi_42700_ = _e11073;
                                                break;
                                            }
                                        }
                                        let _e11075 = phi_42700_;
                                        if (_e11075 <= 0f) {
                                            phi_42781_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_42703_ = vec3<f32>(1f, 1f, 1f);
                                        phi_42702_ = vec3<f32>(0f, 0f, 0f);
                                        phi_42701_ = 0i;
                                        loop {
                                            let _e11078 = phi_42703_;
                                            let _e11080 = phi_42702_;
                                            let _e11082 = phi_42701_;
                                            local_176 = _e11080;
                                            if (_e11082 < 4i) {
                                                local_22 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e11085 = local_22[_e11082];
                                                let _e11089 = global_25.member_1[1u];
                                                let _e11092 = ((_e11085 * 1000f) / (0.6f + (6f * _e11089)));
                                                let _e11094 = (-(_e11092) * _e11092);
                                                let _e11117 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e11094 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e11094 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e11094 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e11094 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e11094 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e11094 * 0.13495277f))));
                                                local_23 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e11120 = local_23[_e11082];
                                                let _e11122 = (_e10538 + (_e9772 * _e11120));
                                                local_172 = _e11117;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e11125 = local_134;
                                                        if _e11125 {
                                                            let _e11128 = global.member_26[_e9758];
                                                            let _e11131 = global.member_15[_e9758];
                                                            let _e11140 = (_e11128.z * max((_e11131 * vec4<f32>(_e11122.x, _e11122.y, _e11122.z, 1f)).w, 0f));
                                                            let _e11143 = global.member_25[0u];
                                                            let _e11149 = global.member_25[1u];
                                                            let _e11152 = ((_e11122 + (_e1459 * (_e11140 * _e11143))) + (_e9772 * (_e11140 * _e11149)));
                                                            let _e11157 = (_e11131 * vec4<f32>(_e11152.x, _e11152.y, _e11152.z, 1f));
                                                            if (_e11157.w <= 0f) {
                                                                phi_42740_ = 1f;
                                                                break;
                                                            }
                                                            let _e11162 = (_e11157.xyz / vec3(_e11157.w));
                                                            let _e11164 = (_e11162.x < 0f);
                                                            phi_29695_ = _e11164;
                                                            if !(_e11164) {
                                                                phi_29695_ = (_e11162.x > 1f);
                                                            }
                                                            let _e11168 = phi_29695_;
                                                            phi_29702_ = _e11168;
                                                            if !(_e11168) {
                                                                phi_29702_ = (_e11162.y < 0f);
                                                            }
                                                            let _e11173 = phi_29702_;
                                                            phi_29709_ = _e11173;
                                                            if !(_e11173) {
                                                                phi_29709_ = (_e11162.y > 1f);
                                                            }
                                                            let _e11178 = phi_29709_;
                                                            phi_29716_ = _e11178;
                                                            if !(_e11178) {
                                                                phi_29716_ = (_e11162.z > 1f);
                                                            }
                                                            let _e11183 = phi_29716_;
                                                            if _e11183 {
                                                                phi_42740_ = 1f;
                                                                break;
                                                            }
                                                            let _e11186 = _e11128.xy;
                                                            let _e11188 = global.member_23;
                                                            let _e11189 = _e11188.zw;
                                                            let _e11192 = global.member_25[3u];
                                                            let _e11194 = (_e11186 + (_e11162.xy * _e11189));
                                                            let _e11196 = global.member_22;
                                                            let _e11197 = _e11196.xy;
                                                            let _e11198 = (_e11197 * 0.5f);
                                                            let _e11199 = (_e11186 + _e11198);
                                                            let _e11201 = ((_e11186 + _e11189) - _e11198);
                                                            let _e11206 = vec4<f32>(_e11199.x, _e11199.y, _e11201.x, _e11201.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e11210 = global.member_25[2u];
                                                                    let _e11211 = i32(_e11210);
                                                                    if (_e11211 > 0i) {
                                                                        let _e11216 = global.member_10[3u];
                                                                        let _e11224 = (fract((52.982918f * fract(dot((_e9687 + vec2((5.588238f * _e11216))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_42739_ = vec2<f32>(cos(_e11224), sin(_e11224));
                                                                        phi_42737_ = 0f;
                                                                        phi_42736_ = 0f;
                                                                        phi_42735_ = 0i;
                                                                        loop {
                                                                            let _e11231 = phi_42739_;
                                                                            let _e11233 = phi_42737_;
                                                                            let _e11235 = phi_42736_;
                                                                            let _e11237 = phi_42735_;
                                                                            local_135 = _e11235;
                                                                            local_136 = _e11233;
                                                                            if (_e11237 < _e11211) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e11241 = ((f32(_e11237) + 0.5f) * (1f / f32(_e11211)));
                                                                                let _e11245 = (1f - (0.5f * _e11241));
                                                                                let _e11250 = clamp((_e11194 + ((_e11231 * sqrt(_e11241)) * (_e11197 * _e11192))), _e11206.xy, _e11206.zw);
                                                                                let _e11255 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11250.x, _e11250.y, _e11162.z).xy, _e11162.z);
                                                                                phi_42739_ = vec2<f32>(((_e11231.x * -0.7373688f) - (_e11231.y * 0.6754903f)), ((_e11231.x * 0.6754903f) + (_e11231.y * -0.7373688f)));
                                                                                phi_42737_ = (_e11233 + _e11245);
                                                                                phi_42736_ = (_e11235 + (_e11245 * _e11255));
                                                                                phi_42735_ = (_e11237 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11270 = local_135;
                                                                        let _e11272 = local_136;
                                                                        phi_42738_ = (_e11270 / _e11272);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e11277 = global.member_22[2u];
                                                                            let _e11278 = i32(_e11277);
                                                                            if (_e11278 <= 0i) {
                                                                                let _e11282 = clamp(_e11194, _e11206.xy, _e11206.zw);
                                                                                let _e11287 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11282.x, _e11282.y, _e11162.z).xy, _e11162.z);
                                                                                phi_42734_ = _e11287;
                                                                                break;
                                                                            }
                                                                            let _e11289 = ((_e11194 / _e11197) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e11290 = floor(_e11289);
                                                                            let _e11291 = (_e11289 - _e11290);
                                                                            let _e11293 = (_e11278 == 1i);
                                                                            if _e11293 {
                                                                                let _e11294 = (_e11291 * 2f);
                                                                                local_12[0i] = (vec2<f32>(3f, 3f) - _e11294);
                                                                                local_12[1i] = (vec2<f32>(1f, 1f) + _e11294);
                                                                                let _e11300 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(2f, 2f) - _e11291) / _e11300) - vec2<f32>(1f, 1f));
                                                                                let _e11304 = local_12[1i];
                                                                                local_13[1i] = ((_e11291 / _e11304) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e11308 = (_e11291 * 3f);
                                                                                local_12[0i] = (vec2<f32>(4f, 4f) - _e11308);
                                                                                local_12[1i] = vec2<f32>(7f, 7f);
                                                                                local_12[2i] = (vec2<f32>(1f, 1f) + _e11308);
                                                                                let _e11316 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(3f, 3f) - (_e11291 * 2f)) / _e11316) - vec2<f32>(2f, 2f));
                                                                                let _e11321 = local_12[1i];
                                                                                local_13[1i] = ((vec2<f32>(3f, 3f) + _e11291) / _e11321);
                                                                                let _e11324 = local_12[2i];
                                                                                local_13[2i] = ((_e11291 / _e11324) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e11329 = select(3i, 2i, _e11293);
                                                                            phi_42727_ = 0f;
                                                                            phi_42724_ = 0i;
                                                                            loop {
                                                                                let _e11331 = phi_42727_;
                                                                                let _e11333 = phi_42724_;
                                                                                local_137 = _e11331;
                                                                                if (_e11333 < _e11329) {
                                                                                    phi_42733_ = _e11331;
                                                                                    phi_42730_ = 0i;
                                                                                    loop {
                                                                                        let _e11336 = phi_42733_;
                                                                                        let _e11338 = phi_42730_;
                                                                                        local_174 = _e11336;
                                                                                        if (_e11338 < _e11329) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e11342 = local_13[_e11338][0u];
                                                                                            let _e11345 = local_13[_e11333][1u];
                                                                                            let _e11351 = clamp((_e11197 * ((_e11290 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11342, _e11345))), _e11206.xy, _e11206.zw);
                                                                                            let _e11354 = local_12[_e11338][0u];
                                                                                            let _e11357 = local_12[_e11333][1u];
                                                                                            let _e11363 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11351.x, _e11351.y, _e11162.z).xy, _e11162.z);
                                                                                            phi_42733_ = (_e11336 + ((_e11354 * _e11357) * _e11363));
                                                                                            phi_42730_ = (_e11338 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e15666 = local_174;
                                                                                    phi_42727_ = _e15666;
                                                                                    phi_42724_ = (_e11333 + 1i);
                                                                                }
                                                                            }
                                                                            let _e11369 = local_137;
                                                                            phi_42734_ = (_e11369 * select(0.0069444445f, 0.0625f, _e11293));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e11372 = phi_42734_;
                                                                    phi_42738_ = _e11372;
                                                                    break;
                                                                }
                                                            }
                                                            let _e11374 = phi_42738_;
                                                            phi_42740_ = _e11374;
                                                            break;
                                                        }
                                                        let _e11376 = local_138;
                                                        let _e11377 = (_e9758 - _e11376);
                                                        if (_e11377 >= u32(_e10501)) {
                                                            phi_42740_ = 1f;
                                                            break;
                                                        }
                                                        let _e11382 = global.member_27[_e11377];
                                                        let _e11385 = global.member_28[_e11377];
                                                        let _e11387 = _e11382.xyz;
                                                        let _e11390 = (_e11382.w * length((_e11122 - _e11387)));
                                                        let _e11393 = global.member_25[0u];
                                                        let _e11399 = global.member_25[1u];
                                                        let _e11403 = (((_e11122 + (_e1459 * (_e11390 * _e11393))) + (_e9772 * (_e11390 * _e11399))) - _e11387);
                                                        let _e11404 = abs(_e11403);
                                                        let _e11407 = (_e11404.x >= _e11404.y);
                                                        phi_29788_ = _e11407;
                                                        if _e11407 {
                                                            phi_29788_ = (_e11404.x >= _e11404.z);
                                                        }
                                                        let _e11411 = phi_29788_;
                                                        if _e11411 {
                                                            phi_42706_ = select(1i, 0i, (_e11403.x > 0f));
                                                            phi_42704_ = _e11404.x;
                                                        } else {
                                                            let _e11416 = (_e11404.y >= _e11404.z);
                                                            if _e11416 {
                                                                phi_42707_ = select(3i, 2i, (_e11403.y > 0f));
                                                            } else {
                                                                phi_42707_ = select(5i, 4i, (_e11403.z > 0f));
                                                            }
                                                            let _e11424 = phi_42707_;
                                                            phi_42706_ = _e11424;
                                                            phi_42704_ = select(_e11404.z, _e11404.y, _e11416);
                                                        }
                                                        let _e11427 = phi_42706_;
                                                        let _e11429 = phi_42704_;
                                                        if (_e11429 <= 0f) {
                                                            phi_42740_ = 1f;
                                                            break;
                                                        }
                                                        local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e11432 = local_14[_e11427];
                                                        local_15 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e11435 = local_15[_e11427];
                                                        let _e11440 = global.member_24[2u];
                                                        let _e11443 = (vec2<f32>(dot(_e11403, _e11432), dot(_e11403, _e11435)) / vec2((_e11429 * _e11440)));
                                                        let _e11447 = (_e11385.z + (_e11385.w / _e11429));
                                                        if (_e11447 > 1f) {
                                                            phi_42740_ = 1f;
                                                            break;
                                                        }
                                                        let _e11462 = global.member_24;
                                                        let _e11463 = _e11462.xy;
                                                        let _e11465 = (_e11385.xy + (vec2<f32>(f32((_e11427 - (i32(floor((f32(_e11427) / f32(3i)))) * 3i))), f32((_e11427 / 3i))) * _e11463));
                                                        let _e11475 = global.member_25[3u];
                                                        let _e11477 = (_e11465 + (vec2<f32>((0.5f + (0.5f * _e11443.x)), (0.5f - (0.5f * _e11443.y))) * _e11463));
                                                        let _e11479 = global.member_22;
                                                        let _e11480 = _e11479.xy;
                                                        let _e11481 = (_e11480 * 0.5f);
                                                        let _e11482 = (_e11465 + _e11481);
                                                        let _e11484 = ((_e11465 + _e11463) - _e11481);
                                                        let _e11489 = vec4<f32>(_e11482.x, _e11482.y, _e11484.x, _e11484.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e11493 = global.member_25[2u];
                                                                let _e11494 = i32(_e11493);
                                                                if (_e11494 > 0i) {
                                                                    let _e11499 = global.member_10[3u];
                                                                    let _e11507 = (fract((52.982918f * fract(dot((_e9687 + vec2((5.588238f * _e11499))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_42723_ = vec2<f32>(cos(_e11507), sin(_e11507));
                                                                    phi_42721_ = 0f;
                                                                    phi_42720_ = 0f;
                                                                    phi_42719_ = 0i;
                                                                    loop {
                                                                        let _e11514 = phi_42723_;
                                                                        let _e11516 = phi_42721_;
                                                                        let _e11518 = phi_42720_;
                                                                        let _e11520 = phi_42719_;
                                                                        local_139 = _e11518;
                                                                        local_140 = _e11516;
                                                                        if (_e11520 < _e11494) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e11524 = ((f32(_e11520) + 0.5f) * (1f / f32(_e11494)));
                                                                            let _e11528 = (1f - (0.5f * _e11524));
                                                                            let _e11533 = clamp((_e11477 + ((_e11514 * sqrt(_e11524)) * (_e11480 * _e11475))), _e11489.xy, _e11489.zw);
                                                                            let _e11538 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11533.x, _e11533.y, _e11447).xy, _e11447);
                                                                            phi_42723_ = vec2<f32>(((_e11514.x * -0.7373688f) - (_e11514.y * 0.6754903f)), ((_e11514.x * 0.6754903f) + (_e11514.y * -0.7373688f)));
                                                                            phi_42721_ = (_e11516 + _e11528);
                                                                            phi_42720_ = (_e11518 + (_e11528 * _e11538));
                                                                            phi_42719_ = (_e11520 + 1i);
                                                                        }
                                                                    }
                                                                    let _e11553 = local_139;
                                                                    let _e11555 = local_140;
                                                                    phi_42722_ = (_e11553 / _e11555);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e11560 = global.member_22[2u];
                                                                        let _e11561 = i32(_e11560);
                                                                        if (_e11561 <= 0i) {
                                                                            let _e11565 = clamp(_e11477, _e11489.xy, _e11489.zw);
                                                                            let _e11570 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11565.x, _e11565.y, _e11447).xy, _e11447);
                                                                            phi_42718_ = _e11570;
                                                                            break;
                                                                        }
                                                                        let _e11572 = ((_e11477 / _e11480) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e11573 = floor(_e11572);
                                                                        let _e11574 = (_e11572 - _e11573);
                                                                        let _e11576 = (_e11561 == 1i);
                                                                        if _e11576 {
                                                                            let _e11577 = (_e11574 * 2f);
                                                                            local_10[0i] = (vec2<f32>(3f, 3f) - _e11577);
                                                                            local_10[1i] = (vec2<f32>(1f, 1f) + _e11577);
                                                                            let _e11583 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(2f, 2f) - _e11574) / _e11583) - vec2<f32>(1f, 1f));
                                                                            let _e11587 = local_10[1i];
                                                                            local_11[1i] = ((_e11574 / _e11587) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e11591 = (_e11574 * 3f);
                                                                            local_10[0i] = (vec2<f32>(4f, 4f) - _e11591);
                                                                            local_10[1i] = vec2<f32>(7f, 7f);
                                                                            local_10[2i] = (vec2<f32>(1f, 1f) + _e11591);
                                                                            let _e11599 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(3f, 3f) - (_e11574 * 2f)) / _e11599) - vec2<f32>(2f, 2f));
                                                                            let _e11604 = local_10[1i];
                                                                            local_11[1i] = ((vec2<f32>(3f, 3f) + _e11574) / _e11604);
                                                                            let _e11607 = local_10[2i];
                                                                            local_11[2i] = ((_e11574 / _e11607) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e11612 = select(3i, 2i, _e11576);
                                                                        phi_42711_ = 0f;
                                                                        phi_42708_ = 0i;
                                                                        loop {
                                                                            let _e11614 = phi_42711_;
                                                                            let _e11616 = phi_42708_;
                                                                            local_141 = _e11614;
                                                                            if (_e11616 < _e11612) {
                                                                                phi_42717_ = _e11614;
                                                                                phi_42714_ = 0i;
                                                                                loop {
                                                                                    let _e11619 = phi_42717_;
                                                                                    let _e11621 = phi_42714_;
                                                                                    local_175 = _e11619;
                                                                                    if (_e11621 < _e11612) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e11625 = local_11[_e11621][0u];
                                                                                        let _e11628 = local_11[_e11616][1u];
                                                                                        let _e11634 = clamp((_e11480 * ((_e11573 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11625, _e11628))), _e11489.xy, _e11489.zw);
                                                                                        let _e11637 = local_10[_e11621][0u];
                                                                                        let _e11640 = local_10[_e11616][1u];
                                                                                        let _e11646 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11634.x, _e11634.y, _e11447).xy, _e11447);
                                                                                        phi_42717_ = (_e11619 + ((_e11637 * _e11640) * _e11646));
                                                                                        phi_42714_ = (_e11621 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e15686 = local_175;
                                                                                phi_42711_ = _e15686;
                                                                                phi_42708_ = (_e11616 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11652 = local_141;
                                                                        phi_42718_ = (_e11652 * select(0.0069444445f, 0.0625f, _e11576));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e11655 = phi_42718_;
                                                                phi_42722_ = _e11655;
                                                                break;
                                                            }
                                                        }
                                                        let _e11657 = phi_42722_;
                                                        phi_42740_ = _e11657;
                                                        break;
                                                    }
                                                }
                                                let _e11659 = phi_42740_;
                                                local_173 = (_e11080 + ((_e11078 - _e11117) * _e11659));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15648 = local_172;
                                                phi_42703_ = _e15648;
                                                let _e15651 = local_173;
                                                phi_42702_ = _e15651;
                                                phi_42701_ = (_e11082 + 1i);
                                            }
                                        }
                                        let _e15696 = local_176;
                                        phi_42781_ = _e15696;
                                        break;
                                    }
                                }
                                let _e11664 = phi_42781_;
                                phi_42782_ = _e11664;
                            } else {
                                let _e11668 = global_25.member_1[1u];
                                let _e11671 = ((1200f / _e8731) / (0.6f + (6f * _e11668)));
                                let _e11673 = (-(_e11671) * _e11671);
                                phi_42782_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e11673 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e11673 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e11673 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e11673 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e11673 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e11673 * 0.13495277f))));
                            }
                            let _e11698 = phi_42782_;
                            let _e11699 = dot(_e1459, _e9772);
                            phi_44624_ = (_e10402 + ((_e11698 * _e9793) * (((smoothstep(0.1f, -0.3f, _e11699) * clamp((0.3f - _e11699), 0f, 1f)) * _e8719) * 2f)));
                        }
                        let _e11710 = phi_44624_;
                        local_167 = _e11710;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e15555 = local_166;
                        phi_42523_ = _e15555;
                        let _e15558 = local_167;
                        phi_42459_ = _e15558;
                        phi_42271_ = (_e9742 + bitcast<u32>(1i));
                    }
                }
                let _e15701 = local_177;
                phi_42492_ = _e15701;
                let _e15704 = local_178;
                phi_42457_ = _e15704;
            }
            let _e11714 = phi_42492_;
            let _e11716 = phi_42457_;
            let _e11719 = global_25.member_2[0u];
            let _e11722 = global_25.member_2[1u];
            let _e11725 = global_25.member_2[2u];
            let _e11728 = clamp((_e4662 * mix(_e11719, _e11722, _e11725)), 0.045f, 1f);
            let _e11730 = reflect(-(_e1454), _e8691);
            let _e11733 = global.member_29[0u];
            let _e11734 = (_e11733 > 0.5f);
            if _e11734 {
                let _e11736 = global.member_29;
                let _e11743 = ((_e11736.z * _e8691.x) - (_e11736.w * _e8691.z));
                let _e11747 = ((_e11736.w * _e8691.x) + (_e11736.z * _e8691.z));
                let _e11751 = (1.092548f * _e11743);
                local_9 = array<f32, 9>(0.282095f, (0.488603f * _e8691.y), (0.488603f * _e11747), (0.488603f * _e11743), (_e11751 * _e8691.y), ((1.092548f * _e8691.y) * _e11747), (0.315392f * (((3f * _e11747) * _e11747) - 1f)), (_e11751 * _e11747), (0.546274f * ((_e11743 * _e11743) - (_e8691.y * _e8691.y))));
                phi_42307_ = vec3<f32>(0f, 0f, 0f);
                phi_42306_ = 0i;
                loop {
                    let _e11766 = phi_42307_;
                    let _e11768 = phi_42306_;
                    local_142 = _e11766;
                    if (_e11768 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e11772 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e11768, 0i)), 0i);
                        let _e11775 = local_9[_e11768];
                        phi_42307_ = (_e11766 + (_e11772.xyz * _e11775));
                        phi_42306_ = (_e11768 + 1i);
                    }
                }
                let _e11780 = local_142;
                let _e11784 = global.member_29[1u];
                let _e11802 = vec2<f32>(((atan2(((_e11736.z * _e11730.x) - (_e11736.w * _e11730.z)), -(((_e11736.w * _e11730.x) + (_e11736.z * _e11730.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e11730.y, -1f, 1f)) * 0.31830987f));
                let _e11803 = (_e11728 * 5f);
                let _e11805 = min(i32(_e11803), 4i);
                local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11807 = local_7[_e11805];
                let _e11811 = ((_e11802 * vec2<f32>(_e11807.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11812 = floor(_e11811);
                let _e11813 = (_e11811 - _e11812);
                let _e11815 = i32(_e11812.x);
                let _e11817 = i32(_e11812.y);
                phi_42308_ = _e11815;
                if (_e11815 < 0i) {
                    phi_42308_ = (_e11815 + _e11807.z);
                }
                let _e11822 = phi_42308_;
                phi_42309_ = _e11822;
                if (_e11822 >= _e11807.z) {
                    phi_42309_ = (_e11822 - _e11807.z);
                }
                let _e11827 = phi_42309_;
                let _e11828 = (_e11827 + 1i);
                let _e11830 = select(_e11828, 0i, (_e11828 == _e11807.z));
                let _e11834 = min((_e11817 + 1i), (_e11807.w - 1i));
                let _e11835 = max(_e11817, 0i);
                let _e11836 = _e11807.xy;
                let _e11839 = textureLoad(global_7, (_e11836 + vec2<i32>(_e11827, _e11835)), 0i);
                let _e11843 = textureLoad(global_7, (_e11836 + vec2<i32>(_e11830, _e11835)), 0i);
                let _e11847 = textureLoad(global_7, (_e11836 + vec2<i32>(_e11827, _e11834)), 0i);
                let _e11851 = textureLoad(global_7, (_e11836 + vec2<i32>(_e11830, _e11834)), 0i);
                let _e11854 = vec3(_e11813.x);
                local_8 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11862 = local_8[(_e11805 + 1i)];
                let _e11866 = ((_e11802 * vec2<f32>(_e11862.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11867 = floor(_e11866);
                let _e11868 = (_e11866 - _e11867);
                let _e11870 = i32(_e11867.x);
                let _e11872 = i32(_e11867.y);
                phi_42315_ = _e11870;
                if (_e11870 < 0i) {
                    phi_42315_ = (_e11870 + _e11862.z);
                }
                let _e11877 = phi_42315_;
                phi_42316_ = _e11877;
                if (_e11877 >= _e11862.z) {
                    phi_42316_ = (_e11877 - _e11862.z);
                }
                let _e11882 = phi_42316_;
                let _e11883 = (_e11882 + 1i);
                let _e11885 = select(_e11883, 0i, (_e11883 == _e11862.z));
                let _e11889 = min((_e11872 + 1i), (_e11862.w - 1i));
                let _e11890 = max(_e11872, 0i);
                let _e11891 = _e11862.xy;
                let _e11894 = textureLoad(global_7, (_e11891 + vec2<i32>(_e11882, _e11890)), 0i);
                let _e11898 = textureLoad(global_7, (_e11891 + vec2<i32>(_e11885, _e11890)), 0i);
                let _e11902 = textureLoad(global_7, (_e11891 + vec2<i32>(_e11882, _e11889)), 0i);
                let _e11906 = textureLoad(global_7, (_e11891 + vec2<i32>(_e11885, _e11889)), 0i);
                let _e11909 = vec3(_e11868.x);
                phi_42332_ = (mix(mix(mix(_e11839.xyz, _e11843.xyz, _e11854), mix(_e11847.xyz, _e11851.xyz, _e11854), vec3(_e11813.y)), mix(mix(_e11894.xyz, _e11898.xyz, _e11909), mix(_e11902.xyz, _e11906.xyz, _e11909), vec3(_e11868.y)), vec3((_e11803 - f32(_e11805)))) * _e11784);
                phi_42322_ = (max(_e11780, vec3<f32>(0f, 0f, 0f)) * _e11784);
            } else {
                let _e11921 = global.member_9;
                let _e11922 = _e11921.xyz;
                let _e11924 = global.member_8;
                let _e11925 = _e11924.xyz;
                let _e11933 = global.member_8[3u];
                let _e11934 = (mix(_e11922, _e11925, vec3(((_e8691.y * 0.5f) + 0.5f))) * _e11933);
                phi_42332_ = mix((mix(_e11922, _e11925, vec3(((_e11730.y * 0.5f) + 0.5f))) * _e11933), _e11934, vec3(_e11728));
                phi_42322_ = _e11934;
            }
            let _e11944 = phi_42332_;
            let _e11946 = phi_42322_;
            let _e11949 = global.member_34[1u];
            phi_42423_ = _e11946;
            if (_e11949 > 0.5f) {
                let _e11954 = global.member_34[0u];
                phi_42330_ = _e11946;
                phi_42329_ = 0i;
                loop {
                    let _e11957 = phi_42330_;
                    let _e11959 = phi_42329_;
                    local_179 = _e11957;
                    if (_e11959 < i32(_e11949)) {
                        let _e11962 = (8i * (i32(_e11954) + _e11959));
                        let _e11966 = global_6.member[(_e11962 + 3i)];
                        let _e11967 = bitcast<vec4<f32>>(_e11966);
                        let _e11970 = global_6.member[_e11962];
                        let _e11971 = bitcast<vec4<f32>>(_e11970);
                        let _e11975 = global_6.member[(_e11962 + 1i)];
                        let _e11976 = bitcast<vec4<f32>>(_e11975);
                        let _e11980 = global_6.member[(_e11962 + 2i)];
                        let _e11981 = bitcast<vec4<f32>>(_e11980);
                        let _e11982 = _e11971.xyz;
                        let _e11986 = _e11976.xyz;
                        let _e11990 = _e11981.xyz;
                        let _e11994 = vec3<f32>((dot(_e11982, _e1452) + _e11971.w), (dot(_e11986, _e1452) + _e11976.w), (dot(_e11990, _e1452) + _e11981.w));
                        let _e11995 = _e11967.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e11999 = (_e11995 - abs(_e11994));
                                let _e12004 = min(_e11999.x, min(_e11999.y, _e11999.z));
                                if (_e12004 <= 0f) {
                                    phi_42545_ = 0f;
                                    break;
                                }
                                if (_e11967.w <= 0f) {
                                    phi_42545_ = 1f;
                                    break;
                                }
                                let _e12008 = min((_e12004 / _e11967.w), 1f);
                                phi_42545_ = ((_e12008 * _e12008) * (3f - (2f * _e12008)));
                                break;
                            }
                        }
                        let _e12014 = phi_42545_;
                        if (_e12014 <= 0f) {
                            phi_44617_ = _e11957;
                            continue;
                        }
                        let _e12019 = global_6.member[(_e11962 + 4i)];
                        let _e12021 = bitcast<vec4<f32>>(_e12019).xyz;
                        let _e12025 = global_6.member[(_e11962 + 5i)];
                        let _e12026 = bitcast<vec4<f32>>(_e12025);
                        let _e12031 = global_6.member[(_e11962 + 6i)][0u];
                        let _e12032 = bitcast<i32>(_e12031);
                        let _e12033 = dot(_e11982, _e8691);
                        let _e12034 = dot(_e11986, _e8691);
                        let _e12035 = dot(_e11990, _e8691);
                        let _e12036 = vec3<f32>(_e12033, _e12034, _e12035);
                        let _e12042 = ((_e1452 + (_e8691 * _e12026.x)) + (_e1454 * _e12026.y));
                        let _e12057 = clamp(((((vec3<f32>((dot(_e11982, _e12042) + _e11971.w), (dot(_e11986, _e12042) + _e11976.w), (dot(_e11990, _e12042) + _e11981.w)) + _e11995) / max((_e11995 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e12021) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e12021 - vec3<f32>(1f, 1f, 1f)));
                        let _e12058 = vec3<i32>(_e12021);
                        let _e12062 = min(vec3<i32>(_e12057), max((_e12058 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e12064 = (_e12057 - vec3<f32>(_e12062));
                        let _e12065 = (0.488603f * _e12034);
                        let _e12066 = (0.488603f * _e12035);
                        let _e12067 = (0.488603f * _e12033);
                        let _e12068 = (1.092548f * _e12033);
                        let _e12069 = (_e12068 * _e12034);
                        let _e12071 = ((1.092548f * _e12034) * _e12035);
                        let _e12075 = (0.315392f * (((3f * _e12035) * _e12035) - 1f));
                        let _e12076 = (_e12068 * _e12035);
                        let _e12080 = (0.546274f * ((_e12033 * _e12033) - (_e12034 * _e12034)));
                        let _e12081 = (_e12058 - vec3<i32>(1i, 1i, 1i));
                        let _e12082 = min(_e12062, _e12081);
                        let _e12093 = (_e12032 + ((_e12082.x + (_e12058.x * (_e12082.y + (_e12058.y * _e12082.z)))) * 4i));
                        let _e12094 = (vec3<f32>(1f, 1f, 1f) - _e12064);
                        let _e12101 = ((((((vec3<f32>(_e12082) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12021) * _e11995) * 2f) - _e11995) - _e11994);
                        let _e12107 = (dot((_e12101 * inverseSqrt(max(dot(_e12101, _e12101), 0.0000000001f))), _e12036) + 1f);
                        let _e12110 = (_e12094.x * _e12094.y);
                        let _e12117 = (_e12093 + 3i);
                        let _e12121 = global_6.member[_e12117][1u];
                        let _e12126 = (((_e12110 * _e12094.z) * ((0.25f * (_e12107 * _e12107)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12121).y > 0.5f)));
                        let _e12129 = global_6.member[_e12093];
                        let _e12133 = global_6.member[(_e12093 + 1i)];
                        let _e12137 = global_6.member[(_e12093 + 2i)];
                        let _e12140 = global_6.member[_e12117];
                        let _e12142 = unpack2x16float(_e12129.x);
                        let _e12144 = unpack2x16float(_e12129.y);
                        let _e12146 = unpack2x16float(_e12129.z);
                        let _e12148 = unpack2x16float(_e12129.w);
                        let _e12150 = unpack2x16float(_e12133.x);
                        let _e12152 = unpack2x16float(_e12133.y);
                        let _e12154 = unpack2x16float(_e12133.z);
                        let _e12156 = unpack2x16float(_e12133.w);
                        let _e12158 = unpack2x16float(_e12137.x);
                        let _e12160 = unpack2x16float(_e12137.y);
                        let _e12162 = unpack2x16float(_e12137.z);
                        let _e12164 = unpack2x16float(_e12137.w);
                        let _e12166 = unpack2x16float(_e12140.x);
                        let _e12222 = ((((((((((vec3<f32>(_e12142.x, _e12142.y, _e12144.x) * 0.282095f) + (vec3<f32>(_e12144.y, _e12146.x, _e12146.y) * _e12065)) + (vec3<f32>(_e12148.x, _e12148.y, _e12150.x) * _e12066)) + (vec3<f32>(_e12150.y, _e12152.x, _e12152.y) * _e12067)) + (vec3<f32>(_e12154.x, _e12154.y, _e12156.x) * _e12069)) + (vec3<f32>(_e12156.y, _e12158.x, _e12158.y) * _e12071)) + (vec3<f32>(_e12160.x, _e12160.y, _e12162.x) * _e12075)) + (vec3<f32>(_e12162.y, _e12164.x, _e12164.y) * _e12076)) + (vec3<f32>(_e12166.x, _e12166.y, unpack2x16float(_e12140.y).x) * _e12080)) * _e12126);
                        let _e12228 = min((_e12062 + vec3<i32>(1i, 0i, 0i)), _e12081);
                        let _e12237 = (_e12032 + ((_e12228.x + (_e12058.x * (_e12228.y + (_e12058.y * _e12228.z)))) * 4i));
                        let _e12244 = ((((((vec3<f32>(_e12228) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12021) * _e11995) * 2f) - _e11995) - _e11994);
                        let _e12250 = (dot((_e12244 * inverseSqrt(max(dot(_e12244, _e12244), 0.0000000001f))), _e12036) + 1f);
                        let _e12252 = (_e12064.x * _e12094.y);
                        let _e12258 = (_e12237 + 3i);
                        let _e12262 = global_6.member[_e12258][1u];
                        let _e12267 = (((_e12252 * _e12094.z) * ((0.25f * (_e12250 * _e12250)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12262).y > 0.5f)));
                        let _e12270 = global_6.member[_e12237];
                        let _e12274 = global_6.member[(_e12237 + 1i)];
                        let _e12278 = global_6.member[(_e12237 + 2i)];
                        let _e12281 = global_6.member[_e12258];
                        let _e12283 = unpack2x16float(_e12270.x);
                        let _e12285 = unpack2x16float(_e12270.y);
                        let _e12287 = unpack2x16float(_e12270.z);
                        let _e12289 = unpack2x16float(_e12270.w);
                        let _e12291 = unpack2x16float(_e12274.x);
                        let _e12293 = unpack2x16float(_e12274.y);
                        let _e12295 = unpack2x16float(_e12274.z);
                        let _e12297 = unpack2x16float(_e12274.w);
                        let _e12299 = unpack2x16float(_e12278.x);
                        let _e12301 = unpack2x16float(_e12278.y);
                        let _e12303 = unpack2x16float(_e12278.z);
                        let _e12305 = unpack2x16float(_e12278.w);
                        let _e12307 = unpack2x16float(_e12281.x);
                        let _e12363 = ((((((((((vec3<f32>(_e12283.x, _e12283.y, _e12285.x) * 0.282095f) + (vec3<f32>(_e12285.y, _e12287.x, _e12287.y) * _e12065)) + (vec3<f32>(_e12289.x, _e12289.y, _e12291.x) * _e12066)) + (vec3<f32>(_e12291.y, _e12293.x, _e12293.y) * _e12067)) + (vec3<f32>(_e12295.x, _e12295.y, _e12297.x) * _e12069)) + (vec3<f32>(_e12297.y, _e12299.x, _e12299.y) * _e12071)) + (vec3<f32>(_e12301.x, _e12301.y, _e12303.x) * _e12075)) + (vec3<f32>(_e12303.y, _e12305.x, _e12305.y) * _e12076)) + (vec3<f32>(_e12307.x, _e12307.y, unpack2x16float(_e12281.y).x) * _e12080)) * _e12267);
                        let _e12370 = min((_e12062 + vec3<i32>(0i, 1i, 0i)), _e12081);
                        let _e12379 = (_e12032 + ((_e12370.x + (_e12058.x * (_e12370.y + (_e12058.y * _e12370.z)))) * 4i));
                        let _e12386 = ((((((vec3<f32>(_e12370) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12021) * _e11995) * 2f) - _e11995) - _e11994);
                        let _e12392 = (dot((_e12386 * inverseSqrt(max(dot(_e12386, _e12386), 0.0000000001f))), _e12036) + 1f);
                        let _e12394 = (_e12094.x * _e12064.y);
                        let _e12400 = (_e12379 + 3i);
                        let _e12404 = global_6.member[_e12400][1u];
                        let _e12409 = (((_e12394 * _e12094.z) * ((0.25f * (_e12392 * _e12392)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12404).y > 0.5f)));
                        let _e12412 = global_6.member[_e12379];
                        let _e12416 = global_6.member[(_e12379 + 1i)];
                        let _e12420 = global_6.member[(_e12379 + 2i)];
                        let _e12423 = global_6.member[_e12400];
                        let _e12425 = unpack2x16float(_e12412.x);
                        let _e12427 = unpack2x16float(_e12412.y);
                        let _e12429 = unpack2x16float(_e12412.z);
                        let _e12431 = unpack2x16float(_e12412.w);
                        let _e12433 = unpack2x16float(_e12416.x);
                        let _e12435 = unpack2x16float(_e12416.y);
                        let _e12437 = unpack2x16float(_e12416.z);
                        let _e12439 = unpack2x16float(_e12416.w);
                        let _e12441 = unpack2x16float(_e12420.x);
                        let _e12443 = unpack2x16float(_e12420.y);
                        let _e12445 = unpack2x16float(_e12420.z);
                        let _e12447 = unpack2x16float(_e12420.w);
                        let _e12449 = unpack2x16float(_e12423.x);
                        let _e12505 = ((((((((((vec3<f32>(_e12425.x, _e12425.y, _e12427.x) * 0.282095f) + (vec3<f32>(_e12427.y, _e12429.x, _e12429.y) * _e12065)) + (vec3<f32>(_e12431.x, _e12431.y, _e12433.x) * _e12066)) + (vec3<f32>(_e12433.y, _e12435.x, _e12435.y) * _e12067)) + (vec3<f32>(_e12437.x, _e12437.y, _e12439.x) * _e12069)) + (vec3<f32>(_e12439.y, _e12441.x, _e12441.y) * _e12071)) + (vec3<f32>(_e12443.x, _e12443.y, _e12445.x) * _e12075)) + (vec3<f32>(_e12445.y, _e12447.x, _e12447.y) * _e12076)) + (vec3<f32>(_e12449.x, _e12449.y, unpack2x16float(_e12423.y).x) * _e12080)) * _e12409);
                        let _e12512 = min((_e12062 + vec3<i32>(1i, 1i, 0i)), _e12081);
                        let _e12521 = (_e12032 + ((_e12512.x + (_e12058.x * (_e12512.y + (_e12058.y * _e12512.z)))) * 4i));
                        let _e12528 = ((((((vec3<f32>(_e12512) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12021) * _e11995) * 2f) - _e11995) - _e11994);
                        let _e12534 = (dot((_e12528 * inverseSqrt(max(dot(_e12528, _e12528), 0.0000000001f))), _e12036) + 1f);
                        let _e12535 = (_e12064.x * _e12064.y);
                        let _e12541 = (_e12521 + 3i);
                        let _e12545 = global_6.member[_e12541][1u];
                        let _e12550 = (((_e12535 * _e12094.z) * ((0.25f * (_e12534 * _e12534)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12545).y > 0.5f)));
                        let _e12553 = global_6.member[_e12521];
                        let _e12557 = global_6.member[(_e12521 + 1i)];
                        let _e12561 = global_6.member[(_e12521 + 2i)];
                        let _e12564 = global_6.member[_e12541];
                        let _e12566 = unpack2x16float(_e12553.x);
                        let _e12568 = unpack2x16float(_e12553.y);
                        let _e12570 = unpack2x16float(_e12553.z);
                        let _e12572 = unpack2x16float(_e12553.w);
                        let _e12574 = unpack2x16float(_e12557.x);
                        let _e12576 = unpack2x16float(_e12557.y);
                        let _e12578 = unpack2x16float(_e12557.z);
                        let _e12580 = unpack2x16float(_e12557.w);
                        let _e12582 = unpack2x16float(_e12561.x);
                        let _e12584 = unpack2x16float(_e12561.y);
                        let _e12586 = unpack2x16float(_e12561.z);
                        let _e12588 = unpack2x16float(_e12561.w);
                        let _e12590 = unpack2x16float(_e12564.x);
                        let _e12646 = ((((((((((vec3<f32>(_e12566.x, _e12566.y, _e12568.x) * 0.282095f) + (vec3<f32>(_e12568.y, _e12570.x, _e12570.y) * _e12065)) + (vec3<f32>(_e12572.x, _e12572.y, _e12574.x) * _e12066)) + (vec3<f32>(_e12574.y, _e12576.x, _e12576.y) * _e12067)) + (vec3<f32>(_e12578.x, _e12578.y, _e12580.x) * _e12069)) + (vec3<f32>(_e12580.y, _e12582.x, _e12582.y) * _e12071)) + (vec3<f32>(_e12584.x, _e12584.y, _e12586.x) * _e12075)) + (vec3<f32>(_e12586.y, _e12588.x, _e12588.y) * _e12076)) + (vec3<f32>(_e12590.x, _e12590.y, unpack2x16float(_e12564.y).x) * _e12080)) * _e12550);
                        let _e12653 = min((_e12062 + vec3<i32>(0i, 0i, 1i)), _e12081);
                        let _e12662 = (_e12032 + ((_e12653.x + (_e12058.x * (_e12653.y + (_e12058.y * _e12653.z)))) * 4i));
                        let _e12669 = ((((((vec3<f32>(_e12653) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12021) * _e11995) * 2f) - _e11995) - _e11994);
                        let _e12675 = (dot((_e12669 * inverseSqrt(max(dot(_e12669, _e12669), 0.0000000001f))), _e12036) + 1f);
                        let _e12682 = (_e12662 + 3i);
                        let _e12686 = global_6.member[_e12682][1u];
                        let _e12691 = (((_e12110 * _e12064.z) * ((0.25f * (_e12675 * _e12675)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12686).y > 0.5f)));
                        let _e12694 = global_6.member[_e12662];
                        let _e12698 = global_6.member[(_e12662 + 1i)];
                        let _e12702 = global_6.member[(_e12662 + 2i)];
                        let _e12705 = global_6.member[_e12682];
                        let _e12707 = unpack2x16float(_e12694.x);
                        let _e12709 = unpack2x16float(_e12694.y);
                        let _e12711 = unpack2x16float(_e12694.z);
                        let _e12713 = unpack2x16float(_e12694.w);
                        let _e12715 = unpack2x16float(_e12698.x);
                        let _e12717 = unpack2x16float(_e12698.y);
                        let _e12719 = unpack2x16float(_e12698.z);
                        let _e12721 = unpack2x16float(_e12698.w);
                        let _e12723 = unpack2x16float(_e12702.x);
                        let _e12725 = unpack2x16float(_e12702.y);
                        let _e12727 = unpack2x16float(_e12702.z);
                        let _e12729 = unpack2x16float(_e12702.w);
                        let _e12731 = unpack2x16float(_e12705.x);
                        let _e12787 = ((((((((((vec3<f32>(_e12707.x, _e12707.y, _e12709.x) * 0.282095f) + (vec3<f32>(_e12709.y, _e12711.x, _e12711.y) * _e12065)) + (vec3<f32>(_e12713.x, _e12713.y, _e12715.x) * _e12066)) + (vec3<f32>(_e12715.y, _e12717.x, _e12717.y) * _e12067)) + (vec3<f32>(_e12719.x, _e12719.y, _e12721.x) * _e12069)) + (vec3<f32>(_e12721.y, _e12723.x, _e12723.y) * _e12071)) + (vec3<f32>(_e12725.x, _e12725.y, _e12727.x) * _e12075)) + (vec3<f32>(_e12727.y, _e12729.x, _e12729.y) * _e12076)) + (vec3<f32>(_e12731.x, _e12731.y, unpack2x16float(_e12705.y).x) * _e12080)) * _e12691);
                        let _e12794 = min((_e12062 + vec3<i32>(1i, 0i, 1i)), _e12081);
                        let _e12803 = (_e12032 + ((_e12794.x + (_e12058.x * (_e12794.y + (_e12058.y * _e12794.z)))) * 4i));
                        let _e12810 = ((((((vec3<f32>(_e12794) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12021) * _e11995) * 2f) - _e11995) - _e11994);
                        let _e12816 = (dot((_e12810 * inverseSqrt(max(dot(_e12810, _e12810), 0.0000000001f))), _e12036) + 1f);
                        let _e12822 = (_e12803 + 3i);
                        let _e12826 = global_6.member[_e12822][1u];
                        let _e12831 = (((_e12252 * _e12064.z) * ((0.25f * (_e12816 * _e12816)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12826).y > 0.5f)));
                        let _e12834 = global_6.member[_e12803];
                        let _e12838 = global_6.member[(_e12803 + 1i)];
                        let _e12842 = global_6.member[(_e12803 + 2i)];
                        let _e12845 = global_6.member[_e12822];
                        let _e12847 = unpack2x16float(_e12834.x);
                        let _e12849 = unpack2x16float(_e12834.y);
                        let _e12851 = unpack2x16float(_e12834.z);
                        let _e12853 = unpack2x16float(_e12834.w);
                        let _e12855 = unpack2x16float(_e12838.x);
                        let _e12857 = unpack2x16float(_e12838.y);
                        let _e12859 = unpack2x16float(_e12838.z);
                        let _e12861 = unpack2x16float(_e12838.w);
                        let _e12863 = unpack2x16float(_e12842.x);
                        let _e12865 = unpack2x16float(_e12842.y);
                        let _e12867 = unpack2x16float(_e12842.z);
                        let _e12869 = unpack2x16float(_e12842.w);
                        let _e12871 = unpack2x16float(_e12845.x);
                        let _e12927 = ((((((((((vec3<f32>(_e12847.x, _e12847.y, _e12849.x) * 0.282095f) + (vec3<f32>(_e12849.y, _e12851.x, _e12851.y) * _e12065)) + (vec3<f32>(_e12853.x, _e12853.y, _e12855.x) * _e12066)) + (vec3<f32>(_e12855.y, _e12857.x, _e12857.y) * _e12067)) + (vec3<f32>(_e12859.x, _e12859.y, _e12861.x) * _e12069)) + (vec3<f32>(_e12861.y, _e12863.x, _e12863.y) * _e12071)) + (vec3<f32>(_e12865.x, _e12865.y, _e12867.x) * _e12075)) + (vec3<f32>(_e12867.y, _e12869.x, _e12869.y) * _e12076)) + (vec3<f32>(_e12871.x, _e12871.y, unpack2x16float(_e12845.y).x) * _e12080)) * _e12831);
                        let _e12934 = min((_e12062 + vec3<i32>(0i, 1i, 1i)), _e12081);
                        let _e12943 = (_e12032 + ((_e12934.x + (_e12058.x * (_e12934.y + (_e12058.y * _e12934.z)))) * 4i));
                        let _e12950 = ((((((vec3<f32>(_e12934) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12021) * _e11995) * 2f) - _e11995) - _e11994);
                        let _e12956 = (dot((_e12950 * inverseSqrt(max(dot(_e12950, _e12950), 0.0000000001f))), _e12036) + 1f);
                        let _e12962 = (_e12943 + 3i);
                        let _e12966 = global_6.member[_e12962][1u];
                        let _e12971 = (((_e12394 * _e12064.z) * ((0.25f * (_e12956 * _e12956)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12966).y > 0.5f)));
                        let _e12974 = global_6.member[_e12943];
                        let _e12978 = global_6.member[(_e12943 + 1i)];
                        let _e12982 = global_6.member[(_e12943 + 2i)];
                        let _e12985 = global_6.member[_e12962];
                        let _e12987 = unpack2x16float(_e12974.x);
                        let _e12989 = unpack2x16float(_e12974.y);
                        let _e12991 = unpack2x16float(_e12974.z);
                        let _e12993 = unpack2x16float(_e12974.w);
                        let _e12995 = unpack2x16float(_e12978.x);
                        let _e12997 = unpack2x16float(_e12978.y);
                        let _e12999 = unpack2x16float(_e12978.z);
                        let _e13001 = unpack2x16float(_e12978.w);
                        let _e13003 = unpack2x16float(_e12982.x);
                        let _e13005 = unpack2x16float(_e12982.y);
                        let _e13007 = unpack2x16float(_e12982.z);
                        let _e13009 = unpack2x16float(_e12982.w);
                        let _e13011 = unpack2x16float(_e12985.x);
                        let _e13067 = ((((((((((vec3<f32>(_e12987.x, _e12987.y, _e12989.x) * 0.282095f) + (vec3<f32>(_e12989.y, _e12991.x, _e12991.y) * _e12065)) + (vec3<f32>(_e12993.x, _e12993.y, _e12995.x) * _e12066)) + (vec3<f32>(_e12995.y, _e12997.x, _e12997.y) * _e12067)) + (vec3<f32>(_e12999.x, _e12999.y, _e13001.x) * _e12069)) + (vec3<f32>(_e13001.y, _e13003.x, _e13003.y) * _e12071)) + (vec3<f32>(_e13005.x, _e13005.y, _e13007.x) * _e12075)) + (vec3<f32>(_e13007.y, _e13009.x, _e13009.y) * _e12076)) + (vec3<f32>(_e13011.x, _e13011.y, unpack2x16float(_e12985.y).x) * _e12080)) * _e12971);
                        let _e13074 = min((_e12062 + vec3<i32>(1i, 1i, 1i)), _e12081);
                        let _e13083 = (_e12032 + ((_e13074.x + (_e12058.x * (_e13074.y + (_e12058.y * _e13074.z)))) * 4i));
                        let _e13090 = ((((((vec3<f32>(_e13074) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12021) * _e11995) * 2f) - _e11995) - _e11994);
                        let _e13096 = (dot((_e13090 * inverseSqrt(max(dot(_e13090, _e13090), 0.0000000001f))), _e12036) + 1f);
                        let _e13102 = (_e13083 + 3i);
                        let _e13106 = global_6.member[_e13102][1u];
                        let _e13111 = (((_e12535 * _e12064.z) * ((0.25f * (_e13096 * _e13096)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13106).y > 0.5f)));
                        let _e13114 = global_6.member[_e13083];
                        let _e13118 = global_6.member[(_e13083 + 1i)];
                        let _e13122 = global_6.member[(_e13083 + 2i)];
                        let _e13125 = global_6.member[_e13102];
                        let _e13127 = unpack2x16float(_e13114.x);
                        let _e13129 = unpack2x16float(_e13114.y);
                        let _e13131 = unpack2x16float(_e13114.z);
                        let _e13133 = unpack2x16float(_e13114.w);
                        let _e13135 = unpack2x16float(_e13118.x);
                        let _e13137 = unpack2x16float(_e13118.y);
                        let _e13139 = unpack2x16float(_e13118.z);
                        let _e13141 = unpack2x16float(_e13118.w);
                        let _e13143 = unpack2x16float(_e13122.x);
                        let _e13145 = unpack2x16float(_e13122.y);
                        let _e13147 = unpack2x16float(_e13122.z);
                        let _e13149 = unpack2x16float(_e13122.w);
                        let _e13151 = unpack2x16float(_e13125.x);
                        let _e13207 = ((((((((((vec3<f32>(_e13127.x, _e13127.y, _e13129.x) * 0.282095f) + (vec3<f32>(_e13129.y, _e13131.x, _e13131.y) * _e12065)) + (vec3<f32>(_e13133.x, _e13133.y, _e13135.x) * _e12066)) + (vec3<f32>(_e13135.y, _e13137.x, _e13137.y) * _e12067)) + (vec3<f32>(_e13139.x, _e13139.y, _e13141.x) * _e12069)) + (vec3<f32>(_e13141.y, _e13143.x, _e13143.y) * _e12071)) + (vec3<f32>(_e13145.x, _e13145.y, _e13147.x) * _e12075)) + (vec3<f32>(_e13147.y, _e13149.x, _e13149.y) * _e12076)) + (vec3<f32>(_e13151.x, _e13151.y, unpack2x16float(_e13125.y).x) * _e12080)) * _e13111);
                        let _e13212 = (((((((vec4<f32>(_e12222.x, _e12222.y, _e12222.z, _e12126) + vec4<f32>(_e12363.x, _e12363.y, _e12363.z, _e12267)) + vec4<f32>(_e12505.x, _e12505.y, _e12505.z, _e12409)) + vec4<f32>(_e12646.x, _e12646.y, _e12646.z, _e12550)) + vec4<f32>(_e12787.x, _e12787.y, _e12787.z, _e12691)) + vec4<f32>(_e12927.x, _e12927.y, _e12927.z, _e12831)) + vec4<f32>(_e13067.x, _e13067.y, _e13067.z, _e12971)) + vec4<f32>(_e13207.x, _e13207.y, _e13207.z, _e13111));
                        phi_44618_ = _e11957;
                        if (_e13212.w > 0.00001f) {
                            phi_44618_ = mix(_e11957, ((max(_e13212.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e13212.w)) * _e12026.z), vec3(_e12014));
                        }
                        let _e13224 = phi_44618_;
                        phi_44617_ = _e13224;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13226 = phi_44617_;
                        phi_42330_ = _e13226;
                        phi_42329_ = (_e11959 + 1i);
                    }
                }
                let _e15721 = local_179;
                phi_42423_ = _e15721;
            }
            let _e13229 = phi_42423_;
            let _e13232 = global.member_34[0u];
            phi_42444_ = _e11944;
            if (_e13232 > 0.5f) {
                phi_42401_ = vec3<f32>(0f, 0f, 0f);
                phi_42335_ = 0f;
                phi_42334_ = 0i;
                loop {
                    let _e13236 = phi_42401_;
                    let _e13238 = phi_42335_;
                    let _e13240 = phi_42334_;
                    local_143 = _e13238;
                    local_144 = _e13236;
                    if (_e13240 < i32(_e13232)) {
                        if (_e13238 > 0.999f) {
                            break;
                        }
                        let _e13243 = (_e13240 * 8i);
                        let _e13246 = global_6.member[_e13243];
                        let _e13247 = bitcast<vec4<f32>>(_e13246);
                        let _e13251 = global_6.member[(_e13243 + 1i)];
                        let _e13252 = bitcast<vec4<f32>>(_e13251);
                        let _e13256 = global_6.member[(_e13243 + 2i)];
                        let _e13257 = bitcast<vec4<f32>>(_e13256);
                        let _e13258 = _e13247.xyz;
                        let _e13262 = _e13252.xyz;
                        let _e13266 = _e13257.xyz;
                        let _e13270 = vec3<f32>((dot(_e13258, _e1452) + _e13247.w), (dot(_e13262, _e1452) + _e13252.w), (dot(_e13266, _e1452) + _e13257.w));
                        let _e13274 = global_6.member[(_e13243 + 3i)];
                        let _e13275 = bitcast<vec4<f32>>(_e13274);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e13280 = (_e13275.xyz - abs(_e13270));
                                let _e13285 = min(_e13280.x, min(_e13280.y, _e13280.z));
                                if (_e13285 <= 0f) {
                                    phi_42336_ = 0f;
                                    break;
                                }
                                if (_e13275.w <= 0f) {
                                    phi_42336_ = 1f;
                                    break;
                                }
                                let _e13289 = min((_e13285 / _e13275.w), 1f);
                                phi_42336_ = ((_e13289 * _e13289) * (3f - (2f * _e13289)));
                                break;
                            }
                        }
                        let _e13295 = phi_42336_;
                        if (_e13295 <= 0f) {
                            phi_44623_ = _e13236;
                            phi_44622_ = _e13238;
                            continue;
                        }
                        let _e13300 = global_6.member[(_e13243 + 4i)];
                        let _e13301 = bitcast<vec4<f32>>(_e13300);
                        let _e13305 = global_6.member[(_e13243 + 5i)];
                        let _e13306 = bitcast<vec4<f32>>(_e13305);
                        let _e13310 = vec3<f32>(dot(_e13258, _e11730), dot(_e13262, _e11730), dot(_e13266, _e11730));
                        if (_e13301.w > 0.5f) {
                            let _e13313 = _e13301.xyz;
                            let _e13315 = -(_e13313);
                            let _e13316 = clamp(_e13270, _e13315, _e13313);
                            let _e13320 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e13310));
                            let _e13324 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e13315, _e13313, step(vec3<f32>(0f, 0f, 0f), _e13310)) - _e13316) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e13310, _e13320)), _e13320);
                            let _e13333 = ((_e13316 + (_e13310 * max(min(_e13324.x, min(_e13324.y, _e13324.z)), 0f))) - _e13306.xyz);
                            if (dot(_e13333, _e13333) > 0.000000000001f) {
                                phi_42337_ = normalize(_e13333);
                            } else {
                                phi_42337_ = _e13310;
                            }
                            let _e13338 = phi_42337_;
                            phi_42338_ = _e13338;
                        } else {
                            phi_42338_ = _e13310;
                        }
                        let _e13340 = phi_42338_;
                        let _e13345 = global_6.member[(_e13243 + 6i)][0u];
                        let _e13346 = bitcast<i32>(_e13345);
                        let _e13357 = vec2<f32>(((atan2(_e13340.x, -(_e13340.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e13340.y, -1f, 1f)) * 0.31830987f));
                        let _e13358 = (_e11728 * 5f);
                        let _e13360 = min(i32(_e13358), 4i);
                        local_6 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13362 = local_6[_e13360];
                        let _e13364 = (_e13346 + _e13362.x);
                        let _e13368 = ((_e13357 * vec2<f32>(_e13362.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13369 = floor(_e13368);
                        let _e13370 = (_e13368 - _e13369);
                        let _e13372 = i32(_e13369.x);
                        let _e13374 = i32(_e13369.y);
                        phi_42339_ = _e13372;
                        if (_e13372 < 0i) {
                            phi_42339_ = (_e13372 + _e13362.y);
                        }
                        let _e13379 = phi_42339_;
                        phi_42340_ = _e13379;
                        if (_e13379 >= _e13362.y) {
                            phi_42340_ = (_e13379 - _e13362.y);
                        }
                        let _e13384 = phi_42340_;
                        let _e13385 = (_e13384 + 1i);
                        let _e13387 = select(_e13385, 0i, (_e13385 == _e13362.y));
                        let _e13394 = (_e13364 + (max(_e13374, 0i) * _e13362.y));
                        let _e13395 = (_e13394 + _e13384);
                        let _e13400 = global_6.member[(_e13395 >> bitcast<u32>(1i))];
                        if ((_e13395 & 1i) == 0i) {
                            phi_42346_ = _e13400.xy;
                        } else {
                            phi_42346_ = _e13400.zw;
                        }
                        let _e13406 = phi_42346_;
                        let _e13408 = unpack2x16float(_e13406.x);
                        let _e13415 = (_e13394 + _e13387);
                        let _e13420 = global_6.member[(_e13415 >> bitcast<u32>(1i))];
                        if ((_e13415 & 1i) == 0i) {
                            phi_42348_ = _e13420.xy;
                        } else {
                            phi_42348_ = _e13420.zw;
                        }
                        let _e13426 = phi_42348_;
                        let _e13428 = unpack2x16float(_e13426.x);
                        let _e13436 = (_e13364 + (min((_e13374 + 1i), (_e13362.z - 1i)) * _e13362.y));
                        let _e13437 = (_e13436 + _e13384);
                        let _e13442 = global_6.member[(_e13437 >> bitcast<u32>(1i))];
                        if ((_e13437 & 1i) == 0i) {
                            phi_42351_ = _e13442.xy;
                        } else {
                            phi_42351_ = _e13442.zw;
                        }
                        let _e13448 = phi_42351_;
                        let _e13450 = unpack2x16float(_e13448.x);
                        let _e13457 = (_e13436 + _e13387);
                        let _e13462 = global_6.member[(_e13457 >> bitcast<u32>(1i))];
                        if ((_e13457 & 1i) == 0i) {
                            phi_42352_ = _e13462.xy;
                        } else {
                            phi_42352_ = _e13462.zw;
                        }
                        let _e13468 = phi_42352_;
                        let _e13470 = unpack2x16float(_e13468.x);
                        let _e13478 = vec3(_e13370.x);
                        local_5 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13486 = local_5[(_e13360 + 1i)];
                        let _e13488 = (_e13346 + _e13486.x);
                        let _e13492 = ((_e13357 * vec2<f32>(_e13486.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13493 = floor(_e13492);
                        let _e13494 = (_e13492 - _e13493);
                        let _e13496 = i32(_e13493.x);
                        let _e13498 = i32(_e13493.y);
                        phi_42353_ = _e13496;
                        if (_e13496 < 0i) {
                            phi_42353_ = (_e13496 + _e13486.y);
                        }
                        let _e13503 = phi_42353_;
                        phi_42354_ = _e13503;
                        if (_e13503 >= _e13486.y) {
                            phi_42354_ = (_e13503 - _e13486.y);
                        }
                        let _e13508 = phi_42354_;
                        let _e13509 = (_e13508 + 1i);
                        let _e13511 = select(_e13509, 0i, (_e13509 == _e13486.y));
                        let _e13518 = (_e13488 + (max(_e13498, 0i) * _e13486.y));
                        let _e13519 = (_e13518 + _e13508);
                        let _e13524 = global_6.member[(_e13519 >> bitcast<u32>(1i))];
                        if ((_e13519 & 1i) == 0i) {
                            phi_42360_ = _e13524.xy;
                        } else {
                            phi_42360_ = _e13524.zw;
                        }
                        let _e13530 = phi_42360_;
                        let _e13532 = unpack2x16float(_e13530.x);
                        let _e13539 = (_e13518 + _e13511);
                        let _e13544 = global_6.member[(_e13539 >> bitcast<u32>(1i))];
                        if ((_e13539 & 1i) == 0i) {
                            phi_42362_ = _e13544.xy;
                        } else {
                            phi_42362_ = _e13544.zw;
                        }
                        let _e13550 = phi_42362_;
                        let _e13552 = unpack2x16float(_e13550.x);
                        let _e13560 = (_e13488 + (min((_e13498 + 1i), (_e13486.z - 1i)) * _e13486.y));
                        let _e13561 = (_e13560 + _e13508);
                        let _e13566 = global_6.member[(_e13561 >> bitcast<u32>(1i))];
                        if ((_e13561 & 1i) == 0i) {
                            phi_42365_ = _e13566.xy;
                        } else {
                            phi_42365_ = _e13566.zw;
                        }
                        let _e13572 = phi_42365_;
                        let _e13574 = unpack2x16float(_e13572.x);
                        let _e13581 = (_e13560 + _e13511);
                        let _e13586 = global_6.member[(_e13581 >> bitcast<u32>(1i))];
                        if ((_e13581 & 1i) == 0i) {
                            phi_42366_ = _e13586.xy;
                        } else {
                            phi_42366_ = _e13586.zw;
                        }
                        let _e13592 = phi_42366_;
                        let _e13594 = unpack2x16float(_e13592.x);
                        let _e13602 = vec3(_e13494.x);
                        let _e13615 = (_e13295 * (1f - _e13238));
                        phi_44623_ = (_e13236 + ((mix(mix(mix(vec3<f32>(_e13408.x, _e13408.y, unpack2x16float(_e13406.y).x), vec3<f32>(_e13428.x, _e13428.y, unpack2x16float(_e13426.y).x), _e13478), mix(vec3<f32>(_e13450.x, _e13450.y, unpack2x16float(_e13448.y).x), vec3<f32>(_e13470.x, _e13470.y, unpack2x16float(_e13468.y).x), _e13478), vec3(_e13370.y)), mix(mix(vec3<f32>(_e13532.x, _e13532.y, unpack2x16float(_e13530.y).x), vec3<f32>(_e13552.x, _e13552.y, unpack2x16float(_e13550.y).x), _e13602), mix(vec3<f32>(_e13574.x, _e13574.y, unpack2x16float(_e13572.y).x), vec3<f32>(_e13594.x, _e13594.y, unpack2x16float(_e13592.y).x), _e13602), vec3(_e13494.y)), vec3((_e13358 - f32(_e13360)))) * _e13306.w) * _e13615));
                        phi_44622_ = (_e13238 + _e13615);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13620 = phi_44623_;
                        let _e13622 = phi_44622_;
                        phi_42401_ = _e13620;
                        phi_42335_ = _e13622;
                        phi_42334_ = (_e13240 + 1i);
                    }
                }
                let _e13625 = local_143;
                let _e13629 = local_144;
                phi_42444_ = (_e13629 + (_e11944 * (1f - _e13625)));
            }
            let _e13632 = phi_42444_;
            if _e11734 {
                let _e13637 = textureSample(global_9, global_10, (((vec2<f32>(_e8693, _e11728) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_42445_ = _e13637.xy;
            } else {
                let _e13640 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e11728) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_42445_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e13640.x * _e13640.x), exp2((-9.28f * _e8693))) * _e13640.x) + _e13640.y)) + _e13640.zw);
            }
            let _e13653 = phi_42445_;
            let _e13658 = ((_e8697 * _e13653.x) + vec3(_e13653.y));
            let _e13667 = (_e11714 + ((_e13658 * _e13632) * _e2333));
            phi_44070_ = _e13667;
            phi_43408_ = (((_e2239 * (1f - _e4660)) * ((_e11716 * (vec3<f32>(1f, 1f, 1f) - _e8697)) + (((vec3<f32>(1f, 1f, 1f) - _e13658) * _e13229) * _e2333))) + _e13667);
        }
        let _e13671 = phi_44070_;
        let _e13673 = phi_43408_;
        phi_44050_ = _e13671;
        phi_43404_ = _e13673;
    }
    let _e13675 = phi_44050_;
    let _e13677 = phi_43404_;
    let _e13680 = global_11.member_1[1u];
    let _e13684 = global_11.member_5;
    let _e13686 = textureSample(global_35, global_8, _e469);
    let _e13689 = global_32;
    let _e13694 = global_34[2u];
    let _e13698 = -(length(_e1453));
    let _e13701 = global.member_7[3u];
    let _e13707 = global.member_9[3u];
    phi_43614_ = (1f - exp((_e13698 * _e13701)));
    if (_e13707 != 0f) {
        let _e13711 = (_e13707 * (_e1452 - _e1451).y);
        if (abs(_e13711) < 0.0001f) {
            phi_43611_ = (1f - (0.5f * _e13711));
        } else {
            phi_43611_ = ((1f - exp(min(-(_e13711), 60f))) / _e13711);
        }
        let _e13722 = phi_43611_;
        let _e13726 = global.member_6[1u];
        let _e13729 = global.member_6[3u];
        phi_43614_ = (1f - exp(((_e13698 * (_e13701 * exp(min((-(_e13707) * (_e13726 - _e13729)), 30f)))) * _e13722)));
    }
    let _e13740 = phi_43614_;
    let _e13742 = global.member_7;
    let _e13748 = global.member_34[2u];
    phi_44045_ = mix((mix(_e13677, _e2239, vec3(_e13680)) + (((_e13684.xyz * _e13686.xyz) * (vec3<f32>(1f, 1f, 1f) + _e13689.yzw)) * _e13694)), _e13742.xyz, vec3(_e13740));
    if (_e13748 > 0.5f) {
        let _e13752 = global.member_29[0u];
        if (_e13752 > 0.5f) {
            let _e13755 = global.member_29;
            let _e13762 = ((_e13755.z * _e1444.x) - (_e13755.w * _e1444.z));
            let _e13766 = ((_e13755.w * _e1444.x) + (_e13755.z * _e1444.z));
            let _e13770 = (1.092548f * _e13762);
            local_4 = array<f32, 9>(0.282095f, (0.488603f * _e1444.y), (0.488603f * _e13766), (0.488603f * _e13762), (_e13770 * _e1444.y), ((1.092548f * _e1444.y) * _e13766), (0.315392f * (((3f * _e13766) * _e13766) - 1f)), (_e13770 * _e13766), (0.546274f * ((_e13762 * _e13762) - (_e1444.y * _e1444.y))));
            phi_43832_ = vec3<f32>(0f, 0f, 0f);
            phi_43831_ = 0i;
            loop {
                let _e13785 = phi_43832_;
                let _e13787 = phi_43831_;
                local_145 = _e13785;
                if (_e13787 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e13791 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e13787, 0i)), 0i);
                    let _e13794 = local_4[_e13787];
                    phi_43832_ = (_e13785 + (_e13791.xyz * _e13794));
                    phi_43831_ = (_e13787 + 1i);
                }
            }
            let _e13799 = local_145;
            let _e13803 = global.member_29[1u];
            phi_43833_ = (max(_e13799, vec3<f32>(0f, 0f, 0f)) * _e13803);
        } else {
            let _e13806 = global.member_9;
            let _e13809 = global.member_8;
            let _e13818 = global.member_8[3u];
            phi_43833_ = (mix(_e13806.xyz, _e13809.xyz, vec3(((_e1444.y * 0.5f) + 0.5f))) * _e13818);
        }
        let _e13821 = phi_43833_;
        let _e13824 = global.member_34[1u];
        phi_43838_ = _e13821;
        if (_e13824 > 0.5f) {
            let _e13829 = global.member_34[0u];
            phi_43837_ = _e13821;
            phi_43836_ = 0i;
            loop {
                let _e13832 = phi_43837_;
                let _e13834 = phi_43836_;
                local_180 = _e13832;
                if (_e13834 < i32(_e13824)) {
                    let _e13837 = (8i * (i32(_e13829) + _e13834));
                    let _e13841 = global_6.member[(_e13837 + 3i)];
                    let _e13842 = bitcast<vec4<f32>>(_e13841);
                    let _e13845 = global_6.member[_e13837];
                    let _e13846 = bitcast<vec4<f32>>(_e13845);
                    let _e13850 = global_6.member[(_e13837 + 1i)];
                    let _e13851 = bitcast<vec4<f32>>(_e13850);
                    let _e13855 = global_6.member[(_e13837 + 2i)];
                    let _e13856 = bitcast<vec4<f32>>(_e13855);
                    let _e13857 = _e13846.xyz;
                    let _e13861 = _e13851.xyz;
                    let _e13865 = _e13856.xyz;
                    let _e13869 = vec3<f32>((dot(_e13857, _e1452) + _e13846.w), (dot(_e13861, _e1452) + _e13851.w), (dot(_e13865, _e1452) + _e13856.w));
                    let _e13870 = _e13842.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e13874 = (_e13870 - abs(_e13869));
                            let _e13879 = min(_e13874.x, min(_e13874.y, _e13874.z));
                            if (_e13879 <= 0f) {
                                phi_44390_ = 0f;
                                break;
                            }
                            if (_e13842.w <= 0f) {
                                phi_44390_ = 1f;
                                break;
                            }
                            let _e13883 = min((_e13879 / _e13842.w), 1f);
                            phi_44390_ = ((_e13883 * _e13883) * (3f - (2f * _e13883)));
                            break;
                        }
                    }
                    let _e13889 = phi_44390_;
                    if (_e13889 <= 0f) {
                        phi_44744_ = _e13832;
                        continue;
                    }
                    let _e13894 = global_6.member[(_e13837 + 4i)];
                    let _e13896 = bitcast<vec4<f32>>(_e13894).xyz;
                    let _e13900 = global_6.member[(_e13837 + 5i)];
                    let _e13901 = bitcast<vec4<f32>>(_e13900);
                    let _e13906 = global_6.member[(_e13837 + 6i)][0u];
                    let _e13907 = bitcast<i32>(_e13906);
                    let _e13908 = dot(_e13857, _e1444);
                    let _e13909 = dot(_e13861, _e1444);
                    let _e13910 = dot(_e13865, _e1444);
                    let _e13911 = vec3<f32>(_e13908, _e13909, _e13910);
                    let _e13917 = ((_e1452 + (_e1444 * _e13901.x)) + (_e1454 * _e13901.y));
                    let _e13932 = clamp(((((vec3<f32>((dot(_e13857, _e13917) + _e13846.w), (dot(_e13861, _e13917) + _e13851.w), (dot(_e13865, _e13917) + _e13856.w)) + _e13870) / max((_e13870 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e13896) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e13896 - vec3<f32>(1f, 1f, 1f)));
                    let _e13933 = vec3<i32>(_e13896);
                    let _e13937 = min(vec3<i32>(_e13932), max((_e13933 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e13939 = (_e13932 - vec3<f32>(_e13937));
                    let _e13940 = (0.488603f * _e13909);
                    let _e13941 = (0.488603f * _e13910);
                    let _e13942 = (0.488603f * _e13908);
                    let _e13943 = (1.092548f * _e13908);
                    let _e13944 = (_e13943 * _e13909);
                    let _e13946 = ((1.092548f * _e13909) * _e13910);
                    let _e13950 = (0.315392f * (((3f * _e13910) * _e13910) - 1f));
                    let _e13951 = (_e13943 * _e13910);
                    let _e13955 = (0.546274f * ((_e13908 * _e13908) - (_e13909 * _e13909)));
                    let _e13956 = (_e13933 - vec3<i32>(1i, 1i, 1i));
                    let _e13957 = min(_e13937, _e13956);
                    let _e13968 = (_e13907 + ((_e13957.x + (_e13933.x * (_e13957.y + (_e13933.y * _e13957.z)))) * 4i));
                    let _e13969 = (vec3<f32>(1f, 1f, 1f) - _e13939);
                    let _e13976 = ((((((vec3<f32>(_e13957) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13896) * _e13870) * 2f) - _e13870) - _e13869);
                    let _e13982 = (dot((_e13976 * inverseSqrt(max(dot(_e13976, _e13976), 0.0000000001f))), _e13911) + 1f);
                    let _e13985 = (_e13969.x * _e13969.y);
                    let _e13992 = (_e13968 + 3i);
                    let _e13996 = global_6.member[_e13992][1u];
                    let _e14001 = (((_e13985 * _e13969.z) * ((0.25f * (_e13982 * _e13982)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13996).y > 0.5f)));
                    let _e14004 = global_6.member[_e13968];
                    let _e14008 = global_6.member[(_e13968 + 1i)];
                    let _e14012 = global_6.member[(_e13968 + 2i)];
                    let _e14015 = global_6.member[_e13992];
                    let _e14017 = unpack2x16float(_e14004.x);
                    let _e14019 = unpack2x16float(_e14004.y);
                    let _e14021 = unpack2x16float(_e14004.z);
                    let _e14023 = unpack2x16float(_e14004.w);
                    let _e14025 = unpack2x16float(_e14008.x);
                    let _e14027 = unpack2x16float(_e14008.y);
                    let _e14029 = unpack2x16float(_e14008.z);
                    let _e14031 = unpack2x16float(_e14008.w);
                    let _e14033 = unpack2x16float(_e14012.x);
                    let _e14035 = unpack2x16float(_e14012.y);
                    let _e14037 = unpack2x16float(_e14012.z);
                    let _e14039 = unpack2x16float(_e14012.w);
                    let _e14041 = unpack2x16float(_e14015.x);
                    let _e14097 = ((((((((((vec3<f32>(_e14017.x, _e14017.y, _e14019.x) * 0.282095f) + (vec3<f32>(_e14019.y, _e14021.x, _e14021.y) * _e13940)) + (vec3<f32>(_e14023.x, _e14023.y, _e14025.x) * _e13941)) + (vec3<f32>(_e14025.y, _e14027.x, _e14027.y) * _e13942)) + (vec3<f32>(_e14029.x, _e14029.y, _e14031.x) * _e13944)) + (vec3<f32>(_e14031.y, _e14033.x, _e14033.y) * _e13946)) + (vec3<f32>(_e14035.x, _e14035.y, _e14037.x) * _e13950)) + (vec3<f32>(_e14037.y, _e14039.x, _e14039.y) * _e13951)) + (vec3<f32>(_e14041.x, _e14041.y, unpack2x16float(_e14015.y).x) * _e13955)) * _e14001);
                    let _e14103 = min((_e13937 + vec3<i32>(1i, 0i, 0i)), _e13956);
                    let _e14112 = (_e13907 + ((_e14103.x + (_e13933.x * (_e14103.y + (_e13933.y * _e14103.z)))) * 4i));
                    let _e14119 = ((((((vec3<f32>(_e14103) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13896) * _e13870) * 2f) - _e13870) - _e13869);
                    let _e14125 = (dot((_e14119 * inverseSqrt(max(dot(_e14119, _e14119), 0.0000000001f))), _e13911) + 1f);
                    let _e14127 = (_e13939.x * _e13969.y);
                    let _e14133 = (_e14112 + 3i);
                    let _e14137 = global_6.member[_e14133][1u];
                    let _e14142 = (((_e14127 * _e13969.z) * ((0.25f * (_e14125 * _e14125)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14137).y > 0.5f)));
                    let _e14145 = global_6.member[_e14112];
                    let _e14149 = global_6.member[(_e14112 + 1i)];
                    let _e14153 = global_6.member[(_e14112 + 2i)];
                    let _e14156 = global_6.member[_e14133];
                    let _e14158 = unpack2x16float(_e14145.x);
                    let _e14160 = unpack2x16float(_e14145.y);
                    let _e14162 = unpack2x16float(_e14145.z);
                    let _e14164 = unpack2x16float(_e14145.w);
                    let _e14166 = unpack2x16float(_e14149.x);
                    let _e14168 = unpack2x16float(_e14149.y);
                    let _e14170 = unpack2x16float(_e14149.z);
                    let _e14172 = unpack2x16float(_e14149.w);
                    let _e14174 = unpack2x16float(_e14153.x);
                    let _e14176 = unpack2x16float(_e14153.y);
                    let _e14178 = unpack2x16float(_e14153.z);
                    let _e14180 = unpack2x16float(_e14153.w);
                    let _e14182 = unpack2x16float(_e14156.x);
                    let _e14238 = ((((((((((vec3<f32>(_e14158.x, _e14158.y, _e14160.x) * 0.282095f) + (vec3<f32>(_e14160.y, _e14162.x, _e14162.y) * _e13940)) + (vec3<f32>(_e14164.x, _e14164.y, _e14166.x) * _e13941)) + (vec3<f32>(_e14166.y, _e14168.x, _e14168.y) * _e13942)) + (vec3<f32>(_e14170.x, _e14170.y, _e14172.x) * _e13944)) + (vec3<f32>(_e14172.y, _e14174.x, _e14174.y) * _e13946)) + (vec3<f32>(_e14176.x, _e14176.y, _e14178.x) * _e13950)) + (vec3<f32>(_e14178.y, _e14180.x, _e14180.y) * _e13951)) + (vec3<f32>(_e14182.x, _e14182.y, unpack2x16float(_e14156.y).x) * _e13955)) * _e14142);
                    let _e14245 = min((_e13937 + vec3<i32>(0i, 1i, 0i)), _e13956);
                    let _e14254 = (_e13907 + ((_e14245.x + (_e13933.x * (_e14245.y + (_e13933.y * _e14245.z)))) * 4i));
                    let _e14261 = ((((((vec3<f32>(_e14245) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13896) * _e13870) * 2f) - _e13870) - _e13869);
                    let _e14267 = (dot((_e14261 * inverseSqrt(max(dot(_e14261, _e14261), 0.0000000001f))), _e13911) + 1f);
                    let _e14269 = (_e13969.x * _e13939.y);
                    let _e14275 = (_e14254 + 3i);
                    let _e14279 = global_6.member[_e14275][1u];
                    let _e14284 = (((_e14269 * _e13969.z) * ((0.25f * (_e14267 * _e14267)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14279).y > 0.5f)));
                    let _e14287 = global_6.member[_e14254];
                    let _e14291 = global_6.member[(_e14254 + 1i)];
                    let _e14295 = global_6.member[(_e14254 + 2i)];
                    let _e14298 = global_6.member[_e14275];
                    let _e14300 = unpack2x16float(_e14287.x);
                    let _e14302 = unpack2x16float(_e14287.y);
                    let _e14304 = unpack2x16float(_e14287.z);
                    let _e14306 = unpack2x16float(_e14287.w);
                    let _e14308 = unpack2x16float(_e14291.x);
                    let _e14310 = unpack2x16float(_e14291.y);
                    let _e14312 = unpack2x16float(_e14291.z);
                    let _e14314 = unpack2x16float(_e14291.w);
                    let _e14316 = unpack2x16float(_e14295.x);
                    let _e14318 = unpack2x16float(_e14295.y);
                    let _e14320 = unpack2x16float(_e14295.z);
                    let _e14322 = unpack2x16float(_e14295.w);
                    let _e14324 = unpack2x16float(_e14298.x);
                    let _e14380 = ((((((((((vec3<f32>(_e14300.x, _e14300.y, _e14302.x) * 0.282095f) + (vec3<f32>(_e14302.y, _e14304.x, _e14304.y) * _e13940)) + (vec3<f32>(_e14306.x, _e14306.y, _e14308.x) * _e13941)) + (vec3<f32>(_e14308.y, _e14310.x, _e14310.y) * _e13942)) + (vec3<f32>(_e14312.x, _e14312.y, _e14314.x) * _e13944)) + (vec3<f32>(_e14314.y, _e14316.x, _e14316.y) * _e13946)) + (vec3<f32>(_e14318.x, _e14318.y, _e14320.x) * _e13950)) + (vec3<f32>(_e14320.y, _e14322.x, _e14322.y) * _e13951)) + (vec3<f32>(_e14324.x, _e14324.y, unpack2x16float(_e14298.y).x) * _e13955)) * _e14284);
                    let _e14387 = min((_e13937 + vec3<i32>(1i, 1i, 0i)), _e13956);
                    let _e14396 = (_e13907 + ((_e14387.x + (_e13933.x * (_e14387.y + (_e13933.y * _e14387.z)))) * 4i));
                    let _e14403 = ((((((vec3<f32>(_e14387) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13896) * _e13870) * 2f) - _e13870) - _e13869);
                    let _e14409 = (dot((_e14403 * inverseSqrt(max(dot(_e14403, _e14403), 0.0000000001f))), _e13911) + 1f);
                    let _e14410 = (_e13939.x * _e13939.y);
                    let _e14416 = (_e14396 + 3i);
                    let _e14420 = global_6.member[_e14416][1u];
                    let _e14425 = (((_e14410 * _e13969.z) * ((0.25f * (_e14409 * _e14409)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14420).y > 0.5f)));
                    let _e14428 = global_6.member[_e14396];
                    let _e14432 = global_6.member[(_e14396 + 1i)];
                    let _e14436 = global_6.member[(_e14396 + 2i)];
                    let _e14439 = global_6.member[_e14416];
                    let _e14441 = unpack2x16float(_e14428.x);
                    let _e14443 = unpack2x16float(_e14428.y);
                    let _e14445 = unpack2x16float(_e14428.z);
                    let _e14447 = unpack2x16float(_e14428.w);
                    let _e14449 = unpack2x16float(_e14432.x);
                    let _e14451 = unpack2x16float(_e14432.y);
                    let _e14453 = unpack2x16float(_e14432.z);
                    let _e14455 = unpack2x16float(_e14432.w);
                    let _e14457 = unpack2x16float(_e14436.x);
                    let _e14459 = unpack2x16float(_e14436.y);
                    let _e14461 = unpack2x16float(_e14436.z);
                    let _e14463 = unpack2x16float(_e14436.w);
                    let _e14465 = unpack2x16float(_e14439.x);
                    let _e14521 = ((((((((((vec3<f32>(_e14441.x, _e14441.y, _e14443.x) * 0.282095f) + (vec3<f32>(_e14443.y, _e14445.x, _e14445.y) * _e13940)) + (vec3<f32>(_e14447.x, _e14447.y, _e14449.x) * _e13941)) + (vec3<f32>(_e14449.y, _e14451.x, _e14451.y) * _e13942)) + (vec3<f32>(_e14453.x, _e14453.y, _e14455.x) * _e13944)) + (vec3<f32>(_e14455.y, _e14457.x, _e14457.y) * _e13946)) + (vec3<f32>(_e14459.x, _e14459.y, _e14461.x) * _e13950)) + (vec3<f32>(_e14461.y, _e14463.x, _e14463.y) * _e13951)) + (vec3<f32>(_e14465.x, _e14465.y, unpack2x16float(_e14439.y).x) * _e13955)) * _e14425);
                    let _e14528 = min((_e13937 + vec3<i32>(0i, 0i, 1i)), _e13956);
                    let _e14537 = (_e13907 + ((_e14528.x + (_e13933.x * (_e14528.y + (_e13933.y * _e14528.z)))) * 4i));
                    let _e14544 = ((((((vec3<f32>(_e14528) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13896) * _e13870) * 2f) - _e13870) - _e13869);
                    let _e14550 = (dot((_e14544 * inverseSqrt(max(dot(_e14544, _e14544), 0.0000000001f))), _e13911) + 1f);
                    let _e14557 = (_e14537 + 3i);
                    let _e14561 = global_6.member[_e14557][1u];
                    let _e14566 = (((_e13985 * _e13939.z) * ((0.25f * (_e14550 * _e14550)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14561).y > 0.5f)));
                    let _e14569 = global_6.member[_e14537];
                    let _e14573 = global_6.member[(_e14537 + 1i)];
                    let _e14577 = global_6.member[(_e14537 + 2i)];
                    let _e14580 = global_6.member[_e14557];
                    let _e14582 = unpack2x16float(_e14569.x);
                    let _e14584 = unpack2x16float(_e14569.y);
                    let _e14586 = unpack2x16float(_e14569.z);
                    let _e14588 = unpack2x16float(_e14569.w);
                    let _e14590 = unpack2x16float(_e14573.x);
                    let _e14592 = unpack2x16float(_e14573.y);
                    let _e14594 = unpack2x16float(_e14573.z);
                    let _e14596 = unpack2x16float(_e14573.w);
                    let _e14598 = unpack2x16float(_e14577.x);
                    let _e14600 = unpack2x16float(_e14577.y);
                    let _e14602 = unpack2x16float(_e14577.z);
                    let _e14604 = unpack2x16float(_e14577.w);
                    let _e14606 = unpack2x16float(_e14580.x);
                    let _e14662 = ((((((((((vec3<f32>(_e14582.x, _e14582.y, _e14584.x) * 0.282095f) + (vec3<f32>(_e14584.y, _e14586.x, _e14586.y) * _e13940)) + (vec3<f32>(_e14588.x, _e14588.y, _e14590.x) * _e13941)) + (vec3<f32>(_e14590.y, _e14592.x, _e14592.y) * _e13942)) + (vec3<f32>(_e14594.x, _e14594.y, _e14596.x) * _e13944)) + (vec3<f32>(_e14596.y, _e14598.x, _e14598.y) * _e13946)) + (vec3<f32>(_e14600.x, _e14600.y, _e14602.x) * _e13950)) + (vec3<f32>(_e14602.y, _e14604.x, _e14604.y) * _e13951)) + (vec3<f32>(_e14606.x, _e14606.y, unpack2x16float(_e14580.y).x) * _e13955)) * _e14566);
                    let _e14669 = min((_e13937 + vec3<i32>(1i, 0i, 1i)), _e13956);
                    let _e14678 = (_e13907 + ((_e14669.x + (_e13933.x * (_e14669.y + (_e13933.y * _e14669.z)))) * 4i));
                    let _e14685 = ((((((vec3<f32>(_e14669) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13896) * _e13870) * 2f) - _e13870) - _e13869);
                    let _e14691 = (dot((_e14685 * inverseSqrt(max(dot(_e14685, _e14685), 0.0000000001f))), _e13911) + 1f);
                    let _e14697 = (_e14678 + 3i);
                    let _e14701 = global_6.member[_e14697][1u];
                    let _e14706 = (((_e14127 * _e13939.z) * ((0.25f * (_e14691 * _e14691)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14701).y > 0.5f)));
                    let _e14709 = global_6.member[_e14678];
                    let _e14713 = global_6.member[(_e14678 + 1i)];
                    let _e14717 = global_6.member[(_e14678 + 2i)];
                    let _e14720 = global_6.member[_e14697];
                    let _e14722 = unpack2x16float(_e14709.x);
                    let _e14724 = unpack2x16float(_e14709.y);
                    let _e14726 = unpack2x16float(_e14709.z);
                    let _e14728 = unpack2x16float(_e14709.w);
                    let _e14730 = unpack2x16float(_e14713.x);
                    let _e14732 = unpack2x16float(_e14713.y);
                    let _e14734 = unpack2x16float(_e14713.z);
                    let _e14736 = unpack2x16float(_e14713.w);
                    let _e14738 = unpack2x16float(_e14717.x);
                    let _e14740 = unpack2x16float(_e14717.y);
                    let _e14742 = unpack2x16float(_e14717.z);
                    let _e14744 = unpack2x16float(_e14717.w);
                    let _e14746 = unpack2x16float(_e14720.x);
                    let _e14802 = ((((((((((vec3<f32>(_e14722.x, _e14722.y, _e14724.x) * 0.282095f) + (vec3<f32>(_e14724.y, _e14726.x, _e14726.y) * _e13940)) + (vec3<f32>(_e14728.x, _e14728.y, _e14730.x) * _e13941)) + (vec3<f32>(_e14730.y, _e14732.x, _e14732.y) * _e13942)) + (vec3<f32>(_e14734.x, _e14734.y, _e14736.x) * _e13944)) + (vec3<f32>(_e14736.y, _e14738.x, _e14738.y) * _e13946)) + (vec3<f32>(_e14740.x, _e14740.y, _e14742.x) * _e13950)) + (vec3<f32>(_e14742.y, _e14744.x, _e14744.y) * _e13951)) + (vec3<f32>(_e14746.x, _e14746.y, unpack2x16float(_e14720.y).x) * _e13955)) * _e14706);
                    let _e14809 = min((_e13937 + vec3<i32>(0i, 1i, 1i)), _e13956);
                    let _e14818 = (_e13907 + ((_e14809.x + (_e13933.x * (_e14809.y + (_e13933.y * _e14809.z)))) * 4i));
                    let _e14825 = ((((((vec3<f32>(_e14809) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13896) * _e13870) * 2f) - _e13870) - _e13869);
                    let _e14831 = (dot((_e14825 * inverseSqrt(max(dot(_e14825, _e14825), 0.0000000001f))), _e13911) + 1f);
                    let _e14837 = (_e14818 + 3i);
                    let _e14841 = global_6.member[_e14837][1u];
                    let _e14846 = (((_e14269 * _e13939.z) * ((0.25f * (_e14831 * _e14831)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14841).y > 0.5f)));
                    let _e14849 = global_6.member[_e14818];
                    let _e14853 = global_6.member[(_e14818 + 1i)];
                    let _e14857 = global_6.member[(_e14818 + 2i)];
                    let _e14860 = global_6.member[_e14837];
                    let _e14862 = unpack2x16float(_e14849.x);
                    let _e14864 = unpack2x16float(_e14849.y);
                    let _e14866 = unpack2x16float(_e14849.z);
                    let _e14868 = unpack2x16float(_e14849.w);
                    let _e14870 = unpack2x16float(_e14853.x);
                    let _e14872 = unpack2x16float(_e14853.y);
                    let _e14874 = unpack2x16float(_e14853.z);
                    let _e14876 = unpack2x16float(_e14853.w);
                    let _e14878 = unpack2x16float(_e14857.x);
                    let _e14880 = unpack2x16float(_e14857.y);
                    let _e14882 = unpack2x16float(_e14857.z);
                    let _e14884 = unpack2x16float(_e14857.w);
                    let _e14886 = unpack2x16float(_e14860.x);
                    let _e14942 = ((((((((((vec3<f32>(_e14862.x, _e14862.y, _e14864.x) * 0.282095f) + (vec3<f32>(_e14864.y, _e14866.x, _e14866.y) * _e13940)) + (vec3<f32>(_e14868.x, _e14868.y, _e14870.x) * _e13941)) + (vec3<f32>(_e14870.y, _e14872.x, _e14872.y) * _e13942)) + (vec3<f32>(_e14874.x, _e14874.y, _e14876.x) * _e13944)) + (vec3<f32>(_e14876.y, _e14878.x, _e14878.y) * _e13946)) + (vec3<f32>(_e14880.x, _e14880.y, _e14882.x) * _e13950)) + (vec3<f32>(_e14882.y, _e14884.x, _e14884.y) * _e13951)) + (vec3<f32>(_e14886.x, _e14886.y, unpack2x16float(_e14860.y).x) * _e13955)) * _e14846);
                    let _e14949 = min((_e13937 + vec3<i32>(1i, 1i, 1i)), _e13956);
                    let _e14958 = (_e13907 + ((_e14949.x + (_e13933.x * (_e14949.y + (_e13933.y * _e14949.z)))) * 4i));
                    let _e14965 = ((((((vec3<f32>(_e14949) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13896) * _e13870) * 2f) - _e13870) - _e13869);
                    let _e14971 = (dot((_e14965 * inverseSqrt(max(dot(_e14965, _e14965), 0.0000000001f))), _e13911) + 1f);
                    let _e14977 = (_e14958 + 3i);
                    let _e14981 = global_6.member[_e14977][1u];
                    let _e14986 = (((_e14410 * _e13939.z) * ((0.25f * (_e14971 * _e14971)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14981).y > 0.5f)));
                    let _e14989 = global_6.member[_e14958];
                    let _e14993 = global_6.member[(_e14958 + 1i)];
                    let _e14997 = global_6.member[(_e14958 + 2i)];
                    let _e15000 = global_6.member[_e14977];
                    let _e15002 = unpack2x16float(_e14989.x);
                    let _e15004 = unpack2x16float(_e14989.y);
                    let _e15006 = unpack2x16float(_e14989.z);
                    let _e15008 = unpack2x16float(_e14989.w);
                    let _e15010 = unpack2x16float(_e14993.x);
                    let _e15012 = unpack2x16float(_e14993.y);
                    let _e15014 = unpack2x16float(_e14993.z);
                    let _e15016 = unpack2x16float(_e14993.w);
                    let _e15018 = unpack2x16float(_e14997.x);
                    let _e15020 = unpack2x16float(_e14997.y);
                    let _e15022 = unpack2x16float(_e14997.z);
                    let _e15024 = unpack2x16float(_e14997.w);
                    let _e15026 = unpack2x16float(_e15000.x);
                    let _e15082 = ((((((((((vec3<f32>(_e15002.x, _e15002.y, _e15004.x) * 0.282095f) + (vec3<f32>(_e15004.y, _e15006.x, _e15006.y) * _e13940)) + (vec3<f32>(_e15008.x, _e15008.y, _e15010.x) * _e13941)) + (vec3<f32>(_e15010.y, _e15012.x, _e15012.y) * _e13942)) + (vec3<f32>(_e15014.x, _e15014.y, _e15016.x) * _e13944)) + (vec3<f32>(_e15016.y, _e15018.x, _e15018.y) * _e13946)) + (vec3<f32>(_e15020.x, _e15020.y, _e15022.x) * _e13950)) + (vec3<f32>(_e15022.y, _e15024.x, _e15024.y) * _e13951)) + (vec3<f32>(_e15026.x, _e15026.y, unpack2x16float(_e15000.y).x) * _e13955)) * _e14986);
                    let _e15087 = (((((((vec4<f32>(_e14097.x, _e14097.y, _e14097.z, _e14001) + vec4<f32>(_e14238.x, _e14238.y, _e14238.z, _e14142)) + vec4<f32>(_e14380.x, _e14380.y, _e14380.z, _e14284)) + vec4<f32>(_e14521.x, _e14521.y, _e14521.z, _e14425)) + vec4<f32>(_e14662.x, _e14662.y, _e14662.z, _e14566)) + vec4<f32>(_e14802.x, _e14802.y, _e14802.z, _e14706)) + vec4<f32>(_e14942.x, _e14942.y, _e14942.z, _e14846)) + vec4<f32>(_e15082.x, _e15082.y, _e15082.z, _e14986));
                    phi_44745_ = _e13832;
                    if (_e15087.w > 0.00001f) {
                        phi_44745_ = mix(_e13832, ((max(_e15087.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e15087.w)) * _e13901.z), vec3(_e13889));
                    }
                    let _e15099 = phi_44745_;
                    phi_44744_ = _e15099;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e15101 = phi_44744_;
                    phi_43837_ = _e15101;
                    phi_43836_ = (_e13834 + 1i);
                }
            }
            let _e15763 = local_180;
            phi_43838_ = _e15763;
        }
        let _e15104 = phi_43838_;
        phi_44045_ = (_e15104 * _e2333);
    }
    let _e15107 = phi_44045_;
    let _e15110 = global.member_33[3u];
    phi_44085_ = _e15107;
    if (_e15110 > 0.5f) {
        phi_44085_ = (_e15107 / (vec3<f32>(1f, 1f, 1f) + _e15107));
    }
    let _e15115 = phi_44085_;
    let _e15118 = global_25.member_1[3u];
    let _e15119 = (_e15118 > 0.5f);
    phi_8196_ = _e15119;
    if _e15119 {
        phi_8196_ = (_e15110 < 0.5f);
    }
    let _e15122 = phi_8196_;
    phi_44086_ = (((_e637 * _e640) * _e627.w) * _e648);
    if _e15122 {
        phi_44086_ = (-1f - max(dot((_e13675 * (1f - _e13740)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e15129 = phi_44086_;
    global_36 = vec4<f32>(_e15115.x, _e15115.y, _e15115.z, _e15129);
    let _e15134 = global_38;
    let _e15135 = global_39;
    switch bitcast<i32>(0u) {
        default: {
            if (_e15135.w <= 0f) {
                phi_44389_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_44389_ = (((_e15135.xy / vec2(_e15135.w)) - (_e15134.xy / vec2(_e15134.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e15149 = phi_44389_;
    global_37 = _e15149;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(9) param_11: vec4<f32>, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_12 = param_1;
    global_13 = param_2;
    global_14 = param_3;
    global_15 = param_4;
    global_16 = param_5;
    global_17 = param_6;
    global_20 = param_7;
    global_26 = param_8;
    global_27 = param_9;
    global_29 = param_10;
    global_30 = param_11;
    global_32 = param_12;
    global_34 = param_13;
    global_38 = param_14;
    global_39 = param_15;
    function_();
    let _e34 = global_36;
    let _e35 = global_37;
    return FragmentOutput(_e34, _e35);
}
