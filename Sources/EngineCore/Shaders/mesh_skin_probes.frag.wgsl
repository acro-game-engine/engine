// Generated from mesh_skin_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 207e2c0958439985
// glsl-fnv1a64: 85dc6b26f875615b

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
@group(2) @binding(12) 
var global_29: texture_2d<f32>;
var<private> global_30: vec4<f32>;
@group(2) @binding(10) 
var global_31: texture_2d<f32>;
@group(2) @binding(13) 
var global_32: texture_2d<f32>;
var<private> global_33: vec4<f32>;
var<private> global_34: vec2<f32>;
var<private> global_35: vec4<f32>;
var<private> global_36: vec4<f32>;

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
    var phi_40063_: vec2<f32>;
    var phi_40064_: vec2<f32>;
    var phi_40065_: vec2<f32>;
    var phi_40066_: vec2<f32>;
    var phi_40067_: vec2<f32>;
    var phi_40068_: vec2<f32>;
    var phi_40069_: vec2<f32>;
    var phi_40070_: vec2<f32>;
    var phi_40071_: vec2<f32>;
    var phi_40072_: vec4<f32>;
    var phi_40073_: vec4<f32>;
    var phi_40074_: vec4<f32>;
    var phi_40245_: vec4<f32>;
    var phi_40223_: vec2<f32>;
    var phi_40196_: vec4<f32>;
    var phi_40176_: vec2<f32>;
    var phi_40151_: vec4<f32>;
    var phi_40132_: vec2<f32>;
    var phi_40113_: vec3<f32>;
    var phi_40093_: vec3<f32>;
    var phi_40075_: vec4<f32>;
    var phi_40078_: vec3<f32>;
    var phi_40076_: f32;
    var local_51: vec3<f32>;
    var phi_41113_: vec2<f32>;
    var phi_41039_: f32;
    var phi_40450_: vec3<f32>;
    var phi_40081_: vec3<f32>;
    var phi_40108_: vec3<f32>;
    var phi_40922_: vec4<f32>;
    var phi_40090_: vec3<f32>;
    var phi_40082_: vec3<f32>;
    var phi_40163_: vec2<f32>;
    var phi_40164_: vec3<f32>;
    var phi_40214_: vec3<f32>;
    var phi_40207_: vec2<f32>;
    var phi_40208_: vec3<f32>;
    var phi_40263_: vec3<f32>;
    var phi_40256_: vec2<f32>;
    var phi_40257_: vec3<f32>;
    var phi_40264_: vec3<f32>;
    var phi_40084_: vec2<f32>;
    var phi_40085_: vec3<f32>;
    var phi_40270_: vec3<f32>;
    var phi_40269_: vec3<f32>;
    var phi_40268_: vec3<f32>;
    var phi_40265_: f32;
    var phi_7102_: bool;
    var phi_40380_: vec3<f32>;
    var phi_40271_: i32;
    var phi_9418_: bool;
    var local_52: i32;
    var local_53: i32;
    var phi_40273_: f32;
    var local_54: i32;
    var local_55: i32;
    var phi_9608_: bool;
    var phi_9615_: bool;
    var phi_9622_: bool;
    var local_56: i32;
    var local_57: i32;
    var local_58: i32;
    var local_59: f32;
    var phi_40290_: vec2<f32>;
    var phi_40288_: f32;
    var phi_40287_: f32;
    var phi_40286_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_40278_: f32;
    var phi_40275_: i32;
    var phi_40284_: f32;
    var phi_40281_: i32;
    var local_62: f32;
    var phi_40285_: f32;
    var phi_40289_: f32;
    var phi_40291_: f32;
    var local_63: i32;
    var local_64: i32;
    var local_65: i32;
    var local_66: bool;
    var phi_40302_: f32;
    var phi_10094_: bool;
    var phi_10101_: bool;
    var phi_10108_: bool;
    var local_67: f32;
    var phi_40320_: vec2<f32>;
    var phi_40318_: f32;
    var phi_40317_: f32;
    var phi_40316_: i32;
    var local_68: f32;
    var local_69: f32;
    var phi_40308_: f32;
    var phi_40305_: i32;
    var phi_40314_: f32;
    var phi_40311_: i32;
    var local_70: f32;
    var phi_40315_: f32;
    var phi_40319_: f32;
    var phi_40321_: f32;
    var phi_40347_: f32;
    var phi_40344_: vec3<f32>;
    var phi_40346_: f32;
    var phi_40343_: vec3<f32>;
    var phi_40349_: vec3<f32>;
    var phi_40348_: f32;
    var local_71: f32;
    var local_72: f32;
    var phi_40409_: f32;
    var phi_40408_: f32;
    var phi_40407_: f32;
    var phi_40406_: i32;
    var phi_40416_: f32;
    var phi_40424_: f32;
    var phi_40420_: f32;
    var phi_40415_: f32;
    var phi_40411_: i32;
    var phi_43468_: f32;
    var phi_10597_: bool;
    var phi_10605_: bool;
    var local_73: f32;
    var phi_43472_: f32;
    var phi_43480_: f32;
    var phi_43479_: f32;
    var phi_43477_: f32;
    var phi_43469_: f32;
    var local_74: f32;
    var local_75: f32;
    var local_76: f32;
    var local_77: f32;
    var phi_40410_: f32;
    var phi_40429_: f32;
    var phi_41223_: f32;
    var phi_41222_: f32;
    var phi_41179_: vec3<f32>;
    var phi_40762_: vec4<f32>;
    var phi_40866_: vec4<f32>;
    var phi_40867_: vec4<f32>;
    var phi_40868_: vec4<f32>;
    var phi_40869_: f32;
    var phi_40894_: vec4<f32>;
    var phi_40906_: vec4<f32>;
    var phi_40907_: vec4<f32>;
    var phi_40908_: vec4<f32>;
    var phi_40976_: f32;
    var phi_41237_: f32;
    var phi_42338_: vec3<f32>;
    var phi_42337_: i32;
    var local_78: vec3<f32>;
    var phi_42339_: vec3<f32>;
    var phi_42349_: vec3<f32>;
    var phi_42348_: i32;
    var local_79: vec3<f32>;
    var phi_42350_: vec3<f32>;
    var phi_42356_: vec3<f32>;
    var phi_42355_: i32;
    var phi_43461_: f32;
    var phi_43629_: vec3<f32>;
    var phi_43628_: vec3<f32>;
    var local_80: vec3<f32>;
    var phi_42366_: vec3<f32>;
    var phi_42367_: vec3<f32>;
    var phi_42363_: u32;
    var phi_14119_: bool;
    var phi_14126_: bool;
    var phi_14133_: bool;
    var phi_14140_: bool;
    var phi_43354_: vec2<f32>;
    var phi_43352_: f32;
    var phi_43351_: f32;
    var phi_43350_: i32;
    var local_81: f32;
    var local_82: f32;
    var phi_43342_: f32;
    var phi_43339_: i32;
    var phi_43348_: f32;
    var phi_43345_: i32;
    var local_83: f32;
    var phi_43349_: f32;
    var phi_43353_: f32;
    var phi_14212_: bool;
    var phi_43322_: i32;
    var phi_43321_: i32;
    var phi_43319_: f32;
    var phi_43338_: vec2<f32>;
    var phi_43336_: f32;
    var phi_43335_: f32;
    var phi_43334_: i32;
    var local_84: f32;
    var local_85: f32;
    var phi_43326_: f32;
    var phi_43323_: i32;
    var phi_43332_: f32;
    var phi_43329_: i32;
    var local_86: f32;
    var phi_43333_: f32;
    var phi_43337_: f32;
    var phi_43355_: f32;
    var phi_43418_: vec3<f32>;
    var phi_42365_: vec3<f32>;
    var phi_41006_: vec4<f32>;
    var phi_41020_: vec4<f32>;
    var phi_41021_: vec4<f32>;
    var phi_41022_: vec4<f32>;
    var phi_41239_: f32;
    var phi_41238_: f32;
    var phi_42004_: vec2<f32>;
    var phi_42005_: vec3<f32>;
    var phi_42006_: vec3<f32>;
    var phi_42007_: vec3<f32>;
    var phi_42011_: vec3<f32>;
    var phi_42010_: vec3<f32>;
    var phi_42009_: vec3<f32>;
    var local_87: vec3<f32>;
    var phi_15324_: bool;
    var local_88: vec3<f32>;
    var local_89: vec3<f32>;
    var local_90: vec3<f32>;
    var phi_42015_: vec2<f32>;
    var phi_42022_: f32;
    var phi_42020_: f32;
    var phi_42016_: vec3<f32>;
    var phi_42025_: vec3<f32>;
    var phi_42024_: i32;
    var local_91: vec3<f32>;
    var phi_42026_: i32;
    var phi_42027_: i32;
    var phi_42033_: i32;
    var phi_42034_: i32;
    var phi_42050_: vec3<f32>;
    var phi_42040_: vec3<f32>;
    var phi_42048_: vec3<f32>;
    var phi_42047_: i32;
    var phi_42332_: f32;
    var phi_43607_: vec3<f32>;
    var phi_43606_: vec3<f32>;
    var phi_42141_: vec3<f32>;
    var phi_42119_: vec3<f32>;
    var phi_42053_: f32;
    var phi_42052_: i32;
    var phi_42054_: f32;
    var phi_42055_: vec3<f32>;
    var phi_42056_: vec3<f32>;
    var phi_42057_: i32;
    var phi_42058_: i32;
    var phi_42064_: vec2<u32>;
    var phi_42066_: vec2<u32>;
    var phi_42069_: vec2<u32>;
    var phi_42070_: vec2<u32>;
    var phi_42071_: i32;
    var phi_42072_: i32;
    var phi_42078_: vec2<u32>;
    var phi_42080_: vec2<u32>;
    var phi_42083_: vec2<u32>;
    var phi_42084_: vec2<u32>;
    var phi_43612_: vec3<f32>;
    var phi_43611_: f32;
    var local_92: f32;
    var local_93: vec3<f32>;
    var phi_42162_: vec3<f32>;
    var phi_42235_: vec3<f32>;
    var phi_42198_: vec3<f32>;
    var phi_42194_: u32;
    var phi_42234_: vec3<f32>;
    var phi_42197_: vec3<f32>;
    var phi_42195_: vec2<f32>;
    var phi_41240_: vec3<f32>;
    var phi_22971_: bool;
    var phi_41241_: f32;
    var phi_41242_: f32;
    var phi_41243_: i32;
    var phi_41249_: vec3<f32>;
    var phi_41251_: vec3<f32>;
    var phi_41253_: vec3<f32>;
    var phi_41255_: vec3<f32>;
    var phi_41254_: i32;
    var local_94: vec3<f32>;
    var phi_41256_: vec3<f32>;
    var phi_41262_: f32;
    var phi_41263_: vec3<f32>;
    var phi_23100_: bool;
    var phi_23106_: bool;
    var phi_41268_: i32;
    var phi_24791_: bool;
    var local_95: i32;
    var local_96: i32;
    var local_97: i32;
    var phi_24980_: bool;
    var phi_24987_: bool;
    var phi_24994_: bool;
    var local_98: i32;
    var local_99: i32;
    var phi_41270_: f32;
    var local_100: f32;
    var phi_41286_: vec2<f32>;
    var phi_41284_: f32;
    var phi_41283_: f32;
    var phi_41282_: i32;
    var local_101: f32;
    var local_102: f32;
    var phi_41274_: f32;
    var phi_41271_: i32;
    var phi_41280_: f32;
    var phi_41277_: i32;
    var local_103: f32;
    var phi_41281_: f32;
    var phi_41285_: f32;
    var phi_41287_: f32;
    var phi_41290_: vec3<f32>;
    var phi_41289_: vec3<f32>;
    var phi_41288_: i32;
    var local_104: mat4x4<f32>;
    var phi_25509_: bool;
    var phi_25516_: bool;
    var phi_25523_: bool;
    var local_105: i32;
    var local_106: i32;
    var local_107: mat4x4<f32>;
    var local_108: mat4x4<f32>;
    var local_109: mat4x4<f32>;
    var phi_41303_: f32;
    var local_110: f32;
    var phi_41319_: vec2<f32>;
    var phi_41317_: f32;
    var phi_41316_: f32;
    var phi_41315_: i32;
    var local_111: f32;
    var local_112: f32;
    var phi_41307_: f32;
    var phi_41304_: i32;
    var phi_41313_: f32;
    var phi_41310_: i32;
    var local_113: f32;
    var phi_41314_: f32;
    var phi_41318_: f32;
    var phi_41320_: f32;
    var phi_41343_: vec3<f32>;
    var phi_41344_: vec3<f32>;
    var phi_41563_: vec3<f32>;
    var phi_41628_: vec3<f32>;
    var phi_41564_: vec3<f32>;
    var phi_41376_: u32;
    var phi_26268_: bool;
    var phi_26275_: bool;
    var phi_26282_: bool;
    var phi_26289_: bool;
    var phi_41690_: vec2<f32>;
    var phi_41688_: f32;
    var phi_41687_: f32;
    var phi_41686_: i32;
    var local_114: f32;
    var local_115: f32;
    var phi_41678_: f32;
    var phi_41675_: i32;
    var phi_41684_: f32;
    var phi_41681_: i32;
    var local_116: f32;
    var phi_41685_: f32;
    var phi_41689_: f32;
    var phi_26361_: bool;
    var phi_41658_: i32;
    var phi_41657_: i32;
    var phi_41655_: f32;
    var phi_41674_: vec2<f32>;
    var phi_41672_: f32;
    var phi_41671_: f32;
    var phi_41670_: i32;
    var local_117: f32;
    var local_118: f32;
    var phi_41662_: f32;
    var phi_41659_: i32;
    var phi_41668_: f32;
    var phi_41665_: i32;
    var local_119: f32;
    var phi_41669_: f32;
    var phi_41673_: f32;
    var phi_41691_: f32;
    var phi_41692_: f32;
    var phi_41694_: vec3<f32>;
    var phi_41693_: i32;
    var local_120: vec3<f32>;
    var phi_41695_: vec3<f32>;
    var phi_41742_: f32;
    var phi_41743_: vec3<f32>;
    var phi_23218_: bool;
    var phi_27735_: bool;
    var phi_27742_: bool;
    var phi_27749_: bool;
    var phi_27756_: bool;
    var phi_41804_: vec2<f32>;
    var phi_41802_: f32;
    var phi_41801_: f32;
    var phi_41800_: i32;
    var local_121: f32;
    var local_122: f32;
    var phi_41792_: f32;
    var phi_41789_: i32;
    var phi_41798_: f32;
    var phi_41795_: i32;
    var local_123: f32;
    var phi_41799_: f32;
    var phi_41803_: f32;
    var phi_27828_: bool;
    var phi_41772_: i32;
    var phi_41771_: i32;
    var phi_41769_: f32;
    var phi_41788_: vec2<f32>;
    var phi_41786_: f32;
    var phi_41785_: f32;
    var phi_41784_: i32;
    var local_124: f32;
    var local_125: f32;
    var phi_41776_: f32;
    var phi_41773_: i32;
    var phi_41782_: f32;
    var phi_41779_: i32;
    var local_126: f32;
    var phi_41783_: f32;
    var phi_41787_: f32;
    var phi_41805_: f32;
    var phi_41808_: vec3<f32>;
    var phi_41807_: vec3<f32>;
    var phi_41806_: i32;
    var local_127: bool;
    var phi_28798_: bool;
    var phi_28805_: bool;
    var phi_28812_: bool;
    var phi_28819_: bool;
    var phi_41844_: vec2<f32>;
    var phi_41842_: f32;
    var phi_41841_: f32;
    var phi_41840_: i32;
    var local_128: f32;
    var local_129: f32;
    var phi_41832_: f32;
    var phi_41829_: i32;
    var phi_41838_: f32;
    var phi_41835_: i32;
    var local_130: f32;
    var phi_41839_: f32;
    var phi_41843_: f32;
    var local_131: u32;
    var phi_28891_: bool;
    var phi_41812_: i32;
    var phi_41811_: i32;
    var phi_41809_: f32;
    var phi_41828_: vec2<f32>;
    var phi_41826_: f32;
    var phi_41825_: f32;
    var phi_41824_: i32;
    var local_132: f32;
    var local_133: f32;
    var phi_41816_: f32;
    var phi_41813_: i32;
    var phi_41822_: f32;
    var phi_41819_: i32;
    var local_134: f32;
    var phi_41823_: f32;
    var phi_41827_: f32;
    var phi_41845_: f32;
    var phi_41886_: vec3<f32>;
    var phi_41887_: vec3<f32>;
    var phi_43548_: vec3<f32>;
    var phi_41597_: vec3<f32>;
    var phi_41562_: vec3<f32>;
    var phi_41412_: vec3<f32>;
    var phi_41411_: i32;
    var local_135: vec3<f32>;
    var phi_41413_: i32;
    var phi_41414_: i32;
    var phi_41420_: i32;
    var phi_41421_: i32;
    var phi_41437_: vec3<f32>;
    var phi_41427_: vec3<f32>;
    var phi_41435_: vec3<f32>;
    var phi_41434_: i32;
    var phi_41650_: f32;
    var phi_43542_: vec3<f32>;
    var phi_43541_: vec3<f32>;
    var phi_41528_: vec3<f32>;
    var phi_41506_: vec3<f32>;
    var phi_41440_: f32;
    var phi_41439_: i32;
    var phi_41441_: f32;
    var phi_41442_: vec3<f32>;
    var phi_41443_: vec3<f32>;
    var phi_41444_: i32;
    var phi_41445_: i32;
    var phi_41451_: vec2<u32>;
    var phi_41453_: vec2<u32>;
    var phi_41456_: vec2<u32>;
    var phi_41457_: vec2<u32>;
    var phi_41458_: i32;
    var phi_41459_: i32;
    var phi_41465_: vec2<u32>;
    var phi_41467_: vec2<u32>;
    var phi_41470_: vec2<u32>;
    var phi_41471_: vec2<u32>;
    var phi_43547_: vec3<f32>;
    var phi_43546_: f32;
    var local_136: f32;
    var local_137: vec3<f32>;
    var phi_41549_: vec3<f32>;
    var phi_41550_: vec2<f32>;
    var phi_43005_: vec3<f32>;
    var phi_42368_: vec3<f32>;
    var phi_42996_: vec3<f32>;
    var phi_42364_: vec3<f32>;
    var phi_42570_: f32;
    var phi_42573_: f32;
    var phi_42778_: vec3<f32>;
    var phi_42777_: i32;
    var local_138: vec3<f32>;
    var phi_42779_: vec3<f32>;
    var phi_42783_: vec3<f32>;
    var phi_42782_: i32;
    var phi_43314_: f32;
    var phi_43643_: vec3<f32>;
    var phi_43642_: vec3<f32>;
    var phi_42784_: vec3<f32>;
    var phi_42991_: vec3<f32>;
    var phi_43020_: vec3<f32>;
    var phi_7671_: bool;
    var phi_43021_: f32;
    var phi_43313_: vec2<f32>;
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

    let _e437 = global_10.member_2;
    let _e439 = global_26;
    let _e443 = global_10.member_2[2u];
    let _e446 = global_10.member_3;
    let _e451 = global_10.member_3[2u];
    let _e453 = vec2<f32>((dot(_e437.xy, _e439) + _e443), (dot(_e446.xy, _e439) + _e451));
    let _e456 = global_10.member_7[0u];
    let _e457 = (_e456 > 0f);
    if _e457 {
        let _e460 = global_10.member_7[1u];
        let _e461 = global_14;
        let _e462 = global_15;
        let _e463 = global_16;
        let _e466 = global_11;
        let _e469 = normalize((transpose(mat3x3<f32>(_e461, _e462, _e463)) * normalize(_e466)));
        let _e472 = max((abs(_e469) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e473 = (_e472 * _e472);
        let _e481 = (_e473 / vec3(max(((_e473.x + _e473.y) + _e473.z), 0.00000001f)));
        let _e482 = global_13;
        let _e483 = (_e482 * _e456);
        let _e484 = dpdx(_e482);
        let _e485 = (_e484 * _e456);
        let _e486 = dpdy(_e482);
        let _e487 = (_e486 * _e456);
        let _e489 = global_10.member_7;
        let _e490 = _e489.zw;
        let _e493 = ((_e460 > 0.5f) && (_e460 < 1.5f));
        if _e493 {
            phi_40063_ = _e483.yz;
        } else {
            phi_40063_ = vec2<f32>(_e483.z, -(_e483.y));
        }
        let _e500 = phi_40063_;
        let _e501 = (_e500 + _e490);
        let _e502 = (_e460 > 1.5f);
        if _e502 {
            phi_40064_ = _e483.zx;
        } else {
            phi_40064_ = _e483.xz;
        }
        let _e506 = phi_40064_;
        let _e507 = (_e506 + _e490);
        if _e493 {
            phi_40065_ = _e483.yx;
        } else {
            phi_40065_ = vec2<f32>(_e483.x, -(_e483.y));
        }
        let _e514 = phi_40065_;
        let _e515 = (_e514 + _e490);
        if _e493 {
            phi_40066_ = _e485.yz;
        } else {
            phi_40066_ = vec2<f32>(_e485.z, -(_e485.y));
        }
        let _e522 = phi_40066_;
        if _e493 {
            phi_40067_ = _e487.yz;
        } else {
            phi_40067_ = vec2<f32>(_e487.z, -(_e487.y));
        }
        let _e529 = phi_40067_;
        let _e534 = vec4<f32>(_e522.x, _e522.y, _e529.x, _e529.y);
        if _e502 {
            phi_40068_ = _e485.zx;
        } else {
            phi_40068_ = _e485.xz;
        }
        let _e538 = phi_40068_;
        if _e502 {
            phi_40069_ = _e487.zx;
        } else {
            phi_40069_ = _e487.xz;
        }
        let _e542 = phi_40069_;
        let _e547 = vec4<f32>(_e538.x, _e538.y, _e542.x, _e542.y);
        if _e493 {
            phi_40070_ = _e485.yx;
        } else {
            phi_40070_ = vec2<f32>(_e485.x, -(_e485.y));
        }
        let _e554 = phi_40070_;
        if _e493 {
            phi_40071_ = _e487.yx;
        } else {
            phi_40071_ = vec2<f32>(_e487.x, -(_e487.y));
        }
        let _e561 = phi_40071_;
        let _e566 = vec4<f32>(_e554.x, _e554.y, _e561.x, _e561.y);
        phi_40072_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e481.x > 0f) {
            let _e571 = textureSampleGrad(global_27, global_7, _e501, _e534.xy, _e534.zw);
            phi_40072_ = (_e571 * _e481.x);
        }
        let _e574 = phi_40072_;
        phi_40073_ = _e574;
        if (_e481.y > 0f) {
            let _e579 = textureSampleGrad(global_27, global_7, _e507, _e547.xy, _e547.zw);
            phi_40073_ = (_e574 + (_e579 * _e481.y));
        }
        let _e583 = phi_40073_;
        phi_40074_ = _e583;
        if (_e481.z > 0f) {
            let _e588 = textureSampleGrad(global_27, global_7, _e515, _e566.xy, _e566.zw);
            phi_40074_ = (_e583 + (_e588 * _e481.z));
        }
        let _e592 = phi_40074_;
        phi_40245_ = _e566;
        phi_40223_ = _e515;
        phi_40196_ = _e547;
        phi_40176_ = _e507;
        phi_40151_ = _e534;
        phi_40132_ = _e501;
        phi_40113_ = _e481;
        phi_40093_ = _e469;
        phi_40075_ = _e592;
    } else {
        let _e593 = textureSample(global_27, global_7, _e453);
        phi_40245_ = vec4<f32>();
        phi_40223_ = vec2<f32>();
        phi_40196_ = vec4<f32>();
        phi_40176_ = vec2<f32>();
        phi_40151_ = vec4<f32>();
        phi_40132_ = vec2<f32>();
        phi_40113_ = vec3<f32>();
        phi_40093_ = vec3<f32>();
        phi_40075_ = _e593;
    }
    let _e595 = phi_40245_;
    let _e597 = phi_40223_;
    let _e599 = phi_40196_;
    let _e601 = phi_40176_;
    let _e603 = phi_40151_;
    let _e605 = phi_40132_;
    let _e607 = phi_40113_;
    let _e609 = phi_40093_;
    let _e611 = phi_40075_;
    let _e612 = global_28;
    let _e613 = _e612.xyz;
    let _e615 = global_10.member;
    let _e618 = _e611.xyz;
    let _e619 = ((_e613 * _e615.xyz) * _e618);
    let _e621 = global_28[3u];
    let _e624 = global_10.member[3u];
    let _e630 = global_10.member_1[0u];
    phi_40078_ = _e619;
    if (_e630 > 0.5f) {
        let _e632 = global_19;
        let _e635 = floor((_e632.xz * vec2<f32>(0.5f, 0.5f)));
        let _e639 = abs((_e635.x + _e635.y));
        phi_40078_ = (_e619 * select(0.75f, 1f, ((_e639 - (floor((_e639 / 2f)) * 2f)) < 0.5f)));
    }
    let _e648 = phi_40078_;
    let _e651 = global_10.member_3[3u];
    phi_41113_ = vec2<f32>(0f, 0f);
    phi_41039_ = 0f;
    phi_40450_ = _e648;
    if (_e651 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e656 = global_10.member_2[3u];
                let _e658 = vec4<f32>(_e656, _e651, 0f, 0f).xyy;
                let _e660 = floor((_e658 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e662 = (_e658 - (_e660 * 65536f));
                let _e664 = floor((_e662 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e666 = (_e662 - (_e664 * 256f));
                let _e678 = (_e660.y - 128f);
                let _e685 = (floor((_e678 * 0.03125f)) * 0.33333334f);
                let _e689 = global_11;
                let _e690 = normalize(_e689);
                let _e691 = global_12;
                let _e692 = _e691.xyz;
                let _e693 = dot(_e690, _e692);
                let _e699 = ((_e693 / max(length((_e692 - (_e690 * _e693))), 0.000001f)) * 25.5f);
                local_51 = ((vec3<f32>(_e666.x, _e664.x, _e660.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_139 = (vec2<f32>(_e666.y, _e664.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e699) < -2f) {
                    phi_40076_ = 0f;
                    break;
                }
                let _e702 = global_13;
                let _e703 = (_e702 * (4f * exp2(((_e678 - (floor((_e678 / 32f)) * 32f)) * 0.33333334f))));
                let _e704 = floor(_e703);
                let _e705 = (_e703 - _e704);
                let _e709 = ((_e705 * _e705) * (vec3<f32>(3f, 3f, 3f) - (_e705 * 2f)));
                let _e711 = bitcast<vec3<u32>>(vec3<i32>(_e704));
                let _e720 = ((((_e711.x * 1597334677u) ^ (_e711.y * 3812015801u)) ^ (_e711.z * 2798796415u)) * 1597334677u);
                let _e729 = bitcast<vec3<u32>>(vec3<i32>((_e704 + vec3<f32>(1f, 0f, 0f))));
                let _e738 = ((((_e729.x * 1597334677u) ^ (_e729.y * 3812015801u)) ^ (_e729.z * 2798796415u)) * 1597334677u);
                let _e749 = bitcast<vec3<u32>>(vec3<i32>((_e704 + vec3<f32>(0f, 1f, 0f))));
                let _e758 = ((((_e749.x * 1597334677u) ^ (_e749.y * 3812015801u)) ^ (_e749.z * 2798796415u)) * 1597334677u);
                let _e767 = bitcast<vec3<u32>>(vec3<i32>((_e704 + vec3<f32>(1f, 1f, 0f))));
                let _e776 = ((((_e767.x * 1597334677u) ^ (_e767.y * 3812015801u)) ^ (_e767.z * 2798796415u)) * 1597334677u);
                let _e788 = bitcast<vec3<u32>>(vec3<i32>((_e704 + vec3<f32>(0f, 0f, 1f))));
                let _e797 = ((((_e788.x * 1597334677u) ^ (_e788.y * 3812015801u)) ^ (_e788.z * 2798796415u)) * 1597334677u);
                let _e806 = bitcast<vec3<u32>>(vec3<i32>((_e704 + vec3<f32>(1f, 0f, 1f))));
                let _e815 = ((((_e806.x * 1597334677u) ^ (_e806.y * 3812015801u)) ^ (_e806.z * 2798796415u)) * 1597334677u);
                let _e825 = bitcast<vec3<u32>>(vec3<i32>((_e704 + vec3<f32>(0f, 1f, 1f))));
                let _e834 = ((((_e825.x * 1597334677u) ^ (_e825.y * 3812015801u)) ^ (_e825.z * 2798796415u)) * 1597334677u);
                let _e843 = bitcast<vec3<u32>>(vec3<i32>((_e704 + vec3<f32>(1f, 1f, 1f))));
                let _e852 = ((((_e843.x * 1597334677u) ^ (_e843.y * 3812015801u)) ^ (_e843.z * 2798796415u)) * 1597334677u);
                let _e865 = ((_e703 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e866 = floor(_e865);
                let _e867 = (_e865 - _e866);
                let _e871 = ((_e867 * _e867) * (vec3<f32>(3f, 3f, 3f) - (_e867 * 2f)));
                let _e873 = bitcast<vec3<u32>>(vec3<i32>(_e866));
                let _e882 = ((((_e873.x * 1597334677u) ^ (_e873.y * 3812015801u)) ^ (_e873.z * 2798796415u)) * 1597334677u);
                let _e891 = bitcast<vec3<u32>>(vec3<i32>((_e866 + vec3<f32>(1f, 0f, 0f))));
                let _e900 = ((((_e891.x * 1597334677u) ^ (_e891.y * 3812015801u)) ^ (_e891.z * 2798796415u)) * 1597334677u);
                let _e911 = bitcast<vec3<u32>>(vec3<i32>((_e866 + vec3<f32>(0f, 1f, 0f))));
                let _e920 = ((((_e911.x * 1597334677u) ^ (_e911.y * 3812015801u)) ^ (_e911.z * 2798796415u)) * 1597334677u);
                let _e929 = bitcast<vec3<u32>>(vec3<i32>((_e866 + vec3<f32>(1f, 1f, 0f))));
                let _e938 = ((((_e929.x * 1597334677u) ^ (_e929.y * 3812015801u)) ^ (_e929.z * 2798796415u)) * 1597334677u);
                let _e950 = bitcast<vec3<u32>>(vec3<i32>((_e866 + vec3<f32>(0f, 0f, 1f))));
                let _e959 = ((((_e950.x * 1597334677u) ^ (_e950.y * 3812015801u)) ^ (_e950.z * 2798796415u)) * 1597334677u);
                let _e968 = bitcast<vec3<u32>>(vec3<i32>((_e866 + vec3<f32>(1f, 0f, 1f))));
                let _e977 = ((((_e968.x * 1597334677u) ^ (_e968.y * 3812015801u)) ^ (_e968.z * 2798796415u)) * 1597334677u);
                let _e987 = bitcast<vec3<u32>>(vec3<i32>((_e866 + vec3<f32>(0f, 1f, 1f))));
                let _e996 = ((((_e987.x * 1597334677u) ^ (_e987.y * 3812015801u)) ^ (_e987.z * 2798796415u)) * 1597334677u);
                let _e1005 = bitcast<vec3<u32>>(vec3<i32>((_e866 + vec3<f32>(1f, 1f, 1f))));
                let _e1014 = ((((_e1005.x * 1597334677u) ^ (_e1005.y * 3812015801u)) ^ (_e1005.z * 2798796415u)) * 1597334677u);
                let _e1027 = mix(0.45f, 0.05f, _e685);
                phi_40076_ = smoothstep(-(_e1027), _e1027, ((_e699 + -24.45f) + ((((mix(mix(mix((f32(((_e720 ^ (_e720 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e738 ^ (_e738 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e709.x), mix((f32(((_e758 ^ (_e758 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e776 ^ (_e776 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e709.x), _e709.y), mix(mix((f32(((_e797 ^ (_e797 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e815 ^ (_e815 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e709.x), mix((f32(((_e834 ^ (_e834 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e852 ^ (_e852 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e709.x), _e709.y), _e709.z) * 0.65f) + (mix(mix(mix((f32(((_e882 ^ (_e882 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e900 ^ (_e900 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e871.x), mix((f32(((_e920 ^ (_e920 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e938 ^ (_e938 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e871.x), _e871.y), mix(mix((f32(((_e959 ^ (_e959 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e977 ^ (_e977 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e871.x), mix((f32(((_e996 ^ (_e996 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1014 ^ (_e1014 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e871.x), _e871.y), _e871.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e685))));
                break;
            }
        }
        let _e1036 = phi_40076_;
        let _e1038 = local_51;
        let _e15006 = local_139;
        phi_41113_ = _e15006;
        phi_41039_ = _e1036;
        phi_40450_ = mix(_e648, ((_e613 * _e1038) * mix(vec3<f32>(1f, 1f, 1f), (_e618 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1036));
    }
    let _e1046 = phi_41113_;
    let _e1048 = phi_41039_;
    let _e1050 = phi_40450_;
    let _e1051 = global_11;
    let _e1052 = normalize(_e1051);
    let _e1055 = global_10.member_6[3u];
    let _e1056 = (_e1055 < -0.5f);
    phi_40922_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_40090_ = _e609;
    phi_40082_ = _e1052;
    if _e1056 {
        let _e1057 = textureSample(global_29, global_7, _e439);
        let _e1058 = global_12;
        let _e1059 = _e1058.xyz;
        let _e1062 = (_e1059 - (_e1052 * dot(_e1052, _e1059)));
        phi_40081_ = _e1052;
        if (dot(_e1062, _e1062) > 0.000000000001f) {
            let _e1065 = normalize(_e1062);
            let _e1068 = global_12[3u];
            phi_40081_ = normalize((((_e1065 * ((_e1057.x * 2f) - 1f)) + ((cross(_e1052, _e1065) * select(1f, -1f, (_e1068 < 0f))) * ((_e1057.y * 2f) - 1f))) + (_e1052 * ((_e1057.z * 2f) - 1f))));
        }
        let _e1088 = phi_40081_;
        phi_40108_ = _e609;
        if _e457 {
            let _e1089 = global_14;
            let _e1090 = global_15;
            let _e1091 = global_16;
            phi_40108_ = normalize((transpose(mat3x3<f32>(_e1089, _e1090, _e1091)) * _e1088));
        }
        let _e1097 = phi_40108_;
        phi_40922_ = _e1057;
        phi_40090_ = _e1097;
        phi_40082_ = _e1088;
    }
    let _e1099 = phi_40922_;
    let _e1101 = phi_40090_;
    let _e1103 = phi_40082_;
    let _e1106 = global_10.member_6[1u];
    let _e1107 = (_e1106 > 0.5f);
    if (_e1107 && _e457) {
        let _e1111 = global_10.member_7[1u];
        let _e1114 = ((_e1111 > 0.5f) && (_e1111 < 1.5f));
        let _e1116 = sign((_e1101 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_40214_ = vec3<f32>(0f, 0f, 0f);
        if (_e607.x > 0f) {
            let _e1119 = vec3(_e1114);
            let _e1120 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1119);
            let _e1121 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1119);
            let _e1123 = vec3<f32>(_e1116.x, 0f, 0f);
            let _e1126 = textureSampleGrad(global_17, global_7, _e605, _e603.xy, _e603.zw);
            let _e1129 = global_10.member_6[2u];
            if (_e1129 > 0.5f) {
                if (_e1129 > 1.5f) {
                    phi_40163_ = _e1126.xw;
                } else {
                    phi_40163_ = _e1126.xy;
                }
                let _e1135 = phi_40163_;
                let _e1137 = ((_e1135 * 2f) - vec2<f32>(1f, 1f));
                phi_40164_ = vec3<f32>(_e1137.x, _e1137.y, sqrt(clamp((1f - dot(_e1137, _e1137)), 0f, 1f)));
            } else {
                phi_40164_ = ((_e1126.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1149 = phi_40164_;
            let _e1152 = global_10.member_4[2u];
            let _e1154 = (_e1149.xy * _e1152);
            let _e1159 = vec3<f32>(_e1154.x, _e1149.y, _e1149.z);
            let _e1169 = (vec3<f32>(dot(_e1101, _e1120), dot(_e1101, _e1121), dot(_e1101, _e1123)) + vec3<f32>(0f, 0f, 1f));
            let _e1170 = (vec3<f32>(_e1159.x, _e1154.y, _e1159.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1176 = (((_e1169 * dot(_e1169, _e1170)) / vec3(_e1169.z)) - _e1170);
            phi_40214_ = ((((_e1120 * _e1176.x) + (_e1121 * _e1176.y)) + (_e1123 * _e1176.z)) * _e607.x);
        }
        let _e1187 = phi_40214_;
        phi_40263_ = _e1187;
        if (_e607.y > 0f) {
            let _e1191 = vec3((_e1111 > 1.5f));
            let _e1192 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1191);
            let _e1193 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1191);
            let _e1195 = vec3<f32>(0f, _e1116.y, 0f);
            let _e1198 = textureSampleGrad(global_17, global_7, _e601, _e599.xy, _e599.zw);
            let _e1201 = global_10.member_6[2u];
            if (_e1201 > 0.5f) {
                if (_e1201 > 1.5f) {
                    phi_40207_ = _e1198.xw;
                } else {
                    phi_40207_ = _e1198.xy;
                }
                let _e1207 = phi_40207_;
                let _e1209 = ((_e1207 * 2f) - vec2<f32>(1f, 1f));
                phi_40208_ = vec3<f32>(_e1209.x, _e1209.y, sqrt(clamp((1f - dot(_e1209, _e1209)), 0f, 1f)));
            } else {
                phi_40208_ = ((_e1198.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1221 = phi_40208_;
            let _e1224 = global_10.member_4[2u];
            let _e1226 = (_e1221.xy * _e1224);
            let _e1231 = vec3<f32>(_e1226.x, _e1221.y, _e1221.z);
            let _e1241 = (vec3<f32>(dot(_e1101, _e1192), dot(_e1101, _e1193), dot(_e1101, _e1195)) + vec3<f32>(0f, 0f, 1f));
            let _e1242 = (vec3<f32>(_e1231.x, _e1226.y, _e1231.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1248 = (((_e1241 * dot(_e1241, _e1242)) / vec3(_e1241.z)) - _e1242);
            phi_40263_ = (_e1187 + ((((_e1192 * _e1248.x) + (_e1193 * _e1248.y)) + (_e1195 * _e1248.z)) * _e607.y));
        }
        let _e1260 = phi_40263_;
        phi_40264_ = _e1260;
        if (_e607.z > 0f) {
            let _e1263 = vec3(_e1114);
            let _e1264 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1263);
            let _e1265 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1263);
            let _e1267 = vec3<f32>(0f, 0f, _e1116.z);
            let _e1270 = textureSampleGrad(global_17, global_7, _e597, _e595.xy, _e595.zw);
            let _e1273 = global_10.member_6[2u];
            if (_e1273 > 0.5f) {
                if (_e1273 > 1.5f) {
                    phi_40256_ = _e1270.xw;
                } else {
                    phi_40256_ = _e1270.xy;
                }
                let _e1279 = phi_40256_;
                let _e1281 = ((_e1279 * 2f) - vec2<f32>(1f, 1f));
                phi_40257_ = vec3<f32>(_e1281.x, _e1281.y, sqrt(clamp((1f - dot(_e1281, _e1281)), 0f, 1f)));
            } else {
                phi_40257_ = ((_e1270.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1293 = phi_40257_;
            let _e1296 = global_10.member_4[2u];
            let _e1298 = (_e1293.xy * _e1296);
            let _e1303 = vec3<f32>(_e1298.x, _e1293.y, _e1293.z);
            let _e1313 = (vec3<f32>(dot(_e1101, _e1264), dot(_e1101, _e1265), dot(_e1101, _e1267)) + vec3<f32>(0f, 0f, 1f));
            let _e1314 = (vec3<f32>(_e1303.x, _e1298.y, _e1303.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1320 = (((_e1313 * dot(_e1313, _e1314)) / vec3(_e1313.z)) - _e1314);
            phi_40264_ = (_e1260 + ((((_e1264 * _e1320.x) + (_e1265 * _e1320.y)) + (_e1267 * _e1320.z)) * _e607.z));
        }
        let _e1332 = phi_40264_;
        let _e1333 = global_14;
        let _e1334 = global_15;
        let _e1335 = global_16;
        let _e1338 = cross(_e1333, _e1334);
        phi_40268_ = normalize(((mat3x3<f32>(cross(_e1334, _e1335), cross(_e1335, _e1333), _e1338) * _e1332) * select(1f, -1f, (dot(_e1338, _e1335) < 0f))));
    } else {
        phi_40269_ = _e1103;
        if _e1107 {
            let _e1346 = global_12;
            let _e1347 = _e1346.xyz;
            let _e1350 = (_e1347 - (_e1103 * dot(_e1103, _e1347)));
            phi_40270_ = _e1103;
            if (dot(_e1350, _e1350) > 0.000000000001f) {
                let _e1353 = normalize(_e1350);
                let _e1356 = global_12[3u];
                let _e1360 = textureSample(global_17, global_7, _e453);
                let _e1363 = global_10.member_6[2u];
                if (_e1363 > 0.5f) {
                    if (_e1363 > 1.5f) {
                        phi_40084_ = _e1360.xw;
                    } else {
                        phi_40084_ = _e1360.xy;
                    }
                    let _e1369 = phi_40084_;
                    let _e1371 = ((_e1369 * 2f) - vec2<f32>(1f, 1f));
                    phi_40085_ = vec3<f32>(_e1371.x, _e1371.y, sqrt(clamp((1f - dot(_e1371, _e1371)), 0f, 1f)));
                } else {
                    phi_40085_ = ((_e1360.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1383 = phi_40085_;
                let _e1386 = global_10.member_4[2u];
                let _e1388 = (_e1383.xy * _e1386);
                phi_40270_ = normalize((((_e1353 * _e1388.x) + ((cross(_e1103, _e1353) * select(1f, -1f, (_e1356 < 0f))) * _e1388.y)) + (_e1103 * _e1383.z)));
            }
            let _e1399 = phi_40270_;
            phi_40269_ = _e1399;
        }
        let _e1401 = phi_40269_;
        phi_40268_ = _e1401;
    }
    let _e1403 = phi_40268_;
    let _e1406 = global_10.member_5[3u];
    let _e1407 = (_e1406 > 0.5f);
    if _e1407 {
        let _e1410 = global_10.member_1[2u];
        phi_40265_ = clamp(_e1410, 0f, 1f);
    } else {
        phi_40265_ = 0f;
    }
    let _e1413 = phi_40265_;
    phi_7102_ = _e1407;
    if _e1407 {
        let _e1414 = global_25;
        phi_7102_ = !(_e1414);
    }
    let _e1417 = phi_7102_;
    phi_40380_ = _e1403;
    if (_e1417 && (_e1413 <= 0f)) {
        phi_40380_ = -(_e1403);
    }
    let _e1422 = phi_40380_;
    let _e1424 = global.member_4;
    let _e1426 = normalize(_e1424.xyz);
    let _e1428 = global.member_6;
    let _e1429 = _e1428.xyz;
    let _e1430 = global_19;
    let _e1431 = (_e1429 - _e1430);
    let _e1432 = normalize(_e1431);
    let _e1434 = normalize((_e1426 + _e1432));
    let _e1435 = global_25;
    let _e1437 = (_e1052 * select(-1f, 1f, _e1435));
    let _e1439 = global_30[0u];
    let _e1440 = (_e1439 > 0.5f);
    let _e1443 = global.member_5[3u];
    phi_41222_ = 1f;
    phi_41179_ = _e1050;
    if ((_e1443 > 0.5f) && _e1440) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1449 = global.member_21[0u];
                let _e1450 = i32(_e1449);
                let _e1452 = global.member_20;
                let _e1457 = global.member_20[3u];
                let _e1458 = (dot(_e1452.xyz, _e1430) + _e1457);
                phi_40271_ = 0i;
                local_71 = _e1458;
                local_72 = _e1458;
                local_73 = _e1458;
                loop {
                    let _e1460 = phi_40271_;
                    local_52 = _e1460;
                    local_53 = _e1460;
                    local_54 = _e1460;
                    local_55 = _e1460;
                    local_56 = _e1460;
                    local_57 = _e1460;
                    local_58 = _e1460;
                    local_63 = _e1460;
                    local_64 = _e1460;
                    local_65 = _e1460;
                    let _e1462 = (_e1460 < (_e1450 - 1i));
                    phi_9418_ = _e1462;
                    if _e1462 {
                        let _e1465 = global.member_16[_e1460];
                        phi_9418_ = (_e1458 > _e1465);
                    }
                    let _e1468 = phi_9418_;
                    if _e1468 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_40271_ = (_e1460 + 1i);
                    }
                }
                let _e1472 = local_52;
                let _e1474 = global.member_16[_e1472];
                if (_e1458 > _e1474) {
                    phi_40349_ = vec3<f32>(1f, 1f, 1f);
                    phi_40348_ = 1f;
                    break;
                }
                let _e1476 = dot(_e1437, _e1426);
                let _e1480 = sqrt(max((1f - (_e1476 * _e1476)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1484 = global.member_25[2u];
                        let _e1485 = (_e1484 <= 0f);
                        local_59 = _e1484;
                        local_66 = _e1485;
                        local_67 = _e1484;
                        if _e1485 {
                            let _e1488 = global.member_22[2u];
                            phi_40273_ = _e1488;
                            break;
                        }
                        let _e1491 = global.member_14[0i];
                        let _e1494 = local_53;
                        let _e1496 = global.member_14[_e1494];
                        let _e1516 = global.member_25[3u];
                        phi_40273_ = max((_e1516 * (length(vec3<f32>(_e1496[0].x, _e1496[1].x, _e1496[2].x)) / length(vec3<f32>(_e1491[0].x, _e1491[1].x, _e1491[2].x)))), min(_e1516, 1f));
                        break;
                    }
                }
                let _e1521 = phi_40273_;
                let _e1524 = local_54;
                let _e1526 = global.member_18[_e1524];
                let _e1531 = (_e1430 + (_e1437 * (_e1526 * (1f + (_e1521 * _e1480)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1535 = local_55;
                        let _e1537 = global.member_14[_e1535];
                        let _e1542 = (_e1537 * vec4<f32>(_e1531.x, _e1531.y, _e1531.z, 1f));
                        let _e1544 = (_e1542.x < 0f);
                        phi_9608_ = _e1544;
                        if !(_e1544) {
                            phi_9608_ = (_e1542.x > 1f);
                        }
                        let _e1548 = phi_9608_;
                        phi_9615_ = _e1548;
                        if !(_e1548) {
                            phi_9615_ = (_e1542.y < 0f);
                        }
                        let _e1553 = phi_9615_;
                        phi_9622_ = _e1553;
                        if !(_e1553) {
                            phi_9622_ = (_e1542.y > 1f);
                        }
                        let _e1558 = phi_9622_;
                        if _e1558 {
                            phi_40291_ = 1f;
                            break;
                        }
                        let _e1560 = local_56;
                        let _e1564 = local_57;
                        let _e1570 = global.member_23;
                        let _e1571 = _e1570.xy;
                        let _e1572 = (vec2<f32>(f32((_e1560 & 1i)), f32((_e1564 >> bitcast<u32>(1i)))) * _e1571);
                        let _e1577 = local_58;
                        let _e1579 = global.member_19[_e1577];
                        let _e1580 = (min(_e1542.z, 1f) - _e1579);
                        let _e1583 = (_e1572 + (_e1542.xy * _e1571));
                        let _e1585 = global.member_22;
                        let _e1586 = _e1585.xy;
                        let _e1587 = (_e1586 * 0.5f);
                        let _e1588 = (_e1572 + _e1587);
                        let _e1590 = ((_e1572 + _e1571) - _e1587);
                        let _e1595 = vec4<f32>(_e1588.x, _e1588.y, _e1590.x, _e1590.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1598 = local_59;
                                let _e1599 = i32(_e1598);
                                if (_e1599 > 0i) {
                                    let _e1602 = global_3;
                                    let _e1606 = global.member_10[3u];
                                    let _e1614 = (fract((52.982918f * fract(dot((_e1602.xy + vec2((5.588238f * _e1606))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_40290_ = vec2<f32>(cos(_e1614), sin(_e1614));
                                    phi_40288_ = 0f;
                                    phi_40287_ = 0f;
                                    phi_40286_ = 0i;
                                    loop {
                                        let _e1621 = phi_40290_;
                                        let _e1623 = phi_40288_;
                                        let _e1625 = phi_40287_;
                                        let _e1627 = phi_40286_;
                                        local_60 = _e1625;
                                        local_61 = _e1623;
                                        if (_e1627 < _e1599) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1631 = ((f32(_e1627) + 0.5f) * (1f / f32(_e1599)));
                                            let _e1635 = (1f - (0.5f * _e1631));
                                            let _e1640 = clamp((_e1583 + ((_e1621 * sqrt(_e1631)) * (_e1586 * _e1521))), _e1595.xy, _e1595.zw);
                                            let _e1645 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1640.x, _e1640.y, _e1580).xy, _e1580);
                                            phi_40290_ = vec2<f32>(((_e1621.x * -0.7373688f) - (_e1621.y * 0.6754903f)), ((_e1621.x * 0.6754903f) + (_e1621.y * -0.7373688f)));
                                            phi_40288_ = (_e1623 + _e1635);
                                            phi_40287_ = (_e1625 + (_e1635 * _e1645));
                                            phi_40286_ = (_e1627 + 1i);
                                        }
                                    }
                                    let _e1660 = local_60;
                                    let _e1662 = local_61;
                                    phi_40289_ = (_e1660 / _e1662);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1667 = global.member_22[2u];
                                        let _e1668 = i32(_e1667);
                                        if (_e1668 <= 0i) {
                                            let _e1672 = clamp(_e1583, _e1595.xy, _e1595.zw);
                                            let _e1677 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1672.x, _e1672.y, _e1580).xy, _e1580);
                                            phi_40285_ = _e1677;
                                            break;
                                        }
                                        let _e1679 = ((_e1583 / _e1586) + vec2<f32>(0.5f, 0.5f));
                                        let _e1680 = floor(_e1679);
                                        let _e1681 = (_e1679 - _e1680);
                                        let _e1683 = (_e1668 == 1i);
                                        if _e1683 {
                                            let _e1684 = (_e1681 * 2f);
                                            local_47[0i] = (vec2<f32>(3f, 3f) - _e1684);
                                            local_47[1i] = (vec2<f32>(1f, 1f) + _e1684);
                                            let _e1690 = local_47[0i];
                                            local_48[0i] = (((vec2<f32>(2f, 2f) - _e1681) / _e1690) - vec2<f32>(1f, 1f));
                                            let _e1694 = local_47[1i];
                                            local_48[1i] = ((_e1681 / _e1694) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1698 = (_e1681 * 3f);
                                            local_47[0i] = (vec2<f32>(4f, 4f) - _e1698);
                                            local_47[1i] = vec2<f32>(7f, 7f);
                                            local_47[2i] = (vec2<f32>(1f, 1f) + _e1698);
                                            let _e1706 = local_47[0i];
                                            local_48[0i] = (((vec2<f32>(3f, 3f) - (_e1681 * 2f)) / _e1706) - vec2<f32>(2f, 2f));
                                            let _e1711 = local_47[1i];
                                            local_48[1i] = ((vec2<f32>(3f, 3f) + _e1681) / _e1711);
                                            let _e1714 = local_47[2i];
                                            local_48[2i] = ((_e1681 / _e1714) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1719 = select(3i, 2i, _e1683);
                                        phi_40278_ = 0f;
                                        phi_40275_ = 0i;
                                        loop {
                                            let _e1721 = phi_40278_;
                                            let _e1723 = phi_40275_;
                                            local_62 = _e1721;
                                            if (_e1723 < _e1719) {
                                                phi_40284_ = _e1721;
                                                phi_40281_ = 0i;
                                                loop {
                                                    let _e1726 = phi_40284_;
                                                    let _e1728 = phi_40281_;
                                                    local_140 = _e1726;
                                                    if (_e1728 < _e1719) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1732 = local_48[_e1728][0u];
                                                        let _e1735 = local_48[_e1723][1u];
                                                        let _e1741 = clamp((_e1586 * ((_e1680 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1732, _e1735))), _e1595.xy, _e1595.zw);
                                                        let _e1744 = local_47[_e1728][0u];
                                                        let _e1747 = local_47[_e1723][1u];
                                                        let _e1753 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1741.x, _e1741.y, _e1580).xy, _e1580);
                                                        phi_40284_ = (_e1726 + ((_e1744 * _e1747) * _e1753));
                                                        phi_40281_ = (_e1728 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15053 = local_140;
                                                phi_40278_ = _e15053;
                                                phi_40275_ = (_e1723 + 1i);
                                            }
                                        }
                                        let _e1759 = local_62;
                                        phi_40285_ = (_e1759 * select(0.0069444445f, 0.0625f, _e1683));
                                        break;
                                    }
                                }
                                let _e1762 = phi_40285_;
                                phi_40289_ = _e1762;
                                break;
                            }
                        }
                        let _e1764 = phi_40289_;
                        phi_40291_ = _e1764;
                        break;
                    }
                }
                let _e1766 = phi_40291_;
                local_49 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1768 = local_63;
                let _e1770 = local_49[_e1768];
                let _e1773 = local_64;
                let _e1775 = global.member_17[_e1773];
                phi_40346_ = _e1766;
                phi_40343_ = _e1770;
                if (_e1458 > _e1775) {
                    let _e1779 = ((_e1458 - _e1775) / (_e1474 - _e1775));
                    let _e1781 = local_65;
                    let _e1782 = (_e1781 + 1i);
                    if (_e1782 < _e1450) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1786 = local_66;
                                if _e1786 {
                                    let _e1789 = global.member_22[2u];
                                    phi_40302_ = _e1789;
                                    break;
                                }
                                let _e1792 = global.member_14[0i];
                                let _e1795 = global.member_14[_e1782];
                                let _e1815 = global.member_25[3u];
                                phi_40302_ = max((_e1815 * (length(vec3<f32>(_e1795[0].x, _e1795[1].x, _e1795[2].x)) / length(vec3<f32>(_e1792[0].x, _e1792[1].x, _e1792[2].x)))), min(_e1815, 1f));
                                break;
                            }
                        }
                        let _e1820 = phi_40302_;
                        let _e1823 = global.member_18[_e1782];
                        let _e1828 = (_e1430 + (_e1437 * (_e1823 * (1f + (_e1820 * _e1480)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1832 = global.member_14[_e1782];
                                let _e1837 = (_e1832 * vec4<f32>(_e1828.x, _e1828.y, _e1828.z, 1f));
                                let _e1839 = (_e1837.x < 0f);
                                phi_10094_ = _e1839;
                                if !(_e1839) {
                                    phi_10094_ = (_e1837.x > 1f);
                                }
                                let _e1843 = phi_10094_;
                                phi_10101_ = _e1843;
                                if !(_e1843) {
                                    phi_10101_ = (_e1837.y < 0f);
                                }
                                let _e1848 = phi_10101_;
                                phi_10108_ = _e1848;
                                if !(_e1848) {
                                    phi_10108_ = (_e1837.y > 1f);
                                }
                                let _e1853 = phi_10108_;
                                if _e1853 {
                                    phi_40321_ = 1f;
                                    break;
                                }
                                let _e1861 = global.member_23;
                                let _e1862 = _e1861.xy;
                                let _e1863 = (vec2<f32>(f32((_e1782 & 1i)), f32((_e1782 >> bitcast<u32>(1i)))) * _e1862);
                                let _e1868 = global.member_19[_e1782];
                                let _e1869 = (min(_e1837.z, 1f) - _e1868);
                                let _e1872 = (_e1863 + (_e1837.xy * _e1862));
                                let _e1874 = global.member_22;
                                let _e1875 = _e1874.xy;
                                let _e1876 = (_e1875 * 0.5f);
                                let _e1877 = (_e1863 + _e1876);
                                let _e1879 = ((_e1863 + _e1862) - _e1876);
                                let _e1884 = vec4<f32>(_e1877.x, _e1877.y, _e1879.x, _e1879.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1887 = local_67;
                                        let _e1888 = i32(_e1887);
                                        if (_e1888 > 0i) {
                                            let _e1891 = global_3;
                                            let _e1895 = global.member_10[3u];
                                            let _e1903 = (fract((52.982918f * fract(dot((_e1891.xy + vec2((5.588238f * _e1895))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_40320_ = vec2<f32>(cos(_e1903), sin(_e1903));
                                            phi_40318_ = 0f;
                                            phi_40317_ = 0f;
                                            phi_40316_ = 0i;
                                            loop {
                                                let _e1910 = phi_40320_;
                                                let _e1912 = phi_40318_;
                                                let _e1914 = phi_40317_;
                                                let _e1916 = phi_40316_;
                                                local_68 = _e1914;
                                                local_69 = _e1912;
                                                if (_e1916 < _e1888) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1920 = ((f32(_e1916) + 0.5f) * (1f / f32(_e1888)));
                                                    let _e1924 = (1f - (0.5f * _e1920));
                                                    let _e1929 = clamp((_e1872 + ((_e1910 * sqrt(_e1920)) * (_e1875 * _e1820))), _e1884.xy, _e1884.zw);
                                                    let _e1934 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1929.x, _e1929.y, _e1869).xy, _e1869);
                                                    phi_40320_ = vec2<f32>(((_e1910.x * -0.7373688f) - (_e1910.y * 0.6754903f)), ((_e1910.x * 0.6754903f) + (_e1910.y * -0.7373688f)));
                                                    phi_40318_ = (_e1912 + _e1924);
                                                    phi_40317_ = (_e1914 + (_e1924 * _e1934));
                                                    phi_40316_ = (_e1916 + 1i);
                                                }
                                            }
                                            let _e1949 = local_68;
                                            let _e1951 = local_69;
                                            phi_40319_ = (_e1949 / _e1951);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1956 = global.member_22[2u];
                                                let _e1957 = i32(_e1956);
                                                if (_e1957 <= 0i) {
                                                    let _e1961 = clamp(_e1872, _e1884.xy, _e1884.zw);
                                                    let _e1966 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1961.x, _e1961.y, _e1869).xy, _e1869);
                                                    phi_40315_ = _e1966;
                                                    break;
                                                }
                                                let _e1968 = ((_e1872 / _e1875) + vec2<f32>(0.5f, 0.5f));
                                                let _e1969 = floor(_e1968);
                                                let _e1970 = (_e1968 - _e1969);
                                                let _e1972 = (_e1957 == 1i);
                                                if _e1972 {
                                                    let _e1973 = (_e1970 * 2f);
                                                    local_45[0i] = (vec2<f32>(3f, 3f) - _e1973);
                                                    local_45[1i] = (vec2<f32>(1f, 1f) + _e1973);
                                                    let _e1979 = local_45[0i];
                                                    local_46[0i] = (((vec2<f32>(2f, 2f) - _e1970) / _e1979) - vec2<f32>(1f, 1f));
                                                    let _e1983 = local_45[1i];
                                                    local_46[1i] = ((_e1970 / _e1983) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1987 = (_e1970 * 3f);
                                                    local_45[0i] = (vec2<f32>(4f, 4f) - _e1987);
                                                    local_45[1i] = vec2<f32>(7f, 7f);
                                                    local_45[2i] = (vec2<f32>(1f, 1f) + _e1987);
                                                    let _e1995 = local_45[0i];
                                                    local_46[0i] = (((vec2<f32>(3f, 3f) - (_e1970 * 2f)) / _e1995) - vec2<f32>(2f, 2f));
                                                    let _e2000 = local_45[1i];
                                                    local_46[1i] = ((vec2<f32>(3f, 3f) + _e1970) / _e2000);
                                                    let _e2003 = local_45[2i];
                                                    local_46[2i] = ((_e1970 / _e2003) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2008 = select(3i, 2i, _e1972);
                                                phi_40308_ = 0f;
                                                phi_40305_ = 0i;
                                                loop {
                                                    let _e2010 = phi_40308_;
                                                    let _e2012 = phi_40305_;
                                                    local_70 = _e2010;
                                                    if (_e2012 < _e2008) {
                                                        phi_40314_ = _e2010;
                                                        phi_40311_ = 0i;
                                                        loop {
                                                            let _e2015 = phi_40314_;
                                                            let _e2017 = phi_40311_;
                                                            local_141 = _e2015;
                                                            if (_e2017 < _e2008) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2021 = local_46[_e2017][0u];
                                                                let _e2024 = local_46[_e2012][1u];
                                                                let _e2030 = clamp((_e1875 * ((_e1969 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2021, _e2024))), _e1884.xy, _e1884.zw);
                                                                let _e2033 = local_45[_e2017][0u];
                                                                let _e2036 = local_45[_e2012][1u];
                                                                let _e2042 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2030.x, _e2030.y, _e1869).xy, _e1869);
                                                                phi_40314_ = (_e2015 + ((_e2033 * _e2036) * _e2042));
                                                                phi_40311_ = (_e2017 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e15078 = local_141;
                                                        phi_40308_ = _e15078;
                                                        phi_40305_ = (_e2012 + 1i);
                                                    }
                                                }
                                                let _e2048 = local_70;
                                                phi_40315_ = (_e2048 * select(0.0069444445f, 0.0625f, _e1972));
                                                break;
                                            }
                                        }
                                        let _e2051 = phi_40315_;
                                        phi_40319_ = _e2051;
                                        break;
                                    }
                                }
                                let _e2053 = phi_40319_;
                                phi_40321_ = _e2053;
                                break;
                            }
                        }
                        let _e2055 = phi_40321_;
                        local_50 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2058 = local_50[_e1782];
                        phi_40347_ = mix(_e1766, _e2055, _e1779);
                        phi_40344_ = mix(_e1770, _e2058, vec3(_e1779));
                    } else {
                        phi_40347_ = mix(_e1766, 1f, _e1779);
                        phi_40344_ = _e1770;
                    }
                    let _e2063 = phi_40347_;
                    let _e2065 = phi_40344_;
                    phi_40346_ = _e2063;
                    phi_40343_ = _e2065;
                }
                let _e2067 = phi_40346_;
                let _e2069 = phi_40343_;
                let _e2072 = global.member_22[3u];
                phi_40349_ = select(vec3<f32>(1f, 1f, 1f), _e2069, vec3((_e2072 > 0.5f)));
                phi_40348_ = _e2067;
                break;
            }
        }
        let _e2077 = phi_40349_;
        let _e2079 = phi_40348_;
        phi_41223_ = _e2079;
        if (_e2079 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2083 = smoothstep(0f, 0.05f, dot(_e1422, _e1426));
                    let _e2086 = global.member_21[1u];
                    if ((_e2086 < 0.5f) || (_e2083 <= 0f)) {
                        phi_40429_ = 1f;
                        break;
                    }
                    let _e2092 = global.member_24[3u];
                    let _e2093 = i32(_e2092);
                    let _e2094 = global_3;
                    let _e2096 = vec2<i32>(_e2094.xy);
                    let _e2106 = i32(_e2086);
                    let _e2108 = local_71;
                    let _e2112 = local_72;
                    phi_40409_ = 0f;
                    phi_40408_ = 255f;
                    phi_40407_ = 0f;
                    phi_40406_ = -1i;
                    phi_40416_ = (0.1f * _e2112);
                    loop {
                        let _e2115 = phi_40409_;
                        let _e2117 = phi_40408_;
                        let _e2119 = phi_40407_;
                        let _e2121 = phi_40406_;
                        let _e2123 = phi_40416_;
                        local_74 = _e2119;
                        local_75 = _e2119;
                        local_76 = _e2115;
                        local_77 = _e2117;
                        if (_e2121 <= 1i) {
                            phi_40424_ = _e2119;
                            phi_40420_ = _e2115;
                            phi_40415_ = _e2123;
                            phi_40411_ = -1i;
                            phi_43468_ = _e2117;
                            loop {
                                let _e2126 = phi_40424_;
                                let _e2128 = phi_40420_;
                                let _e2130 = phi_40415_;
                                let _e2132 = phi_40411_;
                                let _e2134 = phi_43468_;
                                local_142 = _e2128;
                                local_143 = _e2134;
                                local_144 = _e2126;
                                local_145 = _e2130;
                                if (_e2132 <= 1i) {
                                    let _e2137 = ((_e2096 >> bitcast<vec2<u32>>(vec2(_e2093))) + vec2<i32>(_e2132, _e2121));
                                    let _e2139 = (_e2137.x < 0i);
                                    phi_10597_ = _e2139;
                                    if !(_e2139) {
                                        phi_10597_ = (_e2137.y < 0i);
                                    }
                                    let _e2144 = phi_10597_;
                                    phi_10605_ = _e2144;
                                    if !(_e2144) {
                                        phi_10605_ = (_e2137.x >= _e2106);
                                    }
                                    let _e2148 = phi_10605_;
                                    if _e2148 {
                                        phi_43480_ = _e2126;
                                        phi_43479_ = _e2128;
                                        phi_43477_ = _e2130;
                                        phi_43469_ = _e2134;
                                        continue;
                                    }
                                    let _e2153 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2096) / vec2(f32((1i << bitcast<u32>(_e2093))))) - vec2<f32>(_e2137)))), vec2<f32>(0f, 0f));
                                    let _e2156 = (_e2153.x * _e2153.y);
                                    let _e2162 = global_4.member[((_e2137.y * _e2106) + _e2137.x)];
                                    let _e2166 = local_73;
                                    let _e2168 = abs((bitcast<f32>((_e2162 & 4294967040u)) - _e2166));
                                    let _e2169 = (_e2168 < _e2130);
                                    phi_43472_ = _e2134;
                                    if _e2169 {
                                        phi_43472_ = f32((_e2162 & 255u));
                                    }
                                    let _e2173 = phi_43472_;
                                    let _e2174 = select(_e2130, _e2168, _e2169);
                                    if ((_e2156 <= 0f) || (_e2168 > ((0.005f * _e2108) + 0.001f))) {
                                        phi_43480_ = _e2126;
                                        phi_43479_ = _e2128;
                                        phi_43477_ = _e2174;
                                        phi_43469_ = _e2173;
                                        continue;
                                    }
                                    phi_43480_ = (_e2126 + _e2156);
                                    phi_43479_ = (_e2128 + (_e2156 * f32((_e2162 & 255u))));
                                    phi_43477_ = _e2174;
                                    phi_43469_ = _e2173;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2184 = phi_43480_;
                                    let _e2186 = phi_43479_;
                                    let _e2188 = phi_43477_;
                                    let _e2190 = phi_43469_;
                                    phi_40424_ = _e2184;
                                    phi_40420_ = _e2186;
                                    phi_40415_ = _e2188;
                                    phi_40411_ = (_e2132 + 1i);
                                    phi_43468_ = _e2190;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e15096 = local_142;
                            phi_40409_ = _e15096;
                            let _e15099 = local_143;
                            phi_40408_ = _e15099;
                            let _e15102 = local_144;
                            phi_40407_ = _e15102;
                            phi_40406_ = (_e2121 + 1i);
                            let _e15106 = local_145;
                            phi_40416_ = _e15106;
                        }
                    }
                    let _e2194 = local_74;
                    if (_e2194 > 0f) {
                        let _e2197 = local_75;
                        let _e2200 = local_76;
                        phi_40410_ = (_e2200 / (255f * _e2197));
                    } else {
                        let _e2203 = local_77;
                        phi_40410_ = (_e2203 * 0.003921569f);
                    }
                    let _e2206 = phi_40410_;
                    phi_40429_ = mix(1f, _e2206, _e2083);
                    break;
                }
            }
            let _e2209 = phi_40429_;
            phi_41223_ = (_e2079 * _e2209);
        }
        let _e2212 = phi_41223_;
        phi_41222_ = _e2212;
        phi_41179_ = (_e1050 * _e2077);
    }
    let _e2215 = phi_41222_;
    let _e2217 = phi_41179_;
    let _e2219 = global.member_5;
    let _e2223 = global.member_4[3u];
    let _e2224 = (_e2219.xyz * _e2223);
    if (_e1055 > 0.5f) {
        phi_40869_ = 1f;
    } else {
        let _e2228 = global_10.member_4[3u];
        if _e457 {
            phi_40762_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e607.x > 0f) {
                let _e2233 = textureSampleGrad(global_29, global_7, _e605, _e603.xy, _e603.zw);
                phi_40762_ = (_e2233 * _e607.x);
            }
            let _e2236 = phi_40762_;
            phi_40866_ = _e2236;
            if (_e607.y > 0f) {
                let _e2241 = textureSampleGrad(global_29, global_7, _e601, _e599.xy, _e599.zw);
                phi_40866_ = (_e2236 + (_e2241 * _e607.y));
            }
            let _e2245 = phi_40866_;
            phi_40867_ = _e2245;
            if (_e607.z > 0f) {
                let _e2250 = textureSampleGrad(global_29, global_7, _e597, _e595.xy, _e595.zw);
                phi_40867_ = (_e2245 + (_e2250 * _e607.z));
            }
            let _e2254 = phi_40867_;
            phi_40868_ = _e2254;
        } else {
            let _e2255 = textureSample(global_29, global_7, _e453);
            phi_40868_ = _e2255;
        }
        let _e2257 = phi_40868_;
        phi_40869_ = (1f + (_e2228 * (_e2257.x - 1f)));
    }
    let _e2263 = phi_40869_;
    phi_40976_ = _e2263;
    if _e1056 {
        let _e2266 = global_10.member_4[3u];
        if _e457 {
            phi_40894_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e607.x > 0f) {
                let _e2271 = textureSampleGrad(global_31, global_7, _e605, _e603.xy, _e603.zw);
                phi_40894_ = (_e2271 * _e607.x);
            }
            let _e2274 = phi_40894_;
            phi_40906_ = _e2274;
            if (_e607.y > 0f) {
                let _e2279 = textureSampleGrad(global_31, global_7, _e601, _e599.xy, _e599.zw);
                phi_40906_ = (_e2274 + (_e2279 * _e607.y));
            }
            let _e2283 = phi_40906_;
            phi_40907_ = _e2283;
            if (_e607.z > 0f) {
                let _e2288 = textureSampleGrad(global_31, global_7, _e597, _e595.xy, _e595.zw);
                phi_40907_ = (_e2283 + (_e2288 * _e607.z));
            }
            let _e2292 = phi_40907_;
            phi_40908_ = _e2292;
        } else {
            let _e2293 = textureSample(global_31, global_7, _e453);
            phi_40908_ = _e2293;
        }
        let _e2295 = phi_40908_;
        phi_40976_ = ((1f + (_e2266 * (_e2295.x - 1f))) * _e1099.w);
    }
    let _e2303 = phi_40976_;
    let _e2305 = global_12[3u];
    let _e2306 = abs(_e2305);
    phi_41237_ = _e2303;
    if (_e2306 > 0f) {
        phi_41237_ = (_e2303 * min(_e2306, 1f));
    }
    let _e2311 = phi_41237_;
    if !(_e1407) {
        let _e2313 = dot(_e1422, _e1426);
        let _e2320 = global_10.member_1[3u];
        let _e2324 = global_10.member_1[2u];
        let _e2331 = global.member_29[0u];
        let _e2332 = (_e2331 > 0.5f);
        if _e2332 {
            let _e2334 = global.member_29;
            let _e2341 = ((_e2334.z * _e1422.x) - (_e2334.w * _e1422.z));
            let _e2345 = ((_e2334.w * _e1422.x) + (_e2334.z * _e1422.z));
            let _e2349 = (1.092548f * _e2341);
            local_44 = array<f32, 9>(0.282095f, (0.488603f * _e1422.y), (0.488603f * _e2345), (0.488603f * _e2341), (_e2349 * _e1422.y), ((1.092548f * _e1422.y) * _e2345), (0.315392f * (((3f * _e2345) * _e2345) - 1f)), (_e2349 * _e2345), (0.546274f * ((_e2341 * _e2341) - (_e1422.y * _e1422.y))));
            phi_42338_ = vec3<f32>(0f, 0f, 0f);
            phi_42337_ = 0i;
            loop {
                let _e2364 = phi_42338_;
                let _e2366 = phi_42337_;
                local_78 = _e2364;
                if (_e2366 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2370 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2366, 0i)), 0i);
                    let _e2373 = local_44[_e2366];
                    phi_42338_ = (_e2364 + (_e2370.xyz * _e2373));
                    phi_42337_ = (_e2366 + 1i);
                }
            }
            let _e2378 = local_78;
            let _e2382 = global.member_29[1u];
            phi_42339_ = (max(_e2378, vec3<f32>(0f, 0f, 0f)) * _e2382);
        } else {
            let _e2385 = global.member_9;
            let _e2388 = global.member_8;
            let _e2397 = global.member_8[3u];
            phi_42339_ = (mix(_e2385.xyz, _e2388.xyz, vec3(((_e1422.y * 0.5f) + 0.5f))) * _e2397);
        }
        let _e2400 = phi_42339_;
        let _e2406 = ((_e2217 * ((_e2400 * _e2311) + ((_e2224 * max(_e2313, 0f)) * _e2215))) + ((_e2224 * ((pow(max(dot(_e1422, _e1434), 0f), _e2320) * _e2324) * step(0f, _e2313))) * _e2215));
        let _e2409 = global.member_34[1u];
        phi_42366_ = _e2406;
        if (_e2409 > 0.5f) {
            if _e2332 {
                let _e2412 = global.member_29;
                let _e2419 = ((_e2412.z * _e1422.x) - (_e2412.w * _e1422.z));
                let _e2423 = ((_e2412.w * _e1422.x) + (_e2412.z * _e1422.z));
                let _e2427 = (1.092548f * _e2419);
                local_43 = array<f32, 9>(0.282095f, (0.488603f * _e1422.y), (0.488603f * _e2423), (0.488603f * _e2419), (_e2427 * _e1422.y), ((1.092548f * _e1422.y) * _e2423), (0.315392f * (((3f * _e2423) * _e2423) - 1f)), (_e2427 * _e2423), (0.546274f * ((_e2419 * _e2419) - (_e1422.y * _e1422.y))));
                phi_42349_ = vec3<f32>(0f, 0f, 0f);
                phi_42348_ = 0i;
                loop {
                    let _e2442 = phi_42349_;
                    let _e2444 = phi_42348_;
                    local_79 = _e2442;
                    if (_e2444 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2448 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2444, 0i)), 0i);
                        let _e2451 = local_43[_e2444];
                        phi_42349_ = (_e2442 + (_e2448.xyz * _e2451));
                        phi_42348_ = (_e2444 + 1i);
                    }
                }
                let _e2456 = local_79;
                let _e2460 = global.member_29[1u];
                phi_42350_ = (max(_e2456, vec3<f32>(0f, 0f, 0f)) * _e2460);
            } else {
                let _e2463 = global.member_9;
                let _e2466 = global.member_8;
                let _e2475 = global.member_8[3u];
                phi_42350_ = (mix(_e2463.xyz, _e2466.xyz, vec3(((_e1422.y * 0.5f) + 0.5f))) * _e2475);
            }
            let _e2478 = phi_42350_;
            let _e2482 = global.member_34[0u];
            phi_42356_ = _e2478;
            phi_42355_ = 0i;
            loop {
                let _e2485 = phi_42356_;
                let _e2487 = phi_42355_;
                local_80 = _e2485;
                if (_e2487 < i32(_e2409)) {
                    let _e2490 = (8i * (i32(_e2482) + _e2487));
                    let _e2494 = global_5.member[(_e2490 + 3i)];
                    let _e2495 = bitcast<vec4<f32>>(_e2494);
                    let _e2498 = global_5.member[_e2490];
                    let _e2499 = bitcast<vec4<f32>>(_e2498);
                    let _e2503 = global_5.member[(_e2490 + 1i)];
                    let _e2504 = bitcast<vec4<f32>>(_e2503);
                    let _e2508 = global_5.member[(_e2490 + 2i)];
                    let _e2509 = bitcast<vec4<f32>>(_e2508);
                    let _e2510 = _e2499.xyz;
                    let _e2514 = _e2504.xyz;
                    let _e2518 = _e2509.xyz;
                    let _e2522 = vec3<f32>((dot(_e2510, _e1430) + _e2499.w), (dot(_e2514, _e1430) + _e2504.w), (dot(_e2518, _e1430) + _e2509.w));
                    let _e2523 = _e2495.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2527 = (_e2523 - abs(_e2522));
                            let _e2532 = min(_e2527.x, min(_e2527.y, _e2527.z));
                            if (_e2532 <= 0f) {
                                phi_43461_ = 0f;
                                break;
                            }
                            if (_e2495.w <= 0f) {
                                phi_43461_ = 1f;
                                break;
                            }
                            let _e2536 = min((_e2532 / _e2495.w), 1f);
                            phi_43461_ = ((_e2536 * _e2536) * (3f - (2f * _e2536)));
                            break;
                        }
                    }
                    let _e2542 = phi_43461_;
                    if (_e2542 <= 0f) {
                        phi_43628_ = _e2485;
                        continue;
                    }
                    let _e2547 = global_5.member[(_e2490 + 4i)];
                    let _e2549 = bitcast<vec4<f32>>(_e2547).xyz;
                    let _e2553 = global_5.member[(_e2490 + 5i)];
                    let _e2554 = bitcast<vec4<f32>>(_e2553);
                    let _e2559 = global_5.member[(_e2490 + 6i)][0u];
                    let _e2560 = bitcast<i32>(_e2559);
                    let _e2561 = dot(_e2510, _e1422);
                    let _e2562 = dot(_e2514, _e1422);
                    let _e2563 = dot(_e2518, _e1422);
                    let _e2564 = vec3<f32>(_e2561, _e2562, _e2563);
                    let _e2570 = ((_e1430 + (_e1422 * _e2554.x)) + (_e1432 * _e2554.y));
                    let _e2585 = clamp(((((vec3<f32>((dot(_e2510, _e2570) + _e2499.w), (dot(_e2514, _e2570) + _e2504.w), (dot(_e2518, _e2570) + _e2509.w)) + _e2523) / max((_e2523 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2549) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2549 - vec3<f32>(1f, 1f, 1f)));
                    let _e2586 = vec3<i32>(_e2549);
                    let _e2590 = min(vec3<i32>(_e2585), max((_e2586 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2592 = (_e2585 - vec3<f32>(_e2590));
                    let _e2593 = (0.488603f * _e2562);
                    let _e2594 = (0.488603f * _e2563);
                    let _e2595 = (0.488603f * _e2561);
                    let _e2596 = (1.092548f * _e2561);
                    let _e2597 = (_e2596 * _e2562);
                    let _e2599 = ((1.092548f * _e2562) * _e2563);
                    let _e2603 = (0.315392f * (((3f * _e2563) * _e2563) - 1f));
                    let _e2604 = (_e2596 * _e2563);
                    let _e2608 = (0.546274f * ((_e2561 * _e2561) - (_e2562 * _e2562)));
                    let _e2609 = (_e2586 - vec3<i32>(1i, 1i, 1i));
                    let _e2610 = min(_e2590, _e2609);
                    let _e2621 = (_e2560 + ((_e2610.x + (_e2586.x * (_e2610.y + (_e2586.y * _e2610.z)))) * 4i));
                    let _e2622 = (vec3<f32>(1f, 1f, 1f) - _e2592);
                    let _e2629 = ((((((vec3<f32>(_e2610) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2549) * _e2523) * 2f) - _e2523) - _e2522);
                    let _e2635 = (dot((_e2629 * inverseSqrt(max(dot(_e2629, _e2629), 0.0000000001f))), _e2564) + 1f);
                    let _e2638 = (_e2622.x * _e2622.y);
                    let _e2645 = (_e2621 + 3i);
                    let _e2649 = global_5.member[_e2645][1u];
                    let _e2654 = (((_e2638 * _e2622.z) * ((0.25f * (_e2635 * _e2635)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2649).y > 0.5f)));
                    let _e2657 = global_5.member[_e2621];
                    let _e2661 = global_5.member[(_e2621 + 1i)];
                    let _e2665 = global_5.member[(_e2621 + 2i)];
                    let _e2668 = global_5.member[_e2645];
                    let _e2670 = unpack2x16float(_e2657.x);
                    let _e2672 = unpack2x16float(_e2657.y);
                    let _e2674 = unpack2x16float(_e2657.z);
                    let _e2676 = unpack2x16float(_e2657.w);
                    let _e2678 = unpack2x16float(_e2661.x);
                    let _e2680 = unpack2x16float(_e2661.y);
                    let _e2682 = unpack2x16float(_e2661.z);
                    let _e2684 = unpack2x16float(_e2661.w);
                    let _e2686 = unpack2x16float(_e2665.x);
                    let _e2688 = unpack2x16float(_e2665.y);
                    let _e2690 = unpack2x16float(_e2665.z);
                    let _e2692 = unpack2x16float(_e2665.w);
                    let _e2694 = unpack2x16float(_e2668.x);
                    let _e2750 = ((((((((((vec3<f32>(_e2670.x, _e2670.y, _e2672.x) * 0.282095f) + (vec3<f32>(_e2672.y, _e2674.x, _e2674.y) * _e2593)) + (vec3<f32>(_e2676.x, _e2676.y, _e2678.x) * _e2594)) + (vec3<f32>(_e2678.y, _e2680.x, _e2680.y) * _e2595)) + (vec3<f32>(_e2682.x, _e2682.y, _e2684.x) * _e2597)) + (vec3<f32>(_e2684.y, _e2686.x, _e2686.y) * _e2599)) + (vec3<f32>(_e2688.x, _e2688.y, _e2690.x) * _e2603)) + (vec3<f32>(_e2690.y, _e2692.x, _e2692.y) * _e2604)) + (vec3<f32>(_e2694.x, _e2694.y, unpack2x16float(_e2668.y).x) * _e2608)) * _e2654);
                    let _e2756 = min((_e2590 + vec3<i32>(1i, 0i, 0i)), _e2609);
                    let _e2765 = (_e2560 + ((_e2756.x + (_e2586.x * (_e2756.y + (_e2586.y * _e2756.z)))) * 4i));
                    let _e2772 = ((((((vec3<f32>(_e2756) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2549) * _e2523) * 2f) - _e2523) - _e2522);
                    let _e2778 = (dot((_e2772 * inverseSqrt(max(dot(_e2772, _e2772), 0.0000000001f))), _e2564) + 1f);
                    let _e2780 = (_e2592.x * _e2622.y);
                    let _e2786 = (_e2765 + 3i);
                    let _e2790 = global_5.member[_e2786][1u];
                    let _e2795 = (((_e2780 * _e2622.z) * ((0.25f * (_e2778 * _e2778)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2790).y > 0.5f)));
                    let _e2798 = global_5.member[_e2765];
                    let _e2802 = global_5.member[(_e2765 + 1i)];
                    let _e2806 = global_5.member[(_e2765 + 2i)];
                    let _e2809 = global_5.member[_e2786];
                    let _e2811 = unpack2x16float(_e2798.x);
                    let _e2813 = unpack2x16float(_e2798.y);
                    let _e2815 = unpack2x16float(_e2798.z);
                    let _e2817 = unpack2x16float(_e2798.w);
                    let _e2819 = unpack2x16float(_e2802.x);
                    let _e2821 = unpack2x16float(_e2802.y);
                    let _e2823 = unpack2x16float(_e2802.z);
                    let _e2825 = unpack2x16float(_e2802.w);
                    let _e2827 = unpack2x16float(_e2806.x);
                    let _e2829 = unpack2x16float(_e2806.y);
                    let _e2831 = unpack2x16float(_e2806.z);
                    let _e2833 = unpack2x16float(_e2806.w);
                    let _e2835 = unpack2x16float(_e2809.x);
                    let _e2891 = ((((((((((vec3<f32>(_e2811.x, _e2811.y, _e2813.x) * 0.282095f) + (vec3<f32>(_e2813.y, _e2815.x, _e2815.y) * _e2593)) + (vec3<f32>(_e2817.x, _e2817.y, _e2819.x) * _e2594)) + (vec3<f32>(_e2819.y, _e2821.x, _e2821.y) * _e2595)) + (vec3<f32>(_e2823.x, _e2823.y, _e2825.x) * _e2597)) + (vec3<f32>(_e2825.y, _e2827.x, _e2827.y) * _e2599)) + (vec3<f32>(_e2829.x, _e2829.y, _e2831.x) * _e2603)) + (vec3<f32>(_e2831.y, _e2833.x, _e2833.y) * _e2604)) + (vec3<f32>(_e2835.x, _e2835.y, unpack2x16float(_e2809.y).x) * _e2608)) * _e2795);
                    let _e2898 = min((_e2590 + vec3<i32>(0i, 1i, 0i)), _e2609);
                    let _e2907 = (_e2560 + ((_e2898.x + (_e2586.x * (_e2898.y + (_e2586.y * _e2898.z)))) * 4i));
                    let _e2914 = ((((((vec3<f32>(_e2898) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2549) * _e2523) * 2f) - _e2523) - _e2522);
                    let _e2920 = (dot((_e2914 * inverseSqrt(max(dot(_e2914, _e2914), 0.0000000001f))), _e2564) + 1f);
                    let _e2922 = (_e2622.x * _e2592.y);
                    let _e2928 = (_e2907 + 3i);
                    let _e2932 = global_5.member[_e2928][1u];
                    let _e2937 = (((_e2922 * _e2622.z) * ((0.25f * (_e2920 * _e2920)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2932).y > 0.5f)));
                    let _e2940 = global_5.member[_e2907];
                    let _e2944 = global_5.member[(_e2907 + 1i)];
                    let _e2948 = global_5.member[(_e2907 + 2i)];
                    let _e2951 = global_5.member[_e2928];
                    let _e2953 = unpack2x16float(_e2940.x);
                    let _e2955 = unpack2x16float(_e2940.y);
                    let _e2957 = unpack2x16float(_e2940.z);
                    let _e2959 = unpack2x16float(_e2940.w);
                    let _e2961 = unpack2x16float(_e2944.x);
                    let _e2963 = unpack2x16float(_e2944.y);
                    let _e2965 = unpack2x16float(_e2944.z);
                    let _e2967 = unpack2x16float(_e2944.w);
                    let _e2969 = unpack2x16float(_e2948.x);
                    let _e2971 = unpack2x16float(_e2948.y);
                    let _e2973 = unpack2x16float(_e2948.z);
                    let _e2975 = unpack2x16float(_e2948.w);
                    let _e2977 = unpack2x16float(_e2951.x);
                    let _e3033 = ((((((((((vec3<f32>(_e2953.x, _e2953.y, _e2955.x) * 0.282095f) + (vec3<f32>(_e2955.y, _e2957.x, _e2957.y) * _e2593)) + (vec3<f32>(_e2959.x, _e2959.y, _e2961.x) * _e2594)) + (vec3<f32>(_e2961.y, _e2963.x, _e2963.y) * _e2595)) + (vec3<f32>(_e2965.x, _e2965.y, _e2967.x) * _e2597)) + (vec3<f32>(_e2967.y, _e2969.x, _e2969.y) * _e2599)) + (vec3<f32>(_e2971.x, _e2971.y, _e2973.x) * _e2603)) + (vec3<f32>(_e2973.y, _e2975.x, _e2975.y) * _e2604)) + (vec3<f32>(_e2977.x, _e2977.y, unpack2x16float(_e2951.y).x) * _e2608)) * _e2937);
                    let _e3040 = min((_e2590 + vec3<i32>(1i, 1i, 0i)), _e2609);
                    let _e3049 = (_e2560 + ((_e3040.x + (_e2586.x * (_e3040.y + (_e2586.y * _e3040.z)))) * 4i));
                    let _e3056 = ((((((vec3<f32>(_e3040) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2549) * _e2523) * 2f) - _e2523) - _e2522);
                    let _e3062 = (dot((_e3056 * inverseSqrt(max(dot(_e3056, _e3056), 0.0000000001f))), _e2564) + 1f);
                    let _e3063 = (_e2592.x * _e2592.y);
                    let _e3069 = (_e3049 + 3i);
                    let _e3073 = global_5.member[_e3069][1u];
                    let _e3078 = (((_e3063 * _e2622.z) * ((0.25f * (_e3062 * _e3062)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3073).y > 0.5f)));
                    let _e3081 = global_5.member[_e3049];
                    let _e3085 = global_5.member[(_e3049 + 1i)];
                    let _e3089 = global_5.member[(_e3049 + 2i)];
                    let _e3092 = global_5.member[_e3069];
                    let _e3094 = unpack2x16float(_e3081.x);
                    let _e3096 = unpack2x16float(_e3081.y);
                    let _e3098 = unpack2x16float(_e3081.z);
                    let _e3100 = unpack2x16float(_e3081.w);
                    let _e3102 = unpack2x16float(_e3085.x);
                    let _e3104 = unpack2x16float(_e3085.y);
                    let _e3106 = unpack2x16float(_e3085.z);
                    let _e3108 = unpack2x16float(_e3085.w);
                    let _e3110 = unpack2x16float(_e3089.x);
                    let _e3112 = unpack2x16float(_e3089.y);
                    let _e3114 = unpack2x16float(_e3089.z);
                    let _e3116 = unpack2x16float(_e3089.w);
                    let _e3118 = unpack2x16float(_e3092.x);
                    let _e3174 = ((((((((((vec3<f32>(_e3094.x, _e3094.y, _e3096.x) * 0.282095f) + (vec3<f32>(_e3096.y, _e3098.x, _e3098.y) * _e2593)) + (vec3<f32>(_e3100.x, _e3100.y, _e3102.x) * _e2594)) + (vec3<f32>(_e3102.y, _e3104.x, _e3104.y) * _e2595)) + (vec3<f32>(_e3106.x, _e3106.y, _e3108.x) * _e2597)) + (vec3<f32>(_e3108.y, _e3110.x, _e3110.y) * _e2599)) + (vec3<f32>(_e3112.x, _e3112.y, _e3114.x) * _e2603)) + (vec3<f32>(_e3114.y, _e3116.x, _e3116.y) * _e2604)) + (vec3<f32>(_e3118.x, _e3118.y, unpack2x16float(_e3092.y).x) * _e2608)) * _e3078);
                    let _e3181 = min((_e2590 + vec3<i32>(0i, 0i, 1i)), _e2609);
                    let _e3190 = (_e2560 + ((_e3181.x + (_e2586.x * (_e3181.y + (_e2586.y * _e3181.z)))) * 4i));
                    let _e3197 = ((((((vec3<f32>(_e3181) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2549) * _e2523) * 2f) - _e2523) - _e2522);
                    let _e3203 = (dot((_e3197 * inverseSqrt(max(dot(_e3197, _e3197), 0.0000000001f))), _e2564) + 1f);
                    let _e3210 = (_e3190 + 3i);
                    let _e3214 = global_5.member[_e3210][1u];
                    let _e3219 = (((_e2638 * _e2592.z) * ((0.25f * (_e3203 * _e3203)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3214).y > 0.5f)));
                    let _e3222 = global_5.member[_e3190];
                    let _e3226 = global_5.member[(_e3190 + 1i)];
                    let _e3230 = global_5.member[(_e3190 + 2i)];
                    let _e3233 = global_5.member[_e3210];
                    let _e3235 = unpack2x16float(_e3222.x);
                    let _e3237 = unpack2x16float(_e3222.y);
                    let _e3239 = unpack2x16float(_e3222.z);
                    let _e3241 = unpack2x16float(_e3222.w);
                    let _e3243 = unpack2x16float(_e3226.x);
                    let _e3245 = unpack2x16float(_e3226.y);
                    let _e3247 = unpack2x16float(_e3226.z);
                    let _e3249 = unpack2x16float(_e3226.w);
                    let _e3251 = unpack2x16float(_e3230.x);
                    let _e3253 = unpack2x16float(_e3230.y);
                    let _e3255 = unpack2x16float(_e3230.z);
                    let _e3257 = unpack2x16float(_e3230.w);
                    let _e3259 = unpack2x16float(_e3233.x);
                    let _e3315 = ((((((((((vec3<f32>(_e3235.x, _e3235.y, _e3237.x) * 0.282095f) + (vec3<f32>(_e3237.y, _e3239.x, _e3239.y) * _e2593)) + (vec3<f32>(_e3241.x, _e3241.y, _e3243.x) * _e2594)) + (vec3<f32>(_e3243.y, _e3245.x, _e3245.y) * _e2595)) + (vec3<f32>(_e3247.x, _e3247.y, _e3249.x) * _e2597)) + (vec3<f32>(_e3249.y, _e3251.x, _e3251.y) * _e2599)) + (vec3<f32>(_e3253.x, _e3253.y, _e3255.x) * _e2603)) + (vec3<f32>(_e3255.y, _e3257.x, _e3257.y) * _e2604)) + (vec3<f32>(_e3259.x, _e3259.y, unpack2x16float(_e3233.y).x) * _e2608)) * _e3219);
                    let _e3322 = min((_e2590 + vec3<i32>(1i, 0i, 1i)), _e2609);
                    let _e3331 = (_e2560 + ((_e3322.x + (_e2586.x * (_e3322.y + (_e2586.y * _e3322.z)))) * 4i));
                    let _e3338 = ((((((vec3<f32>(_e3322) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2549) * _e2523) * 2f) - _e2523) - _e2522);
                    let _e3344 = (dot((_e3338 * inverseSqrt(max(dot(_e3338, _e3338), 0.0000000001f))), _e2564) + 1f);
                    let _e3350 = (_e3331 + 3i);
                    let _e3354 = global_5.member[_e3350][1u];
                    let _e3359 = (((_e2780 * _e2592.z) * ((0.25f * (_e3344 * _e3344)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3354).y > 0.5f)));
                    let _e3362 = global_5.member[_e3331];
                    let _e3366 = global_5.member[(_e3331 + 1i)];
                    let _e3370 = global_5.member[(_e3331 + 2i)];
                    let _e3373 = global_5.member[_e3350];
                    let _e3375 = unpack2x16float(_e3362.x);
                    let _e3377 = unpack2x16float(_e3362.y);
                    let _e3379 = unpack2x16float(_e3362.z);
                    let _e3381 = unpack2x16float(_e3362.w);
                    let _e3383 = unpack2x16float(_e3366.x);
                    let _e3385 = unpack2x16float(_e3366.y);
                    let _e3387 = unpack2x16float(_e3366.z);
                    let _e3389 = unpack2x16float(_e3366.w);
                    let _e3391 = unpack2x16float(_e3370.x);
                    let _e3393 = unpack2x16float(_e3370.y);
                    let _e3395 = unpack2x16float(_e3370.z);
                    let _e3397 = unpack2x16float(_e3370.w);
                    let _e3399 = unpack2x16float(_e3373.x);
                    let _e3455 = ((((((((((vec3<f32>(_e3375.x, _e3375.y, _e3377.x) * 0.282095f) + (vec3<f32>(_e3377.y, _e3379.x, _e3379.y) * _e2593)) + (vec3<f32>(_e3381.x, _e3381.y, _e3383.x) * _e2594)) + (vec3<f32>(_e3383.y, _e3385.x, _e3385.y) * _e2595)) + (vec3<f32>(_e3387.x, _e3387.y, _e3389.x) * _e2597)) + (vec3<f32>(_e3389.y, _e3391.x, _e3391.y) * _e2599)) + (vec3<f32>(_e3393.x, _e3393.y, _e3395.x) * _e2603)) + (vec3<f32>(_e3395.y, _e3397.x, _e3397.y) * _e2604)) + (vec3<f32>(_e3399.x, _e3399.y, unpack2x16float(_e3373.y).x) * _e2608)) * _e3359);
                    let _e3462 = min((_e2590 + vec3<i32>(0i, 1i, 1i)), _e2609);
                    let _e3471 = (_e2560 + ((_e3462.x + (_e2586.x * (_e3462.y + (_e2586.y * _e3462.z)))) * 4i));
                    let _e3478 = ((((((vec3<f32>(_e3462) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2549) * _e2523) * 2f) - _e2523) - _e2522);
                    let _e3484 = (dot((_e3478 * inverseSqrt(max(dot(_e3478, _e3478), 0.0000000001f))), _e2564) + 1f);
                    let _e3490 = (_e3471 + 3i);
                    let _e3494 = global_5.member[_e3490][1u];
                    let _e3499 = (((_e2922 * _e2592.z) * ((0.25f * (_e3484 * _e3484)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3494).y > 0.5f)));
                    let _e3502 = global_5.member[_e3471];
                    let _e3506 = global_5.member[(_e3471 + 1i)];
                    let _e3510 = global_5.member[(_e3471 + 2i)];
                    let _e3513 = global_5.member[_e3490];
                    let _e3515 = unpack2x16float(_e3502.x);
                    let _e3517 = unpack2x16float(_e3502.y);
                    let _e3519 = unpack2x16float(_e3502.z);
                    let _e3521 = unpack2x16float(_e3502.w);
                    let _e3523 = unpack2x16float(_e3506.x);
                    let _e3525 = unpack2x16float(_e3506.y);
                    let _e3527 = unpack2x16float(_e3506.z);
                    let _e3529 = unpack2x16float(_e3506.w);
                    let _e3531 = unpack2x16float(_e3510.x);
                    let _e3533 = unpack2x16float(_e3510.y);
                    let _e3535 = unpack2x16float(_e3510.z);
                    let _e3537 = unpack2x16float(_e3510.w);
                    let _e3539 = unpack2x16float(_e3513.x);
                    let _e3595 = ((((((((((vec3<f32>(_e3515.x, _e3515.y, _e3517.x) * 0.282095f) + (vec3<f32>(_e3517.y, _e3519.x, _e3519.y) * _e2593)) + (vec3<f32>(_e3521.x, _e3521.y, _e3523.x) * _e2594)) + (vec3<f32>(_e3523.y, _e3525.x, _e3525.y) * _e2595)) + (vec3<f32>(_e3527.x, _e3527.y, _e3529.x) * _e2597)) + (vec3<f32>(_e3529.y, _e3531.x, _e3531.y) * _e2599)) + (vec3<f32>(_e3533.x, _e3533.y, _e3535.x) * _e2603)) + (vec3<f32>(_e3535.y, _e3537.x, _e3537.y) * _e2604)) + (vec3<f32>(_e3539.x, _e3539.y, unpack2x16float(_e3513.y).x) * _e2608)) * _e3499);
                    let _e3602 = min((_e2590 + vec3<i32>(1i, 1i, 1i)), _e2609);
                    let _e3611 = (_e2560 + ((_e3602.x + (_e2586.x * (_e3602.y + (_e2586.y * _e3602.z)))) * 4i));
                    let _e3618 = ((((((vec3<f32>(_e3602) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2549) * _e2523) * 2f) - _e2523) - _e2522);
                    let _e3624 = (dot((_e3618 * inverseSqrt(max(dot(_e3618, _e3618), 0.0000000001f))), _e2564) + 1f);
                    let _e3630 = (_e3611 + 3i);
                    let _e3634 = global_5.member[_e3630][1u];
                    let _e3639 = (((_e3063 * _e2592.z) * ((0.25f * (_e3624 * _e3624)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3634).y > 0.5f)));
                    let _e3642 = global_5.member[_e3611];
                    let _e3646 = global_5.member[(_e3611 + 1i)];
                    let _e3650 = global_5.member[(_e3611 + 2i)];
                    let _e3653 = global_5.member[_e3630];
                    let _e3655 = unpack2x16float(_e3642.x);
                    let _e3657 = unpack2x16float(_e3642.y);
                    let _e3659 = unpack2x16float(_e3642.z);
                    let _e3661 = unpack2x16float(_e3642.w);
                    let _e3663 = unpack2x16float(_e3646.x);
                    let _e3665 = unpack2x16float(_e3646.y);
                    let _e3667 = unpack2x16float(_e3646.z);
                    let _e3669 = unpack2x16float(_e3646.w);
                    let _e3671 = unpack2x16float(_e3650.x);
                    let _e3673 = unpack2x16float(_e3650.y);
                    let _e3675 = unpack2x16float(_e3650.z);
                    let _e3677 = unpack2x16float(_e3650.w);
                    let _e3679 = unpack2x16float(_e3653.x);
                    let _e3735 = ((((((((((vec3<f32>(_e3655.x, _e3655.y, _e3657.x) * 0.282095f) + (vec3<f32>(_e3657.y, _e3659.x, _e3659.y) * _e2593)) + (vec3<f32>(_e3661.x, _e3661.y, _e3663.x) * _e2594)) + (vec3<f32>(_e3663.y, _e3665.x, _e3665.y) * _e2595)) + (vec3<f32>(_e3667.x, _e3667.y, _e3669.x) * _e2597)) + (vec3<f32>(_e3669.y, _e3671.x, _e3671.y) * _e2599)) + (vec3<f32>(_e3673.x, _e3673.y, _e3675.x) * _e2603)) + (vec3<f32>(_e3675.y, _e3677.x, _e3677.y) * _e2604)) + (vec3<f32>(_e3679.x, _e3679.y, unpack2x16float(_e3653.y).x) * _e2608)) * _e3639);
                    let _e3740 = (((((((vec4<f32>(_e2750.x, _e2750.y, _e2750.z, _e2654) + vec4<f32>(_e2891.x, _e2891.y, _e2891.z, _e2795)) + vec4<f32>(_e3033.x, _e3033.y, _e3033.z, _e2937)) + vec4<f32>(_e3174.x, _e3174.y, _e3174.z, _e3078)) + vec4<f32>(_e3315.x, _e3315.y, _e3315.z, _e3219)) + vec4<f32>(_e3455.x, _e3455.y, _e3455.z, _e3359)) + vec4<f32>(_e3595.x, _e3595.y, _e3595.z, _e3499)) + vec4<f32>(_e3735.x, _e3735.y, _e3735.z, _e3639));
                    phi_43629_ = _e2485;
                    if (_e3740.w > 0.00001f) {
                        phi_43629_ = mix(_e2485, ((max(_e3740.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3740.w)) * _e2554.z), vec3(_e2542));
                    }
                    let _e3752 = phi_43629_;
                    phi_43628_ = _e3752;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3754 = phi_43628_;
                    phi_42356_ = _e3754;
                    phi_42355_ = (_e2487 + 1i);
                }
            }
            let _e3757 = local_80;
            phi_42366_ = (_e2406 + ((_e2217 * (_e3757 - _e2478)) * _e2311));
        }
        let _e3763 = phi_42366_;
        let _e3766 = global.member_13[3u];
        phi_42365_ = _e3763;
        if (_e3766 > 0.5f) {
            let _e3769 = global.member_11;
            let _e3774 = global.member_11[3u];
            let _e3776 = global_3;
            let _e3777 = _e3776.xy;
            let _e3779 = global.member_12;
            let _e3784 = global.member_13;
            let _e3787 = clamp(floor((_e3777 * _e3779.xy)), vec2<f32>(0f, 0f), (_e3784.xy - vec2<f32>(1f, 1f)));
            let _e3792 = global.member_12[2u];
            let _e3796 = global.member_12[3u];
            let _e3801 = global.member_13[2u];
            let _e3806 = global.member_13[1u];
            let _e3812 = global.member_13[0u];
            let _e3816 = u32(((((clamp(floor(((log2(max((dot(_e3769.xyz, _e1430) + _e3774), 0.000001f)) * _e3792) + _e3796)), 0f, (_e3801 - 1f)) * _e3806) + _e3787.y) * _e3812) + _e3787.x));
            let _e3823 = global_22.member[(_e3816 >> bitcast<u32>(2i))][(_e3816 & 3u)];
            let _e3824 = (_e3823 & 65535u);
            phi_42367_ = _e3763;
            phi_42363_ = _e3824;
            loop {
                let _e3828 = phi_42367_;
                let _e3830 = phi_42363_;
                local_149 = _e3828;
                if (_e3830 < (_e3824 + (_e3823 >> bitcast<u32>(16i)))) {
                    let _e3833 = (_e3830 / 3u);
                    let _e3840 = global_23.member[(_e3833 >> bitcast<u32>(2i))][(_e3833 & 3u)];
                    let _e3846 = ((_e3840 >> bitcast<u32>(((_e3830 - (_e3833 * 3u)) * 10u))) & 1023u);
                    let _e3849 = global_18.member[_e3846];
                    let _e3851 = (_e3849.xyz - _e1430);
                    let _e3852 = dot(_e3851, _e3851);
                    let _e3854 = (_e3852 * _e3849.w);
                    let _e3857 = clamp((1f - (_e3854 * _e3854)), 0f, 1f);
                    let _e3860 = (_e3851 * inverseSqrt(max(_e3852, 0.00000001f)));
                    let _e3863 = global_20.member[_e3846];
                    let _e3866 = global_21.member[_e3846];
                    let _e3874 = clamp(((dot(-(_e3860), _e3866.xyz) * _e3863.w) + _e3866.w), 0f, 1f);
                    let _e3881 = (_e3863.xyz * ((((_e3857 * _e3857) * _e3874) * _e3874) / max(_e3852, 0.0001f)));
                    phi_43418_ = _e3881;
                    if _e1440 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3885 = global.member_21[2u];
                                let _e3886 = u32(_e3885);
                                if (_e3846 < _e3886) {
                                    let _e3890 = global.member_26[_e3846];
                                    let _e3893 = global.member_15[_e3846];
                                    let _e3902 = (_e3890.z * max((_e3893 * vec4<f32>(_e1430.x, _e1430.y, _e1430.z, 1f)).w, 0f));
                                    let _e3905 = global.member_25[0u];
                                    let _e3911 = global.member_25[1u];
                                    let _e3914 = ((_e1430 + (_e1437 * (_e3902 * _e3905))) + (_e3860 * (_e3902 * _e3911)));
                                    let _e3919 = (_e3893 * vec4<f32>(_e3914.x, _e3914.y, _e3914.z, 1f));
                                    if (_e3919.w <= 0f) {
                                        phi_43355_ = 1f;
                                        break;
                                    }
                                    let _e3924 = (_e3919.xyz / vec3(_e3919.w));
                                    let _e3926 = (_e3924.x < 0f);
                                    phi_14119_ = _e3926;
                                    if !(_e3926) {
                                        phi_14119_ = (_e3924.x > 1f);
                                    }
                                    let _e3930 = phi_14119_;
                                    phi_14126_ = _e3930;
                                    if !(_e3930) {
                                        phi_14126_ = (_e3924.y < 0f);
                                    }
                                    let _e3935 = phi_14126_;
                                    phi_14133_ = _e3935;
                                    if !(_e3935) {
                                        phi_14133_ = (_e3924.y > 1f);
                                    }
                                    let _e3940 = phi_14133_;
                                    phi_14140_ = _e3940;
                                    if !(_e3940) {
                                        phi_14140_ = (_e3924.z > 1f);
                                    }
                                    let _e3945 = phi_14140_;
                                    if _e3945 {
                                        phi_43355_ = 1f;
                                        break;
                                    }
                                    let _e3948 = _e3890.xy;
                                    let _e3950 = global.member_23;
                                    let _e3951 = _e3950.zw;
                                    let _e3954 = global.member_25[3u];
                                    let _e3956 = (_e3948 + (_e3924.xy * _e3951));
                                    let _e3958 = global.member_22;
                                    let _e3959 = _e3958.xy;
                                    let _e3960 = (_e3959 * 0.5f);
                                    let _e3961 = (_e3948 + _e3960);
                                    let _e3963 = ((_e3948 + _e3951) - _e3960);
                                    let _e3968 = vec4<f32>(_e3961.x, _e3961.y, _e3963.x, _e3963.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3972 = global.member_25[2u];
                                            let _e3973 = i32(_e3972);
                                            if (_e3973 > 0i) {
                                                let _e3978 = global.member_10[3u];
                                                let _e3986 = (fract((52.982918f * fract(dot((_e3777 + vec2((5.588238f * _e3978))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_43354_ = vec2<f32>(cos(_e3986), sin(_e3986));
                                                phi_43352_ = 0f;
                                                phi_43351_ = 0f;
                                                phi_43350_ = 0i;
                                                loop {
                                                    let _e3993 = phi_43354_;
                                                    let _e3995 = phi_43352_;
                                                    let _e3997 = phi_43351_;
                                                    let _e3999 = phi_43350_;
                                                    local_81 = _e3997;
                                                    local_82 = _e3995;
                                                    if (_e3999 < _e3973) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4003 = ((f32(_e3999) + 0.5f) * (1f / f32(_e3973)));
                                                        let _e4007 = (1f - (0.5f * _e4003));
                                                        let _e4012 = clamp((_e3956 + ((_e3993 * sqrt(_e4003)) * (_e3959 * _e3954))), _e3968.xy, _e3968.zw);
                                                        let _e4017 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4012.x, _e4012.y, _e3924.z).xy, _e3924.z);
                                                        phi_43354_ = vec2<f32>(((_e3993.x * -0.7373688f) - (_e3993.y * 0.6754903f)), ((_e3993.x * 0.6754903f) + (_e3993.y * -0.7373688f)));
                                                        phi_43352_ = (_e3995 + _e4007);
                                                        phi_43351_ = (_e3997 + (_e4007 * _e4017));
                                                        phi_43350_ = (_e3999 + 1i);
                                                    }
                                                }
                                                let _e4032 = local_81;
                                                let _e4034 = local_82;
                                                phi_43353_ = (_e4032 / _e4034);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4039 = global.member_22[2u];
                                                    let _e4040 = i32(_e4039);
                                                    if (_e4040 <= 0i) {
                                                        let _e4044 = clamp(_e3956, _e3968.xy, _e3968.zw);
                                                        let _e4049 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4044.x, _e4044.y, _e3924.z).xy, _e3924.z);
                                                        phi_43349_ = _e4049;
                                                        break;
                                                    }
                                                    let _e4051 = ((_e3956 / _e3959) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4052 = floor(_e4051);
                                                    let _e4053 = (_e4051 - _e4052);
                                                    let _e4055 = (_e4040 == 1i);
                                                    if _e4055 {
                                                        let _e4056 = (_e4053 * 2f);
                                                        local_39[0i] = (vec2<f32>(3f, 3f) - _e4056);
                                                        local_39[1i] = (vec2<f32>(1f, 1f) + _e4056);
                                                        let _e4062 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(2f, 2f) - _e4053) / _e4062) - vec2<f32>(1f, 1f));
                                                        let _e4066 = local_39[1i];
                                                        local_40[1i] = ((_e4053 / _e4066) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4070 = (_e4053 * 3f);
                                                        local_39[0i] = (vec2<f32>(4f, 4f) - _e4070);
                                                        local_39[1i] = vec2<f32>(7f, 7f);
                                                        local_39[2i] = (vec2<f32>(1f, 1f) + _e4070);
                                                        let _e4078 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(3f, 3f) - (_e4053 * 2f)) / _e4078) - vec2<f32>(2f, 2f));
                                                        let _e4083 = local_39[1i];
                                                        local_40[1i] = ((vec2<f32>(3f, 3f) + _e4053) / _e4083);
                                                        let _e4086 = local_39[2i];
                                                        local_40[2i] = ((_e4053 / _e4086) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4091 = select(3i, 2i, _e4055);
                                                    phi_43342_ = 0f;
                                                    phi_43339_ = 0i;
                                                    loop {
                                                        let _e4093 = phi_43342_;
                                                        let _e4095 = phi_43339_;
                                                        local_83 = _e4093;
                                                        if (_e4095 < _e4091) {
                                                            phi_43348_ = _e4093;
                                                            phi_43345_ = 0i;
                                                            loop {
                                                                let _e4098 = phi_43348_;
                                                                let _e4100 = phi_43345_;
                                                                local_147 = _e4098;
                                                                if (_e4100 < _e4091) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4104 = local_40[_e4100][0u];
                                                                    let _e4107 = local_40[_e4095][1u];
                                                                    let _e4113 = clamp((_e3959 * ((_e4052 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4104, _e4107))), _e3968.xy, _e3968.zw);
                                                                    let _e4116 = local_39[_e4100][0u];
                                                                    let _e4119 = local_39[_e4095][1u];
                                                                    let _e4125 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4113.x, _e4113.y, _e3924.z).xy, _e3924.z);
                                                                    phi_43348_ = (_e4098 + ((_e4116 * _e4119) * _e4125));
                                                                    phi_43345_ = (_e4100 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15171 = local_147;
                                                            phi_43342_ = _e15171;
                                                            phi_43339_ = (_e4095 + 1i);
                                                        }
                                                    }
                                                    let _e4131 = local_83;
                                                    phi_43349_ = (_e4131 * select(0.0069444445f, 0.0625f, _e4055));
                                                    break;
                                                }
                                            }
                                            let _e4134 = phi_43349_;
                                            phi_43353_ = _e4134;
                                            break;
                                        }
                                    }
                                    let _e4136 = phi_43353_;
                                    phi_43355_ = _e4136;
                                    break;
                                }
                                let _e4137 = (_e3846 - _e3886);
                                let _e4140 = global.member_21[3u];
                                if (_e4137 >= u32(_e4140)) {
                                    phi_43355_ = 1f;
                                    break;
                                }
                                let _e4145 = global.member_27[_e4137];
                                let _e4148 = global.member_28[_e4137];
                                let _e4150 = _e4145.xyz;
                                let _e4153 = (_e4145.w * length((_e1430 - _e4150)));
                                let _e4156 = global.member_25[0u];
                                let _e4162 = global.member_25[1u];
                                let _e4166 = (((_e1430 + (_e1437 * (_e4153 * _e4156))) + (_e3860 * (_e4153 * _e4162))) - _e4150);
                                let _e4167 = abs(_e4166);
                                let _e4170 = (_e4167.x >= _e4167.y);
                                phi_14212_ = _e4170;
                                if _e4170 {
                                    phi_14212_ = (_e4167.x >= _e4167.z);
                                }
                                let _e4174 = phi_14212_;
                                if _e4174 {
                                    phi_43321_ = select(1i, 0i, (_e4166.x > 0f));
                                    phi_43319_ = _e4167.x;
                                } else {
                                    let _e4179 = (_e4167.y >= _e4167.z);
                                    if _e4179 {
                                        phi_43322_ = select(3i, 2i, (_e4166.y > 0f));
                                    } else {
                                        phi_43322_ = select(5i, 4i, (_e4166.z > 0f));
                                    }
                                    let _e4187 = phi_43322_;
                                    phi_43321_ = _e4187;
                                    phi_43319_ = select(_e4167.z, _e4167.y, _e4179);
                                }
                                let _e4190 = phi_43321_;
                                let _e4192 = phi_43319_;
                                if (_e4192 <= 0f) {
                                    phi_43355_ = 1f;
                                    break;
                                }
                                local_41 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4195 = local_41[_e4190];
                                local_42 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4198 = local_42[_e4190];
                                let _e4203 = global.member_24[2u];
                                let _e4206 = (vec2<f32>(dot(_e4166, _e4195), dot(_e4166, _e4198)) / vec2((_e4192 * _e4203)));
                                let _e4210 = (_e4148.z + (_e4148.w / _e4192));
                                if (_e4210 > 1f) {
                                    phi_43355_ = 1f;
                                    break;
                                }
                                let _e4225 = global.member_24;
                                let _e4226 = _e4225.xy;
                                let _e4228 = (_e4148.xy + (vec2<f32>(f32((_e4190 - (i32(floor((f32(_e4190) / f32(3i)))) * 3i))), f32((_e4190 / 3i))) * _e4226));
                                let _e4238 = global.member_25[3u];
                                let _e4240 = (_e4228 + (vec2<f32>((0.5f + (0.5f * _e4206.x)), (0.5f - (0.5f * _e4206.y))) * _e4226));
                                let _e4242 = global.member_22;
                                let _e4243 = _e4242.xy;
                                let _e4244 = (_e4243 * 0.5f);
                                let _e4245 = (_e4228 + _e4244);
                                let _e4247 = ((_e4228 + _e4226) - _e4244);
                                let _e4252 = vec4<f32>(_e4245.x, _e4245.y, _e4247.x, _e4247.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4256 = global.member_25[2u];
                                        let _e4257 = i32(_e4256);
                                        if (_e4257 > 0i) {
                                            let _e4262 = global.member_10[3u];
                                            let _e4270 = (fract((52.982918f * fract(dot((_e3777 + vec2((5.588238f * _e4262))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_43338_ = vec2<f32>(cos(_e4270), sin(_e4270));
                                            phi_43336_ = 0f;
                                            phi_43335_ = 0f;
                                            phi_43334_ = 0i;
                                            loop {
                                                let _e4277 = phi_43338_;
                                                let _e4279 = phi_43336_;
                                                let _e4281 = phi_43335_;
                                                let _e4283 = phi_43334_;
                                                local_84 = _e4281;
                                                local_85 = _e4279;
                                                if (_e4283 < _e4257) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4287 = ((f32(_e4283) + 0.5f) * (1f / f32(_e4257)));
                                                    let _e4291 = (1f - (0.5f * _e4287));
                                                    let _e4296 = clamp((_e4240 + ((_e4277 * sqrt(_e4287)) * (_e4243 * _e4238))), _e4252.xy, _e4252.zw);
                                                    let _e4301 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4296.x, _e4296.y, _e4210).xy, _e4210);
                                                    phi_43338_ = vec2<f32>(((_e4277.x * -0.7373688f) - (_e4277.y * 0.6754903f)), ((_e4277.x * 0.6754903f) + (_e4277.y * -0.7373688f)));
                                                    phi_43336_ = (_e4279 + _e4291);
                                                    phi_43335_ = (_e4281 + (_e4291 * _e4301));
                                                    phi_43334_ = (_e4283 + 1i);
                                                }
                                            }
                                            let _e4316 = local_84;
                                            let _e4318 = local_85;
                                            phi_43337_ = (_e4316 / _e4318);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4323 = global.member_22[2u];
                                                let _e4324 = i32(_e4323);
                                                if (_e4324 <= 0i) {
                                                    let _e4328 = clamp(_e4240, _e4252.xy, _e4252.zw);
                                                    let _e4333 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4328.x, _e4328.y, _e4210).xy, _e4210);
                                                    phi_43333_ = _e4333;
                                                    break;
                                                }
                                                let _e4335 = ((_e4240 / _e4243) + vec2<f32>(0.5f, 0.5f));
                                                let _e4336 = floor(_e4335);
                                                let _e4337 = (_e4335 - _e4336);
                                                let _e4339 = (_e4324 == 1i);
                                                if _e4339 {
                                                    let _e4340 = (_e4337 * 2f);
                                                    local_37[0i] = (vec2<f32>(3f, 3f) - _e4340);
                                                    local_37[1i] = (vec2<f32>(1f, 1f) + _e4340);
                                                    let _e4346 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(2f, 2f) - _e4337) / _e4346) - vec2<f32>(1f, 1f));
                                                    let _e4350 = local_37[1i];
                                                    local_38[1i] = ((_e4337 / _e4350) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4354 = (_e4337 * 3f);
                                                    local_37[0i] = (vec2<f32>(4f, 4f) - _e4354);
                                                    local_37[1i] = vec2<f32>(7f, 7f);
                                                    local_37[2i] = (vec2<f32>(1f, 1f) + _e4354);
                                                    let _e4362 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(3f, 3f) - (_e4337 * 2f)) / _e4362) - vec2<f32>(2f, 2f));
                                                    let _e4367 = local_37[1i];
                                                    local_38[1i] = ((vec2<f32>(3f, 3f) + _e4337) / _e4367);
                                                    let _e4370 = local_37[2i];
                                                    local_38[2i] = ((_e4337 / _e4370) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4375 = select(3i, 2i, _e4339);
                                                phi_43326_ = 0f;
                                                phi_43323_ = 0i;
                                                loop {
                                                    let _e4377 = phi_43326_;
                                                    let _e4379 = phi_43323_;
                                                    local_86 = _e4377;
                                                    if (_e4379 < _e4375) {
                                                        phi_43332_ = _e4377;
                                                        phi_43329_ = 0i;
                                                        loop {
                                                            let _e4382 = phi_43332_;
                                                            let _e4384 = phi_43329_;
                                                            local_148 = _e4382;
                                                            if (_e4384 < _e4375) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4388 = local_38[_e4384][0u];
                                                                let _e4391 = local_38[_e4379][1u];
                                                                let _e4397 = clamp((_e4243 * ((_e4336 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4388, _e4391))), _e4252.xy, _e4252.zw);
                                                                let _e4400 = local_37[_e4384][0u];
                                                                let _e4403 = local_37[_e4379][1u];
                                                                let _e4409 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4397.x, _e4397.y, _e4210).xy, _e4210);
                                                                phi_43332_ = (_e4382 + ((_e4400 * _e4403) * _e4409));
                                                                phi_43329_ = (_e4384 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e15190 = local_148;
                                                        phi_43326_ = _e15190;
                                                        phi_43323_ = (_e4379 + 1i);
                                                    }
                                                }
                                                let _e4415 = local_86;
                                                phi_43333_ = (_e4415 * select(0.0069444445f, 0.0625f, _e4339));
                                                break;
                                            }
                                        }
                                        let _e4418 = phi_43333_;
                                        phi_43337_ = _e4418;
                                        break;
                                    }
                                }
                                let _e4420 = phi_43337_;
                                phi_43355_ = _e4420;
                                break;
                            }
                        }
                        let _e4422 = phi_43355_;
                        phi_43418_ = (_e3881 * _e4422);
                    }
                    let _e4425 = phi_43418_;
                    let _e4426 = dot(_e1422, _e3860);
                    local_146 = (_e3828 + (((_e2217 * max(_e4426, 0f)) * _e4425) + (_e4425 * ((pow(max(dot(_e1422, normalize((_e3860 + _e1432))), 0f), _e2320) * _e2324) * step(0f, _e4426)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e15157 = local_146;
                    phi_42367_ = _e15157;
                    phi_42363_ = (_e3830 + bitcast<u32>(1i));
                }
            }
            let _e15201 = local_149;
            phi_42365_ = _e15201;
        }
        let _e4444 = phi_42365_;
        phi_42996_ = vec3<f32>(0f, 0f, 0f);
        phi_42364_ = _e4444;
    } else {
        if _e457 {
            phi_41006_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e607.x > 0f) {
                let _e4449 = textureSampleGrad(global_31, global_7, _e605, _e603.xy, _e603.zw);
                phi_41006_ = (_e4449 * _e607.x);
            }
            let _e4452 = phi_41006_;
            phi_41020_ = _e4452;
            if (_e607.y > 0f) {
                let _e4457 = textureSampleGrad(global_31, global_7, _e601, _e599.xy, _e599.zw);
                phi_41020_ = (_e4452 + (_e4457 * _e607.y));
            }
            let _e4461 = phi_41020_;
            phi_41021_ = _e4461;
            if (_e607.z > 0f) {
                let _e4466 = textureSampleGrad(global_31, global_7, _e597, _e595.xy, _e595.zw);
                phi_41021_ = (_e4461 + (_e4466 * _e607.z));
            }
            let _e4470 = phi_41021_;
            phi_41022_ = _e4470;
        } else {
            let _e4471 = textureSample(global_31, global_7, _e453);
            phi_41022_ = _e4471;
        }
        let _e4473 = phi_41022_;
        let _e4476 = global_10.member_4[0u];
        let _e4479 = clamp((_e4476 * _e4473.z), 0f, 1f);
        let _e4482 = global_10.member_4[1u];
        let _e4485 = clamp((_e4482 * _e4473.y), 0.045f, 1f);
        phi_41239_ = _e4479;
        phi_41238_ = _e4485;
        if (_e1048 > 0f) {
            phi_41239_ = mix(_e4479, _e1046.y, _e1048);
            phi_41238_ = mix(_e4485, max(_e1046.x, 0.045f), _e1048);
        }
        let _e4493 = phi_41239_;
        let _e4495 = phi_41238_;
        let _e4498 = global_24.member_1[2u];
        if (_e4498 > 0.5f) {
            let _e4501 = ((_e439 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e4502 = length(_e4501);
            let _e4505 = global_24.member_4[3u];
            let _e4508 = global_24.member_5[3u];
            let _e4509 = (_e4502 > 1f);
            if _e4509 {
                phi_42004_ = (_e4501 / vec2(_e4502));
            } else {
                phi_42004_ = _e4501;
            }
            let _e4513 = phi_42004_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e4517 = asin(min(length(_e4513), 1f));
                    let _e4519 = asin(clamp(_e4505, 0.05f, 0.95f));
                    let _e4521 = min((_e4517 / _e4519), 1f);
                    let _e4523 = (1f - (_e4521 * _e4521));
                    let _e4529 = atan2(_e4513.y, (_e4513.x + 0.000000001f));
                    let _e4530 = sin(_e4517);
                    let _e4531 = cos(_e4529);
                    let _e4533 = sin(_e4529);
                    let _e4535 = cos(_e4517);
                    let _e4536 = vec3<f32>((_e4530 * _e4531), (_e4530 * _e4533), _e4535);
                    let _e4537 = (1f + ((0.08f * _e4523) * _e4523));
                    let _e4538 = (_e4536 * _e4537);
                    local_87 = _e4538;
                    local_88 = _e4538;
                    local_89 = _e4538;
                    local_90 = _e4538;
                    if (_e4517 >= _e4519) {
                        phi_42005_ = _e4536;
                        break;
                    }
                    phi_42005_ = normalize((_e4536 + ((vec3<f32>((_e4535 * _e4531), (_e4535 * _e4533), -(_e4530)) * (((0.32f * _e4521) * _e4523) / _e4519)) / vec3(_e4537))));
                    break;
                }
            }
            let _e4553 = phi_42005_;
            phi_42006_ = _e4553;
            if _e4509 {
                phi_42006_ = vec3<f32>(_e4553.x, _e4553.y, -(_e4553.z));
            }
            let _e4560 = phi_42006_;
            let _e4561 = global_12;
            let _e4562 = _e4561.xyz;
            if (dot(_e4562, _e4562) < 0.000000000001f) {
                let _e4567 = normalize((cross(_e1437, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_42011_ = _e1437;
                phi_42010_ = _e4567;
                phi_42009_ = cross(_e4567, _e1437);
            } else {
                let _e4569 = normalize(_e4562);
                let _e4572 = (_e1437 - (_e4569 * _e4560.x));
                let _e4573 = length(_e4572);
                let _e4574 = _e4560.yz;
                let _e4578 = (_e4574 / vec2(max(length(_e4574), 0.000001f)));
                if (_e4573 > 0.000001f) {
                    phi_42007_ = (_e4572 / vec3(_e4573));
                } else {
                    phi_42007_ = _e1437;
                }
                let _e4583 = phi_42007_;
                let _e4584 = cross(_e4569, _e4583);
                phi_42011_ = ((_e4583 * _e4578.y) + (_e4584 * _e4578.x));
                phi_42010_ = ((_e4583 * _e4578.x) - (_e4584 * _e4578.y));
                phi_42009_ = _e4569;
            }
            let _e4594 = phi_42011_;
            let _e4596 = phi_42010_;
            let _e4598 = phi_42009_;
            let _e4605 = global_24.member_6[2u];
            let _e4606 = (1.08f - _e4605);
            let _e4607 = (_e4502 < 1f);
            phi_15324_ = _e4607;
            if _e4607 {
                let _e4609 = local_87;
                phi_15324_ = (_e4609.z > _e4606);
            }
            let _e4613 = phi_15324_;
            if _e4613 {
                let _e4615 = refract(-(vec3<f32>(dot(_e1432, _e4598), dot(_e1432, _e4596), dot(_e1432, _e4594))), _e4560, 0.74850297f);
                phi_42015_ = _e4501;
                if (_e4615.z < -0.001f) {
                    let _e4619 = local_88;
                    let _e4625 = local_90;
                    phi_42015_ = (_e4619.xy + (_e4615.xy * ((_e4606 - _e4625.z) / _e4615.z)));
                }
                let _e4632 = phi_42015_;
                let _e4635 = length(_e4632);
                let _e4636 = smoothstep((_e4505 - 0.035f), (_e4505 + 0.015f), _e4635);
                let _e4638 = global_24.member_4;
                let _e4639 = _e4638.xyz;
                let _e4640 = (_e4635 / _e4505);
                let _e4644 = atan2(_e4632.y, (_e4632.x + 0.000000001f));
                let _e4647 = vec2<f32>(cos(_e4644), sin(_e4644));
                let _e4648 = (_e4647 * 26f);
                let _e4652 = vec3<f32>(_e4648.x, _e4648.y, (_e4640 * 2.2f));
                let _e4653 = floor(_e4652);
                let _e4654 = (_e4652 - _e4653);
                let _e4658 = ((_e4654 * _e4654) * (vec3<f32>(3f, 3f, 3f) - (_e4654 * 2f)));
                let _e4660 = bitcast<vec3<u32>>(vec3<i32>(_e4653));
                let _e4669 = ((((_e4660.x * 1597334677u) ^ (_e4660.y * 3812015801u)) ^ (_e4660.z * 2798796415u)) * 1597334677u);
                let _e4678 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(1f, 0f, 0f))));
                let _e4687 = ((((_e4678.x * 1597334677u) ^ (_e4678.y * 3812015801u)) ^ (_e4678.z * 2798796415u)) * 1597334677u);
                let _e4698 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(0f, 1f, 0f))));
                let _e4707 = ((((_e4698.x * 1597334677u) ^ (_e4698.y * 3812015801u)) ^ (_e4698.z * 2798796415u)) * 1597334677u);
                let _e4716 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(1f, 1f, 0f))));
                let _e4725 = ((((_e4716.x * 1597334677u) ^ (_e4716.y * 3812015801u)) ^ (_e4716.z * 2798796415u)) * 1597334677u);
                let _e4737 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(0f, 0f, 1f))));
                let _e4746 = ((((_e4737.x * 1597334677u) ^ (_e4737.y * 3812015801u)) ^ (_e4737.z * 2798796415u)) * 1597334677u);
                let _e4755 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(1f, 0f, 1f))));
                let _e4764 = ((((_e4755.x * 1597334677u) ^ (_e4755.y * 3812015801u)) ^ (_e4755.z * 2798796415u)) * 1597334677u);
                let _e4774 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(0f, 1f, 1f))));
                let _e4783 = ((((_e4774.x * 1597334677u) ^ (_e4774.y * 3812015801u)) ^ (_e4774.z * 2798796415u)) * 1597334677u);
                let _e4792 = bitcast<vec3<u32>>(vec3<i32>((_e4653 + vec3<f32>(1f, 1f, 1f))));
                let _e4801 = ((((_e4792.x * 1597334677u) ^ (_e4792.y * 3812015801u)) ^ (_e4792.z * 2798796415u)) * 1597334677u);
                let _e4813 = (_e4647 * 61f);
                let _e4818 = vec3<f32>(_e4813.x, _e4813.y, ((_e4640 * 4f) + 7f));
                let _e4819 = floor(_e4818);
                let _e4820 = (_e4818 - _e4819);
                let _e4824 = ((_e4820 * _e4820) * (vec3<f32>(3f, 3f, 3f) - (_e4820 * 2f)));
                let _e4826 = bitcast<vec3<u32>>(vec3<i32>(_e4819));
                let _e4835 = ((((_e4826.x * 1597334677u) ^ (_e4826.y * 3812015801u)) ^ (_e4826.z * 2798796415u)) * 1597334677u);
                let _e4844 = bitcast<vec3<u32>>(vec3<i32>((_e4819 + vec3<f32>(1f, 0f, 0f))));
                let _e4853 = ((((_e4844.x * 1597334677u) ^ (_e4844.y * 3812015801u)) ^ (_e4844.z * 2798796415u)) * 1597334677u);
                let _e4864 = bitcast<vec3<u32>>(vec3<i32>((_e4819 + vec3<f32>(0f, 1f, 0f))));
                let _e4873 = ((((_e4864.x * 1597334677u) ^ (_e4864.y * 3812015801u)) ^ (_e4864.z * 2798796415u)) * 1597334677u);
                let _e4882 = bitcast<vec3<u32>>(vec3<i32>((_e4819 + vec3<f32>(1f, 1f, 0f))));
                let _e4891 = ((((_e4882.x * 1597334677u) ^ (_e4882.y * 3812015801u)) ^ (_e4882.z * 2798796415u)) * 1597334677u);
                let _e4903 = bitcast<vec3<u32>>(vec3<i32>((_e4819 + vec3<f32>(0f, 0f, 1f))));
                let _e4912 = ((((_e4903.x * 1597334677u) ^ (_e4903.y * 3812015801u)) ^ (_e4903.z * 2798796415u)) * 1597334677u);
                let _e4921 = bitcast<vec3<u32>>(vec3<i32>((_e4819 + vec3<f32>(1f, 0f, 1f))));
                let _e4930 = ((((_e4921.x * 1597334677u) ^ (_e4921.y * 3812015801u)) ^ (_e4921.z * 2798796415u)) * 1597334677u);
                let _e4940 = bitcast<vec3<u32>>(vec3<i32>((_e4819 + vec3<f32>(0f, 1f, 1f))));
                let _e4949 = ((((_e4940.x * 1597334677u) ^ (_e4940.y * 3812015801u)) ^ (_e4940.z * 2798796415u)) * 1597334677u);
                let _e4958 = bitcast<vec3<u32>>(vec3<i32>((_e4819 + vec3<f32>(1f, 1f, 1f))));
                let _e4967 = ((((_e4958.x * 1597334677u) ^ (_e4958.y * 3812015801u)) ^ (_e4958.z * 2798796415u)) * 1597334677u);
                let _e4980 = (_e4647 * 9f);
                let _e4985 = vec3<f32>(_e4980.x, _e4980.y, ((_e4640 * 7f) + 3f));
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
                let _e5164 = global_24.member_6[0u];
                let _e5176 = global_24.member_5;
                let _e5184 = (_e4501 / vec2(max(_e4502, 0.0001f)));
                let _e5185 = (_e5184 * 6f);
                let _e5190 = vec3<f32>(_e5185.x, _e5185.y, ((_e4502 * 2.2f) + 1.7f));
                let _e5191 = floor(_e5190);
                let _e5192 = (_e5190 - _e5191);
                let _e5196 = ((_e5192 * _e5192) * (vec3<f32>(3f, 3f, 3f) - (_e5192 * 2f)));
                let _e5198 = bitcast<vec3<u32>>(vec3<i32>(_e5191));
                let _e5207 = ((((_e5198.x * 1597334677u) ^ (_e5198.y * 3812015801u)) ^ (_e5198.z * 2798796415u)) * 1597334677u);
                let _e5216 = bitcast<vec3<u32>>(vec3<i32>((_e5191 + vec3<f32>(1f, 0f, 0f))));
                let _e5225 = ((((_e5216.x * 1597334677u) ^ (_e5216.y * 3812015801u)) ^ (_e5216.z * 2798796415u)) * 1597334677u);
                let _e5236 = bitcast<vec3<u32>>(vec3<i32>((_e5191 + vec3<f32>(0f, 1f, 0f))));
                let _e5245 = ((((_e5236.x * 1597334677u) ^ (_e5236.y * 3812015801u)) ^ (_e5236.z * 2798796415u)) * 1597334677u);
                let _e5254 = bitcast<vec3<u32>>(vec3<i32>((_e5191 + vec3<f32>(1f, 1f, 0f))));
                let _e5263 = ((((_e5254.x * 1597334677u) ^ (_e5254.y * 3812015801u)) ^ (_e5254.z * 2798796415u)) * 1597334677u);
                let _e5275 = bitcast<vec3<u32>>(vec3<i32>((_e5191 + vec3<f32>(0f, 0f, 1f))));
                let _e5284 = ((((_e5275.x * 1597334677u) ^ (_e5275.y * 3812015801u)) ^ (_e5275.z * 2798796415u)) * 1597334677u);
                let _e5293 = bitcast<vec3<u32>>(vec3<i32>((_e5191 + vec3<f32>(1f, 0f, 1f))));
                let _e5302 = ((((_e5293.x * 1597334677u) ^ (_e5293.y * 3812015801u)) ^ (_e5293.z * 2798796415u)) * 1597334677u);
                let _e5312 = bitcast<vec3<u32>>(vec3<i32>((_e5191 + vec3<f32>(0f, 1f, 1f))));
                let _e5321 = ((((_e5312.x * 1597334677u) ^ (_e5312.y * 3812015801u)) ^ (_e5312.z * 2798796415u)) * 1597334677u);
                let _e5330 = bitcast<vec3<u32>>(vec3<i32>((_e5191 + vec3<f32>(1f, 1f, 1f))));
                let _e5339 = ((((_e5330.x * 1597334677u) ^ (_e5330.y * 3812015801u)) ^ (_e5330.z * 2798796415u)) * 1597334677u);
                let _e5350 = (_e5184 * 15f);
                let _e5355 = vec3<f32>(_e5350.x, _e5350.y, ((_e4502 * 5f) + 9.3f));
                let _e5356 = floor(_e5355);
                let _e5357 = (_e5355 - _e5356);
                let _e5361 = ((_e5357 * _e5357) * (vec3<f32>(3f, 3f, 3f) - (_e5357 * 2f)));
                let _e5363 = bitcast<vec3<u32>>(vec3<i32>(_e5356));
                let _e5372 = ((((_e5363.x * 1597334677u) ^ (_e5363.y * 3812015801u)) ^ (_e5363.z * 2798796415u)) * 1597334677u);
                let _e5381 = bitcast<vec3<u32>>(vec3<i32>((_e5356 + vec3<f32>(1f, 0f, 0f))));
                let _e5390 = ((((_e5381.x * 1597334677u) ^ (_e5381.y * 3812015801u)) ^ (_e5381.z * 2798796415u)) * 1597334677u);
                let _e5401 = bitcast<vec3<u32>>(vec3<i32>((_e5356 + vec3<f32>(0f, 1f, 0f))));
                let _e5410 = ((((_e5401.x * 1597334677u) ^ (_e5401.y * 3812015801u)) ^ (_e5401.z * 2798796415u)) * 1597334677u);
                let _e5419 = bitcast<vec3<u32>>(vec3<i32>((_e5356 + vec3<f32>(1f, 1f, 0f))));
                let _e5428 = ((((_e5419.x * 1597334677u) ^ (_e5419.y * 3812015801u)) ^ (_e5419.z * 2798796415u)) * 1597334677u);
                let _e5440 = bitcast<vec3<u32>>(vec3<i32>((_e5356 + vec3<f32>(0f, 0f, 1f))));
                let _e5449 = ((((_e5440.x * 1597334677u) ^ (_e5440.y * 3812015801u)) ^ (_e5440.z * 2798796415u)) * 1597334677u);
                let _e5458 = bitcast<vec3<u32>>(vec3<i32>((_e5356 + vec3<f32>(1f, 0f, 1f))));
                let _e5467 = ((((_e5458.x * 1597334677u) ^ (_e5458.y * 3812015801u)) ^ (_e5458.z * 2798796415u)) * 1597334677u);
                let _e5477 = bitcast<vec3<u32>>(vec3<i32>((_e5356 + vec3<f32>(0f, 1f, 1f))));
                let _e5486 = ((((_e5477.x * 1597334677u) ^ (_e5477.y * 3812015801u)) ^ (_e5477.z * 2798796415u)) * 1597334677u);
                let _e5495 = bitcast<vec3<u32>>(vec3<i32>((_e5356 + vec3<f32>(1f, 1f, 1f))));
                let _e5504 = ((((_e5495.x * 1597334677u) ^ (_e5495.y * 3812015801u)) ^ (_e5495.z * 2798796415u)) * 1597334677u);
                let _e5534 = global_24.member_6[1u];
                phi_42022_ = _e4636;
                phi_42020_ = (1f - _e4636);
                phi_42016_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e4639 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e4669 ^ (_e4669 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4687 ^ (_e4687 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4658.x), mix((f32(((_e4707 ^ (_e4707 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4725 ^ (_e4725 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4658.x), _e4658.y), mix(mix((f32(((_e4746 ^ (_e4746 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4764 ^ (_e4764 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4658.x), mix((f32(((_e4783 ^ (_e4783 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4801 ^ (_e4801 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4658.x), _e4658.y), _e4658.z) * 0.65f) + (mix(mix(mix((f32(((_e4835 ^ (_e4835 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4853 ^ (_e4853 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4824.x), mix((f32(((_e4873 ^ (_e4873 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4891 ^ (_e4891 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4824.x), _e4824.y), mix(mix((f32(((_e4912 ^ (_e4912 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4930 ^ (_e4930 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4824.x), mix((f32(((_e4949 ^ (_e4949 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4967 ^ (_e4967 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4824.x), _e4824.y), _e4824.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e5002 ^ (_e5002 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5020 ^ (_e5020 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4991.x), mix((f32(((_e5040 ^ (_e5040 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5058 ^ (_e5058 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4991.x), _e4991.y), mix(mix((f32(((_e5079 ^ (_e5079 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5097 ^ (_e5097 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4991.x), mix((f32(((_e5116 ^ (_e5116 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5134 ^ (_e5134 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4991.x), _e4991.y), _e4991.z)))), ((_e4639 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e4640 - (_e4508 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e5164 * 0.85f) * smoothstep(0.72f, 1f, _e4640)))), vec3(smoothstep((_e4508 - 0.025f), (_e4508 + 0.025f), _e4640))), (mix((_e5176.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4502)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5207 ^ (_e5207 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5225 ^ (_e5225 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5196.x), mix((f32(((_e5245 ^ (_e5245 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5263 ^ (_e5263 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5196.x), _e5196.y), mix(mix((f32(((_e5284 ^ (_e5284 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5302 ^ (_e5302 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5196.x), mix((f32(((_e5321 ^ (_e5321 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5339 ^ (_e5339 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5196.x), _e5196.y), _e5196.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5372 ^ (_e5372 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5390 ^ (_e5390 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5361.x), mix((f32(((_e5410 ^ (_e5410 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5428 ^ (_e5428 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5361.x), _e5361.y), mix(mix((f32(((_e5449 ^ (_e5449 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5467 ^ (_e5467 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5361.x), mix((f32(((_e5486 ^ (_e5486 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5504 ^ (_e5504 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5361.x), _e5361.y), _e5361.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4502))) * smoothstep((_e4505 + 0.08f), 0.95f, _e4502)) * _e5534) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e5164))), vec3(_e4636));
            } else {
                let _e5547 = global_24.member_5;
                let _e5555 = (_e4501 / vec2(max(_e4502, 0.0001f)));
                let _e5556 = (_e5555 * 6f);
                let _e5561 = vec3<f32>(_e5556.x, _e5556.y, ((_e4502 * 2.2f) + 1.7f));
                let _e5562 = floor(_e5561);
                let _e5563 = (_e5561 - _e5562);
                let _e5567 = ((_e5563 * _e5563) * (vec3<f32>(3f, 3f, 3f) - (_e5563 * 2f)));
                let _e5569 = bitcast<vec3<u32>>(vec3<i32>(_e5562));
                let _e5578 = ((((_e5569.x * 1597334677u) ^ (_e5569.y * 3812015801u)) ^ (_e5569.z * 2798796415u)) * 1597334677u);
                let _e5587 = bitcast<vec3<u32>>(vec3<i32>((_e5562 + vec3<f32>(1f, 0f, 0f))));
                let _e5596 = ((((_e5587.x * 1597334677u) ^ (_e5587.y * 3812015801u)) ^ (_e5587.z * 2798796415u)) * 1597334677u);
                let _e5607 = bitcast<vec3<u32>>(vec3<i32>((_e5562 + vec3<f32>(0f, 1f, 0f))));
                let _e5616 = ((((_e5607.x * 1597334677u) ^ (_e5607.y * 3812015801u)) ^ (_e5607.z * 2798796415u)) * 1597334677u);
                let _e5625 = bitcast<vec3<u32>>(vec3<i32>((_e5562 + vec3<f32>(1f, 1f, 0f))));
                let _e5634 = ((((_e5625.x * 1597334677u) ^ (_e5625.y * 3812015801u)) ^ (_e5625.z * 2798796415u)) * 1597334677u);
                let _e5646 = bitcast<vec3<u32>>(vec3<i32>((_e5562 + vec3<f32>(0f, 0f, 1f))));
                let _e5655 = ((((_e5646.x * 1597334677u) ^ (_e5646.y * 3812015801u)) ^ (_e5646.z * 2798796415u)) * 1597334677u);
                let _e5664 = bitcast<vec3<u32>>(vec3<i32>((_e5562 + vec3<f32>(1f, 0f, 1f))));
                let _e5673 = ((((_e5664.x * 1597334677u) ^ (_e5664.y * 3812015801u)) ^ (_e5664.z * 2798796415u)) * 1597334677u);
                let _e5683 = bitcast<vec3<u32>>(vec3<i32>((_e5562 + vec3<f32>(0f, 1f, 1f))));
                let _e5692 = ((((_e5683.x * 1597334677u) ^ (_e5683.y * 3812015801u)) ^ (_e5683.z * 2798796415u)) * 1597334677u);
                let _e5701 = bitcast<vec3<u32>>(vec3<i32>((_e5562 + vec3<f32>(1f, 1f, 1f))));
                let _e5710 = ((((_e5701.x * 1597334677u) ^ (_e5701.y * 3812015801u)) ^ (_e5701.z * 2798796415u)) * 1597334677u);
                let _e5721 = (_e5555 * 15f);
                let _e5726 = vec3<f32>(_e5721.x, _e5721.y, ((_e4502 * 5f) + 9.3f));
                let _e5727 = floor(_e5726);
                let _e5728 = (_e5726 - _e5727);
                let _e5732 = ((_e5728 * _e5728) * (vec3<f32>(3f, 3f, 3f) - (_e5728 * 2f)));
                let _e5734 = bitcast<vec3<u32>>(vec3<i32>(_e5727));
                let _e5743 = ((((_e5734.x * 1597334677u) ^ (_e5734.y * 3812015801u)) ^ (_e5734.z * 2798796415u)) * 1597334677u);
                let _e5752 = bitcast<vec3<u32>>(vec3<i32>((_e5727 + vec3<f32>(1f, 0f, 0f))));
                let _e5761 = ((((_e5752.x * 1597334677u) ^ (_e5752.y * 3812015801u)) ^ (_e5752.z * 2798796415u)) * 1597334677u);
                let _e5772 = bitcast<vec3<u32>>(vec3<i32>((_e5727 + vec3<f32>(0f, 1f, 0f))));
                let _e5781 = ((((_e5772.x * 1597334677u) ^ (_e5772.y * 3812015801u)) ^ (_e5772.z * 2798796415u)) * 1597334677u);
                let _e5790 = bitcast<vec3<u32>>(vec3<i32>((_e5727 + vec3<f32>(1f, 1f, 0f))));
                let _e5799 = ((((_e5790.x * 1597334677u) ^ (_e5790.y * 3812015801u)) ^ (_e5790.z * 2798796415u)) * 1597334677u);
                let _e5811 = bitcast<vec3<u32>>(vec3<i32>((_e5727 + vec3<f32>(0f, 0f, 1f))));
                let _e5820 = ((((_e5811.x * 1597334677u) ^ (_e5811.y * 3812015801u)) ^ (_e5811.z * 2798796415u)) * 1597334677u);
                let _e5829 = bitcast<vec3<u32>>(vec3<i32>((_e5727 + vec3<f32>(1f, 0f, 1f))));
                let _e5838 = ((((_e5829.x * 1597334677u) ^ (_e5829.y * 3812015801u)) ^ (_e5829.z * 2798796415u)) * 1597334677u);
                let _e5848 = bitcast<vec3<u32>>(vec3<i32>((_e5727 + vec3<f32>(0f, 1f, 1f))));
                let _e5857 = ((((_e5848.x * 1597334677u) ^ (_e5848.y * 3812015801u)) ^ (_e5848.z * 2798796415u)) * 1597334677u);
                let _e5866 = bitcast<vec3<u32>>(vec3<i32>((_e5727 + vec3<f32>(1f, 1f, 1f))));
                let _e5875 = ((((_e5866.x * 1597334677u) ^ (_e5866.y * 3812015801u)) ^ (_e5866.z * 2798796415u)) * 1597334677u);
                let _e5905 = global_24.member_6[1u];
                let _e5913 = global_24.member_6[0u];
                phi_42022_ = 1f;
                phi_42020_ = 0f;
                phi_42016_ = (mix((_e5547.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4502)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5578 ^ (_e5578 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5596 ^ (_e5596 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5567.x), mix((f32(((_e5616 ^ (_e5616 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5634 ^ (_e5634 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5567.x), _e5567.y), mix(mix((f32(((_e5655 ^ (_e5655 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5673 ^ (_e5673 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5567.x), mix((f32(((_e5692 ^ (_e5692 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5710 ^ (_e5710 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5567.x), _e5567.y), _e5567.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5743 ^ (_e5743 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5761 ^ (_e5761 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5732.x), mix((f32(((_e5781 ^ (_e5781 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5799 ^ (_e5799 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5732.x), _e5732.y), mix(mix((f32(((_e5820 ^ (_e5820 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5838 ^ (_e5838 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5732.x), mix((f32(((_e5857 ^ (_e5857 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5875 ^ (_e5875 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5732.x), _e5732.y), _e5732.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4502))) * smoothstep((_e4505 + 0.08f), 0.95f, _e4502)) * _e5905) * 1.4f), 0f, 0.8f))) * (1f - ((_e5913 * 0.35f) * (1f - smoothstep(_e4505, (_e4505 + 0.07f), _e4502)))));
            }
            let _e5922 = phi_42022_;
            let _e5924 = phi_42020_;
            let _e5926 = phi_42016_;
            let _e5943 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e4501.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e4501.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e4501.y))))), 0.2f, _e4509);
            let _e5944 = mix(1f, _e5943, 0.6f);
            let _e5945 = dot(_e1437, _e1426);
            let _e5962 = mix(_e1437, _e4594, vec3(_e5924));
            let _e5964 = reflect(-(_e1432), _e1437);
            let _e5967 = global.member_29[0u];
            let _e5968 = (_e5967 > 0.5f);
            if _e5968 {
                let _e5970 = global.member_29;
                let _e5977 = ((_e5970.z * _e5962.x) - (_e5970.w * _e5962.z));
                let _e5981 = ((_e5970.w * _e5962.x) + (_e5970.z * _e5962.z));
                let _e5985 = (1.092548f * _e5977);
                local_36 = array<f32, 9>(0.282095f, (0.488603f * _e5962.y), (0.488603f * _e5981), (0.488603f * _e5977), (_e5985 * _e5962.y), ((1.092548f * _e5962.y) * _e5981), (0.315392f * (((3f * _e5981) * _e5981) - 1f)), (_e5985 * _e5981), (0.546274f * ((_e5977 * _e5977) - (_e5962.y * _e5962.y))));
                phi_42025_ = vec3<f32>(0f, 0f, 0f);
                phi_42024_ = 0i;
                loop {
                    let _e6000 = phi_42025_;
                    let _e6002 = phi_42024_;
                    local_91 = _e6000;
                    if (_e6002 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6006 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e6002, 0i)), 0i);
                        let _e6009 = local_36[_e6002];
                        phi_42025_ = (_e6000 + (_e6006.xyz * _e6009));
                        phi_42024_ = (_e6002 + 1i);
                    }
                }
                let _e6014 = local_91;
                let _e6018 = global.member_29[1u];
                let _e6036 = vec2<f32>(((atan2(((_e5970.z * _e5964.x) - (_e5970.w * _e5964.z)), -(((_e5970.w * _e5964.x) + (_e5970.z * _e5964.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5964.y, -1f, 1f)) * 0.31830987f));
                let _e6038 = ((_e6036 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e6039 = floor(_e6038);
                let _e6040 = (_e6038 - _e6039);
                let _e6042 = i32(_e6039.x);
                let _e6044 = i32(_e6039.y);
                phi_42026_ = _e6042;
                if (_e6042 < 0i) {
                    phi_42026_ = (_e6042 + 512i);
                }
                let _e6048 = phi_42026_;
                phi_42027_ = _e6048;
                if (_e6048 >= 512i) {
                    phi_42027_ = (_e6048 - 512i);
                }
                let _e6052 = phi_42027_;
                let _e6053 = (_e6052 + 1i);
                let _e6055 = select(_e6053, 0i, (_e6053 == 512i));
                let _e6057 = min((_e6044 + 1i), 255i);
                let _e6058 = max(_e6044, 0i);
                let _e6060 = textureLoad(global_6, vec2<i32>(_e6052, _e6058), 0i);
                let _e6063 = textureLoad(global_6, vec2<i32>(_e6055, _e6058), 0i);
                let _e6066 = textureLoad(global_6, vec2<i32>(_e6052, _e6057), 0i);
                let _e6069 = textureLoad(global_6, vec2<i32>(_e6055, _e6057), 0i);
                let _e6072 = vec3(_e6040.x);
                let _e6079 = ((_e6036 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e6080 = floor(_e6079);
                let _e6081 = (_e6079 - _e6080);
                let _e6083 = i32(_e6080.x);
                let _e6085 = i32(_e6080.y);
                phi_42033_ = _e6083;
                if (_e6083 < 0i) {
                    phi_42033_ = (_e6083 + 256i);
                }
                let _e6089 = phi_42033_;
                phi_42034_ = _e6089;
                if (_e6089 >= 256i) {
                    phi_42034_ = (_e6089 - 256i);
                }
                let _e6093 = phi_42034_;
                let _e6094 = (_e6093 + 1i);
                let _e6096 = select(_e6094, 0i, (_e6094 == 256i));
                let _e6098 = min((_e6085 + 1i), 127i);
                let _e6099 = max(_e6085, 0i);
                let _e6102 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6093, _e6099)), 0i);
                let _e6106 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6096, _e6099)), 0i);
                let _e6110 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6093, _e6098)), 0i);
                let _e6114 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e6096, _e6098)), 0i);
                let _e6117 = vec3(_e6081.x);
                phi_42050_ = (mix(mix(mix(_e6060.xyz, _e6063.xyz, _e6072), mix(_e6066.xyz, _e6069.xyz, _e6072), vec3(_e6040.y)), mix(mix(_e6102.xyz, _e6106.xyz, _e6117), mix(_e6110.xyz, _e6114.xyz, _e6117), vec3(_e6081.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e6018);
                phi_42040_ = (max(_e6014, vec3<f32>(0f, 0f, 0f)) * _e6018);
            } else {
                let _e6126 = global.member_9;
                let _e6127 = _e6126.xyz;
                let _e6129 = global.member_8;
                let _e6130 = _e6129.xyz;
                let _e6138 = global.member_8[3u];
                let _e6139 = (mix(_e6127, _e6130, vec3(((_e5962.y * 0.5f) + 0.5f))) * _e6138);
                phi_42050_ = mix((mix(_e6127, _e6130, vec3(((_e5964.y * 0.5f) + 0.5f))) * _e6138), _e6139, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_42040_ = _e6139;
            }
            let _e6148 = phi_42050_;
            let _e6150 = phi_42040_;
            let _e6153 = global.member_34[1u];
            phi_42141_ = _e6150;
            if (_e6153 > 0.5f) {
                let _e6158 = global.member_34[0u];
                phi_42048_ = _e6150;
                phi_42047_ = 0i;
                loop {
                    let _e6161 = phi_42048_;
                    let _e6163 = phi_42047_;
                    local_150 = _e6161;
                    if (_e6163 < i32(_e6153)) {
                        let _e6166 = (8i * (i32(_e6158) + _e6163));
                        let _e6170 = global_5.member[(_e6166 + 3i)];
                        let _e6171 = bitcast<vec4<f32>>(_e6170);
                        let _e6174 = global_5.member[_e6166];
                        let _e6175 = bitcast<vec4<f32>>(_e6174);
                        let _e6179 = global_5.member[(_e6166 + 1i)];
                        let _e6180 = bitcast<vec4<f32>>(_e6179);
                        let _e6184 = global_5.member[(_e6166 + 2i)];
                        let _e6185 = bitcast<vec4<f32>>(_e6184);
                        let _e6186 = _e6175.xyz;
                        let _e6190 = _e6180.xyz;
                        let _e6194 = _e6185.xyz;
                        let _e6198 = vec3<f32>((dot(_e6186, _e1430) + _e6175.w), (dot(_e6190, _e1430) + _e6180.w), (dot(_e6194, _e1430) + _e6185.w));
                        let _e6199 = _e6171.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6203 = (_e6199 - abs(_e6198));
                                let _e6208 = min(_e6203.x, min(_e6203.y, _e6203.z));
                                if (_e6208 <= 0f) {
                                    phi_42332_ = 0f;
                                    break;
                                }
                                if (_e6171.w <= 0f) {
                                    phi_42332_ = 1f;
                                    break;
                                }
                                let _e6212 = min((_e6208 / _e6171.w), 1f);
                                phi_42332_ = ((_e6212 * _e6212) * (3f - (2f * _e6212)));
                                break;
                            }
                        }
                        let _e6218 = phi_42332_;
                        if (_e6218 <= 0f) {
                            phi_43606_ = _e6161;
                            continue;
                        }
                        let _e6223 = global_5.member[(_e6166 + 4i)];
                        let _e6225 = bitcast<vec4<f32>>(_e6223).xyz;
                        let _e6229 = global_5.member[(_e6166 + 5i)];
                        let _e6230 = bitcast<vec4<f32>>(_e6229);
                        let _e6235 = global_5.member[(_e6166 + 6i)][0u];
                        let _e6236 = bitcast<i32>(_e6235);
                        let _e6237 = dot(_e6186, _e5962);
                        let _e6238 = dot(_e6190, _e5962);
                        let _e6239 = dot(_e6194, _e5962);
                        let _e6240 = vec3<f32>(_e6237, _e6238, _e6239);
                        let _e6246 = ((_e1430 + (_e5962 * _e6230.x)) + (_e1432 * _e6230.y));
                        let _e6261 = clamp(((((vec3<f32>((dot(_e6186, _e6246) + _e6175.w), (dot(_e6190, _e6246) + _e6180.w), (dot(_e6194, _e6246) + _e6185.w)) + _e6199) / max((_e6199 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e6225) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e6225 - vec3<f32>(1f, 1f, 1f)));
                        let _e6262 = vec3<i32>(_e6225);
                        let _e6266 = min(vec3<i32>(_e6261), max((_e6262 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e6268 = (_e6261 - vec3<f32>(_e6266));
                        let _e6269 = (0.488603f * _e6238);
                        let _e6270 = (0.488603f * _e6239);
                        let _e6271 = (0.488603f * _e6237);
                        let _e6272 = (1.092548f * _e6237);
                        let _e6273 = (_e6272 * _e6238);
                        let _e6275 = ((1.092548f * _e6238) * _e6239);
                        let _e6279 = (0.315392f * (((3f * _e6239) * _e6239) - 1f));
                        let _e6280 = (_e6272 * _e6239);
                        let _e6284 = (0.546274f * ((_e6237 * _e6237) - (_e6238 * _e6238)));
                        let _e6285 = (_e6262 - vec3<i32>(1i, 1i, 1i));
                        let _e6286 = min(_e6266, _e6285);
                        let _e6297 = (_e6236 + ((_e6286.x + (_e6262.x * (_e6286.y + (_e6262.y * _e6286.z)))) * 4i));
                        let _e6298 = (vec3<f32>(1f, 1f, 1f) - _e6268);
                        let _e6305 = ((((((vec3<f32>(_e6286) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6225) * _e6199) * 2f) - _e6199) - _e6198);
                        let _e6311 = (dot((_e6305 * inverseSqrt(max(dot(_e6305, _e6305), 0.0000000001f))), _e6240) + 1f);
                        let _e6314 = (_e6298.x * _e6298.y);
                        let _e6321 = (_e6297 + 3i);
                        let _e6325 = global_5.member[_e6321][1u];
                        let _e6330 = (((_e6314 * _e6298.z) * ((0.25f * (_e6311 * _e6311)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6325).y > 0.5f)));
                        let _e6333 = global_5.member[_e6297];
                        let _e6337 = global_5.member[(_e6297 + 1i)];
                        let _e6341 = global_5.member[(_e6297 + 2i)];
                        let _e6344 = global_5.member[_e6321];
                        let _e6346 = unpack2x16float(_e6333.x);
                        let _e6348 = unpack2x16float(_e6333.y);
                        let _e6350 = unpack2x16float(_e6333.z);
                        let _e6352 = unpack2x16float(_e6333.w);
                        let _e6354 = unpack2x16float(_e6337.x);
                        let _e6356 = unpack2x16float(_e6337.y);
                        let _e6358 = unpack2x16float(_e6337.z);
                        let _e6360 = unpack2x16float(_e6337.w);
                        let _e6362 = unpack2x16float(_e6341.x);
                        let _e6364 = unpack2x16float(_e6341.y);
                        let _e6366 = unpack2x16float(_e6341.z);
                        let _e6368 = unpack2x16float(_e6341.w);
                        let _e6370 = unpack2x16float(_e6344.x);
                        let _e6426 = ((((((((((vec3<f32>(_e6346.x, _e6346.y, _e6348.x) * 0.282095f) + (vec3<f32>(_e6348.y, _e6350.x, _e6350.y) * _e6269)) + (vec3<f32>(_e6352.x, _e6352.y, _e6354.x) * _e6270)) + (vec3<f32>(_e6354.y, _e6356.x, _e6356.y) * _e6271)) + (vec3<f32>(_e6358.x, _e6358.y, _e6360.x) * _e6273)) + (vec3<f32>(_e6360.y, _e6362.x, _e6362.y) * _e6275)) + (vec3<f32>(_e6364.x, _e6364.y, _e6366.x) * _e6279)) + (vec3<f32>(_e6366.y, _e6368.x, _e6368.y) * _e6280)) + (vec3<f32>(_e6370.x, _e6370.y, unpack2x16float(_e6344.y).x) * _e6284)) * _e6330);
                        let _e6432 = min((_e6266 + vec3<i32>(1i, 0i, 0i)), _e6285);
                        let _e6441 = (_e6236 + ((_e6432.x + (_e6262.x * (_e6432.y + (_e6262.y * _e6432.z)))) * 4i));
                        let _e6448 = ((((((vec3<f32>(_e6432) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6225) * _e6199) * 2f) - _e6199) - _e6198);
                        let _e6454 = (dot((_e6448 * inverseSqrt(max(dot(_e6448, _e6448), 0.0000000001f))), _e6240) + 1f);
                        let _e6456 = (_e6268.x * _e6298.y);
                        let _e6462 = (_e6441 + 3i);
                        let _e6466 = global_5.member[_e6462][1u];
                        let _e6471 = (((_e6456 * _e6298.z) * ((0.25f * (_e6454 * _e6454)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6466).y > 0.5f)));
                        let _e6474 = global_5.member[_e6441];
                        let _e6478 = global_5.member[(_e6441 + 1i)];
                        let _e6482 = global_5.member[(_e6441 + 2i)];
                        let _e6485 = global_5.member[_e6462];
                        let _e6487 = unpack2x16float(_e6474.x);
                        let _e6489 = unpack2x16float(_e6474.y);
                        let _e6491 = unpack2x16float(_e6474.z);
                        let _e6493 = unpack2x16float(_e6474.w);
                        let _e6495 = unpack2x16float(_e6478.x);
                        let _e6497 = unpack2x16float(_e6478.y);
                        let _e6499 = unpack2x16float(_e6478.z);
                        let _e6501 = unpack2x16float(_e6478.w);
                        let _e6503 = unpack2x16float(_e6482.x);
                        let _e6505 = unpack2x16float(_e6482.y);
                        let _e6507 = unpack2x16float(_e6482.z);
                        let _e6509 = unpack2x16float(_e6482.w);
                        let _e6511 = unpack2x16float(_e6485.x);
                        let _e6567 = ((((((((((vec3<f32>(_e6487.x, _e6487.y, _e6489.x) * 0.282095f) + (vec3<f32>(_e6489.y, _e6491.x, _e6491.y) * _e6269)) + (vec3<f32>(_e6493.x, _e6493.y, _e6495.x) * _e6270)) + (vec3<f32>(_e6495.y, _e6497.x, _e6497.y) * _e6271)) + (vec3<f32>(_e6499.x, _e6499.y, _e6501.x) * _e6273)) + (vec3<f32>(_e6501.y, _e6503.x, _e6503.y) * _e6275)) + (vec3<f32>(_e6505.x, _e6505.y, _e6507.x) * _e6279)) + (vec3<f32>(_e6507.y, _e6509.x, _e6509.y) * _e6280)) + (vec3<f32>(_e6511.x, _e6511.y, unpack2x16float(_e6485.y).x) * _e6284)) * _e6471);
                        let _e6574 = min((_e6266 + vec3<i32>(0i, 1i, 0i)), _e6285);
                        let _e6583 = (_e6236 + ((_e6574.x + (_e6262.x * (_e6574.y + (_e6262.y * _e6574.z)))) * 4i));
                        let _e6590 = ((((((vec3<f32>(_e6574) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6225) * _e6199) * 2f) - _e6199) - _e6198);
                        let _e6596 = (dot((_e6590 * inverseSqrt(max(dot(_e6590, _e6590), 0.0000000001f))), _e6240) + 1f);
                        let _e6598 = (_e6298.x * _e6268.y);
                        let _e6604 = (_e6583 + 3i);
                        let _e6608 = global_5.member[_e6604][1u];
                        let _e6613 = (((_e6598 * _e6298.z) * ((0.25f * (_e6596 * _e6596)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6608).y > 0.5f)));
                        let _e6616 = global_5.member[_e6583];
                        let _e6620 = global_5.member[(_e6583 + 1i)];
                        let _e6624 = global_5.member[(_e6583 + 2i)];
                        let _e6627 = global_5.member[_e6604];
                        let _e6629 = unpack2x16float(_e6616.x);
                        let _e6631 = unpack2x16float(_e6616.y);
                        let _e6633 = unpack2x16float(_e6616.z);
                        let _e6635 = unpack2x16float(_e6616.w);
                        let _e6637 = unpack2x16float(_e6620.x);
                        let _e6639 = unpack2x16float(_e6620.y);
                        let _e6641 = unpack2x16float(_e6620.z);
                        let _e6643 = unpack2x16float(_e6620.w);
                        let _e6645 = unpack2x16float(_e6624.x);
                        let _e6647 = unpack2x16float(_e6624.y);
                        let _e6649 = unpack2x16float(_e6624.z);
                        let _e6651 = unpack2x16float(_e6624.w);
                        let _e6653 = unpack2x16float(_e6627.x);
                        let _e6709 = ((((((((((vec3<f32>(_e6629.x, _e6629.y, _e6631.x) * 0.282095f) + (vec3<f32>(_e6631.y, _e6633.x, _e6633.y) * _e6269)) + (vec3<f32>(_e6635.x, _e6635.y, _e6637.x) * _e6270)) + (vec3<f32>(_e6637.y, _e6639.x, _e6639.y) * _e6271)) + (vec3<f32>(_e6641.x, _e6641.y, _e6643.x) * _e6273)) + (vec3<f32>(_e6643.y, _e6645.x, _e6645.y) * _e6275)) + (vec3<f32>(_e6647.x, _e6647.y, _e6649.x) * _e6279)) + (vec3<f32>(_e6649.y, _e6651.x, _e6651.y) * _e6280)) + (vec3<f32>(_e6653.x, _e6653.y, unpack2x16float(_e6627.y).x) * _e6284)) * _e6613);
                        let _e6716 = min((_e6266 + vec3<i32>(1i, 1i, 0i)), _e6285);
                        let _e6725 = (_e6236 + ((_e6716.x + (_e6262.x * (_e6716.y + (_e6262.y * _e6716.z)))) * 4i));
                        let _e6732 = ((((((vec3<f32>(_e6716) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6225) * _e6199) * 2f) - _e6199) - _e6198);
                        let _e6738 = (dot((_e6732 * inverseSqrt(max(dot(_e6732, _e6732), 0.0000000001f))), _e6240) + 1f);
                        let _e6739 = (_e6268.x * _e6268.y);
                        let _e6745 = (_e6725 + 3i);
                        let _e6749 = global_5.member[_e6745][1u];
                        let _e6754 = (((_e6739 * _e6298.z) * ((0.25f * (_e6738 * _e6738)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6749).y > 0.5f)));
                        let _e6757 = global_5.member[_e6725];
                        let _e6761 = global_5.member[(_e6725 + 1i)];
                        let _e6765 = global_5.member[(_e6725 + 2i)];
                        let _e6768 = global_5.member[_e6745];
                        let _e6770 = unpack2x16float(_e6757.x);
                        let _e6772 = unpack2x16float(_e6757.y);
                        let _e6774 = unpack2x16float(_e6757.z);
                        let _e6776 = unpack2x16float(_e6757.w);
                        let _e6778 = unpack2x16float(_e6761.x);
                        let _e6780 = unpack2x16float(_e6761.y);
                        let _e6782 = unpack2x16float(_e6761.z);
                        let _e6784 = unpack2x16float(_e6761.w);
                        let _e6786 = unpack2x16float(_e6765.x);
                        let _e6788 = unpack2x16float(_e6765.y);
                        let _e6790 = unpack2x16float(_e6765.z);
                        let _e6792 = unpack2x16float(_e6765.w);
                        let _e6794 = unpack2x16float(_e6768.x);
                        let _e6850 = ((((((((((vec3<f32>(_e6770.x, _e6770.y, _e6772.x) * 0.282095f) + (vec3<f32>(_e6772.y, _e6774.x, _e6774.y) * _e6269)) + (vec3<f32>(_e6776.x, _e6776.y, _e6778.x) * _e6270)) + (vec3<f32>(_e6778.y, _e6780.x, _e6780.y) * _e6271)) + (vec3<f32>(_e6782.x, _e6782.y, _e6784.x) * _e6273)) + (vec3<f32>(_e6784.y, _e6786.x, _e6786.y) * _e6275)) + (vec3<f32>(_e6788.x, _e6788.y, _e6790.x) * _e6279)) + (vec3<f32>(_e6790.y, _e6792.x, _e6792.y) * _e6280)) + (vec3<f32>(_e6794.x, _e6794.y, unpack2x16float(_e6768.y).x) * _e6284)) * _e6754);
                        let _e6857 = min((_e6266 + vec3<i32>(0i, 0i, 1i)), _e6285);
                        let _e6866 = (_e6236 + ((_e6857.x + (_e6262.x * (_e6857.y + (_e6262.y * _e6857.z)))) * 4i));
                        let _e6873 = ((((((vec3<f32>(_e6857) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6225) * _e6199) * 2f) - _e6199) - _e6198);
                        let _e6879 = (dot((_e6873 * inverseSqrt(max(dot(_e6873, _e6873), 0.0000000001f))), _e6240) + 1f);
                        let _e6886 = (_e6866 + 3i);
                        let _e6890 = global_5.member[_e6886][1u];
                        let _e6895 = (((_e6314 * _e6268.z) * ((0.25f * (_e6879 * _e6879)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6890).y > 0.5f)));
                        let _e6898 = global_5.member[_e6866];
                        let _e6902 = global_5.member[(_e6866 + 1i)];
                        let _e6906 = global_5.member[(_e6866 + 2i)];
                        let _e6909 = global_5.member[_e6886];
                        let _e6911 = unpack2x16float(_e6898.x);
                        let _e6913 = unpack2x16float(_e6898.y);
                        let _e6915 = unpack2x16float(_e6898.z);
                        let _e6917 = unpack2x16float(_e6898.w);
                        let _e6919 = unpack2x16float(_e6902.x);
                        let _e6921 = unpack2x16float(_e6902.y);
                        let _e6923 = unpack2x16float(_e6902.z);
                        let _e6925 = unpack2x16float(_e6902.w);
                        let _e6927 = unpack2x16float(_e6906.x);
                        let _e6929 = unpack2x16float(_e6906.y);
                        let _e6931 = unpack2x16float(_e6906.z);
                        let _e6933 = unpack2x16float(_e6906.w);
                        let _e6935 = unpack2x16float(_e6909.x);
                        let _e6991 = ((((((((((vec3<f32>(_e6911.x, _e6911.y, _e6913.x) * 0.282095f) + (vec3<f32>(_e6913.y, _e6915.x, _e6915.y) * _e6269)) + (vec3<f32>(_e6917.x, _e6917.y, _e6919.x) * _e6270)) + (vec3<f32>(_e6919.y, _e6921.x, _e6921.y) * _e6271)) + (vec3<f32>(_e6923.x, _e6923.y, _e6925.x) * _e6273)) + (vec3<f32>(_e6925.y, _e6927.x, _e6927.y) * _e6275)) + (vec3<f32>(_e6929.x, _e6929.y, _e6931.x) * _e6279)) + (vec3<f32>(_e6931.y, _e6933.x, _e6933.y) * _e6280)) + (vec3<f32>(_e6935.x, _e6935.y, unpack2x16float(_e6909.y).x) * _e6284)) * _e6895);
                        let _e6998 = min((_e6266 + vec3<i32>(1i, 0i, 1i)), _e6285);
                        let _e7007 = (_e6236 + ((_e6998.x + (_e6262.x * (_e6998.y + (_e6262.y * _e6998.z)))) * 4i));
                        let _e7014 = ((((((vec3<f32>(_e6998) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6225) * _e6199) * 2f) - _e6199) - _e6198);
                        let _e7020 = (dot((_e7014 * inverseSqrt(max(dot(_e7014, _e7014), 0.0000000001f))), _e6240) + 1f);
                        let _e7026 = (_e7007 + 3i);
                        let _e7030 = global_5.member[_e7026][1u];
                        let _e7035 = (((_e6456 * _e6268.z) * ((0.25f * (_e7020 * _e7020)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7030).y > 0.5f)));
                        let _e7038 = global_5.member[_e7007];
                        let _e7042 = global_5.member[(_e7007 + 1i)];
                        let _e7046 = global_5.member[(_e7007 + 2i)];
                        let _e7049 = global_5.member[_e7026];
                        let _e7051 = unpack2x16float(_e7038.x);
                        let _e7053 = unpack2x16float(_e7038.y);
                        let _e7055 = unpack2x16float(_e7038.z);
                        let _e7057 = unpack2x16float(_e7038.w);
                        let _e7059 = unpack2x16float(_e7042.x);
                        let _e7061 = unpack2x16float(_e7042.y);
                        let _e7063 = unpack2x16float(_e7042.z);
                        let _e7065 = unpack2x16float(_e7042.w);
                        let _e7067 = unpack2x16float(_e7046.x);
                        let _e7069 = unpack2x16float(_e7046.y);
                        let _e7071 = unpack2x16float(_e7046.z);
                        let _e7073 = unpack2x16float(_e7046.w);
                        let _e7075 = unpack2x16float(_e7049.x);
                        let _e7131 = ((((((((((vec3<f32>(_e7051.x, _e7051.y, _e7053.x) * 0.282095f) + (vec3<f32>(_e7053.y, _e7055.x, _e7055.y) * _e6269)) + (vec3<f32>(_e7057.x, _e7057.y, _e7059.x) * _e6270)) + (vec3<f32>(_e7059.y, _e7061.x, _e7061.y) * _e6271)) + (vec3<f32>(_e7063.x, _e7063.y, _e7065.x) * _e6273)) + (vec3<f32>(_e7065.y, _e7067.x, _e7067.y) * _e6275)) + (vec3<f32>(_e7069.x, _e7069.y, _e7071.x) * _e6279)) + (vec3<f32>(_e7071.y, _e7073.x, _e7073.y) * _e6280)) + (vec3<f32>(_e7075.x, _e7075.y, unpack2x16float(_e7049.y).x) * _e6284)) * _e7035);
                        let _e7138 = min((_e6266 + vec3<i32>(0i, 1i, 1i)), _e6285);
                        let _e7147 = (_e6236 + ((_e7138.x + (_e6262.x * (_e7138.y + (_e6262.y * _e7138.z)))) * 4i));
                        let _e7154 = ((((((vec3<f32>(_e7138) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6225) * _e6199) * 2f) - _e6199) - _e6198);
                        let _e7160 = (dot((_e7154 * inverseSqrt(max(dot(_e7154, _e7154), 0.0000000001f))), _e6240) + 1f);
                        let _e7166 = (_e7147 + 3i);
                        let _e7170 = global_5.member[_e7166][1u];
                        let _e7175 = (((_e6598 * _e6268.z) * ((0.25f * (_e7160 * _e7160)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7170).y > 0.5f)));
                        let _e7178 = global_5.member[_e7147];
                        let _e7182 = global_5.member[(_e7147 + 1i)];
                        let _e7186 = global_5.member[(_e7147 + 2i)];
                        let _e7189 = global_5.member[_e7166];
                        let _e7191 = unpack2x16float(_e7178.x);
                        let _e7193 = unpack2x16float(_e7178.y);
                        let _e7195 = unpack2x16float(_e7178.z);
                        let _e7197 = unpack2x16float(_e7178.w);
                        let _e7199 = unpack2x16float(_e7182.x);
                        let _e7201 = unpack2x16float(_e7182.y);
                        let _e7203 = unpack2x16float(_e7182.z);
                        let _e7205 = unpack2x16float(_e7182.w);
                        let _e7207 = unpack2x16float(_e7186.x);
                        let _e7209 = unpack2x16float(_e7186.y);
                        let _e7211 = unpack2x16float(_e7186.z);
                        let _e7213 = unpack2x16float(_e7186.w);
                        let _e7215 = unpack2x16float(_e7189.x);
                        let _e7271 = ((((((((((vec3<f32>(_e7191.x, _e7191.y, _e7193.x) * 0.282095f) + (vec3<f32>(_e7193.y, _e7195.x, _e7195.y) * _e6269)) + (vec3<f32>(_e7197.x, _e7197.y, _e7199.x) * _e6270)) + (vec3<f32>(_e7199.y, _e7201.x, _e7201.y) * _e6271)) + (vec3<f32>(_e7203.x, _e7203.y, _e7205.x) * _e6273)) + (vec3<f32>(_e7205.y, _e7207.x, _e7207.y) * _e6275)) + (vec3<f32>(_e7209.x, _e7209.y, _e7211.x) * _e6279)) + (vec3<f32>(_e7211.y, _e7213.x, _e7213.y) * _e6280)) + (vec3<f32>(_e7215.x, _e7215.y, unpack2x16float(_e7189.y).x) * _e6284)) * _e7175);
                        let _e7278 = min((_e6266 + vec3<i32>(1i, 1i, 1i)), _e6285);
                        let _e7287 = (_e6236 + ((_e7278.x + (_e6262.x * (_e7278.y + (_e6262.y * _e7278.z)))) * 4i));
                        let _e7294 = ((((((vec3<f32>(_e7278) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6225) * _e6199) * 2f) - _e6199) - _e6198);
                        let _e7300 = (dot((_e7294 * inverseSqrt(max(dot(_e7294, _e7294), 0.0000000001f))), _e6240) + 1f);
                        let _e7306 = (_e7287 + 3i);
                        let _e7310 = global_5.member[_e7306][1u];
                        let _e7315 = (((_e6739 * _e6268.z) * ((0.25f * (_e7300 * _e7300)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7310).y > 0.5f)));
                        let _e7318 = global_5.member[_e7287];
                        let _e7322 = global_5.member[(_e7287 + 1i)];
                        let _e7326 = global_5.member[(_e7287 + 2i)];
                        let _e7329 = global_5.member[_e7306];
                        let _e7331 = unpack2x16float(_e7318.x);
                        let _e7333 = unpack2x16float(_e7318.y);
                        let _e7335 = unpack2x16float(_e7318.z);
                        let _e7337 = unpack2x16float(_e7318.w);
                        let _e7339 = unpack2x16float(_e7322.x);
                        let _e7341 = unpack2x16float(_e7322.y);
                        let _e7343 = unpack2x16float(_e7322.z);
                        let _e7345 = unpack2x16float(_e7322.w);
                        let _e7347 = unpack2x16float(_e7326.x);
                        let _e7349 = unpack2x16float(_e7326.y);
                        let _e7351 = unpack2x16float(_e7326.z);
                        let _e7353 = unpack2x16float(_e7326.w);
                        let _e7355 = unpack2x16float(_e7329.x);
                        let _e7411 = ((((((((((vec3<f32>(_e7331.x, _e7331.y, _e7333.x) * 0.282095f) + (vec3<f32>(_e7333.y, _e7335.x, _e7335.y) * _e6269)) + (vec3<f32>(_e7337.x, _e7337.y, _e7339.x) * _e6270)) + (vec3<f32>(_e7339.y, _e7341.x, _e7341.y) * _e6271)) + (vec3<f32>(_e7343.x, _e7343.y, _e7345.x) * _e6273)) + (vec3<f32>(_e7345.y, _e7347.x, _e7347.y) * _e6275)) + (vec3<f32>(_e7349.x, _e7349.y, _e7351.x) * _e6279)) + (vec3<f32>(_e7351.y, _e7353.x, _e7353.y) * _e6280)) + (vec3<f32>(_e7355.x, _e7355.y, unpack2x16float(_e7329.y).x) * _e6284)) * _e7315);
                        let _e7416 = (((((((vec4<f32>(_e6426.x, _e6426.y, _e6426.z, _e6330) + vec4<f32>(_e6567.x, _e6567.y, _e6567.z, _e6471)) + vec4<f32>(_e6709.x, _e6709.y, _e6709.z, _e6613)) + vec4<f32>(_e6850.x, _e6850.y, _e6850.z, _e6754)) + vec4<f32>(_e6991.x, _e6991.y, _e6991.z, _e6895)) + vec4<f32>(_e7131.x, _e7131.y, _e7131.z, _e7035)) + vec4<f32>(_e7271.x, _e7271.y, _e7271.z, _e7175)) + vec4<f32>(_e7411.x, _e7411.y, _e7411.z, _e7315));
                        phi_43607_ = _e6161;
                        if (_e7416.w > 0.00001f) {
                            phi_43607_ = mix(_e6161, ((max(_e7416.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7416.w)) * _e6230.z), vec3(_e6218));
                        }
                        let _e7428 = phi_43607_;
                        phi_43606_ = _e7428;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7430 = phi_43606_;
                        phi_42048_ = _e7430;
                        phi_42047_ = (_e6163 + 1i);
                    }
                }
                let _e15240 = local_150;
                phi_42141_ = _e15240;
            }
            let _e7433 = phi_42141_;
            let _e7436 = global.member_34[0u];
            phi_42162_ = _e6148;
            if (_e7436 > 0.5f) {
                phi_42119_ = vec3<f32>(0f, 0f, 0f);
                phi_42053_ = 0f;
                phi_42052_ = 0i;
                loop {
                    let _e7440 = phi_42119_;
                    let _e7442 = phi_42053_;
                    let _e7444 = phi_42052_;
                    local_92 = _e7442;
                    local_93 = _e7440;
                    if (_e7444 < i32(_e7436)) {
                        if (_e7442 > 0.999f) {
                            break;
                        }
                        let _e7447 = (_e7444 * 8i);
                        let _e7450 = global_5.member[_e7447];
                        let _e7451 = bitcast<vec4<f32>>(_e7450);
                        let _e7455 = global_5.member[(_e7447 + 1i)];
                        let _e7456 = bitcast<vec4<f32>>(_e7455);
                        let _e7460 = global_5.member[(_e7447 + 2i)];
                        let _e7461 = bitcast<vec4<f32>>(_e7460);
                        let _e7462 = _e7451.xyz;
                        let _e7466 = _e7456.xyz;
                        let _e7470 = _e7461.xyz;
                        let _e7474 = vec3<f32>((dot(_e7462, _e1430) + _e7451.w), (dot(_e7466, _e1430) + _e7456.w), (dot(_e7470, _e1430) + _e7461.w));
                        let _e7478 = global_5.member[(_e7447 + 3i)];
                        let _e7479 = bitcast<vec4<f32>>(_e7478);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7484 = (_e7479.xyz - abs(_e7474));
                                let _e7489 = min(_e7484.x, min(_e7484.y, _e7484.z));
                                if (_e7489 <= 0f) {
                                    phi_42054_ = 0f;
                                    break;
                                }
                                if (_e7479.w <= 0f) {
                                    phi_42054_ = 1f;
                                    break;
                                }
                                let _e7493 = min((_e7489 / _e7479.w), 1f);
                                phi_42054_ = ((_e7493 * _e7493) * (3f - (2f * _e7493)));
                                break;
                            }
                        }
                        let _e7499 = phi_42054_;
                        if (_e7499 <= 0f) {
                            phi_43612_ = _e7440;
                            phi_43611_ = _e7442;
                            continue;
                        }
                        let _e7504 = global_5.member[(_e7447 + 4i)];
                        let _e7505 = bitcast<vec4<f32>>(_e7504);
                        let _e7509 = global_5.member[(_e7447 + 5i)];
                        let _e7510 = bitcast<vec4<f32>>(_e7509);
                        let _e7514 = vec3<f32>(dot(_e7462, _e5964), dot(_e7466, _e5964), dot(_e7470, _e5964));
                        if (_e7505.w > 0.5f) {
                            let _e7517 = _e7505.xyz;
                            let _e7519 = -(_e7517);
                            let _e7520 = clamp(_e7474, _e7519, _e7517);
                            let _e7524 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7514));
                            let _e7528 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7519, _e7517, step(vec3<f32>(0f, 0f, 0f), _e7514)) - _e7520) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7514, _e7524)), _e7524);
                            let _e7537 = ((_e7520 + (_e7514 * max(min(_e7528.x, min(_e7528.y, _e7528.z)), 0f))) - _e7510.xyz);
                            if (dot(_e7537, _e7537) > 0.000000000001f) {
                                phi_42055_ = normalize(_e7537);
                            } else {
                                phi_42055_ = _e7514;
                            }
                            let _e7542 = phi_42055_;
                            phi_42056_ = _e7542;
                        } else {
                            phi_42056_ = _e7514;
                        }
                        let _e7544 = phi_42056_;
                        let _e7549 = global_5.member[(_e7447 + 6i)][0u];
                        let _e7550 = bitcast<i32>(_e7549);
                        let _e7561 = vec2<f32>(((atan2(_e7544.x, -(_e7544.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7544.y, -1f, 1f)) * 0.31830987f));
                        let _e7563 = ((_e7561 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7564 = floor(_e7563);
                        let _e7565 = (_e7563 - _e7564);
                        let _e7567 = i32(_e7564.x);
                        let _e7569 = i32(_e7564.y);
                        phi_42057_ = _e7567;
                        if (_e7567 < 0i) {
                            phi_42057_ = (_e7567 + 256i);
                        }
                        let _e7573 = phi_42057_;
                        phi_42058_ = _e7573;
                        if (_e7573 >= 256i) {
                            phi_42058_ = (_e7573 - 256i);
                        }
                        let _e7577 = phi_42058_;
                        let _e7578 = (_e7577 + 1i);
                        let _e7580 = select(_e7578, 0i, (_e7578 == 256i));
                        let _e7585 = (_e7550 + (max(_e7569, 0i) * 256i));
                        let _e7586 = (_e7585 + _e7577);
                        let _e7591 = global_5.member[(_e7586 >> bitcast<u32>(1i))];
                        if ((_e7586 & 1i) == 0i) {
                            phi_42064_ = _e7591.xy;
                        } else {
                            phi_42064_ = _e7591.zw;
                        }
                        let _e7597 = phi_42064_;
                        let _e7599 = unpack2x16float(_e7597.x);
                        let _e7606 = (_e7585 + _e7580);
                        let _e7611 = global_5.member[(_e7606 >> bitcast<u32>(1i))];
                        if ((_e7606 & 1i) == 0i) {
                            phi_42066_ = _e7611.xy;
                        } else {
                            phi_42066_ = _e7611.zw;
                        }
                        let _e7617 = phi_42066_;
                        let _e7619 = unpack2x16float(_e7617.x);
                        let _e7627 = (_e7550 + (min((_e7569 + 1i), 127i) * 256i));
                        let _e7628 = (_e7627 + _e7577);
                        let _e7633 = global_5.member[(_e7628 >> bitcast<u32>(1i))];
                        if ((_e7628 & 1i) == 0i) {
                            phi_42069_ = _e7633.xy;
                        } else {
                            phi_42069_ = _e7633.zw;
                        }
                        let _e7639 = phi_42069_;
                        let _e7641 = unpack2x16float(_e7639.x);
                        let _e7648 = (_e7627 + _e7580);
                        let _e7653 = global_5.member[(_e7648 >> bitcast<u32>(1i))];
                        if ((_e7648 & 1i) == 0i) {
                            phi_42070_ = _e7653.xy;
                        } else {
                            phi_42070_ = _e7653.zw;
                        }
                        let _e7659 = phi_42070_;
                        let _e7661 = unpack2x16float(_e7659.x);
                        let _e7669 = vec3(_e7565.x);
                        let _e7675 = (_e7550 + 32768i);
                        let _e7677 = ((_e7561 * vec2<f32>(128f, 64f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7678 = floor(_e7677);
                        let _e7679 = (_e7677 - _e7678);
                        let _e7681 = i32(_e7678.x);
                        let _e7683 = i32(_e7678.y);
                        phi_42071_ = _e7681;
                        if (_e7681 < 0i) {
                            phi_42071_ = (_e7681 + 128i);
                        }
                        let _e7687 = phi_42071_;
                        phi_42072_ = _e7687;
                        if (_e7687 >= 128i) {
                            phi_42072_ = (_e7687 - 128i);
                        }
                        let _e7691 = phi_42072_;
                        let _e7692 = (_e7691 + 1i);
                        let _e7694 = select(_e7692, 0i, (_e7692 == 128i));
                        let _e7699 = (_e7675 + (max(_e7683, 0i) * 128i));
                        let _e7700 = (_e7699 + _e7691);
                        let _e7705 = global_5.member[(_e7700 >> bitcast<u32>(1i))];
                        if ((_e7700 & 1i) == 0i) {
                            phi_42078_ = _e7705.xy;
                        } else {
                            phi_42078_ = _e7705.zw;
                        }
                        let _e7711 = phi_42078_;
                        let _e7713 = unpack2x16float(_e7711.x);
                        let _e7720 = (_e7699 + _e7694);
                        let _e7725 = global_5.member[(_e7720 >> bitcast<u32>(1i))];
                        if ((_e7720 & 1i) == 0i) {
                            phi_42080_ = _e7725.xy;
                        } else {
                            phi_42080_ = _e7725.zw;
                        }
                        let _e7731 = phi_42080_;
                        let _e7733 = unpack2x16float(_e7731.x);
                        let _e7741 = (_e7675 + (min((_e7683 + 1i), 63i) * 128i));
                        let _e7742 = (_e7741 + _e7691);
                        let _e7747 = global_5.member[(_e7742 >> bitcast<u32>(1i))];
                        if ((_e7742 & 1i) == 0i) {
                            phi_42083_ = _e7747.xy;
                        } else {
                            phi_42083_ = _e7747.zw;
                        }
                        let _e7753 = phi_42083_;
                        let _e7755 = unpack2x16float(_e7753.x);
                        let _e7762 = (_e7741 + _e7694);
                        let _e7767 = global_5.member[(_e7762 >> bitcast<u32>(1i))];
                        if ((_e7762 & 1i) == 0i) {
                            phi_42084_ = _e7767.xy;
                        } else {
                            phi_42084_ = _e7767.zw;
                        }
                        let _e7773 = phi_42084_;
                        let _e7775 = unpack2x16float(_e7773.x);
                        let _e7783 = vec3(_e7679.x);
                        let _e7793 = (_e7499 * (1f - _e7442));
                        phi_43612_ = (_e7440 + ((mix(mix(mix(vec3<f32>(_e7599.x, _e7599.y, unpack2x16float(_e7597.y).x), vec3<f32>(_e7619.x, _e7619.y, unpack2x16float(_e7617.y).x), _e7669), mix(vec3<f32>(_e7641.x, _e7641.y, unpack2x16float(_e7639.y).x), vec3<f32>(_e7661.x, _e7661.y, unpack2x16float(_e7659.y).x), _e7669), vec3(_e7565.y)), mix(mix(vec3<f32>(_e7713.x, _e7713.y, unpack2x16float(_e7711.y).x), vec3<f32>(_e7733.x, _e7733.y, unpack2x16float(_e7731.y).x), _e7783), mix(vec3<f32>(_e7755.x, _e7755.y, unpack2x16float(_e7753.y).x), vec3<f32>(_e7775.x, _e7775.y, unpack2x16float(_e7773.y).x), _e7783), vec3(_e7679.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e7510.w) * _e7793));
                        phi_43611_ = (_e7442 + _e7793);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7798 = phi_43612_;
                        let _e7800 = phi_43611_;
                        phi_42119_ = _e7798;
                        phi_42053_ = _e7800;
                        phi_42052_ = (_e7444 + 1i);
                    }
                }
                let _e7803 = local_92;
                let _e7807 = local_93;
                phi_42162_ = (_e7807 + (_e6148 * (1f - _e7803)));
            }
            let _e7810 = phi_42162_;
            let _e7813 = ((((vec3(((max(((dot(_e4594, _e1426) * 0.65f) + (_e5945 * 0.35f)), 0f) * _e5924) + (max(((_e5945 + 0.3f) * 0.7692308f), 0f) * _e5922))) * _e2224) * _e2215) * _e5944) + ((_e7433 * _e2311) * _e5943));
            let _e7815 = max(dot(_e1437, _e1432), 0.0001f);
            let _e7816 = clamp(_e5945, 0f, 1f);
            let _e7824 = clamp(dot(_e1437, _e1434), 0f, 1f);
            let _e7827 = (((_e7824 * _e7824) * -0.999976f) + 1f);
            let _e7833 = sqrt((((_e7815 * _e7815) * 0.999976f) + 0.00002401f));
            let _e7849 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1432, _e1434), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7827) * _e7827) * max(((_e7816 * _e7833) + (_e7815 * sqrt((((_e7816 * _e7816) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7816) * _e2224) * _e2215) * _e5944);
            let _e7852 = global.member_13[3u];
            phi_42234_ = _e7813;
            phi_42197_ = _e7849;
            if (_e7852 > 0.5f) {
                let _e7855 = global.member_11;
                let _e7860 = global.member_11[3u];
                let _e7862 = global_3;
                let _e7865 = global.member_12;
                let _e7870 = global.member_13;
                let _e7873 = clamp(floor((_e7862.xy * _e7865.xy)), vec2<f32>(0f, 0f), (_e7870.xy - vec2<f32>(1f, 1f)));
                let _e7878 = global.member_12[2u];
                let _e7882 = global.member_12[3u];
                let _e7887 = global.member_13[2u];
                let _e7892 = global.member_13[1u];
                let _e7898 = global.member_13[0u];
                let _e7902 = u32(((((clamp(floor(((log2(max((dot(_e7855.xyz, _e1430) + _e7860), 0.000001f)) * _e7878) + _e7882)), 0f, (_e7887 - 1f)) * _e7892) + _e7873.y) * _e7898) + _e7873.x));
                let _e7909 = global_22.member[(_e7902 >> bitcast<u32>(2i))][(_e7902 & 3u)];
                let _e7910 = (_e7909 & 65535u);
                phi_42235_ = _e7813;
                phi_42198_ = _e7849;
                phi_42194_ = _e7910;
                loop {
                    let _e7914 = phi_42235_;
                    let _e7916 = phi_42198_;
                    let _e7918 = phi_42194_;
                    local_151 = _e7914;
                    local_152 = _e7916;
                    if (_e7918 < (_e7910 + (_e7909 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7921 = (_e7918 / 3u);
                        let _e7928 = global_23.member[(_e7921 >> bitcast<u32>(2i))][(_e7921 & 3u)];
                        let _e7934 = ((_e7928 >> bitcast<u32>(((_e7918 - (_e7921 * 3u)) * 10u))) & 1023u);
                        let _e7937 = global_18.member[_e7934];
                        let _e7939 = (_e7937.xyz - _e1430);
                        let _e7940 = dot(_e7939, _e7939);
                        let _e7942 = (_e7940 * _e7937.w);
                        let _e7945 = clamp((1f - (_e7942 * _e7942)), 0f, 1f);
                        let _e7948 = (_e7939 * inverseSqrt(max(_e7940, 0.00000001f)));
                        let _e7951 = global_20.member[_e7934];
                        let _e7954 = global_21.member[_e7934];
                        let _e7962 = clamp(((dot(-(_e7948), _e7954.xyz) * _e7951.w) + _e7954.w), 0f, 1f);
                        let _e7970 = ((_e7951.xyz * ((((_e7945 * _e7945) * _e7962) * _e7962) / max(_e7940, 0.0001f))) * _e5944);
                        let _e7971 = dot(_e1437, _e7948);
                        let _e7987 = normalize((_e7948 + _e1432));
                        let _e7988 = clamp(_e7971, 0f, 1f);
                        let _e7996 = clamp(dot(_e1437, _e7987), 0f, 1f);
                        let _e7999 = (((_e7996 * _e7996) * -0.999976f) + 1f);
                        phi_42235_ = (_e7914 + (vec3(((max(((dot(_e4594, _e7948) * 0.65f) + (_e7971 * 0.35f)), 0f) * _e5924) + (max(((_e7971 + 0.3f) * 0.7692308f), 0f) * _e5922))) * _e7970));
                        phi_42198_ = (_e7916 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1432, _e7987), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7999) * _e7999) * max(((_e7988 * _e7833) + (_e7815 * sqrt((((_e7988 * _e7988) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7988) * _e7970));
                        phi_42194_ = (_e7918 + bitcast<u32>(1i));
                    }
                }
                let _e15269 = local_151;
                phi_42234_ = _e15269;
                let _e15272 = local_152;
                phi_42197_ = _e15272;
            }
            let _e8020 = phi_42234_;
            let _e8022 = phi_42197_;
            if _e5968 {
                let _e8027 = textureSample(global_8, global_9, (((vec2<f32>(_e7815, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_42195_ = _e8027.xy;
            } else {
                phi_42195_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e7815))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e8037 = phi_42195_;
            let _e8042 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e8037.x) + vec3(_e8037.y));
            let _e8046 = (_e8022 + ((_e8042 * _e7810) * mix(1f, _e5943, 0.7f)));
            phi_43005_ = _e8046;
            phi_42368_ = ((((_e5926 * _e2217) * _e8020) * (vec3<f32>(1f, 1f, 1f) - _e8042)) + _e8046);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8054 = global_24.member_3[1u];
                    let _e8057 = global_24.member_3[0u];
                    if ((_e8057 <= 0f) || (_e8054 <= 0f)) {
                        phi_41240_ = _e1422;
                        break;
                    }
                    let _e8061 = global_13;
                    let _e8062 = dpdx(_e8061);
                    let _e8063 = dpdy(_e8061);
                    let _e8067 = (max(length(_e8062), length(_e8063)) * _e8054);
                    let _e8069 = (1f - smoothstep(0.25f, 0.7f, _e8067));
                    if (_e8069 <= 0f) {
                        phi_41240_ = _e1422;
                        break;
                    }
                    let _e8071 = (_e8061 * _e8054);
                    let _e8072 = floor(_e8071);
                    let _e8073 = (_e8071 - _e8072);
                    let _e8077 = ((_e8073 * _e8073) * (vec3<f32>(3f, 3f, 3f) - (_e8073 * 2f)));
                    let _e8082 = bitcast<vec3<u32>>(vec3<i32>(_e8072));
                    let _e8091 = ((((_e8082.x * 1597334677u) ^ (_e8082.y * 3812015801u)) ^ (_e8082.z * 2798796415u)) * 1597334677u);
                    let _e8096 = f32(((_e8091 ^ (_e8091 >> bitcast<u32>(16i))) & 65535u));
                    let _e8097 = (_e8096 * 0.000015259022f);
                    let _e8100 = bitcast<vec3<u32>>(vec3<i32>((_e8072 + vec3<f32>(1f, 0f, 0f))));
                    let _e8109 = ((((_e8100.x * 1597334677u) ^ (_e8100.y * 3812015801u)) ^ (_e8100.z * 2798796415u)) * 1597334677u);
                    let _e8115 = (f32(((_e8109 ^ (_e8109 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8118 = bitcast<vec3<u32>>(vec3<i32>((_e8072 + vec3<f32>(0f, 1f, 0f))));
                    let _e8127 = ((((_e8118.x * 1597334677u) ^ (_e8118.y * 3812015801u)) ^ (_e8118.z * 2798796415u)) * 1597334677u);
                    let _e8133 = (f32(((_e8127 ^ (_e8127 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8136 = bitcast<vec3<u32>>(vec3<i32>((_e8072 + vec3<f32>(1f, 1f, 0f))));
                    let _e8145 = ((((_e8136.x * 1597334677u) ^ (_e8136.y * 3812015801u)) ^ (_e8136.z * 2798796415u)) * 1597334677u);
                    let _e8151 = (f32(((_e8145 ^ (_e8145 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8154 = bitcast<vec3<u32>>(vec3<i32>((_e8072 + vec3<f32>(0f, 0f, 1f))));
                    let _e8163 = ((((_e8154.x * 1597334677u) ^ (_e8154.y * 3812015801u)) ^ (_e8154.z * 2798796415u)) * 1597334677u);
                    let _e8169 = (f32(((_e8163 ^ (_e8163 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8172 = bitcast<vec3<u32>>(vec3<i32>((_e8072 + vec3<f32>(1f, 0f, 1f))));
                    let _e8181 = ((((_e8172.x * 1597334677u) ^ (_e8172.y * 3812015801u)) ^ (_e8172.z * 2798796415u)) * 1597334677u);
                    let _e8187 = (f32(((_e8181 ^ (_e8181 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8190 = bitcast<vec3<u32>>(vec3<i32>((_e8072 + vec3<f32>(0f, 1f, 1f))));
                    let _e8199 = ((((_e8190.x * 1597334677u) ^ (_e8190.y * 3812015801u)) ^ (_e8190.z * 2798796415u)) * 1597334677u);
                    let _e8205 = (f32(((_e8199 ^ (_e8199 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8208 = bitcast<vec3<u32>>(vec3<i32>((_e8072 + vec3<f32>(1f, 1f, 1f))));
                    let _e8217 = ((((_e8208.x * 1597334677u) ^ (_e8208.y * 3812015801u)) ^ (_e8208.z * 2798796415u)) * 1597334677u);
                    let _e8224 = (_e8115 - _e8097);
                    let _e8225 = (_e8133 - _e8097);
                    let _e8226 = (_e8169 - _e8097);
                    let _e8227 = (_e8097 - _e8115);
                    let _e8229 = ((_e8227 - _e8133) + _e8151);
                    let _e8232 = (((_e8097 - _e8133) - _e8169) + _e8205);
                    let _e8234 = ((_e8227 - _e8169) + _e8187);
                    let _e8242 = ((((((((_e8096 * -0.000015259022f) + _e8115) + _e8133) - _e8151) + _e8169) - _e8187) - _e8205) + (f32(((_e8217 ^ (_e8217 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8252 = (_e8229 * _e8077.x);
                    let _e8255 = (_e8232 * _e8077.y);
                    let _e8258 = (_e8234 * _e8077.z);
                    let _e8262 = ((_e8242 * _e8077.x) * _e8077.y);
                    let _e8264 = (((((((_e8097 + (_e8224 * _e8077.x)) + (_e8225 * _e8077.y)) + (_e8226 * _e8077.z)) + (_e8252 * _e8077.y)) + (_e8255 * _e8077.z)) + (_e8258 * _e8077.x)) + (_e8262 * _e8077.z));
                    let _e8282 = (((_e8073 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8073)) * vec3<f32>((((_e8224 + (_e8229 * _e8077.y)) + _e8258) + ((_e8242 * _e8077.y) * _e8077.z)), (((_e8225 + (_e8232 * _e8077.z)) + _e8252) + ((_e8242 * _e8077.z) * _e8077.x)), (((_e8226 + (_e8234 * _e8077.x)) + _e8255) + _e8262)));
                    let _e8287 = (1f - _e8264);
                    let _e8294 = ((_e8071 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e8295 = floor(_e8294);
                    let _e8296 = (_e8294 - _e8295);
                    let _e8300 = ((_e8296 * _e8296) * (vec3<f32>(3f, 3f, 3f) - (_e8296 * 2f)));
                    let _e8305 = bitcast<vec3<u32>>(vec3<i32>(_e8295));
                    let _e8314 = ((((_e8305.x * 1597334677u) ^ (_e8305.y * 3812015801u)) ^ (_e8305.z * 2798796415u)) * 1597334677u);
                    let _e8319 = f32(((_e8314 ^ (_e8314 >> bitcast<u32>(16i))) & 65535u));
                    let _e8320 = (_e8319 * 0.000015259022f);
                    let _e8323 = bitcast<vec3<u32>>(vec3<i32>((_e8295 + vec3<f32>(1f, 0f, 0f))));
                    let _e8332 = ((((_e8323.x * 1597334677u) ^ (_e8323.y * 3812015801u)) ^ (_e8323.z * 2798796415u)) * 1597334677u);
                    let _e8338 = (f32(((_e8332 ^ (_e8332 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8341 = bitcast<vec3<u32>>(vec3<i32>((_e8295 + vec3<f32>(0f, 1f, 0f))));
                    let _e8350 = ((((_e8341.x * 1597334677u) ^ (_e8341.y * 3812015801u)) ^ (_e8341.z * 2798796415u)) * 1597334677u);
                    let _e8356 = (f32(((_e8350 ^ (_e8350 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8359 = bitcast<vec3<u32>>(vec3<i32>((_e8295 + vec3<f32>(1f, 1f, 0f))));
                    let _e8368 = ((((_e8359.x * 1597334677u) ^ (_e8359.y * 3812015801u)) ^ (_e8359.z * 2798796415u)) * 1597334677u);
                    let _e8374 = (f32(((_e8368 ^ (_e8368 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8377 = bitcast<vec3<u32>>(vec3<i32>((_e8295 + vec3<f32>(0f, 0f, 1f))));
                    let _e8386 = ((((_e8377.x * 1597334677u) ^ (_e8377.y * 3812015801u)) ^ (_e8377.z * 2798796415u)) * 1597334677u);
                    let _e8392 = (f32(((_e8386 ^ (_e8386 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8395 = bitcast<vec3<u32>>(vec3<i32>((_e8295 + vec3<f32>(1f, 0f, 1f))));
                    let _e8404 = ((((_e8395.x * 1597334677u) ^ (_e8395.y * 3812015801u)) ^ (_e8395.z * 2798796415u)) * 1597334677u);
                    let _e8410 = (f32(((_e8404 ^ (_e8404 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8413 = bitcast<vec3<u32>>(vec3<i32>((_e8295 + vec3<f32>(0f, 1f, 1f))));
                    let _e8422 = ((((_e8413.x * 1597334677u) ^ (_e8413.y * 3812015801u)) ^ (_e8413.z * 2798796415u)) * 1597334677u);
                    let _e8428 = (f32(((_e8422 ^ (_e8422 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8431 = bitcast<vec3<u32>>(vec3<i32>((_e8295 + vec3<f32>(1f, 1f, 1f))));
                    let _e8440 = ((((_e8431.x * 1597334677u) ^ (_e8431.y * 3812015801u)) ^ (_e8431.z * 2798796415u)) * 1597334677u);
                    let _e8450 = (_e8320 - _e8338);
                    let _e8452 = ((_e8450 - _e8356) + _e8374);
                    let _e8455 = (((_e8320 - _e8356) - _e8392) + _e8428);
                    let _e8457 = ((_e8450 - _e8392) + _e8410);
                    let _e8465 = ((((((((_e8319 * -0.000015259022f) + _e8338) + _e8356) - _e8374) + _e8392) - _e8410) - _e8428) + (f32(((_e8440 ^ (_e8440 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8491 = (((_e8296 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8296)) * vec3<f32>(((((_e8338 - _e8320) + (_e8452 * _e8300.y)) + (_e8457 * _e8300.z)) + ((_e8465 * _e8300.y) * _e8300.z)), ((((_e8356 - _e8320) + (_e8455 * _e8300.z)) + (_e8452 * _e8300.x)) + ((_e8465 * _e8300.z) * _e8300.x)), ((((_e8392 - _e8320) + (_e8457 * _e8300.x)) + (_e8455 * _e8300.y)) + ((_e8465 * _e8300.x) * _e8300.y))));
                    let _e8505 = (((vec4<f32>(_e8264, _e8282.x, _e8282.y, _e8282.z).yzw * (((4f * _e8287) * _e8287) * _e8287)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e8491.x, _e8491.y, _e8491.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e8067 * 2.9f))))) * ((0.25f * _e8057) * _e8069));
                    let _e8508 = dpdx(_e1430);
                    let _e8509 = dpdy(_e1430);
                    let _e8510 = cross(_e8509, _e1422);
                    let _e8512 = dot(_e8508, _e8510);
                    let _e8513 = abs(_e8512);
                    if (_e8513 < 0.00000000000000000001f) {
                        phi_41240_ = _e1422;
                        break;
                    }
                    phi_41240_ = normalize(((_e1422 * _e8513) - (((_e8510 * dot(_e8505, _e8062)) + (cross(_e1422, _e8508) * dot(_e8505, _e8063))) * sign(_e8512))));
                    break;
                }
            }
            let _e8524 = phi_41240_;
            let _e8526 = max(dot(_e8524, _e1432), 0.0001f);
            let _e8530 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2217, vec3(_e4493));
            let _e8533 = global_24.member[3u];
            let _e8535 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e8533), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e8536 = (_e8533 > 0f);
            phi_22971_ = _e8536;
            if _e8536 {
                let _e8539 = global_24.member_1[0u];
                phi_22971_ = (_e8539 > 0f);
            }
            let _e8542 = phi_22971_;
            let _e8545 = global_24.member_1[3u];
            let _e8547 = (_e8542 && (_e8545 <= 0.5f));
            if _e8542 {
                let _e8550 = global_24.member_1[1u];
                phi_41241_ = _e8550;
            } else {
                phi_41241_ = 0f;
            }
            let _e8552 = phi_41241_;
            let _e8553 = (_e8552 > 0f);
            phi_41242_ = 0f;
            if (_e8547 || _e8553) {
                let _e8555 = fwidth(_e1437);
                let _e8557 = fwidth(_e1430);
                phi_41242_ = clamp((length(_e8555) / max(length(_e8557), 0.0000001f)), 0f, 400f);
            }
            let _e8563 = phi_41242_;
            let _e8564 = max(_e8563, 2f);
            if _e8547 {
                let _e8566 = global_24.member;
                let _e8570 = global_24.member_1[0u];
                phi_41243_ = 0i;
                loop {
                    let _e8575 = phi_41243_;
                    if (_e8575 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8579 = (((_e8566.xyz * (_e8570 * 0.5f)) * _e8563) * select(1.72f, 0.52f, (_e8575 == 0i)));
                        let _e8580 = (_e8579 * 1.3556262f);
                        local_3[_e8575] = cos(_e8580);
                        local_2[_e8575] = sin(_e8580);
                        let _e8585 = (_e8579 * 2.85697f);
                        local_1[_e8575] = cos(_e8585);
                        local[_e8575] = sin(_e8585);
                        phi_41243_ = (_e8575 + 1i);
                    }
                }
            }
            if _e8547 {
                phi_41249_ = normalize(mix(_e8524, _e1437, vec3(_e8535.x)));
            } else {
                phi_41249_ = _e8524;
            }
            let _e8596 = phi_41249_;
            if _e8547 {
                phi_41251_ = normalize(mix(_e8524, _e1437, vec3((_e8535.y * 0.6f))));
            } else {
                phi_41251_ = _e8524;
            }
            let _e8603 = phi_41251_;
            if _e8547 {
                phi_41253_ = normalize(mix(_e8524, _e1437, vec3((_e8535.z * 0.4f))));
            } else {
                phi_41253_ = _e8524;
            }
            let _e8610 = phi_41253_;
            let _e8612 = dot(_e8603, _e1426);
            let _e8614 = vec3<f32>(dot(_e8596, _e1426), _e8612, dot(_e8610, _e1426));
            if _e8547 {
                let _e8615 = clamp(_e8614, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e8619 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e8615 * _e8615)), vec3<f32>(0f, 0f, 0f)));
                phi_41255_ = vec3<f32>(0f, 0f, 0f);
                phi_41254_ = 0i;
                loop {
                    let _e8621 = phi_41255_;
                    let _e8623 = phi_41254_;
                    local_94 = _e8621;
                    if (_e8623 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8628 = local_3[_e8623];
                        let _e8631 = local_2[_e8623];
                        let _e8635 = local_3[_e8623];
                        let _e8637 = local_2[_e8623];
                        let _e8645 = local_1[_e8623];
                        let _e8648 = local[_e8623];
                        let _e8652 = local_1[_e8623];
                        let _e8654 = local[_e8623];
                        phi_41255_ = (_e8621 + ((((max(_e8615, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e8615 * _e8628) - (_e8619 * _e8631)), vec3<f32>(0f, 0f, 0f)) + max(((_e8615 * _e8635) + (_e8619 * _e8637)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e8615 * _e8645) - (_e8619 * _e8648)), vec3<f32>(0f, 0f, 0f)) + max(((_e8615 * _e8652) + (_e8619 * _e8654)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e8623 == 0i))));
                        phi_41254_ = (_e8623 + 1i);
                    }
                }
                let _e8668 = local_94;
                phi_41256_ = mix(max(_e8614, vec3<f32>(0f, 0f, 0f)), _e8668, _e8535);
            } else {
                phi_41256_ = vec3(max(_e8612, 0f));
            }
            let _e8673 = phi_41256_;
            let _e8675 = ((_e8673 * _e2224) * _e2215);
            switch bitcast<i32>(0u) {
                default: {
                    let _e8678 = clamp(dot(_e8524, _e1426), 0f, 1f);
                    if (_e8678 <= 0f) {
                        phi_41263_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e8681 = clamp(dot(_e8524, _e1434), 0f, 1f);
                    let _e8691 = global_24.member_2[0u];
                    let _e8693 = clamp((_e4495 * _e8691), 0.045f, 1f);
                    let _e8694 = (_e8693 * _e8693);
                    let _e8695 = (_e8694 * _e8694);
                    let _e8696 = (_e8681 * _e8681);
                    let _e8699 = ((_e8696 * (_e8695 - 1f)) + 1f);
                    let _e8703 = (_e8526 * _e8526);
                    let _e8704 = (1f - _e8695);
                    let _e8709 = (_e8678 * _e8678);
                    let _e8717 = ((_e8695 / ((3.1415927f * _e8699) * _e8699)) * (0.5f / max(((_e8678 * sqrt(((_e8703 * _e8704) + _e8695))) + (_e8526 * sqrt(((_e8709 * _e8704) + _e8695)))), 0.00001f)));
                    let _e8720 = global_24.member_2[3u];
                    phi_41262_ = _e8717;
                    if (_e8720 > 0.5f) {
                        let _e8724 = global_24.member_2[1u];
                        let _e8726 = clamp((_e4495 * _e8724), 0.045f, 1f);
                        let _e8727 = (_e8726 * _e8726);
                        let _e8728 = (_e8727 * _e8727);
                        let _e8731 = ((_e8696 * (_e8728 - 1f)) + 1f);
                        let _e8735 = (1f - _e8728);
                        let _e8750 = global_24.member_2[2u];
                        phi_41262_ = mix(_e8717, ((_e8728 / ((3.1415927f * _e8731) * _e8731)) * (0.5f / max(((_e8678 * sqrt(((_e8703 * _e8735) + _e8728))) + (_e8526 * sqrt(((_e8709 * _e8735) + _e8728)))), 0.00001f))), _e8750);
                    }
                    let _e8753 = phi_41262_;
                    phi_41263_ = ((_e8530 + ((vec3<f32>(1f, 1f, 1f) - _e8530) * pow((1f - clamp(dot(_e1432, _e1434), 0f, 1f)), 5f))) * ((_e8753 * 3.1415927f) * _e8678));
                    break;
                }
            }
            let _e8758 = phi_41263_;
            let _e8760 = ((_e8758 * _e2224) * _e2215);
            phi_23100_ = _e8553;
            if _e8553 {
                phi_23100_ = (dot(_e1437, _e1426) < 0.1f);
            }
            let _e8764 = phi_23100_;
            phi_23106_ = _e8764;
            if _e8764 {
                phi_23106_ = (_e2223 > 0f);
            }
            let _e8767 = phi_23106_;
            phi_41563_ = _e8675;
            if _e8767 {
                if _e1440 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8771 = global.member_21[0u];
                            let _e8772 = i32(_e8771);
                            if ((_e1443 < 0.5f) || (_e8772 == 0i)) {
                                let _e8779 = global_24.member_1[1u];
                                let _e8782 = ((1200f / _e8564) / (0.6f + (6f * _e8779)));
                                let _e8784 = (-(_e8782) * _e8782);
                                phi_41343_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8784 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8784 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8784 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8784 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8784 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8784 * 0.13495277f))));
                                break;
                            }
                            let _e8809 = global.member_20;
                            let _e8814 = global.member_20[3u];
                            let _e8815 = (dot(_e8809.xyz, _e1430) + _e8814);
                            phi_41268_ = 0i;
                            loop {
                                let _e8817 = phi_41268_;
                                local_95 = _e8817;
                                local_96 = _e8817;
                                local_97 = _e8817;
                                local_98 = _e8817;
                                local_99 = _e8817;
                                local_105 = _e8817;
                                local_106 = _e8817;
                                let _e8819 = (_e8817 < (_e8772 - 1i));
                                phi_24791_ = _e8819;
                                if _e8819 {
                                    let _e8822 = global.member_16[_e8817];
                                    phi_24791_ = (_e8815 > _e8822);
                                }
                                let _e8825 = phi_24791_;
                                if _e8825 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_41268_ = (_e8817 + 1i);
                                }
                            }
                            let _e8829 = local_95;
                            let _e8831 = global.member_16[_e8829];
                            if (_e8815 > _e8831) {
                                let _e8836 = global_24.member_1[1u];
                                let _e8839 = ((1200f / _e8564) / (0.6f + (6f * _e8836)));
                                let _e8841 = (-(_e8839) * _e8839);
                                phi_41343_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8841 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8841 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8841 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8841 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8841 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8841 * 0.13495277f))));
                                break;
                            }
                            let _e8867 = local_96;
                            let _e8869 = global.member_18[_e8867];
                            let _e8873 = (_e1430 - (_e1437 * max((_e8869 * 2f), 0.004f)));
                            let _e8875 = (_e8873 + (_e1426 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e8879 = local_97;
                                    let _e8881 = global.member_14[_e8879];
                                    let _e8886 = (_e8881 * vec4<f32>(_e8875.x, _e8875.y, _e8875.z, 1f));
                                    let _e8888 = (_e8886.x < 0f);
                                    phi_24980_ = _e8888;
                                    local_104 = _e8881;
                                    local_107 = _e8881;
                                    local_108 = _e8881;
                                    local_109 = _e8881;
                                    if !(_e8888) {
                                        phi_24980_ = (_e8886.x > 1f);
                                    }
                                    let _e8892 = phi_24980_;
                                    phi_24987_ = _e8892;
                                    if !(_e8892) {
                                        phi_24987_ = (_e8886.y < 0f);
                                    }
                                    let _e8897 = phi_24987_;
                                    phi_24994_ = _e8897;
                                    if !(_e8897) {
                                        phi_24994_ = (_e8886.y > 1f);
                                    }
                                    let _e8902 = phi_24994_;
                                    if _e8902 {
                                        phi_41287_ = 1f;
                                        break;
                                    }
                                    let _e8904 = local_98;
                                    let _e8908 = local_99;
                                    let _e8914 = global.member_23;
                                    let _e8915 = _e8914.xy;
                                    let _e8916 = (vec2<f32>(f32((_e8904 & 1i)), f32((_e8908 >> bitcast<u32>(1i)))) * _e8915);
                                    let _e8918 = min(_e8886.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8922 = global.member_25[2u];
                                            local_100 = _e8922;
                                            if (_e8922 <= 0f) {
                                                let _e8926 = global.member_22[2u];
                                                phi_41270_ = _e8926;
                                                break;
                                            }
                                            let _e8929 = global.member_14[0i];
                                            let _e8949 = global.member_25[3u];
                                            phi_41270_ = max((_e8949 * (length(vec3<f32>(_e8881[0].x, _e8881[1].x, _e8881[2].x)) / length(vec3<f32>(_e8929[0].x, _e8929[1].x, _e8929[2].x)))), min(_e8949, 1f));
                                            break;
                                        }
                                    }
                                    let _e8954 = phi_41270_;
                                    let _e8957 = (_e8916 + (_e8886.xy * _e8915));
                                    let _e8959 = global.member_22;
                                    let _e8960 = _e8959.xy;
                                    let _e8961 = (_e8960 * 0.5f);
                                    let _e8962 = (_e8916 + _e8961);
                                    let _e8964 = ((_e8916 + _e8915) - _e8961);
                                    let _e8969 = vec4<f32>(_e8962.x, _e8962.y, _e8964.x, _e8964.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8972 = local_100;
                                            let _e8973 = i32(_e8972);
                                            if (_e8973 > 0i) {
                                                let _e8976 = global_3;
                                                let _e8980 = global.member_10[3u];
                                                let _e8988 = (fract((52.982918f * fract(dot((_e8976.xy + vec2((5.588238f * _e8980))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_41286_ = vec2<f32>(cos(_e8988), sin(_e8988));
                                                phi_41284_ = 0f;
                                                phi_41283_ = 0f;
                                                phi_41282_ = 0i;
                                                loop {
                                                    let _e8995 = phi_41286_;
                                                    let _e8997 = phi_41284_;
                                                    let _e8999 = phi_41283_;
                                                    let _e9001 = phi_41282_;
                                                    local_101 = _e8999;
                                                    local_102 = _e8997;
                                                    if (_e9001 < _e8973) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9005 = ((f32(_e9001) + 0.5f) * (1f / f32(_e8973)));
                                                        let _e9009 = (1f - (0.5f * _e9005));
                                                        let _e9014 = clamp((_e8957 + ((_e8995 * sqrt(_e9005)) * (_e8960 * _e8954))), _e8969.xy, _e8969.zw);
                                                        let _e9019 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9014.x, _e9014.y, _e8918).xy, _e8918);
                                                        phi_41286_ = vec2<f32>(((_e8995.x * -0.7373688f) - (_e8995.y * 0.6754903f)), ((_e8995.x * 0.6754903f) + (_e8995.y * -0.7373688f)));
                                                        phi_41284_ = (_e8997 + _e9009);
                                                        phi_41283_ = (_e8999 + (_e9009 * _e9019));
                                                        phi_41282_ = (_e9001 + 1i);
                                                    }
                                                }
                                                let _e9034 = local_101;
                                                let _e9036 = local_102;
                                                phi_41285_ = (_e9034 / _e9036);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9041 = global.member_22[2u];
                                                    let _e9042 = i32(_e9041);
                                                    if (_e9042 <= 0i) {
                                                        let _e9046 = clamp(_e8957, _e8969.xy, _e8969.zw);
                                                        let _e9051 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9046.x, _e9046.y, _e8918).xy, _e8918);
                                                        phi_41281_ = _e9051;
                                                        break;
                                                    }
                                                    let _e9053 = ((_e8957 / _e8960) + vec2<f32>(0.5f, 0.5f));
                                                    let _e9054 = floor(_e9053);
                                                    let _e9055 = (_e9053 - _e9054);
                                                    let _e9057 = (_e9042 == 1i);
                                                    if _e9057 {
                                                        let _e9058 = (_e9055 * 2f);
                                                        local_32[0i] = (vec2<f32>(3f, 3f) - _e9058);
                                                        local_32[1i] = (vec2<f32>(1f, 1f) + _e9058);
                                                        let _e9064 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(2f, 2f) - _e9055) / _e9064) - vec2<f32>(1f, 1f));
                                                        let _e9068 = local_32[1i];
                                                        local_33[1i] = ((_e9055 / _e9068) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e9072 = (_e9055 * 3f);
                                                        local_32[0i] = (vec2<f32>(4f, 4f) - _e9072);
                                                        local_32[1i] = vec2<f32>(7f, 7f);
                                                        local_32[2i] = (vec2<f32>(1f, 1f) + _e9072);
                                                        let _e9080 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(3f, 3f) - (_e9055 * 2f)) / _e9080) - vec2<f32>(2f, 2f));
                                                        let _e9085 = local_32[1i];
                                                        local_33[1i] = ((vec2<f32>(3f, 3f) + _e9055) / _e9085);
                                                        let _e9088 = local_32[2i];
                                                        local_33[2i] = ((_e9055 / _e9088) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e9093 = select(3i, 2i, _e9057);
                                                    phi_41274_ = 0f;
                                                    phi_41271_ = 0i;
                                                    loop {
                                                        let _e9095 = phi_41274_;
                                                        let _e9097 = phi_41271_;
                                                        local_103 = _e9095;
                                                        if (_e9097 < _e9093) {
                                                            phi_41280_ = _e9095;
                                                            phi_41277_ = 0i;
                                                            loop {
                                                                let _e9100 = phi_41280_;
                                                                let _e9102 = phi_41277_;
                                                                local_153 = _e9100;
                                                                if (_e9102 < _e9093) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9106 = local_33[_e9102][0u];
                                                                    let _e9109 = local_33[_e9097][1u];
                                                                    let _e9115 = clamp((_e8960 * ((_e9054 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9106, _e9109))), _e8969.xy, _e8969.zw);
                                                                    let _e9118 = local_32[_e9102][0u];
                                                                    let _e9121 = local_32[_e9097][1u];
                                                                    let _e9127 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9115.x, _e9115.y, _e8918).xy, _e8918);
                                                                    phi_41280_ = (_e9100 + ((_e9118 * _e9121) * _e9127));
                                                                    phi_41277_ = (_e9102 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15310 = local_153;
                                                            phi_41274_ = _e15310;
                                                            phi_41271_ = (_e9097 + 1i);
                                                        }
                                                    }
                                                    let _e9133 = local_103;
                                                    phi_41281_ = (_e9133 * select(0.0069444445f, 0.0625f, _e9057));
                                                    break;
                                                }
                                            }
                                            let _e9136 = phi_41281_;
                                            phi_41285_ = _e9136;
                                            break;
                                        }
                                    }
                                    let _e9138 = phi_41285_;
                                    phi_41287_ = _e9138;
                                    break;
                                }
                            }
                            let _e9140 = phi_41287_;
                            if (_e9140 <= 0f) {
                                phi_41343_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_41290_ = vec3<f32>(1f, 1f, 1f);
                            phi_41289_ = vec3<f32>(0f, 0f, 0f);
                            phi_41288_ = 0i;
                            loop {
                                let _e9143 = phi_41290_;
                                let _e9145 = phi_41289_;
                                let _e9147 = phi_41288_;
                                local_157 = _e9145;
                                if (_e9147 < 4i) {
                                    local_34 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9150 = local_34[_e9147];
                                    let _e9154 = global_24.member_1[1u];
                                    let _e9157 = ((_e9150 * 1000f) / (0.6f + (6f * _e9154)));
                                    let _e9159 = (-(_e9157) * _e9157);
                                    let _e9182 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9159 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9159 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9159 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9159 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9159 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9159 * 0.13495277f))));
                                    local_35 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9185 = local_35[_e9147];
                                    let _e9187 = (_e8873 + (_e1426 * _e9185));
                                    local_154 = _e9182;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9194 = local_104;
                                            let _e9195 = (_e9194 * vec4<f32>(_e9187.x, _e9187.y, _e9187.z, 1f));
                                            let _e9197 = (_e9195.x < 0f);
                                            phi_25509_ = _e9197;
                                            if !(_e9197) {
                                                phi_25509_ = (_e9195.x > 1f);
                                            }
                                            let _e9201 = phi_25509_;
                                            phi_25516_ = _e9201;
                                            if !(_e9201) {
                                                phi_25516_ = (_e9195.y < 0f);
                                            }
                                            let _e9206 = phi_25516_;
                                            phi_25523_ = _e9206;
                                            if !(_e9206) {
                                                phi_25523_ = (_e9195.y > 1f);
                                            }
                                            let _e9211 = phi_25523_;
                                            if _e9211 {
                                                phi_41320_ = 1f;
                                                break;
                                            }
                                            let _e9213 = local_105;
                                            let _e9217 = local_106;
                                            let _e9223 = global.member_23;
                                            let _e9224 = _e9223.xy;
                                            let _e9225 = (vec2<f32>(f32((_e9213 & 1i)), f32((_e9217 >> bitcast<u32>(1i)))) * _e9224);
                                            let _e9227 = min(_e9195.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9231 = global.member_25[2u];
                                                    local_110 = _e9231;
                                                    if (_e9231 <= 0f) {
                                                        let _e9235 = global.member_22[2u];
                                                        phi_41303_ = _e9235;
                                                        break;
                                                    }
                                                    let _e9238 = global.member_14[0i];
                                                    let _e9240 = local_107;
                                                    let _e9244 = local_108;
                                                    let _e9248 = local_109;
                                                    let _e9264 = global.member_25[3u];
                                                    phi_41303_ = max((_e9264 * (length(vec3<f32>(_e9240[0].x, _e9244[1].x, _e9248[2].x)) / length(vec3<f32>(_e9238[0].x, _e9238[1].x, _e9238[2].x)))), min(_e9264, 1f));
                                                    break;
                                                }
                                            }
                                            let _e9269 = phi_41303_;
                                            let _e9272 = (_e9225 + (_e9195.xy * _e9224));
                                            let _e9274 = global.member_22;
                                            let _e9275 = _e9274.xy;
                                            let _e9276 = (_e9275 * 0.5f);
                                            let _e9277 = (_e9225 + _e9276);
                                            let _e9279 = ((_e9225 + _e9224) - _e9276);
                                            let _e9284 = vec4<f32>(_e9277.x, _e9277.y, _e9279.x, _e9279.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9287 = local_110;
                                                    let _e9288 = i32(_e9287);
                                                    if (_e9288 > 0i) {
                                                        let _e9291 = global_3;
                                                        let _e9295 = global.member_10[3u];
                                                        let _e9303 = (fract((52.982918f * fract(dot((_e9291.xy + vec2((5.588238f * _e9295))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_41319_ = vec2<f32>(cos(_e9303), sin(_e9303));
                                                        phi_41317_ = 0f;
                                                        phi_41316_ = 0f;
                                                        phi_41315_ = 0i;
                                                        loop {
                                                            let _e9310 = phi_41319_;
                                                            let _e9312 = phi_41317_;
                                                            let _e9314 = phi_41316_;
                                                            let _e9316 = phi_41315_;
                                                            local_111 = _e9314;
                                                            local_112 = _e9312;
                                                            if (_e9316 < _e9288) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9320 = ((f32(_e9316) + 0.5f) * (1f / f32(_e9288)));
                                                                let _e9324 = (1f - (0.5f * _e9320));
                                                                let _e9329 = clamp((_e9272 + ((_e9310 * sqrt(_e9320)) * (_e9275 * _e9269))), _e9284.xy, _e9284.zw);
                                                                let _e9334 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9329.x, _e9329.y, _e9227).xy, _e9227);
                                                                phi_41319_ = vec2<f32>(((_e9310.x * -0.7373688f) - (_e9310.y * 0.6754903f)), ((_e9310.x * 0.6754903f) + (_e9310.y * -0.7373688f)));
                                                                phi_41317_ = (_e9312 + _e9324);
                                                                phi_41316_ = (_e9314 + (_e9324 * _e9334));
                                                                phi_41315_ = (_e9316 + 1i);
                                                            }
                                                        }
                                                        let _e9349 = local_111;
                                                        let _e9351 = local_112;
                                                        phi_41318_ = (_e9349 / _e9351);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e9356 = global.member_22[2u];
                                                            let _e9357 = i32(_e9356);
                                                            if (_e9357 <= 0i) {
                                                                let _e9361 = clamp(_e9272, _e9284.xy, _e9284.zw);
                                                                let _e9366 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9361.x, _e9361.y, _e9227).xy, _e9227);
                                                                phi_41314_ = _e9366;
                                                                break;
                                                            }
                                                            let _e9368 = ((_e9272 / _e9275) + vec2<f32>(0.5f, 0.5f));
                                                            let _e9369 = floor(_e9368);
                                                            let _e9370 = (_e9368 - _e9369);
                                                            let _e9372 = (_e9357 == 1i);
                                                            if _e9372 {
                                                                let _e9373 = (_e9370 * 2f);
                                                                local_30[0i] = (vec2<f32>(3f, 3f) - _e9373);
                                                                local_30[1i] = (vec2<f32>(1f, 1f) + _e9373);
                                                                let _e9379 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(2f, 2f) - _e9370) / _e9379) - vec2<f32>(1f, 1f));
                                                                let _e9383 = local_30[1i];
                                                                local_31[1i] = ((_e9370 / _e9383) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e9387 = (_e9370 * 3f);
                                                                local_30[0i] = (vec2<f32>(4f, 4f) - _e9387);
                                                                local_30[1i] = vec2<f32>(7f, 7f);
                                                                local_30[2i] = (vec2<f32>(1f, 1f) + _e9387);
                                                                let _e9395 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(3f, 3f) - (_e9370 * 2f)) / _e9395) - vec2<f32>(2f, 2f));
                                                                let _e9400 = local_30[1i];
                                                                local_31[1i] = ((vec2<f32>(3f, 3f) + _e9370) / _e9400);
                                                                let _e9403 = local_30[2i];
                                                                local_31[2i] = ((_e9370 / _e9403) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e9408 = select(3i, 2i, _e9372);
                                                            phi_41307_ = 0f;
                                                            phi_41304_ = 0i;
                                                            loop {
                                                                let _e9410 = phi_41307_;
                                                                let _e9412 = phi_41304_;
                                                                local_113 = _e9410;
                                                                if (_e9412 < _e9408) {
                                                                    phi_41313_ = _e9410;
                                                                    phi_41310_ = 0i;
                                                                    loop {
                                                                        let _e9415 = phi_41313_;
                                                                        let _e9417 = phi_41310_;
                                                                        local_156 = _e9415;
                                                                        if (_e9417 < _e9408) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9421 = local_31[_e9417][0u];
                                                                            let _e9424 = local_31[_e9412][1u];
                                                                            let _e9430 = clamp((_e9275 * ((_e9369 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9421, _e9424))), _e9284.xy, _e9284.zw);
                                                                            let _e9433 = local_30[_e9417][0u];
                                                                            let _e9436 = local_30[_e9412][1u];
                                                                            let _e9442 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9430.x, _e9430.y, _e9227).xy, _e9227);
                                                                            phi_41313_ = (_e9415 + ((_e9433 * _e9436) * _e9442));
                                                                            phi_41310_ = (_e9417 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e15344 = local_156;
                                                                    phi_41307_ = _e15344;
                                                                    phi_41304_ = (_e9412 + 1i);
                                                                }
                                                            }
                                                            let _e9448 = local_113;
                                                            phi_41314_ = (_e9448 * select(0.0069444445f, 0.0625f, _e9372));
                                                            break;
                                                        }
                                                    }
                                                    let _e9451 = phi_41314_;
                                                    phi_41318_ = _e9451;
                                                    break;
                                                }
                                            }
                                            let _e9453 = phi_41318_;
                                            phi_41320_ = _e9453;
                                            break;
                                        }
                                    }
                                    let _e9455 = phi_41320_;
                                    local_155 = (_e9145 + ((_e9143 - _e9182) * _e9455));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e15320 = local_154;
                                    phi_41290_ = _e15320;
                                    let _e15323 = local_155;
                                    phi_41289_ = _e15323;
                                    phi_41288_ = (_e9147 + 1i);
                                }
                            }
                            let _e15354 = local_157;
                            phi_41343_ = _e15354;
                            break;
                        }
                    }
                    let _e9460 = phi_41343_;
                    phi_41344_ = _e9460;
                } else {
                    let _e9464 = global_24.member_1[1u];
                    let _e9467 = ((1200f / _e8564) / (0.6f + (6f * _e9464)));
                    let _e9469 = (-(_e9467) * _e9467);
                    phi_41344_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9469 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9469 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9469 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9469 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9469 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9469 * 0.13495277f))));
                }
                let _e9494 = phi_41344_;
                let _e9495 = dot(_e1437, _e1426);
                phi_41563_ = (_e8675 + ((_e9494 * _e2224) * (((smoothstep(0.1f, -0.3f, _e9495) * clamp((0.3f - _e9495), 0f, 1f)) * _e8552) * 2f)));
            }
            let _e9506 = phi_41563_;
            let _e9509 = global.member_13[3u];
            phi_41597_ = _e8760;
            phi_41562_ = _e9506;
            if (_e9509 > 0.5f) {
                let _e9512 = global.member_11;
                let _e9517 = global.member_11[3u];
                let _e9519 = global_3;
                let _e9520 = _e9519.xy;
                let _e9522 = global.member_12;
                let _e9527 = global.member_13;
                let _e9530 = clamp(floor((_e9520 * _e9522.xy)), vec2<f32>(0f, 0f), (_e9527.xy - vec2<f32>(1f, 1f)));
                let _e9535 = global.member_12[2u];
                let _e9539 = global.member_12[3u];
                let _e9544 = global.member_13[2u];
                let _e9549 = global.member_13[1u];
                let _e9555 = global.member_13[0u];
                let _e9559 = u32(((((clamp(floor(((log2(max((dot(_e9512.xyz, _e1430) + _e9517), 0.000001f)) * _e9535) + _e9539)), 0f, (_e9544 - 1f)) * _e9549) + _e9530.y) * _e9555) + _e9530.x));
                let _e9566 = global_22.member[(_e9559 >> bitcast<u32>(2i))][(_e9559 & 3u)];
                let _e9567 = (_e9566 & 65535u);
                phi_41628_ = _e8760;
                phi_41564_ = _e9506;
                phi_41376_ = _e9567;
                loop {
                    let _e9571 = phi_41628_;
                    let _e9573 = phi_41564_;
                    let _e9575 = phi_41376_;
                    local_169 = _e9571;
                    local_170 = _e9573;
                    if (_e9575 < (_e9567 + (_e9566 >> bitcast<u32>(16i)))) {
                        let _e9578 = (_e9575 / 3u);
                        let _e9585 = global_23.member[(_e9578 >> bitcast<u32>(2i))][(_e9578 & 3u)];
                        let _e9591 = ((_e9585 >> bitcast<u32>(((_e9575 - (_e9578 * 3u)) * 10u))) & 1023u);
                        let _e9594 = global_18.member[_e9591];
                        let _e9596 = (_e9594.xyz - _e1430);
                        let _e9597 = dot(_e9596, _e9596);
                        let _e9599 = (_e9597 * _e9594.w);
                        let _e9602 = clamp((1f - (_e9599 * _e9599)), 0f, 1f);
                        let _e9605 = (_e9596 * inverseSqrt(max(_e9597, 0.00000001f)));
                        let _e9608 = global_20.member[_e9591];
                        let _e9611 = global_21.member[_e9591];
                        let _e9619 = clamp(((dot(-(_e9605), _e9611.xyz) * _e9608.w) + _e9611.w), 0f, 1f);
                        let _e9626 = (_e9608.xyz * ((((_e9602 * _e9602) * _e9619) * _e9619) / max(_e9597, 0.0001f)));
                        if _e1440 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e9630 = global.member_21[2u];
                                    let _e9631 = u32(_e9630);
                                    if (_e9591 < _e9631) {
                                        let _e9635 = global.member_26[_e9591];
                                        let _e9638 = global.member_15[_e9591];
                                        let _e9647 = (_e9635.z * max((_e9638 * vec4<f32>(_e1430.x, _e1430.y, _e1430.z, 1f)).w, 0f));
                                        let _e9650 = global.member_25[0u];
                                        let _e9656 = global.member_25[1u];
                                        let _e9659 = ((_e1430 + (_e1437 * (_e9647 * _e9650))) + (_e9605 * (_e9647 * _e9656)));
                                        let _e9664 = (_e9638 * vec4<f32>(_e9659.x, _e9659.y, _e9659.z, 1f));
                                        if (_e9664.w <= 0f) {
                                            phi_41691_ = 1f;
                                            break;
                                        }
                                        let _e9669 = (_e9664.xyz / vec3(_e9664.w));
                                        let _e9671 = (_e9669.x < 0f);
                                        phi_26268_ = _e9671;
                                        if !(_e9671) {
                                            phi_26268_ = (_e9669.x > 1f);
                                        }
                                        let _e9675 = phi_26268_;
                                        phi_26275_ = _e9675;
                                        if !(_e9675) {
                                            phi_26275_ = (_e9669.y < 0f);
                                        }
                                        let _e9680 = phi_26275_;
                                        phi_26282_ = _e9680;
                                        if !(_e9680) {
                                            phi_26282_ = (_e9669.y > 1f);
                                        }
                                        let _e9685 = phi_26282_;
                                        phi_26289_ = _e9685;
                                        if !(_e9685) {
                                            phi_26289_ = (_e9669.z > 1f);
                                        }
                                        let _e9690 = phi_26289_;
                                        if _e9690 {
                                            phi_41691_ = 1f;
                                            break;
                                        }
                                        let _e9693 = _e9635.xy;
                                        let _e9695 = global.member_23;
                                        let _e9696 = _e9695.zw;
                                        let _e9699 = global.member_25[3u];
                                        let _e9701 = (_e9693 + (_e9669.xy * _e9696));
                                        let _e9703 = global.member_22;
                                        let _e9704 = _e9703.xy;
                                        let _e9705 = (_e9704 * 0.5f);
                                        let _e9706 = (_e9693 + _e9705);
                                        let _e9708 = ((_e9693 + _e9696) - _e9705);
                                        let _e9713 = vec4<f32>(_e9706.x, _e9706.y, _e9708.x, _e9708.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e9717 = global.member_25[2u];
                                                let _e9718 = i32(_e9717);
                                                if (_e9718 > 0i) {
                                                    let _e9723 = global.member_10[3u];
                                                    let _e9731 = (fract((52.982918f * fract(dot((_e9520 + vec2((5.588238f * _e9723))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_41690_ = vec2<f32>(cos(_e9731), sin(_e9731));
                                                    phi_41688_ = 0f;
                                                    phi_41687_ = 0f;
                                                    phi_41686_ = 0i;
                                                    loop {
                                                        let _e9738 = phi_41690_;
                                                        let _e9740 = phi_41688_;
                                                        let _e9742 = phi_41687_;
                                                        let _e9744 = phi_41686_;
                                                        local_114 = _e9742;
                                                        local_115 = _e9740;
                                                        if (_e9744 < _e9718) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9748 = ((f32(_e9744) + 0.5f) * (1f / f32(_e9718)));
                                                            let _e9752 = (1f - (0.5f * _e9748));
                                                            let _e9757 = clamp((_e9701 + ((_e9738 * sqrt(_e9748)) * (_e9704 * _e9699))), _e9713.xy, _e9713.zw);
                                                            let _e9762 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9757.x, _e9757.y, _e9669.z).xy, _e9669.z);
                                                            phi_41690_ = vec2<f32>(((_e9738.x * -0.7373688f) - (_e9738.y * 0.6754903f)), ((_e9738.x * 0.6754903f) + (_e9738.y * -0.7373688f)));
                                                            phi_41688_ = (_e9740 + _e9752);
                                                            phi_41687_ = (_e9742 + (_e9752 * _e9762));
                                                            phi_41686_ = (_e9744 + 1i);
                                                        }
                                                    }
                                                    let _e9777 = local_114;
                                                    let _e9779 = local_115;
                                                    phi_41689_ = (_e9777 / _e9779);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e9784 = global.member_22[2u];
                                                        let _e9785 = i32(_e9784);
                                                        if (_e9785 <= 0i) {
                                                            let _e9789 = clamp(_e9701, _e9713.xy, _e9713.zw);
                                                            let _e9794 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9789.x, _e9789.y, _e9669.z).xy, _e9669.z);
                                                            phi_41685_ = _e9794;
                                                            break;
                                                        }
                                                        let _e9796 = ((_e9701 / _e9704) + vec2<f32>(0.5f, 0.5f));
                                                        let _e9797 = floor(_e9796);
                                                        let _e9798 = (_e9796 - _e9797);
                                                        let _e9800 = (_e9785 == 1i);
                                                        if _e9800 {
                                                            let _e9801 = (_e9798 * 2f);
                                                            local_26[0i] = (vec2<f32>(3f, 3f) - _e9801);
                                                            local_26[1i] = (vec2<f32>(1f, 1f) + _e9801);
                                                            let _e9807 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(2f, 2f) - _e9798) / _e9807) - vec2<f32>(1f, 1f));
                                                            let _e9811 = local_26[1i];
                                                            local_27[1i] = ((_e9798 / _e9811) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e9815 = (_e9798 * 3f);
                                                            local_26[0i] = (vec2<f32>(4f, 4f) - _e9815);
                                                            local_26[1i] = vec2<f32>(7f, 7f);
                                                            local_26[2i] = (vec2<f32>(1f, 1f) + _e9815);
                                                            let _e9823 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(3f, 3f) - (_e9798 * 2f)) / _e9823) - vec2<f32>(2f, 2f));
                                                            let _e9828 = local_26[1i];
                                                            local_27[1i] = ((vec2<f32>(3f, 3f) + _e9798) / _e9828);
                                                            let _e9831 = local_26[2i];
                                                            local_27[2i] = ((_e9798 / _e9831) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e9836 = select(3i, 2i, _e9800);
                                                        phi_41678_ = 0f;
                                                        phi_41675_ = 0i;
                                                        loop {
                                                            let _e9838 = phi_41678_;
                                                            let _e9840 = phi_41675_;
                                                            local_116 = _e9838;
                                                            if (_e9840 < _e9836) {
                                                                phi_41684_ = _e9838;
                                                                phi_41681_ = 0i;
                                                                loop {
                                                                    let _e9843 = phi_41684_;
                                                                    let _e9845 = phi_41681_;
                                                                    local_160 = _e9843;
                                                                    if (_e9845 < _e9836) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9849 = local_27[_e9845][0u];
                                                                        let _e9852 = local_27[_e9840][1u];
                                                                        let _e9858 = clamp((_e9704 * ((_e9797 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9849, _e9852))), _e9713.xy, _e9713.zw);
                                                                        let _e9861 = local_26[_e9845][0u];
                                                                        let _e9864 = local_26[_e9840][1u];
                                                                        let _e9870 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9858.x, _e9858.y, _e9669.z).xy, _e9669.z);
                                                                        phi_41684_ = (_e9843 + ((_e9861 * _e9864) * _e9870));
                                                                        phi_41681_ = (_e9845 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e15376 = local_160;
                                                                phi_41678_ = _e15376;
                                                                phi_41675_ = (_e9840 + 1i);
                                                            }
                                                        }
                                                        let _e9876 = local_116;
                                                        phi_41685_ = (_e9876 * select(0.0069444445f, 0.0625f, _e9800));
                                                        break;
                                                    }
                                                }
                                                let _e9879 = phi_41685_;
                                                phi_41689_ = _e9879;
                                                break;
                                            }
                                        }
                                        let _e9881 = phi_41689_;
                                        phi_41691_ = _e9881;
                                        break;
                                    }
                                    let _e9882 = (_e9591 - _e9631);
                                    let _e9885 = global.member_21[3u];
                                    if (_e9882 >= u32(_e9885)) {
                                        phi_41691_ = 1f;
                                        break;
                                    }
                                    let _e9890 = global.member_27[_e9882];
                                    let _e9893 = global.member_28[_e9882];
                                    let _e9895 = _e9890.xyz;
                                    let _e9898 = (_e9890.w * length((_e1430 - _e9895)));
                                    let _e9901 = global.member_25[0u];
                                    let _e9907 = global.member_25[1u];
                                    let _e9911 = (((_e1430 + (_e1437 * (_e9898 * _e9901))) + (_e9605 * (_e9898 * _e9907))) - _e9895);
                                    let _e9912 = abs(_e9911);
                                    let _e9915 = (_e9912.x >= _e9912.y);
                                    phi_26361_ = _e9915;
                                    if _e9915 {
                                        phi_26361_ = (_e9912.x >= _e9912.z);
                                    }
                                    let _e9919 = phi_26361_;
                                    if _e9919 {
                                        phi_41657_ = select(1i, 0i, (_e9911.x > 0f));
                                        phi_41655_ = _e9912.x;
                                    } else {
                                        let _e9924 = (_e9912.y >= _e9912.z);
                                        if _e9924 {
                                            phi_41658_ = select(3i, 2i, (_e9911.y > 0f));
                                        } else {
                                            phi_41658_ = select(5i, 4i, (_e9911.z > 0f));
                                        }
                                        let _e9932 = phi_41658_;
                                        phi_41657_ = _e9932;
                                        phi_41655_ = select(_e9912.z, _e9912.y, _e9924);
                                    }
                                    let _e9935 = phi_41657_;
                                    let _e9937 = phi_41655_;
                                    if (_e9937 <= 0f) {
                                        phi_41691_ = 1f;
                                        break;
                                    }
                                    local_28 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e9940 = local_28[_e9935];
                                    local_29 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e9943 = local_29[_e9935];
                                    let _e9948 = global.member_24[2u];
                                    let _e9951 = (vec2<f32>(dot(_e9911, _e9940), dot(_e9911, _e9943)) / vec2((_e9937 * _e9948)));
                                    let _e9955 = (_e9893.z + (_e9893.w / _e9937));
                                    if (_e9955 > 1f) {
                                        phi_41691_ = 1f;
                                        break;
                                    }
                                    let _e9970 = global.member_24;
                                    let _e9971 = _e9970.xy;
                                    let _e9973 = (_e9893.xy + (vec2<f32>(f32((_e9935 - (i32(floor((f32(_e9935) / f32(3i)))) * 3i))), f32((_e9935 / 3i))) * _e9971));
                                    let _e9983 = global.member_25[3u];
                                    let _e9985 = (_e9973 + (vec2<f32>((0.5f + (0.5f * _e9951.x)), (0.5f - (0.5f * _e9951.y))) * _e9971));
                                    let _e9987 = global.member_22;
                                    let _e9988 = _e9987.xy;
                                    let _e9989 = (_e9988 * 0.5f);
                                    let _e9990 = (_e9973 + _e9989);
                                    let _e9992 = ((_e9973 + _e9971) - _e9989);
                                    let _e9997 = vec4<f32>(_e9990.x, _e9990.y, _e9992.x, _e9992.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e10001 = global.member_25[2u];
                                            let _e10002 = i32(_e10001);
                                            if (_e10002 > 0i) {
                                                let _e10007 = global.member_10[3u];
                                                let _e10015 = (fract((52.982918f * fract(dot((_e9520 + vec2((5.588238f * _e10007))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_41674_ = vec2<f32>(cos(_e10015), sin(_e10015));
                                                phi_41672_ = 0f;
                                                phi_41671_ = 0f;
                                                phi_41670_ = 0i;
                                                loop {
                                                    let _e10022 = phi_41674_;
                                                    let _e10024 = phi_41672_;
                                                    let _e10026 = phi_41671_;
                                                    let _e10028 = phi_41670_;
                                                    local_117 = _e10026;
                                                    local_118 = _e10024;
                                                    if (_e10028 < _e10002) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10032 = ((f32(_e10028) + 0.5f) * (1f / f32(_e10002)));
                                                        let _e10036 = (1f - (0.5f * _e10032));
                                                        let _e10041 = clamp((_e9985 + ((_e10022 * sqrt(_e10032)) * (_e9988 * _e9983))), _e9997.xy, _e9997.zw);
                                                        let _e10046 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10041.x, _e10041.y, _e9955).xy, _e9955);
                                                        phi_41674_ = vec2<f32>(((_e10022.x * -0.7373688f) - (_e10022.y * 0.6754903f)), ((_e10022.x * 0.6754903f) + (_e10022.y * -0.7373688f)));
                                                        phi_41672_ = (_e10024 + _e10036);
                                                        phi_41671_ = (_e10026 + (_e10036 * _e10046));
                                                        phi_41670_ = (_e10028 + 1i);
                                                    }
                                                }
                                                let _e10061 = local_117;
                                                let _e10063 = local_118;
                                                phi_41673_ = (_e10061 / _e10063);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e10068 = global.member_22[2u];
                                                    let _e10069 = i32(_e10068);
                                                    if (_e10069 <= 0i) {
                                                        let _e10073 = clamp(_e9985, _e9997.xy, _e9997.zw);
                                                        let _e10078 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10073.x, _e10073.y, _e9955).xy, _e9955);
                                                        phi_41669_ = _e10078;
                                                        break;
                                                    }
                                                    let _e10080 = ((_e9985 / _e9988) + vec2<f32>(0.5f, 0.5f));
                                                    let _e10081 = floor(_e10080);
                                                    let _e10082 = (_e10080 - _e10081);
                                                    let _e10084 = (_e10069 == 1i);
                                                    if _e10084 {
                                                        let _e10085 = (_e10082 * 2f);
                                                        local_24[0i] = (vec2<f32>(3f, 3f) - _e10085);
                                                        local_24[1i] = (vec2<f32>(1f, 1f) + _e10085);
                                                        let _e10091 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(2f, 2f) - _e10082) / _e10091) - vec2<f32>(1f, 1f));
                                                        let _e10095 = local_24[1i];
                                                        local_25[1i] = ((_e10082 / _e10095) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e10099 = (_e10082 * 3f);
                                                        local_24[0i] = (vec2<f32>(4f, 4f) - _e10099);
                                                        local_24[1i] = vec2<f32>(7f, 7f);
                                                        local_24[2i] = (vec2<f32>(1f, 1f) + _e10099);
                                                        let _e10107 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(3f, 3f) - (_e10082 * 2f)) / _e10107) - vec2<f32>(2f, 2f));
                                                        let _e10112 = local_24[1i];
                                                        local_25[1i] = ((vec2<f32>(3f, 3f) + _e10082) / _e10112);
                                                        let _e10115 = local_24[2i];
                                                        local_25[2i] = ((_e10082 / _e10115) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e10120 = select(3i, 2i, _e10084);
                                                    phi_41662_ = 0f;
                                                    phi_41659_ = 0i;
                                                    loop {
                                                        let _e10122 = phi_41662_;
                                                        let _e10124 = phi_41659_;
                                                        local_119 = _e10122;
                                                        if (_e10124 < _e10120) {
                                                            phi_41668_ = _e10122;
                                                            phi_41665_ = 0i;
                                                            loop {
                                                                let _e10127 = phi_41668_;
                                                                let _e10129 = phi_41665_;
                                                                local_161 = _e10127;
                                                                if (_e10129 < _e10120) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10133 = local_25[_e10129][0u];
                                                                    let _e10136 = local_25[_e10124][1u];
                                                                    let _e10142 = clamp((_e9988 * ((_e10081 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10133, _e10136))), _e9997.xy, _e9997.zw);
                                                                    let _e10145 = local_24[_e10129][0u];
                                                                    let _e10148 = local_24[_e10124][1u];
                                                                    let _e10154 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10142.x, _e10142.y, _e9955).xy, _e9955);
                                                                    phi_41668_ = (_e10127 + ((_e10145 * _e10148) * _e10154));
                                                                    phi_41665_ = (_e10129 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15395 = local_161;
                                                            phi_41662_ = _e15395;
                                                            phi_41659_ = (_e10124 + 1i);
                                                        }
                                                    }
                                                    let _e10160 = local_119;
                                                    phi_41669_ = (_e10160 * select(0.0069444445f, 0.0625f, _e10084));
                                                    break;
                                                }
                                            }
                                            let _e10163 = phi_41669_;
                                            phi_41673_ = _e10163;
                                            break;
                                        }
                                    }
                                    let _e10165 = phi_41673_;
                                    phi_41691_ = _e10165;
                                    break;
                                }
                            }
                            let _e10167 = phi_41691_;
                            phi_41692_ = _e10167;
                        } else {
                            phi_41692_ = 1f;
                        }
                        let _e10169 = phi_41692_;
                        let _e10171 = dot(_e8603, _e9605);
                        let _e10173 = vec3<f32>(dot(_e8596, _e9605), _e10171, dot(_e8610, _e9605));
                        if _e8547 {
                            let _e10174 = clamp(_e10173, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e10178 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e10174 * _e10174)), vec3<f32>(0f, 0f, 0f)));
                            phi_41694_ = vec3<f32>(0f, 0f, 0f);
                            phi_41693_ = 0i;
                            loop {
                                let _e10180 = phi_41694_;
                                let _e10182 = phi_41693_;
                                local_120 = _e10180;
                                if (_e10182 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e10187 = local_3[_e10182];
                                    let _e10190 = local_2[_e10182];
                                    let _e10194 = local_3[_e10182];
                                    let _e10196 = local_2[_e10182];
                                    let _e10204 = local_1[_e10182];
                                    let _e10207 = local[_e10182];
                                    let _e10211 = local_1[_e10182];
                                    let _e10213 = local[_e10182];
                                    phi_41694_ = (_e10180 + ((((max(_e10174, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e10174 * _e10187) - (_e10178 * _e10190)), vec3<f32>(0f, 0f, 0f)) + max(((_e10174 * _e10194) + (_e10178 * _e10196)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e10174 * _e10204) - (_e10178 * _e10207)), vec3<f32>(0f, 0f, 0f)) + max(((_e10174 * _e10211) + (_e10178 * _e10213)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e10182 == 0i))));
                                    phi_41693_ = (_e10182 + 1i);
                                }
                            }
                            let _e10227 = local_120;
                            phi_41695_ = mix(max(_e10173, vec3<f32>(0f, 0f, 0f)), _e10227, _e8535);
                        } else {
                            phi_41695_ = vec3(max(_e10171, 0f));
                        }
                        let _e10232 = phi_41695_;
                        let _e10235 = (_e9573 + ((_e10232 * _e9626) * _e10169));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e10238 = normalize((_e9605 + _e1432));
                                let _e10240 = clamp(dot(_e8524, _e9605), 0f, 1f);
                                if (_e10240 <= 0f) {
                                    phi_41743_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e10243 = clamp(dot(_e8524, _e10238), 0f, 1f);
                                let _e10253 = global_24.member_2[0u];
                                let _e10255 = clamp((_e4495 * _e10253), 0.045f, 1f);
                                let _e10256 = (_e10255 * _e10255);
                                let _e10257 = (_e10256 * _e10256);
                                let _e10258 = (_e10243 * _e10243);
                                let _e10261 = ((_e10258 * (_e10257 - 1f)) + 1f);
                                let _e10265 = (_e8526 * _e8526);
                                let _e10266 = (1f - _e10257);
                                let _e10271 = (_e10240 * _e10240);
                                let _e10279 = ((_e10257 / ((3.1415927f * _e10261) * _e10261)) * (0.5f / max(((_e10240 * sqrt(((_e10265 * _e10266) + _e10257))) + (_e8526 * sqrt(((_e10271 * _e10266) + _e10257)))), 0.00001f)));
                                let _e10282 = global_24.member_2[3u];
                                phi_41742_ = _e10279;
                                if (_e10282 > 0.5f) {
                                    let _e10286 = global_24.member_2[1u];
                                    let _e10288 = clamp((_e4495 * _e10286), 0.045f, 1f);
                                    let _e10289 = (_e10288 * _e10288);
                                    let _e10290 = (_e10289 * _e10289);
                                    let _e10293 = ((_e10258 * (_e10290 - 1f)) + 1f);
                                    let _e10297 = (1f - _e10290);
                                    let _e10312 = global_24.member_2[2u];
                                    phi_41742_ = mix(_e10279, ((_e10290 / ((3.1415927f * _e10293) * _e10293)) * (0.5f / max(((_e10240 * sqrt(((_e10265 * _e10297) + _e10290))) + (_e8526 * sqrt(((_e10271 * _e10297) + _e10290)))), 0.00001f))), _e10312);
                                }
                                let _e10315 = phi_41742_;
                                phi_41743_ = ((_e8530 + ((vec3<f32>(1f, 1f, 1f) - _e8530) * pow((1f - clamp(dot(_e1432, _e10238), 0f, 1f)), 5f))) * ((_e10315 * 3.1415927f) * _e10240));
                                break;
                            }
                        }
                        let _e10320 = phi_41743_;
                        local_158 = (_e9571 + ((_e10320 * _e9626) * _e10169));
                        phi_23218_ = _e8553;
                        if _e8553 {
                            phi_23218_ = (dot(_e1437, _e9605) < 0.1f);
                        }
                        let _e10327 = phi_23218_;
                        phi_43548_ = _e10235;
                        if _e10327 {
                            if _e1440 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e10331 = global.member_21[2u];
                                        let _e10334 = global.member_21[3u];
                                        if (_e9591 >= u32((_e10331 + _e10334))) {
                                            let _e10341 = global_24.member_1[1u];
                                            let _e10344 = ((1200f / _e8564) / (0.6f + (6f * _e10341)));
                                            let _e10346 = (-(_e10344) * _e10344);
                                            phi_41886_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10346 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10346 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10346 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10346 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10346 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10346 * 0.13495277f))));
                                            break;
                                        }
                                        let _e10371 = (_e1430 - (_e1437 * 0.004f));
                                        let _e10373 = (_e10371 + (_e9605 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e10375 = u32(_e10331);
                                                let _e10376 = (_e9591 < _e10375);
                                                local_127 = _e10376;
                                                local_131 = _e10375;
                                                if _e10376 {
                                                    let _e10379 = global.member_26[_e9591];
                                                    let _e10382 = global.member_15[_e9591];
                                                    let _e10391 = (_e10379.z * max((_e10382 * vec4<f32>(_e10373.x, _e10373.y, _e10373.z, 1f)).w, 0f));
                                                    let _e10394 = global.member_25[0u];
                                                    let _e10400 = global.member_25[1u];
                                                    let _e10403 = ((_e10373 + (_e1437 * (_e10391 * _e10394))) + (_e9605 * (_e10391 * _e10400)));
                                                    let _e10408 = (_e10382 * vec4<f32>(_e10403.x, _e10403.y, _e10403.z, 1f));
                                                    if (_e10408.w <= 0f) {
                                                        phi_41805_ = 1f;
                                                        break;
                                                    }
                                                    let _e10413 = (_e10408.xyz / vec3(_e10408.w));
                                                    let _e10415 = (_e10413.x < 0f);
                                                    phi_27735_ = _e10415;
                                                    if !(_e10415) {
                                                        phi_27735_ = (_e10413.x > 1f);
                                                    }
                                                    let _e10419 = phi_27735_;
                                                    phi_27742_ = _e10419;
                                                    if !(_e10419) {
                                                        phi_27742_ = (_e10413.y < 0f);
                                                    }
                                                    let _e10424 = phi_27742_;
                                                    phi_27749_ = _e10424;
                                                    if !(_e10424) {
                                                        phi_27749_ = (_e10413.y > 1f);
                                                    }
                                                    let _e10429 = phi_27749_;
                                                    phi_27756_ = _e10429;
                                                    if !(_e10429) {
                                                        phi_27756_ = (_e10413.z > 1f);
                                                    }
                                                    let _e10434 = phi_27756_;
                                                    if _e10434 {
                                                        phi_41805_ = 1f;
                                                        break;
                                                    }
                                                    let _e10437 = _e10379.xy;
                                                    let _e10439 = global.member_23;
                                                    let _e10440 = _e10439.zw;
                                                    let _e10443 = global.member_25[3u];
                                                    let _e10445 = (_e10437 + (_e10413.xy * _e10440));
                                                    let _e10447 = global.member_22;
                                                    let _e10448 = _e10447.xy;
                                                    let _e10449 = (_e10448 * 0.5f);
                                                    let _e10450 = (_e10437 + _e10449);
                                                    let _e10452 = ((_e10437 + _e10440) - _e10449);
                                                    let _e10457 = vec4<f32>(_e10450.x, _e10450.y, _e10452.x, _e10452.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e10461 = global.member_25[2u];
                                                            let _e10462 = i32(_e10461);
                                                            if (_e10462 > 0i) {
                                                                let _e10467 = global.member_10[3u];
                                                                let _e10475 = (fract((52.982918f * fract(dot((_e9520 + vec2((5.588238f * _e10467))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_41804_ = vec2<f32>(cos(_e10475), sin(_e10475));
                                                                phi_41802_ = 0f;
                                                                phi_41801_ = 0f;
                                                                phi_41800_ = 0i;
                                                                loop {
                                                                    let _e10482 = phi_41804_;
                                                                    let _e10484 = phi_41802_;
                                                                    let _e10486 = phi_41801_;
                                                                    let _e10488 = phi_41800_;
                                                                    local_121 = _e10486;
                                                                    local_122 = _e10484;
                                                                    if (_e10488 < _e10462) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e10492 = ((f32(_e10488) + 0.5f) * (1f / f32(_e10462)));
                                                                        let _e10496 = (1f - (0.5f * _e10492));
                                                                        let _e10501 = clamp((_e10445 + ((_e10482 * sqrt(_e10492)) * (_e10448 * _e10443))), _e10457.xy, _e10457.zw);
                                                                        let _e10506 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10501.x, _e10501.y, _e10413.z).xy, _e10413.z);
                                                                        phi_41804_ = vec2<f32>(((_e10482.x * -0.7373688f) - (_e10482.y * 0.6754903f)), ((_e10482.x * 0.6754903f) + (_e10482.y * -0.7373688f)));
                                                                        phi_41802_ = (_e10484 + _e10496);
                                                                        phi_41801_ = (_e10486 + (_e10496 * _e10506));
                                                                        phi_41800_ = (_e10488 + 1i);
                                                                    }
                                                                }
                                                                let _e10521 = local_121;
                                                                let _e10523 = local_122;
                                                                phi_41803_ = (_e10521 / _e10523);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e10528 = global.member_22[2u];
                                                                    let _e10529 = i32(_e10528);
                                                                    if (_e10529 <= 0i) {
                                                                        let _e10533 = clamp(_e10445, _e10457.xy, _e10457.zw);
                                                                        let _e10538 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10533.x, _e10533.y, _e10413.z).xy, _e10413.z);
                                                                        phi_41799_ = _e10538;
                                                                        break;
                                                                    }
                                                                    let _e10540 = ((_e10445 / _e10448) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e10541 = floor(_e10540);
                                                                    let _e10542 = (_e10540 - _e10541);
                                                                    let _e10544 = (_e10529 == 1i);
                                                                    if _e10544 {
                                                                        let _e10545 = (_e10542 * 2f);
                                                                        local_18[0i] = (vec2<f32>(3f, 3f) - _e10545);
                                                                        local_18[1i] = (vec2<f32>(1f, 1f) + _e10545);
                                                                        let _e10551 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(2f, 2f) - _e10542) / _e10551) - vec2<f32>(1f, 1f));
                                                                        let _e10555 = local_18[1i];
                                                                        local_19[1i] = ((_e10542 / _e10555) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e10559 = (_e10542 * 3f);
                                                                        local_18[0i] = (vec2<f32>(4f, 4f) - _e10559);
                                                                        local_18[1i] = vec2<f32>(7f, 7f);
                                                                        local_18[2i] = (vec2<f32>(1f, 1f) + _e10559);
                                                                        let _e10567 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(3f, 3f) - (_e10542 * 2f)) / _e10567) - vec2<f32>(2f, 2f));
                                                                        let _e10572 = local_18[1i];
                                                                        local_19[1i] = ((vec2<f32>(3f, 3f) + _e10542) / _e10572);
                                                                        let _e10575 = local_18[2i];
                                                                        local_19[2i] = ((_e10542 / _e10575) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e10580 = select(3i, 2i, _e10544);
                                                                    phi_41792_ = 0f;
                                                                    phi_41789_ = 0i;
                                                                    loop {
                                                                        let _e10582 = phi_41792_;
                                                                        let _e10584 = phi_41789_;
                                                                        local_123 = _e10582;
                                                                        if (_e10584 < _e10580) {
                                                                            phi_41798_ = _e10582;
                                                                            phi_41795_ = 0i;
                                                                            loop {
                                                                                let _e10587 = phi_41798_;
                                                                                let _e10589 = phi_41795_;
                                                                                local_162 = _e10587;
                                                                                if (_e10589 < _e10580) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e10593 = local_19[_e10589][0u];
                                                                                    let _e10596 = local_19[_e10584][1u];
                                                                                    let _e10602 = clamp((_e10448 * ((_e10541 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10593, _e10596))), _e10457.xy, _e10457.zw);
                                                                                    let _e10605 = local_18[_e10589][0u];
                                                                                    let _e10608 = local_18[_e10584][1u];
                                                                                    let _e10614 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10602.x, _e10602.y, _e10413.z).xy, _e10413.z);
                                                                                    phi_41798_ = (_e10587 + ((_e10605 * _e10608) * _e10614));
                                                                                    phi_41795_ = (_e10589 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e15423 = local_162;
                                                                            phi_41792_ = _e15423;
                                                                            phi_41789_ = (_e10584 + 1i);
                                                                        }
                                                                    }
                                                                    let _e10620 = local_123;
                                                                    phi_41799_ = (_e10620 * select(0.0069444445f, 0.0625f, _e10544));
                                                                    break;
                                                                }
                                                            }
                                                            let _e10623 = phi_41799_;
                                                            phi_41803_ = _e10623;
                                                            break;
                                                        }
                                                    }
                                                    let _e10625 = phi_41803_;
                                                    phi_41805_ = _e10625;
                                                    break;
                                                }
                                                let _e10626 = (_e9591 - _e10375);
                                                if (_e10626 >= u32(_e10334)) {
                                                    phi_41805_ = 1f;
                                                    break;
                                                }
                                                let _e10631 = global.member_27[_e10626];
                                                let _e10634 = global.member_28[_e10626];
                                                let _e10636 = _e10631.xyz;
                                                let _e10639 = (_e10631.w * length((_e10373 - _e10636)));
                                                let _e10642 = global.member_25[0u];
                                                let _e10648 = global.member_25[1u];
                                                let _e10652 = (((_e10373 + (_e1437 * (_e10639 * _e10642))) + (_e9605 * (_e10639 * _e10648))) - _e10636);
                                                let _e10653 = abs(_e10652);
                                                let _e10656 = (_e10653.x >= _e10653.y);
                                                phi_27828_ = _e10656;
                                                if _e10656 {
                                                    phi_27828_ = (_e10653.x >= _e10653.z);
                                                }
                                                let _e10660 = phi_27828_;
                                                if _e10660 {
                                                    phi_41771_ = select(1i, 0i, (_e10652.x > 0f));
                                                    phi_41769_ = _e10653.x;
                                                } else {
                                                    let _e10665 = (_e10653.y >= _e10653.z);
                                                    if _e10665 {
                                                        phi_41772_ = select(3i, 2i, (_e10652.y > 0f));
                                                    } else {
                                                        phi_41772_ = select(5i, 4i, (_e10652.z > 0f));
                                                    }
                                                    let _e10673 = phi_41772_;
                                                    phi_41771_ = _e10673;
                                                    phi_41769_ = select(_e10653.z, _e10653.y, _e10665);
                                                }
                                                let _e10676 = phi_41771_;
                                                let _e10678 = phi_41769_;
                                                if (_e10678 <= 0f) {
                                                    phi_41805_ = 1f;
                                                    break;
                                                }
                                                local_20 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e10681 = local_20[_e10676];
                                                local_21 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e10684 = local_21[_e10676];
                                                let _e10689 = global.member_24[2u];
                                                let _e10692 = (vec2<f32>(dot(_e10652, _e10681), dot(_e10652, _e10684)) / vec2((_e10678 * _e10689)));
                                                let _e10696 = (_e10634.z + (_e10634.w / _e10678));
                                                if (_e10696 > 1f) {
                                                    phi_41805_ = 1f;
                                                    break;
                                                }
                                                let _e10711 = global.member_24;
                                                let _e10712 = _e10711.xy;
                                                let _e10714 = (_e10634.xy + (vec2<f32>(f32((_e10676 - (i32(floor((f32(_e10676) / f32(3i)))) * 3i))), f32((_e10676 / 3i))) * _e10712));
                                                let _e10724 = global.member_25[3u];
                                                let _e10726 = (_e10714 + (vec2<f32>((0.5f + (0.5f * _e10692.x)), (0.5f - (0.5f * _e10692.y))) * _e10712));
                                                let _e10728 = global.member_22;
                                                let _e10729 = _e10728.xy;
                                                let _e10730 = (_e10729 * 0.5f);
                                                let _e10731 = (_e10714 + _e10730);
                                                let _e10733 = ((_e10714 + _e10712) - _e10730);
                                                let _e10738 = vec4<f32>(_e10731.x, _e10731.y, _e10733.x, _e10733.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10742 = global.member_25[2u];
                                                        let _e10743 = i32(_e10742);
                                                        if (_e10743 > 0i) {
                                                            let _e10748 = global.member_10[3u];
                                                            let _e10756 = (fract((52.982918f * fract(dot((_e9520 + vec2((5.588238f * _e10748))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_41788_ = vec2<f32>(cos(_e10756), sin(_e10756));
                                                            phi_41786_ = 0f;
                                                            phi_41785_ = 0f;
                                                            phi_41784_ = 0i;
                                                            loop {
                                                                let _e10763 = phi_41788_;
                                                                let _e10765 = phi_41786_;
                                                                let _e10767 = phi_41785_;
                                                                let _e10769 = phi_41784_;
                                                                local_124 = _e10767;
                                                                local_125 = _e10765;
                                                                if (_e10769 < _e10743) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10773 = ((f32(_e10769) + 0.5f) * (1f / f32(_e10743)));
                                                                    let _e10777 = (1f - (0.5f * _e10773));
                                                                    let _e10782 = clamp((_e10726 + ((_e10763 * sqrt(_e10773)) * (_e10729 * _e10724))), _e10738.xy, _e10738.zw);
                                                                    let _e10787 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10782.x, _e10782.y, _e10696).xy, _e10696);
                                                                    phi_41788_ = vec2<f32>(((_e10763.x * -0.7373688f) - (_e10763.y * 0.6754903f)), ((_e10763.x * 0.6754903f) + (_e10763.y * -0.7373688f)));
                                                                    phi_41786_ = (_e10765 + _e10777);
                                                                    phi_41785_ = (_e10767 + (_e10777 * _e10787));
                                                                    phi_41784_ = (_e10769 + 1i);
                                                                }
                                                            }
                                                            let _e10802 = local_124;
                                                            let _e10804 = local_125;
                                                            phi_41787_ = (_e10802 / _e10804);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e10809 = global.member_22[2u];
                                                                let _e10810 = i32(_e10809);
                                                                if (_e10810 <= 0i) {
                                                                    let _e10814 = clamp(_e10726, _e10738.xy, _e10738.zw);
                                                                    let _e10819 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10814.x, _e10814.y, _e10696).xy, _e10696);
                                                                    phi_41783_ = _e10819;
                                                                    break;
                                                                }
                                                                let _e10821 = ((_e10726 / _e10729) + vec2<f32>(0.5f, 0.5f));
                                                                let _e10822 = floor(_e10821);
                                                                let _e10823 = (_e10821 - _e10822);
                                                                let _e10825 = (_e10810 == 1i);
                                                                if _e10825 {
                                                                    let _e10826 = (_e10823 * 2f);
                                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e10826);
                                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e10826);
                                                                    let _e10832 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e10823) / _e10832) - vec2<f32>(1f, 1f));
                                                                    let _e10836 = local_16[1i];
                                                                    local_17[1i] = ((_e10823 / _e10836) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e10840 = (_e10823 * 3f);
                                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e10840);
                                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e10840);
                                                                    let _e10848 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e10823 * 2f)) / _e10848) - vec2<f32>(2f, 2f));
                                                                    let _e10853 = local_16[1i];
                                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e10823) / _e10853);
                                                                    let _e10856 = local_16[2i];
                                                                    local_17[2i] = ((_e10823 / _e10856) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e10861 = select(3i, 2i, _e10825);
                                                                phi_41776_ = 0f;
                                                                phi_41773_ = 0i;
                                                                loop {
                                                                    let _e10863 = phi_41776_;
                                                                    let _e10865 = phi_41773_;
                                                                    local_126 = _e10863;
                                                                    if (_e10865 < _e10861) {
                                                                        phi_41782_ = _e10863;
                                                                        phi_41779_ = 0i;
                                                                        loop {
                                                                            let _e10868 = phi_41782_;
                                                                            let _e10870 = phi_41779_;
                                                                            local_163 = _e10868;
                                                                            if (_e10870 < _e10861) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e10874 = local_17[_e10870][0u];
                                                                                let _e10877 = local_17[_e10865][1u];
                                                                                let _e10883 = clamp((_e10729 * ((_e10822 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10874, _e10877))), _e10738.xy, _e10738.zw);
                                                                                let _e10886 = local_16[_e10870][0u];
                                                                                let _e10889 = local_16[_e10865][1u];
                                                                                let _e10895 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10883.x, _e10883.y, _e10696).xy, _e10696);
                                                                                phi_41782_ = (_e10868 + ((_e10886 * _e10889) * _e10895));
                                                                                phi_41779_ = (_e10870 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e15442 = local_163;
                                                                        phi_41776_ = _e15442;
                                                                        phi_41773_ = (_e10865 + 1i);
                                                                    }
                                                                }
                                                                let _e10901 = local_126;
                                                                phi_41783_ = (_e10901 * select(0.0069444445f, 0.0625f, _e10825));
                                                                break;
                                                            }
                                                        }
                                                        let _e10904 = phi_41783_;
                                                        phi_41787_ = _e10904;
                                                        break;
                                                    }
                                                }
                                                let _e10906 = phi_41787_;
                                                phi_41805_ = _e10906;
                                                break;
                                            }
                                        }
                                        let _e10908 = phi_41805_;
                                        if (_e10908 <= 0f) {
                                            phi_41886_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_41808_ = vec3<f32>(1f, 1f, 1f);
                                        phi_41807_ = vec3<f32>(0f, 0f, 0f);
                                        phi_41806_ = 0i;
                                        loop {
                                            let _e10911 = phi_41808_;
                                            let _e10913 = phi_41807_;
                                            let _e10915 = phi_41806_;
                                            local_168 = _e10913;
                                            if (_e10915 < 4i) {
                                                local_22 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e10918 = local_22[_e10915];
                                                let _e10922 = global_24.member_1[1u];
                                                let _e10925 = ((_e10918 * 1000f) / (0.6f + (6f * _e10922)));
                                                let _e10927 = (-(_e10925) * _e10925);
                                                let _e10950 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10927 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10927 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10927 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10927 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10927 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10927 * 0.13495277f))));
                                                local_23 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e10953 = local_23[_e10915];
                                                let _e10955 = (_e10371 + (_e9605 * _e10953));
                                                local_164 = _e10950;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10958 = local_127;
                                                        if _e10958 {
                                                            let _e10961 = global.member_26[_e9591];
                                                            let _e10964 = global.member_15[_e9591];
                                                            let _e10973 = (_e10961.z * max((_e10964 * vec4<f32>(_e10955.x, _e10955.y, _e10955.z, 1f)).w, 0f));
                                                            let _e10976 = global.member_25[0u];
                                                            let _e10982 = global.member_25[1u];
                                                            let _e10985 = ((_e10955 + (_e1437 * (_e10973 * _e10976))) + (_e9605 * (_e10973 * _e10982)));
                                                            let _e10990 = (_e10964 * vec4<f32>(_e10985.x, _e10985.y, _e10985.z, 1f));
                                                            if (_e10990.w <= 0f) {
                                                                phi_41845_ = 1f;
                                                                break;
                                                            }
                                                            let _e10995 = (_e10990.xyz / vec3(_e10990.w));
                                                            let _e10997 = (_e10995.x < 0f);
                                                            phi_28798_ = _e10997;
                                                            if !(_e10997) {
                                                                phi_28798_ = (_e10995.x > 1f);
                                                            }
                                                            let _e11001 = phi_28798_;
                                                            phi_28805_ = _e11001;
                                                            if !(_e11001) {
                                                                phi_28805_ = (_e10995.y < 0f);
                                                            }
                                                            let _e11006 = phi_28805_;
                                                            phi_28812_ = _e11006;
                                                            if !(_e11006) {
                                                                phi_28812_ = (_e10995.y > 1f);
                                                            }
                                                            let _e11011 = phi_28812_;
                                                            phi_28819_ = _e11011;
                                                            if !(_e11011) {
                                                                phi_28819_ = (_e10995.z > 1f);
                                                            }
                                                            let _e11016 = phi_28819_;
                                                            if _e11016 {
                                                                phi_41845_ = 1f;
                                                                break;
                                                            }
                                                            let _e11019 = _e10961.xy;
                                                            let _e11021 = global.member_23;
                                                            let _e11022 = _e11021.zw;
                                                            let _e11025 = global.member_25[3u];
                                                            let _e11027 = (_e11019 + (_e10995.xy * _e11022));
                                                            let _e11029 = global.member_22;
                                                            let _e11030 = _e11029.xy;
                                                            let _e11031 = (_e11030 * 0.5f);
                                                            let _e11032 = (_e11019 + _e11031);
                                                            let _e11034 = ((_e11019 + _e11022) - _e11031);
                                                            let _e11039 = vec4<f32>(_e11032.x, _e11032.y, _e11034.x, _e11034.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e11043 = global.member_25[2u];
                                                                    let _e11044 = i32(_e11043);
                                                                    if (_e11044 > 0i) {
                                                                        let _e11049 = global.member_10[3u];
                                                                        let _e11057 = (fract((52.982918f * fract(dot((_e9520 + vec2((5.588238f * _e11049))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_41844_ = vec2<f32>(cos(_e11057), sin(_e11057));
                                                                        phi_41842_ = 0f;
                                                                        phi_41841_ = 0f;
                                                                        phi_41840_ = 0i;
                                                                        loop {
                                                                            let _e11064 = phi_41844_;
                                                                            let _e11066 = phi_41842_;
                                                                            let _e11068 = phi_41841_;
                                                                            let _e11070 = phi_41840_;
                                                                            local_128 = _e11068;
                                                                            local_129 = _e11066;
                                                                            if (_e11070 < _e11044) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e11074 = ((f32(_e11070) + 0.5f) * (1f / f32(_e11044)));
                                                                                let _e11078 = (1f - (0.5f * _e11074));
                                                                                let _e11083 = clamp((_e11027 + ((_e11064 * sqrt(_e11074)) * (_e11030 * _e11025))), _e11039.xy, _e11039.zw);
                                                                                let _e11088 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11083.x, _e11083.y, _e10995.z).xy, _e10995.z);
                                                                                phi_41844_ = vec2<f32>(((_e11064.x * -0.7373688f) - (_e11064.y * 0.6754903f)), ((_e11064.x * 0.6754903f) + (_e11064.y * -0.7373688f)));
                                                                                phi_41842_ = (_e11066 + _e11078);
                                                                                phi_41841_ = (_e11068 + (_e11078 * _e11088));
                                                                                phi_41840_ = (_e11070 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11103 = local_128;
                                                                        let _e11105 = local_129;
                                                                        phi_41843_ = (_e11103 / _e11105);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e11110 = global.member_22[2u];
                                                                            let _e11111 = i32(_e11110);
                                                                            if (_e11111 <= 0i) {
                                                                                let _e11115 = clamp(_e11027, _e11039.xy, _e11039.zw);
                                                                                let _e11120 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11115.x, _e11115.y, _e10995.z).xy, _e10995.z);
                                                                                phi_41839_ = _e11120;
                                                                                break;
                                                                            }
                                                                            let _e11122 = ((_e11027 / _e11030) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e11123 = floor(_e11122);
                                                                            let _e11124 = (_e11122 - _e11123);
                                                                            let _e11126 = (_e11111 == 1i);
                                                                            if _e11126 {
                                                                                let _e11127 = (_e11124 * 2f);
                                                                                local_12[0i] = (vec2<f32>(3f, 3f) - _e11127);
                                                                                local_12[1i] = (vec2<f32>(1f, 1f) + _e11127);
                                                                                let _e11133 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(2f, 2f) - _e11124) / _e11133) - vec2<f32>(1f, 1f));
                                                                                let _e11137 = local_12[1i];
                                                                                local_13[1i] = ((_e11124 / _e11137) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e11141 = (_e11124 * 3f);
                                                                                local_12[0i] = (vec2<f32>(4f, 4f) - _e11141);
                                                                                local_12[1i] = vec2<f32>(7f, 7f);
                                                                                local_12[2i] = (vec2<f32>(1f, 1f) + _e11141);
                                                                                let _e11149 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(3f, 3f) - (_e11124 * 2f)) / _e11149) - vec2<f32>(2f, 2f));
                                                                                let _e11154 = local_12[1i];
                                                                                local_13[1i] = ((vec2<f32>(3f, 3f) + _e11124) / _e11154);
                                                                                let _e11157 = local_12[2i];
                                                                                local_13[2i] = ((_e11124 / _e11157) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e11162 = select(3i, 2i, _e11126);
                                                                            phi_41832_ = 0f;
                                                                            phi_41829_ = 0i;
                                                                            loop {
                                                                                let _e11164 = phi_41832_;
                                                                                let _e11166 = phi_41829_;
                                                                                local_130 = _e11164;
                                                                                if (_e11166 < _e11162) {
                                                                                    phi_41838_ = _e11164;
                                                                                    phi_41835_ = 0i;
                                                                                    loop {
                                                                                        let _e11169 = phi_41838_;
                                                                                        let _e11171 = phi_41835_;
                                                                                        local_166 = _e11169;
                                                                                        if (_e11171 < _e11162) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e11175 = local_13[_e11171][0u];
                                                                                            let _e11178 = local_13[_e11166][1u];
                                                                                            let _e11184 = clamp((_e11030 * ((_e11123 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11175, _e11178))), _e11039.xy, _e11039.zw);
                                                                                            let _e11187 = local_12[_e11171][0u];
                                                                                            let _e11190 = local_12[_e11166][1u];
                                                                                            let _e11196 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11184.x, _e11184.y, _e10995.z).xy, _e10995.z);
                                                                                            phi_41838_ = (_e11169 + ((_e11187 * _e11190) * _e11196));
                                                                                            phi_41835_ = (_e11171 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e15470 = local_166;
                                                                                    phi_41832_ = _e15470;
                                                                                    phi_41829_ = (_e11166 + 1i);
                                                                                }
                                                                            }
                                                                            let _e11202 = local_130;
                                                                            phi_41839_ = (_e11202 * select(0.0069444445f, 0.0625f, _e11126));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e11205 = phi_41839_;
                                                                    phi_41843_ = _e11205;
                                                                    break;
                                                                }
                                                            }
                                                            let _e11207 = phi_41843_;
                                                            phi_41845_ = _e11207;
                                                            break;
                                                        }
                                                        let _e11209 = local_131;
                                                        let _e11210 = (_e9591 - _e11209);
                                                        if (_e11210 >= u32(_e10334)) {
                                                            phi_41845_ = 1f;
                                                            break;
                                                        }
                                                        let _e11215 = global.member_27[_e11210];
                                                        let _e11218 = global.member_28[_e11210];
                                                        let _e11220 = _e11215.xyz;
                                                        let _e11223 = (_e11215.w * length((_e10955 - _e11220)));
                                                        let _e11226 = global.member_25[0u];
                                                        let _e11232 = global.member_25[1u];
                                                        let _e11236 = (((_e10955 + (_e1437 * (_e11223 * _e11226))) + (_e9605 * (_e11223 * _e11232))) - _e11220);
                                                        let _e11237 = abs(_e11236);
                                                        let _e11240 = (_e11237.x >= _e11237.y);
                                                        phi_28891_ = _e11240;
                                                        if _e11240 {
                                                            phi_28891_ = (_e11237.x >= _e11237.z);
                                                        }
                                                        let _e11244 = phi_28891_;
                                                        if _e11244 {
                                                            phi_41811_ = select(1i, 0i, (_e11236.x > 0f));
                                                            phi_41809_ = _e11237.x;
                                                        } else {
                                                            let _e11249 = (_e11237.y >= _e11237.z);
                                                            if _e11249 {
                                                                phi_41812_ = select(3i, 2i, (_e11236.y > 0f));
                                                            } else {
                                                                phi_41812_ = select(5i, 4i, (_e11236.z > 0f));
                                                            }
                                                            let _e11257 = phi_41812_;
                                                            phi_41811_ = _e11257;
                                                            phi_41809_ = select(_e11237.z, _e11237.y, _e11249);
                                                        }
                                                        let _e11260 = phi_41811_;
                                                        let _e11262 = phi_41809_;
                                                        if (_e11262 <= 0f) {
                                                            phi_41845_ = 1f;
                                                            break;
                                                        }
                                                        local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e11265 = local_14[_e11260];
                                                        local_15 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e11268 = local_15[_e11260];
                                                        let _e11273 = global.member_24[2u];
                                                        let _e11276 = (vec2<f32>(dot(_e11236, _e11265), dot(_e11236, _e11268)) / vec2((_e11262 * _e11273)));
                                                        let _e11280 = (_e11218.z + (_e11218.w / _e11262));
                                                        if (_e11280 > 1f) {
                                                            phi_41845_ = 1f;
                                                            break;
                                                        }
                                                        let _e11295 = global.member_24;
                                                        let _e11296 = _e11295.xy;
                                                        let _e11298 = (_e11218.xy + (vec2<f32>(f32((_e11260 - (i32(floor((f32(_e11260) / f32(3i)))) * 3i))), f32((_e11260 / 3i))) * _e11296));
                                                        let _e11308 = global.member_25[3u];
                                                        let _e11310 = (_e11298 + (vec2<f32>((0.5f + (0.5f * _e11276.x)), (0.5f - (0.5f * _e11276.y))) * _e11296));
                                                        let _e11312 = global.member_22;
                                                        let _e11313 = _e11312.xy;
                                                        let _e11314 = (_e11313 * 0.5f);
                                                        let _e11315 = (_e11298 + _e11314);
                                                        let _e11317 = ((_e11298 + _e11296) - _e11314);
                                                        let _e11322 = vec4<f32>(_e11315.x, _e11315.y, _e11317.x, _e11317.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e11326 = global.member_25[2u];
                                                                let _e11327 = i32(_e11326);
                                                                if (_e11327 > 0i) {
                                                                    let _e11332 = global.member_10[3u];
                                                                    let _e11340 = (fract((52.982918f * fract(dot((_e9520 + vec2((5.588238f * _e11332))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_41828_ = vec2<f32>(cos(_e11340), sin(_e11340));
                                                                    phi_41826_ = 0f;
                                                                    phi_41825_ = 0f;
                                                                    phi_41824_ = 0i;
                                                                    loop {
                                                                        let _e11347 = phi_41828_;
                                                                        let _e11349 = phi_41826_;
                                                                        let _e11351 = phi_41825_;
                                                                        let _e11353 = phi_41824_;
                                                                        local_132 = _e11351;
                                                                        local_133 = _e11349;
                                                                        if (_e11353 < _e11327) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e11357 = ((f32(_e11353) + 0.5f) * (1f / f32(_e11327)));
                                                                            let _e11361 = (1f - (0.5f * _e11357));
                                                                            let _e11366 = clamp((_e11310 + ((_e11347 * sqrt(_e11357)) * (_e11313 * _e11308))), _e11322.xy, _e11322.zw);
                                                                            let _e11371 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11366.x, _e11366.y, _e11280).xy, _e11280);
                                                                            phi_41828_ = vec2<f32>(((_e11347.x * -0.7373688f) - (_e11347.y * 0.6754903f)), ((_e11347.x * 0.6754903f) + (_e11347.y * -0.7373688f)));
                                                                            phi_41826_ = (_e11349 + _e11361);
                                                                            phi_41825_ = (_e11351 + (_e11361 * _e11371));
                                                                            phi_41824_ = (_e11353 + 1i);
                                                                        }
                                                                    }
                                                                    let _e11386 = local_132;
                                                                    let _e11388 = local_133;
                                                                    phi_41827_ = (_e11386 / _e11388);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e11393 = global.member_22[2u];
                                                                        let _e11394 = i32(_e11393);
                                                                        if (_e11394 <= 0i) {
                                                                            let _e11398 = clamp(_e11310, _e11322.xy, _e11322.zw);
                                                                            let _e11403 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11398.x, _e11398.y, _e11280).xy, _e11280);
                                                                            phi_41823_ = _e11403;
                                                                            break;
                                                                        }
                                                                        let _e11405 = ((_e11310 / _e11313) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e11406 = floor(_e11405);
                                                                        let _e11407 = (_e11405 - _e11406);
                                                                        let _e11409 = (_e11394 == 1i);
                                                                        if _e11409 {
                                                                            let _e11410 = (_e11407 * 2f);
                                                                            local_10[0i] = (vec2<f32>(3f, 3f) - _e11410);
                                                                            local_10[1i] = (vec2<f32>(1f, 1f) + _e11410);
                                                                            let _e11416 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(2f, 2f) - _e11407) / _e11416) - vec2<f32>(1f, 1f));
                                                                            let _e11420 = local_10[1i];
                                                                            local_11[1i] = ((_e11407 / _e11420) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e11424 = (_e11407 * 3f);
                                                                            local_10[0i] = (vec2<f32>(4f, 4f) - _e11424);
                                                                            local_10[1i] = vec2<f32>(7f, 7f);
                                                                            local_10[2i] = (vec2<f32>(1f, 1f) + _e11424);
                                                                            let _e11432 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(3f, 3f) - (_e11407 * 2f)) / _e11432) - vec2<f32>(2f, 2f));
                                                                            let _e11437 = local_10[1i];
                                                                            local_11[1i] = ((vec2<f32>(3f, 3f) + _e11407) / _e11437);
                                                                            let _e11440 = local_10[2i];
                                                                            local_11[2i] = ((_e11407 / _e11440) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e11445 = select(3i, 2i, _e11409);
                                                                        phi_41816_ = 0f;
                                                                        phi_41813_ = 0i;
                                                                        loop {
                                                                            let _e11447 = phi_41816_;
                                                                            let _e11449 = phi_41813_;
                                                                            local_134 = _e11447;
                                                                            if (_e11449 < _e11445) {
                                                                                phi_41822_ = _e11447;
                                                                                phi_41819_ = 0i;
                                                                                loop {
                                                                                    let _e11452 = phi_41822_;
                                                                                    let _e11454 = phi_41819_;
                                                                                    local_167 = _e11452;
                                                                                    if (_e11454 < _e11445) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e11458 = local_11[_e11454][0u];
                                                                                        let _e11461 = local_11[_e11449][1u];
                                                                                        let _e11467 = clamp((_e11313 * ((_e11406 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11458, _e11461))), _e11322.xy, _e11322.zw);
                                                                                        let _e11470 = local_10[_e11454][0u];
                                                                                        let _e11473 = local_10[_e11449][1u];
                                                                                        let _e11479 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11467.x, _e11467.y, _e11280).xy, _e11280);
                                                                                        phi_41822_ = (_e11452 + ((_e11470 * _e11473) * _e11479));
                                                                                        phi_41819_ = (_e11454 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e15490 = local_167;
                                                                                phi_41816_ = _e15490;
                                                                                phi_41813_ = (_e11449 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11485 = local_134;
                                                                        phi_41823_ = (_e11485 * select(0.0069444445f, 0.0625f, _e11409));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e11488 = phi_41823_;
                                                                phi_41827_ = _e11488;
                                                                break;
                                                            }
                                                        }
                                                        let _e11490 = phi_41827_;
                                                        phi_41845_ = _e11490;
                                                        break;
                                                    }
                                                }
                                                let _e11492 = phi_41845_;
                                                local_165 = (_e10913 + ((_e10911 - _e10950) * _e11492));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15452 = local_164;
                                                phi_41808_ = _e15452;
                                                let _e15455 = local_165;
                                                phi_41807_ = _e15455;
                                                phi_41806_ = (_e10915 + 1i);
                                            }
                                        }
                                        let _e15500 = local_168;
                                        phi_41886_ = _e15500;
                                        break;
                                    }
                                }
                                let _e11497 = phi_41886_;
                                phi_41887_ = _e11497;
                            } else {
                                let _e11501 = global_24.member_1[1u];
                                let _e11504 = ((1200f / _e8564) / (0.6f + (6f * _e11501)));
                                let _e11506 = (-(_e11504) * _e11504);
                                phi_41887_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e11506 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e11506 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e11506 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e11506 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e11506 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e11506 * 0.13495277f))));
                            }
                            let _e11531 = phi_41887_;
                            let _e11532 = dot(_e1437, _e9605);
                            phi_43548_ = (_e10235 + ((_e11531 * _e9626) * (((smoothstep(0.1f, -0.3f, _e11532) * clamp((0.3f - _e11532), 0f, 1f)) * _e8552) * 2f)));
                        }
                        let _e11543 = phi_43548_;
                        local_159 = _e11543;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e15359 = local_158;
                        phi_41628_ = _e15359;
                        let _e15362 = local_159;
                        phi_41564_ = _e15362;
                        phi_41376_ = (_e9575 + bitcast<u32>(1i));
                    }
                }
                let _e15505 = local_169;
                phi_41597_ = _e15505;
                let _e15508 = local_170;
                phi_41562_ = _e15508;
            }
            let _e11547 = phi_41597_;
            let _e11549 = phi_41562_;
            let _e11552 = global_24.member_2[0u];
            let _e11555 = global_24.member_2[1u];
            let _e11558 = global_24.member_2[2u];
            let _e11561 = clamp((_e4495 * mix(_e11552, _e11555, _e11558)), 0.045f, 1f);
            let _e11563 = reflect(-(_e1432), _e8524);
            let _e11566 = global.member_29[0u];
            let _e11567 = (_e11566 > 0.5f);
            if _e11567 {
                let _e11569 = global.member_29;
                let _e11576 = ((_e11569.z * _e8524.x) - (_e11569.w * _e8524.z));
                let _e11580 = ((_e11569.w * _e8524.x) + (_e11569.z * _e8524.z));
                let _e11584 = (1.092548f * _e11576);
                local_9 = array<f32, 9>(0.282095f, (0.488603f * _e8524.y), (0.488603f * _e11580), (0.488603f * _e11576), (_e11584 * _e8524.y), ((1.092548f * _e8524.y) * _e11580), (0.315392f * (((3f * _e11580) * _e11580) - 1f)), (_e11584 * _e11580), (0.546274f * ((_e11576 * _e11576) - (_e8524.y * _e8524.y))));
                phi_41412_ = vec3<f32>(0f, 0f, 0f);
                phi_41411_ = 0i;
                loop {
                    let _e11599 = phi_41412_;
                    let _e11601 = phi_41411_;
                    local_135 = _e11599;
                    if (_e11601 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e11605 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e11601, 0i)), 0i);
                        let _e11608 = local_9[_e11601];
                        phi_41412_ = (_e11599 + (_e11605.xyz * _e11608));
                        phi_41411_ = (_e11601 + 1i);
                    }
                }
                let _e11613 = local_135;
                let _e11617 = global.member_29[1u];
                let _e11635 = vec2<f32>(((atan2(((_e11569.z * _e11563.x) - (_e11569.w * _e11563.z)), -(((_e11569.w * _e11563.x) + (_e11569.z * _e11563.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e11563.y, -1f, 1f)) * 0.31830987f));
                let _e11636 = (_e11561 * 5f);
                let _e11638 = min(i32(_e11636), 4i);
                local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11640 = local_7[_e11638];
                let _e11644 = ((_e11635 * vec2<f32>(_e11640.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11645 = floor(_e11644);
                let _e11646 = (_e11644 - _e11645);
                let _e11648 = i32(_e11645.x);
                let _e11650 = i32(_e11645.y);
                phi_41413_ = _e11648;
                if (_e11648 < 0i) {
                    phi_41413_ = (_e11648 + _e11640.z);
                }
                let _e11655 = phi_41413_;
                phi_41414_ = _e11655;
                if (_e11655 >= _e11640.z) {
                    phi_41414_ = (_e11655 - _e11640.z);
                }
                let _e11660 = phi_41414_;
                let _e11661 = (_e11660 + 1i);
                let _e11663 = select(_e11661, 0i, (_e11661 == _e11640.z));
                let _e11667 = min((_e11650 + 1i), (_e11640.w - 1i));
                let _e11668 = max(_e11650, 0i);
                let _e11669 = _e11640.xy;
                let _e11672 = textureLoad(global_6, (_e11669 + vec2<i32>(_e11660, _e11668)), 0i);
                let _e11676 = textureLoad(global_6, (_e11669 + vec2<i32>(_e11663, _e11668)), 0i);
                let _e11680 = textureLoad(global_6, (_e11669 + vec2<i32>(_e11660, _e11667)), 0i);
                let _e11684 = textureLoad(global_6, (_e11669 + vec2<i32>(_e11663, _e11667)), 0i);
                let _e11687 = vec3(_e11646.x);
                local_8 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11695 = local_8[(_e11638 + 1i)];
                let _e11699 = ((_e11635 * vec2<f32>(_e11695.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11700 = floor(_e11699);
                let _e11701 = (_e11699 - _e11700);
                let _e11703 = i32(_e11700.x);
                let _e11705 = i32(_e11700.y);
                phi_41420_ = _e11703;
                if (_e11703 < 0i) {
                    phi_41420_ = (_e11703 + _e11695.z);
                }
                let _e11710 = phi_41420_;
                phi_41421_ = _e11710;
                if (_e11710 >= _e11695.z) {
                    phi_41421_ = (_e11710 - _e11695.z);
                }
                let _e11715 = phi_41421_;
                let _e11716 = (_e11715 + 1i);
                let _e11718 = select(_e11716, 0i, (_e11716 == _e11695.z));
                let _e11722 = min((_e11705 + 1i), (_e11695.w - 1i));
                let _e11723 = max(_e11705, 0i);
                let _e11724 = _e11695.xy;
                let _e11727 = textureLoad(global_6, (_e11724 + vec2<i32>(_e11715, _e11723)), 0i);
                let _e11731 = textureLoad(global_6, (_e11724 + vec2<i32>(_e11718, _e11723)), 0i);
                let _e11735 = textureLoad(global_6, (_e11724 + vec2<i32>(_e11715, _e11722)), 0i);
                let _e11739 = textureLoad(global_6, (_e11724 + vec2<i32>(_e11718, _e11722)), 0i);
                let _e11742 = vec3(_e11701.x);
                phi_41437_ = (mix(mix(mix(_e11672.xyz, _e11676.xyz, _e11687), mix(_e11680.xyz, _e11684.xyz, _e11687), vec3(_e11646.y)), mix(mix(_e11727.xyz, _e11731.xyz, _e11742), mix(_e11735.xyz, _e11739.xyz, _e11742), vec3(_e11701.y)), vec3((_e11636 - f32(_e11638)))) * _e11617);
                phi_41427_ = (max(_e11613, vec3<f32>(0f, 0f, 0f)) * _e11617);
            } else {
                let _e11754 = global.member_9;
                let _e11755 = _e11754.xyz;
                let _e11757 = global.member_8;
                let _e11758 = _e11757.xyz;
                let _e11766 = global.member_8[3u];
                let _e11767 = (mix(_e11755, _e11758, vec3(((_e8524.y * 0.5f) + 0.5f))) * _e11766);
                phi_41437_ = mix((mix(_e11755, _e11758, vec3(((_e11563.y * 0.5f) + 0.5f))) * _e11766), _e11767, vec3(_e11561));
                phi_41427_ = _e11767;
            }
            let _e11777 = phi_41437_;
            let _e11779 = phi_41427_;
            let _e11782 = global.member_34[1u];
            phi_41528_ = _e11779;
            if (_e11782 > 0.5f) {
                let _e11787 = global.member_34[0u];
                phi_41435_ = _e11779;
                phi_41434_ = 0i;
                loop {
                    let _e11790 = phi_41435_;
                    let _e11792 = phi_41434_;
                    local_171 = _e11790;
                    if (_e11792 < i32(_e11782)) {
                        let _e11795 = (8i * (i32(_e11787) + _e11792));
                        let _e11799 = global_5.member[(_e11795 + 3i)];
                        let _e11800 = bitcast<vec4<f32>>(_e11799);
                        let _e11803 = global_5.member[_e11795];
                        let _e11804 = bitcast<vec4<f32>>(_e11803);
                        let _e11808 = global_5.member[(_e11795 + 1i)];
                        let _e11809 = bitcast<vec4<f32>>(_e11808);
                        let _e11813 = global_5.member[(_e11795 + 2i)];
                        let _e11814 = bitcast<vec4<f32>>(_e11813);
                        let _e11815 = _e11804.xyz;
                        let _e11819 = _e11809.xyz;
                        let _e11823 = _e11814.xyz;
                        let _e11827 = vec3<f32>((dot(_e11815, _e1430) + _e11804.w), (dot(_e11819, _e1430) + _e11809.w), (dot(_e11823, _e1430) + _e11814.w));
                        let _e11828 = _e11800.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e11832 = (_e11828 - abs(_e11827));
                                let _e11837 = min(_e11832.x, min(_e11832.y, _e11832.z));
                                if (_e11837 <= 0f) {
                                    phi_41650_ = 0f;
                                    break;
                                }
                                if (_e11800.w <= 0f) {
                                    phi_41650_ = 1f;
                                    break;
                                }
                                let _e11841 = min((_e11837 / _e11800.w), 1f);
                                phi_41650_ = ((_e11841 * _e11841) * (3f - (2f * _e11841)));
                                break;
                            }
                        }
                        let _e11847 = phi_41650_;
                        if (_e11847 <= 0f) {
                            phi_43541_ = _e11790;
                            continue;
                        }
                        let _e11852 = global_5.member[(_e11795 + 4i)];
                        let _e11854 = bitcast<vec4<f32>>(_e11852).xyz;
                        let _e11858 = global_5.member[(_e11795 + 5i)];
                        let _e11859 = bitcast<vec4<f32>>(_e11858);
                        let _e11864 = global_5.member[(_e11795 + 6i)][0u];
                        let _e11865 = bitcast<i32>(_e11864);
                        let _e11866 = dot(_e11815, _e8524);
                        let _e11867 = dot(_e11819, _e8524);
                        let _e11868 = dot(_e11823, _e8524);
                        let _e11869 = vec3<f32>(_e11866, _e11867, _e11868);
                        let _e11875 = ((_e1430 + (_e8524 * _e11859.x)) + (_e1432 * _e11859.y));
                        let _e11890 = clamp(((((vec3<f32>((dot(_e11815, _e11875) + _e11804.w), (dot(_e11819, _e11875) + _e11809.w), (dot(_e11823, _e11875) + _e11814.w)) + _e11828) / max((_e11828 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e11854) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e11854 - vec3<f32>(1f, 1f, 1f)));
                        let _e11891 = vec3<i32>(_e11854);
                        let _e11895 = min(vec3<i32>(_e11890), max((_e11891 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e11897 = (_e11890 - vec3<f32>(_e11895));
                        let _e11898 = (0.488603f * _e11867);
                        let _e11899 = (0.488603f * _e11868);
                        let _e11900 = (0.488603f * _e11866);
                        let _e11901 = (1.092548f * _e11866);
                        let _e11902 = (_e11901 * _e11867);
                        let _e11904 = ((1.092548f * _e11867) * _e11868);
                        let _e11908 = (0.315392f * (((3f * _e11868) * _e11868) - 1f));
                        let _e11909 = (_e11901 * _e11868);
                        let _e11913 = (0.546274f * ((_e11866 * _e11866) - (_e11867 * _e11867)));
                        let _e11914 = (_e11891 - vec3<i32>(1i, 1i, 1i));
                        let _e11915 = min(_e11895, _e11914);
                        let _e11926 = (_e11865 + ((_e11915.x + (_e11891.x * (_e11915.y + (_e11891.y * _e11915.z)))) * 4i));
                        let _e11927 = (vec3<f32>(1f, 1f, 1f) - _e11897);
                        let _e11934 = ((((((vec3<f32>(_e11915) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11854) * _e11828) * 2f) - _e11828) - _e11827);
                        let _e11940 = (dot((_e11934 * inverseSqrt(max(dot(_e11934, _e11934), 0.0000000001f))), _e11869) + 1f);
                        let _e11943 = (_e11927.x * _e11927.y);
                        let _e11950 = (_e11926 + 3i);
                        let _e11954 = global_5.member[_e11950][1u];
                        let _e11959 = (((_e11943 * _e11927.z) * ((0.25f * (_e11940 * _e11940)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e11954).y > 0.5f)));
                        let _e11962 = global_5.member[_e11926];
                        let _e11966 = global_5.member[(_e11926 + 1i)];
                        let _e11970 = global_5.member[(_e11926 + 2i)];
                        let _e11973 = global_5.member[_e11950];
                        let _e11975 = unpack2x16float(_e11962.x);
                        let _e11977 = unpack2x16float(_e11962.y);
                        let _e11979 = unpack2x16float(_e11962.z);
                        let _e11981 = unpack2x16float(_e11962.w);
                        let _e11983 = unpack2x16float(_e11966.x);
                        let _e11985 = unpack2x16float(_e11966.y);
                        let _e11987 = unpack2x16float(_e11966.z);
                        let _e11989 = unpack2x16float(_e11966.w);
                        let _e11991 = unpack2x16float(_e11970.x);
                        let _e11993 = unpack2x16float(_e11970.y);
                        let _e11995 = unpack2x16float(_e11970.z);
                        let _e11997 = unpack2x16float(_e11970.w);
                        let _e11999 = unpack2x16float(_e11973.x);
                        let _e12055 = ((((((((((vec3<f32>(_e11975.x, _e11975.y, _e11977.x) * 0.282095f) + (vec3<f32>(_e11977.y, _e11979.x, _e11979.y) * _e11898)) + (vec3<f32>(_e11981.x, _e11981.y, _e11983.x) * _e11899)) + (vec3<f32>(_e11983.y, _e11985.x, _e11985.y) * _e11900)) + (vec3<f32>(_e11987.x, _e11987.y, _e11989.x) * _e11902)) + (vec3<f32>(_e11989.y, _e11991.x, _e11991.y) * _e11904)) + (vec3<f32>(_e11993.x, _e11993.y, _e11995.x) * _e11908)) + (vec3<f32>(_e11995.y, _e11997.x, _e11997.y) * _e11909)) + (vec3<f32>(_e11999.x, _e11999.y, unpack2x16float(_e11973.y).x) * _e11913)) * _e11959);
                        let _e12061 = min((_e11895 + vec3<i32>(1i, 0i, 0i)), _e11914);
                        let _e12070 = (_e11865 + ((_e12061.x + (_e11891.x * (_e12061.y + (_e11891.y * _e12061.z)))) * 4i));
                        let _e12077 = ((((((vec3<f32>(_e12061) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11854) * _e11828) * 2f) - _e11828) - _e11827);
                        let _e12083 = (dot((_e12077 * inverseSqrt(max(dot(_e12077, _e12077), 0.0000000001f))), _e11869) + 1f);
                        let _e12085 = (_e11897.x * _e11927.y);
                        let _e12091 = (_e12070 + 3i);
                        let _e12095 = global_5.member[_e12091][1u];
                        let _e12100 = (((_e12085 * _e11927.z) * ((0.25f * (_e12083 * _e12083)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12095).y > 0.5f)));
                        let _e12103 = global_5.member[_e12070];
                        let _e12107 = global_5.member[(_e12070 + 1i)];
                        let _e12111 = global_5.member[(_e12070 + 2i)];
                        let _e12114 = global_5.member[_e12091];
                        let _e12116 = unpack2x16float(_e12103.x);
                        let _e12118 = unpack2x16float(_e12103.y);
                        let _e12120 = unpack2x16float(_e12103.z);
                        let _e12122 = unpack2x16float(_e12103.w);
                        let _e12124 = unpack2x16float(_e12107.x);
                        let _e12126 = unpack2x16float(_e12107.y);
                        let _e12128 = unpack2x16float(_e12107.z);
                        let _e12130 = unpack2x16float(_e12107.w);
                        let _e12132 = unpack2x16float(_e12111.x);
                        let _e12134 = unpack2x16float(_e12111.y);
                        let _e12136 = unpack2x16float(_e12111.z);
                        let _e12138 = unpack2x16float(_e12111.w);
                        let _e12140 = unpack2x16float(_e12114.x);
                        let _e12196 = ((((((((((vec3<f32>(_e12116.x, _e12116.y, _e12118.x) * 0.282095f) + (vec3<f32>(_e12118.y, _e12120.x, _e12120.y) * _e11898)) + (vec3<f32>(_e12122.x, _e12122.y, _e12124.x) * _e11899)) + (vec3<f32>(_e12124.y, _e12126.x, _e12126.y) * _e11900)) + (vec3<f32>(_e12128.x, _e12128.y, _e12130.x) * _e11902)) + (vec3<f32>(_e12130.y, _e12132.x, _e12132.y) * _e11904)) + (vec3<f32>(_e12134.x, _e12134.y, _e12136.x) * _e11908)) + (vec3<f32>(_e12136.y, _e12138.x, _e12138.y) * _e11909)) + (vec3<f32>(_e12140.x, _e12140.y, unpack2x16float(_e12114.y).x) * _e11913)) * _e12100);
                        let _e12203 = min((_e11895 + vec3<i32>(0i, 1i, 0i)), _e11914);
                        let _e12212 = (_e11865 + ((_e12203.x + (_e11891.x * (_e12203.y + (_e11891.y * _e12203.z)))) * 4i));
                        let _e12219 = ((((((vec3<f32>(_e12203) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11854) * _e11828) * 2f) - _e11828) - _e11827);
                        let _e12225 = (dot((_e12219 * inverseSqrt(max(dot(_e12219, _e12219), 0.0000000001f))), _e11869) + 1f);
                        let _e12227 = (_e11927.x * _e11897.y);
                        let _e12233 = (_e12212 + 3i);
                        let _e12237 = global_5.member[_e12233][1u];
                        let _e12242 = (((_e12227 * _e11927.z) * ((0.25f * (_e12225 * _e12225)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12237).y > 0.5f)));
                        let _e12245 = global_5.member[_e12212];
                        let _e12249 = global_5.member[(_e12212 + 1i)];
                        let _e12253 = global_5.member[(_e12212 + 2i)];
                        let _e12256 = global_5.member[_e12233];
                        let _e12258 = unpack2x16float(_e12245.x);
                        let _e12260 = unpack2x16float(_e12245.y);
                        let _e12262 = unpack2x16float(_e12245.z);
                        let _e12264 = unpack2x16float(_e12245.w);
                        let _e12266 = unpack2x16float(_e12249.x);
                        let _e12268 = unpack2x16float(_e12249.y);
                        let _e12270 = unpack2x16float(_e12249.z);
                        let _e12272 = unpack2x16float(_e12249.w);
                        let _e12274 = unpack2x16float(_e12253.x);
                        let _e12276 = unpack2x16float(_e12253.y);
                        let _e12278 = unpack2x16float(_e12253.z);
                        let _e12280 = unpack2x16float(_e12253.w);
                        let _e12282 = unpack2x16float(_e12256.x);
                        let _e12338 = ((((((((((vec3<f32>(_e12258.x, _e12258.y, _e12260.x) * 0.282095f) + (vec3<f32>(_e12260.y, _e12262.x, _e12262.y) * _e11898)) + (vec3<f32>(_e12264.x, _e12264.y, _e12266.x) * _e11899)) + (vec3<f32>(_e12266.y, _e12268.x, _e12268.y) * _e11900)) + (vec3<f32>(_e12270.x, _e12270.y, _e12272.x) * _e11902)) + (vec3<f32>(_e12272.y, _e12274.x, _e12274.y) * _e11904)) + (vec3<f32>(_e12276.x, _e12276.y, _e12278.x) * _e11908)) + (vec3<f32>(_e12278.y, _e12280.x, _e12280.y) * _e11909)) + (vec3<f32>(_e12282.x, _e12282.y, unpack2x16float(_e12256.y).x) * _e11913)) * _e12242);
                        let _e12345 = min((_e11895 + vec3<i32>(1i, 1i, 0i)), _e11914);
                        let _e12354 = (_e11865 + ((_e12345.x + (_e11891.x * (_e12345.y + (_e11891.y * _e12345.z)))) * 4i));
                        let _e12361 = ((((((vec3<f32>(_e12345) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11854) * _e11828) * 2f) - _e11828) - _e11827);
                        let _e12367 = (dot((_e12361 * inverseSqrt(max(dot(_e12361, _e12361), 0.0000000001f))), _e11869) + 1f);
                        let _e12368 = (_e11897.x * _e11897.y);
                        let _e12374 = (_e12354 + 3i);
                        let _e12378 = global_5.member[_e12374][1u];
                        let _e12383 = (((_e12368 * _e11927.z) * ((0.25f * (_e12367 * _e12367)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12378).y > 0.5f)));
                        let _e12386 = global_5.member[_e12354];
                        let _e12390 = global_5.member[(_e12354 + 1i)];
                        let _e12394 = global_5.member[(_e12354 + 2i)];
                        let _e12397 = global_5.member[_e12374];
                        let _e12399 = unpack2x16float(_e12386.x);
                        let _e12401 = unpack2x16float(_e12386.y);
                        let _e12403 = unpack2x16float(_e12386.z);
                        let _e12405 = unpack2x16float(_e12386.w);
                        let _e12407 = unpack2x16float(_e12390.x);
                        let _e12409 = unpack2x16float(_e12390.y);
                        let _e12411 = unpack2x16float(_e12390.z);
                        let _e12413 = unpack2x16float(_e12390.w);
                        let _e12415 = unpack2x16float(_e12394.x);
                        let _e12417 = unpack2x16float(_e12394.y);
                        let _e12419 = unpack2x16float(_e12394.z);
                        let _e12421 = unpack2x16float(_e12394.w);
                        let _e12423 = unpack2x16float(_e12397.x);
                        let _e12479 = ((((((((((vec3<f32>(_e12399.x, _e12399.y, _e12401.x) * 0.282095f) + (vec3<f32>(_e12401.y, _e12403.x, _e12403.y) * _e11898)) + (vec3<f32>(_e12405.x, _e12405.y, _e12407.x) * _e11899)) + (vec3<f32>(_e12407.y, _e12409.x, _e12409.y) * _e11900)) + (vec3<f32>(_e12411.x, _e12411.y, _e12413.x) * _e11902)) + (vec3<f32>(_e12413.y, _e12415.x, _e12415.y) * _e11904)) + (vec3<f32>(_e12417.x, _e12417.y, _e12419.x) * _e11908)) + (vec3<f32>(_e12419.y, _e12421.x, _e12421.y) * _e11909)) + (vec3<f32>(_e12423.x, _e12423.y, unpack2x16float(_e12397.y).x) * _e11913)) * _e12383);
                        let _e12486 = min((_e11895 + vec3<i32>(0i, 0i, 1i)), _e11914);
                        let _e12495 = (_e11865 + ((_e12486.x + (_e11891.x * (_e12486.y + (_e11891.y * _e12486.z)))) * 4i));
                        let _e12502 = ((((((vec3<f32>(_e12486) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11854) * _e11828) * 2f) - _e11828) - _e11827);
                        let _e12508 = (dot((_e12502 * inverseSqrt(max(dot(_e12502, _e12502), 0.0000000001f))), _e11869) + 1f);
                        let _e12515 = (_e12495 + 3i);
                        let _e12519 = global_5.member[_e12515][1u];
                        let _e12524 = (((_e11943 * _e11897.z) * ((0.25f * (_e12508 * _e12508)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12519).y > 0.5f)));
                        let _e12527 = global_5.member[_e12495];
                        let _e12531 = global_5.member[(_e12495 + 1i)];
                        let _e12535 = global_5.member[(_e12495 + 2i)];
                        let _e12538 = global_5.member[_e12515];
                        let _e12540 = unpack2x16float(_e12527.x);
                        let _e12542 = unpack2x16float(_e12527.y);
                        let _e12544 = unpack2x16float(_e12527.z);
                        let _e12546 = unpack2x16float(_e12527.w);
                        let _e12548 = unpack2x16float(_e12531.x);
                        let _e12550 = unpack2x16float(_e12531.y);
                        let _e12552 = unpack2x16float(_e12531.z);
                        let _e12554 = unpack2x16float(_e12531.w);
                        let _e12556 = unpack2x16float(_e12535.x);
                        let _e12558 = unpack2x16float(_e12535.y);
                        let _e12560 = unpack2x16float(_e12535.z);
                        let _e12562 = unpack2x16float(_e12535.w);
                        let _e12564 = unpack2x16float(_e12538.x);
                        let _e12620 = ((((((((((vec3<f32>(_e12540.x, _e12540.y, _e12542.x) * 0.282095f) + (vec3<f32>(_e12542.y, _e12544.x, _e12544.y) * _e11898)) + (vec3<f32>(_e12546.x, _e12546.y, _e12548.x) * _e11899)) + (vec3<f32>(_e12548.y, _e12550.x, _e12550.y) * _e11900)) + (vec3<f32>(_e12552.x, _e12552.y, _e12554.x) * _e11902)) + (vec3<f32>(_e12554.y, _e12556.x, _e12556.y) * _e11904)) + (vec3<f32>(_e12558.x, _e12558.y, _e12560.x) * _e11908)) + (vec3<f32>(_e12560.y, _e12562.x, _e12562.y) * _e11909)) + (vec3<f32>(_e12564.x, _e12564.y, unpack2x16float(_e12538.y).x) * _e11913)) * _e12524);
                        let _e12627 = min((_e11895 + vec3<i32>(1i, 0i, 1i)), _e11914);
                        let _e12636 = (_e11865 + ((_e12627.x + (_e11891.x * (_e12627.y + (_e11891.y * _e12627.z)))) * 4i));
                        let _e12643 = ((((((vec3<f32>(_e12627) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11854) * _e11828) * 2f) - _e11828) - _e11827);
                        let _e12649 = (dot((_e12643 * inverseSqrt(max(dot(_e12643, _e12643), 0.0000000001f))), _e11869) + 1f);
                        let _e12655 = (_e12636 + 3i);
                        let _e12659 = global_5.member[_e12655][1u];
                        let _e12664 = (((_e12085 * _e11897.z) * ((0.25f * (_e12649 * _e12649)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12659).y > 0.5f)));
                        let _e12667 = global_5.member[_e12636];
                        let _e12671 = global_5.member[(_e12636 + 1i)];
                        let _e12675 = global_5.member[(_e12636 + 2i)];
                        let _e12678 = global_5.member[_e12655];
                        let _e12680 = unpack2x16float(_e12667.x);
                        let _e12682 = unpack2x16float(_e12667.y);
                        let _e12684 = unpack2x16float(_e12667.z);
                        let _e12686 = unpack2x16float(_e12667.w);
                        let _e12688 = unpack2x16float(_e12671.x);
                        let _e12690 = unpack2x16float(_e12671.y);
                        let _e12692 = unpack2x16float(_e12671.z);
                        let _e12694 = unpack2x16float(_e12671.w);
                        let _e12696 = unpack2x16float(_e12675.x);
                        let _e12698 = unpack2x16float(_e12675.y);
                        let _e12700 = unpack2x16float(_e12675.z);
                        let _e12702 = unpack2x16float(_e12675.w);
                        let _e12704 = unpack2x16float(_e12678.x);
                        let _e12760 = ((((((((((vec3<f32>(_e12680.x, _e12680.y, _e12682.x) * 0.282095f) + (vec3<f32>(_e12682.y, _e12684.x, _e12684.y) * _e11898)) + (vec3<f32>(_e12686.x, _e12686.y, _e12688.x) * _e11899)) + (vec3<f32>(_e12688.y, _e12690.x, _e12690.y) * _e11900)) + (vec3<f32>(_e12692.x, _e12692.y, _e12694.x) * _e11902)) + (vec3<f32>(_e12694.y, _e12696.x, _e12696.y) * _e11904)) + (vec3<f32>(_e12698.x, _e12698.y, _e12700.x) * _e11908)) + (vec3<f32>(_e12700.y, _e12702.x, _e12702.y) * _e11909)) + (vec3<f32>(_e12704.x, _e12704.y, unpack2x16float(_e12678.y).x) * _e11913)) * _e12664);
                        let _e12767 = min((_e11895 + vec3<i32>(0i, 1i, 1i)), _e11914);
                        let _e12776 = (_e11865 + ((_e12767.x + (_e11891.x * (_e12767.y + (_e11891.y * _e12767.z)))) * 4i));
                        let _e12783 = ((((((vec3<f32>(_e12767) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11854) * _e11828) * 2f) - _e11828) - _e11827);
                        let _e12789 = (dot((_e12783 * inverseSqrt(max(dot(_e12783, _e12783), 0.0000000001f))), _e11869) + 1f);
                        let _e12795 = (_e12776 + 3i);
                        let _e12799 = global_5.member[_e12795][1u];
                        let _e12804 = (((_e12227 * _e11897.z) * ((0.25f * (_e12789 * _e12789)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12799).y > 0.5f)));
                        let _e12807 = global_5.member[_e12776];
                        let _e12811 = global_5.member[(_e12776 + 1i)];
                        let _e12815 = global_5.member[(_e12776 + 2i)];
                        let _e12818 = global_5.member[_e12795];
                        let _e12820 = unpack2x16float(_e12807.x);
                        let _e12822 = unpack2x16float(_e12807.y);
                        let _e12824 = unpack2x16float(_e12807.z);
                        let _e12826 = unpack2x16float(_e12807.w);
                        let _e12828 = unpack2x16float(_e12811.x);
                        let _e12830 = unpack2x16float(_e12811.y);
                        let _e12832 = unpack2x16float(_e12811.z);
                        let _e12834 = unpack2x16float(_e12811.w);
                        let _e12836 = unpack2x16float(_e12815.x);
                        let _e12838 = unpack2x16float(_e12815.y);
                        let _e12840 = unpack2x16float(_e12815.z);
                        let _e12842 = unpack2x16float(_e12815.w);
                        let _e12844 = unpack2x16float(_e12818.x);
                        let _e12900 = ((((((((((vec3<f32>(_e12820.x, _e12820.y, _e12822.x) * 0.282095f) + (vec3<f32>(_e12822.y, _e12824.x, _e12824.y) * _e11898)) + (vec3<f32>(_e12826.x, _e12826.y, _e12828.x) * _e11899)) + (vec3<f32>(_e12828.y, _e12830.x, _e12830.y) * _e11900)) + (vec3<f32>(_e12832.x, _e12832.y, _e12834.x) * _e11902)) + (vec3<f32>(_e12834.y, _e12836.x, _e12836.y) * _e11904)) + (vec3<f32>(_e12838.x, _e12838.y, _e12840.x) * _e11908)) + (vec3<f32>(_e12840.y, _e12842.x, _e12842.y) * _e11909)) + (vec3<f32>(_e12844.x, _e12844.y, unpack2x16float(_e12818.y).x) * _e11913)) * _e12804);
                        let _e12907 = min((_e11895 + vec3<i32>(1i, 1i, 1i)), _e11914);
                        let _e12916 = (_e11865 + ((_e12907.x + (_e11891.x * (_e12907.y + (_e11891.y * _e12907.z)))) * 4i));
                        let _e12923 = ((((((vec3<f32>(_e12907) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e11854) * _e11828) * 2f) - _e11828) - _e11827);
                        let _e12929 = (dot((_e12923 * inverseSqrt(max(dot(_e12923, _e12923), 0.0000000001f))), _e11869) + 1f);
                        let _e12935 = (_e12916 + 3i);
                        let _e12939 = global_5.member[_e12935][1u];
                        let _e12944 = (((_e12368 * _e11897.z) * ((0.25f * (_e12929 * _e12929)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12939).y > 0.5f)));
                        let _e12947 = global_5.member[_e12916];
                        let _e12951 = global_5.member[(_e12916 + 1i)];
                        let _e12955 = global_5.member[(_e12916 + 2i)];
                        let _e12958 = global_5.member[_e12935];
                        let _e12960 = unpack2x16float(_e12947.x);
                        let _e12962 = unpack2x16float(_e12947.y);
                        let _e12964 = unpack2x16float(_e12947.z);
                        let _e12966 = unpack2x16float(_e12947.w);
                        let _e12968 = unpack2x16float(_e12951.x);
                        let _e12970 = unpack2x16float(_e12951.y);
                        let _e12972 = unpack2x16float(_e12951.z);
                        let _e12974 = unpack2x16float(_e12951.w);
                        let _e12976 = unpack2x16float(_e12955.x);
                        let _e12978 = unpack2x16float(_e12955.y);
                        let _e12980 = unpack2x16float(_e12955.z);
                        let _e12982 = unpack2x16float(_e12955.w);
                        let _e12984 = unpack2x16float(_e12958.x);
                        let _e13040 = ((((((((((vec3<f32>(_e12960.x, _e12960.y, _e12962.x) * 0.282095f) + (vec3<f32>(_e12962.y, _e12964.x, _e12964.y) * _e11898)) + (vec3<f32>(_e12966.x, _e12966.y, _e12968.x) * _e11899)) + (vec3<f32>(_e12968.y, _e12970.x, _e12970.y) * _e11900)) + (vec3<f32>(_e12972.x, _e12972.y, _e12974.x) * _e11902)) + (vec3<f32>(_e12974.y, _e12976.x, _e12976.y) * _e11904)) + (vec3<f32>(_e12978.x, _e12978.y, _e12980.x) * _e11908)) + (vec3<f32>(_e12980.y, _e12982.x, _e12982.y) * _e11909)) + (vec3<f32>(_e12984.x, _e12984.y, unpack2x16float(_e12958.y).x) * _e11913)) * _e12944);
                        let _e13045 = (((((((vec4<f32>(_e12055.x, _e12055.y, _e12055.z, _e11959) + vec4<f32>(_e12196.x, _e12196.y, _e12196.z, _e12100)) + vec4<f32>(_e12338.x, _e12338.y, _e12338.z, _e12242)) + vec4<f32>(_e12479.x, _e12479.y, _e12479.z, _e12383)) + vec4<f32>(_e12620.x, _e12620.y, _e12620.z, _e12524)) + vec4<f32>(_e12760.x, _e12760.y, _e12760.z, _e12664)) + vec4<f32>(_e12900.x, _e12900.y, _e12900.z, _e12804)) + vec4<f32>(_e13040.x, _e13040.y, _e13040.z, _e12944));
                        phi_43542_ = _e11790;
                        if (_e13045.w > 0.00001f) {
                            phi_43542_ = mix(_e11790, ((max(_e13045.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e13045.w)) * _e11859.z), vec3(_e11847));
                        }
                        let _e13057 = phi_43542_;
                        phi_43541_ = _e13057;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13059 = phi_43541_;
                        phi_41435_ = _e13059;
                        phi_41434_ = (_e11792 + 1i);
                    }
                }
                let _e15525 = local_171;
                phi_41528_ = _e15525;
            }
            let _e13062 = phi_41528_;
            let _e13065 = global.member_34[0u];
            phi_41549_ = _e11777;
            if (_e13065 > 0.5f) {
                phi_41506_ = vec3<f32>(0f, 0f, 0f);
                phi_41440_ = 0f;
                phi_41439_ = 0i;
                loop {
                    let _e13069 = phi_41506_;
                    let _e13071 = phi_41440_;
                    let _e13073 = phi_41439_;
                    local_136 = _e13071;
                    local_137 = _e13069;
                    if (_e13073 < i32(_e13065)) {
                        if (_e13071 > 0.999f) {
                            break;
                        }
                        let _e13076 = (_e13073 * 8i);
                        let _e13079 = global_5.member[_e13076];
                        let _e13080 = bitcast<vec4<f32>>(_e13079);
                        let _e13084 = global_5.member[(_e13076 + 1i)];
                        let _e13085 = bitcast<vec4<f32>>(_e13084);
                        let _e13089 = global_5.member[(_e13076 + 2i)];
                        let _e13090 = bitcast<vec4<f32>>(_e13089);
                        let _e13091 = _e13080.xyz;
                        let _e13095 = _e13085.xyz;
                        let _e13099 = _e13090.xyz;
                        let _e13103 = vec3<f32>((dot(_e13091, _e1430) + _e13080.w), (dot(_e13095, _e1430) + _e13085.w), (dot(_e13099, _e1430) + _e13090.w));
                        let _e13107 = global_5.member[(_e13076 + 3i)];
                        let _e13108 = bitcast<vec4<f32>>(_e13107);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e13113 = (_e13108.xyz - abs(_e13103));
                                let _e13118 = min(_e13113.x, min(_e13113.y, _e13113.z));
                                if (_e13118 <= 0f) {
                                    phi_41441_ = 0f;
                                    break;
                                }
                                if (_e13108.w <= 0f) {
                                    phi_41441_ = 1f;
                                    break;
                                }
                                let _e13122 = min((_e13118 / _e13108.w), 1f);
                                phi_41441_ = ((_e13122 * _e13122) * (3f - (2f * _e13122)));
                                break;
                            }
                        }
                        let _e13128 = phi_41441_;
                        if (_e13128 <= 0f) {
                            phi_43547_ = _e13069;
                            phi_43546_ = _e13071;
                            continue;
                        }
                        let _e13133 = global_5.member[(_e13076 + 4i)];
                        let _e13134 = bitcast<vec4<f32>>(_e13133);
                        let _e13138 = global_5.member[(_e13076 + 5i)];
                        let _e13139 = bitcast<vec4<f32>>(_e13138);
                        let _e13143 = vec3<f32>(dot(_e13091, _e11563), dot(_e13095, _e11563), dot(_e13099, _e11563));
                        if (_e13134.w > 0.5f) {
                            let _e13146 = _e13134.xyz;
                            let _e13148 = -(_e13146);
                            let _e13149 = clamp(_e13103, _e13148, _e13146);
                            let _e13153 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e13143));
                            let _e13157 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e13148, _e13146, step(vec3<f32>(0f, 0f, 0f), _e13143)) - _e13149) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e13143, _e13153)), _e13153);
                            let _e13166 = ((_e13149 + (_e13143 * max(min(_e13157.x, min(_e13157.y, _e13157.z)), 0f))) - _e13139.xyz);
                            if (dot(_e13166, _e13166) > 0.000000000001f) {
                                phi_41442_ = normalize(_e13166);
                            } else {
                                phi_41442_ = _e13143;
                            }
                            let _e13171 = phi_41442_;
                            phi_41443_ = _e13171;
                        } else {
                            phi_41443_ = _e13143;
                        }
                        let _e13173 = phi_41443_;
                        let _e13178 = global_5.member[(_e13076 + 6i)][0u];
                        let _e13179 = bitcast<i32>(_e13178);
                        let _e13190 = vec2<f32>(((atan2(_e13173.x, -(_e13173.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e13173.y, -1f, 1f)) * 0.31830987f));
                        let _e13191 = (_e11561 * 5f);
                        let _e13193 = min(i32(_e13191), 4i);
                        local_6 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13195 = local_6[_e13193];
                        let _e13197 = (_e13179 + _e13195.x);
                        let _e13201 = ((_e13190 * vec2<f32>(_e13195.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13202 = floor(_e13201);
                        let _e13203 = (_e13201 - _e13202);
                        let _e13205 = i32(_e13202.x);
                        let _e13207 = i32(_e13202.y);
                        phi_41444_ = _e13205;
                        if (_e13205 < 0i) {
                            phi_41444_ = (_e13205 + _e13195.y);
                        }
                        let _e13212 = phi_41444_;
                        phi_41445_ = _e13212;
                        if (_e13212 >= _e13195.y) {
                            phi_41445_ = (_e13212 - _e13195.y);
                        }
                        let _e13217 = phi_41445_;
                        let _e13218 = (_e13217 + 1i);
                        let _e13220 = select(_e13218, 0i, (_e13218 == _e13195.y));
                        let _e13227 = (_e13197 + (max(_e13207, 0i) * _e13195.y));
                        let _e13228 = (_e13227 + _e13217);
                        let _e13233 = global_5.member[(_e13228 >> bitcast<u32>(1i))];
                        if ((_e13228 & 1i) == 0i) {
                            phi_41451_ = _e13233.xy;
                        } else {
                            phi_41451_ = _e13233.zw;
                        }
                        let _e13239 = phi_41451_;
                        let _e13241 = unpack2x16float(_e13239.x);
                        let _e13248 = (_e13227 + _e13220);
                        let _e13253 = global_5.member[(_e13248 >> bitcast<u32>(1i))];
                        if ((_e13248 & 1i) == 0i) {
                            phi_41453_ = _e13253.xy;
                        } else {
                            phi_41453_ = _e13253.zw;
                        }
                        let _e13259 = phi_41453_;
                        let _e13261 = unpack2x16float(_e13259.x);
                        let _e13269 = (_e13197 + (min((_e13207 + 1i), (_e13195.z - 1i)) * _e13195.y));
                        let _e13270 = (_e13269 + _e13217);
                        let _e13275 = global_5.member[(_e13270 >> bitcast<u32>(1i))];
                        if ((_e13270 & 1i) == 0i) {
                            phi_41456_ = _e13275.xy;
                        } else {
                            phi_41456_ = _e13275.zw;
                        }
                        let _e13281 = phi_41456_;
                        let _e13283 = unpack2x16float(_e13281.x);
                        let _e13290 = (_e13269 + _e13220);
                        let _e13295 = global_5.member[(_e13290 >> bitcast<u32>(1i))];
                        if ((_e13290 & 1i) == 0i) {
                            phi_41457_ = _e13295.xy;
                        } else {
                            phi_41457_ = _e13295.zw;
                        }
                        let _e13301 = phi_41457_;
                        let _e13303 = unpack2x16float(_e13301.x);
                        let _e13311 = vec3(_e13203.x);
                        local_5 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13319 = local_5[(_e13193 + 1i)];
                        let _e13321 = (_e13179 + _e13319.x);
                        let _e13325 = ((_e13190 * vec2<f32>(_e13319.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13326 = floor(_e13325);
                        let _e13327 = (_e13325 - _e13326);
                        let _e13329 = i32(_e13326.x);
                        let _e13331 = i32(_e13326.y);
                        phi_41458_ = _e13329;
                        if (_e13329 < 0i) {
                            phi_41458_ = (_e13329 + _e13319.y);
                        }
                        let _e13336 = phi_41458_;
                        phi_41459_ = _e13336;
                        if (_e13336 >= _e13319.y) {
                            phi_41459_ = (_e13336 - _e13319.y);
                        }
                        let _e13341 = phi_41459_;
                        let _e13342 = (_e13341 + 1i);
                        let _e13344 = select(_e13342, 0i, (_e13342 == _e13319.y));
                        let _e13351 = (_e13321 + (max(_e13331, 0i) * _e13319.y));
                        let _e13352 = (_e13351 + _e13341);
                        let _e13357 = global_5.member[(_e13352 >> bitcast<u32>(1i))];
                        if ((_e13352 & 1i) == 0i) {
                            phi_41465_ = _e13357.xy;
                        } else {
                            phi_41465_ = _e13357.zw;
                        }
                        let _e13363 = phi_41465_;
                        let _e13365 = unpack2x16float(_e13363.x);
                        let _e13372 = (_e13351 + _e13344);
                        let _e13377 = global_5.member[(_e13372 >> bitcast<u32>(1i))];
                        if ((_e13372 & 1i) == 0i) {
                            phi_41467_ = _e13377.xy;
                        } else {
                            phi_41467_ = _e13377.zw;
                        }
                        let _e13383 = phi_41467_;
                        let _e13385 = unpack2x16float(_e13383.x);
                        let _e13393 = (_e13321 + (min((_e13331 + 1i), (_e13319.z - 1i)) * _e13319.y));
                        let _e13394 = (_e13393 + _e13341);
                        let _e13399 = global_5.member[(_e13394 >> bitcast<u32>(1i))];
                        if ((_e13394 & 1i) == 0i) {
                            phi_41470_ = _e13399.xy;
                        } else {
                            phi_41470_ = _e13399.zw;
                        }
                        let _e13405 = phi_41470_;
                        let _e13407 = unpack2x16float(_e13405.x);
                        let _e13414 = (_e13393 + _e13344);
                        let _e13419 = global_5.member[(_e13414 >> bitcast<u32>(1i))];
                        if ((_e13414 & 1i) == 0i) {
                            phi_41471_ = _e13419.xy;
                        } else {
                            phi_41471_ = _e13419.zw;
                        }
                        let _e13425 = phi_41471_;
                        let _e13427 = unpack2x16float(_e13425.x);
                        let _e13435 = vec3(_e13327.x);
                        let _e13448 = (_e13128 * (1f - _e13071));
                        phi_43547_ = (_e13069 + ((mix(mix(mix(vec3<f32>(_e13241.x, _e13241.y, unpack2x16float(_e13239.y).x), vec3<f32>(_e13261.x, _e13261.y, unpack2x16float(_e13259.y).x), _e13311), mix(vec3<f32>(_e13283.x, _e13283.y, unpack2x16float(_e13281.y).x), vec3<f32>(_e13303.x, _e13303.y, unpack2x16float(_e13301.y).x), _e13311), vec3(_e13203.y)), mix(mix(vec3<f32>(_e13365.x, _e13365.y, unpack2x16float(_e13363.y).x), vec3<f32>(_e13385.x, _e13385.y, unpack2x16float(_e13383.y).x), _e13435), mix(vec3<f32>(_e13407.x, _e13407.y, unpack2x16float(_e13405.y).x), vec3<f32>(_e13427.x, _e13427.y, unpack2x16float(_e13425.y).x), _e13435), vec3(_e13327.y)), vec3((_e13191 - f32(_e13193)))) * _e13139.w) * _e13448));
                        phi_43546_ = (_e13071 + _e13448);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13453 = phi_43547_;
                        let _e13455 = phi_43546_;
                        phi_41506_ = _e13453;
                        phi_41440_ = _e13455;
                        phi_41439_ = (_e13073 + 1i);
                    }
                }
                let _e13458 = local_136;
                let _e13462 = local_137;
                phi_41549_ = (_e13462 + (_e11777 * (1f - _e13458)));
            }
            let _e13465 = phi_41549_;
            if _e11567 {
                let _e13470 = textureSample(global_8, global_9, (((vec2<f32>(_e8526, _e11561) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_41550_ = _e13470.xy;
            } else {
                let _e13473 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e11561) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_41550_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e13473.x * _e13473.x), exp2((-9.28f * _e8526))) * _e13473.x) + _e13473.y)) + _e13473.zw);
            }
            let _e13486 = phi_41550_;
            let _e13491 = ((_e8530 * _e13486.x) + vec3(_e13486.y));
            let _e13500 = (_e11547 + ((_e13491 * _e13465) * _e2311));
            phi_43005_ = _e13500;
            phi_42368_ = (((_e2217 * (1f - _e4493)) * ((_e11549 * (vec3<f32>(1f, 1f, 1f) - _e8530)) + (((vec3<f32>(1f, 1f, 1f) - _e13491) * _e13062) * _e2311))) + _e13500);
        }
        let _e13504 = phi_43005_;
        let _e13506 = phi_42368_;
        phi_42996_ = _e13504;
        phi_42364_ = _e13506;
    }
    let _e13508 = phi_42996_;
    let _e13510 = phi_42364_;
    let _e13513 = global_10.member_1[1u];
    let _e13517 = global_10.member_5;
    let _e13519 = textureSample(global_32, global_7, _e453);
    let _e13522 = global_30;
    let _e13528 = -(length(_e1431));
    let _e13531 = global.member_7[3u];
    let _e13537 = global.member_9[3u];
    phi_42573_ = (1f - exp((_e13528 * _e13531)));
    if (_e13537 != 0f) {
        let _e13541 = (_e13537 * (_e1430 - _e1429).y);
        if (abs(_e13541) < 0.0001f) {
            phi_42570_ = (1f - (0.5f * _e13541));
        } else {
            phi_42570_ = ((1f - exp(min(-(_e13541), 60f))) / _e13541);
        }
        let _e13552 = phi_42570_;
        let _e13556 = global.member_6[1u];
        let _e13559 = global.member_6[3u];
        phi_42573_ = (1f - exp(((_e13528 * (_e13531 * exp(min((-(_e13537) * (_e13556 - _e13559)), 30f)))) * _e13552)));
    }
    let _e13570 = phi_42573_;
    let _e13572 = global.member_7;
    let _e13578 = global.member_34[2u];
    phi_42991_ = mix((mix(_e13510, _e2217, vec3(_e13513)) + ((_e13517.xyz * _e13519.xyz) * (vec3<f32>(1f, 1f, 1f) + _e13522.yzw))), _e13572.xyz, vec3(_e13570));
    if (_e13578 > 0.5f) {
        let _e13582 = global.member_29[0u];
        if (_e13582 > 0.5f) {
            let _e13585 = global.member_29;
            let _e13592 = ((_e13585.z * _e1422.x) - (_e13585.w * _e1422.z));
            let _e13596 = ((_e13585.w * _e1422.x) + (_e13585.z * _e1422.z));
            let _e13600 = (1.092548f * _e13592);
            local_4 = array<f32, 9>(0.282095f, (0.488603f * _e1422.y), (0.488603f * _e13596), (0.488603f * _e13592), (_e13600 * _e1422.y), ((1.092548f * _e1422.y) * _e13596), (0.315392f * (((3f * _e13596) * _e13596) - 1f)), (_e13600 * _e13596), (0.546274f * ((_e13592 * _e13592) - (_e1422.y * _e1422.y))));
            phi_42778_ = vec3<f32>(0f, 0f, 0f);
            phi_42777_ = 0i;
            loop {
                let _e13615 = phi_42778_;
                let _e13617 = phi_42777_;
                local_138 = _e13615;
                if (_e13617 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e13621 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e13617, 0i)), 0i);
                    let _e13624 = local_4[_e13617];
                    phi_42778_ = (_e13615 + (_e13621.xyz * _e13624));
                    phi_42777_ = (_e13617 + 1i);
                }
            }
            let _e13629 = local_138;
            let _e13633 = global.member_29[1u];
            phi_42779_ = (max(_e13629, vec3<f32>(0f, 0f, 0f)) * _e13633);
        } else {
            let _e13636 = global.member_9;
            let _e13639 = global.member_8;
            let _e13648 = global.member_8[3u];
            phi_42779_ = (mix(_e13636.xyz, _e13639.xyz, vec3(((_e1422.y * 0.5f) + 0.5f))) * _e13648);
        }
        let _e13651 = phi_42779_;
        let _e13654 = global.member_34[1u];
        phi_42784_ = _e13651;
        if (_e13654 > 0.5f) {
            let _e13659 = global.member_34[0u];
            phi_42783_ = _e13651;
            phi_42782_ = 0i;
            loop {
                let _e13662 = phi_42783_;
                let _e13664 = phi_42782_;
                local_172 = _e13662;
                if (_e13664 < i32(_e13654)) {
                    let _e13667 = (8i * (i32(_e13659) + _e13664));
                    let _e13671 = global_5.member[(_e13667 + 3i)];
                    let _e13672 = bitcast<vec4<f32>>(_e13671);
                    let _e13675 = global_5.member[_e13667];
                    let _e13676 = bitcast<vec4<f32>>(_e13675);
                    let _e13680 = global_5.member[(_e13667 + 1i)];
                    let _e13681 = bitcast<vec4<f32>>(_e13680);
                    let _e13685 = global_5.member[(_e13667 + 2i)];
                    let _e13686 = bitcast<vec4<f32>>(_e13685);
                    let _e13687 = _e13676.xyz;
                    let _e13691 = _e13681.xyz;
                    let _e13695 = _e13686.xyz;
                    let _e13699 = vec3<f32>((dot(_e13687, _e1430) + _e13676.w), (dot(_e13691, _e1430) + _e13681.w), (dot(_e13695, _e1430) + _e13686.w));
                    let _e13700 = _e13672.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e13704 = (_e13700 - abs(_e13699));
                            let _e13709 = min(_e13704.x, min(_e13704.y, _e13704.z));
                            if (_e13709 <= 0f) {
                                phi_43314_ = 0f;
                                break;
                            }
                            if (_e13672.w <= 0f) {
                                phi_43314_ = 1f;
                                break;
                            }
                            let _e13713 = min((_e13709 / _e13672.w), 1f);
                            phi_43314_ = ((_e13713 * _e13713) * (3f - (2f * _e13713)));
                            break;
                        }
                    }
                    let _e13719 = phi_43314_;
                    if (_e13719 <= 0f) {
                        phi_43642_ = _e13662;
                        continue;
                    }
                    let _e13724 = global_5.member[(_e13667 + 4i)];
                    let _e13726 = bitcast<vec4<f32>>(_e13724).xyz;
                    let _e13730 = global_5.member[(_e13667 + 5i)];
                    let _e13731 = bitcast<vec4<f32>>(_e13730);
                    let _e13736 = global_5.member[(_e13667 + 6i)][0u];
                    let _e13737 = bitcast<i32>(_e13736);
                    let _e13738 = dot(_e13687, _e1422);
                    let _e13739 = dot(_e13691, _e1422);
                    let _e13740 = dot(_e13695, _e1422);
                    let _e13741 = vec3<f32>(_e13738, _e13739, _e13740);
                    let _e13747 = ((_e1430 + (_e1422 * _e13731.x)) + (_e1432 * _e13731.y));
                    let _e13762 = clamp(((((vec3<f32>((dot(_e13687, _e13747) + _e13676.w), (dot(_e13691, _e13747) + _e13681.w), (dot(_e13695, _e13747) + _e13686.w)) + _e13700) / max((_e13700 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e13726) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e13726 - vec3<f32>(1f, 1f, 1f)));
                    let _e13763 = vec3<i32>(_e13726);
                    let _e13767 = min(vec3<i32>(_e13762), max((_e13763 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e13769 = (_e13762 - vec3<f32>(_e13767));
                    let _e13770 = (0.488603f * _e13739);
                    let _e13771 = (0.488603f * _e13740);
                    let _e13772 = (0.488603f * _e13738);
                    let _e13773 = (1.092548f * _e13738);
                    let _e13774 = (_e13773 * _e13739);
                    let _e13776 = ((1.092548f * _e13739) * _e13740);
                    let _e13780 = (0.315392f * (((3f * _e13740) * _e13740) - 1f));
                    let _e13781 = (_e13773 * _e13740);
                    let _e13785 = (0.546274f * ((_e13738 * _e13738) - (_e13739 * _e13739)));
                    let _e13786 = (_e13763 - vec3<i32>(1i, 1i, 1i));
                    let _e13787 = min(_e13767, _e13786);
                    let _e13798 = (_e13737 + ((_e13787.x + (_e13763.x * (_e13787.y + (_e13763.y * _e13787.z)))) * 4i));
                    let _e13799 = (vec3<f32>(1f, 1f, 1f) - _e13769);
                    let _e13806 = ((((((vec3<f32>(_e13787) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13726) * _e13700) * 2f) - _e13700) - _e13699);
                    let _e13812 = (dot((_e13806 * inverseSqrt(max(dot(_e13806, _e13806), 0.0000000001f))), _e13741) + 1f);
                    let _e13815 = (_e13799.x * _e13799.y);
                    let _e13822 = (_e13798 + 3i);
                    let _e13826 = global_5.member[_e13822][1u];
                    let _e13831 = (((_e13815 * _e13799.z) * ((0.25f * (_e13812 * _e13812)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13826).y > 0.5f)));
                    let _e13834 = global_5.member[_e13798];
                    let _e13838 = global_5.member[(_e13798 + 1i)];
                    let _e13842 = global_5.member[(_e13798 + 2i)];
                    let _e13845 = global_5.member[_e13822];
                    let _e13847 = unpack2x16float(_e13834.x);
                    let _e13849 = unpack2x16float(_e13834.y);
                    let _e13851 = unpack2x16float(_e13834.z);
                    let _e13853 = unpack2x16float(_e13834.w);
                    let _e13855 = unpack2x16float(_e13838.x);
                    let _e13857 = unpack2x16float(_e13838.y);
                    let _e13859 = unpack2x16float(_e13838.z);
                    let _e13861 = unpack2x16float(_e13838.w);
                    let _e13863 = unpack2x16float(_e13842.x);
                    let _e13865 = unpack2x16float(_e13842.y);
                    let _e13867 = unpack2x16float(_e13842.z);
                    let _e13869 = unpack2x16float(_e13842.w);
                    let _e13871 = unpack2x16float(_e13845.x);
                    let _e13927 = ((((((((((vec3<f32>(_e13847.x, _e13847.y, _e13849.x) * 0.282095f) + (vec3<f32>(_e13849.y, _e13851.x, _e13851.y) * _e13770)) + (vec3<f32>(_e13853.x, _e13853.y, _e13855.x) * _e13771)) + (vec3<f32>(_e13855.y, _e13857.x, _e13857.y) * _e13772)) + (vec3<f32>(_e13859.x, _e13859.y, _e13861.x) * _e13774)) + (vec3<f32>(_e13861.y, _e13863.x, _e13863.y) * _e13776)) + (vec3<f32>(_e13865.x, _e13865.y, _e13867.x) * _e13780)) + (vec3<f32>(_e13867.y, _e13869.x, _e13869.y) * _e13781)) + (vec3<f32>(_e13871.x, _e13871.y, unpack2x16float(_e13845.y).x) * _e13785)) * _e13831);
                    let _e13933 = min((_e13767 + vec3<i32>(1i, 0i, 0i)), _e13786);
                    let _e13942 = (_e13737 + ((_e13933.x + (_e13763.x * (_e13933.y + (_e13763.y * _e13933.z)))) * 4i));
                    let _e13949 = ((((((vec3<f32>(_e13933) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13726) * _e13700) * 2f) - _e13700) - _e13699);
                    let _e13955 = (dot((_e13949 * inverseSqrt(max(dot(_e13949, _e13949), 0.0000000001f))), _e13741) + 1f);
                    let _e13957 = (_e13769.x * _e13799.y);
                    let _e13963 = (_e13942 + 3i);
                    let _e13967 = global_5.member[_e13963][1u];
                    let _e13972 = (((_e13957 * _e13799.z) * ((0.25f * (_e13955 * _e13955)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13967).y > 0.5f)));
                    let _e13975 = global_5.member[_e13942];
                    let _e13979 = global_5.member[(_e13942 + 1i)];
                    let _e13983 = global_5.member[(_e13942 + 2i)];
                    let _e13986 = global_5.member[_e13963];
                    let _e13988 = unpack2x16float(_e13975.x);
                    let _e13990 = unpack2x16float(_e13975.y);
                    let _e13992 = unpack2x16float(_e13975.z);
                    let _e13994 = unpack2x16float(_e13975.w);
                    let _e13996 = unpack2x16float(_e13979.x);
                    let _e13998 = unpack2x16float(_e13979.y);
                    let _e14000 = unpack2x16float(_e13979.z);
                    let _e14002 = unpack2x16float(_e13979.w);
                    let _e14004 = unpack2x16float(_e13983.x);
                    let _e14006 = unpack2x16float(_e13983.y);
                    let _e14008 = unpack2x16float(_e13983.z);
                    let _e14010 = unpack2x16float(_e13983.w);
                    let _e14012 = unpack2x16float(_e13986.x);
                    let _e14068 = ((((((((((vec3<f32>(_e13988.x, _e13988.y, _e13990.x) * 0.282095f) + (vec3<f32>(_e13990.y, _e13992.x, _e13992.y) * _e13770)) + (vec3<f32>(_e13994.x, _e13994.y, _e13996.x) * _e13771)) + (vec3<f32>(_e13996.y, _e13998.x, _e13998.y) * _e13772)) + (vec3<f32>(_e14000.x, _e14000.y, _e14002.x) * _e13774)) + (vec3<f32>(_e14002.y, _e14004.x, _e14004.y) * _e13776)) + (vec3<f32>(_e14006.x, _e14006.y, _e14008.x) * _e13780)) + (vec3<f32>(_e14008.y, _e14010.x, _e14010.y) * _e13781)) + (vec3<f32>(_e14012.x, _e14012.y, unpack2x16float(_e13986.y).x) * _e13785)) * _e13972);
                    let _e14075 = min((_e13767 + vec3<i32>(0i, 1i, 0i)), _e13786);
                    let _e14084 = (_e13737 + ((_e14075.x + (_e13763.x * (_e14075.y + (_e13763.y * _e14075.z)))) * 4i));
                    let _e14091 = ((((((vec3<f32>(_e14075) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13726) * _e13700) * 2f) - _e13700) - _e13699);
                    let _e14097 = (dot((_e14091 * inverseSqrt(max(dot(_e14091, _e14091), 0.0000000001f))), _e13741) + 1f);
                    let _e14099 = (_e13799.x * _e13769.y);
                    let _e14105 = (_e14084 + 3i);
                    let _e14109 = global_5.member[_e14105][1u];
                    let _e14114 = (((_e14099 * _e13799.z) * ((0.25f * (_e14097 * _e14097)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14109).y > 0.5f)));
                    let _e14117 = global_5.member[_e14084];
                    let _e14121 = global_5.member[(_e14084 + 1i)];
                    let _e14125 = global_5.member[(_e14084 + 2i)];
                    let _e14128 = global_5.member[_e14105];
                    let _e14130 = unpack2x16float(_e14117.x);
                    let _e14132 = unpack2x16float(_e14117.y);
                    let _e14134 = unpack2x16float(_e14117.z);
                    let _e14136 = unpack2x16float(_e14117.w);
                    let _e14138 = unpack2x16float(_e14121.x);
                    let _e14140 = unpack2x16float(_e14121.y);
                    let _e14142 = unpack2x16float(_e14121.z);
                    let _e14144 = unpack2x16float(_e14121.w);
                    let _e14146 = unpack2x16float(_e14125.x);
                    let _e14148 = unpack2x16float(_e14125.y);
                    let _e14150 = unpack2x16float(_e14125.z);
                    let _e14152 = unpack2x16float(_e14125.w);
                    let _e14154 = unpack2x16float(_e14128.x);
                    let _e14210 = ((((((((((vec3<f32>(_e14130.x, _e14130.y, _e14132.x) * 0.282095f) + (vec3<f32>(_e14132.y, _e14134.x, _e14134.y) * _e13770)) + (vec3<f32>(_e14136.x, _e14136.y, _e14138.x) * _e13771)) + (vec3<f32>(_e14138.y, _e14140.x, _e14140.y) * _e13772)) + (vec3<f32>(_e14142.x, _e14142.y, _e14144.x) * _e13774)) + (vec3<f32>(_e14144.y, _e14146.x, _e14146.y) * _e13776)) + (vec3<f32>(_e14148.x, _e14148.y, _e14150.x) * _e13780)) + (vec3<f32>(_e14150.y, _e14152.x, _e14152.y) * _e13781)) + (vec3<f32>(_e14154.x, _e14154.y, unpack2x16float(_e14128.y).x) * _e13785)) * _e14114);
                    let _e14217 = min((_e13767 + vec3<i32>(1i, 1i, 0i)), _e13786);
                    let _e14226 = (_e13737 + ((_e14217.x + (_e13763.x * (_e14217.y + (_e13763.y * _e14217.z)))) * 4i));
                    let _e14233 = ((((((vec3<f32>(_e14217) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13726) * _e13700) * 2f) - _e13700) - _e13699);
                    let _e14239 = (dot((_e14233 * inverseSqrt(max(dot(_e14233, _e14233), 0.0000000001f))), _e13741) + 1f);
                    let _e14240 = (_e13769.x * _e13769.y);
                    let _e14246 = (_e14226 + 3i);
                    let _e14250 = global_5.member[_e14246][1u];
                    let _e14255 = (((_e14240 * _e13799.z) * ((0.25f * (_e14239 * _e14239)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14250).y > 0.5f)));
                    let _e14258 = global_5.member[_e14226];
                    let _e14262 = global_5.member[(_e14226 + 1i)];
                    let _e14266 = global_5.member[(_e14226 + 2i)];
                    let _e14269 = global_5.member[_e14246];
                    let _e14271 = unpack2x16float(_e14258.x);
                    let _e14273 = unpack2x16float(_e14258.y);
                    let _e14275 = unpack2x16float(_e14258.z);
                    let _e14277 = unpack2x16float(_e14258.w);
                    let _e14279 = unpack2x16float(_e14262.x);
                    let _e14281 = unpack2x16float(_e14262.y);
                    let _e14283 = unpack2x16float(_e14262.z);
                    let _e14285 = unpack2x16float(_e14262.w);
                    let _e14287 = unpack2x16float(_e14266.x);
                    let _e14289 = unpack2x16float(_e14266.y);
                    let _e14291 = unpack2x16float(_e14266.z);
                    let _e14293 = unpack2x16float(_e14266.w);
                    let _e14295 = unpack2x16float(_e14269.x);
                    let _e14351 = ((((((((((vec3<f32>(_e14271.x, _e14271.y, _e14273.x) * 0.282095f) + (vec3<f32>(_e14273.y, _e14275.x, _e14275.y) * _e13770)) + (vec3<f32>(_e14277.x, _e14277.y, _e14279.x) * _e13771)) + (vec3<f32>(_e14279.y, _e14281.x, _e14281.y) * _e13772)) + (vec3<f32>(_e14283.x, _e14283.y, _e14285.x) * _e13774)) + (vec3<f32>(_e14285.y, _e14287.x, _e14287.y) * _e13776)) + (vec3<f32>(_e14289.x, _e14289.y, _e14291.x) * _e13780)) + (vec3<f32>(_e14291.y, _e14293.x, _e14293.y) * _e13781)) + (vec3<f32>(_e14295.x, _e14295.y, unpack2x16float(_e14269.y).x) * _e13785)) * _e14255);
                    let _e14358 = min((_e13767 + vec3<i32>(0i, 0i, 1i)), _e13786);
                    let _e14367 = (_e13737 + ((_e14358.x + (_e13763.x * (_e14358.y + (_e13763.y * _e14358.z)))) * 4i));
                    let _e14374 = ((((((vec3<f32>(_e14358) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13726) * _e13700) * 2f) - _e13700) - _e13699);
                    let _e14380 = (dot((_e14374 * inverseSqrt(max(dot(_e14374, _e14374), 0.0000000001f))), _e13741) + 1f);
                    let _e14387 = (_e14367 + 3i);
                    let _e14391 = global_5.member[_e14387][1u];
                    let _e14396 = (((_e13815 * _e13769.z) * ((0.25f * (_e14380 * _e14380)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14391).y > 0.5f)));
                    let _e14399 = global_5.member[_e14367];
                    let _e14403 = global_5.member[(_e14367 + 1i)];
                    let _e14407 = global_5.member[(_e14367 + 2i)];
                    let _e14410 = global_5.member[_e14387];
                    let _e14412 = unpack2x16float(_e14399.x);
                    let _e14414 = unpack2x16float(_e14399.y);
                    let _e14416 = unpack2x16float(_e14399.z);
                    let _e14418 = unpack2x16float(_e14399.w);
                    let _e14420 = unpack2x16float(_e14403.x);
                    let _e14422 = unpack2x16float(_e14403.y);
                    let _e14424 = unpack2x16float(_e14403.z);
                    let _e14426 = unpack2x16float(_e14403.w);
                    let _e14428 = unpack2x16float(_e14407.x);
                    let _e14430 = unpack2x16float(_e14407.y);
                    let _e14432 = unpack2x16float(_e14407.z);
                    let _e14434 = unpack2x16float(_e14407.w);
                    let _e14436 = unpack2x16float(_e14410.x);
                    let _e14492 = ((((((((((vec3<f32>(_e14412.x, _e14412.y, _e14414.x) * 0.282095f) + (vec3<f32>(_e14414.y, _e14416.x, _e14416.y) * _e13770)) + (vec3<f32>(_e14418.x, _e14418.y, _e14420.x) * _e13771)) + (vec3<f32>(_e14420.y, _e14422.x, _e14422.y) * _e13772)) + (vec3<f32>(_e14424.x, _e14424.y, _e14426.x) * _e13774)) + (vec3<f32>(_e14426.y, _e14428.x, _e14428.y) * _e13776)) + (vec3<f32>(_e14430.x, _e14430.y, _e14432.x) * _e13780)) + (vec3<f32>(_e14432.y, _e14434.x, _e14434.y) * _e13781)) + (vec3<f32>(_e14436.x, _e14436.y, unpack2x16float(_e14410.y).x) * _e13785)) * _e14396);
                    let _e14499 = min((_e13767 + vec3<i32>(1i, 0i, 1i)), _e13786);
                    let _e14508 = (_e13737 + ((_e14499.x + (_e13763.x * (_e14499.y + (_e13763.y * _e14499.z)))) * 4i));
                    let _e14515 = ((((((vec3<f32>(_e14499) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13726) * _e13700) * 2f) - _e13700) - _e13699);
                    let _e14521 = (dot((_e14515 * inverseSqrt(max(dot(_e14515, _e14515), 0.0000000001f))), _e13741) + 1f);
                    let _e14527 = (_e14508 + 3i);
                    let _e14531 = global_5.member[_e14527][1u];
                    let _e14536 = (((_e13957 * _e13769.z) * ((0.25f * (_e14521 * _e14521)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14531).y > 0.5f)));
                    let _e14539 = global_5.member[_e14508];
                    let _e14543 = global_5.member[(_e14508 + 1i)];
                    let _e14547 = global_5.member[(_e14508 + 2i)];
                    let _e14550 = global_5.member[_e14527];
                    let _e14552 = unpack2x16float(_e14539.x);
                    let _e14554 = unpack2x16float(_e14539.y);
                    let _e14556 = unpack2x16float(_e14539.z);
                    let _e14558 = unpack2x16float(_e14539.w);
                    let _e14560 = unpack2x16float(_e14543.x);
                    let _e14562 = unpack2x16float(_e14543.y);
                    let _e14564 = unpack2x16float(_e14543.z);
                    let _e14566 = unpack2x16float(_e14543.w);
                    let _e14568 = unpack2x16float(_e14547.x);
                    let _e14570 = unpack2x16float(_e14547.y);
                    let _e14572 = unpack2x16float(_e14547.z);
                    let _e14574 = unpack2x16float(_e14547.w);
                    let _e14576 = unpack2x16float(_e14550.x);
                    let _e14632 = ((((((((((vec3<f32>(_e14552.x, _e14552.y, _e14554.x) * 0.282095f) + (vec3<f32>(_e14554.y, _e14556.x, _e14556.y) * _e13770)) + (vec3<f32>(_e14558.x, _e14558.y, _e14560.x) * _e13771)) + (vec3<f32>(_e14560.y, _e14562.x, _e14562.y) * _e13772)) + (vec3<f32>(_e14564.x, _e14564.y, _e14566.x) * _e13774)) + (vec3<f32>(_e14566.y, _e14568.x, _e14568.y) * _e13776)) + (vec3<f32>(_e14570.x, _e14570.y, _e14572.x) * _e13780)) + (vec3<f32>(_e14572.y, _e14574.x, _e14574.y) * _e13781)) + (vec3<f32>(_e14576.x, _e14576.y, unpack2x16float(_e14550.y).x) * _e13785)) * _e14536);
                    let _e14639 = min((_e13767 + vec3<i32>(0i, 1i, 1i)), _e13786);
                    let _e14648 = (_e13737 + ((_e14639.x + (_e13763.x * (_e14639.y + (_e13763.y * _e14639.z)))) * 4i));
                    let _e14655 = ((((((vec3<f32>(_e14639) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13726) * _e13700) * 2f) - _e13700) - _e13699);
                    let _e14661 = (dot((_e14655 * inverseSqrt(max(dot(_e14655, _e14655), 0.0000000001f))), _e13741) + 1f);
                    let _e14667 = (_e14648 + 3i);
                    let _e14671 = global_5.member[_e14667][1u];
                    let _e14676 = (((_e14099 * _e13769.z) * ((0.25f * (_e14661 * _e14661)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14671).y > 0.5f)));
                    let _e14679 = global_5.member[_e14648];
                    let _e14683 = global_5.member[(_e14648 + 1i)];
                    let _e14687 = global_5.member[(_e14648 + 2i)];
                    let _e14690 = global_5.member[_e14667];
                    let _e14692 = unpack2x16float(_e14679.x);
                    let _e14694 = unpack2x16float(_e14679.y);
                    let _e14696 = unpack2x16float(_e14679.z);
                    let _e14698 = unpack2x16float(_e14679.w);
                    let _e14700 = unpack2x16float(_e14683.x);
                    let _e14702 = unpack2x16float(_e14683.y);
                    let _e14704 = unpack2x16float(_e14683.z);
                    let _e14706 = unpack2x16float(_e14683.w);
                    let _e14708 = unpack2x16float(_e14687.x);
                    let _e14710 = unpack2x16float(_e14687.y);
                    let _e14712 = unpack2x16float(_e14687.z);
                    let _e14714 = unpack2x16float(_e14687.w);
                    let _e14716 = unpack2x16float(_e14690.x);
                    let _e14772 = ((((((((((vec3<f32>(_e14692.x, _e14692.y, _e14694.x) * 0.282095f) + (vec3<f32>(_e14694.y, _e14696.x, _e14696.y) * _e13770)) + (vec3<f32>(_e14698.x, _e14698.y, _e14700.x) * _e13771)) + (vec3<f32>(_e14700.y, _e14702.x, _e14702.y) * _e13772)) + (vec3<f32>(_e14704.x, _e14704.y, _e14706.x) * _e13774)) + (vec3<f32>(_e14706.y, _e14708.x, _e14708.y) * _e13776)) + (vec3<f32>(_e14710.x, _e14710.y, _e14712.x) * _e13780)) + (vec3<f32>(_e14712.y, _e14714.x, _e14714.y) * _e13781)) + (vec3<f32>(_e14716.x, _e14716.y, unpack2x16float(_e14690.y).x) * _e13785)) * _e14676);
                    let _e14779 = min((_e13767 + vec3<i32>(1i, 1i, 1i)), _e13786);
                    let _e14788 = (_e13737 + ((_e14779.x + (_e13763.x * (_e14779.y + (_e13763.y * _e14779.z)))) * 4i));
                    let _e14795 = ((((((vec3<f32>(_e14779) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13726) * _e13700) * 2f) - _e13700) - _e13699);
                    let _e14801 = (dot((_e14795 * inverseSqrt(max(dot(_e14795, _e14795), 0.0000000001f))), _e13741) + 1f);
                    let _e14807 = (_e14788 + 3i);
                    let _e14811 = global_5.member[_e14807][1u];
                    let _e14816 = (((_e14240 * _e13769.z) * ((0.25f * (_e14801 * _e14801)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14811).y > 0.5f)));
                    let _e14819 = global_5.member[_e14788];
                    let _e14823 = global_5.member[(_e14788 + 1i)];
                    let _e14827 = global_5.member[(_e14788 + 2i)];
                    let _e14830 = global_5.member[_e14807];
                    let _e14832 = unpack2x16float(_e14819.x);
                    let _e14834 = unpack2x16float(_e14819.y);
                    let _e14836 = unpack2x16float(_e14819.z);
                    let _e14838 = unpack2x16float(_e14819.w);
                    let _e14840 = unpack2x16float(_e14823.x);
                    let _e14842 = unpack2x16float(_e14823.y);
                    let _e14844 = unpack2x16float(_e14823.z);
                    let _e14846 = unpack2x16float(_e14823.w);
                    let _e14848 = unpack2x16float(_e14827.x);
                    let _e14850 = unpack2x16float(_e14827.y);
                    let _e14852 = unpack2x16float(_e14827.z);
                    let _e14854 = unpack2x16float(_e14827.w);
                    let _e14856 = unpack2x16float(_e14830.x);
                    let _e14912 = ((((((((((vec3<f32>(_e14832.x, _e14832.y, _e14834.x) * 0.282095f) + (vec3<f32>(_e14834.y, _e14836.x, _e14836.y) * _e13770)) + (vec3<f32>(_e14838.x, _e14838.y, _e14840.x) * _e13771)) + (vec3<f32>(_e14840.y, _e14842.x, _e14842.y) * _e13772)) + (vec3<f32>(_e14844.x, _e14844.y, _e14846.x) * _e13774)) + (vec3<f32>(_e14846.y, _e14848.x, _e14848.y) * _e13776)) + (vec3<f32>(_e14850.x, _e14850.y, _e14852.x) * _e13780)) + (vec3<f32>(_e14852.y, _e14854.x, _e14854.y) * _e13781)) + (vec3<f32>(_e14856.x, _e14856.y, unpack2x16float(_e14830.y).x) * _e13785)) * _e14816);
                    let _e14917 = (((((((vec4<f32>(_e13927.x, _e13927.y, _e13927.z, _e13831) + vec4<f32>(_e14068.x, _e14068.y, _e14068.z, _e13972)) + vec4<f32>(_e14210.x, _e14210.y, _e14210.z, _e14114)) + vec4<f32>(_e14351.x, _e14351.y, _e14351.z, _e14255)) + vec4<f32>(_e14492.x, _e14492.y, _e14492.z, _e14396)) + vec4<f32>(_e14632.x, _e14632.y, _e14632.z, _e14536)) + vec4<f32>(_e14772.x, _e14772.y, _e14772.z, _e14676)) + vec4<f32>(_e14912.x, _e14912.y, _e14912.z, _e14816));
                    phi_43643_ = _e13662;
                    if (_e14917.w > 0.00001f) {
                        phi_43643_ = mix(_e13662, ((max(_e14917.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e14917.w)) * _e13731.z), vec3(_e13719));
                    }
                    let _e14929 = phi_43643_;
                    phi_43642_ = _e14929;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e14931 = phi_43642_;
                    phi_42783_ = _e14931;
                    phi_42782_ = (_e13664 + 1i);
                }
            }
            let _e15567 = local_172;
            phi_42784_ = _e15567;
        }
        let _e14934 = phi_42784_;
        phi_42991_ = (_e14934 * _e2311);
    }
    let _e14937 = phi_42991_;
    let _e14940 = global.member_33[3u];
    phi_43020_ = _e14937;
    if (_e14940 > 0.5f) {
        phi_43020_ = (_e14937 / (vec3<f32>(1f, 1f, 1f) + _e14937));
    }
    let _e14945 = phi_43020_;
    let _e14948 = global_24.member_1[3u];
    let _e14949 = (_e14948 > 0.5f);
    phi_7671_ = _e14949;
    if _e14949 {
        phi_7671_ = (_e14940 < 0.5f);
    }
    let _e14952 = phi_7671_;
    phi_43021_ = ((_e621 * _e624) * _e611.w);
    if _e14952 {
        phi_43021_ = (-1f - max(dot((_e13508 * (1f - _e13570)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e14959 = phi_43021_;
    global_33 = vec4<f32>(_e14945.x, _e14945.y, _e14945.z, _e14959);
    let _e14964 = global_35;
    let _e14965 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e14965.w <= 0f) {
                phi_43313_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_43313_ = (((_e14965.xy / vec2(_e14965.w)) - (_e14964.xy / vec2(_e14964.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e14979 = phi_43313_;
    global_34 = _e14979;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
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
    global_30 = param_11;
    global_35 = param_12;
    global_36 = param_13;
    function_();
    let _e30 = global_33;
    let _e31 = global_34;
    return FragmentOutput(_e30, _e31);
}
