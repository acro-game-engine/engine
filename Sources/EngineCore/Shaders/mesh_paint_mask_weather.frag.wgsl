// Generated from mesh_paint_mask_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 7206d75b31aee2c2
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
    var phi_28125_: vec2<f32>;
    var phi_28126_: vec2<f32>;
    var phi_28127_: vec2<f32>;
    var phi_28128_: vec2<f32>;
    var phi_28129_: vec2<f32>;
    var phi_28130_: vec2<f32>;
    var phi_28131_: vec2<f32>;
    var phi_28132_: vec2<f32>;
    var phi_28133_: vec2<f32>;
    var phi_28134_: vec4<f32>;
    var phi_28135_: vec4<f32>;
    var phi_28136_: vec4<f32>;
    var phi_28307_: vec4<f32>;
    var phi_28285_: vec2<f32>;
    var phi_28258_: vec4<f32>;
    var phi_28238_: vec2<f32>;
    var phi_28213_: vec4<f32>;
    var phi_28194_: vec2<f32>;
    var phi_28175_: vec3<f32>;
    var phi_28155_: vec3<f32>;
    var phi_28137_: vec4<f32>;
    var phi_28140_: vec3<f32>;
    var phi_28138_: f32;
    var local_28: vec3<f32>;
    var phi_29309_: vec2<f32>;
    var phi_29224_: f32;
    var phi_28335_: vec3<f32>;
    var phi_28143_: vec3<f32>;
    var phi_28170_: vec3<f32>;
    var phi_29096_: vec4<f32>;
    var phi_28152_: vec3<f32>;
    var phi_28144_: vec3<f32>;
    var phi_28225_: vec2<f32>;
    var phi_28226_: vec3<f32>;
    var phi_28276_: vec3<f32>;
    var phi_28269_: vec2<f32>;
    var phi_28270_: vec3<f32>;
    var phi_28325_: vec3<f32>;
    var phi_28318_: vec2<f32>;
    var phi_28319_: vec3<f32>;
    var phi_28326_: vec3<f32>;
    var phi_28146_: vec2<f32>;
    var phi_28147_: vec3<f32>;
    var phi_28329_: vec3<f32>;
    var phi_28328_: vec3<f32>;
    var phi_28327_: vec3<f32>;
    var phi_8971_: bool;
    var phi_8978_: bool;
    var phi_8985_: bool;
    var phi_28348_: i32;
    var phi_28349_: f32;
    var phi_28356_: vec2<f32>;
    var phi_28355_: i32;
    var local_29: vec2<f32>;
    var phi_28357_: vec2<f32>;
    var phi_28365_: vec3<f32>;
    var phi_28366_: vec3<f32>;
    var phi_28381_: vec3<f32>;
    var phi_28378_: vec3<f32>;
    var phi_29606_: f32;
    var phi_29509_: f32;
    var phi_29408_: f32;
    var phi_28380_: vec3<f32>;
    var phi_28377_: vec3<f32>;
    var phi_28382_: f32;
    var phi_6003_: bool;
    var phi_28494_: vec3<f32>;
    var phi_28385_: i32;
    var phi_10024_: bool;
    var local_30: i32;
    var local_31: i32;
    var phi_28387_: f32;
    var local_32: i32;
    var local_33: i32;
    var phi_10214_: bool;
    var phi_10221_: bool;
    var phi_10228_: bool;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: f32;
    var phi_28404_: vec2<f32>;
    var phi_28402_: f32;
    var phi_28401_: f32;
    var phi_28400_: i32;
    var local_38: f32;
    var local_39: f32;
    var phi_28392_: f32;
    var phi_28389_: i32;
    var phi_28398_: f32;
    var phi_28395_: i32;
    var local_40: f32;
    var phi_28399_: f32;
    var phi_28403_: f32;
    var phi_28405_: f32;
    var local_41: i32;
    var local_42: i32;
    var local_43: i32;
    var local_44: bool;
    var phi_28416_: f32;
    var phi_10700_: bool;
    var phi_10707_: bool;
    var phi_10714_: bool;
    var local_45: f32;
    var phi_28434_: vec2<f32>;
    var phi_28432_: f32;
    var phi_28431_: f32;
    var phi_28430_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_28422_: f32;
    var phi_28419_: i32;
    var phi_28428_: f32;
    var phi_28425_: i32;
    var local_48: f32;
    var phi_28429_: f32;
    var phi_28433_: f32;
    var phi_28435_: f32;
    var phi_28461_: f32;
    var phi_28458_: vec3<f32>;
    var phi_28460_: f32;
    var phi_28457_: vec3<f32>;
    var phi_28463_: vec3<f32>;
    var phi_28462_: f32;
    var local_49: f32;
    var local_50: f32;
    var phi_28523_: f32;
    var phi_28522_: f32;
    var phi_28521_: f32;
    var phi_28520_: i32;
    var phi_28530_: f32;
    var phi_28538_: f32;
    var phi_28534_: f32;
    var phi_28529_: f32;
    var phi_28525_: i32;
    var phi_31360_: f32;
    var phi_11203_: bool;
    var phi_11211_: bool;
    var local_51: f32;
    var phi_31364_: f32;
    var phi_31372_: f32;
    var phi_31371_: f32;
    var phi_31369_: f32;
    var phi_31361_: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var phi_28524_: f32;
    var phi_28543_: f32;
    var phi_29741_: f32;
    var phi_29740_: f32;
    var phi_29385_: vec3<f32>;
    var phi_28913_: vec4<f32>;
    var phi_29039_: vec4<f32>;
    var phi_29040_: vec4<f32>;
    var phi_29041_: vec4<f32>;
    var phi_29042_: f32;
    var phi_29067_: vec4<f32>;
    var phi_29079_: vec4<f32>;
    var phi_29080_: vec4<f32>;
    var phi_29081_: vec4<f32>;
    var phi_29160_: f32;
    var phi_29844_: f32;
    var phi_30653_: vec3<f32>;
    var phi_30652_: i32;
    var local_56: vec3<f32>;
    var phi_30654_: vec3<f32>;
    var phi_30664_: vec3<f32>;
    var phi_30663_: i32;
    var phi_31353_: f32;
    var phi_31430_: vec3<f32>;
    var phi_31429_: vec3<f32>;
    var local_57: vec3<f32>;
    var phi_30813_: vec3<f32>;
    var phi_30783_: vec3<f32>;
    var phi_30676_: f32;
    var phi_30673_: vec3<f32>;
    var phi_30670_: f32;
    var phi_30669_: f32;
    var phi_30668_: i32;
    var phi_31459_: f32;
    var phi_31456_: vec3<f32>;
    var phi_31457_: f32;
    var phi_31454_: vec3<f32>;
    var phi_31445_: f32;
    var phi_31440_: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: f32;
    var local_63: f32;
    var local_64: vec3<f32>;
    var local_65: f32;
    var local_66: f32;
    var phi_30761_: f32;
    var phi_30742_: vec3<f32>;
    var phi_30733_: f32;
    var phi_30710_: bool;
    var phi_30793_: vec3<f32>;
    var phi_30794_: vec3<f32>;
    var phi_30826_: vec3<f32>;
    var phi_30827_: vec3<f32>;
    var phi_30823_: u32;
    var phi_15094_: bool;
    var phi_15101_: bool;
    var phi_15108_: bool;
    var phi_15115_: bool;
    var phi_31246_: vec2<f32>;
    var phi_31244_: f32;
    var phi_31243_: f32;
    var phi_31242_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_31234_: f32;
    var phi_31231_: i32;
    var phi_31240_: f32;
    var phi_31237_: i32;
    var local_69: f32;
    var phi_31241_: f32;
    var phi_31245_: f32;
    var phi_15187_: bool;
    var phi_31214_: i32;
    var phi_31213_: i32;
    var phi_31211_: f32;
    var phi_31230_: vec2<f32>;
    var phi_31228_: f32;
    var phi_31227_: f32;
    var phi_31226_: i32;
    var local_70: f32;
    var local_71: f32;
    var phi_31218_: f32;
    var phi_31215_: i32;
    var phi_31224_: f32;
    var phi_31221_: i32;
    var local_72: f32;
    var phi_31225_: f32;
    var phi_31229_: f32;
    var phi_31247_: f32;
    var phi_31310_: vec3<f32>;
    var phi_30825_: vec3<f32>;
    var phi_29190_: vec4<f32>;
    var phi_29204_: vec4<f32>;
    var phi_29205_: vec4<f32>;
    var phi_29206_: vec4<f32>;
    var phi_29395_: f32;
    var phi_29394_: f32;
    var phi_29695_: f32;
    var phi_29694_: f32;
    var phi_29693_: vec3<f32>;
    var phi_29724_: vec3<f32>;
    var phi_29723_: vec3<f32>;
    var phi_29728_: f32;
    var phi_29727_: f32;
    var phi_29858_: vec3<f32>;
    var phi_29761_: vec3<f32>;
    var phi_29760_: i32;
    var local_73: vec3<f32>;
    var phi_29764_: i32;
    var phi_29765_: i32;
    var phi_29771_: i32;
    var phi_29772_: i32;
    var phi_29815_: vec3<f32>;
    var phi_29803_: vec2<f32>;
    var phi_29779_: vec3<f32>;
    var phi_6596_: bool;
    var phi_29799_: f32;
    var phi_29798_: vec3<f32>;
    var phi_29797_: i32;
    var local_74: vec3<f32>;
    var local_75: f32;
    var phi_29800_: vec3<f32>;
    var phi_29824_: vec3<f32>;
    var phi_29865_: vec3<f32>;
    var phi_29864_: i32;
    var phi_30647_: f32;
    var phi_31374_: vec3<f32>;
    var phi_31373_: vec3<f32>;
    var phi_29866_: vec3<f32>;
    var phi_29889_: i32;
    var phi_29890_: i32;
    var phi_29896_: i32;
    var phi_29897_: i32;
    var phi_29903_: vec3<f32>;
    var phi_29985_: vec3<f32>;
    var phi_29919_: f32;
    var phi_29918_: i32;
    var phi_29920_: f32;
    var phi_29921_: vec3<f32>;
    var phi_29922_: vec3<f32>;
    var phi_29923_: i32;
    var phi_29924_: i32;
    var phi_29930_: vec2<u32>;
    var phi_29932_: vec2<u32>;
    var phi_29935_: vec2<u32>;
    var phi_29936_: vec2<u32>;
    var phi_29937_: i32;
    var phi_29938_: i32;
    var phi_29944_: vec2<u32>;
    var phi_29946_: vec2<u32>;
    var phi_29949_: vec2<u32>;
    var phi_29950_: vec2<u32>;
    var phi_31388_: vec3<f32>;
    var phi_31387_: f32;
    var local_76: f32;
    var local_77: vec3<f32>;
    var phi_6718_: bool;
    var phi_30060_: f32;
    var phi_30059_: vec3<f32>;
    var phi_30058_: i32;
    var local_78: vec3<f32>;
    var local_79: f32;
    var phi_30061_: vec3<f32>;
    var phi_30095_: vec3<f32>;
    var phi_30094_: vec3<f32>;
    var phi_30408_: vec3<f32>;
    var phi_30353_: vec3<f32>;
    var phi_30300_: vec3<f32>;
    var phi_30213_: vec3<f32>;
    var phi_30208_: vec3<f32>;
    var phi_30206_: vec2<f32>;
    var phi_30204_: f32;
    var phi_30201_: vec3<f32>;
    var phi_30199_: vec3<f32>;
    var phi_30198_: f32;
    var phi_30197_: f32;
    var phi_30196_: i32;
    var phi_30218_: vec3<f32>;
    var phi_31411_: vec3<f32>;
    var phi_31417_: f32;
    var phi_31414_: vec3<f32>;
    var phi_31423_: vec3<f32>;
    var phi_31421_: vec3<f32>;
    var phi_31419_: vec2<f32>;
    var phi_31422_: vec3<f32>;
    var phi_31420_: vec3<f32>;
    var phi_31418_: vec2<f32>;
    var phi_31415_: f32;
    var phi_31412_: vec3<f32>;
    var phi_31408_: vec3<f32>;
    var phi_31403_: f32;
    var phi_31398_: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: f32;
    var local_83: vec3<f32>;
    var local_84: vec3<f32>;
    var local_85: vec3<f32>;
    var phi_30288_: vec3<f32>;
    var local_86: f32;
    var local_87: f32;
    var local_88: f32;
    var local_89: vec3<f32>;
    var local_90: f32;
    var local_91: f32;
    var local_92: vec2<f32>;
    var local_93: vec3<f32>;
    var phi_30209_: vec3<f32>;
    var local_94: vec2<f32>;
    var local_95: vec3<f32>;
    var phi_30214_: vec3<f32>;
    var local_96: f32;
    var local_97: f32;
    var local_98: vec2<f32>;
    var phi_30289_: f32;
    var phi_30279_: vec3<f32>;
    var phi_30270_: vec3<f32>;
    var phi_30261_: f32;
    var phi_30253_: vec3<f32>;
    var phi_30246_: vec3<f32>;
    var phi_30239_: vec2<f32>;
    var phi_30238_: bool;
    var phi_30310_: vec3<f32>;
    var phi_30311_: vec3<f32>;
    var local_99: bool;
    var phi_30380_: vec3<f32>;
    var local_100: i32;
    var phi_30381_: vec3<f32>;
    var phi_30605_: vec3<f32>;
    var phi_30604_: vec3<f32>;
    var phi_30418_: u32;
    var phi_22091_: bool;
    var phi_22098_: bool;
    var phi_22105_: bool;
    var phi_22112_: bool;
    var phi_30454_: vec2<f32>;
    var phi_30452_: f32;
    var phi_30451_: f32;
    var phi_30450_: i32;
    var local_101: f32;
    var local_102: f32;
    var phi_30442_: f32;
    var phi_30439_: i32;
    var phi_30448_: f32;
    var phi_30445_: i32;
    var local_103: f32;
    var phi_30449_: f32;
    var phi_30453_: f32;
    var phi_22184_: bool;
    var phi_30422_: i32;
    var phi_30421_: i32;
    var phi_30419_: f32;
    var phi_30438_: vec2<f32>;
    var phi_30436_: f32;
    var phi_30435_: f32;
    var phi_30434_: i32;
    var local_104: f32;
    var local_105: f32;
    var phi_30426_: f32;
    var phi_30423_: i32;
    var phi_30432_: f32;
    var phi_30429_: i32;
    var local_106: f32;
    var phi_30433_: f32;
    var phi_30437_: f32;
    var phi_30455_: f32;
    var phi_30602_: vec3<f32>;
    var phi_30828_: vec3<f32>;
    var phi_30829_: vec3<f32>;
    var phi_30824_: vec3<f32>;
    var phi_30927_: f32;
    var phi_30930_: f32;
    var phi_30953_: vec3<f32>;
    var phi_30952_: i32;
    var local_107: vec3<f32>;
    var phi_30954_: vec3<f32>;
    var phi_30958_: vec3<f32>;
    var phi_30957_: i32;
    var phi_31206_: f32;
    var phi_31470_: vec3<f32>;
    var phi_31469_: vec3<f32>;
    var phi_30959_: vec3<f32>;
    var phi_30994_: vec3<f32>;
    var phi_30995_: vec3<f32>;
    var phi_31205_: vec2<f32>;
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

    let _e352 = global_15.member_2;
    let _e354 = global_28;
    let _e358 = global_15.member_2[2u];
    let _e361 = global_15.member_3;
    let _e366 = global_15.member_3[2u];
    let _e368 = vec2<f32>((dot(_e352.xy, _e354) + _e358), (dot(_e361.xy, _e354) + _e366));
    let _e371 = global_15.member_7[0u];
    let _e372 = (_e371 > 0f);
    if _e372 {
        let _e375 = global_15.member_7[1u];
        let _e376 = global_18;
        let _e377 = global_19;
        let _e378 = global_20;
        let _e381 = global_8;
        let _e384 = normalize((transpose(mat3x3<f32>(_e376, _e377, _e378)) * normalize(_e381)));
        let _e387 = max((abs(_e384) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e388 = (_e387 * _e387);
        let _e396 = (_e388 / vec3(max(((_e388.x + _e388.y) + _e388.z), 0.00000001f)));
        let _e397 = global_17;
        let _e398 = (_e397 * _e371);
        let _e399 = dpdx(_e397);
        let _e400 = (_e399 * _e371);
        let _e401 = dpdy(_e397);
        let _e402 = (_e401 * _e371);
        let _e404 = global_15.member_7;
        let _e405 = _e404.zw;
        let _e408 = ((_e375 > 0.5f) && (_e375 < 1.5f));
        if _e408 {
            phi_28125_ = _e398.yz;
        } else {
            phi_28125_ = vec2<f32>(_e398.z, -(_e398.y));
        }
        let _e415 = phi_28125_;
        let _e416 = (_e415 + _e405);
        let _e417 = (_e375 > 1.5f);
        if _e417 {
            phi_28126_ = _e398.zx;
        } else {
            phi_28126_ = _e398.xz;
        }
        let _e421 = phi_28126_;
        let _e422 = (_e421 + _e405);
        if _e408 {
            phi_28127_ = _e398.yx;
        } else {
            phi_28127_ = vec2<f32>(_e398.x, -(_e398.y));
        }
        let _e429 = phi_28127_;
        let _e430 = (_e429 + _e405);
        if _e408 {
            phi_28128_ = _e400.yz;
        } else {
            phi_28128_ = vec2<f32>(_e400.z, -(_e400.y));
        }
        let _e437 = phi_28128_;
        if _e408 {
            phi_28129_ = _e402.yz;
        } else {
            phi_28129_ = vec2<f32>(_e402.z, -(_e402.y));
        }
        let _e444 = phi_28129_;
        let _e449 = vec4<f32>(_e437.x, _e437.y, _e444.x, _e444.y);
        if _e417 {
            phi_28130_ = _e400.zx;
        } else {
            phi_28130_ = _e400.xz;
        }
        let _e453 = phi_28130_;
        if _e417 {
            phi_28131_ = _e402.zx;
        } else {
            phi_28131_ = _e402.xz;
        }
        let _e457 = phi_28131_;
        let _e462 = vec4<f32>(_e453.x, _e453.y, _e457.x, _e457.y);
        if _e408 {
            phi_28132_ = _e400.yx;
        } else {
            phi_28132_ = vec2<f32>(_e400.x, -(_e400.y));
        }
        let _e469 = phi_28132_;
        if _e408 {
            phi_28133_ = _e402.yx;
        } else {
            phi_28133_ = vec2<f32>(_e402.x, -(_e402.y));
        }
        let _e476 = phi_28133_;
        let _e481 = vec4<f32>(_e469.x, _e469.y, _e476.x, _e476.y);
        phi_28134_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e396.x > 0f) {
            let _e486 = textureSampleGrad(global_29, global_12, _e416, _e449.xy, _e449.zw);
            phi_28134_ = (_e486 * _e396.x);
        }
        let _e489 = phi_28134_;
        phi_28135_ = _e489;
        if (_e396.y > 0f) {
            let _e494 = textureSampleGrad(global_29, global_12, _e422, _e462.xy, _e462.zw);
            phi_28135_ = (_e489 + (_e494 * _e396.y));
        }
        let _e498 = phi_28135_;
        phi_28136_ = _e498;
        if (_e396.z > 0f) {
            let _e503 = textureSampleGrad(global_29, global_12, _e430, _e481.xy, _e481.zw);
            phi_28136_ = (_e498 + (_e503 * _e396.z));
        }
        let _e507 = phi_28136_;
        phi_28307_ = _e481;
        phi_28285_ = _e430;
        phi_28258_ = _e462;
        phi_28238_ = _e422;
        phi_28213_ = _e449;
        phi_28194_ = _e416;
        phi_28175_ = _e396;
        phi_28155_ = _e384;
        phi_28137_ = _e507;
    } else {
        let _e508 = textureSample(global_29, global_12, _e368);
        phi_28307_ = vec4<f32>();
        phi_28285_ = vec2<f32>();
        phi_28258_ = vec4<f32>();
        phi_28238_ = vec2<f32>();
        phi_28213_ = vec4<f32>();
        phi_28194_ = vec2<f32>();
        phi_28175_ = vec3<f32>();
        phi_28155_ = vec3<f32>();
        phi_28137_ = _e508;
    }
    let _e510 = phi_28307_;
    let _e512 = phi_28285_;
    let _e514 = phi_28258_;
    let _e516 = phi_28238_;
    let _e518 = phi_28213_;
    let _e520 = phi_28194_;
    let _e522 = phi_28175_;
    let _e524 = phi_28155_;
    let _e526 = phi_28137_;
    let _e527 = global_30;
    let _e528 = _e527.xyz;
    let _e530 = global_15.member;
    let _e533 = _e526.xyz;
    let _e537 = global_15.member[3u];
    let _e542 = global_15.member_6[0u];
    if ((_e537 * _e526.w) < _e542) {
        discard;
    }
    let _e545 = global_30[3u];
    let _e546 = global_31;
    let _e548 = (((_e528 * _e530.xyz) * _e533) * _e546.xyz);
    let _e550 = global_31[3u];
    let _e554 = global_15.member_1[0u];
    phi_28140_ = _e548;
    if (_e554 > 0.5f) {
        let _e556 = global_10;
        let _e559 = floor((_e556.xz * vec2<f32>(0.5f, 0.5f)));
        let _e563 = abs((_e559.x + _e559.y));
        phi_28140_ = (_e548 * select(0.75f, 1f, ((_e563 - (floor((_e563 / 2f)) * 2f)) < 0.5f)));
    }
    let _e572 = phi_28140_;
    let _e575 = global_15.member_3[3u];
    phi_29309_ = vec2<f32>(0f, 0f);
    phi_29224_ = 0f;
    phi_28335_ = _e572;
    if (_e575 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e580 = global_15.member_2[3u];
                let _e582 = vec4<f32>(_e580, _e575, 0f, 0f).xyy;
                let _e584 = floor((_e582 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e586 = (_e582 - (_e584 * 65536f));
                let _e588 = floor((_e586 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e590 = (_e586 - (_e588 * 256f));
                let _e602 = (_e584.y - 128f);
                let _e609 = (floor((_e602 * 0.03125f)) * 0.33333334f);
                let _e613 = global_8;
                let _e614 = normalize(_e613);
                let _e615 = global_16;
                let _e616 = _e615.xyz;
                let _e617 = dot(_e614, _e616);
                let _e623 = ((_e617 / max(length((_e616 - (_e614 * _e617))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e590.x, _e588.x, _e584.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_108 = (vec2<f32>(_e590.y, _e588.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e623) < -2f) {
                    phi_28138_ = 0f;
                    break;
                }
                let _e626 = global_17;
                let _e627 = (_e626 * (4f * exp2(((_e602 - (floor((_e602 / 32f)) * 32f)) * 0.33333334f))));
                let _e628 = floor(_e627);
                let _e629 = (_e627 - _e628);
                let _e633 = ((_e629 * _e629) * (vec3<f32>(3f, 3f, 3f) - (_e629 * 2f)));
                let _e635 = bitcast<vec3<u32>>(vec3<i32>(_e628));
                let _e644 = ((((_e635.x * 1597334677u) ^ (_e635.y * 3812015801u)) ^ (_e635.z * 2798796415u)) * 1597334677u);
                let _e653 = bitcast<vec3<u32>>(vec3<i32>((_e628 + vec3<f32>(1f, 0f, 0f))));
                let _e662 = ((((_e653.x * 1597334677u) ^ (_e653.y * 3812015801u)) ^ (_e653.z * 2798796415u)) * 1597334677u);
                let _e673 = bitcast<vec3<u32>>(vec3<i32>((_e628 + vec3<f32>(0f, 1f, 0f))));
                let _e682 = ((((_e673.x * 1597334677u) ^ (_e673.y * 3812015801u)) ^ (_e673.z * 2798796415u)) * 1597334677u);
                let _e691 = bitcast<vec3<u32>>(vec3<i32>((_e628 + vec3<f32>(1f, 1f, 0f))));
                let _e700 = ((((_e691.x * 1597334677u) ^ (_e691.y * 3812015801u)) ^ (_e691.z * 2798796415u)) * 1597334677u);
                let _e712 = bitcast<vec3<u32>>(vec3<i32>((_e628 + vec3<f32>(0f, 0f, 1f))));
                let _e721 = ((((_e712.x * 1597334677u) ^ (_e712.y * 3812015801u)) ^ (_e712.z * 2798796415u)) * 1597334677u);
                let _e730 = bitcast<vec3<u32>>(vec3<i32>((_e628 + vec3<f32>(1f, 0f, 1f))));
                let _e739 = ((((_e730.x * 1597334677u) ^ (_e730.y * 3812015801u)) ^ (_e730.z * 2798796415u)) * 1597334677u);
                let _e749 = bitcast<vec3<u32>>(vec3<i32>((_e628 + vec3<f32>(0f, 1f, 1f))));
                let _e758 = ((((_e749.x * 1597334677u) ^ (_e749.y * 3812015801u)) ^ (_e749.z * 2798796415u)) * 1597334677u);
                let _e767 = bitcast<vec3<u32>>(vec3<i32>((_e628 + vec3<f32>(1f, 1f, 1f))));
                let _e776 = ((((_e767.x * 1597334677u) ^ (_e767.y * 3812015801u)) ^ (_e767.z * 2798796415u)) * 1597334677u);
                let _e789 = ((_e627 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e790 = floor(_e789);
                let _e791 = (_e789 - _e790);
                let _e795 = ((_e791 * _e791) * (vec3<f32>(3f, 3f, 3f) - (_e791 * 2f)));
                let _e797 = bitcast<vec3<u32>>(vec3<i32>(_e790));
                let _e806 = ((((_e797.x * 1597334677u) ^ (_e797.y * 3812015801u)) ^ (_e797.z * 2798796415u)) * 1597334677u);
                let _e815 = bitcast<vec3<u32>>(vec3<i32>((_e790 + vec3<f32>(1f, 0f, 0f))));
                let _e824 = ((((_e815.x * 1597334677u) ^ (_e815.y * 3812015801u)) ^ (_e815.z * 2798796415u)) * 1597334677u);
                let _e835 = bitcast<vec3<u32>>(vec3<i32>((_e790 + vec3<f32>(0f, 1f, 0f))));
                let _e844 = ((((_e835.x * 1597334677u) ^ (_e835.y * 3812015801u)) ^ (_e835.z * 2798796415u)) * 1597334677u);
                let _e853 = bitcast<vec3<u32>>(vec3<i32>((_e790 + vec3<f32>(1f, 1f, 0f))));
                let _e862 = ((((_e853.x * 1597334677u) ^ (_e853.y * 3812015801u)) ^ (_e853.z * 2798796415u)) * 1597334677u);
                let _e874 = bitcast<vec3<u32>>(vec3<i32>((_e790 + vec3<f32>(0f, 0f, 1f))));
                let _e883 = ((((_e874.x * 1597334677u) ^ (_e874.y * 3812015801u)) ^ (_e874.z * 2798796415u)) * 1597334677u);
                let _e892 = bitcast<vec3<u32>>(vec3<i32>((_e790 + vec3<f32>(1f, 0f, 1f))));
                let _e901 = ((((_e892.x * 1597334677u) ^ (_e892.y * 3812015801u)) ^ (_e892.z * 2798796415u)) * 1597334677u);
                let _e911 = bitcast<vec3<u32>>(vec3<i32>((_e790 + vec3<f32>(0f, 1f, 1f))));
                let _e920 = ((((_e911.x * 1597334677u) ^ (_e911.y * 3812015801u)) ^ (_e911.z * 2798796415u)) * 1597334677u);
                let _e929 = bitcast<vec3<u32>>(vec3<i32>((_e790 + vec3<f32>(1f, 1f, 1f))));
                let _e938 = ((((_e929.x * 1597334677u) ^ (_e929.y * 3812015801u)) ^ (_e929.z * 2798796415u)) * 1597334677u);
                let _e951 = mix(0.45f, 0.05f, _e609);
                phi_28138_ = smoothstep(-(_e951), _e951, ((_e623 + -24.45f) + ((((mix(mix(mix((f32(((_e644 ^ (_e644 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e662 ^ (_e662 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e633.x), mix((f32(((_e682 ^ (_e682 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e700 ^ (_e700 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e633.x), _e633.y), mix(mix((f32(((_e721 ^ (_e721 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e739 ^ (_e739 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e633.x), mix((f32(((_e758 ^ (_e758 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e776 ^ (_e776 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e633.x), _e633.y), _e633.z) * 0.65f) + (mix(mix(mix((f32(((_e806 ^ (_e806 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e824 ^ (_e824 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e795.x), mix((f32(((_e844 ^ (_e844 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e862 ^ (_e862 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e795.x), _e795.y), mix(mix((f32(((_e883 ^ (_e883 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e901 ^ (_e901 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e795.x), mix((f32(((_e920 ^ (_e920 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e938 ^ (_e938 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e795.x), _e795.y), _e795.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e609))));
                break;
            }
        }
        let _e960 = phi_28138_;
        let _e962 = local_28;
        let _e10346 = local_108;
        phi_29309_ = _e10346;
        phi_29224_ = _e960;
        phi_28335_ = mix(_e572, ((_e528 * _e962) * mix(vec3<f32>(1f, 1f, 1f), (_e533 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e960));
    }
    let _e970 = phi_29309_;
    let _e972 = phi_29224_;
    let _e974 = phi_28335_;
    let _e975 = global_8;
    let _e976 = normalize(_e975);
    let _e979 = global_15.member_6[3u];
    let _e980 = (_e979 < -0.5f);
    phi_29096_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_28152_ = _e524;
    phi_28144_ = _e976;
    if _e980 {
        let _e981 = textureSample(global_27, global_12, _e354);
        let _e982 = global_16;
        let _e983 = _e982.xyz;
        let _e986 = (_e983 - (_e976 * dot(_e976, _e983)));
        phi_28143_ = _e976;
        if (dot(_e986, _e986) > 0.000000000001f) {
            let _e989 = normalize(_e986);
            let _e992 = global_16[3u];
            phi_28143_ = normalize((((_e989 * ((_e981.x * 2f) - 1f)) + ((cross(_e976, _e989) * select(1f, -1f, (_e992 < 0f))) * ((_e981.y * 2f) - 1f))) + (_e976 * ((_e981.z * 2f) - 1f))));
        }
        let _e1012 = phi_28143_;
        phi_28170_ = _e524;
        if _e372 {
            let _e1013 = global_18;
            let _e1014 = global_19;
            let _e1015 = global_20;
            phi_28170_ = normalize((transpose(mat3x3<f32>(_e1013, _e1014, _e1015)) * _e1012));
        }
        let _e1021 = phi_28170_;
        phi_29096_ = _e981;
        phi_28152_ = _e1021;
        phi_28144_ = _e1012;
    }
    let _e1023 = phi_29096_;
    let _e1025 = phi_28152_;
    let _e1027 = phi_28144_;
    let _e1030 = global_15.member_6[1u];
    let _e1031 = (_e1030 > 0.5f);
    if (_e1031 && _e372) {
        let _e1035 = global_15.member_7[1u];
        let _e1038 = ((_e1035 > 0.5f) && (_e1035 < 1.5f));
        let _e1040 = sign((_e1025 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_28276_ = vec3<f32>(0f, 0f, 0f);
        if (_e522.x > 0f) {
            let _e1043 = vec3(_e1038);
            let _e1044 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1043);
            let _e1045 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1043);
            let _e1047 = vec3<f32>(_e1040.x, 0f, 0f);
            let _e1050 = textureSampleGrad(global_21, global_12, _e520, _e518.xy, _e518.zw);
            let _e1053 = global_15.member_6[2u];
            if (_e1053 > 0.5f) {
                if (_e1053 > 1.5f) {
                    phi_28225_ = _e1050.xw;
                } else {
                    phi_28225_ = _e1050.xy;
                }
                let _e1059 = phi_28225_;
                let _e1061 = ((_e1059 * 2f) - vec2<f32>(1f, 1f));
                phi_28226_ = vec3<f32>(_e1061.x, _e1061.y, sqrt(clamp((1f - dot(_e1061, _e1061)), 0f, 1f)));
            } else {
                phi_28226_ = ((_e1050.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1073 = phi_28226_;
            let _e1076 = global_15.member_4[2u];
            let _e1078 = (_e1073.xy * _e1076);
            let _e1083 = vec3<f32>(_e1078.x, _e1073.y, _e1073.z);
            let _e1093 = (vec3<f32>(dot(_e1025, _e1044), dot(_e1025, _e1045), dot(_e1025, _e1047)) + vec3<f32>(0f, 0f, 1f));
            let _e1094 = (vec3<f32>(_e1083.x, _e1078.y, _e1083.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1100 = (((_e1093 * dot(_e1093, _e1094)) / vec3(_e1093.z)) - _e1094);
            phi_28276_ = ((((_e1044 * _e1100.x) + (_e1045 * _e1100.y)) + (_e1047 * _e1100.z)) * _e522.x);
        }
        let _e1111 = phi_28276_;
        phi_28325_ = _e1111;
        if (_e522.y > 0f) {
            let _e1115 = vec3((_e1035 > 1.5f));
            let _e1116 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1115);
            let _e1117 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1115);
            let _e1119 = vec3<f32>(0f, _e1040.y, 0f);
            let _e1122 = textureSampleGrad(global_21, global_12, _e516, _e514.xy, _e514.zw);
            let _e1125 = global_15.member_6[2u];
            if (_e1125 > 0.5f) {
                if (_e1125 > 1.5f) {
                    phi_28269_ = _e1122.xw;
                } else {
                    phi_28269_ = _e1122.xy;
                }
                let _e1131 = phi_28269_;
                let _e1133 = ((_e1131 * 2f) - vec2<f32>(1f, 1f));
                phi_28270_ = vec3<f32>(_e1133.x, _e1133.y, sqrt(clamp((1f - dot(_e1133, _e1133)), 0f, 1f)));
            } else {
                phi_28270_ = ((_e1122.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1145 = phi_28270_;
            let _e1148 = global_15.member_4[2u];
            let _e1150 = (_e1145.xy * _e1148);
            let _e1155 = vec3<f32>(_e1150.x, _e1145.y, _e1145.z);
            let _e1165 = (vec3<f32>(dot(_e1025, _e1116), dot(_e1025, _e1117), dot(_e1025, _e1119)) + vec3<f32>(0f, 0f, 1f));
            let _e1166 = (vec3<f32>(_e1155.x, _e1150.y, _e1155.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1172 = (((_e1165 * dot(_e1165, _e1166)) / vec3(_e1165.z)) - _e1166);
            phi_28325_ = (_e1111 + ((((_e1116 * _e1172.x) + (_e1117 * _e1172.y)) + (_e1119 * _e1172.z)) * _e522.y));
        }
        let _e1184 = phi_28325_;
        phi_28326_ = _e1184;
        if (_e522.z > 0f) {
            let _e1187 = vec3(_e1038);
            let _e1188 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1187);
            let _e1189 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1187);
            let _e1191 = vec3<f32>(0f, 0f, _e1040.z);
            let _e1194 = textureSampleGrad(global_21, global_12, _e512, _e510.xy, _e510.zw);
            let _e1197 = global_15.member_6[2u];
            if (_e1197 > 0.5f) {
                if (_e1197 > 1.5f) {
                    phi_28318_ = _e1194.xw;
                } else {
                    phi_28318_ = _e1194.xy;
                }
                let _e1203 = phi_28318_;
                let _e1205 = ((_e1203 * 2f) - vec2<f32>(1f, 1f));
                phi_28319_ = vec3<f32>(_e1205.x, _e1205.y, sqrt(clamp((1f - dot(_e1205, _e1205)), 0f, 1f)));
            } else {
                phi_28319_ = ((_e1194.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1217 = phi_28319_;
            let _e1220 = global_15.member_4[2u];
            let _e1222 = (_e1217.xy * _e1220);
            let _e1227 = vec3<f32>(_e1222.x, _e1217.y, _e1217.z);
            let _e1237 = (vec3<f32>(dot(_e1025, _e1188), dot(_e1025, _e1189), dot(_e1025, _e1191)) + vec3<f32>(0f, 0f, 1f));
            let _e1238 = (vec3<f32>(_e1227.x, _e1222.y, _e1227.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1244 = (((_e1237 * dot(_e1237, _e1238)) / vec3(_e1237.z)) - _e1238);
            phi_28326_ = (_e1184 + ((((_e1188 * _e1244.x) + (_e1189 * _e1244.y)) + (_e1191 * _e1244.z)) * _e522.z));
        }
        let _e1256 = phi_28326_;
        let _e1257 = global_18;
        let _e1258 = global_19;
        let _e1259 = global_20;
        let _e1262 = cross(_e1257, _e1258);
        phi_28327_ = normalize(((mat3x3<f32>(cross(_e1258, _e1259), cross(_e1259, _e1257), _e1262) * _e1256) * select(1f, -1f, (dot(_e1262, _e1259) < 0f))));
    } else {
        phi_28328_ = _e1027;
        if _e1031 {
            let _e1270 = global_16;
            let _e1271 = _e1270.xyz;
            let _e1274 = (_e1271 - (_e1027 * dot(_e1027, _e1271)));
            phi_28329_ = _e1027;
            if (dot(_e1274, _e1274) > 0.000000000001f) {
                let _e1277 = normalize(_e1274);
                let _e1280 = global_16[3u];
                let _e1284 = textureSample(global_21, global_12, _e368);
                let _e1287 = global_15.member_6[2u];
                if (_e1287 > 0.5f) {
                    if (_e1287 > 1.5f) {
                        phi_28146_ = _e1284.xw;
                    } else {
                        phi_28146_ = _e1284.xy;
                    }
                    let _e1293 = phi_28146_;
                    let _e1295 = ((_e1293 * 2f) - vec2<f32>(1f, 1f));
                    phi_28147_ = vec3<f32>(_e1295.x, _e1295.y, sqrt(clamp((1f - dot(_e1295, _e1295)), 0f, 1f)));
                } else {
                    phi_28147_ = ((_e1284.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1307 = phi_28147_;
                let _e1310 = global_15.member_4[2u];
                let _e1312 = (_e1307.xy * _e1310);
                phi_28329_ = normalize((((_e1277 * _e1312.x) + ((cross(_e1027, _e1277) * select(1f, -1f, (_e1280 < 0f))) * _e1312.y)) + (_e1027 * _e1307.z)));
            }
            let _e1323 = phi_28329_;
            phi_28328_ = _e1323;
        }
        let _e1325 = phi_28328_;
        phi_28327_ = _e1325;
    }
    let _e1327 = phi_28327_;
    switch bitcast<i32>(0u) {
        default: {
            let _e1331 = global.member_38[0u];
            let _e1334 = global.member_38[1u];
            let _e1337 = global.member_38[2u];
            if (((_e1331 + _e1334) + _e1337) <= 0f) {
                phi_29606_ = 0f;
                phi_29509_ = 0f;
                phi_29408_ = 0f;
                phi_28380_ = _e974;
                phi_28377_ = _e1327;
                break;
            }
            let _e1341 = global_9;
            let _e1343 = (_e976 * select(-1f, 1f, _e1341));
            let _e1344 = global_10;
            switch bitcast<i32>(0u) {
                default: {
                    let _e1348 = global.member_39[0u];
                    if (_e1348 < 0.5f) {
                        phi_28349_ = 1f;
                        break;
                    }
                    let _e1351 = global.member_37;
                    let _e1353 = (_e1344 + (_e1343 * 0.04f));
                    let _e1358 = (_e1351 * vec4<f32>(_e1353.x, _e1353.y, _e1353.z, 1f));
                    let _e1360 = (_e1358.x <= 0f);
                    phi_8971_ = _e1360;
                    if !(_e1360) {
                        phi_8971_ = (_e1358.y <= 0f);
                    }
                    let _e1365 = phi_8971_;
                    phi_8978_ = _e1365;
                    if !(_e1365) {
                        phi_8978_ = (_e1358.x >= 1f);
                    }
                    let _e1369 = phi_8978_;
                    phi_8985_ = _e1369;
                    if !(_e1369) {
                        phi_8985_ = (_e1358.y >= 1f);
                    }
                    let _e1374 = phi_8985_;
                    if _e1374 {
                        phi_28349_ = 1f;
                        break;
                    }
                    let _e1377 = ((_e1358.xy * _e1348) - vec2<f32>(0.5f, 0.5f));
                    let _e1378 = floor(_e1377);
                    let _e1379 = (_e1377 - _e1378);
                    let _e1380 = i32(_e1348);
                    phi_28348_ = 0i;
                    loop {
                        let _e1382 = phi_28348_;
                        if (_e1382 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1392 = clamp((vec2<i32>(_e1378) + vec2<i32>((_e1382 & 1i), (_e1382 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1380 - 1i)));
                            let _e1399 = global_7.member[((_e1392.y * _e1380) + _e1392.x)];
                            let _e1403 = global.member_39[3u];
                            local_27[_e1382] = select(0f, 1f, (_e1358.z <= (_e1399 + _e1403)));
                            phi_28348_ = (_e1382 + 1i);
                        }
                    }
                    let _e1410 = local_27[0i];
                    let _e1412 = local_27[1i];
                    let _e1416 = local_27[2i];
                    let _e1418 = local_27[3i];
                    phi_28349_ = mix(mix(_e1410, _e1412, _e1379.x), mix(_e1416, _e1418, _e1379.x), _e1379.y);
                    break;
                }
            }
            let _e1423 = phi_28349_;
            if (_e1423 <= 0f) {
                phi_29606_ = 0f;
                phi_29509_ = 0f;
                phi_29408_ = 0f;
                phi_28380_ = _e974;
                phi_28377_ = _e1327;
                break;
            }
            let _e1426 = _e1344.xz;
            let _e1427 = (_e1426 * 1.3f);
            let _e1428 = floor(_e1427);
            let _e1429 = (_e1427 - _e1428);
            let _e1433 = ((_e1429 * _e1429) * (vec2<f32>(3f, 3f) - (_e1429 * 2f)));
            let _e1437 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1428)) + vec2<i32>(32768i, 32768i)));
            let _e1443 = (((_e1437.x * 1597334677u) ^ (_e1437.y * 3812015801u)) * 1597334677u);
            let _e1454 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1428 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1460 = (((_e1454.x * 1597334677u) ^ (_e1454.y * 3812015801u)) * 1597334677u);
            let _e1473 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1428 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1479 = (((_e1473.x * 1597334677u) ^ (_e1473.y * 3812015801u)) * 1597334677u);
            let _e1490 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1428 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1496 = (((_e1490.x * 1597334677u) ^ (_e1490.y * 3812015801u)) * 1597334677u);
            let _e1507 = (_e1426 * 6.1f);
            let _e1508 = floor(_e1507);
            let _e1509 = (_e1507 - _e1508);
            let _e1513 = ((_e1509 * _e1509) * (vec2<f32>(3f, 3f) - (_e1509 * 2f)));
            let _e1517 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1508)) + vec2<i32>(32768i, 32768i)));
            let _e1523 = (((_e1517.x * 1597334677u) ^ (_e1517.y * 3812015801u)) * 1597334677u);
            let _e1534 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1508 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1540 = (((_e1534.x * 1597334677u) ^ (_e1534.y * 3812015801u)) * 1597334677u);
            let _e1553 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1508 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1559 = (((_e1553.x * 1597334677u) ^ (_e1553.y * 3812015801u)) * 1597334677u);
            let _e1570 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1508 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1576 = (((_e1570.x * 1597334677u) ^ (_e1570.y * 3812015801u)) * 1597334677u);
            let _e1590 = (((mix(mix((f32(((_e1443 ^ (_e1443 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1460 ^ (_e1460 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1433.x), mix((f32(((_e1479 ^ (_e1479 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1496 ^ (_e1496 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1433.x), _e1433.y) * 0.65f) + (mix(mix((f32(((_e1523 ^ (_e1523 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1540 ^ (_e1540 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1513.x), mix((f32(((_e1559 ^ (_e1559 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1576 ^ (_e1576 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1513.x), _e1513.y) * 0.35f)) - 0.5f);
            let _e1597 = ((_e1337 * _e1423) * smoothstep(0f, 0.18f, ((mix(_e1343.y, _e1327.y, 0.35f) + (_e1590 * 0.4f)) - mix(1.05f, 0.05f, _e1337))));
            let _e1602 = (1f - _e1597);
            let _e1604 = (_e1426 * 0.35f);
            let _e1605 = floor(_e1604);
            let _e1606 = (_e1604 - _e1605);
            let _e1610 = ((_e1606 * _e1606) * (vec2<f32>(3f, 3f) - (_e1606 * 2f)));
            let _e1614 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1605)) + vec2<i32>(32768i, 32768i)));
            let _e1620 = (((_e1614.x * 1597334677u) ^ (_e1614.y * 3812015801u)) * 1597334677u);
            let _e1631 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1605 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1637 = (((_e1631.x * 1597334677u) ^ (_e1631.y * 3812015801u)) * 1597334677u);
            let _e1650 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1605 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1656 = (((_e1650.x * 1597334677u) ^ (_e1650.y * 3812015801u)) * 1597334677u);
            let _e1667 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1605 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1673 = (((_e1667.x * 1597334677u) ^ (_e1667.y * 3812015801u)) * 1597334677u);
            let _e1684 = (_e1426 * 1.4f);
            let _e1685 = floor(_e1684);
            let _e1686 = (_e1684 - _e1685);
            let _e1690 = ((_e1686 * _e1686) * (vec2<f32>(3f, 3f) - (_e1686 * 2f)));
            let _e1694 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1685)) + vec2<i32>(32768i, 32768i)));
            let _e1700 = (((_e1694.x * 1597334677u) ^ (_e1694.y * 3812015801u)) * 1597334677u);
            let _e1711 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1685 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1717 = (((_e1711.x * 1597334677u) ^ (_e1711.y * 3812015801u)) * 1597334677u);
            let _e1730 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1685 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1736 = (((_e1730.x * 1597334677u) ^ (_e1730.y * 3812015801u)) * 1597334677u);
            let _e1747 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1685 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1753 = (((_e1747.x * 1597334677u) ^ (_e1747.y * 3812015801u)) * 1597334677u);
            let _e1772 = (((clamp((((_e1334 * 0.85f) - ((mix(mix((f32(((_e1620 ^ (_e1620 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1637 ^ (_e1637 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1610.x), mix((f32(((_e1656 ^ (_e1656 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1673 ^ (_e1673 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1610.x), _e1610.y) * 0.7f) + (mix(mix((f32(((_e1700 ^ (_e1700 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1717 ^ (_e1717 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1690.x), mix((f32(((_e1736 ^ (_e1736 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1753 ^ (_e1753 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1690.x), _e1690.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e1343.y)) * _e1423) * _e1602);
            phi_28365_ = _e1327;
            if (_e1772 > 0f) {
                let _e1777 = global.member_39[1u];
                if (_e1777 > 0f) {
                    let _e1781 = global.member_38[3u];
                    phi_28356_ = vec2<f32>(0f, 0f);
                    phi_28355_ = 0i;
                    loop {
                        let _e1783 = phi_28356_;
                        let _e1785 = phi_28355_;
                        local_29 = _e1783;
                        if (_e1785 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1787 = f32(_e1785);
                            let _e1790 = ((_e1426 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e1787));
                            let _e1791 = floor(_e1790);
                            let _e1799 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1791 + vec2<f32>(3.1f, 3.1f)) + vec2((_e1787 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1805 = (((_e1799.x * 1597334677u) ^ (_e1799.y * 3812015801u)) * 1597334677u);
                            let _e1819 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1791 + vec2<f32>(5.7f, 5.7f)) + vec2((_e1787 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1825 = (((_e1819.x * 1597334677u) ^ (_e1819.y * 3812015801u)) * 1597334677u);
                            let _e1836 = (fract(_e1790) - ((vec2<f32>((f32(((_e1805 ^ (_e1805 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1825 ^ (_e1825 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e1837 = length(_e1836);
                            let _e1840 = clamp((1f - (_e1837 * 2.6f)), 0f, 1f);
                            let _e1847 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1791 + vec2((_e1787 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1853 = (((_e1847.x * 1597334677u) ^ (_e1847.y * 3812015801u)) * 1597334677u);
                            let _e1864 = fract(((f32(((_e1853 ^ (_e1853 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e1781 * (1f + (0.13f * _e1787)))));
                            phi_28356_ = (_e1783 + (((_e1836 / vec2(max(_e1837, 0.0001f))) * ((clamp(((0.2f + (_e1777 * 0.8f)) - _e1864), 0f, 1f) * _e1840) * sin((clamp((((_e1864 - 1f) + _e1840) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_28355_ = (_e1785 + 1i);
                        }
                    }
                    let _e1885 = local_29;
                    phi_28357_ = (_e1885 * _e1777);
                } else {
                    phi_28357_ = vec2<f32>(0f, 0f);
                }
                let _e1888 = phi_28357_;
                phi_28365_ = normalize(mix(_e1327, normalize((_e1343 + vec3<f32>(_e1888.x, 0f, _e1888.y))), vec3(_e1772)));
            }
            let _e1898 = phi_28365_;
            phi_28381_ = _e974;
            phi_28378_ = _e1898;
            if (_e1597 > 0f) {
                let _e1900 = (_e1507 + vec2<f32>(7f, 7f));
                let _e1901 = floor(_e1900);
                let _e1902 = (_e1900 - _e1901);
                let _e1906 = ((_e1902 * _e1902) * (vec2<f32>(3f, 3f) - (_e1902 * 2f)));
                let _e1910 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1901)) + vec2<i32>(32768i, 32768i)));
                let _e1916 = (((_e1910.x * 1597334677u) ^ (_e1910.y * 3812015801u)) * 1597334677u);
                let _e1927 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1901 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1933 = (((_e1927.x * 1597334677u) ^ (_e1927.y * 3812015801u)) * 1597334677u);
                let _e1946 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1901 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1952 = (((_e1946.x * 1597334677u) ^ (_e1946.y * 3812015801u)) * 1597334677u);
                let _e1963 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1901 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1969 = (((_e1963.x * 1597334677u) ^ (_e1963.y * 3812015801u)) * 1597334677u);
                let _e1990 = global.member_39[2u];
                if (_e1990 > 0f) {
                    phi_28366_ = (vec3(_e1990) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_28366_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e1995 = phi_28366_;
                phi_28381_ = mix(_e974, _e1995, vec3(_e1597));
                phi_28378_ = normalize(mix(_e1898, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e1590, 0f, (mix(mix((f32(((_e1916 ^ (_e1916 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1933 ^ (_e1933 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1906.x), mix((f32(((_e1952 ^ (_e1952 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1969 ^ (_e1969 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1906.x), _e1906.y) - 0.5f)) * 0.25f))), vec3((_e1597 * 0.85f))));
            }
            let _e1999 = phi_28381_;
            let _e2001 = phi_28378_;
            phi_29606_ = _e1772;
            phi_29509_ = _e1597;
            phi_29408_ = max((((_e1331 * _e1423) * mix(0.55f, 1f, clamp(_e1343.y, 0f, 1f))) * _e1602), _e1772);
            phi_28380_ = _e1999;
            phi_28377_ = _e2001;
            break;
        }
    }
    let _e2003 = phi_29606_;
    let _e2005 = phi_29509_;
    let _e2007 = phi_29408_;
    let _e2009 = phi_28380_;
    let _e2011 = phi_28377_;
    let _e2014 = global_15.member_5[3u];
    let _e2015 = (_e2014 > 0.5f);
    if _e2015 {
        let _e2018 = global_15.member_1[2u];
        phi_28382_ = clamp(_e2018, 0f, 1f);
    } else {
        phi_28382_ = 0f;
    }
    let _e2021 = phi_28382_;
    phi_6003_ = _e2015;
    if _e2015 {
        let _e2022 = global_9;
        phi_6003_ = !(_e2022);
    }
    let _e2025 = phi_6003_;
    phi_28494_ = _e2011;
    if (_e2025 && (_e2021 <= 0f)) {
        phi_28494_ = -(_e2011);
    }
    let _e2030 = phi_28494_;
    let _e2032 = global.member_4;
    let _e2034 = normalize(_e2032.xyz);
    let _e2036 = global.member_6;
    let _e2037 = _e2036.xyz;
    let _e2038 = global_10;
    let _e2039 = (_e2037 - _e2038);
    let _e2040 = normalize(_e2039);
    let _e2042 = normalize((_e2034 + _e2040));
    let _e2043 = global_9;
    let _e2045 = (_e976 * select(-1f, 1f, _e2043));
    let _e2047 = global_32[0u];
    let _e2048 = (_e2047 > 0.5f);
    let _e2051 = global.member_5[3u];
    phi_29740_ = 1f;
    phi_29385_ = _e2009;
    if ((_e2051 > 0.5f) && _e2048) {
        switch bitcast<i32>(0u) {
            default: {
                let _e2057 = global.member_21[0u];
                let _e2058 = i32(_e2057);
                let _e2060 = global.member_20;
                let _e2065 = global.member_20[3u];
                let _e2066 = (dot(_e2060.xyz, _e2038) + _e2065);
                phi_28385_ = 0i;
                local_49 = _e2066;
                local_50 = _e2066;
                local_51 = _e2066;
                loop {
                    let _e2068 = phi_28385_;
                    local_30 = _e2068;
                    local_31 = _e2068;
                    local_32 = _e2068;
                    local_33 = _e2068;
                    local_34 = _e2068;
                    local_35 = _e2068;
                    local_36 = _e2068;
                    local_41 = _e2068;
                    local_42 = _e2068;
                    local_43 = _e2068;
                    let _e2070 = (_e2068 < (_e2058 - 1i));
                    phi_10024_ = _e2070;
                    if _e2070 {
                        let _e2073 = global.member_16[_e2068];
                        phi_10024_ = (_e2066 > _e2073);
                    }
                    let _e2076 = phi_10024_;
                    if _e2076 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_28385_ = (_e2068 + 1i);
                    }
                }
                let _e2080 = local_30;
                let _e2082 = global.member_16[_e2080];
                if (_e2066 > _e2082) {
                    phi_28463_ = vec3<f32>(1f, 1f, 1f);
                    phi_28462_ = 1f;
                    break;
                }
                let _e2084 = dot(_e2045, _e2034);
                let _e2088 = sqrt(max((1f - (_e2084 * _e2084)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2092 = global.member_25[2u];
                        let _e2093 = (_e2092 <= 0f);
                        local_37 = _e2092;
                        local_44 = _e2093;
                        local_45 = _e2092;
                        if _e2093 {
                            let _e2096 = global.member_22[2u];
                            phi_28387_ = _e2096;
                            break;
                        }
                        let _e2099 = global.member_14[0i];
                        let _e2102 = local_31;
                        let _e2104 = global.member_14[_e2102];
                        let _e2124 = global.member_25[3u];
                        phi_28387_ = max((_e2124 * (length(vec3<f32>(_e2104[0].x, _e2104[1].x, _e2104[2].x)) / length(vec3<f32>(_e2099[0].x, _e2099[1].x, _e2099[2].x)))), min(_e2124, 1f));
                        break;
                    }
                }
                let _e2129 = phi_28387_;
                let _e2132 = local_32;
                let _e2134 = global.member_18[_e2132];
                let _e2139 = (_e2038 + (_e2045 * (_e2134 * (1f + (_e2129 * _e2088)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2143 = local_33;
                        let _e2145 = global.member_14[_e2143];
                        let _e2150 = (_e2145 * vec4<f32>(_e2139.x, _e2139.y, _e2139.z, 1f));
                        let _e2152 = (_e2150.x < 0f);
                        phi_10214_ = _e2152;
                        if !(_e2152) {
                            phi_10214_ = (_e2150.x > 1f);
                        }
                        let _e2156 = phi_10214_;
                        phi_10221_ = _e2156;
                        if !(_e2156) {
                            phi_10221_ = (_e2150.y < 0f);
                        }
                        let _e2161 = phi_10221_;
                        phi_10228_ = _e2161;
                        if !(_e2161) {
                            phi_10228_ = (_e2150.y > 1f);
                        }
                        let _e2166 = phi_10228_;
                        if _e2166 {
                            phi_28405_ = 1f;
                            break;
                        }
                        let _e2168 = local_34;
                        let _e2172 = local_35;
                        let _e2178 = global.member_23;
                        let _e2179 = _e2178.xy;
                        let _e2180 = (vec2<f32>(f32((_e2168 & 1i)), f32((_e2172 >> bitcast<u32>(1i)))) * _e2179);
                        let _e2185 = local_36;
                        let _e2187 = global.member_19[_e2185];
                        let _e2188 = (min(_e2150.z, 1f) - _e2187);
                        let _e2191 = (_e2180 + (_e2150.xy * _e2179));
                        let _e2193 = global.member_22;
                        let _e2194 = _e2193.xy;
                        let _e2195 = (_e2194 * 0.5f);
                        let _e2196 = (_e2180 + _e2195);
                        let _e2198 = ((_e2180 + _e2179) - _e2195);
                        let _e2203 = vec4<f32>(_e2196.x, _e2196.y, _e2198.x, _e2198.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2206 = local_37;
                                let _e2207 = i32(_e2206);
                                if (_e2207 > 0i) {
                                    let _e2210 = global_3;
                                    let _e2214 = global.member_10[3u];
                                    let _e2222 = (fract((52.982918f * fract(dot((_e2210.xy + vec2((5.588238f * _e2214))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_28404_ = vec2<f32>(cos(_e2222), sin(_e2222));
                                    phi_28402_ = 0f;
                                    phi_28401_ = 0f;
                                    phi_28400_ = 0i;
                                    loop {
                                        let _e2229 = phi_28404_;
                                        let _e2231 = phi_28402_;
                                        let _e2233 = phi_28401_;
                                        let _e2235 = phi_28400_;
                                        local_38 = _e2233;
                                        local_39 = _e2231;
                                        if (_e2235 < _e2207) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e2239 = ((f32(_e2235) + 0.5f) * (1f / f32(_e2207)));
                                            let _e2243 = (1f - (0.5f * _e2239));
                                            let _e2248 = clamp((_e2191 + ((_e2229 * sqrt(_e2239)) * (_e2194 * _e2129))), _e2203.xy, _e2203.zw);
                                            let _e2253 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2248.x, _e2248.y, _e2188).xy, _e2188);
                                            phi_28404_ = vec2<f32>(((_e2229.x * -0.7373688f) - (_e2229.y * 0.6754903f)), ((_e2229.x * 0.6754903f) + (_e2229.y * -0.7373688f)));
                                            phi_28402_ = (_e2231 + _e2243);
                                            phi_28401_ = (_e2233 + (_e2243 * _e2253));
                                            phi_28400_ = (_e2235 + 1i);
                                        }
                                    }
                                    let _e2268 = local_38;
                                    let _e2270 = local_39;
                                    phi_28403_ = (_e2268 / _e2270);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2275 = global.member_22[2u];
                                        let _e2276 = i32(_e2275);
                                        if (_e2276 <= 0i) {
                                            let _e2280 = clamp(_e2191, _e2203.xy, _e2203.zw);
                                            let _e2285 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2280.x, _e2280.y, _e2188).xy, _e2188);
                                            phi_28399_ = _e2285;
                                            break;
                                        }
                                        let _e2287 = ((_e2191 / _e2194) + vec2<f32>(0.5f, 0.5f));
                                        let _e2288 = floor(_e2287);
                                        let _e2289 = (_e2287 - _e2288);
                                        let _e2291 = (_e2276 == 1i);
                                        if _e2291 {
                                            let _e2292 = (_e2289 * 2f);
                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e2292);
                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e2292);
                                            let _e2298 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e2289) / _e2298) - vec2<f32>(1f, 1f));
                                            let _e2302 = local_23[1i];
                                            local_24[1i] = ((_e2289 / _e2302) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2306 = (_e2289 * 3f);
                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e2306);
                                            local_23[1i] = vec2<f32>(7f, 7f);
                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e2306);
                                            let _e2314 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e2289 * 2f)) / _e2314) - vec2<f32>(2f, 2f));
                                            let _e2319 = local_23[1i];
                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e2289) / _e2319);
                                            let _e2322 = local_23[2i];
                                            local_24[2i] = ((_e2289 / _e2322) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2327 = select(3i, 2i, _e2291);
                                        phi_28392_ = 0f;
                                        phi_28389_ = 0i;
                                        loop {
                                            let _e2329 = phi_28392_;
                                            let _e2331 = phi_28389_;
                                            local_40 = _e2329;
                                            if (_e2331 < _e2327) {
                                                phi_28398_ = _e2329;
                                                phi_28395_ = 0i;
                                                loop {
                                                    let _e2334 = phi_28398_;
                                                    let _e2336 = phi_28395_;
                                                    local_109 = _e2334;
                                                    if (_e2336 < _e2327) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2340 = local_24[_e2336][0u];
                                                        let _e2343 = local_24[_e2331][1u];
                                                        let _e2349 = clamp((_e2194 * ((_e2288 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2340, _e2343))), _e2203.xy, _e2203.zw);
                                                        let _e2352 = local_23[_e2336][0u];
                                                        let _e2355 = local_23[_e2331][1u];
                                                        let _e2361 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2349.x, _e2349.y, _e2188).xy, _e2188);
                                                        phi_28398_ = (_e2334 + ((_e2352 * _e2355) * _e2361));
                                                        phi_28395_ = (_e2336 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e10411 = local_109;
                                                phi_28392_ = _e10411;
                                                phi_28389_ = (_e2331 + 1i);
                                            }
                                        }
                                        let _e2367 = local_40;
                                        phi_28399_ = (_e2367 * select(0.0069444445f, 0.0625f, _e2291));
                                        break;
                                    }
                                }
                                let _e2370 = phi_28399_;
                                phi_28403_ = _e2370;
                                break;
                            }
                        }
                        let _e2372 = phi_28403_;
                        phi_28405_ = _e2372;
                        break;
                    }
                }
                let _e2374 = phi_28405_;
                local_25 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e2376 = local_41;
                let _e2378 = local_25[_e2376];
                let _e2381 = local_42;
                let _e2383 = global.member_17[_e2381];
                phi_28460_ = _e2374;
                phi_28457_ = _e2378;
                if (_e2066 > _e2383) {
                    let _e2387 = ((_e2066 - _e2383) / (_e2082 - _e2383));
                    let _e2389 = local_43;
                    let _e2390 = (_e2389 + 1i);
                    if (_e2390 < _e2058) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2394 = local_44;
                                if _e2394 {
                                    let _e2397 = global.member_22[2u];
                                    phi_28416_ = _e2397;
                                    break;
                                }
                                let _e2400 = global.member_14[0i];
                                let _e2403 = global.member_14[_e2390];
                                let _e2423 = global.member_25[3u];
                                phi_28416_ = max((_e2423 * (length(vec3<f32>(_e2403[0].x, _e2403[1].x, _e2403[2].x)) / length(vec3<f32>(_e2400[0].x, _e2400[1].x, _e2400[2].x)))), min(_e2423, 1f));
                                break;
                            }
                        }
                        let _e2428 = phi_28416_;
                        let _e2431 = global.member_18[_e2390];
                        let _e2436 = (_e2038 + (_e2045 * (_e2431 * (1f + (_e2428 * _e2088)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2440 = global.member_14[_e2390];
                                let _e2445 = (_e2440 * vec4<f32>(_e2436.x, _e2436.y, _e2436.z, 1f));
                                let _e2447 = (_e2445.x < 0f);
                                phi_10700_ = _e2447;
                                if !(_e2447) {
                                    phi_10700_ = (_e2445.x > 1f);
                                }
                                let _e2451 = phi_10700_;
                                phi_10707_ = _e2451;
                                if !(_e2451) {
                                    phi_10707_ = (_e2445.y < 0f);
                                }
                                let _e2456 = phi_10707_;
                                phi_10714_ = _e2456;
                                if !(_e2456) {
                                    phi_10714_ = (_e2445.y > 1f);
                                }
                                let _e2461 = phi_10714_;
                                if _e2461 {
                                    phi_28435_ = 1f;
                                    break;
                                }
                                let _e2469 = global.member_23;
                                let _e2470 = _e2469.xy;
                                let _e2471 = (vec2<f32>(f32((_e2390 & 1i)), f32((_e2390 >> bitcast<u32>(1i)))) * _e2470);
                                let _e2476 = global.member_19[_e2390];
                                let _e2477 = (min(_e2445.z, 1f) - _e2476);
                                let _e2480 = (_e2471 + (_e2445.xy * _e2470));
                                let _e2482 = global.member_22;
                                let _e2483 = _e2482.xy;
                                let _e2484 = (_e2483 * 0.5f);
                                let _e2485 = (_e2471 + _e2484);
                                let _e2487 = ((_e2471 + _e2470) - _e2484);
                                let _e2492 = vec4<f32>(_e2485.x, _e2485.y, _e2487.x, _e2487.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2495 = local_45;
                                        let _e2496 = i32(_e2495);
                                        if (_e2496 > 0i) {
                                            let _e2499 = global_3;
                                            let _e2503 = global.member_10[3u];
                                            let _e2511 = (fract((52.982918f * fract(dot((_e2499.xy + vec2((5.588238f * _e2503))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28434_ = vec2<f32>(cos(_e2511), sin(_e2511));
                                            phi_28432_ = 0f;
                                            phi_28431_ = 0f;
                                            phi_28430_ = 0i;
                                            loop {
                                                let _e2518 = phi_28434_;
                                                let _e2520 = phi_28432_;
                                                let _e2522 = phi_28431_;
                                                let _e2524 = phi_28430_;
                                                local_46 = _e2522;
                                                local_47 = _e2520;
                                                if (_e2524 < _e2496) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2528 = ((f32(_e2524) + 0.5f) * (1f / f32(_e2496)));
                                                    let _e2532 = (1f - (0.5f * _e2528));
                                                    let _e2537 = clamp((_e2480 + ((_e2518 * sqrt(_e2528)) * (_e2483 * _e2428))), _e2492.xy, _e2492.zw);
                                                    let _e2542 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2537.x, _e2537.y, _e2477).xy, _e2477);
                                                    phi_28434_ = vec2<f32>(((_e2518.x * -0.7373688f) - (_e2518.y * 0.6754903f)), ((_e2518.x * 0.6754903f) + (_e2518.y * -0.7373688f)));
                                                    phi_28432_ = (_e2520 + _e2532);
                                                    phi_28431_ = (_e2522 + (_e2532 * _e2542));
                                                    phi_28430_ = (_e2524 + 1i);
                                                }
                                            }
                                            let _e2557 = local_46;
                                            let _e2559 = local_47;
                                            phi_28433_ = (_e2557 / _e2559);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2564 = global.member_22[2u];
                                                let _e2565 = i32(_e2564);
                                                if (_e2565 <= 0i) {
                                                    let _e2569 = clamp(_e2480, _e2492.xy, _e2492.zw);
                                                    let _e2574 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2569.x, _e2569.y, _e2477).xy, _e2477);
                                                    phi_28429_ = _e2574;
                                                    break;
                                                }
                                                let _e2576 = ((_e2480 / _e2483) + vec2<f32>(0.5f, 0.5f));
                                                let _e2577 = floor(_e2576);
                                                let _e2578 = (_e2576 - _e2577);
                                                let _e2580 = (_e2565 == 1i);
                                                if _e2580 {
                                                    let _e2581 = (_e2578 * 2f);
                                                    local_21[0i] = (vec2<f32>(3f, 3f) - _e2581);
                                                    local_21[1i] = (vec2<f32>(1f, 1f) + _e2581);
                                                    let _e2587 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(2f, 2f) - _e2578) / _e2587) - vec2<f32>(1f, 1f));
                                                    let _e2591 = local_21[1i];
                                                    local_22[1i] = ((_e2578 / _e2591) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2595 = (_e2578 * 3f);
                                                    local_21[0i] = (vec2<f32>(4f, 4f) - _e2595);
                                                    local_21[1i] = vec2<f32>(7f, 7f);
                                                    local_21[2i] = (vec2<f32>(1f, 1f) + _e2595);
                                                    let _e2603 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(3f, 3f) - (_e2578 * 2f)) / _e2603) - vec2<f32>(2f, 2f));
                                                    let _e2608 = local_21[1i];
                                                    local_22[1i] = ((vec2<f32>(3f, 3f) + _e2578) / _e2608);
                                                    let _e2611 = local_21[2i];
                                                    local_22[2i] = ((_e2578 / _e2611) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2616 = select(3i, 2i, _e2580);
                                                phi_28422_ = 0f;
                                                phi_28419_ = 0i;
                                                loop {
                                                    let _e2618 = phi_28422_;
                                                    let _e2620 = phi_28419_;
                                                    local_48 = _e2618;
                                                    if (_e2620 < _e2616) {
                                                        phi_28428_ = _e2618;
                                                        phi_28425_ = 0i;
                                                        loop {
                                                            let _e2623 = phi_28428_;
                                                            let _e2625 = phi_28425_;
                                                            local_110 = _e2623;
                                                            if (_e2625 < _e2616) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2629 = local_22[_e2625][0u];
                                                                let _e2632 = local_22[_e2620][1u];
                                                                let _e2638 = clamp((_e2483 * ((_e2577 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2629, _e2632))), _e2492.xy, _e2492.zw);
                                                                let _e2641 = local_21[_e2625][0u];
                                                                let _e2644 = local_21[_e2620][1u];
                                                                let _e2650 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2638.x, _e2638.y, _e2477).xy, _e2477);
                                                                phi_28428_ = (_e2623 + ((_e2641 * _e2644) * _e2650));
                                                                phi_28425_ = (_e2625 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10436 = local_110;
                                                        phi_28422_ = _e10436;
                                                        phi_28419_ = (_e2620 + 1i);
                                                    }
                                                }
                                                let _e2656 = local_48;
                                                phi_28429_ = (_e2656 * select(0.0069444445f, 0.0625f, _e2580));
                                                break;
                                            }
                                        }
                                        let _e2659 = phi_28429_;
                                        phi_28433_ = _e2659;
                                        break;
                                    }
                                }
                                let _e2661 = phi_28433_;
                                phi_28435_ = _e2661;
                                break;
                            }
                        }
                        let _e2663 = phi_28435_;
                        local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2666 = local_26[_e2390];
                        phi_28461_ = mix(_e2374, _e2663, _e2387);
                        phi_28458_ = mix(_e2378, _e2666, vec3(_e2387));
                    } else {
                        phi_28461_ = mix(_e2374, 1f, _e2387);
                        phi_28458_ = _e2378;
                    }
                    let _e2671 = phi_28461_;
                    let _e2673 = phi_28458_;
                    phi_28460_ = _e2671;
                    phi_28457_ = _e2673;
                }
                let _e2675 = phi_28460_;
                let _e2677 = phi_28457_;
                let _e2680 = global.member_22[3u];
                phi_28463_ = select(vec3<f32>(1f, 1f, 1f), _e2677, vec3((_e2680 > 0.5f)));
                phi_28462_ = _e2675;
                break;
            }
        }
        let _e2685 = phi_28463_;
        let _e2687 = phi_28462_;
        phi_29741_ = _e2687;
        if (_e2687 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2691 = smoothstep(0f, 0.05f, dot(_e2030, _e2034));
                    let _e2694 = global.member_21[1u];
                    if ((_e2694 < 0.5f) || (_e2691 <= 0f)) {
                        phi_28543_ = 1f;
                        break;
                    }
                    let _e2700 = global.member_24[3u];
                    let _e2701 = i32(_e2700);
                    let _e2702 = global_3;
                    let _e2704 = vec2<i32>(_e2702.xy);
                    let _e2714 = i32(_e2694);
                    let _e2716 = local_49;
                    let _e2720 = local_50;
                    phi_28523_ = 0f;
                    phi_28522_ = 255f;
                    phi_28521_ = 0f;
                    phi_28520_ = -1i;
                    phi_28530_ = (0.1f * _e2720);
                    loop {
                        let _e2723 = phi_28523_;
                        let _e2725 = phi_28522_;
                        let _e2727 = phi_28521_;
                        let _e2729 = phi_28520_;
                        let _e2731 = phi_28530_;
                        local_52 = _e2727;
                        local_53 = _e2727;
                        local_54 = _e2723;
                        local_55 = _e2725;
                        if (_e2729 <= 1i) {
                            phi_28538_ = _e2727;
                            phi_28534_ = _e2723;
                            phi_28529_ = _e2731;
                            phi_28525_ = -1i;
                            phi_31360_ = _e2725;
                            loop {
                                let _e2734 = phi_28538_;
                                let _e2736 = phi_28534_;
                                let _e2738 = phi_28529_;
                                let _e2740 = phi_28525_;
                                let _e2742 = phi_31360_;
                                local_111 = _e2736;
                                local_112 = _e2742;
                                local_113 = _e2734;
                                local_114 = _e2738;
                                if (_e2740 <= 1i) {
                                    let _e2745 = ((_e2704 >> bitcast<vec2<u32>>(vec2(_e2701))) + vec2<i32>(_e2740, _e2729));
                                    let _e2747 = (_e2745.x < 0i);
                                    phi_11203_ = _e2747;
                                    if !(_e2747) {
                                        phi_11203_ = (_e2745.y < 0i);
                                    }
                                    let _e2752 = phi_11203_;
                                    phi_11211_ = _e2752;
                                    if !(_e2752) {
                                        phi_11211_ = (_e2745.x >= _e2714);
                                    }
                                    let _e2756 = phi_11211_;
                                    if _e2756 {
                                        phi_31372_ = _e2734;
                                        phi_31371_ = _e2736;
                                        phi_31369_ = _e2738;
                                        phi_31361_ = _e2742;
                                        continue;
                                    }
                                    let _e2761 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2704) / vec2(f32((1i << bitcast<u32>(_e2701))))) - vec2<f32>(_e2745)))), vec2<f32>(0f, 0f));
                                    let _e2764 = (_e2761.x * _e2761.y);
                                    let _e2770 = global_4.member[((_e2745.y * _e2714) + _e2745.x)];
                                    let _e2774 = local_51;
                                    let _e2776 = abs((bitcast<f32>((_e2770 & 4294967040u)) - _e2774));
                                    let _e2777 = (_e2776 < _e2738);
                                    phi_31364_ = _e2742;
                                    if _e2777 {
                                        phi_31364_ = f32((_e2770 & 255u));
                                    }
                                    let _e2781 = phi_31364_;
                                    let _e2782 = select(_e2738, _e2776, _e2777);
                                    if ((_e2764 <= 0f) || (_e2776 > ((0.005f * _e2716) + 0.001f))) {
                                        phi_31372_ = _e2734;
                                        phi_31371_ = _e2736;
                                        phi_31369_ = _e2782;
                                        phi_31361_ = _e2781;
                                        continue;
                                    }
                                    phi_31372_ = (_e2734 + _e2764);
                                    phi_31371_ = (_e2736 + (_e2764 * f32((_e2770 & 255u))));
                                    phi_31369_ = _e2782;
                                    phi_31361_ = _e2781;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2792 = phi_31372_;
                                    let _e2794 = phi_31371_;
                                    let _e2796 = phi_31369_;
                                    let _e2798 = phi_31361_;
                                    phi_28538_ = _e2792;
                                    phi_28534_ = _e2794;
                                    phi_28529_ = _e2796;
                                    phi_28525_ = (_e2740 + 1i);
                                    phi_31360_ = _e2798;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e10454 = local_111;
                            phi_28523_ = _e10454;
                            let _e10457 = local_112;
                            phi_28522_ = _e10457;
                            let _e10460 = local_113;
                            phi_28521_ = _e10460;
                            phi_28520_ = (_e2729 + 1i);
                            let _e10464 = local_114;
                            phi_28530_ = _e10464;
                        }
                    }
                    let _e2802 = local_52;
                    if (_e2802 > 0f) {
                        let _e2805 = local_53;
                        let _e2808 = local_54;
                        phi_28524_ = (_e2808 / (255f * _e2805));
                    } else {
                        let _e2811 = local_55;
                        phi_28524_ = (_e2811 * 0.003921569f);
                    }
                    let _e2814 = phi_28524_;
                    phi_28543_ = mix(1f, _e2814, _e2691);
                    break;
                }
            }
            let _e2817 = phi_28543_;
            phi_29741_ = (_e2687 * _e2817);
        }
        let _e2820 = phi_29741_;
        phi_29740_ = _e2820;
        phi_29385_ = (_e2009 * _e2685);
    }
    let _e2823 = phi_29740_;
    let _e2825 = phi_29385_;
    let _e2827 = global.member_5;
    let _e2831 = global.member_4[3u];
    let _e2832 = (_e2827.xyz * _e2831);
    let _e2833 = (_e979 > 0.5f);
    if _e2833 {
        phi_29042_ = 1f;
    } else {
        let _e2836 = global_15.member_4[3u];
        if _e372 {
            phi_28913_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e522.x > 0f) {
                let _e2841 = textureSampleGrad(global_27, global_12, _e520, _e518.xy, _e518.zw);
                phi_28913_ = (_e2841 * _e522.x);
            }
            let _e2844 = phi_28913_;
            phi_29039_ = _e2844;
            if (_e522.y > 0f) {
                let _e2849 = textureSampleGrad(global_27, global_12, _e516, _e514.xy, _e514.zw);
                phi_29039_ = (_e2844 + (_e2849 * _e522.y));
            }
            let _e2853 = phi_29039_;
            phi_29040_ = _e2853;
            if (_e522.z > 0f) {
                let _e2858 = textureSampleGrad(global_27, global_12, _e512, _e510.xy, _e510.zw);
                phi_29040_ = (_e2853 + (_e2858 * _e522.z));
            }
            let _e2862 = phi_29040_;
            phi_29041_ = _e2862;
        } else {
            let _e2863 = textureSample(global_27, global_12, _e368);
            phi_29041_ = _e2863;
        }
        let _e2865 = phi_29041_;
        phi_29042_ = (1f + (_e2836 * (_e2865.x - 1f)));
    }
    let _e2871 = phi_29042_;
    phi_29160_ = _e2871;
    if _e980 {
        let _e2874 = global_15.member_4[3u];
        if _e372 {
            phi_29067_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e522.x > 0f) {
                let _e2879 = textureSampleGrad(global_33, global_12, _e520, _e518.xy, _e518.zw);
                phi_29067_ = (_e2879 * _e522.x);
            }
            let _e2882 = phi_29067_;
            phi_29079_ = _e2882;
            if (_e522.y > 0f) {
                let _e2887 = textureSampleGrad(global_33, global_12, _e516, _e514.xy, _e514.zw);
                phi_29079_ = (_e2882 + (_e2887 * _e522.y));
            }
            let _e2891 = phi_29079_;
            phi_29080_ = _e2891;
            if (_e522.z > 0f) {
                let _e2896 = textureSampleGrad(global_33, global_12, _e512, _e510.xy, _e510.zw);
                phi_29080_ = (_e2891 + (_e2896 * _e522.z));
            }
            let _e2900 = phi_29080_;
            phi_29081_ = _e2900;
        } else {
            let _e2901 = textureSample(global_33, global_12, _e368);
            phi_29081_ = _e2901;
        }
        let _e2903 = phi_29081_;
        phi_29160_ = ((1f + (_e2874 * (_e2903.x - 1f))) * _e1023.w);
    }
    let _e2911 = phi_29160_;
    let _e2913 = global_16[3u];
    let _e2914 = abs(_e2913);
    phi_29844_ = _e2911;
    if (_e2914 > 0f) {
        phi_29844_ = (_e2911 * min(_e2914, 1f));
    }
    let _e2919 = phi_29844_;
    if !(_e2015) {
        let _e2922 = (_e2825 * mix(1f, 0.55f, _e2007));
        let _e2923 = dot(_e2030, _e2034);
        let _e2930 = global_15.member_1[3u];
        let _e2934 = global_15.member_1[2u];
        let _e2941 = global.member_29[0u];
        if (_e2941 > 0.5f) {
            let _e2944 = global.member_29;
            let _e2951 = ((_e2944.z * _e2030.x) - (_e2944.w * _e2030.z));
            let _e2955 = ((_e2944.w * _e2030.x) + (_e2944.z * _e2030.z));
            let _e2959 = (1.092548f * _e2951);
            local_20 = array<f32, 9>(0.282095f, (0.488603f * _e2030.y), (0.488603f * _e2955), (0.488603f * _e2951), (_e2959 * _e2030.y), ((1.092548f * _e2030.y) * _e2955), (0.315392f * (((3f * _e2955) * _e2955) - 1f)), (_e2959 * _e2955), (0.546274f * ((_e2951 * _e2951) - (_e2030.y * _e2030.y))));
            phi_30653_ = vec3<f32>(0f, 0f, 0f);
            phi_30652_ = 0i;
            loop {
                let _e2974 = phi_30653_;
                let _e2976 = phi_30652_;
                local_56 = _e2974;
                if (_e2976 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2980 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e2976, 0i)), 0i);
                    let _e2983 = local_20[_e2976];
                    phi_30653_ = (_e2974 + (_e2980.xyz * _e2983));
                    phi_30652_ = (_e2976 + 1i);
                }
            }
            let _e2988 = local_56;
            let _e2992 = global.member_29[1u];
            phi_30654_ = (max(_e2988, vec3<f32>(0f, 0f, 0f)) * _e2992);
        } else {
            let _e2995 = global.member_9;
            let _e2998 = global.member_8;
            let _e3007 = global.member_8[3u];
            phi_30654_ = (mix(_e2995.xyz, _e2998.xyz, vec3(((_e2030.y * 0.5f) + 0.5f))) * _e3007);
        }
        let _e3010 = phi_30654_;
        let _e3016 = ((_e2922 * ((_e3010 * _e2919) + ((_e2832 * max(_e2923, 0f)) * _e2823))) + ((_e2832 * ((pow(max(dot(_e2030, _e2042), 0f), _e2930) * _e2934) * step(0f, _e2923))) * _e2823));
        let _e3019 = global.member_34[1u];
        phi_30813_ = _e3016;
        phi_30783_ = _e3010;
        if (_e3019 > 0.5f) {
            let _e3024 = global.member_34[0u];
            phi_30664_ = _e3010;
            phi_30663_ = 0i;
            loop {
                let _e3027 = phi_30664_;
                let _e3029 = phi_30663_;
                local_57 = _e3027;
                local_115 = _e3027;
                if (_e3029 < i32(_e3019)) {
                    let _e3032 = (8i * (i32(_e3024) + _e3029));
                    let _e3036 = global_6.member[(_e3032 + 3i)];
                    let _e3037 = bitcast<vec4<f32>>(_e3036);
                    let _e3040 = global_6.member[_e3032];
                    let _e3041 = bitcast<vec4<f32>>(_e3040);
                    let _e3045 = global_6.member[(_e3032 + 1i)];
                    let _e3046 = bitcast<vec4<f32>>(_e3045);
                    let _e3050 = global_6.member[(_e3032 + 2i)];
                    let _e3051 = bitcast<vec4<f32>>(_e3050);
                    let _e3052 = _e3041.xyz;
                    let _e3056 = _e3046.xyz;
                    let _e3060 = _e3051.xyz;
                    let _e3064 = vec3<f32>((dot(_e3052, _e2038) + _e3041.w), (dot(_e3056, _e2038) + _e3046.w), (dot(_e3060, _e2038) + _e3051.w));
                    let _e3065 = _e3037.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e3069 = (_e3065 - abs(_e3064));
                            let _e3074 = min(_e3069.x, min(_e3069.y, _e3069.z));
                            if (_e3074 <= 0f) {
                                phi_31353_ = 0f;
                                break;
                            }
                            if (_e3037.w <= 0f) {
                                phi_31353_ = 1f;
                                break;
                            }
                            let _e3078 = min((_e3074 / _e3037.w), 1f);
                            phi_31353_ = ((_e3078 * _e3078) * (3f - (2f * _e3078)));
                            break;
                        }
                    }
                    let _e3084 = phi_31353_;
                    if (_e3084 <= 0f) {
                        phi_31429_ = _e3027;
                        continue;
                    }
                    let _e3089 = global_6.member[(_e3032 + 4i)];
                    let _e3091 = bitcast<vec4<f32>>(_e3089).xyz;
                    let _e3095 = global_6.member[(_e3032 + 5i)];
                    let _e3096 = bitcast<vec4<f32>>(_e3095);
                    let _e3101 = global_6.member[(_e3032 + 6i)][0u];
                    let _e3102 = bitcast<i32>(_e3101);
                    let _e3103 = dot(_e3052, _e2030);
                    let _e3104 = dot(_e3056, _e2030);
                    let _e3105 = dot(_e3060, _e2030);
                    let _e3106 = vec3<f32>(_e3103, _e3104, _e3105);
                    let _e3112 = ((_e2038 + (_e2030 * _e3096.x)) + (_e2040 * _e3096.y));
                    let _e3127 = clamp(((((vec3<f32>((dot(_e3052, _e3112) + _e3041.w), (dot(_e3056, _e3112) + _e3046.w), (dot(_e3060, _e3112) + _e3051.w)) + _e3065) / max((_e3065 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e3091) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e3091 - vec3<f32>(1f, 1f, 1f)));
                    let _e3128 = vec3<i32>(_e3091);
                    let _e3132 = min(vec3<i32>(_e3127), max((_e3128 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e3134 = (_e3127 - vec3<f32>(_e3132));
                    let _e3135 = (0.488603f * _e3104);
                    let _e3136 = (0.488603f * _e3105);
                    let _e3137 = (0.488603f * _e3103);
                    let _e3138 = (1.092548f * _e3103);
                    let _e3139 = (_e3138 * _e3104);
                    let _e3141 = ((1.092548f * _e3104) * _e3105);
                    let _e3145 = (0.315392f * (((3f * _e3105) * _e3105) - 1f));
                    let _e3146 = (_e3138 * _e3105);
                    let _e3150 = (0.546274f * ((_e3103 * _e3103) - (_e3104 * _e3104)));
                    let _e3151 = (_e3128 - vec3<i32>(1i, 1i, 1i));
                    let _e3152 = min(_e3132, _e3151);
                    let _e3163 = (_e3102 + ((_e3152.x + (_e3128.x * (_e3152.y + (_e3128.y * _e3152.z)))) * 4i));
                    let _e3164 = (vec3<f32>(1f, 1f, 1f) - _e3134);
                    let _e3171 = ((((((vec3<f32>(_e3152) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3091) * _e3065) * 2f) - _e3065) - _e3064);
                    let _e3177 = (dot((_e3171 * inverseSqrt(max(dot(_e3171, _e3171), 0.0000000001f))), _e3106) + 1f);
                    let _e3180 = (_e3164.x * _e3164.y);
                    let _e3187 = (_e3163 + 3i);
                    let _e3191 = global_6.member[_e3187][1u];
                    let _e3196 = (((_e3180 * _e3164.z) * ((0.25f * (_e3177 * _e3177)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3191).y > 0.5f)));
                    let _e3199 = global_6.member[_e3163];
                    let _e3203 = global_6.member[(_e3163 + 1i)];
                    let _e3207 = global_6.member[(_e3163 + 2i)];
                    let _e3210 = global_6.member[_e3187];
                    let _e3212 = unpack2x16float(_e3199.x);
                    let _e3214 = unpack2x16float(_e3199.y);
                    let _e3216 = unpack2x16float(_e3199.z);
                    let _e3218 = unpack2x16float(_e3199.w);
                    let _e3220 = unpack2x16float(_e3203.x);
                    let _e3222 = unpack2x16float(_e3203.y);
                    let _e3224 = unpack2x16float(_e3203.z);
                    let _e3226 = unpack2x16float(_e3203.w);
                    let _e3228 = unpack2x16float(_e3207.x);
                    let _e3230 = unpack2x16float(_e3207.y);
                    let _e3232 = unpack2x16float(_e3207.z);
                    let _e3234 = unpack2x16float(_e3207.w);
                    let _e3236 = unpack2x16float(_e3210.x);
                    let _e3292 = ((((((((((vec3<f32>(_e3212.x, _e3212.y, _e3214.x) * 0.282095f) + (vec3<f32>(_e3214.y, _e3216.x, _e3216.y) * _e3135)) + (vec3<f32>(_e3218.x, _e3218.y, _e3220.x) * _e3136)) + (vec3<f32>(_e3220.y, _e3222.x, _e3222.y) * _e3137)) + (vec3<f32>(_e3224.x, _e3224.y, _e3226.x) * _e3139)) + (vec3<f32>(_e3226.y, _e3228.x, _e3228.y) * _e3141)) + (vec3<f32>(_e3230.x, _e3230.y, _e3232.x) * _e3145)) + (vec3<f32>(_e3232.y, _e3234.x, _e3234.y) * _e3146)) + (vec3<f32>(_e3236.x, _e3236.y, unpack2x16float(_e3210.y).x) * _e3150)) * _e3196);
                    let _e3298 = min((_e3132 + vec3<i32>(1i, 0i, 0i)), _e3151);
                    let _e3307 = (_e3102 + ((_e3298.x + (_e3128.x * (_e3298.y + (_e3128.y * _e3298.z)))) * 4i));
                    let _e3314 = ((((((vec3<f32>(_e3298) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3091) * _e3065) * 2f) - _e3065) - _e3064);
                    let _e3320 = (dot((_e3314 * inverseSqrt(max(dot(_e3314, _e3314), 0.0000000001f))), _e3106) + 1f);
                    let _e3322 = (_e3134.x * _e3164.y);
                    let _e3328 = (_e3307 + 3i);
                    let _e3332 = global_6.member[_e3328][1u];
                    let _e3337 = (((_e3322 * _e3164.z) * ((0.25f * (_e3320 * _e3320)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3332).y > 0.5f)));
                    let _e3340 = global_6.member[_e3307];
                    let _e3344 = global_6.member[(_e3307 + 1i)];
                    let _e3348 = global_6.member[(_e3307 + 2i)];
                    let _e3351 = global_6.member[_e3328];
                    let _e3353 = unpack2x16float(_e3340.x);
                    let _e3355 = unpack2x16float(_e3340.y);
                    let _e3357 = unpack2x16float(_e3340.z);
                    let _e3359 = unpack2x16float(_e3340.w);
                    let _e3361 = unpack2x16float(_e3344.x);
                    let _e3363 = unpack2x16float(_e3344.y);
                    let _e3365 = unpack2x16float(_e3344.z);
                    let _e3367 = unpack2x16float(_e3344.w);
                    let _e3369 = unpack2x16float(_e3348.x);
                    let _e3371 = unpack2x16float(_e3348.y);
                    let _e3373 = unpack2x16float(_e3348.z);
                    let _e3375 = unpack2x16float(_e3348.w);
                    let _e3377 = unpack2x16float(_e3351.x);
                    let _e3433 = ((((((((((vec3<f32>(_e3353.x, _e3353.y, _e3355.x) * 0.282095f) + (vec3<f32>(_e3355.y, _e3357.x, _e3357.y) * _e3135)) + (vec3<f32>(_e3359.x, _e3359.y, _e3361.x) * _e3136)) + (vec3<f32>(_e3361.y, _e3363.x, _e3363.y) * _e3137)) + (vec3<f32>(_e3365.x, _e3365.y, _e3367.x) * _e3139)) + (vec3<f32>(_e3367.y, _e3369.x, _e3369.y) * _e3141)) + (vec3<f32>(_e3371.x, _e3371.y, _e3373.x) * _e3145)) + (vec3<f32>(_e3373.y, _e3375.x, _e3375.y) * _e3146)) + (vec3<f32>(_e3377.x, _e3377.y, unpack2x16float(_e3351.y).x) * _e3150)) * _e3337);
                    let _e3440 = min((_e3132 + vec3<i32>(0i, 1i, 0i)), _e3151);
                    let _e3449 = (_e3102 + ((_e3440.x + (_e3128.x * (_e3440.y + (_e3128.y * _e3440.z)))) * 4i));
                    let _e3456 = ((((((vec3<f32>(_e3440) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3091) * _e3065) * 2f) - _e3065) - _e3064);
                    let _e3462 = (dot((_e3456 * inverseSqrt(max(dot(_e3456, _e3456), 0.0000000001f))), _e3106) + 1f);
                    let _e3464 = (_e3164.x * _e3134.y);
                    let _e3470 = (_e3449 + 3i);
                    let _e3474 = global_6.member[_e3470][1u];
                    let _e3479 = (((_e3464 * _e3164.z) * ((0.25f * (_e3462 * _e3462)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3474).y > 0.5f)));
                    let _e3482 = global_6.member[_e3449];
                    let _e3486 = global_6.member[(_e3449 + 1i)];
                    let _e3490 = global_6.member[(_e3449 + 2i)];
                    let _e3493 = global_6.member[_e3470];
                    let _e3495 = unpack2x16float(_e3482.x);
                    let _e3497 = unpack2x16float(_e3482.y);
                    let _e3499 = unpack2x16float(_e3482.z);
                    let _e3501 = unpack2x16float(_e3482.w);
                    let _e3503 = unpack2x16float(_e3486.x);
                    let _e3505 = unpack2x16float(_e3486.y);
                    let _e3507 = unpack2x16float(_e3486.z);
                    let _e3509 = unpack2x16float(_e3486.w);
                    let _e3511 = unpack2x16float(_e3490.x);
                    let _e3513 = unpack2x16float(_e3490.y);
                    let _e3515 = unpack2x16float(_e3490.z);
                    let _e3517 = unpack2x16float(_e3490.w);
                    let _e3519 = unpack2x16float(_e3493.x);
                    let _e3575 = ((((((((((vec3<f32>(_e3495.x, _e3495.y, _e3497.x) * 0.282095f) + (vec3<f32>(_e3497.y, _e3499.x, _e3499.y) * _e3135)) + (vec3<f32>(_e3501.x, _e3501.y, _e3503.x) * _e3136)) + (vec3<f32>(_e3503.y, _e3505.x, _e3505.y) * _e3137)) + (vec3<f32>(_e3507.x, _e3507.y, _e3509.x) * _e3139)) + (vec3<f32>(_e3509.y, _e3511.x, _e3511.y) * _e3141)) + (vec3<f32>(_e3513.x, _e3513.y, _e3515.x) * _e3145)) + (vec3<f32>(_e3515.y, _e3517.x, _e3517.y) * _e3146)) + (vec3<f32>(_e3519.x, _e3519.y, unpack2x16float(_e3493.y).x) * _e3150)) * _e3479);
                    let _e3582 = min((_e3132 + vec3<i32>(1i, 1i, 0i)), _e3151);
                    let _e3591 = (_e3102 + ((_e3582.x + (_e3128.x * (_e3582.y + (_e3128.y * _e3582.z)))) * 4i));
                    let _e3598 = ((((((vec3<f32>(_e3582) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3091) * _e3065) * 2f) - _e3065) - _e3064);
                    let _e3604 = (dot((_e3598 * inverseSqrt(max(dot(_e3598, _e3598), 0.0000000001f))), _e3106) + 1f);
                    let _e3605 = (_e3134.x * _e3134.y);
                    let _e3611 = (_e3591 + 3i);
                    let _e3615 = global_6.member[_e3611][1u];
                    let _e3620 = (((_e3605 * _e3164.z) * ((0.25f * (_e3604 * _e3604)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3615).y > 0.5f)));
                    let _e3623 = global_6.member[_e3591];
                    let _e3627 = global_6.member[(_e3591 + 1i)];
                    let _e3631 = global_6.member[(_e3591 + 2i)];
                    let _e3634 = global_6.member[_e3611];
                    let _e3636 = unpack2x16float(_e3623.x);
                    let _e3638 = unpack2x16float(_e3623.y);
                    let _e3640 = unpack2x16float(_e3623.z);
                    let _e3642 = unpack2x16float(_e3623.w);
                    let _e3644 = unpack2x16float(_e3627.x);
                    let _e3646 = unpack2x16float(_e3627.y);
                    let _e3648 = unpack2x16float(_e3627.z);
                    let _e3650 = unpack2x16float(_e3627.w);
                    let _e3652 = unpack2x16float(_e3631.x);
                    let _e3654 = unpack2x16float(_e3631.y);
                    let _e3656 = unpack2x16float(_e3631.z);
                    let _e3658 = unpack2x16float(_e3631.w);
                    let _e3660 = unpack2x16float(_e3634.x);
                    let _e3716 = ((((((((((vec3<f32>(_e3636.x, _e3636.y, _e3638.x) * 0.282095f) + (vec3<f32>(_e3638.y, _e3640.x, _e3640.y) * _e3135)) + (vec3<f32>(_e3642.x, _e3642.y, _e3644.x) * _e3136)) + (vec3<f32>(_e3644.y, _e3646.x, _e3646.y) * _e3137)) + (vec3<f32>(_e3648.x, _e3648.y, _e3650.x) * _e3139)) + (vec3<f32>(_e3650.y, _e3652.x, _e3652.y) * _e3141)) + (vec3<f32>(_e3654.x, _e3654.y, _e3656.x) * _e3145)) + (vec3<f32>(_e3656.y, _e3658.x, _e3658.y) * _e3146)) + (vec3<f32>(_e3660.x, _e3660.y, unpack2x16float(_e3634.y).x) * _e3150)) * _e3620);
                    let _e3723 = min((_e3132 + vec3<i32>(0i, 0i, 1i)), _e3151);
                    let _e3732 = (_e3102 + ((_e3723.x + (_e3128.x * (_e3723.y + (_e3128.y * _e3723.z)))) * 4i));
                    let _e3739 = ((((((vec3<f32>(_e3723) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3091) * _e3065) * 2f) - _e3065) - _e3064);
                    let _e3745 = (dot((_e3739 * inverseSqrt(max(dot(_e3739, _e3739), 0.0000000001f))), _e3106) + 1f);
                    let _e3752 = (_e3732 + 3i);
                    let _e3756 = global_6.member[_e3752][1u];
                    let _e3761 = (((_e3180 * _e3134.z) * ((0.25f * (_e3745 * _e3745)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3756).y > 0.5f)));
                    let _e3764 = global_6.member[_e3732];
                    let _e3768 = global_6.member[(_e3732 + 1i)];
                    let _e3772 = global_6.member[(_e3732 + 2i)];
                    let _e3775 = global_6.member[_e3752];
                    let _e3777 = unpack2x16float(_e3764.x);
                    let _e3779 = unpack2x16float(_e3764.y);
                    let _e3781 = unpack2x16float(_e3764.z);
                    let _e3783 = unpack2x16float(_e3764.w);
                    let _e3785 = unpack2x16float(_e3768.x);
                    let _e3787 = unpack2x16float(_e3768.y);
                    let _e3789 = unpack2x16float(_e3768.z);
                    let _e3791 = unpack2x16float(_e3768.w);
                    let _e3793 = unpack2x16float(_e3772.x);
                    let _e3795 = unpack2x16float(_e3772.y);
                    let _e3797 = unpack2x16float(_e3772.z);
                    let _e3799 = unpack2x16float(_e3772.w);
                    let _e3801 = unpack2x16float(_e3775.x);
                    let _e3857 = ((((((((((vec3<f32>(_e3777.x, _e3777.y, _e3779.x) * 0.282095f) + (vec3<f32>(_e3779.y, _e3781.x, _e3781.y) * _e3135)) + (vec3<f32>(_e3783.x, _e3783.y, _e3785.x) * _e3136)) + (vec3<f32>(_e3785.y, _e3787.x, _e3787.y) * _e3137)) + (vec3<f32>(_e3789.x, _e3789.y, _e3791.x) * _e3139)) + (vec3<f32>(_e3791.y, _e3793.x, _e3793.y) * _e3141)) + (vec3<f32>(_e3795.x, _e3795.y, _e3797.x) * _e3145)) + (vec3<f32>(_e3797.y, _e3799.x, _e3799.y) * _e3146)) + (vec3<f32>(_e3801.x, _e3801.y, unpack2x16float(_e3775.y).x) * _e3150)) * _e3761);
                    let _e3864 = min((_e3132 + vec3<i32>(1i, 0i, 1i)), _e3151);
                    let _e3873 = (_e3102 + ((_e3864.x + (_e3128.x * (_e3864.y + (_e3128.y * _e3864.z)))) * 4i));
                    let _e3880 = ((((((vec3<f32>(_e3864) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3091) * _e3065) * 2f) - _e3065) - _e3064);
                    let _e3886 = (dot((_e3880 * inverseSqrt(max(dot(_e3880, _e3880), 0.0000000001f))), _e3106) + 1f);
                    let _e3892 = (_e3873 + 3i);
                    let _e3896 = global_6.member[_e3892][1u];
                    let _e3901 = (((_e3322 * _e3134.z) * ((0.25f * (_e3886 * _e3886)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3896).y > 0.5f)));
                    let _e3904 = global_6.member[_e3873];
                    let _e3908 = global_6.member[(_e3873 + 1i)];
                    let _e3912 = global_6.member[(_e3873 + 2i)];
                    let _e3915 = global_6.member[_e3892];
                    let _e3917 = unpack2x16float(_e3904.x);
                    let _e3919 = unpack2x16float(_e3904.y);
                    let _e3921 = unpack2x16float(_e3904.z);
                    let _e3923 = unpack2x16float(_e3904.w);
                    let _e3925 = unpack2x16float(_e3908.x);
                    let _e3927 = unpack2x16float(_e3908.y);
                    let _e3929 = unpack2x16float(_e3908.z);
                    let _e3931 = unpack2x16float(_e3908.w);
                    let _e3933 = unpack2x16float(_e3912.x);
                    let _e3935 = unpack2x16float(_e3912.y);
                    let _e3937 = unpack2x16float(_e3912.z);
                    let _e3939 = unpack2x16float(_e3912.w);
                    let _e3941 = unpack2x16float(_e3915.x);
                    let _e3997 = ((((((((((vec3<f32>(_e3917.x, _e3917.y, _e3919.x) * 0.282095f) + (vec3<f32>(_e3919.y, _e3921.x, _e3921.y) * _e3135)) + (vec3<f32>(_e3923.x, _e3923.y, _e3925.x) * _e3136)) + (vec3<f32>(_e3925.y, _e3927.x, _e3927.y) * _e3137)) + (vec3<f32>(_e3929.x, _e3929.y, _e3931.x) * _e3139)) + (vec3<f32>(_e3931.y, _e3933.x, _e3933.y) * _e3141)) + (vec3<f32>(_e3935.x, _e3935.y, _e3937.x) * _e3145)) + (vec3<f32>(_e3937.y, _e3939.x, _e3939.y) * _e3146)) + (vec3<f32>(_e3941.x, _e3941.y, unpack2x16float(_e3915.y).x) * _e3150)) * _e3901);
                    let _e4004 = min((_e3132 + vec3<i32>(0i, 1i, 1i)), _e3151);
                    let _e4013 = (_e3102 + ((_e4004.x + (_e3128.x * (_e4004.y + (_e3128.y * _e4004.z)))) * 4i));
                    let _e4020 = ((((((vec3<f32>(_e4004) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3091) * _e3065) * 2f) - _e3065) - _e3064);
                    let _e4026 = (dot((_e4020 * inverseSqrt(max(dot(_e4020, _e4020), 0.0000000001f))), _e3106) + 1f);
                    let _e4032 = (_e4013 + 3i);
                    let _e4036 = global_6.member[_e4032][1u];
                    let _e4041 = (((_e3464 * _e3134.z) * ((0.25f * (_e4026 * _e4026)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4036).y > 0.5f)));
                    let _e4044 = global_6.member[_e4013];
                    let _e4048 = global_6.member[(_e4013 + 1i)];
                    let _e4052 = global_6.member[(_e4013 + 2i)];
                    let _e4055 = global_6.member[_e4032];
                    let _e4057 = unpack2x16float(_e4044.x);
                    let _e4059 = unpack2x16float(_e4044.y);
                    let _e4061 = unpack2x16float(_e4044.z);
                    let _e4063 = unpack2x16float(_e4044.w);
                    let _e4065 = unpack2x16float(_e4048.x);
                    let _e4067 = unpack2x16float(_e4048.y);
                    let _e4069 = unpack2x16float(_e4048.z);
                    let _e4071 = unpack2x16float(_e4048.w);
                    let _e4073 = unpack2x16float(_e4052.x);
                    let _e4075 = unpack2x16float(_e4052.y);
                    let _e4077 = unpack2x16float(_e4052.z);
                    let _e4079 = unpack2x16float(_e4052.w);
                    let _e4081 = unpack2x16float(_e4055.x);
                    let _e4137 = ((((((((((vec3<f32>(_e4057.x, _e4057.y, _e4059.x) * 0.282095f) + (vec3<f32>(_e4059.y, _e4061.x, _e4061.y) * _e3135)) + (vec3<f32>(_e4063.x, _e4063.y, _e4065.x) * _e3136)) + (vec3<f32>(_e4065.y, _e4067.x, _e4067.y) * _e3137)) + (vec3<f32>(_e4069.x, _e4069.y, _e4071.x) * _e3139)) + (vec3<f32>(_e4071.y, _e4073.x, _e4073.y) * _e3141)) + (vec3<f32>(_e4075.x, _e4075.y, _e4077.x) * _e3145)) + (vec3<f32>(_e4077.y, _e4079.x, _e4079.y) * _e3146)) + (vec3<f32>(_e4081.x, _e4081.y, unpack2x16float(_e4055.y).x) * _e3150)) * _e4041);
                    let _e4144 = min((_e3132 + vec3<i32>(1i, 1i, 1i)), _e3151);
                    let _e4153 = (_e3102 + ((_e4144.x + (_e3128.x * (_e4144.y + (_e3128.y * _e4144.z)))) * 4i));
                    let _e4160 = ((((((vec3<f32>(_e4144) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3091) * _e3065) * 2f) - _e3065) - _e3064);
                    let _e4166 = (dot((_e4160 * inverseSqrt(max(dot(_e4160, _e4160), 0.0000000001f))), _e3106) + 1f);
                    let _e4172 = (_e4153 + 3i);
                    let _e4176 = global_6.member[_e4172][1u];
                    let _e4181 = (((_e3605 * _e3134.z) * ((0.25f * (_e4166 * _e4166)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4176).y > 0.5f)));
                    let _e4184 = global_6.member[_e4153];
                    let _e4188 = global_6.member[(_e4153 + 1i)];
                    let _e4192 = global_6.member[(_e4153 + 2i)];
                    let _e4195 = global_6.member[_e4172];
                    let _e4197 = unpack2x16float(_e4184.x);
                    let _e4199 = unpack2x16float(_e4184.y);
                    let _e4201 = unpack2x16float(_e4184.z);
                    let _e4203 = unpack2x16float(_e4184.w);
                    let _e4205 = unpack2x16float(_e4188.x);
                    let _e4207 = unpack2x16float(_e4188.y);
                    let _e4209 = unpack2x16float(_e4188.z);
                    let _e4211 = unpack2x16float(_e4188.w);
                    let _e4213 = unpack2x16float(_e4192.x);
                    let _e4215 = unpack2x16float(_e4192.y);
                    let _e4217 = unpack2x16float(_e4192.z);
                    let _e4219 = unpack2x16float(_e4192.w);
                    let _e4221 = unpack2x16float(_e4195.x);
                    let _e4277 = ((((((((((vec3<f32>(_e4197.x, _e4197.y, _e4199.x) * 0.282095f) + (vec3<f32>(_e4199.y, _e4201.x, _e4201.y) * _e3135)) + (vec3<f32>(_e4203.x, _e4203.y, _e4205.x) * _e3136)) + (vec3<f32>(_e4205.y, _e4207.x, _e4207.y) * _e3137)) + (vec3<f32>(_e4209.x, _e4209.y, _e4211.x) * _e3139)) + (vec3<f32>(_e4211.y, _e4213.x, _e4213.y) * _e3141)) + (vec3<f32>(_e4215.x, _e4215.y, _e4217.x) * _e3145)) + (vec3<f32>(_e4217.y, _e4219.x, _e4219.y) * _e3146)) + (vec3<f32>(_e4221.x, _e4221.y, unpack2x16float(_e4195.y).x) * _e3150)) * _e4181);
                    let _e4282 = (((((((vec4<f32>(_e3292.x, _e3292.y, _e3292.z, _e3196) + vec4<f32>(_e3433.x, _e3433.y, _e3433.z, _e3337)) + vec4<f32>(_e3575.x, _e3575.y, _e3575.z, _e3479)) + vec4<f32>(_e3716.x, _e3716.y, _e3716.z, _e3620)) + vec4<f32>(_e3857.x, _e3857.y, _e3857.z, _e3761)) + vec4<f32>(_e3997.x, _e3997.y, _e3997.z, _e3901)) + vec4<f32>(_e4137.x, _e4137.y, _e4137.z, _e4041)) + vec4<f32>(_e4277.x, _e4277.y, _e4277.z, _e4181));
                    phi_31430_ = _e3027;
                    if (_e4282.w > 0.00001f) {
                        phi_31430_ = mix(_e3027, ((max(_e4282.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e4282.w)) * _e3096.z), vec3(_e3084));
                    }
                    let _e4294 = phi_31430_;
                    phi_31429_ = _e4294;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4296 = phi_31429_;
                    phi_30664_ = _e4296;
                    phi_30663_ = (_e3029 + 1i);
                }
            }
            let _e4299 = local_57;
            phi_30813_ = (_e3016 + ((_e2922 * (_e4299 - _e3010)) * _e2919));
            let _e10511 = local_115;
            phi_30783_ = _e10511;
        }
        let _e4305 = phi_30813_;
        let _e4307 = phi_30783_;
        switch bitcast<i32>(0u) {
            default: {
                let _e4311 = global.member_35[0u];
                if (_e4311 < 0.5f) {
                    phi_30761_ = 1f;
                    phi_30742_ = vec3<f32>(0f, 0f, 0f);
                    phi_30733_ = 1f;
                    phi_30710_ = false;
                    break;
                }
                let _e4313 = i32(_e4311);
                let _e4316 = global.member_35[1u];
                let _e4317 = i32(_e4316);
                let _e4318 = (_e4313 * _e4317);
                let _e4321 = global.member_35[3u];
                let _e4324 = global_3;
                let _e4330 = global.member_35[2u];
                let _e4334 = f32((1i << bitcast<u32>(i32(_e4330))));
                let _e4336 = (vec2<f32>(vec2<i32>(_e4324.xy)) / vec2(_e4334));
                let _e4338 = vec2<i32>(floor(_e4336));
                let _e4340 = (_e4336 - vec2<f32>(_e4338));
                let _e4341 = length(_e2039);
                let _e4344 = fwidth(_e4341);
                phi_30676_ = 0f;
                phi_30673_ = vec3<f32>(0f, 0f, 0f);
                phi_30670_ = 0f;
                phi_30669_ = 0f;
                phi_30668_ = 0i;
                loop {
                    let _e4349 = phi_30676_;
                    let _e4351 = phi_30673_;
                    let _e4353 = phi_30670_;
                    let _e4355 = phi_30669_;
                    let _e4357 = phi_30668_;
                    local_58 = _e4355;
                    local_59 = _e4355;
                    local_60 = _e4353;
                    local_61 = _e4355;
                    local_62 = _e4355;
                    local_63 = _e4355;
                    local_64 = _e4351;
                    local_65 = _e4349;
                    local_66 = _e4355;
                    if (_e4357 < 4i) {
                        let _e4362 = vec2<i32>((_e4357 & 1i), (_e4357 >> bitcast<u32>(1i)));
                        let _e4367 = min((_e4338 + _e4362), vec2<i32>((_e4313 - 1i), (_e4317 - 1i)));
                        let _e4371 = ((_e4367.y * _e4313) + _e4367.x);
                        let _e4374 = global_5.member[_e4371];
                        if (abs((bitcast<f32>((_e4374 & 4294967040u)) - _e4341)) > (((0.01f * _e4341) + 0.01f) + ((1.5f * _e4344) * _e4334))) {
                            phi_31457_ = _e4349;
                            phi_31454_ = _e4351;
                            phi_31445_ = _e4353;
                            phi_31440_ = _e4355;
                            continue;
                        }
                        let _e4382 = mix((vec2<f32>(1f, 1f) - _e4340), _e4340, vec2<f32>(_e4362));
                        let _e4386 = max((_e4382.x * _e4382.y), 0.01f);
                        phi_31459_ = _e4349;
                        phi_31456_ = _e4351;
                        if ((i32((_e4321 + 0.5f)) & 2i) != 0i) {
                            let _e4398 = global_5.member[((2i * _e4318) + _e4371)];
                            let _e4423 = global_5.member[((3i * _e4318) + _e4371)];
                            phi_31459_ = (_e4349 + (_e4386 * bitcast<f32>(_e4423)));
                            phi_31456_ = (_e4351 + ((vec3<f32>(f32((_e4398 & 511u)), f32(((_e4398 >> bitcast<u32>(9i)) & 511u)), f32(((_e4398 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e4398 >> bitcast<u32>(27i))) - 24i)))) * _e4386));
                        }
                        let _e4428 = phi_31459_;
                        let _e4430 = phi_31456_;
                        phi_31457_ = _e4428;
                        phi_31454_ = _e4430;
                        phi_31445_ = (_e4353 + (_e4386 * f32((_e4374 & 255u))));
                        phi_31440_ = (_e4355 + _e4386);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4432 = phi_31457_;
                        let _e4434 = phi_31454_;
                        let _e4436 = phi_31445_;
                        let _e4438 = phi_31440_;
                        phi_30676_ = _e4432;
                        phi_30673_ = _e4434;
                        phi_30670_ = _e4436;
                        phi_30669_ = _e4438;
                        phi_30668_ = (_e4357 + 1i);
                    }
                }
                let _e4441 = local_58;
                if (_e4441 < 0.0001f) {
                    phi_30761_ = 1f;
                    phi_30742_ = vec3<f32>(0f, 0f, 0f);
                    phi_30733_ = 1f;
                    phi_30710_ = false;
                    break;
                }
                let _e4444 = local_59;
                let _e4447 = local_60;
                let _e4450 = local_61;
                let _e4452 = local_62;
                let _e4454 = local_63;
                let _e4457 = local_64;
                let _e4460 = local_65;
                let _e4462 = local_66;
                phi_30761_ = (_e4447 / (255f * _e4444));
                phi_30742_ = (_e4457 / vec3<f32>(_e4450, _e4452, _e4454));
                phi_30733_ = (_e4460 / _e4462);
                phi_30710_ = true;
                break;
            }
        }
        let _e4465 = phi_30761_;
        let _e4467 = phi_30742_;
        let _e4469 = phi_30733_;
        let _e4471 = phi_30710_;
        phi_30826_ = _e4305;
        if _e4471 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4475 = global.member_35[3u];
                    let _e4477 = i32((_e4475 + 0.5f));
                    if ((_e4477 & 1i) != 0i) {
                        phi_30793_ = max(vec3(_e4465), (((((((_e2922 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e4465) + ((_e2922 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e4465) + ((_e2922 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e4465));
                    } else {
                        phi_30793_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e4494 = phi_30793_;
                    let _e4495 = (_e4307 * _e4494);
                    if ((_e4477 & 2i) == 0i) {
                        phi_30794_ = _e4495;
                        break;
                    }
                    let _e4502 = global.member_36[1u];
                    phi_30794_ = mix(_e4495, (_e4467 + (_e4495 * _e4469)), vec3(_e4502));
                    break;
                }
            }
            let _e4506 = phi_30794_;
            phi_30826_ = (_e4305 + ((_e2922 * (_e4506 - _e4307)) * _e2919));
        }
        let _e4512 = phi_30826_;
        let _e4515 = global.member_13[3u];
        phi_30825_ = _e4512;
        if (_e4515 > 0.5f) {
            let _e4518 = global.member_11;
            let _e4523 = global.member_11[3u];
            let _e4525 = global_3;
            let _e4526 = _e4525.xy;
            let _e4528 = global.member_12;
            let _e4533 = global.member_13;
            let _e4536 = clamp(floor((_e4526 * _e4528.xy)), vec2<f32>(0f, 0f), (_e4533.xy - vec2<f32>(1f, 1f)));
            let _e4541 = global.member_12[2u];
            let _e4545 = global.member_12[3u];
            let _e4550 = global.member_13[2u];
            let _e4555 = global.member_13[1u];
            let _e4561 = global.member_13[0u];
            let _e4565 = u32(((((clamp(floor(((log2(max((dot(_e4518.xyz, _e2038) + _e4523), 0.000001f)) * _e4541) + _e4545)), 0f, (_e4550 - 1f)) * _e4555) + _e4536.y) * _e4561) + _e4536.x));
            let _e4572 = global_25.member[(_e4565 >> bitcast<u32>(2i))][(_e4565 & 3u)];
            let _e4573 = (_e4572 & 65535u);
            phi_30827_ = _e4512;
            phi_30823_ = _e4573;
            loop {
                let _e4577 = phi_30827_;
                let _e4579 = phi_30823_;
                local_119 = _e4577;
                if (_e4579 < (_e4573 + (_e4572 >> bitcast<u32>(16i)))) {
                    let _e4582 = (_e4579 / 3u);
                    let _e4589 = global_26.member[(_e4582 >> bitcast<u32>(2i))][(_e4582 & 3u)];
                    let _e4595 = ((_e4589 >> bitcast<u32>(((_e4579 - (_e4582 * 3u)) * 10u))) & 1023u);
                    let _e4598 = global_22.member[_e4595];
                    let _e4600 = (_e4598.xyz - _e2038);
                    let _e4601 = dot(_e4600, _e4600);
                    let _e4603 = (_e4601 * _e4598.w);
                    let _e4606 = clamp((1f - (_e4603 * _e4603)), 0f, 1f);
                    let _e4609 = (_e4600 * inverseSqrt(max(_e4601, 0.00000001f)));
                    let _e4612 = global_23.member[_e4595];
                    let _e4615 = global_24.member[_e4595];
                    let _e4623 = clamp(((dot(-(_e4609), _e4615.xyz) * _e4612.w) + _e4615.w), 0f, 1f);
                    let _e4630 = (_e4612.xyz * ((((_e4606 * _e4606) * _e4623) * _e4623) / max(_e4601, 0.0001f)));
                    phi_31310_ = _e4630;
                    if _e2048 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4634 = global.member_21[2u];
                                let _e4635 = u32(_e4634);
                                if (_e4595 < _e4635) {
                                    let _e4639 = global.member_26[_e4595];
                                    let _e4642 = global.member_15[_e4595];
                                    let _e4651 = (_e4639.z * max((_e4642 * vec4<f32>(_e2038.x, _e2038.y, _e2038.z, 1f)).w, 0f));
                                    let _e4654 = global.member_25[0u];
                                    let _e4660 = global.member_25[1u];
                                    let _e4663 = ((_e2038 + (_e2045 * (_e4651 * _e4654))) + (_e4609 * (_e4651 * _e4660)));
                                    let _e4668 = (_e4642 * vec4<f32>(_e4663.x, _e4663.y, _e4663.z, 1f));
                                    if (_e4668.w <= 0f) {
                                        phi_31247_ = 1f;
                                        break;
                                    }
                                    let _e4673 = (_e4668.xyz / vec3(_e4668.w));
                                    let _e4675 = (_e4673.x < 0f);
                                    phi_15094_ = _e4675;
                                    if !(_e4675) {
                                        phi_15094_ = (_e4673.x > 1f);
                                    }
                                    let _e4679 = phi_15094_;
                                    phi_15101_ = _e4679;
                                    if !(_e4679) {
                                        phi_15101_ = (_e4673.y < 0f);
                                    }
                                    let _e4684 = phi_15101_;
                                    phi_15108_ = _e4684;
                                    if !(_e4684) {
                                        phi_15108_ = (_e4673.y > 1f);
                                    }
                                    let _e4689 = phi_15108_;
                                    phi_15115_ = _e4689;
                                    if !(_e4689) {
                                        phi_15115_ = (_e4673.z > 1f);
                                    }
                                    let _e4694 = phi_15115_;
                                    if _e4694 {
                                        phi_31247_ = 1f;
                                        break;
                                    }
                                    let _e4697 = _e4639.xy;
                                    let _e4699 = global.member_23;
                                    let _e4700 = _e4699.zw;
                                    let _e4703 = global.member_25[3u];
                                    let _e4705 = (_e4697 + (_e4673.xy * _e4700));
                                    let _e4707 = global.member_22;
                                    let _e4708 = _e4707.xy;
                                    let _e4709 = (_e4708 * 0.5f);
                                    let _e4710 = (_e4697 + _e4709);
                                    let _e4712 = ((_e4697 + _e4700) - _e4709);
                                    let _e4717 = vec4<f32>(_e4710.x, _e4710.y, _e4712.x, _e4712.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4721 = global.member_25[2u];
                                            let _e4722 = i32(_e4721);
                                            if (_e4722 > 0i) {
                                                let _e4727 = global.member_10[3u];
                                                let _e4735 = (fract((52.982918f * fract(dot((_e4526 + vec2((5.588238f * _e4727))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_31246_ = vec2<f32>(cos(_e4735), sin(_e4735));
                                                phi_31244_ = 0f;
                                                phi_31243_ = 0f;
                                                phi_31242_ = 0i;
                                                loop {
                                                    let _e4742 = phi_31246_;
                                                    let _e4744 = phi_31244_;
                                                    let _e4746 = phi_31243_;
                                                    let _e4748 = phi_31242_;
                                                    local_67 = _e4746;
                                                    local_68 = _e4744;
                                                    if (_e4748 < _e4722) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4752 = ((f32(_e4748) + 0.5f) * (1f / f32(_e4722)));
                                                        let _e4756 = (1f - (0.5f * _e4752));
                                                        let _e4761 = clamp((_e4705 + ((_e4742 * sqrt(_e4752)) * (_e4708 * _e4703))), _e4717.xy, _e4717.zw);
                                                        let _e4766 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4761.x, _e4761.y, _e4673.z).xy, _e4673.z);
                                                        phi_31246_ = vec2<f32>(((_e4742.x * -0.7373688f) - (_e4742.y * 0.6754903f)), ((_e4742.x * 0.6754903f) + (_e4742.y * -0.7373688f)));
                                                        phi_31244_ = (_e4744 + _e4756);
                                                        phi_31243_ = (_e4746 + (_e4756 * _e4766));
                                                        phi_31242_ = (_e4748 + 1i);
                                                    }
                                                }
                                                let _e4781 = local_67;
                                                let _e4783 = local_68;
                                                phi_31245_ = (_e4781 / _e4783);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4788 = global.member_22[2u];
                                                    let _e4789 = i32(_e4788);
                                                    if (_e4789 <= 0i) {
                                                        let _e4793 = clamp(_e4705, _e4717.xy, _e4717.zw);
                                                        let _e4798 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4793.x, _e4793.y, _e4673.z).xy, _e4673.z);
                                                        phi_31241_ = _e4798;
                                                        break;
                                                    }
                                                    let _e4800 = ((_e4705 / _e4708) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4801 = floor(_e4800);
                                                    let _e4802 = (_e4800 - _e4801);
                                                    let _e4804 = (_e4789 == 1i);
                                                    if _e4804 {
                                                        let _e4805 = (_e4802 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4805);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4805);
                                                        let _e4811 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4802) / _e4811) - vec2<f32>(1f, 1f));
                                                        let _e4815 = local_16[1i];
                                                        local_17[1i] = ((_e4802 / _e4815) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4819 = (_e4802 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4819);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4819);
                                                        let _e4827 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4802 * 2f)) / _e4827) - vec2<f32>(2f, 2f));
                                                        let _e4832 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4802) / _e4832);
                                                        let _e4835 = local_16[2i];
                                                        local_17[2i] = ((_e4802 / _e4835) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4840 = select(3i, 2i, _e4804);
                                                    phi_31234_ = 0f;
                                                    phi_31231_ = 0i;
                                                    loop {
                                                        let _e4842 = phi_31234_;
                                                        let _e4844 = phi_31231_;
                                                        local_69 = _e4842;
                                                        if (_e4844 < _e4840) {
                                                            phi_31240_ = _e4842;
                                                            phi_31237_ = 0i;
                                                            loop {
                                                                let _e4847 = phi_31240_;
                                                                let _e4849 = phi_31237_;
                                                                local_117 = _e4847;
                                                                if (_e4849 < _e4840) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4853 = local_17[_e4849][0u];
                                                                    let _e4856 = local_17[_e4844][1u];
                                                                    let _e4862 = clamp((_e4708 * ((_e4801 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4853, _e4856))), _e4717.xy, _e4717.zw);
                                                                    let _e4865 = local_16[_e4849][0u];
                                                                    let _e4868 = local_16[_e4844][1u];
                                                                    let _e4874 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4862.x, _e4862.y, _e4673.z).xy, _e4673.z);
                                                                    phi_31240_ = (_e4847 + ((_e4865 * _e4868) * _e4874));
                                                                    phi_31237_ = (_e4849 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10555 = local_117;
                                                            phi_31234_ = _e10555;
                                                            phi_31231_ = (_e4844 + 1i);
                                                        }
                                                    }
                                                    let _e4880 = local_69;
                                                    phi_31241_ = (_e4880 * select(0.0069444445f, 0.0625f, _e4804));
                                                    break;
                                                }
                                            }
                                            let _e4883 = phi_31241_;
                                            phi_31245_ = _e4883;
                                            break;
                                        }
                                    }
                                    let _e4885 = phi_31245_;
                                    phi_31247_ = _e4885;
                                    break;
                                }
                                let _e4886 = (_e4595 - _e4635);
                                let _e4889 = global.member_21[3u];
                                if (_e4886 >= u32(_e4889)) {
                                    phi_31247_ = 1f;
                                    break;
                                }
                                let _e4894 = global.member_27[_e4886];
                                let _e4897 = global.member_28[_e4886];
                                let _e4899 = _e4894.xyz;
                                let _e4902 = (_e4894.w * length((_e2038 - _e4899)));
                                let _e4905 = global.member_25[0u];
                                let _e4911 = global.member_25[1u];
                                let _e4915 = (((_e2038 + (_e2045 * (_e4902 * _e4905))) + (_e4609 * (_e4902 * _e4911))) - _e4899);
                                let _e4916 = abs(_e4915);
                                let _e4919 = (_e4916.x >= _e4916.y);
                                phi_15187_ = _e4919;
                                if _e4919 {
                                    phi_15187_ = (_e4916.x >= _e4916.z);
                                }
                                let _e4923 = phi_15187_;
                                if _e4923 {
                                    phi_31213_ = select(1i, 0i, (_e4915.x > 0f));
                                    phi_31211_ = _e4916.x;
                                } else {
                                    let _e4928 = (_e4916.y >= _e4916.z);
                                    if _e4928 {
                                        phi_31214_ = select(3i, 2i, (_e4915.y > 0f));
                                    } else {
                                        phi_31214_ = select(5i, 4i, (_e4915.z > 0f));
                                    }
                                    let _e4936 = phi_31214_;
                                    phi_31213_ = _e4936;
                                    phi_31211_ = select(_e4916.z, _e4916.y, _e4928);
                                }
                                let _e4939 = phi_31213_;
                                let _e4941 = phi_31211_;
                                if (_e4941 <= 0f) {
                                    phi_31247_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4944 = local_18[_e4939];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4947 = local_19[_e4939];
                                let _e4952 = global.member_24[2u];
                                let _e4955 = (vec2<f32>(dot(_e4915, _e4944), dot(_e4915, _e4947)) / vec2((_e4941 * _e4952)));
                                let _e4959 = (_e4897.z + (_e4897.w / _e4941));
                                if (_e4959 > 1f) {
                                    phi_31247_ = 1f;
                                    break;
                                }
                                let _e4974 = global.member_24;
                                let _e4975 = _e4974.xy;
                                let _e4977 = (_e4897.xy + (vec2<f32>(f32((_e4939 - (i32(floor((f32(_e4939) / f32(3i)))) * 3i))), f32((_e4939 / 3i))) * _e4975));
                                let _e4987 = global.member_25[3u];
                                let _e4989 = (_e4977 + (vec2<f32>((0.5f + (0.5f * _e4955.x)), (0.5f - (0.5f * _e4955.y))) * _e4975));
                                let _e4991 = global.member_22;
                                let _e4992 = _e4991.xy;
                                let _e4993 = (_e4992 * 0.5f);
                                let _e4994 = (_e4977 + _e4993);
                                let _e4996 = ((_e4977 + _e4975) - _e4993);
                                let _e5001 = vec4<f32>(_e4994.x, _e4994.y, _e4996.x, _e4996.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e5005 = global.member_25[2u];
                                        let _e5006 = i32(_e5005);
                                        if (_e5006 > 0i) {
                                            let _e5011 = global.member_10[3u];
                                            let _e5019 = (fract((52.982918f * fract(dot((_e4526 + vec2((5.588238f * _e5011))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_31230_ = vec2<f32>(cos(_e5019), sin(_e5019));
                                            phi_31228_ = 0f;
                                            phi_31227_ = 0f;
                                            phi_31226_ = 0i;
                                            loop {
                                                let _e5026 = phi_31230_;
                                                let _e5028 = phi_31228_;
                                                let _e5030 = phi_31227_;
                                                let _e5032 = phi_31226_;
                                                local_70 = _e5030;
                                                local_71 = _e5028;
                                                if (_e5032 < _e5006) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e5036 = ((f32(_e5032) + 0.5f) * (1f / f32(_e5006)));
                                                    let _e5040 = (1f - (0.5f * _e5036));
                                                    let _e5045 = clamp((_e4989 + ((_e5026 * sqrt(_e5036)) * (_e4992 * _e4987))), _e5001.xy, _e5001.zw);
                                                    let _e5050 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5045.x, _e5045.y, _e4959).xy, _e4959);
                                                    phi_31230_ = vec2<f32>(((_e5026.x * -0.7373688f) - (_e5026.y * 0.6754903f)), ((_e5026.x * 0.6754903f) + (_e5026.y * -0.7373688f)));
                                                    phi_31228_ = (_e5028 + _e5040);
                                                    phi_31227_ = (_e5030 + (_e5040 * _e5050));
                                                    phi_31226_ = (_e5032 + 1i);
                                                }
                                            }
                                            let _e5065 = local_70;
                                            let _e5067 = local_71;
                                            phi_31229_ = (_e5065 / _e5067);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e5072 = global.member_22[2u];
                                                let _e5073 = i32(_e5072);
                                                if (_e5073 <= 0i) {
                                                    let _e5077 = clamp(_e4989, _e5001.xy, _e5001.zw);
                                                    let _e5082 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5077.x, _e5077.y, _e4959).xy, _e4959);
                                                    phi_31225_ = _e5082;
                                                    break;
                                                }
                                                let _e5084 = ((_e4989 / _e4992) + vec2<f32>(0.5f, 0.5f));
                                                let _e5085 = floor(_e5084);
                                                let _e5086 = (_e5084 - _e5085);
                                                let _e5088 = (_e5073 == 1i);
                                                if _e5088 {
                                                    let _e5089 = (_e5086 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e5089);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e5089);
                                                    let _e5095 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e5086) / _e5095) - vec2<f32>(1f, 1f));
                                                    let _e5099 = local_14[1i];
                                                    local_15[1i] = ((_e5086 / _e5099) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e5103 = (_e5086 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e5103);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e5103);
                                                    let _e5111 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e5086 * 2f)) / _e5111) - vec2<f32>(2f, 2f));
                                                    let _e5116 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e5086) / _e5116);
                                                    let _e5119 = local_14[2i];
                                                    local_15[2i] = ((_e5086 / _e5119) + vec2<f32>(2f, 2f));
                                                }
                                                let _e5124 = select(3i, 2i, _e5088);
                                                phi_31218_ = 0f;
                                                phi_31215_ = 0i;
                                                loop {
                                                    let _e5126 = phi_31218_;
                                                    let _e5128 = phi_31215_;
                                                    local_72 = _e5126;
                                                    if (_e5128 < _e5124) {
                                                        phi_31224_ = _e5126;
                                                        phi_31221_ = 0i;
                                                        loop {
                                                            let _e5131 = phi_31224_;
                                                            let _e5133 = phi_31221_;
                                                            local_118 = _e5131;
                                                            if (_e5133 < _e5124) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e5137 = local_15[_e5133][0u];
                                                                let _e5140 = local_15[_e5128][1u];
                                                                let _e5146 = clamp((_e4992 * ((_e5085 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5137, _e5140))), _e5001.xy, _e5001.zw);
                                                                let _e5149 = local_14[_e5133][0u];
                                                                let _e5152 = local_14[_e5128][1u];
                                                                let _e5158 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5146.x, _e5146.y, _e4959).xy, _e4959);
                                                                phi_31224_ = (_e5131 + ((_e5149 * _e5152) * _e5158));
                                                                phi_31221_ = (_e5133 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10574 = local_118;
                                                        phi_31218_ = _e10574;
                                                        phi_31215_ = (_e5128 + 1i);
                                                    }
                                                }
                                                let _e5164 = local_72;
                                                phi_31225_ = (_e5164 * select(0.0069444445f, 0.0625f, _e5088));
                                                break;
                                            }
                                        }
                                        let _e5167 = phi_31225_;
                                        phi_31229_ = _e5167;
                                        break;
                                    }
                                }
                                let _e5169 = phi_31229_;
                                phi_31247_ = _e5169;
                                break;
                            }
                        }
                        let _e5171 = phi_31247_;
                        phi_31310_ = (_e4630 * _e5171);
                    }
                    let _e5174 = phi_31310_;
                    let _e5175 = dot(_e2030, _e4609);
                    local_116 = (_e4577 + (((_e2922 * max(_e5175, 0f)) * _e5174) + (_e5174 * ((pow(max(dot(_e2030, normalize((_e4609 + _e2040))), 0f), _e2930) * _e2934) * step(0f, _e5175)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10541 = local_116;
                    phi_30827_ = _e10541;
                    phi_30823_ = (_e4579 + bitcast<u32>(1i));
                }
            }
            let _e10585 = local_119;
            phi_30825_ = _e10585;
        }
        let _e5193 = phi_30825_;
        phi_30829_ = _e2922;
        phi_30824_ = _e5193;
    } else {
        if _e372 {
            phi_29190_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e522.x > 0f) {
                let _e5198 = textureSampleGrad(global_33, global_12, _e520, _e518.xy, _e518.zw);
                phi_29190_ = (_e5198 * _e522.x);
            }
            let _e5201 = phi_29190_;
            phi_29204_ = _e5201;
            if (_e522.y > 0f) {
                let _e5206 = textureSampleGrad(global_33, global_12, _e516, _e514.xy, _e514.zw);
                phi_29204_ = (_e5201 + (_e5206 * _e522.y));
            }
            let _e5210 = phi_29204_;
            phi_29205_ = _e5210;
            if (_e522.z > 0f) {
                let _e5215 = textureSampleGrad(global_33, global_12, _e512, _e510.xy, _e510.zw);
                phi_29205_ = (_e5210 + (_e5215 * _e522.z));
            }
            let _e5219 = phi_29205_;
            phi_29206_ = _e5219;
        } else {
            let _e5220 = textureSample(global_33, global_12, _e368);
            phi_29206_ = _e5220;
        }
        let _e5222 = phi_29206_;
        let _e5225 = global_15.member_4[0u];
        let _e5229 = global_34[1u];
        let _e5231 = clamp(((_e5225 * _e5222.z) * _e5229), 0f, 1f);
        let _e5234 = global_15.member_4[1u];
        let _e5238 = global_34[0u];
        let _e5240 = clamp(((_e5234 * _e5222.y) * _e5238), 0.045f, 1f);
        phi_29395_ = _e5240;
        phi_29394_ = _e5231;
        if (_e972 > 0f) {
            phi_29395_ = mix(_e5240, max(_e970.x, 0.045f), _e972);
            phi_29394_ = mix(_e5231, _e970.y, _e972);
        }
        let _e5248 = phi_29395_;
        let _e5250 = phi_29394_;
        switch bitcast<i32>(0u) {
            default: {
                if ((_e2007 + _e2005) <= 0f) {
                    phi_29695_ = _e5248;
                    phi_29694_ = _e5250;
                    phi_29693_ = _e2825;
                    break;
                }
                let _e5259 = mix(1f, 0.2f, ((1f - _e5250) * clamp(((_e5248 - 0.5f) * 2.5f), 0f, 1f)));
                let _e5264 = (_e5248 * mix(1f, _e5259, (0.5f * _e2007)));
                phi_29695_ = clamp(mix(mix(mix(_e5264, min(_e5264, 0.3f), (_e2007 * 0.6f)), 0.03f, _e2003), 0.75f, _e2005), 0.045f, 1f);
                phi_29694_ = mix(mix(_e5250, 0f, _e2003), 0f, _e2005);
                phi_29693_ = ((_e2825 * mix(1f, _e5259, _e2007)) * mix(1f, 0.7f, _e2003));
                break;
            }
        }
        let _e5276 = phi_29695_;
        let _e5278 = phi_29694_;
        let _e5280 = phi_29693_;
        let _e5281 = (_e5276 * _e5276);
        let _e5283 = (_e5280 * (1f - _e5278));
        let _e5285 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e5280, vec3(_e5278));
        let _e5286 = (_e2021 > 0f);
        phi_29723_ = _e2030;
        if _e5286 {
            let _e5287 = dpdx(_e2038);
            let _e5288 = dpdy(_e2038);
            let _e5289 = cross(_e5287, _e5288);
            phi_29724_ = _e2030;
            if (dot(_e5289, _e5289) > 0.00000000000000000001f) {
                phi_29724_ = normalize(((normalize(_e5289) * select(1f, -1f, (dot(_e5289, _e2040) < 0f))) + (_e2030 - _e976)));
            }
            let _e5301 = phi_29724_;
            phi_29723_ = _e5301;
        }
        let _e5303 = phi_29723_;
        let _e5305 = max(dot(_e5303, _e2040), 0.0001f);
        let _e5308 = dot(_e5303, _e2034);
        let _e5309 = clamp(_e5308, 0f, 1f);
        let _e5311 = clamp(dot(_e5303, _e2042), 0f, 1f);
        let _e5313 = clamp(dot(_e2040, _e2042), 0f, 1f);
        phi_29728_ = _e5305;
        phi_29727_ = _e5313;
        if _e5286 {
            phi_29728_ = max(_e5305, 0.5f);
            phi_29727_ = max(_e5313, 0.5f);
        }
        let _e5317 = phi_29728_;
        let _e5319 = phi_29727_;
        let _e5322 = (vec3<f32>(1f, 1f, 1f) - _e5285);
        let _e5324 = (_e5285 + (_e5322 * pow((1f - _e5319), 5f)));
        let _e5325 = (_e5281 * _e5281);
        let _e5327 = (_e5325 - 1f);
        let _e5329 = (((_e5311 * _e5311) * _e5327) + 1f);
        let _e5334 = (1f - _e5325);
        let _e5337 = sqrt((((_e5317 * _e5317) * _e5334) + _e5325));
        let _e5356 = ((((((vec3<f32>(1f, 1f, 1f) - _e5324) * _e5283) * clamp(dot(_e2030, _e2034), 0f, 1f)) + (((_e5324 * ((_e5325 / ((3.1415927f * _e5329) * _e5329)) * (0.5f / max(((_e5309 * _e5337) + (_e5317 * sqrt((((_e5309 * _e5309) * _e5334) + _e5325)))), 0.00001f)))) * 3.1415927f) * _e5309)) * _e2832) * _e2823);
        phi_29858_ = _e5356;
        if _e5286 {
            phi_29858_ = (_e5356 + (((((_e5283 * _e2832) * _e2823) * _e2021) * clamp(-(_e5308), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e2040), _e2034), 0f, 1f), 3f)))));
        }
        let _e5372 = phi_29858_;
        let _e5375 = global.member_29[0u];
        let _e5376 = (_e5375 > 0.5f);
        if _e5376 {
            let _e5381 = textureSample(global_13, global_14, (((vec2<f32>(_e5317, _e5276) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e5384 = global.member_29;
            let _e5391 = ((_e5384.z * _e2030.x) - (_e5384.w * _e2030.z));
            let _e5395 = ((_e5384.w * _e2030.x) + (_e5384.z * _e2030.z));
            let _e5399 = (1.092548f * _e5391);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e2030.y), (0.488603f * _e5395), (0.488603f * _e5391), (_e5399 * _e2030.y), ((1.092548f * _e2030.y) * _e5395), (0.315392f * (((3f * _e5395) * _e5395) - 1f)), (_e5399 * _e5395), (0.546274f * ((_e5391 * _e5391) - (_e2030.y * _e2030.y))));
            phi_29761_ = vec3<f32>(0f, 0f, 0f);
            phi_29760_ = 0i;
            loop {
                let _e5414 = phi_29761_;
                let _e5416 = phi_29760_;
                local_73 = _e5414;
                if (_e5416 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5420 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e5416, 0i)), 0i);
                    let _e5423 = local_13[_e5416];
                    phi_29761_ = (_e5414 + (_e5420.xyz * _e5423));
                    phi_29760_ = (_e5416 + 1i);
                }
            }
            let _e5428 = local_73;
            let _e5432 = global.member_29[1u];
            let _e5435 = reflect(-(_e2040), _e5303);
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
            phi_29764_ = _e5465;
            if (_e5465 < 0i) {
                phi_29764_ = (_e5465 + _e5457.z);
            }
            let _e5472 = phi_29764_;
            phi_29765_ = _e5472;
            if (_e5472 >= _e5457.z) {
                phi_29765_ = (_e5472 - _e5457.z);
            }
            let _e5477 = phi_29765_;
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
            phi_29771_ = _e5520;
            if (_e5520 < 0i) {
                phi_29771_ = (_e5520 + _e5512.z);
            }
            let _e5527 = phi_29771_;
            phi_29772_ = _e5527;
            if (_e5527 >= _e5512.z) {
                phi_29772_ = (_e5527 - _e5512.z);
            }
            let _e5532 = phi_29772_;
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
            phi_29815_ = (max(_e5428, vec3<f32>(0f, 0f, 0f)) * _e5432);
            phi_29803_ = _e5381.xy;
            phi_29779_ = (mix(mix(mix(_e5489.xyz, _e5493.xyz, _e5504), mix(_e5497.xyz, _e5501.xyz, _e5504), vec3(_e5463.y)), mix(mix(_e5544.xyz, _e5548.xyz, _e5559), mix(_e5552.xyz, _e5556.xyz, _e5559), vec3(_e5518.y)), vec3((_e5453 - f32(_e5455)))) * _e5432);
        } else {
            let _e5571 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e5276) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e5584 = global.member_9;
            let _e5585 = _e5584.xyz;
            let _e5587 = global.member_8;
            let _e5588 = _e5587.xyz;
            let _e5596 = global.member_8[3u];
            let _e5597 = (mix(_e5585, _e5588, vec3(((_e2030.y * 0.5f) + 0.5f))) * _e5596);
            phi_29815_ = _e5597;
            phi_29803_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e5571.x * _e5571.x), exp2((-9.28f * _e5317))) * _e5571.x) + _e5571.y)) + _e5571.zw);
            phi_29779_ = mix((mix(_e5585, _e5588, vec3(((reflect(-(_e2040), _e5303).y * 0.5f) + 0.5f))) * _e5596), _e5597, vec3(_e5276));
        }
        let _e5609 = phi_29815_;
        let _e5611 = phi_29803_;
        let _e5613 = phi_29779_;
        phi_6596_ = _e2833;
        if _e2833 {
            let _e5616 = global.member_33[2u];
            phi_6596_ = (_e5616 > 0.5f);
        }
        let _e5619 = phi_6596_;
        phi_29824_ = _e5613;
        if _e5619 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5622 = global.member_31;
                    let _e5623 = _e5622.xyz;
                    let _e5626 = global.member_33[0u];
                    let _e5631 = global.member_31[3u];
                    let _e5640 = global.member_32[1u];
                    let _e5646 = global.member_32[0u];
                    let _e5649 = (((_e5646 * (1f - smoothstep((_e5626 * 0.5f), _e5626, abs((dot(_e5623, _e2038) - _e5631))))) * smoothstep(0.5f, 0.9f, dot(_e2045, _e5623))) * (1f - smoothstep((_e5640 * 0.5f), _e5640, _e5276)));
                    if (_e5649 <= 0f) {
                        phi_29800_ = _e5613;
                        break;
                    }
                    let _e5656 = global.member_32[3u];
                    let _e5658 = (_e2038 + ((_e2030 - (_e5623 * dot(_e2030, _e5623))) * _e5656));
                    let _e5660 = global.member_30;
                    let _e5665 = (_e5660 * vec4<f32>(_e5658.x, _e5658.y, _e5658.z, 1f));
                    let _e5677 = global.member_32[2u];
                    phi_29799_ = 0f;
                    phi_29798_ = vec3<f32>(0f, 0f, 0f);
                    phi_29797_ = 0i;
                    loop {
                        let _e5680 = phi_29799_;
                        let _e5682 = phi_29798_;
                        let _e5684 = phi_29797_;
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
                            phi_29799_ = (_e5680 + (_e5708.w * _e5706));
                            phi_29798_ = (_e5682 + ((_e5709 / (vec3<f32>(1f, 1f, 1f) - min(_e5709, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e5706));
                            phi_29797_ = (_e5684 + 1i);
                        }
                    }
                    let _e5720 = local_74;
                    let _e5723 = local_75;
                    phi_29800_ = mix(_e5613, ((_e5720 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e5613 * (1f - (_e5723 * 0.083333336f)))), vec3(_e5649));
                    break;
                }
            }
            let _e5731 = phi_29800_;
            phi_29824_ = _e5731;
        }
        let _e5733 = phi_29824_;
        let _e5738 = ((_e5285 * _e5611.x) + vec3(_e5611.y));
        let _e5740 = ((vec3<f32>(1f, 1f, 1f) - _e5738) * _e5283);
        let _e5745 = (_e5372 + (((_e5740 * _e5609) + (_e5738 * _e5733)) * _e2919));
        let _e5748 = global.member_34[0u];
        let _e5751 = global.member_34[1u];
        phi_30408_ = _e5745;
        phi_30353_ = _e5733;
        phi_30300_ = _e5609;
        if ((_e5748 + _e5751) > 0.5f) {
            if (_e5751 > 0.5f) {
                phi_29865_ = _e5609;
                phi_29864_ = 0i;
                loop {
                    let _e5758 = phi_29865_;
                    let _e5760 = phi_29864_;
                    local_120 = _e5758;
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
                        let _e5795 = vec3<f32>((dot(_e5783, _e2038) + _e5772.w), (dot(_e5787, _e2038) + _e5777.w), (dot(_e5791, _e2038) + _e5782.w));
                        let _e5796 = _e5768.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5800 = (_e5796 - abs(_e5795));
                                let _e5805 = min(_e5800.x, min(_e5800.y, _e5800.z));
                                if (_e5805 <= 0f) {
                                    phi_30647_ = 0f;
                                    break;
                                }
                                if (_e5768.w <= 0f) {
                                    phi_30647_ = 1f;
                                    break;
                                }
                                let _e5809 = min((_e5805 / _e5768.w), 1f);
                                phi_30647_ = ((_e5809 * _e5809) * (3f - (2f * _e5809)));
                                break;
                            }
                        }
                        let _e5815 = phi_30647_;
                        if (_e5815 <= 0f) {
                            phi_31373_ = _e5758;
                            continue;
                        }
                        let _e5820 = global_6.member[(_e5763 + 4i)];
                        let _e5822 = bitcast<vec4<f32>>(_e5820).xyz;
                        let _e5826 = global_6.member[(_e5763 + 5i)];
                        let _e5827 = bitcast<vec4<f32>>(_e5826);
                        let _e5832 = global_6.member[(_e5763 + 6i)][0u];
                        let _e5833 = bitcast<i32>(_e5832);
                        let _e5834 = dot(_e5783, _e2030);
                        let _e5835 = dot(_e5787, _e2030);
                        let _e5836 = dot(_e5791, _e2030);
                        let _e5837 = vec3<f32>(_e5834, _e5835, _e5836);
                        let _e5843 = ((_e2038 + (_e2030 * _e5827.x)) + (_e2040 * _e5827.y));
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
                        phi_31374_ = _e5758;
                        if (_e7013.w > 0.00001f) {
                            phi_31374_ = mix(_e5758, ((max(_e7013.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7013.w)) * _e5827.z), vec3(_e5815));
                        }
                        let _e7025 = phi_31374_;
                        phi_31373_ = _e7025;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7027 = phi_31373_;
                        phi_29865_ = _e7027;
                        phi_29864_ = (_e5760 + 1i);
                    }
                }
                let _e10625 = local_120;
                phi_29866_ = _e10625;
            } else {
                phi_29866_ = _e5609;
            }
            let _e7030 = phi_29866_;
            phi_30094_ = _e5733;
            if (_e5748 > 0.5f) {
                if _e5376 {
                    let _e7033 = reflect(-(_e2040), _e5303);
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
                    phi_29889_ = _e7067;
                    if (_e7067 < 0i) {
                        phi_29889_ = (_e7067 + _e7059.z);
                    }
                    let _e7074 = phi_29889_;
                    phi_29890_ = _e7074;
                    if (_e7074 >= _e7059.z) {
                        phi_29890_ = (_e7074 - _e7059.z);
                    }
                    let _e7079 = phi_29890_;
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
                    phi_29896_ = _e7122;
                    if (_e7122 < 0i) {
                        phi_29896_ = (_e7122 + _e7114.z);
                    }
                    let _e7129 = phi_29896_;
                    phi_29897_ = _e7129;
                    if (_e7129 >= _e7114.z) {
                        phi_29897_ = (_e7129 - _e7114.z);
                    }
                    let _e7134 = phi_29897_;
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
                    phi_29903_ = (mix(mix(mix(_e7091.xyz, _e7095.xyz, _e7106), mix(_e7099.xyz, _e7103.xyz, _e7106), vec3(_e7065.y)), mix(mix(_e7146.xyz, _e7150.xyz, _e7161), mix(_e7154.xyz, _e7158.xyz, _e7161), vec3(_e7120.y)), vec3((_e7055 - f32(_e7057)))) * _e7173);
                } else {
                    let _e7178 = global.member_9;
                    let _e7181 = global.member_8;
                    let _e7190 = global.member_8[3u];
                    phi_29903_ = mix((mix(_e7178.xyz, _e7181.xyz, vec3(((reflect(-(_e2040), _e5303).y * 0.5f) + 0.5f))) * _e7190), _e5609, vec3(_e5276));
                }
                let _e7195 = phi_29903_;
                let _e7197 = reflect(-(_e2040), _e5303);
                phi_29985_ = vec3<f32>(0f, 0f, 0f);
                phi_29919_ = 0f;
                phi_29918_ = 0i;
                loop {
                    let _e7200 = phi_29985_;
                    let _e7202 = phi_29919_;
                    let _e7204 = phi_29918_;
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
                        let _e7234 = vec3<f32>((dot(_e7222, _e2038) + _e7211.w), (dot(_e7226, _e2038) + _e7216.w), (dot(_e7230, _e2038) + _e7221.w));
                        let _e7238 = global_6.member[(_e7207 + 3i)];
                        let _e7239 = bitcast<vec4<f32>>(_e7238);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7244 = (_e7239.xyz - abs(_e7234));
                                let _e7249 = min(_e7244.x, min(_e7244.y, _e7244.z));
                                if (_e7249 <= 0f) {
                                    phi_29920_ = 0f;
                                    break;
                                }
                                if (_e7239.w <= 0f) {
                                    phi_29920_ = 1f;
                                    break;
                                }
                                let _e7253 = min((_e7249 / _e7239.w), 1f);
                                phi_29920_ = ((_e7253 * _e7253) * (3f - (2f * _e7253)));
                                break;
                            }
                        }
                        let _e7259 = phi_29920_;
                        if (_e7259 <= 0f) {
                            phi_31388_ = _e7200;
                            phi_31387_ = _e7202;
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
                                phi_29921_ = normalize(_e7297);
                            } else {
                                phi_29921_ = _e7274;
                            }
                            let _e7302 = phi_29921_;
                            phi_29922_ = _e7302;
                        } else {
                            phi_29922_ = _e7274;
                        }
                        let _e7304 = phi_29922_;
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
                        phi_29923_ = _e7336;
                        if (_e7336 < 0i) {
                            phi_29923_ = (_e7336 + _e7326.y);
                        }
                        let _e7343 = phi_29923_;
                        phi_29924_ = _e7343;
                        if (_e7343 >= _e7326.y) {
                            phi_29924_ = (_e7343 - _e7326.y);
                        }
                        let _e7348 = phi_29924_;
                        let _e7349 = (_e7348 + 1i);
                        let _e7351 = select(_e7349, 0i, (_e7349 == _e7326.y));
                        let _e7358 = (_e7328 + (max(_e7338, 0i) * _e7326.y));
                        let _e7359 = (_e7358 + _e7348);
                        let _e7364 = global_6.member[(_e7359 >> bitcast<u32>(1i))];
                        if ((_e7359 & 1i) == 0i) {
                            phi_29930_ = _e7364.xy;
                        } else {
                            phi_29930_ = _e7364.zw;
                        }
                        let _e7370 = phi_29930_;
                        let _e7372 = unpack2x16float(_e7370.x);
                        let _e7379 = (_e7358 + _e7351);
                        let _e7384 = global_6.member[(_e7379 >> bitcast<u32>(1i))];
                        if ((_e7379 & 1i) == 0i) {
                            phi_29932_ = _e7384.xy;
                        } else {
                            phi_29932_ = _e7384.zw;
                        }
                        let _e7390 = phi_29932_;
                        let _e7392 = unpack2x16float(_e7390.x);
                        let _e7400 = (_e7328 + (min((_e7338 + 1i), (_e7326.z - 1i)) * _e7326.y));
                        let _e7401 = (_e7400 + _e7348);
                        let _e7406 = global_6.member[(_e7401 >> bitcast<u32>(1i))];
                        if ((_e7401 & 1i) == 0i) {
                            phi_29935_ = _e7406.xy;
                        } else {
                            phi_29935_ = _e7406.zw;
                        }
                        let _e7412 = phi_29935_;
                        let _e7414 = unpack2x16float(_e7412.x);
                        let _e7421 = (_e7400 + _e7351);
                        let _e7426 = global_6.member[(_e7421 >> bitcast<u32>(1i))];
                        if ((_e7421 & 1i) == 0i) {
                            phi_29936_ = _e7426.xy;
                        } else {
                            phi_29936_ = _e7426.zw;
                        }
                        let _e7432 = phi_29936_;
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
                        phi_29937_ = _e7460;
                        if (_e7460 < 0i) {
                            phi_29937_ = (_e7460 + _e7450.y);
                        }
                        let _e7467 = phi_29937_;
                        phi_29938_ = _e7467;
                        if (_e7467 >= _e7450.y) {
                            phi_29938_ = (_e7467 - _e7450.y);
                        }
                        let _e7472 = phi_29938_;
                        let _e7473 = (_e7472 + 1i);
                        let _e7475 = select(_e7473, 0i, (_e7473 == _e7450.y));
                        let _e7482 = (_e7452 + (max(_e7462, 0i) * _e7450.y));
                        let _e7483 = (_e7482 + _e7472);
                        let _e7488 = global_6.member[(_e7483 >> bitcast<u32>(1i))];
                        if ((_e7483 & 1i) == 0i) {
                            phi_29944_ = _e7488.xy;
                        } else {
                            phi_29944_ = _e7488.zw;
                        }
                        let _e7494 = phi_29944_;
                        let _e7496 = unpack2x16float(_e7494.x);
                        let _e7503 = (_e7482 + _e7475);
                        let _e7508 = global_6.member[(_e7503 >> bitcast<u32>(1i))];
                        if ((_e7503 & 1i) == 0i) {
                            phi_29946_ = _e7508.xy;
                        } else {
                            phi_29946_ = _e7508.zw;
                        }
                        let _e7514 = phi_29946_;
                        let _e7516 = unpack2x16float(_e7514.x);
                        let _e7524 = (_e7452 + (min((_e7462 + 1i), (_e7450.z - 1i)) * _e7450.y));
                        let _e7525 = (_e7524 + _e7472);
                        let _e7530 = global_6.member[(_e7525 >> bitcast<u32>(1i))];
                        if ((_e7525 & 1i) == 0i) {
                            phi_29949_ = _e7530.xy;
                        } else {
                            phi_29949_ = _e7530.zw;
                        }
                        let _e7536 = phi_29949_;
                        let _e7538 = unpack2x16float(_e7536.x);
                        let _e7545 = (_e7524 + _e7475);
                        let _e7550 = global_6.member[(_e7545 >> bitcast<u32>(1i))];
                        if ((_e7545 & 1i) == 0i) {
                            phi_29950_ = _e7550.xy;
                        } else {
                            phi_29950_ = _e7550.zw;
                        }
                        let _e7556 = phi_29950_;
                        let _e7558 = unpack2x16float(_e7556.x);
                        let _e7566 = vec3(_e7458.x);
                        let _e7579 = (_e7259 * (1f - _e7202));
                        phi_31388_ = (_e7200 + ((mix(mix(mix(vec3<f32>(_e7372.x, _e7372.y, unpack2x16float(_e7370.y).x), vec3<f32>(_e7392.x, _e7392.y, unpack2x16float(_e7390.y).x), _e7442), mix(vec3<f32>(_e7414.x, _e7414.y, unpack2x16float(_e7412.y).x), vec3<f32>(_e7434.x, _e7434.y, unpack2x16float(_e7432.y).x), _e7442), vec3(_e7334.y)), mix(mix(vec3<f32>(_e7496.x, _e7496.y, unpack2x16float(_e7494.y).x), vec3<f32>(_e7516.x, _e7516.y, unpack2x16float(_e7514.y).x), _e7566), mix(vec3<f32>(_e7538.x, _e7538.y, unpack2x16float(_e7536.y).x), vec3<f32>(_e7558.x, _e7558.y, unpack2x16float(_e7556.y).x), _e7566), vec3(_e7458.y)), vec3((_e7322 - f32(_e7324)))) * _e7270.w) * _e7579));
                        phi_31387_ = (_e7202 + _e7579);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7584 = phi_31388_;
                        let _e7586 = phi_31387_;
                        phi_29985_ = _e7584;
                        phi_29919_ = _e7586;
                        phi_29918_ = (_e7204 + 1i);
                    }
                }
                let _e7589 = local_76;
                let _e7593 = local_77;
                let _e7594 = (_e7593 + (_e7195 * (1f - _e7589)));
                phi_6718_ = _e2833;
                if _e2833 {
                    let _e7597 = global.member_33[2u];
                    phi_6718_ = (_e7597 > 0.5f);
                }
                let _e7600 = phi_6718_;
                phi_30095_ = _e7594;
                if _e7600 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7603 = global.member_31;
                            let _e7604 = _e7603.xyz;
                            let _e7607 = global.member_33[0u];
                            let _e7612 = global.member_31[3u];
                            let _e7621 = global.member_32[1u];
                            let _e7627 = global.member_32[0u];
                            let _e7630 = (((_e7627 * (1f - smoothstep((_e7607 * 0.5f), _e7607, abs((dot(_e7604, _e2038) - _e7612))))) * smoothstep(0.5f, 0.9f, dot(_e2045, _e7604))) * (1f - smoothstep((_e7621 * 0.5f), _e7621, _e5276)));
                            if (_e7630 <= 0f) {
                                phi_30061_ = _e7594;
                                break;
                            }
                            let _e7637 = global.member_32[3u];
                            let _e7639 = (_e2038 + ((_e2030 - (_e7604 * dot(_e2030, _e7604))) * _e7637));
                            let _e7641 = global.member_30;
                            let _e7646 = (_e7641 * vec4<f32>(_e7639.x, _e7639.y, _e7639.z, 1f));
                            let _e7658 = global.member_32[2u];
                            phi_30060_ = 0f;
                            phi_30059_ = vec3<f32>(0f, 0f, 0f);
                            phi_30058_ = 0i;
                            loop {
                                let _e7661 = phi_30060_;
                                let _e7663 = phi_30059_;
                                let _e7665 = phi_30058_;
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
                                    phi_30060_ = (_e7661 + (_e7689.w * _e7687));
                                    phi_30059_ = (_e7663 + ((_e7690 / (vec3<f32>(1f, 1f, 1f) - min(_e7690, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e7687));
                                    phi_30058_ = (_e7665 + 1i);
                                }
                            }
                            let _e7701 = local_78;
                            let _e7704 = local_79;
                            phi_30061_ = mix(_e7594, ((_e7701 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e7594 * (1f - (_e7704 * 0.083333336f)))), vec3(_e7630));
                            break;
                        }
                    }
                    let _e7712 = phi_30061_;
                    phi_30095_ = _e7712;
                }
                let _e7714 = phi_30095_;
                phi_30094_ = _e7714;
            }
            let _e7716 = phi_30094_;
            phi_30408_ = (_e5745 + (((_e5740 * (_e7030 - _e5609)) + (_e5738 * (_e7716 - _e5733))) * _e2919));
            phi_30353_ = _e7716;
            phi_30300_ = _e7030;
        }
        let _e7725 = phi_30408_;
        let _e7727 = phi_30353_;
        let _e7729 = phi_30300_;
        switch bitcast<i32>(0u) {
            default: {
                let _e7733 = global.member_35[0u];
                if (_e7733 < 0.5f) {
                    phi_30289_ = 1f;
                    phi_30279_ = vec3<f32>(0f, 1f, 0f);
                    phi_30270_ = vec3<f32>(0f, 0f, 0f);
                    phi_30261_ = 1f;
                    phi_30253_ = vec3<f32>(0f, 0f, 0f);
                    phi_30246_ = vec3<f32>(0f, 0f, 0f);
                    phi_30239_ = vec2<f32>(0f, 0f);
                    phi_30238_ = false;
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
                let _e7763 = length(_e2039);
                let _e7766 = fwidth(_e7763);
                phi_30213_ = vec3<f32>(0f, 0f, 0f);
                phi_30208_ = vec3<f32>(0f, 0f, 0f);
                phi_30206_ = vec2<f32>(0f, 0f);
                phi_30204_ = 0f;
                phi_30201_ = vec3<f32>(0f, 0f, 0f);
                phi_30199_ = vec3<f32>(0f, 0f, 0f);
                phi_30198_ = 0f;
                phi_30197_ = 0f;
                phi_30196_ = 0i;
                loop {
                    let _e7771 = phi_30213_;
                    let _e7773 = phi_30208_;
                    let _e7775 = phi_30206_;
                    let _e7777 = phi_30204_;
                    let _e7779 = phi_30201_;
                    let _e7781 = phi_30199_;
                    let _e7783 = phi_30198_;
                    let _e7785 = phi_30197_;
                    let _e7787 = phi_30196_;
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
                            phi_31422_ = _e7771;
                            phi_31420_ = _e7773;
                            phi_31418_ = _e7775;
                            phi_31415_ = _e7777;
                            phi_31412_ = _e7779;
                            phi_31408_ = _e7781;
                            phi_31403_ = _e7783;
                            phi_31398_ = _e7785;
                            continue;
                        }
                        let _e7812 = mix((vec2<f32>(1f, 1f) - _e7762), _e7762, vec2<f32>(_e7792));
                        let _e7816 = max((_e7812.x * _e7812.y), 0.01f);
                        phi_31411_ = _e7781;
                        if ((_e7745 & 1i) != 0i) {
                            let _e7827 = global_5.member[(_e7740 + _e7801)];
                            let _e7828 = unpack2x16snorm(_e7827);
                            let _e7834 = ((1f - abs(_e7828.x)) - abs(_e7828.y));
                            let _e7835 = vec3<f32>(_e7828.x, _e7828.y, _e7834);
                            phi_30218_ = _e7835;
                            if (_e7834 < 0f) {
                                let _e7845 = ((vec2<f32>(1f, 1f) - abs(_e7835.yx)) * vec2<f32>(select(-1f, 1f, (_e7828.x >= 0f)), select(-1f, 1f, (_e7828.y >= 0f))));
                                let _e7850 = vec3<f32>(_e7845.x, _e7835.y, _e7835.z);
                                phi_30218_ = vec3<f32>(_e7850.x, _e7845.y, _e7850.z);
                            }
                            let _e7857 = phi_30218_;
                            phi_31411_ = (_e7781 + (normalize(_e7857) * _e7816));
                        }
                        let _e7862 = phi_31411_;
                        phi_31417_ = _e7777;
                        phi_31414_ = _e7779;
                        if ((_e7745 & 2i) != 0i) {
                            let _e7869 = global_5.member[((2i * _e7740) + _e7801)];
                            let _e7894 = global_5.member[((3i * _e7740) + _e7801)];
                            phi_31417_ = (_e7777 + (_e7816 * bitcast<f32>(_e7894)));
                            phi_31414_ = (_e7779 + ((vec3<f32>(f32((_e7869 & 511u)), f32(((_e7869 >> bitcast<u32>(9i)) & 511u)), f32(((_e7869 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7869 >> bitcast<u32>(27i))) - 24i)))) * _e7816));
                        }
                        let _e7899 = phi_31417_;
                        let _e7901 = phi_31414_;
                        phi_31423_ = _e7771;
                        phi_31421_ = _e7773;
                        phi_31419_ = _e7775;
                        if ((_e7745 & 4i) != 0i) {
                            let _e7908 = global_5.member[((5i * _e7740) + _e7801)];
                            let _e7909 = unpack2x16float(_e7908);
                            let _e7916 = global_5.member[((4i * _e7740) + _e7801)];
                            let _e7943 = global_5.member[((6i * _e7740) + _e7801)];
                            phi_31423_ = (_e7771 + ((vec3<f32>(f32((_e7943 & 511u)), f32(((_e7943 >> bitcast<u32>(9i)) & 511u)), f32(((_e7943 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7943 >> bitcast<u32>(27i))) - 24i)))) * (_e7816 * _e7909.y)));
                            phi_31421_ = (_e7773 + ((vec3<f32>(f32((_e7916 & 511u)), f32(((_e7916 >> bitcast<u32>(9i)) & 511u)), f32(((_e7916 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7916 >> bitcast<u32>(27i))) - 24i)))) * (_e7816 * _e7909.x)));
                            phi_31419_ = (_e7775 + (_e7909 * _e7816));
                        }
                        let _e7967 = phi_31423_;
                        let _e7969 = phi_31421_;
                        let _e7971 = phi_31419_;
                        phi_31422_ = _e7967;
                        phi_31420_ = _e7969;
                        phi_31418_ = _e7971;
                        phi_31415_ = _e7899;
                        phi_31412_ = _e7901;
                        phi_31408_ = _e7862;
                        phi_31403_ = (_e7783 + (_e7816 * f32((_e7804 & 255u))));
                        phi_31398_ = (_e7785 + _e7816);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7973 = phi_31422_;
                        let _e7975 = phi_31420_;
                        let _e7977 = phi_31418_;
                        let _e7979 = phi_31415_;
                        let _e7981 = phi_31412_;
                        let _e7983 = phi_31408_;
                        let _e7985 = phi_31403_;
                        let _e7987 = phi_31398_;
                        phi_30213_ = _e7973;
                        phi_30208_ = _e7975;
                        phi_30206_ = _e7977;
                        phi_30204_ = _e7979;
                        phi_30201_ = _e7981;
                        phi_30199_ = _e7983;
                        phi_30198_ = _e7985;
                        phi_30197_ = _e7987;
                        phi_30196_ = (_e7787 + 1i);
                    }
                }
                let _e7990 = local_80;
                if (_e7990 < 0.0001f) {
                    phi_30289_ = 1f;
                    phi_30279_ = vec3<f32>(0f, 1f, 0f);
                    phi_30270_ = vec3<f32>(0f, 0f, 0f);
                    phi_30261_ = 1f;
                    phi_30253_ = vec3<f32>(0f, 0f, 0f);
                    phi_30246_ = vec3<f32>(0f, 0f, 0f);
                    phi_30239_ = vec2<f32>(0f, 0f);
                    phi_30238_ = false;
                    break;
                }
                let _e7993 = local_81;
                let _e7996 = local_82;
                let _e7999 = local_83;
                let _e8001 = local_84;
                phi_30288_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e7999, _e8001) > 0.00000001f) {
                    let _e8005 = local_85;
                    phi_30288_ = normalize(_e8005);
                }
                let _e8008 = phi_30288_;
                let _e8010 = local_86;
                let _e8012 = local_87;
                let _e8014 = local_88;
                let _e8017 = local_89;
                let _e8020 = local_90;
                let _e8022 = local_91;
                let _e8025 = local_92;
                if (_e8025.x > 0.00001f) {
                    let _e8030 = local_93;
                    phi_30209_ = (_e8030 / vec3(_e8025.x));
                } else {
                    phi_30209_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8033 = phi_30209_;
                let _e8035 = local_94;
                if (_e8035.y > 0.00001f) {
                    let _e8040 = local_95;
                    phi_30214_ = (_e8040 / vec3(_e8035.y));
                } else {
                    phi_30214_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8043 = phi_30214_;
                let _e8045 = local_96;
                let _e8047 = local_97;
                let _e8050 = local_98;
                phi_30289_ = (_e7996 / (255f * _e7993));
                phi_30279_ = _e8008;
                phi_30270_ = (_e8017 / vec3<f32>(_e8010, _e8012, _e8014));
                phi_30261_ = (_e8020 / _e8022);
                phi_30253_ = _e8033;
                phi_30246_ = _e8043;
                phi_30239_ = (_e8050 / vec2<f32>(_e8045, _e8047));
                phi_30238_ = true;
                break;
            }
        }
        let _e8053 = phi_30289_;
        let _e8055 = phi_30279_;
        let _e8057 = phi_30270_;
        let _e8059 = phi_30261_;
        let _e8061 = phi_30253_;
        let _e8063 = phi_30246_;
        let _e8065 = phi_30239_;
        let _e8067 = phi_30238_;
        phi_30605_ = _e7725;
        if _e8067 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8071 = global.member_35[3u];
                    let _e8073 = i32((_e8071 + 0.5f));
                    let _e8075 = ((_e8073 & 1i) != 0i);
                    local_99 = _e8075;
                    local_100 = _e8073;
                    if _e8075 {
                        phi_30310_ = max(vec3(_e8053), (((((((_e5283 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e8053) + ((_e5283 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e8053) + ((_e5283 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e8053));
                    } else {
                        phi_30310_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e8090 = phi_30310_;
                    let _e8091 = (_e7729 * _e8090);
                    if ((_e8073 & 2i) == 0i) {
                        phi_30311_ = _e8091;
                        break;
                    }
                    let _e8098 = global.member_36[1u];
                    phi_30311_ = mix(_e8091, (_e8057 + (_e8091 * _e8059)), vec3(_e8098));
                    break;
                }
            }
            let _e8102 = phi_30311_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e8107 = local_99;
                    phi_30380_ = _e7727;
                    if _e8107 {
                        let _e8110 = sqrt(clamp((1f - _e8053), 0f, 1f));
                        phi_30380_ = (_e7727 * smoothstep(((_e8110 - 0.2f) - _e5276), _e8110, dot(_e8055, reflect(-(_e2040), _e5303))));
                    }
                    let _e8117 = phi_30380_;
                    let _e8119 = local_100;
                    if ((_e8119 & 4i) == 0i) {
                        phi_30381_ = _e8117;
                        break;
                    }
                    let _e8124 = global.member_36[3u];
                    let _e8125 = max(_e8124, 0.01f);
                    let _e8128 = clamp((_e5276 / (0.5f * _e8125)), 0f, 1f);
                    let _e8140 = global.member_36[2u];
                    phi_30381_ = mix(_e8117, mix(_e8061, _e8063, vec3(_e8128)), vec3(clamp(((mix(_e8065.x, _e8065.y, _e8128) * (1f - smoothstep((0.6f * _e8125), _e8125, _e5276))) * _e8140), 0f, 1f)));
                    break;
                }
            }
            let _e8146 = phi_30381_;
            phi_30605_ = (_e7725 + (((_e5740 * (_e8102 - _e7729)) + (_e5738 * (_e8146 - _e7727))) * _e2919));
        }
        let _e8155 = phi_30605_;
        let _e8158 = global.member_13[3u];
        phi_30828_ = _e8155;
        if (_e8158 > 0.5f) {
            let _e8161 = global.member_11;
            let _e8166 = global.member_11[3u];
            let _e8168 = global_3;
            let _e8169 = _e8168.xy;
            let _e8171 = global.member_12;
            let _e8176 = global.member_13;
            let _e8179 = clamp(floor((_e8169 * _e8171.xy)), vec2<f32>(0f, 0f), (_e8176.xy - vec2<f32>(1f, 1f)));
            let _e8184 = global.member_12[2u];
            let _e8188 = global.member_12[3u];
            let _e8193 = global.member_13[2u];
            let _e8198 = global.member_13[1u];
            let _e8204 = global.member_13[0u];
            let _e8208 = u32(((((clamp(floor(((log2(max((dot(_e8161.xyz, _e2038) + _e8166), 0.000001f)) * _e8184) + _e8188)), 0f, (_e8193 - 1f)) * _e8198) + _e8179.y) * _e8204) + _e8179.x));
            let _e8215 = global_25.member[(_e8208 >> bitcast<u32>(2i))][(_e8208 & 3u)];
            let _e8216 = (_e8215 & 65535u);
            phi_30604_ = _e8155;
            phi_30418_ = _e8216;
            loop {
                let _e8220 = phi_30604_;
                let _e8222 = phi_30418_;
                local_124 = _e8220;
                if (_e8222 < (_e8216 + (_e8215 >> bitcast<u32>(16i)))) {
                    let _e8225 = (_e8222 / 3u);
                    let _e8232 = global_26.member[(_e8225 >> bitcast<u32>(2i))][(_e8225 & 3u)];
                    let _e8238 = ((_e8232 >> bitcast<u32>(((_e8222 - (_e8225 * 3u)) * 10u))) & 1023u);
                    let _e8241 = global_22.member[_e8238];
                    let _e8243 = (_e8241.xyz - _e2038);
                    let _e8244 = dot(_e8243, _e8243);
                    let _e8246 = (_e8244 * _e8241.w);
                    let _e8249 = clamp((1f - (_e8246 * _e8246)), 0f, 1f);
                    let _e8252 = (_e8243 * inverseSqrt(max(_e8244, 0.00000001f)));
                    let _e8255 = global_23.member[_e8238];
                    let _e8258 = global_24.member[_e8238];
                    let _e8266 = clamp(((dot(-(_e8252), _e8258.xyz) * _e8255.w) + _e8258.w), 0f, 1f);
                    let _e8273 = (_e8255.xyz * ((((_e8249 * _e8249) * _e8266) * _e8266) / max(_e8244, 0.0001f)));
                    phi_30602_ = _e8273;
                    if _e2048 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e8277 = global.member_21[2u];
                                let _e8278 = u32(_e8277);
                                if (_e8238 < _e8278) {
                                    let _e8282 = global.member_26[_e8238];
                                    let _e8285 = global.member_15[_e8238];
                                    let _e8294 = (_e8282.z * max((_e8285 * vec4<f32>(_e2038.x, _e2038.y, _e2038.z, 1f)).w, 0f));
                                    let _e8297 = global.member_25[0u];
                                    let _e8303 = global.member_25[1u];
                                    let _e8306 = ((_e2038 + (_e2045 * (_e8294 * _e8297))) + (_e8252 * (_e8294 * _e8303)));
                                    let _e8311 = (_e8285 * vec4<f32>(_e8306.x, _e8306.y, _e8306.z, 1f));
                                    if (_e8311.w <= 0f) {
                                        phi_30455_ = 1f;
                                        break;
                                    }
                                    let _e8316 = (_e8311.xyz / vec3(_e8311.w));
                                    let _e8318 = (_e8316.x < 0f);
                                    phi_22091_ = _e8318;
                                    if !(_e8318) {
                                        phi_22091_ = (_e8316.x > 1f);
                                    }
                                    let _e8322 = phi_22091_;
                                    phi_22098_ = _e8322;
                                    if !(_e8322) {
                                        phi_22098_ = (_e8316.y < 0f);
                                    }
                                    let _e8327 = phi_22098_;
                                    phi_22105_ = _e8327;
                                    if !(_e8327) {
                                        phi_22105_ = (_e8316.y > 1f);
                                    }
                                    let _e8332 = phi_22105_;
                                    phi_22112_ = _e8332;
                                    if !(_e8332) {
                                        phi_22112_ = (_e8316.z > 1f);
                                    }
                                    let _e8337 = phi_22112_;
                                    if _e8337 {
                                        phi_30455_ = 1f;
                                        break;
                                    }
                                    let _e8340 = _e8282.xy;
                                    let _e8342 = global.member_23;
                                    let _e8343 = _e8342.zw;
                                    let _e8346 = global.member_25[3u];
                                    let _e8348 = (_e8340 + (_e8316.xy * _e8343));
                                    let _e8350 = global.member_22;
                                    let _e8351 = _e8350.xy;
                                    let _e8352 = (_e8351 * 0.5f);
                                    let _e8353 = (_e8340 + _e8352);
                                    let _e8355 = ((_e8340 + _e8343) - _e8352);
                                    let _e8360 = vec4<f32>(_e8353.x, _e8353.y, _e8355.x, _e8355.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8364 = global.member_25[2u];
                                            let _e8365 = i32(_e8364);
                                            if (_e8365 > 0i) {
                                                let _e8370 = global.member_10[3u];
                                                let _e8378 = (fract((52.982918f * fract(dot((_e8169 + vec2((5.588238f * _e8370))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_30454_ = vec2<f32>(cos(_e8378), sin(_e8378));
                                                phi_30452_ = 0f;
                                                phi_30451_ = 0f;
                                                phi_30450_ = 0i;
                                                loop {
                                                    let _e8385 = phi_30454_;
                                                    let _e8387 = phi_30452_;
                                                    let _e8389 = phi_30451_;
                                                    let _e8391 = phi_30450_;
                                                    local_101 = _e8389;
                                                    local_102 = _e8387;
                                                    if (_e8391 < _e8365) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8395 = ((f32(_e8391) + 0.5f) * (1f / f32(_e8365)));
                                                        let _e8399 = (1f - (0.5f * _e8395));
                                                        let _e8404 = clamp((_e8348 + ((_e8385 * sqrt(_e8395)) * (_e8351 * _e8346))), _e8360.xy, _e8360.zw);
                                                        let _e8409 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8404.x, _e8404.y, _e8316.z).xy, _e8316.z);
                                                        phi_30454_ = vec2<f32>(((_e8385.x * -0.7373688f) - (_e8385.y * 0.6754903f)), ((_e8385.x * 0.6754903f) + (_e8385.y * -0.7373688f)));
                                                        phi_30452_ = (_e8387 + _e8399);
                                                        phi_30451_ = (_e8389 + (_e8399 * _e8409));
                                                        phi_30450_ = (_e8391 + 1i);
                                                    }
                                                }
                                                let _e8424 = local_101;
                                                let _e8426 = local_102;
                                                phi_30453_ = (_e8424 / _e8426);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e8431 = global.member_22[2u];
                                                    let _e8432 = i32(_e8431);
                                                    if (_e8432 <= 0i) {
                                                        let _e8436 = clamp(_e8348, _e8360.xy, _e8360.zw);
                                                        let _e8441 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8436.x, _e8436.y, _e8316.z).xy, _e8316.z);
                                                        phi_30449_ = _e8441;
                                                        break;
                                                    }
                                                    let _e8443 = ((_e8348 / _e8351) + vec2<f32>(0.5f, 0.5f));
                                                    let _e8444 = floor(_e8443);
                                                    let _e8445 = (_e8443 - _e8444);
                                                    let _e8447 = (_e8432 == 1i);
                                                    if _e8447 {
                                                        let _e8448 = (_e8445 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e8448);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e8448);
                                                        let _e8454 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e8445) / _e8454) - vec2<f32>(1f, 1f));
                                                        let _e8458 = local_3[1i];
                                                        local_4[1i] = ((_e8445 / _e8458) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e8462 = (_e8445 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e8462);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e8462);
                                                        let _e8470 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e8445 * 2f)) / _e8470) - vec2<f32>(2f, 2f));
                                                        let _e8475 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e8445) / _e8475);
                                                        let _e8478 = local_3[2i];
                                                        local_4[2i] = ((_e8445 / _e8478) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e8483 = select(3i, 2i, _e8447);
                                                    phi_30442_ = 0f;
                                                    phi_30439_ = 0i;
                                                    loop {
                                                        let _e8485 = phi_30442_;
                                                        let _e8487 = phi_30439_;
                                                        local_103 = _e8485;
                                                        if (_e8487 < _e8483) {
                                                            phi_30448_ = _e8485;
                                                            phi_30445_ = 0i;
                                                            loop {
                                                                let _e8490 = phi_30448_;
                                                                let _e8492 = phi_30445_;
                                                                local_122 = _e8490;
                                                                if (_e8492 < _e8483) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8496 = local_4[_e8492][0u];
                                                                    let _e8499 = local_4[_e8487][1u];
                                                                    let _e8505 = clamp((_e8351 * ((_e8444 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8496, _e8499))), _e8360.xy, _e8360.zw);
                                                                    let _e8508 = local_3[_e8492][0u];
                                                                    let _e8511 = local_3[_e8487][1u];
                                                                    let _e8517 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8505.x, _e8505.y, _e8316.z).xy, _e8316.z);
                                                                    phi_30448_ = (_e8490 + ((_e8508 * _e8511) * _e8517));
                                                                    phi_30445_ = (_e8492 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10742 = local_122;
                                                            phi_30442_ = _e10742;
                                                            phi_30439_ = (_e8487 + 1i);
                                                        }
                                                    }
                                                    let _e8523 = local_103;
                                                    phi_30449_ = (_e8523 * select(0.0069444445f, 0.0625f, _e8447));
                                                    break;
                                                }
                                            }
                                            let _e8526 = phi_30449_;
                                            phi_30453_ = _e8526;
                                            break;
                                        }
                                    }
                                    let _e8528 = phi_30453_;
                                    phi_30455_ = _e8528;
                                    break;
                                }
                                let _e8529 = (_e8238 - _e8278);
                                let _e8532 = global.member_21[3u];
                                if (_e8529 >= u32(_e8532)) {
                                    phi_30455_ = 1f;
                                    break;
                                }
                                let _e8537 = global.member_27[_e8529];
                                let _e8540 = global.member_28[_e8529];
                                let _e8542 = _e8537.xyz;
                                let _e8545 = (_e8537.w * length((_e2038 - _e8542)));
                                let _e8548 = global.member_25[0u];
                                let _e8554 = global.member_25[1u];
                                let _e8558 = (((_e2038 + (_e2045 * (_e8545 * _e8548))) + (_e8252 * (_e8545 * _e8554))) - _e8542);
                                let _e8559 = abs(_e8558);
                                let _e8562 = (_e8559.x >= _e8559.y);
                                phi_22184_ = _e8562;
                                if _e8562 {
                                    phi_22184_ = (_e8559.x >= _e8559.z);
                                }
                                let _e8566 = phi_22184_;
                                if _e8566 {
                                    phi_30421_ = select(1i, 0i, (_e8558.x > 0f));
                                    phi_30419_ = _e8559.x;
                                } else {
                                    let _e8571 = (_e8559.y >= _e8559.z);
                                    if _e8571 {
                                        phi_30422_ = select(3i, 2i, (_e8558.y > 0f));
                                    } else {
                                        phi_30422_ = select(5i, 4i, (_e8558.z > 0f));
                                    }
                                    let _e8579 = phi_30422_;
                                    phi_30421_ = _e8579;
                                    phi_30419_ = select(_e8559.z, _e8559.y, _e8571);
                                }
                                let _e8582 = phi_30421_;
                                let _e8584 = phi_30419_;
                                if (_e8584 <= 0f) {
                                    phi_30455_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e8587 = local_5[_e8582];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e8590 = local_6[_e8582];
                                let _e8595 = global.member_24[2u];
                                let _e8598 = (vec2<f32>(dot(_e8558, _e8587), dot(_e8558, _e8590)) / vec2((_e8584 * _e8595)));
                                let _e8602 = (_e8540.z + (_e8540.w / _e8584));
                                if (_e8602 > 1f) {
                                    phi_30455_ = 1f;
                                    break;
                                }
                                let _e8617 = global.member_24;
                                let _e8618 = _e8617.xy;
                                let _e8620 = (_e8540.xy + (vec2<f32>(f32((_e8582 - (i32(floor((f32(_e8582) / f32(3i)))) * 3i))), f32((_e8582 / 3i))) * _e8618));
                                let _e8630 = global.member_25[3u];
                                let _e8632 = (_e8620 + (vec2<f32>((0.5f + (0.5f * _e8598.x)), (0.5f - (0.5f * _e8598.y))) * _e8618));
                                let _e8634 = global.member_22;
                                let _e8635 = _e8634.xy;
                                let _e8636 = (_e8635 * 0.5f);
                                let _e8637 = (_e8620 + _e8636);
                                let _e8639 = ((_e8620 + _e8618) - _e8636);
                                let _e8644 = vec4<f32>(_e8637.x, _e8637.y, _e8639.x, _e8639.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e8648 = global.member_25[2u];
                                        let _e8649 = i32(_e8648);
                                        if (_e8649 > 0i) {
                                            let _e8654 = global.member_10[3u];
                                            let _e8662 = (fract((52.982918f * fract(dot((_e8169 + vec2((5.588238f * _e8654))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_30438_ = vec2<f32>(cos(_e8662), sin(_e8662));
                                            phi_30436_ = 0f;
                                            phi_30435_ = 0f;
                                            phi_30434_ = 0i;
                                            loop {
                                                let _e8669 = phi_30438_;
                                                let _e8671 = phi_30436_;
                                                let _e8673 = phi_30435_;
                                                let _e8675 = phi_30434_;
                                                local_104 = _e8673;
                                                local_105 = _e8671;
                                                if (_e8675 < _e8649) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8679 = ((f32(_e8675) + 0.5f) * (1f / f32(_e8649)));
                                                    let _e8683 = (1f - (0.5f * _e8679));
                                                    let _e8688 = clamp((_e8632 + ((_e8669 * sqrt(_e8679)) * (_e8635 * _e8630))), _e8644.xy, _e8644.zw);
                                                    let _e8693 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8688.x, _e8688.y, _e8602).xy, _e8602);
                                                    phi_30438_ = vec2<f32>(((_e8669.x * -0.7373688f) - (_e8669.y * 0.6754903f)), ((_e8669.x * 0.6754903f) + (_e8669.y * -0.7373688f)));
                                                    phi_30436_ = (_e8671 + _e8683);
                                                    phi_30435_ = (_e8673 + (_e8683 * _e8693));
                                                    phi_30434_ = (_e8675 + 1i);
                                                }
                                            }
                                            let _e8708 = local_104;
                                            let _e8710 = local_105;
                                            phi_30437_ = (_e8708 / _e8710);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8715 = global.member_22[2u];
                                                let _e8716 = i32(_e8715);
                                                if (_e8716 <= 0i) {
                                                    let _e8720 = clamp(_e8632, _e8644.xy, _e8644.zw);
                                                    let _e8725 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8720.x, _e8720.y, _e8602).xy, _e8602);
                                                    phi_30433_ = _e8725;
                                                    break;
                                                }
                                                let _e8727 = ((_e8632 / _e8635) + vec2<f32>(0.5f, 0.5f));
                                                let _e8728 = floor(_e8727);
                                                let _e8729 = (_e8727 - _e8728);
                                                let _e8731 = (_e8716 == 1i);
                                                if _e8731 {
                                                    let _e8732 = (_e8729 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e8732);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e8732);
                                                    let _e8738 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e8729) / _e8738) - vec2<f32>(1f, 1f));
                                                    let _e8742 = local_1[1i];
                                                    local_2[1i] = ((_e8729 / _e8742) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e8746 = (_e8729 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e8746);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e8746);
                                                    let _e8754 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e8729 * 2f)) / _e8754) - vec2<f32>(2f, 2f));
                                                    let _e8759 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e8729) / _e8759);
                                                    let _e8762 = local_1[2i];
                                                    local_2[2i] = ((_e8729 / _e8762) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8767 = select(3i, 2i, _e8731);
                                                phi_30426_ = 0f;
                                                phi_30423_ = 0i;
                                                loop {
                                                    let _e8769 = phi_30426_;
                                                    let _e8771 = phi_30423_;
                                                    local_106 = _e8769;
                                                    if (_e8771 < _e8767) {
                                                        phi_30432_ = _e8769;
                                                        phi_30429_ = 0i;
                                                        loop {
                                                            let _e8774 = phi_30432_;
                                                            let _e8776 = phi_30429_;
                                                            local_123 = _e8774;
                                                            if (_e8776 < _e8767) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8780 = local_2[_e8776][0u];
                                                                let _e8783 = local_2[_e8771][1u];
                                                                let _e8789 = clamp((_e8635 * ((_e8728 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8780, _e8783))), _e8644.xy, _e8644.zw);
                                                                let _e8792 = local_1[_e8776][0u];
                                                                let _e8795 = local_1[_e8771][1u];
                                                                let _e8801 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8789.x, _e8789.y, _e8602).xy, _e8602);
                                                                phi_30432_ = (_e8774 + ((_e8792 * _e8795) * _e8801));
                                                                phi_30429_ = (_e8776 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10761 = local_123;
                                                        phi_30426_ = _e10761;
                                                        phi_30423_ = (_e8771 + 1i);
                                                    }
                                                }
                                                let _e8807 = local_106;
                                                phi_30433_ = (_e8807 * select(0.0069444445f, 0.0625f, _e8731));
                                                break;
                                            }
                                        }
                                        let _e8810 = phi_30433_;
                                        phi_30437_ = _e8810;
                                        break;
                                    }
                                }
                                let _e8812 = phi_30437_;
                                phi_30455_ = _e8812;
                                break;
                            }
                        }
                        let _e8814 = phi_30455_;
                        phi_30602_ = (_e8273 * _e8814);
                    }
                    let _e8817 = phi_30602_;
                    let _e8819 = normalize((_e8252 + _e2040));
                    let _e8821 = clamp(dot(_e2030, _e8252), 0f, 1f);
                    let _e8823 = clamp(dot(_e2030, _e8819), 0f, 1f);
                    let _e8829 = (_e5285 + (_e5322 * pow((1f - clamp(dot(_e2040, _e8819), 0f, 1f)), 5f)));
                    let _e8832 = (((_e8823 * _e8823) * _e5327) + 1f);
                    local_121 = (_e8220 + (((((vec3<f32>(1f, 1f, 1f) - _e8829) * _e5283) + ((_e8829 * ((_e5325 / ((3.1415927f * _e8832) * _e8832)) * (0.5f / max(((_e8821 * _e5337) + (_e5317 * sqrt((((_e8821 * _e8821) * _e5334) + _e5325)))), 0.00001f)))) * 3.1415927f)) * _e8821) * _e8817));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10728 = local_121;
                    phi_30604_ = _e10728;
                    phi_30418_ = (_e8222 + bitcast<u32>(1i));
                }
            }
            let _e10772 = local_124;
            phi_30828_ = _e10772;
        }
        let _e8857 = phi_30828_;
        phi_30829_ = _e5280;
        phi_30824_ = _e8857;
    }
    let _e8859 = phi_30829_;
    let _e8861 = phi_30824_;
    let _e8864 = global_15.member_1[1u];
    let _e8868 = global_15.member_5;
    let _e8870 = textureSample(global_35, global_12, _e368);
    let _e8873 = global_32;
    let _e8878 = global_34[2u];
    let _e8882 = -(length(_e2039));
    let _e8885 = global.member_7[3u];
    let _e8891 = global.member_9[3u];
    phi_30930_ = (1f - exp((_e8882 * _e8885)));
    if (_e8891 != 0f) {
        let _e8895 = (_e8891 * (_e2038 - _e2037).y);
        if (abs(_e8895) < 0.0001f) {
            phi_30927_ = (1f - (0.5f * _e8895));
        } else {
            phi_30927_ = ((1f - exp(min(-(_e8895), 60f))) / _e8895);
        }
        let _e8906 = phi_30927_;
        let _e8910 = global.member_6[1u];
        let _e8913 = global.member_6[3u];
        phi_30930_ = (1f - exp(((_e8882 * (_e8885 * exp(min((-(_e8891) * (_e8910 - _e8913)), 30f)))) * _e8906)));
    }
    let _e8924 = phi_30930_;
    let _e8926 = global.member_7;
    let _e8932 = global.member_34[2u];
    phi_30994_ = mix((mix(_e8861, _e8859, vec3(_e8864)) + (((_e8868.xyz * _e8870.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8873.yzw)) * _e8878)), _e8926.xyz, vec3(_e8924));
    if (_e8932 > 0.5f) {
        let _e8936 = global.member_29[0u];
        if (_e8936 > 0.5f) {
            let _e8939 = global.member_29;
            let _e8946 = ((_e8939.z * _e2030.x) - (_e8939.w * _e2030.z));
            let _e8950 = ((_e8939.w * _e2030.x) + (_e8939.z * _e2030.z));
            let _e8954 = (1.092548f * _e8946);
            local = array<f32, 9>(0.282095f, (0.488603f * _e2030.y), (0.488603f * _e8950), (0.488603f * _e8946), (_e8954 * _e2030.y), ((1.092548f * _e2030.y) * _e8950), (0.315392f * (((3f * _e8950) * _e8950) - 1f)), (_e8954 * _e8950), (0.546274f * ((_e8946 * _e8946) - (_e2030.y * _e2030.y))));
            phi_30953_ = vec3<f32>(0f, 0f, 0f);
            phi_30952_ = 0i;
            loop {
                let _e8969 = phi_30953_;
                let _e8971 = phi_30952_;
                local_107 = _e8969;
                if (_e8971 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8975 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e8971, 0i)), 0i);
                    let _e8978 = local[_e8971];
                    phi_30953_ = (_e8969 + (_e8975.xyz * _e8978));
                    phi_30952_ = (_e8971 + 1i);
                }
            }
            let _e8983 = local_107;
            let _e8987 = global.member_29[1u];
            phi_30954_ = (max(_e8983, vec3<f32>(0f, 0f, 0f)) * _e8987);
        } else {
            let _e8990 = global.member_9;
            let _e8993 = global.member_8;
            let _e9002 = global.member_8[3u];
            phi_30954_ = (mix(_e8990.xyz, _e8993.xyz, vec3(((_e2030.y * 0.5f) + 0.5f))) * _e9002);
        }
        let _e9005 = phi_30954_;
        let _e9008 = global.member_34[1u];
        phi_30959_ = _e9005;
        if (_e9008 > 0.5f) {
            let _e9013 = global.member_34[0u];
            phi_30958_ = _e9005;
            phi_30957_ = 0i;
            loop {
                let _e9016 = phi_30958_;
                let _e9018 = phi_30957_;
                local_125 = _e9016;
                if (_e9018 < i32(_e9008)) {
                    let _e9021 = (8i * (i32(_e9013) + _e9018));
                    let _e9025 = global_6.member[(_e9021 + 3i)];
                    let _e9026 = bitcast<vec4<f32>>(_e9025);
                    let _e9029 = global_6.member[_e9021];
                    let _e9030 = bitcast<vec4<f32>>(_e9029);
                    let _e9034 = global_6.member[(_e9021 + 1i)];
                    let _e9035 = bitcast<vec4<f32>>(_e9034);
                    let _e9039 = global_6.member[(_e9021 + 2i)];
                    let _e9040 = bitcast<vec4<f32>>(_e9039);
                    let _e9041 = _e9030.xyz;
                    let _e9045 = _e9035.xyz;
                    let _e9049 = _e9040.xyz;
                    let _e9053 = vec3<f32>((dot(_e9041, _e2038) + _e9030.w), (dot(_e9045, _e2038) + _e9035.w), (dot(_e9049, _e2038) + _e9040.w));
                    let _e9054 = _e9026.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e9058 = (_e9054 - abs(_e9053));
                            let _e9063 = min(_e9058.x, min(_e9058.y, _e9058.z));
                            if (_e9063 <= 0f) {
                                phi_31206_ = 0f;
                                break;
                            }
                            if (_e9026.w <= 0f) {
                                phi_31206_ = 1f;
                                break;
                            }
                            let _e9067 = min((_e9063 / _e9026.w), 1f);
                            phi_31206_ = ((_e9067 * _e9067) * (3f - (2f * _e9067)));
                            break;
                        }
                    }
                    let _e9073 = phi_31206_;
                    if (_e9073 <= 0f) {
                        phi_31469_ = _e9016;
                        continue;
                    }
                    let _e9078 = global_6.member[(_e9021 + 4i)];
                    let _e9080 = bitcast<vec4<f32>>(_e9078).xyz;
                    let _e9084 = global_6.member[(_e9021 + 5i)];
                    let _e9085 = bitcast<vec4<f32>>(_e9084);
                    let _e9090 = global_6.member[(_e9021 + 6i)][0u];
                    let _e9091 = bitcast<i32>(_e9090);
                    let _e9092 = dot(_e9041, _e2030);
                    let _e9093 = dot(_e9045, _e2030);
                    let _e9094 = dot(_e9049, _e2030);
                    let _e9095 = vec3<f32>(_e9092, _e9093, _e9094);
                    let _e9101 = ((_e2038 + (_e2030 * _e9085.x)) + (_e2040 * _e9085.y));
                    let _e9116 = clamp(((((vec3<f32>((dot(_e9041, _e9101) + _e9030.w), (dot(_e9045, _e9101) + _e9035.w), (dot(_e9049, _e9101) + _e9040.w)) + _e9054) / max((_e9054 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e9080) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e9080 - vec3<f32>(1f, 1f, 1f)));
                    let _e9117 = vec3<i32>(_e9080);
                    let _e9121 = min(vec3<i32>(_e9116), max((_e9117 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e9123 = (_e9116 - vec3<f32>(_e9121));
                    let _e9124 = (0.488603f * _e9093);
                    let _e9125 = (0.488603f * _e9094);
                    let _e9126 = (0.488603f * _e9092);
                    let _e9127 = (1.092548f * _e9092);
                    let _e9128 = (_e9127 * _e9093);
                    let _e9130 = ((1.092548f * _e9093) * _e9094);
                    let _e9134 = (0.315392f * (((3f * _e9094) * _e9094) - 1f));
                    let _e9135 = (_e9127 * _e9094);
                    let _e9139 = (0.546274f * ((_e9092 * _e9092) - (_e9093 * _e9093)));
                    let _e9140 = (_e9117 - vec3<i32>(1i, 1i, 1i));
                    let _e9141 = min(_e9121, _e9140);
                    let _e9152 = (_e9091 + ((_e9141.x + (_e9117.x * (_e9141.y + (_e9117.y * _e9141.z)))) * 4i));
                    let _e9153 = (vec3<f32>(1f, 1f, 1f) - _e9123);
                    let _e9160 = ((((((vec3<f32>(_e9141) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9080) * _e9054) * 2f) - _e9054) - _e9053);
                    let _e9166 = (dot((_e9160 * inverseSqrt(max(dot(_e9160, _e9160), 0.0000000001f))), _e9095) + 1f);
                    let _e9169 = (_e9153.x * _e9153.y);
                    let _e9176 = (_e9152 + 3i);
                    let _e9180 = global_6.member[_e9176][1u];
                    let _e9185 = (((_e9169 * _e9153.z) * ((0.25f * (_e9166 * _e9166)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9180).y > 0.5f)));
                    let _e9188 = global_6.member[_e9152];
                    let _e9192 = global_6.member[(_e9152 + 1i)];
                    let _e9196 = global_6.member[(_e9152 + 2i)];
                    let _e9199 = global_6.member[_e9176];
                    let _e9201 = unpack2x16float(_e9188.x);
                    let _e9203 = unpack2x16float(_e9188.y);
                    let _e9205 = unpack2x16float(_e9188.z);
                    let _e9207 = unpack2x16float(_e9188.w);
                    let _e9209 = unpack2x16float(_e9192.x);
                    let _e9211 = unpack2x16float(_e9192.y);
                    let _e9213 = unpack2x16float(_e9192.z);
                    let _e9215 = unpack2x16float(_e9192.w);
                    let _e9217 = unpack2x16float(_e9196.x);
                    let _e9219 = unpack2x16float(_e9196.y);
                    let _e9221 = unpack2x16float(_e9196.z);
                    let _e9223 = unpack2x16float(_e9196.w);
                    let _e9225 = unpack2x16float(_e9199.x);
                    let _e9281 = ((((((((((vec3<f32>(_e9201.x, _e9201.y, _e9203.x) * 0.282095f) + (vec3<f32>(_e9203.y, _e9205.x, _e9205.y) * _e9124)) + (vec3<f32>(_e9207.x, _e9207.y, _e9209.x) * _e9125)) + (vec3<f32>(_e9209.y, _e9211.x, _e9211.y) * _e9126)) + (vec3<f32>(_e9213.x, _e9213.y, _e9215.x) * _e9128)) + (vec3<f32>(_e9215.y, _e9217.x, _e9217.y) * _e9130)) + (vec3<f32>(_e9219.x, _e9219.y, _e9221.x) * _e9134)) + (vec3<f32>(_e9221.y, _e9223.x, _e9223.y) * _e9135)) + (vec3<f32>(_e9225.x, _e9225.y, unpack2x16float(_e9199.y).x) * _e9139)) * _e9185);
                    let _e9287 = min((_e9121 + vec3<i32>(1i, 0i, 0i)), _e9140);
                    let _e9296 = (_e9091 + ((_e9287.x + (_e9117.x * (_e9287.y + (_e9117.y * _e9287.z)))) * 4i));
                    let _e9303 = ((((((vec3<f32>(_e9287) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9080) * _e9054) * 2f) - _e9054) - _e9053);
                    let _e9309 = (dot((_e9303 * inverseSqrt(max(dot(_e9303, _e9303), 0.0000000001f))), _e9095) + 1f);
                    let _e9311 = (_e9123.x * _e9153.y);
                    let _e9317 = (_e9296 + 3i);
                    let _e9321 = global_6.member[_e9317][1u];
                    let _e9326 = (((_e9311 * _e9153.z) * ((0.25f * (_e9309 * _e9309)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9321).y > 0.5f)));
                    let _e9329 = global_6.member[_e9296];
                    let _e9333 = global_6.member[(_e9296 + 1i)];
                    let _e9337 = global_6.member[(_e9296 + 2i)];
                    let _e9340 = global_6.member[_e9317];
                    let _e9342 = unpack2x16float(_e9329.x);
                    let _e9344 = unpack2x16float(_e9329.y);
                    let _e9346 = unpack2x16float(_e9329.z);
                    let _e9348 = unpack2x16float(_e9329.w);
                    let _e9350 = unpack2x16float(_e9333.x);
                    let _e9352 = unpack2x16float(_e9333.y);
                    let _e9354 = unpack2x16float(_e9333.z);
                    let _e9356 = unpack2x16float(_e9333.w);
                    let _e9358 = unpack2x16float(_e9337.x);
                    let _e9360 = unpack2x16float(_e9337.y);
                    let _e9362 = unpack2x16float(_e9337.z);
                    let _e9364 = unpack2x16float(_e9337.w);
                    let _e9366 = unpack2x16float(_e9340.x);
                    let _e9422 = ((((((((((vec3<f32>(_e9342.x, _e9342.y, _e9344.x) * 0.282095f) + (vec3<f32>(_e9344.y, _e9346.x, _e9346.y) * _e9124)) + (vec3<f32>(_e9348.x, _e9348.y, _e9350.x) * _e9125)) + (vec3<f32>(_e9350.y, _e9352.x, _e9352.y) * _e9126)) + (vec3<f32>(_e9354.x, _e9354.y, _e9356.x) * _e9128)) + (vec3<f32>(_e9356.y, _e9358.x, _e9358.y) * _e9130)) + (vec3<f32>(_e9360.x, _e9360.y, _e9362.x) * _e9134)) + (vec3<f32>(_e9362.y, _e9364.x, _e9364.y) * _e9135)) + (vec3<f32>(_e9366.x, _e9366.y, unpack2x16float(_e9340.y).x) * _e9139)) * _e9326);
                    let _e9429 = min((_e9121 + vec3<i32>(0i, 1i, 0i)), _e9140);
                    let _e9438 = (_e9091 + ((_e9429.x + (_e9117.x * (_e9429.y + (_e9117.y * _e9429.z)))) * 4i));
                    let _e9445 = ((((((vec3<f32>(_e9429) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9080) * _e9054) * 2f) - _e9054) - _e9053);
                    let _e9451 = (dot((_e9445 * inverseSqrt(max(dot(_e9445, _e9445), 0.0000000001f))), _e9095) + 1f);
                    let _e9453 = (_e9153.x * _e9123.y);
                    let _e9459 = (_e9438 + 3i);
                    let _e9463 = global_6.member[_e9459][1u];
                    let _e9468 = (((_e9453 * _e9153.z) * ((0.25f * (_e9451 * _e9451)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9463).y > 0.5f)));
                    let _e9471 = global_6.member[_e9438];
                    let _e9475 = global_6.member[(_e9438 + 1i)];
                    let _e9479 = global_6.member[(_e9438 + 2i)];
                    let _e9482 = global_6.member[_e9459];
                    let _e9484 = unpack2x16float(_e9471.x);
                    let _e9486 = unpack2x16float(_e9471.y);
                    let _e9488 = unpack2x16float(_e9471.z);
                    let _e9490 = unpack2x16float(_e9471.w);
                    let _e9492 = unpack2x16float(_e9475.x);
                    let _e9494 = unpack2x16float(_e9475.y);
                    let _e9496 = unpack2x16float(_e9475.z);
                    let _e9498 = unpack2x16float(_e9475.w);
                    let _e9500 = unpack2x16float(_e9479.x);
                    let _e9502 = unpack2x16float(_e9479.y);
                    let _e9504 = unpack2x16float(_e9479.z);
                    let _e9506 = unpack2x16float(_e9479.w);
                    let _e9508 = unpack2x16float(_e9482.x);
                    let _e9564 = ((((((((((vec3<f32>(_e9484.x, _e9484.y, _e9486.x) * 0.282095f) + (vec3<f32>(_e9486.y, _e9488.x, _e9488.y) * _e9124)) + (vec3<f32>(_e9490.x, _e9490.y, _e9492.x) * _e9125)) + (vec3<f32>(_e9492.y, _e9494.x, _e9494.y) * _e9126)) + (vec3<f32>(_e9496.x, _e9496.y, _e9498.x) * _e9128)) + (vec3<f32>(_e9498.y, _e9500.x, _e9500.y) * _e9130)) + (vec3<f32>(_e9502.x, _e9502.y, _e9504.x) * _e9134)) + (vec3<f32>(_e9504.y, _e9506.x, _e9506.y) * _e9135)) + (vec3<f32>(_e9508.x, _e9508.y, unpack2x16float(_e9482.y).x) * _e9139)) * _e9468);
                    let _e9571 = min((_e9121 + vec3<i32>(1i, 1i, 0i)), _e9140);
                    let _e9580 = (_e9091 + ((_e9571.x + (_e9117.x * (_e9571.y + (_e9117.y * _e9571.z)))) * 4i));
                    let _e9587 = ((((((vec3<f32>(_e9571) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9080) * _e9054) * 2f) - _e9054) - _e9053);
                    let _e9593 = (dot((_e9587 * inverseSqrt(max(dot(_e9587, _e9587), 0.0000000001f))), _e9095) + 1f);
                    let _e9594 = (_e9123.x * _e9123.y);
                    let _e9600 = (_e9580 + 3i);
                    let _e9604 = global_6.member[_e9600][1u];
                    let _e9609 = (((_e9594 * _e9153.z) * ((0.25f * (_e9593 * _e9593)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9604).y > 0.5f)));
                    let _e9612 = global_6.member[_e9580];
                    let _e9616 = global_6.member[(_e9580 + 1i)];
                    let _e9620 = global_6.member[(_e9580 + 2i)];
                    let _e9623 = global_6.member[_e9600];
                    let _e9625 = unpack2x16float(_e9612.x);
                    let _e9627 = unpack2x16float(_e9612.y);
                    let _e9629 = unpack2x16float(_e9612.z);
                    let _e9631 = unpack2x16float(_e9612.w);
                    let _e9633 = unpack2x16float(_e9616.x);
                    let _e9635 = unpack2x16float(_e9616.y);
                    let _e9637 = unpack2x16float(_e9616.z);
                    let _e9639 = unpack2x16float(_e9616.w);
                    let _e9641 = unpack2x16float(_e9620.x);
                    let _e9643 = unpack2x16float(_e9620.y);
                    let _e9645 = unpack2x16float(_e9620.z);
                    let _e9647 = unpack2x16float(_e9620.w);
                    let _e9649 = unpack2x16float(_e9623.x);
                    let _e9705 = ((((((((((vec3<f32>(_e9625.x, _e9625.y, _e9627.x) * 0.282095f) + (vec3<f32>(_e9627.y, _e9629.x, _e9629.y) * _e9124)) + (vec3<f32>(_e9631.x, _e9631.y, _e9633.x) * _e9125)) + (vec3<f32>(_e9633.y, _e9635.x, _e9635.y) * _e9126)) + (vec3<f32>(_e9637.x, _e9637.y, _e9639.x) * _e9128)) + (vec3<f32>(_e9639.y, _e9641.x, _e9641.y) * _e9130)) + (vec3<f32>(_e9643.x, _e9643.y, _e9645.x) * _e9134)) + (vec3<f32>(_e9645.y, _e9647.x, _e9647.y) * _e9135)) + (vec3<f32>(_e9649.x, _e9649.y, unpack2x16float(_e9623.y).x) * _e9139)) * _e9609);
                    let _e9712 = min((_e9121 + vec3<i32>(0i, 0i, 1i)), _e9140);
                    let _e9721 = (_e9091 + ((_e9712.x + (_e9117.x * (_e9712.y + (_e9117.y * _e9712.z)))) * 4i));
                    let _e9728 = ((((((vec3<f32>(_e9712) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9080) * _e9054) * 2f) - _e9054) - _e9053);
                    let _e9734 = (dot((_e9728 * inverseSqrt(max(dot(_e9728, _e9728), 0.0000000001f))), _e9095) + 1f);
                    let _e9741 = (_e9721 + 3i);
                    let _e9745 = global_6.member[_e9741][1u];
                    let _e9750 = (((_e9169 * _e9123.z) * ((0.25f * (_e9734 * _e9734)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9745).y > 0.5f)));
                    let _e9753 = global_6.member[_e9721];
                    let _e9757 = global_6.member[(_e9721 + 1i)];
                    let _e9761 = global_6.member[(_e9721 + 2i)];
                    let _e9764 = global_6.member[_e9741];
                    let _e9766 = unpack2x16float(_e9753.x);
                    let _e9768 = unpack2x16float(_e9753.y);
                    let _e9770 = unpack2x16float(_e9753.z);
                    let _e9772 = unpack2x16float(_e9753.w);
                    let _e9774 = unpack2x16float(_e9757.x);
                    let _e9776 = unpack2x16float(_e9757.y);
                    let _e9778 = unpack2x16float(_e9757.z);
                    let _e9780 = unpack2x16float(_e9757.w);
                    let _e9782 = unpack2x16float(_e9761.x);
                    let _e9784 = unpack2x16float(_e9761.y);
                    let _e9786 = unpack2x16float(_e9761.z);
                    let _e9788 = unpack2x16float(_e9761.w);
                    let _e9790 = unpack2x16float(_e9764.x);
                    let _e9846 = ((((((((((vec3<f32>(_e9766.x, _e9766.y, _e9768.x) * 0.282095f) + (vec3<f32>(_e9768.y, _e9770.x, _e9770.y) * _e9124)) + (vec3<f32>(_e9772.x, _e9772.y, _e9774.x) * _e9125)) + (vec3<f32>(_e9774.y, _e9776.x, _e9776.y) * _e9126)) + (vec3<f32>(_e9778.x, _e9778.y, _e9780.x) * _e9128)) + (vec3<f32>(_e9780.y, _e9782.x, _e9782.y) * _e9130)) + (vec3<f32>(_e9784.x, _e9784.y, _e9786.x) * _e9134)) + (vec3<f32>(_e9786.y, _e9788.x, _e9788.y) * _e9135)) + (vec3<f32>(_e9790.x, _e9790.y, unpack2x16float(_e9764.y).x) * _e9139)) * _e9750);
                    let _e9853 = min((_e9121 + vec3<i32>(1i, 0i, 1i)), _e9140);
                    let _e9862 = (_e9091 + ((_e9853.x + (_e9117.x * (_e9853.y + (_e9117.y * _e9853.z)))) * 4i));
                    let _e9869 = ((((((vec3<f32>(_e9853) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9080) * _e9054) * 2f) - _e9054) - _e9053);
                    let _e9875 = (dot((_e9869 * inverseSqrt(max(dot(_e9869, _e9869), 0.0000000001f))), _e9095) + 1f);
                    let _e9881 = (_e9862 + 3i);
                    let _e9885 = global_6.member[_e9881][1u];
                    let _e9890 = (((_e9311 * _e9123.z) * ((0.25f * (_e9875 * _e9875)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9885).y > 0.5f)));
                    let _e9893 = global_6.member[_e9862];
                    let _e9897 = global_6.member[(_e9862 + 1i)];
                    let _e9901 = global_6.member[(_e9862 + 2i)];
                    let _e9904 = global_6.member[_e9881];
                    let _e9906 = unpack2x16float(_e9893.x);
                    let _e9908 = unpack2x16float(_e9893.y);
                    let _e9910 = unpack2x16float(_e9893.z);
                    let _e9912 = unpack2x16float(_e9893.w);
                    let _e9914 = unpack2x16float(_e9897.x);
                    let _e9916 = unpack2x16float(_e9897.y);
                    let _e9918 = unpack2x16float(_e9897.z);
                    let _e9920 = unpack2x16float(_e9897.w);
                    let _e9922 = unpack2x16float(_e9901.x);
                    let _e9924 = unpack2x16float(_e9901.y);
                    let _e9926 = unpack2x16float(_e9901.z);
                    let _e9928 = unpack2x16float(_e9901.w);
                    let _e9930 = unpack2x16float(_e9904.x);
                    let _e9986 = ((((((((((vec3<f32>(_e9906.x, _e9906.y, _e9908.x) * 0.282095f) + (vec3<f32>(_e9908.y, _e9910.x, _e9910.y) * _e9124)) + (vec3<f32>(_e9912.x, _e9912.y, _e9914.x) * _e9125)) + (vec3<f32>(_e9914.y, _e9916.x, _e9916.y) * _e9126)) + (vec3<f32>(_e9918.x, _e9918.y, _e9920.x) * _e9128)) + (vec3<f32>(_e9920.y, _e9922.x, _e9922.y) * _e9130)) + (vec3<f32>(_e9924.x, _e9924.y, _e9926.x) * _e9134)) + (vec3<f32>(_e9926.y, _e9928.x, _e9928.y) * _e9135)) + (vec3<f32>(_e9930.x, _e9930.y, unpack2x16float(_e9904.y).x) * _e9139)) * _e9890);
                    let _e9993 = min((_e9121 + vec3<i32>(0i, 1i, 1i)), _e9140);
                    let _e10002 = (_e9091 + ((_e9993.x + (_e9117.x * (_e9993.y + (_e9117.y * _e9993.z)))) * 4i));
                    let _e10009 = ((((((vec3<f32>(_e9993) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9080) * _e9054) * 2f) - _e9054) - _e9053);
                    let _e10015 = (dot((_e10009 * inverseSqrt(max(dot(_e10009, _e10009), 0.0000000001f))), _e9095) + 1f);
                    let _e10021 = (_e10002 + 3i);
                    let _e10025 = global_6.member[_e10021][1u];
                    let _e10030 = (((_e9453 * _e9123.z) * ((0.25f * (_e10015 * _e10015)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10025).y > 0.5f)));
                    let _e10033 = global_6.member[_e10002];
                    let _e10037 = global_6.member[(_e10002 + 1i)];
                    let _e10041 = global_6.member[(_e10002 + 2i)];
                    let _e10044 = global_6.member[_e10021];
                    let _e10046 = unpack2x16float(_e10033.x);
                    let _e10048 = unpack2x16float(_e10033.y);
                    let _e10050 = unpack2x16float(_e10033.z);
                    let _e10052 = unpack2x16float(_e10033.w);
                    let _e10054 = unpack2x16float(_e10037.x);
                    let _e10056 = unpack2x16float(_e10037.y);
                    let _e10058 = unpack2x16float(_e10037.z);
                    let _e10060 = unpack2x16float(_e10037.w);
                    let _e10062 = unpack2x16float(_e10041.x);
                    let _e10064 = unpack2x16float(_e10041.y);
                    let _e10066 = unpack2x16float(_e10041.z);
                    let _e10068 = unpack2x16float(_e10041.w);
                    let _e10070 = unpack2x16float(_e10044.x);
                    let _e10126 = ((((((((((vec3<f32>(_e10046.x, _e10046.y, _e10048.x) * 0.282095f) + (vec3<f32>(_e10048.y, _e10050.x, _e10050.y) * _e9124)) + (vec3<f32>(_e10052.x, _e10052.y, _e10054.x) * _e9125)) + (vec3<f32>(_e10054.y, _e10056.x, _e10056.y) * _e9126)) + (vec3<f32>(_e10058.x, _e10058.y, _e10060.x) * _e9128)) + (vec3<f32>(_e10060.y, _e10062.x, _e10062.y) * _e9130)) + (vec3<f32>(_e10064.x, _e10064.y, _e10066.x) * _e9134)) + (vec3<f32>(_e10066.y, _e10068.x, _e10068.y) * _e9135)) + (vec3<f32>(_e10070.x, _e10070.y, unpack2x16float(_e10044.y).x) * _e9139)) * _e10030);
                    let _e10133 = min((_e9121 + vec3<i32>(1i, 1i, 1i)), _e9140);
                    let _e10142 = (_e9091 + ((_e10133.x + (_e9117.x * (_e10133.y + (_e9117.y * _e10133.z)))) * 4i));
                    let _e10149 = ((((((vec3<f32>(_e10133) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9080) * _e9054) * 2f) - _e9054) - _e9053);
                    let _e10155 = (dot((_e10149 * inverseSqrt(max(dot(_e10149, _e10149), 0.0000000001f))), _e9095) + 1f);
                    let _e10161 = (_e10142 + 3i);
                    let _e10165 = global_6.member[_e10161][1u];
                    let _e10170 = (((_e9594 * _e9123.z) * ((0.25f * (_e10155 * _e10155)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10165).y > 0.5f)));
                    let _e10173 = global_6.member[_e10142];
                    let _e10177 = global_6.member[(_e10142 + 1i)];
                    let _e10181 = global_6.member[(_e10142 + 2i)];
                    let _e10184 = global_6.member[_e10161];
                    let _e10186 = unpack2x16float(_e10173.x);
                    let _e10188 = unpack2x16float(_e10173.y);
                    let _e10190 = unpack2x16float(_e10173.z);
                    let _e10192 = unpack2x16float(_e10173.w);
                    let _e10194 = unpack2x16float(_e10177.x);
                    let _e10196 = unpack2x16float(_e10177.y);
                    let _e10198 = unpack2x16float(_e10177.z);
                    let _e10200 = unpack2x16float(_e10177.w);
                    let _e10202 = unpack2x16float(_e10181.x);
                    let _e10204 = unpack2x16float(_e10181.y);
                    let _e10206 = unpack2x16float(_e10181.z);
                    let _e10208 = unpack2x16float(_e10181.w);
                    let _e10210 = unpack2x16float(_e10184.x);
                    let _e10266 = ((((((((((vec3<f32>(_e10186.x, _e10186.y, _e10188.x) * 0.282095f) + (vec3<f32>(_e10188.y, _e10190.x, _e10190.y) * _e9124)) + (vec3<f32>(_e10192.x, _e10192.y, _e10194.x) * _e9125)) + (vec3<f32>(_e10194.y, _e10196.x, _e10196.y) * _e9126)) + (vec3<f32>(_e10198.x, _e10198.y, _e10200.x) * _e9128)) + (vec3<f32>(_e10200.y, _e10202.x, _e10202.y) * _e9130)) + (vec3<f32>(_e10204.x, _e10204.y, _e10206.x) * _e9134)) + (vec3<f32>(_e10206.y, _e10208.x, _e10208.y) * _e9135)) + (vec3<f32>(_e10210.x, _e10210.y, unpack2x16float(_e10184.y).x) * _e9139)) * _e10170);
                    let _e10271 = (((((((vec4<f32>(_e9281.x, _e9281.y, _e9281.z, _e9185) + vec4<f32>(_e9422.x, _e9422.y, _e9422.z, _e9326)) + vec4<f32>(_e9564.x, _e9564.y, _e9564.z, _e9468)) + vec4<f32>(_e9705.x, _e9705.y, _e9705.z, _e9609)) + vec4<f32>(_e9846.x, _e9846.y, _e9846.z, _e9750)) + vec4<f32>(_e9986.x, _e9986.y, _e9986.z, _e9890)) + vec4<f32>(_e10126.x, _e10126.y, _e10126.z, _e10030)) + vec4<f32>(_e10266.x, _e10266.y, _e10266.z, _e10170));
                    phi_31470_ = _e9016;
                    if (_e10271.w > 0.00001f) {
                        phi_31470_ = mix(_e9016, ((max(_e10271.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e10271.w)) * _e9085.z), vec3(_e9073));
                    }
                    let _e10283 = phi_31470_;
                    phi_31469_ = _e10283;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10285 = phi_31469_;
                    phi_30958_ = _e10285;
                    phi_30957_ = (_e9018 + 1i);
                }
            }
            let _e10788 = local_125;
            phi_30959_ = _e10788;
        }
        let _e10288 = phi_30959_;
        phi_30994_ = (_e10288 * _e2919);
    }
    let _e10291 = phi_30994_;
    let _e10294 = global.member_33[3u];
    phi_30995_ = _e10291;
    if (_e10294 > 0.5f) {
        phi_30995_ = (_e10291 / (vec3<f32>(1f, 1f, 1f) + _e10291));
    }
    let _e10299 = phi_30995_;
    global_36 = vec4<f32>(_e10299.x, _e10299.y, _e10299.z, (_e545 * _e550));
    let _e10304 = global_38;
    let _e10305 = global_39;
    switch bitcast<i32>(0u) {
        default: {
            if (_e10305.w <= 0f) {
                phi_31205_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_31205_ = (((_e10305.xy / vec2(_e10305.w)) - (_e10304.xy / vec2(_e10304.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e10319 = phi_31205_;
    global_37 = _e10319;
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
