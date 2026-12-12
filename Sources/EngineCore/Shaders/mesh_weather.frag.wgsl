// Generated from mesh_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 1068ce17ada37698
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
    var phi_28092_: vec2<f32>;
    var phi_28093_: vec2<f32>;
    var phi_28094_: vec2<f32>;
    var phi_28095_: vec2<f32>;
    var phi_28096_: vec2<f32>;
    var phi_28097_: vec2<f32>;
    var phi_28098_: vec2<f32>;
    var phi_28099_: vec2<f32>;
    var phi_28100_: vec2<f32>;
    var phi_28101_: vec4<f32>;
    var phi_28102_: vec4<f32>;
    var phi_28103_: vec4<f32>;
    var phi_28274_: vec4<f32>;
    var phi_28252_: vec2<f32>;
    var phi_28225_: vec4<f32>;
    var phi_28205_: vec2<f32>;
    var phi_28180_: vec4<f32>;
    var phi_28161_: vec2<f32>;
    var phi_28142_: vec3<f32>;
    var phi_28122_: vec3<f32>;
    var phi_28104_: vec4<f32>;
    var phi_28107_: vec3<f32>;
    var phi_28105_: f32;
    var local_28: vec3<f32>;
    var phi_29276_: vec2<f32>;
    var phi_29191_: f32;
    var phi_28302_: vec3<f32>;
    var phi_28110_: vec3<f32>;
    var phi_28137_: vec3<f32>;
    var phi_29063_: vec4<f32>;
    var phi_28119_: vec3<f32>;
    var phi_28111_: vec3<f32>;
    var phi_28192_: vec2<f32>;
    var phi_28193_: vec3<f32>;
    var phi_28243_: vec3<f32>;
    var phi_28236_: vec2<f32>;
    var phi_28237_: vec3<f32>;
    var phi_28292_: vec3<f32>;
    var phi_28285_: vec2<f32>;
    var phi_28286_: vec3<f32>;
    var phi_28293_: vec3<f32>;
    var phi_28113_: vec2<f32>;
    var phi_28114_: vec3<f32>;
    var phi_28296_: vec3<f32>;
    var phi_28295_: vec3<f32>;
    var phi_28294_: vec3<f32>;
    var phi_8939_: bool;
    var phi_8946_: bool;
    var phi_8953_: bool;
    var phi_28315_: i32;
    var phi_28316_: f32;
    var phi_28323_: vec2<f32>;
    var phi_28322_: i32;
    var local_29: vec2<f32>;
    var phi_28324_: vec2<f32>;
    var phi_28332_: vec3<f32>;
    var phi_28333_: vec3<f32>;
    var phi_28348_: vec3<f32>;
    var phi_28345_: vec3<f32>;
    var phi_29573_: f32;
    var phi_29476_: f32;
    var phi_29375_: f32;
    var phi_28347_: vec3<f32>;
    var phi_28344_: vec3<f32>;
    var phi_28349_: f32;
    var phi_5981_: bool;
    var phi_28461_: vec3<f32>;
    var phi_28352_: i32;
    var phi_9992_: bool;
    var local_30: i32;
    var local_31: i32;
    var phi_28354_: f32;
    var local_32: i32;
    var local_33: i32;
    var phi_10182_: bool;
    var phi_10189_: bool;
    var phi_10196_: bool;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: f32;
    var phi_28371_: vec2<f32>;
    var phi_28369_: f32;
    var phi_28368_: f32;
    var phi_28367_: i32;
    var local_38: f32;
    var local_39: f32;
    var phi_28359_: f32;
    var phi_28356_: i32;
    var phi_28365_: f32;
    var phi_28362_: i32;
    var local_40: f32;
    var phi_28366_: f32;
    var phi_28370_: f32;
    var phi_28372_: f32;
    var local_41: i32;
    var local_42: i32;
    var local_43: i32;
    var local_44: bool;
    var phi_28383_: f32;
    var phi_10668_: bool;
    var phi_10675_: bool;
    var phi_10682_: bool;
    var local_45: f32;
    var phi_28401_: vec2<f32>;
    var phi_28399_: f32;
    var phi_28398_: f32;
    var phi_28397_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_28389_: f32;
    var phi_28386_: i32;
    var phi_28395_: f32;
    var phi_28392_: i32;
    var local_48: f32;
    var phi_28396_: f32;
    var phi_28400_: f32;
    var phi_28402_: f32;
    var phi_28428_: f32;
    var phi_28425_: vec3<f32>;
    var phi_28427_: f32;
    var phi_28424_: vec3<f32>;
    var phi_28430_: vec3<f32>;
    var phi_28429_: f32;
    var local_49: f32;
    var local_50: f32;
    var phi_28490_: f32;
    var phi_28489_: f32;
    var phi_28488_: f32;
    var phi_28487_: i32;
    var phi_28497_: f32;
    var phi_28505_: f32;
    var phi_28501_: f32;
    var phi_28496_: f32;
    var phi_28492_: i32;
    var phi_31118_: f32;
    var phi_11171_: bool;
    var phi_11179_: bool;
    var local_51: f32;
    var phi_31122_: f32;
    var phi_31130_: f32;
    var phi_31129_: f32;
    var phi_31127_: f32;
    var phi_31119_: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var phi_28491_: f32;
    var phi_28510_: f32;
    var phi_29708_: f32;
    var phi_29707_: f32;
    var phi_29352_: vec3<f32>;
    var phi_28880_: vec4<f32>;
    var phi_29006_: vec4<f32>;
    var phi_29007_: vec4<f32>;
    var phi_29008_: vec4<f32>;
    var phi_29009_: f32;
    var phi_29034_: vec4<f32>;
    var phi_29046_: vec4<f32>;
    var phi_29047_: vec4<f32>;
    var phi_29048_: vec4<f32>;
    var phi_29127_: f32;
    var phi_29811_: f32;
    var phi_30620_: vec3<f32>;
    var phi_30619_: i32;
    var local_56: vec3<f32>;
    var phi_30621_: vec3<f32>;
    var phi_30631_: vec3<f32>;
    var phi_30630_: i32;
    var phi_31111_: f32;
    var phi_31188_: vec3<f32>;
    var phi_31187_: vec3<f32>;
    var local_57: vec3<f32>;
    var phi_30780_: vec3<f32>;
    var phi_30750_: vec3<f32>;
    var phi_30643_: f32;
    var phi_30640_: vec3<f32>;
    var phi_30637_: f32;
    var phi_30636_: f32;
    var phi_30635_: i32;
    var phi_31217_: f32;
    var phi_31214_: vec3<f32>;
    var phi_31215_: f32;
    var phi_31212_: vec3<f32>;
    var phi_31203_: f32;
    var phi_31198_: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: f32;
    var local_63: f32;
    var local_64: vec3<f32>;
    var local_65: f32;
    var local_66: f32;
    var phi_30728_: f32;
    var phi_30709_: vec3<f32>;
    var phi_30700_: f32;
    var phi_30677_: bool;
    var phi_30760_: vec3<f32>;
    var phi_30761_: vec3<f32>;
    var phi_30793_: vec3<f32>;
    var phi_30794_: vec3<f32>;
    var phi_30790_: u32;
    var phi_15062_: bool;
    var phi_15069_: bool;
    var phi_15076_: bool;
    var phi_15083_: bool;
    var phi_31004_: vec2<f32>;
    var phi_31002_: f32;
    var phi_31001_: f32;
    var phi_31000_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_30992_: f32;
    var phi_30989_: i32;
    var phi_30998_: f32;
    var phi_30995_: i32;
    var local_69: f32;
    var phi_30999_: f32;
    var phi_31003_: f32;
    var phi_15155_: bool;
    var phi_30972_: i32;
    var phi_30971_: i32;
    var phi_30969_: f32;
    var phi_30988_: vec2<f32>;
    var phi_30986_: f32;
    var phi_30985_: f32;
    var phi_30984_: i32;
    var local_70: f32;
    var local_71: f32;
    var phi_30976_: f32;
    var phi_30973_: i32;
    var phi_30982_: f32;
    var phi_30979_: i32;
    var local_72: f32;
    var phi_30983_: f32;
    var phi_30987_: f32;
    var phi_31005_: f32;
    var phi_31068_: vec3<f32>;
    var phi_30792_: vec3<f32>;
    var phi_29157_: vec4<f32>;
    var phi_29171_: vec4<f32>;
    var phi_29172_: vec4<f32>;
    var phi_29173_: vec4<f32>;
    var phi_29362_: f32;
    var phi_29361_: f32;
    var phi_29662_: f32;
    var phi_29661_: f32;
    var phi_29660_: vec3<f32>;
    var phi_29691_: vec3<f32>;
    var phi_29690_: vec3<f32>;
    var phi_29695_: f32;
    var phi_29694_: f32;
    var phi_29825_: vec3<f32>;
    var phi_29728_: vec3<f32>;
    var phi_29727_: i32;
    var local_73: vec3<f32>;
    var phi_29731_: i32;
    var phi_29732_: i32;
    var phi_29738_: i32;
    var phi_29739_: i32;
    var phi_29782_: vec3<f32>;
    var phi_29770_: vec2<f32>;
    var phi_29746_: vec3<f32>;
    var phi_6567_: bool;
    var phi_29766_: f32;
    var phi_29765_: vec3<f32>;
    var phi_29764_: i32;
    var local_74: vec3<f32>;
    var local_75: f32;
    var phi_29767_: vec3<f32>;
    var phi_29791_: vec3<f32>;
    var phi_29832_: vec3<f32>;
    var phi_29831_: i32;
    var phi_30614_: f32;
    var phi_31132_: vec3<f32>;
    var phi_31131_: vec3<f32>;
    var phi_29833_: vec3<f32>;
    var phi_29856_: i32;
    var phi_29857_: i32;
    var phi_29863_: i32;
    var phi_29864_: i32;
    var phi_29870_: vec3<f32>;
    var phi_29952_: vec3<f32>;
    var phi_29886_: f32;
    var phi_29885_: i32;
    var phi_29887_: f32;
    var phi_29888_: vec3<f32>;
    var phi_29889_: vec3<f32>;
    var phi_29890_: i32;
    var phi_29891_: i32;
    var phi_29897_: vec2<u32>;
    var phi_29899_: vec2<u32>;
    var phi_29902_: vec2<u32>;
    var phi_29903_: vec2<u32>;
    var phi_29904_: i32;
    var phi_29905_: i32;
    var phi_29911_: vec2<u32>;
    var phi_29913_: vec2<u32>;
    var phi_29916_: vec2<u32>;
    var phi_29917_: vec2<u32>;
    var phi_31146_: vec3<f32>;
    var phi_31145_: f32;
    var local_76: f32;
    var local_77: vec3<f32>;
    var phi_6689_: bool;
    var phi_30027_: f32;
    var phi_30026_: vec3<f32>;
    var phi_30025_: i32;
    var local_78: vec3<f32>;
    var local_79: f32;
    var phi_30028_: vec3<f32>;
    var phi_30062_: vec3<f32>;
    var phi_30061_: vec3<f32>;
    var phi_30375_: vec3<f32>;
    var phi_30320_: vec3<f32>;
    var phi_30267_: vec3<f32>;
    var phi_30180_: vec3<f32>;
    var phi_30175_: vec3<f32>;
    var phi_30173_: vec2<f32>;
    var phi_30171_: f32;
    var phi_30168_: vec3<f32>;
    var phi_30166_: vec3<f32>;
    var phi_30165_: f32;
    var phi_30164_: f32;
    var phi_30163_: i32;
    var phi_30185_: vec3<f32>;
    var phi_31169_: vec3<f32>;
    var phi_31175_: f32;
    var phi_31172_: vec3<f32>;
    var phi_31181_: vec3<f32>;
    var phi_31179_: vec3<f32>;
    var phi_31177_: vec2<f32>;
    var phi_31180_: vec3<f32>;
    var phi_31178_: vec3<f32>;
    var phi_31176_: vec2<f32>;
    var phi_31173_: f32;
    var phi_31170_: vec3<f32>;
    var phi_31166_: vec3<f32>;
    var phi_31161_: f32;
    var phi_31156_: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: f32;
    var local_83: vec3<f32>;
    var local_84: vec3<f32>;
    var local_85: vec3<f32>;
    var phi_30255_: vec3<f32>;
    var local_86: f32;
    var local_87: f32;
    var local_88: f32;
    var local_89: vec3<f32>;
    var local_90: f32;
    var local_91: f32;
    var local_92: vec2<f32>;
    var local_93: vec3<f32>;
    var phi_30176_: vec3<f32>;
    var local_94: vec2<f32>;
    var local_95: vec3<f32>;
    var phi_30181_: vec3<f32>;
    var local_96: f32;
    var local_97: f32;
    var local_98: vec2<f32>;
    var phi_30256_: f32;
    var phi_30246_: vec3<f32>;
    var phi_30237_: vec3<f32>;
    var phi_30228_: f32;
    var phi_30220_: vec3<f32>;
    var phi_30213_: vec3<f32>;
    var phi_30206_: vec2<f32>;
    var phi_30205_: bool;
    var phi_30277_: vec3<f32>;
    var phi_30278_: vec3<f32>;
    var local_99: bool;
    var phi_30347_: vec3<f32>;
    var local_100: i32;
    var phi_30348_: vec3<f32>;
    var phi_30572_: vec3<f32>;
    var phi_30571_: vec3<f32>;
    var phi_30385_: u32;
    var phi_22059_: bool;
    var phi_22066_: bool;
    var phi_22073_: bool;
    var phi_22080_: bool;
    var phi_30421_: vec2<f32>;
    var phi_30419_: f32;
    var phi_30418_: f32;
    var phi_30417_: i32;
    var local_101: f32;
    var local_102: f32;
    var phi_30409_: f32;
    var phi_30406_: i32;
    var phi_30415_: f32;
    var phi_30412_: i32;
    var local_103: f32;
    var phi_30416_: f32;
    var phi_30420_: f32;
    var phi_22152_: bool;
    var phi_30389_: i32;
    var phi_30388_: i32;
    var phi_30386_: f32;
    var phi_30405_: vec2<f32>;
    var phi_30403_: f32;
    var phi_30402_: f32;
    var phi_30401_: i32;
    var local_104: f32;
    var local_105: f32;
    var phi_30393_: f32;
    var phi_30390_: i32;
    var phi_30399_: f32;
    var phi_30396_: i32;
    var local_106: f32;
    var phi_30400_: f32;
    var phi_30404_: f32;
    var phi_30422_: f32;
    var phi_30569_: vec3<f32>;
    var phi_30795_: vec3<f32>;
    var phi_30796_: vec3<f32>;
    var phi_30791_: vec3<f32>;
    var phi_30894_: f32;
    var phi_30897_: f32;
    var phi_30920_: vec3<f32>;
    var phi_30919_: i32;
    var local_107: vec3<f32>;
    var phi_30921_: vec3<f32>;
    var phi_30925_: vec3<f32>;
    var phi_30924_: i32;
    var phi_30964_: f32;
    var phi_31228_: vec3<f32>;
    var phi_31227_: vec3<f32>;
    var phi_30926_: vec3<f32>;
    var phi_30961_: vec3<f32>;
    var phi_30962_: vec3<f32>;
    var phi_30963_: vec2<f32>;
    var local_108: vec2<f32>;
    var local_109: f32;
    var local_110: f32;
    var local_111: f32;
    var local_112: f32;
    var local_113: f32;
    var local_114: f32;
    var local_115: vec3<f32>;
    var local_116: vec3<f32>;
    var local_117: f32;
    var local_118: f32;
    var local_119: vec3<f32>;
    var local_120: vec3<f32>;
    var local_121: vec3<f32>;
    var local_122: f32;
    var local_123: f32;
    var local_124: vec3<f32>;
    var local_125: vec3<f32>;

    let _e350 = global_15.member_2;
    let _e352 = global_28;
    let _e356 = global_15.member_2[2u];
    let _e359 = global_15.member_3;
    let _e364 = global_15.member_3[2u];
    let _e366 = vec2<f32>((dot(_e350.xy, _e352) + _e356), (dot(_e359.xy, _e352) + _e364));
    let _e369 = global_15.member_7[0u];
    let _e370 = (_e369 > 0f);
    if _e370 {
        let _e373 = global_15.member_7[1u];
        let _e374 = global_18;
        let _e375 = global_19;
        let _e376 = global_20;
        let _e379 = global_8;
        let _e382 = normalize((transpose(mat3x3<f32>(_e374, _e375, _e376)) * normalize(_e379)));
        let _e385 = max((abs(_e382) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e386 = (_e385 * _e385);
        let _e394 = (_e386 / vec3(max(((_e386.x + _e386.y) + _e386.z), 0.00000001f)));
        let _e395 = global_17;
        let _e396 = (_e395 * _e369);
        let _e397 = dpdx(_e395);
        let _e398 = (_e397 * _e369);
        let _e399 = dpdy(_e395);
        let _e400 = (_e399 * _e369);
        let _e402 = global_15.member_7;
        let _e403 = _e402.zw;
        let _e406 = ((_e373 > 0.5f) && (_e373 < 1.5f));
        if _e406 {
            phi_28092_ = _e396.yz;
        } else {
            phi_28092_ = vec2<f32>(_e396.z, -(_e396.y));
        }
        let _e413 = phi_28092_;
        let _e414 = (_e413 + _e403);
        let _e415 = (_e373 > 1.5f);
        if _e415 {
            phi_28093_ = _e396.zx;
        } else {
            phi_28093_ = _e396.xz;
        }
        let _e419 = phi_28093_;
        let _e420 = (_e419 + _e403);
        if _e406 {
            phi_28094_ = _e396.yx;
        } else {
            phi_28094_ = vec2<f32>(_e396.x, -(_e396.y));
        }
        let _e427 = phi_28094_;
        let _e428 = (_e427 + _e403);
        if _e406 {
            phi_28095_ = _e398.yz;
        } else {
            phi_28095_ = vec2<f32>(_e398.z, -(_e398.y));
        }
        let _e435 = phi_28095_;
        if _e406 {
            phi_28096_ = _e400.yz;
        } else {
            phi_28096_ = vec2<f32>(_e400.z, -(_e400.y));
        }
        let _e442 = phi_28096_;
        let _e447 = vec4<f32>(_e435.x, _e435.y, _e442.x, _e442.y);
        if _e415 {
            phi_28097_ = _e398.zx;
        } else {
            phi_28097_ = _e398.xz;
        }
        let _e451 = phi_28097_;
        if _e415 {
            phi_28098_ = _e400.zx;
        } else {
            phi_28098_ = _e400.xz;
        }
        let _e455 = phi_28098_;
        let _e460 = vec4<f32>(_e451.x, _e451.y, _e455.x, _e455.y);
        if _e406 {
            phi_28099_ = _e398.yx;
        } else {
            phi_28099_ = vec2<f32>(_e398.x, -(_e398.y));
        }
        let _e467 = phi_28099_;
        if _e406 {
            phi_28100_ = _e400.yx;
        } else {
            phi_28100_ = vec2<f32>(_e400.x, -(_e400.y));
        }
        let _e474 = phi_28100_;
        let _e479 = vec4<f32>(_e467.x, _e467.y, _e474.x, _e474.y);
        phi_28101_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e394.x > 0f) {
            let _e484 = textureSampleGrad(global_29, global_12, _e414, _e447.xy, _e447.zw);
            phi_28101_ = (_e484 * _e394.x);
        }
        let _e487 = phi_28101_;
        phi_28102_ = _e487;
        if (_e394.y > 0f) {
            let _e492 = textureSampleGrad(global_29, global_12, _e420, _e460.xy, _e460.zw);
            phi_28102_ = (_e487 + (_e492 * _e394.y));
        }
        let _e496 = phi_28102_;
        phi_28103_ = _e496;
        if (_e394.z > 0f) {
            let _e501 = textureSampleGrad(global_29, global_12, _e428, _e479.xy, _e479.zw);
            phi_28103_ = (_e496 + (_e501 * _e394.z));
        }
        let _e505 = phi_28103_;
        phi_28274_ = _e479;
        phi_28252_ = _e428;
        phi_28225_ = _e460;
        phi_28205_ = _e420;
        phi_28180_ = _e447;
        phi_28161_ = _e414;
        phi_28142_ = _e394;
        phi_28122_ = _e382;
        phi_28104_ = _e505;
    } else {
        let _e506 = textureSample(global_29, global_12, _e366);
        phi_28274_ = vec4<f32>();
        phi_28252_ = vec2<f32>();
        phi_28225_ = vec4<f32>();
        phi_28205_ = vec2<f32>();
        phi_28180_ = vec4<f32>();
        phi_28161_ = vec2<f32>();
        phi_28142_ = vec3<f32>();
        phi_28122_ = vec3<f32>();
        phi_28104_ = _e506;
    }
    let _e508 = phi_28274_;
    let _e510 = phi_28252_;
    let _e512 = phi_28225_;
    let _e514 = phi_28205_;
    let _e516 = phi_28180_;
    let _e518 = phi_28161_;
    let _e520 = phi_28142_;
    let _e522 = phi_28122_;
    let _e524 = phi_28104_;
    let _e525 = global_30;
    let _e526 = _e525.xyz;
    let _e528 = global_15.member;
    let _e531 = _e524.xyz;
    let _e532 = ((_e526 * _e528.xyz) * _e531);
    let _e534 = global_30[3u];
    let _e537 = global_15.member[3u];
    let _e543 = global_15.member_1[0u];
    phi_28107_ = _e532;
    if (_e543 > 0.5f) {
        let _e545 = global_10;
        let _e548 = floor((_e545.xz * vec2<f32>(0.5f, 0.5f)));
        let _e552 = abs((_e548.x + _e548.y));
        phi_28107_ = (_e532 * select(0.75f, 1f, ((_e552 - (floor((_e552 / 2f)) * 2f)) < 0.5f)));
    }
    let _e561 = phi_28107_;
    let _e564 = global_15.member_3[3u];
    phi_29276_ = vec2<f32>(0f, 0f);
    phi_29191_ = 0f;
    phi_28302_ = _e561;
    if (_e564 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e569 = global_15.member_2[3u];
                let _e571 = vec4<f32>(_e569, _e564, 0f, 0f).xyy;
                let _e573 = floor((_e571 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e575 = (_e571 - (_e573 * 65536f));
                let _e577 = floor((_e575 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e579 = (_e575 - (_e577 * 256f));
                let _e591 = (_e573.y - 128f);
                let _e598 = (floor((_e591 * 0.03125f)) * 0.33333334f);
                let _e602 = global_8;
                let _e603 = normalize(_e602);
                let _e604 = global_16;
                let _e605 = _e604.xyz;
                let _e606 = dot(_e603, _e605);
                let _e612 = ((_e606 / max(length((_e605 - (_e603 * _e606))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e579.x, _e577.x, _e573.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_108 = (vec2<f32>(_e579.y, _e577.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e612) < -2f) {
                    phi_28105_ = 0f;
                    break;
                }
                let _e615 = global_17;
                let _e616 = (_e615 * (4f * exp2(((_e591 - (floor((_e591 / 32f)) * 32f)) * 0.33333334f))));
                let _e617 = floor(_e616);
                let _e618 = (_e616 - _e617);
                let _e622 = ((_e618 * _e618) * (vec3<f32>(3f, 3f, 3f) - (_e618 * 2f)));
                let _e624 = bitcast<vec3<u32>>(vec3<i32>(_e617));
                let _e633 = ((((_e624.x * 1597334677u) ^ (_e624.y * 3812015801u)) ^ (_e624.z * 2798796415u)) * 1597334677u);
                let _e642 = bitcast<vec3<u32>>(vec3<i32>((_e617 + vec3<f32>(1f, 0f, 0f))));
                let _e651 = ((((_e642.x * 1597334677u) ^ (_e642.y * 3812015801u)) ^ (_e642.z * 2798796415u)) * 1597334677u);
                let _e662 = bitcast<vec3<u32>>(vec3<i32>((_e617 + vec3<f32>(0f, 1f, 0f))));
                let _e671 = ((((_e662.x * 1597334677u) ^ (_e662.y * 3812015801u)) ^ (_e662.z * 2798796415u)) * 1597334677u);
                let _e680 = bitcast<vec3<u32>>(vec3<i32>((_e617 + vec3<f32>(1f, 1f, 0f))));
                let _e689 = ((((_e680.x * 1597334677u) ^ (_e680.y * 3812015801u)) ^ (_e680.z * 2798796415u)) * 1597334677u);
                let _e701 = bitcast<vec3<u32>>(vec3<i32>((_e617 + vec3<f32>(0f, 0f, 1f))));
                let _e710 = ((((_e701.x * 1597334677u) ^ (_e701.y * 3812015801u)) ^ (_e701.z * 2798796415u)) * 1597334677u);
                let _e719 = bitcast<vec3<u32>>(vec3<i32>((_e617 + vec3<f32>(1f, 0f, 1f))));
                let _e728 = ((((_e719.x * 1597334677u) ^ (_e719.y * 3812015801u)) ^ (_e719.z * 2798796415u)) * 1597334677u);
                let _e738 = bitcast<vec3<u32>>(vec3<i32>((_e617 + vec3<f32>(0f, 1f, 1f))));
                let _e747 = ((((_e738.x * 1597334677u) ^ (_e738.y * 3812015801u)) ^ (_e738.z * 2798796415u)) * 1597334677u);
                let _e756 = bitcast<vec3<u32>>(vec3<i32>((_e617 + vec3<f32>(1f, 1f, 1f))));
                let _e765 = ((((_e756.x * 1597334677u) ^ (_e756.y * 3812015801u)) ^ (_e756.z * 2798796415u)) * 1597334677u);
                let _e778 = ((_e616 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e779 = floor(_e778);
                let _e780 = (_e778 - _e779);
                let _e784 = ((_e780 * _e780) * (vec3<f32>(3f, 3f, 3f) - (_e780 * 2f)));
                let _e786 = bitcast<vec3<u32>>(vec3<i32>(_e779));
                let _e795 = ((((_e786.x * 1597334677u) ^ (_e786.y * 3812015801u)) ^ (_e786.z * 2798796415u)) * 1597334677u);
                let _e804 = bitcast<vec3<u32>>(vec3<i32>((_e779 + vec3<f32>(1f, 0f, 0f))));
                let _e813 = ((((_e804.x * 1597334677u) ^ (_e804.y * 3812015801u)) ^ (_e804.z * 2798796415u)) * 1597334677u);
                let _e824 = bitcast<vec3<u32>>(vec3<i32>((_e779 + vec3<f32>(0f, 1f, 0f))));
                let _e833 = ((((_e824.x * 1597334677u) ^ (_e824.y * 3812015801u)) ^ (_e824.z * 2798796415u)) * 1597334677u);
                let _e842 = bitcast<vec3<u32>>(vec3<i32>((_e779 + vec3<f32>(1f, 1f, 0f))));
                let _e851 = ((((_e842.x * 1597334677u) ^ (_e842.y * 3812015801u)) ^ (_e842.z * 2798796415u)) * 1597334677u);
                let _e863 = bitcast<vec3<u32>>(vec3<i32>((_e779 + vec3<f32>(0f, 0f, 1f))));
                let _e872 = ((((_e863.x * 1597334677u) ^ (_e863.y * 3812015801u)) ^ (_e863.z * 2798796415u)) * 1597334677u);
                let _e881 = bitcast<vec3<u32>>(vec3<i32>((_e779 + vec3<f32>(1f, 0f, 1f))));
                let _e890 = ((((_e881.x * 1597334677u) ^ (_e881.y * 3812015801u)) ^ (_e881.z * 2798796415u)) * 1597334677u);
                let _e900 = bitcast<vec3<u32>>(vec3<i32>((_e779 + vec3<f32>(0f, 1f, 1f))));
                let _e909 = ((((_e900.x * 1597334677u) ^ (_e900.y * 3812015801u)) ^ (_e900.z * 2798796415u)) * 1597334677u);
                let _e918 = bitcast<vec3<u32>>(vec3<i32>((_e779 + vec3<f32>(1f, 1f, 1f))));
                let _e927 = ((((_e918.x * 1597334677u) ^ (_e918.y * 3812015801u)) ^ (_e918.z * 2798796415u)) * 1597334677u);
                let _e940 = mix(0.45f, 0.05f, _e598);
                phi_28105_ = smoothstep(-(_e940), _e940, ((_e612 + -24.45f) + ((((mix(mix(mix((f32(((_e633 ^ (_e633 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e651 ^ (_e651 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e622.x), mix((f32(((_e671 ^ (_e671 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e689 ^ (_e689 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e622.x), _e622.y), mix(mix((f32(((_e710 ^ (_e710 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e728 ^ (_e728 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e622.x), mix((f32(((_e747 ^ (_e747 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e765 ^ (_e765 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e622.x), _e622.y), _e622.z) * 0.65f) + (mix(mix(mix((f32(((_e795 ^ (_e795 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e813 ^ (_e813 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e784.x), mix((f32(((_e833 ^ (_e833 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e851 ^ (_e851 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e784.x), _e784.y), mix(mix((f32(((_e872 ^ (_e872 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e890 ^ (_e890 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e784.x), mix((f32(((_e909 ^ (_e909 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e927 ^ (_e927 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e784.x), _e784.y), _e784.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e598))));
                break;
            }
        }
        let _e949 = phi_28105_;
        let _e951 = local_28;
        let _e10326 = local_108;
        phi_29276_ = _e10326;
        phi_29191_ = _e949;
        phi_28302_ = mix(_e561, ((_e526 * _e951) * mix(vec3<f32>(1f, 1f, 1f), (_e531 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e949));
    }
    let _e959 = phi_29276_;
    let _e961 = phi_29191_;
    let _e963 = phi_28302_;
    let _e964 = global_8;
    let _e965 = normalize(_e964);
    let _e968 = global_15.member_6[3u];
    let _e969 = (_e968 < -0.5f);
    phi_29063_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_28119_ = _e522;
    phi_28111_ = _e965;
    if _e969 {
        let _e970 = textureSample(global_27, global_12, _e352);
        let _e971 = global_16;
        let _e972 = _e971.xyz;
        let _e975 = (_e972 - (_e965 * dot(_e965, _e972)));
        phi_28110_ = _e965;
        if (dot(_e975, _e975) > 0.000000000001f) {
            let _e978 = normalize(_e975);
            let _e981 = global_16[3u];
            phi_28110_ = normalize((((_e978 * ((_e970.x * 2f) - 1f)) + ((cross(_e965, _e978) * select(1f, -1f, (_e981 < 0f))) * ((_e970.y * 2f) - 1f))) + (_e965 * ((_e970.z * 2f) - 1f))));
        }
        let _e1001 = phi_28110_;
        phi_28137_ = _e522;
        if _e370 {
            let _e1002 = global_18;
            let _e1003 = global_19;
            let _e1004 = global_20;
            phi_28137_ = normalize((transpose(mat3x3<f32>(_e1002, _e1003, _e1004)) * _e1001));
        }
        let _e1010 = phi_28137_;
        phi_29063_ = _e970;
        phi_28119_ = _e1010;
        phi_28111_ = _e1001;
    }
    let _e1012 = phi_29063_;
    let _e1014 = phi_28119_;
    let _e1016 = phi_28111_;
    let _e1019 = global_15.member_6[1u];
    let _e1020 = (_e1019 > 0.5f);
    if (_e1020 && _e370) {
        let _e1024 = global_15.member_7[1u];
        let _e1027 = ((_e1024 > 0.5f) && (_e1024 < 1.5f));
        let _e1029 = sign((_e1014 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_28243_ = vec3<f32>(0f, 0f, 0f);
        if (_e520.x > 0f) {
            let _e1032 = vec3(_e1027);
            let _e1033 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1032);
            let _e1034 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1032);
            let _e1036 = vec3<f32>(_e1029.x, 0f, 0f);
            let _e1039 = textureSampleGrad(global_21, global_12, _e518, _e516.xy, _e516.zw);
            let _e1042 = global_15.member_6[2u];
            if (_e1042 > 0.5f) {
                if (_e1042 > 1.5f) {
                    phi_28192_ = _e1039.xw;
                } else {
                    phi_28192_ = _e1039.xy;
                }
                let _e1048 = phi_28192_;
                let _e1050 = ((_e1048 * 2f) - vec2<f32>(1f, 1f));
                phi_28193_ = vec3<f32>(_e1050.x, _e1050.y, sqrt(clamp((1f - dot(_e1050, _e1050)), 0f, 1f)));
            } else {
                phi_28193_ = ((_e1039.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1062 = phi_28193_;
            let _e1065 = global_15.member_4[2u];
            let _e1067 = (_e1062.xy * _e1065);
            let _e1072 = vec3<f32>(_e1067.x, _e1062.y, _e1062.z);
            let _e1082 = (vec3<f32>(dot(_e1014, _e1033), dot(_e1014, _e1034), dot(_e1014, _e1036)) + vec3<f32>(0f, 0f, 1f));
            let _e1083 = (vec3<f32>(_e1072.x, _e1067.y, _e1072.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1089 = (((_e1082 * dot(_e1082, _e1083)) / vec3(_e1082.z)) - _e1083);
            phi_28243_ = ((((_e1033 * _e1089.x) + (_e1034 * _e1089.y)) + (_e1036 * _e1089.z)) * _e520.x);
        }
        let _e1100 = phi_28243_;
        phi_28292_ = _e1100;
        if (_e520.y > 0f) {
            let _e1104 = vec3((_e1024 > 1.5f));
            let _e1105 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1104);
            let _e1106 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1104);
            let _e1108 = vec3<f32>(0f, _e1029.y, 0f);
            let _e1111 = textureSampleGrad(global_21, global_12, _e514, _e512.xy, _e512.zw);
            let _e1114 = global_15.member_6[2u];
            if (_e1114 > 0.5f) {
                if (_e1114 > 1.5f) {
                    phi_28236_ = _e1111.xw;
                } else {
                    phi_28236_ = _e1111.xy;
                }
                let _e1120 = phi_28236_;
                let _e1122 = ((_e1120 * 2f) - vec2<f32>(1f, 1f));
                phi_28237_ = vec3<f32>(_e1122.x, _e1122.y, sqrt(clamp((1f - dot(_e1122, _e1122)), 0f, 1f)));
            } else {
                phi_28237_ = ((_e1111.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1134 = phi_28237_;
            let _e1137 = global_15.member_4[2u];
            let _e1139 = (_e1134.xy * _e1137);
            let _e1144 = vec3<f32>(_e1139.x, _e1134.y, _e1134.z);
            let _e1154 = (vec3<f32>(dot(_e1014, _e1105), dot(_e1014, _e1106), dot(_e1014, _e1108)) + vec3<f32>(0f, 0f, 1f));
            let _e1155 = (vec3<f32>(_e1144.x, _e1139.y, _e1144.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1161 = (((_e1154 * dot(_e1154, _e1155)) / vec3(_e1154.z)) - _e1155);
            phi_28292_ = (_e1100 + ((((_e1105 * _e1161.x) + (_e1106 * _e1161.y)) + (_e1108 * _e1161.z)) * _e520.y));
        }
        let _e1173 = phi_28292_;
        phi_28293_ = _e1173;
        if (_e520.z > 0f) {
            let _e1176 = vec3(_e1027);
            let _e1177 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1176);
            let _e1178 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1176);
            let _e1180 = vec3<f32>(0f, 0f, _e1029.z);
            let _e1183 = textureSampleGrad(global_21, global_12, _e510, _e508.xy, _e508.zw);
            let _e1186 = global_15.member_6[2u];
            if (_e1186 > 0.5f) {
                if (_e1186 > 1.5f) {
                    phi_28285_ = _e1183.xw;
                } else {
                    phi_28285_ = _e1183.xy;
                }
                let _e1192 = phi_28285_;
                let _e1194 = ((_e1192 * 2f) - vec2<f32>(1f, 1f));
                phi_28286_ = vec3<f32>(_e1194.x, _e1194.y, sqrt(clamp((1f - dot(_e1194, _e1194)), 0f, 1f)));
            } else {
                phi_28286_ = ((_e1183.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1206 = phi_28286_;
            let _e1209 = global_15.member_4[2u];
            let _e1211 = (_e1206.xy * _e1209);
            let _e1216 = vec3<f32>(_e1211.x, _e1206.y, _e1206.z);
            let _e1226 = (vec3<f32>(dot(_e1014, _e1177), dot(_e1014, _e1178), dot(_e1014, _e1180)) + vec3<f32>(0f, 0f, 1f));
            let _e1227 = (vec3<f32>(_e1216.x, _e1211.y, _e1216.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1233 = (((_e1226 * dot(_e1226, _e1227)) / vec3(_e1226.z)) - _e1227);
            phi_28293_ = (_e1173 + ((((_e1177 * _e1233.x) + (_e1178 * _e1233.y)) + (_e1180 * _e1233.z)) * _e520.z));
        }
        let _e1245 = phi_28293_;
        let _e1246 = global_18;
        let _e1247 = global_19;
        let _e1248 = global_20;
        let _e1251 = cross(_e1246, _e1247);
        phi_28294_ = normalize(((mat3x3<f32>(cross(_e1247, _e1248), cross(_e1248, _e1246), _e1251) * _e1245) * select(1f, -1f, (dot(_e1251, _e1248) < 0f))));
    } else {
        phi_28295_ = _e1016;
        if _e1020 {
            let _e1259 = global_16;
            let _e1260 = _e1259.xyz;
            let _e1263 = (_e1260 - (_e1016 * dot(_e1016, _e1260)));
            phi_28296_ = _e1016;
            if (dot(_e1263, _e1263) > 0.000000000001f) {
                let _e1266 = normalize(_e1263);
                let _e1269 = global_16[3u];
                let _e1273 = textureSample(global_21, global_12, _e366);
                let _e1276 = global_15.member_6[2u];
                if (_e1276 > 0.5f) {
                    if (_e1276 > 1.5f) {
                        phi_28113_ = _e1273.xw;
                    } else {
                        phi_28113_ = _e1273.xy;
                    }
                    let _e1282 = phi_28113_;
                    let _e1284 = ((_e1282 * 2f) - vec2<f32>(1f, 1f));
                    phi_28114_ = vec3<f32>(_e1284.x, _e1284.y, sqrt(clamp((1f - dot(_e1284, _e1284)), 0f, 1f)));
                } else {
                    phi_28114_ = ((_e1273.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1296 = phi_28114_;
                let _e1299 = global_15.member_4[2u];
                let _e1301 = (_e1296.xy * _e1299);
                phi_28296_ = normalize((((_e1266 * _e1301.x) + ((cross(_e1016, _e1266) * select(1f, -1f, (_e1269 < 0f))) * _e1301.y)) + (_e1016 * _e1296.z)));
            }
            let _e1312 = phi_28296_;
            phi_28295_ = _e1312;
        }
        let _e1314 = phi_28295_;
        phi_28294_ = _e1314;
    }
    let _e1316 = phi_28294_;
    switch bitcast<i32>(0u) {
        default: {
            let _e1320 = global.member_38[0u];
            let _e1323 = global.member_38[1u];
            let _e1326 = global.member_38[2u];
            if (((_e1320 + _e1323) + _e1326) <= 0f) {
                phi_29573_ = 0f;
                phi_29476_ = 0f;
                phi_29375_ = 0f;
                phi_28347_ = _e963;
                phi_28344_ = _e1316;
                break;
            }
            let _e1330 = global_9;
            let _e1332 = (_e965 * select(-1f, 1f, _e1330));
            let _e1333 = global_10;
            switch bitcast<i32>(0u) {
                default: {
                    let _e1337 = global.member_39[0u];
                    if (_e1337 < 0.5f) {
                        phi_28316_ = 1f;
                        break;
                    }
                    let _e1340 = global.member_37;
                    let _e1342 = (_e1333 + (_e1332 * 0.04f));
                    let _e1347 = (_e1340 * vec4<f32>(_e1342.x, _e1342.y, _e1342.z, 1f));
                    let _e1349 = (_e1347.x <= 0f);
                    phi_8939_ = _e1349;
                    if !(_e1349) {
                        phi_8939_ = (_e1347.y <= 0f);
                    }
                    let _e1354 = phi_8939_;
                    phi_8946_ = _e1354;
                    if !(_e1354) {
                        phi_8946_ = (_e1347.x >= 1f);
                    }
                    let _e1358 = phi_8946_;
                    phi_8953_ = _e1358;
                    if !(_e1358) {
                        phi_8953_ = (_e1347.y >= 1f);
                    }
                    let _e1363 = phi_8953_;
                    if _e1363 {
                        phi_28316_ = 1f;
                        break;
                    }
                    let _e1366 = ((_e1347.xy * _e1337) - vec2<f32>(0.5f, 0.5f));
                    let _e1367 = floor(_e1366);
                    let _e1368 = (_e1366 - _e1367);
                    let _e1369 = i32(_e1337);
                    phi_28315_ = 0i;
                    loop {
                        let _e1371 = phi_28315_;
                        if (_e1371 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1381 = clamp((vec2<i32>(_e1367) + vec2<i32>((_e1371 & 1i), (_e1371 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1369 - 1i)));
                            let _e1388 = global_7.member[((_e1381.y * _e1369) + _e1381.x)];
                            let _e1392 = global.member_39[3u];
                            local_27[_e1371] = select(0f, 1f, (_e1347.z <= (_e1388 + _e1392)));
                            phi_28315_ = (_e1371 + 1i);
                        }
                    }
                    let _e1399 = local_27[0i];
                    let _e1401 = local_27[1i];
                    let _e1405 = local_27[2i];
                    let _e1407 = local_27[3i];
                    phi_28316_ = mix(mix(_e1399, _e1401, _e1368.x), mix(_e1405, _e1407, _e1368.x), _e1368.y);
                    break;
                }
            }
            let _e1412 = phi_28316_;
            if (_e1412 <= 0f) {
                phi_29573_ = 0f;
                phi_29476_ = 0f;
                phi_29375_ = 0f;
                phi_28347_ = _e963;
                phi_28344_ = _e1316;
                break;
            }
            let _e1415 = _e1333.xz;
            let _e1416 = (_e1415 * 1.3f);
            let _e1417 = floor(_e1416);
            let _e1418 = (_e1416 - _e1417);
            let _e1422 = ((_e1418 * _e1418) * (vec2<f32>(3f, 3f) - (_e1418 * 2f)));
            let _e1426 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1417)) + vec2<i32>(32768i, 32768i)));
            let _e1432 = (((_e1426.x * 1597334677u) ^ (_e1426.y * 3812015801u)) * 1597334677u);
            let _e1443 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1417 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1449 = (((_e1443.x * 1597334677u) ^ (_e1443.y * 3812015801u)) * 1597334677u);
            let _e1462 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1417 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1468 = (((_e1462.x * 1597334677u) ^ (_e1462.y * 3812015801u)) * 1597334677u);
            let _e1479 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1417 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1485 = (((_e1479.x * 1597334677u) ^ (_e1479.y * 3812015801u)) * 1597334677u);
            let _e1496 = (_e1415 * 6.1f);
            let _e1497 = floor(_e1496);
            let _e1498 = (_e1496 - _e1497);
            let _e1502 = ((_e1498 * _e1498) * (vec2<f32>(3f, 3f) - (_e1498 * 2f)));
            let _e1506 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1497)) + vec2<i32>(32768i, 32768i)));
            let _e1512 = (((_e1506.x * 1597334677u) ^ (_e1506.y * 3812015801u)) * 1597334677u);
            let _e1523 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1497 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1529 = (((_e1523.x * 1597334677u) ^ (_e1523.y * 3812015801u)) * 1597334677u);
            let _e1542 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1497 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1548 = (((_e1542.x * 1597334677u) ^ (_e1542.y * 3812015801u)) * 1597334677u);
            let _e1559 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1497 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1565 = (((_e1559.x * 1597334677u) ^ (_e1559.y * 3812015801u)) * 1597334677u);
            let _e1579 = (((mix(mix((f32(((_e1432 ^ (_e1432 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1449 ^ (_e1449 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1422.x), mix((f32(((_e1468 ^ (_e1468 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1485 ^ (_e1485 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1422.x), _e1422.y) * 0.65f) + (mix(mix((f32(((_e1512 ^ (_e1512 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1529 ^ (_e1529 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1502.x), mix((f32(((_e1548 ^ (_e1548 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1565 ^ (_e1565 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1502.x), _e1502.y) * 0.35f)) - 0.5f);
            let _e1586 = ((_e1326 * _e1412) * smoothstep(0f, 0.18f, ((mix(_e1332.y, _e1316.y, 0.35f) + (_e1579 * 0.4f)) - mix(1.05f, 0.05f, _e1326))));
            let _e1591 = (1f - _e1586);
            let _e1593 = (_e1415 * 0.35f);
            let _e1594 = floor(_e1593);
            let _e1595 = (_e1593 - _e1594);
            let _e1599 = ((_e1595 * _e1595) * (vec2<f32>(3f, 3f) - (_e1595 * 2f)));
            let _e1603 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1594)) + vec2<i32>(32768i, 32768i)));
            let _e1609 = (((_e1603.x * 1597334677u) ^ (_e1603.y * 3812015801u)) * 1597334677u);
            let _e1620 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1594 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1626 = (((_e1620.x * 1597334677u) ^ (_e1620.y * 3812015801u)) * 1597334677u);
            let _e1639 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1594 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1645 = (((_e1639.x * 1597334677u) ^ (_e1639.y * 3812015801u)) * 1597334677u);
            let _e1656 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1594 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1662 = (((_e1656.x * 1597334677u) ^ (_e1656.y * 3812015801u)) * 1597334677u);
            let _e1673 = (_e1415 * 1.4f);
            let _e1674 = floor(_e1673);
            let _e1675 = (_e1673 - _e1674);
            let _e1679 = ((_e1675 * _e1675) * (vec2<f32>(3f, 3f) - (_e1675 * 2f)));
            let _e1683 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1674)) + vec2<i32>(32768i, 32768i)));
            let _e1689 = (((_e1683.x * 1597334677u) ^ (_e1683.y * 3812015801u)) * 1597334677u);
            let _e1700 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1674 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1706 = (((_e1700.x * 1597334677u) ^ (_e1700.y * 3812015801u)) * 1597334677u);
            let _e1719 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1674 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1725 = (((_e1719.x * 1597334677u) ^ (_e1719.y * 3812015801u)) * 1597334677u);
            let _e1736 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1674 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1742 = (((_e1736.x * 1597334677u) ^ (_e1736.y * 3812015801u)) * 1597334677u);
            let _e1761 = (((clamp((((_e1323 * 0.85f) - ((mix(mix((f32(((_e1609 ^ (_e1609 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1626 ^ (_e1626 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1599.x), mix((f32(((_e1645 ^ (_e1645 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1662 ^ (_e1662 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1599.x), _e1599.y) * 0.7f) + (mix(mix((f32(((_e1689 ^ (_e1689 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1706 ^ (_e1706 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1679.x), mix((f32(((_e1725 ^ (_e1725 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1742 ^ (_e1742 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1679.x), _e1679.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e1332.y)) * _e1412) * _e1591);
            phi_28332_ = _e1316;
            if (_e1761 > 0f) {
                let _e1766 = global.member_39[1u];
                if (_e1766 > 0f) {
                    let _e1770 = global.member_38[3u];
                    phi_28323_ = vec2<f32>(0f, 0f);
                    phi_28322_ = 0i;
                    loop {
                        let _e1772 = phi_28323_;
                        let _e1774 = phi_28322_;
                        local_29 = _e1772;
                        if (_e1774 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1776 = f32(_e1774);
                            let _e1779 = ((_e1415 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e1776));
                            let _e1780 = floor(_e1779);
                            let _e1788 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1780 + vec2<f32>(3.1f, 3.1f)) + vec2((_e1776 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1794 = (((_e1788.x * 1597334677u) ^ (_e1788.y * 3812015801u)) * 1597334677u);
                            let _e1808 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1780 + vec2<f32>(5.7f, 5.7f)) + vec2((_e1776 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1814 = (((_e1808.x * 1597334677u) ^ (_e1808.y * 3812015801u)) * 1597334677u);
                            let _e1825 = (fract(_e1779) - ((vec2<f32>((f32(((_e1794 ^ (_e1794 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1814 ^ (_e1814 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e1826 = length(_e1825);
                            let _e1829 = clamp((1f - (_e1826 * 2.6f)), 0f, 1f);
                            let _e1836 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1780 + vec2((_e1776 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1842 = (((_e1836.x * 1597334677u) ^ (_e1836.y * 3812015801u)) * 1597334677u);
                            let _e1853 = fract(((f32(((_e1842 ^ (_e1842 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e1770 * (1f + (0.13f * _e1776)))));
                            phi_28323_ = (_e1772 + (((_e1825 / vec2(max(_e1826, 0.0001f))) * ((clamp(((0.2f + (_e1766 * 0.8f)) - _e1853), 0f, 1f) * _e1829) * sin((clamp((((_e1853 - 1f) + _e1829) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_28322_ = (_e1774 + 1i);
                        }
                    }
                    let _e1874 = local_29;
                    phi_28324_ = (_e1874 * _e1766);
                } else {
                    phi_28324_ = vec2<f32>(0f, 0f);
                }
                let _e1877 = phi_28324_;
                phi_28332_ = normalize(mix(_e1316, normalize((_e1332 + vec3<f32>(_e1877.x, 0f, _e1877.y))), vec3(_e1761)));
            }
            let _e1887 = phi_28332_;
            phi_28348_ = _e963;
            phi_28345_ = _e1887;
            if (_e1586 > 0f) {
                let _e1889 = (_e1496 + vec2<f32>(7f, 7f));
                let _e1890 = floor(_e1889);
                let _e1891 = (_e1889 - _e1890);
                let _e1895 = ((_e1891 * _e1891) * (vec2<f32>(3f, 3f) - (_e1891 * 2f)));
                let _e1899 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1890)) + vec2<i32>(32768i, 32768i)));
                let _e1905 = (((_e1899.x * 1597334677u) ^ (_e1899.y * 3812015801u)) * 1597334677u);
                let _e1916 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1890 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1922 = (((_e1916.x * 1597334677u) ^ (_e1916.y * 3812015801u)) * 1597334677u);
                let _e1935 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1890 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1941 = (((_e1935.x * 1597334677u) ^ (_e1935.y * 3812015801u)) * 1597334677u);
                let _e1952 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1890 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1958 = (((_e1952.x * 1597334677u) ^ (_e1952.y * 3812015801u)) * 1597334677u);
                let _e1979 = global.member_39[2u];
                if (_e1979 > 0f) {
                    phi_28333_ = (vec3(_e1979) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_28333_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e1984 = phi_28333_;
                phi_28348_ = mix(_e963, _e1984, vec3(_e1586));
                phi_28345_ = normalize(mix(_e1887, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e1579, 0f, (mix(mix((f32(((_e1905 ^ (_e1905 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1922 ^ (_e1922 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1895.x), mix((f32(((_e1941 ^ (_e1941 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1958 ^ (_e1958 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1895.x), _e1895.y) - 0.5f)) * 0.25f))), vec3((_e1586 * 0.85f))));
            }
            let _e1988 = phi_28348_;
            let _e1990 = phi_28345_;
            phi_29573_ = _e1761;
            phi_29476_ = _e1586;
            phi_29375_ = max((((_e1320 * _e1412) * mix(0.55f, 1f, clamp(_e1332.y, 0f, 1f))) * _e1591), _e1761);
            phi_28347_ = _e1988;
            phi_28344_ = _e1990;
            break;
        }
    }
    let _e1992 = phi_29573_;
    let _e1994 = phi_29476_;
    let _e1996 = phi_29375_;
    let _e1998 = phi_28347_;
    let _e2000 = phi_28344_;
    let _e2003 = global_15.member_5[3u];
    let _e2004 = (_e2003 > 0.5f);
    if _e2004 {
        let _e2007 = global_15.member_1[2u];
        phi_28349_ = clamp(_e2007, 0f, 1f);
    } else {
        phi_28349_ = 0f;
    }
    let _e2010 = phi_28349_;
    phi_5981_ = _e2004;
    if _e2004 {
        let _e2011 = global_9;
        phi_5981_ = !(_e2011);
    }
    let _e2014 = phi_5981_;
    phi_28461_ = _e2000;
    if (_e2014 && (_e2010 <= 0f)) {
        phi_28461_ = -(_e2000);
    }
    let _e2019 = phi_28461_;
    let _e2021 = global.member_4;
    let _e2023 = normalize(_e2021.xyz);
    let _e2025 = global.member_6;
    let _e2026 = _e2025.xyz;
    let _e2027 = global_10;
    let _e2028 = (_e2026 - _e2027);
    let _e2029 = normalize(_e2028);
    let _e2031 = normalize((_e2023 + _e2029));
    let _e2032 = global_9;
    let _e2034 = (_e965 * select(-1f, 1f, _e2032));
    let _e2036 = global_31[0u];
    let _e2037 = (_e2036 > 0.5f);
    let _e2040 = global.member_5[3u];
    phi_29707_ = 1f;
    phi_29352_ = _e1998;
    if ((_e2040 > 0.5f) && _e2037) {
        switch bitcast<i32>(0u) {
            default: {
                let _e2046 = global.member_21[0u];
                let _e2047 = i32(_e2046);
                let _e2049 = global.member_20;
                let _e2054 = global.member_20[3u];
                let _e2055 = (dot(_e2049.xyz, _e2027) + _e2054);
                phi_28352_ = 0i;
                local_49 = _e2055;
                local_50 = _e2055;
                local_51 = _e2055;
                loop {
                    let _e2057 = phi_28352_;
                    local_30 = _e2057;
                    local_31 = _e2057;
                    local_32 = _e2057;
                    local_33 = _e2057;
                    local_34 = _e2057;
                    local_35 = _e2057;
                    local_36 = _e2057;
                    local_41 = _e2057;
                    local_42 = _e2057;
                    local_43 = _e2057;
                    let _e2059 = (_e2057 < (_e2047 - 1i));
                    phi_9992_ = _e2059;
                    if _e2059 {
                        let _e2062 = global.member_16[_e2057];
                        phi_9992_ = (_e2055 > _e2062);
                    }
                    let _e2065 = phi_9992_;
                    if _e2065 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_28352_ = (_e2057 + 1i);
                    }
                }
                let _e2069 = local_30;
                let _e2071 = global.member_16[_e2069];
                if (_e2055 > _e2071) {
                    phi_28430_ = vec3<f32>(1f, 1f, 1f);
                    phi_28429_ = 1f;
                    break;
                }
                let _e2073 = dot(_e2034, _e2023);
                let _e2077 = sqrt(max((1f - (_e2073 * _e2073)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2081 = global.member_25[2u];
                        let _e2082 = (_e2081 <= 0f);
                        local_37 = _e2081;
                        local_44 = _e2082;
                        local_45 = _e2081;
                        if _e2082 {
                            let _e2085 = global.member_22[2u];
                            phi_28354_ = _e2085;
                            break;
                        }
                        let _e2088 = global.member_14[0i];
                        let _e2091 = local_31;
                        let _e2093 = global.member_14[_e2091];
                        let _e2113 = global.member_25[3u];
                        phi_28354_ = max((_e2113 * (length(vec3<f32>(_e2093[0].x, _e2093[1].x, _e2093[2].x)) / length(vec3<f32>(_e2088[0].x, _e2088[1].x, _e2088[2].x)))), min(_e2113, 1f));
                        break;
                    }
                }
                let _e2118 = phi_28354_;
                let _e2121 = local_32;
                let _e2123 = global.member_18[_e2121];
                let _e2128 = (_e2027 + (_e2034 * (_e2123 * (1f + (_e2118 * _e2077)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2132 = local_33;
                        let _e2134 = global.member_14[_e2132];
                        let _e2139 = (_e2134 * vec4<f32>(_e2128.x, _e2128.y, _e2128.z, 1f));
                        let _e2141 = (_e2139.x < 0f);
                        phi_10182_ = _e2141;
                        if !(_e2141) {
                            phi_10182_ = (_e2139.x > 1f);
                        }
                        let _e2145 = phi_10182_;
                        phi_10189_ = _e2145;
                        if !(_e2145) {
                            phi_10189_ = (_e2139.y < 0f);
                        }
                        let _e2150 = phi_10189_;
                        phi_10196_ = _e2150;
                        if !(_e2150) {
                            phi_10196_ = (_e2139.y > 1f);
                        }
                        let _e2155 = phi_10196_;
                        if _e2155 {
                            phi_28372_ = 1f;
                            break;
                        }
                        let _e2157 = local_34;
                        let _e2161 = local_35;
                        let _e2167 = global.member_23;
                        let _e2168 = _e2167.xy;
                        let _e2169 = (vec2<f32>(f32((_e2157 & 1i)), f32((_e2161 >> bitcast<u32>(1i)))) * _e2168);
                        let _e2174 = local_36;
                        let _e2176 = global.member_19[_e2174];
                        let _e2177 = (min(_e2139.z, 1f) - _e2176);
                        let _e2180 = (_e2169 + (_e2139.xy * _e2168));
                        let _e2182 = global.member_22;
                        let _e2183 = _e2182.xy;
                        let _e2184 = (_e2183 * 0.5f);
                        let _e2185 = (_e2169 + _e2184);
                        let _e2187 = ((_e2169 + _e2168) - _e2184);
                        let _e2192 = vec4<f32>(_e2185.x, _e2185.y, _e2187.x, _e2187.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2195 = local_37;
                                let _e2196 = i32(_e2195);
                                if (_e2196 > 0i) {
                                    let _e2199 = global_3;
                                    let _e2203 = global.member_10[3u];
                                    let _e2211 = (fract((52.982918f * fract(dot((_e2199.xy + vec2((5.588238f * _e2203))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_28371_ = vec2<f32>(cos(_e2211), sin(_e2211));
                                    phi_28369_ = 0f;
                                    phi_28368_ = 0f;
                                    phi_28367_ = 0i;
                                    loop {
                                        let _e2218 = phi_28371_;
                                        let _e2220 = phi_28369_;
                                        let _e2222 = phi_28368_;
                                        let _e2224 = phi_28367_;
                                        local_38 = _e2222;
                                        local_39 = _e2220;
                                        if (_e2224 < _e2196) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e2228 = ((f32(_e2224) + 0.5f) * (1f / f32(_e2196)));
                                            let _e2232 = (1f - (0.5f * _e2228));
                                            let _e2237 = clamp((_e2180 + ((_e2218 * sqrt(_e2228)) * (_e2183 * _e2118))), _e2192.xy, _e2192.zw);
                                            let _e2242 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2237.x, _e2237.y, _e2177).xy, _e2177);
                                            phi_28371_ = vec2<f32>(((_e2218.x * -0.7373688f) - (_e2218.y * 0.6754903f)), ((_e2218.x * 0.6754903f) + (_e2218.y * -0.7373688f)));
                                            phi_28369_ = (_e2220 + _e2232);
                                            phi_28368_ = (_e2222 + (_e2232 * _e2242));
                                            phi_28367_ = (_e2224 + 1i);
                                        }
                                    }
                                    let _e2257 = local_38;
                                    let _e2259 = local_39;
                                    phi_28370_ = (_e2257 / _e2259);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2264 = global.member_22[2u];
                                        let _e2265 = i32(_e2264);
                                        if (_e2265 <= 0i) {
                                            let _e2269 = clamp(_e2180, _e2192.xy, _e2192.zw);
                                            let _e2274 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2269.x, _e2269.y, _e2177).xy, _e2177);
                                            phi_28366_ = _e2274;
                                            break;
                                        }
                                        let _e2276 = ((_e2180 / _e2183) + vec2<f32>(0.5f, 0.5f));
                                        let _e2277 = floor(_e2276);
                                        let _e2278 = (_e2276 - _e2277);
                                        let _e2280 = (_e2265 == 1i);
                                        if _e2280 {
                                            let _e2281 = (_e2278 * 2f);
                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e2281);
                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e2281);
                                            let _e2287 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e2278) / _e2287) - vec2<f32>(1f, 1f));
                                            let _e2291 = local_23[1i];
                                            local_24[1i] = ((_e2278 / _e2291) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2295 = (_e2278 * 3f);
                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e2295);
                                            local_23[1i] = vec2<f32>(7f, 7f);
                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e2295);
                                            let _e2303 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e2278 * 2f)) / _e2303) - vec2<f32>(2f, 2f));
                                            let _e2308 = local_23[1i];
                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e2278) / _e2308);
                                            let _e2311 = local_23[2i];
                                            local_24[2i] = ((_e2278 / _e2311) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2316 = select(3i, 2i, _e2280);
                                        phi_28359_ = 0f;
                                        phi_28356_ = 0i;
                                        loop {
                                            let _e2318 = phi_28359_;
                                            let _e2320 = phi_28356_;
                                            local_40 = _e2318;
                                            if (_e2320 < _e2316) {
                                                phi_28365_ = _e2318;
                                                phi_28362_ = 0i;
                                                loop {
                                                    let _e2323 = phi_28365_;
                                                    let _e2325 = phi_28362_;
                                                    local_109 = _e2323;
                                                    if (_e2325 < _e2316) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2329 = local_24[_e2325][0u];
                                                        let _e2332 = local_24[_e2320][1u];
                                                        let _e2338 = clamp((_e2183 * ((_e2277 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2329, _e2332))), _e2192.xy, _e2192.zw);
                                                        let _e2341 = local_23[_e2325][0u];
                                                        let _e2344 = local_23[_e2320][1u];
                                                        let _e2350 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2338.x, _e2338.y, _e2177).xy, _e2177);
                                                        phi_28365_ = (_e2323 + ((_e2341 * _e2344) * _e2350));
                                                        phi_28362_ = (_e2325 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e10391 = local_109;
                                                phi_28359_ = _e10391;
                                                phi_28356_ = (_e2320 + 1i);
                                            }
                                        }
                                        let _e2356 = local_40;
                                        phi_28366_ = (_e2356 * select(0.0069444445f, 0.0625f, _e2280));
                                        break;
                                    }
                                }
                                let _e2359 = phi_28366_;
                                phi_28370_ = _e2359;
                                break;
                            }
                        }
                        let _e2361 = phi_28370_;
                        phi_28372_ = _e2361;
                        break;
                    }
                }
                let _e2363 = phi_28372_;
                local_25 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e2365 = local_41;
                let _e2367 = local_25[_e2365];
                let _e2370 = local_42;
                let _e2372 = global.member_17[_e2370];
                phi_28427_ = _e2363;
                phi_28424_ = _e2367;
                if (_e2055 > _e2372) {
                    let _e2376 = ((_e2055 - _e2372) / (_e2071 - _e2372));
                    let _e2378 = local_43;
                    let _e2379 = (_e2378 + 1i);
                    if (_e2379 < _e2047) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2383 = local_44;
                                if _e2383 {
                                    let _e2386 = global.member_22[2u];
                                    phi_28383_ = _e2386;
                                    break;
                                }
                                let _e2389 = global.member_14[0i];
                                let _e2392 = global.member_14[_e2379];
                                let _e2412 = global.member_25[3u];
                                phi_28383_ = max((_e2412 * (length(vec3<f32>(_e2392[0].x, _e2392[1].x, _e2392[2].x)) / length(vec3<f32>(_e2389[0].x, _e2389[1].x, _e2389[2].x)))), min(_e2412, 1f));
                                break;
                            }
                        }
                        let _e2417 = phi_28383_;
                        let _e2420 = global.member_18[_e2379];
                        let _e2425 = (_e2027 + (_e2034 * (_e2420 * (1f + (_e2417 * _e2077)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2429 = global.member_14[_e2379];
                                let _e2434 = (_e2429 * vec4<f32>(_e2425.x, _e2425.y, _e2425.z, 1f));
                                let _e2436 = (_e2434.x < 0f);
                                phi_10668_ = _e2436;
                                if !(_e2436) {
                                    phi_10668_ = (_e2434.x > 1f);
                                }
                                let _e2440 = phi_10668_;
                                phi_10675_ = _e2440;
                                if !(_e2440) {
                                    phi_10675_ = (_e2434.y < 0f);
                                }
                                let _e2445 = phi_10675_;
                                phi_10682_ = _e2445;
                                if !(_e2445) {
                                    phi_10682_ = (_e2434.y > 1f);
                                }
                                let _e2450 = phi_10682_;
                                if _e2450 {
                                    phi_28402_ = 1f;
                                    break;
                                }
                                let _e2458 = global.member_23;
                                let _e2459 = _e2458.xy;
                                let _e2460 = (vec2<f32>(f32((_e2379 & 1i)), f32((_e2379 >> bitcast<u32>(1i)))) * _e2459);
                                let _e2465 = global.member_19[_e2379];
                                let _e2466 = (min(_e2434.z, 1f) - _e2465);
                                let _e2469 = (_e2460 + (_e2434.xy * _e2459));
                                let _e2471 = global.member_22;
                                let _e2472 = _e2471.xy;
                                let _e2473 = (_e2472 * 0.5f);
                                let _e2474 = (_e2460 + _e2473);
                                let _e2476 = ((_e2460 + _e2459) - _e2473);
                                let _e2481 = vec4<f32>(_e2474.x, _e2474.y, _e2476.x, _e2476.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2484 = local_45;
                                        let _e2485 = i32(_e2484);
                                        if (_e2485 > 0i) {
                                            let _e2488 = global_3;
                                            let _e2492 = global.member_10[3u];
                                            let _e2500 = (fract((52.982918f * fract(dot((_e2488.xy + vec2((5.588238f * _e2492))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28401_ = vec2<f32>(cos(_e2500), sin(_e2500));
                                            phi_28399_ = 0f;
                                            phi_28398_ = 0f;
                                            phi_28397_ = 0i;
                                            loop {
                                                let _e2507 = phi_28401_;
                                                let _e2509 = phi_28399_;
                                                let _e2511 = phi_28398_;
                                                let _e2513 = phi_28397_;
                                                local_46 = _e2511;
                                                local_47 = _e2509;
                                                if (_e2513 < _e2485) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2517 = ((f32(_e2513) + 0.5f) * (1f / f32(_e2485)));
                                                    let _e2521 = (1f - (0.5f * _e2517));
                                                    let _e2526 = clamp((_e2469 + ((_e2507 * sqrt(_e2517)) * (_e2472 * _e2417))), _e2481.xy, _e2481.zw);
                                                    let _e2531 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2526.x, _e2526.y, _e2466).xy, _e2466);
                                                    phi_28401_ = vec2<f32>(((_e2507.x * -0.7373688f) - (_e2507.y * 0.6754903f)), ((_e2507.x * 0.6754903f) + (_e2507.y * -0.7373688f)));
                                                    phi_28399_ = (_e2509 + _e2521);
                                                    phi_28398_ = (_e2511 + (_e2521 * _e2531));
                                                    phi_28397_ = (_e2513 + 1i);
                                                }
                                            }
                                            let _e2546 = local_46;
                                            let _e2548 = local_47;
                                            phi_28400_ = (_e2546 / _e2548);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2553 = global.member_22[2u];
                                                let _e2554 = i32(_e2553);
                                                if (_e2554 <= 0i) {
                                                    let _e2558 = clamp(_e2469, _e2481.xy, _e2481.zw);
                                                    let _e2563 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2558.x, _e2558.y, _e2466).xy, _e2466);
                                                    phi_28396_ = _e2563;
                                                    break;
                                                }
                                                let _e2565 = ((_e2469 / _e2472) + vec2<f32>(0.5f, 0.5f));
                                                let _e2566 = floor(_e2565);
                                                let _e2567 = (_e2565 - _e2566);
                                                let _e2569 = (_e2554 == 1i);
                                                if _e2569 {
                                                    let _e2570 = (_e2567 * 2f);
                                                    local_21[0i] = (vec2<f32>(3f, 3f) - _e2570);
                                                    local_21[1i] = (vec2<f32>(1f, 1f) + _e2570);
                                                    let _e2576 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(2f, 2f) - _e2567) / _e2576) - vec2<f32>(1f, 1f));
                                                    let _e2580 = local_21[1i];
                                                    local_22[1i] = ((_e2567 / _e2580) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2584 = (_e2567 * 3f);
                                                    local_21[0i] = (vec2<f32>(4f, 4f) - _e2584);
                                                    local_21[1i] = vec2<f32>(7f, 7f);
                                                    local_21[2i] = (vec2<f32>(1f, 1f) + _e2584);
                                                    let _e2592 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(3f, 3f) - (_e2567 * 2f)) / _e2592) - vec2<f32>(2f, 2f));
                                                    let _e2597 = local_21[1i];
                                                    local_22[1i] = ((vec2<f32>(3f, 3f) + _e2567) / _e2597);
                                                    let _e2600 = local_21[2i];
                                                    local_22[2i] = ((_e2567 / _e2600) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2605 = select(3i, 2i, _e2569);
                                                phi_28389_ = 0f;
                                                phi_28386_ = 0i;
                                                loop {
                                                    let _e2607 = phi_28389_;
                                                    let _e2609 = phi_28386_;
                                                    local_48 = _e2607;
                                                    if (_e2609 < _e2605) {
                                                        phi_28395_ = _e2607;
                                                        phi_28392_ = 0i;
                                                        loop {
                                                            let _e2612 = phi_28395_;
                                                            let _e2614 = phi_28392_;
                                                            local_110 = _e2612;
                                                            if (_e2614 < _e2605) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2618 = local_22[_e2614][0u];
                                                                let _e2621 = local_22[_e2609][1u];
                                                                let _e2627 = clamp((_e2472 * ((_e2566 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2618, _e2621))), _e2481.xy, _e2481.zw);
                                                                let _e2630 = local_21[_e2614][0u];
                                                                let _e2633 = local_21[_e2609][1u];
                                                                let _e2639 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2627.x, _e2627.y, _e2466).xy, _e2466);
                                                                phi_28395_ = (_e2612 + ((_e2630 * _e2633) * _e2639));
                                                                phi_28392_ = (_e2614 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10416 = local_110;
                                                        phi_28389_ = _e10416;
                                                        phi_28386_ = (_e2609 + 1i);
                                                    }
                                                }
                                                let _e2645 = local_48;
                                                phi_28396_ = (_e2645 * select(0.0069444445f, 0.0625f, _e2569));
                                                break;
                                            }
                                        }
                                        let _e2648 = phi_28396_;
                                        phi_28400_ = _e2648;
                                        break;
                                    }
                                }
                                let _e2650 = phi_28400_;
                                phi_28402_ = _e2650;
                                break;
                            }
                        }
                        let _e2652 = phi_28402_;
                        local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2655 = local_26[_e2379];
                        phi_28428_ = mix(_e2363, _e2652, _e2376);
                        phi_28425_ = mix(_e2367, _e2655, vec3(_e2376));
                    } else {
                        phi_28428_ = mix(_e2363, 1f, _e2376);
                        phi_28425_ = _e2367;
                    }
                    let _e2660 = phi_28428_;
                    let _e2662 = phi_28425_;
                    phi_28427_ = _e2660;
                    phi_28424_ = _e2662;
                }
                let _e2664 = phi_28427_;
                let _e2666 = phi_28424_;
                let _e2669 = global.member_22[3u];
                phi_28430_ = select(vec3<f32>(1f, 1f, 1f), _e2666, vec3((_e2669 > 0.5f)));
                phi_28429_ = _e2664;
                break;
            }
        }
        let _e2674 = phi_28430_;
        let _e2676 = phi_28429_;
        phi_29708_ = _e2676;
        if (_e2676 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2680 = smoothstep(0f, 0.05f, dot(_e2019, _e2023));
                    let _e2683 = global.member_21[1u];
                    if ((_e2683 < 0.5f) || (_e2680 <= 0f)) {
                        phi_28510_ = 1f;
                        break;
                    }
                    let _e2689 = global.member_24[3u];
                    let _e2690 = i32(_e2689);
                    let _e2691 = global_3;
                    let _e2693 = vec2<i32>(_e2691.xy);
                    let _e2703 = i32(_e2683);
                    let _e2705 = local_49;
                    let _e2709 = local_50;
                    phi_28490_ = 0f;
                    phi_28489_ = 255f;
                    phi_28488_ = 0f;
                    phi_28487_ = -1i;
                    phi_28497_ = (0.1f * _e2709);
                    loop {
                        let _e2712 = phi_28490_;
                        let _e2714 = phi_28489_;
                        let _e2716 = phi_28488_;
                        let _e2718 = phi_28487_;
                        let _e2720 = phi_28497_;
                        local_52 = _e2716;
                        local_53 = _e2716;
                        local_54 = _e2712;
                        local_55 = _e2714;
                        if (_e2718 <= 1i) {
                            phi_28505_ = _e2716;
                            phi_28501_ = _e2712;
                            phi_28496_ = _e2720;
                            phi_28492_ = -1i;
                            phi_31118_ = _e2714;
                            loop {
                                let _e2723 = phi_28505_;
                                let _e2725 = phi_28501_;
                                let _e2727 = phi_28496_;
                                let _e2729 = phi_28492_;
                                let _e2731 = phi_31118_;
                                local_111 = _e2725;
                                local_112 = _e2731;
                                local_113 = _e2723;
                                local_114 = _e2727;
                                if (_e2729 <= 1i) {
                                    let _e2734 = ((_e2693 >> bitcast<vec2<u32>>(vec2(_e2690))) + vec2<i32>(_e2729, _e2718));
                                    let _e2736 = (_e2734.x < 0i);
                                    phi_11171_ = _e2736;
                                    if !(_e2736) {
                                        phi_11171_ = (_e2734.y < 0i);
                                    }
                                    let _e2741 = phi_11171_;
                                    phi_11179_ = _e2741;
                                    if !(_e2741) {
                                        phi_11179_ = (_e2734.x >= _e2703);
                                    }
                                    let _e2745 = phi_11179_;
                                    if _e2745 {
                                        phi_31130_ = _e2723;
                                        phi_31129_ = _e2725;
                                        phi_31127_ = _e2727;
                                        phi_31119_ = _e2731;
                                        continue;
                                    }
                                    let _e2750 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2693) / vec2(f32((1i << bitcast<u32>(_e2690))))) - vec2<f32>(_e2734)))), vec2<f32>(0f, 0f));
                                    let _e2753 = (_e2750.x * _e2750.y);
                                    let _e2759 = global_4.member[((_e2734.y * _e2703) + _e2734.x)];
                                    let _e2763 = local_51;
                                    let _e2765 = abs((bitcast<f32>((_e2759 & 4294967040u)) - _e2763));
                                    let _e2766 = (_e2765 < _e2727);
                                    phi_31122_ = _e2731;
                                    if _e2766 {
                                        phi_31122_ = f32((_e2759 & 255u));
                                    }
                                    let _e2770 = phi_31122_;
                                    let _e2771 = select(_e2727, _e2765, _e2766);
                                    if ((_e2753 <= 0f) || (_e2765 > ((0.005f * _e2705) + 0.001f))) {
                                        phi_31130_ = _e2723;
                                        phi_31129_ = _e2725;
                                        phi_31127_ = _e2771;
                                        phi_31119_ = _e2770;
                                        continue;
                                    }
                                    phi_31130_ = (_e2723 + _e2753);
                                    phi_31129_ = (_e2725 + (_e2753 * f32((_e2759 & 255u))));
                                    phi_31127_ = _e2771;
                                    phi_31119_ = _e2770;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2781 = phi_31130_;
                                    let _e2783 = phi_31129_;
                                    let _e2785 = phi_31127_;
                                    let _e2787 = phi_31119_;
                                    phi_28505_ = _e2781;
                                    phi_28501_ = _e2783;
                                    phi_28496_ = _e2785;
                                    phi_28492_ = (_e2729 + 1i);
                                    phi_31118_ = _e2787;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e10434 = local_111;
                            phi_28490_ = _e10434;
                            let _e10437 = local_112;
                            phi_28489_ = _e10437;
                            let _e10440 = local_113;
                            phi_28488_ = _e10440;
                            phi_28487_ = (_e2718 + 1i);
                            let _e10444 = local_114;
                            phi_28497_ = _e10444;
                        }
                    }
                    let _e2791 = local_52;
                    if (_e2791 > 0f) {
                        let _e2794 = local_53;
                        let _e2797 = local_54;
                        phi_28491_ = (_e2797 / (255f * _e2794));
                    } else {
                        let _e2800 = local_55;
                        phi_28491_ = (_e2800 * 0.003921569f);
                    }
                    let _e2803 = phi_28491_;
                    phi_28510_ = mix(1f, _e2803, _e2680);
                    break;
                }
            }
            let _e2806 = phi_28510_;
            phi_29708_ = (_e2676 * _e2806);
        }
        let _e2809 = phi_29708_;
        phi_29707_ = _e2809;
        phi_29352_ = (_e1998 * _e2674);
    }
    let _e2812 = phi_29707_;
    let _e2814 = phi_29352_;
    let _e2816 = global.member_5;
    let _e2820 = global.member_4[3u];
    let _e2821 = (_e2816.xyz * _e2820);
    let _e2822 = (_e968 > 0.5f);
    if _e2822 {
        phi_29009_ = 1f;
    } else {
        let _e2825 = global_15.member_4[3u];
        if _e370 {
            phi_28880_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e520.x > 0f) {
                let _e2830 = textureSampleGrad(global_27, global_12, _e518, _e516.xy, _e516.zw);
                phi_28880_ = (_e2830 * _e520.x);
            }
            let _e2833 = phi_28880_;
            phi_29006_ = _e2833;
            if (_e520.y > 0f) {
                let _e2838 = textureSampleGrad(global_27, global_12, _e514, _e512.xy, _e512.zw);
                phi_29006_ = (_e2833 + (_e2838 * _e520.y));
            }
            let _e2842 = phi_29006_;
            phi_29007_ = _e2842;
            if (_e520.z > 0f) {
                let _e2847 = textureSampleGrad(global_27, global_12, _e510, _e508.xy, _e508.zw);
                phi_29007_ = (_e2842 + (_e2847 * _e520.z));
            }
            let _e2851 = phi_29007_;
            phi_29008_ = _e2851;
        } else {
            let _e2852 = textureSample(global_27, global_12, _e366);
            phi_29008_ = _e2852;
        }
        let _e2854 = phi_29008_;
        phi_29009_ = (1f + (_e2825 * (_e2854.x - 1f)));
    }
    let _e2860 = phi_29009_;
    phi_29127_ = _e2860;
    if _e969 {
        let _e2863 = global_15.member_4[3u];
        if _e370 {
            phi_29034_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e520.x > 0f) {
                let _e2868 = textureSampleGrad(global_32, global_12, _e518, _e516.xy, _e516.zw);
                phi_29034_ = (_e2868 * _e520.x);
            }
            let _e2871 = phi_29034_;
            phi_29046_ = _e2871;
            if (_e520.y > 0f) {
                let _e2876 = textureSampleGrad(global_32, global_12, _e514, _e512.xy, _e512.zw);
                phi_29046_ = (_e2871 + (_e2876 * _e520.y));
            }
            let _e2880 = phi_29046_;
            phi_29047_ = _e2880;
            if (_e520.z > 0f) {
                let _e2885 = textureSampleGrad(global_32, global_12, _e510, _e508.xy, _e508.zw);
                phi_29047_ = (_e2880 + (_e2885 * _e520.z));
            }
            let _e2889 = phi_29047_;
            phi_29048_ = _e2889;
        } else {
            let _e2890 = textureSample(global_32, global_12, _e366);
            phi_29048_ = _e2890;
        }
        let _e2892 = phi_29048_;
        phi_29127_ = ((1f + (_e2863 * (_e2892.x - 1f))) * _e1012.w);
    }
    let _e2900 = phi_29127_;
    let _e2902 = global_16[3u];
    let _e2903 = abs(_e2902);
    phi_29811_ = _e2900;
    if (_e2903 > 0f) {
        phi_29811_ = (_e2900 * min(_e2903, 1f));
    }
    let _e2908 = phi_29811_;
    if !(_e2004) {
        let _e2911 = (_e2814 * mix(1f, 0.55f, _e1996));
        let _e2912 = dot(_e2019, _e2023);
        let _e2919 = global_15.member_1[3u];
        let _e2923 = global_15.member_1[2u];
        let _e2930 = global.member_29[0u];
        if (_e2930 > 0.5f) {
            let _e2933 = global.member_29;
            let _e2940 = ((_e2933.z * _e2019.x) - (_e2933.w * _e2019.z));
            let _e2944 = ((_e2933.w * _e2019.x) + (_e2933.z * _e2019.z));
            let _e2948 = (1.092548f * _e2940);
            local_20 = array<f32, 9>(0.282095f, (0.488603f * _e2019.y), (0.488603f * _e2944), (0.488603f * _e2940), (_e2948 * _e2019.y), ((1.092548f * _e2019.y) * _e2944), (0.315392f * (((3f * _e2944) * _e2944) - 1f)), (_e2948 * _e2944), (0.546274f * ((_e2940 * _e2940) - (_e2019.y * _e2019.y))));
            phi_30620_ = vec3<f32>(0f, 0f, 0f);
            phi_30619_ = 0i;
            loop {
                let _e2963 = phi_30620_;
                let _e2965 = phi_30619_;
                local_56 = _e2963;
                if (_e2965 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2969 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e2965, 0i)), 0i);
                    let _e2972 = local_20[_e2965];
                    phi_30620_ = (_e2963 + (_e2969.xyz * _e2972));
                    phi_30619_ = (_e2965 + 1i);
                }
            }
            let _e2977 = local_56;
            let _e2981 = global.member_29[1u];
            phi_30621_ = (max(_e2977, vec3<f32>(0f, 0f, 0f)) * _e2981);
        } else {
            let _e2984 = global.member_9;
            let _e2987 = global.member_8;
            let _e2996 = global.member_8[3u];
            phi_30621_ = (mix(_e2984.xyz, _e2987.xyz, vec3(((_e2019.y * 0.5f) + 0.5f))) * _e2996);
        }
        let _e2999 = phi_30621_;
        let _e3005 = ((_e2911 * ((_e2999 * _e2908) + ((_e2821 * max(_e2912, 0f)) * _e2812))) + ((_e2821 * ((pow(max(dot(_e2019, _e2031), 0f), _e2919) * _e2923) * step(0f, _e2912))) * _e2812));
        let _e3008 = global.member_34[1u];
        phi_30780_ = _e3005;
        phi_30750_ = _e2999;
        if (_e3008 > 0.5f) {
            let _e3013 = global.member_34[0u];
            phi_30631_ = _e2999;
            phi_30630_ = 0i;
            loop {
                let _e3016 = phi_30631_;
                let _e3018 = phi_30630_;
                local_57 = _e3016;
                local_115 = _e3016;
                if (_e3018 < i32(_e3008)) {
                    let _e3021 = (8i * (i32(_e3013) + _e3018));
                    let _e3025 = global_6.member[(_e3021 + 3i)];
                    let _e3026 = bitcast<vec4<f32>>(_e3025);
                    let _e3029 = global_6.member[_e3021];
                    let _e3030 = bitcast<vec4<f32>>(_e3029);
                    let _e3034 = global_6.member[(_e3021 + 1i)];
                    let _e3035 = bitcast<vec4<f32>>(_e3034);
                    let _e3039 = global_6.member[(_e3021 + 2i)];
                    let _e3040 = bitcast<vec4<f32>>(_e3039);
                    let _e3041 = _e3030.xyz;
                    let _e3045 = _e3035.xyz;
                    let _e3049 = _e3040.xyz;
                    let _e3053 = vec3<f32>((dot(_e3041, _e2027) + _e3030.w), (dot(_e3045, _e2027) + _e3035.w), (dot(_e3049, _e2027) + _e3040.w));
                    let _e3054 = _e3026.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e3058 = (_e3054 - abs(_e3053));
                            let _e3063 = min(_e3058.x, min(_e3058.y, _e3058.z));
                            if (_e3063 <= 0f) {
                                phi_31111_ = 0f;
                                break;
                            }
                            if (_e3026.w <= 0f) {
                                phi_31111_ = 1f;
                                break;
                            }
                            let _e3067 = min((_e3063 / _e3026.w), 1f);
                            phi_31111_ = ((_e3067 * _e3067) * (3f - (2f * _e3067)));
                            break;
                        }
                    }
                    let _e3073 = phi_31111_;
                    if (_e3073 <= 0f) {
                        phi_31187_ = _e3016;
                        continue;
                    }
                    let _e3078 = global_6.member[(_e3021 + 4i)];
                    let _e3080 = bitcast<vec4<f32>>(_e3078).xyz;
                    let _e3084 = global_6.member[(_e3021 + 5i)];
                    let _e3085 = bitcast<vec4<f32>>(_e3084);
                    let _e3090 = global_6.member[(_e3021 + 6i)][0u];
                    let _e3091 = bitcast<i32>(_e3090);
                    let _e3092 = dot(_e3041, _e2019);
                    let _e3093 = dot(_e3045, _e2019);
                    let _e3094 = dot(_e3049, _e2019);
                    let _e3095 = vec3<f32>(_e3092, _e3093, _e3094);
                    let _e3101 = ((_e2027 + (_e2019 * _e3085.x)) + (_e2029 * _e3085.y));
                    let _e3116 = clamp(((((vec3<f32>((dot(_e3041, _e3101) + _e3030.w), (dot(_e3045, _e3101) + _e3035.w), (dot(_e3049, _e3101) + _e3040.w)) + _e3054) / max((_e3054 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e3080) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e3080 - vec3<f32>(1f, 1f, 1f)));
                    let _e3117 = vec3<i32>(_e3080);
                    let _e3121 = min(vec3<i32>(_e3116), max((_e3117 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e3123 = (_e3116 - vec3<f32>(_e3121));
                    let _e3124 = (0.488603f * _e3093);
                    let _e3125 = (0.488603f * _e3094);
                    let _e3126 = (0.488603f * _e3092);
                    let _e3127 = (1.092548f * _e3092);
                    let _e3128 = (_e3127 * _e3093);
                    let _e3130 = ((1.092548f * _e3093) * _e3094);
                    let _e3134 = (0.315392f * (((3f * _e3094) * _e3094) - 1f));
                    let _e3135 = (_e3127 * _e3094);
                    let _e3139 = (0.546274f * ((_e3092 * _e3092) - (_e3093 * _e3093)));
                    let _e3140 = (_e3117 - vec3<i32>(1i, 1i, 1i));
                    let _e3141 = min(_e3121, _e3140);
                    let _e3152 = (_e3091 + ((_e3141.x + (_e3117.x * (_e3141.y + (_e3117.y * _e3141.z)))) * 4i));
                    let _e3153 = (vec3<f32>(1f, 1f, 1f) - _e3123);
                    let _e3160 = ((((((vec3<f32>(_e3141) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3080) * _e3054) * 2f) - _e3054) - _e3053);
                    let _e3166 = (dot((_e3160 * inverseSqrt(max(dot(_e3160, _e3160), 0.0000000001f))), _e3095) + 1f);
                    let _e3169 = (_e3153.x * _e3153.y);
                    let _e3176 = (_e3152 + 3i);
                    let _e3180 = global_6.member[_e3176][1u];
                    let _e3185 = (((_e3169 * _e3153.z) * ((0.25f * (_e3166 * _e3166)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3180).y > 0.5f)));
                    let _e3188 = global_6.member[_e3152];
                    let _e3192 = global_6.member[(_e3152 + 1i)];
                    let _e3196 = global_6.member[(_e3152 + 2i)];
                    let _e3199 = global_6.member[_e3176];
                    let _e3201 = unpack2x16float(_e3188.x);
                    let _e3203 = unpack2x16float(_e3188.y);
                    let _e3205 = unpack2x16float(_e3188.z);
                    let _e3207 = unpack2x16float(_e3188.w);
                    let _e3209 = unpack2x16float(_e3192.x);
                    let _e3211 = unpack2x16float(_e3192.y);
                    let _e3213 = unpack2x16float(_e3192.z);
                    let _e3215 = unpack2x16float(_e3192.w);
                    let _e3217 = unpack2x16float(_e3196.x);
                    let _e3219 = unpack2x16float(_e3196.y);
                    let _e3221 = unpack2x16float(_e3196.z);
                    let _e3223 = unpack2x16float(_e3196.w);
                    let _e3225 = unpack2x16float(_e3199.x);
                    let _e3281 = ((((((((((vec3<f32>(_e3201.x, _e3201.y, _e3203.x) * 0.282095f) + (vec3<f32>(_e3203.y, _e3205.x, _e3205.y) * _e3124)) + (vec3<f32>(_e3207.x, _e3207.y, _e3209.x) * _e3125)) + (vec3<f32>(_e3209.y, _e3211.x, _e3211.y) * _e3126)) + (vec3<f32>(_e3213.x, _e3213.y, _e3215.x) * _e3128)) + (vec3<f32>(_e3215.y, _e3217.x, _e3217.y) * _e3130)) + (vec3<f32>(_e3219.x, _e3219.y, _e3221.x) * _e3134)) + (vec3<f32>(_e3221.y, _e3223.x, _e3223.y) * _e3135)) + (vec3<f32>(_e3225.x, _e3225.y, unpack2x16float(_e3199.y).x) * _e3139)) * _e3185);
                    let _e3287 = min((_e3121 + vec3<i32>(1i, 0i, 0i)), _e3140);
                    let _e3296 = (_e3091 + ((_e3287.x + (_e3117.x * (_e3287.y + (_e3117.y * _e3287.z)))) * 4i));
                    let _e3303 = ((((((vec3<f32>(_e3287) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3080) * _e3054) * 2f) - _e3054) - _e3053);
                    let _e3309 = (dot((_e3303 * inverseSqrt(max(dot(_e3303, _e3303), 0.0000000001f))), _e3095) + 1f);
                    let _e3311 = (_e3123.x * _e3153.y);
                    let _e3317 = (_e3296 + 3i);
                    let _e3321 = global_6.member[_e3317][1u];
                    let _e3326 = (((_e3311 * _e3153.z) * ((0.25f * (_e3309 * _e3309)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3321).y > 0.5f)));
                    let _e3329 = global_6.member[_e3296];
                    let _e3333 = global_6.member[(_e3296 + 1i)];
                    let _e3337 = global_6.member[(_e3296 + 2i)];
                    let _e3340 = global_6.member[_e3317];
                    let _e3342 = unpack2x16float(_e3329.x);
                    let _e3344 = unpack2x16float(_e3329.y);
                    let _e3346 = unpack2x16float(_e3329.z);
                    let _e3348 = unpack2x16float(_e3329.w);
                    let _e3350 = unpack2x16float(_e3333.x);
                    let _e3352 = unpack2x16float(_e3333.y);
                    let _e3354 = unpack2x16float(_e3333.z);
                    let _e3356 = unpack2x16float(_e3333.w);
                    let _e3358 = unpack2x16float(_e3337.x);
                    let _e3360 = unpack2x16float(_e3337.y);
                    let _e3362 = unpack2x16float(_e3337.z);
                    let _e3364 = unpack2x16float(_e3337.w);
                    let _e3366 = unpack2x16float(_e3340.x);
                    let _e3422 = ((((((((((vec3<f32>(_e3342.x, _e3342.y, _e3344.x) * 0.282095f) + (vec3<f32>(_e3344.y, _e3346.x, _e3346.y) * _e3124)) + (vec3<f32>(_e3348.x, _e3348.y, _e3350.x) * _e3125)) + (vec3<f32>(_e3350.y, _e3352.x, _e3352.y) * _e3126)) + (vec3<f32>(_e3354.x, _e3354.y, _e3356.x) * _e3128)) + (vec3<f32>(_e3356.y, _e3358.x, _e3358.y) * _e3130)) + (vec3<f32>(_e3360.x, _e3360.y, _e3362.x) * _e3134)) + (vec3<f32>(_e3362.y, _e3364.x, _e3364.y) * _e3135)) + (vec3<f32>(_e3366.x, _e3366.y, unpack2x16float(_e3340.y).x) * _e3139)) * _e3326);
                    let _e3429 = min((_e3121 + vec3<i32>(0i, 1i, 0i)), _e3140);
                    let _e3438 = (_e3091 + ((_e3429.x + (_e3117.x * (_e3429.y + (_e3117.y * _e3429.z)))) * 4i));
                    let _e3445 = ((((((vec3<f32>(_e3429) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3080) * _e3054) * 2f) - _e3054) - _e3053);
                    let _e3451 = (dot((_e3445 * inverseSqrt(max(dot(_e3445, _e3445), 0.0000000001f))), _e3095) + 1f);
                    let _e3453 = (_e3153.x * _e3123.y);
                    let _e3459 = (_e3438 + 3i);
                    let _e3463 = global_6.member[_e3459][1u];
                    let _e3468 = (((_e3453 * _e3153.z) * ((0.25f * (_e3451 * _e3451)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3463).y > 0.5f)));
                    let _e3471 = global_6.member[_e3438];
                    let _e3475 = global_6.member[(_e3438 + 1i)];
                    let _e3479 = global_6.member[(_e3438 + 2i)];
                    let _e3482 = global_6.member[_e3459];
                    let _e3484 = unpack2x16float(_e3471.x);
                    let _e3486 = unpack2x16float(_e3471.y);
                    let _e3488 = unpack2x16float(_e3471.z);
                    let _e3490 = unpack2x16float(_e3471.w);
                    let _e3492 = unpack2x16float(_e3475.x);
                    let _e3494 = unpack2x16float(_e3475.y);
                    let _e3496 = unpack2x16float(_e3475.z);
                    let _e3498 = unpack2x16float(_e3475.w);
                    let _e3500 = unpack2x16float(_e3479.x);
                    let _e3502 = unpack2x16float(_e3479.y);
                    let _e3504 = unpack2x16float(_e3479.z);
                    let _e3506 = unpack2x16float(_e3479.w);
                    let _e3508 = unpack2x16float(_e3482.x);
                    let _e3564 = ((((((((((vec3<f32>(_e3484.x, _e3484.y, _e3486.x) * 0.282095f) + (vec3<f32>(_e3486.y, _e3488.x, _e3488.y) * _e3124)) + (vec3<f32>(_e3490.x, _e3490.y, _e3492.x) * _e3125)) + (vec3<f32>(_e3492.y, _e3494.x, _e3494.y) * _e3126)) + (vec3<f32>(_e3496.x, _e3496.y, _e3498.x) * _e3128)) + (vec3<f32>(_e3498.y, _e3500.x, _e3500.y) * _e3130)) + (vec3<f32>(_e3502.x, _e3502.y, _e3504.x) * _e3134)) + (vec3<f32>(_e3504.y, _e3506.x, _e3506.y) * _e3135)) + (vec3<f32>(_e3508.x, _e3508.y, unpack2x16float(_e3482.y).x) * _e3139)) * _e3468);
                    let _e3571 = min((_e3121 + vec3<i32>(1i, 1i, 0i)), _e3140);
                    let _e3580 = (_e3091 + ((_e3571.x + (_e3117.x * (_e3571.y + (_e3117.y * _e3571.z)))) * 4i));
                    let _e3587 = ((((((vec3<f32>(_e3571) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3080) * _e3054) * 2f) - _e3054) - _e3053);
                    let _e3593 = (dot((_e3587 * inverseSqrt(max(dot(_e3587, _e3587), 0.0000000001f))), _e3095) + 1f);
                    let _e3594 = (_e3123.x * _e3123.y);
                    let _e3600 = (_e3580 + 3i);
                    let _e3604 = global_6.member[_e3600][1u];
                    let _e3609 = (((_e3594 * _e3153.z) * ((0.25f * (_e3593 * _e3593)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3604).y > 0.5f)));
                    let _e3612 = global_6.member[_e3580];
                    let _e3616 = global_6.member[(_e3580 + 1i)];
                    let _e3620 = global_6.member[(_e3580 + 2i)];
                    let _e3623 = global_6.member[_e3600];
                    let _e3625 = unpack2x16float(_e3612.x);
                    let _e3627 = unpack2x16float(_e3612.y);
                    let _e3629 = unpack2x16float(_e3612.z);
                    let _e3631 = unpack2x16float(_e3612.w);
                    let _e3633 = unpack2x16float(_e3616.x);
                    let _e3635 = unpack2x16float(_e3616.y);
                    let _e3637 = unpack2x16float(_e3616.z);
                    let _e3639 = unpack2x16float(_e3616.w);
                    let _e3641 = unpack2x16float(_e3620.x);
                    let _e3643 = unpack2x16float(_e3620.y);
                    let _e3645 = unpack2x16float(_e3620.z);
                    let _e3647 = unpack2x16float(_e3620.w);
                    let _e3649 = unpack2x16float(_e3623.x);
                    let _e3705 = ((((((((((vec3<f32>(_e3625.x, _e3625.y, _e3627.x) * 0.282095f) + (vec3<f32>(_e3627.y, _e3629.x, _e3629.y) * _e3124)) + (vec3<f32>(_e3631.x, _e3631.y, _e3633.x) * _e3125)) + (vec3<f32>(_e3633.y, _e3635.x, _e3635.y) * _e3126)) + (vec3<f32>(_e3637.x, _e3637.y, _e3639.x) * _e3128)) + (vec3<f32>(_e3639.y, _e3641.x, _e3641.y) * _e3130)) + (vec3<f32>(_e3643.x, _e3643.y, _e3645.x) * _e3134)) + (vec3<f32>(_e3645.y, _e3647.x, _e3647.y) * _e3135)) + (vec3<f32>(_e3649.x, _e3649.y, unpack2x16float(_e3623.y).x) * _e3139)) * _e3609);
                    let _e3712 = min((_e3121 + vec3<i32>(0i, 0i, 1i)), _e3140);
                    let _e3721 = (_e3091 + ((_e3712.x + (_e3117.x * (_e3712.y + (_e3117.y * _e3712.z)))) * 4i));
                    let _e3728 = ((((((vec3<f32>(_e3712) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3080) * _e3054) * 2f) - _e3054) - _e3053);
                    let _e3734 = (dot((_e3728 * inverseSqrt(max(dot(_e3728, _e3728), 0.0000000001f))), _e3095) + 1f);
                    let _e3741 = (_e3721 + 3i);
                    let _e3745 = global_6.member[_e3741][1u];
                    let _e3750 = (((_e3169 * _e3123.z) * ((0.25f * (_e3734 * _e3734)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3745).y > 0.5f)));
                    let _e3753 = global_6.member[_e3721];
                    let _e3757 = global_6.member[(_e3721 + 1i)];
                    let _e3761 = global_6.member[(_e3721 + 2i)];
                    let _e3764 = global_6.member[_e3741];
                    let _e3766 = unpack2x16float(_e3753.x);
                    let _e3768 = unpack2x16float(_e3753.y);
                    let _e3770 = unpack2x16float(_e3753.z);
                    let _e3772 = unpack2x16float(_e3753.w);
                    let _e3774 = unpack2x16float(_e3757.x);
                    let _e3776 = unpack2x16float(_e3757.y);
                    let _e3778 = unpack2x16float(_e3757.z);
                    let _e3780 = unpack2x16float(_e3757.w);
                    let _e3782 = unpack2x16float(_e3761.x);
                    let _e3784 = unpack2x16float(_e3761.y);
                    let _e3786 = unpack2x16float(_e3761.z);
                    let _e3788 = unpack2x16float(_e3761.w);
                    let _e3790 = unpack2x16float(_e3764.x);
                    let _e3846 = ((((((((((vec3<f32>(_e3766.x, _e3766.y, _e3768.x) * 0.282095f) + (vec3<f32>(_e3768.y, _e3770.x, _e3770.y) * _e3124)) + (vec3<f32>(_e3772.x, _e3772.y, _e3774.x) * _e3125)) + (vec3<f32>(_e3774.y, _e3776.x, _e3776.y) * _e3126)) + (vec3<f32>(_e3778.x, _e3778.y, _e3780.x) * _e3128)) + (vec3<f32>(_e3780.y, _e3782.x, _e3782.y) * _e3130)) + (vec3<f32>(_e3784.x, _e3784.y, _e3786.x) * _e3134)) + (vec3<f32>(_e3786.y, _e3788.x, _e3788.y) * _e3135)) + (vec3<f32>(_e3790.x, _e3790.y, unpack2x16float(_e3764.y).x) * _e3139)) * _e3750);
                    let _e3853 = min((_e3121 + vec3<i32>(1i, 0i, 1i)), _e3140);
                    let _e3862 = (_e3091 + ((_e3853.x + (_e3117.x * (_e3853.y + (_e3117.y * _e3853.z)))) * 4i));
                    let _e3869 = ((((((vec3<f32>(_e3853) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3080) * _e3054) * 2f) - _e3054) - _e3053);
                    let _e3875 = (dot((_e3869 * inverseSqrt(max(dot(_e3869, _e3869), 0.0000000001f))), _e3095) + 1f);
                    let _e3881 = (_e3862 + 3i);
                    let _e3885 = global_6.member[_e3881][1u];
                    let _e3890 = (((_e3311 * _e3123.z) * ((0.25f * (_e3875 * _e3875)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3885).y > 0.5f)));
                    let _e3893 = global_6.member[_e3862];
                    let _e3897 = global_6.member[(_e3862 + 1i)];
                    let _e3901 = global_6.member[(_e3862 + 2i)];
                    let _e3904 = global_6.member[_e3881];
                    let _e3906 = unpack2x16float(_e3893.x);
                    let _e3908 = unpack2x16float(_e3893.y);
                    let _e3910 = unpack2x16float(_e3893.z);
                    let _e3912 = unpack2x16float(_e3893.w);
                    let _e3914 = unpack2x16float(_e3897.x);
                    let _e3916 = unpack2x16float(_e3897.y);
                    let _e3918 = unpack2x16float(_e3897.z);
                    let _e3920 = unpack2x16float(_e3897.w);
                    let _e3922 = unpack2x16float(_e3901.x);
                    let _e3924 = unpack2x16float(_e3901.y);
                    let _e3926 = unpack2x16float(_e3901.z);
                    let _e3928 = unpack2x16float(_e3901.w);
                    let _e3930 = unpack2x16float(_e3904.x);
                    let _e3986 = ((((((((((vec3<f32>(_e3906.x, _e3906.y, _e3908.x) * 0.282095f) + (vec3<f32>(_e3908.y, _e3910.x, _e3910.y) * _e3124)) + (vec3<f32>(_e3912.x, _e3912.y, _e3914.x) * _e3125)) + (vec3<f32>(_e3914.y, _e3916.x, _e3916.y) * _e3126)) + (vec3<f32>(_e3918.x, _e3918.y, _e3920.x) * _e3128)) + (vec3<f32>(_e3920.y, _e3922.x, _e3922.y) * _e3130)) + (vec3<f32>(_e3924.x, _e3924.y, _e3926.x) * _e3134)) + (vec3<f32>(_e3926.y, _e3928.x, _e3928.y) * _e3135)) + (vec3<f32>(_e3930.x, _e3930.y, unpack2x16float(_e3904.y).x) * _e3139)) * _e3890);
                    let _e3993 = min((_e3121 + vec3<i32>(0i, 1i, 1i)), _e3140);
                    let _e4002 = (_e3091 + ((_e3993.x + (_e3117.x * (_e3993.y + (_e3117.y * _e3993.z)))) * 4i));
                    let _e4009 = ((((((vec3<f32>(_e3993) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3080) * _e3054) * 2f) - _e3054) - _e3053);
                    let _e4015 = (dot((_e4009 * inverseSqrt(max(dot(_e4009, _e4009), 0.0000000001f))), _e3095) + 1f);
                    let _e4021 = (_e4002 + 3i);
                    let _e4025 = global_6.member[_e4021][1u];
                    let _e4030 = (((_e3453 * _e3123.z) * ((0.25f * (_e4015 * _e4015)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4025).y > 0.5f)));
                    let _e4033 = global_6.member[_e4002];
                    let _e4037 = global_6.member[(_e4002 + 1i)];
                    let _e4041 = global_6.member[(_e4002 + 2i)];
                    let _e4044 = global_6.member[_e4021];
                    let _e4046 = unpack2x16float(_e4033.x);
                    let _e4048 = unpack2x16float(_e4033.y);
                    let _e4050 = unpack2x16float(_e4033.z);
                    let _e4052 = unpack2x16float(_e4033.w);
                    let _e4054 = unpack2x16float(_e4037.x);
                    let _e4056 = unpack2x16float(_e4037.y);
                    let _e4058 = unpack2x16float(_e4037.z);
                    let _e4060 = unpack2x16float(_e4037.w);
                    let _e4062 = unpack2x16float(_e4041.x);
                    let _e4064 = unpack2x16float(_e4041.y);
                    let _e4066 = unpack2x16float(_e4041.z);
                    let _e4068 = unpack2x16float(_e4041.w);
                    let _e4070 = unpack2x16float(_e4044.x);
                    let _e4126 = ((((((((((vec3<f32>(_e4046.x, _e4046.y, _e4048.x) * 0.282095f) + (vec3<f32>(_e4048.y, _e4050.x, _e4050.y) * _e3124)) + (vec3<f32>(_e4052.x, _e4052.y, _e4054.x) * _e3125)) + (vec3<f32>(_e4054.y, _e4056.x, _e4056.y) * _e3126)) + (vec3<f32>(_e4058.x, _e4058.y, _e4060.x) * _e3128)) + (vec3<f32>(_e4060.y, _e4062.x, _e4062.y) * _e3130)) + (vec3<f32>(_e4064.x, _e4064.y, _e4066.x) * _e3134)) + (vec3<f32>(_e4066.y, _e4068.x, _e4068.y) * _e3135)) + (vec3<f32>(_e4070.x, _e4070.y, unpack2x16float(_e4044.y).x) * _e3139)) * _e4030);
                    let _e4133 = min((_e3121 + vec3<i32>(1i, 1i, 1i)), _e3140);
                    let _e4142 = (_e3091 + ((_e4133.x + (_e3117.x * (_e4133.y + (_e3117.y * _e4133.z)))) * 4i));
                    let _e4149 = ((((((vec3<f32>(_e4133) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3080) * _e3054) * 2f) - _e3054) - _e3053);
                    let _e4155 = (dot((_e4149 * inverseSqrt(max(dot(_e4149, _e4149), 0.0000000001f))), _e3095) + 1f);
                    let _e4161 = (_e4142 + 3i);
                    let _e4165 = global_6.member[_e4161][1u];
                    let _e4170 = (((_e3594 * _e3123.z) * ((0.25f * (_e4155 * _e4155)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4165).y > 0.5f)));
                    let _e4173 = global_6.member[_e4142];
                    let _e4177 = global_6.member[(_e4142 + 1i)];
                    let _e4181 = global_6.member[(_e4142 + 2i)];
                    let _e4184 = global_6.member[_e4161];
                    let _e4186 = unpack2x16float(_e4173.x);
                    let _e4188 = unpack2x16float(_e4173.y);
                    let _e4190 = unpack2x16float(_e4173.z);
                    let _e4192 = unpack2x16float(_e4173.w);
                    let _e4194 = unpack2x16float(_e4177.x);
                    let _e4196 = unpack2x16float(_e4177.y);
                    let _e4198 = unpack2x16float(_e4177.z);
                    let _e4200 = unpack2x16float(_e4177.w);
                    let _e4202 = unpack2x16float(_e4181.x);
                    let _e4204 = unpack2x16float(_e4181.y);
                    let _e4206 = unpack2x16float(_e4181.z);
                    let _e4208 = unpack2x16float(_e4181.w);
                    let _e4210 = unpack2x16float(_e4184.x);
                    let _e4266 = ((((((((((vec3<f32>(_e4186.x, _e4186.y, _e4188.x) * 0.282095f) + (vec3<f32>(_e4188.y, _e4190.x, _e4190.y) * _e3124)) + (vec3<f32>(_e4192.x, _e4192.y, _e4194.x) * _e3125)) + (vec3<f32>(_e4194.y, _e4196.x, _e4196.y) * _e3126)) + (vec3<f32>(_e4198.x, _e4198.y, _e4200.x) * _e3128)) + (vec3<f32>(_e4200.y, _e4202.x, _e4202.y) * _e3130)) + (vec3<f32>(_e4204.x, _e4204.y, _e4206.x) * _e3134)) + (vec3<f32>(_e4206.y, _e4208.x, _e4208.y) * _e3135)) + (vec3<f32>(_e4210.x, _e4210.y, unpack2x16float(_e4184.y).x) * _e3139)) * _e4170);
                    let _e4271 = (((((((vec4<f32>(_e3281.x, _e3281.y, _e3281.z, _e3185) + vec4<f32>(_e3422.x, _e3422.y, _e3422.z, _e3326)) + vec4<f32>(_e3564.x, _e3564.y, _e3564.z, _e3468)) + vec4<f32>(_e3705.x, _e3705.y, _e3705.z, _e3609)) + vec4<f32>(_e3846.x, _e3846.y, _e3846.z, _e3750)) + vec4<f32>(_e3986.x, _e3986.y, _e3986.z, _e3890)) + vec4<f32>(_e4126.x, _e4126.y, _e4126.z, _e4030)) + vec4<f32>(_e4266.x, _e4266.y, _e4266.z, _e4170));
                    phi_31188_ = _e3016;
                    if (_e4271.w > 0.00001f) {
                        phi_31188_ = mix(_e3016, ((max(_e4271.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e4271.w)) * _e3085.z), vec3(_e3073));
                    }
                    let _e4283 = phi_31188_;
                    phi_31187_ = _e4283;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4285 = phi_31187_;
                    phi_30631_ = _e4285;
                    phi_30630_ = (_e3018 + 1i);
                }
            }
            let _e4288 = local_57;
            phi_30780_ = (_e3005 + ((_e2911 * (_e4288 - _e2999)) * _e2908));
            let _e10491 = local_115;
            phi_30750_ = _e10491;
        }
        let _e4294 = phi_30780_;
        let _e4296 = phi_30750_;
        switch bitcast<i32>(0u) {
            default: {
                let _e4300 = global.member_35[0u];
                if (_e4300 < 0.5f) {
                    phi_30728_ = 1f;
                    phi_30709_ = vec3<f32>(0f, 0f, 0f);
                    phi_30700_ = 1f;
                    phi_30677_ = false;
                    break;
                }
                let _e4302 = i32(_e4300);
                let _e4305 = global.member_35[1u];
                let _e4306 = i32(_e4305);
                let _e4307 = (_e4302 * _e4306);
                let _e4310 = global.member_35[3u];
                let _e4313 = global_3;
                let _e4319 = global.member_35[2u];
                let _e4323 = f32((1i << bitcast<u32>(i32(_e4319))));
                let _e4325 = (vec2<f32>(vec2<i32>(_e4313.xy)) / vec2(_e4323));
                let _e4327 = vec2<i32>(floor(_e4325));
                let _e4329 = (_e4325 - vec2<f32>(_e4327));
                let _e4330 = length(_e2028);
                let _e4333 = fwidth(_e4330);
                phi_30643_ = 0f;
                phi_30640_ = vec3<f32>(0f, 0f, 0f);
                phi_30637_ = 0f;
                phi_30636_ = 0f;
                phi_30635_ = 0i;
                loop {
                    let _e4338 = phi_30643_;
                    let _e4340 = phi_30640_;
                    let _e4342 = phi_30637_;
                    let _e4344 = phi_30636_;
                    let _e4346 = phi_30635_;
                    local_58 = _e4344;
                    local_59 = _e4344;
                    local_60 = _e4342;
                    local_61 = _e4344;
                    local_62 = _e4344;
                    local_63 = _e4344;
                    local_64 = _e4340;
                    local_65 = _e4338;
                    local_66 = _e4344;
                    if (_e4346 < 4i) {
                        let _e4351 = vec2<i32>((_e4346 & 1i), (_e4346 >> bitcast<u32>(1i)));
                        let _e4356 = min((_e4327 + _e4351), vec2<i32>((_e4302 - 1i), (_e4306 - 1i)));
                        let _e4360 = ((_e4356.y * _e4302) + _e4356.x);
                        let _e4363 = global_5.member[_e4360];
                        if (abs((bitcast<f32>((_e4363 & 4294967040u)) - _e4330)) > (((0.01f * _e4330) + 0.01f) + ((1.5f * _e4333) * _e4323))) {
                            phi_31215_ = _e4338;
                            phi_31212_ = _e4340;
                            phi_31203_ = _e4342;
                            phi_31198_ = _e4344;
                            continue;
                        }
                        let _e4371 = mix((vec2<f32>(1f, 1f) - _e4329), _e4329, vec2<f32>(_e4351));
                        let _e4375 = max((_e4371.x * _e4371.y), 0.01f);
                        phi_31217_ = _e4338;
                        phi_31214_ = _e4340;
                        if ((i32((_e4310 + 0.5f)) & 2i) != 0i) {
                            let _e4387 = global_5.member[((2i * _e4307) + _e4360)];
                            let _e4412 = global_5.member[((3i * _e4307) + _e4360)];
                            phi_31217_ = (_e4338 + (_e4375 * bitcast<f32>(_e4412)));
                            phi_31214_ = (_e4340 + ((vec3<f32>(f32((_e4387 & 511u)), f32(((_e4387 >> bitcast<u32>(9i)) & 511u)), f32(((_e4387 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e4387 >> bitcast<u32>(27i))) - 24i)))) * _e4375));
                        }
                        let _e4417 = phi_31217_;
                        let _e4419 = phi_31214_;
                        phi_31215_ = _e4417;
                        phi_31212_ = _e4419;
                        phi_31203_ = (_e4342 + (_e4375 * f32((_e4363 & 255u))));
                        phi_31198_ = (_e4344 + _e4375);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4421 = phi_31215_;
                        let _e4423 = phi_31212_;
                        let _e4425 = phi_31203_;
                        let _e4427 = phi_31198_;
                        phi_30643_ = _e4421;
                        phi_30640_ = _e4423;
                        phi_30637_ = _e4425;
                        phi_30636_ = _e4427;
                        phi_30635_ = (_e4346 + 1i);
                    }
                }
                let _e4430 = local_58;
                if (_e4430 < 0.0001f) {
                    phi_30728_ = 1f;
                    phi_30709_ = vec3<f32>(0f, 0f, 0f);
                    phi_30700_ = 1f;
                    phi_30677_ = false;
                    break;
                }
                let _e4433 = local_59;
                let _e4436 = local_60;
                let _e4439 = local_61;
                let _e4441 = local_62;
                let _e4443 = local_63;
                let _e4446 = local_64;
                let _e4449 = local_65;
                let _e4451 = local_66;
                phi_30728_ = (_e4436 / (255f * _e4433));
                phi_30709_ = (_e4446 / vec3<f32>(_e4439, _e4441, _e4443));
                phi_30700_ = (_e4449 / _e4451);
                phi_30677_ = true;
                break;
            }
        }
        let _e4454 = phi_30728_;
        let _e4456 = phi_30709_;
        let _e4458 = phi_30700_;
        let _e4460 = phi_30677_;
        phi_30793_ = _e4294;
        if _e4460 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4464 = global.member_35[3u];
                    let _e4466 = i32((_e4464 + 0.5f));
                    if ((_e4466 & 1i) != 0i) {
                        phi_30760_ = max(vec3(_e4454), (((((((_e2911 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e4454) + ((_e2911 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e4454) + ((_e2911 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e4454));
                    } else {
                        phi_30760_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e4483 = phi_30760_;
                    let _e4484 = (_e4296 * _e4483);
                    if ((_e4466 & 2i) == 0i) {
                        phi_30761_ = _e4484;
                        break;
                    }
                    let _e4491 = global.member_36[1u];
                    phi_30761_ = mix(_e4484, (_e4456 + (_e4484 * _e4458)), vec3(_e4491));
                    break;
                }
            }
            let _e4495 = phi_30761_;
            phi_30793_ = (_e4294 + ((_e2911 * (_e4495 - _e4296)) * _e2908));
        }
        let _e4501 = phi_30793_;
        let _e4504 = global.member_13[3u];
        phi_30792_ = _e4501;
        if (_e4504 > 0.5f) {
            let _e4507 = global.member_11;
            let _e4512 = global.member_11[3u];
            let _e4514 = global_3;
            let _e4515 = _e4514.xy;
            let _e4517 = global.member_12;
            let _e4522 = global.member_13;
            let _e4525 = clamp(floor((_e4515 * _e4517.xy)), vec2<f32>(0f, 0f), (_e4522.xy - vec2<f32>(1f, 1f)));
            let _e4530 = global.member_12[2u];
            let _e4534 = global.member_12[3u];
            let _e4539 = global.member_13[2u];
            let _e4544 = global.member_13[1u];
            let _e4550 = global.member_13[0u];
            let _e4554 = u32(((((clamp(floor(((log2(max((dot(_e4507.xyz, _e2027) + _e4512), 0.000001f)) * _e4530) + _e4534)), 0f, (_e4539 - 1f)) * _e4544) + _e4525.y) * _e4550) + _e4525.x));
            let _e4561 = global_25.member[(_e4554 >> bitcast<u32>(2i))][(_e4554 & 3u)];
            let _e4562 = (_e4561 & 65535u);
            phi_30794_ = _e4501;
            phi_30790_ = _e4562;
            loop {
                let _e4566 = phi_30794_;
                let _e4568 = phi_30790_;
                local_119 = _e4566;
                if (_e4568 < (_e4562 + (_e4561 >> bitcast<u32>(16i)))) {
                    let _e4571 = (_e4568 / 3u);
                    let _e4578 = global_26.member[(_e4571 >> bitcast<u32>(2i))][(_e4571 & 3u)];
                    let _e4584 = ((_e4578 >> bitcast<u32>(((_e4568 - (_e4571 * 3u)) * 10u))) & 1023u);
                    let _e4587 = global_22.member[_e4584];
                    let _e4589 = (_e4587.xyz - _e2027);
                    let _e4590 = dot(_e4589, _e4589);
                    let _e4592 = (_e4590 * _e4587.w);
                    let _e4595 = clamp((1f - (_e4592 * _e4592)), 0f, 1f);
                    let _e4598 = (_e4589 * inverseSqrt(max(_e4590, 0.00000001f)));
                    let _e4601 = global_23.member[_e4584];
                    let _e4604 = global_24.member[_e4584];
                    let _e4612 = clamp(((dot(-(_e4598), _e4604.xyz) * _e4601.w) + _e4604.w), 0f, 1f);
                    let _e4619 = (_e4601.xyz * ((((_e4595 * _e4595) * _e4612) * _e4612) / max(_e4590, 0.0001f)));
                    phi_31068_ = _e4619;
                    if _e2037 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4623 = global.member_21[2u];
                                let _e4624 = u32(_e4623);
                                if (_e4584 < _e4624) {
                                    let _e4628 = global.member_26[_e4584];
                                    let _e4631 = global.member_15[_e4584];
                                    let _e4640 = (_e4628.z * max((_e4631 * vec4<f32>(_e2027.x, _e2027.y, _e2027.z, 1f)).w, 0f));
                                    let _e4643 = global.member_25[0u];
                                    let _e4649 = global.member_25[1u];
                                    let _e4652 = ((_e2027 + (_e2034 * (_e4640 * _e4643))) + (_e4598 * (_e4640 * _e4649)));
                                    let _e4657 = (_e4631 * vec4<f32>(_e4652.x, _e4652.y, _e4652.z, 1f));
                                    if (_e4657.w <= 0f) {
                                        phi_31005_ = 1f;
                                        break;
                                    }
                                    let _e4662 = (_e4657.xyz / vec3(_e4657.w));
                                    let _e4664 = (_e4662.x < 0f);
                                    phi_15062_ = _e4664;
                                    if !(_e4664) {
                                        phi_15062_ = (_e4662.x > 1f);
                                    }
                                    let _e4668 = phi_15062_;
                                    phi_15069_ = _e4668;
                                    if !(_e4668) {
                                        phi_15069_ = (_e4662.y < 0f);
                                    }
                                    let _e4673 = phi_15069_;
                                    phi_15076_ = _e4673;
                                    if !(_e4673) {
                                        phi_15076_ = (_e4662.y > 1f);
                                    }
                                    let _e4678 = phi_15076_;
                                    phi_15083_ = _e4678;
                                    if !(_e4678) {
                                        phi_15083_ = (_e4662.z > 1f);
                                    }
                                    let _e4683 = phi_15083_;
                                    if _e4683 {
                                        phi_31005_ = 1f;
                                        break;
                                    }
                                    let _e4686 = _e4628.xy;
                                    let _e4688 = global.member_23;
                                    let _e4689 = _e4688.zw;
                                    let _e4692 = global.member_25[3u];
                                    let _e4694 = (_e4686 + (_e4662.xy * _e4689));
                                    let _e4696 = global.member_22;
                                    let _e4697 = _e4696.xy;
                                    let _e4698 = (_e4697 * 0.5f);
                                    let _e4699 = (_e4686 + _e4698);
                                    let _e4701 = ((_e4686 + _e4689) - _e4698);
                                    let _e4706 = vec4<f32>(_e4699.x, _e4699.y, _e4701.x, _e4701.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4710 = global.member_25[2u];
                                            let _e4711 = i32(_e4710);
                                            if (_e4711 > 0i) {
                                                let _e4716 = global.member_10[3u];
                                                let _e4724 = (fract((52.982918f * fract(dot((_e4515 + vec2((5.588238f * _e4716))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_31004_ = vec2<f32>(cos(_e4724), sin(_e4724));
                                                phi_31002_ = 0f;
                                                phi_31001_ = 0f;
                                                phi_31000_ = 0i;
                                                loop {
                                                    let _e4731 = phi_31004_;
                                                    let _e4733 = phi_31002_;
                                                    let _e4735 = phi_31001_;
                                                    let _e4737 = phi_31000_;
                                                    local_67 = _e4735;
                                                    local_68 = _e4733;
                                                    if (_e4737 < _e4711) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4741 = ((f32(_e4737) + 0.5f) * (1f / f32(_e4711)));
                                                        let _e4745 = (1f - (0.5f * _e4741));
                                                        let _e4750 = clamp((_e4694 + ((_e4731 * sqrt(_e4741)) * (_e4697 * _e4692))), _e4706.xy, _e4706.zw);
                                                        let _e4755 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4750.x, _e4750.y, _e4662.z).xy, _e4662.z);
                                                        phi_31004_ = vec2<f32>(((_e4731.x * -0.7373688f) - (_e4731.y * 0.6754903f)), ((_e4731.x * 0.6754903f) + (_e4731.y * -0.7373688f)));
                                                        phi_31002_ = (_e4733 + _e4745);
                                                        phi_31001_ = (_e4735 + (_e4745 * _e4755));
                                                        phi_31000_ = (_e4737 + 1i);
                                                    }
                                                }
                                                let _e4770 = local_67;
                                                let _e4772 = local_68;
                                                phi_31003_ = (_e4770 / _e4772);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4777 = global.member_22[2u];
                                                    let _e4778 = i32(_e4777);
                                                    if (_e4778 <= 0i) {
                                                        let _e4782 = clamp(_e4694, _e4706.xy, _e4706.zw);
                                                        let _e4787 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4782.x, _e4782.y, _e4662.z).xy, _e4662.z);
                                                        phi_30999_ = _e4787;
                                                        break;
                                                    }
                                                    let _e4789 = ((_e4694 / _e4697) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4790 = floor(_e4789);
                                                    let _e4791 = (_e4789 - _e4790);
                                                    let _e4793 = (_e4778 == 1i);
                                                    if _e4793 {
                                                        let _e4794 = (_e4791 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4794);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4794);
                                                        let _e4800 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4791) / _e4800) - vec2<f32>(1f, 1f));
                                                        let _e4804 = local_16[1i];
                                                        local_17[1i] = ((_e4791 / _e4804) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4808 = (_e4791 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4808);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4808);
                                                        let _e4816 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4791 * 2f)) / _e4816) - vec2<f32>(2f, 2f));
                                                        let _e4821 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4791) / _e4821);
                                                        let _e4824 = local_16[2i];
                                                        local_17[2i] = ((_e4791 / _e4824) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4829 = select(3i, 2i, _e4793);
                                                    phi_30992_ = 0f;
                                                    phi_30989_ = 0i;
                                                    loop {
                                                        let _e4831 = phi_30992_;
                                                        let _e4833 = phi_30989_;
                                                        local_69 = _e4831;
                                                        if (_e4833 < _e4829) {
                                                            phi_30998_ = _e4831;
                                                            phi_30995_ = 0i;
                                                            loop {
                                                                let _e4836 = phi_30998_;
                                                                let _e4838 = phi_30995_;
                                                                local_117 = _e4836;
                                                                if (_e4838 < _e4829) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4842 = local_17[_e4838][0u];
                                                                    let _e4845 = local_17[_e4833][1u];
                                                                    let _e4851 = clamp((_e4697 * ((_e4790 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4842, _e4845))), _e4706.xy, _e4706.zw);
                                                                    let _e4854 = local_16[_e4838][0u];
                                                                    let _e4857 = local_16[_e4833][1u];
                                                                    let _e4863 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4851.x, _e4851.y, _e4662.z).xy, _e4662.z);
                                                                    phi_30998_ = (_e4836 + ((_e4854 * _e4857) * _e4863));
                                                                    phi_30995_ = (_e4838 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10535 = local_117;
                                                            phi_30992_ = _e10535;
                                                            phi_30989_ = (_e4833 + 1i);
                                                        }
                                                    }
                                                    let _e4869 = local_69;
                                                    phi_30999_ = (_e4869 * select(0.0069444445f, 0.0625f, _e4793));
                                                    break;
                                                }
                                            }
                                            let _e4872 = phi_30999_;
                                            phi_31003_ = _e4872;
                                            break;
                                        }
                                    }
                                    let _e4874 = phi_31003_;
                                    phi_31005_ = _e4874;
                                    break;
                                }
                                let _e4875 = (_e4584 - _e4624);
                                let _e4878 = global.member_21[3u];
                                if (_e4875 >= u32(_e4878)) {
                                    phi_31005_ = 1f;
                                    break;
                                }
                                let _e4883 = global.member_27[_e4875];
                                let _e4886 = global.member_28[_e4875];
                                let _e4888 = _e4883.xyz;
                                let _e4891 = (_e4883.w * length((_e2027 - _e4888)));
                                let _e4894 = global.member_25[0u];
                                let _e4900 = global.member_25[1u];
                                let _e4904 = (((_e2027 + (_e2034 * (_e4891 * _e4894))) + (_e4598 * (_e4891 * _e4900))) - _e4888);
                                let _e4905 = abs(_e4904);
                                let _e4908 = (_e4905.x >= _e4905.y);
                                phi_15155_ = _e4908;
                                if _e4908 {
                                    phi_15155_ = (_e4905.x >= _e4905.z);
                                }
                                let _e4912 = phi_15155_;
                                if _e4912 {
                                    phi_30971_ = select(1i, 0i, (_e4904.x > 0f));
                                    phi_30969_ = _e4905.x;
                                } else {
                                    let _e4917 = (_e4905.y >= _e4905.z);
                                    if _e4917 {
                                        phi_30972_ = select(3i, 2i, (_e4904.y > 0f));
                                    } else {
                                        phi_30972_ = select(5i, 4i, (_e4904.z > 0f));
                                    }
                                    let _e4925 = phi_30972_;
                                    phi_30971_ = _e4925;
                                    phi_30969_ = select(_e4905.z, _e4905.y, _e4917);
                                }
                                let _e4928 = phi_30971_;
                                let _e4930 = phi_30969_;
                                if (_e4930 <= 0f) {
                                    phi_31005_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4933 = local_18[_e4928];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4936 = local_19[_e4928];
                                let _e4941 = global.member_24[2u];
                                let _e4944 = (vec2<f32>(dot(_e4904, _e4933), dot(_e4904, _e4936)) / vec2((_e4930 * _e4941)));
                                let _e4948 = (_e4886.z + (_e4886.w / _e4930));
                                if (_e4948 > 1f) {
                                    phi_31005_ = 1f;
                                    break;
                                }
                                let _e4963 = global.member_24;
                                let _e4964 = _e4963.xy;
                                let _e4966 = (_e4886.xy + (vec2<f32>(f32((_e4928 - (i32(floor((f32(_e4928) / f32(3i)))) * 3i))), f32((_e4928 / 3i))) * _e4964));
                                let _e4976 = global.member_25[3u];
                                let _e4978 = (_e4966 + (vec2<f32>((0.5f + (0.5f * _e4944.x)), (0.5f - (0.5f * _e4944.y))) * _e4964));
                                let _e4980 = global.member_22;
                                let _e4981 = _e4980.xy;
                                let _e4982 = (_e4981 * 0.5f);
                                let _e4983 = (_e4966 + _e4982);
                                let _e4985 = ((_e4966 + _e4964) - _e4982);
                                let _e4990 = vec4<f32>(_e4983.x, _e4983.y, _e4985.x, _e4985.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4994 = global.member_25[2u];
                                        let _e4995 = i32(_e4994);
                                        if (_e4995 > 0i) {
                                            let _e5000 = global.member_10[3u];
                                            let _e5008 = (fract((52.982918f * fract(dot((_e4515 + vec2((5.588238f * _e5000))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_30988_ = vec2<f32>(cos(_e5008), sin(_e5008));
                                            phi_30986_ = 0f;
                                            phi_30985_ = 0f;
                                            phi_30984_ = 0i;
                                            loop {
                                                let _e5015 = phi_30988_;
                                                let _e5017 = phi_30986_;
                                                let _e5019 = phi_30985_;
                                                let _e5021 = phi_30984_;
                                                local_70 = _e5019;
                                                local_71 = _e5017;
                                                if (_e5021 < _e4995) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e5025 = ((f32(_e5021) + 0.5f) * (1f / f32(_e4995)));
                                                    let _e5029 = (1f - (0.5f * _e5025));
                                                    let _e5034 = clamp((_e4978 + ((_e5015 * sqrt(_e5025)) * (_e4981 * _e4976))), _e4990.xy, _e4990.zw);
                                                    let _e5039 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5034.x, _e5034.y, _e4948).xy, _e4948);
                                                    phi_30988_ = vec2<f32>(((_e5015.x * -0.7373688f) - (_e5015.y * 0.6754903f)), ((_e5015.x * 0.6754903f) + (_e5015.y * -0.7373688f)));
                                                    phi_30986_ = (_e5017 + _e5029);
                                                    phi_30985_ = (_e5019 + (_e5029 * _e5039));
                                                    phi_30984_ = (_e5021 + 1i);
                                                }
                                            }
                                            let _e5054 = local_70;
                                            let _e5056 = local_71;
                                            phi_30987_ = (_e5054 / _e5056);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e5061 = global.member_22[2u];
                                                let _e5062 = i32(_e5061);
                                                if (_e5062 <= 0i) {
                                                    let _e5066 = clamp(_e4978, _e4990.xy, _e4990.zw);
                                                    let _e5071 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5066.x, _e5066.y, _e4948).xy, _e4948);
                                                    phi_30983_ = _e5071;
                                                    break;
                                                }
                                                let _e5073 = ((_e4978 / _e4981) + vec2<f32>(0.5f, 0.5f));
                                                let _e5074 = floor(_e5073);
                                                let _e5075 = (_e5073 - _e5074);
                                                let _e5077 = (_e5062 == 1i);
                                                if _e5077 {
                                                    let _e5078 = (_e5075 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e5078);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e5078);
                                                    let _e5084 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e5075) / _e5084) - vec2<f32>(1f, 1f));
                                                    let _e5088 = local_14[1i];
                                                    local_15[1i] = ((_e5075 / _e5088) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e5092 = (_e5075 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e5092);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e5092);
                                                    let _e5100 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e5075 * 2f)) / _e5100) - vec2<f32>(2f, 2f));
                                                    let _e5105 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e5075) / _e5105);
                                                    let _e5108 = local_14[2i];
                                                    local_15[2i] = ((_e5075 / _e5108) + vec2<f32>(2f, 2f));
                                                }
                                                let _e5113 = select(3i, 2i, _e5077);
                                                phi_30976_ = 0f;
                                                phi_30973_ = 0i;
                                                loop {
                                                    let _e5115 = phi_30976_;
                                                    let _e5117 = phi_30973_;
                                                    local_72 = _e5115;
                                                    if (_e5117 < _e5113) {
                                                        phi_30982_ = _e5115;
                                                        phi_30979_ = 0i;
                                                        loop {
                                                            let _e5120 = phi_30982_;
                                                            let _e5122 = phi_30979_;
                                                            local_118 = _e5120;
                                                            if (_e5122 < _e5113) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e5126 = local_15[_e5122][0u];
                                                                let _e5129 = local_15[_e5117][1u];
                                                                let _e5135 = clamp((_e4981 * ((_e5074 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5126, _e5129))), _e4990.xy, _e4990.zw);
                                                                let _e5138 = local_14[_e5122][0u];
                                                                let _e5141 = local_14[_e5117][1u];
                                                                let _e5147 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5135.x, _e5135.y, _e4948).xy, _e4948);
                                                                phi_30982_ = (_e5120 + ((_e5138 * _e5141) * _e5147));
                                                                phi_30979_ = (_e5122 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10554 = local_118;
                                                        phi_30976_ = _e10554;
                                                        phi_30973_ = (_e5117 + 1i);
                                                    }
                                                }
                                                let _e5153 = local_72;
                                                phi_30983_ = (_e5153 * select(0.0069444445f, 0.0625f, _e5077));
                                                break;
                                            }
                                        }
                                        let _e5156 = phi_30983_;
                                        phi_30987_ = _e5156;
                                        break;
                                    }
                                }
                                let _e5158 = phi_30987_;
                                phi_31005_ = _e5158;
                                break;
                            }
                        }
                        let _e5160 = phi_31005_;
                        phi_31068_ = (_e4619 * _e5160);
                    }
                    let _e5163 = phi_31068_;
                    let _e5164 = dot(_e2019, _e4598);
                    local_116 = (_e4566 + (((_e2911 * max(_e5164, 0f)) * _e5163) + (_e5163 * ((pow(max(dot(_e2019, normalize((_e4598 + _e2029))), 0f), _e2919) * _e2923) * step(0f, _e5164)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10521 = local_116;
                    phi_30794_ = _e10521;
                    phi_30790_ = (_e4568 + bitcast<u32>(1i));
                }
            }
            let _e10565 = local_119;
            phi_30792_ = _e10565;
        }
        let _e5182 = phi_30792_;
        phi_30796_ = _e2911;
        phi_30791_ = _e5182;
    } else {
        if _e370 {
            phi_29157_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e520.x > 0f) {
                let _e5187 = textureSampleGrad(global_32, global_12, _e518, _e516.xy, _e516.zw);
                phi_29157_ = (_e5187 * _e520.x);
            }
            let _e5190 = phi_29157_;
            phi_29171_ = _e5190;
            if (_e520.y > 0f) {
                let _e5195 = textureSampleGrad(global_32, global_12, _e514, _e512.xy, _e512.zw);
                phi_29171_ = (_e5190 + (_e5195 * _e520.y));
            }
            let _e5199 = phi_29171_;
            phi_29172_ = _e5199;
            if (_e520.z > 0f) {
                let _e5204 = textureSampleGrad(global_32, global_12, _e510, _e508.xy, _e508.zw);
                phi_29172_ = (_e5199 + (_e5204 * _e520.z));
            }
            let _e5208 = phi_29172_;
            phi_29173_ = _e5208;
        } else {
            let _e5209 = textureSample(global_32, global_12, _e366);
            phi_29173_ = _e5209;
        }
        let _e5211 = phi_29173_;
        let _e5214 = global_15.member_4[0u];
        let _e5217 = clamp((_e5214 * _e5211.z), 0f, 1f);
        let _e5220 = global_15.member_4[1u];
        let _e5223 = clamp((_e5220 * _e5211.y), 0.045f, 1f);
        phi_29362_ = _e5223;
        phi_29361_ = _e5217;
        if (_e961 > 0f) {
            phi_29362_ = mix(_e5223, max(_e959.x, 0.045f), _e961);
            phi_29361_ = mix(_e5217, _e959.y, _e961);
        }
        let _e5231 = phi_29362_;
        let _e5233 = phi_29361_;
        switch bitcast<i32>(0u) {
            default: {
                if ((_e1996 + _e1994) <= 0f) {
                    phi_29662_ = _e5231;
                    phi_29661_ = _e5233;
                    phi_29660_ = _e2814;
                    break;
                }
                let _e5242 = mix(1f, 0.2f, ((1f - _e5233) * clamp(((_e5231 - 0.5f) * 2.5f), 0f, 1f)));
                let _e5247 = (_e5231 * mix(1f, _e5242, (0.5f * _e1996)));
                phi_29662_ = clamp(mix(mix(mix(_e5247, min(_e5247, 0.3f), (_e1996 * 0.6f)), 0.03f, _e1992), 0.75f, _e1994), 0.045f, 1f);
                phi_29661_ = mix(mix(_e5233, 0f, _e1992), 0f, _e1994);
                phi_29660_ = ((_e2814 * mix(1f, _e5242, _e1996)) * mix(1f, 0.7f, _e1992));
                break;
            }
        }
        let _e5259 = phi_29662_;
        let _e5261 = phi_29661_;
        let _e5263 = phi_29660_;
        let _e5264 = (_e5259 * _e5259);
        let _e5266 = (_e5263 * (1f - _e5261));
        let _e5268 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e5263, vec3(_e5261));
        let _e5269 = (_e2010 > 0f);
        phi_29690_ = _e2019;
        if _e5269 {
            let _e5270 = dpdx(_e2027);
            let _e5271 = dpdy(_e2027);
            let _e5272 = cross(_e5270, _e5271);
            phi_29691_ = _e2019;
            if (dot(_e5272, _e5272) > 0.00000000000000000001f) {
                phi_29691_ = normalize(((normalize(_e5272) * select(1f, -1f, (dot(_e5272, _e2029) < 0f))) + (_e2019 - _e965)));
            }
            let _e5284 = phi_29691_;
            phi_29690_ = _e5284;
        }
        let _e5286 = phi_29690_;
        let _e5288 = max(dot(_e5286, _e2029), 0.0001f);
        let _e5291 = dot(_e5286, _e2023);
        let _e5292 = clamp(_e5291, 0f, 1f);
        let _e5294 = clamp(dot(_e5286, _e2031), 0f, 1f);
        let _e5296 = clamp(dot(_e2029, _e2031), 0f, 1f);
        phi_29695_ = _e5288;
        phi_29694_ = _e5296;
        if _e5269 {
            phi_29695_ = max(_e5288, 0.5f);
            phi_29694_ = max(_e5296, 0.5f);
        }
        let _e5300 = phi_29695_;
        let _e5302 = phi_29694_;
        let _e5305 = (vec3<f32>(1f, 1f, 1f) - _e5268);
        let _e5307 = (_e5268 + (_e5305 * pow((1f - _e5302), 5f)));
        let _e5308 = (_e5264 * _e5264);
        let _e5310 = (_e5308 - 1f);
        let _e5312 = (((_e5294 * _e5294) * _e5310) + 1f);
        let _e5317 = (1f - _e5308);
        let _e5320 = sqrt((((_e5300 * _e5300) * _e5317) + _e5308));
        let _e5339 = ((((((vec3<f32>(1f, 1f, 1f) - _e5307) * _e5266) * clamp(dot(_e2019, _e2023), 0f, 1f)) + (((_e5307 * ((_e5308 / ((3.1415927f * _e5312) * _e5312)) * (0.5f / max(((_e5292 * _e5320) + (_e5300 * sqrt((((_e5292 * _e5292) * _e5317) + _e5308)))), 0.00001f)))) * 3.1415927f) * _e5292)) * _e2821) * _e2812);
        phi_29825_ = _e5339;
        if _e5269 {
            phi_29825_ = (_e5339 + (((((_e5266 * _e2821) * _e2812) * _e2010) * clamp(-(_e5291), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e2029), _e2023), 0f, 1f), 3f)))));
        }
        let _e5355 = phi_29825_;
        let _e5358 = global.member_29[0u];
        let _e5359 = (_e5358 > 0.5f);
        if _e5359 {
            let _e5364 = textureSample(global_13, global_14, (((vec2<f32>(_e5300, _e5259) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e5367 = global.member_29;
            let _e5374 = ((_e5367.z * _e2019.x) - (_e5367.w * _e2019.z));
            let _e5378 = ((_e5367.w * _e2019.x) + (_e5367.z * _e2019.z));
            let _e5382 = (1.092548f * _e5374);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e2019.y), (0.488603f * _e5378), (0.488603f * _e5374), (_e5382 * _e2019.y), ((1.092548f * _e2019.y) * _e5378), (0.315392f * (((3f * _e5378) * _e5378) - 1f)), (_e5382 * _e5378), (0.546274f * ((_e5374 * _e5374) - (_e2019.y * _e2019.y))));
            phi_29728_ = vec3<f32>(0f, 0f, 0f);
            phi_29727_ = 0i;
            loop {
                let _e5397 = phi_29728_;
                let _e5399 = phi_29727_;
                local_73 = _e5397;
                if (_e5399 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5403 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e5399, 0i)), 0i);
                    let _e5406 = local_13[_e5399];
                    phi_29728_ = (_e5397 + (_e5403.xyz * _e5406));
                    phi_29727_ = (_e5399 + 1i);
                }
            }
            let _e5411 = local_73;
            let _e5415 = global.member_29[1u];
            let _e5418 = reflect(-(_e2029), _e5286);
            let _e5435 = vec2<f32>(((atan2(((_e5367.z * _e5418.x) - (_e5367.w * _e5418.z)), -(((_e5367.w * _e5418.x) + (_e5367.z * _e5418.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5418.y, -1f, 1f)) * 0.31830987f));
            let _e5436 = (_e5259 * 5f);
            let _e5438 = min(i32(_e5436), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5440 = local_11[_e5438];
            let _e5444 = ((_e5435 * vec2<f32>(_e5440.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5445 = floor(_e5444);
            let _e5446 = (_e5444 - _e5445);
            let _e5448 = i32(_e5445.x);
            let _e5450 = i32(_e5445.y);
            phi_29731_ = _e5448;
            if (_e5448 < 0i) {
                phi_29731_ = (_e5448 + _e5440.z);
            }
            let _e5455 = phi_29731_;
            phi_29732_ = _e5455;
            if (_e5455 >= _e5440.z) {
                phi_29732_ = (_e5455 - _e5440.z);
            }
            let _e5460 = phi_29732_;
            let _e5461 = (_e5460 + 1i);
            let _e5463 = select(_e5461, 0i, (_e5461 == _e5440.z));
            let _e5467 = min((_e5450 + 1i), (_e5440.w - 1i));
            let _e5468 = max(_e5450, 0i);
            let _e5469 = _e5440.xy;
            let _e5472 = textureLoad(global_11, (_e5469 + vec2<i32>(_e5460, _e5468)), 0i);
            let _e5476 = textureLoad(global_11, (_e5469 + vec2<i32>(_e5463, _e5468)), 0i);
            let _e5480 = textureLoad(global_11, (_e5469 + vec2<i32>(_e5460, _e5467)), 0i);
            let _e5484 = textureLoad(global_11, (_e5469 + vec2<i32>(_e5463, _e5467)), 0i);
            let _e5487 = vec3(_e5446.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5495 = local_12[(_e5438 + 1i)];
            let _e5499 = ((_e5435 * vec2<f32>(_e5495.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5500 = floor(_e5499);
            let _e5501 = (_e5499 - _e5500);
            let _e5503 = i32(_e5500.x);
            let _e5505 = i32(_e5500.y);
            phi_29738_ = _e5503;
            if (_e5503 < 0i) {
                phi_29738_ = (_e5503 + _e5495.z);
            }
            let _e5510 = phi_29738_;
            phi_29739_ = _e5510;
            if (_e5510 >= _e5495.z) {
                phi_29739_ = (_e5510 - _e5495.z);
            }
            let _e5515 = phi_29739_;
            let _e5516 = (_e5515 + 1i);
            let _e5518 = select(_e5516, 0i, (_e5516 == _e5495.z));
            let _e5522 = min((_e5505 + 1i), (_e5495.w - 1i));
            let _e5523 = max(_e5505, 0i);
            let _e5524 = _e5495.xy;
            let _e5527 = textureLoad(global_11, (_e5524 + vec2<i32>(_e5515, _e5523)), 0i);
            let _e5531 = textureLoad(global_11, (_e5524 + vec2<i32>(_e5518, _e5523)), 0i);
            let _e5535 = textureLoad(global_11, (_e5524 + vec2<i32>(_e5515, _e5522)), 0i);
            let _e5539 = textureLoad(global_11, (_e5524 + vec2<i32>(_e5518, _e5522)), 0i);
            let _e5542 = vec3(_e5501.x);
            phi_29782_ = (max(_e5411, vec3<f32>(0f, 0f, 0f)) * _e5415);
            phi_29770_ = _e5364.xy;
            phi_29746_ = (mix(mix(mix(_e5472.xyz, _e5476.xyz, _e5487), mix(_e5480.xyz, _e5484.xyz, _e5487), vec3(_e5446.y)), mix(mix(_e5527.xyz, _e5531.xyz, _e5542), mix(_e5535.xyz, _e5539.xyz, _e5542), vec3(_e5501.y)), vec3((_e5436 - f32(_e5438)))) * _e5415);
        } else {
            let _e5554 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e5259) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e5567 = global.member_9;
            let _e5568 = _e5567.xyz;
            let _e5570 = global.member_8;
            let _e5571 = _e5570.xyz;
            let _e5579 = global.member_8[3u];
            let _e5580 = (mix(_e5568, _e5571, vec3(((_e2019.y * 0.5f) + 0.5f))) * _e5579);
            phi_29782_ = _e5580;
            phi_29770_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e5554.x * _e5554.x), exp2((-9.28f * _e5300))) * _e5554.x) + _e5554.y)) + _e5554.zw);
            phi_29746_ = mix((mix(_e5568, _e5571, vec3(((reflect(-(_e2029), _e5286).y * 0.5f) + 0.5f))) * _e5579), _e5580, vec3(_e5259));
        }
        let _e5592 = phi_29782_;
        let _e5594 = phi_29770_;
        let _e5596 = phi_29746_;
        phi_6567_ = _e2822;
        if _e2822 {
            let _e5599 = global.member_33[2u];
            phi_6567_ = (_e5599 > 0.5f);
        }
        let _e5602 = phi_6567_;
        phi_29791_ = _e5596;
        if _e5602 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5605 = global.member_31;
                    let _e5606 = _e5605.xyz;
                    let _e5609 = global.member_33[0u];
                    let _e5614 = global.member_31[3u];
                    let _e5623 = global.member_32[1u];
                    let _e5629 = global.member_32[0u];
                    let _e5632 = (((_e5629 * (1f - smoothstep((_e5609 * 0.5f), _e5609, abs((dot(_e5606, _e2027) - _e5614))))) * smoothstep(0.5f, 0.9f, dot(_e2034, _e5606))) * (1f - smoothstep((_e5623 * 0.5f), _e5623, _e5259)));
                    if (_e5632 <= 0f) {
                        phi_29767_ = _e5596;
                        break;
                    }
                    let _e5639 = global.member_32[3u];
                    let _e5641 = (_e2027 + ((_e2019 - (_e5606 * dot(_e2019, _e5606))) * _e5639));
                    let _e5643 = global.member_30;
                    let _e5648 = (_e5643 * vec4<f32>(_e5641.x, _e5641.y, _e5641.z, 1f));
                    let _e5660 = global.member_32[2u];
                    phi_29766_ = 0f;
                    phi_29765_ = vec3<f32>(0f, 0f, 0f);
                    phi_29764_ = 0i;
                    loop {
                        let _e5663 = phi_29766_;
                        let _e5665 = phi_29765_;
                        let _e5667 = phi_29764_;
                        local_74 = _e5665;
                        local_75 = _e5663;
                        if (_e5667 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e5669 = f32(_e5667);
                            let _e5674 = (_e5669 * 2.3999631f);
                            let _e5678 = global.member_33[1u];
                            let _e5683 = ((((vec2<f32>(_e5648.x, -(_e5648.y)) / vec2(_e5648.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e5674) * _e5678), sin(_e5674)) * (sqrt(((_e5669 + 0.5f) * 0.083333336f)) * (_e5660 * _e5259))));
                            let _e5685 = min(_e5683, (vec2<f32>(1f, 1f) - _e5683));
                            let _e5689 = smoothstep(0f, 0.04f, min(_e5685.x, _e5685.y));
                            let _e5691 = textureSampleLevel(global_27, global_12, clamp(_e5683, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e5692 = _e5691.xyz;
                            phi_29766_ = (_e5663 + (_e5691.w * _e5689));
                            phi_29765_ = (_e5665 + ((_e5692 / (vec3<f32>(1f, 1f, 1f) - min(_e5692, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e5689));
                            phi_29764_ = (_e5667 + 1i);
                        }
                    }
                    let _e5703 = local_74;
                    let _e5706 = local_75;
                    phi_29767_ = mix(_e5596, ((_e5703 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e5596 * (1f - (_e5706 * 0.083333336f)))), vec3(_e5632));
                    break;
                }
            }
            let _e5714 = phi_29767_;
            phi_29791_ = _e5714;
        }
        let _e5716 = phi_29791_;
        let _e5721 = ((_e5268 * _e5594.x) + vec3(_e5594.y));
        let _e5723 = ((vec3<f32>(1f, 1f, 1f) - _e5721) * _e5266);
        let _e5728 = (_e5355 + (((_e5723 * _e5592) + (_e5721 * _e5716)) * _e2908));
        let _e5731 = global.member_34[0u];
        let _e5734 = global.member_34[1u];
        phi_30375_ = _e5728;
        phi_30320_ = _e5716;
        phi_30267_ = _e5592;
        if ((_e5731 + _e5734) > 0.5f) {
            if (_e5734 > 0.5f) {
                phi_29832_ = _e5592;
                phi_29831_ = 0i;
                loop {
                    let _e5741 = phi_29832_;
                    let _e5743 = phi_29831_;
                    local_120 = _e5741;
                    if (_e5743 < i32(_e5734)) {
                        let _e5746 = (8i * (i32(_e5731) + _e5743));
                        let _e5750 = global_6.member[(_e5746 + 3i)];
                        let _e5751 = bitcast<vec4<f32>>(_e5750);
                        let _e5754 = global_6.member[_e5746];
                        let _e5755 = bitcast<vec4<f32>>(_e5754);
                        let _e5759 = global_6.member[(_e5746 + 1i)];
                        let _e5760 = bitcast<vec4<f32>>(_e5759);
                        let _e5764 = global_6.member[(_e5746 + 2i)];
                        let _e5765 = bitcast<vec4<f32>>(_e5764);
                        let _e5766 = _e5755.xyz;
                        let _e5770 = _e5760.xyz;
                        let _e5774 = _e5765.xyz;
                        let _e5778 = vec3<f32>((dot(_e5766, _e2027) + _e5755.w), (dot(_e5770, _e2027) + _e5760.w), (dot(_e5774, _e2027) + _e5765.w));
                        let _e5779 = _e5751.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5783 = (_e5779 - abs(_e5778));
                                let _e5788 = min(_e5783.x, min(_e5783.y, _e5783.z));
                                if (_e5788 <= 0f) {
                                    phi_30614_ = 0f;
                                    break;
                                }
                                if (_e5751.w <= 0f) {
                                    phi_30614_ = 1f;
                                    break;
                                }
                                let _e5792 = min((_e5788 / _e5751.w), 1f);
                                phi_30614_ = ((_e5792 * _e5792) * (3f - (2f * _e5792)));
                                break;
                            }
                        }
                        let _e5798 = phi_30614_;
                        if (_e5798 <= 0f) {
                            phi_31131_ = _e5741;
                            continue;
                        }
                        let _e5803 = global_6.member[(_e5746 + 4i)];
                        let _e5805 = bitcast<vec4<f32>>(_e5803).xyz;
                        let _e5809 = global_6.member[(_e5746 + 5i)];
                        let _e5810 = bitcast<vec4<f32>>(_e5809);
                        let _e5815 = global_6.member[(_e5746 + 6i)][0u];
                        let _e5816 = bitcast<i32>(_e5815);
                        let _e5817 = dot(_e5766, _e2019);
                        let _e5818 = dot(_e5770, _e2019);
                        let _e5819 = dot(_e5774, _e2019);
                        let _e5820 = vec3<f32>(_e5817, _e5818, _e5819);
                        let _e5826 = ((_e2027 + (_e2019 * _e5810.x)) + (_e2029 * _e5810.y));
                        let _e5841 = clamp(((((vec3<f32>((dot(_e5766, _e5826) + _e5755.w), (dot(_e5770, _e5826) + _e5760.w), (dot(_e5774, _e5826) + _e5765.w)) + _e5779) / max((_e5779 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5805) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5805 - vec3<f32>(1f, 1f, 1f)));
                        let _e5842 = vec3<i32>(_e5805);
                        let _e5846 = min(vec3<i32>(_e5841), max((_e5842 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5848 = (_e5841 - vec3<f32>(_e5846));
                        let _e5849 = (0.488603f * _e5818);
                        let _e5850 = (0.488603f * _e5819);
                        let _e5851 = (0.488603f * _e5817);
                        let _e5852 = (1.092548f * _e5817);
                        let _e5853 = (_e5852 * _e5818);
                        let _e5855 = ((1.092548f * _e5818) * _e5819);
                        let _e5859 = (0.315392f * (((3f * _e5819) * _e5819) - 1f));
                        let _e5860 = (_e5852 * _e5819);
                        let _e5864 = (0.546274f * ((_e5817 * _e5817) - (_e5818 * _e5818)));
                        let _e5865 = (_e5842 - vec3<i32>(1i, 1i, 1i));
                        let _e5866 = min(_e5846, _e5865);
                        let _e5877 = (_e5816 + ((_e5866.x + (_e5842.x * (_e5866.y + (_e5842.y * _e5866.z)))) * 4i));
                        let _e5878 = (vec3<f32>(1f, 1f, 1f) - _e5848);
                        let _e5885 = ((((((vec3<f32>(_e5866) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5805) * _e5779) * 2f) - _e5779) - _e5778);
                        let _e5891 = (dot((_e5885 * inverseSqrt(max(dot(_e5885, _e5885), 0.0000000001f))), _e5820) + 1f);
                        let _e5894 = (_e5878.x * _e5878.y);
                        let _e5901 = (_e5877 + 3i);
                        let _e5905 = global_6.member[_e5901][1u];
                        let _e5910 = (((_e5894 * _e5878.z) * ((0.25f * (_e5891 * _e5891)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5905).y > 0.5f)));
                        let _e5913 = global_6.member[_e5877];
                        let _e5917 = global_6.member[(_e5877 + 1i)];
                        let _e5921 = global_6.member[(_e5877 + 2i)];
                        let _e5924 = global_6.member[_e5901];
                        let _e5926 = unpack2x16float(_e5913.x);
                        let _e5928 = unpack2x16float(_e5913.y);
                        let _e5930 = unpack2x16float(_e5913.z);
                        let _e5932 = unpack2x16float(_e5913.w);
                        let _e5934 = unpack2x16float(_e5917.x);
                        let _e5936 = unpack2x16float(_e5917.y);
                        let _e5938 = unpack2x16float(_e5917.z);
                        let _e5940 = unpack2x16float(_e5917.w);
                        let _e5942 = unpack2x16float(_e5921.x);
                        let _e5944 = unpack2x16float(_e5921.y);
                        let _e5946 = unpack2x16float(_e5921.z);
                        let _e5948 = unpack2x16float(_e5921.w);
                        let _e5950 = unpack2x16float(_e5924.x);
                        let _e6006 = ((((((((((vec3<f32>(_e5926.x, _e5926.y, _e5928.x) * 0.282095f) + (vec3<f32>(_e5928.y, _e5930.x, _e5930.y) * _e5849)) + (vec3<f32>(_e5932.x, _e5932.y, _e5934.x) * _e5850)) + (vec3<f32>(_e5934.y, _e5936.x, _e5936.y) * _e5851)) + (vec3<f32>(_e5938.x, _e5938.y, _e5940.x) * _e5853)) + (vec3<f32>(_e5940.y, _e5942.x, _e5942.y) * _e5855)) + (vec3<f32>(_e5944.x, _e5944.y, _e5946.x) * _e5859)) + (vec3<f32>(_e5946.y, _e5948.x, _e5948.y) * _e5860)) + (vec3<f32>(_e5950.x, _e5950.y, unpack2x16float(_e5924.y).x) * _e5864)) * _e5910);
                        let _e6012 = min((_e5846 + vec3<i32>(1i, 0i, 0i)), _e5865);
                        let _e6021 = (_e5816 + ((_e6012.x + (_e5842.x * (_e6012.y + (_e5842.y * _e6012.z)))) * 4i));
                        let _e6028 = ((((((vec3<f32>(_e6012) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5805) * _e5779) * 2f) - _e5779) - _e5778);
                        let _e6034 = (dot((_e6028 * inverseSqrt(max(dot(_e6028, _e6028), 0.0000000001f))), _e5820) + 1f);
                        let _e6036 = (_e5848.x * _e5878.y);
                        let _e6042 = (_e6021 + 3i);
                        let _e6046 = global_6.member[_e6042][1u];
                        let _e6051 = (((_e6036 * _e5878.z) * ((0.25f * (_e6034 * _e6034)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6046).y > 0.5f)));
                        let _e6054 = global_6.member[_e6021];
                        let _e6058 = global_6.member[(_e6021 + 1i)];
                        let _e6062 = global_6.member[(_e6021 + 2i)];
                        let _e6065 = global_6.member[_e6042];
                        let _e6067 = unpack2x16float(_e6054.x);
                        let _e6069 = unpack2x16float(_e6054.y);
                        let _e6071 = unpack2x16float(_e6054.z);
                        let _e6073 = unpack2x16float(_e6054.w);
                        let _e6075 = unpack2x16float(_e6058.x);
                        let _e6077 = unpack2x16float(_e6058.y);
                        let _e6079 = unpack2x16float(_e6058.z);
                        let _e6081 = unpack2x16float(_e6058.w);
                        let _e6083 = unpack2x16float(_e6062.x);
                        let _e6085 = unpack2x16float(_e6062.y);
                        let _e6087 = unpack2x16float(_e6062.z);
                        let _e6089 = unpack2x16float(_e6062.w);
                        let _e6091 = unpack2x16float(_e6065.x);
                        let _e6147 = ((((((((((vec3<f32>(_e6067.x, _e6067.y, _e6069.x) * 0.282095f) + (vec3<f32>(_e6069.y, _e6071.x, _e6071.y) * _e5849)) + (vec3<f32>(_e6073.x, _e6073.y, _e6075.x) * _e5850)) + (vec3<f32>(_e6075.y, _e6077.x, _e6077.y) * _e5851)) + (vec3<f32>(_e6079.x, _e6079.y, _e6081.x) * _e5853)) + (vec3<f32>(_e6081.y, _e6083.x, _e6083.y) * _e5855)) + (vec3<f32>(_e6085.x, _e6085.y, _e6087.x) * _e5859)) + (vec3<f32>(_e6087.y, _e6089.x, _e6089.y) * _e5860)) + (vec3<f32>(_e6091.x, _e6091.y, unpack2x16float(_e6065.y).x) * _e5864)) * _e6051);
                        let _e6154 = min((_e5846 + vec3<i32>(0i, 1i, 0i)), _e5865);
                        let _e6163 = (_e5816 + ((_e6154.x + (_e5842.x * (_e6154.y + (_e5842.y * _e6154.z)))) * 4i));
                        let _e6170 = ((((((vec3<f32>(_e6154) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5805) * _e5779) * 2f) - _e5779) - _e5778);
                        let _e6176 = (dot((_e6170 * inverseSqrt(max(dot(_e6170, _e6170), 0.0000000001f))), _e5820) + 1f);
                        let _e6178 = (_e5878.x * _e5848.y);
                        let _e6184 = (_e6163 + 3i);
                        let _e6188 = global_6.member[_e6184][1u];
                        let _e6193 = (((_e6178 * _e5878.z) * ((0.25f * (_e6176 * _e6176)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6188).y > 0.5f)));
                        let _e6196 = global_6.member[_e6163];
                        let _e6200 = global_6.member[(_e6163 + 1i)];
                        let _e6204 = global_6.member[(_e6163 + 2i)];
                        let _e6207 = global_6.member[_e6184];
                        let _e6209 = unpack2x16float(_e6196.x);
                        let _e6211 = unpack2x16float(_e6196.y);
                        let _e6213 = unpack2x16float(_e6196.z);
                        let _e6215 = unpack2x16float(_e6196.w);
                        let _e6217 = unpack2x16float(_e6200.x);
                        let _e6219 = unpack2x16float(_e6200.y);
                        let _e6221 = unpack2x16float(_e6200.z);
                        let _e6223 = unpack2x16float(_e6200.w);
                        let _e6225 = unpack2x16float(_e6204.x);
                        let _e6227 = unpack2x16float(_e6204.y);
                        let _e6229 = unpack2x16float(_e6204.z);
                        let _e6231 = unpack2x16float(_e6204.w);
                        let _e6233 = unpack2x16float(_e6207.x);
                        let _e6289 = ((((((((((vec3<f32>(_e6209.x, _e6209.y, _e6211.x) * 0.282095f) + (vec3<f32>(_e6211.y, _e6213.x, _e6213.y) * _e5849)) + (vec3<f32>(_e6215.x, _e6215.y, _e6217.x) * _e5850)) + (vec3<f32>(_e6217.y, _e6219.x, _e6219.y) * _e5851)) + (vec3<f32>(_e6221.x, _e6221.y, _e6223.x) * _e5853)) + (vec3<f32>(_e6223.y, _e6225.x, _e6225.y) * _e5855)) + (vec3<f32>(_e6227.x, _e6227.y, _e6229.x) * _e5859)) + (vec3<f32>(_e6229.y, _e6231.x, _e6231.y) * _e5860)) + (vec3<f32>(_e6233.x, _e6233.y, unpack2x16float(_e6207.y).x) * _e5864)) * _e6193);
                        let _e6296 = min((_e5846 + vec3<i32>(1i, 1i, 0i)), _e5865);
                        let _e6305 = (_e5816 + ((_e6296.x + (_e5842.x * (_e6296.y + (_e5842.y * _e6296.z)))) * 4i));
                        let _e6312 = ((((((vec3<f32>(_e6296) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5805) * _e5779) * 2f) - _e5779) - _e5778);
                        let _e6318 = (dot((_e6312 * inverseSqrt(max(dot(_e6312, _e6312), 0.0000000001f))), _e5820) + 1f);
                        let _e6319 = (_e5848.x * _e5848.y);
                        let _e6325 = (_e6305 + 3i);
                        let _e6329 = global_6.member[_e6325][1u];
                        let _e6334 = (((_e6319 * _e5878.z) * ((0.25f * (_e6318 * _e6318)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6329).y > 0.5f)));
                        let _e6337 = global_6.member[_e6305];
                        let _e6341 = global_6.member[(_e6305 + 1i)];
                        let _e6345 = global_6.member[(_e6305 + 2i)];
                        let _e6348 = global_6.member[_e6325];
                        let _e6350 = unpack2x16float(_e6337.x);
                        let _e6352 = unpack2x16float(_e6337.y);
                        let _e6354 = unpack2x16float(_e6337.z);
                        let _e6356 = unpack2x16float(_e6337.w);
                        let _e6358 = unpack2x16float(_e6341.x);
                        let _e6360 = unpack2x16float(_e6341.y);
                        let _e6362 = unpack2x16float(_e6341.z);
                        let _e6364 = unpack2x16float(_e6341.w);
                        let _e6366 = unpack2x16float(_e6345.x);
                        let _e6368 = unpack2x16float(_e6345.y);
                        let _e6370 = unpack2x16float(_e6345.z);
                        let _e6372 = unpack2x16float(_e6345.w);
                        let _e6374 = unpack2x16float(_e6348.x);
                        let _e6430 = ((((((((((vec3<f32>(_e6350.x, _e6350.y, _e6352.x) * 0.282095f) + (vec3<f32>(_e6352.y, _e6354.x, _e6354.y) * _e5849)) + (vec3<f32>(_e6356.x, _e6356.y, _e6358.x) * _e5850)) + (vec3<f32>(_e6358.y, _e6360.x, _e6360.y) * _e5851)) + (vec3<f32>(_e6362.x, _e6362.y, _e6364.x) * _e5853)) + (vec3<f32>(_e6364.y, _e6366.x, _e6366.y) * _e5855)) + (vec3<f32>(_e6368.x, _e6368.y, _e6370.x) * _e5859)) + (vec3<f32>(_e6370.y, _e6372.x, _e6372.y) * _e5860)) + (vec3<f32>(_e6374.x, _e6374.y, unpack2x16float(_e6348.y).x) * _e5864)) * _e6334);
                        let _e6437 = min((_e5846 + vec3<i32>(0i, 0i, 1i)), _e5865);
                        let _e6446 = (_e5816 + ((_e6437.x + (_e5842.x * (_e6437.y + (_e5842.y * _e6437.z)))) * 4i));
                        let _e6453 = ((((((vec3<f32>(_e6437) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5805) * _e5779) * 2f) - _e5779) - _e5778);
                        let _e6459 = (dot((_e6453 * inverseSqrt(max(dot(_e6453, _e6453), 0.0000000001f))), _e5820) + 1f);
                        let _e6466 = (_e6446 + 3i);
                        let _e6470 = global_6.member[_e6466][1u];
                        let _e6475 = (((_e5894 * _e5848.z) * ((0.25f * (_e6459 * _e6459)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6470).y > 0.5f)));
                        let _e6478 = global_6.member[_e6446];
                        let _e6482 = global_6.member[(_e6446 + 1i)];
                        let _e6486 = global_6.member[(_e6446 + 2i)];
                        let _e6489 = global_6.member[_e6466];
                        let _e6491 = unpack2x16float(_e6478.x);
                        let _e6493 = unpack2x16float(_e6478.y);
                        let _e6495 = unpack2x16float(_e6478.z);
                        let _e6497 = unpack2x16float(_e6478.w);
                        let _e6499 = unpack2x16float(_e6482.x);
                        let _e6501 = unpack2x16float(_e6482.y);
                        let _e6503 = unpack2x16float(_e6482.z);
                        let _e6505 = unpack2x16float(_e6482.w);
                        let _e6507 = unpack2x16float(_e6486.x);
                        let _e6509 = unpack2x16float(_e6486.y);
                        let _e6511 = unpack2x16float(_e6486.z);
                        let _e6513 = unpack2x16float(_e6486.w);
                        let _e6515 = unpack2x16float(_e6489.x);
                        let _e6571 = ((((((((((vec3<f32>(_e6491.x, _e6491.y, _e6493.x) * 0.282095f) + (vec3<f32>(_e6493.y, _e6495.x, _e6495.y) * _e5849)) + (vec3<f32>(_e6497.x, _e6497.y, _e6499.x) * _e5850)) + (vec3<f32>(_e6499.y, _e6501.x, _e6501.y) * _e5851)) + (vec3<f32>(_e6503.x, _e6503.y, _e6505.x) * _e5853)) + (vec3<f32>(_e6505.y, _e6507.x, _e6507.y) * _e5855)) + (vec3<f32>(_e6509.x, _e6509.y, _e6511.x) * _e5859)) + (vec3<f32>(_e6511.y, _e6513.x, _e6513.y) * _e5860)) + (vec3<f32>(_e6515.x, _e6515.y, unpack2x16float(_e6489.y).x) * _e5864)) * _e6475);
                        let _e6578 = min((_e5846 + vec3<i32>(1i, 0i, 1i)), _e5865);
                        let _e6587 = (_e5816 + ((_e6578.x + (_e5842.x * (_e6578.y + (_e5842.y * _e6578.z)))) * 4i));
                        let _e6594 = ((((((vec3<f32>(_e6578) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5805) * _e5779) * 2f) - _e5779) - _e5778);
                        let _e6600 = (dot((_e6594 * inverseSqrt(max(dot(_e6594, _e6594), 0.0000000001f))), _e5820) + 1f);
                        let _e6606 = (_e6587 + 3i);
                        let _e6610 = global_6.member[_e6606][1u];
                        let _e6615 = (((_e6036 * _e5848.z) * ((0.25f * (_e6600 * _e6600)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6610).y > 0.5f)));
                        let _e6618 = global_6.member[_e6587];
                        let _e6622 = global_6.member[(_e6587 + 1i)];
                        let _e6626 = global_6.member[(_e6587 + 2i)];
                        let _e6629 = global_6.member[_e6606];
                        let _e6631 = unpack2x16float(_e6618.x);
                        let _e6633 = unpack2x16float(_e6618.y);
                        let _e6635 = unpack2x16float(_e6618.z);
                        let _e6637 = unpack2x16float(_e6618.w);
                        let _e6639 = unpack2x16float(_e6622.x);
                        let _e6641 = unpack2x16float(_e6622.y);
                        let _e6643 = unpack2x16float(_e6622.z);
                        let _e6645 = unpack2x16float(_e6622.w);
                        let _e6647 = unpack2x16float(_e6626.x);
                        let _e6649 = unpack2x16float(_e6626.y);
                        let _e6651 = unpack2x16float(_e6626.z);
                        let _e6653 = unpack2x16float(_e6626.w);
                        let _e6655 = unpack2x16float(_e6629.x);
                        let _e6711 = ((((((((((vec3<f32>(_e6631.x, _e6631.y, _e6633.x) * 0.282095f) + (vec3<f32>(_e6633.y, _e6635.x, _e6635.y) * _e5849)) + (vec3<f32>(_e6637.x, _e6637.y, _e6639.x) * _e5850)) + (vec3<f32>(_e6639.y, _e6641.x, _e6641.y) * _e5851)) + (vec3<f32>(_e6643.x, _e6643.y, _e6645.x) * _e5853)) + (vec3<f32>(_e6645.y, _e6647.x, _e6647.y) * _e5855)) + (vec3<f32>(_e6649.x, _e6649.y, _e6651.x) * _e5859)) + (vec3<f32>(_e6651.y, _e6653.x, _e6653.y) * _e5860)) + (vec3<f32>(_e6655.x, _e6655.y, unpack2x16float(_e6629.y).x) * _e5864)) * _e6615);
                        let _e6718 = min((_e5846 + vec3<i32>(0i, 1i, 1i)), _e5865);
                        let _e6727 = (_e5816 + ((_e6718.x + (_e5842.x * (_e6718.y + (_e5842.y * _e6718.z)))) * 4i));
                        let _e6734 = ((((((vec3<f32>(_e6718) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5805) * _e5779) * 2f) - _e5779) - _e5778);
                        let _e6740 = (dot((_e6734 * inverseSqrt(max(dot(_e6734, _e6734), 0.0000000001f))), _e5820) + 1f);
                        let _e6746 = (_e6727 + 3i);
                        let _e6750 = global_6.member[_e6746][1u];
                        let _e6755 = (((_e6178 * _e5848.z) * ((0.25f * (_e6740 * _e6740)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6750).y > 0.5f)));
                        let _e6758 = global_6.member[_e6727];
                        let _e6762 = global_6.member[(_e6727 + 1i)];
                        let _e6766 = global_6.member[(_e6727 + 2i)];
                        let _e6769 = global_6.member[_e6746];
                        let _e6771 = unpack2x16float(_e6758.x);
                        let _e6773 = unpack2x16float(_e6758.y);
                        let _e6775 = unpack2x16float(_e6758.z);
                        let _e6777 = unpack2x16float(_e6758.w);
                        let _e6779 = unpack2x16float(_e6762.x);
                        let _e6781 = unpack2x16float(_e6762.y);
                        let _e6783 = unpack2x16float(_e6762.z);
                        let _e6785 = unpack2x16float(_e6762.w);
                        let _e6787 = unpack2x16float(_e6766.x);
                        let _e6789 = unpack2x16float(_e6766.y);
                        let _e6791 = unpack2x16float(_e6766.z);
                        let _e6793 = unpack2x16float(_e6766.w);
                        let _e6795 = unpack2x16float(_e6769.x);
                        let _e6851 = ((((((((((vec3<f32>(_e6771.x, _e6771.y, _e6773.x) * 0.282095f) + (vec3<f32>(_e6773.y, _e6775.x, _e6775.y) * _e5849)) + (vec3<f32>(_e6777.x, _e6777.y, _e6779.x) * _e5850)) + (vec3<f32>(_e6779.y, _e6781.x, _e6781.y) * _e5851)) + (vec3<f32>(_e6783.x, _e6783.y, _e6785.x) * _e5853)) + (vec3<f32>(_e6785.y, _e6787.x, _e6787.y) * _e5855)) + (vec3<f32>(_e6789.x, _e6789.y, _e6791.x) * _e5859)) + (vec3<f32>(_e6791.y, _e6793.x, _e6793.y) * _e5860)) + (vec3<f32>(_e6795.x, _e6795.y, unpack2x16float(_e6769.y).x) * _e5864)) * _e6755);
                        let _e6858 = min((_e5846 + vec3<i32>(1i, 1i, 1i)), _e5865);
                        let _e6867 = (_e5816 + ((_e6858.x + (_e5842.x * (_e6858.y + (_e5842.y * _e6858.z)))) * 4i));
                        let _e6874 = ((((((vec3<f32>(_e6858) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5805) * _e5779) * 2f) - _e5779) - _e5778);
                        let _e6880 = (dot((_e6874 * inverseSqrt(max(dot(_e6874, _e6874), 0.0000000001f))), _e5820) + 1f);
                        let _e6886 = (_e6867 + 3i);
                        let _e6890 = global_6.member[_e6886][1u];
                        let _e6895 = (((_e6319 * _e5848.z) * ((0.25f * (_e6880 * _e6880)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6890).y > 0.5f)));
                        let _e6898 = global_6.member[_e6867];
                        let _e6902 = global_6.member[(_e6867 + 1i)];
                        let _e6906 = global_6.member[(_e6867 + 2i)];
                        let _e6909 = global_6.member[_e6886];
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
                        let _e6991 = ((((((((((vec3<f32>(_e6911.x, _e6911.y, _e6913.x) * 0.282095f) + (vec3<f32>(_e6913.y, _e6915.x, _e6915.y) * _e5849)) + (vec3<f32>(_e6917.x, _e6917.y, _e6919.x) * _e5850)) + (vec3<f32>(_e6919.y, _e6921.x, _e6921.y) * _e5851)) + (vec3<f32>(_e6923.x, _e6923.y, _e6925.x) * _e5853)) + (vec3<f32>(_e6925.y, _e6927.x, _e6927.y) * _e5855)) + (vec3<f32>(_e6929.x, _e6929.y, _e6931.x) * _e5859)) + (vec3<f32>(_e6931.y, _e6933.x, _e6933.y) * _e5860)) + (vec3<f32>(_e6935.x, _e6935.y, unpack2x16float(_e6909.y).x) * _e5864)) * _e6895);
                        let _e6996 = (((((((vec4<f32>(_e6006.x, _e6006.y, _e6006.z, _e5910) + vec4<f32>(_e6147.x, _e6147.y, _e6147.z, _e6051)) + vec4<f32>(_e6289.x, _e6289.y, _e6289.z, _e6193)) + vec4<f32>(_e6430.x, _e6430.y, _e6430.z, _e6334)) + vec4<f32>(_e6571.x, _e6571.y, _e6571.z, _e6475)) + vec4<f32>(_e6711.x, _e6711.y, _e6711.z, _e6615)) + vec4<f32>(_e6851.x, _e6851.y, _e6851.z, _e6755)) + vec4<f32>(_e6991.x, _e6991.y, _e6991.z, _e6895));
                        phi_31132_ = _e5741;
                        if (_e6996.w > 0.00001f) {
                            phi_31132_ = mix(_e5741, ((max(_e6996.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6996.w)) * _e5810.z), vec3(_e5798));
                        }
                        let _e7008 = phi_31132_;
                        phi_31131_ = _e7008;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7010 = phi_31131_;
                        phi_29832_ = _e7010;
                        phi_29831_ = (_e5743 + 1i);
                    }
                }
                let _e10605 = local_120;
                phi_29833_ = _e10605;
            } else {
                phi_29833_ = _e5592;
            }
            let _e7013 = phi_29833_;
            phi_30061_ = _e5716;
            if (_e5731 > 0.5f) {
                if _e5359 {
                    let _e7016 = reflect(-(_e2029), _e5286);
                    let _e7018 = global.member_29;
                    let _e7037 = vec2<f32>(((atan2(((_e7018.z * _e7016.x) - (_e7018.w * _e7016.z)), -(((_e7018.w * _e7016.x) + (_e7018.z * _e7016.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e7016.y, -1f, 1f)) * 0.31830987f));
                    let _e7038 = (_e5259 * 5f);
                    let _e7040 = min(i32(_e7038), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7042 = local_9[_e7040];
                    let _e7046 = ((_e7037 * vec2<f32>(_e7042.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7047 = floor(_e7046);
                    let _e7048 = (_e7046 - _e7047);
                    let _e7050 = i32(_e7047.x);
                    let _e7052 = i32(_e7047.y);
                    phi_29856_ = _e7050;
                    if (_e7050 < 0i) {
                        phi_29856_ = (_e7050 + _e7042.z);
                    }
                    let _e7057 = phi_29856_;
                    phi_29857_ = _e7057;
                    if (_e7057 >= _e7042.z) {
                        phi_29857_ = (_e7057 - _e7042.z);
                    }
                    let _e7062 = phi_29857_;
                    let _e7063 = (_e7062 + 1i);
                    let _e7065 = select(_e7063, 0i, (_e7063 == _e7042.z));
                    let _e7069 = min((_e7052 + 1i), (_e7042.w - 1i));
                    let _e7070 = max(_e7052, 0i);
                    let _e7071 = _e7042.xy;
                    let _e7074 = textureLoad(global_11, (_e7071 + vec2<i32>(_e7062, _e7070)), 0i);
                    let _e7078 = textureLoad(global_11, (_e7071 + vec2<i32>(_e7065, _e7070)), 0i);
                    let _e7082 = textureLoad(global_11, (_e7071 + vec2<i32>(_e7062, _e7069)), 0i);
                    let _e7086 = textureLoad(global_11, (_e7071 + vec2<i32>(_e7065, _e7069)), 0i);
                    let _e7089 = vec3(_e7048.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7097 = local_10[(_e7040 + 1i)];
                    let _e7101 = ((_e7037 * vec2<f32>(_e7097.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7102 = floor(_e7101);
                    let _e7103 = (_e7101 - _e7102);
                    let _e7105 = i32(_e7102.x);
                    let _e7107 = i32(_e7102.y);
                    phi_29863_ = _e7105;
                    if (_e7105 < 0i) {
                        phi_29863_ = (_e7105 + _e7097.z);
                    }
                    let _e7112 = phi_29863_;
                    phi_29864_ = _e7112;
                    if (_e7112 >= _e7097.z) {
                        phi_29864_ = (_e7112 - _e7097.z);
                    }
                    let _e7117 = phi_29864_;
                    let _e7118 = (_e7117 + 1i);
                    let _e7120 = select(_e7118, 0i, (_e7118 == _e7097.z));
                    let _e7124 = min((_e7107 + 1i), (_e7097.w - 1i));
                    let _e7125 = max(_e7107, 0i);
                    let _e7126 = _e7097.xy;
                    let _e7129 = textureLoad(global_11, (_e7126 + vec2<i32>(_e7117, _e7125)), 0i);
                    let _e7133 = textureLoad(global_11, (_e7126 + vec2<i32>(_e7120, _e7125)), 0i);
                    let _e7137 = textureLoad(global_11, (_e7126 + vec2<i32>(_e7117, _e7124)), 0i);
                    let _e7141 = textureLoad(global_11, (_e7126 + vec2<i32>(_e7120, _e7124)), 0i);
                    let _e7144 = vec3(_e7103.x);
                    let _e7156 = global.member_29[1u];
                    phi_29870_ = (mix(mix(mix(_e7074.xyz, _e7078.xyz, _e7089), mix(_e7082.xyz, _e7086.xyz, _e7089), vec3(_e7048.y)), mix(mix(_e7129.xyz, _e7133.xyz, _e7144), mix(_e7137.xyz, _e7141.xyz, _e7144), vec3(_e7103.y)), vec3((_e7038 - f32(_e7040)))) * _e7156);
                } else {
                    let _e7161 = global.member_9;
                    let _e7164 = global.member_8;
                    let _e7173 = global.member_8[3u];
                    phi_29870_ = mix((mix(_e7161.xyz, _e7164.xyz, vec3(((reflect(-(_e2029), _e5286).y * 0.5f) + 0.5f))) * _e7173), _e5592, vec3(_e5259));
                }
                let _e7178 = phi_29870_;
                let _e7180 = reflect(-(_e2029), _e5286);
                phi_29952_ = vec3<f32>(0f, 0f, 0f);
                phi_29886_ = 0f;
                phi_29885_ = 0i;
                loop {
                    let _e7183 = phi_29952_;
                    let _e7185 = phi_29886_;
                    let _e7187 = phi_29885_;
                    local_76 = _e7185;
                    local_77 = _e7183;
                    if (_e7187 < i32(_e5731)) {
                        if (_e7185 > 0.999f) {
                            break;
                        }
                        let _e7190 = (_e7187 * 8i);
                        let _e7193 = global_6.member[_e7190];
                        let _e7194 = bitcast<vec4<f32>>(_e7193);
                        let _e7198 = global_6.member[(_e7190 + 1i)];
                        let _e7199 = bitcast<vec4<f32>>(_e7198);
                        let _e7203 = global_6.member[(_e7190 + 2i)];
                        let _e7204 = bitcast<vec4<f32>>(_e7203);
                        let _e7205 = _e7194.xyz;
                        let _e7209 = _e7199.xyz;
                        let _e7213 = _e7204.xyz;
                        let _e7217 = vec3<f32>((dot(_e7205, _e2027) + _e7194.w), (dot(_e7209, _e2027) + _e7199.w), (dot(_e7213, _e2027) + _e7204.w));
                        let _e7221 = global_6.member[(_e7190 + 3i)];
                        let _e7222 = bitcast<vec4<f32>>(_e7221);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7227 = (_e7222.xyz - abs(_e7217));
                                let _e7232 = min(_e7227.x, min(_e7227.y, _e7227.z));
                                if (_e7232 <= 0f) {
                                    phi_29887_ = 0f;
                                    break;
                                }
                                if (_e7222.w <= 0f) {
                                    phi_29887_ = 1f;
                                    break;
                                }
                                let _e7236 = min((_e7232 / _e7222.w), 1f);
                                phi_29887_ = ((_e7236 * _e7236) * (3f - (2f * _e7236)));
                                break;
                            }
                        }
                        let _e7242 = phi_29887_;
                        if (_e7242 <= 0f) {
                            phi_31146_ = _e7183;
                            phi_31145_ = _e7185;
                            continue;
                        }
                        let _e7247 = global_6.member[(_e7190 + 4i)];
                        let _e7248 = bitcast<vec4<f32>>(_e7247);
                        let _e7252 = global_6.member[(_e7190 + 5i)];
                        let _e7253 = bitcast<vec4<f32>>(_e7252);
                        let _e7257 = vec3<f32>(dot(_e7205, _e7180), dot(_e7209, _e7180), dot(_e7213, _e7180));
                        if (_e7248.w > 0.5f) {
                            let _e7260 = _e7248.xyz;
                            let _e7262 = -(_e7260);
                            let _e7263 = clamp(_e7217, _e7262, _e7260);
                            let _e7267 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7257));
                            let _e7271 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7262, _e7260, step(vec3<f32>(0f, 0f, 0f), _e7257)) - _e7263) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7257, _e7267)), _e7267);
                            let _e7280 = ((_e7263 + (_e7257 * max(min(_e7271.x, min(_e7271.y, _e7271.z)), 0f))) - _e7253.xyz);
                            if (dot(_e7280, _e7280) > 0.000000000001f) {
                                phi_29888_ = normalize(_e7280);
                            } else {
                                phi_29888_ = _e7257;
                            }
                            let _e7285 = phi_29888_;
                            phi_29889_ = _e7285;
                        } else {
                            phi_29889_ = _e7257;
                        }
                        let _e7287 = phi_29889_;
                        let _e7292 = global_6.member[(_e7190 + 6i)][0u];
                        let _e7293 = bitcast<i32>(_e7292);
                        let _e7304 = vec2<f32>(((atan2(_e7287.x, -(_e7287.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7287.y, -1f, 1f)) * 0.31830987f));
                        let _e7305 = (_e5259 * 5f);
                        let _e7307 = min(i32(_e7305), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7309 = local_8[_e7307];
                        let _e7311 = (_e7293 + _e7309.x);
                        let _e7315 = ((_e7304 * vec2<f32>(_e7309.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7316 = floor(_e7315);
                        let _e7317 = (_e7315 - _e7316);
                        let _e7319 = i32(_e7316.x);
                        let _e7321 = i32(_e7316.y);
                        phi_29890_ = _e7319;
                        if (_e7319 < 0i) {
                            phi_29890_ = (_e7319 + _e7309.y);
                        }
                        let _e7326 = phi_29890_;
                        phi_29891_ = _e7326;
                        if (_e7326 >= _e7309.y) {
                            phi_29891_ = (_e7326 - _e7309.y);
                        }
                        let _e7331 = phi_29891_;
                        let _e7332 = (_e7331 + 1i);
                        let _e7334 = select(_e7332, 0i, (_e7332 == _e7309.y));
                        let _e7341 = (_e7311 + (max(_e7321, 0i) * _e7309.y));
                        let _e7342 = (_e7341 + _e7331);
                        let _e7347 = global_6.member[(_e7342 >> bitcast<u32>(1i))];
                        if ((_e7342 & 1i) == 0i) {
                            phi_29897_ = _e7347.xy;
                        } else {
                            phi_29897_ = _e7347.zw;
                        }
                        let _e7353 = phi_29897_;
                        let _e7355 = unpack2x16float(_e7353.x);
                        let _e7362 = (_e7341 + _e7334);
                        let _e7367 = global_6.member[(_e7362 >> bitcast<u32>(1i))];
                        if ((_e7362 & 1i) == 0i) {
                            phi_29899_ = _e7367.xy;
                        } else {
                            phi_29899_ = _e7367.zw;
                        }
                        let _e7373 = phi_29899_;
                        let _e7375 = unpack2x16float(_e7373.x);
                        let _e7383 = (_e7311 + (min((_e7321 + 1i), (_e7309.z - 1i)) * _e7309.y));
                        let _e7384 = (_e7383 + _e7331);
                        let _e7389 = global_6.member[(_e7384 >> bitcast<u32>(1i))];
                        if ((_e7384 & 1i) == 0i) {
                            phi_29902_ = _e7389.xy;
                        } else {
                            phi_29902_ = _e7389.zw;
                        }
                        let _e7395 = phi_29902_;
                        let _e7397 = unpack2x16float(_e7395.x);
                        let _e7404 = (_e7383 + _e7334);
                        let _e7409 = global_6.member[(_e7404 >> bitcast<u32>(1i))];
                        if ((_e7404 & 1i) == 0i) {
                            phi_29903_ = _e7409.xy;
                        } else {
                            phi_29903_ = _e7409.zw;
                        }
                        let _e7415 = phi_29903_;
                        let _e7417 = unpack2x16float(_e7415.x);
                        let _e7425 = vec3(_e7317.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7433 = local_7[(_e7307 + 1i)];
                        let _e7435 = (_e7293 + _e7433.x);
                        let _e7439 = ((_e7304 * vec2<f32>(_e7433.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7440 = floor(_e7439);
                        let _e7441 = (_e7439 - _e7440);
                        let _e7443 = i32(_e7440.x);
                        let _e7445 = i32(_e7440.y);
                        phi_29904_ = _e7443;
                        if (_e7443 < 0i) {
                            phi_29904_ = (_e7443 + _e7433.y);
                        }
                        let _e7450 = phi_29904_;
                        phi_29905_ = _e7450;
                        if (_e7450 >= _e7433.y) {
                            phi_29905_ = (_e7450 - _e7433.y);
                        }
                        let _e7455 = phi_29905_;
                        let _e7456 = (_e7455 + 1i);
                        let _e7458 = select(_e7456, 0i, (_e7456 == _e7433.y));
                        let _e7465 = (_e7435 + (max(_e7445, 0i) * _e7433.y));
                        let _e7466 = (_e7465 + _e7455);
                        let _e7471 = global_6.member[(_e7466 >> bitcast<u32>(1i))];
                        if ((_e7466 & 1i) == 0i) {
                            phi_29911_ = _e7471.xy;
                        } else {
                            phi_29911_ = _e7471.zw;
                        }
                        let _e7477 = phi_29911_;
                        let _e7479 = unpack2x16float(_e7477.x);
                        let _e7486 = (_e7465 + _e7458);
                        let _e7491 = global_6.member[(_e7486 >> bitcast<u32>(1i))];
                        if ((_e7486 & 1i) == 0i) {
                            phi_29913_ = _e7491.xy;
                        } else {
                            phi_29913_ = _e7491.zw;
                        }
                        let _e7497 = phi_29913_;
                        let _e7499 = unpack2x16float(_e7497.x);
                        let _e7507 = (_e7435 + (min((_e7445 + 1i), (_e7433.z - 1i)) * _e7433.y));
                        let _e7508 = (_e7507 + _e7455);
                        let _e7513 = global_6.member[(_e7508 >> bitcast<u32>(1i))];
                        if ((_e7508 & 1i) == 0i) {
                            phi_29916_ = _e7513.xy;
                        } else {
                            phi_29916_ = _e7513.zw;
                        }
                        let _e7519 = phi_29916_;
                        let _e7521 = unpack2x16float(_e7519.x);
                        let _e7528 = (_e7507 + _e7458);
                        let _e7533 = global_6.member[(_e7528 >> bitcast<u32>(1i))];
                        if ((_e7528 & 1i) == 0i) {
                            phi_29917_ = _e7533.xy;
                        } else {
                            phi_29917_ = _e7533.zw;
                        }
                        let _e7539 = phi_29917_;
                        let _e7541 = unpack2x16float(_e7539.x);
                        let _e7549 = vec3(_e7441.x);
                        let _e7562 = (_e7242 * (1f - _e7185));
                        phi_31146_ = (_e7183 + ((mix(mix(mix(vec3<f32>(_e7355.x, _e7355.y, unpack2x16float(_e7353.y).x), vec3<f32>(_e7375.x, _e7375.y, unpack2x16float(_e7373.y).x), _e7425), mix(vec3<f32>(_e7397.x, _e7397.y, unpack2x16float(_e7395.y).x), vec3<f32>(_e7417.x, _e7417.y, unpack2x16float(_e7415.y).x), _e7425), vec3(_e7317.y)), mix(mix(vec3<f32>(_e7479.x, _e7479.y, unpack2x16float(_e7477.y).x), vec3<f32>(_e7499.x, _e7499.y, unpack2x16float(_e7497.y).x), _e7549), mix(vec3<f32>(_e7521.x, _e7521.y, unpack2x16float(_e7519.y).x), vec3<f32>(_e7541.x, _e7541.y, unpack2x16float(_e7539.y).x), _e7549), vec3(_e7441.y)), vec3((_e7305 - f32(_e7307)))) * _e7253.w) * _e7562));
                        phi_31145_ = (_e7185 + _e7562);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7567 = phi_31146_;
                        let _e7569 = phi_31145_;
                        phi_29952_ = _e7567;
                        phi_29886_ = _e7569;
                        phi_29885_ = (_e7187 + 1i);
                    }
                }
                let _e7572 = local_76;
                let _e7576 = local_77;
                let _e7577 = (_e7576 + (_e7178 * (1f - _e7572)));
                phi_6689_ = _e2822;
                if _e2822 {
                    let _e7580 = global.member_33[2u];
                    phi_6689_ = (_e7580 > 0.5f);
                }
                let _e7583 = phi_6689_;
                phi_30062_ = _e7577;
                if _e7583 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7586 = global.member_31;
                            let _e7587 = _e7586.xyz;
                            let _e7590 = global.member_33[0u];
                            let _e7595 = global.member_31[3u];
                            let _e7604 = global.member_32[1u];
                            let _e7610 = global.member_32[0u];
                            let _e7613 = (((_e7610 * (1f - smoothstep((_e7590 * 0.5f), _e7590, abs((dot(_e7587, _e2027) - _e7595))))) * smoothstep(0.5f, 0.9f, dot(_e2034, _e7587))) * (1f - smoothstep((_e7604 * 0.5f), _e7604, _e5259)));
                            if (_e7613 <= 0f) {
                                phi_30028_ = _e7577;
                                break;
                            }
                            let _e7620 = global.member_32[3u];
                            let _e7622 = (_e2027 + ((_e2019 - (_e7587 * dot(_e2019, _e7587))) * _e7620));
                            let _e7624 = global.member_30;
                            let _e7629 = (_e7624 * vec4<f32>(_e7622.x, _e7622.y, _e7622.z, 1f));
                            let _e7641 = global.member_32[2u];
                            phi_30027_ = 0f;
                            phi_30026_ = vec3<f32>(0f, 0f, 0f);
                            phi_30025_ = 0i;
                            loop {
                                let _e7644 = phi_30027_;
                                let _e7646 = phi_30026_;
                                let _e7648 = phi_30025_;
                                local_78 = _e7646;
                                local_79 = _e7644;
                                if (_e7648 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7650 = f32(_e7648);
                                    let _e7655 = (_e7650 * 2.3999631f);
                                    let _e7659 = global.member_33[1u];
                                    let _e7664 = ((((vec2<f32>(_e7629.x, -(_e7629.y)) / vec2(_e7629.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e7655) * _e7659), sin(_e7655)) * (sqrt(((_e7650 + 0.5f) * 0.083333336f)) * (_e7641 * _e5259))));
                                    let _e7666 = min(_e7664, (vec2<f32>(1f, 1f) - _e7664));
                                    let _e7670 = smoothstep(0f, 0.04f, min(_e7666.x, _e7666.y));
                                    let _e7672 = textureSampleLevel(global_27, global_12, clamp(_e7664, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e7673 = _e7672.xyz;
                                    phi_30027_ = (_e7644 + (_e7672.w * _e7670));
                                    phi_30026_ = (_e7646 + ((_e7673 / (vec3<f32>(1f, 1f, 1f) - min(_e7673, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e7670));
                                    phi_30025_ = (_e7648 + 1i);
                                }
                            }
                            let _e7684 = local_78;
                            let _e7687 = local_79;
                            phi_30028_ = mix(_e7577, ((_e7684 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e7577 * (1f - (_e7687 * 0.083333336f)))), vec3(_e7613));
                            break;
                        }
                    }
                    let _e7695 = phi_30028_;
                    phi_30062_ = _e7695;
                }
                let _e7697 = phi_30062_;
                phi_30061_ = _e7697;
            }
            let _e7699 = phi_30061_;
            phi_30375_ = (_e5728 + (((_e5723 * (_e7013 - _e5592)) + (_e5721 * (_e7699 - _e5716))) * _e2908));
            phi_30320_ = _e7699;
            phi_30267_ = _e7013;
        }
        let _e7708 = phi_30375_;
        let _e7710 = phi_30320_;
        let _e7712 = phi_30267_;
        switch bitcast<i32>(0u) {
            default: {
                let _e7716 = global.member_35[0u];
                if (_e7716 < 0.5f) {
                    phi_30256_ = 1f;
                    phi_30246_ = vec3<f32>(0f, 1f, 0f);
                    phi_30237_ = vec3<f32>(0f, 0f, 0f);
                    phi_30228_ = 1f;
                    phi_30220_ = vec3<f32>(0f, 0f, 0f);
                    phi_30213_ = vec3<f32>(0f, 0f, 0f);
                    phi_30206_ = vec2<f32>(0f, 0f);
                    phi_30205_ = false;
                    break;
                }
                let _e7718 = i32(_e7716);
                let _e7721 = global.member_35[1u];
                let _e7722 = i32(_e7721);
                let _e7723 = (_e7718 * _e7722);
                let _e7726 = global.member_35[3u];
                let _e7728 = i32((_e7726 + 0.5f));
                let _e7729 = global_3;
                let _e7735 = global.member_35[2u];
                let _e7739 = f32((1i << bitcast<u32>(i32(_e7735))));
                let _e7741 = (vec2<f32>(vec2<i32>(_e7729.xy)) / vec2(_e7739));
                let _e7743 = vec2<i32>(floor(_e7741));
                let _e7745 = (_e7741 - vec2<f32>(_e7743));
                let _e7746 = length(_e2028);
                let _e7749 = fwidth(_e7746);
                phi_30180_ = vec3<f32>(0f, 0f, 0f);
                phi_30175_ = vec3<f32>(0f, 0f, 0f);
                phi_30173_ = vec2<f32>(0f, 0f);
                phi_30171_ = 0f;
                phi_30168_ = vec3<f32>(0f, 0f, 0f);
                phi_30166_ = vec3<f32>(0f, 0f, 0f);
                phi_30165_ = 0f;
                phi_30164_ = 0f;
                phi_30163_ = 0i;
                loop {
                    let _e7754 = phi_30180_;
                    let _e7756 = phi_30175_;
                    let _e7758 = phi_30173_;
                    let _e7760 = phi_30171_;
                    let _e7762 = phi_30168_;
                    let _e7764 = phi_30166_;
                    let _e7766 = phi_30165_;
                    let _e7768 = phi_30164_;
                    let _e7770 = phi_30163_;
                    local_80 = _e7768;
                    local_81 = _e7768;
                    local_82 = _e7766;
                    local_83 = _e7764;
                    local_84 = _e7764;
                    local_85 = _e7764;
                    local_86 = _e7768;
                    local_87 = _e7768;
                    local_88 = _e7768;
                    local_89 = _e7762;
                    local_90 = _e7760;
                    local_91 = _e7768;
                    local_92 = _e7758;
                    local_93 = _e7756;
                    local_94 = _e7758;
                    local_95 = _e7754;
                    local_96 = _e7768;
                    local_97 = _e7768;
                    local_98 = _e7758;
                    if (_e7770 < 4i) {
                        let _e7775 = vec2<i32>((_e7770 & 1i), (_e7770 >> bitcast<u32>(1i)));
                        let _e7780 = min((_e7743 + _e7775), vec2<i32>((_e7718 - 1i), (_e7722 - 1i)));
                        let _e7784 = ((_e7780.y * _e7718) + _e7780.x);
                        let _e7787 = global_5.member[_e7784];
                        if (abs((bitcast<f32>((_e7787 & 4294967040u)) - _e7746)) > (((0.01f * _e7746) + 0.01f) + ((1.5f * _e7749) * _e7739))) {
                            phi_31180_ = _e7754;
                            phi_31178_ = _e7756;
                            phi_31176_ = _e7758;
                            phi_31173_ = _e7760;
                            phi_31170_ = _e7762;
                            phi_31166_ = _e7764;
                            phi_31161_ = _e7766;
                            phi_31156_ = _e7768;
                            continue;
                        }
                        let _e7795 = mix((vec2<f32>(1f, 1f) - _e7745), _e7745, vec2<f32>(_e7775));
                        let _e7799 = max((_e7795.x * _e7795.y), 0.01f);
                        phi_31169_ = _e7764;
                        if ((_e7728 & 1i) != 0i) {
                            let _e7810 = global_5.member[(_e7723 + _e7784)];
                            let _e7811 = unpack2x16snorm(_e7810);
                            let _e7817 = ((1f - abs(_e7811.x)) - abs(_e7811.y));
                            let _e7818 = vec3<f32>(_e7811.x, _e7811.y, _e7817);
                            phi_30185_ = _e7818;
                            if (_e7817 < 0f) {
                                let _e7828 = ((vec2<f32>(1f, 1f) - abs(_e7818.yx)) * vec2<f32>(select(-1f, 1f, (_e7811.x >= 0f)), select(-1f, 1f, (_e7811.y >= 0f))));
                                let _e7833 = vec3<f32>(_e7828.x, _e7818.y, _e7818.z);
                                phi_30185_ = vec3<f32>(_e7833.x, _e7828.y, _e7833.z);
                            }
                            let _e7840 = phi_30185_;
                            phi_31169_ = (_e7764 + (normalize(_e7840) * _e7799));
                        }
                        let _e7845 = phi_31169_;
                        phi_31175_ = _e7760;
                        phi_31172_ = _e7762;
                        if ((_e7728 & 2i) != 0i) {
                            let _e7852 = global_5.member[((2i * _e7723) + _e7784)];
                            let _e7877 = global_5.member[((3i * _e7723) + _e7784)];
                            phi_31175_ = (_e7760 + (_e7799 * bitcast<f32>(_e7877)));
                            phi_31172_ = (_e7762 + ((vec3<f32>(f32((_e7852 & 511u)), f32(((_e7852 >> bitcast<u32>(9i)) & 511u)), f32(((_e7852 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7852 >> bitcast<u32>(27i))) - 24i)))) * _e7799));
                        }
                        let _e7882 = phi_31175_;
                        let _e7884 = phi_31172_;
                        phi_31181_ = _e7754;
                        phi_31179_ = _e7756;
                        phi_31177_ = _e7758;
                        if ((_e7728 & 4i) != 0i) {
                            let _e7891 = global_5.member[((5i * _e7723) + _e7784)];
                            let _e7892 = unpack2x16float(_e7891);
                            let _e7899 = global_5.member[((4i * _e7723) + _e7784)];
                            let _e7926 = global_5.member[((6i * _e7723) + _e7784)];
                            phi_31181_ = (_e7754 + ((vec3<f32>(f32((_e7926 & 511u)), f32(((_e7926 >> bitcast<u32>(9i)) & 511u)), f32(((_e7926 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7926 >> bitcast<u32>(27i))) - 24i)))) * (_e7799 * _e7892.y)));
                            phi_31179_ = (_e7756 + ((vec3<f32>(f32((_e7899 & 511u)), f32(((_e7899 >> bitcast<u32>(9i)) & 511u)), f32(((_e7899 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7899 >> bitcast<u32>(27i))) - 24i)))) * (_e7799 * _e7892.x)));
                            phi_31177_ = (_e7758 + (_e7892 * _e7799));
                        }
                        let _e7950 = phi_31181_;
                        let _e7952 = phi_31179_;
                        let _e7954 = phi_31177_;
                        phi_31180_ = _e7950;
                        phi_31178_ = _e7952;
                        phi_31176_ = _e7954;
                        phi_31173_ = _e7882;
                        phi_31170_ = _e7884;
                        phi_31166_ = _e7845;
                        phi_31161_ = (_e7766 + (_e7799 * f32((_e7787 & 255u))));
                        phi_31156_ = (_e7768 + _e7799);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7956 = phi_31180_;
                        let _e7958 = phi_31178_;
                        let _e7960 = phi_31176_;
                        let _e7962 = phi_31173_;
                        let _e7964 = phi_31170_;
                        let _e7966 = phi_31166_;
                        let _e7968 = phi_31161_;
                        let _e7970 = phi_31156_;
                        phi_30180_ = _e7956;
                        phi_30175_ = _e7958;
                        phi_30173_ = _e7960;
                        phi_30171_ = _e7962;
                        phi_30168_ = _e7964;
                        phi_30166_ = _e7966;
                        phi_30165_ = _e7968;
                        phi_30164_ = _e7970;
                        phi_30163_ = (_e7770 + 1i);
                    }
                }
                let _e7973 = local_80;
                if (_e7973 < 0.0001f) {
                    phi_30256_ = 1f;
                    phi_30246_ = vec3<f32>(0f, 1f, 0f);
                    phi_30237_ = vec3<f32>(0f, 0f, 0f);
                    phi_30228_ = 1f;
                    phi_30220_ = vec3<f32>(0f, 0f, 0f);
                    phi_30213_ = vec3<f32>(0f, 0f, 0f);
                    phi_30206_ = vec2<f32>(0f, 0f);
                    phi_30205_ = false;
                    break;
                }
                let _e7976 = local_81;
                let _e7979 = local_82;
                let _e7982 = local_83;
                let _e7984 = local_84;
                phi_30255_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e7982, _e7984) > 0.00000001f) {
                    let _e7988 = local_85;
                    phi_30255_ = normalize(_e7988);
                }
                let _e7991 = phi_30255_;
                let _e7993 = local_86;
                let _e7995 = local_87;
                let _e7997 = local_88;
                let _e8000 = local_89;
                let _e8003 = local_90;
                let _e8005 = local_91;
                let _e8008 = local_92;
                if (_e8008.x > 0.00001f) {
                    let _e8013 = local_93;
                    phi_30176_ = (_e8013 / vec3(_e8008.x));
                } else {
                    phi_30176_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8016 = phi_30176_;
                let _e8018 = local_94;
                if (_e8018.y > 0.00001f) {
                    let _e8023 = local_95;
                    phi_30181_ = (_e8023 / vec3(_e8018.y));
                } else {
                    phi_30181_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8026 = phi_30181_;
                let _e8028 = local_96;
                let _e8030 = local_97;
                let _e8033 = local_98;
                phi_30256_ = (_e7979 / (255f * _e7976));
                phi_30246_ = _e7991;
                phi_30237_ = (_e8000 / vec3<f32>(_e7993, _e7995, _e7997));
                phi_30228_ = (_e8003 / _e8005);
                phi_30220_ = _e8016;
                phi_30213_ = _e8026;
                phi_30206_ = (_e8033 / vec2<f32>(_e8028, _e8030));
                phi_30205_ = true;
                break;
            }
        }
        let _e8036 = phi_30256_;
        let _e8038 = phi_30246_;
        let _e8040 = phi_30237_;
        let _e8042 = phi_30228_;
        let _e8044 = phi_30220_;
        let _e8046 = phi_30213_;
        let _e8048 = phi_30206_;
        let _e8050 = phi_30205_;
        phi_30572_ = _e7708;
        if _e8050 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8054 = global.member_35[3u];
                    let _e8056 = i32((_e8054 + 0.5f));
                    let _e8058 = ((_e8056 & 1i) != 0i);
                    local_99 = _e8058;
                    local_100 = _e8056;
                    if _e8058 {
                        phi_30277_ = max(vec3(_e8036), (((((((_e5266 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e8036) + ((_e5266 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e8036) + ((_e5266 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e8036));
                    } else {
                        phi_30277_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e8073 = phi_30277_;
                    let _e8074 = (_e7712 * _e8073);
                    if ((_e8056 & 2i) == 0i) {
                        phi_30278_ = _e8074;
                        break;
                    }
                    let _e8081 = global.member_36[1u];
                    phi_30278_ = mix(_e8074, (_e8040 + (_e8074 * _e8042)), vec3(_e8081));
                    break;
                }
            }
            let _e8085 = phi_30278_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e8090 = local_99;
                    phi_30347_ = _e7710;
                    if _e8090 {
                        let _e8093 = sqrt(clamp((1f - _e8036), 0f, 1f));
                        phi_30347_ = (_e7710 * smoothstep(((_e8093 - 0.2f) - _e5259), _e8093, dot(_e8038, reflect(-(_e2029), _e5286))));
                    }
                    let _e8100 = phi_30347_;
                    let _e8102 = local_100;
                    if ((_e8102 & 4i) == 0i) {
                        phi_30348_ = _e8100;
                        break;
                    }
                    let _e8107 = global.member_36[3u];
                    let _e8108 = max(_e8107, 0.01f);
                    let _e8111 = clamp((_e5259 / (0.5f * _e8108)), 0f, 1f);
                    let _e8123 = global.member_36[2u];
                    phi_30348_ = mix(_e8100, mix(_e8044, _e8046, vec3(_e8111)), vec3(clamp(((mix(_e8048.x, _e8048.y, _e8111) * (1f - smoothstep((0.6f * _e8108), _e8108, _e5259))) * _e8123), 0f, 1f)));
                    break;
                }
            }
            let _e8129 = phi_30348_;
            phi_30572_ = (_e7708 + (((_e5723 * (_e8085 - _e7712)) + (_e5721 * (_e8129 - _e7710))) * _e2908));
        }
        let _e8138 = phi_30572_;
        let _e8141 = global.member_13[3u];
        phi_30795_ = _e8138;
        if (_e8141 > 0.5f) {
            let _e8144 = global.member_11;
            let _e8149 = global.member_11[3u];
            let _e8151 = global_3;
            let _e8152 = _e8151.xy;
            let _e8154 = global.member_12;
            let _e8159 = global.member_13;
            let _e8162 = clamp(floor((_e8152 * _e8154.xy)), vec2<f32>(0f, 0f), (_e8159.xy - vec2<f32>(1f, 1f)));
            let _e8167 = global.member_12[2u];
            let _e8171 = global.member_12[3u];
            let _e8176 = global.member_13[2u];
            let _e8181 = global.member_13[1u];
            let _e8187 = global.member_13[0u];
            let _e8191 = u32(((((clamp(floor(((log2(max((dot(_e8144.xyz, _e2027) + _e8149), 0.000001f)) * _e8167) + _e8171)), 0f, (_e8176 - 1f)) * _e8181) + _e8162.y) * _e8187) + _e8162.x));
            let _e8198 = global_25.member[(_e8191 >> bitcast<u32>(2i))][(_e8191 & 3u)];
            let _e8199 = (_e8198 & 65535u);
            phi_30571_ = _e8138;
            phi_30385_ = _e8199;
            loop {
                let _e8203 = phi_30571_;
                let _e8205 = phi_30385_;
                local_124 = _e8203;
                if (_e8205 < (_e8199 + (_e8198 >> bitcast<u32>(16i)))) {
                    let _e8208 = (_e8205 / 3u);
                    let _e8215 = global_26.member[(_e8208 >> bitcast<u32>(2i))][(_e8208 & 3u)];
                    let _e8221 = ((_e8215 >> bitcast<u32>(((_e8205 - (_e8208 * 3u)) * 10u))) & 1023u);
                    let _e8224 = global_22.member[_e8221];
                    let _e8226 = (_e8224.xyz - _e2027);
                    let _e8227 = dot(_e8226, _e8226);
                    let _e8229 = (_e8227 * _e8224.w);
                    let _e8232 = clamp((1f - (_e8229 * _e8229)), 0f, 1f);
                    let _e8235 = (_e8226 * inverseSqrt(max(_e8227, 0.00000001f)));
                    let _e8238 = global_23.member[_e8221];
                    let _e8241 = global_24.member[_e8221];
                    let _e8249 = clamp(((dot(-(_e8235), _e8241.xyz) * _e8238.w) + _e8241.w), 0f, 1f);
                    let _e8256 = (_e8238.xyz * ((((_e8232 * _e8232) * _e8249) * _e8249) / max(_e8227, 0.0001f)));
                    phi_30569_ = _e8256;
                    if _e2037 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e8260 = global.member_21[2u];
                                let _e8261 = u32(_e8260);
                                if (_e8221 < _e8261) {
                                    let _e8265 = global.member_26[_e8221];
                                    let _e8268 = global.member_15[_e8221];
                                    let _e8277 = (_e8265.z * max((_e8268 * vec4<f32>(_e2027.x, _e2027.y, _e2027.z, 1f)).w, 0f));
                                    let _e8280 = global.member_25[0u];
                                    let _e8286 = global.member_25[1u];
                                    let _e8289 = ((_e2027 + (_e2034 * (_e8277 * _e8280))) + (_e8235 * (_e8277 * _e8286)));
                                    let _e8294 = (_e8268 * vec4<f32>(_e8289.x, _e8289.y, _e8289.z, 1f));
                                    if (_e8294.w <= 0f) {
                                        phi_30422_ = 1f;
                                        break;
                                    }
                                    let _e8299 = (_e8294.xyz / vec3(_e8294.w));
                                    let _e8301 = (_e8299.x < 0f);
                                    phi_22059_ = _e8301;
                                    if !(_e8301) {
                                        phi_22059_ = (_e8299.x > 1f);
                                    }
                                    let _e8305 = phi_22059_;
                                    phi_22066_ = _e8305;
                                    if !(_e8305) {
                                        phi_22066_ = (_e8299.y < 0f);
                                    }
                                    let _e8310 = phi_22066_;
                                    phi_22073_ = _e8310;
                                    if !(_e8310) {
                                        phi_22073_ = (_e8299.y > 1f);
                                    }
                                    let _e8315 = phi_22073_;
                                    phi_22080_ = _e8315;
                                    if !(_e8315) {
                                        phi_22080_ = (_e8299.z > 1f);
                                    }
                                    let _e8320 = phi_22080_;
                                    if _e8320 {
                                        phi_30422_ = 1f;
                                        break;
                                    }
                                    let _e8323 = _e8265.xy;
                                    let _e8325 = global.member_23;
                                    let _e8326 = _e8325.zw;
                                    let _e8329 = global.member_25[3u];
                                    let _e8331 = (_e8323 + (_e8299.xy * _e8326));
                                    let _e8333 = global.member_22;
                                    let _e8334 = _e8333.xy;
                                    let _e8335 = (_e8334 * 0.5f);
                                    let _e8336 = (_e8323 + _e8335);
                                    let _e8338 = ((_e8323 + _e8326) - _e8335);
                                    let _e8343 = vec4<f32>(_e8336.x, _e8336.y, _e8338.x, _e8338.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8347 = global.member_25[2u];
                                            let _e8348 = i32(_e8347);
                                            if (_e8348 > 0i) {
                                                let _e8353 = global.member_10[3u];
                                                let _e8361 = (fract((52.982918f * fract(dot((_e8152 + vec2((5.588238f * _e8353))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_30421_ = vec2<f32>(cos(_e8361), sin(_e8361));
                                                phi_30419_ = 0f;
                                                phi_30418_ = 0f;
                                                phi_30417_ = 0i;
                                                loop {
                                                    let _e8368 = phi_30421_;
                                                    let _e8370 = phi_30419_;
                                                    let _e8372 = phi_30418_;
                                                    let _e8374 = phi_30417_;
                                                    local_101 = _e8372;
                                                    local_102 = _e8370;
                                                    if (_e8374 < _e8348) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8378 = ((f32(_e8374) + 0.5f) * (1f / f32(_e8348)));
                                                        let _e8382 = (1f - (0.5f * _e8378));
                                                        let _e8387 = clamp((_e8331 + ((_e8368 * sqrt(_e8378)) * (_e8334 * _e8329))), _e8343.xy, _e8343.zw);
                                                        let _e8392 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8387.x, _e8387.y, _e8299.z).xy, _e8299.z);
                                                        phi_30421_ = vec2<f32>(((_e8368.x * -0.7373688f) - (_e8368.y * 0.6754903f)), ((_e8368.x * 0.6754903f) + (_e8368.y * -0.7373688f)));
                                                        phi_30419_ = (_e8370 + _e8382);
                                                        phi_30418_ = (_e8372 + (_e8382 * _e8392));
                                                        phi_30417_ = (_e8374 + 1i);
                                                    }
                                                }
                                                let _e8407 = local_101;
                                                let _e8409 = local_102;
                                                phi_30420_ = (_e8407 / _e8409);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e8414 = global.member_22[2u];
                                                    let _e8415 = i32(_e8414);
                                                    if (_e8415 <= 0i) {
                                                        let _e8419 = clamp(_e8331, _e8343.xy, _e8343.zw);
                                                        let _e8424 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8419.x, _e8419.y, _e8299.z).xy, _e8299.z);
                                                        phi_30416_ = _e8424;
                                                        break;
                                                    }
                                                    let _e8426 = ((_e8331 / _e8334) + vec2<f32>(0.5f, 0.5f));
                                                    let _e8427 = floor(_e8426);
                                                    let _e8428 = (_e8426 - _e8427);
                                                    let _e8430 = (_e8415 == 1i);
                                                    if _e8430 {
                                                        let _e8431 = (_e8428 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e8431);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e8431);
                                                        let _e8437 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e8428) / _e8437) - vec2<f32>(1f, 1f));
                                                        let _e8441 = local_3[1i];
                                                        local_4[1i] = ((_e8428 / _e8441) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e8445 = (_e8428 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e8445);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e8445);
                                                        let _e8453 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e8428 * 2f)) / _e8453) - vec2<f32>(2f, 2f));
                                                        let _e8458 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e8428) / _e8458);
                                                        let _e8461 = local_3[2i];
                                                        local_4[2i] = ((_e8428 / _e8461) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e8466 = select(3i, 2i, _e8430);
                                                    phi_30409_ = 0f;
                                                    phi_30406_ = 0i;
                                                    loop {
                                                        let _e8468 = phi_30409_;
                                                        let _e8470 = phi_30406_;
                                                        local_103 = _e8468;
                                                        if (_e8470 < _e8466) {
                                                            phi_30415_ = _e8468;
                                                            phi_30412_ = 0i;
                                                            loop {
                                                                let _e8473 = phi_30415_;
                                                                let _e8475 = phi_30412_;
                                                                local_122 = _e8473;
                                                                if (_e8475 < _e8466) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8479 = local_4[_e8475][0u];
                                                                    let _e8482 = local_4[_e8470][1u];
                                                                    let _e8488 = clamp((_e8334 * ((_e8427 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8479, _e8482))), _e8343.xy, _e8343.zw);
                                                                    let _e8491 = local_3[_e8475][0u];
                                                                    let _e8494 = local_3[_e8470][1u];
                                                                    let _e8500 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8488.x, _e8488.y, _e8299.z).xy, _e8299.z);
                                                                    phi_30415_ = (_e8473 + ((_e8491 * _e8494) * _e8500));
                                                                    phi_30412_ = (_e8475 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10722 = local_122;
                                                            phi_30409_ = _e10722;
                                                            phi_30406_ = (_e8470 + 1i);
                                                        }
                                                    }
                                                    let _e8506 = local_103;
                                                    phi_30416_ = (_e8506 * select(0.0069444445f, 0.0625f, _e8430));
                                                    break;
                                                }
                                            }
                                            let _e8509 = phi_30416_;
                                            phi_30420_ = _e8509;
                                            break;
                                        }
                                    }
                                    let _e8511 = phi_30420_;
                                    phi_30422_ = _e8511;
                                    break;
                                }
                                let _e8512 = (_e8221 - _e8261);
                                let _e8515 = global.member_21[3u];
                                if (_e8512 >= u32(_e8515)) {
                                    phi_30422_ = 1f;
                                    break;
                                }
                                let _e8520 = global.member_27[_e8512];
                                let _e8523 = global.member_28[_e8512];
                                let _e8525 = _e8520.xyz;
                                let _e8528 = (_e8520.w * length((_e2027 - _e8525)));
                                let _e8531 = global.member_25[0u];
                                let _e8537 = global.member_25[1u];
                                let _e8541 = (((_e2027 + (_e2034 * (_e8528 * _e8531))) + (_e8235 * (_e8528 * _e8537))) - _e8525);
                                let _e8542 = abs(_e8541);
                                let _e8545 = (_e8542.x >= _e8542.y);
                                phi_22152_ = _e8545;
                                if _e8545 {
                                    phi_22152_ = (_e8542.x >= _e8542.z);
                                }
                                let _e8549 = phi_22152_;
                                if _e8549 {
                                    phi_30388_ = select(1i, 0i, (_e8541.x > 0f));
                                    phi_30386_ = _e8542.x;
                                } else {
                                    let _e8554 = (_e8542.y >= _e8542.z);
                                    if _e8554 {
                                        phi_30389_ = select(3i, 2i, (_e8541.y > 0f));
                                    } else {
                                        phi_30389_ = select(5i, 4i, (_e8541.z > 0f));
                                    }
                                    let _e8562 = phi_30389_;
                                    phi_30388_ = _e8562;
                                    phi_30386_ = select(_e8542.z, _e8542.y, _e8554);
                                }
                                let _e8565 = phi_30388_;
                                let _e8567 = phi_30386_;
                                if (_e8567 <= 0f) {
                                    phi_30422_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e8570 = local_5[_e8565];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e8573 = local_6[_e8565];
                                let _e8578 = global.member_24[2u];
                                let _e8581 = (vec2<f32>(dot(_e8541, _e8570), dot(_e8541, _e8573)) / vec2((_e8567 * _e8578)));
                                let _e8585 = (_e8523.z + (_e8523.w / _e8567));
                                if (_e8585 > 1f) {
                                    phi_30422_ = 1f;
                                    break;
                                }
                                let _e8600 = global.member_24;
                                let _e8601 = _e8600.xy;
                                let _e8603 = (_e8523.xy + (vec2<f32>(f32((_e8565 - (i32(floor((f32(_e8565) / f32(3i)))) * 3i))), f32((_e8565 / 3i))) * _e8601));
                                let _e8613 = global.member_25[3u];
                                let _e8615 = (_e8603 + (vec2<f32>((0.5f + (0.5f * _e8581.x)), (0.5f - (0.5f * _e8581.y))) * _e8601));
                                let _e8617 = global.member_22;
                                let _e8618 = _e8617.xy;
                                let _e8619 = (_e8618 * 0.5f);
                                let _e8620 = (_e8603 + _e8619);
                                let _e8622 = ((_e8603 + _e8601) - _e8619);
                                let _e8627 = vec4<f32>(_e8620.x, _e8620.y, _e8622.x, _e8622.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e8631 = global.member_25[2u];
                                        let _e8632 = i32(_e8631);
                                        if (_e8632 > 0i) {
                                            let _e8637 = global.member_10[3u];
                                            let _e8645 = (fract((52.982918f * fract(dot((_e8152 + vec2((5.588238f * _e8637))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_30405_ = vec2<f32>(cos(_e8645), sin(_e8645));
                                            phi_30403_ = 0f;
                                            phi_30402_ = 0f;
                                            phi_30401_ = 0i;
                                            loop {
                                                let _e8652 = phi_30405_;
                                                let _e8654 = phi_30403_;
                                                let _e8656 = phi_30402_;
                                                let _e8658 = phi_30401_;
                                                local_104 = _e8656;
                                                local_105 = _e8654;
                                                if (_e8658 < _e8632) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8662 = ((f32(_e8658) + 0.5f) * (1f / f32(_e8632)));
                                                    let _e8666 = (1f - (0.5f * _e8662));
                                                    let _e8671 = clamp((_e8615 + ((_e8652 * sqrt(_e8662)) * (_e8618 * _e8613))), _e8627.xy, _e8627.zw);
                                                    let _e8676 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8671.x, _e8671.y, _e8585).xy, _e8585);
                                                    phi_30405_ = vec2<f32>(((_e8652.x * -0.7373688f) - (_e8652.y * 0.6754903f)), ((_e8652.x * 0.6754903f) + (_e8652.y * -0.7373688f)));
                                                    phi_30403_ = (_e8654 + _e8666);
                                                    phi_30402_ = (_e8656 + (_e8666 * _e8676));
                                                    phi_30401_ = (_e8658 + 1i);
                                                }
                                            }
                                            let _e8691 = local_104;
                                            let _e8693 = local_105;
                                            phi_30404_ = (_e8691 / _e8693);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8698 = global.member_22[2u];
                                                let _e8699 = i32(_e8698);
                                                if (_e8699 <= 0i) {
                                                    let _e8703 = clamp(_e8615, _e8627.xy, _e8627.zw);
                                                    let _e8708 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8703.x, _e8703.y, _e8585).xy, _e8585);
                                                    phi_30400_ = _e8708;
                                                    break;
                                                }
                                                let _e8710 = ((_e8615 / _e8618) + vec2<f32>(0.5f, 0.5f));
                                                let _e8711 = floor(_e8710);
                                                let _e8712 = (_e8710 - _e8711);
                                                let _e8714 = (_e8699 == 1i);
                                                if _e8714 {
                                                    let _e8715 = (_e8712 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e8715);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e8715);
                                                    let _e8721 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e8712) / _e8721) - vec2<f32>(1f, 1f));
                                                    let _e8725 = local_1[1i];
                                                    local_2[1i] = ((_e8712 / _e8725) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e8729 = (_e8712 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e8729);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e8729);
                                                    let _e8737 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e8712 * 2f)) / _e8737) - vec2<f32>(2f, 2f));
                                                    let _e8742 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e8712) / _e8742);
                                                    let _e8745 = local_1[2i];
                                                    local_2[2i] = ((_e8712 / _e8745) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8750 = select(3i, 2i, _e8714);
                                                phi_30393_ = 0f;
                                                phi_30390_ = 0i;
                                                loop {
                                                    let _e8752 = phi_30393_;
                                                    let _e8754 = phi_30390_;
                                                    local_106 = _e8752;
                                                    if (_e8754 < _e8750) {
                                                        phi_30399_ = _e8752;
                                                        phi_30396_ = 0i;
                                                        loop {
                                                            let _e8757 = phi_30399_;
                                                            let _e8759 = phi_30396_;
                                                            local_123 = _e8757;
                                                            if (_e8759 < _e8750) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8763 = local_2[_e8759][0u];
                                                                let _e8766 = local_2[_e8754][1u];
                                                                let _e8772 = clamp((_e8618 * ((_e8711 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8763, _e8766))), _e8627.xy, _e8627.zw);
                                                                let _e8775 = local_1[_e8759][0u];
                                                                let _e8778 = local_1[_e8754][1u];
                                                                let _e8784 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8772.x, _e8772.y, _e8585).xy, _e8585);
                                                                phi_30399_ = (_e8757 + ((_e8775 * _e8778) * _e8784));
                                                                phi_30396_ = (_e8759 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10741 = local_123;
                                                        phi_30393_ = _e10741;
                                                        phi_30390_ = (_e8754 + 1i);
                                                    }
                                                }
                                                let _e8790 = local_106;
                                                phi_30400_ = (_e8790 * select(0.0069444445f, 0.0625f, _e8714));
                                                break;
                                            }
                                        }
                                        let _e8793 = phi_30400_;
                                        phi_30404_ = _e8793;
                                        break;
                                    }
                                }
                                let _e8795 = phi_30404_;
                                phi_30422_ = _e8795;
                                break;
                            }
                        }
                        let _e8797 = phi_30422_;
                        phi_30569_ = (_e8256 * _e8797);
                    }
                    let _e8800 = phi_30569_;
                    let _e8802 = normalize((_e8235 + _e2029));
                    let _e8804 = clamp(dot(_e2019, _e8235), 0f, 1f);
                    let _e8806 = clamp(dot(_e2019, _e8802), 0f, 1f);
                    let _e8812 = (_e5268 + (_e5305 * pow((1f - clamp(dot(_e2029, _e8802), 0f, 1f)), 5f)));
                    let _e8815 = (((_e8806 * _e8806) * _e5310) + 1f);
                    local_121 = (_e8203 + (((((vec3<f32>(1f, 1f, 1f) - _e8812) * _e5266) + ((_e8812 * ((_e5308 / ((3.1415927f * _e8815) * _e8815)) * (0.5f / max(((_e8804 * _e5320) + (_e5300 * sqrt((((_e8804 * _e8804) * _e5317) + _e5308)))), 0.00001f)))) * 3.1415927f)) * _e8804) * _e8800));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10708 = local_121;
                    phi_30571_ = _e10708;
                    phi_30385_ = (_e8205 + bitcast<u32>(1i));
                }
            }
            let _e10752 = local_124;
            phi_30795_ = _e10752;
        }
        let _e8840 = phi_30795_;
        phi_30796_ = _e5263;
        phi_30791_ = _e8840;
    }
    let _e8842 = phi_30796_;
    let _e8844 = phi_30791_;
    let _e8847 = global_15.member_1[1u];
    let _e8851 = global_15.member_5;
    let _e8853 = textureSample(global_33, global_12, _e366);
    let _e8856 = global_31;
    let _e8862 = -(length(_e2028));
    let _e8865 = global.member_7[3u];
    let _e8871 = global.member_9[3u];
    phi_30897_ = (1f - exp((_e8862 * _e8865)));
    if (_e8871 != 0f) {
        let _e8875 = (_e8871 * (_e2027 - _e2026).y);
        if (abs(_e8875) < 0.0001f) {
            phi_30894_ = (1f - (0.5f * _e8875));
        } else {
            phi_30894_ = ((1f - exp(min(-(_e8875), 60f))) / _e8875);
        }
        let _e8886 = phi_30894_;
        let _e8890 = global.member_6[1u];
        let _e8893 = global.member_6[3u];
        phi_30897_ = (1f - exp(((_e8862 * (_e8865 * exp(min((-(_e8871) * (_e8890 - _e8893)), 30f)))) * _e8886)));
    }
    let _e8904 = phi_30897_;
    let _e8906 = global.member_7;
    let _e8912 = global.member_34[2u];
    phi_30961_ = mix((mix(_e8844, _e8842, vec3(_e8847)) + ((_e8851.xyz * _e8853.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8856.yzw))), _e8906.xyz, vec3(_e8904));
    if (_e8912 > 0.5f) {
        let _e8916 = global.member_29[0u];
        if (_e8916 > 0.5f) {
            let _e8919 = global.member_29;
            let _e8926 = ((_e8919.z * _e2019.x) - (_e8919.w * _e2019.z));
            let _e8930 = ((_e8919.w * _e2019.x) + (_e8919.z * _e2019.z));
            let _e8934 = (1.092548f * _e8926);
            local = array<f32, 9>(0.282095f, (0.488603f * _e2019.y), (0.488603f * _e8930), (0.488603f * _e8926), (_e8934 * _e2019.y), ((1.092548f * _e2019.y) * _e8930), (0.315392f * (((3f * _e8930) * _e8930) - 1f)), (_e8934 * _e8930), (0.546274f * ((_e8926 * _e8926) - (_e2019.y * _e2019.y))));
            phi_30920_ = vec3<f32>(0f, 0f, 0f);
            phi_30919_ = 0i;
            loop {
                let _e8949 = phi_30920_;
                let _e8951 = phi_30919_;
                local_107 = _e8949;
                if (_e8951 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8955 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e8951, 0i)), 0i);
                    let _e8958 = local[_e8951];
                    phi_30920_ = (_e8949 + (_e8955.xyz * _e8958));
                    phi_30919_ = (_e8951 + 1i);
                }
            }
            let _e8963 = local_107;
            let _e8967 = global.member_29[1u];
            phi_30921_ = (max(_e8963, vec3<f32>(0f, 0f, 0f)) * _e8967);
        } else {
            let _e8970 = global.member_9;
            let _e8973 = global.member_8;
            let _e8982 = global.member_8[3u];
            phi_30921_ = (mix(_e8970.xyz, _e8973.xyz, vec3(((_e2019.y * 0.5f) + 0.5f))) * _e8982);
        }
        let _e8985 = phi_30921_;
        let _e8988 = global.member_34[1u];
        phi_30926_ = _e8985;
        if (_e8988 > 0.5f) {
            let _e8993 = global.member_34[0u];
            phi_30925_ = _e8985;
            phi_30924_ = 0i;
            loop {
                let _e8996 = phi_30925_;
                let _e8998 = phi_30924_;
                local_125 = _e8996;
                if (_e8998 < i32(_e8988)) {
                    let _e9001 = (8i * (i32(_e8993) + _e8998));
                    let _e9005 = global_6.member[(_e9001 + 3i)];
                    let _e9006 = bitcast<vec4<f32>>(_e9005);
                    let _e9009 = global_6.member[_e9001];
                    let _e9010 = bitcast<vec4<f32>>(_e9009);
                    let _e9014 = global_6.member[(_e9001 + 1i)];
                    let _e9015 = bitcast<vec4<f32>>(_e9014);
                    let _e9019 = global_6.member[(_e9001 + 2i)];
                    let _e9020 = bitcast<vec4<f32>>(_e9019);
                    let _e9021 = _e9010.xyz;
                    let _e9025 = _e9015.xyz;
                    let _e9029 = _e9020.xyz;
                    let _e9033 = vec3<f32>((dot(_e9021, _e2027) + _e9010.w), (dot(_e9025, _e2027) + _e9015.w), (dot(_e9029, _e2027) + _e9020.w));
                    let _e9034 = _e9006.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e9038 = (_e9034 - abs(_e9033));
                            let _e9043 = min(_e9038.x, min(_e9038.y, _e9038.z));
                            if (_e9043 <= 0f) {
                                phi_30964_ = 0f;
                                break;
                            }
                            if (_e9006.w <= 0f) {
                                phi_30964_ = 1f;
                                break;
                            }
                            let _e9047 = min((_e9043 / _e9006.w), 1f);
                            phi_30964_ = ((_e9047 * _e9047) * (3f - (2f * _e9047)));
                            break;
                        }
                    }
                    let _e9053 = phi_30964_;
                    if (_e9053 <= 0f) {
                        phi_31227_ = _e8996;
                        continue;
                    }
                    let _e9058 = global_6.member[(_e9001 + 4i)];
                    let _e9060 = bitcast<vec4<f32>>(_e9058).xyz;
                    let _e9064 = global_6.member[(_e9001 + 5i)];
                    let _e9065 = bitcast<vec4<f32>>(_e9064);
                    let _e9070 = global_6.member[(_e9001 + 6i)][0u];
                    let _e9071 = bitcast<i32>(_e9070);
                    let _e9072 = dot(_e9021, _e2019);
                    let _e9073 = dot(_e9025, _e2019);
                    let _e9074 = dot(_e9029, _e2019);
                    let _e9075 = vec3<f32>(_e9072, _e9073, _e9074);
                    let _e9081 = ((_e2027 + (_e2019 * _e9065.x)) + (_e2029 * _e9065.y));
                    let _e9096 = clamp(((((vec3<f32>((dot(_e9021, _e9081) + _e9010.w), (dot(_e9025, _e9081) + _e9015.w), (dot(_e9029, _e9081) + _e9020.w)) + _e9034) / max((_e9034 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e9060) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e9060 - vec3<f32>(1f, 1f, 1f)));
                    let _e9097 = vec3<i32>(_e9060);
                    let _e9101 = min(vec3<i32>(_e9096), max((_e9097 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e9103 = (_e9096 - vec3<f32>(_e9101));
                    let _e9104 = (0.488603f * _e9073);
                    let _e9105 = (0.488603f * _e9074);
                    let _e9106 = (0.488603f * _e9072);
                    let _e9107 = (1.092548f * _e9072);
                    let _e9108 = (_e9107 * _e9073);
                    let _e9110 = ((1.092548f * _e9073) * _e9074);
                    let _e9114 = (0.315392f * (((3f * _e9074) * _e9074) - 1f));
                    let _e9115 = (_e9107 * _e9074);
                    let _e9119 = (0.546274f * ((_e9072 * _e9072) - (_e9073 * _e9073)));
                    let _e9120 = (_e9097 - vec3<i32>(1i, 1i, 1i));
                    let _e9121 = min(_e9101, _e9120);
                    let _e9132 = (_e9071 + ((_e9121.x + (_e9097.x * (_e9121.y + (_e9097.y * _e9121.z)))) * 4i));
                    let _e9133 = (vec3<f32>(1f, 1f, 1f) - _e9103);
                    let _e9140 = ((((((vec3<f32>(_e9121) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9060) * _e9034) * 2f) - _e9034) - _e9033);
                    let _e9146 = (dot((_e9140 * inverseSqrt(max(dot(_e9140, _e9140), 0.0000000001f))), _e9075) + 1f);
                    let _e9149 = (_e9133.x * _e9133.y);
                    let _e9156 = (_e9132 + 3i);
                    let _e9160 = global_6.member[_e9156][1u];
                    let _e9165 = (((_e9149 * _e9133.z) * ((0.25f * (_e9146 * _e9146)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9160).y > 0.5f)));
                    let _e9168 = global_6.member[_e9132];
                    let _e9172 = global_6.member[(_e9132 + 1i)];
                    let _e9176 = global_6.member[(_e9132 + 2i)];
                    let _e9179 = global_6.member[_e9156];
                    let _e9181 = unpack2x16float(_e9168.x);
                    let _e9183 = unpack2x16float(_e9168.y);
                    let _e9185 = unpack2x16float(_e9168.z);
                    let _e9187 = unpack2x16float(_e9168.w);
                    let _e9189 = unpack2x16float(_e9172.x);
                    let _e9191 = unpack2x16float(_e9172.y);
                    let _e9193 = unpack2x16float(_e9172.z);
                    let _e9195 = unpack2x16float(_e9172.w);
                    let _e9197 = unpack2x16float(_e9176.x);
                    let _e9199 = unpack2x16float(_e9176.y);
                    let _e9201 = unpack2x16float(_e9176.z);
                    let _e9203 = unpack2x16float(_e9176.w);
                    let _e9205 = unpack2x16float(_e9179.x);
                    let _e9261 = ((((((((((vec3<f32>(_e9181.x, _e9181.y, _e9183.x) * 0.282095f) + (vec3<f32>(_e9183.y, _e9185.x, _e9185.y) * _e9104)) + (vec3<f32>(_e9187.x, _e9187.y, _e9189.x) * _e9105)) + (vec3<f32>(_e9189.y, _e9191.x, _e9191.y) * _e9106)) + (vec3<f32>(_e9193.x, _e9193.y, _e9195.x) * _e9108)) + (vec3<f32>(_e9195.y, _e9197.x, _e9197.y) * _e9110)) + (vec3<f32>(_e9199.x, _e9199.y, _e9201.x) * _e9114)) + (vec3<f32>(_e9201.y, _e9203.x, _e9203.y) * _e9115)) + (vec3<f32>(_e9205.x, _e9205.y, unpack2x16float(_e9179.y).x) * _e9119)) * _e9165);
                    let _e9267 = min((_e9101 + vec3<i32>(1i, 0i, 0i)), _e9120);
                    let _e9276 = (_e9071 + ((_e9267.x + (_e9097.x * (_e9267.y + (_e9097.y * _e9267.z)))) * 4i));
                    let _e9283 = ((((((vec3<f32>(_e9267) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9060) * _e9034) * 2f) - _e9034) - _e9033);
                    let _e9289 = (dot((_e9283 * inverseSqrt(max(dot(_e9283, _e9283), 0.0000000001f))), _e9075) + 1f);
                    let _e9291 = (_e9103.x * _e9133.y);
                    let _e9297 = (_e9276 + 3i);
                    let _e9301 = global_6.member[_e9297][1u];
                    let _e9306 = (((_e9291 * _e9133.z) * ((0.25f * (_e9289 * _e9289)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9301).y > 0.5f)));
                    let _e9309 = global_6.member[_e9276];
                    let _e9313 = global_6.member[(_e9276 + 1i)];
                    let _e9317 = global_6.member[(_e9276 + 2i)];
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
                    let _e9402 = ((((((((((vec3<f32>(_e9322.x, _e9322.y, _e9324.x) * 0.282095f) + (vec3<f32>(_e9324.y, _e9326.x, _e9326.y) * _e9104)) + (vec3<f32>(_e9328.x, _e9328.y, _e9330.x) * _e9105)) + (vec3<f32>(_e9330.y, _e9332.x, _e9332.y) * _e9106)) + (vec3<f32>(_e9334.x, _e9334.y, _e9336.x) * _e9108)) + (vec3<f32>(_e9336.y, _e9338.x, _e9338.y) * _e9110)) + (vec3<f32>(_e9340.x, _e9340.y, _e9342.x) * _e9114)) + (vec3<f32>(_e9342.y, _e9344.x, _e9344.y) * _e9115)) + (vec3<f32>(_e9346.x, _e9346.y, unpack2x16float(_e9320.y).x) * _e9119)) * _e9306);
                    let _e9409 = min((_e9101 + vec3<i32>(0i, 1i, 0i)), _e9120);
                    let _e9418 = (_e9071 + ((_e9409.x + (_e9097.x * (_e9409.y + (_e9097.y * _e9409.z)))) * 4i));
                    let _e9425 = ((((((vec3<f32>(_e9409) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9060) * _e9034) * 2f) - _e9034) - _e9033);
                    let _e9431 = (dot((_e9425 * inverseSqrt(max(dot(_e9425, _e9425), 0.0000000001f))), _e9075) + 1f);
                    let _e9433 = (_e9133.x * _e9103.y);
                    let _e9439 = (_e9418 + 3i);
                    let _e9443 = global_6.member[_e9439][1u];
                    let _e9448 = (((_e9433 * _e9133.z) * ((0.25f * (_e9431 * _e9431)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9443).y > 0.5f)));
                    let _e9451 = global_6.member[_e9418];
                    let _e9455 = global_6.member[(_e9418 + 1i)];
                    let _e9459 = global_6.member[(_e9418 + 2i)];
                    let _e9462 = global_6.member[_e9439];
                    let _e9464 = unpack2x16float(_e9451.x);
                    let _e9466 = unpack2x16float(_e9451.y);
                    let _e9468 = unpack2x16float(_e9451.z);
                    let _e9470 = unpack2x16float(_e9451.w);
                    let _e9472 = unpack2x16float(_e9455.x);
                    let _e9474 = unpack2x16float(_e9455.y);
                    let _e9476 = unpack2x16float(_e9455.z);
                    let _e9478 = unpack2x16float(_e9455.w);
                    let _e9480 = unpack2x16float(_e9459.x);
                    let _e9482 = unpack2x16float(_e9459.y);
                    let _e9484 = unpack2x16float(_e9459.z);
                    let _e9486 = unpack2x16float(_e9459.w);
                    let _e9488 = unpack2x16float(_e9462.x);
                    let _e9544 = ((((((((((vec3<f32>(_e9464.x, _e9464.y, _e9466.x) * 0.282095f) + (vec3<f32>(_e9466.y, _e9468.x, _e9468.y) * _e9104)) + (vec3<f32>(_e9470.x, _e9470.y, _e9472.x) * _e9105)) + (vec3<f32>(_e9472.y, _e9474.x, _e9474.y) * _e9106)) + (vec3<f32>(_e9476.x, _e9476.y, _e9478.x) * _e9108)) + (vec3<f32>(_e9478.y, _e9480.x, _e9480.y) * _e9110)) + (vec3<f32>(_e9482.x, _e9482.y, _e9484.x) * _e9114)) + (vec3<f32>(_e9484.y, _e9486.x, _e9486.y) * _e9115)) + (vec3<f32>(_e9488.x, _e9488.y, unpack2x16float(_e9462.y).x) * _e9119)) * _e9448);
                    let _e9551 = min((_e9101 + vec3<i32>(1i, 1i, 0i)), _e9120);
                    let _e9560 = (_e9071 + ((_e9551.x + (_e9097.x * (_e9551.y + (_e9097.y * _e9551.z)))) * 4i));
                    let _e9567 = ((((((vec3<f32>(_e9551) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9060) * _e9034) * 2f) - _e9034) - _e9033);
                    let _e9573 = (dot((_e9567 * inverseSqrt(max(dot(_e9567, _e9567), 0.0000000001f))), _e9075) + 1f);
                    let _e9574 = (_e9103.x * _e9103.y);
                    let _e9580 = (_e9560 + 3i);
                    let _e9584 = global_6.member[_e9580][1u];
                    let _e9589 = (((_e9574 * _e9133.z) * ((0.25f * (_e9573 * _e9573)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9584).y > 0.5f)));
                    let _e9592 = global_6.member[_e9560];
                    let _e9596 = global_6.member[(_e9560 + 1i)];
                    let _e9600 = global_6.member[(_e9560 + 2i)];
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
                    let _e9685 = ((((((((((vec3<f32>(_e9605.x, _e9605.y, _e9607.x) * 0.282095f) + (vec3<f32>(_e9607.y, _e9609.x, _e9609.y) * _e9104)) + (vec3<f32>(_e9611.x, _e9611.y, _e9613.x) * _e9105)) + (vec3<f32>(_e9613.y, _e9615.x, _e9615.y) * _e9106)) + (vec3<f32>(_e9617.x, _e9617.y, _e9619.x) * _e9108)) + (vec3<f32>(_e9619.y, _e9621.x, _e9621.y) * _e9110)) + (vec3<f32>(_e9623.x, _e9623.y, _e9625.x) * _e9114)) + (vec3<f32>(_e9625.y, _e9627.x, _e9627.y) * _e9115)) + (vec3<f32>(_e9629.x, _e9629.y, unpack2x16float(_e9603.y).x) * _e9119)) * _e9589);
                    let _e9692 = min((_e9101 + vec3<i32>(0i, 0i, 1i)), _e9120);
                    let _e9701 = (_e9071 + ((_e9692.x + (_e9097.x * (_e9692.y + (_e9097.y * _e9692.z)))) * 4i));
                    let _e9708 = ((((((vec3<f32>(_e9692) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9060) * _e9034) * 2f) - _e9034) - _e9033);
                    let _e9714 = (dot((_e9708 * inverseSqrt(max(dot(_e9708, _e9708), 0.0000000001f))), _e9075) + 1f);
                    let _e9721 = (_e9701 + 3i);
                    let _e9725 = global_6.member[_e9721][1u];
                    let _e9730 = (((_e9149 * _e9103.z) * ((0.25f * (_e9714 * _e9714)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9725).y > 0.5f)));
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
                    let _e9826 = ((((((((((vec3<f32>(_e9746.x, _e9746.y, _e9748.x) * 0.282095f) + (vec3<f32>(_e9748.y, _e9750.x, _e9750.y) * _e9104)) + (vec3<f32>(_e9752.x, _e9752.y, _e9754.x) * _e9105)) + (vec3<f32>(_e9754.y, _e9756.x, _e9756.y) * _e9106)) + (vec3<f32>(_e9758.x, _e9758.y, _e9760.x) * _e9108)) + (vec3<f32>(_e9760.y, _e9762.x, _e9762.y) * _e9110)) + (vec3<f32>(_e9764.x, _e9764.y, _e9766.x) * _e9114)) + (vec3<f32>(_e9766.y, _e9768.x, _e9768.y) * _e9115)) + (vec3<f32>(_e9770.x, _e9770.y, unpack2x16float(_e9744.y).x) * _e9119)) * _e9730);
                    let _e9833 = min((_e9101 + vec3<i32>(1i, 0i, 1i)), _e9120);
                    let _e9842 = (_e9071 + ((_e9833.x + (_e9097.x * (_e9833.y + (_e9097.y * _e9833.z)))) * 4i));
                    let _e9849 = ((((((vec3<f32>(_e9833) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9060) * _e9034) * 2f) - _e9034) - _e9033);
                    let _e9855 = (dot((_e9849 * inverseSqrt(max(dot(_e9849, _e9849), 0.0000000001f))), _e9075) + 1f);
                    let _e9861 = (_e9842 + 3i);
                    let _e9865 = global_6.member[_e9861][1u];
                    let _e9870 = (((_e9291 * _e9103.z) * ((0.25f * (_e9855 * _e9855)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9865).y > 0.5f)));
                    let _e9873 = global_6.member[_e9842];
                    let _e9877 = global_6.member[(_e9842 + 1i)];
                    let _e9881 = global_6.member[(_e9842 + 2i)];
                    let _e9884 = global_6.member[_e9861];
                    let _e9886 = unpack2x16float(_e9873.x);
                    let _e9888 = unpack2x16float(_e9873.y);
                    let _e9890 = unpack2x16float(_e9873.z);
                    let _e9892 = unpack2x16float(_e9873.w);
                    let _e9894 = unpack2x16float(_e9877.x);
                    let _e9896 = unpack2x16float(_e9877.y);
                    let _e9898 = unpack2x16float(_e9877.z);
                    let _e9900 = unpack2x16float(_e9877.w);
                    let _e9902 = unpack2x16float(_e9881.x);
                    let _e9904 = unpack2x16float(_e9881.y);
                    let _e9906 = unpack2x16float(_e9881.z);
                    let _e9908 = unpack2x16float(_e9881.w);
                    let _e9910 = unpack2x16float(_e9884.x);
                    let _e9966 = ((((((((((vec3<f32>(_e9886.x, _e9886.y, _e9888.x) * 0.282095f) + (vec3<f32>(_e9888.y, _e9890.x, _e9890.y) * _e9104)) + (vec3<f32>(_e9892.x, _e9892.y, _e9894.x) * _e9105)) + (vec3<f32>(_e9894.y, _e9896.x, _e9896.y) * _e9106)) + (vec3<f32>(_e9898.x, _e9898.y, _e9900.x) * _e9108)) + (vec3<f32>(_e9900.y, _e9902.x, _e9902.y) * _e9110)) + (vec3<f32>(_e9904.x, _e9904.y, _e9906.x) * _e9114)) + (vec3<f32>(_e9906.y, _e9908.x, _e9908.y) * _e9115)) + (vec3<f32>(_e9910.x, _e9910.y, unpack2x16float(_e9884.y).x) * _e9119)) * _e9870);
                    let _e9973 = min((_e9101 + vec3<i32>(0i, 1i, 1i)), _e9120);
                    let _e9982 = (_e9071 + ((_e9973.x + (_e9097.x * (_e9973.y + (_e9097.y * _e9973.z)))) * 4i));
                    let _e9989 = ((((((vec3<f32>(_e9973) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9060) * _e9034) * 2f) - _e9034) - _e9033);
                    let _e9995 = (dot((_e9989 * inverseSqrt(max(dot(_e9989, _e9989), 0.0000000001f))), _e9075) + 1f);
                    let _e10001 = (_e9982 + 3i);
                    let _e10005 = global_6.member[_e10001][1u];
                    let _e10010 = (((_e9433 * _e9103.z) * ((0.25f * (_e9995 * _e9995)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10005).y > 0.5f)));
                    let _e10013 = global_6.member[_e9982];
                    let _e10017 = global_6.member[(_e9982 + 1i)];
                    let _e10021 = global_6.member[(_e9982 + 2i)];
                    let _e10024 = global_6.member[_e10001];
                    let _e10026 = unpack2x16float(_e10013.x);
                    let _e10028 = unpack2x16float(_e10013.y);
                    let _e10030 = unpack2x16float(_e10013.z);
                    let _e10032 = unpack2x16float(_e10013.w);
                    let _e10034 = unpack2x16float(_e10017.x);
                    let _e10036 = unpack2x16float(_e10017.y);
                    let _e10038 = unpack2x16float(_e10017.z);
                    let _e10040 = unpack2x16float(_e10017.w);
                    let _e10042 = unpack2x16float(_e10021.x);
                    let _e10044 = unpack2x16float(_e10021.y);
                    let _e10046 = unpack2x16float(_e10021.z);
                    let _e10048 = unpack2x16float(_e10021.w);
                    let _e10050 = unpack2x16float(_e10024.x);
                    let _e10106 = ((((((((((vec3<f32>(_e10026.x, _e10026.y, _e10028.x) * 0.282095f) + (vec3<f32>(_e10028.y, _e10030.x, _e10030.y) * _e9104)) + (vec3<f32>(_e10032.x, _e10032.y, _e10034.x) * _e9105)) + (vec3<f32>(_e10034.y, _e10036.x, _e10036.y) * _e9106)) + (vec3<f32>(_e10038.x, _e10038.y, _e10040.x) * _e9108)) + (vec3<f32>(_e10040.y, _e10042.x, _e10042.y) * _e9110)) + (vec3<f32>(_e10044.x, _e10044.y, _e10046.x) * _e9114)) + (vec3<f32>(_e10046.y, _e10048.x, _e10048.y) * _e9115)) + (vec3<f32>(_e10050.x, _e10050.y, unpack2x16float(_e10024.y).x) * _e9119)) * _e10010);
                    let _e10113 = min((_e9101 + vec3<i32>(1i, 1i, 1i)), _e9120);
                    let _e10122 = (_e9071 + ((_e10113.x + (_e9097.x * (_e10113.y + (_e9097.y * _e10113.z)))) * 4i));
                    let _e10129 = ((((((vec3<f32>(_e10113) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9060) * _e9034) * 2f) - _e9034) - _e9033);
                    let _e10135 = (dot((_e10129 * inverseSqrt(max(dot(_e10129, _e10129), 0.0000000001f))), _e9075) + 1f);
                    let _e10141 = (_e10122 + 3i);
                    let _e10145 = global_6.member[_e10141][1u];
                    let _e10150 = (((_e9574 * _e9103.z) * ((0.25f * (_e10135 * _e10135)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10145).y > 0.5f)));
                    let _e10153 = global_6.member[_e10122];
                    let _e10157 = global_6.member[(_e10122 + 1i)];
                    let _e10161 = global_6.member[(_e10122 + 2i)];
                    let _e10164 = global_6.member[_e10141];
                    let _e10166 = unpack2x16float(_e10153.x);
                    let _e10168 = unpack2x16float(_e10153.y);
                    let _e10170 = unpack2x16float(_e10153.z);
                    let _e10172 = unpack2x16float(_e10153.w);
                    let _e10174 = unpack2x16float(_e10157.x);
                    let _e10176 = unpack2x16float(_e10157.y);
                    let _e10178 = unpack2x16float(_e10157.z);
                    let _e10180 = unpack2x16float(_e10157.w);
                    let _e10182 = unpack2x16float(_e10161.x);
                    let _e10184 = unpack2x16float(_e10161.y);
                    let _e10186 = unpack2x16float(_e10161.z);
                    let _e10188 = unpack2x16float(_e10161.w);
                    let _e10190 = unpack2x16float(_e10164.x);
                    let _e10246 = ((((((((((vec3<f32>(_e10166.x, _e10166.y, _e10168.x) * 0.282095f) + (vec3<f32>(_e10168.y, _e10170.x, _e10170.y) * _e9104)) + (vec3<f32>(_e10172.x, _e10172.y, _e10174.x) * _e9105)) + (vec3<f32>(_e10174.y, _e10176.x, _e10176.y) * _e9106)) + (vec3<f32>(_e10178.x, _e10178.y, _e10180.x) * _e9108)) + (vec3<f32>(_e10180.y, _e10182.x, _e10182.y) * _e9110)) + (vec3<f32>(_e10184.x, _e10184.y, _e10186.x) * _e9114)) + (vec3<f32>(_e10186.y, _e10188.x, _e10188.y) * _e9115)) + (vec3<f32>(_e10190.x, _e10190.y, unpack2x16float(_e10164.y).x) * _e9119)) * _e10150);
                    let _e10251 = (((((((vec4<f32>(_e9261.x, _e9261.y, _e9261.z, _e9165) + vec4<f32>(_e9402.x, _e9402.y, _e9402.z, _e9306)) + vec4<f32>(_e9544.x, _e9544.y, _e9544.z, _e9448)) + vec4<f32>(_e9685.x, _e9685.y, _e9685.z, _e9589)) + vec4<f32>(_e9826.x, _e9826.y, _e9826.z, _e9730)) + vec4<f32>(_e9966.x, _e9966.y, _e9966.z, _e9870)) + vec4<f32>(_e10106.x, _e10106.y, _e10106.z, _e10010)) + vec4<f32>(_e10246.x, _e10246.y, _e10246.z, _e10150));
                    phi_31228_ = _e8996;
                    if (_e10251.w > 0.00001f) {
                        phi_31228_ = mix(_e8996, ((max(_e10251.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e10251.w)) * _e9065.z), vec3(_e9053));
                    }
                    let _e10263 = phi_31228_;
                    phi_31227_ = _e10263;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10265 = phi_31227_;
                    phi_30925_ = _e10265;
                    phi_30924_ = (_e8998 + 1i);
                }
            }
            let _e10768 = local_125;
            phi_30926_ = _e10768;
        }
        let _e10268 = phi_30926_;
        phi_30961_ = (_e10268 * _e2908);
    }
    let _e10271 = phi_30961_;
    let _e10274 = global.member_33[3u];
    phi_30962_ = _e10271;
    if (_e10274 > 0.5f) {
        phi_30962_ = (_e10271 / (vec3<f32>(1f, 1f, 1f) + _e10271));
    }
    let _e10279 = phi_30962_;
    global_34 = vec4<f32>(_e10279.x, _e10279.y, _e10279.z, ((_e534 * _e537) * _e524.w));
    let _e10284 = global_36;
    let _e10285 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e10285.w <= 0f) {
                phi_30963_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_30963_ = (((_e10285.xy / vec2(_e10285.w)) - (_e10284.xy / vec2(_e10284.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e10299 = phi_30963_;
    global_35 = _e10299;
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
