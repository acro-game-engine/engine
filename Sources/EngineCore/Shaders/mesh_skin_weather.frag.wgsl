// Generated from mesh_skin_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 911725ff96444a78
// glsl-fnv1a64: 3764ee957f1819d4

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

struct type_71 {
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
@group(3) @binding(0) 
var<uniform> global_27: type_71;
var<private> global_28: vec2<f32>;
@group(2) @binding(9) 
var global_29: texture_2d<f32>;
var<private> global_30: vec4<f32>;
@group(2) @binding(12) 
var global_31: texture_2d<f32>;
var<private> global_32: vec4<f32>;
@group(2) @binding(10) 
var global_33: texture_2d<f32>;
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
    var local_44: array<vec2<f32>, 3>;
    var local_45: array<vec2<f32>, 3>;
    var local_46: array<vec2<f32>, 3>;
    var local_47: array<vec2<f32>, 3>;
    var local_48: array<vec3<f32>, 4>;
    var local_49: array<vec3<f32>, 4>;
    var local_50: array<f32, 4>;
    var phi_42987_: vec2<f32>;
    var phi_42988_: vec2<f32>;
    var phi_42989_: vec2<f32>;
    var phi_42990_: vec2<f32>;
    var phi_42991_: vec2<f32>;
    var phi_42992_: vec2<f32>;
    var phi_42993_: vec2<f32>;
    var phi_42994_: vec2<f32>;
    var phi_42995_: vec2<f32>;
    var phi_42996_: vec4<f32>;
    var phi_42997_: vec4<f32>;
    var phi_42998_: vec4<f32>;
    var phi_43169_: vec4<f32>;
    var phi_43147_: vec2<f32>;
    var phi_43120_: vec4<f32>;
    var phi_43100_: vec2<f32>;
    var phi_43075_: vec4<f32>;
    var phi_43056_: vec2<f32>;
    var phi_43037_: vec3<f32>;
    var phi_43017_: vec3<f32>;
    var phi_42999_: vec4<f32>;
    var phi_43002_: vec3<f32>;
    var phi_43000_: f32;
    var local_51: vec3<f32>;
    var phi_44182_: vec2<f32>;
    var phi_44096_: f32;
    var phi_43197_: vec3<f32>;
    var phi_43005_: vec3<f32>;
    var phi_43032_: vec3<f32>;
    var phi_43967_: vec4<f32>;
    var phi_43014_: vec3<f32>;
    var phi_43006_: vec3<f32>;
    var phi_43008_: vec2<f32>;
    var phi_43009_: vec3<f32>;
    var phi_43191_: vec3<f32>;
    var phi_43190_: vec3<f32>;
    var phi_43087_: vec2<f32>;
    var phi_43088_: vec3<f32>;
    var phi_43138_: vec3<f32>;
    var phi_43131_: vec2<f32>;
    var phi_43132_: vec3<f32>;
    var phi_43187_: vec3<f32>;
    var phi_43180_: vec2<f32>;
    var phi_43181_: vec3<f32>;
    var phi_43188_: vec3<f32>;
    var phi_43189_: vec3<f32>;
    var phi_10809_: bool;
    var phi_10816_: bool;
    var phi_10823_: bool;
    var phi_43210_: i32;
    var phi_43211_: f32;
    var phi_43228_: vec3<f32>;
    var phi_43243_: vec3<f32>;
    var phi_43240_: vec3<f32>;
    var phi_44418_: f32;
    var phi_44316_: f32;
    var phi_43242_: vec3<f32>;
    var phi_43239_: vec3<f32>;
    var phi_44384_: f32;
    var phi_44282_: f32;
    var phi_43422_: vec3<f32>;
    var phi_43247_: vec3<f32>;
    var phi_43244_: f32;
    var phi_8249_: bool;
    var phi_43357_: vec3<f32>;
    var phi_43248_: i32;
    var phi_11862_: bool;
    var local_52: i32;
    var local_53: i32;
    var phi_43250_: f32;
    var local_54: i32;
    var local_55: i32;
    var phi_12052_: bool;
    var phi_12059_: bool;
    var phi_12066_: bool;
    var local_56: i32;
    var local_57: i32;
    var local_58: i32;
    var local_59: f32;
    var phi_43267_: vec2<f32>;
    var phi_43265_: f32;
    var phi_43264_: f32;
    var phi_43263_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_43255_: f32;
    var phi_43252_: i32;
    var phi_43261_: f32;
    var phi_43258_: i32;
    var local_62: f32;
    var phi_43262_: f32;
    var phi_43266_: f32;
    var phi_43268_: f32;
    var local_63: i32;
    var local_64: i32;
    var local_65: i32;
    var local_66: bool;
    var phi_43279_: f32;
    var phi_12538_: bool;
    var phi_12545_: bool;
    var phi_12552_: bool;
    var local_67: f32;
    var phi_43297_: vec2<f32>;
    var phi_43295_: f32;
    var phi_43294_: f32;
    var phi_43293_: i32;
    var local_68: f32;
    var local_69: f32;
    var phi_43285_: f32;
    var phi_43282_: i32;
    var phi_43291_: f32;
    var phi_43288_: i32;
    var local_70: f32;
    var phi_43292_: f32;
    var phi_43296_: f32;
    var phi_43298_: f32;
    var phi_43324_: f32;
    var phi_43321_: vec3<f32>;
    var phi_43323_: f32;
    var phi_43320_: vec3<f32>;
    var phi_43326_: vec3<f32>;
    var phi_43325_: f32;
    var local_71: f32;
    var local_72: f32;
    var phi_43386_: f32;
    var phi_43385_: f32;
    var phi_43384_: f32;
    var phi_43383_: i32;
    var phi_43393_: f32;
    var phi_43401_: f32;
    var phi_43397_: f32;
    var phi_43392_: f32;
    var phi_43388_: i32;
    var phi_47048_: f32;
    var phi_13041_: bool;
    var phi_13049_: bool;
    var local_73: f32;
    var phi_47052_: f32;
    var phi_47060_: f32;
    var phi_47059_: f32;
    var phi_47057_: f32;
    var phi_47049_: f32;
    var local_74: f32;
    var local_75: f32;
    var local_76: f32;
    var local_77: f32;
    var phi_43387_: f32;
    var phi_43406_: f32;
    var phi_44610_: f32;
    var phi_44609_: f32;
    var phi_44259_: vec3<f32>;
    var phi_43782_: vec4<f32>;
    var phi_43910_: vec4<f32>;
    var phi_43911_: vec4<f32>;
    var phi_43912_: vec4<f32>;
    var phi_43913_: f32;
    var phi_43938_: vec4<f32>;
    var phi_43950_: vec4<f32>;
    var phi_43951_: vec4<f32>;
    var phi_43952_: vec4<f32>;
    var phi_44032_: f32;
    var phi_44625_: f32;
    var phi_44062_: vec4<f32>;
    var phi_44076_: vec4<f32>;
    var phi_44077_: vec4<f32>;
    var phi_44078_: vec4<f32>;
    var phi_44269_: f32;
    var phi_44268_: f32;
    var phi_44572_: f32;
    var phi_44571_: f32;
    var phi_44570_: vec3<f32>;
    var phi_44626_: vec3<f32>;
    var phi_25844_: bool;
    var phi_44627_: f32;
    var phi_44628_: f32;
    var phi_44629_: i32;
    var phi_44635_: vec3<f32>;
    var phi_44637_: vec3<f32>;
    var phi_44639_: vec3<f32>;
    var phi_44641_: vec3<f32>;
    var phi_44640_: i32;
    var local_78: vec3<f32>;
    var phi_44642_: vec3<f32>;
    var phi_44648_: f32;
    var phi_44649_: vec3<f32>;
    var phi_25973_: bool;
    var phi_25979_: bool;
    var phi_44654_: i32;
    var phi_27664_: bool;
    var local_79: i32;
    var local_80: i32;
    var local_81: i32;
    var phi_27853_: bool;
    var phi_27860_: bool;
    var phi_27867_: bool;
    var local_82: i32;
    var local_83: i32;
    var phi_44656_: f32;
    var local_84: f32;
    var phi_44672_: vec2<f32>;
    var phi_44670_: f32;
    var phi_44669_: f32;
    var phi_44668_: i32;
    var local_85: f32;
    var local_86: f32;
    var phi_44660_: f32;
    var phi_44657_: i32;
    var phi_44666_: f32;
    var phi_44663_: i32;
    var local_87: f32;
    var phi_44667_: f32;
    var phi_44671_: f32;
    var phi_44673_: f32;
    var phi_44676_: vec3<f32>;
    var phi_44675_: vec3<f32>;
    var phi_44674_: i32;
    var local_88: mat4x4<f32>;
    var phi_28382_: bool;
    var phi_28389_: bool;
    var phi_28396_: bool;
    var local_89: i32;
    var local_90: i32;
    var local_91: mat4x4<f32>;
    var local_92: mat4x4<f32>;
    var local_93: mat4x4<f32>;
    var phi_44689_: f32;
    var local_94: f32;
    var phi_44705_: vec2<f32>;
    var phi_44703_: f32;
    var phi_44702_: f32;
    var phi_44701_: i32;
    var local_95: f32;
    var local_96: f32;
    var phi_44693_: f32;
    var phi_44690_: i32;
    var phi_44699_: f32;
    var phi_44696_: i32;
    var local_97: f32;
    var phi_44700_: f32;
    var phi_44704_: f32;
    var phi_44706_: f32;
    var phi_44729_: vec3<f32>;
    var phi_44730_: vec3<f32>;
    var phi_44949_: vec3<f32>;
    var phi_45014_: vec3<f32>;
    var phi_44950_: vec3<f32>;
    var phi_44762_: u32;
    var phi_29141_: bool;
    var phi_29148_: bool;
    var phi_29155_: bool;
    var phi_29162_: bool;
    var phi_45076_: vec2<f32>;
    var phi_45074_: f32;
    var phi_45073_: f32;
    var phi_45072_: i32;
    var local_98: f32;
    var local_99: f32;
    var phi_45064_: f32;
    var phi_45061_: i32;
    var phi_45070_: f32;
    var phi_45067_: i32;
    var local_100: f32;
    var phi_45071_: f32;
    var phi_45075_: f32;
    var phi_29234_: bool;
    var phi_45044_: i32;
    var phi_45043_: i32;
    var phi_45041_: f32;
    var phi_45060_: vec2<f32>;
    var phi_45058_: f32;
    var phi_45057_: f32;
    var phi_45056_: i32;
    var local_101: f32;
    var local_102: f32;
    var phi_45048_: f32;
    var phi_45045_: i32;
    var phi_45054_: f32;
    var phi_45051_: i32;
    var local_103: f32;
    var phi_45055_: f32;
    var phi_45059_: f32;
    var phi_45077_: f32;
    var phi_45078_: f32;
    var phi_45080_: vec3<f32>;
    var phi_45079_: i32;
    var local_104: vec3<f32>;
    var phi_45081_: vec3<f32>;
    var phi_45128_: f32;
    var phi_45129_: vec3<f32>;
    var phi_26091_: bool;
    var phi_30608_: bool;
    var phi_30615_: bool;
    var phi_30622_: bool;
    var phi_30629_: bool;
    var phi_45190_: vec2<f32>;
    var phi_45188_: f32;
    var phi_45187_: f32;
    var phi_45186_: i32;
    var local_105: f32;
    var local_106: f32;
    var phi_45178_: f32;
    var phi_45175_: i32;
    var phi_45184_: f32;
    var phi_45181_: i32;
    var local_107: f32;
    var phi_45185_: f32;
    var phi_45189_: f32;
    var phi_30701_: bool;
    var phi_45158_: i32;
    var phi_45157_: i32;
    var phi_45155_: f32;
    var phi_45174_: vec2<f32>;
    var phi_45172_: f32;
    var phi_45171_: f32;
    var phi_45170_: i32;
    var local_108: f32;
    var local_109: f32;
    var phi_45162_: f32;
    var phi_45159_: i32;
    var phi_45168_: f32;
    var phi_45165_: i32;
    var local_110: f32;
    var phi_45169_: f32;
    var phi_45173_: f32;
    var phi_45191_: f32;
    var phi_45194_: vec3<f32>;
    var phi_45193_: vec3<f32>;
    var phi_45192_: i32;
    var local_111: bool;
    var phi_31671_: bool;
    var phi_31678_: bool;
    var phi_31685_: bool;
    var phi_31692_: bool;
    var phi_45230_: vec2<f32>;
    var phi_45228_: f32;
    var phi_45227_: f32;
    var phi_45226_: i32;
    var local_112: f32;
    var local_113: f32;
    var phi_45218_: f32;
    var phi_45215_: i32;
    var phi_45224_: f32;
    var phi_45221_: i32;
    var local_114: f32;
    var phi_45225_: f32;
    var phi_45229_: f32;
    var local_115: u32;
    var phi_31764_: bool;
    var phi_45198_: i32;
    var phi_45197_: i32;
    var phi_45195_: f32;
    var phi_45214_: vec2<f32>;
    var phi_45212_: f32;
    var phi_45211_: f32;
    var phi_45210_: i32;
    var local_116: f32;
    var local_117: f32;
    var phi_45202_: f32;
    var phi_45199_: i32;
    var phi_45208_: f32;
    var phi_45205_: i32;
    var local_118: f32;
    var phi_45209_: f32;
    var phi_45213_: f32;
    var phi_45231_: f32;
    var phi_45272_: vec3<f32>;
    var phi_45273_: vec3<f32>;
    var phi_47128_: vec3<f32>;
    var phi_44983_: vec3<f32>;
    var phi_44948_: vec3<f32>;
    var phi_44798_: vec3<f32>;
    var phi_44797_: i32;
    var local_119: vec3<f32>;
    var phi_44799_: i32;
    var phi_44800_: i32;
    var phi_44806_: i32;
    var phi_44807_: i32;
    var phi_44823_: vec3<f32>;
    var phi_44813_: vec3<f32>;
    var phi_44821_: vec3<f32>;
    var phi_44820_: i32;
    var phi_45036_: f32;
    var phi_47122_: vec3<f32>;
    var phi_47121_: vec3<f32>;
    var phi_44914_: vec3<f32>;
    var phi_44892_: vec3<f32>;
    var phi_44826_: f32;
    var phi_44825_: i32;
    var phi_44827_: f32;
    var phi_44828_: vec3<f32>;
    var phi_44829_: vec3<f32>;
    var phi_44830_: i32;
    var phi_44831_: i32;
    var phi_44837_: vec2<u32>;
    var phi_44839_: vec2<u32>;
    var phi_44842_: vec2<u32>;
    var phi_44843_: vec2<u32>;
    var phi_44844_: i32;
    var phi_44845_: i32;
    var phi_44851_: vec2<u32>;
    var phi_44853_: vec2<u32>;
    var phi_44856_: vec2<u32>;
    var phi_44857_: vec2<u32>;
    var phi_47127_: vec3<f32>;
    var phi_47126_: f32;
    var local_120: f32;
    var local_121: vec3<f32>;
    var phi_44935_: vec3<f32>;
    var phi_44936_: vec2<f32>;
    var phi_45390_: vec2<f32>;
    var phi_45391_: vec3<f32>;
    var phi_45392_: vec3<f32>;
    var phi_45393_: vec3<f32>;
    var phi_45397_: vec3<f32>;
    var phi_45396_: vec3<f32>;
    var phi_45395_: vec3<f32>;
    var local_122: vec3<f32>;
    var phi_18197_: bool;
    var local_123: vec3<f32>;
    var local_124: vec3<f32>;
    var local_125: vec3<f32>;
    var phi_45401_: vec2<f32>;
    var phi_45408_: f32;
    var phi_45406_: f32;
    var phi_45402_: vec3<f32>;
    var phi_45411_: vec3<f32>;
    var phi_45410_: i32;
    var local_126: vec3<f32>;
    var phi_45412_: i32;
    var phi_45413_: i32;
    var phi_45419_: i32;
    var phi_45420_: i32;
    var phi_45436_: vec3<f32>;
    var phi_45426_: vec3<f32>;
    var phi_45434_: vec3<f32>;
    var phi_45433_: i32;
    var phi_45718_: f32;
    var phi_47187_: vec3<f32>;
    var phi_47186_: vec3<f32>;
    var phi_45527_: vec3<f32>;
    var phi_45505_: vec3<f32>;
    var phi_45439_: f32;
    var phi_45438_: i32;
    var phi_45440_: f32;
    var phi_45441_: vec3<f32>;
    var phi_45442_: vec3<f32>;
    var phi_45443_: i32;
    var phi_45444_: i32;
    var phi_45450_: vec2<u32>;
    var phi_45452_: vec2<u32>;
    var phi_45455_: vec2<u32>;
    var phi_45456_: vec2<u32>;
    var phi_45457_: i32;
    var phi_45458_: i32;
    var phi_45464_: vec2<u32>;
    var phi_45466_: vec2<u32>;
    var phi_45469_: vec2<u32>;
    var phi_45470_: vec2<u32>;
    var phi_47192_: vec3<f32>;
    var phi_47191_: f32;
    var local_127: f32;
    var local_128: vec3<f32>;
    var phi_45548_: vec3<f32>;
    var phi_45621_: vec3<f32>;
    var phi_45584_: vec3<f32>;
    var phi_45580_: u32;
    var phi_45620_: vec3<f32>;
    var phi_45583_: vec3<f32>;
    var phi_45581_: vec2<f32>;
    var phi_46561_: vec3<f32>;
    var phi_45899_: vec3<f32>;
    var phi_45724_: vec3<f32>;
    var phi_45723_: i32;
    var local_129: vec3<f32>;
    var phi_45725_: vec3<f32>;
    var phi_45735_: vec3<f32>;
    var phi_45734_: i32;
    var phi_47041_: f32;
    var phi_47209_: vec3<f32>;
    var phi_47208_: vec3<f32>;
    var local_130: vec3<f32>;
    var phi_45884_: vec3<f32>;
    var phi_45854_: vec3<f32>;
    var phi_45747_: f32;
    var phi_45744_: vec3<f32>;
    var phi_45741_: f32;
    var phi_45740_: f32;
    var phi_45739_: i32;
    var phi_47238_: f32;
    var phi_47235_: vec3<f32>;
    var phi_47236_: f32;
    var phi_47233_: vec3<f32>;
    var phi_47224_: f32;
    var phi_47219_: f32;
    var local_131: f32;
    var local_132: f32;
    var local_133: f32;
    var local_134: f32;
    var local_135: f32;
    var local_136: f32;
    var local_137: vec3<f32>;
    var local_138: f32;
    var local_139: f32;
    var phi_45832_: f32;
    var phi_45813_: vec3<f32>;
    var phi_45804_: f32;
    var phi_45781_: bool;
    var phi_45864_: vec3<f32>;
    var phi_45865_: vec3<f32>;
    var phi_45897_: vec3<f32>;
    var phi_45898_: vec3<f32>;
    var phi_45894_: u32;
    var phi_16932_: bool;
    var phi_16939_: bool;
    var phi_16946_: bool;
    var phi_16953_: bool;
    var phi_46934_: vec2<f32>;
    var phi_46932_: f32;
    var phi_46931_: f32;
    var phi_46930_: i32;
    var local_140: f32;
    var local_141: f32;
    var phi_46922_: f32;
    var phi_46919_: i32;
    var phi_46928_: f32;
    var phi_46925_: i32;
    var local_142: f32;
    var phi_46929_: f32;
    var phi_46933_: f32;
    var phi_17025_: bool;
    var phi_46902_: i32;
    var phi_46901_: i32;
    var phi_46899_: f32;
    var phi_46918_: vec2<f32>;
    var phi_46916_: f32;
    var phi_46915_: f32;
    var phi_46914_: i32;
    var local_143: f32;
    var local_144: f32;
    var phi_46906_: f32;
    var phi_46903_: i32;
    var phi_46912_: f32;
    var phi_46909_: i32;
    var local_145: f32;
    var phi_46913_: f32;
    var phi_46917_: f32;
    var phi_46935_: f32;
    var phi_46998_: vec3<f32>;
    var phi_45896_: vec3<f32>;
    var phi_46541_: vec3<f32>;
    var phi_45900_: vec3<f32>;
    var phi_45895_: vec3<f32>;
    var phi_46102_: f32;
    var phi_46105_: f32;
    var phi_46323_: vec3<f32>;
    var phi_46322_: i32;
    var local_146: vec3<f32>;
    var phi_46324_: vec3<f32>;
    var phi_46328_: vec3<f32>;
    var phi_46327_: i32;
    var phi_46894_: f32;
    var phi_47249_: vec3<f32>;
    var phi_47248_: vec3<f32>;
    var phi_46329_: vec3<f32>;
    var phi_46536_: vec3<f32>;
    var phi_46576_: vec3<f32>;
    var phi_8843_: bool;
    var phi_46577_: f32;
    var phi_46893_: vec2<f32>;
    var local_147: vec2<f32>;
    var local_148: f32;
    var local_149: f32;
    var local_150: f32;
    var local_151: f32;
    var local_152: f32;
    var local_153: f32;
    var local_154: f32;
    var local_155: vec3<f32>;
    var local_156: vec3<f32>;
    var local_157: f32;
    var local_158: vec3<f32>;
    var local_159: vec3<f32>;
    var local_160: vec3<f32>;
    var local_161: f32;
    var local_162: f32;
    var local_163: f32;
    var local_164: f32;
    var local_165: vec3<f32>;
    var local_166: vec3<f32>;
    var local_167: f32;
    var local_168: f32;
    var local_169: vec3<f32>;
    var local_170: vec3<f32>;
    var local_171: vec3<f32>;
    var local_172: vec3<f32>;
    var local_173: vec3<f32>;
    var local_174: vec3<f32>;
    var local_175: vec3<f32>;
    var local_176: vec3<f32>;
    var local_177: vec3<f32>;
    var local_178: f32;
    var local_179: f32;
    var local_180: vec3<f32>;
    var local_181: vec3<f32>;

    let _e470 = global_15.member_2;
    let _e472 = global_28;
    let _e476 = global_15.member_2[2u];
    let _e479 = global_15.member_3;
    let _e484 = global_15.member_3[2u];
    let _e486 = vec2<f32>((dot(_e470.xy, _e472) + _e476), (dot(_e479.xy, _e472) + _e484));
    let _e489 = global_15.member_7[0u];
    let _e490 = (_e489 > 0f);
    if _e490 {
        let _e494 = global_15.member_7[1u];
        let _e495 = global_18;
        let _e496 = global_19;
        let _e497 = global_20;
        let _e500 = global_8;
        let _e503 = normalize((transpose(mat3x3<f32>(_e495, _e496, _e497)) * normalize(_e500)));
        let _e506 = max((abs(_e503) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e507 = (_e506 * _e506);
        let _e515 = (_e507 / vec3(max(((_e507.x + _e507.y) + _e507.z), 0.00000001f)));
        let _e516 = global_17;
        let _e517 = (_e516 * _e489);
        let _e518 = dpdx(_e516);
        let _e519 = (_e518 * _e489);
        let _e520 = dpdy(_e516);
        let _e521 = (_e520 * _e489);
        let _e523 = global_15.member_7;
        let _e524 = _e523.zw;
        let _e527 = ((_e494 > 0.5f) && (_e494 < 1.5f));
        if _e527 {
            phi_42987_ = _e517.yz;
        } else {
            phi_42987_ = vec2<f32>(_e517.z, -(_e517.y));
        }
        let _e534 = phi_42987_;
        let _e535 = (_e534 + _e524);
        let _e536 = (_e494 > 1.5f);
        if _e536 {
            phi_42988_ = _e517.zx;
        } else {
            phi_42988_ = _e517.xz;
        }
        let _e540 = phi_42988_;
        let _e541 = (_e540 + _e524);
        if _e527 {
            phi_42989_ = _e517.yx;
        } else {
            phi_42989_ = vec2<f32>(_e517.x, -(_e517.y));
        }
        let _e548 = phi_42989_;
        let _e549 = (_e548 + _e524);
        if _e527 {
            phi_42990_ = _e519.yz;
        } else {
            phi_42990_ = vec2<f32>(_e519.z, -(_e519.y));
        }
        let _e556 = phi_42990_;
        if _e527 {
            phi_42991_ = _e521.yz;
        } else {
            phi_42991_ = vec2<f32>(_e521.z, -(_e521.y));
        }
        let _e563 = phi_42991_;
        let _e568 = vec4<f32>(_e556.x, _e556.y, _e563.x, _e563.y);
        if _e536 {
            phi_42992_ = _e519.zx;
        } else {
            phi_42992_ = _e519.xz;
        }
        let _e572 = phi_42992_;
        if _e536 {
            phi_42993_ = _e521.zx;
        } else {
            phi_42993_ = _e521.xz;
        }
        let _e576 = phi_42993_;
        let _e581 = vec4<f32>(_e572.x, _e572.y, _e576.x, _e576.y);
        if _e527 {
            phi_42994_ = _e519.yx;
        } else {
            phi_42994_ = vec2<f32>(_e519.x, -(_e519.y));
        }
        let _e588 = phi_42994_;
        if _e527 {
            phi_42995_ = _e521.yx;
        } else {
            phi_42995_ = vec2<f32>(_e521.x, -(_e521.y));
        }
        let _e595 = phi_42995_;
        let _e600 = vec4<f32>(_e588.x, _e588.y, _e595.x, _e595.y);
        phi_42996_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e515.x > 0f) {
            let _e605 = textureSampleGrad(global_29, global_12, _e535, _e568.xy, _e568.zw);
            phi_42996_ = (_e605 * _e515.x);
        }
        let _e608 = phi_42996_;
        phi_42997_ = _e608;
        if (_e515.y > 0f) {
            let _e613 = textureSampleGrad(global_29, global_12, _e541, _e581.xy, _e581.zw);
            phi_42997_ = (_e608 + (_e613 * _e515.y));
        }
        let _e617 = phi_42997_;
        phi_42998_ = _e617;
        if (_e515.z > 0f) {
            let _e622 = textureSampleGrad(global_29, global_12, _e549, _e600.xy, _e600.zw);
            phi_42998_ = (_e617 + (_e622 * _e515.z));
        }
        let _e626 = phi_42998_;
        phi_43169_ = _e600;
        phi_43147_ = _e549;
        phi_43120_ = _e581;
        phi_43100_ = _e541;
        phi_43075_ = _e568;
        phi_43056_ = _e535;
        phi_43037_ = _e515;
        phi_43017_ = _e503;
        phi_42999_ = _e626;
    } else {
        let _e491 = textureSample(global_29, global_12, _e486);
        phi_43169_ = vec4<f32>();
        phi_43147_ = vec2<f32>();
        phi_43120_ = vec4<f32>();
        phi_43100_ = vec2<f32>();
        phi_43075_ = vec4<f32>();
        phi_43056_ = vec2<f32>();
        phi_43037_ = vec3<f32>();
        phi_43017_ = vec3<f32>();
        phi_42999_ = _e491;
    }
    let _e628 = phi_43169_;
    let _e630 = phi_43147_;
    let _e632 = phi_43120_;
    let _e634 = phi_43100_;
    let _e636 = phi_43075_;
    let _e638 = phi_43056_;
    let _e640 = phi_43037_;
    let _e642 = phi_43017_;
    let _e644 = phi_42999_;
    let _e645 = global_30;
    let _e646 = _e645.xyz;
    let _e648 = global_15.member;
    let _e651 = _e644.xyz;
    let _e652 = ((_e646 * _e648.xyz) * _e651);
    let _e654 = global_30[3u];
    let _e657 = global_15.member[3u];
    let _e663 = global_15.member_1[0u];
    phi_43002_ = _e652;
    if (_e663 > 0.5f) {
        let _e665 = global_10;
        let _e668 = floor((_e665.xz * vec2<f32>(0.5f, 0.5f)));
        let _e672 = abs((_e668.x + _e668.y));
        phi_43002_ = (_e652 * select(0.75f, 1f, ((_e672 - (floor((_e672 / 2f)) * 2f)) < 0.5f)));
    }
    let _e681 = phi_43002_;
    let _e684 = global_15.member_3[3u];
    phi_44182_ = vec2<f32>(0f, 0f);
    phi_44096_ = 0f;
    phi_43197_ = _e681;
    if (_e684 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e689 = global_15.member_2[3u];
                let _e691 = vec4<f32>(_e689, _e684, 0f, 0f).xyy;
                let _e693 = floor((_e691 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e695 = (_e691 - (_e693 * 65536f));
                let _e697 = floor((_e695 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e699 = (_e695 - (_e697 * 256f));
                let _e711 = (_e693.y - 128f);
                let _e718 = (floor((_e711 * 0.03125f)) * 0.33333334f);
                let _e722 = global_8;
                let _e723 = normalize(_e722);
                let _e724 = global_16;
                let _e725 = _e724.xyz;
                let _e726 = dot(_e723, _e725);
                let _e732 = ((_e726 / max(length((_e725 - (_e723 * _e726))), 0.000001f)) * 25.5f);
                local_51 = ((vec3<f32>(_e699.x, _e697.x, _e693.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_147 = (vec2<f32>(_e699.y, _e697.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e732) < -2f) {
                    phi_43000_ = 0f;
                    break;
                }
                let _e735 = global_17;
                let _e736 = (_e735 * (4f * exp2(((_e711 - (floor((_e711 / 32f)) * 32f)) * 0.33333334f))));
                let _e737 = floor(_e736);
                let _e738 = (_e736 - _e737);
                let _e742 = ((_e738 * _e738) * (vec3<f32>(3f, 3f, 3f) - (_e738 * 2f)));
                let _e744 = bitcast<vec3<u32>>(vec3<i32>(_e737));
                let _e753 = ((((_e744.x * 1597334677u) ^ (_e744.y * 3812015801u)) ^ (_e744.z * 2798796415u)) * 1597334677u);
                let _e762 = bitcast<vec3<u32>>(vec3<i32>((_e737 + vec3<f32>(1f, 0f, 0f))));
                let _e771 = ((((_e762.x * 1597334677u) ^ (_e762.y * 3812015801u)) ^ (_e762.z * 2798796415u)) * 1597334677u);
                let _e782 = bitcast<vec3<u32>>(vec3<i32>((_e737 + vec3<f32>(0f, 1f, 0f))));
                let _e791 = ((((_e782.x * 1597334677u) ^ (_e782.y * 3812015801u)) ^ (_e782.z * 2798796415u)) * 1597334677u);
                let _e800 = bitcast<vec3<u32>>(vec3<i32>((_e737 + vec3<f32>(1f, 1f, 0f))));
                let _e809 = ((((_e800.x * 1597334677u) ^ (_e800.y * 3812015801u)) ^ (_e800.z * 2798796415u)) * 1597334677u);
                let _e821 = bitcast<vec3<u32>>(vec3<i32>((_e737 + vec3<f32>(0f, 0f, 1f))));
                let _e830 = ((((_e821.x * 1597334677u) ^ (_e821.y * 3812015801u)) ^ (_e821.z * 2798796415u)) * 1597334677u);
                let _e839 = bitcast<vec3<u32>>(vec3<i32>((_e737 + vec3<f32>(1f, 0f, 1f))));
                let _e848 = ((((_e839.x * 1597334677u) ^ (_e839.y * 3812015801u)) ^ (_e839.z * 2798796415u)) * 1597334677u);
                let _e858 = bitcast<vec3<u32>>(vec3<i32>((_e737 + vec3<f32>(0f, 1f, 1f))));
                let _e867 = ((((_e858.x * 1597334677u) ^ (_e858.y * 3812015801u)) ^ (_e858.z * 2798796415u)) * 1597334677u);
                let _e876 = bitcast<vec3<u32>>(vec3<i32>((_e737 + vec3<f32>(1f, 1f, 1f))));
                let _e885 = ((((_e876.x * 1597334677u) ^ (_e876.y * 3812015801u)) ^ (_e876.z * 2798796415u)) * 1597334677u);
                let _e898 = ((_e736 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e899 = floor(_e898);
                let _e900 = (_e898 - _e899);
                let _e904 = ((_e900 * _e900) * (vec3<f32>(3f, 3f, 3f) - (_e900 * 2f)));
                let _e906 = bitcast<vec3<u32>>(vec3<i32>(_e899));
                let _e915 = ((((_e906.x * 1597334677u) ^ (_e906.y * 3812015801u)) ^ (_e906.z * 2798796415u)) * 1597334677u);
                let _e924 = bitcast<vec3<u32>>(vec3<i32>((_e899 + vec3<f32>(1f, 0f, 0f))));
                let _e933 = ((((_e924.x * 1597334677u) ^ (_e924.y * 3812015801u)) ^ (_e924.z * 2798796415u)) * 1597334677u);
                let _e944 = bitcast<vec3<u32>>(vec3<i32>((_e899 + vec3<f32>(0f, 1f, 0f))));
                let _e953 = ((((_e944.x * 1597334677u) ^ (_e944.y * 3812015801u)) ^ (_e944.z * 2798796415u)) * 1597334677u);
                let _e962 = bitcast<vec3<u32>>(vec3<i32>((_e899 + vec3<f32>(1f, 1f, 0f))));
                let _e971 = ((((_e962.x * 1597334677u) ^ (_e962.y * 3812015801u)) ^ (_e962.z * 2798796415u)) * 1597334677u);
                let _e983 = bitcast<vec3<u32>>(vec3<i32>((_e899 + vec3<f32>(0f, 0f, 1f))));
                let _e992 = ((((_e983.x * 1597334677u) ^ (_e983.y * 3812015801u)) ^ (_e983.z * 2798796415u)) * 1597334677u);
                let _e1001 = bitcast<vec3<u32>>(vec3<i32>((_e899 + vec3<f32>(1f, 0f, 1f))));
                let _e1010 = ((((_e1001.x * 1597334677u) ^ (_e1001.y * 3812015801u)) ^ (_e1001.z * 2798796415u)) * 1597334677u);
                let _e1020 = bitcast<vec3<u32>>(vec3<i32>((_e899 + vec3<f32>(0f, 1f, 1f))));
                let _e1029 = ((((_e1020.x * 1597334677u) ^ (_e1020.y * 3812015801u)) ^ (_e1020.z * 2798796415u)) * 1597334677u);
                let _e1038 = bitcast<vec3<u32>>(vec3<i32>((_e899 + vec3<f32>(1f, 1f, 1f))));
                let _e1047 = ((((_e1038.x * 1597334677u) ^ (_e1038.y * 3812015801u)) ^ (_e1038.z * 2798796415u)) * 1597334677u);
                let _e1060 = mix(0.45f, 0.05f, _e718);
                phi_43000_ = smoothstep(-(_e1060), _e1060, ((_e732 + -24.45f) + ((((mix(mix(mix((f32(((_e753 ^ (_e753 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e771 ^ (_e771 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e742.x), mix((f32(((_e791 ^ (_e791 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e809 ^ (_e809 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e742.x), _e742.y), mix(mix((f32(((_e830 ^ (_e830 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e848 ^ (_e848 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e742.x), mix((f32(((_e867 ^ (_e867 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e885 ^ (_e885 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e742.x), _e742.y), _e742.z) * 0.65f) + (mix(mix(mix((f32(((_e915 ^ (_e915 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e933 ^ (_e933 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e904.x), mix((f32(((_e953 ^ (_e953 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e971 ^ (_e971 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e904.x), _e904.y), mix(mix((f32(((_e992 ^ (_e992 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1010 ^ (_e1010 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e904.x), mix((f32(((_e1029 ^ (_e1029 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1047 ^ (_e1047 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e904.x), _e904.y), _e904.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e718))));
                break;
            }
        }
        let _e1069 = phi_43000_;
        let _e1071 = local_51;
        let _e15608 = local_147;
        phi_44182_ = _e15608;
        phi_44096_ = _e1069;
        phi_43197_ = mix(_e681, ((_e646 * _e1071) * mix(vec3<f32>(1f, 1f, 1f), (_e651 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1069));
    }
    let _e1079 = phi_44182_;
    let _e1081 = phi_44096_;
    let _e1083 = phi_43197_;
    let _e1084 = global_8;
    let _e1085 = normalize(_e1084);
    let _e1088 = global_15.member_6[3u];
    let _e1089 = (_e1088 < -0.5f);
    phi_43967_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_43014_ = _e642;
    phi_43006_ = _e1085;
    if _e1089 {
        let _e1090 = textureSample(global_31, global_12, _e472);
        let _e1091 = global_16;
        let _e1092 = _e1091.xyz;
        let _e1095 = (_e1092 - (_e1085 * dot(_e1085, _e1092)));
        phi_43005_ = _e1085;
        if (dot(_e1095, _e1095) > 0.000000000001f) {
            let _e1098 = normalize(_e1095);
            let _e1101 = global_16[3u];
            phi_43005_ = normalize((((_e1098 * ((_e1090.x * 2f) - 1f)) + ((cross(_e1085, _e1098) * select(1f, -1f, (_e1101 < 0f))) * ((_e1090.y * 2f) - 1f))) + (_e1085 * ((_e1090.z * 2f) - 1f))));
        }
        let _e1121 = phi_43005_;
        phi_43032_ = _e642;
        if _e490 {
            let _e1122 = global_18;
            let _e1123 = global_19;
            let _e1124 = global_20;
            phi_43032_ = normalize((transpose(mat3x3<f32>(_e1122, _e1123, _e1124)) * _e1121));
        }
        let _e1130 = phi_43032_;
        phi_43967_ = _e1090;
        phi_43014_ = _e1130;
        phi_43006_ = _e1121;
    }
    let _e1132 = phi_43967_;
    let _e1134 = phi_43014_;
    let _e1136 = phi_43006_;
    let _e1139 = global_15.member_6[1u];
    let _e1140 = (_e1139 > 0.5f);
    if (_e1140 && _e490) {
        let _e1200 = global_15.member_7[1u];
        let _e1203 = ((_e1200 > 0.5f) && (_e1200 < 1.5f));
        let _e1205 = sign((_e1134 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_43138_ = vec3<f32>(0f, 0f, 0f);
        if (_e640.x > 0f) {
            let _e1208 = vec3(_e1203);
            let _e1209 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1208);
            let _e1210 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1208);
            let _e1212 = vec3<f32>(_e1205.x, 0f, 0f);
            let _e1215 = textureSampleGrad(global_21, global_12, _e638, _e636.xy, _e636.zw);
            let _e1218 = global_15.member_6[2u];
            if (_e1218 > 0.5f) {
                if (_e1218 > 1.5f) {
                    phi_43087_ = _e1215.xw;
                } else {
                    phi_43087_ = _e1215.xy;
                }
                let _e1227 = phi_43087_;
                let _e1229 = ((_e1227 * 2f) - vec2<f32>(1f, 1f));
                phi_43088_ = vec3<f32>(_e1229.x, _e1229.y, sqrt(clamp((1f - dot(_e1229, _e1229)), 0f, 1f)));
            } else {
                phi_43088_ = ((_e1215.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1238 = phi_43088_;
            let _e1241 = global_15.member_4[2u];
            let _e1243 = (_e1238.xy * _e1241);
            let _e1248 = vec3<f32>(_e1243.x, _e1238.y, _e1238.z);
            let _e1258 = (vec3<f32>(dot(_e1134, _e1209), dot(_e1134, _e1210), dot(_e1134, _e1212)) + vec3<f32>(0f, 0f, 1f));
            let _e1259 = (vec3<f32>(_e1248.x, _e1243.y, _e1248.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1265 = (((_e1258 * dot(_e1258, _e1259)) / vec3(_e1258.z)) - _e1259);
            phi_43138_ = ((((_e1209 * _e1265.x) + (_e1210 * _e1265.y)) + (_e1212 * _e1265.z)) * _e640.x);
        }
        let _e1276 = phi_43138_;
        phi_43187_ = _e1276;
        if (_e640.y > 0f) {
            let _e1280 = vec3((_e1200 > 1.5f));
            let _e1281 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1280);
            let _e1282 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1280);
            let _e1284 = vec3<f32>(0f, _e1205.y, 0f);
            let _e1287 = textureSampleGrad(global_21, global_12, _e634, _e632.xy, _e632.zw);
            let _e1290 = global_15.member_6[2u];
            if (_e1290 > 0.5f) {
                if (_e1290 > 1.5f) {
                    phi_43131_ = _e1287.xw;
                } else {
                    phi_43131_ = _e1287.xy;
                }
                let _e1299 = phi_43131_;
                let _e1301 = ((_e1299 * 2f) - vec2<f32>(1f, 1f));
                phi_43132_ = vec3<f32>(_e1301.x, _e1301.y, sqrt(clamp((1f - dot(_e1301, _e1301)), 0f, 1f)));
            } else {
                phi_43132_ = ((_e1287.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1310 = phi_43132_;
            let _e1313 = global_15.member_4[2u];
            let _e1315 = (_e1310.xy * _e1313);
            let _e1320 = vec3<f32>(_e1315.x, _e1310.y, _e1310.z);
            let _e1330 = (vec3<f32>(dot(_e1134, _e1281), dot(_e1134, _e1282), dot(_e1134, _e1284)) + vec3<f32>(0f, 0f, 1f));
            let _e1331 = (vec3<f32>(_e1320.x, _e1315.y, _e1320.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1337 = (((_e1330 * dot(_e1330, _e1331)) / vec3(_e1330.z)) - _e1331);
            phi_43187_ = (_e1276 + ((((_e1281 * _e1337.x) + (_e1282 * _e1337.y)) + (_e1284 * _e1337.z)) * _e640.y));
        }
        let _e1349 = phi_43187_;
        phi_43188_ = _e1349;
        if (_e640.z > 0f) {
            let _e1352 = vec3(_e1203);
            let _e1353 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1352);
            let _e1354 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1352);
            let _e1356 = vec3<f32>(0f, 0f, _e1205.z);
            let _e1359 = textureSampleGrad(global_21, global_12, _e630, _e628.xy, _e628.zw);
            let _e1362 = global_15.member_6[2u];
            if (_e1362 > 0.5f) {
                if (_e1362 > 1.5f) {
                    phi_43180_ = _e1359.xw;
                } else {
                    phi_43180_ = _e1359.xy;
                }
                let _e1371 = phi_43180_;
                let _e1373 = ((_e1371 * 2f) - vec2<f32>(1f, 1f));
                phi_43181_ = vec3<f32>(_e1373.x, _e1373.y, sqrt(clamp((1f - dot(_e1373, _e1373)), 0f, 1f)));
            } else {
                phi_43181_ = ((_e1359.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1382 = phi_43181_;
            let _e1385 = global_15.member_4[2u];
            let _e1387 = (_e1382.xy * _e1385);
            let _e1392 = vec3<f32>(_e1387.x, _e1382.y, _e1382.z);
            let _e1402 = (vec3<f32>(dot(_e1134, _e1353), dot(_e1134, _e1354), dot(_e1134, _e1356)) + vec3<f32>(0f, 0f, 1f));
            let _e1403 = (vec3<f32>(_e1392.x, _e1387.y, _e1392.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1409 = (((_e1402 * dot(_e1402, _e1403)) / vec3(_e1402.z)) - _e1403);
            phi_43188_ = (_e1349 + ((((_e1353 * _e1409.x) + (_e1354 * _e1409.y)) + (_e1356 * _e1409.z)) * _e640.z));
        }
        let _e1421 = phi_43188_;
        let _e1422 = global_18;
        let _e1423 = global_19;
        let _e1424 = global_20;
        let _e1427 = cross(_e1422, _e1423);
        phi_43189_ = normalize(((mat3x3<f32>(cross(_e1423, _e1424), cross(_e1424, _e1422), _e1427) * _e1421) * select(1f, -1f, (dot(_e1427, _e1424) < 0f))));
    } else {
        phi_43190_ = _e1136;
        if _e1140 {
            let _e1142 = global_16;
            let _e1143 = _e1142.xyz;
            let _e1146 = (_e1143 - (_e1136 * dot(_e1136, _e1143)));
            phi_43191_ = _e1136;
            if (dot(_e1146, _e1146) > 0.000000000001f) {
                let _e1149 = normalize(_e1146);
                let _e1152 = global_16[3u];
                let _e1156 = textureSample(global_21, global_12, _e486);
                let _e1159 = global_15.member_6[2u];
                if (_e1159 > 0.5f) {
                    if (_e1159 > 1.5f) {
                        phi_43008_ = _e1156.xw;
                    } else {
                        phi_43008_ = _e1156.xy;
                    }
                    let _e1168 = phi_43008_;
                    let _e1170 = ((_e1168 * 2f) - vec2<f32>(1f, 1f));
                    phi_43009_ = vec3<f32>(_e1170.x, _e1170.y, sqrt(clamp((1f - dot(_e1170, _e1170)), 0f, 1f)));
                } else {
                    phi_43009_ = ((_e1156.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1179 = phi_43009_;
                let _e1182 = global_15.member_4[2u];
                let _e1184 = (_e1179.xy * _e1182);
                phi_43191_ = normalize((((_e1149 * _e1184.x) + ((cross(_e1136, _e1149) * select(1f, -1f, (_e1152 < 0f))) * _e1184.y)) + (_e1136 * _e1179.z)));
            }
            let _e1195 = phi_43191_;
            phi_43190_ = _e1195;
        }
        let _e1197 = phi_43190_;
        phi_43189_ = _e1197;
    }
    let _e1436 = phi_43189_;
    let _e1439 = global_27.member_1[2u];
    phi_44384_ = 0f;
    phi_44282_ = 0f;
    phi_43422_ = _e1083;
    phi_43247_ = _e1436;
    if (_e1439 < 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1444 = global.member_38[0u];
                let _e1447 = global.member_38[1u];
                let _e1450 = global.member_38[2u];
                if (((_e1444 + _e1447) + _e1450) <= 0f) {
                    phi_44418_ = 0f;
                    phi_44316_ = 0f;
                    phi_43242_ = _e1083;
                    phi_43239_ = _e1436;
                    break;
                }
                let _e1454 = global_9;
                let _e1456 = (_e1085 * select(-1f, 1f, _e1454));
                let _e1457 = global_10;
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1461 = global.member_39[0u];
                        if (_e1461 < 0.5f) {
                            phi_43211_ = 1f;
                            break;
                        }
                        let _e1464 = global.member_37;
                        let _e1466 = (_e1457 + (_e1456 * 0.04f));
                        let _e1471 = (_e1464 * vec4<f32>(_e1466.x, _e1466.y, _e1466.z, 1f));
                        let _e1473 = (_e1471.x <= 0f);
                        phi_10809_ = _e1473;
                        if !(_e1473) {
                            phi_10809_ = (_e1471.y <= 0f);
                        }
                        let _e1478 = phi_10809_;
                        phi_10816_ = _e1478;
                        if !(_e1478) {
                            phi_10816_ = (_e1471.x >= 1f);
                        }
                        let _e1482 = phi_10816_;
                        phi_10823_ = _e1482;
                        if !(_e1482) {
                            phi_10823_ = (_e1471.y >= 1f);
                        }
                        let _e1487 = phi_10823_;
                        if _e1487 {
                            phi_43211_ = 1f;
                            break;
                        }
                        let _e1490 = ((_e1471.xy * _e1461) - vec2<f32>(0.5f, 0.5f));
                        let _e1491 = floor(_e1490);
                        let _e1492 = (_e1490 - _e1491);
                        let _e1493 = i32(_e1461);
                        phi_43210_ = 0i;
                        loop {
                            let _e1495 = phi_43210_;
                            if (_e1495 < 4i) {
                                continue;
                            } else {
                                break;
                            }
                            continuing {
                                let _e1505 = clamp((vec2<i32>(_e1491) + vec2<i32>((_e1495 & 1i), (_e1495 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1493 - 1i)));
                                let _e1512 = global_7.member[((_e1505.y * _e1493) + _e1505.x)];
                                let _e1516 = global.member_39[3u];
                                local_50[_e1495] = select(0f, 1f, (_e1471.z <= (_e1512 + _e1516)));
                                phi_43210_ = (_e1495 + 1i);
                            }
                        }
                        let _e1523 = local_50[0i];
                        let _e1525 = local_50[1i];
                        let _e1529 = local_50[2i];
                        let _e1531 = local_50[3i];
                        phi_43211_ = mix(mix(_e1523, _e1525, _e1492.x), mix(_e1529, _e1531, _e1492.x), _e1492.y);
                        break;
                    }
                }
                let _e1536 = phi_43211_;
                if (_e1536 <= 0f) {
                    phi_44418_ = 0f;
                    phi_44316_ = 0f;
                    phi_43242_ = _e1083;
                    phi_43239_ = _e1436;
                    break;
                }
                let _e1539 = _e1457.xz;
                let _e1540 = (_e1539 * 1.3f);
                let _e1541 = floor(_e1540);
                let _e1542 = (_e1540 - _e1541);
                let _e1546 = ((_e1542 * _e1542) * (vec2<f32>(3f, 3f) - (_e1542 * 2f)));
                let _e1550 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1541)) + vec2<i32>(32768i, 32768i)));
                let _e1556 = (((_e1550.x * 1597334677u) ^ (_e1550.y * 3812015801u)) * 1597334677u);
                let _e1567 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1541 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1573 = (((_e1567.x * 1597334677u) ^ (_e1567.y * 3812015801u)) * 1597334677u);
                let _e1586 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1541 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1592 = (((_e1586.x * 1597334677u) ^ (_e1586.y * 3812015801u)) * 1597334677u);
                let _e1603 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1541 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1609 = (((_e1603.x * 1597334677u) ^ (_e1603.y * 3812015801u)) * 1597334677u);
                let _e1620 = (_e1539 * 6.1f);
                let _e1621 = floor(_e1620);
                let _e1622 = (_e1620 - _e1621);
                let _e1626 = ((_e1622 * _e1622) * (vec2<f32>(3f, 3f) - (_e1622 * 2f)));
                let _e1630 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1621)) + vec2<i32>(32768i, 32768i)));
                let _e1636 = (((_e1630.x * 1597334677u) ^ (_e1630.y * 3812015801u)) * 1597334677u);
                let _e1647 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1621 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1653 = (((_e1647.x * 1597334677u) ^ (_e1647.y * 3812015801u)) * 1597334677u);
                let _e1666 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1621 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1672 = (((_e1666.x * 1597334677u) ^ (_e1666.y * 3812015801u)) * 1597334677u);
                let _e1683 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1621 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1689 = (((_e1683.x * 1597334677u) ^ (_e1683.y * 3812015801u)) * 1597334677u);
                let _e1703 = (((mix(mix((f32(((_e1556 ^ (_e1556 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1573 ^ (_e1573 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1546.x), mix((f32(((_e1592 ^ (_e1592 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1609 ^ (_e1609 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1546.x), _e1546.y) * 0.65f) + (mix(mix((f32(((_e1636 ^ (_e1636 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1653 ^ (_e1653 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1626.x), mix((f32(((_e1672 ^ (_e1672 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1689 ^ (_e1689 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1626.x), _e1626.y) * 0.35f)) - 0.5f);
                let _e1710 = ((_e1450 * _e1536) * smoothstep(0f, 0.18f, ((mix(_e1456.y, _e1436.y, 0.35f) + (_e1703 * 0.4f)) - mix(1.05f, 0.05f, _e1450))));
                phi_43243_ = _e1083;
                phi_43240_ = _e1436;
                if (_e1710 > 0f) {
                    let _e1719 = (_e1620 + vec2<f32>(7f, 7f));
                    let _e1720 = floor(_e1719);
                    let _e1721 = (_e1719 - _e1720);
                    let _e1725 = ((_e1721 * _e1721) * (vec2<f32>(3f, 3f) - (_e1721 * 2f)));
                    let _e1729 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1720)) + vec2<i32>(32768i, 32768i)));
                    let _e1735 = (((_e1729.x * 1597334677u) ^ (_e1729.y * 3812015801u)) * 1597334677u);
                    let _e1746 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1720 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                    let _e1752 = (((_e1746.x * 1597334677u) ^ (_e1746.y * 3812015801u)) * 1597334677u);
                    let _e1765 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1720 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                    let _e1771 = (((_e1765.x * 1597334677u) ^ (_e1765.y * 3812015801u)) * 1597334677u);
                    let _e1782 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1720 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                    let _e1788 = (((_e1782.x * 1597334677u) ^ (_e1782.y * 3812015801u)) * 1597334677u);
                    let _e1809 = global.member_39[2u];
                    if (_e1809 > 0f) {
                        phi_43228_ = (vec3(_e1809) * vec3<f32>(1f, 0.95f, 0.9f));
                    } else {
                        phi_43228_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                    }
                    let _e1814 = phi_43228_;
                    phi_43243_ = mix(_e1083, _e1814, vec3(_e1710));
                    phi_43240_ = normalize(mix(_e1436, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e1703, 0f, (mix(mix((f32(((_e1735 ^ (_e1735 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1752 ^ (_e1752 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1725.x), mix((f32(((_e1771 ^ (_e1771 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1788 ^ (_e1788 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1725.x), _e1725.y) - 0.5f)) * 0.25f))), vec3((_e1710 * 0.85f))));
                }
                let _e1818 = phi_43243_;
                let _e1820 = phi_43240_;
                phi_44418_ = _e1710;
                phi_44316_ = max((((_e1444 * _e1536) * mix(0.55f, 1f, clamp(_e1456.y, 0f, 1f))) * (1f - _e1710)), 0f);
                phi_43242_ = _e1818;
                phi_43239_ = _e1820;
                break;
            }
        }
        let _e1822 = phi_44418_;
        let _e1824 = phi_44316_;
        let _e1826 = phi_43242_;
        let _e1828 = phi_43239_;
        phi_44384_ = _e1822;
        phi_44282_ = _e1824;
        phi_43422_ = _e1826;
        phi_43247_ = _e1828;
    }
    let _e1830 = phi_44384_;
    let _e1832 = phi_44282_;
    let _e1834 = phi_43422_;
    let _e1836 = phi_43247_;
    let _e1839 = global_15.member_5[3u];
    let _e1840 = (_e1839 > 0.5f);
    if _e1840 {
        let _e1843 = global_15.member_1[2u];
        phi_43244_ = clamp(_e1843, 0f, 1f);
    } else {
        phi_43244_ = 0f;
    }
    let _e1846 = phi_43244_;
    phi_8249_ = _e1840;
    if _e1840 {
        let _e1847 = global_9;
        phi_8249_ = !(_e1847);
    }
    let _e1850 = phi_8249_;
    phi_43357_ = _e1836;
    if (_e1850 && (_e1846 <= 0f)) {
        phi_43357_ = -(_e1836);
    }
    let _e1855 = phi_43357_;
    let _e1857 = global.member_4;
    let _e1859 = normalize(_e1857.xyz);
    let _e1861 = global.member_6;
    let _e1862 = _e1861.xyz;
    let _e1863 = global_10;
    let _e1864 = (_e1862 - _e1863);
    let _e1865 = normalize(_e1864);
    let _e1867 = normalize((_e1859 + _e1865));
    let _e1868 = global_9;
    let _e1870 = (_e1085 * select(-1f, 1f, _e1868));
    let _e1872 = global_32[0u];
    let _e1873 = (_e1872 > 0.5f);
    let _e1876 = global.member_5[3u];
    phi_44609_ = 1f;
    phi_44259_ = _e1834;
    if ((_e1876 > 0.5f) && _e1873) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1882 = global.member_21[0u];
                let _e1883 = i32(_e1882);
                let _e1885 = global.member_20;
                let _e1890 = global.member_20[3u];
                let _e1891 = (dot(_e1885.xyz, _e1863) + _e1890);
                phi_43248_ = 0i;
                local_71 = _e1891;
                local_72 = _e1891;
                local_73 = _e1891;
                loop {
                    let _e1893 = phi_43248_;
                    local_52 = _e1893;
                    local_53 = _e1893;
                    local_54 = _e1893;
                    local_55 = _e1893;
                    local_56 = _e1893;
                    local_57 = _e1893;
                    local_58 = _e1893;
                    local_63 = _e1893;
                    local_64 = _e1893;
                    local_65 = _e1893;
                    let _e1895 = (_e1893 < (_e1883 - 1i));
                    phi_11862_ = _e1895;
                    if _e1895 {
                        let _e1898 = global.member_16[_e1893];
                        phi_11862_ = (_e1891 > _e1898);
                    }
                    let _e1901 = phi_11862_;
                    if _e1901 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_43248_ = (_e1893 + 1i);
                    }
                }
                let _e1905 = local_52;
                let _e1907 = global.member_16[_e1905];
                if (_e1891 > _e1907) {
                    phi_43326_ = vec3<f32>(1f, 1f, 1f);
                    phi_43325_ = 1f;
                    break;
                }
                let _e1909 = dot(_e1870, _e1859);
                let _e1913 = sqrt(max((1f - (_e1909 * _e1909)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1917 = global.member_25[2u];
                        let _e1918 = (_e1917 <= 0f);
                        local_59 = _e1917;
                        local_66 = _e1918;
                        local_67 = _e1917;
                        if _e1918 {
                            let _e1921 = global.member_22[2u];
                            phi_43250_ = _e1921;
                            break;
                        }
                        let _e1924 = global.member_14[0i];
                        let _e1927 = local_53;
                        let _e1929 = global.member_14[_e1927];
                        let _e1949 = global.member_25[3u];
                        phi_43250_ = max((_e1949 * (length(vec3<f32>(_e1929[0].x, _e1929[1].x, _e1929[2].x)) / length(vec3<f32>(_e1924[0].x, _e1924[1].x, _e1924[2].x)))), min(_e1949, 1f));
                        break;
                    }
                }
                let _e1954 = phi_43250_;
                let _e1957 = local_54;
                let _e1959 = global.member_18[_e1957];
                let _e1964 = (_e1863 + (_e1870 * (_e1959 * (1f + (_e1954 * _e1913)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1968 = local_55;
                        let _e1970 = global.member_14[_e1968];
                        let _e1975 = (_e1970 * vec4<f32>(_e1964.x, _e1964.y, _e1964.z, 1f));
                        let _e1977 = (_e1975.x < 0f);
                        phi_12052_ = _e1977;
                        if !(_e1977) {
                            phi_12052_ = (_e1975.x > 1f);
                        }
                        let _e1981 = phi_12052_;
                        phi_12059_ = _e1981;
                        if !(_e1981) {
                            phi_12059_ = (_e1975.y < 0f);
                        }
                        let _e1986 = phi_12059_;
                        phi_12066_ = _e1986;
                        if !(_e1986) {
                            phi_12066_ = (_e1975.y > 1f);
                        }
                        let _e1991 = phi_12066_;
                        if _e1991 {
                            phi_43268_ = 1f;
                            break;
                        }
                        let _e1993 = local_56;
                        let _e1997 = local_57;
                        let _e2003 = global.member_23;
                        let _e2004 = _e2003.xy;
                        let _e2005 = (vec2<f32>(f32((_e1993 & 1i)), f32((_e1997 >> bitcast<u32>(1i)))) * _e2004);
                        let _e2010 = local_58;
                        let _e2012 = global.member_19[_e2010];
                        let _e2013 = (min(_e1975.z, 1f) - _e2012);
                        let _e2016 = (_e2005 + (_e1975.xy * _e2004));
                        let _e2018 = global.member_22;
                        let _e2019 = _e2018.xy;
                        let _e2020 = (_e2019 * 0.5f);
                        let _e2021 = (_e2005 + _e2020);
                        let _e2023 = ((_e2005 + _e2004) - _e2020);
                        let _e2028 = vec4<f32>(_e2021.x, _e2021.y, _e2023.x, _e2023.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2031 = local_59;
                                let _e2032 = i32(_e2031);
                                if (_e2032 > 0i) {
                                    let _e2035 = global_3;
                                    let _e2039 = global.member_10[3u];
                                    let _e2047 = (fract((52.982918f * fract(dot((_e2035.xy + vec2((5.588238f * _e2039))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_43267_ = vec2<f32>(cos(_e2047), sin(_e2047));
                                    phi_43265_ = 0f;
                                    phi_43264_ = 0f;
                                    phi_43263_ = 0i;
                                    loop {
                                        let _e2054 = phi_43267_;
                                        let _e2056 = phi_43265_;
                                        let _e2058 = phi_43264_;
                                        let _e2060 = phi_43263_;
                                        local_60 = _e2058;
                                        local_61 = _e2056;
                                        if (_e2060 < _e2032) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e2064 = ((f32(_e2060) + 0.5f) * (1f / f32(_e2032)));
                                            let _e2068 = (1f - (0.5f * _e2064));
                                            let _e2073 = clamp((_e2016 + ((_e2054 * sqrt(_e2064)) * (_e2019 * _e1954))), _e2028.xy, _e2028.zw);
                                            let _e2078 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2073.x, _e2073.y, _e2013).xy, _e2013);
                                            phi_43267_ = vec2<f32>(((_e2054.x * -0.7373688f) - (_e2054.y * 0.6754903f)), ((_e2054.x * 0.6754903f) + (_e2054.y * -0.7373688f)));
                                            phi_43265_ = (_e2056 + _e2068);
                                            phi_43264_ = (_e2058 + (_e2068 * _e2078));
                                            phi_43263_ = (_e2060 + 1i);
                                        }
                                    }
                                    let _e2093 = local_60;
                                    let _e2095 = local_61;
                                    phi_43266_ = (_e2093 / _e2095);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2100 = global.member_22[2u];
                                        let _e2101 = i32(_e2100);
                                        if (_e2101 <= 0i) {
                                            let _e2105 = clamp(_e2016, _e2028.xy, _e2028.zw);
                                            let _e2110 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2105.x, _e2105.y, _e2013).xy, _e2013);
                                            phi_43262_ = _e2110;
                                            break;
                                        }
                                        let _e2112 = ((_e2016 / _e2019) + vec2<f32>(0.5f, 0.5f));
                                        let _e2113 = floor(_e2112);
                                        let _e2114 = (_e2112 - _e2113);
                                        let _e2116 = (_e2101 == 1i);
                                        if _e2116 {
                                            let _e2137 = (_e2114 * 2f);
                                            local_46[0i] = (vec2<f32>(3f, 3f) - _e2137);
                                            local_46[1i] = (vec2<f32>(1f, 1f) + _e2137);
                                            let _e2143 = local_46[0i];
                                            local_47[0i] = (((vec2<f32>(2f, 2f) - _e2114) / _e2143) - vec2<f32>(1f, 1f));
                                            let _e2147 = local_46[1i];
                                            local_47[1i] = ((_e2114 / _e2147) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2117 = (_e2114 * 3f);
                                            local_46[0i] = (vec2<f32>(4f, 4f) - _e2117);
                                            local_46[1i] = vec2<f32>(7f, 7f);
                                            local_46[2i] = (vec2<f32>(1f, 1f) + _e2117);
                                            let _e2125 = local_46[0i];
                                            local_47[0i] = (((vec2<f32>(3f, 3f) - (_e2114 * 2f)) / _e2125) - vec2<f32>(2f, 2f));
                                            let _e2130 = local_46[1i];
                                            local_47[1i] = ((vec2<f32>(3f, 3f) + _e2114) / _e2130);
                                            let _e2133 = local_46[2i];
                                            local_47[2i] = ((_e2114 / _e2133) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2152 = select(3i, 2i, _e2116);
                                        phi_43255_ = 0f;
                                        phi_43252_ = 0i;
                                        loop {
                                            let _e2154 = phi_43255_;
                                            let _e2156 = phi_43252_;
                                            local_62 = _e2154;
                                            if (_e2156 < _e2152) {
                                                phi_43261_ = _e2154;
                                                phi_43258_ = 0i;
                                                loop {
                                                    let _e2159 = phi_43261_;
                                                    let _e2161 = phi_43258_;
                                                    local_148 = _e2159;
                                                    if (_e2161 < _e2152) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2165 = local_47[_e2161][0u];
                                                        let _e2168 = local_47[_e2156][1u];
                                                        let _e2174 = clamp((_e2019 * ((_e2113 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2165, _e2168))), _e2028.xy, _e2028.zw);
                                                        let _e2177 = local_46[_e2161][0u];
                                                        let _e2180 = local_46[_e2156][1u];
                                                        let _e2186 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2174.x, _e2174.y, _e2013).xy, _e2013);
                                                        phi_43261_ = (_e2159 + ((_e2177 * _e2180) * _e2186));
                                                        phi_43258_ = (_e2161 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15671 = local_148;
                                                phi_43255_ = _e15671;
                                                phi_43252_ = (_e2156 + 1i);
                                            }
                                        }
                                        let _e2192 = local_62;
                                        phi_43262_ = (_e2192 * select(0.0069444445f, 0.0625f, _e2116));
                                        break;
                                    }
                                }
                                let _e2195 = phi_43262_;
                                phi_43266_ = _e2195;
                                break;
                            }
                        }
                        let _e2197 = phi_43266_;
                        phi_43268_ = _e2197;
                        break;
                    }
                }
                let _e2199 = phi_43268_;
                local_48 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e2201 = local_63;
                let _e2203 = local_48[_e2201];
                let _e2206 = local_64;
                let _e2208 = global.member_17[_e2206];
                phi_43323_ = _e2199;
                phi_43320_ = _e2203;
                if (_e1891 > _e2208) {
                    let _e2212 = ((_e1891 - _e2208) / (_e1907 - _e2208));
                    let _e2214 = local_65;
                    let _e2215 = (_e2214 + 1i);
                    if (_e2215 < _e1883) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2220 = local_66;
                                if _e2220 {
                                    let _e2223 = global.member_22[2u];
                                    phi_43279_ = _e2223;
                                    break;
                                }
                                let _e2226 = global.member_14[0i];
                                let _e2229 = global.member_14[_e2215];
                                let _e2249 = global.member_25[3u];
                                phi_43279_ = max((_e2249 * (length(vec3<f32>(_e2229[0].x, _e2229[1].x, _e2229[2].x)) / length(vec3<f32>(_e2226[0].x, _e2226[1].x, _e2226[2].x)))), min(_e2249, 1f));
                                break;
                            }
                        }
                        let _e2254 = phi_43279_;
                        let _e2257 = global.member_18[_e2215];
                        let _e2262 = (_e1863 + (_e1870 * (_e2257 * (1f + (_e2254 * _e1913)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2266 = global.member_14[_e2215];
                                let _e2271 = (_e2266 * vec4<f32>(_e2262.x, _e2262.y, _e2262.z, 1f));
                                let _e2273 = (_e2271.x < 0f);
                                phi_12538_ = _e2273;
                                if !(_e2273) {
                                    phi_12538_ = (_e2271.x > 1f);
                                }
                                let _e2277 = phi_12538_;
                                phi_12545_ = _e2277;
                                if !(_e2277) {
                                    phi_12545_ = (_e2271.y < 0f);
                                }
                                let _e2282 = phi_12545_;
                                phi_12552_ = _e2282;
                                if !(_e2282) {
                                    phi_12552_ = (_e2271.y > 1f);
                                }
                                let _e2287 = phi_12552_;
                                if _e2287 {
                                    phi_43298_ = 1f;
                                    break;
                                }
                                let _e2295 = global.member_23;
                                let _e2296 = _e2295.xy;
                                let _e2297 = (vec2<f32>(f32((_e2215 & 1i)), f32((_e2215 >> bitcast<u32>(1i)))) * _e2296);
                                let _e2302 = global.member_19[_e2215];
                                let _e2303 = (min(_e2271.z, 1f) - _e2302);
                                let _e2306 = (_e2297 + (_e2271.xy * _e2296));
                                let _e2308 = global.member_22;
                                let _e2309 = _e2308.xy;
                                let _e2310 = (_e2309 * 0.5f);
                                let _e2311 = (_e2297 + _e2310);
                                let _e2313 = ((_e2297 + _e2296) - _e2310);
                                let _e2318 = vec4<f32>(_e2311.x, _e2311.y, _e2313.x, _e2313.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2321 = local_67;
                                        let _e2322 = i32(_e2321);
                                        if (_e2322 > 0i) {
                                            let _e2325 = global_3;
                                            let _e2329 = global.member_10[3u];
                                            let _e2337 = (fract((52.982918f * fract(dot((_e2325.xy + vec2((5.588238f * _e2329))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_43297_ = vec2<f32>(cos(_e2337), sin(_e2337));
                                            phi_43295_ = 0f;
                                            phi_43294_ = 0f;
                                            phi_43293_ = 0i;
                                            loop {
                                                let _e2344 = phi_43297_;
                                                let _e2346 = phi_43295_;
                                                let _e2348 = phi_43294_;
                                                let _e2350 = phi_43293_;
                                                local_68 = _e2348;
                                                local_69 = _e2346;
                                                if (_e2350 < _e2322) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2354 = ((f32(_e2350) + 0.5f) * (1f / f32(_e2322)));
                                                    let _e2358 = (1f - (0.5f * _e2354));
                                                    let _e2363 = clamp((_e2306 + ((_e2344 * sqrt(_e2354)) * (_e2309 * _e2254))), _e2318.xy, _e2318.zw);
                                                    let _e2368 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2363.x, _e2363.y, _e2303).xy, _e2303);
                                                    phi_43297_ = vec2<f32>(((_e2344.x * -0.7373688f) - (_e2344.y * 0.6754903f)), ((_e2344.x * 0.6754903f) + (_e2344.y * -0.7373688f)));
                                                    phi_43295_ = (_e2346 + _e2358);
                                                    phi_43294_ = (_e2348 + (_e2358 * _e2368));
                                                    phi_43293_ = (_e2350 + 1i);
                                                }
                                            }
                                            let _e2383 = local_68;
                                            let _e2385 = local_69;
                                            phi_43296_ = (_e2383 / _e2385);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2390 = global.member_22[2u];
                                                let _e2391 = i32(_e2390);
                                                if (_e2391 <= 0i) {
                                                    let _e2395 = clamp(_e2306, _e2318.xy, _e2318.zw);
                                                    let _e2400 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2395.x, _e2395.y, _e2303).xy, _e2303);
                                                    phi_43292_ = _e2400;
                                                    break;
                                                }
                                                let _e2402 = ((_e2306 / _e2309) + vec2<f32>(0.5f, 0.5f));
                                                let _e2403 = floor(_e2402);
                                                let _e2404 = (_e2402 - _e2403);
                                                let _e2406 = (_e2391 == 1i);
                                                if _e2406 {
                                                    let _e2427 = (_e2404 * 2f);
                                                    local_44[0i] = (vec2<f32>(3f, 3f) - _e2427);
                                                    local_44[1i] = (vec2<f32>(1f, 1f) + _e2427);
                                                    let _e2433 = local_44[0i];
                                                    local_45[0i] = (((vec2<f32>(2f, 2f) - _e2404) / _e2433) - vec2<f32>(1f, 1f));
                                                    let _e2437 = local_44[1i];
                                                    local_45[1i] = ((_e2404 / _e2437) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2407 = (_e2404 * 3f);
                                                    local_44[0i] = (vec2<f32>(4f, 4f) - _e2407);
                                                    local_44[1i] = vec2<f32>(7f, 7f);
                                                    local_44[2i] = (vec2<f32>(1f, 1f) + _e2407);
                                                    let _e2415 = local_44[0i];
                                                    local_45[0i] = (((vec2<f32>(3f, 3f) - (_e2404 * 2f)) / _e2415) - vec2<f32>(2f, 2f));
                                                    let _e2420 = local_44[1i];
                                                    local_45[1i] = ((vec2<f32>(3f, 3f) + _e2404) / _e2420);
                                                    let _e2423 = local_44[2i];
                                                    local_45[2i] = ((_e2404 / _e2423) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2442 = select(3i, 2i, _e2406);
                                                phi_43285_ = 0f;
                                                phi_43282_ = 0i;
                                                loop {
                                                    let _e2444 = phi_43285_;
                                                    let _e2446 = phi_43282_;
                                                    local_70 = _e2444;
                                                    if (_e2446 < _e2442) {
                                                        phi_43291_ = _e2444;
                                                        phi_43288_ = 0i;
                                                        loop {
                                                            let _e2449 = phi_43291_;
                                                            let _e2451 = phi_43288_;
                                                            local_149 = _e2449;
                                                            if (_e2451 < _e2442) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2455 = local_45[_e2451][0u];
                                                                let _e2458 = local_45[_e2446][1u];
                                                                let _e2464 = clamp((_e2309 * ((_e2403 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2455, _e2458))), _e2318.xy, _e2318.zw);
                                                                let _e2467 = local_44[_e2451][0u];
                                                                let _e2470 = local_44[_e2446][1u];
                                                                let _e2476 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2464.x, _e2464.y, _e2303).xy, _e2303);
                                                                phi_43291_ = (_e2449 + ((_e2467 * _e2470) * _e2476));
                                                                phi_43288_ = (_e2451 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e15696 = local_149;
                                                        phi_43285_ = _e15696;
                                                        phi_43282_ = (_e2446 + 1i);
                                                    }
                                                }
                                                let _e2482 = local_70;
                                                phi_43292_ = (_e2482 * select(0.0069444445f, 0.0625f, _e2406));
                                                break;
                                            }
                                        }
                                        let _e2485 = phi_43292_;
                                        phi_43296_ = _e2485;
                                        break;
                                    }
                                }
                                let _e2487 = phi_43296_;
                                phi_43298_ = _e2487;
                                break;
                            }
                        }
                        let _e2489 = phi_43298_;
                        local_49 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2492 = local_49[_e2215];
                        phi_43324_ = mix(_e2199, _e2489, _e2212);
                        phi_43321_ = mix(_e2203, _e2492, vec3(_e2212));
                    } else {
                        phi_43324_ = mix(_e2199, 1f, _e2212);
                        phi_43321_ = _e2203;
                    }
                    let _e2496 = phi_43324_;
                    let _e2498 = phi_43321_;
                    phi_43323_ = _e2496;
                    phi_43320_ = _e2498;
                }
                let _e2500 = phi_43323_;
                let _e2502 = phi_43320_;
                let _e2505 = global.member_22[3u];
                phi_43326_ = select(vec3<f32>(1f, 1f, 1f), _e2502, vec3((_e2505 > 0.5f)));
                phi_43325_ = _e2500;
                break;
            }
        }
        let _e2510 = phi_43326_;
        let _e2512 = phi_43325_;
        phi_44610_ = _e2512;
        if (_e2512 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2516 = smoothstep(0f, 0.05f, dot(_e1855, _e1859));
                    let _e2519 = global.member_21[1u];
                    if ((_e2519 < 0.5f) || (_e2516 <= 0f)) {
                        phi_43406_ = 1f;
                        break;
                    }
                    let _e2525 = global.member_24[3u];
                    let _e2526 = i32(_e2525);
                    let _e2527 = global_3;
                    let _e2529 = vec2<i32>(_e2527.xy);
                    let _e2539 = i32(_e2519);
                    let _e2541 = local_71;
                    let _e2545 = local_72;
                    phi_43386_ = 0f;
                    phi_43385_ = 255f;
                    phi_43384_ = 0f;
                    phi_43383_ = -1i;
                    phi_43393_ = (0.1f * _e2545);
                    loop {
                        let _e2548 = phi_43386_;
                        let _e2550 = phi_43385_;
                        let _e2552 = phi_43384_;
                        let _e2554 = phi_43383_;
                        let _e2556 = phi_43393_;
                        local_74 = _e2552;
                        local_75 = _e2550;
                        local_76 = _e2552;
                        local_77 = _e2548;
                        if (_e2554 <= 1i) {
                            phi_43401_ = _e2552;
                            phi_43397_ = _e2548;
                            phi_43392_ = _e2556;
                            phi_43388_ = -1i;
                            phi_47048_ = _e2550;
                            loop {
                                let _e2559 = phi_43401_;
                                let _e2561 = phi_43397_;
                                let _e2563 = phi_43392_;
                                let _e2565 = phi_43388_;
                                let _e2567 = phi_47048_;
                                local_150 = _e2561;
                                local_151 = _e2567;
                                local_152 = _e2559;
                                local_153 = _e2563;
                                if (_e2565 <= 1i) {
                                    let _e2570 = ((_e2529 >> bitcast<vec2<u32>>(vec2(_e2526))) + vec2<i32>(_e2565, _e2554));
                                    let _e2572 = (_e2570.x < 0i);
                                    phi_13041_ = _e2572;
                                    if !(_e2572) {
                                        phi_13041_ = (_e2570.y < 0i);
                                    }
                                    let _e2577 = phi_13041_;
                                    phi_13049_ = _e2577;
                                    if !(_e2577) {
                                        phi_13049_ = (_e2570.x >= _e2539);
                                    }
                                    let _e2581 = phi_13049_;
                                    if _e2581 {
                                        phi_47060_ = _e2559;
                                        phi_47059_ = _e2561;
                                        phi_47057_ = _e2563;
                                        phi_47049_ = _e2567;
                                        continue;
                                    }
                                    let _e2586 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2529) / vec2(f32((1i << bitcast<u32>(_e2526))))) - vec2<f32>(_e2570)))), vec2<f32>(0f, 0f));
                                    let _e2589 = (_e2586.x * _e2586.y);
                                    let _e2595 = global_4.member[((_e2570.y * _e2539) + _e2570.x)];
                                    let _e2599 = local_73;
                                    let _e2601 = abs((bitcast<f32>((_e2595 & 4294967040u)) - _e2599));
                                    let _e2602 = (_e2601 < _e2563);
                                    phi_47052_ = _e2567;
                                    if _e2602 {
                                        phi_47052_ = f32((_e2595 & 255u));
                                    }
                                    let _e2606 = phi_47052_;
                                    let _e2607 = select(_e2563, _e2601, _e2602);
                                    if ((_e2589 <= 0f) || (_e2601 > ((0.005f * _e2541) + 0.001f))) {
                                        phi_47060_ = _e2559;
                                        phi_47059_ = _e2561;
                                        phi_47057_ = _e2607;
                                        phi_47049_ = _e2606;
                                        continue;
                                    }
                                    phi_47060_ = (_e2559 + _e2589);
                                    phi_47059_ = (_e2561 + (_e2589 * f32((_e2595 & 255u))));
                                    phi_47057_ = _e2607;
                                    phi_47049_ = _e2606;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2617 = phi_47060_;
                                    let _e2619 = phi_47059_;
                                    let _e2621 = phi_47057_;
                                    let _e2623 = phi_47049_;
                                    phi_43401_ = _e2617;
                                    phi_43397_ = _e2619;
                                    phi_43392_ = _e2621;
                                    phi_43388_ = (_e2565 + 1i);
                                    phi_47048_ = _e2623;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e15714 = local_150;
                            phi_43386_ = _e15714;
                            let _e15717 = local_151;
                            phi_43385_ = _e15717;
                            let _e15720 = local_152;
                            phi_43384_ = _e15720;
                            phi_43383_ = (_e2554 + 1i);
                            let _e15724 = local_153;
                            phi_43393_ = _e15724;
                        }
                    }
                    let _e2627 = local_74;
                    if (_e2627 > 0f) {
                        let _e2633 = local_76;
                        let _e2636 = local_77;
                        phi_43387_ = (_e2636 / (255f * _e2633));
                    } else {
                        let _e2630 = local_75;
                        phi_43387_ = (_e2630 * 0.003921569f);
                    }
                    let _e2639 = phi_43387_;
                    phi_43406_ = mix(1f, _e2639, _e2516);
                    break;
                }
            }
            let _e2642 = phi_43406_;
            phi_44610_ = (_e2512 * _e2642);
        }
        let _e2645 = phi_44610_;
        phi_44609_ = _e2645;
        phi_44259_ = (_e1834 * _e2510);
    }
    let _e2648 = phi_44609_;
    let _e2650 = phi_44259_;
    let _e2652 = global.member_5;
    let _e2656 = global.member_4[3u];
    let _e2657 = (_e2652.xyz * _e2656);
    if (_e1088 > 0.5f) {
        phi_43913_ = 1f;
    } else {
        let _e2661 = global_15.member_4[3u];
        if _e490 {
            phi_43782_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e640.x > 0f) {
                let _e2667 = textureSampleGrad(global_31, global_12, _e638, _e636.xy, _e636.zw);
                phi_43782_ = (_e2667 * _e640.x);
            }
            let _e2670 = phi_43782_;
            phi_43910_ = _e2670;
            if (_e640.y > 0f) {
                let _e2675 = textureSampleGrad(global_31, global_12, _e634, _e632.xy, _e632.zw);
                phi_43910_ = (_e2670 + (_e2675 * _e640.y));
            }
            let _e2679 = phi_43910_;
            phi_43911_ = _e2679;
            if (_e640.z > 0f) {
                let _e2684 = textureSampleGrad(global_31, global_12, _e630, _e628.xy, _e628.zw);
                phi_43911_ = (_e2679 + (_e2684 * _e640.z));
            }
            let _e2688 = phi_43911_;
            phi_43912_ = _e2688;
        } else {
            let _e2662 = textureSample(global_31, global_12, _e486);
            phi_43912_ = _e2662;
        }
        let _e2690 = phi_43912_;
        phi_43913_ = (1f + (_e2661 * (_e2690.x - 1f)));
    }
    let _e2696 = phi_43913_;
    phi_44032_ = _e2696;
    if _e1089 {
        let _e2699 = global_15.member_4[3u];
        if _e490 {
            phi_43938_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e640.x > 0f) {
                let _e2705 = textureSampleGrad(global_33, global_12, _e638, _e636.xy, _e636.zw);
                phi_43938_ = (_e2705 * _e640.x);
            }
            let _e2708 = phi_43938_;
            phi_43950_ = _e2708;
            if (_e640.y > 0f) {
                let _e2713 = textureSampleGrad(global_33, global_12, _e634, _e632.xy, _e632.zw);
                phi_43950_ = (_e2708 + (_e2713 * _e640.y));
            }
            let _e2717 = phi_43950_;
            phi_43951_ = _e2717;
            if (_e640.z > 0f) {
                let _e2722 = textureSampleGrad(global_33, global_12, _e630, _e628.xy, _e628.zw);
                phi_43951_ = (_e2717 + (_e2722 * _e640.z));
            }
            let _e2726 = phi_43951_;
            phi_43952_ = _e2726;
        } else {
            let _e2700 = textureSample(global_33, global_12, _e486);
            phi_43952_ = _e2700;
        }
        let _e2728 = phi_43952_;
        phi_44032_ = ((1f + (_e2699 * (_e2728.x - 1f))) * _e1132.w);
    }
    let _e2736 = phi_44032_;
    let _e2738 = global_16[3u];
    let _e2739 = abs(_e2738);
    phi_44625_ = _e2736;
    if (_e2739 > 0f) {
        phi_44625_ = (_e2736 * min(_e2739, 1f));
    }
    let _e2744 = phi_44625_;
    if !(_e1840) {
        let _e11835 = (_e2650 * mix(1f, 0.55f, _e1832));
        let _e11836 = dot(_e1855, _e1859);
        let _e11843 = global_15.member_1[3u];
        let _e11847 = global_15.member_1[2u];
        let _e11854 = global.member_29[0u];
        if (_e11854 > 0.5f) {
            let _e11872 = global.member_29;
            let _e11879 = ((_e11872.z * _e1855.x) - (_e11872.w * _e1855.z));
            let _e11883 = ((_e11872.w * _e1855.x) + (_e11872.z * _e1855.z));
            let _e11887 = (1.092548f * _e11879);
            local_43 = array<f32, 9>(0.282095f, (0.488603f * _e1855.y), (0.488603f * _e11883), (0.488603f * _e11879), (_e11887 * _e1855.y), ((1.092548f * _e1855.y) * _e11883), (0.315392f * (((3f * _e11883) * _e11883) - 1f)), (_e11887 * _e11883), (0.546274f * ((_e11879 * _e11879) - (_e1855.y * _e1855.y))));
            phi_45724_ = vec3<f32>(0f, 0f, 0f);
            phi_45723_ = 0i;
            loop {
                let _e11902 = phi_45724_;
                let _e11904 = phi_45723_;
                local_129 = _e11902;
                if (_e11904 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e11908 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e11904, 0i)), 0i);
                    let _e11911 = local_43[_e11904];
                    phi_45724_ = (_e11902 + (_e11908.xyz * _e11911));
                    phi_45723_ = (_e11904 + 1i);
                }
            }
            let _e11916 = local_129;
            let _e11920 = global.member_29[1u];
            phi_45725_ = (max(_e11916, vec3<f32>(0f, 0f, 0f)) * _e11920);
        } else {
            let _e11857 = global.member_9;
            let _e11860 = global.member_8;
            let _e11869 = global.member_8[3u];
            phi_45725_ = (mix(_e11857.xyz, _e11860.xyz, vec3(((_e1855.y * 0.5f) + 0.5f))) * _e11869);
        }
        let _e11923 = phi_45725_;
        let _e11929 = ((_e11835 * ((_e11923 * _e2744) + ((_e2657 * max(_e11836, 0f)) * _e2648))) + ((_e2657 * ((pow(max(dot(_e1855, _e1867), 0f), _e11843) * _e11847) * step(0f, _e11836))) * _e2648));
        let _e11932 = global.member_34[1u];
        phi_45884_ = _e11929;
        phi_45854_ = _e11923;
        if (_e11932 > 0.5f) {
            let _e11937 = global.member_34[0u];
            phi_45735_ = _e11923;
            phi_45734_ = 0i;
            loop {
                let _e11940 = phi_45735_;
                let _e11942 = phi_45734_;
                local_130 = _e11940;
                local_176 = _e11940;
                if (_e11942 < i32(_e11932)) {
                    let _e11945 = (8i * (i32(_e11937) + _e11942));
                    let _e11949 = global_6.member[(_e11945 + 3i)];
                    let _e11950 = bitcast<vec4<f32>>(_e11949);
                    let _e11953 = global_6.member[_e11945];
                    let _e11954 = bitcast<vec4<f32>>(_e11953);
                    let _e11958 = global_6.member[(_e11945 + 1i)];
                    let _e11959 = bitcast<vec4<f32>>(_e11958);
                    let _e11963 = global_6.member[(_e11945 + 2i)];
                    let _e11964 = bitcast<vec4<f32>>(_e11963);
                    let _e11965 = _e11954.xyz;
                    let _e11969 = _e11959.xyz;
                    let _e11973 = _e11964.xyz;
                    let _e11977 = vec3<f32>((dot(_e11965, _e1863) + _e11954.w), (dot(_e11969, _e1863) + _e11959.w), (dot(_e11973, _e1863) + _e11964.w));
                    let _e11978 = _e11950.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e11982 = (_e11978 - abs(_e11977));
                            let _e11987 = min(_e11982.x, min(_e11982.y, _e11982.z));
                            if (_e11987 <= 0f) {
                                phi_47041_ = 0f;
                                break;
                            }
                            if (_e11950.w <= 0f) {
                                phi_47041_ = 1f;
                                break;
                            }
                            let _e11991 = min((_e11987 / _e11950.w), 1f);
                            phi_47041_ = ((_e11991 * _e11991) * (3f - (2f * _e11991)));
                            break;
                        }
                    }
                    let _e11997 = phi_47041_;
                    if (_e11997 <= 0f) {
                        phi_47208_ = _e11940;
                        continue;
                    }
                    let _e12002 = global_6.member[(_e11945 + 4i)];
                    let _e12004 = bitcast<vec4<f32>>(_e12002).xyz;
                    let _e12008 = global_6.member[(_e11945 + 5i)];
                    let _e12009 = bitcast<vec4<f32>>(_e12008);
                    let _e12014 = global_6.member[(_e11945 + 6i)][0u];
                    let _e12015 = bitcast<i32>(_e12014);
                    let _e12016 = dot(_e11965, _e1855);
                    let _e12017 = dot(_e11969, _e1855);
                    let _e12018 = dot(_e11973, _e1855);
                    let _e12019 = vec3<f32>(_e12016, _e12017, _e12018);
                    let _e12025 = ((_e1863 + (_e1855 * _e12009.x)) + (_e1865 * _e12009.y));
                    let _e12040 = clamp(((((vec3<f32>((dot(_e11965, _e12025) + _e11954.w), (dot(_e11969, _e12025) + _e11959.w), (dot(_e11973, _e12025) + _e11964.w)) + _e11978) / max((_e11978 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e12004) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e12004 - vec3<f32>(1f, 1f, 1f)));
                    let _e12041 = vec3<i32>(_e12004);
                    let _e12045 = min(vec3<i32>(_e12040), max((_e12041 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e12047 = (_e12040 - vec3<f32>(_e12045));
                    let _e12048 = (0.488603f * _e12017);
                    let _e12049 = (0.488603f * _e12018);
                    let _e12050 = (0.488603f * _e12016);
                    let _e12051 = (1.092548f * _e12016);
                    let _e12052 = (_e12051 * _e12017);
                    let _e12054 = ((1.092548f * _e12017) * _e12018);
                    let _e12058 = (0.315392f * (((3f * _e12018) * _e12018) - 1f));
                    let _e12059 = (_e12051 * _e12018);
                    let _e12063 = (0.546274f * ((_e12016 * _e12016) - (_e12017 * _e12017)));
                    let _e12064 = (_e12041 - vec3<i32>(1i, 1i, 1i));
                    let _e12065 = min(_e12045, _e12064);
                    let _e12076 = (_e12015 + ((_e12065.x + (_e12041.x * (_e12065.y + (_e12041.y * _e12065.z)))) * 4i));
                    let _e12077 = (vec3<f32>(1f, 1f, 1f) - _e12047);
                    let _e12084 = ((((((vec3<f32>(_e12065) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12004) * _e11978) * 2f) - _e11978) - _e11977);
                    let _e12090 = (dot((_e12084 * inverseSqrt(max(dot(_e12084, _e12084), 0.0000000001f))), _e12019) + 1f);
                    let _e12093 = (_e12077.x * _e12077.y);
                    let _e12100 = (_e12076 + 3i);
                    let _e12104 = global_6.member[_e12100][1u];
                    let _e12109 = (((_e12093 * _e12077.z) * ((0.25f * (_e12090 * _e12090)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12104).y > 0.5f)));
                    let _e12112 = global_6.member[_e12076];
                    let _e12116 = global_6.member[(_e12076 + 1i)];
                    let _e12120 = global_6.member[(_e12076 + 2i)];
                    let _e12123 = global_6.member[_e12100];
                    let _e12125 = unpack2x16float(_e12112.x);
                    let _e12127 = unpack2x16float(_e12112.y);
                    let _e12129 = unpack2x16float(_e12112.z);
                    let _e12131 = unpack2x16float(_e12112.w);
                    let _e12133 = unpack2x16float(_e12116.x);
                    let _e12135 = unpack2x16float(_e12116.y);
                    let _e12137 = unpack2x16float(_e12116.z);
                    let _e12139 = unpack2x16float(_e12116.w);
                    let _e12141 = unpack2x16float(_e12120.x);
                    let _e12143 = unpack2x16float(_e12120.y);
                    let _e12145 = unpack2x16float(_e12120.z);
                    let _e12147 = unpack2x16float(_e12120.w);
                    let _e12149 = unpack2x16float(_e12123.x);
                    let _e12205 = ((((((((((vec3<f32>(_e12125.x, _e12125.y, _e12127.x) * 0.282095f) + (vec3<f32>(_e12127.y, _e12129.x, _e12129.y) * _e12048)) + (vec3<f32>(_e12131.x, _e12131.y, _e12133.x) * _e12049)) + (vec3<f32>(_e12133.y, _e12135.x, _e12135.y) * _e12050)) + (vec3<f32>(_e12137.x, _e12137.y, _e12139.x) * _e12052)) + (vec3<f32>(_e12139.y, _e12141.x, _e12141.y) * _e12054)) + (vec3<f32>(_e12143.x, _e12143.y, _e12145.x) * _e12058)) + (vec3<f32>(_e12145.y, _e12147.x, _e12147.y) * _e12059)) + (vec3<f32>(_e12149.x, _e12149.y, unpack2x16float(_e12123.y).x) * _e12063)) * _e12109);
                    let _e12211 = min((_e12045 + vec3<i32>(1i, 0i, 0i)), _e12064);
                    let _e12220 = (_e12015 + ((_e12211.x + (_e12041.x * (_e12211.y + (_e12041.y * _e12211.z)))) * 4i));
                    let _e12227 = ((((((vec3<f32>(_e12211) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12004) * _e11978) * 2f) - _e11978) - _e11977);
                    let _e12233 = (dot((_e12227 * inverseSqrt(max(dot(_e12227, _e12227), 0.0000000001f))), _e12019) + 1f);
                    let _e12235 = (_e12047.x * _e12077.y);
                    let _e12241 = (_e12220 + 3i);
                    let _e12245 = global_6.member[_e12241][1u];
                    let _e12250 = (((_e12235 * _e12077.z) * ((0.25f * (_e12233 * _e12233)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12245).y > 0.5f)));
                    let _e12253 = global_6.member[_e12220];
                    let _e12257 = global_6.member[(_e12220 + 1i)];
                    let _e12261 = global_6.member[(_e12220 + 2i)];
                    let _e12264 = global_6.member[_e12241];
                    let _e12266 = unpack2x16float(_e12253.x);
                    let _e12268 = unpack2x16float(_e12253.y);
                    let _e12270 = unpack2x16float(_e12253.z);
                    let _e12272 = unpack2x16float(_e12253.w);
                    let _e12274 = unpack2x16float(_e12257.x);
                    let _e12276 = unpack2x16float(_e12257.y);
                    let _e12278 = unpack2x16float(_e12257.z);
                    let _e12280 = unpack2x16float(_e12257.w);
                    let _e12282 = unpack2x16float(_e12261.x);
                    let _e12284 = unpack2x16float(_e12261.y);
                    let _e12286 = unpack2x16float(_e12261.z);
                    let _e12288 = unpack2x16float(_e12261.w);
                    let _e12290 = unpack2x16float(_e12264.x);
                    let _e12346 = ((((((((((vec3<f32>(_e12266.x, _e12266.y, _e12268.x) * 0.282095f) + (vec3<f32>(_e12268.y, _e12270.x, _e12270.y) * _e12048)) + (vec3<f32>(_e12272.x, _e12272.y, _e12274.x) * _e12049)) + (vec3<f32>(_e12274.y, _e12276.x, _e12276.y) * _e12050)) + (vec3<f32>(_e12278.x, _e12278.y, _e12280.x) * _e12052)) + (vec3<f32>(_e12280.y, _e12282.x, _e12282.y) * _e12054)) + (vec3<f32>(_e12284.x, _e12284.y, _e12286.x) * _e12058)) + (vec3<f32>(_e12286.y, _e12288.x, _e12288.y) * _e12059)) + (vec3<f32>(_e12290.x, _e12290.y, unpack2x16float(_e12264.y).x) * _e12063)) * _e12250);
                    let _e12353 = min((_e12045 + vec3<i32>(0i, 1i, 0i)), _e12064);
                    let _e12362 = (_e12015 + ((_e12353.x + (_e12041.x * (_e12353.y + (_e12041.y * _e12353.z)))) * 4i));
                    let _e12369 = ((((((vec3<f32>(_e12353) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12004) * _e11978) * 2f) - _e11978) - _e11977);
                    let _e12375 = (dot((_e12369 * inverseSqrt(max(dot(_e12369, _e12369), 0.0000000001f))), _e12019) + 1f);
                    let _e12377 = (_e12077.x * _e12047.y);
                    let _e12383 = (_e12362 + 3i);
                    let _e12387 = global_6.member[_e12383][1u];
                    let _e12392 = (((_e12377 * _e12077.z) * ((0.25f * (_e12375 * _e12375)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12387).y > 0.5f)));
                    let _e12395 = global_6.member[_e12362];
                    let _e12399 = global_6.member[(_e12362 + 1i)];
                    let _e12403 = global_6.member[(_e12362 + 2i)];
                    let _e12406 = global_6.member[_e12383];
                    let _e12408 = unpack2x16float(_e12395.x);
                    let _e12410 = unpack2x16float(_e12395.y);
                    let _e12412 = unpack2x16float(_e12395.z);
                    let _e12414 = unpack2x16float(_e12395.w);
                    let _e12416 = unpack2x16float(_e12399.x);
                    let _e12418 = unpack2x16float(_e12399.y);
                    let _e12420 = unpack2x16float(_e12399.z);
                    let _e12422 = unpack2x16float(_e12399.w);
                    let _e12424 = unpack2x16float(_e12403.x);
                    let _e12426 = unpack2x16float(_e12403.y);
                    let _e12428 = unpack2x16float(_e12403.z);
                    let _e12430 = unpack2x16float(_e12403.w);
                    let _e12432 = unpack2x16float(_e12406.x);
                    let _e12488 = ((((((((((vec3<f32>(_e12408.x, _e12408.y, _e12410.x) * 0.282095f) + (vec3<f32>(_e12410.y, _e12412.x, _e12412.y) * _e12048)) + (vec3<f32>(_e12414.x, _e12414.y, _e12416.x) * _e12049)) + (vec3<f32>(_e12416.y, _e12418.x, _e12418.y) * _e12050)) + (vec3<f32>(_e12420.x, _e12420.y, _e12422.x) * _e12052)) + (vec3<f32>(_e12422.y, _e12424.x, _e12424.y) * _e12054)) + (vec3<f32>(_e12426.x, _e12426.y, _e12428.x) * _e12058)) + (vec3<f32>(_e12428.y, _e12430.x, _e12430.y) * _e12059)) + (vec3<f32>(_e12432.x, _e12432.y, unpack2x16float(_e12406.y).x) * _e12063)) * _e12392);
                    let _e12495 = min((_e12045 + vec3<i32>(1i, 1i, 0i)), _e12064);
                    let _e12504 = (_e12015 + ((_e12495.x + (_e12041.x * (_e12495.y + (_e12041.y * _e12495.z)))) * 4i));
                    let _e12511 = ((((((vec3<f32>(_e12495) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12004) * _e11978) * 2f) - _e11978) - _e11977);
                    let _e12517 = (dot((_e12511 * inverseSqrt(max(dot(_e12511, _e12511), 0.0000000001f))), _e12019) + 1f);
                    let _e12518 = (_e12047.x * _e12047.y);
                    let _e12524 = (_e12504 + 3i);
                    let _e12528 = global_6.member[_e12524][1u];
                    let _e12533 = (((_e12518 * _e12077.z) * ((0.25f * (_e12517 * _e12517)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12528).y > 0.5f)));
                    let _e12536 = global_6.member[_e12504];
                    let _e12540 = global_6.member[(_e12504 + 1i)];
                    let _e12544 = global_6.member[(_e12504 + 2i)];
                    let _e12547 = global_6.member[_e12524];
                    let _e12549 = unpack2x16float(_e12536.x);
                    let _e12551 = unpack2x16float(_e12536.y);
                    let _e12553 = unpack2x16float(_e12536.z);
                    let _e12555 = unpack2x16float(_e12536.w);
                    let _e12557 = unpack2x16float(_e12540.x);
                    let _e12559 = unpack2x16float(_e12540.y);
                    let _e12561 = unpack2x16float(_e12540.z);
                    let _e12563 = unpack2x16float(_e12540.w);
                    let _e12565 = unpack2x16float(_e12544.x);
                    let _e12567 = unpack2x16float(_e12544.y);
                    let _e12569 = unpack2x16float(_e12544.z);
                    let _e12571 = unpack2x16float(_e12544.w);
                    let _e12573 = unpack2x16float(_e12547.x);
                    let _e12629 = ((((((((((vec3<f32>(_e12549.x, _e12549.y, _e12551.x) * 0.282095f) + (vec3<f32>(_e12551.y, _e12553.x, _e12553.y) * _e12048)) + (vec3<f32>(_e12555.x, _e12555.y, _e12557.x) * _e12049)) + (vec3<f32>(_e12557.y, _e12559.x, _e12559.y) * _e12050)) + (vec3<f32>(_e12561.x, _e12561.y, _e12563.x) * _e12052)) + (vec3<f32>(_e12563.y, _e12565.x, _e12565.y) * _e12054)) + (vec3<f32>(_e12567.x, _e12567.y, _e12569.x) * _e12058)) + (vec3<f32>(_e12569.y, _e12571.x, _e12571.y) * _e12059)) + (vec3<f32>(_e12573.x, _e12573.y, unpack2x16float(_e12547.y).x) * _e12063)) * _e12533);
                    let _e12636 = min((_e12045 + vec3<i32>(0i, 0i, 1i)), _e12064);
                    let _e12645 = (_e12015 + ((_e12636.x + (_e12041.x * (_e12636.y + (_e12041.y * _e12636.z)))) * 4i));
                    let _e12652 = ((((((vec3<f32>(_e12636) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12004) * _e11978) * 2f) - _e11978) - _e11977);
                    let _e12658 = (dot((_e12652 * inverseSqrt(max(dot(_e12652, _e12652), 0.0000000001f))), _e12019) + 1f);
                    let _e12665 = (_e12645 + 3i);
                    let _e12669 = global_6.member[_e12665][1u];
                    let _e12674 = (((_e12093 * _e12047.z) * ((0.25f * (_e12658 * _e12658)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12669).y > 0.5f)));
                    let _e12677 = global_6.member[_e12645];
                    let _e12681 = global_6.member[(_e12645 + 1i)];
                    let _e12685 = global_6.member[(_e12645 + 2i)];
                    let _e12688 = global_6.member[_e12665];
                    let _e12690 = unpack2x16float(_e12677.x);
                    let _e12692 = unpack2x16float(_e12677.y);
                    let _e12694 = unpack2x16float(_e12677.z);
                    let _e12696 = unpack2x16float(_e12677.w);
                    let _e12698 = unpack2x16float(_e12681.x);
                    let _e12700 = unpack2x16float(_e12681.y);
                    let _e12702 = unpack2x16float(_e12681.z);
                    let _e12704 = unpack2x16float(_e12681.w);
                    let _e12706 = unpack2x16float(_e12685.x);
                    let _e12708 = unpack2x16float(_e12685.y);
                    let _e12710 = unpack2x16float(_e12685.z);
                    let _e12712 = unpack2x16float(_e12685.w);
                    let _e12714 = unpack2x16float(_e12688.x);
                    let _e12770 = ((((((((((vec3<f32>(_e12690.x, _e12690.y, _e12692.x) * 0.282095f) + (vec3<f32>(_e12692.y, _e12694.x, _e12694.y) * _e12048)) + (vec3<f32>(_e12696.x, _e12696.y, _e12698.x) * _e12049)) + (vec3<f32>(_e12698.y, _e12700.x, _e12700.y) * _e12050)) + (vec3<f32>(_e12702.x, _e12702.y, _e12704.x) * _e12052)) + (vec3<f32>(_e12704.y, _e12706.x, _e12706.y) * _e12054)) + (vec3<f32>(_e12708.x, _e12708.y, _e12710.x) * _e12058)) + (vec3<f32>(_e12710.y, _e12712.x, _e12712.y) * _e12059)) + (vec3<f32>(_e12714.x, _e12714.y, unpack2x16float(_e12688.y).x) * _e12063)) * _e12674);
                    let _e12777 = min((_e12045 + vec3<i32>(1i, 0i, 1i)), _e12064);
                    let _e12786 = (_e12015 + ((_e12777.x + (_e12041.x * (_e12777.y + (_e12041.y * _e12777.z)))) * 4i));
                    let _e12793 = ((((((vec3<f32>(_e12777) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12004) * _e11978) * 2f) - _e11978) - _e11977);
                    let _e12799 = (dot((_e12793 * inverseSqrt(max(dot(_e12793, _e12793), 0.0000000001f))), _e12019) + 1f);
                    let _e12805 = (_e12786 + 3i);
                    let _e12809 = global_6.member[_e12805][1u];
                    let _e12814 = (((_e12235 * _e12047.z) * ((0.25f * (_e12799 * _e12799)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12809).y > 0.5f)));
                    let _e12817 = global_6.member[_e12786];
                    let _e12821 = global_6.member[(_e12786 + 1i)];
                    let _e12825 = global_6.member[(_e12786 + 2i)];
                    let _e12828 = global_6.member[_e12805];
                    let _e12830 = unpack2x16float(_e12817.x);
                    let _e12832 = unpack2x16float(_e12817.y);
                    let _e12834 = unpack2x16float(_e12817.z);
                    let _e12836 = unpack2x16float(_e12817.w);
                    let _e12838 = unpack2x16float(_e12821.x);
                    let _e12840 = unpack2x16float(_e12821.y);
                    let _e12842 = unpack2x16float(_e12821.z);
                    let _e12844 = unpack2x16float(_e12821.w);
                    let _e12846 = unpack2x16float(_e12825.x);
                    let _e12848 = unpack2x16float(_e12825.y);
                    let _e12850 = unpack2x16float(_e12825.z);
                    let _e12852 = unpack2x16float(_e12825.w);
                    let _e12854 = unpack2x16float(_e12828.x);
                    let _e12910 = ((((((((((vec3<f32>(_e12830.x, _e12830.y, _e12832.x) * 0.282095f) + (vec3<f32>(_e12832.y, _e12834.x, _e12834.y) * _e12048)) + (vec3<f32>(_e12836.x, _e12836.y, _e12838.x) * _e12049)) + (vec3<f32>(_e12838.y, _e12840.x, _e12840.y) * _e12050)) + (vec3<f32>(_e12842.x, _e12842.y, _e12844.x) * _e12052)) + (vec3<f32>(_e12844.y, _e12846.x, _e12846.y) * _e12054)) + (vec3<f32>(_e12848.x, _e12848.y, _e12850.x) * _e12058)) + (vec3<f32>(_e12850.y, _e12852.x, _e12852.y) * _e12059)) + (vec3<f32>(_e12854.x, _e12854.y, unpack2x16float(_e12828.y).x) * _e12063)) * _e12814);
                    let _e12917 = min((_e12045 + vec3<i32>(0i, 1i, 1i)), _e12064);
                    let _e12926 = (_e12015 + ((_e12917.x + (_e12041.x * (_e12917.y + (_e12041.y * _e12917.z)))) * 4i));
                    let _e12933 = ((((((vec3<f32>(_e12917) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12004) * _e11978) * 2f) - _e11978) - _e11977);
                    let _e12939 = (dot((_e12933 * inverseSqrt(max(dot(_e12933, _e12933), 0.0000000001f))), _e12019) + 1f);
                    let _e12945 = (_e12926 + 3i);
                    let _e12949 = global_6.member[_e12945][1u];
                    let _e12954 = (((_e12377 * _e12047.z) * ((0.25f * (_e12939 * _e12939)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12949).y > 0.5f)));
                    let _e12957 = global_6.member[_e12926];
                    let _e12961 = global_6.member[(_e12926 + 1i)];
                    let _e12965 = global_6.member[(_e12926 + 2i)];
                    let _e12968 = global_6.member[_e12945];
                    let _e12970 = unpack2x16float(_e12957.x);
                    let _e12972 = unpack2x16float(_e12957.y);
                    let _e12974 = unpack2x16float(_e12957.z);
                    let _e12976 = unpack2x16float(_e12957.w);
                    let _e12978 = unpack2x16float(_e12961.x);
                    let _e12980 = unpack2x16float(_e12961.y);
                    let _e12982 = unpack2x16float(_e12961.z);
                    let _e12984 = unpack2x16float(_e12961.w);
                    let _e12986 = unpack2x16float(_e12965.x);
                    let _e12988 = unpack2x16float(_e12965.y);
                    let _e12990 = unpack2x16float(_e12965.z);
                    let _e12992 = unpack2x16float(_e12965.w);
                    let _e12994 = unpack2x16float(_e12968.x);
                    let _e13050 = ((((((((((vec3<f32>(_e12970.x, _e12970.y, _e12972.x) * 0.282095f) + (vec3<f32>(_e12972.y, _e12974.x, _e12974.y) * _e12048)) + (vec3<f32>(_e12976.x, _e12976.y, _e12978.x) * _e12049)) + (vec3<f32>(_e12978.y, _e12980.x, _e12980.y) * _e12050)) + (vec3<f32>(_e12982.x, _e12982.y, _e12984.x) * _e12052)) + (vec3<f32>(_e12984.y, _e12986.x, _e12986.y) * _e12054)) + (vec3<f32>(_e12988.x, _e12988.y, _e12990.x) * _e12058)) + (vec3<f32>(_e12990.y, _e12992.x, _e12992.y) * _e12059)) + (vec3<f32>(_e12994.x, _e12994.y, unpack2x16float(_e12968.y).x) * _e12063)) * _e12954);
                    let _e13057 = min((_e12045 + vec3<i32>(1i, 1i, 1i)), _e12064);
                    let _e13066 = (_e12015 + ((_e13057.x + (_e12041.x * (_e13057.y + (_e12041.y * _e13057.z)))) * 4i));
                    let _e13073 = ((((((vec3<f32>(_e13057) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12004) * _e11978) * 2f) - _e11978) - _e11977);
                    let _e13079 = (dot((_e13073 * inverseSqrt(max(dot(_e13073, _e13073), 0.0000000001f))), _e12019) + 1f);
                    let _e13085 = (_e13066 + 3i);
                    let _e13089 = global_6.member[_e13085][1u];
                    let _e13094 = (((_e12518 * _e12047.z) * ((0.25f * (_e13079 * _e13079)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13089).y > 0.5f)));
                    let _e13097 = global_6.member[_e13066];
                    let _e13101 = global_6.member[(_e13066 + 1i)];
                    let _e13105 = global_6.member[(_e13066 + 2i)];
                    let _e13108 = global_6.member[_e13085];
                    let _e13110 = unpack2x16float(_e13097.x);
                    let _e13112 = unpack2x16float(_e13097.y);
                    let _e13114 = unpack2x16float(_e13097.z);
                    let _e13116 = unpack2x16float(_e13097.w);
                    let _e13118 = unpack2x16float(_e13101.x);
                    let _e13120 = unpack2x16float(_e13101.y);
                    let _e13122 = unpack2x16float(_e13101.z);
                    let _e13124 = unpack2x16float(_e13101.w);
                    let _e13126 = unpack2x16float(_e13105.x);
                    let _e13128 = unpack2x16float(_e13105.y);
                    let _e13130 = unpack2x16float(_e13105.z);
                    let _e13132 = unpack2x16float(_e13105.w);
                    let _e13134 = unpack2x16float(_e13108.x);
                    let _e13190 = ((((((((((vec3<f32>(_e13110.x, _e13110.y, _e13112.x) * 0.282095f) + (vec3<f32>(_e13112.y, _e13114.x, _e13114.y) * _e12048)) + (vec3<f32>(_e13116.x, _e13116.y, _e13118.x) * _e12049)) + (vec3<f32>(_e13118.y, _e13120.x, _e13120.y) * _e12050)) + (vec3<f32>(_e13122.x, _e13122.y, _e13124.x) * _e12052)) + (vec3<f32>(_e13124.y, _e13126.x, _e13126.y) * _e12054)) + (vec3<f32>(_e13128.x, _e13128.y, _e13130.x) * _e12058)) + (vec3<f32>(_e13130.y, _e13132.x, _e13132.y) * _e12059)) + (vec3<f32>(_e13134.x, _e13134.y, unpack2x16float(_e13108.y).x) * _e12063)) * _e13094);
                    let _e13195 = (((((((vec4<f32>(_e12205.x, _e12205.y, _e12205.z, _e12109) + vec4<f32>(_e12346.x, _e12346.y, _e12346.z, _e12250)) + vec4<f32>(_e12488.x, _e12488.y, _e12488.z, _e12392)) + vec4<f32>(_e12629.x, _e12629.y, _e12629.z, _e12533)) + vec4<f32>(_e12770.x, _e12770.y, _e12770.z, _e12674)) + vec4<f32>(_e12910.x, _e12910.y, _e12910.z, _e12814)) + vec4<f32>(_e13050.x, _e13050.y, _e13050.z, _e12954)) + vec4<f32>(_e13190.x, _e13190.y, _e13190.z, _e13094));
                    phi_47209_ = _e11940;
                    if (_e13195.w > 0.00001f) {
                        phi_47209_ = mix(_e11940, ((max(_e13195.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e13195.w)) * _e12009.z), vec3(_e11997));
                    }
                    let _e13207 = phi_47209_;
                    phi_47208_ = _e13207;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e13209 = phi_47208_;
                    phi_45735_ = _e13209;
                    phi_45734_ = (_e11942 + 1i);
                }
            }
            let _e13212 = local_130;
            phi_45884_ = (_e11929 + ((_e11835 * (_e13212 - _e11923)) * _e2744));
            let _e16124 = local_176;
            phi_45854_ = _e16124;
        }
        let _e13218 = phi_45884_;
        let _e13220 = phi_45854_;
        switch bitcast<i32>(0u) {
            default: {
                let _e13224 = global.member_35[0u];
                if (_e13224 < 0.5f) {
                    phi_45832_ = 1f;
                    phi_45813_ = vec3<f32>(0f, 0f, 0f);
                    phi_45804_ = 1f;
                    phi_45781_ = false;
                    break;
                }
                let _e13226 = i32(_e13224);
                let _e13229 = global.member_35[1u];
                let _e13230 = i32(_e13229);
                let _e13231 = (_e13226 * _e13230);
                let _e13234 = global.member_35[3u];
                let _e13237 = global_3;
                let _e13243 = global.member_35[2u];
                let _e13247 = f32((1i << bitcast<u32>(i32(_e13243))));
                let _e13249 = (vec2<f32>(vec2<i32>(_e13237.xy)) / vec2(_e13247));
                let _e13251 = vec2<i32>(floor(_e13249));
                let _e13253 = (_e13249 - vec2<f32>(_e13251));
                let _e13254 = length(_e1864);
                let _e13257 = fwidth(_e13254);
                phi_45747_ = 0f;
                phi_45744_ = vec3<f32>(0f, 0f, 0f);
                phi_45741_ = 0f;
                phi_45740_ = 0f;
                phi_45739_ = 0i;
                loop {
                    let _e13262 = phi_45747_;
                    let _e13264 = phi_45744_;
                    let _e13266 = phi_45741_;
                    let _e13268 = phi_45740_;
                    let _e13270 = phi_45739_;
                    local_131 = _e13268;
                    local_132 = _e13268;
                    local_133 = _e13266;
                    local_134 = _e13268;
                    local_135 = _e13268;
                    local_136 = _e13268;
                    local_137 = _e13264;
                    local_138 = _e13262;
                    local_139 = _e13268;
                    if (_e13270 < 4i) {
                        let _e13275 = vec2<i32>((_e13270 & 1i), (_e13270 >> bitcast<u32>(1i)));
                        let _e13280 = min((_e13251 + _e13275), vec2<i32>((_e13226 - 1i), (_e13230 - 1i)));
                        let _e13284 = ((_e13280.y * _e13226) + _e13280.x);
                        let _e13287 = global_5.member[_e13284];
                        if (abs((bitcast<f32>((_e13287 & 4294967040u)) - _e13254)) > (((0.01f * _e13254) + 0.01f) + ((1.5f * _e13257) * _e13247))) {
                            phi_47236_ = _e13262;
                            phi_47233_ = _e13264;
                            phi_47224_ = _e13266;
                            phi_47219_ = _e13268;
                            continue;
                        }
                        let _e13295 = mix((vec2<f32>(1f, 1f) - _e13253), _e13253, vec2<f32>(_e13275));
                        let _e13299 = max((_e13295.x * _e13295.y), 0.01f);
                        phi_47238_ = _e13262;
                        phi_47235_ = _e13264;
                        if ((i32((_e13234 + 0.5f)) & 2i) != 0i) {
                            let _e13311 = global_5.member[((2i * _e13231) + _e13284)];
                            let _e13336 = global_5.member[((3i * _e13231) + _e13284)];
                            phi_47238_ = (_e13262 + (_e13299 * bitcast<f32>(_e13336)));
                            phi_47235_ = (_e13264 + ((vec3<f32>(f32((_e13311 & 511u)), f32(((_e13311 >> bitcast<u32>(9i)) & 511u)), f32(((_e13311 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e13311 >> bitcast<u32>(27i))) - 24i)))) * _e13299));
                        }
                        let _e13341 = phi_47238_;
                        let _e13343 = phi_47235_;
                        phi_47236_ = _e13341;
                        phi_47233_ = _e13343;
                        phi_47224_ = (_e13266 + (_e13299 * f32((_e13287 & 255u))));
                        phi_47219_ = (_e13268 + _e13299);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13345 = phi_47236_;
                        let _e13347 = phi_47233_;
                        let _e13349 = phi_47224_;
                        let _e13351 = phi_47219_;
                        phi_45747_ = _e13345;
                        phi_45744_ = _e13347;
                        phi_45741_ = _e13349;
                        phi_45740_ = _e13351;
                        phi_45739_ = (_e13270 + 1i);
                    }
                }
                let _e13354 = local_131;
                if (_e13354 < 0.0001f) {
                    phi_45832_ = 1f;
                    phi_45813_ = vec3<f32>(0f, 0f, 0f);
                    phi_45804_ = 1f;
                    phi_45781_ = false;
                    break;
                }
                let _e13357 = local_132;
                let _e13360 = local_133;
                let _e13363 = local_134;
                let _e13365 = local_135;
                let _e13367 = local_136;
                let _e13370 = local_137;
                let _e13373 = local_138;
                let _e13375 = local_139;
                phi_45832_ = (_e13360 / (255f * _e13357));
                phi_45813_ = (_e13370 / vec3<f32>(_e13363, _e13365, _e13367));
                phi_45804_ = (_e13373 / _e13375);
                phi_45781_ = true;
                break;
            }
        }
        let _e13378 = phi_45832_;
        let _e13380 = phi_45813_;
        let _e13382 = phi_45804_;
        let _e13384 = phi_45781_;
        phi_45897_ = _e13218;
        if _e13384 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e13388 = global.member_35[3u];
                    let _e13390 = i32((_e13388 + 0.5f));
                    if ((_e13390 & 1i) != 0i) {
                        phi_45864_ = max(vec3(_e13378), (((((((_e11835 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e13378) + ((_e11835 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e13378) + ((_e11835 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e13378));
                    } else {
                        phi_45864_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e13407 = phi_45864_;
                    let _e13408 = (_e13220 * _e13407);
                    if ((_e13390 & 2i) == 0i) {
                        phi_45865_ = _e13408;
                        break;
                    }
                    let _e13415 = global.member_36[1u];
                    phi_45865_ = mix(_e13408, (_e13380 + (_e13408 * _e13382)), vec3(_e13415));
                    break;
                }
            }
            let _e13419 = phi_45865_;
            phi_45897_ = (_e13218 + ((_e11835 * (_e13419 - _e13220)) * _e2744));
        }
        let _e13425 = phi_45897_;
        let _e13428 = global.member_13[3u];
        phi_45896_ = _e13425;
        if (_e13428 > 0.5f) {
            let _e13431 = global.member_11;
            let _e13436 = global.member_11[3u];
            let _e13438 = global_3;
            let _e13439 = _e13438.xy;
            let _e13441 = global.member_12;
            let _e13446 = global.member_13;
            let _e13449 = clamp(floor((_e13439 * _e13441.xy)), vec2<f32>(0f, 0f), (_e13446.xy - vec2<f32>(1f, 1f)));
            let _e13454 = global.member_12[2u];
            let _e13458 = global.member_12[3u];
            let _e13463 = global.member_13[2u];
            let _e13468 = global.member_13[1u];
            let _e13474 = global.member_13[0u];
            let _e13478 = u32(((((clamp(floor(((log2(max((dot(_e13431.xyz, _e1863) + _e13436), 0.000001f)) * _e13454) + _e13458)), 0f, (_e13463 - 1f)) * _e13468) + _e13449.y) * _e13474) + _e13449.x));
            let _e13485 = global_25.member[(_e13478 >> bitcast<u32>(2i))][(_e13478 & 3u)];
            let _e13486 = (_e13485 & 65535u);
            phi_45898_ = _e13425;
            phi_45894_ = _e13486;
            loop {
                let _e13490 = phi_45898_;
                let _e13492 = phi_45894_;
                local_180 = _e13490;
                if (_e13492 < (_e13486 + (_e13485 >> bitcast<u32>(16i)))) {
                    let _e13495 = (_e13492 / 3u);
                    let _e13502 = global_26.member[(_e13495 >> bitcast<u32>(2i))][(_e13495 & 3u)];
                    let _e13508 = ((_e13502 >> bitcast<u32>(((_e13492 - (_e13495 * 3u)) * 10u))) & 1023u);
                    let _e13511 = global_22.member[_e13508];
                    let _e13513 = (_e13511.xyz - _e1863);
                    let _e13514 = dot(_e13513, _e13513);
                    let _e13516 = (_e13514 * _e13511.w);
                    let _e13519 = clamp((1f - (_e13516 * _e13516)), 0f, 1f);
                    let _e13522 = (_e13513 * inverseSqrt(max(_e13514, 0.00000001f)));
                    let _e13525 = global_23.member[_e13508];
                    let _e13528 = global_24.member[_e13508];
                    let _e13536 = clamp(((dot(-(_e13522), _e13528.xyz) * _e13525.w) + _e13528.w), 0f, 1f);
                    let _e13543 = (_e13525.xyz * ((((_e13519 * _e13519) * _e13536) * _e13536) / max(_e13514, 0.0001f)));
                    phi_46998_ = _e13543;
                    if _e1873 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e13547 = global.member_21[2u];
                                let _e13548 = u32(_e13547);
                                if (_e13508 < _e13548) {
                                    let _e13552 = global.member_26[_e13508];
                                    let _e13555 = global.member_15[_e13508];
                                    let _e13564 = (_e13552.z * max((_e13555 * vec4<f32>(_e1863.x, _e1863.y, _e1863.z, 1f)).w, 0f));
                                    let _e13567 = global.member_25[0u];
                                    let _e13573 = global.member_25[1u];
                                    let _e13576 = ((_e1863 + (_e1870 * (_e13564 * _e13567))) + (_e13522 * (_e13564 * _e13573)));
                                    let _e13581 = (_e13555 * vec4<f32>(_e13576.x, _e13576.y, _e13576.z, 1f));
                                    if (_e13581.w <= 0f) {
                                        phi_46935_ = 1f;
                                        break;
                                    }
                                    let _e13586 = (_e13581.xyz / vec3(_e13581.w));
                                    let _e13588 = (_e13586.x < 0f);
                                    phi_16932_ = _e13588;
                                    if !(_e13588) {
                                        phi_16932_ = (_e13586.x > 1f);
                                    }
                                    let _e13592 = phi_16932_;
                                    phi_16939_ = _e13592;
                                    if !(_e13592) {
                                        phi_16939_ = (_e13586.y < 0f);
                                    }
                                    let _e13597 = phi_16939_;
                                    phi_16946_ = _e13597;
                                    if !(_e13597) {
                                        phi_16946_ = (_e13586.y > 1f);
                                    }
                                    let _e13602 = phi_16946_;
                                    phi_16953_ = _e13602;
                                    if !(_e13602) {
                                        phi_16953_ = (_e13586.z > 1f);
                                    }
                                    let _e13607 = phi_16953_;
                                    if _e13607 {
                                        phi_46935_ = 1f;
                                        break;
                                    }
                                    let _e13610 = _e13552.xy;
                                    let _e13612 = global.member_23;
                                    let _e13613 = _e13612.zw;
                                    let _e13616 = global.member_25[3u];
                                    let _e13618 = (_e13610 + (_e13586.xy * _e13613));
                                    let _e13620 = global.member_22;
                                    let _e13621 = _e13620.xy;
                                    let _e13622 = (_e13621 * 0.5f);
                                    let _e13623 = (_e13610 + _e13622);
                                    let _e13625 = ((_e13610 + _e13613) - _e13622);
                                    let _e13630 = vec4<f32>(_e13623.x, _e13623.y, _e13625.x, _e13625.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e13634 = global.member_25[2u];
                                            let _e13635 = i32(_e13634);
                                            if (_e13635 > 0i) {
                                                let _e13640 = global.member_10[3u];
                                                let _e13648 = (fract((52.982918f * fract(dot((_e13439 + vec2((5.588238f * _e13640))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_46934_ = vec2<f32>(cos(_e13648), sin(_e13648));
                                                phi_46932_ = 0f;
                                                phi_46931_ = 0f;
                                                phi_46930_ = 0i;
                                                loop {
                                                    let _e13655 = phi_46934_;
                                                    let _e13657 = phi_46932_;
                                                    let _e13659 = phi_46931_;
                                                    let _e13661 = phi_46930_;
                                                    local_140 = _e13659;
                                                    local_141 = _e13657;
                                                    if (_e13661 < _e13635) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e13665 = ((f32(_e13661) + 0.5f) * (1f / f32(_e13635)));
                                                        let _e13669 = (1f - (0.5f * _e13665));
                                                        let _e13674 = clamp((_e13618 + ((_e13655 * sqrt(_e13665)) * (_e13621 * _e13616))), _e13630.xy, _e13630.zw);
                                                        let _e13679 = textureSampleCompare(global_2, global_1, vec3<f32>(_e13674.x, _e13674.y, _e13586.z).xy, _e13586.z);
                                                        phi_46934_ = vec2<f32>(((_e13655.x * -0.7373688f) - (_e13655.y * 0.6754903f)), ((_e13655.x * 0.6754903f) + (_e13655.y * -0.7373688f)));
                                                        phi_46932_ = (_e13657 + _e13669);
                                                        phi_46931_ = (_e13659 + (_e13669 * _e13679));
                                                        phi_46930_ = (_e13661 + 1i);
                                                    }
                                                }
                                                let _e13694 = local_140;
                                                let _e13696 = local_141;
                                                phi_46933_ = (_e13694 / _e13696);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e13701 = global.member_22[2u];
                                                    let _e13702 = i32(_e13701);
                                                    if (_e13702 <= 0i) {
                                                        let _e13706 = clamp(_e13618, _e13630.xy, _e13630.zw);
                                                        let _e13711 = textureSampleCompare(global_2, global_1, vec3<f32>(_e13706.x, _e13706.y, _e13586.z).xy, _e13586.z);
                                                        phi_46929_ = _e13711;
                                                        break;
                                                    }
                                                    let _e13713 = ((_e13618 / _e13621) + vec2<f32>(0.5f, 0.5f));
                                                    let _e13714 = floor(_e13713);
                                                    let _e13715 = (_e13713 - _e13714);
                                                    let _e13717 = (_e13702 == 1i);
                                                    if _e13717 {
                                                        let _e13738 = (_e13715 * 2f);
                                                        local_39[0i] = (vec2<f32>(3f, 3f) - _e13738);
                                                        local_39[1i] = (vec2<f32>(1f, 1f) + _e13738);
                                                        let _e13744 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(2f, 2f) - _e13715) / _e13744) - vec2<f32>(1f, 1f));
                                                        let _e13748 = local_39[1i];
                                                        local_40[1i] = ((_e13715 / _e13748) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e13718 = (_e13715 * 3f);
                                                        local_39[0i] = (vec2<f32>(4f, 4f) - _e13718);
                                                        local_39[1i] = vec2<f32>(7f, 7f);
                                                        local_39[2i] = (vec2<f32>(1f, 1f) + _e13718);
                                                        let _e13726 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(3f, 3f) - (_e13715 * 2f)) / _e13726) - vec2<f32>(2f, 2f));
                                                        let _e13731 = local_39[1i];
                                                        local_40[1i] = ((vec2<f32>(3f, 3f) + _e13715) / _e13731);
                                                        let _e13734 = local_39[2i];
                                                        local_40[2i] = ((_e13715 / _e13734) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e13753 = select(3i, 2i, _e13717);
                                                    phi_46922_ = 0f;
                                                    phi_46919_ = 0i;
                                                    loop {
                                                        let _e13755 = phi_46922_;
                                                        let _e13757 = phi_46919_;
                                                        local_142 = _e13755;
                                                        if (_e13757 < _e13753) {
                                                            phi_46928_ = _e13755;
                                                            phi_46925_ = 0i;
                                                            loop {
                                                                let _e13760 = phi_46928_;
                                                                let _e13762 = phi_46925_;
                                                                local_178 = _e13760;
                                                                if (_e13762 < _e13753) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e13766 = local_40[_e13762][0u];
                                                                    let _e13769 = local_40[_e13757][1u];
                                                                    let _e13775 = clamp((_e13621 * ((_e13714 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e13766, _e13769))), _e13630.xy, _e13630.zw);
                                                                    let _e13778 = local_39[_e13762][0u];
                                                                    let _e13781 = local_39[_e13757][1u];
                                                                    let _e13787 = textureSampleCompare(global_2, global_1, vec3<f32>(_e13775.x, _e13775.y, _e13586.z).xy, _e13586.z);
                                                                    phi_46928_ = (_e13760 + ((_e13778 * _e13781) * _e13787));
                                                                    phi_46925_ = (_e13762 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e16168 = local_178;
                                                            phi_46922_ = _e16168;
                                                            phi_46919_ = (_e13757 + 1i);
                                                        }
                                                    }
                                                    let _e13793 = local_142;
                                                    phi_46929_ = (_e13793 * select(0.0069444445f, 0.0625f, _e13717));
                                                    break;
                                                }
                                            }
                                            let _e13796 = phi_46929_;
                                            phi_46933_ = _e13796;
                                            break;
                                        }
                                    }
                                    let _e13798 = phi_46933_;
                                    phi_46935_ = _e13798;
                                    break;
                                }
                                let _e13799 = (_e13508 - _e13548);
                                let _e13802 = global.member_21[3u];
                                if (_e13799 >= u32(_e13802)) {
                                    phi_46935_ = 1f;
                                    break;
                                }
                                let _e13807 = global.member_27[_e13799];
                                let _e13810 = global.member_28[_e13799];
                                let _e13812 = _e13807.xyz;
                                let _e13815 = (_e13807.w * length((_e1863 - _e13812)));
                                let _e13818 = global.member_25[0u];
                                let _e13824 = global.member_25[1u];
                                let _e13828 = (((_e1863 + (_e1870 * (_e13815 * _e13818))) + (_e13522 * (_e13815 * _e13824))) - _e13812);
                                let _e13829 = abs(_e13828);
                                let _e13832 = (_e13829.x >= _e13829.y);
                                phi_17025_ = _e13832;
                                if _e13832 {
                                    phi_17025_ = (_e13829.x >= _e13829.z);
                                }
                                let _e13836 = phi_17025_;
                                if _e13836 {
                                    phi_46901_ = select(1i, 0i, (_e13828.x > 0f));
                                    phi_46899_ = _e13829.x;
                                } else {
                                    let _e13838 = (_e13829.y >= _e13829.z);
                                    if _e13838 {
                                        phi_46902_ = select(3i, 2i, (_e13828.y > 0f));
                                    } else {
                                        phi_46902_ = select(5i, 4i, (_e13828.z > 0f));
                                    }
                                    let _e13846 = phi_46902_;
                                    phi_46901_ = _e13846;
                                    phi_46899_ = select(_e13829.z, _e13829.y, _e13838);
                                }
                                let _e13852 = phi_46901_;
                                let _e13854 = phi_46899_;
                                if (_e13854 <= 0f) {
                                    phi_46935_ = 1f;
                                    break;
                                }
                                local_41 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e13857 = local_41[_e13852];
                                local_42 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e13860 = local_42[_e13852];
                                let _e13865 = global.member_24[2u];
                                let _e13868 = (vec2<f32>(dot(_e13828, _e13857), dot(_e13828, _e13860)) / vec2((_e13854 * _e13865)));
                                let _e13872 = (_e13810.z + (_e13810.w / _e13854));
                                if (_e13872 > 1f) {
                                    phi_46935_ = 1f;
                                    break;
                                }
                                let _e13887 = global.member_24;
                                let _e13888 = _e13887.xy;
                                let _e13890 = (_e13810.xy + (vec2<f32>(f32((_e13852 - (i32(floor((f32(_e13852) / f32(3i)))) * 3i))), f32((_e13852 / 3i))) * _e13888));
                                let _e13900 = global.member_25[3u];
                                let _e13902 = (_e13890 + (vec2<f32>((0.5f + (0.5f * _e13868.x)), (0.5f - (0.5f * _e13868.y))) * _e13888));
                                let _e13904 = global.member_22;
                                let _e13905 = _e13904.xy;
                                let _e13906 = (_e13905 * 0.5f);
                                let _e13907 = (_e13890 + _e13906);
                                let _e13909 = ((_e13890 + _e13888) - _e13906);
                                let _e13914 = vec4<f32>(_e13907.x, _e13907.y, _e13909.x, _e13909.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e13918 = global.member_25[2u];
                                        let _e13919 = i32(_e13918);
                                        if (_e13919 > 0i) {
                                            let _e13924 = global.member_10[3u];
                                            let _e13932 = (fract((52.982918f * fract(dot((_e13439 + vec2((5.588238f * _e13924))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_46918_ = vec2<f32>(cos(_e13932), sin(_e13932));
                                            phi_46916_ = 0f;
                                            phi_46915_ = 0f;
                                            phi_46914_ = 0i;
                                            loop {
                                                let _e13939 = phi_46918_;
                                                let _e13941 = phi_46916_;
                                                let _e13943 = phi_46915_;
                                                let _e13945 = phi_46914_;
                                                local_143 = _e13943;
                                                local_144 = _e13941;
                                                if (_e13945 < _e13919) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e13949 = ((f32(_e13945) + 0.5f) * (1f / f32(_e13919)));
                                                    let _e13953 = (1f - (0.5f * _e13949));
                                                    let _e13958 = clamp((_e13902 + ((_e13939 * sqrt(_e13949)) * (_e13905 * _e13900))), _e13914.xy, _e13914.zw);
                                                    let _e13963 = textureSampleCompare(global_2, global_1, vec3<f32>(_e13958.x, _e13958.y, _e13872).xy, _e13872);
                                                    phi_46918_ = vec2<f32>(((_e13939.x * -0.7373688f) - (_e13939.y * 0.6754903f)), ((_e13939.x * 0.6754903f) + (_e13939.y * -0.7373688f)));
                                                    phi_46916_ = (_e13941 + _e13953);
                                                    phi_46915_ = (_e13943 + (_e13953 * _e13963));
                                                    phi_46914_ = (_e13945 + 1i);
                                                }
                                            }
                                            let _e13978 = local_143;
                                            let _e13980 = local_144;
                                            phi_46917_ = (_e13978 / _e13980);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e13985 = global.member_22[2u];
                                                let _e13986 = i32(_e13985);
                                                if (_e13986 <= 0i) {
                                                    let _e13990 = clamp(_e13902, _e13914.xy, _e13914.zw);
                                                    let _e13995 = textureSampleCompare(global_2, global_1, vec3<f32>(_e13990.x, _e13990.y, _e13872).xy, _e13872);
                                                    phi_46913_ = _e13995;
                                                    break;
                                                }
                                                let _e13997 = ((_e13902 / _e13905) + vec2<f32>(0.5f, 0.5f));
                                                let _e13998 = floor(_e13997);
                                                let _e13999 = (_e13997 - _e13998);
                                                let _e14001 = (_e13986 == 1i);
                                                if _e14001 {
                                                    let _e14022 = (_e13999 * 2f);
                                                    local_37[0i] = (vec2<f32>(3f, 3f) - _e14022);
                                                    local_37[1i] = (vec2<f32>(1f, 1f) + _e14022);
                                                    let _e14028 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(2f, 2f) - _e13999) / _e14028) - vec2<f32>(1f, 1f));
                                                    let _e14032 = local_37[1i];
                                                    local_38[1i] = ((_e13999 / _e14032) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e14002 = (_e13999 * 3f);
                                                    local_37[0i] = (vec2<f32>(4f, 4f) - _e14002);
                                                    local_37[1i] = vec2<f32>(7f, 7f);
                                                    local_37[2i] = (vec2<f32>(1f, 1f) + _e14002);
                                                    let _e14010 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(3f, 3f) - (_e13999 * 2f)) / _e14010) - vec2<f32>(2f, 2f));
                                                    let _e14015 = local_37[1i];
                                                    local_38[1i] = ((vec2<f32>(3f, 3f) + _e13999) / _e14015);
                                                    let _e14018 = local_37[2i];
                                                    local_38[2i] = ((_e13999 / _e14018) + vec2<f32>(2f, 2f));
                                                }
                                                let _e14037 = select(3i, 2i, _e14001);
                                                phi_46906_ = 0f;
                                                phi_46903_ = 0i;
                                                loop {
                                                    let _e14039 = phi_46906_;
                                                    let _e14041 = phi_46903_;
                                                    local_145 = _e14039;
                                                    if (_e14041 < _e14037) {
                                                        phi_46912_ = _e14039;
                                                        phi_46909_ = 0i;
                                                        loop {
                                                            let _e14044 = phi_46912_;
                                                            let _e14046 = phi_46909_;
                                                            local_179 = _e14044;
                                                            if (_e14046 < _e14037) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e14050 = local_38[_e14046][0u];
                                                                let _e14053 = local_38[_e14041][1u];
                                                                let _e14059 = clamp((_e13905 * ((_e13998 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e14050, _e14053))), _e13914.xy, _e13914.zw);
                                                                let _e14062 = local_37[_e14046][0u];
                                                                let _e14065 = local_37[_e14041][1u];
                                                                let _e14071 = textureSampleCompare(global_2, global_1, vec3<f32>(_e14059.x, _e14059.y, _e13872).xy, _e13872);
                                                                phi_46912_ = (_e14044 + ((_e14062 * _e14065) * _e14071));
                                                                phi_46909_ = (_e14046 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e16187 = local_179;
                                                        phi_46906_ = _e16187;
                                                        phi_46903_ = (_e14041 + 1i);
                                                    }
                                                }
                                                let _e14077 = local_145;
                                                phi_46913_ = (_e14077 * select(0.0069444445f, 0.0625f, _e14001));
                                                break;
                                            }
                                        }
                                        let _e14080 = phi_46913_;
                                        phi_46917_ = _e14080;
                                        break;
                                    }
                                }
                                let _e14082 = phi_46917_;
                                phi_46935_ = _e14082;
                                break;
                            }
                        }
                        let _e14084 = phi_46935_;
                        phi_46998_ = (_e13543 * _e14084);
                    }
                    let _e14087 = phi_46998_;
                    let _e14088 = dot(_e1855, _e13522);
                    local_177 = (_e13490 + (((_e11835 * max(_e14088, 0f)) * _e14087) + (_e14087 * ((pow(max(dot(_e1855, normalize((_e13522 + _e1865))), 0f), _e11843) * _e11847) * step(0f, _e14088)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e16154 = local_177;
                    phi_45898_ = _e16154;
                    phi_45894_ = (_e13492 + bitcast<u32>(1i));
                }
            }
            let _e16198 = local_180;
            phi_45896_ = _e16198;
        }
        let _e14106 = phi_45896_;
        phi_46541_ = vec3<f32>(0f, 0f, 0f);
        phi_45900_ = _e11835;
        phi_45895_ = _e14106;
    } else {
        if _e490 {
            phi_44062_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e640.x > 0f) {
                let _e2751 = textureSampleGrad(global_33, global_12, _e638, _e636.xy, _e636.zw);
                phi_44062_ = (_e2751 * _e640.x);
            }
            let _e2754 = phi_44062_;
            phi_44076_ = _e2754;
            if (_e640.y > 0f) {
                let _e2759 = textureSampleGrad(global_33, global_12, _e634, _e632.xy, _e632.zw);
                phi_44076_ = (_e2754 + (_e2759 * _e640.y));
            }
            let _e2763 = phi_44076_;
            phi_44077_ = _e2763;
            if (_e640.z > 0f) {
                let _e2768 = textureSampleGrad(global_33, global_12, _e630, _e628.xy, _e628.zw);
                phi_44077_ = (_e2763 + (_e2768 * _e640.z));
            }
            let _e2772 = phi_44077_;
            phi_44078_ = _e2772;
        } else {
            let _e2746 = textureSample(global_33, global_12, _e486);
            phi_44078_ = _e2746;
        }
        let _e2774 = phi_44078_;
        let _e2777 = global_15.member_4[0u];
        let _e2780 = clamp((_e2777 * _e2774.z), 0f, 1f);
        let _e2783 = global_15.member_4[1u];
        let _e2786 = clamp((_e2783 * _e2774.y), 0.045f, 1f);
        phi_44269_ = _e2786;
        phi_44268_ = _e2780;
        if (_e1081 > 0f) {
            phi_44269_ = mix(_e2786, max(_e1079.x, 0.045f), _e1081);
            phi_44268_ = mix(_e2780, _e1079.y, _e1081);
        }
        let _e2794 = phi_44269_;
        let _e2796 = phi_44268_;
        switch bitcast<i32>(0u) {
            default: {
                if ((_e1832 + _e1830) <= 0f) {
                    phi_44572_ = _e2794;
                    phi_44571_ = _e2796;
                    phi_44570_ = _e2650;
                    break;
                }
                let _e2805 = mix(1f, 0.2f, ((1f - _e2796) * clamp(((_e2794 - 0.5f) * 2.5f), 0f, 1f)));
                let _e2810 = (_e2794 * mix(1f, _e2805, (0.5f * _e1832)));
                phi_44572_ = clamp(mix(mix(_e2810, min(_e2810, 0.3f), (_e1832 * 0.6f)), 0.75f, _e1830), 0.045f, 1f);
                phi_44571_ = mix(_e2796, 0f, _e1830);
                phi_44570_ = (((_e2650 * mix(1f, _e2805, _e1832)) * 1f) * mix(1f, 0.85f, _e1832));
                break;
            }
        }
        let _e2821 = phi_44572_;
        let _e2823 = phi_44571_;
        let _e2825 = phi_44570_;
        if (_e1439 > 0.5f) {
            let _e8280 = ((_e472 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e8281 = length(_e8280);
            let _e8284 = global_27.member_4[3u];
            let _e8287 = global_27.member_5[3u];
            let _e8288 = (_e8281 > 1f);
            if _e8288 {
                phi_45390_ = (_e8280 / vec2(_e8281));
            } else {
                phi_45390_ = _e8280;
            }
            let _e8292 = phi_45390_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e8296 = asin(min(length(_e8292), 1f));
                    let _e8298 = asin(clamp(_e8284, 0.05f, 0.95f));
                    let _e8300 = min((_e8296 / _e8298), 1f);
                    let _e8302 = (1f - (_e8300 * _e8300));
                    let _e8308 = atan2(_e8292.y, (_e8292.x + 0.000000001f));
                    let _e8309 = sin(_e8296);
                    let _e8310 = cos(_e8308);
                    let _e8312 = sin(_e8308);
                    let _e8314 = cos(_e8296);
                    let _e8315 = vec3<f32>((_e8309 * _e8310), (_e8309 * _e8312), _e8314);
                    let _e8316 = (1f + ((0.08f * _e8302) * _e8302));
                    let _e8317 = (_e8315 * _e8316);
                    local_122 = _e8317;
                    local_123 = _e8317;
                    local_124 = _e8317;
                    local_125 = _e8317;
                    if (_e8296 >= _e8298) {
                        phi_45391_ = _e8315;
                        break;
                    }
                    phi_45391_ = normalize((_e8315 + ((vec3<f32>((_e8314 * _e8310), (_e8314 * _e8312), -(_e8309)) * (((0.32f * _e8300) * _e8302) / _e8298)) / vec3(_e8316))));
                    break;
                }
            }
            let _e8332 = phi_45391_;
            phi_45392_ = _e8332;
            if _e8288 {
                phi_45392_ = vec3<f32>(_e8332.x, _e8332.y, -(_e8332.z));
            }
            let _e8339 = phi_45392_;
            let _e8340 = global_16;
            let _e8341 = _e8340.xyz;
            if (dot(_e8341, _e8341) < 0.000000000001f) {
                let _e8370 = normalize((cross(_e1870, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_45397_ = _e1870;
                phi_45396_ = _e8370;
                phi_45395_ = cross(_e8370, _e1870);
            } else {
                let _e8344 = normalize(_e8341);
                let _e8347 = (_e1870 - (_e8344 * _e8339.x));
                let _e8348 = length(_e8347);
                let _e8349 = _e8339.yz;
                let _e8353 = (_e8349 / vec2(max(length(_e8349), 0.000001f)));
                if (_e8348 > 0.000001f) {
                    phi_45393_ = (_e8347 / vec3(_e8348));
                } else {
                    phi_45393_ = _e1870;
                }
                let _e8358 = phi_45393_;
                let _e8359 = cross(_e8344, _e8358);
                phi_45397_ = ((_e8358 * _e8353.y) + (_e8359 * _e8353.x));
                phi_45396_ = ((_e8358 * _e8353.x) - (_e8359 * _e8353.y));
                phi_45395_ = _e8344;
            }
            let _e8373 = phi_45397_;
            let _e8375 = phi_45396_;
            let _e8377 = phi_45395_;
            let _e8384 = global_27.member_6[2u];
            let _e8385 = (1.08f - _e8384);
            let _e8386 = (_e8281 < 1f);
            phi_18197_ = _e8386;
            if _e8386 {
                let _e8388 = local_122;
                phi_18197_ = (_e8388.z > _e8385);
            }
            let _e8392 = phi_18197_;
            if _e8392 {
                let _e8769 = refract(-(vec3<f32>(dot(_e1865, _e8377), dot(_e1865, _e8375), dot(_e1865, _e8373))), _e8339, 0.74850297f);
                phi_45401_ = _e8280;
                if (_e8769.z < -0.001f) {
                    let _e8773 = local_123;
                    let _e8779 = local_125;
                    phi_45401_ = (_e8773.xy + (_e8769.xy * ((_e8385 - _e8779.z) / _e8769.z)));
                }
                let _e8786 = phi_45401_;
                let _e8789 = length(_e8786);
                let _e8790 = smoothstep((_e8284 - 0.035f), (_e8284 + 0.015f), _e8789);
                let _e8792 = global_27.member_4;
                let _e8793 = _e8792.xyz;
                let _e8794 = (_e8789 / _e8284);
                let _e8798 = atan2(_e8786.y, (_e8786.x + 0.000000001f));
                let _e8801 = vec2<f32>(cos(_e8798), sin(_e8798));
                let _e8802 = (_e8801 * 26f);
                let _e8806 = vec3<f32>(_e8802.x, _e8802.y, (_e8794 * 2.2f));
                let _e8807 = floor(_e8806);
                let _e8808 = (_e8806 - _e8807);
                let _e8812 = ((_e8808 * _e8808) * (vec3<f32>(3f, 3f, 3f) - (_e8808 * 2f)));
                let _e8814 = bitcast<vec3<u32>>(vec3<i32>(_e8807));
                let _e8823 = ((((_e8814.x * 1597334677u) ^ (_e8814.y * 3812015801u)) ^ (_e8814.z * 2798796415u)) * 1597334677u);
                let _e8832 = bitcast<vec3<u32>>(vec3<i32>((_e8807 + vec3<f32>(1f, 0f, 0f))));
                let _e8841 = ((((_e8832.x * 1597334677u) ^ (_e8832.y * 3812015801u)) ^ (_e8832.z * 2798796415u)) * 1597334677u);
                let _e8852 = bitcast<vec3<u32>>(vec3<i32>((_e8807 + vec3<f32>(0f, 1f, 0f))));
                let _e8861 = ((((_e8852.x * 1597334677u) ^ (_e8852.y * 3812015801u)) ^ (_e8852.z * 2798796415u)) * 1597334677u);
                let _e8870 = bitcast<vec3<u32>>(vec3<i32>((_e8807 + vec3<f32>(1f, 1f, 0f))));
                let _e8879 = ((((_e8870.x * 1597334677u) ^ (_e8870.y * 3812015801u)) ^ (_e8870.z * 2798796415u)) * 1597334677u);
                let _e8891 = bitcast<vec3<u32>>(vec3<i32>((_e8807 + vec3<f32>(0f, 0f, 1f))));
                let _e8900 = ((((_e8891.x * 1597334677u) ^ (_e8891.y * 3812015801u)) ^ (_e8891.z * 2798796415u)) * 1597334677u);
                let _e8909 = bitcast<vec3<u32>>(vec3<i32>((_e8807 + vec3<f32>(1f, 0f, 1f))));
                let _e8918 = ((((_e8909.x * 1597334677u) ^ (_e8909.y * 3812015801u)) ^ (_e8909.z * 2798796415u)) * 1597334677u);
                let _e8928 = bitcast<vec3<u32>>(vec3<i32>((_e8807 + vec3<f32>(0f, 1f, 1f))));
                let _e8937 = ((((_e8928.x * 1597334677u) ^ (_e8928.y * 3812015801u)) ^ (_e8928.z * 2798796415u)) * 1597334677u);
                let _e8946 = bitcast<vec3<u32>>(vec3<i32>((_e8807 + vec3<f32>(1f, 1f, 1f))));
                let _e8955 = ((((_e8946.x * 1597334677u) ^ (_e8946.y * 3812015801u)) ^ (_e8946.z * 2798796415u)) * 1597334677u);
                let _e8967 = (_e8801 * 61f);
                let _e8972 = vec3<f32>(_e8967.x, _e8967.y, ((_e8794 * 4f) + 7f));
                let _e8973 = floor(_e8972);
                let _e8974 = (_e8972 - _e8973);
                let _e8978 = ((_e8974 * _e8974) * (vec3<f32>(3f, 3f, 3f) - (_e8974 * 2f)));
                let _e8980 = bitcast<vec3<u32>>(vec3<i32>(_e8973));
                let _e8989 = ((((_e8980.x * 1597334677u) ^ (_e8980.y * 3812015801u)) ^ (_e8980.z * 2798796415u)) * 1597334677u);
                let _e8998 = bitcast<vec3<u32>>(vec3<i32>((_e8973 + vec3<f32>(1f, 0f, 0f))));
                let _e9007 = ((((_e8998.x * 1597334677u) ^ (_e8998.y * 3812015801u)) ^ (_e8998.z * 2798796415u)) * 1597334677u);
                let _e9018 = bitcast<vec3<u32>>(vec3<i32>((_e8973 + vec3<f32>(0f, 1f, 0f))));
                let _e9027 = ((((_e9018.x * 1597334677u) ^ (_e9018.y * 3812015801u)) ^ (_e9018.z * 2798796415u)) * 1597334677u);
                let _e9036 = bitcast<vec3<u32>>(vec3<i32>((_e8973 + vec3<f32>(1f, 1f, 0f))));
                let _e9045 = ((((_e9036.x * 1597334677u) ^ (_e9036.y * 3812015801u)) ^ (_e9036.z * 2798796415u)) * 1597334677u);
                let _e9057 = bitcast<vec3<u32>>(vec3<i32>((_e8973 + vec3<f32>(0f, 0f, 1f))));
                let _e9066 = ((((_e9057.x * 1597334677u) ^ (_e9057.y * 3812015801u)) ^ (_e9057.z * 2798796415u)) * 1597334677u);
                let _e9075 = bitcast<vec3<u32>>(vec3<i32>((_e8973 + vec3<f32>(1f, 0f, 1f))));
                let _e9084 = ((((_e9075.x * 1597334677u) ^ (_e9075.y * 3812015801u)) ^ (_e9075.z * 2798796415u)) * 1597334677u);
                let _e9094 = bitcast<vec3<u32>>(vec3<i32>((_e8973 + vec3<f32>(0f, 1f, 1f))));
                let _e9103 = ((((_e9094.x * 1597334677u) ^ (_e9094.y * 3812015801u)) ^ (_e9094.z * 2798796415u)) * 1597334677u);
                let _e9112 = bitcast<vec3<u32>>(vec3<i32>((_e8973 + vec3<f32>(1f, 1f, 1f))));
                let _e9121 = ((((_e9112.x * 1597334677u) ^ (_e9112.y * 3812015801u)) ^ (_e9112.z * 2798796415u)) * 1597334677u);
                let _e9134 = (_e8801 * 9f);
                let _e9139 = vec3<f32>(_e9134.x, _e9134.y, ((_e8794 * 7f) + 3f));
                let _e9140 = floor(_e9139);
                let _e9141 = (_e9139 - _e9140);
                let _e9145 = ((_e9141 * _e9141) * (vec3<f32>(3f, 3f, 3f) - (_e9141 * 2f)));
                let _e9147 = bitcast<vec3<u32>>(vec3<i32>(_e9140));
                let _e9156 = ((((_e9147.x * 1597334677u) ^ (_e9147.y * 3812015801u)) ^ (_e9147.z * 2798796415u)) * 1597334677u);
                let _e9165 = bitcast<vec3<u32>>(vec3<i32>((_e9140 + vec3<f32>(1f, 0f, 0f))));
                let _e9174 = ((((_e9165.x * 1597334677u) ^ (_e9165.y * 3812015801u)) ^ (_e9165.z * 2798796415u)) * 1597334677u);
                let _e9185 = bitcast<vec3<u32>>(vec3<i32>((_e9140 + vec3<f32>(0f, 1f, 0f))));
                let _e9194 = ((((_e9185.x * 1597334677u) ^ (_e9185.y * 3812015801u)) ^ (_e9185.z * 2798796415u)) * 1597334677u);
                let _e9203 = bitcast<vec3<u32>>(vec3<i32>((_e9140 + vec3<f32>(1f, 1f, 0f))));
                let _e9212 = ((((_e9203.x * 1597334677u) ^ (_e9203.y * 3812015801u)) ^ (_e9203.z * 2798796415u)) * 1597334677u);
                let _e9224 = bitcast<vec3<u32>>(vec3<i32>((_e9140 + vec3<f32>(0f, 0f, 1f))));
                let _e9233 = ((((_e9224.x * 1597334677u) ^ (_e9224.y * 3812015801u)) ^ (_e9224.z * 2798796415u)) * 1597334677u);
                let _e9242 = bitcast<vec3<u32>>(vec3<i32>((_e9140 + vec3<f32>(1f, 0f, 1f))));
                let _e9251 = ((((_e9242.x * 1597334677u) ^ (_e9242.y * 3812015801u)) ^ (_e9242.z * 2798796415u)) * 1597334677u);
                let _e9261 = bitcast<vec3<u32>>(vec3<i32>((_e9140 + vec3<f32>(0f, 1f, 1f))));
                let _e9270 = ((((_e9261.x * 1597334677u) ^ (_e9261.y * 3812015801u)) ^ (_e9261.z * 2798796415u)) * 1597334677u);
                let _e9279 = bitcast<vec3<u32>>(vec3<i32>((_e9140 + vec3<f32>(1f, 1f, 1f))));
                let _e9288 = ((((_e9279.x * 1597334677u) ^ (_e9279.y * 3812015801u)) ^ (_e9279.z * 2798796415u)) * 1597334677u);
                let _e9318 = global_27.member_6[0u];
                let _e9330 = global_27.member_5;
                let _e9338 = (_e8280 / vec2(max(_e8281, 0.0001f)));
                let _e9339 = (_e9338 * 6f);
                let _e9344 = vec3<f32>(_e9339.x, _e9339.y, ((_e8281 * 2.2f) + 1.7f));
                let _e9345 = floor(_e9344);
                let _e9346 = (_e9344 - _e9345);
                let _e9350 = ((_e9346 * _e9346) * (vec3<f32>(3f, 3f, 3f) - (_e9346 * 2f)));
                let _e9352 = bitcast<vec3<u32>>(vec3<i32>(_e9345));
                let _e9361 = ((((_e9352.x * 1597334677u) ^ (_e9352.y * 3812015801u)) ^ (_e9352.z * 2798796415u)) * 1597334677u);
                let _e9370 = bitcast<vec3<u32>>(vec3<i32>((_e9345 + vec3<f32>(1f, 0f, 0f))));
                let _e9379 = ((((_e9370.x * 1597334677u) ^ (_e9370.y * 3812015801u)) ^ (_e9370.z * 2798796415u)) * 1597334677u);
                let _e9390 = bitcast<vec3<u32>>(vec3<i32>((_e9345 + vec3<f32>(0f, 1f, 0f))));
                let _e9399 = ((((_e9390.x * 1597334677u) ^ (_e9390.y * 3812015801u)) ^ (_e9390.z * 2798796415u)) * 1597334677u);
                let _e9408 = bitcast<vec3<u32>>(vec3<i32>((_e9345 + vec3<f32>(1f, 1f, 0f))));
                let _e9417 = ((((_e9408.x * 1597334677u) ^ (_e9408.y * 3812015801u)) ^ (_e9408.z * 2798796415u)) * 1597334677u);
                let _e9429 = bitcast<vec3<u32>>(vec3<i32>((_e9345 + vec3<f32>(0f, 0f, 1f))));
                let _e9438 = ((((_e9429.x * 1597334677u) ^ (_e9429.y * 3812015801u)) ^ (_e9429.z * 2798796415u)) * 1597334677u);
                let _e9447 = bitcast<vec3<u32>>(vec3<i32>((_e9345 + vec3<f32>(1f, 0f, 1f))));
                let _e9456 = ((((_e9447.x * 1597334677u) ^ (_e9447.y * 3812015801u)) ^ (_e9447.z * 2798796415u)) * 1597334677u);
                let _e9466 = bitcast<vec3<u32>>(vec3<i32>((_e9345 + vec3<f32>(0f, 1f, 1f))));
                let _e9475 = ((((_e9466.x * 1597334677u) ^ (_e9466.y * 3812015801u)) ^ (_e9466.z * 2798796415u)) * 1597334677u);
                let _e9484 = bitcast<vec3<u32>>(vec3<i32>((_e9345 + vec3<f32>(1f, 1f, 1f))));
                let _e9493 = ((((_e9484.x * 1597334677u) ^ (_e9484.y * 3812015801u)) ^ (_e9484.z * 2798796415u)) * 1597334677u);
                let _e9504 = (_e9338 * 15f);
                let _e9509 = vec3<f32>(_e9504.x, _e9504.y, ((_e8281 * 5f) + 9.3f));
                let _e9510 = floor(_e9509);
                let _e9511 = (_e9509 - _e9510);
                let _e9515 = ((_e9511 * _e9511) * (vec3<f32>(3f, 3f, 3f) - (_e9511 * 2f)));
                let _e9517 = bitcast<vec3<u32>>(vec3<i32>(_e9510));
                let _e9526 = ((((_e9517.x * 1597334677u) ^ (_e9517.y * 3812015801u)) ^ (_e9517.z * 2798796415u)) * 1597334677u);
                let _e9535 = bitcast<vec3<u32>>(vec3<i32>((_e9510 + vec3<f32>(1f, 0f, 0f))));
                let _e9544 = ((((_e9535.x * 1597334677u) ^ (_e9535.y * 3812015801u)) ^ (_e9535.z * 2798796415u)) * 1597334677u);
                let _e9555 = bitcast<vec3<u32>>(vec3<i32>((_e9510 + vec3<f32>(0f, 1f, 0f))));
                let _e9564 = ((((_e9555.x * 1597334677u) ^ (_e9555.y * 3812015801u)) ^ (_e9555.z * 2798796415u)) * 1597334677u);
                let _e9573 = bitcast<vec3<u32>>(vec3<i32>((_e9510 + vec3<f32>(1f, 1f, 0f))));
                let _e9582 = ((((_e9573.x * 1597334677u) ^ (_e9573.y * 3812015801u)) ^ (_e9573.z * 2798796415u)) * 1597334677u);
                let _e9594 = bitcast<vec3<u32>>(vec3<i32>((_e9510 + vec3<f32>(0f, 0f, 1f))));
                let _e9603 = ((((_e9594.x * 1597334677u) ^ (_e9594.y * 3812015801u)) ^ (_e9594.z * 2798796415u)) * 1597334677u);
                let _e9612 = bitcast<vec3<u32>>(vec3<i32>((_e9510 + vec3<f32>(1f, 0f, 1f))));
                let _e9621 = ((((_e9612.x * 1597334677u) ^ (_e9612.y * 3812015801u)) ^ (_e9612.z * 2798796415u)) * 1597334677u);
                let _e9631 = bitcast<vec3<u32>>(vec3<i32>((_e9510 + vec3<f32>(0f, 1f, 1f))));
                let _e9640 = ((((_e9631.x * 1597334677u) ^ (_e9631.y * 3812015801u)) ^ (_e9631.z * 2798796415u)) * 1597334677u);
                let _e9649 = bitcast<vec3<u32>>(vec3<i32>((_e9510 + vec3<f32>(1f, 1f, 1f))));
                let _e9658 = ((((_e9649.x * 1597334677u) ^ (_e9649.y * 3812015801u)) ^ (_e9649.z * 2798796415u)) * 1597334677u);
                let _e9688 = global_27.member_6[1u];
                phi_45408_ = _e8790;
                phi_45406_ = (1f - _e8790);
                phi_45402_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e8793 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e8823 ^ (_e8823 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e8841 ^ (_e8841 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8812.x), mix((f32(((_e8861 ^ (_e8861 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e8879 ^ (_e8879 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8812.x), _e8812.y), mix(mix((f32(((_e8900 ^ (_e8900 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e8918 ^ (_e8918 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8812.x), mix((f32(((_e8937 ^ (_e8937 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e8955 ^ (_e8955 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8812.x), _e8812.y), _e8812.z) * 0.65f) + (mix(mix(mix((f32(((_e8989 ^ (_e8989 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9007 ^ (_e9007 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8978.x), mix((f32(((_e9027 ^ (_e9027 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9045 ^ (_e9045 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8978.x), _e8978.y), mix(mix((f32(((_e9066 ^ (_e9066 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9084 ^ (_e9084 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8978.x), mix((f32(((_e9103 ^ (_e9103 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9121 ^ (_e9121 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8978.x), _e8978.y), _e8978.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e9156 ^ (_e9156 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9174 ^ (_e9174 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e9145.x), mix((f32(((_e9194 ^ (_e9194 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9212 ^ (_e9212 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e9145.x), _e9145.y), mix(mix((f32(((_e9233 ^ (_e9233 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9251 ^ (_e9251 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e9145.x), mix((f32(((_e9270 ^ (_e9270 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9288 ^ (_e9288 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e9145.x), _e9145.y), _e9145.z)))), ((_e8793 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e8794 - (_e8287 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e9318 * 0.85f) * smoothstep(0.72f, 1f, _e8794)))), vec3(smoothstep((_e8287 - 0.025f), (_e8287 + 0.025f), _e8794))), (mix((_e9330.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e8281)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e9361 ^ (_e9361 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9379 ^ (_e9379 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e9350.x), mix((f32(((_e9399 ^ (_e9399 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9417 ^ (_e9417 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e9350.x), _e9350.y), mix(mix((f32(((_e9438 ^ (_e9438 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9456 ^ (_e9456 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e9350.x), mix((f32(((_e9475 ^ (_e9475 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9493 ^ (_e9493 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e9350.x), _e9350.y), _e9350.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e9526 ^ (_e9526 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9544 ^ (_e9544 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e9515.x), mix((f32(((_e9564 ^ (_e9564 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9582 ^ (_e9582 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e9515.x), _e9515.y), mix(mix((f32(((_e9603 ^ (_e9603 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9621 ^ (_e9621 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e9515.x), mix((f32(((_e9640 ^ (_e9640 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e9658 ^ (_e9658 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e9515.x), _e9515.y), _e9515.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e8281))) * smoothstep((_e8284 + 0.08f), 0.95f, _e8281)) * _e9688) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e9318))), vec3(_e8790));
            } else {
                let _e8394 = global_27.member_5;
                let _e8402 = (_e8280 / vec2(max(_e8281, 0.0001f)));
                let _e8403 = (_e8402 * 6f);
                let _e8408 = vec3<f32>(_e8403.x, _e8403.y, ((_e8281 * 2.2f) + 1.7f));
                let _e8409 = floor(_e8408);
                let _e8410 = (_e8408 - _e8409);
                let _e8414 = ((_e8410 * _e8410) * (vec3<f32>(3f, 3f, 3f) - (_e8410 * 2f)));
                let _e8416 = bitcast<vec3<u32>>(vec3<i32>(_e8409));
                let _e8425 = ((((_e8416.x * 1597334677u) ^ (_e8416.y * 3812015801u)) ^ (_e8416.z * 2798796415u)) * 1597334677u);
                let _e8434 = bitcast<vec3<u32>>(vec3<i32>((_e8409 + vec3<f32>(1f, 0f, 0f))));
                let _e8443 = ((((_e8434.x * 1597334677u) ^ (_e8434.y * 3812015801u)) ^ (_e8434.z * 2798796415u)) * 1597334677u);
                let _e8454 = bitcast<vec3<u32>>(vec3<i32>((_e8409 + vec3<f32>(0f, 1f, 0f))));
                let _e8463 = ((((_e8454.x * 1597334677u) ^ (_e8454.y * 3812015801u)) ^ (_e8454.z * 2798796415u)) * 1597334677u);
                let _e8472 = bitcast<vec3<u32>>(vec3<i32>((_e8409 + vec3<f32>(1f, 1f, 0f))));
                let _e8481 = ((((_e8472.x * 1597334677u) ^ (_e8472.y * 3812015801u)) ^ (_e8472.z * 2798796415u)) * 1597334677u);
                let _e8493 = bitcast<vec3<u32>>(vec3<i32>((_e8409 + vec3<f32>(0f, 0f, 1f))));
                let _e8502 = ((((_e8493.x * 1597334677u) ^ (_e8493.y * 3812015801u)) ^ (_e8493.z * 2798796415u)) * 1597334677u);
                let _e8511 = bitcast<vec3<u32>>(vec3<i32>((_e8409 + vec3<f32>(1f, 0f, 1f))));
                let _e8520 = ((((_e8511.x * 1597334677u) ^ (_e8511.y * 3812015801u)) ^ (_e8511.z * 2798796415u)) * 1597334677u);
                let _e8530 = bitcast<vec3<u32>>(vec3<i32>((_e8409 + vec3<f32>(0f, 1f, 1f))));
                let _e8539 = ((((_e8530.x * 1597334677u) ^ (_e8530.y * 3812015801u)) ^ (_e8530.z * 2798796415u)) * 1597334677u);
                let _e8548 = bitcast<vec3<u32>>(vec3<i32>((_e8409 + vec3<f32>(1f, 1f, 1f))));
                let _e8557 = ((((_e8548.x * 1597334677u) ^ (_e8548.y * 3812015801u)) ^ (_e8548.z * 2798796415u)) * 1597334677u);
                let _e8568 = (_e8402 * 15f);
                let _e8573 = vec3<f32>(_e8568.x, _e8568.y, ((_e8281 * 5f) + 9.3f));
                let _e8574 = floor(_e8573);
                let _e8575 = (_e8573 - _e8574);
                let _e8579 = ((_e8575 * _e8575) * (vec3<f32>(3f, 3f, 3f) - (_e8575 * 2f)));
                let _e8581 = bitcast<vec3<u32>>(vec3<i32>(_e8574));
                let _e8590 = ((((_e8581.x * 1597334677u) ^ (_e8581.y * 3812015801u)) ^ (_e8581.z * 2798796415u)) * 1597334677u);
                let _e8599 = bitcast<vec3<u32>>(vec3<i32>((_e8574 + vec3<f32>(1f, 0f, 0f))));
                let _e8608 = ((((_e8599.x * 1597334677u) ^ (_e8599.y * 3812015801u)) ^ (_e8599.z * 2798796415u)) * 1597334677u);
                let _e8619 = bitcast<vec3<u32>>(vec3<i32>((_e8574 + vec3<f32>(0f, 1f, 0f))));
                let _e8628 = ((((_e8619.x * 1597334677u) ^ (_e8619.y * 3812015801u)) ^ (_e8619.z * 2798796415u)) * 1597334677u);
                let _e8637 = bitcast<vec3<u32>>(vec3<i32>((_e8574 + vec3<f32>(1f, 1f, 0f))));
                let _e8646 = ((((_e8637.x * 1597334677u) ^ (_e8637.y * 3812015801u)) ^ (_e8637.z * 2798796415u)) * 1597334677u);
                let _e8658 = bitcast<vec3<u32>>(vec3<i32>((_e8574 + vec3<f32>(0f, 0f, 1f))));
                let _e8667 = ((((_e8658.x * 1597334677u) ^ (_e8658.y * 3812015801u)) ^ (_e8658.z * 2798796415u)) * 1597334677u);
                let _e8676 = bitcast<vec3<u32>>(vec3<i32>((_e8574 + vec3<f32>(1f, 0f, 1f))));
                let _e8685 = ((((_e8676.x * 1597334677u) ^ (_e8676.y * 3812015801u)) ^ (_e8676.z * 2798796415u)) * 1597334677u);
                let _e8695 = bitcast<vec3<u32>>(vec3<i32>((_e8574 + vec3<f32>(0f, 1f, 1f))));
                let _e8704 = ((((_e8695.x * 1597334677u) ^ (_e8695.y * 3812015801u)) ^ (_e8695.z * 2798796415u)) * 1597334677u);
                let _e8713 = bitcast<vec3<u32>>(vec3<i32>((_e8574 + vec3<f32>(1f, 1f, 1f))));
                let _e8722 = ((((_e8713.x * 1597334677u) ^ (_e8713.y * 3812015801u)) ^ (_e8713.z * 2798796415u)) * 1597334677u);
                let _e8752 = global_27.member_6[1u];
                let _e8760 = global_27.member_6[0u];
                phi_45408_ = 1f;
                phi_45406_ = 0f;
                phi_45402_ = (mix((_e8394.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e8281)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e8425 ^ (_e8425 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e8443 ^ (_e8443 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8414.x), mix((f32(((_e8463 ^ (_e8463 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e8481 ^ (_e8481 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8414.x), _e8414.y), mix(mix((f32(((_e8502 ^ (_e8502 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e8520 ^ (_e8520 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8414.x), mix((f32(((_e8539 ^ (_e8539 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e8557 ^ (_e8557 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8414.x), _e8414.y), _e8414.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e8590 ^ (_e8590 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e8608 ^ (_e8608 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8579.x), mix((f32(((_e8628 ^ (_e8628 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e8646 ^ (_e8646 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8579.x), _e8579.y), mix(mix((f32(((_e8667 ^ (_e8667 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e8685 ^ (_e8685 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8579.x), mix((f32(((_e8704 ^ (_e8704 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e8722 ^ (_e8722 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e8579.x), _e8579.y), _e8579.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e8281))) * smoothstep((_e8284 + 0.08f), 0.95f, _e8281)) * _e8752) * 1.4f), 0f, 0.8f))) * (1f - ((_e8760 * 0.35f) * (1f - smoothstep(_e8284, (_e8284 + 0.07f), _e8281)))));
            }
            let _e9701 = phi_45408_;
            let _e9703 = phi_45406_;
            let _e9705 = phi_45402_;
            let _e9722 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e8280.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e8280.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e8280.y))))), 0.2f, _e8288);
            let _e9723 = mix(1f, _e9722, 0.6f);
            let _e9724 = dot(_e1870, _e1859);
            let _e9741 = mix(_e1870, _e8373, vec3(_e9703));
            let _e9743 = reflect(-(_e1865), _e1870);
            let _e9746 = global.member_29[0u];
            let _e9747 = (_e9746 > 0.5f);
            if _e9747 {
                let _e9771 = global.member_29;
                let _e9778 = ((_e9771.z * _e9741.x) - (_e9771.w * _e9741.z));
                let _e9782 = ((_e9771.w * _e9741.x) + (_e9771.z * _e9741.z));
                let _e9786 = (1.092548f * _e9778);
                local_36 = array<f32, 9>(0.282095f, (0.488603f * _e9741.y), (0.488603f * _e9782), (0.488603f * _e9778), (_e9786 * _e9741.y), ((1.092548f * _e9741.y) * _e9782), (0.315392f * (((3f * _e9782) * _e9782) - 1f)), (_e9786 * _e9782), (0.546274f * ((_e9778 * _e9778) - (_e9741.y * _e9741.y))));
                phi_45411_ = vec3<f32>(0f, 0f, 0f);
                phi_45410_ = 0i;
                loop {
                    let _e9801 = phi_45411_;
                    let _e9803 = phi_45410_;
                    local_126 = _e9801;
                    if (_e9803 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e9807 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e9803, 0i)), 0i);
                        let _e9810 = local_36[_e9803];
                        phi_45411_ = (_e9801 + (_e9807.xyz * _e9810));
                        phi_45410_ = (_e9803 + 1i);
                    }
                }
                let _e9815 = local_126;
                let _e9819 = global.member_29[1u];
                let _e9837 = vec2<f32>(((atan2(((_e9771.z * _e9743.x) - (_e9771.w * _e9743.z)), -(((_e9771.w * _e9743.x) + (_e9771.z * _e9743.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e9743.y, -1f, 1f)) * 0.31830987f));
                let _e9839 = ((_e9837 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e9840 = floor(_e9839);
                let _e9841 = (_e9839 - _e9840);
                let _e9843 = i32(_e9840.x);
                let _e9845 = i32(_e9840.y);
                phi_45412_ = _e9843;
                if (_e9843 < 0i) {
                    phi_45412_ = (_e9843 + 512i);
                }
                let _e9849 = phi_45412_;
                phi_45413_ = _e9849;
                if (_e9849 >= 512i) {
                    phi_45413_ = (_e9849 - 512i);
                }
                let _e9853 = phi_45413_;
                let _e9854 = (_e9853 + 1i);
                let _e9856 = select(_e9854, 0i, (_e9854 == 512i));
                let _e9858 = min((_e9845 + 1i), 255i);
                let _e9859 = max(_e9845, 0i);
                let _e9861 = textureLoad(global_11, vec2<i32>(_e9853, _e9859), 0i);
                let _e9864 = textureLoad(global_11, vec2<i32>(_e9856, _e9859), 0i);
                let _e9867 = textureLoad(global_11, vec2<i32>(_e9853, _e9858), 0i);
                let _e9870 = textureLoad(global_11, vec2<i32>(_e9856, _e9858), 0i);
                let _e9873 = vec3(_e9841.x);
                let _e9880 = ((_e9837 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e9881 = floor(_e9880);
                let _e9882 = (_e9880 - _e9881);
                let _e9884 = i32(_e9881.x);
                let _e9886 = i32(_e9881.y);
                phi_45419_ = _e9884;
                if (_e9884 < 0i) {
                    phi_45419_ = (_e9884 + 256i);
                }
                let _e9890 = phi_45419_;
                phi_45420_ = _e9890;
                if (_e9890 >= 256i) {
                    phi_45420_ = (_e9890 - 256i);
                }
                let _e9894 = phi_45420_;
                let _e9895 = (_e9894 + 1i);
                let _e9897 = select(_e9895, 0i, (_e9895 == 256i));
                let _e9899 = min((_e9886 + 1i), 127i);
                let _e9900 = max(_e9886, 0i);
                let _e9903 = textureLoad(global_11, (vec2<i32>(0i, 256i) + vec2<i32>(_e9894, _e9900)), 0i);
                let _e9907 = textureLoad(global_11, (vec2<i32>(0i, 256i) + vec2<i32>(_e9897, _e9900)), 0i);
                let _e9911 = textureLoad(global_11, (vec2<i32>(0i, 256i) + vec2<i32>(_e9894, _e9899)), 0i);
                let _e9915 = textureLoad(global_11, (vec2<i32>(0i, 256i) + vec2<i32>(_e9897, _e9899)), 0i);
                let _e9918 = vec3(_e9882.x);
                phi_45436_ = (mix(mix(mix(_e9861.xyz, _e9864.xyz, _e9873), mix(_e9867.xyz, _e9870.xyz, _e9873), vec3(_e9841.y)), mix(mix(_e9903.xyz, _e9907.xyz, _e9918), mix(_e9911.xyz, _e9915.xyz, _e9918), vec3(_e9882.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e9819);
                phi_45426_ = (max(_e9815, vec3<f32>(0f, 0f, 0f)) * _e9819);
            } else {
                let _e9749 = global.member_9;
                let _e9750 = _e9749.xyz;
                let _e9752 = global.member_8;
                let _e9753 = _e9752.xyz;
                let _e9761 = global.member_8[3u];
                let _e9762 = (mix(_e9750, _e9753, vec3(((_e9741.y * 0.5f) + 0.5f))) * _e9761);
                phi_45436_ = mix((mix(_e9750, _e9753, vec3(((_e9743.y * 0.5f) + 0.5f))) * _e9761), _e9762, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_45426_ = _e9762;
            }
            let _e9927 = phi_45436_;
            let _e9929 = phi_45426_;
            let _e9932 = global.member_34[1u];
            phi_45527_ = _e9929;
            if (_e9932 > 0.5f) {
                let _e9937 = global.member_34[0u];
                phi_45434_ = _e9929;
                phi_45433_ = 0i;
                loop {
                    let _e9940 = phi_45434_;
                    let _e9942 = phi_45433_;
                    local_173 = _e9940;
                    if (_e9942 < i32(_e9932)) {
                        let _e9945 = (8i * (i32(_e9937) + _e9942));
                        let _e9949 = global_6.member[(_e9945 + 3i)];
                        let _e9950 = bitcast<vec4<f32>>(_e9949);
                        let _e9953 = global_6.member[_e9945];
                        let _e9954 = bitcast<vec4<f32>>(_e9953);
                        let _e9958 = global_6.member[(_e9945 + 1i)];
                        let _e9959 = bitcast<vec4<f32>>(_e9958);
                        let _e9963 = global_6.member[(_e9945 + 2i)];
                        let _e9964 = bitcast<vec4<f32>>(_e9963);
                        let _e9965 = _e9954.xyz;
                        let _e9969 = _e9959.xyz;
                        let _e9973 = _e9964.xyz;
                        let _e9977 = vec3<f32>((dot(_e9965, _e1863) + _e9954.w), (dot(_e9969, _e1863) + _e9959.w), (dot(_e9973, _e1863) + _e9964.w));
                        let _e9978 = _e9950.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e9982 = (_e9978 - abs(_e9977));
                                let _e9987 = min(_e9982.x, min(_e9982.y, _e9982.z));
                                if (_e9987 <= 0f) {
                                    phi_45718_ = 0f;
                                    break;
                                }
                                if (_e9950.w <= 0f) {
                                    phi_45718_ = 1f;
                                    break;
                                }
                                let _e9991 = min((_e9987 / _e9950.w), 1f);
                                phi_45718_ = ((_e9991 * _e9991) * (3f - (2f * _e9991)));
                                break;
                            }
                        }
                        let _e9997 = phi_45718_;
                        if (_e9997 <= 0f) {
                            phi_47186_ = _e9940;
                            continue;
                        }
                        let _e10002 = global_6.member[(_e9945 + 4i)];
                        let _e10004 = bitcast<vec4<f32>>(_e10002).xyz;
                        let _e10008 = global_6.member[(_e9945 + 5i)];
                        let _e10009 = bitcast<vec4<f32>>(_e10008);
                        let _e10014 = global_6.member[(_e9945 + 6i)][0u];
                        let _e10015 = bitcast<i32>(_e10014);
                        let _e10016 = dot(_e9965, _e9741);
                        let _e10017 = dot(_e9969, _e9741);
                        let _e10018 = dot(_e9973, _e9741);
                        let _e10019 = vec3<f32>(_e10016, _e10017, _e10018);
                        let _e10025 = ((_e1863 + (_e9741 * _e10009.x)) + (_e1865 * _e10009.y));
                        let _e10040 = clamp(((((vec3<f32>((dot(_e9965, _e10025) + _e9954.w), (dot(_e9969, _e10025) + _e9959.w), (dot(_e9973, _e10025) + _e9964.w)) + _e9978) / max((_e9978 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e10004) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e10004 - vec3<f32>(1f, 1f, 1f)));
                        let _e10041 = vec3<i32>(_e10004);
                        let _e10045 = min(vec3<i32>(_e10040), max((_e10041 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e10047 = (_e10040 - vec3<f32>(_e10045));
                        let _e10048 = (0.488603f * _e10017);
                        let _e10049 = (0.488603f * _e10018);
                        let _e10050 = (0.488603f * _e10016);
                        let _e10051 = (1.092548f * _e10016);
                        let _e10052 = (_e10051 * _e10017);
                        let _e10054 = ((1.092548f * _e10017) * _e10018);
                        let _e10058 = (0.315392f * (((3f * _e10018) * _e10018) - 1f));
                        let _e10059 = (_e10051 * _e10018);
                        let _e10063 = (0.546274f * ((_e10016 * _e10016) - (_e10017 * _e10017)));
                        let _e10064 = (_e10041 - vec3<i32>(1i, 1i, 1i));
                        let _e10065 = min(_e10045, _e10064);
                        let _e10076 = (_e10015 + ((_e10065.x + (_e10041.x * (_e10065.y + (_e10041.y * _e10065.z)))) * 4i));
                        let _e10077 = (vec3<f32>(1f, 1f, 1f) - _e10047);
                        let _e10084 = ((((((vec3<f32>(_e10065) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10004) * _e9978) * 2f) - _e9978) - _e9977);
                        let _e10090 = (dot((_e10084 * inverseSqrt(max(dot(_e10084, _e10084), 0.0000000001f))), _e10019) + 1f);
                        let _e10093 = (_e10077.x * _e10077.y);
                        let _e10100 = (_e10076 + 3i);
                        let _e10104 = global_6.member[_e10100][1u];
                        let _e10109 = (((_e10093 * _e10077.z) * ((0.25f * (_e10090 * _e10090)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10104).y > 0.5f)));
                        let _e10112 = global_6.member[_e10076];
                        let _e10116 = global_6.member[(_e10076 + 1i)];
                        let _e10120 = global_6.member[(_e10076 + 2i)];
                        let _e10123 = global_6.member[_e10100];
                        let _e10125 = unpack2x16float(_e10112.x);
                        let _e10127 = unpack2x16float(_e10112.y);
                        let _e10129 = unpack2x16float(_e10112.z);
                        let _e10131 = unpack2x16float(_e10112.w);
                        let _e10133 = unpack2x16float(_e10116.x);
                        let _e10135 = unpack2x16float(_e10116.y);
                        let _e10137 = unpack2x16float(_e10116.z);
                        let _e10139 = unpack2x16float(_e10116.w);
                        let _e10141 = unpack2x16float(_e10120.x);
                        let _e10143 = unpack2x16float(_e10120.y);
                        let _e10145 = unpack2x16float(_e10120.z);
                        let _e10147 = unpack2x16float(_e10120.w);
                        let _e10149 = unpack2x16float(_e10123.x);
                        let _e10205 = ((((((((((vec3<f32>(_e10125.x, _e10125.y, _e10127.x) * 0.282095f) + (vec3<f32>(_e10127.y, _e10129.x, _e10129.y) * _e10048)) + (vec3<f32>(_e10131.x, _e10131.y, _e10133.x) * _e10049)) + (vec3<f32>(_e10133.y, _e10135.x, _e10135.y) * _e10050)) + (vec3<f32>(_e10137.x, _e10137.y, _e10139.x) * _e10052)) + (vec3<f32>(_e10139.y, _e10141.x, _e10141.y) * _e10054)) + (vec3<f32>(_e10143.x, _e10143.y, _e10145.x) * _e10058)) + (vec3<f32>(_e10145.y, _e10147.x, _e10147.y) * _e10059)) + (vec3<f32>(_e10149.x, _e10149.y, unpack2x16float(_e10123.y).x) * _e10063)) * _e10109);
                        let _e10211 = min((_e10045 + vec3<i32>(1i, 0i, 0i)), _e10064);
                        let _e10220 = (_e10015 + ((_e10211.x + (_e10041.x * (_e10211.y + (_e10041.y * _e10211.z)))) * 4i));
                        let _e10227 = ((((((vec3<f32>(_e10211) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10004) * _e9978) * 2f) - _e9978) - _e9977);
                        let _e10233 = (dot((_e10227 * inverseSqrt(max(dot(_e10227, _e10227), 0.0000000001f))), _e10019) + 1f);
                        let _e10235 = (_e10047.x * _e10077.y);
                        let _e10241 = (_e10220 + 3i);
                        let _e10245 = global_6.member[_e10241][1u];
                        let _e10250 = (((_e10235 * _e10077.z) * ((0.25f * (_e10233 * _e10233)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10245).y > 0.5f)));
                        let _e10253 = global_6.member[_e10220];
                        let _e10257 = global_6.member[(_e10220 + 1i)];
                        let _e10261 = global_6.member[(_e10220 + 2i)];
                        let _e10264 = global_6.member[_e10241];
                        let _e10266 = unpack2x16float(_e10253.x);
                        let _e10268 = unpack2x16float(_e10253.y);
                        let _e10270 = unpack2x16float(_e10253.z);
                        let _e10272 = unpack2x16float(_e10253.w);
                        let _e10274 = unpack2x16float(_e10257.x);
                        let _e10276 = unpack2x16float(_e10257.y);
                        let _e10278 = unpack2x16float(_e10257.z);
                        let _e10280 = unpack2x16float(_e10257.w);
                        let _e10282 = unpack2x16float(_e10261.x);
                        let _e10284 = unpack2x16float(_e10261.y);
                        let _e10286 = unpack2x16float(_e10261.z);
                        let _e10288 = unpack2x16float(_e10261.w);
                        let _e10290 = unpack2x16float(_e10264.x);
                        let _e10346 = ((((((((((vec3<f32>(_e10266.x, _e10266.y, _e10268.x) * 0.282095f) + (vec3<f32>(_e10268.y, _e10270.x, _e10270.y) * _e10048)) + (vec3<f32>(_e10272.x, _e10272.y, _e10274.x) * _e10049)) + (vec3<f32>(_e10274.y, _e10276.x, _e10276.y) * _e10050)) + (vec3<f32>(_e10278.x, _e10278.y, _e10280.x) * _e10052)) + (vec3<f32>(_e10280.y, _e10282.x, _e10282.y) * _e10054)) + (vec3<f32>(_e10284.x, _e10284.y, _e10286.x) * _e10058)) + (vec3<f32>(_e10286.y, _e10288.x, _e10288.y) * _e10059)) + (vec3<f32>(_e10290.x, _e10290.y, unpack2x16float(_e10264.y).x) * _e10063)) * _e10250);
                        let _e10353 = min((_e10045 + vec3<i32>(0i, 1i, 0i)), _e10064);
                        let _e10362 = (_e10015 + ((_e10353.x + (_e10041.x * (_e10353.y + (_e10041.y * _e10353.z)))) * 4i));
                        let _e10369 = ((((((vec3<f32>(_e10353) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10004) * _e9978) * 2f) - _e9978) - _e9977);
                        let _e10375 = (dot((_e10369 * inverseSqrt(max(dot(_e10369, _e10369), 0.0000000001f))), _e10019) + 1f);
                        let _e10377 = (_e10077.x * _e10047.y);
                        let _e10383 = (_e10362 + 3i);
                        let _e10387 = global_6.member[_e10383][1u];
                        let _e10392 = (((_e10377 * _e10077.z) * ((0.25f * (_e10375 * _e10375)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10387).y > 0.5f)));
                        let _e10395 = global_6.member[_e10362];
                        let _e10399 = global_6.member[(_e10362 + 1i)];
                        let _e10403 = global_6.member[(_e10362 + 2i)];
                        let _e10406 = global_6.member[_e10383];
                        let _e10408 = unpack2x16float(_e10395.x);
                        let _e10410 = unpack2x16float(_e10395.y);
                        let _e10412 = unpack2x16float(_e10395.z);
                        let _e10414 = unpack2x16float(_e10395.w);
                        let _e10416 = unpack2x16float(_e10399.x);
                        let _e10418 = unpack2x16float(_e10399.y);
                        let _e10420 = unpack2x16float(_e10399.z);
                        let _e10422 = unpack2x16float(_e10399.w);
                        let _e10424 = unpack2x16float(_e10403.x);
                        let _e10426 = unpack2x16float(_e10403.y);
                        let _e10428 = unpack2x16float(_e10403.z);
                        let _e10430 = unpack2x16float(_e10403.w);
                        let _e10432 = unpack2x16float(_e10406.x);
                        let _e10488 = ((((((((((vec3<f32>(_e10408.x, _e10408.y, _e10410.x) * 0.282095f) + (vec3<f32>(_e10410.y, _e10412.x, _e10412.y) * _e10048)) + (vec3<f32>(_e10414.x, _e10414.y, _e10416.x) * _e10049)) + (vec3<f32>(_e10416.y, _e10418.x, _e10418.y) * _e10050)) + (vec3<f32>(_e10420.x, _e10420.y, _e10422.x) * _e10052)) + (vec3<f32>(_e10422.y, _e10424.x, _e10424.y) * _e10054)) + (vec3<f32>(_e10426.x, _e10426.y, _e10428.x) * _e10058)) + (vec3<f32>(_e10428.y, _e10430.x, _e10430.y) * _e10059)) + (vec3<f32>(_e10432.x, _e10432.y, unpack2x16float(_e10406.y).x) * _e10063)) * _e10392);
                        let _e10495 = min((_e10045 + vec3<i32>(1i, 1i, 0i)), _e10064);
                        let _e10504 = (_e10015 + ((_e10495.x + (_e10041.x * (_e10495.y + (_e10041.y * _e10495.z)))) * 4i));
                        let _e10511 = ((((((vec3<f32>(_e10495) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10004) * _e9978) * 2f) - _e9978) - _e9977);
                        let _e10517 = (dot((_e10511 * inverseSqrt(max(dot(_e10511, _e10511), 0.0000000001f))), _e10019) + 1f);
                        let _e10518 = (_e10047.x * _e10047.y);
                        let _e10524 = (_e10504 + 3i);
                        let _e10528 = global_6.member[_e10524][1u];
                        let _e10533 = (((_e10518 * _e10077.z) * ((0.25f * (_e10517 * _e10517)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10528).y > 0.5f)));
                        let _e10536 = global_6.member[_e10504];
                        let _e10540 = global_6.member[(_e10504 + 1i)];
                        let _e10544 = global_6.member[(_e10504 + 2i)];
                        let _e10547 = global_6.member[_e10524];
                        let _e10549 = unpack2x16float(_e10536.x);
                        let _e10551 = unpack2x16float(_e10536.y);
                        let _e10553 = unpack2x16float(_e10536.z);
                        let _e10555 = unpack2x16float(_e10536.w);
                        let _e10557 = unpack2x16float(_e10540.x);
                        let _e10559 = unpack2x16float(_e10540.y);
                        let _e10561 = unpack2x16float(_e10540.z);
                        let _e10563 = unpack2x16float(_e10540.w);
                        let _e10565 = unpack2x16float(_e10544.x);
                        let _e10567 = unpack2x16float(_e10544.y);
                        let _e10569 = unpack2x16float(_e10544.z);
                        let _e10571 = unpack2x16float(_e10544.w);
                        let _e10573 = unpack2x16float(_e10547.x);
                        let _e10629 = ((((((((((vec3<f32>(_e10549.x, _e10549.y, _e10551.x) * 0.282095f) + (vec3<f32>(_e10551.y, _e10553.x, _e10553.y) * _e10048)) + (vec3<f32>(_e10555.x, _e10555.y, _e10557.x) * _e10049)) + (vec3<f32>(_e10557.y, _e10559.x, _e10559.y) * _e10050)) + (vec3<f32>(_e10561.x, _e10561.y, _e10563.x) * _e10052)) + (vec3<f32>(_e10563.y, _e10565.x, _e10565.y) * _e10054)) + (vec3<f32>(_e10567.x, _e10567.y, _e10569.x) * _e10058)) + (vec3<f32>(_e10569.y, _e10571.x, _e10571.y) * _e10059)) + (vec3<f32>(_e10573.x, _e10573.y, unpack2x16float(_e10547.y).x) * _e10063)) * _e10533);
                        let _e10636 = min((_e10045 + vec3<i32>(0i, 0i, 1i)), _e10064);
                        let _e10645 = (_e10015 + ((_e10636.x + (_e10041.x * (_e10636.y + (_e10041.y * _e10636.z)))) * 4i));
                        let _e10652 = ((((((vec3<f32>(_e10636) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10004) * _e9978) * 2f) - _e9978) - _e9977);
                        let _e10658 = (dot((_e10652 * inverseSqrt(max(dot(_e10652, _e10652), 0.0000000001f))), _e10019) + 1f);
                        let _e10665 = (_e10645 + 3i);
                        let _e10669 = global_6.member[_e10665][1u];
                        let _e10674 = (((_e10093 * _e10047.z) * ((0.25f * (_e10658 * _e10658)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10669).y > 0.5f)));
                        let _e10677 = global_6.member[_e10645];
                        let _e10681 = global_6.member[(_e10645 + 1i)];
                        let _e10685 = global_6.member[(_e10645 + 2i)];
                        let _e10688 = global_6.member[_e10665];
                        let _e10690 = unpack2x16float(_e10677.x);
                        let _e10692 = unpack2x16float(_e10677.y);
                        let _e10694 = unpack2x16float(_e10677.z);
                        let _e10696 = unpack2x16float(_e10677.w);
                        let _e10698 = unpack2x16float(_e10681.x);
                        let _e10700 = unpack2x16float(_e10681.y);
                        let _e10702 = unpack2x16float(_e10681.z);
                        let _e10704 = unpack2x16float(_e10681.w);
                        let _e10706 = unpack2x16float(_e10685.x);
                        let _e10708 = unpack2x16float(_e10685.y);
                        let _e10710 = unpack2x16float(_e10685.z);
                        let _e10712 = unpack2x16float(_e10685.w);
                        let _e10714 = unpack2x16float(_e10688.x);
                        let _e10770 = ((((((((((vec3<f32>(_e10690.x, _e10690.y, _e10692.x) * 0.282095f) + (vec3<f32>(_e10692.y, _e10694.x, _e10694.y) * _e10048)) + (vec3<f32>(_e10696.x, _e10696.y, _e10698.x) * _e10049)) + (vec3<f32>(_e10698.y, _e10700.x, _e10700.y) * _e10050)) + (vec3<f32>(_e10702.x, _e10702.y, _e10704.x) * _e10052)) + (vec3<f32>(_e10704.y, _e10706.x, _e10706.y) * _e10054)) + (vec3<f32>(_e10708.x, _e10708.y, _e10710.x) * _e10058)) + (vec3<f32>(_e10710.y, _e10712.x, _e10712.y) * _e10059)) + (vec3<f32>(_e10714.x, _e10714.y, unpack2x16float(_e10688.y).x) * _e10063)) * _e10674);
                        let _e10777 = min((_e10045 + vec3<i32>(1i, 0i, 1i)), _e10064);
                        let _e10786 = (_e10015 + ((_e10777.x + (_e10041.x * (_e10777.y + (_e10041.y * _e10777.z)))) * 4i));
                        let _e10793 = ((((((vec3<f32>(_e10777) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10004) * _e9978) * 2f) - _e9978) - _e9977);
                        let _e10799 = (dot((_e10793 * inverseSqrt(max(dot(_e10793, _e10793), 0.0000000001f))), _e10019) + 1f);
                        let _e10805 = (_e10786 + 3i);
                        let _e10809 = global_6.member[_e10805][1u];
                        let _e10814 = (((_e10235 * _e10047.z) * ((0.25f * (_e10799 * _e10799)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10809).y > 0.5f)));
                        let _e10817 = global_6.member[_e10786];
                        let _e10821 = global_6.member[(_e10786 + 1i)];
                        let _e10825 = global_6.member[(_e10786 + 2i)];
                        let _e10828 = global_6.member[_e10805];
                        let _e10830 = unpack2x16float(_e10817.x);
                        let _e10832 = unpack2x16float(_e10817.y);
                        let _e10834 = unpack2x16float(_e10817.z);
                        let _e10836 = unpack2x16float(_e10817.w);
                        let _e10838 = unpack2x16float(_e10821.x);
                        let _e10840 = unpack2x16float(_e10821.y);
                        let _e10842 = unpack2x16float(_e10821.z);
                        let _e10844 = unpack2x16float(_e10821.w);
                        let _e10846 = unpack2x16float(_e10825.x);
                        let _e10848 = unpack2x16float(_e10825.y);
                        let _e10850 = unpack2x16float(_e10825.z);
                        let _e10852 = unpack2x16float(_e10825.w);
                        let _e10854 = unpack2x16float(_e10828.x);
                        let _e10910 = ((((((((((vec3<f32>(_e10830.x, _e10830.y, _e10832.x) * 0.282095f) + (vec3<f32>(_e10832.y, _e10834.x, _e10834.y) * _e10048)) + (vec3<f32>(_e10836.x, _e10836.y, _e10838.x) * _e10049)) + (vec3<f32>(_e10838.y, _e10840.x, _e10840.y) * _e10050)) + (vec3<f32>(_e10842.x, _e10842.y, _e10844.x) * _e10052)) + (vec3<f32>(_e10844.y, _e10846.x, _e10846.y) * _e10054)) + (vec3<f32>(_e10848.x, _e10848.y, _e10850.x) * _e10058)) + (vec3<f32>(_e10850.y, _e10852.x, _e10852.y) * _e10059)) + (vec3<f32>(_e10854.x, _e10854.y, unpack2x16float(_e10828.y).x) * _e10063)) * _e10814);
                        let _e10917 = min((_e10045 + vec3<i32>(0i, 1i, 1i)), _e10064);
                        let _e10926 = (_e10015 + ((_e10917.x + (_e10041.x * (_e10917.y + (_e10041.y * _e10917.z)))) * 4i));
                        let _e10933 = ((((((vec3<f32>(_e10917) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10004) * _e9978) * 2f) - _e9978) - _e9977);
                        let _e10939 = (dot((_e10933 * inverseSqrt(max(dot(_e10933, _e10933), 0.0000000001f))), _e10019) + 1f);
                        let _e10945 = (_e10926 + 3i);
                        let _e10949 = global_6.member[_e10945][1u];
                        let _e10954 = (((_e10377 * _e10047.z) * ((0.25f * (_e10939 * _e10939)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10949).y > 0.5f)));
                        let _e10957 = global_6.member[_e10926];
                        let _e10961 = global_6.member[(_e10926 + 1i)];
                        let _e10965 = global_6.member[(_e10926 + 2i)];
                        let _e10968 = global_6.member[_e10945];
                        let _e10970 = unpack2x16float(_e10957.x);
                        let _e10972 = unpack2x16float(_e10957.y);
                        let _e10974 = unpack2x16float(_e10957.z);
                        let _e10976 = unpack2x16float(_e10957.w);
                        let _e10978 = unpack2x16float(_e10961.x);
                        let _e10980 = unpack2x16float(_e10961.y);
                        let _e10982 = unpack2x16float(_e10961.z);
                        let _e10984 = unpack2x16float(_e10961.w);
                        let _e10986 = unpack2x16float(_e10965.x);
                        let _e10988 = unpack2x16float(_e10965.y);
                        let _e10990 = unpack2x16float(_e10965.z);
                        let _e10992 = unpack2x16float(_e10965.w);
                        let _e10994 = unpack2x16float(_e10968.x);
                        let _e11050 = ((((((((((vec3<f32>(_e10970.x, _e10970.y, _e10972.x) * 0.282095f) + (vec3<f32>(_e10972.y, _e10974.x, _e10974.y) * _e10048)) + (vec3<f32>(_e10976.x, _e10976.y, _e10978.x) * _e10049)) + (vec3<f32>(_e10978.y, _e10980.x, _e10980.y) * _e10050)) + (vec3<f32>(_e10982.x, _e10982.y, _e10984.x) * _e10052)) + (vec3<f32>(_e10984.y, _e10986.x, _e10986.y) * _e10054)) + (vec3<f32>(_e10988.x, _e10988.y, _e10990.x) * _e10058)) + (vec3<f32>(_e10990.y, _e10992.x, _e10992.y) * _e10059)) + (vec3<f32>(_e10994.x, _e10994.y, unpack2x16float(_e10968.y).x) * _e10063)) * _e10954);
                        let _e11057 = min((_e10045 + vec3<i32>(1i, 1i, 1i)), _e10064);
                        let _e11066 = (_e10015 + ((_e11057.x + (_e10041.x * (_e11057.y + (_e10041.y * _e11057.z)))) * 4i));
                        let _e11073 = ((((((vec3<f32>(_e11057) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e10004) * _e9978) * 2f) - _e9978) - _e9977);
                        let _e11079 = (dot((_e11073 * inverseSqrt(max(dot(_e11073, _e11073), 0.0000000001f))), _e10019) + 1f);
                        let _e11085 = (_e11066 + 3i);
                        let _e11089 = global_6.member[_e11085][1u];
                        let _e11094 = (((_e10518 * _e10047.z) * ((0.25f * (_e11079 * _e11079)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11089).y > 0.5f)));
                        let _e11097 = global_6.member[_e11066];
                        let _e11101 = global_6.member[(_e11066 + 1i)];
                        let _e11105 = global_6.member[(_e11066 + 2i)];
                        let _e11108 = global_6.member[_e11085];
                        let _e11110 = unpack2x16float(_e11097.x);
                        let _e11112 = unpack2x16float(_e11097.y);
                        let _e11114 = unpack2x16float(_e11097.z);
                        let _e11116 = unpack2x16float(_e11097.w);
                        let _e11118 = unpack2x16float(_e11101.x);
                        let _e11120 = unpack2x16float(_e11101.y);
                        let _e11122 = unpack2x16float(_e11101.z);
                        let _e11124 = unpack2x16float(_e11101.w);
                        let _e11126 = unpack2x16float(_e11105.x);
                        let _e11128 = unpack2x16float(_e11105.y);
                        let _e11130 = unpack2x16float(_e11105.z);
                        let _e11132 = unpack2x16float(_e11105.w);
                        let _e11134 = unpack2x16float(_e11108.x);
                        let _e11190 = ((((((((((vec3<f32>(_e11110.x, _e11110.y, _e11112.x) * 0.282095f) + (vec3<f32>(_e11112.y, _e11114.x, _e11114.y) * _e10048)) + (vec3<f32>(_e11116.x, _e11116.y, _e11118.x) * _e10049)) + (vec3<f32>(_e11118.y, _e11120.x, _e11120.y) * _e10050)) + (vec3<f32>(_e11122.x, _e11122.y, _e11124.x) * _e10052)) + (vec3<f32>(_e11124.y, _e11126.x, _e11126.y) * _e10054)) + (vec3<f32>(_e11128.x, _e11128.y, _e11130.x) * _e10058)) + (vec3<f32>(_e11130.y, _e11132.x, _e11132.y) * _e10059)) + (vec3<f32>(_e11134.x, _e11134.y, unpack2x16float(_e11108.y).x) * _e10063)) * _e11094);
                        let _e11195 = (((((((vec4<f32>(_e10205.x, _e10205.y, _e10205.z, _e10109) + vec4<f32>(_e10346.x, _e10346.y, _e10346.z, _e10250)) + vec4<f32>(_e10488.x, _e10488.y, _e10488.z, _e10392)) + vec4<f32>(_e10629.x, _e10629.y, _e10629.z, _e10533)) + vec4<f32>(_e10770.x, _e10770.y, _e10770.z, _e10674)) + vec4<f32>(_e10910.x, _e10910.y, _e10910.z, _e10814)) + vec4<f32>(_e11050.x, _e11050.y, _e11050.z, _e10954)) + vec4<f32>(_e11190.x, _e11190.y, _e11190.z, _e11094));
                        phi_47187_ = _e9940;
                        if (_e11195.w > 0.00001f) {
                            phi_47187_ = mix(_e9940, ((max(_e11195.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e11195.w)) * _e10009.z), vec3(_e9997));
                        }
                        let _e11207 = phi_47187_;
                        phi_47186_ = _e11207;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e11209 = phi_47186_;
                        phi_45434_ = _e11209;
                        phi_45433_ = (_e9942 + 1i);
                    }
                }
                let _e16075 = local_173;
                phi_45527_ = _e16075;
            }
            let _e11212 = phi_45527_;
            let _e11215 = global.member_34[0u];
            phi_45548_ = _e9927;
            if (_e11215 > 0.5f) {
                phi_45505_ = vec3<f32>(0f, 0f, 0f);
                phi_45439_ = 0f;
                phi_45438_ = 0i;
                loop {
                    let _e11219 = phi_45505_;
                    let _e11221 = phi_45439_;
                    let _e11223 = phi_45438_;
                    local_127 = _e11221;
                    local_128 = _e11219;
                    if (_e11223 < i32(_e11215)) {
                        if (_e11221 > 0.999f) {
                            break;
                        }
                        let _e11226 = (_e11223 * 8i);
                        let _e11229 = global_6.member[_e11226];
                        let _e11230 = bitcast<vec4<f32>>(_e11229);
                        let _e11234 = global_6.member[(_e11226 + 1i)];
                        let _e11235 = bitcast<vec4<f32>>(_e11234);
                        let _e11239 = global_6.member[(_e11226 + 2i)];
                        let _e11240 = bitcast<vec4<f32>>(_e11239);
                        let _e11241 = _e11230.xyz;
                        let _e11245 = _e11235.xyz;
                        let _e11249 = _e11240.xyz;
                        let _e11253 = vec3<f32>((dot(_e11241, _e1863) + _e11230.w), (dot(_e11245, _e1863) + _e11235.w), (dot(_e11249, _e1863) + _e11240.w));
                        let _e11257 = global_6.member[(_e11226 + 3i)];
                        let _e11258 = bitcast<vec4<f32>>(_e11257);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e11263 = (_e11258.xyz - abs(_e11253));
                                let _e11268 = min(_e11263.x, min(_e11263.y, _e11263.z));
                                if (_e11268 <= 0f) {
                                    phi_45440_ = 0f;
                                    break;
                                }
                                if (_e11258.w <= 0f) {
                                    phi_45440_ = 1f;
                                    break;
                                }
                                let _e11272 = min((_e11268 / _e11258.w), 1f);
                                phi_45440_ = ((_e11272 * _e11272) * (3f - (2f * _e11272)));
                                break;
                            }
                        }
                        let _e11278 = phi_45440_;
                        if (_e11278 <= 0f) {
                            phi_47192_ = _e11219;
                            phi_47191_ = _e11221;
                            continue;
                        }
                        let _e11283 = global_6.member[(_e11226 + 4i)];
                        let _e11284 = bitcast<vec4<f32>>(_e11283);
                        let _e11288 = global_6.member[(_e11226 + 5i)];
                        let _e11289 = bitcast<vec4<f32>>(_e11288);
                        let _e11293 = vec3<f32>(dot(_e11241, _e9743), dot(_e11245, _e9743), dot(_e11249, _e9743));
                        if (_e11284.w > 0.5f) {
                            let _e11296 = _e11284.xyz;
                            let _e11298 = -(_e11296);
                            let _e11299 = clamp(_e11253, _e11298, _e11296);
                            let _e11303 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e11293));
                            let _e11307 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e11298, _e11296, step(vec3<f32>(0f, 0f, 0f), _e11293)) - _e11299) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e11293, _e11303)), _e11303);
                            let _e11316 = ((_e11299 + (_e11293 * max(min(_e11307.x, min(_e11307.y, _e11307.z)), 0f))) - _e11289.xyz);
                            if (dot(_e11316, _e11316) > 0.000000000001f) {
                                phi_45441_ = normalize(_e11316);
                            } else {
                                phi_45441_ = _e11293;
                            }
                            let _e11321 = phi_45441_;
                            phi_45442_ = _e11321;
                        } else {
                            phi_45442_ = _e11293;
                        }
                        let _e11323 = phi_45442_;
                        let _e11328 = global_6.member[(_e11226 + 6i)][0u];
                        let _e11329 = bitcast<i32>(_e11328);
                        let _e11340 = vec2<f32>(((atan2(_e11323.x, -(_e11323.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e11323.y, -1f, 1f)) * 0.31830987f));
                        let _e11342 = ((_e11340 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                        let _e11343 = floor(_e11342);
                        let _e11344 = (_e11342 - _e11343);
                        let _e11346 = i32(_e11343.x);
                        let _e11348 = i32(_e11343.y);
                        phi_45443_ = _e11346;
                        if (_e11346 < 0i) {
                            phi_45443_ = (_e11346 + 256i);
                        }
                        let _e11352 = phi_45443_;
                        phi_45444_ = _e11352;
                        if (_e11352 >= 256i) {
                            phi_45444_ = (_e11352 - 256i);
                        }
                        let _e11356 = phi_45444_;
                        let _e11357 = (_e11356 + 1i);
                        let _e11359 = select(_e11357, 0i, (_e11357 == 256i));
                        let _e11364 = (_e11329 + (max(_e11348, 0i) * 256i));
                        let _e11365 = (_e11364 + _e11356);
                        let _e11370 = global_6.member[(_e11365 >> bitcast<u32>(1i))];
                        if ((_e11365 & 1i) == 0i) {
                            phi_45450_ = _e11370.xy;
                        } else {
                            phi_45450_ = _e11370.zw;
                        }
                        let _e11376 = phi_45450_;
                        let _e11378 = unpack2x16float(_e11376.x);
                        let _e11385 = (_e11364 + _e11359);
                        let _e11390 = global_6.member[(_e11385 >> bitcast<u32>(1i))];
                        if ((_e11385 & 1i) == 0i) {
                            phi_45452_ = _e11390.xy;
                        } else {
                            phi_45452_ = _e11390.zw;
                        }
                        let _e11396 = phi_45452_;
                        let _e11398 = unpack2x16float(_e11396.x);
                        let _e11406 = (_e11329 + (min((_e11348 + 1i), 127i) * 256i));
                        let _e11407 = (_e11406 + _e11356);
                        let _e11412 = global_6.member[(_e11407 >> bitcast<u32>(1i))];
                        if ((_e11407 & 1i) == 0i) {
                            phi_45455_ = _e11412.xy;
                        } else {
                            phi_45455_ = _e11412.zw;
                        }
                        let _e11418 = phi_45455_;
                        let _e11420 = unpack2x16float(_e11418.x);
                        let _e11427 = (_e11406 + _e11359);
                        let _e11432 = global_6.member[(_e11427 >> bitcast<u32>(1i))];
                        if ((_e11427 & 1i) == 0i) {
                            phi_45456_ = _e11432.xy;
                        } else {
                            phi_45456_ = _e11432.zw;
                        }
                        let _e11438 = phi_45456_;
                        let _e11440 = unpack2x16float(_e11438.x);
                        let _e11448 = vec3(_e11344.x);
                        let _e11454 = (_e11329 + 32768i);
                        let _e11456 = ((_e11340 * vec2<f32>(128f, 64f)) - vec2<f32>(0.5f, 0.5f));
                        let _e11457 = floor(_e11456);
                        let _e11458 = (_e11456 - _e11457);
                        let _e11460 = i32(_e11457.x);
                        let _e11462 = i32(_e11457.y);
                        phi_45457_ = _e11460;
                        if (_e11460 < 0i) {
                            phi_45457_ = (_e11460 + 128i);
                        }
                        let _e11466 = phi_45457_;
                        phi_45458_ = _e11466;
                        if (_e11466 >= 128i) {
                            phi_45458_ = (_e11466 - 128i);
                        }
                        let _e11470 = phi_45458_;
                        let _e11471 = (_e11470 + 1i);
                        let _e11473 = select(_e11471, 0i, (_e11471 == 128i));
                        let _e11478 = (_e11454 + (max(_e11462, 0i) * 128i));
                        let _e11479 = (_e11478 + _e11470);
                        let _e11484 = global_6.member[(_e11479 >> bitcast<u32>(1i))];
                        if ((_e11479 & 1i) == 0i) {
                            phi_45464_ = _e11484.xy;
                        } else {
                            phi_45464_ = _e11484.zw;
                        }
                        let _e11490 = phi_45464_;
                        let _e11492 = unpack2x16float(_e11490.x);
                        let _e11499 = (_e11478 + _e11473);
                        let _e11504 = global_6.member[(_e11499 >> bitcast<u32>(1i))];
                        if ((_e11499 & 1i) == 0i) {
                            phi_45466_ = _e11504.xy;
                        } else {
                            phi_45466_ = _e11504.zw;
                        }
                        let _e11510 = phi_45466_;
                        let _e11512 = unpack2x16float(_e11510.x);
                        let _e11520 = (_e11454 + (min((_e11462 + 1i), 63i) * 128i));
                        let _e11521 = (_e11520 + _e11470);
                        let _e11526 = global_6.member[(_e11521 >> bitcast<u32>(1i))];
                        if ((_e11521 & 1i) == 0i) {
                            phi_45469_ = _e11526.xy;
                        } else {
                            phi_45469_ = _e11526.zw;
                        }
                        let _e11532 = phi_45469_;
                        let _e11534 = unpack2x16float(_e11532.x);
                        let _e11541 = (_e11520 + _e11473);
                        let _e11546 = global_6.member[(_e11541 >> bitcast<u32>(1i))];
                        if ((_e11541 & 1i) == 0i) {
                            phi_45470_ = _e11546.xy;
                        } else {
                            phi_45470_ = _e11546.zw;
                        }
                        let _e11552 = phi_45470_;
                        let _e11554 = unpack2x16float(_e11552.x);
                        let _e11562 = vec3(_e11458.x);
                        let _e11572 = (_e11278 * (1f - _e11221));
                        phi_47192_ = (_e11219 + ((mix(mix(mix(vec3<f32>(_e11378.x, _e11378.y, unpack2x16float(_e11376.y).x), vec3<f32>(_e11398.x, _e11398.y, unpack2x16float(_e11396.y).x), _e11448), mix(vec3<f32>(_e11420.x, _e11420.y, unpack2x16float(_e11418.y).x), vec3<f32>(_e11440.x, _e11440.y, unpack2x16float(_e11438.y).x), _e11448), vec3(_e11344.y)), mix(mix(vec3<f32>(_e11492.x, _e11492.y, unpack2x16float(_e11490.y).x), vec3<f32>(_e11512.x, _e11512.y, unpack2x16float(_e11510.y).x), _e11562), mix(vec3<f32>(_e11534.x, _e11534.y, unpack2x16float(_e11532.y).x), vec3<f32>(_e11554.x, _e11554.y, unpack2x16float(_e11552.y).x), _e11562), vec3(_e11458.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e11289.w) * _e11572));
                        phi_47191_ = (_e11221 + _e11572);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e11577 = phi_47192_;
                        let _e11579 = phi_47191_;
                        phi_45505_ = _e11577;
                        phi_45439_ = _e11579;
                        phi_45438_ = (_e11223 + 1i);
                    }
                }
                let _e11582 = local_127;
                let _e11586 = local_128;
                phi_45548_ = (_e11586 + (_e9927 * (1f - _e11582)));
            }
            let _e11589 = phi_45548_;
            let _e11592 = ((((vec3(((max(((dot(_e8373, _e1859) * 0.65f) + (_e9724 * 0.35f)), 0f) * _e9703) + (max(((_e9724 + 0.3f) * 0.7692308f), 0f) * _e9701))) * _e2657) * _e2648) * _e9723) + ((_e11212 * _e2744) * _e9722));
            let _e11594 = max(dot(_e1870, _e1865), 0.0001f);
            let _e11595 = clamp(_e9724, 0f, 1f);
            let _e11603 = clamp(dot(_e1870, _e1867), 0f, 1f);
            let _e11606 = (((_e11603 * _e11603) * -0.999976f) + 1f);
            let _e11612 = sqrt((((_e11594 * _e11594) * 0.999976f) + 0.00002401f));
            let _e11628 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1865, _e1867), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e11606) * _e11606) * max(((_e11595 * _e11612) + (_e11594 * sqrt((((_e11595 * _e11595) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e11595) * _e2657) * _e2648) * _e9723);
            let _e11631 = global.member_13[3u];
            phi_45620_ = _e11592;
            phi_45583_ = _e11628;
            if (_e11631 > 0.5f) {
                let _e11634 = global.member_11;
                let _e11639 = global.member_11[3u];
                let _e11641 = global_3;
                let _e11644 = global.member_12;
                let _e11649 = global.member_13;
                let _e11652 = clamp(floor((_e11641.xy * _e11644.xy)), vec2<f32>(0f, 0f), (_e11649.xy - vec2<f32>(1f, 1f)));
                let _e11657 = global.member_12[2u];
                let _e11661 = global.member_12[3u];
                let _e11666 = global.member_13[2u];
                let _e11671 = global.member_13[1u];
                let _e11677 = global.member_13[0u];
                let _e11681 = u32(((((clamp(floor(((log2(max((dot(_e11634.xyz, _e1863) + _e11639), 0.000001f)) * _e11657) + _e11661)), 0f, (_e11666 - 1f)) * _e11671) + _e11652.y) * _e11677) + _e11652.x));
                let _e11688 = global_25.member[(_e11681 >> bitcast<u32>(2i))][(_e11681 & 3u)];
                let _e11689 = (_e11688 & 65535u);
                phi_45621_ = _e11592;
                phi_45584_ = _e11628;
                phi_45580_ = _e11689;
                loop {
                    let _e11693 = phi_45621_;
                    let _e11695 = phi_45584_;
                    let _e11697 = phi_45580_;
                    local_174 = _e11693;
                    local_175 = _e11695;
                    if (_e11697 < (_e11689 + (_e11688 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e11700 = (_e11697 / 3u);
                        let _e11707 = global_26.member[(_e11700 >> bitcast<u32>(2i))][(_e11700 & 3u)];
                        let _e11713 = ((_e11707 >> bitcast<u32>(((_e11697 - (_e11700 * 3u)) * 10u))) & 1023u);
                        let _e11716 = global_22.member[_e11713];
                        let _e11718 = (_e11716.xyz - _e1863);
                        let _e11719 = dot(_e11718, _e11718);
                        let _e11721 = (_e11719 * _e11716.w);
                        let _e11724 = clamp((1f - (_e11721 * _e11721)), 0f, 1f);
                        let _e11727 = (_e11718 * inverseSqrt(max(_e11719, 0.00000001f)));
                        let _e11730 = global_23.member[_e11713];
                        let _e11733 = global_24.member[_e11713];
                        let _e11741 = clamp(((dot(-(_e11727), _e11733.xyz) * _e11730.w) + _e11733.w), 0f, 1f);
                        let _e11749 = ((_e11730.xyz * ((((_e11724 * _e11724) * _e11741) * _e11741) / max(_e11719, 0.0001f))) * _e9723);
                        let _e11750 = dot(_e1870, _e11727);
                        let _e11766 = normalize((_e11727 + _e1865));
                        let _e11767 = clamp(_e11750, 0f, 1f);
                        let _e11775 = clamp(dot(_e1870, _e11766), 0f, 1f);
                        let _e11778 = (((_e11775 * _e11775) * -0.999976f) + 1f);
                        phi_45621_ = (_e11693 + (vec3(((max(((dot(_e8373, _e11727) * 0.65f) + (_e11750 * 0.35f)), 0f) * _e9703) + (max(((_e11750 + 0.3f) * 0.7692308f), 0f) * _e9701))) * _e11749));
                        phi_45584_ = (_e11695 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1865, _e11766), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e11778) * _e11778) * max(((_e11767 * _e11612) + (_e11594 * sqrt((((_e11767 * _e11767) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e11767) * _e11749));
                        phi_45580_ = (_e11697 + bitcast<u32>(1i));
                    }
                }
                let _e16104 = local_174;
                phi_45620_ = _e16104;
                let _e16107 = local_175;
                phi_45583_ = _e16107;
            }
            let _e11799 = phi_45620_;
            let _e11801 = phi_45583_;
            if _e9747 {
                let _e11813 = textureSample(global_13, global_14, (((vec2<f32>(_e11594, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_45581_ = _e11813.xy;
            } else {
                phi_45581_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e11594))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e11816 = phi_45581_;
            let _e11821 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e11816.x) + vec3(_e11816.y));
            let _e11825 = (_e11801 + ((_e11821 * _e11589) * mix(1f, _e9722, 0.7f)));
            phi_46561_ = _e11825;
            phi_45899_ = ((((_e9705 * _e2825) * _e11799) * (vec3<f32>(1f, 1f, 1f) - _e11821)) + _e11825);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2830 = global_27.member_3[1u];
                    let _e2833 = global_27.member_3[0u];
                    if ((_e2833 <= 0f) || (_e2830 <= 0f)) {
                        phi_44626_ = _e1855;
                        break;
                    }
                    let _e2837 = global_17;
                    let _e2838 = dpdx(_e2837);
                    let _e2839 = dpdy(_e2837);
                    let _e2843 = (max(length(_e2838), length(_e2839)) * _e2830);
                    let _e2845 = (1f - smoothstep(0.25f, 0.7f, _e2843));
                    if (_e2845 <= 0f) {
                        phi_44626_ = _e1855;
                        break;
                    }
                    let _e2847 = (_e2837 * _e2830);
                    let _e2848 = floor(_e2847);
                    let _e2849 = (_e2847 - _e2848);
                    let _e2853 = ((_e2849 * _e2849) * (vec3<f32>(3f, 3f, 3f) - (_e2849 * 2f)));
                    let _e2858 = bitcast<vec3<u32>>(vec3<i32>(_e2848));
                    let _e2867 = ((((_e2858.x * 1597334677u) ^ (_e2858.y * 3812015801u)) ^ (_e2858.z * 2798796415u)) * 1597334677u);
                    let _e2872 = f32(((_e2867 ^ (_e2867 >> bitcast<u32>(16i))) & 65535u));
                    let _e2873 = (_e2872 * 0.000015259022f);
                    let _e2876 = bitcast<vec3<u32>>(vec3<i32>((_e2848 + vec3<f32>(1f, 0f, 0f))));
                    let _e2885 = ((((_e2876.x * 1597334677u) ^ (_e2876.y * 3812015801u)) ^ (_e2876.z * 2798796415u)) * 1597334677u);
                    let _e2891 = (f32(((_e2885 ^ (_e2885 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e2894 = bitcast<vec3<u32>>(vec3<i32>((_e2848 + vec3<f32>(0f, 1f, 0f))));
                    let _e2903 = ((((_e2894.x * 1597334677u) ^ (_e2894.y * 3812015801u)) ^ (_e2894.z * 2798796415u)) * 1597334677u);
                    let _e2909 = (f32(((_e2903 ^ (_e2903 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e2912 = bitcast<vec3<u32>>(vec3<i32>((_e2848 + vec3<f32>(1f, 1f, 0f))));
                    let _e2921 = ((((_e2912.x * 1597334677u) ^ (_e2912.y * 3812015801u)) ^ (_e2912.z * 2798796415u)) * 1597334677u);
                    let _e2927 = (f32(((_e2921 ^ (_e2921 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e2930 = bitcast<vec3<u32>>(vec3<i32>((_e2848 + vec3<f32>(0f, 0f, 1f))));
                    let _e2939 = ((((_e2930.x * 1597334677u) ^ (_e2930.y * 3812015801u)) ^ (_e2930.z * 2798796415u)) * 1597334677u);
                    let _e2945 = (f32(((_e2939 ^ (_e2939 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e2948 = bitcast<vec3<u32>>(vec3<i32>((_e2848 + vec3<f32>(1f, 0f, 1f))));
                    let _e2957 = ((((_e2948.x * 1597334677u) ^ (_e2948.y * 3812015801u)) ^ (_e2948.z * 2798796415u)) * 1597334677u);
                    let _e2963 = (f32(((_e2957 ^ (_e2957 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e2966 = bitcast<vec3<u32>>(vec3<i32>((_e2848 + vec3<f32>(0f, 1f, 1f))));
                    let _e2975 = ((((_e2966.x * 1597334677u) ^ (_e2966.y * 3812015801u)) ^ (_e2966.z * 2798796415u)) * 1597334677u);
                    let _e2981 = (f32(((_e2975 ^ (_e2975 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e2984 = bitcast<vec3<u32>>(vec3<i32>((_e2848 + vec3<f32>(1f, 1f, 1f))));
                    let _e2993 = ((((_e2984.x * 1597334677u) ^ (_e2984.y * 3812015801u)) ^ (_e2984.z * 2798796415u)) * 1597334677u);
                    let _e3000 = (_e2891 - _e2873);
                    let _e3001 = (_e2909 - _e2873);
                    let _e3002 = (_e2945 - _e2873);
                    let _e3003 = (_e2873 - _e2891);
                    let _e3005 = ((_e3003 - _e2909) + _e2927);
                    let _e3008 = (((_e2873 - _e2909) - _e2945) + _e2981);
                    let _e3010 = ((_e3003 - _e2945) + _e2963);
                    let _e3018 = ((((((((_e2872 * -0.000015259022f) + _e2891) + _e2909) - _e2927) + _e2945) - _e2963) - _e2981) + (f32(((_e2993 ^ (_e2993 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e3028 = (_e3005 * _e2853.x);
                    let _e3031 = (_e3008 * _e2853.y);
                    let _e3034 = (_e3010 * _e2853.z);
                    let _e3038 = ((_e3018 * _e2853.x) * _e2853.y);
                    let _e3040 = (((((((_e2873 + (_e3000 * _e2853.x)) + (_e3001 * _e2853.y)) + (_e3002 * _e2853.z)) + (_e3028 * _e2853.y)) + (_e3031 * _e2853.z)) + (_e3034 * _e2853.x)) + (_e3038 * _e2853.z));
                    let _e3058 = (((_e2849 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e2849)) * vec3<f32>((((_e3000 + (_e3005 * _e2853.y)) + _e3034) + ((_e3018 * _e2853.y) * _e2853.z)), (((_e3001 + (_e3008 * _e2853.z)) + _e3028) + ((_e3018 * _e2853.z) * _e2853.x)), (((_e3002 + (_e3010 * _e2853.x)) + _e3031) + _e3038)));
                    let _e3063 = (1f - _e3040);
                    let _e3070 = ((_e2847 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e3071 = floor(_e3070);
                    let _e3072 = (_e3070 - _e3071);
                    let _e3076 = ((_e3072 * _e3072) * (vec3<f32>(3f, 3f, 3f) - (_e3072 * 2f)));
                    let _e3081 = bitcast<vec3<u32>>(vec3<i32>(_e3071));
                    let _e3090 = ((((_e3081.x * 1597334677u) ^ (_e3081.y * 3812015801u)) ^ (_e3081.z * 2798796415u)) * 1597334677u);
                    let _e3095 = f32(((_e3090 ^ (_e3090 >> bitcast<u32>(16i))) & 65535u));
                    let _e3096 = (_e3095 * 0.000015259022f);
                    let _e3099 = bitcast<vec3<u32>>(vec3<i32>((_e3071 + vec3<f32>(1f, 0f, 0f))));
                    let _e3108 = ((((_e3099.x * 1597334677u) ^ (_e3099.y * 3812015801u)) ^ (_e3099.z * 2798796415u)) * 1597334677u);
                    let _e3114 = (f32(((_e3108 ^ (_e3108 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e3117 = bitcast<vec3<u32>>(vec3<i32>((_e3071 + vec3<f32>(0f, 1f, 0f))));
                    let _e3126 = ((((_e3117.x * 1597334677u) ^ (_e3117.y * 3812015801u)) ^ (_e3117.z * 2798796415u)) * 1597334677u);
                    let _e3132 = (f32(((_e3126 ^ (_e3126 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e3135 = bitcast<vec3<u32>>(vec3<i32>((_e3071 + vec3<f32>(1f, 1f, 0f))));
                    let _e3144 = ((((_e3135.x * 1597334677u) ^ (_e3135.y * 3812015801u)) ^ (_e3135.z * 2798796415u)) * 1597334677u);
                    let _e3150 = (f32(((_e3144 ^ (_e3144 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e3153 = bitcast<vec3<u32>>(vec3<i32>((_e3071 + vec3<f32>(0f, 0f, 1f))));
                    let _e3162 = ((((_e3153.x * 1597334677u) ^ (_e3153.y * 3812015801u)) ^ (_e3153.z * 2798796415u)) * 1597334677u);
                    let _e3168 = (f32(((_e3162 ^ (_e3162 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e3171 = bitcast<vec3<u32>>(vec3<i32>((_e3071 + vec3<f32>(1f, 0f, 1f))));
                    let _e3180 = ((((_e3171.x * 1597334677u) ^ (_e3171.y * 3812015801u)) ^ (_e3171.z * 2798796415u)) * 1597334677u);
                    let _e3186 = (f32(((_e3180 ^ (_e3180 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e3189 = bitcast<vec3<u32>>(vec3<i32>((_e3071 + vec3<f32>(0f, 1f, 1f))));
                    let _e3198 = ((((_e3189.x * 1597334677u) ^ (_e3189.y * 3812015801u)) ^ (_e3189.z * 2798796415u)) * 1597334677u);
                    let _e3204 = (f32(((_e3198 ^ (_e3198 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e3207 = bitcast<vec3<u32>>(vec3<i32>((_e3071 + vec3<f32>(1f, 1f, 1f))));
                    let _e3216 = ((((_e3207.x * 1597334677u) ^ (_e3207.y * 3812015801u)) ^ (_e3207.z * 2798796415u)) * 1597334677u);
                    let _e3226 = (_e3096 - _e3114);
                    let _e3228 = ((_e3226 - _e3132) + _e3150);
                    let _e3231 = (((_e3096 - _e3132) - _e3168) + _e3204);
                    let _e3233 = ((_e3226 - _e3168) + _e3186);
                    let _e3241 = ((((((((_e3095 * -0.000015259022f) + _e3114) + _e3132) - _e3150) + _e3168) - _e3186) - _e3204) + (f32(((_e3216 ^ (_e3216 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e3267 = (((_e3072 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e3072)) * vec3<f32>(((((_e3114 - _e3096) + (_e3228 * _e3076.y)) + (_e3233 * _e3076.z)) + ((_e3241 * _e3076.y) * _e3076.z)), ((((_e3132 - _e3096) + (_e3231 * _e3076.z)) + (_e3228 * _e3076.x)) + ((_e3241 * _e3076.z) * _e3076.x)), ((((_e3168 - _e3096) + (_e3233 * _e3076.x)) + (_e3231 * _e3076.y)) + ((_e3241 * _e3076.x) * _e3076.y))));
                    let _e3281 = (((vec4<f32>(_e3040, _e3058.x, _e3058.y, _e3058.z).yzw * (((4f * _e3063) * _e3063) * _e3063)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e3267.x, _e3267.y, _e3267.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e2843 * 2.9f))))) * ((0.25f * _e2833) * _e2845));
                    let _e3284 = dpdx(_e1863);
                    let _e3285 = dpdy(_e1863);
                    let _e3286 = cross(_e3285, _e1855);
                    let _e3288 = dot(_e3284, _e3286);
                    let _e3289 = abs(_e3288);
                    if (_e3289 < 0.00000000000000000001f) {
                        phi_44626_ = _e1855;
                        break;
                    }
                    phi_44626_ = normalize(((_e1855 * _e3289) - (((_e3286 * dot(_e3281, _e2838)) + (cross(_e1855, _e3284) * dot(_e3281, _e2839))) * sign(_e3288))));
                    break;
                }
            }
            let _e3300 = phi_44626_;
            let _e3302 = max(dot(_e3300, _e1865), 0.0001f);
            let _e3306 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2825, vec3(_e2823));
            let _e3309 = global_27.member[3u];
            let _e3311 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e3309), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e3312 = (_e3309 > 0f);
            phi_25844_ = _e3312;
            if _e3312 {
                let _e3315 = global_27.member_1[0u];
                phi_25844_ = (_e3315 > 0f);
            }
            let _e3318 = phi_25844_;
            let _e3321 = global_27.member_1[3u];
            let _e3323 = (_e3318 && (_e3321 <= 0.5f));
            if _e3318 {
                let _e3326 = global_27.member_1[1u];
                phi_44627_ = _e3326;
            } else {
                phi_44627_ = 0f;
            }
            let _e3328 = phi_44627_;
            let _e3329 = (_e3328 > 0f);
            phi_44628_ = 0f;
            if (_e3323 || _e3329) {
                let _e3331 = fwidth(_e1870);
                let _e3333 = fwidth(_e1863);
                phi_44628_ = clamp((length(_e3331) / max(length(_e3333), 0.0000001f)), 0f, 400f);
            }
            let _e3339 = phi_44628_;
            let _e3340 = max(_e3339, 2f);
            if _e3323 {
                let _e3342 = global_27.member;
                let _e3346 = global_27.member_1[0u];
                phi_44629_ = 0i;
                loop {
                    let _e3351 = phi_44629_;
                    if (_e3351 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3355 = (((_e3342.xyz * (_e3346 * 0.5f)) * _e3339) * select(1.72f, 0.52f, (_e3351 == 0i)));
                        let _e3356 = (_e3355 * 1.3556262f);
                        local_3[_e3351] = cos(_e3356);
                        local_2[_e3351] = sin(_e3356);
                        let _e3361 = (_e3355 * 2.85697f);
                        local_1[_e3351] = cos(_e3361);
                        local[_e3351] = sin(_e3361);
                        phi_44629_ = (_e3351 + 1i);
                    }
                }
            }
            if _e3323 {
                phi_44635_ = normalize(mix(_e3300, _e1870, vec3(_e3311.x)));
            } else {
                phi_44635_ = _e3300;
            }
            let _e3372 = phi_44635_;
            if _e3323 {
                phi_44637_ = normalize(mix(_e3300, _e1870, vec3((_e3311.y * 0.6f))));
            } else {
                phi_44637_ = _e3300;
            }
            let _e3379 = phi_44637_;
            if _e3323 {
                phi_44639_ = normalize(mix(_e3300, _e1870, vec3((_e3311.z * 0.4f))));
            } else {
                phi_44639_ = _e3300;
            }
            let _e3386 = phi_44639_;
            let _e3388 = dot(_e3379, _e1859);
            let _e3390 = vec3<f32>(dot(_e3372, _e1859), _e3388, dot(_e3386, _e1859));
            if _e3323 {
                let _e3393 = clamp(_e3390, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e3397 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e3393 * _e3393)), vec3<f32>(0f, 0f, 0f)));
                phi_44641_ = vec3<f32>(0f, 0f, 0f);
                phi_44640_ = 0i;
                loop {
                    let _e3399 = phi_44641_;
                    let _e3401 = phi_44640_;
                    local_78 = _e3399;
                    if (_e3401 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3406 = local_3[_e3401];
                        let _e3409 = local_2[_e3401];
                        let _e3413 = local_3[_e3401];
                        let _e3415 = local_2[_e3401];
                        let _e3423 = local_1[_e3401];
                        let _e3426 = local[_e3401];
                        let _e3430 = local_1[_e3401];
                        let _e3432 = local[_e3401];
                        phi_44641_ = (_e3399 + ((((max(_e3393, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e3393 * _e3406) - (_e3397 * _e3409)), vec3<f32>(0f, 0f, 0f)) + max(((_e3393 * _e3413) + (_e3397 * _e3415)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e3393 * _e3423) - (_e3397 * _e3426)), vec3<f32>(0f, 0f, 0f)) + max(((_e3393 * _e3430) + (_e3397 * _e3432)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e3401 == 0i))));
                        phi_44640_ = (_e3401 + 1i);
                    }
                }
                let _e3446 = local_78;
                phi_44642_ = mix(max(_e3390, vec3<f32>(0f, 0f, 0f)), _e3446, _e3311);
            } else {
                phi_44642_ = vec3(max(_e3388, 0f));
            }
            let _e3449 = phi_44642_;
            let _e3451 = ((_e3449 * _e2657) * _e2648);
            switch bitcast<i32>(0u) {
                default: {
                    let _e3454 = clamp(dot(_e3300, _e1859), 0f, 1f);
                    if (_e3454 <= 0f) {
                        phi_44649_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e3457 = clamp(dot(_e3300, _e1867), 0f, 1f);
                    let _e3467 = global_27.member_2[0u];
                    let _e3469 = clamp((_e2821 * _e3467), 0.045f, 1f);
                    let _e3470 = (_e3469 * _e3469);
                    let _e3471 = (_e3470 * _e3470);
                    let _e3472 = (_e3457 * _e3457);
                    let _e3475 = ((_e3472 * (_e3471 - 1f)) + 1f);
                    let _e3479 = (_e3302 * _e3302);
                    let _e3480 = (1f - _e3471);
                    let _e3485 = (_e3454 * _e3454);
                    let _e3493 = ((_e3471 / ((3.1415927f * _e3475) * _e3475)) * (0.5f / max(((_e3454 * sqrt(((_e3479 * _e3480) + _e3471))) + (_e3302 * sqrt(((_e3485 * _e3480) + _e3471)))), 0.00001f)));
                    let _e3496 = global_27.member_2[3u];
                    phi_44648_ = _e3493;
                    if (_e3496 > 0.5f) {
                        let _e3500 = global_27.member_2[1u];
                        let _e3502 = clamp((_e2821 * _e3500), 0.045f, 1f);
                        let _e3503 = (_e3502 * _e3502);
                        let _e3504 = (_e3503 * _e3503);
                        let _e3507 = ((_e3472 * (_e3504 - 1f)) + 1f);
                        let _e3511 = (1f - _e3504);
                        let _e3526 = global_27.member_2[2u];
                        phi_44648_ = mix(_e3493, ((_e3504 / ((3.1415927f * _e3507) * _e3507)) * (0.5f / max(((_e3454 * sqrt(((_e3479 * _e3511) + _e3504))) + (_e3302 * sqrt(((_e3485 * _e3511) + _e3504)))), 0.00001f))), _e3526);
                    }
                    let _e3529 = phi_44648_;
                    phi_44649_ = ((_e3306 + ((vec3<f32>(1f, 1f, 1f) - _e3306) * pow((1f - clamp(dot(_e1865, _e1867), 0f, 1f)), 5f))) * ((_e3529 * 3.1415927f) * _e3454));
                    break;
                }
            }
            let _e3534 = phi_44649_;
            let _e3536 = ((_e3534 * _e2657) * _e2648);
            phi_25973_ = _e3329;
            if _e3329 {
                phi_25973_ = (dot(_e1870, _e1859) < 0.1f);
            }
            let _e3540 = phi_25973_;
            phi_25979_ = _e3540;
            if _e3540 {
                phi_25979_ = (_e2656 > 0f);
            }
            let _e3543 = phi_25979_;
            phi_44949_ = _e3451;
            if _e3543 {
                if _e1873 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e3579 = global.member_21[0u];
                            let _e3580 = i32(_e3579);
                            if ((_e1876 < 0.5f) || (_e3580 == 0i)) {
                                let _e3587 = global_27.member_1[1u];
                                let _e3590 = ((1200f / _e3340) / (0.6f + (6f * _e3587)));
                                let _e3592 = (-(_e3590) * _e3590);
                                phi_44729_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e3592 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e3592 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e3592 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e3592 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e3592 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e3592 * 0.13495277f))));
                                break;
                            }
                            let _e3617 = global.member_20;
                            let _e3622 = global.member_20[3u];
                            let _e3623 = (dot(_e3617.xyz, _e1863) + _e3622);
                            phi_44654_ = 0i;
                            loop {
                                let _e3625 = phi_44654_;
                                local_79 = _e3625;
                                local_80 = _e3625;
                                local_81 = _e3625;
                                local_82 = _e3625;
                                local_83 = _e3625;
                                local_89 = _e3625;
                                local_90 = _e3625;
                                let _e3627 = (_e3625 < (_e3580 - 1i));
                                phi_27664_ = _e3627;
                                if _e3627 {
                                    let _e3630 = global.member_16[_e3625];
                                    phi_27664_ = (_e3623 > _e3630);
                                }
                                let _e3633 = phi_27664_;
                                if _e3633 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_44654_ = (_e3625 + 1i);
                                }
                            }
                            let _e3637 = local_79;
                            let _e3639 = global.member_16[_e3637];
                            if (_e3623 > _e3639) {
                                let _e3644 = global_27.member_1[1u];
                                let _e3647 = ((1200f / _e3340) / (0.6f + (6f * _e3644)));
                                let _e3649 = (-(_e3647) * _e3647);
                                phi_44729_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e3649 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e3649 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e3649 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e3649 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e3649 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e3649 * 0.13495277f))));
                                break;
                            }
                            let _e3675 = local_80;
                            let _e3677 = global.member_18[_e3675];
                            let _e3681 = (_e1863 - (_e1870 * max((_e3677 * 2f), 0.004f)));
                            let _e3683 = (_e3681 + (_e1859 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e3687 = local_81;
                                    let _e3689 = global.member_14[_e3687];
                                    let _e3694 = (_e3689 * vec4<f32>(_e3683.x, _e3683.y, _e3683.z, 1f));
                                    let _e3696 = (_e3694.x < 0f);
                                    phi_27853_ = _e3696;
                                    local_88 = _e3689;
                                    local_91 = _e3689;
                                    local_92 = _e3689;
                                    local_93 = _e3689;
                                    if !(_e3696) {
                                        phi_27853_ = (_e3694.x > 1f);
                                    }
                                    let _e3700 = phi_27853_;
                                    phi_27860_ = _e3700;
                                    if !(_e3700) {
                                        phi_27860_ = (_e3694.y < 0f);
                                    }
                                    let _e3705 = phi_27860_;
                                    phi_27867_ = _e3705;
                                    if !(_e3705) {
                                        phi_27867_ = (_e3694.y > 1f);
                                    }
                                    let _e3710 = phi_27867_;
                                    if _e3710 {
                                        phi_44673_ = 1f;
                                        break;
                                    }
                                    let _e3712 = local_82;
                                    let _e3716 = local_83;
                                    let _e3722 = global.member_23;
                                    let _e3723 = _e3722.xy;
                                    let _e3724 = (vec2<f32>(f32((_e3712 & 1i)), f32((_e3716 >> bitcast<u32>(1i)))) * _e3723);
                                    let _e3726 = min(_e3694.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3730 = global.member_25[2u];
                                            local_84 = _e3730;
                                            if (_e3730 <= 0f) {
                                                let _e3734 = global.member_22[2u];
                                                phi_44656_ = _e3734;
                                                break;
                                            }
                                            let _e3737 = global.member_14[0i];
                                            let _e3757 = global.member_25[3u];
                                            phi_44656_ = max((_e3757 * (length(vec3<f32>(_e3689[0].x, _e3689[1].x, _e3689[2].x)) / length(vec3<f32>(_e3737[0].x, _e3737[1].x, _e3737[2].x)))), min(_e3757, 1f));
                                            break;
                                        }
                                    }
                                    let _e3762 = phi_44656_;
                                    let _e3765 = (_e3724 + (_e3694.xy * _e3723));
                                    let _e3767 = global.member_22;
                                    let _e3768 = _e3767.xy;
                                    let _e3769 = (_e3768 * 0.5f);
                                    let _e3770 = (_e3724 + _e3769);
                                    let _e3772 = ((_e3724 + _e3723) - _e3769);
                                    let _e3777 = vec4<f32>(_e3770.x, _e3770.y, _e3772.x, _e3772.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3780 = local_84;
                                            let _e3781 = i32(_e3780);
                                            if (_e3781 > 0i) {
                                                let _e3784 = global_3;
                                                let _e3788 = global.member_10[3u];
                                                let _e3796 = (fract((52.982918f * fract(dot((_e3784.xy + vec2((5.588238f * _e3788))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_44672_ = vec2<f32>(cos(_e3796), sin(_e3796));
                                                phi_44670_ = 0f;
                                                phi_44669_ = 0f;
                                                phi_44668_ = 0i;
                                                loop {
                                                    let _e3803 = phi_44672_;
                                                    let _e3805 = phi_44670_;
                                                    let _e3807 = phi_44669_;
                                                    let _e3809 = phi_44668_;
                                                    local_85 = _e3807;
                                                    local_86 = _e3805;
                                                    if (_e3809 < _e3781) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3813 = ((f32(_e3809) + 0.5f) * (1f / f32(_e3781)));
                                                        let _e3817 = (1f - (0.5f * _e3813));
                                                        let _e3822 = clamp((_e3765 + ((_e3803 * sqrt(_e3813)) * (_e3768 * _e3762))), _e3777.xy, _e3777.zw);
                                                        let _e3827 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3822.x, _e3822.y, _e3726).xy, _e3726);
                                                        phi_44672_ = vec2<f32>(((_e3803.x * -0.7373688f) - (_e3803.y * 0.6754903f)), ((_e3803.x * 0.6754903f) + (_e3803.y * -0.7373688f)));
                                                        phi_44670_ = (_e3805 + _e3817);
                                                        phi_44669_ = (_e3807 + (_e3817 * _e3827));
                                                        phi_44668_ = (_e3809 + 1i);
                                                    }
                                                }
                                                let _e3842 = local_85;
                                                let _e3844 = local_86;
                                                phi_44671_ = (_e3842 / _e3844);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3849 = global.member_22[2u];
                                                    let _e3850 = i32(_e3849);
                                                    if (_e3850 <= 0i) {
                                                        let _e3854 = clamp(_e3765, _e3777.xy, _e3777.zw);
                                                        let _e3859 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3854.x, _e3854.y, _e3726).xy, _e3726);
                                                        phi_44667_ = _e3859;
                                                        break;
                                                    }
                                                    let _e3861 = ((_e3765 / _e3768) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3862 = floor(_e3861);
                                                    let _e3863 = (_e3861 - _e3862);
                                                    let _e3865 = (_e3850 == 1i);
                                                    if _e3865 {
                                                        let _e3886 = (_e3863 * 2f);
                                                        local_32[0i] = (vec2<f32>(3f, 3f) - _e3886);
                                                        local_32[1i] = (vec2<f32>(1f, 1f) + _e3886);
                                                        let _e3892 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(2f, 2f) - _e3863) / _e3892) - vec2<f32>(1f, 1f));
                                                        let _e3896 = local_32[1i];
                                                        local_33[1i] = ((_e3863 / _e3896) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3866 = (_e3863 * 3f);
                                                        local_32[0i] = (vec2<f32>(4f, 4f) - _e3866);
                                                        local_32[1i] = vec2<f32>(7f, 7f);
                                                        local_32[2i] = (vec2<f32>(1f, 1f) + _e3866);
                                                        let _e3874 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(3f, 3f) - (_e3863 * 2f)) / _e3874) - vec2<f32>(2f, 2f));
                                                        let _e3879 = local_32[1i];
                                                        local_33[1i] = ((vec2<f32>(3f, 3f) + _e3863) / _e3879);
                                                        let _e3882 = local_32[2i];
                                                        local_33[2i] = ((_e3863 / _e3882) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3901 = select(3i, 2i, _e3865);
                                                    phi_44660_ = 0f;
                                                    phi_44657_ = 0i;
                                                    loop {
                                                        let _e3903 = phi_44660_;
                                                        let _e3905 = phi_44657_;
                                                        local_87 = _e3903;
                                                        if (_e3905 < _e3901) {
                                                            phi_44666_ = _e3903;
                                                            phi_44663_ = 0i;
                                                            loop {
                                                                let _e3908 = phi_44666_;
                                                                let _e3910 = phi_44663_;
                                                                local_154 = _e3908;
                                                                if (_e3910 < _e3901) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3914 = local_33[_e3910][0u];
                                                                    let _e3917 = local_33[_e3905][1u];
                                                                    let _e3923 = clamp((_e3768 * ((_e3862 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3914, _e3917))), _e3777.xy, _e3777.zw);
                                                                    let _e3926 = local_32[_e3910][0u];
                                                                    let _e3929 = local_32[_e3905][1u];
                                                                    let _e3935 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3923.x, _e3923.y, _e3726).xy, _e3726);
                                                                    phi_44666_ = (_e3908 + ((_e3926 * _e3929) * _e3935));
                                                                    phi_44663_ = (_e3910 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15803 = local_154;
                                                            phi_44660_ = _e15803;
                                                            phi_44657_ = (_e3905 + 1i);
                                                        }
                                                    }
                                                    let _e3941 = local_87;
                                                    phi_44667_ = (_e3941 * select(0.0069444445f, 0.0625f, _e3865));
                                                    break;
                                                }
                                            }
                                            let _e3944 = phi_44667_;
                                            phi_44671_ = _e3944;
                                            break;
                                        }
                                    }
                                    let _e3946 = phi_44671_;
                                    phi_44673_ = _e3946;
                                    break;
                                }
                            }
                            let _e3948 = phi_44673_;
                            if (_e3948 <= 0f) {
                                phi_44729_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_44676_ = vec3<f32>(1f, 1f, 1f);
                            phi_44675_ = vec3<f32>(0f, 0f, 0f);
                            phi_44674_ = 0i;
                            loop {
                                let _e3951 = phi_44676_;
                                let _e3953 = phi_44675_;
                                let _e3955 = phi_44674_;
                                local_158 = _e3953;
                                if (_e3955 < 4i) {
                                    local_34 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e3958 = local_34[_e3955];
                                    let _e3962 = global_27.member_1[1u];
                                    let _e3965 = ((_e3958 * 1000f) / (0.6f + (6f * _e3962)));
                                    let _e3967 = (-(_e3965) * _e3965);
                                    let _e3990 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e3967 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e3967 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e3967 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e3967 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e3967 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e3967 * 0.13495277f))));
                                    local_35 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e3993 = local_35[_e3955];
                                    let _e3995 = (_e3681 + (_e1859 * _e3993));
                                    local_155 = _e3990;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4002 = local_88;
                                            let _e4003 = (_e4002 * vec4<f32>(_e3995.x, _e3995.y, _e3995.z, 1f));
                                            let _e4005 = (_e4003.x < 0f);
                                            phi_28382_ = _e4005;
                                            if !(_e4005) {
                                                phi_28382_ = (_e4003.x > 1f);
                                            }
                                            let _e4009 = phi_28382_;
                                            phi_28389_ = _e4009;
                                            if !(_e4009) {
                                                phi_28389_ = (_e4003.y < 0f);
                                            }
                                            let _e4014 = phi_28389_;
                                            phi_28396_ = _e4014;
                                            if !(_e4014) {
                                                phi_28396_ = (_e4003.y > 1f);
                                            }
                                            let _e4019 = phi_28396_;
                                            if _e4019 {
                                                phi_44706_ = 1f;
                                                break;
                                            }
                                            let _e4021 = local_89;
                                            let _e4025 = local_90;
                                            let _e4031 = global.member_23;
                                            let _e4032 = _e4031.xy;
                                            let _e4033 = (vec2<f32>(f32((_e4021 & 1i)), f32((_e4025 >> bitcast<u32>(1i)))) * _e4032);
                                            let _e4035 = min(_e4003.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4039 = global.member_25[2u];
                                                    local_94 = _e4039;
                                                    if (_e4039 <= 0f) {
                                                        let _e4043 = global.member_22[2u];
                                                        phi_44689_ = _e4043;
                                                        break;
                                                    }
                                                    let _e4046 = global.member_14[0i];
                                                    let _e4048 = local_91;
                                                    let _e4052 = local_92;
                                                    let _e4056 = local_93;
                                                    let _e4072 = global.member_25[3u];
                                                    phi_44689_ = max((_e4072 * (length(vec3<f32>(_e4048[0].x, _e4052[1].x, _e4056[2].x)) / length(vec3<f32>(_e4046[0].x, _e4046[1].x, _e4046[2].x)))), min(_e4072, 1f));
                                                    break;
                                                }
                                            }
                                            let _e4077 = phi_44689_;
                                            let _e4080 = (_e4033 + (_e4003.xy * _e4032));
                                            let _e4082 = global.member_22;
                                            let _e4083 = _e4082.xy;
                                            let _e4084 = (_e4083 * 0.5f);
                                            let _e4085 = (_e4033 + _e4084);
                                            let _e4087 = ((_e4033 + _e4032) - _e4084);
                                            let _e4092 = vec4<f32>(_e4085.x, _e4085.y, _e4087.x, _e4087.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4095 = local_94;
                                                    let _e4096 = i32(_e4095);
                                                    if (_e4096 > 0i) {
                                                        let _e4099 = global_3;
                                                        let _e4103 = global.member_10[3u];
                                                        let _e4111 = (fract((52.982918f * fract(dot((_e4099.xy + vec2((5.588238f * _e4103))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_44705_ = vec2<f32>(cos(_e4111), sin(_e4111));
                                                        phi_44703_ = 0f;
                                                        phi_44702_ = 0f;
                                                        phi_44701_ = 0i;
                                                        loop {
                                                            let _e4118 = phi_44705_;
                                                            let _e4120 = phi_44703_;
                                                            let _e4122 = phi_44702_;
                                                            let _e4124 = phi_44701_;
                                                            local_95 = _e4122;
                                                            local_96 = _e4120;
                                                            if (_e4124 < _e4096) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4128 = ((f32(_e4124) + 0.5f) * (1f / f32(_e4096)));
                                                                let _e4132 = (1f - (0.5f * _e4128));
                                                                let _e4137 = clamp((_e4080 + ((_e4118 * sqrt(_e4128)) * (_e4083 * _e4077))), _e4092.xy, _e4092.zw);
                                                                let _e4142 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4137.x, _e4137.y, _e4035).xy, _e4035);
                                                                phi_44705_ = vec2<f32>(((_e4118.x * -0.7373688f) - (_e4118.y * 0.6754903f)), ((_e4118.x * 0.6754903f) + (_e4118.y * -0.7373688f)));
                                                                phi_44703_ = (_e4120 + _e4132);
                                                                phi_44702_ = (_e4122 + (_e4132 * _e4142));
                                                                phi_44701_ = (_e4124 + 1i);
                                                            }
                                                        }
                                                        let _e4157 = local_95;
                                                        let _e4159 = local_96;
                                                        phi_44704_ = (_e4157 / _e4159);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e4164 = global.member_22[2u];
                                                            let _e4165 = i32(_e4164);
                                                            if (_e4165 <= 0i) {
                                                                let _e4169 = clamp(_e4080, _e4092.xy, _e4092.zw);
                                                                let _e4174 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4169.x, _e4169.y, _e4035).xy, _e4035);
                                                                phi_44700_ = _e4174;
                                                                break;
                                                            }
                                                            let _e4176 = ((_e4080 / _e4083) + vec2<f32>(0.5f, 0.5f));
                                                            let _e4177 = floor(_e4176);
                                                            let _e4178 = (_e4176 - _e4177);
                                                            let _e4180 = (_e4165 == 1i);
                                                            if _e4180 {
                                                                let _e4201 = (_e4178 * 2f);
                                                                local_30[0i] = (vec2<f32>(3f, 3f) - _e4201);
                                                                local_30[1i] = (vec2<f32>(1f, 1f) + _e4201);
                                                                let _e4207 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(2f, 2f) - _e4178) / _e4207) - vec2<f32>(1f, 1f));
                                                                let _e4211 = local_30[1i];
                                                                local_31[1i] = ((_e4178 / _e4211) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e4181 = (_e4178 * 3f);
                                                                local_30[0i] = (vec2<f32>(4f, 4f) - _e4181);
                                                                local_30[1i] = vec2<f32>(7f, 7f);
                                                                local_30[2i] = (vec2<f32>(1f, 1f) + _e4181);
                                                                let _e4189 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(3f, 3f) - (_e4178 * 2f)) / _e4189) - vec2<f32>(2f, 2f));
                                                                let _e4194 = local_30[1i];
                                                                local_31[1i] = ((vec2<f32>(3f, 3f) + _e4178) / _e4194);
                                                                let _e4197 = local_30[2i];
                                                                local_31[2i] = ((_e4178 / _e4197) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e4216 = select(3i, 2i, _e4180);
                                                            phi_44693_ = 0f;
                                                            phi_44690_ = 0i;
                                                            loop {
                                                                let _e4218 = phi_44693_;
                                                                let _e4220 = phi_44690_;
                                                                local_97 = _e4218;
                                                                if (_e4220 < _e4216) {
                                                                    phi_44699_ = _e4218;
                                                                    phi_44696_ = 0i;
                                                                    loop {
                                                                        let _e4223 = phi_44699_;
                                                                        let _e4225 = phi_44696_;
                                                                        local_157 = _e4223;
                                                                        if (_e4225 < _e4216) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e4229 = local_31[_e4225][0u];
                                                                            let _e4232 = local_31[_e4220][1u];
                                                                            let _e4238 = clamp((_e4083 * ((_e4177 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4229, _e4232))), _e4092.xy, _e4092.zw);
                                                                            let _e4241 = local_30[_e4225][0u];
                                                                            let _e4244 = local_30[_e4220][1u];
                                                                            let _e4250 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4238.x, _e4238.y, _e4035).xy, _e4035);
                                                                            phi_44699_ = (_e4223 + ((_e4241 * _e4244) * _e4250));
                                                                            phi_44696_ = (_e4225 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e15837 = local_157;
                                                                    phi_44693_ = _e15837;
                                                                    phi_44690_ = (_e4220 + 1i);
                                                                }
                                                            }
                                                            let _e4256 = local_97;
                                                            phi_44700_ = (_e4256 * select(0.0069444445f, 0.0625f, _e4180));
                                                            break;
                                                        }
                                                    }
                                                    let _e4259 = phi_44700_;
                                                    phi_44704_ = _e4259;
                                                    break;
                                                }
                                            }
                                            let _e4261 = phi_44704_;
                                            phi_44706_ = _e4261;
                                            break;
                                        }
                                    }
                                    let _e4263 = phi_44706_;
                                    local_156 = (_e3953 + ((_e3951 - _e3990) * _e4263));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e15813 = local_155;
                                    phi_44676_ = _e15813;
                                    let _e15816 = local_156;
                                    phi_44675_ = _e15816;
                                    phi_44674_ = (_e3955 + 1i);
                                }
                            }
                            let _e15847 = local_158;
                            phi_44729_ = _e15847;
                            break;
                        }
                    }
                    let _e4268 = phi_44729_;
                    phi_44730_ = _e4268;
                } else {
                    let _e3547 = global_27.member_1[1u];
                    let _e3550 = ((1200f / _e3340) / (0.6f + (6f * _e3547)));
                    let _e3552 = (-(_e3550) * _e3550);
                    phi_44730_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e3552 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e3552 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e3552 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e3552 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e3552 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e3552 * 0.13495277f))));
                }
                let _e4270 = phi_44730_;
                let _e4271 = dot(_e1870, _e1859);
                phi_44949_ = (_e3451 + ((_e4270 * _e2657) * (((smoothstep(0.1f, -0.3f, _e4271) * clamp((0.3f - _e4271), 0f, 1f)) * _e3328) * 2f)));
            }
            let _e4282 = phi_44949_;
            let _e4285 = global.member_13[3u];
            phi_44983_ = _e3536;
            phi_44948_ = _e4282;
            if (_e4285 > 0.5f) {
                let _e4288 = global.member_11;
                let _e4293 = global.member_11[3u];
                let _e4295 = global_3;
                let _e4296 = _e4295.xy;
                let _e4298 = global.member_12;
                let _e4303 = global.member_13;
                let _e4306 = clamp(floor((_e4296 * _e4298.xy)), vec2<f32>(0f, 0f), (_e4303.xy - vec2<f32>(1f, 1f)));
                let _e4311 = global.member_12[2u];
                let _e4315 = global.member_12[3u];
                let _e4320 = global.member_13[2u];
                let _e4325 = global.member_13[1u];
                let _e4331 = global.member_13[0u];
                let _e4335 = u32(((((clamp(floor(((log2(max((dot(_e4288.xyz, _e1863) + _e4293), 0.000001f)) * _e4311) + _e4315)), 0f, (_e4320 - 1f)) * _e4325) + _e4306.y) * _e4331) + _e4306.x));
                let _e4342 = global_25.member[(_e4335 >> bitcast<u32>(2i))][(_e4335 & 3u)];
                let _e4343 = (_e4342 & 65535u);
                phi_45014_ = _e3536;
                phi_44950_ = _e4282;
                phi_44762_ = _e4343;
                loop {
                    let _e4347 = phi_45014_;
                    let _e4349 = phi_44950_;
                    let _e4351 = phi_44762_;
                    local_170 = _e4347;
                    local_171 = _e4349;
                    if (_e4351 < (_e4343 + (_e4342 >> bitcast<u32>(16i)))) {
                        let _e4354 = (_e4351 / 3u);
                        let _e4361 = global_26.member[(_e4354 >> bitcast<u32>(2i))][(_e4354 & 3u)];
                        let _e4367 = ((_e4361 >> bitcast<u32>(((_e4351 - (_e4354 * 3u)) * 10u))) & 1023u);
                        let _e4370 = global_22.member[_e4367];
                        let _e4372 = (_e4370.xyz - _e1863);
                        let _e4373 = dot(_e4372, _e4372);
                        let _e4375 = (_e4373 * _e4370.w);
                        let _e4378 = clamp((1f - (_e4375 * _e4375)), 0f, 1f);
                        let _e4381 = (_e4372 * inverseSqrt(max(_e4373, 0.00000001f)));
                        let _e4384 = global_23.member[_e4367];
                        let _e4387 = global_24.member[_e4367];
                        let _e4395 = clamp(((dot(-(_e4381), _e4387.xyz) * _e4384.w) + _e4387.w), 0f, 1f);
                        let _e4402 = (_e4384.xyz * ((((_e4378 * _e4378) * _e4395) * _e4395) / max(_e4373, 0.0001f)));
                        if _e1873 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e4406 = global.member_21[2u];
                                    let _e4407 = u32(_e4406);
                                    if (_e4367 < _e4407) {
                                        let _e4411 = global.member_26[_e4367];
                                        let _e4414 = global.member_15[_e4367];
                                        let _e4423 = (_e4411.z * max((_e4414 * vec4<f32>(_e1863.x, _e1863.y, _e1863.z, 1f)).w, 0f));
                                        let _e4426 = global.member_25[0u];
                                        let _e4432 = global.member_25[1u];
                                        let _e4435 = ((_e1863 + (_e1870 * (_e4423 * _e4426))) + (_e4381 * (_e4423 * _e4432)));
                                        let _e4440 = (_e4414 * vec4<f32>(_e4435.x, _e4435.y, _e4435.z, 1f));
                                        if (_e4440.w <= 0f) {
                                            phi_45077_ = 1f;
                                            break;
                                        }
                                        let _e4445 = (_e4440.xyz / vec3(_e4440.w));
                                        let _e4447 = (_e4445.x < 0f);
                                        phi_29141_ = _e4447;
                                        if !(_e4447) {
                                            phi_29141_ = (_e4445.x > 1f);
                                        }
                                        let _e4451 = phi_29141_;
                                        phi_29148_ = _e4451;
                                        if !(_e4451) {
                                            phi_29148_ = (_e4445.y < 0f);
                                        }
                                        let _e4456 = phi_29148_;
                                        phi_29155_ = _e4456;
                                        if !(_e4456) {
                                            phi_29155_ = (_e4445.y > 1f);
                                        }
                                        let _e4461 = phi_29155_;
                                        phi_29162_ = _e4461;
                                        if !(_e4461) {
                                            phi_29162_ = (_e4445.z > 1f);
                                        }
                                        let _e4466 = phi_29162_;
                                        if _e4466 {
                                            phi_45077_ = 1f;
                                            break;
                                        }
                                        let _e4469 = _e4411.xy;
                                        let _e4471 = global.member_23;
                                        let _e4472 = _e4471.zw;
                                        let _e4475 = global.member_25[3u];
                                        let _e4477 = (_e4469 + (_e4445.xy * _e4472));
                                        let _e4479 = global.member_22;
                                        let _e4480 = _e4479.xy;
                                        let _e4481 = (_e4480 * 0.5f);
                                        let _e4482 = (_e4469 + _e4481);
                                        let _e4484 = ((_e4469 + _e4472) - _e4481);
                                        let _e4489 = vec4<f32>(_e4482.x, _e4482.y, _e4484.x, _e4484.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4493 = global.member_25[2u];
                                                let _e4494 = i32(_e4493);
                                                if (_e4494 > 0i) {
                                                    let _e4499 = global.member_10[3u];
                                                    let _e4507 = (fract((52.982918f * fract(dot((_e4296 + vec2((5.588238f * _e4499))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_45076_ = vec2<f32>(cos(_e4507), sin(_e4507));
                                                    phi_45074_ = 0f;
                                                    phi_45073_ = 0f;
                                                    phi_45072_ = 0i;
                                                    loop {
                                                        let _e4514 = phi_45076_;
                                                        let _e4516 = phi_45074_;
                                                        let _e4518 = phi_45073_;
                                                        let _e4520 = phi_45072_;
                                                        local_98 = _e4518;
                                                        local_99 = _e4516;
                                                        if (_e4520 < _e4494) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4524 = ((f32(_e4520) + 0.5f) * (1f / f32(_e4494)));
                                                            let _e4528 = (1f - (0.5f * _e4524));
                                                            let _e4533 = clamp((_e4477 + ((_e4514 * sqrt(_e4524)) * (_e4480 * _e4475))), _e4489.xy, _e4489.zw);
                                                            let _e4538 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4533.x, _e4533.y, _e4445.z).xy, _e4445.z);
                                                            phi_45076_ = vec2<f32>(((_e4514.x * -0.7373688f) - (_e4514.y * 0.6754903f)), ((_e4514.x * 0.6754903f) + (_e4514.y * -0.7373688f)));
                                                            phi_45074_ = (_e4516 + _e4528);
                                                            phi_45073_ = (_e4518 + (_e4528 * _e4538));
                                                            phi_45072_ = (_e4520 + 1i);
                                                        }
                                                    }
                                                    let _e4553 = local_98;
                                                    let _e4555 = local_99;
                                                    phi_45075_ = (_e4553 / _e4555);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e4560 = global.member_22[2u];
                                                        let _e4561 = i32(_e4560);
                                                        if (_e4561 <= 0i) {
                                                            let _e4565 = clamp(_e4477, _e4489.xy, _e4489.zw);
                                                            let _e4570 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4565.x, _e4565.y, _e4445.z).xy, _e4445.z);
                                                            phi_45071_ = _e4570;
                                                            break;
                                                        }
                                                        let _e4572 = ((_e4477 / _e4480) + vec2<f32>(0.5f, 0.5f));
                                                        let _e4573 = floor(_e4572);
                                                        let _e4574 = (_e4572 - _e4573);
                                                        let _e4576 = (_e4561 == 1i);
                                                        if _e4576 {
                                                            let _e4597 = (_e4574 * 2f);
                                                            local_26[0i] = (vec2<f32>(3f, 3f) - _e4597);
                                                            local_26[1i] = (vec2<f32>(1f, 1f) + _e4597);
                                                            let _e4603 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(2f, 2f) - _e4574) / _e4603) - vec2<f32>(1f, 1f));
                                                            let _e4607 = local_26[1i];
                                                            local_27[1i] = ((_e4574 / _e4607) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e4577 = (_e4574 * 3f);
                                                            local_26[0i] = (vec2<f32>(4f, 4f) - _e4577);
                                                            local_26[1i] = vec2<f32>(7f, 7f);
                                                            local_26[2i] = (vec2<f32>(1f, 1f) + _e4577);
                                                            let _e4585 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(3f, 3f) - (_e4574 * 2f)) / _e4585) - vec2<f32>(2f, 2f));
                                                            let _e4590 = local_26[1i];
                                                            local_27[1i] = ((vec2<f32>(3f, 3f) + _e4574) / _e4590);
                                                            let _e4593 = local_26[2i];
                                                            local_27[2i] = ((_e4574 / _e4593) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e4612 = select(3i, 2i, _e4576);
                                                        phi_45064_ = 0f;
                                                        phi_45061_ = 0i;
                                                        loop {
                                                            let _e4614 = phi_45064_;
                                                            let _e4616 = phi_45061_;
                                                            local_100 = _e4614;
                                                            if (_e4616 < _e4612) {
                                                                phi_45070_ = _e4614;
                                                                phi_45067_ = 0i;
                                                                loop {
                                                                    let _e4619 = phi_45070_;
                                                                    let _e4621 = phi_45067_;
                                                                    local_161 = _e4619;
                                                                    if (_e4621 < _e4612) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e4625 = local_27[_e4621][0u];
                                                                        let _e4628 = local_27[_e4616][1u];
                                                                        let _e4634 = clamp((_e4480 * ((_e4573 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4625, _e4628))), _e4489.xy, _e4489.zw);
                                                                        let _e4637 = local_26[_e4621][0u];
                                                                        let _e4640 = local_26[_e4616][1u];
                                                                        let _e4646 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4634.x, _e4634.y, _e4445.z).xy, _e4445.z);
                                                                        phi_45070_ = (_e4619 + ((_e4637 * _e4640) * _e4646));
                                                                        phi_45067_ = (_e4621 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e15869 = local_161;
                                                                phi_45064_ = _e15869;
                                                                phi_45061_ = (_e4616 + 1i);
                                                            }
                                                        }
                                                        let _e4652 = local_100;
                                                        phi_45071_ = (_e4652 * select(0.0069444445f, 0.0625f, _e4576));
                                                        break;
                                                    }
                                                }
                                                let _e4655 = phi_45071_;
                                                phi_45075_ = _e4655;
                                                break;
                                            }
                                        }
                                        let _e4657 = phi_45075_;
                                        phi_45077_ = _e4657;
                                        break;
                                    }
                                    let _e4658 = (_e4367 - _e4407);
                                    let _e4661 = global.member_21[3u];
                                    if (_e4658 >= u32(_e4661)) {
                                        phi_45077_ = 1f;
                                        break;
                                    }
                                    let _e4666 = global.member_27[_e4658];
                                    let _e4669 = global.member_28[_e4658];
                                    let _e4671 = _e4666.xyz;
                                    let _e4674 = (_e4666.w * length((_e1863 - _e4671)));
                                    let _e4677 = global.member_25[0u];
                                    let _e4683 = global.member_25[1u];
                                    let _e4687 = (((_e1863 + (_e1870 * (_e4674 * _e4677))) + (_e4381 * (_e4674 * _e4683))) - _e4671);
                                    let _e4688 = abs(_e4687);
                                    let _e4691 = (_e4688.x >= _e4688.y);
                                    phi_29234_ = _e4691;
                                    if _e4691 {
                                        phi_29234_ = (_e4688.x >= _e4688.z);
                                    }
                                    let _e4695 = phi_29234_;
                                    if _e4695 {
                                        phi_45043_ = select(1i, 0i, (_e4687.x > 0f));
                                        phi_45041_ = _e4688.x;
                                    } else {
                                        let _e4697 = (_e4688.y >= _e4688.z);
                                        if _e4697 {
                                            phi_45044_ = select(3i, 2i, (_e4687.y > 0f));
                                        } else {
                                            phi_45044_ = select(5i, 4i, (_e4687.z > 0f));
                                        }
                                        let _e4705 = phi_45044_;
                                        phi_45043_ = _e4705;
                                        phi_45041_ = select(_e4688.z, _e4688.y, _e4697);
                                    }
                                    let _e4711 = phi_45043_;
                                    let _e4713 = phi_45041_;
                                    if (_e4713 <= 0f) {
                                        phi_45077_ = 1f;
                                        break;
                                    }
                                    local_28 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e4716 = local_28[_e4711];
                                    local_29 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e4719 = local_29[_e4711];
                                    let _e4724 = global.member_24[2u];
                                    let _e4727 = (vec2<f32>(dot(_e4687, _e4716), dot(_e4687, _e4719)) / vec2((_e4713 * _e4724)));
                                    let _e4731 = (_e4669.z + (_e4669.w / _e4713));
                                    if (_e4731 > 1f) {
                                        phi_45077_ = 1f;
                                        break;
                                    }
                                    let _e4746 = global.member_24;
                                    let _e4747 = _e4746.xy;
                                    let _e4749 = (_e4669.xy + (vec2<f32>(f32((_e4711 - (i32(floor((f32(_e4711) / f32(3i)))) * 3i))), f32((_e4711 / 3i))) * _e4747));
                                    let _e4759 = global.member_25[3u];
                                    let _e4761 = (_e4749 + (vec2<f32>((0.5f + (0.5f * _e4727.x)), (0.5f - (0.5f * _e4727.y))) * _e4747));
                                    let _e4763 = global.member_22;
                                    let _e4764 = _e4763.xy;
                                    let _e4765 = (_e4764 * 0.5f);
                                    let _e4766 = (_e4749 + _e4765);
                                    let _e4768 = ((_e4749 + _e4747) - _e4765);
                                    let _e4773 = vec4<f32>(_e4766.x, _e4766.y, _e4768.x, _e4768.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4777 = global.member_25[2u];
                                            let _e4778 = i32(_e4777);
                                            if (_e4778 > 0i) {
                                                let _e4783 = global.member_10[3u];
                                                let _e4791 = (fract((52.982918f * fract(dot((_e4296 + vec2((5.588238f * _e4783))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_45060_ = vec2<f32>(cos(_e4791), sin(_e4791));
                                                phi_45058_ = 0f;
                                                phi_45057_ = 0f;
                                                phi_45056_ = 0i;
                                                loop {
                                                    let _e4798 = phi_45060_;
                                                    let _e4800 = phi_45058_;
                                                    let _e4802 = phi_45057_;
                                                    let _e4804 = phi_45056_;
                                                    local_101 = _e4802;
                                                    local_102 = _e4800;
                                                    if (_e4804 < _e4778) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4808 = ((f32(_e4804) + 0.5f) * (1f / f32(_e4778)));
                                                        let _e4812 = (1f - (0.5f * _e4808));
                                                        let _e4817 = clamp((_e4761 + ((_e4798 * sqrt(_e4808)) * (_e4764 * _e4759))), _e4773.xy, _e4773.zw);
                                                        let _e4822 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4817.x, _e4817.y, _e4731).xy, _e4731);
                                                        phi_45060_ = vec2<f32>(((_e4798.x * -0.7373688f) - (_e4798.y * 0.6754903f)), ((_e4798.x * 0.6754903f) + (_e4798.y * -0.7373688f)));
                                                        phi_45058_ = (_e4800 + _e4812);
                                                        phi_45057_ = (_e4802 + (_e4812 * _e4822));
                                                        phi_45056_ = (_e4804 + 1i);
                                                    }
                                                }
                                                let _e4837 = local_101;
                                                let _e4839 = local_102;
                                                phi_45059_ = (_e4837 / _e4839);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4844 = global.member_22[2u];
                                                    let _e4845 = i32(_e4844);
                                                    if (_e4845 <= 0i) {
                                                        let _e4849 = clamp(_e4761, _e4773.xy, _e4773.zw);
                                                        let _e4854 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4849.x, _e4849.y, _e4731).xy, _e4731);
                                                        phi_45055_ = _e4854;
                                                        break;
                                                    }
                                                    let _e4856 = ((_e4761 / _e4764) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4857 = floor(_e4856);
                                                    let _e4858 = (_e4856 - _e4857);
                                                    let _e4860 = (_e4845 == 1i);
                                                    if _e4860 {
                                                        let _e4881 = (_e4858 * 2f);
                                                        local_24[0i] = (vec2<f32>(3f, 3f) - _e4881);
                                                        local_24[1i] = (vec2<f32>(1f, 1f) + _e4881);
                                                        let _e4887 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(2f, 2f) - _e4858) / _e4887) - vec2<f32>(1f, 1f));
                                                        let _e4891 = local_24[1i];
                                                        local_25[1i] = ((_e4858 / _e4891) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4861 = (_e4858 * 3f);
                                                        local_24[0i] = (vec2<f32>(4f, 4f) - _e4861);
                                                        local_24[1i] = vec2<f32>(7f, 7f);
                                                        local_24[2i] = (vec2<f32>(1f, 1f) + _e4861);
                                                        let _e4869 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(3f, 3f) - (_e4858 * 2f)) / _e4869) - vec2<f32>(2f, 2f));
                                                        let _e4874 = local_24[1i];
                                                        local_25[1i] = ((vec2<f32>(3f, 3f) + _e4858) / _e4874);
                                                        let _e4877 = local_24[2i];
                                                        local_25[2i] = ((_e4858 / _e4877) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4896 = select(3i, 2i, _e4860);
                                                    phi_45048_ = 0f;
                                                    phi_45045_ = 0i;
                                                    loop {
                                                        let _e4898 = phi_45048_;
                                                        let _e4900 = phi_45045_;
                                                        local_103 = _e4898;
                                                        if (_e4900 < _e4896) {
                                                            phi_45054_ = _e4898;
                                                            phi_45051_ = 0i;
                                                            loop {
                                                                let _e4903 = phi_45054_;
                                                                let _e4905 = phi_45051_;
                                                                local_162 = _e4903;
                                                                if (_e4905 < _e4896) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4909 = local_25[_e4905][0u];
                                                                    let _e4912 = local_25[_e4900][1u];
                                                                    let _e4918 = clamp((_e4764 * ((_e4857 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4909, _e4912))), _e4773.xy, _e4773.zw);
                                                                    let _e4921 = local_24[_e4905][0u];
                                                                    let _e4924 = local_24[_e4900][1u];
                                                                    let _e4930 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4918.x, _e4918.y, _e4731).xy, _e4731);
                                                                    phi_45054_ = (_e4903 + ((_e4921 * _e4924) * _e4930));
                                                                    phi_45051_ = (_e4905 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15888 = local_162;
                                                            phi_45048_ = _e15888;
                                                            phi_45045_ = (_e4900 + 1i);
                                                        }
                                                    }
                                                    let _e4936 = local_103;
                                                    phi_45055_ = (_e4936 * select(0.0069444445f, 0.0625f, _e4860));
                                                    break;
                                                }
                                            }
                                            let _e4939 = phi_45055_;
                                            phi_45059_ = _e4939;
                                            break;
                                        }
                                    }
                                    let _e4941 = phi_45059_;
                                    phi_45077_ = _e4941;
                                    break;
                                }
                            }
                            let _e4943 = phi_45077_;
                            phi_45078_ = _e4943;
                        } else {
                            phi_45078_ = 1f;
                        }
                        let _e4945 = phi_45078_;
                        let _e4947 = dot(_e3379, _e4381);
                        let _e4949 = vec3<f32>(dot(_e3372, _e4381), _e4947, dot(_e3386, _e4381));
                        if _e3323 {
                            let _e4952 = clamp(_e4949, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e4956 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e4952 * _e4952)), vec3<f32>(0f, 0f, 0f)));
                            phi_45080_ = vec3<f32>(0f, 0f, 0f);
                            phi_45079_ = 0i;
                            loop {
                                let _e4958 = phi_45080_;
                                let _e4960 = phi_45079_;
                                local_104 = _e4958;
                                if (_e4960 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e4965 = local_3[_e4960];
                                    let _e4968 = local_2[_e4960];
                                    let _e4972 = local_3[_e4960];
                                    let _e4974 = local_2[_e4960];
                                    let _e4982 = local_1[_e4960];
                                    let _e4985 = local[_e4960];
                                    let _e4989 = local_1[_e4960];
                                    let _e4991 = local[_e4960];
                                    phi_45080_ = (_e4958 + ((((max(_e4952, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e4952 * _e4965) - (_e4956 * _e4968)), vec3<f32>(0f, 0f, 0f)) + max(((_e4952 * _e4972) + (_e4956 * _e4974)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e4952 * _e4982) - (_e4956 * _e4985)), vec3<f32>(0f, 0f, 0f)) + max(((_e4952 * _e4989) + (_e4956 * _e4991)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e4960 == 0i))));
                                    phi_45079_ = (_e4960 + 1i);
                                }
                            }
                            let _e5005 = local_104;
                            phi_45081_ = mix(max(_e4949, vec3<f32>(0f, 0f, 0f)), _e5005, _e3311);
                        } else {
                            phi_45081_ = vec3(max(_e4947, 0f));
                        }
                        let _e5008 = phi_45081_;
                        let _e5011 = (_e4349 + ((_e5008 * _e4402) * _e4945));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5014 = normalize((_e4381 + _e1865));
                                let _e5016 = clamp(dot(_e3300, _e4381), 0f, 1f);
                                if (_e5016 <= 0f) {
                                    phi_45129_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e5019 = clamp(dot(_e3300, _e5014), 0f, 1f);
                                let _e5029 = global_27.member_2[0u];
                                let _e5031 = clamp((_e2821 * _e5029), 0.045f, 1f);
                                let _e5032 = (_e5031 * _e5031);
                                let _e5033 = (_e5032 * _e5032);
                                let _e5034 = (_e5019 * _e5019);
                                let _e5037 = ((_e5034 * (_e5033 - 1f)) + 1f);
                                let _e5041 = (_e3302 * _e3302);
                                let _e5042 = (1f - _e5033);
                                let _e5047 = (_e5016 * _e5016);
                                let _e5055 = ((_e5033 / ((3.1415927f * _e5037) * _e5037)) * (0.5f / max(((_e5016 * sqrt(((_e5041 * _e5042) + _e5033))) + (_e3302 * sqrt(((_e5047 * _e5042) + _e5033)))), 0.00001f)));
                                let _e5058 = global_27.member_2[3u];
                                phi_45128_ = _e5055;
                                if (_e5058 > 0.5f) {
                                    let _e5062 = global_27.member_2[1u];
                                    let _e5064 = clamp((_e2821 * _e5062), 0.045f, 1f);
                                    let _e5065 = (_e5064 * _e5064);
                                    let _e5066 = (_e5065 * _e5065);
                                    let _e5069 = ((_e5034 * (_e5066 - 1f)) + 1f);
                                    let _e5073 = (1f - _e5066);
                                    let _e5088 = global_27.member_2[2u];
                                    phi_45128_ = mix(_e5055, ((_e5066 / ((3.1415927f * _e5069) * _e5069)) * (0.5f / max(((_e5016 * sqrt(((_e5041 * _e5073) + _e5066))) + (_e3302 * sqrt(((_e5047 * _e5073) + _e5066)))), 0.00001f))), _e5088);
                                }
                                let _e5091 = phi_45128_;
                                phi_45129_ = ((_e3306 + ((vec3<f32>(1f, 1f, 1f) - _e3306) * pow((1f - clamp(dot(_e1865, _e5014), 0f, 1f)), 5f))) * ((_e5091 * 3.1415927f) * _e5016));
                                break;
                            }
                        }
                        let _e5096 = phi_45129_;
                        local_159 = (_e4347 + ((_e5096 * _e4402) * _e4945));
                        phi_26091_ = _e3329;
                        if _e3329 {
                            phi_26091_ = (dot(_e1870, _e4381) < 0.1f);
                        }
                        let _e5103 = phi_26091_;
                        phi_47128_ = _e5011;
                        if _e5103 {
                            if _e1873 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e5139 = global.member_21[2u];
                                        let _e5142 = global.member_21[3u];
                                        if (_e4367 >= u32((_e5139 + _e5142))) {
                                            let _e5149 = global_27.member_1[1u];
                                            let _e5152 = ((1200f / _e3340) / (0.6f + (6f * _e5149)));
                                            let _e5154 = (-(_e5152) * _e5152);
                                            phi_45272_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5154 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5154 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5154 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5154 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5154 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5154 * 0.13495277f))));
                                            break;
                                        }
                                        let _e5179 = (_e1863 - (_e1870 * 0.004f));
                                        let _e5181 = (_e5179 + (_e4381 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e5183 = u32(_e5139);
                                                let _e5184 = (_e4367 < _e5183);
                                                local_111 = _e5184;
                                                local_115 = _e5183;
                                                if _e5184 {
                                                    let _e5187 = global.member_26[_e4367];
                                                    let _e5190 = global.member_15[_e4367];
                                                    let _e5199 = (_e5187.z * max((_e5190 * vec4<f32>(_e5181.x, _e5181.y, _e5181.z, 1f)).w, 0f));
                                                    let _e5202 = global.member_25[0u];
                                                    let _e5208 = global.member_25[1u];
                                                    let _e5211 = ((_e5181 + (_e1870 * (_e5199 * _e5202))) + (_e4381 * (_e5199 * _e5208)));
                                                    let _e5216 = (_e5190 * vec4<f32>(_e5211.x, _e5211.y, _e5211.z, 1f));
                                                    if (_e5216.w <= 0f) {
                                                        phi_45191_ = 1f;
                                                        break;
                                                    }
                                                    let _e5221 = (_e5216.xyz / vec3(_e5216.w));
                                                    let _e5223 = (_e5221.x < 0f);
                                                    phi_30608_ = _e5223;
                                                    if !(_e5223) {
                                                        phi_30608_ = (_e5221.x > 1f);
                                                    }
                                                    let _e5227 = phi_30608_;
                                                    phi_30615_ = _e5227;
                                                    if !(_e5227) {
                                                        phi_30615_ = (_e5221.y < 0f);
                                                    }
                                                    let _e5232 = phi_30615_;
                                                    phi_30622_ = _e5232;
                                                    if !(_e5232) {
                                                        phi_30622_ = (_e5221.y > 1f);
                                                    }
                                                    let _e5237 = phi_30622_;
                                                    phi_30629_ = _e5237;
                                                    if !(_e5237) {
                                                        phi_30629_ = (_e5221.z > 1f);
                                                    }
                                                    let _e5242 = phi_30629_;
                                                    if _e5242 {
                                                        phi_45191_ = 1f;
                                                        break;
                                                    }
                                                    let _e5245 = _e5187.xy;
                                                    let _e5247 = global.member_23;
                                                    let _e5248 = _e5247.zw;
                                                    let _e5251 = global.member_25[3u];
                                                    let _e5253 = (_e5245 + (_e5221.xy * _e5248));
                                                    let _e5255 = global.member_22;
                                                    let _e5256 = _e5255.xy;
                                                    let _e5257 = (_e5256 * 0.5f);
                                                    let _e5258 = (_e5245 + _e5257);
                                                    let _e5260 = ((_e5245 + _e5248) - _e5257);
                                                    let _e5265 = vec4<f32>(_e5258.x, _e5258.y, _e5260.x, _e5260.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e5269 = global.member_25[2u];
                                                            let _e5270 = i32(_e5269);
                                                            if (_e5270 > 0i) {
                                                                let _e5275 = global.member_10[3u];
                                                                let _e5283 = (fract((52.982918f * fract(dot((_e4296 + vec2((5.588238f * _e5275))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_45190_ = vec2<f32>(cos(_e5283), sin(_e5283));
                                                                phi_45188_ = 0f;
                                                                phi_45187_ = 0f;
                                                                phi_45186_ = 0i;
                                                                loop {
                                                                    let _e5290 = phi_45190_;
                                                                    let _e5292 = phi_45188_;
                                                                    let _e5294 = phi_45187_;
                                                                    let _e5296 = phi_45186_;
                                                                    local_105 = _e5294;
                                                                    local_106 = _e5292;
                                                                    if (_e5296 < _e5270) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e5300 = ((f32(_e5296) + 0.5f) * (1f / f32(_e5270)));
                                                                        let _e5304 = (1f - (0.5f * _e5300));
                                                                        let _e5309 = clamp((_e5253 + ((_e5290 * sqrt(_e5300)) * (_e5256 * _e5251))), _e5265.xy, _e5265.zw);
                                                                        let _e5314 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5309.x, _e5309.y, _e5221.z).xy, _e5221.z);
                                                                        phi_45190_ = vec2<f32>(((_e5290.x * -0.7373688f) - (_e5290.y * 0.6754903f)), ((_e5290.x * 0.6754903f) + (_e5290.y * -0.7373688f)));
                                                                        phi_45188_ = (_e5292 + _e5304);
                                                                        phi_45187_ = (_e5294 + (_e5304 * _e5314));
                                                                        phi_45186_ = (_e5296 + 1i);
                                                                    }
                                                                }
                                                                let _e5329 = local_105;
                                                                let _e5331 = local_106;
                                                                phi_45189_ = (_e5329 / _e5331);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e5336 = global.member_22[2u];
                                                                    let _e5337 = i32(_e5336);
                                                                    if (_e5337 <= 0i) {
                                                                        let _e5341 = clamp(_e5253, _e5265.xy, _e5265.zw);
                                                                        let _e5346 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5341.x, _e5341.y, _e5221.z).xy, _e5221.z);
                                                                        phi_45185_ = _e5346;
                                                                        break;
                                                                    }
                                                                    let _e5348 = ((_e5253 / _e5256) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e5349 = floor(_e5348);
                                                                    let _e5350 = (_e5348 - _e5349);
                                                                    let _e5352 = (_e5337 == 1i);
                                                                    if _e5352 {
                                                                        let _e5373 = (_e5350 * 2f);
                                                                        local_18[0i] = (vec2<f32>(3f, 3f) - _e5373);
                                                                        local_18[1i] = (vec2<f32>(1f, 1f) + _e5373);
                                                                        let _e5379 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(2f, 2f) - _e5350) / _e5379) - vec2<f32>(1f, 1f));
                                                                        let _e5383 = local_18[1i];
                                                                        local_19[1i] = ((_e5350 / _e5383) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e5353 = (_e5350 * 3f);
                                                                        local_18[0i] = (vec2<f32>(4f, 4f) - _e5353);
                                                                        local_18[1i] = vec2<f32>(7f, 7f);
                                                                        local_18[2i] = (vec2<f32>(1f, 1f) + _e5353);
                                                                        let _e5361 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(3f, 3f) - (_e5350 * 2f)) / _e5361) - vec2<f32>(2f, 2f));
                                                                        let _e5366 = local_18[1i];
                                                                        local_19[1i] = ((vec2<f32>(3f, 3f) + _e5350) / _e5366);
                                                                        let _e5369 = local_18[2i];
                                                                        local_19[2i] = ((_e5350 / _e5369) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e5388 = select(3i, 2i, _e5352);
                                                                    phi_45178_ = 0f;
                                                                    phi_45175_ = 0i;
                                                                    loop {
                                                                        let _e5390 = phi_45178_;
                                                                        let _e5392 = phi_45175_;
                                                                        local_107 = _e5390;
                                                                        if (_e5392 < _e5388) {
                                                                            phi_45184_ = _e5390;
                                                                            phi_45181_ = 0i;
                                                                            loop {
                                                                                let _e5395 = phi_45184_;
                                                                                let _e5397 = phi_45181_;
                                                                                local_163 = _e5395;
                                                                                if (_e5397 < _e5388) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e5401 = local_19[_e5397][0u];
                                                                                    let _e5404 = local_19[_e5392][1u];
                                                                                    let _e5410 = clamp((_e5256 * ((_e5349 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5401, _e5404))), _e5265.xy, _e5265.zw);
                                                                                    let _e5413 = local_18[_e5397][0u];
                                                                                    let _e5416 = local_18[_e5392][1u];
                                                                                    let _e5422 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5410.x, _e5410.y, _e5221.z).xy, _e5221.z);
                                                                                    phi_45184_ = (_e5395 + ((_e5413 * _e5416) * _e5422));
                                                                                    phi_45181_ = (_e5397 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e15916 = local_163;
                                                                            phi_45178_ = _e15916;
                                                                            phi_45175_ = (_e5392 + 1i);
                                                                        }
                                                                    }
                                                                    let _e5428 = local_107;
                                                                    phi_45185_ = (_e5428 * select(0.0069444445f, 0.0625f, _e5352));
                                                                    break;
                                                                }
                                                            }
                                                            let _e5431 = phi_45185_;
                                                            phi_45189_ = _e5431;
                                                            break;
                                                        }
                                                    }
                                                    let _e5433 = phi_45189_;
                                                    phi_45191_ = _e5433;
                                                    break;
                                                }
                                                let _e5434 = (_e4367 - _e5183);
                                                if (_e5434 >= u32(_e5142)) {
                                                    phi_45191_ = 1f;
                                                    break;
                                                }
                                                let _e5439 = global.member_27[_e5434];
                                                let _e5442 = global.member_28[_e5434];
                                                let _e5444 = _e5439.xyz;
                                                let _e5447 = (_e5439.w * length((_e5181 - _e5444)));
                                                let _e5450 = global.member_25[0u];
                                                let _e5456 = global.member_25[1u];
                                                let _e5460 = (((_e5181 + (_e1870 * (_e5447 * _e5450))) + (_e4381 * (_e5447 * _e5456))) - _e5444);
                                                let _e5461 = abs(_e5460);
                                                let _e5464 = (_e5461.x >= _e5461.y);
                                                phi_30701_ = _e5464;
                                                if _e5464 {
                                                    phi_30701_ = (_e5461.x >= _e5461.z);
                                                }
                                                let _e5468 = phi_30701_;
                                                if _e5468 {
                                                    phi_45157_ = select(1i, 0i, (_e5460.x > 0f));
                                                    phi_45155_ = _e5461.x;
                                                } else {
                                                    let _e5470 = (_e5461.y >= _e5461.z);
                                                    if _e5470 {
                                                        phi_45158_ = select(3i, 2i, (_e5460.y > 0f));
                                                    } else {
                                                        phi_45158_ = select(5i, 4i, (_e5460.z > 0f));
                                                    }
                                                    let _e5478 = phi_45158_;
                                                    phi_45157_ = _e5478;
                                                    phi_45155_ = select(_e5461.z, _e5461.y, _e5470);
                                                }
                                                let _e5484 = phi_45157_;
                                                let _e5486 = phi_45155_;
                                                if (_e5486 <= 0f) {
                                                    phi_45191_ = 1f;
                                                    break;
                                                }
                                                local_20 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e5489 = local_20[_e5484];
                                                local_21 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e5492 = local_21[_e5484];
                                                let _e5497 = global.member_24[2u];
                                                let _e5500 = (vec2<f32>(dot(_e5460, _e5489), dot(_e5460, _e5492)) / vec2((_e5486 * _e5497)));
                                                let _e5504 = (_e5442.z + (_e5442.w / _e5486));
                                                if (_e5504 > 1f) {
                                                    phi_45191_ = 1f;
                                                    break;
                                                }
                                                let _e5519 = global.member_24;
                                                let _e5520 = _e5519.xy;
                                                let _e5522 = (_e5442.xy + (vec2<f32>(f32((_e5484 - (i32(floor((f32(_e5484) / f32(3i)))) * 3i))), f32((_e5484 / 3i))) * _e5520));
                                                let _e5532 = global.member_25[3u];
                                                let _e5534 = (_e5522 + (vec2<f32>((0.5f + (0.5f * _e5500.x)), (0.5f - (0.5f * _e5500.y))) * _e5520));
                                                let _e5536 = global.member_22;
                                                let _e5537 = _e5536.xy;
                                                let _e5538 = (_e5537 * 0.5f);
                                                let _e5539 = (_e5522 + _e5538);
                                                let _e5541 = ((_e5522 + _e5520) - _e5538);
                                                let _e5546 = vec4<f32>(_e5539.x, _e5539.y, _e5541.x, _e5541.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e5550 = global.member_25[2u];
                                                        let _e5551 = i32(_e5550);
                                                        if (_e5551 > 0i) {
                                                            let _e5556 = global.member_10[3u];
                                                            let _e5564 = (fract((52.982918f * fract(dot((_e4296 + vec2((5.588238f * _e5556))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_45174_ = vec2<f32>(cos(_e5564), sin(_e5564));
                                                            phi_45172_ = 0f;
                                                            phi_45171_ = 0f;
                                                            phi_45170_ = 0i;
                                                            loop {
                                                                let _e5571 = phi_45174_;
                                                                let _e5573 = phi_45172_;
                                                                let _e5575 = phi_45171_;
                                                                let _e5577 = phi_45170_;
                                                                local_108 = _e5575;
                                                                local_109 = _e5573;
                                                                if (_e5577 < _e5551) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e5581 = ((f32(_e5577) + 0.5f) * (1f / f32(_e5551)));
                                                                    let _e5585 = (1f - (0.5f * _e5581));
                                                                    let _e5590 = clamp((_e5534 + ((_e5571 * sqrt(_e5581)) * (_e5537 * _e5532))), _e5546.xy, _e5546.zw);
                                                                    let _e5595 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5590.x, _e5590.y, _e5504).xy, _e5504);
                                                                    phi_45174_ = vec2<f32>(((_e5571.x * -0.7373688f) - (_e5571.y * 0.6754903f)), ((_e5571.x * 0.6754903f) + (_e5571.y * -0.7373688f)));
                                                                    phi_45172_ = (_e5573 + _e5585);
                                                                    phi_45171_ = (_e5575 + (_e5585 * _e5595));
                                                                    phi_45170_ = (_e5577 + 1i);
                                                                }
                                                            }
                                                            let _e5610 = local_108;
                                                            let _e5612 = local_109;
                                                            phi_45173_ = (_e5610 / _e5612);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e5617 = global.member_22[2u];
                                                                let _e5618 = i32(_e5617);
                                                                if (_e5618 <= 0i) {
                                                                    let _e5622 = clamp(_e5534, _e5546.xy, _e5546.zw);
                                                                    let _e5627 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5622.x, _e5622.y, _e5504).xy, _e5504);
                                                                    phi_45169_ = _e5627;
                                                                    break;
                                                                }
                                                                let _e5629 = ((_e5534 / _e5537) + vec2<f32>(0.5f, 0.5f));
                                                                let _e5630 = floor(_e5629);
                                                                let _e5631 = (_e5629 - _e5630);
                                                                let _e5633 = (_e5618 == 1i);
                                                                if _e5633 {
                                                                    let _e5654 = (_e5631 * 2f);
                                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e5654);
                                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e5654);
                                                                    let _e5660 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e5631) / _e5660) - vec2<f32>(1f, 1f));
                                                                    let _e5664 = local_16[1i];
                                                                    local_17[1i] = ((_e5631 / _e5664) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e5634 = (_e5631 * 3f);
                                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e5634);
                                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e5634);
                                                                    let _e5642 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e5631 * 2f)) / _e5642) - vec2<f32>(2f, 2f));
                                                                    let _e5647 = local_16[1i];
                                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e5631) / _e5647);
                                                                    let _e5650 = local_16[2i];
                                                                    local_17[2i] = ((_e5631 / _e5650) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e5669 = select(3i, 2i, _e5633);
                                                                phi_45162_ = 0f;
                                                                phi_45159_ = 0i;
                                                                loop {
                                                                    let _e5671 = phi_45162_;
                                                                    let _e5673 = phi_45159_;
                                                                    local_110 = _e5671;
                                                                    if (_e5673 < _e5669) {
                                                                        phi_45168_ = _e5671;
                                                                        phi_45165_ = 0i;
                                                                        loop {
                                                                            let _e5676 = phi_45168_;
                                                                            let _e5678 = phi_45165_;
                                                                            local_164 = _e5676;
                                                                            if (_e5678 < _e5669) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e5682 = local_17[_e5678][0u];
                                                                                let _e5685 = local_17[_e5673][1u];
                                                                                let _e5691 = clamp((_e5537 * ((_e5630 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5682, _e5685))), _e5546.xy, _e5546.zw);
                                                                                let _e5694 = local_16[_e5678][0u];
                                                                                let _e5697 = local_16[_e5673][1u];
                                                                                let _e5703 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5691.x, _e5691.y, _e5504).xy, _e5504);
                                                                                phi_45168_ = (_e5676 + ((_e5694 * _e5697) * _e5703));
                                                                                phi_45165_ = (_e5678 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e15935 = local_164;
                                                                        phi_45162_ = _e15935;
                                                                        phi_45159_ = (_e5673 + 1i);
                                                                    }
                                                                }
                                                                let _e5709 = local_110;
                                                                phi_45169_ = (_e5709 * select(0.0069444445f, 0.0625f, _e5633));
                                                                break;
                                                            }
                                                        }
                                                        let _e5712 = phi_45169_;
                                                        phi_45173_ = _e5712;
                                                        break;
                                                    }
                                                }
                                                let _e5714 = phi_45173_;
                                                phi_45191_ = _e5714;
                                                break;
                                            }
                                        }
                                        let _e5716 = phi_45191_;
                                        if (_e5716 <= 0f) {
                                            phi_45272_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_45194_ = vec3<f32>(1f, 1f, 1f);
                                        phi_45193_ = vec3<f32>(0f, 0f, 0f);
                                        phi_45192_ = 0i;
                                        loop {
                                            let _e5719 = phi_45194_;
                                            let _e5721 = phi_45193_;
                                            let _e5723 = phi_45192_;
                                            local_169 = _e5721;
                                            if (_e5723 < 4i) {
                                                local_22 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e5726 = local_22[_e5723];
                                                let _e5730 = global_27.member_1[1u];
                                                let _e5733 = ((_e5726 * 1000f) / (0.6f + (6f * _e5730)));
                                                let _e5735 = (-(_e5733) * _e5733);
                                                let _e5758 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5735 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5735 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5735 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5735 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5735 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5735 * 0.13495277f))));
                                                local_23 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e5761 = local_23[_e5723];
                                                let _e5763 = (_e5179 + (_e4381 * _e5761));
                                                local_165 = _e5758;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e5766 = local_111;
                                                        if _e5766 {
                                                            let _e5769 = global.member_26[_e4367];
                                                            let _e5772 = global.member_15[_e4367];
                                                            let _e5781 = (_e5769.z * max((_e5772 * vec4<f32>(_e5763.x, _e5763.y, _e5763.z, 1f)).w, 0f));
                                                            let _e5784 = global.member_25[0u];
                                                            let _e5790 = global.member_25[1u];
                                                            let _e5793 = ((_e5763 + (_e1870 * (_e5781 * _e5784))) + (_e4381 * (_e5781 * _e5790)));
                                                            let _e5798 = (_e5772 * vec4<f32>(_e5793.x, _e5793.y, _e5793.z, 1f));
                                                            if (_e5798.w <= 0f) {
                                                                phi_45231_ = 1f;
                                                                break;
                                                            }
                                                            let _e5803 = (_e5798.xyz / vec3(_e5798.w));
                                                            let _e5805 = (_e5803.x < 0f);
                                                            phi_31671_ = _e5805;
                                                            if !(_e5805) {
                                                                phi_31671_ = (_e5803.x > 1f);
                                                            }
                                                            let _e5809 = phi_31671_;
                                                            phi_31678_ = _e5809;
                                                            if !(_e5809) {
                                                                phi_31678_ = (_e5803.y < 0f);
                                                            }
                                                            let _e5814 = phi_31678_;
                                                            phi_31685_ = _e5814;
                                                            if !(_e5814) {
                                                                phi_31685_ = (_e5803.y > 1f);
                                                            }
                                                            let _e5819 = phi_31685_;
                                                            phi_31692_ = _e5819;
                                                            if !(_e5819) {
                                                                phi_31692_ = (_e5803.z > 1f);
                                                            }
                                                            let _e5824 = phi_31692_;
                                                            if _e5824 {
                                                                phi_45231_ = 1f;
                                                                break;
                                                            }
                                                            let _e5827 = _e5769.xy;
                                                            let _e5829 = global.member_23;
                                                            let _e5830 = _e5829.zw;
                                                            let _e5833 = global.member_25[3u];
                                                            let _e5835 = (_e5827 + (_e5803.xy * _e5830));
                                                            let _e5837 = global.member_22;
                                                            let _e5838 = _e5837.xy;
                                                            let _e5839 = (_e5838 * 0.5f);
                                                            let _e5840 = (_e5827 + _e5839);
                                                            let _e5842 = ((_e5827 + _e5830) - _e5839);
                                                            let _e5847 = vec4<f32>(_e5840.x, _e5840.y, _e5842.x, _e5842.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e5851 = global.member_25[2u];
                                                                    let _e5852 = i32(_e5851);
                                                                    if (_e5852 > 0i) {
                                                                        let _e5857 = global.member_10[3u];
                                                                        let _e5865 = (fract((52.982918f * fract(dot((_e4296 + vec2((5.588238f * _e5857))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_45230_ = vec2<f32>(cos(_e5865), sin(_e5865));
                                                                        phi_45228_ = 0f;
                                                                        phi_45227_ = 0f;
                                                                        phi_45226_ = 0i;
                                                                        loop {
                                                                            let _e5872 = phi_45230_;
                                                                            let _e5874 = phi_45228_;
                                                                            let _e5876 = phi_45227_;
                                                                            let _e5878 = phi_45226_;
                                                                            local_112 = _e5876;
                                                                            local_113 = _e5874;
                                                                            if (_e5878 < _e5852) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e5882 = ((f32(_e5878) + 0.5f) * (1f / f32(_e5852)));
                                                                                let _e5886 = (1f - (0.5f * _e5882));
                                                                                let _e5891 = clamp((_e5835 + ((_e5872 * sqrt(_e5882)) * (_e5838 * _e5833))), _e5847.xy, _e5847.zw);
                                                                                let _e5896 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5891.x, _e5891.y, _e5803.z).xy, _e5803.z);
                                                                                phi_45230_ = vec2<f32>(((_e5872.x * -0.7373688f) - (_e5872.y * 0.6754903f)), ((_e5872.x * 0.6754903f) + (_e5872.y * -0.7373688f)));
                                                                                phi_45228_ = (_e5874 + _e5886);
                                                                                phi_45227_ = (_e5876 + (_e5886 * _e5896));
                                                                                phi_45226_ = (_e5878 + 1i);
                                                                            }
                                                                        }
                                                                        let _e5911 = local_112;
                                                                        let _e5913 = local_113;
                                                                        phi_45229_ = (_e5911 / _e5913);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e5918 = global.member_22[2u];
                                                                            let _e5919 = i32(_e5918);
                                                                            if (_e5919 <= 0i) {
                                                                                let _e5923 = clamp(_e5835, _e5847.xy, _e5847.zw);
                                                                                let _e5928 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5923.x, _e5923.y, _e5803.z).xy, _e5803.z);
                                                                                phi_45225_ = _e5928;
                                                                                break;
                                                                            }
                                                                            let _e5930 = ((_e5835 / _e5838) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e5931 = floor(_e5930);
                                                                            let _e5932 = (_e5930 - _e5931);
                                                                            let _e5934 = (_e5919 == 1i);
                                                                            if _e5934 {
                                                                                let _e5955 = (_e5932 * 2f);
                                                                                local_12[0i] = (vec2<f32>(3f, 3f) - _e5955);
                                                                                local_12[1i] = (vec2<f32>(1f, 1f) + _e5955);
                                                                                let _e5961 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(2f, 2f) - _e5932) / _e5961) - vec2<f32>(1f, 1f));
                                                                                let _e5965 = local_12[1i];
                                                                                local_13[1i] = ((_e5932 / _e5965) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e5935 = (_e5932 * 3f);
                                                                                local_12[0i] = (vec2<f32>(4f, 4f) - _e5935);
                                                                                local_12[1i] = vec2<f32>(7f, 7f);
                                                                                local_12[2i] = (vec2<f32>(1f, 1f) + _e5935);
                                                                                let _e5943 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(3f, 3f) - (_e5932 * 2f)) / _e5943) - vec2<f32>(2f, 2f));
                                                                                let _e5948 = local_12[1i];
                                                                                local_13[1i] = ((vec2<f32>(3f, 3f) + _e5932) / _e5948);
                                                                                let _e5951 = local_12[2i];
                                                                                local_13[2i] = ((_e5932 / _e5951) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e5970 = select(3i, 2i, _e5934);
                                                                            phi_45218_ = 0f;
                                                                            phi_45215_ = 0i;
                                                                            loop {
                                                                                let _e5972 = phi_45218_;
                                                                                let _e5974 = phi_45215_;
                                                                                local_114 = _e5972;
                                                                                if (_e5974 < _e5970) {
                                                                                    phi_45224_ = _e5972;
                                                                                    phi_45221_ = 0i;
                                                                                    loop {
                                                                                        let _e5977 = phi_45224_;
                                                                                        let _e5979 = phi_45221_;
                                                                                        local_167 = _e5977;
                                                                                        if (_e5979 < _e5970) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e5983 = local_13[_e5979][0u];
                                                                                            let _e5986 = local_13[_e5974][1u];
                                                                                            let _e5992 = clamp((_e5838 * ((_e5931 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5983, _e5986))), _e5847.xy, _e5847.zw);
                                                                                            let _e5995 = local_12[_e5979][0u];
                                                                                            let _e5998 = local_12[_e5974][1u];
                                                                                            let _e6004 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5992.x, _e5992.y, _e5803.z).xy, _e5803.z);
                                                                                            phi_45224_ = (_e5977 + ((_e5995 * _e5998) * _e6004));
                                                                                            phi_45221_ = (_e5979 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e15963 = local_167;
                                                                                    phi_45218_ = _e15963;
                                                                                    phi_45215_ = (_e5974 + 1i);
                                                                                }
                                                                            }
                                                                            let _e6010 = local_114;
                                                                            phi_45225_ = (_e6010 * select(0.0069444445f, 0.0625f, _e5934));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e6013 = phi_45225_;
                                                                    phi_45229_ = _e6013;
                                                                    break;
                                                                }
                                                            }
                                                            let _e6015 = phi_45229_;
                                                            phi_45231_ = _e6015;
                                                            break;
                                                        }
                                                        let _e6017 = local_115;
                                                        let _e6018 = (_e4367 - _e6017);
                                                        if (_e6018 >= u32(_e5142)) {
                                                            phi_45231_ = 1f;
                                                            break;
                                                        }
                                                        let _e6023 = global.member_27[_e6018];
                                                        let _e6026 = global.member_28[_e6018];
                                                        let _e6028 = _e6023.xyz;
                                                        let _e6031 = (_e6023.w * length((_e5763 - _e6028)));
                                                        let _e6034 = global.member_25[0u];
                                                        let _e6040 = global.member_25[1u];
                                                        let _e6044 = (((_e5763 + (_e1870 * (_e6031 * _e6034))) + (_e4381 * (_e6031 * _e6040))) - _e6028);
                                                        let _e6045 = abs(_e6044);
                                                        let _e6048 = (_e6045.x >= _e6045.y);
                                                        phi_31764_ = _e6048;
                                                        if _e6048 {
                                                            phi_31764_ = (_e6045.x >= _e6045.z);
                                                        }
                                                        let _e6052 = phi_31764_;
                                                        if _e6052 {
                                                            phi_45197_ = select(1i, 0i, (_e6044.x > 0f));
                                                            phi_45195_ = _e6045.x;
                                                        } else {
                                                            let _e6054 = (_e6045.y >= _e6045.z);
                                                            if _e6054 {
                                                                phi_45198_ = select(3i, 2i, (_e6044.y > 0f));
                                                            } else {
                                                                phi_45198_ = select(5i, 4i, (_e6044.z > 0f));
                                                            }
                                                            let _e6062 = phi_45198_;
                                                            phi_45197_ = _e6062;
                                                            phi_45195_ = select(_e6045.z, _e6045.y, _e6054);
                                                        }
                                                        let _e6068 = phi_45197_;
                                                        let _e6070 = phi_45195_;
                                                        if (_e6070 <= 0f) {
                                                            phi_45231_ = 1f;
                                                            break;
                                                        }
                                                        local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e6073 = local_14[_e6068];
                                                        local_15 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e6076 = local_15[_e6068];
                                                        let _e6081 = global.member_24[2u];
                                                        let _e6084 = (vec2<f32>(dot(_e6044, _e6073), dot(_e6044, _e6076)) / vec2((_e6070 * _e6081)));
                                                        let _e6088 = (_e6026.z + (_e6026.w / _e6070));
                                                        if (_e6088 > 1f) {
                                                            phi_45231_ = 1f;
                                                            break;
                                                        }
                                                        let _e6103 = global.member_24;
                                                        let _e6104 = _e6103.xy;
                                                        let _e6106 = (_e6026.xy + (vec2<f32>(f32((_e6068 - (i32(floor((f32(_e6068) / f32(3i)))) * 3i))), f32((_e6068 / 3i))) * _e6104));
                                                        let _e6116 = global.member_25[3u];
                                                        let _e6118 = (_e6106 + (vec2<f32>((0.5f + (0.5f * _e6084.x)), (0.5f - (0.5f * _e6084.y))) * _e6104));
                                                        let _e6120 = global.member_22;
                                                        let _e6121 = _e6120.xy;
                                                        let _e6122 = (_e6121 * 0.5f);
                                                        let _e6123 = (_e6106 + _e6122);
                                                        let _e6125 = ((_e6106 + _e6104) - _e6122);
                                                        let _e6130 = vec4<f32>(_e6123.x, _e6123.y, _e6125.x, _e6125.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e6134 = global.member_25[2u];
                                                                let _e6135 = i32(_e6134);
                                                                if (_e6135 > 0i) {
                                                                    let _e6140 = global.member_10[3u];
                                                                    let _e6148 = (fract((52.982918f * fract(dot((_e4296 + vec2((5.588238f * _e6140))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_45214_ = vec2<f32>(cos(_e6148), sin(_e6148));
                                                                    phi_45212_ = 0f;
                                                                    phi_45211_ = 0f;
                                                                    phi_45210_ = 0i;
                                                                    loop {
                                                                        let _e6155 = phi_45214_;
                                                                        let _e6157 = phi_45212_;
                                                                        let _e6159 = phi_45211_;
                                                                        let _e6161 = phi_45210_;
                                                                        local_116 = _e6159;
                                                                        local_117 = _e6157;
                                                                        if (_e6161 < _e6135) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e6165 = ((f32(_e6161) + 0.5f) * (1f / f32(_e6135)));
                                                                            let _e6169 = (1f - (0.5f * _e6165));
                                                                            let _e6174 = clamp((_e6118 + ((_e6155 * sqrt(_e6165)) * (_e6121 * _e6116))), _e6130.xy, _e6130.zw);
                                                                            let _e6179 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6174.x, _e6174.y, _e6088).xy, _e6088);
                                                                            phi_45214_ = vec2<f32>(((_e6155.x * -0.7373688f) - (_e6155.y * 0.6754903f)), ((_e6155.x * 0.6754903f) + (_e6155.y * -0.7373688f)));
                                                                            phi_45212_ = (_e6157 + _e6169);
                                                                            phi_45211_ = (_e6159 + (_e6169 * _e6179));
                                                                            phi_45210_ = (_e6161 + 1i);
                                                                        }
                                                                    }
                                                                    let _e6194 = local_116;
                                                                    let _e6196 = local_117;
                                                                    phi_45213_ = (_e6194 / _e6196);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e6201 = global.member_22[2u];
                                                                        let _e6202 = i32(_e6201);
                                                                        if (_e6202 <= 0i) {
                                                                            let _e6206 = clamp(_e6118, _e6130.xy, _e6130.zw);
                                                                            let _e6211 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6206.x, _e6206.y, _e6088).xy, _e6088);
                                                                            phi_45209_ = _e6211;
                                                                            break;
                                                                        }
                                                                        let _e6213 = ((_e6118 / _e6121) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e6214 = floor(_e6213);
                                                                        let _e6215 = (_e6213 - _e6214);
                                                                        let _e6217 = (_e6202 == 1i);
                                                                        if _e6217 {
                                                                            let _e6238 = (_e6215 * 2f);
                                                                            local_10[0i] = (vec2<f32>(3f, 3f) - _e6238);
                                                                            local_10[1i] = (vec2<f32>(1f, 1f) + _e6238);
                                                                            let _e6244 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(2f, 2f) - _e6215) / _e6244) - vec2<f32>(1f, 1f));
                                                                            let _e6248 = local_10[1i];
                                                                            local_11[1i] = ((_e6215 / _e6248) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e6218 = (_e6215 * 3f);
                                                                            local_10[0i] = (vec2<f32>(4f, 4f) - _e6218);
                                                                            local_10[1i] = vec2<f32>(7f, 7f);
                                                                            local_10[2i] = (vec2<f32>(1f, 1f) + _e6218);
                                                                            let _e6226 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(3f, 3f) - (_e6215 * 2f)) / _e6226) - vec2<f32>(2f, 2f));
                                                                            let _e6231 = local_10[1i];
                                                                            local_11[1i] = ((vec2<f32>(3f, 3f) + _e6215) / _e6231);
                                                                            let _e6234 = local_10[2i];
                                                                            local_11[2i] = ((_e6215 / _e6234) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e6253 = select(3i, 2i, _e6217);
                                                                        phi_45202_ = 0f;
                                                                        phi_45199_ = 0i;
                                                                        loop {
                                                                            let _e6255 = phi_45202_;
                                                                            let _e6257 = phi_45199_;
                                                                            local_118 = _e6255;
                                                                            if (_e6257 < _e6253) {
                                                                                phi_45208_ = _e6255;
                                                                                phi_45205_ = 0i;
                                                                                loop {
                                                                                    let _e6260 = phi_45208_;
                                                                                    let _e6262 = phi_45205_;
                                                                                    local_168 = _e6260;
                                                                                    if (_e6262 < _e6253) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e6266 = local_11[_e6262][0u];
                                                                                        let _e6269 = local_11[_e6257][1u];
                                                                                        let _e6275 = clamp((_e6121 * ((_e6214 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6266, _e6269))), _e6130.xy, _e6130.zw);
                                                                                        let _e6278 = local_10[_e6262][0u];
                                                                                        let _e6281 = local_10[_e6257][1u];
                                                                                        let _e6287 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6275.x, _e6275.y, _e6088).xy, _e6088);
                                                                                        phi_45208_ = (_e6260 + ((_e6278 * _e6281) * _e6287));
                                                                                        phi_45205_ = (_e6262 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e15983 = local_168;
                                                                                phi_45202_ = _e15983;
                                                                                phi_45199_ = (_e6257 + 1i);
                                                                            }
                                                                        }
                                                                        let _e6293 = local_118;
                                                                        phi_45209_ = (_e6293 * select(0.0069444445f, 0.0625f, _e6217));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e6296 = phi_45209_;
                                                                phi_45213_ = _e6296;
                                                                break;
                                                            }
                                                        }
                                                        let _e6298 = phi_45213_;
                                                        phi_45231_ = _e6298;
                                                        break;
                                                    }
                                                }
                                                let _e6300 = phi_45231_;
                                                local_166 = (_e5721 + ((_e5719 - _e5758) * _e6300));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15945 = local_165;
                                                phi_45194_ = _e15945;
                                                let _e15948 = local_166;
                                                phi_45193_ = _e15948;
                                                phi_45192_ = (_e5723 + 1i);
                                            }
                                        }
                                        let _e15993 = local_169;
                                        phi_45272_ = _e15993;
                                        break;
                                    }
                                }
                                let _e6305 = phi_45272_;
                                phi_45273_ = _e6305;
                            } else {
                                let _e5107 = global_27.member_1[1u];
                                let _e5110 = ((1200f / _e3340) / (0.6f + (6f * _e5107)));
                                let _e5112 = (-(_e5110) * _e5110);
                                phi_45273_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5112 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5112 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5112 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5112 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5112 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5112 * 0.13495277f))));
                            }
                            let _e6307 = phi_45273_;
                            let _e6308 = dot(_e1870, _e4381);
                            phi_47128_ = (_e5011 + ((_e6307 * _e4402) * (((smoothstep(0.1f, -0.3f, _e6308) * clamp((0.3f - _e6308), 0f, 1f)) * _e3328) * 2f)));
                        }
                        let _e6319 = phi_47128_;
                        local_160 = _e6319;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e15852 = local_159;
                        phi_45014_ = _e15852;
                        let _e15855 = local_160;
                        phi_44950_ = _e15855;
                        phi_44762_ = (_e4351 + bitcast<u32>(1i));
                    }
                }
                let _e15998 = local_170;
                phi_44983_ = _e15998;
                let _e16001 = local_171;
                phi_44948_ = _e16001;
            }
            let _e6323 = phi_44983_;
            let _e6325 = phi_44948_;
            let _e6328 = global_27.member_2[0u];
            let _e6331 = global_27.member_2[1u];
            let _e6334 = global_27.member_2[2u];
            let _e6337 = clamp((_e2821 * mix(_e6328, _e6331, _e6334)), 0.045f, 1f);
            let _e6339 = reflect(-(_e1865), _e3300);
            let _e6342 = global.member_29[0u];
            let _e6343 = (_e6342 > 0.5f);
            if _e6343 {
                let _e6368 = global.member_29;
                let _e6375 = ((_e6368.z * _e3300.x) - (_e6368.w * _e3300.z));
                let _e6379 = ((_e6368.w * _e3300.x) + (_e6368.z * _e3300.z));
                let _e6383 = (1.092548f * _e6375);
                local_9 = array<f32, 9>(0.282095f, (0.488603f * _e3300.y), (0.488603f * _e6379), (0.488603f * _e6375), (_e6383 * _e3300.y), ((1.092548f * _e3300.y) * _e6379), (0.315392f * (((3f * _e6379) * _e6379) - 1f)), (_e6383 * _e6379), (0.546274f * ((_e6375 * _e6375) - (_e3300.y * _e3300.y))));
                phi_44798_ = vec3<f32>(0f, 0f, 0f);
                phi_44797_ = 0i;
                loop {
                    let _e6398 = phi_44798_;
                    let _e6400 = phi_44797_;
                    local_119 = _e6398;
                    if (_e6400 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6404 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e6400, 0i)), 0i);
                        let _e6407 = local_9[_e6400];
                        phi_44798_ = (_e6398 + (_e6404.xyz * _e6407));
                        phi_44797_ = (_e6400 + 1i);
                    }
                }
                let _e6412 = local_119;
                let _e6416 = global.member_29[1u];
                let _e6434 = vec2<f32>(((atan2(((_e6368.z * _e6339.x) - (_e6368.w * _e6339.z)), -(((_e6368.w * _e6339.x) + (_e6368.z * _e6339.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6339.y, -1f, 1f)) * 0.31830987f));
                let _e6435 = (_e6337 * 5f);
                let _e6437 = min(i32(_e6435), 4i);
                local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e6439 = local_7[_e6437];
                let _e6443 = ((_e6434 * vec2<f32>(_e6439.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e6444 = floor(_e6443);
                let _e6445 = (_e6443 - _e6444);
                let _e6447 = i32(_e6444.x);
                let _e6449 = i32(_e6444.y);
                phi_44799_ = _e6447;
                if (_e6447 < 0i) {
                    phi_44799_ = (_e6447 + _e6439.z);
                }
                let _e6454 = phi_44799_;
                phi_44800_ = _e6454;
                if (_e6454 >= _e6439.z) {
                    phi_44800_ = (_e6454 - _e6439.z);
                }
                let _e6459 = phi_44800_;
                let _e6460 = (_e6459 + 1i);
                let _e6462 = select(_e6460, 0i, (_e6460 == _e6439.z));
                let _e6466 = min((_e6449 + 1i), (_e6439.w - 1i));
                let _e6467 = max(_e6449, 0i);
                let _e6468 = _e6439.xy;
                let _e6471 = textureLoad(global_11, (_e6468 + vec2<i32>(_e6459, _e6467)), 0i);
                let _e6475 = textureLoad(global_11, (_e6468 + vec2<i32>(_e6462, _e6467)), 0i);
                let _e6479 = textureLoad(global_11, (_e6468 + vec2<i32>(_e6459, _e6466)), 0i);
                let _e6483 = textureLoad(global_11, (_e6468 + vec2<i32>(_e6462, _e6466)), 0i);
                let _e6486 = vec3(_e6445.x);
                local_8 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e6494 = local_8[(_e6437 + 1i)];
                let _e6498 = ((_e6434 * vec2<f32>(_e6494.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e6499 = floor(_e6498);
                let _e6500 = (_e6498 - _e6499);
                let _e6502 = i32(_e6499.x);
                let _e6504 = i32(_e6499.y);
                phi_44806_ = _e6502;
                if (_e6502 < 0i) {
                    phi_44806_ = (_e6502 + _e6494.z);
                }
                let _e6509 = phi_44806_;
                phi_44807_ = _e6509;
                if (_e6509 >= _e6494.z) {
                    phi_44807_ = (_e6509 - _e6494.z);
                }
                let _e6514 = phi_44807_;
                let _e6515 = (_e6514 + 1i);
                let _e6517 = select(_e6515, 0i, (_e6515 == _e6494.z));
                let _e6521 = min((_e6504 + 1i), (_e6494.w - 1i));
                let _e6522 = max(_e6504, 0i);
                let _e6523 = _e6494.xy;
                let _e6526 = textureLoad(global_11, (_e6523 + vec2<i32>(_e6514, _e6522)), 0i);
                let _e6530 = textureLoad(global_11, (_e6523 + vec2<i32>(_e6517, _e6522)), 0i);
                let _e6534 = textureLoad(global_11, (_e6523 + vec2<i32>(_e6514, _e6521)), 0i);
                let _e6538 = textureLoad(global_11, (_e6523 + vec2<i32>(_e6517, _e6521)), 0i);
                let _e6541 = vec3(_e6500.x);
                phi_44823_ = (mix(mix(mix(_e6471.xyz, _e6475.xyz, _e6486), mix(_e6479.xyz, _e6483.xyz, _e6486), vec3(_e6445.y)), mix(mix(_e6526.xyz, _e6530.xyz, _e6541), mix(_e6534.xyz, _e6538.xyz, _e6541), vec3(_e6500.y)), vec3((_e6435 - f32(_e6437)))) * _e6416);
                phi_44813_ = (max(_e6412, vec3<f32>(0f, 0f, 0f)) * _e6416);
            } else {
                let _e6345 = global.member_9;
                let _e6346 = _e6345.xyz;
                let _e6348 = global.member_8;
                let _e6349 = _e6348.xyz;
                let _e6357 = global.member_8[3u];
                let _e6358 = (mix(_e6346, _e6349, vec3(((_e3300.y * 0.5f) + 0.5f))) * _e6357);
                phi_44823_ = mix((mix(_e6346, _e6349, vec3(((_e6339.y * 0.5f) + 0.5f))) * _e6357), _e6358, vec3(_e6337));
                phi_44813_ = _e6358;
            }
            let _e6553 = phi_44823_;
            let _e6555 = phi_44813_;
            let _e6558 = global.member_34[1u];
            phi_44914_ = _e6555;
            if (_e6558 > 0.5f) {
                let _e6563 = global.member_34[0u];
                phi_44821_ = _e6555;
                phi_44820_ = 0i;
                loop {
                    let _e6566 = phi_44821_;
                    let _e6568 = phi_44820_;
                    local_172 = _e6566;
                    if (_e6568 < i32(_e6558)) {
                        let _e6571 = (8i * (i32(_e6563) + _e6568));
                        let _e6575 = global_6.member[(_e6571 + 3i)];
                        let _e6576 = bitcast<vec4<f32>>(_e6575);
                        let _e6579 = global_6.member[_e6571];
                        let _e6580 = bitcast<vec4<f32>>(_e6579);
                        let _e6584 = global_6.member[(_e6571 + 1i)];
                        let _e6585 = bitcast<vec4<f32>>(_e6584);
                        let _e6589 = global_6.member[(_e6571 + 2i)];
                        let _e6590 = bitcast<vec4<f32>>(_e6589);
                        let _e6591 = _e6580.xyz;
                        let _e6595 = _e6585.xyz;
                        let _e6599 = _e6590.xyz;
                        let _e6603 = vec3<f32>((dot(_e6591, _e1863) + _e6580.w), (dot(_e6595, _e1863) + _e6585.w), (dot(_e6599, _e1863) + _e6590.w));
                        let _e6604 = _e6576.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6608 = (_e6604 - abs(_e6603));
                                let _e6613 = min(_e6608.x, min(_e6608.y, _e6608.z));
                                if (_e6613 <= 0f) {
                                    phi_45036_ = 0f;
                                    break;
                                }
                                if (_e6576.w <= 0f) {
                                    phi_45036_ = 1f;
                                    break;
                                }
                                let _e6617 = min((_e6613 / _e6576.w), 1f);
                                phi_45036_ = ((_e6617 * _e6617) * (3f - (2f * _e6617)));
                                break;
                            }
                        }
                        let _e6623 = phi_45036_;
                        if (_e6623 <= 0f) {
                            phi_47121_ = _e6566;
                            continue;
                        }
                        let _e6628 = global_6.member[(_e6571 + 4i)];
                        let _e6630 = bitcast<vec4<f32>>(_e6628).xyz;
                        let _e6634 = global_6.member[(_e6571 + 5i)];
                        let _e6635 = bitcast<vec4<f32>>(_e6634);
                        let _e6640 = global_6.member[(_e6571 + 6i)][0u];
                        let _e6641 = bitcast<i32>(_e6640);
                        let _e6642 = dot(_e6591, _e3300);
                        let _e6643 = dot(_e6595, _e3300);
                        let _e6644 = dot(_e6599, _e3300);
                        let _e6645 = vec3<f32>(_e6642, _e6643, _e6644);
                        let _e6651 = ((_e1863 + (_e3300 * _e6635.x)) + (_e1865 * _e6635.y));
                        let _e6666 = clamp(((((vec3<f32>((dot(_e6591, _e6651) + _e6580.w), (dot(_e6595, _e6651) + _e6585.w), (dot(_e6599, _e6651) + _e6590.w)) + _e6604) / max((_e6604 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e6630) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e6630 - vec3<f32>(1f, 1f, 1f)));
                        let _e6667 = vec3<i32>(_e6630);
                        let _e6671 = min(vec3<i32>(_e6666), max((_e6667 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e6673 = (_e6666 - vec3<f32>(_e6671));
                        let _e6674 = (0.488603f * _e6643);
                        let _e6675 = (0.488603f * _e6644);
                        let _e6676 = (0.488603f * _e6642);
                        let _e6677 = (1.092548f * _e6642);
                        let _e6678 = (_e6677 * _e6643);
                        let _e6680 = ((1.092548f * _e6643) * _e6644);
                        let _e6684 = (0.315392f * (((3f * _e6644) * _e6644) - 1f));
                        let _e6685 = (_e6677 * _e6644);
                        let _e6689 = (0.546274f * ((_e6642 * _e6642) - (_e6643 * _e6643)));
                        let _e6690 = (_e6667 - vec3<i32>(1i, 1i, 1i));
                        let _e6691 = min(_e6671, _e6690);
                        let _e6702 = (_e6641 + ((_e6691.x + (_e6667.x * (_e6691.y + (_e6667.y * _e6691.z)))) * 4i));
                        let _e6703 = (vec3<f32>(1f, 1f, 1f) - _e6673);
                        let _e6710 = ((((((vec3<f32>(_e6691) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6630) * _e6604) * 2f) - _e6604) - _e6603);
                        let _e6716 = (dot((_e6710 * inverseSqrt(max(dot(_e6710, _e6710), 0.0000000001f))), _e6645) + 1f);
                        let _e6719 = (_e6703.x * _e6703.y);
                        let _e6726 = (_e6702 + 3i);
                        let _e6730 = global_6.member[_e6726][1u];
                        let _e6735 = (((_e6719 * _e6703.z) * ((0.25f * (_e6716 * _e6716)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6730).y > 0.5f)));
                        let _e6738 = global_6.member[_e6702];
                        let _e6742 = global_6.member[(_e6702 + 1i)];
                        let _e6746 = global_6.member[(_e6702 + 2i)];
                        let _e6749 = global_6.member[_e6726];
                        let _e6751 = unpack2x16float(_e6738.x);
                        let _e6753 = unpack2x16float(_e6738.y);
                        let _e6755 = unpack2x16float(_e6738.z);
                        let _e6757 = unpack2x16float(_e6738.w);
                        let _e6759 = unpack2x16float(_e6742.x);
                        let _e6761 = unpack2x16float(_e6742.y);
                        let _e6763 = unpack2x16float(_e6742.z);
                        let _e6765 = unpack2x16float(_e6742.w);
                        let _e6767 = unpack2x16float(_e6746.x);
                        let _e6769 = unpack2x16float(_e6746.y);
                        let _e6771 = unpack2x16float(_e6746.z);
                        let _e6773 = unpack2x16float(_e6746.w);
                        let _e6775 = unpack2x16float(_e6749.x);
                        let _e6831 = ((((((((((vec3<f32>(_e6751.x, _e6751.y, _e6753.x) * 0.282095f) + (vec3<f32>(_e6753.y, _e6755.x, _e6755.y) * _e6674)) + (vec3<f32>(_e6757.x, _e6757.y, _e6759.x) * _e6675)) + (vec3<f32>(_e6759.y, _e6761.x, _e6761.y) * _e6676)) + (vec3<f32>(_e6763.x, _e6763.y, _e6765.x) * _e6678)) + (vec3<f32>(_e6765.y, _e6767.x, _e6767.y) * _e6680)) + (vec3<f32>(_e6769.x, _e6769.y, _e6771.x) * _e6684)) + (vec3<f32>(_e6771.y, _e6773.x, _e6773.y) * _e6685)) + (vec3<f32>(_e6775.x, _e6775.y, unpack2x16float(_e6749.y).x) * _e6689)) * _e6735);
                        let _e6837 = min((_e6671 + vec3<i32>(1i, 0i, 0i)), _e6690);
                        let _e6846 = (_e6641 + ((_e6837.x + (_e6667.x * (_e6837.y + (_e6667.y * _e6837.z)))) * 4i));
                        let _e6853 = ((((((vec3<f32>(_e6837) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6630) * _e6604) * 2f) - _e6604) - _e6603);
                        let _e6859 = (dot((_e6853 * inverseSqrt(max(dot(_e6853, _e6853), 0.0000000001f))), _e6645) + 1f);
                        let _e6861 = (_e6673.x * _e6703.y);
                        let _e6867 = (_e6846 + 3i);
                        let _e6871 = global_6.member[_e6867][1u];
                        let _e6876 = (((_e6861 * _e6703.z) * ((0.25f * (_e6859 * _e6859)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6871).y > 0.5f)));
                        let _e6879 = global_6.member[_e6846];
                        let _e6883 = global_6.member[(_e6846 + 1i)];
                        let _e6887 = global_6.member[(_e6846 + 2i)];
                        let _e6890 = global_6.member[_e6867];
                        let _e6892 = unpack2x16float(_e6879.x);
                        let _e6894 = unpack2x16float(_e6879.y);
                        let _e6896 = unpack2x16float(_e6879.z);
                        let _e6898 = unpack2x16float(_e6879.w);
                        let _e6900 = unpack2x16float(_e6883.x);
                        let _e6902 = unpack2x16float(_e6883.y);
                        let _e6904 = unpack2x16float(_e6883.z);
                        let _e6906 = unpack2x16float(_e6883.w);
                        let _e6908 = unpack2x16float(_e6887.x);
                        let _e6910 = unpack2x16float(_e6887.y);
                        let _e6912 = unpack2x16float(_e6887.z);
                        let _e6914 = unpack2x16float(_e6887.w);
                        let _e6916 = unpack2x16float(_e6890.x);
                        let _e6972 = ((((((((((vec3<f32>(_e6892.x, _e6892.y, _e6894.x) * 0.282095f) + (vec3<f32>(_e6894.y, _e6896.x, _e6896.y) * _e6674)) + (vec3<f32>(_e6898.x, _e6898.y, _e6900.x) * _e6675)) + (vec3<f32>(_e6900.y, _e6902.x, _e6902.y) * _e6676)) + (vec3<f32>(_e6904.x, _e6904.y, _e6906.x) * _e6678)) + (vec3<f32>(_e6906.y, _e6908.x, _e6908.y) * _e6680)) + (vec3<f32>(_e6910.x, _e6910.y, _e6912.x) * _e6684)) + (vec3<f32>(_e6912.y, _e6914.x, _e6914.y) * _e6685)) + (vec3<f32>(_e6916.x, _e6916.y, unpack2x16float(_e6890.y).x) * _e6689)) * _e6876);
                        let _e6979 = min((_e6671 + vec3<i32>(0i, 1i, 0i)), _e6690);
                        let _e6988 = (_e6641 + ((_e6979.x + (_e6667.x * (_e6979.y + (_e6667.y * _e6979.z)))) * 4i));
                        let _e6995 = ((((((vec3<f32>(_e6979) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6630) * _e6604) * 2f) - _e6604) - _e6603);
                        let _e7001 = (dot((_e6995 * inverseSqrt(max(dot(_e6995, _e6995), 0.0000000001f))), _e6645) + 1f);
                        let _e7003 = (_e6703.x * _e6673.y);
                        let _e7009 = (_e6988 + 3i);
                        let _e7013 = global_6.member[_e7009][1u];
                        let _e7018 = (((_e7003 * _e6703.z) * ((0.25f * (_e7001 * _e7001)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7013).y > 0.5f)));
                        let _e7021 = global_6.member[_e6988];
                        let _e7025 = global_6.member[(_e6988 + 1i)];
                        let _e7029 = global_6.member[(_e6988 + 2i)];
                        let _e7032 = global_6.member[_e7009];
                        let _e7034 = unpack2x16float(_e7021.x);
                        let _e7036 = unpack2x16float(_e7021.y);
                        let _e7038 = unpack2x16float(_e7021.z);
                        let _e7040 = unpack2x16float(_e7021.w);
                        let _e7042 = unpack2x16float(_e7025.x);
                        let _e7044 = unpack2x16float(_e7025.y);
                        let _e7046 = unpack2x16float(_e7025.z);
                        let _e7048 = unpack2x16float(_e7025.w);
                        let _e7050 = unpack2x16float(_e7029.x);
                        let _e7052 = unpack2x16float(_e7029.y);
                        let _e7054 = unpack2x16float(_e7029.z);
                        let _e7056 = unpack2x16float(_e7029.w);
                        let _e7058 = unpack2x16float(_e7032.x);
                        let _e7114 = ((((((((((vec3<f32>(_e7034.x, _e7034.y, _e7036.x) * 0.282095f) + (vec3<f32>(_e7036.y, _e7038.x, _e7038.y) * _e6674)) + (vec3<f32>(_e7040.x, _e7040.y, _e7042.x) * _e6675)) + (vec3<f32>(_e7042.y, _e7044.x, _e7044.y) * _e6676)) + (vec3<f32>(_e7046.x, _e7046.y, _e7048.x) * _e6678)) + (vec3<f32>(_e7048.y, _e7050.x, _e7050.y) * _e6680)) + (vec3<f32>(_e7052.x, _e7052.y, _e7054.x) * _e6684)) + (vec3<f32>(_e7054.y, _e7056.x, _e7056.y) * _e6685)) + (vec3<f32>(_e7058.x, _e7058.y, unpack2x16float(_e7032.y).x) * _e6689)) * _e7018);
                        let _e7121 = min((_e6671 + vec3<i32>(1i, 1i, 0i)), _e6690);
                        let _e7130 = (_e6641 + ((_e7121.x + (_e6667.x * (_e7121.y + (_e6667.y * _e7121.z)))) * 4i));
                        let _e7137 = ((((((vec3<f32>(_e7121) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6630) * _e6604) * 2f) - _e6604) - _e6603);
                        let _e7143 = (dot((_e7137 * inverseSqrt(max(dot(_e7137, _e7137), 0.0000000001f))), _e6645) + 1f);
                        let _e7144 = (_e6673.x * _e6673.y);
                        let _e7150 = (_e7130 + 3i);
                        let _e7154 = global_6.member[_e7150][1u];
                        let _e7159 = (((_e7144 * _e6703.z) * ((0.25f * (_e7143 * _e7143)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7154).y > 0.5f)));
                        let _e7162 = global_6.member[_e7130];
                        let _e7166 = global_6.member[(_e7130 + 1i)];
                        let _e7170 = global_6.member[(_e7130 + 2i)];
                        let _e7173 = global_6.member[_e7150];
                        let _e7175 = unpack2x16float(_e7162.x);
                        let _e7177 = unpack2x16float(_e7162.y);
                        let _e7179 = unpack2x16float(_e7162.z);
                        let _e7181 = unpack2x16float(_e7162.w);
                        let _e7183 = unpack2x16float(_e7166.x);
                        let _e7185 = unpack2x16float(_e7166.y);
                        let _e7187 = unpack2x16float(_e7166.z);
                        let _e7189 = unpack2x16float(_e7166.w);
                        let _e7191 = unpack2x16float(_e7170.x);
                        let _e7193 = unpack2x16float(_e7170.y);
                        let _e7195 = unpack2x16float(_e7170.z);
                        let _e7197 = unpack2x16float(_e7170.w);
                        let _e7199 = unpack2x16float(_e7173.x);
                        let _e7255 = ((((((((((vec3<f32>(_e7175.x, _e7175.y, _e7177.x) * 0.282095f) + (vec3<f32>(_e7177.y, _e7179.x, _e7179.y) * _e6674)) + (vec3<f32>(_e7181.x, _e7181.y, _e7183.x) * _e6675)) + (vec3<f32>(_e7183.y, _e7185.x, _e7185.y) * _e6676)) + (vec3<f32>(_e7187.x, _e7187.y, _e7189.x) * _e6678)) + (vec3<f32>(_e7189.y, _e7191.x, _e7191.y) * _e6680)) + (vec3<f32>(_e7193.x, _e7193.y, _e7195.x) * _e6684)) + (vec3<f32>(_e7195.y, _e7197.x, _e7197.y) * _e6685)) + (vec3<f32>(_e7199.x, _e7199.y, unpack2x16float(_e7173.y).x) * _e6689)) * _e7159);
                        let _e7262 = min((_e6671 + vec3<i32>(0i, 0i, 1i)), _e6690);
                        let _e7271 = (_e6641 + ((_e7262.x + (_e6667.x * (_e7262.y + (_e6667.y * _e7262.z)))) * 4i));
                        let _e7278 = ((((((vec3<f32>(_e7262) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6630) * _e6604) * 2f) - _e6604) - _e6603);
                        let _e7284 = (dot((_e7278 * inverseSqrt(max(dot(_e7278, _e7278), 0.0000000001f))), _e6645) + 1f);
                        let _e7291 = (_e7271 + 3i);
                        let _e7295 = global_6.member[_e7291][1u];
                        let _e7300 = (((_e6719 * _e6673.z) * ((0.25f * (_e7284 * _e7284)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7295).y > 0.5f)));
                        let _e7303 = global_6.member[_e7271];
                        let _e7307 = global_6.member[(_e7271 + 1i)];
                        let _e7311 = global_6.member[(_e7271 + 2i)];
                        let _e7314 = global_6.member[_e7291];
                        let _e7316 = unpack2x16float(_e7303.x);
                        let _e7318 = unpack2x16float(_e7303.y);
                        let _e7320 = unpack2x16float(_e7303.z);
                        let _e7322 = unpack2x16float(_e7303.w);
                        let _e7324 = unpack2x16float(_e7307.x);
                        let _e7326 = unpack2x16float(_e7307.y);
                        let _e7328 = unpack2x16float(_e7307.z);
                        let _e7330 = unpack2x16float(_e7307.w);
                        let _e7332 = unpack2x16float(_e7311.x);
                        let _e7334 = unpack2x16float(_e7311.y);
                        let _e7336 = unpack2x16float(_e7311.z);
                        let _e7338 = unpack2x16float(_e7311.w);
                        let _e7340 = unpack2x16float(_e7314.x);
                        let _e7396 = ((((((((((vec3<f32>(_e7316.x, _e7316.y, _e7318.x) * 0.282095f) + (vec3<f32>(_e7318.y, _e7320.x, _e7320.y) * _e6674)) + (vec3<f32>(_e7322.x, _e7322.y, _e7324.x) * _e6675)) + (vec3<f32>(_e7324.y, _e7326.x, _e7326.y) * _e6676)) + (vec3<f32>(_e7328.x, _e7328.y, _e7330.x) * _e6678)) + (vec3<f32>(_e7330.y, _e7332.x, _e7332.y) * _e6680)) + (vec3<f32>(_e7334.x, _e7334.y, _e7336.x) * _e6684)) + (vec3<f32>(_e7336.y, _e7338.x, _e7338.y) * _e6685)) + (vec3<f32>(_e7340.x, _e7340.y, unpack2x16float(_e7314.y).x) * _e6689)) * _e7300);
                        let _e7403 = min((_e6671 + vec3<i32>(1i, 0i, 1i)), _e6690);
                        let _e7412 = (_e6641 + ((_e7403.x + (_e6667.x * (_e7403.y + (_e6667.y * _e7403.z)))) * 4i));
                        let _e7419 = ((((((vec3<f32>(_e7403) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6630) * _e6604) * 2f) - _e6604) - _e6603);
                        let _e7425 = (dot((_e7419 * inverseSqrt(max(dot(_e7419, _e7419), 0.0000000001f))), _e6645) + 1f);
                        let _e7431 = (_e7412 + 3i);
                        let _e7435 = global_6.member[_e7431][1u];
                        let _e7440 = (((_e6861 * _e6673.z) * ((0.25f * (_e7425 * _e7425)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7435).y > 0.5f)));
                        let _e7443 = global_6.member[_e7412];
                        let _e7447 = global_6.member[(_e7412 + 1i)];
                        let _e7451 = global_6.member[(_e7412 + 2i)];
                        let _e7454 = global_6.member[_e7431];
                        let _e7456 = unpack2x16float(_e7443.x);
                        let _e7458 = unpack2x16float(_e7443.y);
                        let _e7460 = unpack2x16float(_e7443.z);
                        let _e7462 = unpack2x16float(_e7443.w);
                        let _e7464 = unpack2x16float(_e7447.x);
                        let _e7466 = unpack2x16float(_e7447.y);
                        let _e7468 = unpack2x16float(_e7447.z);
                        let _e7470 = unpack2x16float(_e7447.w);
                        let _e7472 = unpack2x16float(_e7451.x);
                        let _e7474 = unpack2x16float(_e7451.y);
                        let _e7476 = unpack2x16float(_e7451.z);
                        let _e7478 = unpack2x16float(_e7451.w);
                        let _e7480 = unpack2x16float(_e7454.x);
                        let _e7536 = ((((((((((vec3<f32>(_e7456.x, _e7456.y, _e7458.x) * 0.282095f) + (vec3<f32>(_e7458.y, _e7460.x, _e7460.y) * _e6674)) + (vec3<f32>(_e7462.x, _e7462.y, _e7464.x) * _e6675)) + (vec3<f32>(_e7464.y, _e7466.x, _e7466.y) * _e6676)) + (vec3<f32>(_e7468.x, _e7468.y, _e7470.x) * _e6678)) + (vec3<f32>(_e7470.y, _e7472.x, _e7472.y) * _e6680)) + (vec3<f32>(_e7474.x, _e7474.y, _e7476.x) * _e6684)) + (vec3<f32>(_e7476.y, _e7478.x, _e7478.y) * _e6685)) + (vec3<f32>(_e7480.x, _e7480.y, unpack2x16float(_e7454.y).x) * _e6689)) * _e7440);
                        let _e7543 = min((_e6671 + vec3<i32>(0i, 1i, 1i)), _e6690);
                        let _e7552 = (_e6641 + ((_e7543.x + (_e6667.x * (_e7543.y + (_e6667.y * _e7543.z)))) * 4i));
                        let _e7559 = ((((((vec3<f32>(_e7543) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6630) * _e6604) * 2f) - _e6604) - _e6603);
                        let _e7565 = (dot((_e7559 * inverseSqrt(max(dot(_e7559, _e7559), 0.0000000001f))), _e6645) + 1f);
                        let _e7571 = (_e7552 + 3i);
                        let _e7575 = global_6.member[_e7571][1u];
                        let _e7580 = (((_e7003 * _e6673.z) * ((0.25f * (_e7565 * _e7565)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7575).y > 0.5f)));
                        let _e7583 = global_6.member[_e7552];
                        let _e7587 = global_6.member[(_e7552 + 1i)];
                        let _e7591 = global_6.member[(_e7552 + 2i)];
                        let _e7594 = global_6.member[_e7571];
                        let _e7596 = unpack2x16float(_e7583.x);
                        let _e7598 = unpack2x16float(_e7583.y);
                        let _e7600 = unpack2x16float(_e7583.z);
                        let _e7602 = unpack2x16float(_e7583.w);
                        let _e7604 = unpack2x16float(_e7587.x);
                        let _e7606 = unpack2x16float(_e7587.y);
                        let _e7608 = unpack2x16float(_e7587.z);
                        let _e7610 = unpack2x16float(_e7587.w);
                        let _e7612 = unpack2x16float(_e7591.x);
                        let _e7614 = unpack2x16float(_e7591.y);
                        let _e7616 = unpack2x16float(_e7591.z);
                        let _e7618 = unpack2x16float(_e7591.w);
                        let _e7620 = unpack2x16float(_e7594.x);
                        let _e7676 = ((((((((((vec3<f32>(_e7596.x, _e7596.y, _e7598.x) * 0.282095f) + (vec3<f32>(_e7598.y, _e7600.x, _e7600.y) * _e6674)) + (vec3<f32>(_e7602.x, _e7602.y, _e7604.x) * _e6675)) + (vec3<f32>(_e7604.y, _e7606.x, _e7606.y) * _e6676)) + (vec3<f32>(_e7608.x, _e7608.y, _e7610.x) * _e6678)) + (vec3<f32>(_e7610.y, _e7612.x, _e7612.y) * _e6680)) + (vec3<f32>(_e7614.x, _e7614.y, _e7616.x) * _e6684)) + (vec3<f32>(_e7616.y, _e7618.x, _e7618.y) * _e6685)) + (vec3<f32>(_e7620.x, _e7620.y, unpack2x16float(_e7594.y).x) * _e6689)) * _e7580);
                        let _e7683 = min((_e6671 + vec3<i32>(1i, 1i, 1i)), _e6690);
                        let _e7692 = (_e6641 + ((_e7683.x + (_e6667.x * (_e7683.y + (_e6667.y * _e7683.z)))) * 4i));
                        let _e7699 = ((((((vec3<f32>(_e7683) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6630) * _e6604) * 2f) - _e6604) - _e6603);
                        let _e7705 = (dot((_e7699 * inverseSqrt(max(dot(_e7699, _e7699), 0.0000000001f))), _e6645) + 1f);
                        let _e7711 = (_e7692 + 3i);
                        let _e7715 = global_6.member[_e7711][1u];
                        let _e7720 = (((_e7144 * _e6673.z) * ((0.25f * (_e7705 * _e7705)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7715).y > 0.5f)));
                        let _e7723 = global_6.member[_e7692];
                        let _e7727 = global_6.member[(_e7692 + 1i)];
                        let _e7731 = global_6.member[(_e7692 + 2i)];
                        let _e7734 = global_6.member[_e7711];
                        let _e7736 = unpack2x16float(_e7723.x);
                        let _e7738 = unpack2x16float(_e7723.y);
                        let _e7740 = unpack2x16float(_e7723.z);
                        let _e7742 = unpack2x16float(_e7723.w);
                        let _e7744 = unpack2x16float(_e7727.x);
                        let _e7746 = unpack2x16float(_e7727.y);
                        let _e7748 = unpack2x16float(_e7727.z);
                        let _e7750 = unpack2x16float(_e7727.w);
                        let _e7752 = unpack2x16float(_e7731.x);
                        let _e7754 = unpack2x16float(_e7731.y);
                        let _e7756 = unpack2x16float(_e7731.z);
                        let _e7758 = unpack2x16float(_e7731.w);
                        let _e7760 = unpack2x16float(_e7734.x);
                        let _e7816 = ((((((((((vec3<f32>(_e7736.x, _e7736.y, _e7738.x) * 0.282095f) + (vec3<f32>(_e7738.y, _e7740.x, _e7740.y) * _e6674)) + (vec3<f32>(_e7742.x, _e7742.y, _e7744.x) * _e6675)) + (vec3<f32>(_e7744.y, _e7746.x, _e7746.y) * _e6676)) + (vec3<f32>(_e7748.x, _e7748.y, _e7750.x) * _e6678)) + (vec3<f32>(_e7750.y, _e7752.x, _e7752.y) * _e6680)) + (vec3<f32>(_e7754.x, _e7754.y, _e7756.x) * _e6684)) + (vec3<f32>(_e7756.y, _e7758.x, _e7758.y) * _e6685)) + (vec3<f32>(_e7760.x, _e7760.y, unpack2x16float(_e7734.y).x) * _e6689)) * _e7720);
                        let _e7821 = (((((((vec4<f32>(_e6831.x, _e6831.y, _e6831.z, _e6735) + vec4<f32>(_e6972.x, _e6972.y, _e6972.z, _e6876)) + vec4<f32>(_e7114.x, _e7114.y, _e7114.z, _e7018)) + vec4<f32>(_e7255.x, _e7255.y, _e7255.z, _e7159)) + vec4<f32>(_e7396.x, _e7396.y, _e7396.z, _e7300)) + vec4<f32>(_e7536.x, _e7536.y, _e7536.z, _e7440)) + vec4<f32>(_e7676.x, _e7676.y, _e7676.z, _e7580)) + vec4<f32>(_e7816.x, _e7816.y, _e7816.z, _e7720));
                        phi_47122_ = _e6566;
                        if (_e7821.w > 0.00001f) {
                            phi_47122_ = mix(_e6566, ((max(_e7821.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7821.w)) * _e6635.z), vec3(_e6623));
                        }
                        let _e7833 = phi_47122_;
                        phi_47121_ = _e7833;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7835 = phi_47121_;
                        phi_44821_ = _e7835;
                        phi_44820_ = (_e6568 + 1i);
                    }
                }
                let _e16018 = local_172;
                phi_44914_ = _e16018;
            }
            let _e7838 = phi_44914_;
            let _e7841 = global.member_34[0u];
            phi_44935_ = _e6553;
            if (_e7841 > 0.5f) {
                phi_44892_ = vec3<f32>(0f, 0f, 0f);
                phi_44826_ = 0f;
                phi_44825_ = 0i;
                loop {
                    let _e7845 = phi_44892_;
                    let _e7847 = phi_44826_;
                    let _e7849 = phi_44825_;
                    local_120 = _e7847;
                    local_121 = _e7845;
                    if (_e7849 < i32(_e7841)) {
                        if (_e7847 > 0.999f) {
                            break;
                        }
                        let _e7852 = (_e7849 * 8i);
                        let _e7855 = global_6.member[_e7852];
                        let _e7856 = bitcast<vec4<f32>>(_e7855);
                        let _e7860 = global_6.member[(_e7852 + 1i)];
                        let _e7861 = bitcast<vec4<f32>>(_e7860);
                        let _e7865 = global_6.member[(_e7852 + 2i)];
                        let _e7866 = bitcast<vec4<f32>>(_e7865);
                        let _e7867 = _e7856.xyz;
                        let _e7871 = _e7861.xyz;
                        let _e7875 = _e7866.xyz;
                        let _e7879 = vec3<f32>((dot(_e7867, _e1863) + _e7856.w), (dot(_e7871, _e1863) + _e7861.w), (dot(_e7875, _e1863) + _e7866.w));
                        let _e7883 = global_6.member[(_e7852 + 3i)];
                        let _e7884 = bitcast<vec4<f32>>(_e7883);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7889 = (_e7884.xyz - abs(_e7879));
                                let _e7894 = min(_e7889.x, min(_e7889.y, _e7889.z));
                                if (_e7894 <= 0f) {
                                    phi_44827_ = 0f;
                                    break;
                                }
                                if (_e7884.w <= 0f) {
                                    phi_44827_ = 1f;
                                    break;
                                }
                                let _e7898 = min((_e7894 / _e7884.w), 1f);
                                phi_44827_ = ((_e7898 * _e7898) * (3f - (2f * _e7898)));
                                break;
                            }
                        }
                        let _e7904 = phi_44827_;
                        if (_e7904 <= 0f) {
                            phi_47127_ = _e7845;
                            phi_47126_ = _e7847;
                            continue;
                        }
                        let _e7909 = global_6.member[(_e7852 + 4i)];
                        let _e7910 = bitcast<vec4<f32>>(_e7909);
                        let _e7914 = global_6.member[(_e7852 + 5i)];
                        let _e7915 = bitcast<vec4<f32>>(_e7914);
                        let _e7919 = vec3<f32>(dot(_e7867, _e6339), dot(_e7871, _e6339), dot(_e7875, _e6339));
                        if (_e7910.w > 0.5f) {
                            let _e7922 = _e7910.xyz;
                            let _e7924 = -(_e7922);
                            let _e7925 = clamp(_e7879, _e7924, _e7922);
                            let _e7929 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7919));
                            let _e7933 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7924, _e7922, step(vec3<f32>(0f, 0f, 0f), _e7919)) - _e7925) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7919, _e7929)), _e7929);
                            let _e7942 = ((_e7925 + (_e7919 * max(min(_e7933.x, min(_e7933.y, _e7933.z)), 0f))) - _e7915.xyz);
                            if (dot(_e7942, _e7942) > 0.000000000001f) {
                                phi_44828_ = normalize(_e7942);
                            } else {
                                phi_44828_ = _e7919;
                            }
                            let _e7947 = phi_44828_;
                            phi_44829_ = _e7947;
                        } else {
                            phi_44829_ = _e7919;
                        }
                        let _e7949 = phi_44829_;
                        let _e7954 = global_6.member[(_e7852 + 6i)][0u];
                        let _e7955 = bitcast<i32>(_e7954);
                        let _e7966 = vec2<f32>(((atan2(_e7949.x, -(_e7949.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7949.y, -1f, 1f)) * 0.31830987f));
                        let _e7967 = (_e6337 * 5f);
                        let _e7969 = min(i32(_e7967), 4i);
                        local_6 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7971 = local_6[_e7969];
                        let _e7973 = (_e7955 + _e7971.x);
                        let _e7977 = ((_e7966 * vec2<f32>(_e7971.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7978 = floor(_e7977);
                        let _e7979 = (_e7977 - _e7978);
                        let _e7981 = i32(_e7978.x);
                        let _e7983 = i32(_e7978.y);
                        phi_44830_ = _e7981;
                        if (_e7981 < 0i) {
                            phi_44830_ = (_e7981 + _e7971.y);
                        }
                        let _e7988 = phi_44830_;
                        phi_44831_ = _e7988;
                        if (_e7988 >= _e7971.y) {
                            phi_44831_ = (_e7988 - _e7971.y);
                        }
                        let _e7993 = phi_44831_;
                        let _e7994 = (_e7993 + 1i);
                        let _e7996 = select(_e7994, 0i, (_e7994 == _e7971.y));
                        let _e8003 = (_e7973 + (max(_e7983, 0i) * _e7971.y));
                        let _e8004 = (_e8003 + _e7993);
                        let _e8009 = global_6.member[(_e8004 >> bitcast<u32>(1i))];
                        if ((_e8004 & 1i) == 0i) {
                            phi_44837_ = _e8009.xy;
                        } else {
                            phi_44837_ = _e8009.zw;
                        }
                        let _e8015 = phi_44837_;
                        let _e8017 = unpack2x16float(_e8015.x);
                        let _e8024 = (_e8003 + _e7996);
                        let _e8029 = global_6.member[(_e8024 >> bitcast<u32>(1i))];
                        if ((_e8024 & 1i) == 0i) {
                            phi_44839_ = _e8029.xy;
                        } else {
                            phi_44839_ = _e8029.zw;
                        }
                        let _e8035 = phi_44839_;
                        let _e8037 = unpack2x16float(_e8035.x);
                        let _e8045 = (_e7973 + (min((_e7983 + 1i), (_e7971.z - 1i)) * _e7971.y));
                        let _e8046 = (_e8045 + _e7993);
                        let _e8051 = global_6.member[(_e8046 >> bitcast<u32>(1i))];
                        if ((_e8046 & 1i) == 0i) {
                            phi_44842_ = _e8051.xy;
                        } else {
                            phi_44842_ = _e8051.zw;
                        }
                        let _e8057 = phi_44842_;
                        let _e8059 = unpack2x16float(_e8057.x);
                        let _e8066 = (_e8045 + _e7996);
                        let _e8071 = global_6.member[(_e8066 >> bitcast<u32>(1i))];
                        if ((_e8066 & 1i) == 0i) {
                            phi_44843_ = _e8071.xy;
                        } else {
                            phi_44843_ = _e8071.zw;
                        }
                        let _e8077 = phi_44843_;
                        let _e8079 = unpack2x16float(_e8077.x);
                        let _e8087 = vec3(_e7979.x);
                        local_5 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e8095 = local_5[(_e7969 + 1i)];
                        let _e8097 = (_e7955 + _e8095.x);
                        let _e8101 = ((_e7966 * vec2<f32>(_e8095.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e8102 = floor(_e8101);
                        let _e8103 = (_e8101 - _e8102);
                        let _e8105 = i32(_e8102.x);
                        let _e8107 = i32(_e8102.y);
                        phi_44844_ = _e8105;
                        if (_e8105 < 0i) {
                            phi_44844_ = (_e8105 + _e8095.y);
                        }
                        let _e8112 = phi_44844_;
                        phi_44845_ = _e8112;
                        if (_e8112 >= _e8095.y) {
                            phi_44845_ = (_e8112 - _e8095.y);
                        }
                        let _e8117 = phi_44845_;
                        let _e8118 = (_e8117 + 1i);
                        let _e8120 = select(_e8118, 0i, (_e8118 == _e8095.y));
                        let _e8127 = (_e8097 + (max(_e8107, 0i) * _e8095.y));
                        let _e8128 = (_e8127 + _e8117);
                        let _e8133 = global_6.member[(_e8128 >> bitcast<u32>(1i))];
                        if ((_e8128 & 1i) == 0i) {
                            phi_44851_ = _e8133.xy;
                        } else {
                            phi_44851_ = _e8133.zw;
                        }
                        let _e8139 = phi_44851_;
                        let _e8141 = unpack2x16float(_e8139.x);
                        let _e8148 = (_e8127 + _e8120);
                        let _e8153 = global_6.member[(_e8148 >> bitcast<u32>(1i))];
                        if ((_e8148 & 1i) == 0i) {
                            phi_44853_ = _e8153.xy;
                        } else {
                            phi_44853_ = _e8153.zw;
                        }
                        let _e8159 = phi_44853_;
                        let _e8161 = unpack2x16float(_e8159.x);
                        let _e8169 = (_e8097 + (min((_e8107 + 1i), (_e8095.z - 1i)) * _e8095.y));
                        let _e8170 = (_e8169 + _e8117);
                        let _e8175 = global_6.member[(_e8170 >> bitcast<u32>(1i))];
                        if ((_e8170 & 1i) == 0i) {
                            phi_44856_ = _e8175.xy;
                        } else {
                            phi_44856_ = _e8175.zw;
                        }
                        let _e8181 = phi_44856_;
                        let _e8183 = unpack2x16float(_e8181.x);
                        let _e8190 = (_e8169 + _e8120);
                        let _e8195 = global_6.member[(_e8190 >> bitcast<u32>(1i))];
                        if ((_e8190 & 1i) == 0i) {
                            phi_44857_ = _e8195.xy;
                        } else {
                            phi_44857_ = _e8195.zw;
                        }
                        let _e8201 = phi_44857_;
                        let _e8203 = unpack2x16float(_e8201.x);
                        let _e8211 = vec3(_e8103.x);
                        let _e8224 = (_e7904 * (1f - _e7847));
                        phi_47127_ = (_e7845 + ((mix(mix(mix(vec3<f32>(_e8017.x, _e8017.y, unpack2x16float(_e8015.y).x), vec3<f32>(_e8037.x, _e8037.y, unpack2x16float(_e8035.y).x), _e8087), mix(vec3<f32>(_e8059.x, _e8059.y, unpack2x16float(_e8057.y).x), vec3<f32>(_e8079.x, _e8079.y, unpack2x16float(_e8077.y).x), _e8087), vec3(_e7979.y)), mix(mix(vec3<f32>(_e8141.x, _e8141.y, unpack2x16float(_e8139.y).x), vec3<f32>(_e8161.x, _e8161.y, unpack2x16float(_e8159.y).x), _e8211), mix(vec3<f32>(_e8183.x, _e8183.y, unpack2x16float(_e8181.y).x), vec3<f32>(_e8203.x, _e8203.y, unpack2x16float(_e8201.y).x), _e8211), vec3(_e8103.y)), vec3((_e7967 - f32(_e7969)))) * _e7915.w) * _e8224));
                        phi_47126_ = (_e7847 + _e8224);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8229 = phi_47127_;
                        let _e8231 = phi_47126_;
                        phi_44892_ = _e8229;
                        phi_44826_ = _e8231;
                        phi_44825_ = (_e7849 + 1i);
                    }
                }
                let _e8234 = local_120;
                let _e8238 = local_121;
                phi_44935_ = (_e8238 + (_e6553 * (1f - _e8234)));
            }
            let _e8241 = phi_44935_;
            if _e6343 {
                let _e8259 = textureSample(global_13, global_14, (((vec2<f32>(_e3302, _e6337) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_44936_ = _e8259.xy;
            } else {
                let _e8243 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e6337) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_44936_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e8243.x * _e8243.x), exp2((-9.28f * _e3302))) * _e8243.x) + _e8243.y)) + _e8243.zw);
            }
            let _e8262 = phi_44936_;
            let _e8267 = ((_e3306 * _e8262.x) + vec3(_e8262.y));
            let _e8276 = (_e6323 + ((_e8267 * _e8241) * _e2744));
            phi_46561_ = _e8276;
            phi_45899_ = (((_e2825 * (1f - _e2823)) * ((_e6325 * (vec3<f32>(1f, 1f, 1f) - _e3306)) + (((vec3<f32>(1f, 1f, 1f) - _e8267) * _e7838) * _e2744))) + _e8276);
        }
        let _e11831 = phi_46561_;
        let _e11833 = phi_45899_;
        phi_46541_ = _e11831;
        phi_45900_ = _e2825;
        phi_45895_ = _e11833;
    }
    let _e14108 = phi_46541_;
    let _e14110 = phi_45900_;
    let _e14112 = phi_45895_;
    let _e14115 = global_15.member_1[1u];
    let _e14119 = global_15.member_5;
    let _e14121 = textureSample(global_34, global_12, _e486);
    let _e14124 = global_32;
    let _e14130 = -(length(_e1864));
    let _e14133 = global.member_7[3u];
    let _e14139 = global.member_9[3u];
    phi_46105_ = (1f - exp((_e14130 * _e14133)));
    if (_e14139 != 0f) {
        let _e14143 = (_e14139 * (_e1863 - _e1862).y);
        if (abs(_e14143) < 0.0001f) {
            phi_46102_ = (1f - (0.5f * _e14143));
        } else {
            phi_46102_ = ((1f - exp(min(-(_e14143), 60f))) / _e14143);
        }
        let _e14154 = phi_46102_;
        let _e14158 = global.member_6[1u];
        let _e14161 = global.member_6[3u];
        phi_46105_ = (1f - exp(((_e14130 * (_e14133 * exp(min((-(_e14139) * (_e14158 - _e14161)), 30f)))) * _e14154)));
    }
    let _e14172 = phi_46105_;
    let _e14174 = global.member_7;
    let _e14180 = global.member_34[2u];
    phi_46536_ = mix((mix(_e14112, _e14110, vec3(_e14115)) + ((_e14119.xyz * _e14121.xyz) * (vec3<f32>(1f, 1f, 1f) + _e14124.yzw))), _e14174.xyz, vec3(_e14172));
    if (_e14180 > 0.5f) {
        let _e14184 = global.member_29[0u];
        if (_e14184 > 0.5f) {
            let _e14202 = global.member_29;
            let _e14209 = ((_e14202.z * _e1855.x) - (_e14202.w * _e1855.z));
            let _e14213 = ((_e14202.w * _e1855.x) + (_e14202.z * _e1855.z));
            let _e14217 = (1.092548f * _e14209);
            local_4 = array<f32, 9>(0.282095f, (0.488603f * _e1855.y), (0.488603f * _e14213), (0.488603f * _e14209), (_e14217 * _e1855.y), ((1.092548f * _e1855.y) * _e14213), (0.315392f * (((3f * _e14213) * _e14213) - 1f)), (_e14217 * _e14213), (0.546274f * ((_e14209 * _e14209) - (_e1855.y * _e1855.y))));
            phi_46323_ = vec3<f32>(0f, 0f, 0f);
            phi_46322_ = 0i;
            loop {
                let _e14232 = phi_46323_;
                let _e14234 = phi_46322_;
                local_146 = _e14232;
                if (_e14234 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e14238 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e14234, 0i)), 0i);
                    let _e14241 = local_4[_e14234];
                    phi_46323_ = (_e14232 + (_e14238.xyz * _e14241));
                    phi_46322_ = (_e14234 + 1i);
                }
            }
            let _e14246 = local_146;
            let _e14250 = global.member_29[1u];
            phi_46324_ = (max(_e14246, vec3<f32>(0f, 0f, 0f)) * _e14250);
        } else {
            let _e14187 = global.member_9;
            let _e14190 = global.member_8;
            let _e14199 = global.member_8[3u];
            phi_46324_ = (mix(_e14187.xyz, _e14190.xyz, vec3(((_e1855.y * 0.5f) + 0.5f))) * _e14199);
        }
        let _e14253 = phi_46324_;
        let _e14256 = global.member_34[1u];
        phi_46329_ = _e14253;
        if (_e14256 > 0.5f) {
            let _e14261 = global.member_34[0u];
            phi_46328_ = _e14253;
            phi_46327_ = 0i;
            loop {
                let _e14264 = phi_46328_;
                let _e14266 = phi_46327_;
                local_181 = _e14264;
                if (_e14266 < i32(_e14256)) {
                    let _e14269 = (8i * (i32(_e14261) + _e14266));
                    let _e14273 = global_6.member[(_e14269 + 3i)];
                    let _e14274 = bitcast<vec4<f32>>(_e14273);
                    let _e14277 = global_6.member[_e14269];
                    let _e14278 = bitcast<vec4<f32>>(_e14277);
                    let _e14282 = global_6.member[(_e14269 + 1i)];
                    let _e14283 = bitcast<vec4<f32>>(_e14282);
                    let _e14287 = global_6.member[(_e14269 + 2i)];
                    let _e14288 = bitcast<vec4<f32>>(_e14287);
                    let _e14289 = _e14278.xyz;
                    let _e14293 = _e14283.xyz;
                    let _e14297 = _e14288.xyz;
                    let _e14301 = vec3<f32>((dot(_e14289, _e1863) + _e14278.w), (dot(_e14293, _e1863) + _e14283.w), (dot(_e14297, _e1863) + _e14288.w));
                    let _e14302 = _e14274.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e14306 = (_e14302 - abs(_e14301));
                            let _e14311 = min(_e14306.x, min(_e14306.y, _e14306.z));
                            if (_e14311 <= 0f) {
                                phi_46894_ = 0f;
                                break;
                            }
                            if (_e14274.w <= 0f) {
                                phi_46894_ = 1f;
                                break;
                            }
                            let _e14315 = min((_e14311 / _e14274.w), 1f);
                            phi_46894_ = ((_e14315 * _e14315) * (3f - (2f * _e14315)));
                            break;
                        }
                    }
                    let _e14321 = phi_46894_;
                    if (_e14321 <= 0f) {
                        phi_47248_ = _e14264;
                        continue;
                    }
                    let _e14326 = global_6.member[(_e14269 + 4i)];
                    let _e14328 = bitcast<vec4<f32>>(_e14326).xyz;
                    let _e14332 = global_6.member[(_e14269 + 5i)];
                    let _e14333 = bitcast<vec4<f32>>(_e14332);
                    let _e14338 = global_6.member[(_e14269 + 6i)][0u];
                    let _e14339 = bitcast<i32>(_e14338);
                    let _e14340 = dot(_e14289, _e1855);
                    let _e14341 = dot(_e14293, _e1855);
                    let _e14342 = dot(_e14297, _e1855);
                    let _e14343 = vec3<f32>(_e14340, _e14341, _e14342);
                    let _e14349 = ((_e1863 + (_e1855 * _e14333.x)) + (_e1865 * _e14333.y));
                    let _e14364 = clamp(((((vec3<f32>((dot(_e14289, _e14349) + _e14278.w), (dot(_e14293, _e14349) + _e14283.w), (dot(_e14297, _e14349) + _e14288.w)) + _e14302) / max((_e14302 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e14328) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e14328 - vec3<f32>(1f, 1f, 1f)));
                    let _e14365 = vec3<i32>(_e14328);
                    let _e14369 = min(vec3<i32>(_e14364), max((_e14365 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e14371 = (_e14364 - vec3<f32>(_e14369));
                    let _e14372 = (0.488603f * _e14341);
                    let _e14373 = (0.488603f * _e14342);
                    let _e14374 = (0.488603f * _e14340);
                    let _e14375 = (1.092548f * _e14340);
                    let _e14376 = (_e14375 * _e14341);
                    let _e14378 = ((1.092548f * _e14341) * _e14342);
                    let _e14382 = (0.315392f * (((3f * _e14342) * _e14342) - 1f));
                    let _e14383 = (_e14375 * _e14342);
                    let _e14387 = (0.546274f * ((_e14340 * _e14340) - (_e14341 * _e14341)));
                    let _e14388 = (_e14365 - vec3<i32>(1i, 1i, 1i));
                    let _e14389 = min(_e14369, _e14388);
                    let _e14400 = (_e14339 + ((_e14389.x + (_e14365.x * (_e14389.y + (_e14365.y * _e14389.z)))) * 4i));
                    let _e14401 = (vec3<f32>(1f, 1f, 1f) - _e14371);
                    let _e14408 = ((((((vec3<f32>(_e14389) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e14328) * _e14302) * 2f) - _e14302) - _e14301);
                    let _e14414 = (dot((_e14408 * inverseSqrt(max(dot(_e14408, _e14408), 0.0000000001f))), _e14343) + 1f);
                    let _e14417 = (_e14401.x * _e14401.y);
                    let _e14424 = (_e14400 + 3i);
                    let _e14428 = global_6.member[_e14424][1u];
                    let _e14433 = (((_e14417 * _e14401.z) * ((0.25f * (_e14414 * _e14414)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14428).y > 0.5f)));
                    let _e14436 = global_6.member[_e14400];
                    let _e14440 = global_6.member[(_e14400 + 1i)];
                    let _e14444 = global_6.member[(_e14400 + 2i)];
                    let _e14447 = global_6.member[_e14424];
                    let _e14449 = unpack2x16float(_e14436.x);
                    let _e14451 = unpack2x16float(_e14436.y);
                    let _e14453 = unpack2x16float(_e14436.z);
                    let _e14455 = unpack2x16float(_e14436.w);
                    let _e14457 = unpack2x16float(_e14440.x);
                    let _e14459 = unpack2x16float(_e14440.y);
                    let _e14461 = unpack2x16float(_e14440.z);
                    let _e14463 = unpack2x16float(_e14440.w);
                    let _e14465 = unpack2x16float(_e14444.x);
                    let _e14467 = unpack2x16float(_e14444.y);
                    let _e14469 = unpack2x16float(_e14444.z);
                    let _e14471 = unpack2x16float(_e14444.w);
                    let _e14473 = unpack2x16float(_e14447.x);
                    let _e14529 = ((((((((((vec3<f32>(_e14449.x, _e14449.y, _e14451.x) * 0.282095f) + (vec3<f32>(_e14451.y, _e14453.x, _e14453.y) * _e14372)) + (vec3<f32>(_e14455.x, _e14455.y, _e14457.x) * _e14373)) + (vec3<f32>(_e14457.y, _e14459.x, _e14459.y) * _e14374)) + (vec3<f32>(_e14461.x, _e14461.y, _e14463.x) * _e14376)) + (vec3<f32>(_e14463.y, _e14465.x, _e14465.y) * _e14378)) + (vec3<f32>(_e14467.x, _e14467.y, _e14469.x) * _e14382)) + (vec3<f32>(_e14469.y, _e14471.x, _e14471.y) * _e14383)) + (vec3<f32>(_e14473.x, _e14473.y, unpack2x16float(_e14447.y).x) * _e14387)) * _e14433);
                    let _e14535 = min((_e14369 + vec3<i32>(1i, 0i, 0i)), _e14388);
                    let _e14544 = (_e14339 + ((_e14535.x + (_e14365.x * (_e14535.y + (_e14365.y * _e14535.z)))) * 4i));
                    let _e14551 = ((((((vec3<f32>(_e14535) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e14328) * _e14302) * 2f) - _e14302) - _e14301);
                    let _e14557 = (dot((_e14551 * inverseSqrt(max(dot(_e14551, _e14551), 0.0000000001f))), _e14343) + 1f);
                    let _e14559 = (_e14371.x * _e14401.y);
                    let _e14565 = (_e14544 + 3i);
                    let _e14569 = global_6.member[_e14565][1u];
                    let _e14574 = (((_e14559 * _e14401.z) * ((0.25f * (_e14557 * _e14557)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14569).y > 0.5f)));
                    let _e14577 = global_6.member[_e14544];
                    let _e14581 = global_6.member[(_e14544 + 1i)];
                    let _e14585 = global_6.member[(_e14544 + 2i)];
                    let _e14588 = global_6.member[_e14565];
                    let _e14590 = unpack2x16float(_e14577.x);
                    let _e14592 = unpack2x16float(_e14577.y);
                    let _e14594 = unpack2x16float(_e14577.z);
                    let _e14596 = unpack2x16float(_e14577.w);
                    let _e14598 = unpack2x16float(_e14581.x);
                    let _e14600 = unpack2x16float(_e14581.y);
                    let _e14602 = unpack2x16float(_e14581.z);
                    let _e14604 = unpack2x16float(_e14581.w);
                    let _e14606 = unpack2x16float(_e14585.x);
                    let _e14608 = unpack2x16float(_e14585.y);
                    let _e14610 = unpack2x16float(_e14585.z);
                    let _e14612 = unpack2x16float(_e14585.w);
                    let _e14614 = unpack2x16float(_e14588.x);
                    let _e14670 = ((((((((((vec3<f32>(_e14590.x, _e14590.y, _e14592.x) * 0.282095f) + (vec3<f32>(_e14592.y, _e14594.x, _e14594.y) * _e14372)) + (vec3<f32>(_e14596.x, _e14596.y, _e14598.x) * _e14373)) + (vec3<f32>(_e14598.y, _e14600.x, _e14600.y) * _e14374)) + (vec3<f32>(_e14602.x, _e14602.y, _e14604.x) * _e14376)) + (vec3<f32>(_e14604.y, _e14606.x, _e14606.y) * _e14378)) + (vec3<f32>(_e14608.x, _e14608.y, _e14610.x) * _e14382)) + (vec3<f32>(_e14610.y, _e14612.x, _e14612.y) * _e14383)) + (vec3<f32>(_e14614.x, _e14614.y, unpack2x16float(_e14588.y).x) * _e14387)) * _e14574);
                    let _e14677 = min((_e14369 + vec3<i32>(0i, 1i, 0i)), _e14388);
                    let _e14686 = (_e14339 + ((_e14677.x + (_e14365.x * (_e14677.y + (_e14365.y * _e14677.z)))) * 4i));
                    let _e14693 = ((((((vec3<f32>(_e14677) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e14328) * _e14302) * 2f) - _e14302) - _e14301);
                    let _e14699 = (dot((_e14693 * inverseSqrt(max(dot(_e14693, _e14693), 0.0000000001f))), _e14343) + 1f);
                    let _e14701 = (_e14401.x * _e14371.y);
                    let _e14707 = (_e14686 + 3i);
                    let _e14711 = global_6.member[_e14707][1u];
                    let _e14716 = (((_e14701 * _e14401.z) * ((0.25f * (_e14699 * _e14699)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14711).y > 0.5f)));
                    let _e14719 = global_6.member[_e14686];
                    let _e14723 = global_6.member[(_e14686 + 1i)];
                    let _e14727 = global_6.member[(_e14686 + 2i)];
                    let _e14730 = global_6.member[_e14707];
                    let _e14732 = unpack2x16float(_e14719.x);
                    let _e14734 = unpack2x16float(_e14719.y);
                    let _e14736 = unpack2x16float(_e14719.z);
                    let _e14738 = unpack2x16float(_e14719.w);
                    let _e14740 = unpack2x16float(_e14723.x);
                    let _e14742 = unpack2x16float(_e14723.y);
                    let _e14744 = unpack2x16float(_e14723.z);
                    let _e14746 = unpack2x16float(_e14723.w);
                    let _e14748 = unpack2x16float(_e14727.x);
                    let _e14750 = unpack2x16float(_e14727.y);
                    let _e14752 = unpack2x16float(_e14727.z);
                    let _e14754 = unpack2x16float(_e14727.w);
                    let _e14756 = unpack2x16float(_e14730.x);
                    let _e14812 = ((((((((((vec3<f32>(_e14732.x, _e14732.y, _e14734.x) * 0.282095f) + (vec3<f32>(_e14734.y, _e14736.x, _e14736.y) * _e14372)) + (vec3<f32>(_e14738.x, _e14738.y, _e14740.x) * _e14373)) + (vec3<f32>(_e14740.y, _e14742.x, _e14742.y) * _e14374)) + (vec3<f32>(_e14744.x, _e14744.y, _e14746.x) * _e14376)) + (vec3<f32>(_e14746.y, _e14748.x, _e14748.y) * _e14378)) + (vec3<f32>(_e14750.x, _e14750.y, _e14752.x) * _e14382)) + (vec3<f32>(_e14752.y, _e14754.x, _e14754.y) * _e14383)) + (vec3<f32>(_e14756.x, _e14756.y, unpack2x16float(_e14730.y).x) * _e14387)) * _e14716);
                    let _e14819 = min((_e14369 + vec3<i32>(1i, 1i, 0i)), _e14388);
                    let _e14828 = (_e14339 + ((_e14819.x + (_e14365.x * (_e14819.y + (_e14365.y * _e14819.z)))) * 4i));
                    let _e14835 = ((((((vec3<f32>(_e14819) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e14328) * _e14302) * 2f) - _e14302) - _e14301);
                    let _e14841 = (dot((_e14835 * inverseSqrt(max(dot(_e14835, _e14835), 0.0000000001f))), _e14343) + 1f);
                    let _e14842 = (_e14371.x * _e14371.y);
                    let _e14848 = (_e14828 + 3i);
                    let _e14852 = global_6.member[_e14848][1u];
                    let _e14857 = (((_e14842 * _e14401.z) * ((0.25f * (_e14841 * _e14841)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14852).y > 0.5f)));
                    let _e14860 = global_6.member[_e14828];
                    let _e14864 = global_6.member[(_e14828 + 1i)];
                    let _e14868 = global_6.member[(_e14828 + 2i)];
                    let _e14871 = global_6.member[_e14848];
                    let _e14873 = unpack2x16float(_e14860.x);
                    let _e14875 = unpack2x16float(_e14860.y);
                    let _e14877 = unpack2x16float(_e14860.z);
                    let _e14879 = unpack2x16float(_e14860.w);
                    let _e14881 = unpack2x16float(_e14864.x);
                    let _e14883 = unpack2x16float(_e14864.y);
                    let _e14885 = unpack2x16float(_e14864.z);
                    let _e14887 = unpack2x16float(_e14864.w);
                    let _e14889 = unpack2x16float(_e14868.x);
                    let _e14891 = unpack2x16float(_e14868.y);
                    let _e14893 = unpack2x16float(_e14868.z);
                    let _e14895 = unpack2x16float(_e14868.w);
                    let _e14897 = unpack2x16float(_e14871.x);
                    let _e14953 = ((((((((((vec3<f32>(_e14873.x, _e14873.y, _e14875.x) * 0.282095f) + (vec3<f32>(_e14875.y, _e14877.x, _e14877.y) * _e14372)) + (vec3<f32>(_e14879.x, _e14879.y, _e14881.x) * _e14373)) + (vec3<f32>(_e14881.y, _e14883.x, _e14883.y) * _e14374)) + (vec3<f32>(_e14885.x, _e14885.y, _e14887.x) * _e14376)) + (vec3<f32>(_e14887.y, _e14889.x, _e14889.y) * _e14378)) + (vec3<f32>(_e14891.x, _e14891.y, _e14893.x) * _e14382)) + (vec3<f32>(_e14893.y, _e14895.x, _e14895.y) * _e14383)) + (vec3<f32>(_e14897.x, _e14897.y, unpack2x16float(_e14871.y).x) * _e14387)) * _e14857);
                    let _e14960 = min((_e14369 + vec3<i32>(0i, 0i, 1i)), _e14388);
                    let _e14969 = (_e14339 + ((_e14960.x + (_e14365.x * (_e14960.y + (_e14365.y * _e14960.z)))) * 4i));
                    let _e14976 = ((((((vec3<f32>(_e14960) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e14328) * _e14302) * 2f) - _e14302) - _e14301);
                    let _e14982 = (dot((_e14976 * inverseSqrt(max(dot(_e14976, _e14976), 0.0000000001f))), _e14343) + 1f);
                    let _e14989 = (_e14969 + 3i);
                    let _e14993 = global_6.member[_e14989][1u];
                    let _e14998 = (((_e14417 * _e14371.z) * ((0.25f * (_e14982 * _e14982)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14993).y > 0.5f)));
                    let _e15001 = global_6.member[_e14969];
                    let _e15005 = global_6.member[(_e14969 + 1i)];
                    let _e15009 = global_6.member[(_e14969 + 2i)];
                    let _e15012 = global_6.member[_e14989];
                    let _e15014 = unpack2x16float(_e15001.x);
                    let _e15016 = unpack2x16float(_e15001.y);
                    let _e15018 = unpack2x16float(_e15001.z);
                    let _e15020 = unpack2x16float(_e15001.w);
                    let _e15022 = unpack2x16float(_e15005.x);
                    let _e15024 = unpack2x16float(_e15005.y);
                    let _e15026 = unpack2x16float(_e15005.z);
                    let _e15028 = unpack2x16float(_e15005.w);
                    let _e15030 = unpack2x16float(_e15009.x);
                    let _e15032 = unpack2x16float(_e15009.y);
                    let _e15034 = unpack2x16float(_e15009.z);
                    let _e15036 = unpack2x16float(_e15009.w);
                    let _e15038 = unpack2x16float(_e15012.x);
                    let _e15094 = ((((((((((vec3<f32>(_e15014.x, _e15014.y, _e15016.x) * 0.282095f) + (vec3<f32>(_e15016.y, _e15018.x, _e15018.y) * _e14372)) + (vec3<f32>(_e15020.x, _e15020.y, _e15022.x) * _e14373)) + (vec3<f32>(_e15022.y, _e15024.x, _e15024.y) * _e14374)) + (vec3<f32>(_e15026.x, _e15026.y, _e15028.x) * _e14376)) + (vec3<f32>(_e15028.y, _e15030.x, _e15030.y) * _e14378)) + (vec3<f32>(_e15032.x, _e15032.y, _e15034.x) * _e14382)) + (vec3<f32>(_e15034.y, _e15036.x, _e15036.y) * _e14383)) + (vec3<f32>(_e15038.x, _e15038.y, unpack2x16float(_e15012.y).x) * _e14387)) * _e14998);
                    let _e15101 = min((_e14369 + vec3<i32>(1i, 0i, 1i)), _e14388);
                    let _e15110 = (_e14339 + ((_e15101.x + (_e14365.x * (_e15101.y + (_e14365.y * _e15101.z)))) * 4i));
                    let _e15117 = ((((((vec3<f32>(_e15101) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e14328) * _e14302) * 2f) - _e14302) - _e14301);
                    let _e15123 = (dot((_e15117 * inverseSqrt(max(dot(_e15117, _e15117), 0.0000000001f))), _e14343) + 1f);
                    let _e15129 = (_e15110 + 3i);
                    let _e15133 = global_6.member[_e15129][1u];
                    let _e15138 = (((_e14559 * _e14371.z) * ((0.25f * (_e15123 * _e15123)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e15133).y > 0.5f)));
                    let _e15141 = global_6.member[_e15110];
                    let _e15145 = global_6.member[(_e15110 + 1i)];
                    let _e15149 = global_6.member[(_e15110 + 2i)];
                    let _e15152 = global_6.member[_e15129];
                    let _e15154 = unpack2x16float(_e15141.x);
                    let _e15156 = unpack2x16float(_e15141.y);
                    let _e15158 = unpack2x16float(_e15141.z);
                    let _e15160 = unpack2x16float(_e15141.w);
                    let _e15162 = unpack2x16float(_e15145.x);
                    let _e15164 = unpack2x16float(_e15145.y);
                    let _e15166 = unpack2x16float(_e15145.z);
                    let _e15168 = unpack2x16float(_e15145.w);
                    let _e15170 = unpack2x16float(_e15149.x);
                    let _e15172 = unpack2x16float(_e15149.y);
                    let _e15174 = unpack2x16float(_e15149.z);
                    let _e15176 = unpack2x16float(_e15149.w);
                    let _e15178 = unpack2x16float(_e15152.x);
                    let _e15234 = ((((((((((vec3<f32>(_e15154.x, _e15154.y, _e15156.x) * 0.282095f) + (vec3<f32>(_e15156.y, _e15158.x, _e15158.y) * _e14372)) + (vec3<f32>(_e15160.x, _e15160.y, _e15162.x) * _e14373)) + (vec3<f32>(_e15162.y, _e15164.x, _e15164.y) * _e14374)) + (vec3<f32>(_e15166.x, _e15166.y, _e15168.x) * _e14376)) + (vec3<f32>(_e15168.y, _e15170.x, _e15170.y) * _e14378)) + (vec3<f32>(_e15172.x, _e15172.y, _e15174.x) * _e14382)) + (vec3<f32>(_e15174.y, _e15176.x, _e15176.y) * _e14383)) + (vec3<f32>(_e15178.x, _e15178.y, unpack2x16float(_e15152.y).x) * _e14387)) * _e15138);
                    let _e15241 = min((_e14369 + vec3<i32>(0i, 1i, 1i)), _e14388);
                    let _e15250 = (_e14339 + ((_e15241.x + (_e14365.x * (_e15241.y + (_e14365.y * _e15241.z)))) * 4i));
                    let _e15257 = ((((((vec3<f32>(_e15241) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e14328) * _e14302) * 2f) - _e14302) - _e14301);
                    let _e15263 = (dot((_e15257 * inverseSqrt(max(dot(_e15257, _e15257), 0.0000000001f))), _e14343) + 1f);
                    let _e15269 = (_e15250 + 3i);
                    let _e15273 = global_6.member[_e15269][1u];
                    let _e15278 = (((_e14701 * _e14371.z) * ((0.25f * (_e15263 * _e15263)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e15273).y > 0.5f)));
                    let _e15281 = global_6.member[_e15250];
                    let _e15285 = global_6.member[(_e15250 + 1i)];
                    let _e15289 = global_6.member[(_e15250 + 2i)];
                    let _e15292 = global_6.member[_e15269];
                    let _e15294 = unpack2x16float(_e15281.x);
                    let _e15296 = unpack2x16float(_e15281.y);
                    let _e15298 = unpack2x16float(_e15281.z);
                    let _e15300 = unpack2x16float(_e15281.w);
                    let _e15302 = unpack2x16float(_e15285.x);
                    let _e15304 = unpack2x16float(_e15285.y);
                    let _e15306 = unpack2x16float(_e15285.z);
                    let _e15308 = unpack2x16float(_e15285.w);
                    let _e15310 = unpack2x16float(_e15289.x);
                    let _e15312 = unpack2x16float(_e15289.y);
                    let _e15314 = unpack2x16float(_e15289.z);
                    let _e15316 = unpack2x16float(_e15289.w);
                    let _e15318 = unpack2x16float(_e15292.x);
                    let _e15374 = ((((((((((vec3<f32>(_e15294.x, _e15294.y, _e15296.x) * 0.282095f) + (vec3<f32>(_e15296.y, _e15298.x, _e15298.y) * _e14372)) + (vec3<f32>(_e15300.x, _e15300.y, _e15302.x) * _e14373)) + (vec3<f32>(_e15302.y, _e15304.x, _e15304.y) * _e14374)) + (vec3<f32>(_e15306.x, _e15306.y, _e15308.x) * _e14376)) + (vec3<f32>(_e15308.y, _e15310.x, _e15310.y) * _e14378)) + (vec3<f32>(_e15312.x, _e15312.y, _e15314.x) * _e14382)) + (vec3<f32>(_e15314.y, _e15316.x, _e15316.y) * _e14383)) + (vec3<f32>(_e15318.x, _e15318.y, unpack2x16float(_e15292.y).x) * _e14387)) * _e15278);
                    let _e15381 = min((_e14369 + vec3<i32>(1i, 1i, 1i)), _e14388);
                    let _e15390 = (_e14339 + ((_e15381.x + (_e14365.x * (_e15381.y + (_e14365.y * _e15381.z)))) * 4i));
                    let _e15397 = ((((((vec3<f32>(_e15381) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e14328) * _e14302) * 2f) - _e14302) - _e14301);
                    let _e15403 = (dot((_e15397 * inverseSqrt(max(dot(_e15397, _e15397), 0.0000000001f))), _e14343) + 1f);
                    let _e15409 = (_e15390 + 3i);
                    let _e15413 = global_6.member[_e15409][1u];
                    let _e15418 = (((_e14842 * _e14371.z) * ((0.25f * (_e15403 * _e15403)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e15413).y > 0.5f)));
                    let _e15421 = global_6.member[_e15390];
                    let _e15425 = global_6.member[(_e15390 + 1i)];
                    let _e15429 = global_6.member[(_e15390 + 2i)];
                    let _e15432 = global_6.member[_e15409];
                    let _e15434 = unpack2x16float(_e15421.x);
                    let _e15436 = unpack2x16float(_e15421.y);
                    let _e15438 = unpack2x16float(_e15421.z);
                    let _e15440 = unpack2x16float(_e15421.w);
                    let _e15442 = unpack2x16float(_e15425.x);
                    let _e15444 = unpack2x16float(_e15425.y);
                    let _e15446 = unpack2x16float(_e15425.z);
                    let _e15448 = unpack2x16float(_e15425.w);
                    let _e15450 = unpack2x16float(_e15429.x);
                    let _e15452 = unpack2x16float(_e15429.y);
                    let _e15454 = unpack2x16float(_e15429.z);
                    let _e15456 = unpack2x16float(_e15429.w);
                    let _e15458 = unpack2x16float(_e15432.x);
                    let _e15514 = ((((((((((vec3<f32>(_e15434.x, _e15434.y, _e15436.x) * 0.282095f) + (vec3<f32>(_e15436.y, _e15438.x, _e15438.y) * _e14372)) + (vec3<f32>(_e15440.x, _e15440.y, _e15442.x) * _e14373)) + (vec3<f32>(_e15442.y, _e15444.x, _e15444.y) * _e14374)) + (vec3<f32>(_e15446.x, _e15446.y, _e15448.x) * _e14376)) + (vec3<f32>(_e15448.y, _e15450.x, _e15450.y) * _e14378)) + (vec3<f32>(_e15452.x, _e15452.y, _e15454.x) * _e14382)) + (vec3<f32>(_e15454.y, _e15456.x, _e15456.y) * _e14383)) + (vec3<f32>(_e15458.x, _e15458.y, unpack2x16float(_e15432.y).x) * _e14387)) * _e15418);
                    let _e15519 = (((((((vec4<f32>(_e14529.x, _e14529.y, _e14529.z, _e14433) + vec4<f32>(_e14670.x, _e14670.y, _e14670.z, _e14574)) + vec4<f32>(_e14812.x, _e14812.y, _e14812.z, _e14716)) + vec4<f32>(_e14953.x, _e14953.y, _e14953.z, _e14857)) + vec4<f32>(_e15094.x, _e15094.y, _e15094.z, _e14998)) + vec4<f32>(_e15234.x, _e15234.y, _e15234.z, _e15138)) + vec4<f32>(_e15374.x, _e15374.y, _e15374.z, _e15278)) + vec4<f32>(_e15514.x, _e15514.y, _e15514.z, _e15418));
                    phi_47249_ = _e14264;
                    if (_e15519.w > 0.00001f) {
                        phi_47249_ = mix(_e14264, ((max(_e15519.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e15519.w)) * _e14333.z), vec3(_e14321));
                    }
                    let _e15531 = phi_47249_;
                    phi_47248_ = _e15531;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e15533 = phi_47248_;
                    phi_46328_ = _e15533;
                    phi_46327_ = (_e14266 + 1i);
                }
            }
            let _e16215 = local_181;
            phi_46329_ = _e16215;
        }
        let _e15536 = phi_46329_;
        phi_46536_ = (_e15536 * _e2744);
    }
    let _e15539 = phi_46536_;
    let _e15542 = global.member_33[3u];
    phi_46576_ = _e15539;
    if (_e15542 > 0.5f) {
        phi_46576_ = (_e15539 / (vec3<f32>(1f, 1f, 1f) + _e15539));
    }
    let _e15547 = phi_46576_;
    let _e15550 = global_27.member_1[3u];
    let _e15551 = (_e15550 > 0.5f);
    phi_8843_ = _e15551;
    if _e15551 {
        phi_8843_ = (_e15542 < 0.5f);
    }
    let _e15554 = phi_8843_;
    phi_46577_ = ((_e654 * _e657) * _e644.w);
    if _e15554 {
        phi_46577_ = (-1f - max(dot((_e14108 * (1f - _e14172)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e15561 = phi_46577_;
    global_35 = vec4<f32>(_e15547.x, _e15547.y, _e15547.z, _e15561);
    let _e15566 = global_37;
    let _e15567 = global_38;
    switch bitcast<i32>(0u) {
        default: {
            if (_e15567.w <= 0f) {
                phi_46893_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_46893_ = (((_e15567.xy / vec2(_e15567.w)) - (_e15566.xy / vec2(_e15566.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e15581 = phi_46893_;
    global_36 = _e15581;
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
    global_32 = param_11;
    global_37 = param_12;
    global_38 = param_13;
    function_();
    let _e30 = global_35;
    let _e31 = global_36;
    return FragmentOutput(_e30, _e31);
}
