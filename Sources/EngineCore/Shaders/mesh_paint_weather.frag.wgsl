// Generated from mesh_paint_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: e6c8755342f5ca4c
// glsl-fnv1a64: 8c9a2eed1581cb1e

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
    var phi_28504_: vec2<f32>;
    var phi_28505_: vec2<f32>;
    var phi_28506_: vec2<f32>;
    var phi_28507_: vec2<f32>;
    var phi_28508_: vec2<f32>;
    var phi_28509_: vec2<f32>;
    var phi_28510_: vec2<f32>;
    var phi_28511_: vec2<f32>;
    var phi_28512_: vec2<f32>;
    var phi_28513_: vec4<f32>;
    var phi_28514_: vec4<f32>;
    var phi_28515_: vec4<f32>;
    var phi_28686_: vec4<f32>;
    var phi_28664_: vec2<f32>;
    var phi_28637_: vec4<f32>;
    var phi_28617_: vec2<f32>;
    var phi_28592_: vec4<f32>;
    var phi_28573_: vec2<f32>;
    var phi_28554_: vec3<f32>;
    var phi_28534_: vec3<f32>;
    var phi_28516_: vec4<f32>;
    var phi_28519_: vec3<f32>;
    var phi_28517_: f32;
    var local_28: vec3<f32>;
    var phi_29688_: vec2<f32>;
    var phi_29603_: f32;
    var phi_28714_: vec3<f32>;
    var phi_28522_: vec3<f32>;
    var phi_28549_: vec3<f32>;
    var phi_29475_: vec4<f32>;
    var phi_28531_: vec3<f32>;
    var phi_28523_: vec3<f32>;
    var phi_28604_: vec2<f32>;
    var phi_28605_: vec3<f32>;
    var phi_28655_: vec3<f32>;
    var phi_28648_: vec2<f32>;
    var phi_28649_: vec3<f32>;
    var phi_28704_: vec3<f32>;
    var phi_28697_: vec2<f32>;
    var phi_28698_: vec3<f32>;
    var phi_28705_: vec3<f32>;
    var phi_28525_: vec2<f32>;
    var phi_28526_: vec3<f32>;
    var phi_28708_: vec3<f32>;
    var phi_28707_: vec3<f32>;
    var phi_28706_: vec3<f32>;
    var phi_9130_: bool;
    var phi_9137_: bool;
    var phi_9144_: bool;
    var phi_28727_: i32;
    var phi_28728_: f32;
    var phi_28735_: vec2<f32>;
    var phi_28734_: i32;
    var local_29: vec2<f32>;
    var phi_28736_: vec2<f32>;
    var phi_30808_: vec2<f32>;
    var phi_28744_: vec3<f32>;
    var phi_28745_: vec3<f32>;
    var phi_28760_: vec3<f32>;
    var phi_28757_: vec3<f32>;
    var phi_30768_: vec2<f32>;
    var phi_29985_: f32;
    var phi_29888_: f32;
    var phi_29787_: f32;
    var phi_28759_: vec3<f32>;
    var phi_28756_: vec3<f32>;
    var phi_28761_: f32;
    var phi_6137_: bool;
    var phi_28873_: vec3<f32>;
    var phi_28764_: i32;
    var phi_10183_: bool;
    var local_30: i32;
    var local_31: i32;
    var phi_28766_: f32;
    var local_32: i32;
    var local_33: i32;
    var phi_10373_: bool;
    var phi_10380_: bool;
    var phi_10387_: bool;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: f32;
    var phi_28783_: vec2<f32>;
    var phi_28781_: f32;
    var phi_28780_: f32;
    var phi_28779_: i32;
    var local_38: f32;
    var local_39: f32;
    var phi_28771_: f32;
    var phi_28768_: i32;
    var phi_28777_: f32;
    var phi_28774_: i32;
    var local_40: f32;
    var phi_28778_: f32;
    var phi_28782_: f32;
    var phi_28784_: f32;
    var local_41: i32;
    var local_42: i32;
    var local_43: i32;
    var local_44: bool;
    var phi_28795_: f32;
    var phi_10859_: bool;
    var phi_10866_: bool;
    var phi_10873_: bool;
    var local_45: f32;
    var phi_28813_: vec2<f32>;
    var phi_28811_: f32;
    var phi_28810_: f32;
    var phi_28809_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_28801_: f32;
    var phi_28798_: i32;
    var phi_28807_: f32;
    var phi_28804_: i32;
    var local_48: f32;
    var phi_28808_: f32;
    var phi_28812_: f32;
    var phi_28814_: f32;
    var phi_28840_: f32;
    var phi_28837_: vec3<f32>;
    var phi_28839_: f32;
    var phi_28836_: vec3<f32>;
    var phi_28842_: vec3<f32>;
    var phi_28841_: f32;
    var local_49: f32;
    var local_50: f32;
    var phi_28902_: f32;
    var phi_28901_: f32;
    var phi_28900_: f32;
    var phi_28899_: i32;
    var phi_28909_: f32;
    var phi_28917_: f32;
    var phi_28913_: f32;
    var phi_28908_: f32;
    var phi_28904_: i32;
    var phi_31802_: f32;
    var phi_11362_: bool;
    var phi_11370_: bool;
    var local_51: f32;
    var phi_31806_: f32;
    var phi_31814_: f32;
    var phi_31813_: f32;
    var phi_31811_: f32;
    var phi_31803_: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var phi_28903_: f32;
    var phi_28922_: f32;
    var phi_30120_: f32;
    var phi_30119_: f32;
    var phi_29764_: vec3<f32>;
    var phi_29292_: vec4<f32>;
    var phi_29418_: vec4<f32>;
    var phi_29419_: vec4<f32>;
    var phi_29420_: vec4<f32>;
    var phi_29421_: f32;
    var phi_29446_: vec4<f32>;
    var phi_29458_: vec4<f32>;
    var phi_29459_: vec4<f32>;
    var phi_29460_: vec4<f32>;
    var phi_29539_: f32;
    var phi_30223_: f32;
    var phi_31301_: vec3<f32>;
    var phi_31300_: i32;
    var local_56: vec3<f32>;
    var phi_31302_: vec3<f32>;
    var phi_31312_: vec3<f32>;
    var phi_31311_: i32;
    var phi_31795_: f32;
    var phi_31878_: vec3<f32>;
    var phi_31877_: vec3<f32>;
    var local_57: vec3<f32>;
    var phi_31461_: vec3<f32>;
    var phi_31431_: vec3<f32>;
    var phi_31324_: f32;
    var phi_31321_: vec3<f32>;
    var phi_31318_: f32;
    var phi_31317_: f32;
    var phi_31316_: i32;
    var phi_31907_: f32;
    var phi_31904_: vec3<f32>;
    var phi_31905_: f32;
    var phi_31902_: vec3<f32>;
    var phi_31893_: f32;
    var phi_31888_: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: f32;
    var local_63: f32;
    var local_64: vec3<f32>;
    var local_65: f32;
    var local_66: f32;
    var phi_31409_: f32;
    var phi_31390_: vec3<f32>;
    var phi_31381_: f32;
    var phi_31358_: bool;
    var phi_31441_: vec3<f32>;
    var phi_31442_: vec3<f32>;
    var phi_31474_: vec3<f32>;
    var phi_31475_: vec3<f32>;
    var phi_31471_: u32;
    var phi_15253_: bool;
    var phi_15260_: bool;
    var phi_15267_: bool;
    var phi_15274_: bool;
    var phi_31688_: vec2<f32>;
    var phi_31686_: f32;
    var phi_31685_: f32;
    var phi_31684_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_31676_: f32;
    var phi_31673_: i32;
    var phi_31682_: f32;
    var phi_31679_: i32;
    var local_69: f32;
    var phi_31683_: f32;
    var phi_31687_: f32;
    var phi_15346_: bool;
    var phi_31656_: i32;
    var phi_31655_: i32;
    var phi_31653_: f32;
    var phi_31672_: vec2<f32>;
    var phi_31670_: f32;
    var phi_31669_: f32;
    var phi_31668_: i32;
    var local_70: f32;
    var local_71: f32;
    var phi_31660_: f32;
    var phi_31657_: i32;
    var phi_31666_: f32;
    var phi_31663_: i32;
    var local_72: f32;
    var phi_31667_: f32;
    var phi_31671_: f32;
    var phi_31689_: f32;
    var phi_31752_: vec3<f32>;
    var phi_31473_: vec3<f32>;
    var phi_29569_: vec4<f32>;
    var phi_29583_: vec4<f32>;
    var phi_29584_: vec4<f32>;
    var phi_29585_: vec4<f32>;
    var phi_29774_: f32;
    var phi_29773_: f32;
    var phi_30074_: f32;
    var phi_30073_: f32;
    var phi_30072_: vec3<f32>;
    var phi_30103_: vec3<f32>;
    var phi_30102_: vec3<f32>;
    var phi_30107_: f32;
    var phi_30106_: f32;
    var phi_30237_: vec3<f32>;
    var phi_30140_: vec3<f32>;
    var phi_30139_: i32;
    var local_73: vec3<f32>;
    var phi_30143_: i32;
    var phi_30144_: i32;
    var phi_30150_: i32;
    var phi_30151_: i32;
    var phi_30194_: vec3<f32>;
    var phi_30182_: vec2<f32>;
    var phi_30158_: vec3<f32>;
    var phi_6730_: bool;
    var phi_30178_: f32;
    var phi_30177_: vec3<f32>;
    var phi_30176_: i32;
    var local_74: vec3<f32>;
    var local_75: f32;
    var phi_30179_: vec3<f32>;
    var phi_30203_: vec3<f32>;
    var phi_30244_: vec3<f32>;
    var phi_30243_: i32;
    var phi_31295_: f32;
    var phi_31816_: vec3<f32>;
    var phi_31815_: vec3<f32>;
    var phi_30245_: vec3<f32>;
    var phi_30268_: i32;
    var phi_30269_: i32;
    var phi_30275_: i32;
    var phi_30276_: i32;
    var phi_30282_: vec3<f32>;
    var phi_30364_: vec3<f32>;
    var phi_30298_: f32;
    var phi_30297_: i32;
    var phi_30299_: f32;
    var phi_30300_: vec3<f32>;
    var phi_30301_: vec3<f32>;
    var phi_30302_: i32;
    var phi_30303_: i32;
    var phi_30309_: vec2<u32>;
    var phi_30311_: vec2<u32>;
    var phi_30314_: vec2<u32>;
    var phi_30315_: vec2<u32>;
    var phi_30316_: i32;
    var phi_30317_: i32;
    var phi_30323_: vec2<u32>;
    var phi_30325_: vec2<u32>;
    var phi_30328_: vec2<u32>;
    var phi_30329_: vec2<u32>;
    var phi_31830_: vec3<f32>;
    var phi_31829_: f32;
    var local_76: f32;
    var local_77: vec3<f32>;
    var phi_6852_: bool;
    var phi_30439_: f32;
    var phi_30438_: vec3<f32>;
    var phi_30437_: i32;
    var local_78: vec3<f32>;
    var local_79: f32;
    var phi_30440_: vec3<f32>;
    var phi_30474_: vec3<f32>;
    var phi_30473_: vec3<f32>;
    var phi_31050_: vec3<f32>;
    var phi_30986_: vec3<f32>;
    var phi_30913_: vec3<f32>;
    var phi_30592_: vec3<f32>;
    var phi_30587_: vec3<f32>;
    var phi_30585_: vec2<f32>;
    var phi_30583_: f32;
    var phi_30580_: vec3<f32>;
    var phi_30578_: vec3<f32>;
    var phi_30577_: f32;
    var phi_30576_: f32;
    var phi_30575_: i32;
    var phi_30597_: vec3<f32>;
    var phi_31853_: vec3<f32>;
    var phi_31859_: f32;
    var phi_31856_: vec3<f32>;
    var phi_31865_: vec3<f32>;
    var phi_31863_: vec3<f32>;
    var phi_31861_: vec2<f32>;
    var phi_31864_: vec3<f32>;
    var phi_31862_: vec3<f32>;
    var phi_31860_: vec2<f32>;
    var phi_31857_: f32;
    var phi_31854_: vec3<f32>;
    var phi_31850_: vec3<f32>;
    var phi_31845_: f32;
    var phi_31840_: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: f32;
    var local_83: vec3<f32>;
    var local_84: vec3<f32>;
    var local_85: vec3<f32>;
    var phi_30667_: vec3<f32>;
    var local_86: f32;
    var local_87: f32;
    var local_88: f32;
    var local_89: vec3<f32>;
    var local_90: f32;
    var local_91: f32;
    var local_92: vec2<f32>;
    var local_93: vec3<f32>;
    var phi_30588_: vec3<f32>;
    var local_94: vec2<f32>;
    var local_95: vec3<f32>;
    var phi_30593_: vec3<f32>;
    var local_96: f32;
    var local_97: f32;
    var local_98: vec2<f32>;
    var phi_30668_: f32;
    var phi_30658_: vec3<f32>;
    var phi_30649_: vec3<f32>;
    var phi_30640_: f32;
    var phi_30632_: vec3<f32>;
    var phi_30625_: vec3<f32>;
    var phi_30618_: vec2<f32>;
    var phi_30617_: bool;
    var phi_21848_: bool;
    var phi_21855_: bool;
    var local_99: f32;
    var phi_30906_: vec3<f32>;
    var phi_30905_: vec2<f32>;
    var phi_30923_: vec3<f32>;
    var phi_30924_: vec3<f32>;
    var local_100: bool;
    var phi_31016_: vec3<f32>;
    var local_101: i32;
    var phi_31017_: vec3<f32>;
    var phi_31253_: vec3<f32>;
    var phi_31252_: vec3<f32>;
    var phi_31060_: u32;
    var phi_22403_: bool;
    var phi_22410_: bool;
    var phi_22417_: bool;
    var phi_22424_: bool;
    var phi_31096_: vec2<f32>;
    var phi_31094_: f32;
    var phi_31093_: f32;
    var phi_31092_: i32;
    var local_102: f32;
    var local_103: f32;
    var phi_31084_: f32;
    var phi_31081_: i32;
    var phi_31090_: f32;
    var phi_31087_: i32;
    var local_104: f32;
    var phi_31091_: f32;
    var phi_31095_: f32;
    var phi_22496_: bool;
    var phi_31064_: i32;
    var phi_31063_: i32;
    var phi_31061_: f32;
    var phi_31080_: vec2<f32>;
    var phi_31078_: f32;
    var phi_31077_: f32;
    var phi_31076_: i32;
    var local_105: f32;
    var local_106: f32;
    var phi_31068_: f32;
    var phi_31065_: i32;
    var phi_31074_: f32;
    var phi_31071_: i32;
    var local_107: f32;
    var phi_31075_: f32;
    var phi_31079_: f32;
    var phi_31097_: f32;
    var phi_31250_: vec3<f32>;
    var phi_31476_: vec3<f32>;
    var phi_31477_: vec3<f32>;
    var phi_31472_: vec3<f32>;
    var phi_31578_: f32;
    var phi_31581_: f32;
    var phi_31604_: vec3<f32>;
    var phi_31603_: i32;
    var local_108: vec3<f32>;
    var phi_31605_: vec3<f32>;
    var phi_31609_: vec3<f32>;
    var phi_31608_: i32;
    var phi_31648_: f32;
    var phi_31918_: vec3<f32>;
    var phi_31917_: vec3<f32>;
    var phi_31610_: vec3<f32>;
    var phi_31645_: vec3<f32>;
    var phi_31646_: vec3<f32>;
    var phi_31647_: vec2<f32>;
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
            phi_28504_ = _e401.yz;
        } else {
            phi_28504_ = vec2<f32>(_e401.z, -(_e401.y));
        }
        let _e418 = phi_28504_;
        let _e419 = (_e418 + _e408);
        let _e420 = (_e378 > 1.5f);
        if _e420 {
            phi_28505_ = _e401.zx;
        } else {
            phi_28505_ = _e401.xz;
        }
        let _e424 = phi_28505_;
        let _e425 = (_e424 + _e408);
        if _e411 {
            phi_28506_ = _e401.yx;
        } else {
            phi_28506_ = vec2<f32>(_e401.x, -(_e401.y));
        }
        let _e432 = phi_28506_;
        let _e433 = (_e432 + _e408);
        if _e411 {
            phi_28507_ = _e403.yz;
        } else {
            phi_28507_ = vec2<f32>(_e403.z, -(_e403.y));
        }
        let _e440 = phi_28507_;
        if _e411 {
            phi_28508_ = _e405.yz;
        } else {
            phi_28508_ = vec2<f32>(_e405.z, -(_e405.y));
        }
        let _e447 = phi_28508_;
        let _e452 = vec4<f32>(_e440.x, _e440.y, _e447.x, _e447.y);
        if _e420 {
            phi_28509_ = _e403.zx;
        } else {
            phi_28509_ = _e403.xz;
        }
        let _e456 = phi_28509_;
        if _e420 {
            phi_28510_ = _e405.zx;
        } else {
            phi_28510_ = _e405.xz;
        }
        let _e460 = phi_28510_;
        let _e465 = vec4<f32>(_e456.x, _e456.y, _e460.x, _e460.y);
        if _e411 {
            phi_28511_ = _e403.yx;
        } else {
            phi_28511_ = vec2<f32>(_e403.x, -(_e403.y));
        }
        let _e472 = phi_28511_;
        if _e411 {
            phi_28512_ = _e405.yx;
        } else {
            phi_28512_ = vec2<f32>(_e405.x, -(_e405.y));
        }
        let _e479 = phi_28512_;
        let _e484 = vec4<f32>(_e472.x, _e472.y, _e479.x, _e479.y);
        phi_28513_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e399.x > 0f) {
            let _e489 = textureSampleGrad(global_29, global_12, _e419, _e452.xy, _e452.zw);
            phi_28513_ = (_e489 * _e399.x);
        }
        let _e492 = phi_28513_;
        phi_28514_ = _e492;
        if (_e399.y > 0f) {
            let _e497 = textureSampleGrad(global_29, global_12, _e425, _e465.xy, _e465.zw);
            phi_28514_ = (_e492 + (_e497 * _e399.y));
        }
        let _e501 = phi_28514_;
        phi_28515_ = _e501;
        if (_e399.z > 0f) {
            let _e506 = textureSampleGrad(global_29, global_12, _e433, _e484.xy, _e484.zw);
            phi_28515_ = (_e501 + (_e506 * _e399.z));
        }
        let _e510 = phi_28515_;
        phi_28686_ = _e484;
        phi_28664_ = _e433;
        phi_28637_ = _e465;
        phi_28617_ = _e425;
        phi_28592_ = _e452;
        phi_28573_ = _e419;
        phi_28554_ = _e399;
        phi_28534_ = _e387;
        phi_28516_ = _e510;
    } else {
        let _e511 = textureSample(global_29, global_12, _e371);
        phi_28686_ = vec4<f32>();
        phi_28664_ = vec2<f32>();
        phi_28637_ = vec4<f32>();
        phi_28617_ = vec2<f32>();
        phi_28592_ = vec4<f32>();
        phi_28573_ = vec2<f32>();
        phi_28554_ = vec3<f32>();
        phi_28534_ = vec3<f32>();
        phi_28516_ = _e511;
    }
    let _e513 = phi_28686_;
    let _e515 = phi_28664_;
    let _e517 = phi_28637_;
    let _e519 = phi_28617_;
    let _e521 = phi_28592_;
    let _e523 = phi_28573_;
    let _e525 = phi_28554_;
    let _e527 = phi_28534_;
    let _e529 = phi_28516_;
    let _e530 = global_30;
    let _e531 = _e530.xyz;
    let _e533 = global_15.member;
    let _e536 = _e529.xyz;
    let _e539 = global_30[3u];
    let _e542 = global_15.member[3u];
    let _e546 = global_31;
    let _e548 = (((_e531 * _e533.xyz) * _e536) * _e546.xyz);
    let _e550 = global_31[3u];
    let _e554 = global_15.member_1[0u];
    phi_28519_ = _e548;
    if (_e554 > 0.5f) {
        let _e556 = global_10;
        let _e559 = floor((_e556.xz * vec2<f32>(0.5f, 0.5f)));
        let _e563 = abs((_e559.x + _e559.y));
        phi_28519_ = (_e548 * select(0.75f, 1f, ((_e563 - (floor((_e563 / 2f)) * 2f)) < 0.5f)));
    }
    let _e572 = phi_28519_;
    let _e575 = global_15.member_3[3u];
    phi_29688_ = vec2<f32>(0f, 0f);
    phi_29603_ = 0f;
    phi_28714_ = _e572;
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
                local_109 = (vec2<f32>(_e590.y, _e588.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e623) < -2f) {
                    phi_28517_ = 0f;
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
                phi_28517_ = smoothstep(-(_e951), _e951, ((_e623 + -24.45f) + ((((mix(mix(mix((f32(((_e644 ^ (_e644 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e662 ^ (_e662 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e633.x), mix((f32(((_e682 ^ (_e682 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e700 ^ (_e700 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e633.x), _e633.y), mix(mix((f32(((_e721 ^ (_e721 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e739 ^ (_e739 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e633.x), mix((f32(((_e758 ^ (_e758 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e776 ^ (_e776 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e633.x), _e633.y), _e633.z) * 0.65f) + (mix(mix(mix((f32(((_e806 ^ (_e806 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e824 ^ (_e824 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e795.x), mix((f32(((_e844 ^ (_e844 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e862 ^ (_e862 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e795.x), _e795.y), mix(mix((f32(((_e883 ^ (_e883 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e901 ^ (_e901 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e795.x), mix((f32(((_e920 ^ (_e920 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e938 ^ (_e938 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e795.x), _e795.y), _e795.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e609))));
                break;
            }
        }
        let _e960 = phi_28517_;
        let _e962 = local_28;
        let _e10464 = local_109;
        phi_29688_ = _e10464;
        phi_29603_ = _e960;
        phi_28714_ = mix(_e572, ((_e531 * _e962) * mix(vec3<f32>(1f, 1f, 1f), (_e536 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e960));
    }
    let _e970 = phi_29688_;
    let _e972 = phi_29603_;
    let _e974 = phi_28714_;
    let _e975 = global_8;
    let _e976 = normalize(_e975);
    let _e979 = global_15.member_6[3u];
    let _e980 = (_e979 < -0.5f);
    phi_29475_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_28531_ = _e527;
    phi_28523_ = _e976;
    if _e980 {
        let _e981 = textureSample(global_27, global_12, _e357);
        let _e982 = global_16;
        let _e983 = _e982.xyz;
        let _e986 = (_e983 - (_e976 * dot(_e976, _e983)));
        phi_28522_ = _e976;
        if (dot(_e986, _e986) > 0.000000000001f) {
            let _e989 = normalize(_e986);
            let _e992 = global_16[3u];
            phi_28522_ = normalize((((_e989 * ((_e981.x * 2f) - 1f)) + ((cross(_e976, _e989) * select(1f, -1f, (_e992 < 0f))) * ((_e981.y * 2f) - 1f))) + (_e976 * ((_e981.z * 2f) - 1f))));
        }
        let _e1012 = phi_28522_;
        phi_28549_ = _e527;
        if _e375 {
            let _e1013 = global_18;
            let _e1014 = global_19;
            let _e1015 = global_20;
            phi_28549_ = normalize((transpose(mat3x3<f32>(_e1013, _e1014, _e1015)) * _e1012));
        }
        let _e1021 = phi_28549_;
        phi_29475_ = _e981;
        phi_28531_ = _e1021;
        phi_28523_ = _e1012;
    }
    let _e1023 = phi_29475_;
    let _e1025 = phi_28531_;
    let _e1027 = phi_28523_;
    let _e1030 = global_15.member_6[1u];
    let _e1031 = (_e1030 > 0.5f);
    if (_e1031 && _e375) {
        let _e1035 = global_15.member_7[1u];
        let _e1038 = ((_e1035 > 0.5f) && (_e1035 < 1.5f));
        let _e1040 = sign((_e1025 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_28655_ = vec3<f32>(0f, 0f, 0f);
        if (_e525.x > 0f) {
            let _e1043 = vec3(_e1038);
            let _e1044 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1043);
            let _e1045 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1043);
            let _e1047 = vec3<f32>(_e1040.x, 0f, 0f);
            let _e1050 = textureSampleGrad(global_21, global_12, _e523, _e521.xy, _e521.zw);
            let _e1053 = global_15.member_6[2u];
            if (_e1053 > 0.5f) {
                if (_e1053 > 1.5f) {
                    phi_28604_ = _e1050.xw;
                } else {
                    phi_28604_ = _e1050.xy;
                }
                let _e1059 = phi_28604_;
                let _e1061 = ((_e1059 * 2f) - vec2<f32>(1f, 1f));
                phi_28605_ = vec3<f32>(_e1061.x, _e1061.y, sqrt(clamp((1f - dot(_e1061, _e1061)), 0f, 1f)));
            } else {
                phi_28605_ = ((_e1050.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1073 = phi_28605_;
            let _e1076 = global_15.member_4[2u];
            let _e1078 = (_e1073.xy * _e1076);
            let _e1083 = vec3<f32>(_e1078.x, _e1073.y, _e1073.z);
            let _e1093 = (vec3<f32>(dot(_e1025, _e1044), dot(_e1025, _e1045), dot(_e1025, _e1047)) + vec3<f32>(0f, 0f, 1f));
            let _e1094 = (vec3<f32>(_e1083.x, _e1078.y, _e1083.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1100 = (((_e1093 * dot(_e1093, _e1094)) / vec3(_e1093.z)) - _e1094);
            phi_28655_ = ((((_e1044 * _e1100.x) + (_e1045 * _e1100.y)) + (_e1047 * _e1100.z)) * _e525.x);
        }
        let _e1111 = phi_28655_;
        phi_28704_ = _e1111;
        if (_e525.y > 0f) {
            let _e1115 = vec3((_e1035 > 1.5f));
            let _e1116 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1115);
            let _e1117 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1115);
            let _e1119 = vec3<f32>(0f, _e1040.y, 0f);
            let _e1122 = textureSampleGrad(global_21, global_12, _e519, _e517.xy, _e517.zw);
            let _e1125 = global_15.member_6[2u];
            if (_e1125 > 0.5f) {
                if (_e1125 > 1.5f) {
                    phi_28648_ = _e1122.xw;
                } else {
                    phi_28648_ = _e1122.xy;
                }
                let _e1131 = phi_28648_;
                let _e1133 = ((_e1131 * 2f) - vec2<f32>(1f, 1f));
                phi_28649_ = vec3<f32>(_e1133.x, _e1133.y, sqrt(clamp((1f - dot(_e1133, _e1133)), 0f, 1f)));
            } else {
                phi_28649_ = ((_e1122.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1145 = phi_28649_;
            let _e1148 = global_15.member_4[2u];
            let _e1150 = (_e1145.xy * _e1148);
            let _e1155 = vec3<f32>(_e1150.x, _e1145.y, _e1145.z);
            let _e1165 = (vec3<f32>(dot(_e1025, _e1116), dot(_e1025, _e1117), dot(_e1025, _e1119)) + vec3<f32>(0f, 0f, 1f));
            let _e1166 = (vec3<f32>(_e1155.x, _e1150.y, _e1155.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1172 = (((_e1165 * dot(_e1165, _e1166)) / vec3(_e1165.z)) - _e1166);
            phi_28704_ = (_e1111 + ((((_e1116 * _e1172.x) + (_e1117 * _e1172.y)) + (_e1119 * _e1172.z)) * _e525.y));
        }
        let _e1184 = phi_28704_;
        phi_28705_ = _e1184;
        if (_e525.z > 0f) {
            let _e1187 = vec3(_e1038);
            let _e1188 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1187);
            let _e1189 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1187);
            let _e1191 = vec3<f32>(0f, 0f, _e1040.z);
            let _e1194 = textureSampleGrad(global_21, global_12, _e515, _e513.xy, _e513.zw);
            let _e1197 = global_15.member_6[2u];
            if (_e1197 > 0.5f) {
                if (_e1197 > 1.5f) {
                    phi_28697_ = _e1194.xw;
                } else {
                    phi_28697_ = _e1194.xy;
                }
                let _e1203 = phi_28697_;
                let _e1205 = ((_e1203 * 2f) - vec2<f32>(1f, 1f));
                phi_28698_ = vec3<f32>(_e1205.x, _e1205.y, sqrt(clamp((1f - dot(_e1205, _e1205)), 0f, 1f)));
            } else {
                phi_28698_ = ((_e1194.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1217 = phi_28698_;
            let _e1220 = global_15.member_4[2u];
            let _e1222 = (_e1217.xy * _e1220);
            let _e1227 = vec3<f32>(_e1222.x, _e1217.y, _e1217.z);
            let _e1237 = (vec3<f32>(dot(_e1025, _e1188), dot(_e1025, _e1189), dot(_e1025, _e1191)) + vec3<f32>(0f, 0f, 1f));
            let _e1238 = (vec3<f32>(_e1227.x, _e1222.y, _e1227.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1244 = (((_e1237 * dot(_e1237, _e1238)) / vec3(_e1237.z)) - _e1238);
            phi_28705_ = (_e1184 + ((((_e1188 * _e1244.x) + (_e1189 * _e1244.y)) + (_e1191 * _e1244.z)) * _e525.z));
        }
        let _e1256 = phi_28705_;
        let _e1257 = global_18;
        let _e1258 = global_19;
        let _e1259 = global_20;
        let _e1262 = cross(_e1257, _e1258);
        phi_28706_ = normalize(((mat3x3<f32>(cross(_e1258, _e1259), cross(_e1259, _e1257), _e1262) * _e1256) * select(1f, -1f, (dot(_e1262, _e1259) < 0f))));
    } else {
        phi_28707_ = _e1027;
        if _e1031 {
            let _e1270 = global_16;
            let _e1271 = _e1270.xyz;
            let _e1274 = (_e1271 - (_e1027 * dot(_e1027, _e1271)));
            phi_28708_ = _e1027;
            if (dot(_e1274, _e1274) > 0.000000000001f) {
                let _e1277 = normalize(_e1274);
                let _e1280 = global_16[3u];
                let _e1284 = textureSample(global_21, global_12, _e371);
                let _e1287 = global_15.member_6[2u];
                if (_e1287 > 0.5f) {
                    if (_e1287 > 1.5f) {
                        phi_28525_ = _e1284.xw;
                    } else {
                        phi_28525_ = _e1284.xy;
                    }
                    let _e1293 = phi_28525_;
                    let _e1295 = ((_e1293 * 2f) - vec2<f32>(1f, 1f));
                    phi_28526_ = vec3<f32>(_e1295.x, _e1295.y, sqrt(clamp((1f - dot(_e1295, _e1295)), 0f, 1f)));
                } else {
                    phi_28526_ = ((_e1284.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1307 = phi_28526_;
                let _e1310 = global_15.member_4[2u];
                let _e1312 = (_e1307.xy * _e1310);
                phi_28708_ = normalize((((_e1277 * _e1312.x) + ((cross(_e1027, _e1277) * select(1f, -1f, (_e1280 < 0f))) * _e1312.y)) + (_e1027 * _e1307.z)));
            }
            let _e1323 = phi_28708_;
            phi_28707_ = _e1323;
        }
        let _e1325 = phi_28707_;
        phi_28706_ = _e1325;
    }
    let _e1327 = phi_28706_;
    switch bitcast<i32>(0u) {
        default: {
            let _e1331 = global.member_38[0u];
            let _e1334 = global.member_38[1u];
            let _e1337 = global.member_38[2u];
            if (((_e1331 + _e1334) + _e1337) <= 0f) {
                phi_30768_ = vec2<f32>(0f, 0f);
                phi_29985_ = 0f;
                phi_29888_ = 0f;
                phi_29787_ = 0f;
                phi_28759_ = _e974;
                phi_28756_ = _e1327;
                break;
            }
            let _e1341 = global_9;
            let _e1343 = (_e976 * select(-1f, 1f, _e1341));
            let _e1344 = fwidth(_e1343);
            let _e1346 = global_10;
            let _e1347 = fwidth(_e1346);
            switch bitcast<i32>(0u) {
                default: {
                    let _e1354 = global.member_39[0u];
                    if (_e1354 < 0.5f) {
                        phi_28728_ = 1f;
                        break;
                    }
                    let _e1357 = global.member_37;
                    let _e1359 = (_e1346 + (_e1343 * 0.04f));
                    let _e1364 = (_e1357 * vec4<f32>(_e1359.x, _e1359.y, _e1359.z, 1f));
                    let _e1366 = (_e1364.x <= 0f);
                    phi_9130_ = _e1366;
                    if !(_e1366) {
                        phi_9130_ = (_e1364.y <= 0f);
                    }
                    let _e1371 = phi_9130_;
                    phi_9137_ = _e1371;
                    if !(_e1371) {
                        phi_9137_ = (_e1364.x >= 1f);
                    }
                    let _e1375 = phi_9137_;
                    phi_9144_ = _e1375;
                    if !(_e1375) {
                        phi_9144_ = (_e1364.y >= 1f);
                    }
                    let _e1380 = phi_9144_;
                    if _e1380 {
                        phi_28728_ = 1f;
                        break;
                    }
                    let _e1383 = ((_e1364.xy * _e1354) - vec2<f32>(0.5f, 0.5f));
                    let _e1384 = floor(_e1383);
                    let _e1385 = (_e1383 - _e1384);
                    let _e1386 = i32(_e1354);
                    phi_28727_ = 0i;
                    loop {
                        let _e1388 = phi_28727_;
                        if (_e1388 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1398 = clamp((vec2<i32>(_e1384) + vec2<i32>((_e1388 & 1i), (_e1388 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1386 - 1i)));
                            let _e1405 = global_7.member[((_e1398.y * _e1386) + _e1398.x)];
                            let _e1409 = global.member_39[3u];
                            local_27[_e1388] = select(0f, 1f, (_e1364.z <= (_e1405 + _e1409)));
                            phi_28727_ = (_e1388 + 1i);
                        }
                    }
                    let _e1416 = local_27[0i];
                    let _e1418 = local_27[1i];
                    let _e1422 = local_27[2i];
                    let _e1424 = local_27[3i];
                    phi_28728_ = mix(mix(_e1416, _e1418, _e1385.x), mix(_e1422, _e1424, _e1385.x), _e1385.y);
                    break;
                }
            }
            let _e1429 = phi_28728_;
            if (_e1429 <= 0f) {
                phi_30768_ = vec2<f32>(0f, 0f);
                phi_29985_ = 0f;
                phi_29888_ = 0f;
                phi_29787_ = 0f;
                phi_28759_ = _e974;
                phi_28756_ = _e1327;
                break;
            }
            let _e1432 = _e1346.xz;
            let _e1433 = (_e1432 * 1.3f);
            let _e1434 = floor(_e1433);
            let _e1435 = (_e1433 - _e1434);
            let _e1439 = ((_e1435 * _e1435) * (vec2<f32>(3f, 3f) - (_e1435 * 2f)));
            let _e1443 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1434)) + vec2<i32>(32768i, 32768i)));
            let _e1449 = (((_e1443.x * 1597334677u) ^ (_e1443.y * 3812015801u)) * 1597334677u);
            let _e1460 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1434 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1466 = (((_e1460.x * 1597334677u) ^ (_e1460.y * 3812015801u)) * 1597334677u);
            let _e1479 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1434 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1485 = (((_e1479.x * 1597334677u) ^ (_e1479.y * 3812015801u)) * 1597334677u);
            let _e1496 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1434 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1502 = (((_e1496.x * 1597334677u) ^ (_e1496.y * 3812015801u)) * 1597334677u);
            let _e1513 = (_e1432 * 6.1f);
            let _e1514 = floor(_e1513);
            let _e1515 = (_e1513 - _e1514);
            let _e1519 = ((_e1515 * _e1515) * (vec2<f32>(3f, 3f) - (_e1515 * 2f)));
            let _e1523 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1514)) + vec2<i32>(32768i, 32768i)));
            let _e1529 = (((_e1523.x * 1597334677u) ^ (_e1523.y * 3812015801u)) * 1597334677u);
            let _e1540 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1514 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1546 = (((_e1540.x * 1597334677u) ^ (_e1540.y * 3812015801u)) * 1597334677u);
            let _e1559 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1514 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1565 = (((_e1559.x * 1597334677u) ^ (_e1559.y * 3812015801u)) * 1597334677u);
            let _e1576 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1514 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1582 = (((_e1576.x * 1597334677u) ^ (_e1576.y * 3812015801u)) * 1597334677u);
            let _e1596 = (((mix(mix((f32(((_e1449 ^ (_e1449 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1466 ^ (_e1466 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1439.x), mix((f32(((_e1485 ^ (_e1485 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1502 ^ (_e1502 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1439.x), _e1439.y) * 0.65f) + (mix(mix((f32(((_e1529 ^ (_e1529 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1546 ^ (_e1546 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1519.x), mix((f32(((_e1565 ^ (_e1565 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1582 ^ (_e1582 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1519.x), _e1519.y) * 0.35f)) - 0.5f);
            let _e1603 = ((_e1337 * _e1429) * smoothstep(0f, 0.18f, ((mix(_e1343.y, _e1327.y, 0.35f) + (_e1596 * 0.4f)) - mix(1.05f, 0.05f, _e1337))));
            let _e1608 = (1f - _e1603);
            let _e1610 = (_e1432 * 0.35f);
            let _e1611 = floor(_e1610);
            let _e1612 = (_e1610 - _e1611);
            let _e1616 = ((_e1612 * _e1612) * (vec2<f32>(3f, 3f) - (_e1612 * 2f)));
            let _e1620 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1611)) + vec2<i32>(32768i, 32768i)));
            let _e1626 = (((_e1620.x * 1597334677u) ^ (_e1620.y * 3812015801u)) * 1597334677u);
            let _e1637 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1611 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1643 = (((_e1637.x * 1597334677u) ^ (_e1637.y * 3812015801u)) * 1597334677u);
            let _e1656 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1611 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1662 = (((_e1656.x * 1597334677u) ^ (_e1656.y * 3812015801u)) * 1597334677u);
            let _e1673 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1611 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1679 = (((_e1673.x * 1597334677u) ^ (_e1673.y * 3812015801u)) * 1597334677u);
            let _e1690 = (_e1432 * 1.4f);
            let _e1691 = floor(_e1690);
            let _e1692 = (_e1690 - _e1691);
            let _e1696 = ((_e1692 * _e1692) * (vec2<f32>(3f, 3f) - (_e1692 * 2f)));
            let _e1700 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1691)) + vec2<i32>(32768i, 32768i)));
            let _e1706 = (((_e1700.x * 1597334677u) ^ (_e1700.y * 3812015801u)) * 1597334677u);
            let _e1717 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1691 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1723 = (((_e1717.x * 1597334677u) ^ (_e1717.y * 3812015801u)) * 1597334677u);
            let _e1736 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1691 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1742 = (((_e1736.x * 1597334677u) ^ (_e1736.y * 3812015801u)) * 1597334677u);
            let _e1753 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1691 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1759 = (((_e1753.x * 1597334677u) ^ (_e1753.y * 3812015801u)) * 1597334677u);
            let _e1781 = ((((clamp((((_e1334 * 0.85f) - ((mix(mix((f32(((_e1626 ^ (_e1626 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1643 ^ (_e1643 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1616.x), mix((f32(((_e1662 ^ (_e1662 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1679 ^ (_e1679 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1616.x), _e1616.y) * 0.7f) + (mix(mix((f32(((_e1706 ^ (_e1706 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1723 ^ (_e1723 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1696.x), mix((f32(((_e1742 ^ (_e1742 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1759 ^ (_e1759 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1696.x), _e1696.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e1343.y)) * _e1429) * _e1608) * (1f - smoothstep(0.08f, 0.15f, (length(_e1344) / max(length(_e1347), 0.000001f)))));
            phi_30808_ = vec2<f32>(0f, 0f);
            phi_28744_ = _e1327;
            if (_e1781 > 0f) {
                let _e1786 = global.member_39[1u];
                if (_e1786 > 0f) {
                    let _e1790 = global.member_38[3u];
                    phi_28735_ = vec2<f32>(0f, 0f);
                    phi_28734_ = 0i;
                    loop {
                        let _e1792 = phi_28735_;
                        let _e1794 = phi_28734_;
                        local_29 = _e1792;
                        if (_e1794 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1796 = f32(_e1794);
                            let _e1799 = ((_e1432 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e1796));
                            let _e1800 = floor(_e1799);
                            let _e1808 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1800 + vec2<f32>(3.1f, 3.1f)) + vec2((_e1796 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1814 = (((_e1808.x * 1597334677u) ^ (_e1808.y * 3812015801u)) * 1597334677u);
                            let _e1828 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1800 + vec2<f32>(5.7f, 5.7f)) + vec2((_e1796 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1834 = (((_e1828.x * 1597334677u) ^ (_e1828.y * 3812015801u)) * 1597334677u);
                            let _e1845 = (fract(_e1799) - ((vec2<f32>((f32(((_e1814 ^ (_e1814 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1834 ^ (_e1834 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e1846 = length(_e1845);
                            let _e1849 = clamp((1f - (_e1846 * 2.6f)), 0f, 1f);
                            let _e1856 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1800 + vec2((_e1796 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1862 = (((_e1856.x * 1597334677u) ^ (_e1856.y * 3812015801u)) * 1597334677u);
                            let _e1873 = fract(((f32(((_e1862 ^ (_e1862 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e1790 * (1f + (0.13f * _e1796)))));
                            phi_28735_ = (_e1792 + (((_e1845 / vec2(max(_e1846, 0.0001f))) * ((clamp(((0.2f + (_e1786 * 0.8f)) - _e1873), 0f, 1f) * _e1849) * sin((clamp((((_e1873 - 1f) + _e1849) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_28734_ = (_e1794 + 1i);
                        }
                    }
                    let _e1894 = local_29;
                    phi_28736_ = (_e1894 * _e1786);
                } else {
                    phi_28736_ = vec2<f32>(0f, 0f);
                }
                let _e1897 = phi_28736_;
                phi_30808_ = (_e1897 * _e1781);
                phi_28744_ = normalize(mix(_e1327, normalize((_e1343 + vec3<f32>(_e1897.x, 0f, _e1897.y))), vec3(_e1781)));
            }
            let _e1908 = phi_30808_;
            let _e1910 = phi_28744_;
            phi_28760_ = _e974;
            phi_28757_ = _e1910;
            if (_e1603 > 0f) {
                let _e1912 = (_e1513 + vec2<f32>(7f, 7f));
                let _e1913 = floor(_e1912);
                let _e1914 = (_e1912 - _e1913);
                let _e1918 = ((_e1914 * _e1914) * (vec2<f32>(3f, 3f) - (_e1914 * 2f)));
                let _e1922 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1913)) + vec2<i32>(32768i, 32768i)));
                let _e1928 = (((_e1922.x * 1597334677u) ^ (_e1922.y * 3812015801u)) * 1597334677u);
                let _e1939 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1913 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1945 = (((_e1939.x * 1597334677u) ^ (_e1939.y * 3812015801u)) * 1597334677u);
                let _e1958 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1913 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1964 = (((_e1958.x * 1597334677u) ^ (_e1958.y * 3812015801u)) * 1597334677u);
                let _e1975 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1913 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1981 = (((_e1975.x * 1597334677u) ^ (_e1975.y * 3812015801u)) * 1597334677u);
                let _e2002 = global.member_39[2u];
                if (_e2002 > 0f) {
                    phi_28745_ = (vec3(_e2002) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_28745_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e2007 = phi_28745_;
                phi_28760_ = mix(_e974, _e2007, vec3(_e1603));
                phi_28757_ = normalize(mix(_e1910, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e1596, 0f, (mix(mix((f32(((_e1928 ^ (_e1928 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1945 ^ (_e1945 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1918.x), mix((f32(((_e1964 ^ (_e1964 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1981 ^ (_e1981 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1918.x), _e1918.y) - 0.5f)) * 0.25f))), vec3((_e1603 * 0.85f))));
            }
            let _e2011 = phi_28760_;
            let _e2013 = phi_28757_;
            phi_30768_ = _e1908;
            phi_29985_ = _e1781;
            phi_29888_ = _e1603;
            phi_29787_ = max((((_e1331 * _e1429) * mix(0.55f, 1f, clamp(_e1343.y, 0f, 1f))) * _e1608), _e1781);
            phi_28759_ = _e2011;
            phi_28756_ = _e2013;
            break;
        }
    }
    let _e2015 = phi_30768_;
    let _e2017 = phi_29985_;
    let _e2019 = phi_29888_;
    let _e2021 = phi_29787_;
    let _e2023 = phi_28759_;
    let _e2025 = phi_28756_;
    let _e2028 = global_15.member_5[3u];
    let _e2029 = (_e2028 > 0.5f);
    if _e2029 {
        let _e2032 = global_15.member_1[2u];
        phi_28761_ = clamp(_e2032, 0f, 1f);
    } else {
        phi_28761_ = 0f;
    }
    let _e2035 = phi_28761_;
    phi_6137_ = _e2029;
    if _e2029 {
        let _e2036 = global_9;
        phi_6137_ = !(_e2036);
    }
    let _e2039 = phi_6137_;
    phi_28873_ = _e2025;
    if (_e2039 && (_e2035 <= 0f)) {
        phi_28873_ = -(_e2025);
    }
    let _e2044 = phi_28873_;
    let _e2046 = global.member_4;
    let _e2048 = normalize(_e2046.xyz);
    let _e2050 = global.member_6;
    let _e2051 = _e2050.xyz;
    let _e2052 = global_10;
    let _e2053 = (_e2051 - _e2052);
    let _e2054 = normalize(_e2053);
    let _e2056 = normalize((_e2048 + _e2054));
    let _e2057 = global_9;
    let _e2059 = (_e976 * select(-1f, 1f, _e2057));
    let _e2061 = global_32[0u];
    let _e2062 = (_e2061 > 0.5f);
    let _e2065 = global.member_5[3u];
    phi_30119_ = 1f;
    phi_29764_ = _e2023;
    if ((_e2065 > 0.5f) && _e2062) {
        switch bitcast<i32>(0u) {
            default: {
                let _e2071 = global.member_21[0u];
                let _e2072 = i32(_e2071);
                let _e2074 = global.member_20;
                let _e2079 = global.member_20[3u];
                let _e2080 = (dot(_e2074.xyz, _e2052) + _e2079);
                phi_28764_ = 0i;
                local_49 = _e2080;
                local_50 = _e2080;
                local_51 = _e2080;
                loop {
                    let _e2082 = phi_28764_;
                    local_30 = _e2082;
                    local_31 = _e2082;
                    local_32 = _e2082;
                    local_33 = _e2082;
                    local_34 = _e2082;
                    local_35 = _e2082;
                    local_36 = _e2082;
                    local_41 = _e2082;
                    local_42 = _e2082;
                    local_43 = _e2082;
                    let _e2084 = (_e2082 < (_e2072 - 1i));
                    phi_10183_ = _e2084;
                    if _e2084 {
                        let _e2087 = global.member_16[_e2082];
                        phi_10183_ = (_e2080 > _e2087);
                    }
                    let _e2090 = phi_10183_;
                    if _e2090 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_28764_ = (_e2082 + 1i);
                    }
                }
                let _e2094 = local_30;
                let _e2096 = global.member_16[_e2094];
                if (_e2080 > _e2096) {
                    phi_28842_ = vec3<f32>(1f, 1f, 1f);
                    phi_28841_ = 1f;
                    break;
                }
                let _e2098 = dot(_e2059, _e2048);
                let _e2102 = sqrt(max((1f - (_e2098 * _e2098)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2106 = global.member_25[2u];
                        let _e2107 = (_e2106 <= 0f);
                        local_37 = _e2106;
                        local_44 = _e2107;
                        local_45 = _e2106;
                        if _e2107 {
                            let _e2110 = global.member_22[2u];
                            phi_28766_ = _e2110;
                            break;
                        }
                        let _e2113 = global.member_14[0i];
                        let _e2116 = local_31;
                        let _e2118 = global.member_14[_e2116];
                        let _e2138 = global.member_25[3u];
                        phi_28766_ = max((_e2138 * (length(vec3<f32>(_e2118[0].x, _e2118[1].x, _e2118[2].x)) / length(vec3<f32>(_e2113[0].x, _e2113[1].x, _e2113[2].x)))), min(_e2138, 1f));
                        break;
                    }
                }
                let _e2143 = phi_28766_;
                let _e2146 = local_32;
                let _e2148 = global.member_18[_e2146];
                let _e2153 = (_e2052 + (_e2059 * (_e2148 * (1f + (_e2143 * _e2102)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2157 = local_33;
                        let _e2159 = global.member_14[_e2157];
                        let _e2164 = (_e2159 * vec4<f32>(_e2153.x, _e2153.y, _e2153.z, 1f));
                        let _e2166 = (_e2164.x < 0f);
                        phi_10373_ = _e2166;
                        if !(_e2166) {
                            phi_10373_ = (_e2164.x > 1f);
                        }
                        let _e2170 = phi_10373_;
                        phi_10380_ = _e2170;
                        if !(_e2170) {
                            phi_10380_ = (_e2164.y < 0f);
                        }
                        let _e2175 = phi_10380_;
                        phi_10387_ = _e2175;
                        if !(_e2175) {
                            phi_10387_ = (_e2164.y > 1f);
                        }
                        let _e2180 = phi_10387_;
                        if _e2180 {
                            phi_28784_ = 1f;
                            break;
                        }
                        let _e2182 = local_34;
                        let _e2186 = local_35;
                        let _e2192 = global.member_23;
                        let _e2193 = _e2192.xy;
                        let _e2194 = (vec2<f32>(f32((_e2182 & 1i)), f32((_e2186 >> bitcast<u32>(1i)))) * _e2193);
                        let _e2199 = local_36;
                        let _e2201 = global.member_19[_e2199];
                        let _e2202 = (min(_e2164.z, 1f) - _e2201);
                        let _e2205 = (_e2194 + (_e2164.xy * _e2193));
                        let _e2207 = global.member_22;
                        let _e2208 = _e2207.xy;
                        let _e2209 = (_e2208 * 0.5f);
                        let _e2210 = (_e2194 + _e2209);
                        let _e2212 = ((_e2194 + _e2193) - _e2209);
                        let _e2217 = vec4<f32>(_e2210.x, _e2210.y, _e2212.x, _e2212.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2220 = local_37;
                                let _e2221 = i32(_e2220);
                                if (_e2221 > 0i) {
                                    let _e2224 = global_3;
                                    let _e2228 = global.member_10[3u];
                                    let _e2236 = (fract((52.982918f * fract(dot((_e2224.xy + vec2((5.588238f * _e2228))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_28783_ = vec2<f32>(cos(_e2236), sin(_e2236));
                                    phi_28781_ = 0f;
                                    phi_28780_ = 0f;
                                    phi_28779_ = 0i;
                                    loop {
                                        let _e2243 = phi_28783_;
                                        let _e2245 = phi_28781_;
                                        let _e2247 = phi_28780_;
                                        let _e2249 = phi_28779_;
                                        local_38 = _e2247;
                                        local_39 = _e2245;
                                        if (_e2249 < _e2221) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e2253 = ((f32(_e2249) + 0.5f) * (1f / f32(_e2221)));
                                            let _e2257 = (1f - (0.5f * _e2253));
                                            let _e2262 = clamp((_e2205 + ((_e2243 * sqrt(_e2253)) * (_e2208 * _e2143))), _e2217.xy, _e2217.zw);
                                            let _e2267 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2262.x, _e2262.y, _e2202).xy, _e2202);
                                            phi_28783_ = vec2<f32>(((_e2243.x * -0.7373688f) - (_e2243.y * 0.6754903f)), ((_e2243.x * 0.6754903f) + (_e2243.y * -0.7373688f)));
                                            phi_28781_ = (_e2245 + _e2257);
                                            phi_28780_ = (_e2247 + (_e2257 * _e2267));
                                            phi_28779_ = (_e2249 + 1i);
                                        }
                                    }
                                    let _e2282 = local_38;
                                    let _e2284 = local_39;
                                    phi_28782_ = (_e2282 / _e2284);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2289 = global.member_22[2u];
                                        let _e2290 = i32(_e2289);
                                        if (_e2290 <= 0i) {
                                            let _e2294 = clamp(_e2205, _e2217.xy, _e2217.zw);
                                            let _e2299 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2294.x, _e2294.y, _e2202).xy, _e2202);
                                            phi_28778_ = _e2299;
                                            break;
                                        }
                                        let _e2301 = ((_e2205 / _e2208) + vec2<f32>(0.5f, 0.5f));
                                        let _e2302 = floor(_e2301);
                                        let _e2303 = (_e2301 - _e2302);
                                        let _e2305 = (_e2290 == 1i);
                                        if _e2305 {
                                            let _e2306 = (_e2303 * 2f);
                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e2306);
                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e2306);
                                            let _e2312 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e2303) / _e2312) - vec2<f32>(1f, 1f));
                                            let _e2316 = local_23[1i];
                                            local_24[1i] = ((_e2303 / _e2316) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2320 = (_e2303 * 3f);
                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e2320);
                                            local_23[1i] = vec2<f32>(7f, 7f);
                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e2320);
                                            let _e2328 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e2303 * 2f)) / _e2328) - vec2<f32>(2f, 2f));
                                            let _e2333 = local_23[1i];
                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e2303) / _e2333);
                                            let _e2336 = local_23[2i];
                                            local_24[2i] = ((_e2303 / _e2336) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2341 = select(3i, 2i, _e2305);
                                        phi_28771_ = 0f;
                                        phi_28768_ = 0i;
                                        loop {
                                            let _e2343 = phi_28771_;
                                            let _e2345 = phi_28768_;
                                            local_40 = _e2343;
                                            if (_e2345 < _e2341) {
                                                phi_28777_ = _e2343;
                                                phi_28774_ = 0i;
                                                loop {
                                                    let _e2348 = phi_28777_;
                                                    let _e2350 = phi_28774_;
                                                    local_110 = _e2348;
                                                    if (_e2350 < _e2341) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2354 = local_24[_e2350][0u];
                                                        let _e2357 = local_24[_e2345][1u];
                                                        let _e2363 = clamp((_e2208 * ((_e2302 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2354, _e2357))), _e2217.xy, _e2217.zw);
                                                        let _e2366 = local_23[_e2350][0u];
                                                        let _e2369 = local_23[_e2345][1u];
                                                        let _e2375 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2363.x, _e2363.y, _e2202).xy, _e2202);
                                                        phi_28777_ = (_e2348 + ((_e2366 * _e2369) * _e2375));
                                                        phi_28774_ = (_e2350 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e10531 = local_110;
                                                phi_28771_ = _e10531;
                                                phi_28768_ = (_e2345 + 1i);
                                            }
                                        }
                                        let _e2381 = local_40;
                                        phi_28778_ = (_e2381 * select(0.0069444445f, 0.0625f, _e2305));
                                        break;
                                    }
                                }
                                let _e2384 = phi_28778_;
                                phi_28782_ = _e2384;
                                break;
                            }
                        }
                        let _e2386 = phi_28782_;
                        phi_28784_ = _e2386;
                        break;
                    }
                }
                let _e2388 = phi_28784_;
                local_25 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e2390 = local_41;
                let _e2392 = local_25[_e2390];
                let _e2395 = local_42;
                let _e2397 = global.member_17[_e2395];
                phi_28839_ = _e2388;
                phi_28836_ = _e2392;
                if (_e2080 > _e2397) {
                    let _e2401 = ((_e2080 - _e2397) / (_e2096 - _e2397));
                    let _e2403 = local_43;
                    let _e2404 = (_e2403 + 1i);
                    if (_e2404 < _e2072) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2408 = local_44;
                                if _e2408 {
                                    let _e2411 = global.member_22[2u];
                                    phi_28795_ = _e2411;
                                    break;
                                }
                                let _e2414 = global.member_14[0i];
                                let _e2417 = global.member_14[_e2404];
                                let _e2437 = global.member_25[3u];
                                phi_28795_ = max((_e2437 * (length(vec3<f32>(_e2417[0].x, _e2417[1].x, _e2417[2].x)) / length(vec3<f32>(_e2414[0].x, _e2414[1].x, _e2414[2].x)))), min(_e2437, 1f));
                                break;
                            }
                        }
                        let _e2442 = phi_28795_;
                        let _e2445 = global.member_18[_e2404];
                        let _e2450 = (_e2052 + (_e2059 * (_e2445 * (1f + (_e2442 * _e2102)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2454 = global.member_14[_e2404];
                                let _e2459 = (_e2454 * vec4<f32>(_e2450.x, _e2450.y, _e2450.z, 1f));
                                let _e2461 = (_e2459.x < 0f);
                                phi_10859_ = _e2461;
                                if !(_e2461) {
                                    phi_10859_ = (_e2459.x > 1f);
                                }
                                let _e2465 = phi_10859_;
                                phi_10866_ = _e2465;
                                if !(_e2465) {
                                    phi_10866_ = (_e2459.y < 0f);
                                }
                                let _e2470 = phi_10866_;
                                phi_10873_ = _e2470;
                                if !(_e2470) {
                                    phi_10873_ = (_e2459.y > 1f);
                                }
                                let _e2475 = phi_10873_;
                                if _e2475 {
                                    phi_28814_ = 1f;
                                    break;
                                }
                                let _e2483 = global.member_23;
                                let _e2484 = _e2483.xy;
                                let _e2485 = (vec2<f32>(f32((_e2404 & 1i)), f32((_e2404 >> bitcast<u32>(1i)))) * _e2484);
                                let _e2490 = global.member_19[_e2404];
                                let _e2491 = (min(_e2459.z, 1f) - _e2490);
                                let _e2494 = (_e2485 + (_e2459.xy * _e2484));
                                let _e2496 = global.member_22;
                                let _e2497 = _e2496.xy;
                                let _e2498 = (_e2497 * 0.5f);
                                let _e2499 = (_e2485 + _e2498);
                                let _e2501 = ((_e2485 + _e2484) - _e2498);
                                let _e2506 = vec4<f32>(_e2499.x, _e2499.y, _e2501.x, _e2501.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2509 = local_45;
                                        let _e2510 = i32(_e2509);
                                        if (_e2510 > 0i) {
                                            let _e2513 = global_3;
                                            let _e2517 = global.member_10[3u];
                                            let _e2525 = (fract((52.982918f * fract(dot((_e2513.xy + vec2((5.588238f * _e2517))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28813_ = vec2<f32>(cos(_e2525), sin(_e2525));
                                            phi_28811_ = 0f;
                                            phi_28810_ = 0f;
                                            phi_28809_ = 0i;
                                            loop {
                                                let _e2532 = phi_28813_;
                                                let _e2534 = phi_28811_;
                                                let _e2536 = phi_28810_;
                                                let _e2538 = phi_28809_;
                                                local_46 = _e2536;
                                                local_47 = _e2534;
                                                if (_e2538 < _e2510) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2542 = ((f32(_e2538) + 0.5f) * (1f / f32(_e2510)));
                                                    let _e2546 = (1f - (0.5f * _e2542));
                                                    let _e2551 = clamp((_e2494 + ((_e2532 * sqrt(_e2542)) * (_e2497 * _e2442))), _e2506.xy, _e2506.zw);
                                                    let _e2556 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2551.x, _e2551.y, _e2491).xy, _e2491);
                                                    phi_28813_ = vec2<f32>(((_e2532.x * -0.7373688f) - (_e2532.y * 0.6754903f)), ((_e2532.x * 0.6754903f) + (_e2532.y * -0.7373688f)));
                                                    phi_28811_ = (_e2534 + _e2546);
                                                    phi_28810_ = (_e2536 + (_e2546 * _e2556));
                                                    phi_28809_ = (_e2538 + 1i);
                                                }
                                            }
                                            let _e2571 = local_46;
                                            let _e2573 = local_47;
                                            phi_28812_ = (_e2571 / _e2573);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2578 = global.member_22[2u];
                                                let _e2579 = i32(_e2578);
                                                if (_e2579 <= 0i) {
                                                    let _e2583 = clamp(_e2494, _e2506.xy, _e2506.zw);
                                                    let _e2588 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2583.x, _e2583.y, _e2491).xy, _e2491);
                                                    phi_28808_ = _e2588;
                                                    break;
                                                }
                                                let _e2590 = ((_e2494 / _e2497) + vec2<f32>(0.5f, 0.5f));
                                                let _e2591 = floor(_e2590);
                                                let _e2592 = (_e2590 - _e2591);
                                                let _e2594 = (_e2579 == 1i);
                                                if _e2594 {
                                                    let _e2595 = (_e2592 * 2f);
                                                    local_21[0i] = (vec2<f32>(3f, 3f) - _e2595);
                                                    local_21[1i] = (vec2<f32>(1f, 1f) + _e2595);
                                                    let _e2601 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(2f, 2f) - _e2592) / _e2601) - vec2<f32>(1f, 1f));
                                                    let _e2605 = local_21[1i];
                                                    local_22[1i] = ((_e2592 / _e2605) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2609 = (_e2592 * 3f);
                                                    local_21[0i] = (vec2<f32>(4f, 4f) - _e2609);
                                                    local_21[1i] = vec2<f32>(7f, 7f);
                                                    local_21[2i] = (vec2<f32>(1f, 1f) + _e2609);
                                                    let _e2617 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(3f, 3f) - (_e2592 * 2f)) / _e2617) - vec2<f32>(2f, 2f));
                                                    let _e2622 = local_21[1i];
                                                    local_22[1i] = ((vec2<f32>(3f, 3f) + _e2592) / _e2622);
                                                    let _e2625 = local_21[2i];
                                                    local_22[2i] = ((_e2592 / _e2625) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2630 = select(3i, 2i, _e2594);
                                                phi_28801_ = 0f;
                                                phi_28798_ = 0i;
                                                loop {
                                                    let _e2632 = phi_28801_;
                                                    let _e2634 = phi_28798_;
                                                    local_48 = _e2632;
                                                    if (_e2634 < _e2630) {
                                                        phi_28807_ = _e2632;
                                                        phi_28804_ = 0i;
                                                        loop {
                                                            let _e2637 = phi_28807_;
                                                            let _e2639 = phi_28804_;
                                                            local_111 = _e2637;
                                                            if (_e2639 < _e2630) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2643 = local_22[_e2639][0u];
                                                                let _e2646 = local_22[_e2634][1u];
                                                                let _e2652 = clamp((_e2497 * ((_e2591 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2643, _e2646))), _e2506.xy, _e2506.zw);
                                                                let _e2655 = local_21[_e2639][0u];
                                                                let _e2658 = local_21[_e2634][1u];
                                                                let _e2664 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2652.x, _e2652.y, _e2491).xy, _e2491);
                                                                phi_28807_ = (_e2637 + ((_e2655 * _e2658) * _e2664));
                                                                phi_28804_ = (_e2639 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10556 = local_111;
                                                        phi_28801_ = _e10556;
                                                        phi_28798_ = (_e2634 + 1i);
                                                    }
                                                }
                                                let _e2670 = local_48;
                                                phi_28808_ = (_e2670 * select(0.0069444445f, 0.0625f, _e2594));
                                                break;
                                            }
                                        }
                                        let _e2673 = phi_28808_;
                                        phi_28812_ = _e2673;
                                        break;
                                    }
                                }
                                let _e2675 = phi_28812_;
                                phi_28814_ = _e2675;
                                break;
                            }
                        }
                        let _e2677 = phi_28814_;
                        local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2680 = local_26[_e2404];
                        phi_28840_ = mix(_e2388, _e2677, _e2401);
                        phi_28837_ = mix(_e2392, _e2680, vec3(_e2401));
                    } else {
                        phi_28840_ = mix(_e2388, 1f, _e2401);
                        phi_28837_ = _e2392;
                    }
                    let _e2685 = phi_28840_;
                    let _e2687 = phi_28837_;
                    phi_28839_ = _e2685;
                    phi_28836_ = _e2687;
                }
                let _e2689 = phi_28839_;
                let _e2691 = phi_28836_;
                let _e2694 = global.member_22[3u];
                phi_28842_ = select(vec3<f32>(1f, 1f, 1f), _e2691, vec3((_e2694 > 0.5f)));
                phi_28841_ = _e2689;
                break;
            }
        }
        let _e2699 = phi_28842_;
        let _e2701 = phi_28841_;
        phi_30120_ = _e2701;
        if (_e2701 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2705 = smoothstep(0f, 0.05f, dot(_e2044, _e2048));
                    let _e2708 = global.member_21[1u];
                    if ((_e2708 < 0.5f) || (_e2705 <= 0f)) {
                        phi_28922_ = 1f;
                        break;
                    }
                    let _e2714 = global.member_24[3u];
                    let _e2715 = i32(_e2714);
                    let _e2716 = global_3;
                    let _e2718 = vec2<i32>(_e2716.xy);
                    let _e2728 = i32(_e2708);
                    let _e2730 = local_49;
                    let _e2734 = local_50;
                    phi_28902_ = 0f;
                    phi_28901_ = 255f;
                    phi_28900_ = 0f;
                    phi_28899_ = -1i;
                    phi_28909_ = (0.1f * _e2734);
                    loop {
                        let _e2737 = phi_28902_;
                        let _e2739 = phi_28901_;
                        let _e2741 = phi_28900_;
                        let _e2743 = phi_28899_;
                        let _e2745 = phi_28909_;
                        local_52 = _e2741;
                        local_53 = _e2741;
                        local_54 = _e2737;
                        local_55 = _e2739;
                        if (_e2743 <= 1i) {
                            phi_28917_ = _e2741;
                            phi_28913_ = _e2737;
                            phi_28908_ = _e2745;
                            phi_28904_ = -1i;
                            phi_31802_ = _e2739;
                            loop {
                                let _e2748 = phi_28917_;
                                let _e2750 = phi_28913_;
                                let _e2752 = phi_28908_;
                                let _e2754 = phi_28904_;
                                let _e2756 = phi_31802_;
                                local_112 = _e2750;
                                local_113 = _e2756;
                                local_114 = _e2748;
                                local_115 = _e2752;
                                if (_e2754 <= 1i) {
                                    let _e2759 = ((_e2718 >> bitcast<vec2<u32>>(vec2(_e2715))) + vec2<i32>(_e2754, _e2743));
                                    let _e2761 = (_e2759.x < 0i);
                                    phi_11362_ = _e2761;
                                    if !(_e2761) {
                                        phi_11362_ = (_e2759.y < 0i);
                                    }
                                    let _e2766 = phi_11362_;
                                    phi_11370_ = _e2766;
                                    if !(_e2766) {
                                        phi_11370_ = (_e2759.x >= _e2728);
                                    }
                                    let _e2770 = phi_11370_;
                                    if _e2770 {
                                        phi_31814_ = _e2748;
                                        phi_31813_ = _e2750;
                                        phi_31811_ = _e2752;
                                        phi_31803_ = _e2756;
                                        continue;
                                    }
                                    let _e2775 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2718) / vec2(f32((1i << bitcast<u32>(_e2715))))) - vec2<f32>(_e2759)))), vec2<f32>(0f, 0f));
                                    let _e2778 = (_e2775.x * _e2775.y);
                                    let _e2784 = global_4.member[((_e2759.y * _e2728) + _e2759.x)];
                                    let _e2788 = local_51;
                                    let _e2790 = abs((bitcast<f32>((_e2784 & 4294967040u)) - _e2788));
                                    let _e2791 = (_e2790 < _e2752);
                                    phi_31806_ = _e2756;
                                    if _e2791 {
                                        phi_31806_ = f32((_e2784 & 255u));
                                    }
                                    let _e2795 = phi_31806_;
                                    let _e2796 = select(_e2752, _e2790, _e2791);
                                    if ((_e2778 <= 0f) || (_e2790 > ((0.005f * _e2730) + 0.001f))) {
                                        phi_31814_ = _e2748;
                                        phi_31813_ = _e2750;
                                        phi_31811_ = _e2796;
                                        phi_31803_ = _e2795;
                                        continue;
                                    }
                                    phi_31814_ = (_e2748 + _e2778);
                                    phi_31813_ = (_e2750 + (_e2778 * f32((_e2784 & 255u))));
                                    phi_31811_ = _e2796;
                                    phi_31803_ = _e2795;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2806 = phi_31814_;
                                    let _e2808 = phi_31813_;
                                    let _e2810 = phi_31811_;
                                    let _e2812 = phi_31803_;
                                    phi_28917_ = _e2806;
                                    phi_28913_ = _e2808;
                                    phi_28908_ = _e2810;
                                    phi_28904_ = (_e2754 + 1i);
                                    phi_31802_ = _e2812;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e10574 = local_112;
                            phi_28902_ = _e10574;
                            let _e10577 = local_113;
                            phi_28901_ = _e10577;
                            let _e10580 = local_114;
                            phi_28900_ = _e10580;
                            phi_28899_ = (_e2743 + 1i);
                            let _e10584 = local_115;
                            phi_28909_ = _e10584;
                        }
                    }
                    let _e2816 = local_52;
                    if (_e2816 > 0f) {
                        let _e2819 = local_53;
                        let _e2822 = local_54;
                        phi_28903_ = (_e2822 / (255f * _e2819));
                    } else {
                        let _e2825 = local_55;
                        phi_28903_ = (_e2825 * 0.003921569f);
                    }
                    let _e2828 = phi_28903_;
                    phi_28922_ = mix(1f, _e2828, _e2705);
                    break;
                }
            }
            let _e2831 = phi_28922_;
            phi_30120_ = (_e2701 * _e2831);
        }
        let _e2834 = phi_30120_;
        phi_30119_ = _e2834;
        phi_29764_ = (_e2023 * _e2699);
    }
    let _e2837 = phi_30119_;
    let _e2839 = phi_29764_;
    let _e2841 = global.member_5;
    let _e2845 = global.member_4[3u];
    let _e2846 = (_e2841.xyz * _e2845);
    let _e2847 = (_e979 > 0.5f);
    if _e2847 {
        phi_29421_ = 1f;
    } else {
        let _e2850 = global_15.member_4[3u];
        if _e375 {
            phi_29292_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e525.x > 0f) {
                let _e2855 = textureSampleGrad(global_27, global_12, _e523, _e521.xy, _e521.zw);
                phi_29292_ = (_e2855 * _e525.x);
            }
            let _e2858 = phi_29292_;
            phi_29418_ = _e2858;
            if (_e525.y > 0f) {
                let _e2863 = textureSampleGrad(global_27, global_12, _e519, _e517.xy, _e517.zw);
                phi_29418_ = (_e2858 + (_e2863 * _e525.y));
            }
            let _e2867 = phi_29418_;
            phi_29419_ = _e2867;
            if (_e525.z > 0f) {
                let _e2872 = textureSampleGrad(global_27, global_12, _e515, _e513.xy, _e513.zw);
                phi_29419_ = (_e2867 + (_e2872 * _e525.z));
            }
            let _e2876 = phi_29419_;
            phi_29420_ = _e2876;
        } else {
            let _e2877 = textureSample(global_27, global_12, _e371);
            phi_29420_ = _e2877;
        }
        let _e2879 = phi_29420_;
        phi_29421_ = (1f + (_e2850 * (_e2879.x - 1f)));
    }
    let _e2885 = phi_29421_;
    phi_29539_ = _e2885;
    if _e980 {
        let _e2888 = global_15.member_4[3u];
        if _e375 {
            phi_29446_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e525.x > 0f) {
                let _e2893 = textureSampleGrad(global_33, global_12, _e523, _e521.xy, _e521.zw);
                phi_29446_ = (_e2893 * _e525.x);
            }
            let _e2896 = phi_29446_;
            phi_29458_ = _e2896;
            if (_e525.y > 0f) {
                let _e2901 = textureSampleGrad(global_33, global_12, _e519, _e517.xy, _e517.zw);
                phi_29458_ = (_e2896 + (_e2901 * _e525.y));
            }
            let _e2905 = phi_29458_;
            phi_29459_ = _e2905;
            if (_e525.z > 0f) {
                let _e2910 = textureSampleGrad(global_33, global_12, _e515, _e513.xy, _e513.zw);
                phi_29459_ = (_e2905 + (_e2910 * _e525.z));
            }
            let _e2914 = phi_29459_;
            phi_29460_ = _e2914;
        } else {
            let _e2915 = textureSample(global_33, global_12, _e371);
            phi_29460_ = _e2915;
        }
        let _e2917 = phi_29460_;
        phi_29539_ = ((1f + (_e2888 * (_e2917.x - 1f))) * _e1023.w);
    }
    let _e2925 = phi_29539_;
    let _e2927 = global_16[3u];
    let _e2928 = abs(_e2927);
    phi_30223_ = _e2925;
    if (_e2928 > 0f) {
        phi_30223_ = (_e2925 * min(_e2928, 1f));
    }
    let _e2933 = phi_30223_;
    if !(_e2029) {
        let _e2936 = (_e2839 * mix(1f, 0.55f, _e2021));
        let _e2937 = dot(_e2044, _e2048);
        let _e2944 = global_15.member_1[3u];
        let _e2948 = global_15.member_1[2u];
        let _e2955 = global.member_29[0u];
        if (_e2955 > 0.5f) {
            let _e2958 = global.member_29;
            let _e2965 = ((_e2958.z * _e2044.x) - (_e2958.w * _e2044.z));
            let _e2969 = ((_e2958.w * _e2044.x) + (_e2958.z * _e2044.z));
            let _e2973 = (1.092548f * _e2965);
            local_20 = array<f32, 9>(0.282095f, (0.488603f * _e2044.y), (0.488603f * _e2969), (0.488603f * _e2965), (_e2973 * _e2044.y), ((1.092548f * _e2044.y) * _e2969), (0.315392f * (((3f * _e2969) * _e2969) - 1f)), (_e2973 * _e2969), (0.546274f * ((_e2965 * _e2965) - (_e2044.y * _e2044.y))));
            phi_31301_ = vec3<f32>(0f, 0f, 0f);
            phi_31300_ = 0i;
            loop {
                let _e2988 = phi_31301_;
                let _e2990 = phi_31300_;
                local_56 = _e2988;
                if (_e2990 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2994 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e2990, 0i)), 0i);
                    let _e2997 = local_20[_e2990];
                    phi_31301_ = (_e2988 + (_e2994.xyz * _e2997));
                    phi_31300_ = (_e2990 + 1i);
                }
            }
            let _e3002 = local_56;
            let _e3006 = global.member_29[1u];
            phi_31302_ = (max(_e3002, vec3<f32>(0f, 0f, 0f)) * _e3006);
        } else {
            let _e3009 = global.member_9;
            let _e3012 = global.member_8;
            let _e3021 = global.member_8[3u];
            phi_31302_ = (mix(_e3009.xyz, _e3012.xyz, vec3(((_e2044.y * 0.5f) + 0.5f))) * _e3021);
        }
        let _e3024 = phi_31302_;
        let _e3030 = ((_e2936 * ((_e3024 * _e2933) + ((_e2846 * max(_e2937, 0f)) * _e2837))) + ((_e2846 * ((pow(max(dot(_e2044, _e2056), 0f), _e2944) * _e2948) * step(0f, _e2937))) * _e2837));
        let _e3033 = global.member_34[1u];
        phi_31461_ = _e3030;
        phi_31431_ = _e3024;
        if (_e3033 > 0.5f) {
            let _e3038 = global.member_34[0u];
            phi_31312_ = _e3024;
            phi_31311_ = 0i;
            loop {
                let _e3041 = phi_31312_;
                let _e3043 = phi_31311_;
                local_57 = _e3041;
                local_116 = _e3041;
                if (_e3043 < i32(_e3033)) {
                    let _e3046 = (8i * (i32(_e3038) + _e3043));
                    let _e3050 = global_6.member[(_e3046 + 3i)];
                    let _e3051 = bitcast<vec4<f32>>(_e3050);
                    let _e3054 = global_6.member[_e3046];
                    let _e3055 = bitcast<vec4<f32>>(_e3054);
                    let _e3059 = global_6.member[(_e3046 + 1i)];
                    let _e3060 = bitcast<vec4<f32>>(_e3059);
                    let _e3064 = global_6.member[(_e3046 + 2i)];
                    let _e3065 = bitcast<vec4<f32>>(_e3064);
                    let _e3066 = _e3055.xyz;
                    let _e3070 = _e3060.xyz;
                    let _e3074 = _e3065.xyz;
                    let _e3078 = vec3<f32>((dot(_e3066, _e2052) + _e3055.w), (dot(_e3070, _e2052) + _e3060.w), (dot(_e3074, _e2052) + _e3065.w));
                    let _e3079 = _e3051.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e3083 = (_e3079 - abs(_e3078));
                            let _e3088 = min(_e3083.x, min(_e3083.y, _e3083.z));
                            if (_e3088 <= 0f) {
                                phi_31795_ = 0f;
                                break;
                            }
                            if (_e3051.w <= 0f) {
                                phi_31795_ = 1f;
                                break;
                            }
                            let _e3092 = min((_e3088 / _e3051.w), 1f);
                            phi_31795_ = ((_e3092 * _e3092) * (3f - (2f * _e3092)));
                            break;
                        }
                    }
                    let _e3098 = phi_31795_;
                    if (_e3098 <= 0f) {
                        phi_31877_ = _e3041;
                        continue;
                    }
                    let _e3103 = global_6.member[(_e3046 + 4i)];
                    let _e3105 = bitcast<vec4<f32>>(_e3103).xyz;
                    let _e3109 = global_6.member[(_e3046 + 5i)];
                    let _e3110 = bitcast<vec4<f32>>(_e3109);
                    let _e3115 = global_6.member[(_e3046 + 6i)][0u];
                    let _e3116 = bitcast<i32>(_e3115);
                    let _e3117 = dot(_e3066, _e2044);
                    let _e3118 = dot(_e3070, _e2044);
                    let _e3119 = dot(_e3074, _e2044);
                    let _e3120 = vec3<f32>(_e3117, _e3118, _e3119);
                    let _e3126 = ((_e2052 + (_e2044 * _e3110.x)) + (_e2054 * _e3110.y));
                    let _e3141 = clamp(((((vec3<f32>((dot(_e3066, _e3126) + _e3055.w), (dot(_e3070, _e3126) + _e3060.w), (dot(_e3074, _e3126) + _e3065.w)) + _e3079) / max((_e3079 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e3105) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e3105 - vec3<f32>(1f, 1f, 1f)));
                    let _e3142 = vec3<i32>(_e3105);
                    let _e3146 = min(vec3<i32>(_e3141), max((_e3142 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e3148 = (_e3141 - vec3<f32>(_e3146));
                    let _e3149 = (0.488603f * _e3118);
                    let _e3150 = (0.488603f * _e3119);
                    let _e3151 = (0.488603f * _e3117);
                    let _e3152 = (1.092548f * _e3117);
                    let _e3153 = (_e3152 * _e3118);
                    let _e3155 = ((1.092548f * _e3118) * _e3119);
                    let _e3159 = (0.315392f * (((3f * _e3119) * _e3119) - 1f));
                    let _e3160 = (_e3152 * _e3119);
                    let _e3164 = (0.546274f * ((_e3117 * _e3117) - (_e3118 * _e3118)));
                    let _e3165 = (_e3142 - vec3<i32>(1i, 1i, 1i));
                    let _e3166 = min(_e3146, _e3165);
                    let _e3177 = (_e3116 + ((_e3166.x + (_e3142.x * (_e3166.y + (_e3142.y * _e3166.z)))) * 4i));
                    let _e3178 = (vec3<f32>(1f, 1f, 1f) - _e3148);
                    let _e3185 = ((((((vec3<f32>(_e3166) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3105) * _e3079) * 2f) - _e3079) - _e3078);
                    let _e3191 = (dot((_e3185 * inverseSqrt(max(dot(_e3185, _e3185), 0.0000000001f))), _e3120) + 1f);
                    let _e3194 = (_e3178.x * _e3178.y);
                    let _e3201 = (_e3177 + 3i);
                    let _e3205 = global_6.member[_e3201][1u];
                    let _e3210 = (((_e3194 * _e3178.z) * ((0.25f * (_e3191 * _e3191)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3205).y > 0.5f)));
                    let _e3213 = global_6.member[_e3177];
                    let _e3217 = global_6.member[(_e3177 + 1i)];
                    let _e3221 = global_6.member[(_e3177 + 2i)];
                    let _e3224 = global_6.member[_e3201];
                    let _e3226 = unpack2x16float(_e3213.x);
                    let _e3228 = unpack2x16float(_e3213.y);
                    let _e3230 = unpack2x16float(_e3213.z);
                    let _e3232 = unpack2x16float(_e3213.w);
                    let _e3234 = unpack2x16float(_e3217.x);
                    let _e3236 = unpack2x16float(_e3217.y);
                    let _e3238 = unpack2x16float(_e3217.z);
                    let _e3240 = unpack2x16float(_e3217.w);
                    let _e3242 = unpack2x16float(_e3221.x);
                    let _e3244 = unpack2x16float(_e3221.y);
                    let _e3246 = unpack2x16float(_e3221.z);
                    let _e3248 = unpack2x16float(_e3221.w);
                    let _e3250 = unpack2x16float(_e3224.x);
                    let _e3306 = ((((((((((vec3<f32>(_e3226.x, _e3226.y, _e3228.x) * 0.282095f) + (vec3<f32>(_e3228.y, _e3230.x, _e3230.y) * _e3149)) + (vec3<f32>(_e3232.x, _e3232.y, _e3234.x) * _e3150)) + (vec3<f32>(_e3234.y, _e3236.x, _e3236.y) * _e3151)) + (vec3<f32>(_e3238.x, _e3238.y, _e3240.x) * _e3153)) + (vec3<f32>(_e3240.y, _e3242.x, _e3242.y) * _e3155)) + (vec3<f32>(_e3244.x, _e3244.y, _e3246.x) * _e3159)) + (vec3<f32>(_e3246.y, _e3248.x, _e3248.y) * _e3160)) + (vec3<f32>(_e3250.x, _e3250.y, unpack2x16float(_e3224.y).x) * _e3164)) * _e3210);
                    let _e3312 = min((_e3146 + vec3<i32>(1i, 0i, 0i)), _e3165);
                    let _e3321 = (_e3116 + ((_e3312.x + (_e3142.x * (_e3312.y + (_e3142.y * _e3312.z)))) * 4i));
                    let _e3328 = ((((((vec3<f32>(_e3312) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3105) * _e3079) * 2f) - _e3079) - _e3078);
                    let _e3334 = (dot((_e3328 * inverseSqrt(max(dot(_e3328, _e3328), 0.0000000001f))), _e3120) + 1f);
                    let _e3336 = (_e3148.x * _e3178.y);
                    let _e3342 = (_e3321 + 3i);
                    let _e3346 = global_6.member[_e3342][1u];
                    let _e3351 = (((_e3336 * _e3178.z) * ((0.25f * (_e3334 * _e3334)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3346).y > 0.5f)));
                    let _e3354 = global_6.member[_e3321];
                    let _e3358 = global_6.member[(_e3321 + 1i)];
                    let _e3362 = global_6.member[(_e3321 + 2i)];
                    let _e3365 = global_6.member[_e3342];
                    let _e3367 = unpack2x16float(_e3354.x);
                    let _e3369 = unpack2x16float(_e3354.y);
                    let _e3371 = unpack2x16float(_e3354.z);
                    let _e3373 = unpack2x16float(_e3354.w);
                    let _e3375 = unpack2x16float(_e3358.x);
                    let _e3377 = unpack2x16float(_e3358.y);
                    let _e3379 = unpack2x16float(_e3358.z);
                    let _e3381 = unpack2x16float(_e3358.w);
                    let _e3383 = unpack2x16float(_e3362.x);
                    let _e3385 = unpack2x16float(_e3362.y);
                    let _e3387 = unpack2x16float(_e3362.z);
                    let _e3389 = unpack2x16float(_e3362.w);
                    let _e3391 = unpack2x16float(_e3365.x);
                    let _e3447 = ((((((((((vec3<f32>(_e3367.x, _e3367.y, _e3369.x) * 0.282095f) + (vec3<f32>(_e3369.y, _e3371.x, _e3371.y) * _e3149)) + (vec3<f32>(_e3373.x, _e3373.y, _e3375.x) * _e3150)) + (vec3<f32>(_e3375.y, _e3377.x, _e3377.y) * _e3151)) + (vec3<f32>(_e3379.x, _e3379.y, _e3381.x) * _e3153)) + (vec3<f32>(_e3381.y, _e3383.x, _e3383.y) * _e3155)) + (vec3<f32>(_e3385.x, _e3385.y, _e3387.x) * _e3159)) + (vec3<f32>(_e3387.y, _e3389.x, _e3389.y) * _e3160)) + (vec3<f32>(_e3391.x, _e3391.y, unpack2x16float(_e3365.y).x) * _e3164)) * _e3351);
                    let _e3454 = min((_e3146 + vec3<i32>(0i, 1i, 0i)), _e3165);
                    let _e3463 = (_e3116 + ((_e3454.x + (_e3142.x * (_e3454.y + (_e3142.y * _e3454.z)))) * 4i));
                    let _e3470 = ((((((vec3<f32>(_e3454) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3105) * _e3079) * 2f) - _e3079) - _e3078);
                    let _e3476 = (dot((_e3470 * inverseSqrt(max(dot(_e3470, _e3470), 0.0000000001f))), _e3120) + 1f);
                    let _e3478 = (_e3178.x * _e3148.y);
                    let _e3484 = (_e3463 + 3i);
                    let _e3488 = global_6.member[_e3484][1u];
                    let _e3493 = (((_e3478 * _e3178.z) * ((0.25f * (_e3476 * _e3476)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3488).y > 0.5f)));
                    let _e3496 = global_6.member[_e3463];
                    let _e3500 = global_6.member[(_e3463 + 1i)];
                    let _e3504 = global_6.member[(_e3463 + 2i)];
                    let _e3507 = global_6.member[_e3484];
                    let _e3509 = unpack2x16float(_e3496.x);
                    let _e3511 = unpack2x16float(_e3496.y);
                    let _e3513 = unpack2x16float(_e3496.z);
                    let _e3515 = unpack2x16float(_e3496.w);
                    let _e3517 = unpack2x16float(_e3500.x);
                    let _e3519 = unpack2x16float(_e3500.y);
                    let _e3521 = unpack2x16float(_e3500.z);
                    let _e3523 = unpack2x16float(_e3500.w);
                    let _e3525 = unpack2x16float(_e3504.x);
                    let _e3527 = unpack2x16float(_e3504.y);
                    let _e3529 = unpack2x16float(_e3504.z);
                    let _e3531 = unpack2x16float(_e3504.w);
                    let _e3533 = unpack2x16float(_e3507.x);
                    let _e3589 = ((((((((((vec3<f32>(_e3509.x, _e3509.y, _e3511.x) * 0.282095f) + (vec3<f32>(_e3511.y, _e3513.x, _e3513.y) * _e3149)) + (vec3<f32>(_e3515.x, _e3515.y, _e3517.x) * _e3150)) + (vec3<f32>(_e3517.y, _e3519.x, _e3519.y) * _e3151)) + (vec3<f32>(_e3521.x, _e3521.y, _e3523.x) * _e3153)) + (vec3<f32>(_e3523.y, _e3525.x, _e3525.y) * _e3155)) + (vec3<f32>(_e3527.x, _e3527.y, _e3529.x) * _e3159)) + (vec3<f32>(_e3529.y, _e3531.x, _e3531.y) * _e3160)) + (vec3<f32>(_e3533.x, _e3533.y, unpack2x16float(_e3507.y).x) * _e3164)) * _e3493);
                    let _e3596 = min((_e3146 + vec3<i32>(1i, 1i, 0i)), _e3165);
                    let _e3605 = (_e3116 + ((_e3596.x + (_e3142.x * (_e3596.y + (_e3142.y * _e3596.z)))) * 4i));
                    let _e3612 = ((((((vec3<f32>(_e3596) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3105) * _e3079) * 2f) - _e3079) - _e3078);
                    let _e3618 = (dot((_e3612 * inverseSqrt(max(dot(_e3612, _e3612), 0.0000000001f))), _e3120) + 1f);
                    let _e3619 = (_e3148.x * _e3148.y);
                    let _e3625 = (_e3605 + 3i);
                    let _e3629 = global_6.member[_e3625][1u];
                    let _e3634 = (((_e3619 * _e3178.z) * ((0.25f * (_e3618 * _e3618)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3629).y > 0.5f)));
                    let _e3637 = global_6.member[_e3605];
                    let _e3641 = global_6.member[(_e3605 + 1i)];
                    let _e3645 = global_6.member[(_e3605 + 2i)];
                    let _e3648 = global_6.member[_e3625];
                    let _e3650 = unpack2x16float(_e3637.x);
                    let _e3652 = unpack2x16float(_e3637.y);
                    let _e3654 = unpack2x16float(_e3637.z);
                    let _e3656 = unpack2x16float(_e3637.w);
                    let _e3658 = unpack2x16float(_e3641.x);
                    let _e3660 = unpack2x16float(_e3641.y);
                    let _e3662 = unpack2x16float(_e3641.z);
                    let _e3664 = unpack2x16float(_e3641.w);
                    let _e3666 = unpack2x16float(_e3645.x);
                    let _e3668 = unpack2x16float(_e3645.y);
                    let _e3670 = unpack2x16float(_e3645.z);
                    let _e3672 = unpack2x16float(_e3645.w);
                    let _e3674 = unpack2x16float(_e3648.x);
                    let _e3730 = ((((((((((vec3<f32>(_e3650.x, _e3650.y, _e3652.x) * 0.282095f) + (vec3<f32>(_e3652.y, _e3654.x, _e3654.y) * _e3149)) + (vec3<f32>(_e3656.x, _e3656.y, _e3658.x) * _e3150)) + (vec3<f32>(_e3658.y, _e3660.x, _e3660.y) * _e3151)) + (vec3<f32>(_e3662.x, _e3662.y, _e3664.x) * _e3153)) + (vec3<f32>(_e3664.y, _e3666.x, _e3666.y) * _e3155)) + (vec3<f32>(_e3668.x, _e3668.y, _e3670.x) * _e3159)) + (vec3<f32>(_e3670.y, _e3672.x, _e3672.y) * _e3160)) + (vec3<f32>(_e3674.x, _e3674.y, unpack2x16float(_e3648.y).x) * _e3164)) * _e3634);
                    let _e3737 = min((_e3146 + vec3<i32>(0i, 0i, 1i)), _e3165);
                    let _e3746 = (_e3116 + ((_e3737.x + (_e3142.x * (_e3737.y + (_e3142.y * _e3737.z)))) * 4i));
                    let _e3753 = ((((((vec3<f32>(_e3737) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3105) * _e3079) * 2f) - _e3079) - _e3078);
                    let _e3759 = (dot((_e3753 * inverseSqrt(max(dot(_e3753, _e3753), 0.0000000001f))), _e3120) + 1f);
                    let _e3766 = (_e3746 + 3i);
                    let _e3770 = global_6.member[_e3766][1u];
                    let _e3775 = (((_e3194 * _e3148.z) * ((0.25f * (_e3759 * _e3759)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3770).y > 0.5f)));
                    let _e3778 = global_6.member[_e3746];
                    let _e3782 = global_6.member[(_e3746 + 1i)];
                    let _e3786 = global_6.member[(_e3746 + 2i)];
                    let _e3789 = global_6.member[_e3766];
                    let _e3791 = unpack2x16float(_e3778.x);
                    let _e3793 = unpack2x16float(_e3778.y);
                    let _e3795 = unpack2x16float(_e3778.z);
                    let _e3797 = unpack2x16float(_e3778.w);
                    let _e3799 = unpack2x16float(_e3782.x);
                    let _e3801 = unpack2x16float(_e3782.y);
                    let _e3803 = unpack2x16float(_e3782.z);
                    let _e3805 = unpack2x16float(_e3782.w);
                    let _e3807 = unpack2x16float(_e3786.x);
                    let _e3809 = unpack2x16float(_e3786.y);
                    let _e3811 = unpack2x16float(_e3786.z);
                    let _e3813 = unpack2x16float(_e3786.w);
                    let _e3815 = unpack2x16float(_e3789.x);
                    let _e3871 = ((((((((((vec3<f32>(_e3791.x, _e3791.y, _e3793.x) * 0.282095f) + (vec3<f32>(_e3793.y, _e3795.x, _e3795.y) * _e3149)) + (vec3<f32>(_e3797.x, _e3797.y, _e3799.x) * _e3150)) + (vec3<f32>(_e3799.y, _e3801.x, _e3801.y) * _e3151)) + (vec3<f32>(_e3803.x, _e3803.y, _e3805.x) * _e3153)) + (vec3<f32>(_e3805.y, _e3807.x, _e3807.y) * _e3155)) + (vec3<f32>(_e3809.x, _e3809.y, _e3811.x) * _e3159)) + (vec3<f32>(_e3811.y, _e3813.x, _e3813.y) * _e3160)) + (vec3<f32>(_e3815.x, _e3815.y, unpack2x16float(_e3789.y).x) * _e3164)) * _e3775);
                    let _e3878 = min((_e3146 + vec3<i32>(1i, 0i, 1i)), _e3165);
                    let _e3887 = (_e3116 + ((_e3878.x + (_e3142.x * (_e3878.y + (_e3142.y * _e3878.z)))) * 4i));
                    let _e3894 = ((((((vec3<f32>(_e3878) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3105) * _e3079) * 2f) - _e3079) - _e3078);
                    let _e3900 = (dot((_e3894 * inverseSqrt(max(dot(_e3894, _e3894), 0.0000000001f))), _e3120) + 1f);
                    let _e3906 = (_e3887 + 3i);
                    let _e3910 = global_6.member[_e3906][1u];
                    let _e3915 = (((_e3336 * _e3148.z) * ((0.25f * (_e3900 * _e3900)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3910).y > 0.5f)));
                    let _e3918 = global_6.member[_e3887];
                    let _e3922 = global_6.member[(_e3887 + 1i)];
                    let _e3926 = global_6.member[(_e3887 + 2i)];
                    let _e3929 = global_6.member[_e3906];
                    let _e3931 = unpack2x16float(_e3918.x);
                    let _e3933 = unpack2x16float(_e3918.y);
                    let _e3935 = unpack2x16float(_e3918.z);
                    let _e3937 = unpack2x16float(_e3918.w);
                    let _e3939 = unpack2x16float(_e3922.x);
                    let _e3941 = unpack2x16float(_e3922.y);
                    let _e3943 = unpack2x16float(_e3922.z);
                    let _e3945 = unpack2x16float(_e3922.w);
                    let _e3947 = unpack2x16float(_e3926.x);
                    let _e3949 = unpack2x16float(_e3926.y);
                    let _e3951 = unpack2x16float(_e3926.z);
                    let _e3953 = unpack2x16float(_e3926.w);
                    let _e3955 = unpack2x16float(_e3929.x);
                    let _e4011 = ((((((((((vec3<f32>(_e3931.x, _e3931.y, _e3933.x) * 0.282095f) + (vec3<f32>(_e3933.y, _e3935.x, _e3935.y) * _e3149)) + (vec3<f32>(_e3937.x, _e3937.y, _e3939.x) * _e3150)) + (vec3<f32>(_e3939.y, _e3941.x, _e3941.y) * _e3151)) + (vec3<f32>(_e3943.x, _e3943.y, _e3945.x) * _e3153)) + (vec3<f32>(_e3945.y, _e3947.x, _e3947.y) * _e3155)) + (vec3<f32>(_e3949.x, _e3949.y, _e3951.x) * _e3159)) + (vec3<f32>(_e3951.y, _e3953.x, _e3953.y) * _e3160)) + (vec3<f32>(_e3955.x, _e3955.y, unpack2x16float(_e3929.y).x) * _e3164)) * _e3915);
                    let _e4018 = min((_e3146 + vec3<i32>(0i, 1i, 1i)), _e3165);
                    let _e4027 = (_e3116 + ((_e4018.x + (_e3142.x * (_e4018.y + (_e3142.y * _e4018.z)))) * 4i));
                    let _e4034 = ((((((vec3<f32>(_e4018) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3105) * _e3079) * 2f) - _e3079) - _e3078);
                    let _e4040 = (dot((_e4034 * inverseSqrt(max(dot(_e4034, _e4034), 0.0000000001f))), _e3120) + 1f);
                    let _e4046 = (_e4027 + 3i);
                    let _e4050 = global_6.member[_e4046][1u];
                    let _e4055 = (((_e3478 * _e3148.z) * ((0.25f * (_e4040 * _e4040)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4050).y > 0.5f)));
                    let _e4058 = global_6.member[_e4027];
                    let _e4062 = global_6.member[(_e4027 + 1i)];
                    let _e4066 = global_6.member[(_e4027 + 2i)];
                    let _e4069 = global_6.member[_e4046];
                    let _e4071 = unpack2x16float(_e4058.x);
                    let _e4073 = unpack2x16float(_e4058.y);
                    let _e4075 = unpack2x16float(_e4058.z);
                    let _e4077 = unpack2x16float(_e4058.w);
                    let _e4079 = unpack2x16float(_e4062.x);
                    let _e4081 = unpack2x16float(_e4062.y);
                    let _e4083 = unpack2x16float(_e4062.z);
                    let _e4085 = unpack2x16float(_e4062.w);
                    let _e4087 = unpack2x16float(_e4066.x);
                    let _e4089 = unpack2x16float(_e4066.y);
                    let _e4091 = unpack2x16float(_e4066.z);
                    let _e4093 = unpack2x16float(_e4066.w);
                    let _e4095 = unpack2x16float(_e4069.x);
                    let _e4151 = ((((((((((vec3<f32>(_e4071.x, _e4071.y, _e4073.x) * 0.282095f) + (vec3<f32>(_e4073.y, _e4075.x, _e4075.y) * _e3149)) + (vec3<f32>(_e4077.x, _e4077.y, _e4079.x) * _e3150)) + (vec3<f32>(_e4079.y, _e4081.x, _e4081.y) * _e3151)) + (vec3<f32>(_e4083.x, _e4083.y, _e4085.x) * _e3153)) + (vec3<f32>(_e4085.y, _e4087.x, _e4087.y) * _e3155)) + (vec3<f32>(_e4089.x, _e4089.y, _e4091.x) * _e3159)) + (vec3<f32>(_e4091.y, _e4093.x, _e4093.y) * _e3160)) + (vec3<f32>(_e4095.x, _e4095.y, unpack2x16float(_e4069.y).x) * _e3164)) * _e4055);
                    let _e4158 = min((_e3146 + vec3<i32>(1i, 1i, 1i)), _e3165);
                    let _e4167 = (_e3116 + ((_e4158.x + (_e3142.x * (_e4158.y + (_e3142.y * _e4158.z)))) * 4i));
                    let _e4174 = ((((((vec3<f32>(_e4158) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3105) * _e3079) * 2f) - _e3079) - _e3078);
                    let _e4180 = (dot((_e4174 * inverseSqrt(max(dot(_e4174, _e4174), 0.0000000001f))), _e3120) + 1f);
                    let _e4186 = (_e4167 + 3i);
                    let _e4190 = global_6.member[_e4186][1u];
                    let _e4195 = (((_e3619 * _e3148.z) * ((0.25f * (_e4180 * _e4180)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4190).y > 0.5f)));
                    let _e4198 = global_6.member[_e4167];
                    let _e4202 = global_6.member[(_e4167 + 1i)];
                    let _e4206 = global_6.member[(_e4167 + 2i)];
                    let _e4209 = global_6.member[_e4186];
                    let _e4211 = unpack2x16float(_e4198.x);
                    let _e4213 = unpack2x16float(_e4198.y);
                    let _e4215 = unpack2x16float(_e4198.z);
                    let _e4217 = unpack2x16float(_e4198.w);
                    let _e4219 = unpack2x16float(_e4202.x);
                    let _e4221 = unpack2x16float(_e4202.y);
                    let _e4223 = unpack2x16float(_e4202.z);
                    let _e4225 = unpack2x16float(_e4202.w);
                    let _e4227 = unpack2x16float(_e4206.x);
                    let _e4229 = unpack2x16float(_e4206.y);
                    let _e4231 = unpack2x16float(_e4206.z);
                    let _e4233 = unpack2x16float(_e4206.w);
                    let _e4235 = unpack2x16float(_e4209.x);
                    let _e4291 = ((((((((((vec3<f32>(_e4211.x, _e4211.y, _e4213.x) * 0.282095f) + (vec3<f32>(_e4213.y, _e4215.x, _e4215.y) * _e3149)) + (vec3<f32>(_e4217.x, _e4217.y, _e4219.x) * _e3150)) + (vec3<f32>(_e4219.y, _e4221.x, _e4221.y) * _e3151)) + (vec3<f32>(_e4223.x, _e4223.y, _e4225.x) * _e3153)) + (vec3<f32>(_e4225.y, _e4227.x, _e4227.y) * _e3155)) + (vec3<f32>(_e4229.x, _e4229.y, _e4231.x) * _e3159)) + (vec3<f32>(_e4231.y, _e4233.x, _e4233.y) * _e3160)) + (vec3<f32>(_e4235.x, _e4235.y, unpack2x16float(_e4209.y).x) * _e3164)) * _e4195);
                    let _e4296 = (((((((vec4<f32>(_e3306.x, _e3306.y, _e3306.z, _e3210) + vec4<f32>(_e3447.x, _e3447.y, _e3447.z, _e3351)) + vec4<f32>(_e3589.x, _e3589.y, _e3589.z, _e3493)) + vec4<f32>(_e3730.x, _e3730.y, _e3730.z, _e3634)) + vec4<f32>(_e3871.x, _e3871.y, _e3871.z, _e3775)) + vec4<f32>(_e4011.x, _e4011.y, _e4011.z, _e3915)) + vec4<f32>(_e4151.x, _e4151.y, _e4151.z, _e4055)) + vec4<f32>(_e4291.x, _e4291.y, _e4291.z, _e4195));
                    phi_31878_ = _e3041;
                    if (_e4296.w > 0.00001f) {
                        phi_31878_ = mix(_e3041, ((max(_e4296.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e4296.w)) * _e3110.z), vec3(_e3098));
                    }
                    let _e4308 = phi_31878_;
                    phi_31877_ = _e4308;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4310 = phi_31877_;
                    phi_31312_ = _e4310;
                    phi_31311_ = (_e3043 + 1i);
                }
            }
            let _e4313 = local_57;
            phi_31461_ = (_e3030 + ((_e2936 * (_e4313 - _e3024)) * _e2933));
            let _e10631 = local_116;
            phi_31431_ = _e10631;
        }
        let _e4319 = phi_31461_;
        let _e4321 = phi_31431_;
        switch bitcast<i32>(0u) {
            default: {
                let _e4325 = global.member_35[0u];
                if (_e4325 < 0.5f) {
                    phi_31409_ = 1f;
                    phi_31390_ = vec3<f32>(0f, 0f, 0f);
                    phi_31381_ = 1f;
                    phi_31358_ = false;
                    break;
                }
                let _e4327 = i32(_e4325);
                let _e4330 = global.member_35[1u];
                let _e4331 = i32(_e4330);
                let _e4332 = (_e4327 * _e4331);
                let _e4335 = global.member_35[3u];
                let _e4338 = global_3;
                let _e4344 = global.member_35[2u];
                let _e4348 = f32((1i << bitcast<u32>(i32(_e4344))));
                let _e4350 = (vec2<f32>(vec2<i32>(_e4338.xy)) / vec2(_e4348));
                let _e4352 = vec2<i32>(floor(_e4350));
                let _e4354 = (_e4350 - vec2<f32>(_e4352));
                let _e4355 = length(_e2053);
                let _e4358 = fwidth(_e4355);
                phi_31324_ = 0f;
                phi_31321_ = vec3<f32>(0f, 0f, 0f);
                phi_31318_ = 0f;
                phi_31317_ = 0f;
                phi_31316_ = 0i;
                loop {
                    let _e4363 = phi_31324_;
                    let _e4365 = phi_31321_;
                    let _e4367 = phi_31318_;
                    let _e4369 = phi_31317_;
                    let _e4371 = phi_31316_;
                    local_58 = _e4369;
                    local_59 = _e4369;
                    local_60 = _e4367;
                    local_61 = _e4369;
                    local_62 = _e4369;
                    local_63 = _e4369;
                    local_64 = _e4365;
                    local_65 = _e4363;
                    local_66 = _e4369;
                    if (_e4371 < 4i) {
                        let _e4376 = vec2<i32>((_e4371 & 1i), (_e4371 >> bitcast<u32>(1i)));
                        let _e4381 = min((_e4352 + _e4376), vec2<i32>((_e4327 - 1i), (_e4331 - 1i)));
                        let _e4385 = ((_e4381.y * _e4327) + _e4381.x);
                        let _e4388 = global_5.member[_e4385];
                        if (abs((bitcast<f32>((_e4388 & 4294967040u)) - _e4355)) > (((0.01f * _e4355) + 0.01f) + ((1.5f * _e4358) * _e4348))) {
                            phi_31905_ = _e4363;
                            phi_31902_ = _e4365;
                            phi_31893_ = _e4367;
                            phi_31888_ = _e4369;
                            continue;
                        }
                        let _e4396 = mix((vec2<f32>(1f, 1f) - _e4354), _e4354, vec2<f32>(_e4376));
                        let _e4400 = max((_e4396.x * _e4396.y), 0.01f);
                        phi_31907_ = _e4363;
                        phi_31904_ = _e4365;
                        if ((i32((_e4335 + 0.5f)) & 2i) != 0i) {
                            let _e4412 = global_5.member[((2i * _e4332) + _e4385)];
                            let _e4437 = global_5.member[((3i * _e4332) + _e4385)];
                            phi_31907_ = (_e4363 + (_e4400 * bitcast<f32>(_e4437)));
                            phi_31904_ = (_e4365 + ((vec3<f32>(f32((_e4412 & 511u)), f32(((_e4412 >> bitcast<u32>(9i)) & 511u)), f32(((_e4412 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e4412 >> bitcast<u32>(27i))) - 24i)))) * _e4400));
                        }
                        let _e4442 = phi_31907_;
                        let _e4444 = phi_31904_;
                        phi_31905_ = _e4442;
                        phi_31902_ = _e4444;
                        phi_31893_ = (_e4367 + (_e4400 * f32((_e4388 & 255u))));
                        phi_31888_ = (_e4369 + _e4400);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4446 = phi_31905_;
                        let _e4448 = phi_31902_;
                        let _e4450 = phi_31893_;
                        let _e4452 = phi_31888_;
                        phi_31324_ = _e4446;
                        phi_31321_ = _e4448;
                        phi_31318_ = _e4450;
                        phi_31317_ = _e4452;
                        phi_31316_ = (_e4371 + 1i);
                    }
                }
                let _e4455 = local_58;
                if (_e4455 < 0.0001f) {
                    phi_31409_ = 1f;
                    phi_31390_ = vec3<f32>(0f, 0f, 0f);
                    phi_31381_ = 1f;
                    phi_31358_ = false;
                    break;
                }
                let _e4458 = local_59;
                let _e4461 = local_60;
                let _e4464 = local_61;
                let _e4466 = local_62;
                let _e4468 = local_63;
                let _e4471 = local_64;
                let _e4474 = local_65;
                let _e4476 = local_66;
                phi_31409_ = (_e4461 / (255f * _e4458));
                phi_31390_ = (_e4471 / vec3<f32>(_e4464, _e4466, _e4468));
                phi_31381_ = (_e4474 / _e4476);
                phi_31358_ = true;
                break;
            }
        }
        let _e4479 = phi_31409_;
        let _e4481 = phi_31390_;
        let _e4483 = phi_31381_;
        let _e4485 = phi_31358_;
        phi_31474_ = _e4319;
        if _e4485 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4489 = global.member_35[3u];
                    let _e4491 = i32((_e4489 + 0.5f));
                    if ((_e4491 & 1i) != 0i) {
                        phi_31441_ = max(vec3(_e4479), (((((((_e2936 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e4479) + ((_e2936 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e4479) + ((_e2936 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e4479));
                    } else {
                        phi_31441_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e4508 = phi_31441_;
                    let _e4509 = (_e4321 * _e4508);
                    if ((_e4491 & 2i) == 0i) {
                        phi_31442_ = _e4509;
                        break;
                    }
                    let _e4516 = global.member_36[1u];
                    phi_31442_ = mix(_e4509, (_e4481 + (_e4509 * _e4483)), vec3(_e4516));
                    break;
                }
            }
            let _e4520 = phi_31442_;
            phi_31474_ = (_e4319 + ((_e2936 * (_e4520 - _e4321)) * _e2933));
        }
        let _e4526 = phi_31474_;
        let _e4529 = global.member_13[3u];
        phi_31473_ = _e4526;
        if (_e4529 > 0.5f) {
            let _e4532 = global.member_11;
            let _e4537 = global.member_11[3u];
            let _e4539 = global_3;
            let _e4540 = _e4539.xy;
            let _e4542 = global.member_12;
            let _e4547 = global.member_13;
            let _e4550 = clamp(floor((_e4540 * _e4542.xy)), vec2<f32>(0f, 0f), (_e4547.xy - vec2<f32>(1f, 1f)));
            let _e4555 = global.member_12[2u];
            let _e4559 = global.member_12[3u];
            let _e4564 = global.member_13[2u];
            let _e4569 = global.member_13[1u];
            let _e4575 = global.member_13[0u];
            let _e4579 = u32(((((clamp(floor(((log2(max((dot(_e4532.xyz, _e2052) + _e4537), 0.000001f)) * _e4555) + _e4559)), 0f, (_e4564 - 1f)) * _e4569) + _e4550.y) * _e4575) + _e4550.x));
            let _e4586 = global_25.member[(_e4579 >> bitcast<u32>(2i))][(_e4579 & 3u)];
            let _e4587 = (_e4586 & 65535u);
            phi_31475_ = _e4526;
            phi_31471_ = _e4587;
            loop {
                let _e4591 = phi_31475_;
                let _e4593 = phi_31471_;
                local_120 = _e4591;
                if (_e4593 < (_e4587 + (_e4586 >> bitcast<u32>(16i)))) {
                    let _e4596 = (_e4593 / 3u);
                    let _e4603 = global_26.member[(_e4596 >> bitcast<u32>(2i))][(_e4596 & 3u)];
                    let _e4609 = ((_e4603 >> bitcast<u32>(((_e4593 - (_e4596 * 3u)) * 10u))) & 1023u);
                    let _e4612 = global_22.member[_e4609];
                    let _e4614 = (_e4612.xyz - _e2052);
                    let _e4615 = dot(_e4614, _e4614);
                    let _e4617 = (_e4615 * _e4612.w);
                    let _e4620 = clamp((1f - (_e4617 * _e4617)), 0f, 1f);
                    let _e4623 = (_e4614 * inverseSqrt(max(_e4615, 0.00000001f)));
                    let _e4626 = global_23.member[_e4609];
                    let _e4629 = global_24.member[_e4609];
                    let _e4637 = clamp(((dot(-(_e4623), _e4629.xyz) * _e4626.w) + _e4629.w), 0f, 1f);
                    let _e4644 = (_e4626.xyz * ((((_e4620 * _e4620) * _e4637) * _e4637) / max(_e4615, 0.0001f)));
                    phi_31752_ = _e4644;
                    if _e2062 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4648 = global.member_21[2u];
                                let _e4649 = u32(_e4648);
                                if (_e4609 < _e4649) {
                                    let _e4653 = global.member_26[_e4609];
                                    let _e4656 = global.member_15[_e4609];
                                    let _e4665 = (_e4653.z * max((_e4656 * vec4<f32>(_e2052.x, _e2052.y, _e2052.z, 1f)).w, 0f));
                                    let _e4668 = global.member_25[0u];
                                    let _e4674 = global.member_25[1u];
                                    let _e4677 = ((_e2052 + (_e2059 * (_e4665 * _e4668))) + (_e4623 * (_e4665 * _e4674)));
                                    let _e4682 = (_e4656 * vec4<f32>(_e4677.x, _e4677.y, _e4677.z, 1f));
                                    if (_e4682.w <= 0f) {
                                        phi_31689_ = 1f;
                                        break;
                                    }
                                    let _e4687 = (_e4682.xyz / vec3(_e4682.w));
                                    let _e4689 = (_e4687.x < 0f);
                                    phi_15253_ = _e4689;
                                    if !(_e4689) {
                                        phi_15253_ = (_e4687.x > 1f);
                                    }
                                    let _e4693 = phi_15253_;
                                    phi_15260_ = _e4693;
                                    if !(_e4693) {
                                        phi_15260_ = (_e4687.y < 0f);
                                    }
                                    let _e4698 = phi_15260_;
                                    phi_15267_ = _e4698;
                                    if !(_e4698) {
                                        phi_15267_ = (_e4687.y > 1f);
                                    }
                                    let _e4703 = phi_15267_;
                                    phi_15274_ = _e4703;
                                    if !(_e4703) {
                                        phi_15274_ = (_e4687.z > 1f);
                                    }
                                    let _e4708 = phi_15274_;
                                    if _e4708 {
                                        phi_31689_ = 1f;
                                        break;
                                    }
                                    let _e4711 = _e4653.xy;
                                    let _e4713 = global.member_23;
                                    let _e4714 = _e4713.zw;
                                    let _e4717 = global.member_25[3u];
                                    let _e4719 = (_e4711 + (_e4687.xy * _e4714));
                                    let _e4721 = global.member_22;
                                    let _e4722 = _e4721.xy;
                                    let _e4723 = (_e4722 * 0.5f);
                                    let _e4724 = (_e4711 + _e4723);
                                    let _e4726 = ((_e4711 + _e4714) - _e4723);
                                    let _e4731 = vec4<f32>(_e4724.x, _e4724.y, _e4726.x, _e4726.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4735 = global.member_25[2u];
                                            let _e4736 = i32(_e4735);
                                            if (_e4736 > 0i) {
                                                let _e4741 = global.member_10[3u];
                                                let _e4749 = (fract((52.982918f * fract(dot((_e4540 + vec2((5.588238f * _e4741))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_31688_ = vec2<f32>(cos(_e4749), sin(_e4749));
                                                phi_31686_ = 0f;
                                                phi_31685_ = 0f;
                                                phi_31684_ = 0i;
                                                loop {
                                                    let _e4756 = phi_31688_;
                                                    let _e4758 = phi_31686_;
                                                    let _e4760 = phi_31685_;
                                                    let _e4762 = phi_31684_;
                                                    local_67 = _e4760;
                                                    local_68 = _e4758;
                                                    if (_e4762 < _e4736) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4766 = ((f32(_e4762) + 0.5f) * (1f / f32(_e4736)));
                                                        let _e4770 = (1f - (0.5f * _e4766));
                                                        let _e4775 = clamp((_e4719 + ((_e4756 * sqrt(_e4766)) * (_e4722 * _e4717))), _e4731.xy, _e4731.zw);
                                                        let _e4780 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4775.x, _e4775.y, _e4687.z).xy, _e4687.z);
                                                        phi_31688_ = vec2<f32>(((_e4756.x * -0.7373688f) - (_e4756.y * 0.6754903f)), ((_e4756.x * 0.6754903f) + (_e4756.y * -0.7373688f)));
                                                        phi_31686_ = (_e4758 + _e4770);
                                                        phi_31685_ = (_e4760 + (_e4770 * _e4780));
                                                        phi_31684_ = (_e4762 + 1i);
                                                    }
                                                }
                                                let _e4795 = local_67;
                                                let _e4797 = local_68;
                                                phi_31687_ = (_e4795 / _e4797);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4802 = global.member_22[2u];
                                                    let _e4803 = i32(_e4802);
                                                    if (_e4803 <= 0i) {
                                                        let _e4807 = clamp(_e4719, _e4731.xy, _e4731.zw);
                                                        let _e4812 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4807.x, _e4807.y, _e4687.z).xy, _e4687.z);
                                                        phi_31683_ = _e4812;
                                                        break;
                                                    }
                                                    let _e4814 = ((_e4719 / _e4722) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4815 = floor(_e4814);
                                                    let _e4816 = (_e4814 - _e4815);
                                                    let _e4818 = (_e4803 == 1i);
                                                    if _e4818 {
                                                        let _e4819 = (_e4816 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4819);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4819);
                                                        let _e4825 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4816) / _e4825) - vec2<f32>(1f, 1f));
                                                        let _e4829 = local_16[1i];
                                                        local_17[1i] = ((_e4816 / _e4829) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4833 = (_e4816 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4833);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4833);
                                                        let _e4841 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4816 * 2f)) / _e4841) - vec2<f32>(2f, 2f));
                                                        let _e4846 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4816) / _e4846);
                                                        let _e4849 = local_16[2i];
                                                        local_17[2i] = ((_e4816 / _e4849) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4854 = select(3i, 2i, _e4818);
                                                    phi_31676_ = 0f;
                                                    phi_31673_ = 0i;
                                                    loop {
                                                        let _e4856 = phi_31676_;
                                                        let _e4858 = phi_31673_;
                                                        local_69 = _e4856;
                                                        if (_e4858 < _e4854) {
                                                            phi_31682_ = _e4856;
                                                            phi_31679_ = 0i;
                                                            loop {
                                                                let _e4861 = phi_31682_;
                                                                let _e4863 = phi_31679_;
                                                                local_118 = _e4861;
                                                                if (_e4863 < _e4854) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4867 = local_17[_e4863][0u];
                                                                    let _e4870 = local_17[_e4858][1u];
                                                                    let _e4876 = clamp((_e4722 * ((_e4815 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4867, _e4870))), _e4731.xy, _e4731.zw);
                                                                    let _e4879 = local_16[_e4863][0u];
                                                                    let _e4882 = local_16[_e4858][1u];
                                                                    let _e4888 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4876.x, _e4876.y, _e4687.z).xy, _e4687.z);
                                                                    phi_31682_ = (_e4861 + ((_e4879 * _e4882) * _e4888));
                                                                    phi_31679_ = (_e4863 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10675 = local_118;
                                                            phi_31676_ = _e10675;
                                                            phi_31673_ = (_e4858 + 1i);
                                                        }
                                                    }
                                                    let _e4894 = local_69;
                                                    phi_31683_ = (_e4894 * select(0.0069444445f, 0.0625f, _e4818));
                                                    break;
                                                }
                                            }
                                            let _e4897 = phi_31683_;
                                            phi_31687_ = _e4897;
                                            break;
                                        }
                                    }
                                    let _e4899 = phi_31687_;
                                    phi_31689_ = _e4899;
                                    break;
                                }
                                let _e4900 = (_e4609 - _e4649);
                                let _e4903 = global.member_21[3u];
                                if (_e4900 >= u32(_e4903)) {
                                    phi_31689_ = 1f;
                                    break;
                                }
                                let _e4908 = global.member_27[_e4900];
                                let _e4911 = global.member_28[_e4900];
                                let _e4913 = _e4908.xyz;
                                let _e4916 = (_e4908.w * length((_e2052 - _e4913)));
                                let _e4919 = global.member_25[0u];
                                let _e4925 = global.member_25[1u];
                                let _e4929 = (((_e2052 + (_e2059 * (_e4916 * _e4919))) + (_e4623 * (_e4916 * _e4925))) - _e4913);
                                let _e4930 = abs(_e4929);
                                let _e4933 = (_e4930.x >= _e4930.y);
                                phi_15346_ = _e4933;
                                if _e4933 {
                                    phi_15346_ = (_e4930.x >= _e4930.z);
                                }
                                let _e4937 = phi_15346_;
                                if _e4937 {
                                    phi_31655_ = select(1i, 0i, (_e4929.x > 0f));
                                    phi_31653_ = _e4930.x;
                                } else {
                                    let _e4942 = (_e4930.y >= _e4930.z);
                                    if _e4942 {
                                        phi_31656_ = select(3i, 2i, (_e4929.y > 0f));
                                    } else {
                                        phi_31656_ = select(5i, 4i, (_e4929.z > 0f));
                                    }
                                    let _e4950 = phi_31656_;
                                    phi_31655_ = _e4950;
                                    phi_31653_ = select(_e4930.z, _e4930.y, _e4942);
                                }
                                let _e4953 = phi_31655_;
                                let _e4955 = phi_31653_;
                                if (_e4955 <= 0f) {
                                    phi_31689_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4958 = local_18[_e4953];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4961 = local_19[_e4953];
                                let _e4966 = global.member_24[2u];
                                let _e4969 = (vec2<f32>(dot(_e4929, _e4958), dot(_e4929, _e4961)) / vec2((_e4955 * _e4966)));
                                let _e4973 = (_e4911.z + (_e4911.w / _e4955));
                                if (_e4973 > 1f) {
                                    phi_31689_ = 1f;
                                    break;
                                }
                                let _e4988 = global.member_24;
                                let _e4989 = _e4988.xy;
                                let _e4991 = (_e4911.xy + (vec2<f32>(f32((_e4953 - (i32(floor((f32(_e4953) / f32(3i)))) * 3i))), f32((_e4953 / 3i))) * _e4989));
                                let _e5001 = global.member_25[3u];
                                let _e5003 = (_e4991 + (vec2<f32>((0.5f + (0.5f * _e4969.x)), (0.5f - (0.5f * _e4969.y))) * _e4989));
                                let _e5005 = global.member_22;
                                let _e5006 = _e5005.xy;
                                let _e5007 = (_e5006 * 0.5f);
                                let _e5008 = (_e4991 + _e5007);
                                let _e5010 = ((_e4991 + _e4989) - _e5007);
                                let _e5015 = vec4<f32>(_e5008.x, _e5008.y, _e5010.x, _e5010.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e5019 = global.member_25[2u];
                                        let _e5020 = i32(_e5019);
                                        if (_e5020 > 0i) {
                                            let _e5025 = global.member_10[3u];
                                            let _e5033 = (fract((52.982918f * fract(dot((_e4540 + vec2((5.588238f * _e5025))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_31672_ = vec2<f32>(cos(_e5033), sin(_e5033));
                                            phi_31670_ = 0f;
                                            phi_31669_ = 0f;
                                            phi_31668_ = 0i;
                                            loop {
                                                let _e5040 = phi_31672_;
                                                let _e5042 = phi_31670_;
                                                let _e5044 = phi_31669_;
                                                let _e5046 = phi_31668_;
                                                local_70 = _e5044;
                                                local_71 = _e5042;
                                                if (_e5046 < _e5020) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e5050 = ((f32(_e5046) + 0.5f) * (1f / f32(_e5020)));
                                                    let _e5054 = (1f - (0.5f * _e5050));
                                                    let _e5059 = clamp((_e5003 + ((_e5040 * sqrt(_e5050)) * (_e5006 * _e5001))), _e5015.xy, _e5015.zw);
                                                    let _e5064 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5059.x, _e5059.y, _e4973).xy, _e4973);
                                                    phi_31672_ = vec2<f32>(((_e5040.x * -0.7373688f) - (_e5040.y * 0.6754903f)), ((_e5040.x * 0.6754903f) + (_e5040.y * -0.7373688f)));
                                                    phi_31670_ = (_e5042 + _e5054);
                                                    phi_31669_ = (_e5044 + (_e5054 * _e5064));
                                                    phi_31668_ = (_e5046 + 1i);
                                                }
                                            }
                                            let _e5079 = local_70;
                                            let _e5081 = local_71;
                                            phi_31671_ = (_e5079 / _e5081);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e5086 = global.member_22[2u];
                                                let _e5087 = i32(_e5086);
                                                if (_e5087 <= 0i) {
                                                    let _e5091 = clamp(_e5003, _e5015.xy, _e5015.zw);
                                                    let _e5096 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5091.x, _e5091.y, _e4973).xy, _e4973);
                                                    phi_31667_ = _e5096;
                                                    break;
                                                }
                                                let _e5098 = ((_e5003 / _e5006) + vec2<f32>(0.5f, 0.5f));
                                                let _e5099 = floor(_e5098);
                                                let _e5100 = (_e5098 - _e5099);
                                                let _e5102 = (_e5087 == 1i);
                                                if _e5102 {
                                                    let _e5103 = (_e5100 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e5103);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e5103);
                                                    let _e5109 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e5100) / _e5109) - vec2<f32>(1f, 1f));
                                                    let _e5113 = local_14[1i];
                                                    local_15[1i] = ((_e5100 / _e5113) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e5117 = (_e5100 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e5117);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e5117);
                                                    let _e5125 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e5100 * 2f)) / _e5125) - vec2<f32>(2f, 2f));
                                                    let _e5130 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e5100) / _e5130);
                                                    let _e5133 = local_14[2i];
                                                    local_15[2i] = ((_e5100 / _e5133) + vec2<f32>(2f, 2f));
                                                }
                                                let _e5138 = select(3i, 2i, _e5102);
                                                phi_31660_ = 0f;
                                                phi_31657_ = 0i;
                                                loop {
                                                    let _e5140 = phi_31660_;
                                                    let _e5142 = phi_31657_;
                                                    local_72 = _e5140;
                                                    if (_e5142 < _e5138) {
                                                        phi_31666_ = _e5140;
                                                        phi_31663_ = 0i;
                                                        loop {
                                                            let _e5145 = phi_31666_;
                                                            let _e5147 = phi_31663_;
                                                            local_119 = _e5145;
                                                            if (_e5147 < _e5138) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e5151 = local_15[_e5147][0u];
                                                                let _e5154 = local_15[_e5142][1u];
                                                                let _e5160 = clamp((_e5006 * ((_e5099 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e5151, _e5154))), _e5015.xy, _e5015.zw);
                                                                let _e5163 = local_14[_e5147][0u];
                                                                let _e5166 = local_14[_e5142][1u];
                                                                let _e5172 = textureSampleCompare(global_2, global_1, vec3<f32>(_e5160.x, _e5160.y, _e4973).xy, _e4973);
                                                                phi_31666_ = (_e5145 + ((_e5163 * _e5166) * _e5172));
                                                                phi_31663_ = (_e5147 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10694 = local_119;
                                                        phi_31660_ = _e10694;
                                                        phi_31657_ = (_e5142 + 1i);
                                                    }
                                                }
                                                let _e5178 = local_72;
                                                phi_31667_ = (_e5178 * select(0.0069444445f, 0.0625f, _e5102));
                                                break;
                                            }
                                        }
                                        let _e5181 = phi_31667_;
                                        phi_31671_ = _e5181;
                                        break;
                                    }
                                }
                                let _e5183 = phi_31671_;
                                phi_31689_ = _e5183;
                                break;
                            }
                        }
                        let _e5185 = phi_31689_;
                        phi_31752_ = (_e4644 * _e5185);
                    }
                    let _e5188 = phi_31752_;
                    let _e5189 = dot(_e2044, _e4623);
                    local_117 = (_e4591 + (((_e2936 * max(_e5189, 0f)) * _e5188) + (_e5188 * ((pow(max(dot(_e2044, normalize((_e4623 + _e2054))), 0f), _e2944) * _e2948) * step(0f, _e5189)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10661 = local_117;
                    phi_31475_ = _e10661;
                    phi_31471_ = (_e4593 + bitcast<u32>(1i));
                }
            }
            let _e10705 = local_120;
            phi_31473_ = _e10705;
        }
        let _e5207 = phi_31473_;
        phi_31477_ = _e2936;
        phi_31472_ = _e5207;
    } else {
        if _e375 {
            phi_29569_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e525.x > 0f) {
                let _e5212 = textureSampleGrad(global_33, global_12, _e523, _e521.xy, _e521.zw);
                phi_29569_ = (_e5212 * _e525.x);
            }
            let _e5215 = phi_29569_;
            phi_29583_ = _e5215;
            if (_e525.y > 0f) {
                let _e5220 = textureSampleGrad(global_33, global_12, _e519, _e517.xy, _e517.zw);
                phi_29583_ = (_e5215 + (_e5220 * _e525.y));
            }
            let _e5224 = phi_29583_;
            phi_29584_ = _e5224;
            if (_e525.z > 0f) {
                let _e5229 = textureSampleGrad(global_33, global_12, _e515, _e513.xy, _e513.zw);
                phi_29584_ = (_e5224 + (_e5229 * _e525.z));
            }
            let _e5233 = phi_29584_;
            phi_29585_ = _e5233;
        } else {
            let _e5234 = textureSample(global_33, global_12, _e371);
            phi_29585_ = _e5234;
        }
        let _e5236 = phi_29585_;
        let _e5239 = global_15.member_4[0u];
        let _e5243 = global_34[1u];
        let _e5245 = clamp(((_e5239 * _e5236.z) * _e5243), 0f, 1f);
        let _e5248 = global_15.member_4[1u];
        let _e5252 = global_34[0u];
        let _e5254 = clamp(((_e5248 * _e5236.y) * _e5252), 0.045f, 1f);
        phi_29774_ = _e5254;
        phi_29773_ = _e5245;
        if (_e972 > 0f) {
            phi_29774_ = mix(_e5254, max(_e970.x, 0.045f), _e972);
            phi_29773_ = mix(_e5245, _e970.y, _e972);
        }
        let _e5262 = phi_29774_;
        let _e5264 = phi_29773_;
        switch bitcast<i32>(0u) {
            default: {
                if ((_e2021 + _e2019) <= 0f) {
                    phi_30074_ = _e5262;
                    phi_30073_ = _e5264;
                    phi_30072_ = _e2839;
                    break;
                }
                let _e5273 = mix(1f, 0.2f, ((1f - _e5264) * clamp(((_e5262 - 0.5f) * 2.5f), 0f, 1f)));
                let _e5278 = (_e5262 * mix(1f, _e5273, (0.5f * _e2021)));
                phi_30074_ = clamp(mix(mix(mix(_e5278, min(_e5278, 0.3f), (_e2021 * 0.6f)), 0.03f, _e2017), 0.75f, _e2019), 0.045f, 1f);
                phi_30073_ = mix(mix(_e5264, 0f, _e2017), 0f, _e2019);
                phi_30072_ = ((_e2839 * mix(1f, _e5273, _e2021)) * mix(1f, 0.7f, _e2017));
                break;
            }
        }
        let _e5290 = phi_30074_;
        let _e5292 = phi_30073_;
        let _e5294 = phi_30072_;
        let _e5295 = (_e5290 * _e5290);
        let _e5297 = (_e5294 * (1f - _e5292));
        let _e5299 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e5294, vec3(_e5292));
        let _e5300 = (_e2035 > 0f);
        phi_30102_ = _e2044;
        if _e5300 {
            let _e5301 = dpdx(_e2052);
            let _e5302 = dpdy(_e2052);
            let _e5303 = cross(_e5301, _e5302);
            phi_30103_ = _e2044;
            if (dot(_e5303, _e5303) > 0.00000000000000000001f) {
                phi_30103_ = normalize(((normalize(_e5303) * select(1f, -1f, (dot(_e5303, _e2054) < 0f))) + (_e2044 - _e976)));
            }
            let _e5315 = phi_30103_;
            phi_30102_ = _e5315;
        }
        let _e5317 = phi_30102_;
        let _e5319 = max(dot(_e5317, _e2054), 0.0001f);
        let _e5322 = dot(_e5317, _e2048);
        let _e5323 = clamp(_e5322, 0f, 1f);
        let _e5325 = clamp(dot(_e5317, _e2056), 0f, 1f);
        let _e5327 = clamp(dot(_e2054, _e2056), 0f, 1f);
        phi_30107_ = _e5319;
        phi_30106_ = _e5327;
        if _e5300 {
            phi_30107_ = max(_e5319, 0.5f);
            phi_30106_ = max(_e5327, 0.5f);
        }
        let _e5331 = phi_30107_;
        let _e5333 = phi_30106_;
        let _e5336 = (vec3<f32>(1f, 1f, 1f) - _e5299);
        let _e5338 = (_e5299 + (_e5336 * pow((1f - _e5333), 5f)));
        let _e5339 = (_e5295 * _e5295);
        let _e5341 = (_e5339 - 1f);
        let _e5343 = (((_e5325 * _e5325) * _e5341) + 1f);
        let _e5348 = (1f - _e5339);
        let _e5351 = sqrt((((_e5331 * _e5331) * _e5348) + _e5339));
        let _e5370 = ((((((vec3<f32>(1f, 1f, 1f) - _e5338) * _e5297) * clamp(dot(_e2044, _e2048), 0f, 1f)) + (((_e5338 * ((_e5339 / ((3.1415927f * _e5343) * _e5343)) * (0.5f / max(((_e5323 * _e5351) + (_e5331 * sqrt((((_e5323 * _e5323) * _e5348) + _e5339)))), 0.00001f)))) * 3.1415927f) * _e5323)) * _e2846) * _e2837);
        phi_30237_ = _e5370;
        if _e5300 {
            phi_30237_ = (_e5370 + (((((_e5297 * _e2846) * _e2837) * _e2035) * clamp(-(_e5322), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e2054), _e2048), 0f, 1f), 3f)))));
        }
        let _e5386 = phi_30237_;
        let _e5389 = global.member_29[0u];
        let _e5390 = (_e5389 > 0.5f);
        if _e5390 {
            let _e5395 = textureSample(global_13, global_14, (((vec2<f32>(_e5331, _e5290) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e5398 = global.member_29;
            let _e5405 = ((_e5398.z * _e2044.x) - (_e5398.w * _e2044.z));
            let _e5409 = ((_e5398.w * _e2044.x) + (_e5398.z * _e2044.z));
            let _e5413 = (1.092548f * _e5405);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e2044.y), (0.488603f * _e5409), (0.488603f * _e5405), (_e5413 * _e2044.y), ((1.092548f * _e2044.y) * _e5409), (0.315392f * (((3f * _e5409) * _e5409) - 1f)), (_e5413 * _e5409), (0.546274f * ((_e5405 * _e5405) - (_e2044.y * _e2044.y))));
            phi_30140_ = vec3<f32>(0f, 0f, 0f);
            phi_30139_ = 0i;
            loop {
                let _e5428 = phi_30140_;
                let _e5430 = phi_30139_;
                local_73 = _e5428;
                if (_e5430 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5434 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e5430, 0i)), 0i);
                    let _e5437 = local_13[_e5430];
                    phi_30140_ = (_e5428 + (_e5434.xyz * _e5437));
                    phi_30139_ = (_e5430 + 1i);
                }
            }
            let _e5442 = local_73;
            let _e5446 = global.member_29[1u];
            let _e5449 = reflect(-(_e2054), _e5317);
            let _e5466 = vec2<f32>(((atan2(((_e5398.z * _e5449.x) - (_e5398.w * _e5449.z)), -(((_e5398.w * _e5449.x) + (_e5398.z * _e5449.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5449.y, -1f, 1f)) * 0.31830987f));
            let _e5467 = (_e5290 * 5f);
            let _e5469 = min(i32(_e5467), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5471 = local_11[_e5469];
            let _e5475 = ((_e5466 * vec2<f32>(_e5471.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5476 = floor(_e5475);
            let _e5477 = (_e5475 - _e5476);
            let _e5479 = i32(_e5476.x);
            let _e5481 = i32(_e5476.y);
            phi_30143_ = _e5479;
            if (_e5479 < 0i) {
                phi_30143_ = (_e5479 + _e5471.z);
            }
            let _e5486 = phi_30143_;
            phi_30144_ = _e5486;
            if (_e5486 >= _e5471.z) {
                phi_30144_ = (_e5486 - _e5471.z);
            }
            let _e5491 = phi_30144_;
            let _e5492 = (_e5491 + 1i);
            let _e5494 = select(_e5492, 0i, (_e5492 == _e5471.z));
            let _e5498 = min((_e5481 + 1i), (_e5471.w - 1i));
            let _e5499 = max(_e5481, 0i);
            let _e5500 = _e5471.xy;
            let _e5503 = textureLoad(global_11, (_e5500 + vec2<i32>(_e5491, _e5499)), 0i);
            let _e5507 = textureLoad(global_11, (_e5500 + vec2<i32>(_e5494, _e5499)), 0i);
            let _e5511 = textureLoad(global_11, (_e5500 + vec2<i32>(_e5491, _e5498)), 0i);
            let _e5515 = textureLoad(global_11, (_e5500 + vec2<i32>(_e5494, _e5498)), 0i);
            let _e5518 = vec3(_e5477.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5526 = local_12[(_e5469 + 1i)];
            let _e5530 = ((_e5466 * vec2<f32>(_e5526.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5531 = floor(_e5530);
            let _e5532 = (_e5530 - _e5531);
            let _e5534 = i32(_e5531.x);
            let _e5536 = i32(_e5531.y);
            phi_30150_ = _e5534;
            if (_e5534 < 0i) {
                phi_30150_ = (_e5534 + _e5526.z);
            }
            let _e5541 = phi_30150_;
            phi_30151_ = _e5541;
            if (_e5541 >= _e5526.z) {
                phi_30151_ = (_e5541 - _e5526.z);
            }
            let _e5546 = phi_30151_;
            let _e5547 = (_e5546 + 1i);
            let _e5549 = select(_e5547, 0i, (_e5547 == _e5526.z));
            let _e5553 = min((_e5536 + 1i), (_e5526.w - 1i));
            let _e5554 = max(_e5536, 0i);
            let _e5555 = _e5526.xy;
            let _e5558 = textureLoad(global_11, (_e5555 + vec2<i32>(_e5546, _e5554)), 0i);
            let _e5562 = textureLoad(global_11, (_e5555 + vec2<i32>(_e5549, _e5554)), 0i);
            let _e5566 = textureLoad(global_11, (_e5555 + vec2<i32>(_e5546, _e5553)), 0i);
            let _e5570 = textureLoad(global_11, (_e5555 + vec2<i32>(_e5549, _e5553)), 0i);
            let _e5573 = vec3(_e5532.x);
            phi_30194_ = (max(_e5442, vec3<f32>(0f, 0f, 0f)) * _e5446);
            phi_30182_ = _e5395.xy;
            phi_30158_ = (mix(mix(mix(_e5503.xyz, _e5507.xyz, _e5518), mix(_e5511.xyz, _e5515.xyz, _e5518), vec3(_e5477.y)), mix(mix(_e5558.xyz, _e5562.xyz, _e5573), mix(_e5566.xyz, _e5570.xyz, _e5573), vec3(_e5532.y)), vec3((_e5467 - f32(_e5469)))) * _e5446);
        } else {
            let _e5585 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e5290) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e5598 = global.member_9;
            let _e5599 = _e5598.xyz;
            let _e5601 = global.member_8;
            let _e5602 = _e5601.xyz;
            let _e5610 = global.member_8[3u];
            let _e5611 = (mix(_e5599, _e5602, vec3(((_e2044.y * 0.5f) + 0.5f))) * _e5610);
            phi_30194_ = _e5611;
            phi_30182_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e5585.x * _e5585.x), exp2((-9.28f * _e5331))) * _e5585.x) + _e5585.y)) + _e5585.zw);
            phi_30158_ = mix((mix(_e5599, _e5602, vec3(((reflect(-(_e2054), _e5317).y * 0.5f) + 0.5f))) * _e5610), _e5611, vec3(_e5290));
        }
        let _e5623 = phi_30194_;
        let _e5625 = phi_30182_;
        let _e5627 = phi_30158_;
        phi_6730_ = _e2847;
        if _e2847 {
            let _e5630 = global.member_33[2u];
            phi_6730_ = (_e5630 > 0.5f);
        }
        let _e5633 = phi_6730_;
        phi_30203_ = _e5627;
        if _e5633 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5636 = global.member_31;
                    let _e5637 = _e5636.xyz;
                    let _e5640 = global.member_33[0u];
                    let _e5645 = global.member_31[3u];
                    let _e5654 = global.member_32[1u];
                    let _e5660 = global.member_32[0u];
                    let _e5663 = (((_e5660 * (1f - smoothstep((_e5640 * 0.5f), _e5640, abs((dot(_e5637, _e2052) - _e5645))))) * smoothstep(0.5f, 0.9f, dot(_e2059, _e5637))) * (1f - smoothstep((_e5654 * 0.5f), _e5654, _e5290)));
                    if (_e5663 <= 0f) {
                        phi_30179_ = _e5627;
                        break;
                    }
                    let _e5670 = global.member_32[3u];
                    let _e5672 = (_e2052 + ((_e2044 - (_e5637 * dot(_e2044, _e5637))) * _e5670));
                    let _e5674 = global.member_30;
                    let _e5679 = (_e5674 * vec4<f32>(_e5672.x, _e5672.y, _e5672.z, 1f));
                    let _e5691 = global.member_32[2u];
                    phi_30178_ = 0f;
                    phi_30177_ = vec3<f32>(0f, 0f, 0f);
                    phi_30176_ = 0i;
                    loop {
                        let _e5694 = phi_30178_;
                        let _e5696 = phi_30177_;
                        let _e5698 = phi_30176_;
                        local_74 = _e5696;
                        local_75 = _e5694;
                        if (_e5698 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e5700 = f32(_e5698);
                            let _e5705 = (_e5700 * 2.3999631f);
                            let _e5709 = global.member_33[1u];
                            let _e5714 = ((((vec2<f32>(_e5679.x, -(_e5679.y)) / vec2(_e5679.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e5705) * _e5709), sin(_e5705)) * (sqrt(((_e5700 + 0.5f) * 0.083333336f)) * (_e5691 * _e5290))));
                            let _e5716 = min(_e5714, (vec2<f32>(1f, 1f) - _e5714));
                            let _e5720 = smoothstep(0f, 0.04f, min(_e5716.x, _e5716.y));
                            let _e5722 = textureSampleLevel(global_27, global_12, clamp(_e5714, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e5723 = _e5722.xyz;
                            phi_30178_ = (_e5694 + (_e5722.w * _e5720));
                            phi_30177_ = (_e5696 + ((_e5723 / (vec3<f32>(1f, 1f, 1f) - min(_e5723, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e5720));
                            phi_30176_ = (_e5698 + 1i);
                        }
                    }
                    let _e5734 = local_74;
                    let _e5737 = local_75;
                    phi_30179_ = mix(_e5627, ((_e5734 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e5627 * (1f - (_e5737 * 0.083333336f)))), vec3(_e5663));
                    break;
                }
            }
            let _e5745 = phi_30179_;
            phi_30203_ = _e5745;
        }
        let _e5747 = phi_30203_;
        let _e5752 = ((_e5299 * _e5625.x) + vec3(_e5625.y));
        let _e5754 = ((vec3<f32>(1f, 1f, 1f) - _e5752) * _e5297);
        let _e5759 = (_e5386 + (((_e5754 * _e5623) + (_e5752 * _e5747)) * _e2933));
        let _e5762 = global.member_34[0u];
        let _e5765 = global.member_34[1u];
        phi_31050_ = _e5759;
        phi_30986_ = _e5747;
        phi_30913_ = _e5623;
        if ((_e5762 + _e5765) > 0.5f) {
            if (_e5765 > 0.5f) {
                phi_30244_ = _e5623;
                phi_30243_ = 0i;
                loop {
                    let _e5772 = phi_30244_;
                    let _e5774 = phi_30243_;
                    local_121 = _e5772;
                    if (_e5774 < i32(_e5765)) {
                        let _e5777 = (8i * (i32(_e5762) + _e5774));
                        let _e5781 = global_6.member[(_e5777 + 3i)];
                        let _e5782 = bitcast<vec4<f32>>(_e5781);
                        let _e5785 = global_6.member[_e5777];
                        let _e5786 = bitcast<vec4<f32>>(_e5785);
                        let _e5790 = global_6.member[(_e5777 + 1i)];
                        let _e5791 = bitcast<vec4<f32>>(_e5790);
                        let _e5795 = global_6.member[(_e5777 + 2i)];
                        let _e5796 = bitcast<vec4<f32>>(_e5795);
                        let _e5797 = _e5786.xyz;
                        let _e5801 = _e5791.xyz;
                        let _e5805 = _e5796.xyz;
                        let _e5809 = vec3<f32>((dot(_e5797, _e2052) + _e5786.w), (dot(_e5801, _e2052) + _e5791.w), (dot(_e5805, _e2052) + _e5796.w));
                        let _e5810 = _e5782.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5814 = (_e5810 - abs(_e5809));
                                let _e5819 = min(_e5814.x, min(_e5814.y, _e5814.z));
                                if (_e5819 <= 0f) {
                                    phi_31295_ = 0f;
                                    break;
                                }
                                if (_e5782.w <= 0f) {
                                    phi_31295_ = 1f;
                                    break;
                                }
                                let _e5823 = min((_e5819 / _e5782.w), 1f);
                                phi_31295_ = ((_e5823 * _e5823) * (3f - (2f * _e5823)));
                                break;
                            }
                        }
                        let _e5829 = phi_31295_;
                        if (_e5829 <= 0f) {
                            phi_31815_ = _e5772;
                            continue;
                        }
                        let _e5834 = global_6.member[(_e5777 + 4i)];
                        let _e5836 = bitcast<vec4<f32>>(_e5834).xyz;
                        let _e5840 = global_6.member[(_e5777 + 5i)];
                        let _e5841 = bitcast<vec4<f32>>(_e5840);
                        let _e5846 = global_6.member[(_e5777 + 6i)][0u];
                        let _e5847 = bitcast<i32>(_e5846);
                        let _e5848 = dot(_e5797, _e2044);
                        let _e5849 = dot(_e5801, _e2044);
                        let _e5850 = dot(_e5805, _e2044);
                        let _e5851 = vec3<f32>(_e5848, _e5849, _e5850);
                        let _e5857 = ((_e2052 + (_e2044 * _e5841.x)) + (_e2054 * _e5841.y));
                        let _e5872 = clamp(((((vec3<f32>((dot(_e5797, _e5857) + _e5786.w), (dot(_e5801, _e5857) + _e5791.w), (dot(_e5805, _e5857) + _e5796.w)) + _e5810) / max((_e5810 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5836) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5836 - vec3<f32>(1f, 1f, 1f)));
                        let _e5873 = vec3<i32>(_e5836);
                        let _e5877 = min(vec3<i32>(_e5872), max((_e5873 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5879 = (_e5872 - vec3<f32>(_e5877));
                        let _e5880 = (0.488603f * _e5849);
                        let _e5881 = (0.488603f * _e5850);
                        let _e5882 = (0.488603f * _e5848);
                        let _e5883 = (1.092548f * _e5848);
                        let _e5884 = (_e5883 * _e5849);
                        let _e5886 = ((1.092548f * _e5849) * _e5850);
                        let _e5890 = (0.315392f * (((3f * _e5850) * _e5850) - 1f));
                        let _e5891 = (_e5883 * _e5850);
                        let _e5895 = (0.546274f * ((_e5848 * _e5848) - (_e5849 * _e5849)));
                        let _e5896 = (_e5873 - vec3<i32>(1i, 1i, 1i));
                        let _e5897 = min(_e5877, _e5896);
                        let _e5908 = (_e5847 + ((_e5897.x + (_e5873.x * (_e5897.y + (_e5873.y * _e5897.z)))) * 4i));
                        let _e5909 = (vec3<f32>(1f, 1f, 1f) - _e5879);
                        let _e5916 = ((((((vec3<f32>(_e5897) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5836) * _e5810) * 2f) - _e5810) - _e5809);
                        let _e5922 = (dot((_e5916 * inverseSqrt(max(dot(_e5916, _e5916), 0.0000000001f))), _e5851) + 1f);
                        let _e5925 = (_e5909.x * _e5909.y);
                        let _e5932 = (_e5908 + 3i);
                        let _e5936 = global_6.member[_e5932][1u];
                        let _e5941 = (((_e5925 * _e5909.z) * ((0.25f * (_e5922 * _e5922)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5936).y > 0.5f)));
                        let _e5944 = global_6.member[_e5908];
                        let _e5948 = global_6.member[(_e5908 + 1i)];
                        let _e5952 = global_6.member[(_e5908 + 2i)];
                        let _e5955 = global_6.member[_e5932];
                        let _e5957 = unpack2x16float(_e5944.x);
                        let _e5959 = unpack2x16float(_e5944.y);
                        let _e5961 = unpack2x16float(_e5944.z);
                        let _e5963 = unpack2x16float(_e5944.w);
                        let _e5965 = unpack2x16float(_e5948.x);
                        let _e5967 = unpack2x16float(_e5948.y);
                        let _e5969 = unpack2x16float(_e5948.z);
                        let _e5971 = unpack2x16float(_e5948.w);
                        let _e5973 = unpack2x16float(_e5952.x);
                        let _e5975 = unpack2x16float(_e5952.y);
                        let _e5977 = unpack2x16float(_e5952.z);
                        let _e5979 = unpack2x16float(_e5952.w);
                        let _e5981 = unpack2x16float(_e5955.x);
                        let _e6037 = ((((((((((vec3<f32>(_e5957.x, _e5957.y, _e5959.x) * 0.282095f) + (vec3<f32>(_e5959.y, _e5961.x, _e5961.y) * _e5880)) + (vec3<f32>(_e5963.x, _e5963.y, _e5965.x) * _e5881)) + (vec3<f32>(_e5965.y, _e5967.x, _e5967.y) * _e5882)) + (vec3<f32>(_e5969.x, _e5969.y, _e5971.x) * _e5884)) + (vec3<f32>(_e5971.y, _e5973.x, _e5973.y) * _e5886)) + (vec3<f32>(_e5975.x, _e5975.y, _e5977.x) * _e5890)) + (vec3<f32>(_e5977.y, _e5979.x, _e5979.y) * _e5891)) + (vec3<f32>(_e5981.x, _e5981.y, unpack2x16float(_e5955.y).x) * _e5895)) * _e5941);
                        let _e6043 = min((_e5877 + vec3<i32>(1i, 0i, 0i)), _e5896);
                        let _e6052 = (_e5847 + ((_e6043.x + (_e5873.x * (_e6043.y + (_e5873.y * _e6043.z)))) * 4i));
                        let _e6059 = ((((((vec3<f32>(_e6043) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5836) * _e5810) * 2f) - _e5810) - _e5809);
                        let _e6065 = (dot((_e6059 * inverseSqrt(max(dot(_e6059, _e6059), 0.0000000001f))), _e5851) + 1f);
                        let _e6067 = (_e5879.x * _e5909.y);
                        let _e6073 = (_e6052 + 3i);
                        let _e6077 = global_6.member[_e6073][1u];
                        let _e6082 = (((_e6067 * _e5909.z) * ((0.25f * (_e6065 * _e6065)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6077).y > 0.5f)));
                        let _e6085 = global_6.member[_e6052];
                        let _e6089 = global_6.member[(_e6052 + 1i)];
                        let _e6093 = global_6.member[(_e6052 + 2i)];
                        let _e6096 = global_6.member[_e6073];
                        let _e6098 = unpack2x16float(_e6085.x);
                        let _e6100 = unpack2x16float(_e6085.y);
                        let _e6102 = unpack2x16float(_e6085.z);
                        let _e6104 = unpack2x16float(_e6085.w);
                        let _e6106 = unpack2x16float(_e6089.x);
                        let _e6108 = unpack2x16float(_e6089.y);
                        let _e6110 = unpack2x16float(_e6089.z);
                        let _e6112 = unpack2x16float(_e6089.w);
                        let _e6114 = unpack2x16float(_e6093.x);
                        let _e6116 = unpack2x16float(_e6093.y);
                        let _e6118 = unpack2x16float(_e6093.z);
                        let _e6120 = unpack2x16float(_e6093.w);
                        let _e6122 = unpack2x16float(_e6096.x);
                        let _e6178 = ((((((((((vec3<f32>(_e6098.x, _e6098.y, _e6100.x) * 0.282095f) + (vec3<f32>(_e6100.y, _e6102.x, _e6102.y) * _e5880)) + (vec3<f32>(_e6104.x, _e6104.y, _e6106.x) * _e5881)) + (vec3<f32>(_e6106.y, _e6108.x, _e6108.y) * _e5882)) + (vec3<f32>(_e6110.x, _e6110.y, _e6112.x) * _e5884)) + (vec3<f32>(_e6112.y, _e6114.x, _e6114.y) * _e5886)) + (vec3<f32>(_e6116.x, _e6116.y, _e6118.x) * _e5890)) + (vec3<f32>(_e6118.y, _e6120.x, _e6120.y) * _e5891)) + (vec3<f32>(_e6122.x, _e6122.y, unpack2x16float(_e6096.y).x) * _e5895)) * _e6082);
                        let _e6185 = min((_e5877 + vec3<i32>(0i, 1i, 0i)), _e5896);
                        let _e6194 = (_e5847 + ((_e6185.x + (_e5873.x * (_e6185.y + (_e5873.y * _e6185.z)))) * 4i));
                        let _e6201 = ((((((vec3<f32>(_e6185) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5836) * _e5810) * 2f) - _e5810) - _e5809);
                        let _e6207 = (dot((_e6201 * inverseSqrt(max(dot(_e6201, _e6201), 0.0000000001f))), _e5851) + 1f);
                        let _e6209 = (_e5909.x * _e5879.y);
                        let _e6215 = (_e6194 + 3i);
                        let _e6219 = global_6.member[_e6215][1u];
                        let _e6224 = (((_e6209 * _e5909.z) * ((0.25f * (_e6207 * _e6207)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6219).y > 0.5f)));
                        let _e6227 = global_6.member[_e6194];
                        let _e6231 = global_6.member[(_e6194 + 1i)];
                        let _e6235 = global_6.member[(_e6194 + 2i)];
                        let _e6238 = global_6.member[_e6215];
                        let _e6240 = unpack2x16float(_e6227.x);
                        let _e6242 = unpack2x16float(_e6227.y);
                        let _e6244 = unpack2x16float(_e6227.z);
                        let _e6246 = unpack2x16float(_e6227.w);
                        let _e6248 = unpack2x16float(_e6231.x);
                        let _e6250 = unpack2x16float(_e6231.y);
                        let _e6252 = unpack2x16float(_e6231.z);
                        let _e6254 = unpack2x16float(_e6231.w);
                        let _e6256 = unpack2x16float(_e6235.x);
                        let _e6258 = unpack2x16float(_e6235.y);
                        let _e6260 = unpack2x16float(_e6235.z);
                        let _e6262 = unpack2x16float(_e6235.w);
                        let _e6264 = unpack2x16float(_e6238.x);
                        let _e6320 = ((((((((((vec3<f32>(_e6240.x, _e6240.y, _e6242.x) * 0.282095f) + (vec3<f32>(_e6242.y, _e6244.x, _e6244.y) * _e5880)) + (vec3<f32>(_e6246.x, _e6246.y, _e6248.x) * _e5881)) + (vec3<f32>(_e6248.y, _e6250.x, _e6250.y) * _e5882)) + (vec3<f32>(_e6252.x, _e6252.y, _e6254.x) * _e5884)) + (vec3<f32>(_e6254.y, _e6256.x, _e6256.y) * _e5886)) + (vec3<f32>(_e6258.x, _e6258.y, _e6260.x) * _e5890)) + (vec3<f32>(_e6260.y, _e6262.x, _e6262.y) * _e5891)) + (vec3<f32>(_e6264.x, _e6264.y, unpack2x16float(_e6238.y).x) * _e5895)) * _e6224);
                        let _e6327 = min((_e5877 + vec3<i32>(1i, 1i, 0i)), _e5896);
                        let _e6336 = (_e5847 + ((_e6327.x + (_e5873.x * (_e6327.y + (_e5873.y * _e6327.z)))) * 4i));
                        let _e6343 = ((((((vec3<f32>(_e6327) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5836) * _e5810) * 2f) - _e5810) - _e5809);
                        let _e6349 = (dot((_e6343 * inverseSqrt(max(dot(_e6343, _e6343), 0.0000000001f))), _e5851) + 1f);
                        let _e6350 = (_e5879.x * _e5879.y);
                        let _e6356 = (_e6336 + 3i);
                        let _e6360 = global_6.member[_e6356][1u];
                        let _e6365 = (((_e6350 * _e5909.z) * ((0.25f * (_e6349 * _e6349)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6360).y > 0.5f)));
                        let _e6368 = global_6.member[_e6336];
                        let _e6372 = global_6.member[(_e6336 + 1i)];
                        let _e6376 = global_6.member[(_e6336 + 2i)];
                        let _e6379 = global_6.member[_e6356];
                        let _e6381 = unpack2x16float(_e6368.x);
                        let _e6383 = unpack2x16float(_e6368.y);
                        let _e6385 = unpack2x16float(_e6368.z);
                        let _e6387 = unpack2x16float(_e6368.w);
                        let _e6389 = unpack2x16float(_e6372.x);
                        let _e6391 = unpack2x16float(_e6372.y);
                        let _e6393 = unpack2x16float(_e6372.z);
                        let _e6395 = unpack2x16float(_e6372.w);
                        let _e6397 = unpack2x16float(_e6376.x);
                        let _e6399 = unpack2x16float(_e6376.y);
                        let _e6401 = unpack2x16float(_e6376.z);
                        let _e6403 = unpack2x16float(_e6376.w);
                        let _e6405 = unpack2x16float(_e6379.x);
                        let _e6461 = ((((((((((vec3<f32>(_e6381.x, _e6381.y, _e6383.x) * 0.282095f) + (vec3<f32>(_e6383.y, _e6385.x, _e6385.y) * _e5880)) + (vec3<f32>(_e6387.x, _e6387.y, _e6389.x) * _e5881)) + (vec3<f32>(_e6389.y, _e6391.x, _e6391.y) * _e5882)) + (vec3<f32>(_e6393.x, _e6393.y, _e6395.x) * _e5884)) + (vec3<f32>(_e6395.y, _e6397.x, _e6397.y) * _e5886)) + (vec3<f32>(_e6399.x, _e6399.y, _e6401.x) * _e5890)) + (vec3<f32>(_e6401.y, _e6403.x, _e6403.y) * _e5891)) + (vec3<f32>(_e6405.x, _e6405.y, unpack2x16float(_e6379.y).x) * _e5895)) * _e6365);
                        let _e6468 = min((_e5877 + vec3<i32>(0i, 0i, 1i)), _e5896);
                        let _e6477 = (_e5847 + ((_e6468.x + (_e5873.x * (_e6468.y + (_e5873.y * _e6468.z)))) * 4i));
                        let _e6484 = ((((((vec3<f32>(_e6468) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5836) * _e5810) * 2f) - _e5810) - _e5809);
                        let _e6490 = (dot((_e6484 * inverseSqrt(max(dot(_e6484, _e6484), 0.0000000001f))), _e5851) + 1f);
                        let _e6497 = (_e6477 + 3i);
                        let _e6501 = global_6.member[_e6497][1u];
                        let _e6506 = (((_e5925 * _e5879.z) * ((0.25f * (_e6490 * _e6490)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6501).y > 0.5f)));
                        let _e6509 = global_6.member[_e6477];
                        let _e6513 = global_6.member[(_e6477 + 1i)];
                        let _e6517 = global_6.member[(_e6477 + 2i)];
                        let _e6520 = global_6.member[_e6497];
                        let _e6522 = unpack2x16float(_e6509.x);
                        let _e6524 = unpack2x16float(_e6509.y);
                        let _e6526 = unpack2x16float(_e6509.z);
                        let _e6528 = unpack2x16float(_e6509.w);
                        let _e6530 = unpack2x16float(_e6513.x);
                        let _e6532 = unpack2x16float(_e6513.y);
                        let _e6534 = unpack2x16float(_e6513.z);
                        let _e6536 = unpack2x16float(_e6513.w);
                        let _e6538 = unpack2x16float(_e6517.x);
                        let _e6540 = unpack2x16float(_e6517.y);
                        let _e6542 = unpack2x16float(_e6517.z);
                        let _e6544 = unpack2x16float(_e6517.w);
                        let _e6546 = unpack2x16float(_e6520.x);
                        let _e6602 = ((((((((((vec3<f32>(_e6522.x, _e6522.y, _e6524.x) * 0.282095f) + (vec3<f32>(_e6524.y, _e6526.x, _e6526.y) * _e5880)) + (vec3<f32>(_e6528.x, _e6528.y, _e6530.x) * _e5881)) + (vec3<f32>(_e6530.y, _e6532.x, _e6532.y) * _e5882)) + (vec3<f32>(_e6534.x, _e6534.y, _e6536.x) * _e5884)) + (vec3<f32>(_e6536.y, _e6538.x, _e6538.y) * _e5886)) + (vec3<f32>(_e6540.x, _e6540.y, _e6542.x) * _e5890)) + (vec3<f32>(_e6542.y, _e6544.x, _e6544.y) * _e5891)) + (vec3<f32>(_e6546.x, _e6546.y, unpack2x16float(_e6520.y).x) * _e5895)) * _e6506);
                        let _e6609 = min((_e5877 + vec3<i32>(1i, 0i, 1i)), _e5896);
                        let _e6618 = (_e5847 + ((_e6609.x + (_e5873.x * (_e6609.y + (_e5873.y * _e6609.z)))) * 4i));
                        let _e6625 = ((((((vec3<f32>(_e6609) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5836) * _e5810) * 2f) - _e5810) - _e5809);
                        let _e6631 = (dot((_e6625 * inverseSqrt(max(dot(_e6625, _e6625), 0.0000000001f))), _e5851) + 1f);
                        let _e6637 = (_e6618 + 3i);
                        let _e6641 = global_6.member[_e6637][1u];
                        let _e6646 = (((_e6067 * _e5879.z) * ((0.25f * (_e6631 * _e6631)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6641).y > 0.5f)));
                        let _e6649 = global_6.member[_e6618];
                        let _e6653 = global_6.member[(_e6618 + 1i)];
                        let _e6657 = global_6.member[(_e6618 + 2i)];
                        let _e6660 = global_6.member[_e6637];
                        let _e6662 = unpack2x16float(_e6649.x);
                        let _e6664 = unpack2x16float(_e6649.y);
                        let _e6666 = unpack2x16float(_e6649.z);
                        let _e6668 = unpack2x16float(_e6649.w);
                        let _e6670 = unpack2x16float(_e6653.x);
                        let _e6672 = unpack2x16float(_e6653.y);
                        let _e6674 = unpack2x16float(_e6653.z);
                        let _e6676 = unpack2x16float(_e6653.w);
                        let _e6678 = unpack2x16float(_e6657.x);
                        let _e6680 = unpack2x16float(_e6657.y);
                        let _e6682 = unpack2x16float(_e6657.z);
                        let _e6684 = unpack2x16float(_e6657.w);
                        let _e6686 = unpack2x16float(_e6660.x);
                        let _e6742 = ((((((((((vec3<f32>(_e6662.x, _e6662.y, _e6664.x) * 0.282095f) + (vec3<f32>(_e6664.y, _e6666.x, _e6666.y) * _e5880)) + (vec3<f32>(_e6668.x, _e6668.y, _e6670.x) * _e5881)) + (vec3<f32>(_e6670.y, _e6672.x, _e6672.y) * _e5882)) + (vec3<f32>(_e6674.x, _e6674.y, _e6676.x) * _e5884)) + (vec3<f32>(_e6676.y, _e6678.x, _e6678.y) * _e5886)) + (vec3<f32>(_e6680.x, _e6680.y, _e6682.x) * _e5890)) + (vec3<f32>(_e6682.y, _e6684.x, _e6684.y) * _e5891)) + (vec3<f32>(_e6686.x, _e6686.y, unpack2x16float(_e6660.y).x) * _e5895)) * _e6646);
                        let _e6749 = min((_e5877 + vec3<i32>(0i, 1i, 1i)), _e5896);
                        let _e6758 = (_e5847 + ((_e6749.x + (_e5873.x * (_e6749.y + (_e5873.y * _e6749.z)))) * 4i));
                        let _e6765 = ((((((vec3<f32>(_e6749) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5836) * _e5810) * 2f) - _e5810) - _e5809);
                        let _e6771 = (dot((_e6765 * inverseSqrt(max(dot(_e6765, _e6765), 0.0000000001f))), _e5851) + 1f);
                        let _e6777 = (_e6758 + 3i);
                        let _e6781 = global_6.member[_e6777][1u];
                        let _e6786 = (((_e6209 * _e5879.z) * ((0.25f * (_e6771 * _e6771)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6781).y > 0.5f)));
                        let _e6789 = global_6.member[_e6758];
                        let _e6793 = global_6.member[(_e6758 + 1i)];
                        let _e6797 = global_6.member[(_e6758 + 2i)];
                        let _e6800 = global_6.member[_e6777];
                        let _e6802 = unpack2x16float(_e6789.x);
                        let _e6804 = unpack2x16float(_e6789.y);
                        let _e6806 = unpack2x16float(_e6789.z);
                        let _e6808 = unpack2x16float(_e6789.w);
                        let _e6810 = unpack2x16float(_e6793.x);
                        let _e6812 = unpack2x16float(_e6793.y);
                        let _e6814 = unpack2x16float(_e6793.z);
                        let _e6816 = unpack2x16float(_e6793.w);
                        let _e6818 = unpack2x16float(_e6797.x);
                        let _e6820 = unpack2x16float(_e6797.y);
                        let _e6822 = unpack2x16float(_e6797.z);
                        let _e6824 = unpack2x16float(_e6797.w);
                        let _e6826 = unpack2x16float(_e6800.x);
                        let _e6882 = ((((((((((vec3<f32>(_e6802.x, _e6802.y, _e6804.x) * 0.282095f) + (vec3<f32>(_e6804.y, _e6806.x, _e6806.y) * _e5880)) + (vec3<f32>(_e6808.x, _e6808.y, _e6810.x) * _e5881)) + (vec3<f32>(_e6810.y, _e6812.x, _e6812.y) * _e5882)) + (vec3<f32>(_e6814.x, _e6814.y, _e6816.x) * _e5884)) + (vec3<f32>(_e6816.y, _e6818.x, _e6818.y) * _e5886)) + (vec3<f32>(_e6820.x, _e6820.y, _e6822.x) * _e5890)) + (vec3<f32>(_e6822.y, _e6824.x, _e6824.y) * _e5891)) + (vec3<f32>(_e6826.x, _e6826.y, unpack2x16float(_e6800.y).x) * _e5895)) * _e6786);
                        let _e6889 = min((_e5877 + vec3<i32>(1i, 1i, 1i)), _e5896);
                        let _e6898 = (_e5847 + ((_e6889.x + (_e5873.x * (_e6889.y + (_e5873.y * _e6889.z)))) * 4i));
                        let _e6905 = ((((((vec3<f32>(_e6889) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5836) * _e5810) * 2f) - _e5810) - _e5809);
                        let _e6911 = (dot((_e6905 * inverseSqrt(max(dot(_e6905, _e6905), 0.0000000001f))), _e5851) + 1f);
                        let _e6917 = (_e6898 + 3i);
                        let _e6921 = global_6.member[_e6917][1u];
                        let _e6926 = (((_e6350 * _e5879.z) * ((0.25f * (_e6911 * _e6911)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6921).y > 0.5f)));
                        let _e6929 = global_6.member[_e6898];
                        let _e6933 = global_6.member[(_e6898 + 1i)];
                        let _e6937 = global_6.member[(_e6898 + 2i)];
                        let _e6940 = global_6.member[_e6917];
                        let _e6942 = unpack2x16float(_e6929.x);
                        let _e6944 = unpack2x16float(_e6929.y);
                        let _e6946 = unpack2x16float(_e6929.z);
                        let _e6948 = unpack2x16float(_e6929.w);
                        let _e6950 = unpack2x16float(_e6933.x);
                        let _e6952 = unpack2x16float(_e6933.y);
                        let _e6954 = unpack2x16float(_e6933.z);
                        let _e6956 = unpack2x16float(_e6933.w);
                        let _e6958 = unpack2x16float(_e6937.x);
                        let _e6960 = unpack2x16float(_e6937.y);
                        let _e6962 = unpack2x16float(_e6937.z);
                        let _e6964 = unpack2x16float(_e6937.w);
                        let _e6966 = unpack2x16float(_e6940.x);
                        let _e7022 = ((((((((((vec3<f32>(_e6942.x, _e6942.y, _e6944.x) * 0.282095f) + (vec3<f32>(_e6944.y, _e6946.x, _e6946.y) * _e5880)) + (vec3<f32>(_e6948.x, _e6948.y, _e6950.x) * _e5881)) + (vec3<f32>(_e6950.y, _e6952.x, _e6952.y) * _e5882)) + (vec3<f32>(_e6954.x, _e6954.y, _e6956.x) * _e5884)) + (vec3<f32>(_e6956.y, _e6958.x, _e6958.y) * _e5886)) + (vec3<f32>(_e6960.x, _e6960.y, _e6962.x) * _e5890)) + (vec3<f32>(_e6962.y, _e6964.x, _e6964.y) * _e5891)) + (vec3<f32>(_e6966.x, _e6966.y, unpack2x16float(_e6940.y).x) * _e5895)) * _e6926);
                        let _e7027 = (((((((vec4<f32>(_e6037.x, _e6037.y, _e6037.z, _e5941) + vec4<f32>(_e6178.x, _e6178.y, _e6178.z, _e6082)) + vec4<f32>(_e6320.x, _e6320.y, _e6320.z, _e6224)) + vec4<f32>(_e6461.x, _e6461.y, _e6461.z, _e6365)) + vec4<f32>(_e6602.x, _e6602.y, _e6602.z, _e6506)) + vec4<f32>(_e6742.x, _e6742.y, _e6742.z, _e6646)) + vec4<f32>(_e6882.x, _e6882.y, _e6882.z, _e6786)) + vec4<f32>(_e7022.x, _e7022.y, _e7022.z, _e6926));
                        phi_31816_ = _e5772;
                        if (_e7027.w > 0.00001f) {
                            phi_31816_ = mix(_e5772, ((max(_e7027.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7027.w)) * _e5841.z), vec3(_e5829));
                        }
                        let _e7039 = phi_31816_;
                        phi_31815_ = _e7039;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7041 = phi_31815_;
                        phi_30244_ = _e7041;
                        phi_30243_ = (_e5774 + 1i);
                    }
                }
                let _e10745 = local_121;
                phi_30245_ = _e10745;
            } else {
                phi_30245_ = _e5623;
            }
            let _e7044 = phi_30245_;
            phi_30473_ = _e5747;
            if (_e5762 > 0.5f) {
                if _e5390 {
                    let _e7047 = reflect(-(_e2054), _e5317);
                    let _e7049 = global.member_29;
                    let _e7068 = vec2<f32>(((atan2(((_e7049.z * _e7047.x) - (_e7049.w * _e7047.z)), -(((_e7049.w * _e7047.x) + (_e7049.z * _e7047.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e7047.y, -1f, 1f)) * 0.31830987f));
                    let _e7069 = (_e5290 * 5f);
                    let _e7071 = min(i32(_e7069), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7073 = local_9[_e7071];
                    let _e7077 = ((_e7068 * vec2<f32>(_e7073.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7078 = floor(_e7077);
                    let _e7079 = (_e7077 - _e7078);
                    let _e7081 = i32(_e7078.x);
                    let _e7083 = i32(_e7078.y);
                    phi_30268_ = _e7081;
                    if (_e7081 < 0i) {
                        phi_30268_ = (_e7081 + _e7073.z);
                    }
                    let _e7088 = phi_30268_;
                    phi_30269_ = _e7088;
                    if (_e7088 >= _e7073.z) {
                        phi_30269_ = (_e7088 - _e7073.z);
                    }
                    let _e7093 = phi_30269_;
                    let _e7094 = (_e7093 + 1i);
                    let _e7096 = select(_e7094, 0i, (_e7094 == _e7073.z));
                    let _e7100 = min((_e7083 + 1i), (_e7073.w - 1i));
                    let _e7101 = max(_e7083, 0i);
                    let _e7102 = _e7073.xy;
                    let _e7105 = textureLoad(global_11, (_e7102 + vec2<i32>(_e7093, _e7101)), 0i);
                    let _e7109 = textureLoad(global_11, (_e7102 + vec2<i32>(_e7096, _e7101)), 0i);
                    let _e7113 = textureLoad(global_11, (_e7102 + vec2<i32>(_e7093, _e7100)), 0i);
                    let _e7117 = textureLoad(global_11, (_e7102 + vec2<i32>(_e7096, _e7100)), 0i);
                    let _e7120 = vec3(_e7079.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e7128 = local_10[(_e7071 + 1i)];
                    let _e7132 = ((_e7068 * vec2<f32>(_e7128.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e7133 = floor(_e7132);
                    let _e7134 = (_e7132 - _e7133);
                    let _e7136 = i32(_e7133.x);
                    let _e7138 = i32(_e7133.y);
                    phi_30275_ = _e7136;
                    if (_e7136 < 0i) {
                        phi_30275_ = (_e7136 + _e7128.z);
                    }
                    let _e7143 = phi_30275_;
                    phi_30276_ = _e7143;
                    if (_e7143 >= _e7128.z) {
                        phi_30276_ = (_e7143 - _e7128.z);
                    }
                    let _e7148 = phi_30276_;
                    let _e7149 = (_e7148 + 1i);
                    let _e7151 = select(_e7149, 0i, (_e7149 == _e7128.z));
                    let _e7155 = min((_e7138 + 1i), (_e7128.w - 1i));
                    let _e7156 = max(_e7138, 0i);
                    let _e7157 = _e7128.xy;
                    let _e7160 = textureLoad(global_11, (_e7157 + vec2<i32>(_e7148, _e7156)), 0i);
                    let _e7164 = textureLoad(global_11, (_e7157 + vec2<i32>(_e7151, _e7156)), 0i);
                    let _e7168 = textureLoad(global_11, (_e7157 + vec2<i32>(_e7148, _e7155)), 0i);
                    let _e7172 = textureLoad(global_11, (_e7157 + vec2<i32>(_e7151, _e7155)), 0i);
                    let _e7175 = vec3(_e7134.x);
                    let _e7187 = global.member_29[1u];
                    phi_30282_ = (mix(mix(mix(_e7105.xyz, _e7109.xyz, _e7120), mix(_e7113.xyz, _e7117.xyz, _e7120), vec3(_e7079.y)), mix(mix(_e7160.xyz, _e7164.xyz, _e7175), mix(_e7168.xyz, _e7172.xyz, _e7175), vec3(_e7134.y)), vec3((_e7069 - f32(_e7071)))) * _e7187);
                } else {
                    let _e7192 = global.member_9;
                    let _e7195 = global.member_8;
                    let _e7204 = global.member_8[3u];
                    phi_30282_ = mix((mix(_e7192.xyz, _e7195.xyz, vec3(((reflect(-(_e2054), _e5317).y * 0.5f) + 0.5f))) * _e7204), _e5623, vec3(_e5290));
                }
                let _e7209 = phi_30282_;
                let _e7211 = reflect(-(_e2054), _e5317);
                phi_30364_ = vec3<f32>(0f, 0f, 0f);
                phi_30298_ = 0f;
                phi_30297_ = 0i;
                loop {
                    let _e7214 = phi_30364_;
                    let _e7216 = phi_30298_;
                    let _e7218 = phi_30297_;
                    local_76 = _e7216;
                    local_77 = _e7214;
                    if (_e7218 < i32(_e5762)) {
                        if (_e7216 > 0.999f) {
                            break;
                        }
                        let _e7221 = (_e7218 * 8i);
                        let _e7224 = global_6.member[_e7221];
                        let _e7225 = bitcast<vec4<f32>>(_e7224);
                        let _e7229 = global_6.member[(_e7221 + 1i)];
                        let _e7230 = bitcast<vec4<f32>>(_e7229);
                        let _e7234 = global_6.member[(_e7221 + 2i)];
                        let _e7235 = bitcast<vec4<f32>>(_e7234);
                        let _e7236 = _e7225.xyz;
                        let _e7240 = _e7230.xyz;
                        let _e7244 = _e7235.xyz;
                        let _e7248 = vec3<f32>((dot(_e7236, _e2052) + _e7225.w), (dot(_e7240, _e2052) + _e7230.w), (dot(_e7244, _e2052) + _e7235.w));
                        let _e7252 = global_6.member[(_e7221 + 3i)];
                        let _e7253 = bitcast<vec4<f32>>(_e7252);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7258 = (_e7253.xyz - abs(_e7248));
                                let _e7263 = min(_e7258.x, min(_e7258.y, _e7258.z));
                                if (_e7263 <= 0f) {
                                    phi_30299_ = 0f;
                                    break;
                                }
                                if (_e7253.w <= 0f) {
                                    phi_30299_ = 1f;
                                    break;
                                }
                                let _e7267 = min((_e7263 / _e7253.w), 1f);
                                phi_30299_ = ((_e7267 * _e7267) * (3f - (2f * _e7267)));
                                break;
                            }
                        }
                        let _e7273 = phi_30299_;
                        if (_e7273 <= 0f) {
                            phi_31830_ = _e7214;
                            phi_31829_ = _e7216;
                            continue;
                        }
                        let _e7278 = global_6.member[(_e7221 + 4i)];
                        let _e7279 = bitcast<vec4<f32>>(_e7278);
                        let _e7283 = global_6.member[(_e7221 + 5i)];
                        let _e7284 = bitcast<vec4<f32>>(_e7283);
                        let _e7288 = vec3<f32>(dot(_e7236, _e7211), dot(_e7240, _e7211), dot(_e7244, _e7211));
                        if (_e7279.w > 0.5f) {
                            let _e7291 = _e7279.xyz;
                            let _e7293 = -(_e7291);
                            let _e7294 = clamp(_e7248, _e7293, _e7291);
                            let _e7298 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7288));
                            let _e7302 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7293, _e7291, step(vec3<f32>(0f, 0f, 0f), _e7288)) - _e7294) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7288, _e7298)), _e7298);
                            let _e7311 = ((_e7294 + (_e7288 * max(min(_e7302.x, min(_e7302.y, _e7302.z)), 0f))) - _e7284.xyz);
                            if (dot(_e7311, _e7311) > 0.000000000001f) {
                                phi_30300_ = normalize(_e7311);
                            } else {
                                phi_30300_ = _e7288;
                            }
                            let _e7316 = phi_30300_;
                            phi_30301_ = _e7316;
                        } else {
                            phi_30301_ = _e7288;
                        }
                        let _e7318 = phi_30301_;
                        let _e7323 = global_6.member[(_e7221 + 6i)][0u];
                        let _e7324 = bitcast<i32>(_e7323);
                        let _e7335 = vec2<f32>(((atan2(_e7318.x, -(_e7318.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7318.y, -1f, 1f)) * 0.31830987f));
                        let _e7336 = (_e5290 * 5f);
                        let _e7338 = min(i32(_e7336), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7340 = local_8[_e7338];
                        let _e7342 = (_e7324 + _e7340.x);
                        let _e7346 = ((_e7335 * vec2<f32>(_e7340.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7347 = floor(_e7346);
                        let _e7348 = (_e7346 - _e7347);
                        let _e7350 = i32(_e7347.x);
                        let _e7352 = i32(_e7347.y);
                        phi_30302_ = _e7350;
                        if (_e7350 < 0i) {
                            phi_30302_ = (_e7350 + _e7340.y);
                        }
                        let _e7357 = phi_30302_;
                        phi_30303_ = _e7357;
                        if (_e7357 >= _e7340.y) {
                            phi_30303_ = (_e7357 - _e7340.y);
                        }
                        let _e7362 = phi_30303_;
                        let _e7363 = (_e7362 + 1i);
                        let _e7365 = select(_e7363, 0i, (_e7363 == _e7340.y));
                        let _e7372 = (_e7342 + (max(_e7352, 0i) * _e7340.y));
                        let _e7373 = (_e7372 + _e7362);
                        let _e7378 = global_6.member[(_e7373 >> bitcast<u32>(1i))];
                        if ((_e7373 & 1i) == 0i) {
                            phi_30309_ = _e7378.xy;
                        } else {
                            phi_30309_ = _e7378.zw;
                        }
                        let _e7384 = phi_30309_;
                        let _e7386 = unpack2x16float(_e7384.x);
                        let _e7393 = (_e7372 + _e7365);
                        let _e7398 = global_6.member[(_e7393 >> bitcast<u32>(1i))];
                        if ((_e7393 & 1i) == 0i) {
                            phi_30311_ = _e7398.xy;
                        } else {
                            phi_30311_ = _e7398.zw;
                        }
                        let _e7404 = phi_30311_;
                        let _e7406 = unpack2x16float(_e7404.x);
                        let _e7414 = (_e7342 + (min((_e7352 + 1i), (_e7340.z - 1i)) * _e7340.y));
                        let _e7415 = (_e7414 + _e7362);
                        let _e7420 = global_6.member[(_e7415 >> bitcast<u32>(1i))];
                        if ((_e7415 & 1i) == 0i) {
                            phi_30314_ = _e7420.xy;
                        } else {
                            phi_30314_ = _e7420.zw;
                        }
                        let _e7426 = phi_30314_;
                        let _e7428 = unpack2x16float(_e7426.x);
                        let _e7435 = (_e7414 + _e7365);
                        let _e7440 = global_6.member[(_e7435 >> bitcast<u32>(1i))];
                        if ((_e7435 & 1i) == 0i) {
                            phi_30315_ = _e7440.xy;
                        } else {
                            phi_30315_ = _e7440.zw;
                        }
                        let _e7446 = phi_30315_;
                        let _e7448 = unpack2x16float(_e7446.x);
                        let _e7456 = vec3(_e7348.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7464 = local_7[(_e7338 + 1i)];
                        let _e7466 = (_e7324 + _e7464.x);
                        let _e7470 = ((_e7335 * vec2<f32>(_e7464.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7471 = floor(_e7470);
                        let _e7472 = (_e7470 - _e7471);
                        let _e7474 = i32(_e7471.x);
                        let _e7476 = i32(_e7471.y);
                        phi_30316_ = _e7474;
                        if (_e7474 < 0i) {
                            phi_30316_ = (_e7474 + _e7464.y);
                        }
                        let _e7481 = phi_30316_;
                        phi_30317_ = _e7481;
                        if (_e7481 >= _e7464.y) {
                            phi_30317_ = (_e7481 - _e7464.y);
                        }
                        let _e7486 = phi_30317_;
                        let _e7487 = (_e7486 + 1i);
                        let _e7489 = select(_e7487, 0i, (_e7487 == _e7464.y));
                        let _e7496 = (_e7466 + (max(_e7476, 0i) * _e7464.y));
                        let _e7497 = (_e7496 + _e7486);
                        let _e7502 = global_6.member[(_e7497 >> bitcast<u32>(1i))];
                        if ((_e7497 & 1i) == 0i) {
                            phi_30323_ = _e7502.xy;
                        } else {
                            phi_30323_ = _e7502.zw;
                        }
                        let _e7508 = phi_30323_;
                        let _e7510 = unpack2x16float(_e7508.x);
                        let _e7517 = (_e7496 + _e7489);
                        let _e7522 = global_6.member[(_e7517 >> bitcast<u32>(1i))];
                        if ((_e7517 & 1i) == 0i) {
                            phi_30325_ = _e7522.xy;
                        } else {
                            phi_30325_ = _e7522.zw;
                        }
                        let _e7528 = phi_30325_;
                        let _e7530 = unpack2x16float(_e7528.x);
                        let _e7538 = (_e7466 + (min((_e7476 + 1i), (_e7464.z - 1i)) * _e7464.y));
                        let _e7539 = (_e7538 + _e7486);
                        let _e7544 = global_6.member[(_e7539 >> bitcast<u32>(1i))];
                        if ((_e7539 & 1i) == 0i) {
                            phi_30328_ = _e7544.xy;
                        } else {
                            phi_30328_ = _e7544.zw;
                        }
                        let _e7550 = phi_30328_;
                        let _e7552 = unpack2x16float(_e7550.x);
                        let _e7559 = (_e7538 + _e7489);
                        let _e7564 = global_6.member[(_e7559 >> bitcast<u32>(1i))];
                        if ((_e7559 & 1i) == 0i) {
                            phi_30329_ = _e7564.xy;
                        } else {
                            phi_30329_ = _e7564.zw;
                        }
                        let _e7570 = phi_30329_;
                        let _e7572 = unpack2x16float(_e7570.x);
                        let _e7580 = vec3(_e7472.x);
                        let _e7593 = (_e7273 * (1f - _e7216));
                        phi_31830_ = (_e7214 + ((mix(mix(mix(vec3<f32>(_e7386.x, _e7386.y, unpack2x16float(_e7384.y).x), vec3<f32>(_e7406.x, _e7406.y, unpack2x16float(_e7404.y).x), _e7456), mix(vec3<f32>(_e7428.x, _e7428.y, unpack2x16float(_e7426.y).x), vec3<f32>(_e7448.x, _e7448.y, unpack2x16float(_e7446.y).x), _e7456), vec3(_e7348.y)), mix(mix(vec3<f32>(_e7510.x, _e7510.y, unpack2x16float(_e7508.y).x), vec3<f32>(_e7530.x, _e7530.y, unpack2x16float(_e7528.y).x), _e7580), mix(vec3<f32>(_e7552.x, _e7552.y, unpack2x16float(_e7550.y).x), vec3<f32>(_e7572.x, _e7572.y, unpack2x16float(_e7570.y).x), _e7580), vec3(_e7472.y)), vec3((_e7336 - f32(_e7338)))) * _e7284.w) * _e7593));
                        phi_31829_ = (_e7216 + _e7593);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7598 = phi_31830_;
                        let _e7600 = phi_31829_;
                        phi_30364_ = _e7598;
                        phi_30298_ = _e7600;
                        phi_30297_ = (_e7218 + 1i);
                    }
                }
                let _e7603 = local_76;
                let _e7607 = local_77;
                let _e7608 = (_e7607 + (_e7209 * (1f - _e7603)));
                phi_6852_ = _e2847;
                if _e2847 {
                    let _e7611 = global.member_33[2u];
                    phi_6852_ = (_e7611 > 0.5f);
                }
                let _e7614 = phi_6852_;
                phi_30474_ = _e7608;
                if _e7614 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7617 = global.member_31;
                            let _e7618 = _e7617.xyz;
                            let _e7621 = global.member_33[0u];
                            let _e7626 = global.member_31[3u];
                            let _e7635 = global.member_32[1u];
                            let _e7641 = global.member_32[0u];
                            let _e7644 = (((_e7641 * (1f - smoothstep((_e7621 * 0.5f), _e7621, abs((dot(_e7618, _e2052) - _e7626))))) * smoothstep(0.5f, 0.9f, dot(_e2059, _e7618))) * (1f - smoothstep((_e7635 * 0.5f), _e7635, _e5290)));
                            if (_e7644 <= 0f) {
                                phi_30440_ = _e7608;
                                break;
                            }
                            let _e7651 = global.member_32[3u];
                            let _e7653 = (_e2052 + ((_e2044 - (_e7618 * dot(_e2044, _e7618))) * _e7651));
                            let _e7655 = global.member_30;
                            let _e7660 = (_e7655 * vec4<f32>(_e7653.x, _e7653.y, _e7653.z, 1f));
                            let _e7672 = global.member_32[2u];
                            phi_30439_ = 0f;
                            phi_30438_ = vec3<f32>(0f, 0f, 0f);
                            phi_30437_ = 0i;
                            loop {
                                let _e7675 = phi_30439_;
                                let _e7677 = phi_30438_;
                                let _e7679 = phi_30437_;
                                local_78 = _e7677;
                                local_79 = _e7675;
                                if (_e7679 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7681 = f32(_e7679);
                                    let _e7686 = (_e7681 * 2.3999631f);
                                    let _e7690 = global.member_33[1u];
                                    let _e7695 = ((((vec2<f32>(_e7660.x, -(_e7660.y)) / vec2(_e7660.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e7686) * _e7690), sin(_e7686)) * (sqrt(((_e7681 + 0.5f) * 0.083333336f)) * (_e7672 * _e5290))));
                                    let _e7697 = min(_e7695, (vec2<f32>(1f, 1f) - _e7695));
                                    let _e7701 = smoothstep(0f, 0.04f, min(_e7697.x, _e7697.y));
                                    let _e7703 = textureSampleLevel(global_27, global_12, clamp(_e7695, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e7704 = _e7703.xyz;
                                    phi_30439_ = (_e7675 + (_e7703.w * _e7701));
                                    phi_30438_ = (_e7677 + ((_e7704 / (vec3<f32>(1f, 1f, 1f) - min(_e7704, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e7701));
                                    phi_30437_ = (_e7679 + 1i);
                                }
                            }
                            let _e7715 = local_78;
                            let _e7718 = local_79;
                            phi_30440_ = mix(_e7608, ((_e7715 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e7608 * (1f - (_e7718 * 0.083333336f)))), vec3(_e7644));
                            break;
                        }
                    }
                    let _e7726 = phi_30440_;
                    phi_30474_ = _e7726;
                }
                let _e7728 = phi_30474_;
                phi_30473_ = _e7728;
            }
            let _e7730 = phi_30473_;
            phi_31050_ = (_e5759 + (((_e5754 * (_e7044 - _e5623)) + (_e5752 * (_e7730 - _e5747))) * _e2933));
            phi_30986_ = _e7730;
            phi_30913_ = _e7044;
        }
        let _e7739 = phi_31050_;
        let _e7741 = phi_30986_;
        let _e7743 = phi_30913_;
        switch bitcast<i32>(0u) {
            default: {
                let _e7747 = global.member_35[0u];
                local_99 = _e7747;
                if (_e7747 < 0.5f) {
                    phi_30668_ = 1f;
                    phi_30658_ = vec3<f32>(0f, 1f, 0f);
                    phi_30649_ = vec3<f32>(0f, 0f, 0f);
                    phi_30640_ = 1f;
                    phi_30632_ = vec3<f32>(0f, 0f, 0f);
                    phi_30625_ = vec3<f32>(0f, 0f, 0f);
                    phi_30618_ = vec2<f32>(0f, 0f);
                    phi_30617_ = false;
                    break;
                }
                let _e7749 = i32(_e7747);
                let _e7752 = global.member_35[1u];
                let _e7753 = i32(_e7752);
                let _e7754 = (_e7749 * _e7753);
                let _e7757 = global.member_35[3u];
                let _e7759 = i32((_e7757 + 0.5f));
                let _e7760 = global_3;
                let _e7766 = global.member_35[2u];
                let _e7770 = f32((1i << bitcast<u32>(i32(_e7766))));
                let _e7772 = (vec2<f32>(vec2<i32>(_e7760.xy)) / vec2(_e7770));
                let _e7774 = vec2<i32>(floor(_e7772));
                let _e7776 = (_e7772 - vec2<f32>(_e7774));
                let _e7777 = length(_e2053);
                let _e7780 = fwidth(_e7777);
                phi_30592_ = vec3<f32>(0f, 0f, 0f);
                phi_30587_ = vec3<f32>(0f, 0f, 0f);
                phi_30585_ = vec2<f32>(0f, 0f);
                phi_30583_ = 0f;
                phi_30580_ = vec3<f32>(0f, 0f, 0f);
                phi_30578_ = vec3<f32>(0f, 0f, 0f);
                phi_30577_ = 0f;
                phi_30576_ = 0f;
                phi_30575_ = 0i;
                loop {
                    let _e7785 = phi_30592_;
                    let _e7787 = phi_30587_;
                    let _e7789 = phi_30585_;
                    let _e7791 = phi_30583_;
                    let _e7793 = phi_30580_;
                    let _e7795 = phi_30578_;
                    let _e7797 = phi_30577_;
                    let _e7799 = phi_30576_;
                    let _e7801 = phi_30575_;
                    local_80 = _e7799;
                    local_81 = _e7799;
                    local_82 = _e7797;
                    local_83 = _e7795;
                    local_84 = _e7795;
                    local_85 = _e7795;
                    local_86 = _e7799;
                    local_87 = _e7799;
                    local_88 = _e7799;
                    local_89 = _e7793;
                    local_90 = _e7791;
                    local_91 = _e7799;
                    local_92 = _e7789;
                    local_93 = _e7787;
                    local_94 = _e7789;
                    local_95 = _e7785;
                    local_96 = _e7799;
                    local_97 = _e7799;
                    local_98 = _e7789;
                    if (_e7801 < 4i) {
                        let _e7806 = vec2<i32>((_e7801 & 1i), (_e7801 >> bitcast<u32>(1i)));
                        let _e7811 = min((_e7774 + _e7806), vec2<i32>((_e7749 - 1i), (_e7753 - 1i)));
                        let _e7815 = ((_e7811.y * _e7749) + _e7811.x);
                        let _e7818 = global_5.member[_e7815];
                        if (abs((bitcast<f32>((_e7818 & 4294967040u)) - _e7777)) > (((0.01f * _e7777) + 0.01f) + ((1.5f * _e7780) * _e7770))) {
                            phi_31864_ = _e7785;
                            phi_31862_ = _e7787;
                            phi_31860_ = _e7789;
                            phi_31857_ = _e7791;
                            phi_31854_ = _e7793;
                            phi_31850_ = _e7795;
                            phi_31845_ = _e7797;
                            phi_31840_ = _e7799;
                            continue;
                        }
                        let _e7826 = mix((vec2<f32>(1f, 1f) - _e7776), _e7776, vec2<f32>(_e7806));
                        let _e7830 = max((_e7826.x * _e7826.y), 0.01f);
                        phi_31853_ = _e7795;
                        if ((_e7759 & 1i) != 0i) {
                            let _e7841 = global_5.member[(_e7754 + _e7815)];
                            let _e7842 = unpack2x16snorm(_e7841);
                            let _e7848 = ((1f - abs(_e7842.x)) - abs(_e7842.y));
                            let _e7849 = vec3<f32>(_e7842.x, _e7842.y, _e7848);
                            phi_30597_ = _e7849;
                            if (_e7848 < 0f) {
                                let _e7859 = ((vec2<f32>(1f, 1f) - abs(_e7849.yx)) * vec2<f32>(select(-1f, 1f, (_e7842.x >= 0f)), select(-1f, 1f, (_e7842.y >= 0f))));
                                let _e7864 = vec3<f32>(_e7859.x, _e7849.y, _e7849.z);
                                phi_30597_ = vec3<f32>(_e7864.x, _e7859.y, _e7864.z);
                            }
                            let _e7871 = phi_30597_;
                            phi_31853_ = (_e7795 + (normalize(_e7871) * _e7830));
                        }
                        let _e7876 = phi_31853_;
                        phi_31859_ = _e7791;
                        phi_31856_ = _e7793;
                        if ((_e7759 & 2i) != 0i) {
                            let _e7883 = global_5.member[((2i * _e7754) + _e7815)];
                            let _e7908 = global_5.member[((3i * _e7754) + _e7815)];
                            phi_31859_ = (_e7791 + (_e7830 * bitcast<f32>(_e7908)));
                            phi_31856_ = (_e7793 + ((vec3<f32>(f32((_e7883 & 511u)), f32(((_e7883 >> bitcast<u32>(9i)) & 511u)), f32(((_e7883 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7883 >> bitcast<u32>(27i))) - 24i)))) * _e7830));
                        }
                        let _e7913 = phi_31859_;
                        let _e7915 = phi_31856_;
                        phi_31865_ = _e7785;
                        phi_31863_ = _e7787;
                        phi_31861_ = _e7789;
                        if ((_e7759 & 4i) != 0i) {
                            let _e7922 = global_5.member[((5i * _e7754) + _e7815)];
                            let _e7923 = unpack2x16float(_e7922);
                            let _e7930 = global_5.member[((4i * _e7754) + _e7815)];
                            let _e7957 = global_5.member[((6i * _e7754) + _e7815)];
                            phi_31865_ = (_e7785 + ((vec3<f32>(f32((_e7957 & 511u)), f32(((_e7957 >> bitcast<u32>(9i)) & 511u)), f32(((_e7957 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7957 >> bitcast<u32>(27i))) - 24i)))) * (_e7830 * _e7923.y)));
                            phi_31863_ = (_e7787 + ((vec3<f32>(f32((_e7930 & 511u)), f32(((_e7930 >> bitcast<u32>(9i)) & 511u)), f32(((_e7930 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7930 >> bitcast<u32>(27i))) - 24i)))) * (_e7830 * _e7923.x)));
                            phi_31861_ = (_e7789 + (_e7923 * _e7830));
                        }
                        let _e7981 = phi_31865_;
                        let _e7983 = phi_31863_;
                        let _e7985 = phi_31861_;
                        phi_31864_ = _e7981;
                        phi_31862_ = _e7983;
                        phi_31860_ = _e7985;
                        phi_31857_ = _e7913;
                        phi_31854_ = _e7915;
                        phi_31850_ = _e7876;
                        phi_31845_ = (_e7797 + (_e7830 * f32((_e7818 & 255u))));
                        phi_31840_ = (_e7799 + _e7830);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7987 = phi_31864_;
                        let _e7989 = phi_31862_;
                        let _e7991 = phi_31860_;
                        let _e7993 = phi_31857_;
                        let _e7995 = phi_31854_;
                        let _e7997 = phi_31850_;
                        let _e7999 = phi_31845_;
                        let _e8001 = phi_31840_;
                        phi_30592_ = _e7987;
                        phi_30587_ = _e7989;
                        phi_30585_ = _e7991;
                        phi_30583_ = _e7993;
                        phi_30580_ = _e7995;
                        phi_30578_ = _e7997;
                        phi_30577_ = _e7999;
                        phi_30576_ = _e8001;
                        phi_30575_ = (_e7801 + 1i);
                    }
                }
                let _e8004 = local_80;
                if (_e8004 < 0.0001f) {
                    phi_30668_ = 1f;
                    phi_30658_ = vec3<f32>(0f, 1f, 0f);
                    phi_30649_ = vec3<f32>(0f, 0f, 0f);
                    phi_30640_ = 1f;
                    phi_30632_ = vec3<f32>(0f, 0f, 0f);
                    phi_30625_ = vec3<f32>(0f, 0f, 0f);
                    phi_30618_ = vec2<f32>(0f, 0f);
                    phi_30617_ = false;
                    break;
                }
                let _e8007 = local_81;
                let _e8010 = local_82;
                let _e8013 = local_83;
                let _e8015 = local_84;
                phi_30667_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e8013, _e8015) > 0.00000001f) {
                    let _e8019 = local_85;
                    phi_30667_ = normalize(_e8019);
                }
                let _e8022 = phi_30667_;
                let _e8024 = local_86;
                let _e8026 = local_87;
                let _e8028 = local_88;
                let _e8031 = local_89;
                let _e8034 = local_90;
                let _e8036 = local_91;
                let _e8039 = local_92;
                if (_e8039.x > 0.00001f) {
                    let _e8044 = local_93;
                    phi_30588_ = (_e8044 / vec3(_e8039.x));
                } else {
                    phi_30588_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8047 = phi_30588_;
                let _e8049 = local_94;
                if (_e8049.y > 0.00001f) {
                    let _e8054 = local_95;
                    phi_30593_ = (_e8054 / vec3(_e8049.y));
                } else {
                    phi_30593_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e8057 = phi_30593_;
                let _e8059 = local_96;
                let _e8061 = local_97;
                let _e8064 = local_98;
                phi_30668_ = (_e8010 / (255f * _e8007));
                phi_30658_ = _e8022;
                phi_30649_ = (_e8031 / vec3<f32>(_e8024, _e8026, _e8028));
                phi_30640_ = (_e8034 / _e8036);
                phi_30632_ = _e8047;
                phi_30625_ = _e8057;
                phi_30618_ = (_e8064 / vec2<f32>(_e8059, _e8061));
                phi_30617_ = true;
                break;
            }
        }
        let _e8067 = phi_30668_;
        let _e8069 = phi_30658_;
        let _e8071 = phi_30649_;
        let _e8073 = phi_30640_;
        let _e8075 = phi_30632_;
        let _e8077 = phi_30625_;
        let _e8079 = phi_30618_;
        let _e8081 = phi_30617_;
        phi_31253_ = _e7739;
        if _e8081 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8083 = (_e2017 <= 0f);
                    phi_21848_ = _e8083;
                    if !(_e8083) {
                        phi_21848_ = (dot(_e2015, _e2015) < 0.000001f);
                    }
                    let _e8088 = phi_21848_;
                    phi_21855_ = _e8088;
                    if !(_e8088) {
                        let _e8092 = global.member_35[3u];
                        phi_21855_ = ((i32((_e8092 + 0.5f)) & 4i) == 0i);
                    }
                    let _e8098 = phi_21855_;
                    if _e8098 {
                        phi_30906_ = _e8075;
                        phi_30905_ = _e8079;
                        break;
                    }
                    let _e8100 = local_99;
                    let _e8101 = i32(_e8100);
                    let _e8104 = global.member_35[1u];
                    let _e8105 = i32(_e8104);
                    let _e8106 = (_e8101 * _e8105);
                    let _e8107 = global_3;
                    let _e8113 = global.member_35[2u];
                    let _e8132 = clamp(vec2<i32>(floor((((vec2<f32>(vec2<i32>(_e8107.xy)) / vec2(f32((1i << bitcast<u32>(i32(_e8113)))))) + (vec2<f32>(_e2015.x, -(_e2015.y)) * 10f)) + vec2<f32>(0.5f, 0.5f)))), vec2<i32>(0i, 0i), vec2<i32>((_e8101 - 1i), (_e8105 - 1i)));
                    let _e8136 = ((_e8132.y * _e8101) + _e8132.x);
                    let _e8137 = length(_e2053);
                    let _e8142 = global_5.member[_e8136];
                    if (abs((bitcast<f32>((_e8142 & 4294967040u)) - _e8137)) > ((0.03f * _e8137) + 0.05f)) {
                        phi_30906_ = _e8075;
                        phi_30905_ = _e8079;
                        break;
                    }
                    let _e8152 = global_5.member[((5i * _e8106) + _e8136)];
                    if (unpack2x16float(_e8152).x <= 0.01f) {
                        phi_30906_ = _e8075;
                        phi_30905_ = _e8079;
                        break;
                    }
                    let _e8160 = global_5.member[((4i * _e8106) + _e8136)];
                    phi_30906_ = (vec3<f32>(f32((_e8160 & 511u)), f32(((_e8160 >> bitcast<u32>(9i)) & 511u)), f32(((_e8160 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e8160 >> bitcast<u32>(27i))) - 24i))));
                    phi_30905_ = vec2<f32>(unpack2x16float(_e8152).x, _e8079.y);
                    break;
                }
            }
            let _e8183 = phi_30906_;
            let _e8185 = phi_30905_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e8189 = global.member_35[3u];
                    let _e8191 = i32((_e8189 + 0.5f));
                    let _e8193 = ((_e8191 & 1i) != 0i);
                    local_100 = _e8193;
                    local_101 = _e8191;
                    if _e8193 {
                        phi_30923_ = max(vec3(_e8067), (((((((_e5297 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e8067) + ((_e5297 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e8067) + ((_e5297 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e8067));
                    } else {
                        phi_30923_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e8208 = phi_30923_;
                    let _e8209 = (_e7743 * _e8208);
                    if ((_e8191 & 2i) == 0i) {
                        phi_30924_ = _e8209;
                        break;
                    }
                    let _e8216 = global.member_36[1u];
                    phi_30924_ = mix(_e8209, (_e8071 + (_e8209 * _e8073)), vec3(_e8216));
                    break;
                }
            }
            let _e8220 = phi_30924_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e8225 = local_100;
                    phi_31016_ = _e7741;
                    if _e8225 {
                        let _e8228 = sqrt(clamp((1f - _e8067), 0f, 1f));
                        phi_31016_ = (_e7741 * smoothstep(((_e8228 - 0.2f) - _e5290), _e8228, dot(_e8069, reflect(-(_e2054), _e5317))));
                    }
                    let _e8235 = phi_31016_;
                    let _e8237 = local_101;
                    if ((_e8237 & 4i) == 0i) {
                        phi_31017_ = _e8235;
                        break;
                    }
                    let _e8242 = global.member_36[3u];
                    let _e8243 = max(_e8242, 0.01f);
                    let _e8246 = clamp((_e5290 / (0.5f * _e8243)), 0f, 1f);
                    let _e8258 = global.member_36[2u];
                    phi_31017_ = mix(_e8235, mix(_e8183, _e8077, vec3(_e8246)), vec3(clamp(((mix(_e8185.x, _e8185.y, _e8246) * (1f - smoothstep((0.6f * _e8243), _e8243, _e5290))) * _e8258), 0f, 1f)));
                    break;
                }
            }
            let _e8264 = phi_31017_;
            phi_31253_ = (_e7739 + (((_e5754 * (_e8220 - _e7743)) + (_e5752 * (_e8264 - _e7741))) * _e2933));
        }
        let _e8273 = phi_31253_;
        let _e8276 = global.member_13[3u];
        phi_31476_ = _e8273;
        if (_e8276 > 0.5f) {
            let _e8279 = global.member_11;
            let _e8284 = global.member_11[3u];
            let _e8286 = global_3;
            let _e8287 = _e8286.xy;
            let _e8289 = global.member_12;
            let _e8294 = global.member_13;
            let _e8297 = clamp(floor((_e8287 * _e8289.xy)), vec2<f32>(0f, 0f), (_e8294.xy - vec2<f32>(1f, 1f)));
            let _e8302 = global.member_12[2u];
            let _e8306 = global.member_12[3u];
            let _e8311 = global.member_13[2u];
            let _e8316 = global.member_13[1u];
            let _e8322 = global.member_13[0u];
            let _e8326 = u32(((((clamp(floor(((log2(max((dot(_e8279.xyz, _e2052) + _e8284), 0.000001f)) * _e8302) + _e8306)), 0f, (_e8311 - 1f)) * _e8316) + _e8297.y) * _e8322) + _e8297.x));
            let _e8333 = global_25.member[(_e8326 >> bitcast<u32>(2i))][(_e8326 & 3u)];
            let _e8334 = (_e8333 & 65535u);
            phi_31252_ = _e8273;
            phi_31060_ = _e8334;
            loop {
                let _e8338 = phi_31252_;
                let _e8340 = phi_31060_;
                local_125 = _e8338;
                if (_e8340 < (_e8334 + (_e8333 >> bitcast<u32>(16i)))) {
                    let _e8343 = (_e8340 / 3u);
                    let _e8350 = global_26.member[(_e8343 >> bitcast<u32>(2i))][(_e8343 & 3u)];
                    let _e8356 = ((_e8350 >> bitcast<u32>(((_e8340 - (_e8343 * 3u)) * 10u))) & 1023u);
                    let _e8359 = global_22.member[_e8356];
                    let _e8361 = (_e8359.xyz - _e2052);
                    let _e8362 = dot(_e8361, _e8361);
                    let _e8364 = (_e8362 * _e8359.w);
                    let _e8367 = clamp((1f - (_e8364 * _e8364)), 0f, 1f);
                    let _e8370 = (_e8361 * inverseSqrt(max(_e8362, 0.00000001f)));
                    let _e8373 = global_23.member[_e8356];
                    let _e8376 = global_24.member[_e8356];
                    let _e8384 = clamp(((dot(-(_e8370), _e8376.xyz) * _e8373.w) + _e8376.w), 0f, 1f);
                    let _e8391 = (_e8373.xyz * ((((_e8367 * _e8367) * _e8384) * _e8384) / max(_e8362, 0.0001f)));
                    phi_31250_ = _e8391;
                    if _e2062 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e8395 = global.member_21[2u];
                                let _e8396 = u32(_e8395);
                                if (_e8356 < _e8396) {
                                    let _e8400 = global.member_26[_e8356];
                                    let _e8403 = global.member_15[_e8356];
                                    let _e8412 = (_e8400.z * max((_e8403 * vec4<f32>(_e2052.x, _e2052.y, _e2052.z, 1f)).w, 0f));
                                    let _e8415 = global.member_25[0u];
                                    let _e8421 = global.member_25[1u];
                                    let _e8424 = ((_e2052 + (_e2059 * (_e8412 * _e8415))) + (_e8370 * (_e8412 * _e8421)));
                                    let _e8429 = (_e8403 * vec4<f32>(_e8424.x, _e8424.y, _e8424.z, 1f));
                                    if (_e8429.w <= 0f) {
                                        phi_31097_ = 1f;
                                        break;
                                    }
                                    let _e8434 = (_e8429.xyz / vec3(_e8429.w));
                                    let _e8436 = (_e8434.x < 0f);
                                    phi_22403_ = _e8436;
                                    if !(_e8436) {
                                        phi_22403_ = (_e8434.x > 1f);
                                    }
                                    let _e8440 = phi_22403_;
                                    phi_22410_ = _e8440;
                                    if !(_e8440) {
                                        phi_22410_ = (_e8434.y < 0f);
                                    }
                                    let _e8445 = phi_22410_;
                                    phi_22417_ = _e8445;
                                    if !(_e8445) {
                                        phi_22417_ = (_e8434.y > 1f);
                                    }
                                    let _e8450 = phi_22417_;
                                    phi_22424_ = _e8450;
                                    if !(_e8450) {
                                        phi_22424_ = (_e8434.z > 1f);
                                    }
                                    let _e8455 = phi_22424_;
                                    if _e8455 {
                                        phi_31097_ = 1f;
                                        break;
                                    }
                                    let _e8458 = _e8400.xy;
                                    let _e8460 = global.member_23;
                                    let _e8461 = _e8460.zw;
                                    let _e8464 = global.member_25[3u];
                                    let _e8466 = (_e8458 + (_e8434.xy * _e8461));
                                    let _e8468 = global.member_22;
                                    let _e8469 = _e8468.xy;
                                    let _e8470 = (_e8469 * 0.5f);
                                    let _e8471 = (_e8458 + _e8470);
                                    let _e8473 = ((_e8458 + _e8461) - _e8470);
                                    let _e8478 = vec4<f32>(_e8471.x, _e8471.y, _e8473.x, _e8473.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e8482 = global.member_25[2u];
                                            let _e8483 = i32(_e8482);
                                            if (_e8483 > 0i) {
                                                let _e8488 = global.member_10[3u];
                                                let _e8496 = (fract((52.982918f * fract(dot((_e8287 + vec2((5.588238f * _e8488))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_31096_ = vec2<f32>(cos(_e8496), sin(_e8496));
                                                phi_31094_ = 0f;
                                                phi_31093_ = 0f;
                                                phi_31092_ = 0i;
                                                loop {
                                                    let _e8503 = phi_31096_;
                                                    let _e8505 = phi_31094_;
                                                    let _e8507 = phi_31093_;
                                                    let _e8509 = phi_31092_;
                                                    local_102 = _e8507;
                                                    local_103 = _e8505;
                                                    if (_e8509 < _e8483) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e8513 = ((f32(_e8509) + 0.5f) * (1f / f32(_e8483)));
                                                        let _e8517 = (1f - (0.5f * _e8513));
                                                        let _e8522 = clamp((_e8466 + ((_e8503 * sqrt(_e8513)) * (_e8469 * _e8464))), _e8478.xy, _e8478.zw);
                                                        let _e8527 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8522.x, _e8522.y, _e8434.z).xy, _e8434.z);
                                                        phi_31096_ = vec2<f32>(((_e8503.x * -0.7373688f) - (_e8503.y * 0.6754903f)), ((_e8503.x * 0.6754903f) + (_e8503.y * -0.7373688f)));
                                                        phi_31094_ = (_e8505 + _e8517);
                                                        phi_31093_ = (_e8507 + (_e8517 * _e8527));
                                                        phi_31092_ = (_e8509 + 1i);
                                                    }
                                                }
                                                let _e8542 = local_102;
                                                let _e8544 = local_103;
                                                phi_31095_ = (_e8542 / _e8544);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e8549 = global.member_22[2u];
                                                    let _e8550 = i32(_e8549);
                                                    if (_e8550 <= 0i) {
                                                        let _e8554 = clamp(_e8466, _e8478.xy, _e8478.zw);
                                                        let _e8559 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8554.x, _e8554.y, _e8434.z).xy, _e8434.z);
                                                        phi_31091_ = _e8559;
                                                        break;
                                                    }
                                                    let _e8561 = ((_e8466 / _e8469) + vec2<f32>(0.5f, 0.5f));
                                                    let _e8562 = floor(_e8561);
                                                    let _e8563 = (_e8561 - _e8562);
                                                    let _e8565 = (_e8550 == 1i);
                                                    if _e8565 {
                                                        let _e8566 = (_e8563 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e8566);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e8566);
                                                        let _e8572 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e8563) / _e8572) - vec2<f32>(1f, 1f));
                                                        let _e8576 = local_3[1i];
                                                        local_4[1i] = ((_e8563 / _e8576) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e8580 = (_e8563 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e8580);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e8580);
                                                        let _e8588 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e8563 * 2f)) / _e8588) - vec2<f32>(2f, 2f));
                                                        let _e8593 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e8563) / _e8593);
                                                        let _e8596 = local_3[2i];
                                                        local_4[2i] = ((_e8563 / _e8596) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e8601 = select(3i, 2i, _e8565);
                                                    phi_31084_ = 0f;
                                                    phi_31081_ = 0i;
                                                    loop {
                                                        let _e8603 = phi_31084_;
                                                        let _e8605 = phi_31081_;
                                                        local_104 = _e8603;
                                                        if (_e8605 < _e8601) {
                                                            phi_31090_ = _e8603;
                                                            phi_31087_ = 0i;
                                                            loop {
                                                                let _e8608 = phi_31090_;
                                                                let _e8610 = phi_31087_;
                                                                local_123 = _e8608;
                                                                if (_e8610 < _e8601) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e8614 = local_4[_e8610][0u];
                                                                    let _e8617 = local_4[_e8605][1u];
                                                                    let _e8623 = clamp((_e8469 * ((_e8562 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8614, _e8617))), _e8478.xy, _e8478.zw);
                                                                    let _e8626 = local_3[_e8610][0u];
                                                                    let _e8629 = local_3[_e8605][1u];
                                                                    let _e8635 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8623.x, _e8623.y, _e8434.z).xy, _e8434.z);
                                                                    phi_31090_ = (_e8608 + ((_e8626 * _e8629) * _e8635));
                                                                    phi_31087_ = (_e8610 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10867 = local_123;
                                                            phi_31084_ = _e10867;
                                                            phi_31081_ = (_e8605 + 1i);
                                                        }
                                                    }
                                                    let _e8641 = local_104;
                                                    phi_31091_ = (_e8641 * select(0.0069444445f, 0.0625f, _e8565));
                                                    break;
                                                }
                                            }
                                            let _e8644 = phi_31091_;
                                            phi_31095_ = _e8644;
                                            break;
                                        }
                                    }
                                    let _e8646 = phi_31095_;
                                    phi_31097_ = _e8646;
                                    break;
                                }
                                let _e8647 = (_e8356 - _e8396);
                                let _e8650 = global.member_21[3u];
                                if (_e8647 >= u32(_e8650)) {
                                    phi_31097_ = 1f;
                                    break;
                                }
                                let _e8655 = global.member_27[_e8647];
                                let _e8658 = global.member_28[_e8647];
                                let _e8660 = _e8655.xyz;
                                let _e8663 = (_e8655.w * length((_e2052 - _e8660)));
                                let _e8666 = global.member_25[0u];
                                let _e8672 = global.member_25[1u];
                                let _e8676 = (((_e2052 + (_e2059 * (_e8663 * _e8666))) + (_e8370 * (_e8663 * _e8672))) - _e8660);
                                let _e8677 = abs(_e8676);
                                let _e8680 = (_e8677.x >= _e8677.y);
                                phi_22496_ = _e8680;
                                if _e8680 {
                                    phi_22496_ = (_e8677.x >= _e8677.z);
                                }
                                let _e8684 = phi_22496_;
                                if _e8684 {
                                    phi_31063_ = select(1i, 0i, (_e8676.x > 0f));
                                    phi_31061_ = _e8677.x;
                                } else {
                                    let _e8689 = (_e8677.y >= _e8677.z);
                                    if _e8689 {
                                        phi_31064_ = select(3i, 2i, (_e8676.y > 0f));
                                    } else {
                                        phi_31064_ = select(5i, 4i, (_e8676.z > 0f));
                                    }
                                    let _e8697 = phi_31064_;
                                    phi_31063_ = _e8697;
                                    phi_31061_ = select(_e8677.z, _e8677.y, _e8689);
                                }
                                let _e8700 = phi_31063_;
                                let _e8702 = phi_31061_;
                                if (_e8702 <= 0f) {
                                    phi_31097_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e8705 = local_5[_e8700];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e8708 = local_6[_e8700];
                                let _e8713 = global.member_24[2u];
                                let _e8716 = (vec2<f32>(dot(_e8676, _e8705), dot(_e8676, _e8708)) / vec2((_e8702 * _e8713)));
                                let _e8720 = (_e8658.z + (_e8658.w / _e8702));
                                if (_e8720 > 1f) {
                                    phi_31097_ = 1f;
                                    break;
                                }
                                let _e8735 = global.member_24;
                                let _e8736 = _e8735.xy;
                                let _e8738 = (_e8658.xy + (vec2<f32>(f32((_e8700 - (i32(floor((f32(_e8700) / f32(3i)))) * 3i))), f32((_e8700 / 3i))) * _e8736));
                                let _e8748 = global.member_25[3u];
                                let _e8750 = (_e8738 + (vec2<f32>((0.5f + (0.5f * _e8716.x)), (0.5f - (0.5f * _e8716.y))) * _e8736));
                                let _e8752 = global.member_22;
                                let _e8753 = _e8752.xy;
                                let _e8754 = (_e8753 * 0.5f);
                                let _e8755 = (_e8738 + _e8754);
                                let _e8757 = ((_e8738 + _e8736) - _e8754);
                                let _e8762 = vec4<f32>(_e8755.x, _e8755.y, _e8757.x, _e8757.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e8766 = global.member_25[2u];
                                        let _e8767 = i32(_e8766);
                                        if (_e8767 > 0i) {
                                            let _e8772 = global.member_10[3u];
                                            let _e8780 = (fract((52.982918f * fract(dot((_e8287 + vec2((5.588238f * _e8772))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_31080_ = vec2<f32>(cos(_e8780), sin(_e8780));
                                            phi_31078_ = 0f;
                                            phi_31077_ = 0f;
                                            phi_31076_ = 0i;
                                            loop {
                                                let _e8787 = phi_31080_;
                                                let _e8789 = phi_31078_;
                                                let _e8791 = phi_31077_;
                                                let _e8793 = phi_31076_;
                                                local_105 = _e8791;
                                                local_106 = _e8789;
                                                if (_e8793 < _e8767) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8797 = ((f32(_e8793) + 0.5f) * (1f / f32(_e8767)));
                                                    let _e8801 = (1f - (0.5f * _e8797));
                                                    let _e8806 = clamp((_e8750 + ((_e8787 * sqrt(_e8797)) * (_e8753 * _e8748))), _e8762.xy, _e8762.zw);
                                                    let _e8811 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8806.x, _e8806.y, _e8720).xy, _e8720);
                                                    phi_31080_ = vec2<f32>(((_e8787.x * -0.7373688f) - (_e8787.y * 0.6754903f)), ((_e8787.x * 0.6754903f) + (_e8787.y * -0.7373688f)));
                                                    phi_31078_ = (_e8789 + _e8801);
                                                    phi_31077_ = (_e8791 + (_e8801 * _e8811));
                                                    phi_31076_ = (_e8793 + 1i);
                                                }
                                            }
                                            let _e8826 = local_105;
                                            let _e8828 = local_106;
                                            phi_31079_ = (_e8826 / _e8828);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8833 = global.member_22[2u];
                                                let _e8834 = i32(_e8833);
                                                if (_e8834 <= 0i) {
                                                    let _e8838 = clamp(_e8750, _e8762.xy, _e8762.zw);
                                                    let _e8843 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8838.x, _e8838.y, _e8720).xy, _e8720);
                                                    phi_31075_ = _e8843;
                                                    break;
                                                }
                                                let _e8845 = ((_e8750 / _e8753) + vec2<f32>(0.5f, 0.5f));
                                                let _e8846 = floor(_e8845);
                                                let _e8847 = (_e8845 - _e8846);
                                                let _e8849 = (_e8834 == 1i);
                                                if _e8849 {
                                                    let _e8850 = (_e8847 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e8850);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e8850);
                                                    let _e8856 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e8847) / _e8856) - vec2<f32>(1f, 1f));
                                                    let _e8860 = local_1[1i];
                                                    local_2[1i] = ((_e8847 / _e8860) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e8864 = (_e8847 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e8864);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e8864);
                                                    let _e8872 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e8847 * 2f)) / _e8872) - vec2<f32>(2f, 2f));
                                                    let _e8877 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e8847) / _e8877);
                                                    let _e8880 = local_1[2i];
                                                    local_2[2i] = ((_e8847 / _e8880) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8885 = select(3i, 2i, _e8849);
                                                phi_31068_ = 0f;
                                                phi_31065_ = 0i;
                                                loop {
                                                    let _e8887 = phi_31068_;
                                                    let _e8889 = phi_31065_;
                                                    local_107 = _e8887;
                                                    if (_e8889 < _e8885) {
                                                        phi_31074_ = _e8887;
                                                        phi_31071_ = 0i;
                                                        loop {
                                                            let _e8892 = phi_31074_;
                                                            let _e8894 = phi_31071_;
                                                            local_124 = _e8892;
                                                            if (_e8894 < _e8885) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8898 = local_2[_e8894][0u];
                                                                let _e8901 = local_2[_e8889][1u];
                                                                let _e8907 = clamp((_e8753 * ((_e8846 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8898, _e8901))), _e8762.xy, _e8762.zw);
                                                                let _e8910 = local_1[_e8894][0u];
                                                                let _e8913 = local_1[_e8889][1u];
                                                                let _e8919 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8907.x, _e8907.y, _e8720).xy, _e8720);
                                                                phi_31074_ = (_e8892 + ((_e8910 * _e8913) * _e8919));
                                                                phi_31071_ = (_e8894 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10886 = local_124;
                                                        phi_31068_ = _e10886;
                                                        phi_31065_ = (_e8889 + 1i);
                                                    }
                                                }
                                                let _e8925 = local_107;
                                                phi_31075_ = (_e8925 * select(0.0069444445f, 0.0625f, _e8849));
                                                break;
                                            }
                                        }
                                        let _e8928 = phi_31075_;
                                        phi_31079_ = _e8928;
                                        break;
                                    }
                                }
                                let _e8930 = phi_31079_;
                                phi_31097_ = _e8930;
                                break;
                            }
                        }
                        let _e8932 = phi_31097_;
                        phi_31250_ = (_e8391 * _e8932);
                    }
                    let _e8935 = phi_31250_;
                    let _e8937 = normalize((_e8370 + _e2054));
                    let _e8939 = clamp(dot(_e2044, _e8370), 0f, 1f);
                    let _e8941 = clamp(dot(_e2044, _e8937), 0f, 1f);
                    let _e8947 = (_e5299 + (_e5336 * pow((1f - clamp(dot(_e2054, _e8937), 0f, 1f)), 5f)));
                    let _e8950 = (((_e8941 * _e8941) * _e5341) + 1f);
                    local_122 = (_e8338 + (((((vec3<f32>(1f, 1f, 1f) - _e8947) * _e5297) + ((_e8947 * ((_e5339 / ((3.1415927f * _e8950) * _e8950)) * (0.5f / max(((_e8939 * _e5351) + (_e5331 * sqrt((((_e8939 * _e8939) * _e5348) + _e5339)))), 0.00001f)))) * 3.1415927f)) * _e8939) * _e8935));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10853 = local_122;
                    phi_31252_ = _e10853;
                    phi_31060_ = (_e8340 + bitcast<u32>(1i));
                }
            }
            let _e10897 = local_125;
            phi_31476_ = _e10897;
        }
        let _e8975 = phi_31476_;
        phi_31477_ = _e5294;
        phi_31472_ = _e8975;
    }
    let _e8977 = phi_31477_;
    let _e8979 = phi_31472_;
    let _e8982 = global_15.member_1[1u];
    let _e8986 = global_15.member_5;
    let _e8988 = textureSample(global_35, global_12, _e371);
    let _e8991 = global_32;
    let _e8996 = global_34[2u];
    let _e9000 = -(length(_e2053));
    let _e9003 = global.member_7[3u];
    let _e9009 = global.member_9[3u];
    phi_31581_ = (1f - exp((_e9000 * _e9003)));
    if (_e9009 != 0f) {
        let _e9013 = (_e9009 * (_e2052 - _e2051).y);
        if (abs(_e9013) < 0.0001f) {
            phi_31578_ = (1f - (0.5f * _e9013));
        } else {
            phi_31578_ = ((1f - exp(min(-(_e9013), 60f))) / _e9013);
        }
        let _e9024 = phi_31578_;
        let _e9028 = global.member_6[1u];
        let _e9031 = global.member_6[3u];
        phi_31581_ = (1f - exp(((_e9000 * (_e9003 * exp(min((-(_e9009) * (_e9028 - _e9031)), 30f)))) * _e9024)));
    }
    let _e9042 = phi_31581_;
    let _e9044 = global.member_7;
    let _e9050 = global.member_34[2u];
    phi_31645_ = mix((mix(_e8979, _e8977, vec3(_e8982)) + (((_e8986.xyz * _e8988.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8991.yzw)) * _e8996)), _e9044.xyz, vec3(_e9042));
    if (_e9050 > 0.5f) {
        let _e9054 = global.member_29[0u];
        if (_e9054 > 0.5f) {
            let _e9057 = global.member_29;
            let _e9064 = ((_e9057.z * _e2044.x) - (_e9057.w * _e2044.z));
            let _e9068 = ((_e9057.w * _e2044.x) + (_e9057.z * _e2044.z));
            let _e9072 = (1.092548f * _e9064);
            local = array<f32, 9>(0.282095f, (0.488603f * _e2044.y), (0.488603f * _e9068), (0.488603f * _e9064), (_e9072 * _e2044.y), ((1.092548f * _e2044.y) * _e9068), (0.315392f * (((3f * _e9068) * _e9068) - 1f)), (_e9072 * _e9068), (0.546274f * ((_e9064 * _e9064) - (_e2044.y * _e2044.y))));
            phi_31604_ = vec3<f32>(0f, 0f, 0f);
            phi_31603_ = 0i;
            loop {
                let _e9087 = phi_31604_;
                let _e9089 = phi_31603_;
                local_108 = _e9087;
                if (_e9089 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9093 = textureLoad(global_11, (vec2<i32>(496i, 256i) + vec2<i32>(_e9089, 0i)), 0i);
                    let _e9096 = local[_e9089];
                    phi_31604_ = (_e9087 + (_e9093.xyz * _e9096));
                    phi_31603_ = (_e9089 + 1i);
                }
            }
            let _e9101 = local_108;
            let _e9105 = global.member_29[1u];
            phi_31605_ = (max(_e9101, vec3<f32>(0f, 0f, 0f)) * _e9105);
        } else {
            let _e9108 = global.member_9;
            let _e9111 = global.member_8;
            let _e9120 = global.member_8[3u];
            phi_31605_ = (mix(_e9108.xyz, _e9111.xyz, vec3(((_e2044.y * 0.5f) + 0.5f))) * _e9120);
        }
        let _e9123 = phi_31605_;
        let _e9126 = global.member_34[1u];
        phi_31610_ = _e9123;
        if (_e9126 > 0.5f) {
            let _e9131 = global.member_34[0u];
            phi_31609_ = _e9123;
            phi_31608_ = 0i;
            loop {
                let _e9134 = phi_31609_;
                let _e9136 = phi_31608_;
                local_126 = _e9134;
                if (_e9136 < i32(_e9126)) {
                    let _e9139 = (8i * (i32(_e9131) + _e9136));
                    let _e9143 = global_6.member[(_e9139 + 3i)];
                    let _e9144 = bitcast<vec4<f32>>(_e9143);
                    let _e9147 = global_6.member[_e9139];
                    let _e9148 = bitcast<vec4<f32>>(_e9147);
                    let _e9152 = global_6.member[(_e9139 + 1i)];
                    let _e9153 = bitcast<vec4<f32>>(_e9152);
                    let _e9157 = global_6.member[(_e9139 + 2i)];
                    let _e9158 = bitcast<vec4<f32>>(_e9157);
                    let _e9159 = _e9148.xyz;
                    let _e9163 = _e9153.xyz;
                    let _e9167 = _e9158.xyz;
                    let _e9171 = vec3<f32>((dot(_e9159, _e2052) + _e9148.w), (dot(_e9163, _e2052) + _e9153.w), (dot(_e9167, _e2052) + _e9158.w));
                    let _e9172 = _e9144.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e9176 = (_e9172 - abs(_e9171));
                            let _e9181 = min(_e9176.x, min(_e9176.y, _e9176.z));
                            if (_e9181 <= 0f) {
                                phi_31648_ = 0f;
                                break;
                            }
                            if (_e9144.w <= 0f) {
                                phi_31648_ = 1f;
                                break;
                            }
                            let _e9185 = min((_e9181 / _e9144.w), 1f);
                            phi_31648_ = ((_e9185 * _e9185) * (3f - (2f * _e9185)));
                            break;
                        }
                    }
                    let _e9191 = phi_31648_;
                    if (_e9191 <= 0f) {
                        phi_31917_ = _e9134;
                        continue;
                    }
                    let _e9196 = global_6.member[(_e9139 + 4i)];
                    let _e9198 = bitcast<vec4<f32>>(_e9196).xyz;
                    let _e9202 = global_6.member[(_e9139 + 5i)];
                    let _e9203 = bitcast<vec4<f32>>(_e9202);
                    let _e9208 = global_6.member[(_e9139 + 6i)][0u];
                    let _e9209 = bitcast<i32>(_e9208);
                    let _e9210 = dot(_e9159, _e2044);
                    let _e9211 = dot(_e9163, _e2044);
                    let _e9212 = dot(_e9167, _e2044);
                    let _e9213 = vec3<f32>(_e9210, _e9211, _e9212);
                    let _e9219 = ((_e2052 + (_e2044 * _e9203.x)) + (_e2054 * _e9203.y));
                    let _e9234 = clamp(((((vec3<f32>((dot(_e9159, _e9219) + _e9148.w), (dot(_e9163, _e9219) + _e9153.w), (dot(_e9167, _e9219) + _e9158.w)) + _e9172) / max((_e9172 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e9198) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e9198 - vec3<f32>(1f, 1f, 1f)));
                    let _e9235 = vec3<i32>(_e9198);
                    let _e9239 = min(vec3<i32>(_e9234), max((_e9235 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e9241 = (_e9234 - vec3<f32>(_e9239));
                    let _e9242 = (0.488603f * _e9211);
                    let _e9243 = (0.488603f * _e9212);
                    let _e9244 = (0.488603f * _e9210);
                    let _e9245 = (1.092548f * _e9210);
                    let _e9246 = (_e9245 * _e9211);
                    let _e9248 = ((1.092548f * _e9211) * _e9212);
                    let _e9252 = (0.315392f * (((3f * _e9212) * _e9212) - 1f));
                    let _e9253 = (_e9245 * _e9212);
                    let _e9257 = (0.546274f * ((_e9210 * _e9210) - (_e9211 * _e9211)));
                    let _e9258 = (_e9235 - vec3<i32>(1i, 1i, 1i));
                    let _e9259 = min(_e9239, _e9258);
                    let _e9270 = (_e9209 + ((_e9259.x + (_e9235.x * (_e9259.y + (_e9235.y * _e9259.z)))) * 4i));
                    let _e9271 = (vec3<f32>(1f, 1f, 1f) - _e9241);
                    let _e9278 = ((((((vec3<f32>(_e9259) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9198) * _e9172) * 2f) - _e9172) - _e9171);
                    let _e9284 = (dot((_e9278 * inverseSqrt(max(dot(_e9278, _e9278), 0.0000000001f))), _e9213) + 1f);
                    let _e9287 = (_e9271.x * _e9271.y);
                    let _e9294 = (_e9270 + 3i);
                    let _e9298 = global_6.member[_e9294][1u];
                    let _e9303 = (((_e9287 * _e9271.z) * ((0.25f * (_e9284 * _e9284)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9298).y > 0.5f)));
                    let _e9306 = global_6.member[_e9270];
                    let _e9310 = global_6.member[(_e9270 + 1i)];
                    let _e9314 = global_6.member[(_e9270 + 2i)];
                    let _e9317 = global_6.member[_e9294];
                    let _e9319 = unpack2x16float(_e9306.x);
                    let _e9321 = unpack2x16float(_e9306.y);
                    let _e9323 = unpack2x16float(_e9306.z);
                    let _e9325 = unpack2x16float(_e9306.w);
                    let _e9327 = unpack2x16float(_e9310.x);
                    let _e9329 = unpack2x16float(_e9310.y);
                    let _e9331 = unpack2x16float(_e9310.z);
                    let _e9333 = unpack2x16float(_e9310.w);
                    let _e9335 = unpack2x16float(_e9314.x);
                    let _e9337 = unpack2x16float(_e9314.y);
                    let _e9339 = unpack2x16float(_e9314.z);
                    let _e9341 = unpack2x16float(_e9314.w);
                    let _e9343 = unpack2x16float(_e9317.x);
                    let _e9399 = ((((((((((vec3<f32>(_e9319.x, _e9319.y, _e9321.x) * 0.282095f) + (vec3<f32>(_e9321.y, _e9323.x, _e9323.y) * _e9242)) + (vec3<f32>(_e9325.x, _e9325.y, _e9327.x) * _e9243)) + (vec3<f32>(_e9327.y, _e9329.x, _e9329.y) * _e9244)) + (vec3<f32>(_e9331.x, _e9331.y, _e9333.x) * _e9246)) + (vec3<f32>(_e9333.y, _e9335.x, _e9335.y) * _e9248)) + (vec3<f32>(_e9337.x, _e9337.y, _e9339.x) * _e9252)) + (vec3<f32>(_e9339.y, _e9341.x, _e9341.y) * _e9253)) + (vec3<f32>(_e9343.x, _e9343.y, unpack2x16float(_e9317.y).x) * _e9257)) * _e9303);
                    let _e9405 = min((_e9239 + vec3<i32>(1i, 0i, 0i)), _e9258);
                    let _e9414 = (_e9209 + ((_e9405.x + (_e9235.x * (_e9405.y + (_e9235.y * _e9405.z)))) * 4i));
                    let _e9421 = ((((((vec3<f32>(_e9405) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9198) * _e9172) * 2f) - _e9172) - _e9171);
                    let _e9427 = (dot((_e9421 * inverseSqrt(max(dot(_e9421, _e9421), 0.0000000001f))), _e9213) + 1f);
                    let _e9429 = (_e9241.x * _e9271.y);
                    let _e9435 = (_e9414 + 3i);
                    let _e9439 = global_6.member[_e9435][1u];
                    let _e9444 = (((_e9429 * _e9271.z) * ((0.25f * (_e9427 * _e9427)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9439).y > 0.5f)));
                    let _e9447 = global_6.member[_e9414];
                    let _e9451 = global_6.member[(_e9414 + 1i)];
                    let _e9455 = global_6.member[(_e9414 + 2i)];
                    let _e9458 = global_6.member[_e9435];
                    let _e9460 = unpack2x16float(_e9447.x);
                    let _e9462 = unpack2x16float(_e9447.y);
                    let _e9464 = unpack2x16float(_e9447.z);
                    let _e9466 = unpack2x16float(_e9447.w);
                    let _e9468 = unpack2x16float(_e9451.x);
                    let _e9470 = unpack2x16float(_e9451.y);
                    let _e9472 = unpack2x16float(_e9451.z);
                    let _e9474 = unpack2x16float(_e9451.w);
                    let _e9476 = unpack2x16float(_e9455.x);
                    let _e9478 = unpack2x16float(_e9455.y);
                    let _e9480 = unpack2x16float(_e9455.z);
                    let _e9482 = unpack2x16float(_e9455.w);
                    let _e9484 = unpack2x16float(_e9458.x);
                    let _e9540 = ((((((((((vec3<f32>(_e9460.x, _e9460.y, _e9462.x) * 0.282095f) + (vec3<f32>(_e9462.y, _e9464.x, _e9464.y) * _e9242)) + (vec3<f32>(_e9466.x, _e9466.y, _e9468.x) * _e9243)) + (vec3<f32>(_e9468.y, _e9470.x, _e9470.y) * _e9244)) + (vec3<f32>(_e9472.x, _e9472.y, _e9474.x) * _e9246)) + (vec3<f32>(_e9474.y, _e9476.x, _e9476.y) * _e9248)) + (vec3<f32>(_e9478.x, _e9478.y, _e9480.x) * _e9252)) + (vec3<f32>(_e9480.y, _e9482.x, _e9482.y) * _e9253)) + (vec3<f32>(_e9484.x, _e9484.y, unpack2x16float(_e9458.y).x) * _e9257)) * _e9444);
                    let _e9547 = min((_e9239 + vec3<i32>(0i, 1i, 0i)), _e9258);
                    let _e9556 = (_e9209 + ((_e9547.x + (_e9235.x * (_e9547.y + (_e9235.y * _e9547.z)))) * 4i));
                    let _e9563 = ((((((vec3<f32>(_e9547) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9198) * _e9172) * 2f) - _e9172) - _e9171);
                    let _e9569 = (dot((_e9563 * inverseSqrt(max(dot(_e9563, _e9563), 0.0000000001f))), _e9213) + 1f);
                    let _e9571 = (_e9271.x * _e9241.y);
                    let _e9577 = (_e9556 + 3i);
                    let _e9581 = global_6.member[_e9577][1u];
                    let _e9586 = (((_e9571 * _e9271.z) * ((0.25f * (_e9569 * _e9569)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9581).y > 0.5f)));
                    let _e9589 = global_6.member[_e9556];
                    let _e9593 = global_6.member[(_e9556 + 1i)];
                    let _e9597 = global_6.member[(_e9556 + 2i)];
                    let _e9600 = global_6.member[_e9577];
                    let _e9602 = unpack2x16float(_e9589.x);
                    let _e9604 = unpack2x16float(_e9589.y);
                    let _e9606 = unpack2x16float(_e9589.z);
                    let _e9608 = unpack2x16float(_e9589.w);
                    let _e9610 = unpack2x16float(_e9593.x);
                    let _e9612 = unpack2x16float(_e9593.y);
                    let _e9614 = unpack2x16float(_e9593.z);
                    let _e9616 = unpack2x16float(_e9593.w);
                    let _e9618 = unpack2x16float(_e9597.x);
                    let _e9620 = unpack2x16float(_e9597.y);
                    let _e9622 = unpack2x16float(_e9597.z);
                    let _e9624 = unpack2x16float(_e9597.w);
                    let _e9626 = unpack2x16float(_e9600.x);
                    let _e9682 = ((((((((((vec3<f32>(_e9602.x, _e9602.y, _e9604.x) * 0.282095f) + (vec3<f32>(_e9604.y, _e9606.x, _e9606.y) * _e9242)) + (vec3<f32>(_e9608.x, _e9608.y, _e9610.x) * _e9243)) + (vec3<f32>(_e9610.y, _e9612.x, _e9612.y) * _e9244)) + (vec3<f32>(_e9614.x, _e9614.y, _e9616.x) * _e9246)) + (vec3<f32>(_e9616.y, _e9618.x, _e9618.y) * _e9248)) + (vec3<f32>(_e9620.x, _e9620.y, _e9622.x) * _e9252)) + (vec3<f32>(_e9622.y, _e9624.x, _e9624.y) * _e9253)) + (vec3<f32>(_e9626.x, _e9626.y, unpack2x16float(_e9600.y).x) * _e9257)) * _e9586);
                    let _e9689 = min((_e9239 + vec3<i32>(1i, 1i, 0i)), _e9258);
                    let _e9698 = (_e9209 + ((_e9689.x + (_e9235.x * (_e9689.y + (_e9235.y * _e9689.z)))) * 4i));
                    let _e9705 = ((((((vec3<f32>(_e9689) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9198) * _e9172) * 2f) - _e9172) - _e9171);
                    let _e9711 = (dot((_e9705 * inverseSqrt(max(dot(_e9705, _e9705), 0.0000000001f))), _e9213) + 1f);
                    let _e9712 = (_e9241.x * _e9241.y);
                    let _e9718 = (_e9698 + 3i);
                    let _e9722 = global_6.member[_e9718][1u];
                    let _e9727 = (((_e9712 * _e9271.z) * ((0.25f * (_e9711 * _e9711)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9722).y > 0.5f)));
                    let _e9730 = global_6.member[_e9698];
                    let _e9734 = global_6.member[(_e9698 + 1i)];
                    let _e9738 = global_6.member[(_e9698 + 2i)];
                    let _e9741 = global_6.member[_e9718];
                    let _e9743 = unpack2x16float(_e9730.x);
                    let _e9745 = unpack2x16float(_e9730.y);
                    let _e9747 = unpack2x16float(_e9730.z);
                    let _e9749 = unpack2x16float(_e9730.w);
                    let _e9751 = unpack2x16float(_e9734.x);
                    let _e9753 = unpack2x16float(_e9734.y);
                    let _e9755 = unpack2x16float(_e9734.z);
                    let _e9757 = unpack2x16float(_e9734.w);
                    let _e9759 = unpack2x16float(_e9738.x);
                    let _e9761 = unpack2x16float(_e9738.y);
                    let _e9763 = unpack2x16float(_e9738.z);
                    let _e9765 = unpack2x16float(_e9738.w);
                    let _e9767 = unpack2x16float(_e9741.x);
                    let _e9823 = ((((((((((vec3<f32>(_e9743.x, _e9743.y, _e9745.x) * 0.282095f) + (vec3<f32>(_e9745.y, _e9747.x, _e9747.y) * _e9242)) + (vec3<f32>(_e9749.x, _e9749.y, _e9751.x) * _e9243)) + (vec3<f32>(_e9751.y, _e9753.x, _e9753.y) * _e9244)) + (vec3<f32>(_e9755.x, _e9755.y, _e9757.x) * _e9246)) + (vec3<f32>(_e9757.y, _e9759.x, _e9759.y) * _e9248)) + (vec3<f32>(_e9761.x, _e9761.y, _e9763.x) * _e9252)) + (vec3<f32>(_e9763.y, _e9765.x, _e9765.y) * _e9253)) + (vec3<f32>(_e9767.x, _e9767.y, unpack2x16float(_e9741.y).x) * _e9257)) * _e9727);
                    let _e9830 = min((_e9239 + vec3<i32>(0i, 0i, 1i)), _e9258);
                    let _e9839 = (_e9209 + ((_e9830.x + (_e9235.x * (_e9830.y + (_e9235.y * _e9830.z)))) * 4i));
                    let _e9846 = ((((((vec3<f32>(_e9830) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9198) * _e9172) * 2f) - _e9172) - _e9171);
                    let _e9852 = (dot((_e9846 * inverseSqrt(max(dot(_e9846, _e9846), 0.0000000001f))), _e9213) + 1f);
                    let _e9859 = (_e9839 + 3i);
                    let _e9863 = global_6.member[_e9859][1u];
                    let _e9868 = (((_e9287 * _e9241.z) * ((0.25f * (_e9852 * _e9852)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9863).y > 0.5f)));
                    let _e9871 = global_6.member[_e9839];
                    let _e9875 = global_6.member[(_e9839 + 1i)];
                    let _e9879 = global_6.member[(_e9839 + 2i)];
                    let _e9882 = global_6.member[_e9859];
                    let _e9884 = unpack2x16float(_e9871.x);
                    let _e9886 = unpack2x16float(_e9871.y);
                    let _e9888 = unpack2x16float(_e9871.z);
                    let _e9890 = unpack2x16float(_e9871.w);
                    let _e9892 = unpack2x16float(_e9875.x);
                    let _e9894 = unpack2x16float(_e9875.y);
                    let _e9896 = unpack2x16float(_e9875.z);
                    let _e9898 = unpack2x16float(_e9875.w);
                    let _e9900 = unpack2x16float(_e9879.x);
                    let _e9902 = unpack2x16float(_e9879.y);
                    let _e9904 = unpack2x16float(_e9879.z);
                    let _e9906 = unpack2x16float(_e9879.w);
                    let _e9908 = unpack2x16float(_e9882.x);
                    let _e9964 = ((((((((((vec3<f32>(_e9884.x, _e9884.y, _e9886.x) * 0.282095f) + (vec3<f32>(_e9886.y, _e9888.x, _e9888.y) * _e9242)) + (vec3<f32>(_e9890.x, _e9890.y, _e9892.x) * _e9243)) + (vec3<f32>(_e9892.y, _e9894.x, _e9894.y) * _e9244)) + (vec3<f32>(_e9896.x, _e9896.y, _e9898.x) * _e9246)) + (vec3<f32>(_e9898.y, _e9900.x, _e9900.y) * _e9248)) + (vec3<f32>(_e9902.x, _e9902.y, _e9904.x) * _e9252)) + (vec3<f32>(_e9904.y, _e9906.x, _e9906.y) * _e9253)) + (vec3<f32>(_e9908.x, _e9908.y, unpack2x16float(_e9882.y).x) * _e9257)) * _e9868);
                    let _e9971 = min((_e9239 + vec3<i32>(1i, 0i, 1i)), _e9258);
                    let _e9980 = (_e9209 + ((_e9971.x + (_e9235.x * (_e9971.y + (_e9235.y * _e9971.z)))) * 4i));
                    let _e9987 = ((((((vec3<f32>(_e9971) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9198) * _e9172) * 2f) - _e9172) - _e9171);
                    let _e9993 = (dot((_e9987 * inverseSqrt(max(dot(_e9987, _e9987), 0.0000000001f))), _e9213) + 1f);
                    let _e9999 = (_e9980 + 3i);
                    let _e10003 = global_6.member[_e9999][1u];
                    let _e10008 = (((_e9429 * _e9241.z) * ((0.25f * (_e9993 * _e9993)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10003).y > 0.5f)));
                    let _e10011 = global_6.member[_e9980];
                    let _e10015 = global_6.member[(_e9980 + 1i)];
                    let _e10019 = global_6.member[(_e9980 + 2i)];
                    let _e10022 = global_6.member[_e9999];
                    let _e10024 = unpack2x16float(_e10011.x);
                    let _e10026 = unpack2x16float(_e10011.y);
                    let _e10028 = unpack2x16float(_e10011.z);
                    let _e10030 = unpack2x16float(_e10011.w);
                    let _e10032 = unpack2x16float(_e10015.x);
                    let _e10034 = unpack2x16float(_e10015.y);
                    let _e10036 = unpack2x16float(_e10015.z);
                    let _e10038 = unpack2x16float(_e10015.w);
                    let _e10040 = unpack2x16float(_e10019.x);
                    let _e10042 = unpack2x16float(_e10019.y);
                    let _e10044 = unpack2x16float(_e10019.z);
                    let _e10046 = unpack2x16float(_e10019.w);
                    let _e10048 = unpack2x16float(_e10022.x);
                    let _e10104 = ((((((((((vec3<f32>(_e10024.x, _e10024.y, _e10026.x) * 0.282095f) + (vec3<f32>(_e10026.y, _e10028.x, _e10028.y) * _e9242)) + (vec3<f32>(_e10030.x, _e10030.y, _e10032.x) * _e9243)) + (vec3<f32>(_e10032.y, _e10034.x, _e10034.y) * _e9244)) + (vec3<f32>(_e10036.x, _e10036.y, _e10038.x) * _e9246)) + (vec3<f32>(_e10038.y, _e10040.x, _e10040.y) * _e9248)) + (vec3<f32>(_e10042.x, _e10042.y, _e10044.x) * _e9252)) + (vec3<f32>(_e10044.y, _e10046.x, _e10046.y) * _e9253)) + (vec3<f32>(_e10048.x, _e10048.y, unpack2x16float(_e10022.y).x) * _e9257)) * _e10008);
                    let _e10111 = min((_e9239 + vec3<i32>(0i, 1i, 1i)), _e9258);
                    let _e10120 = (_e9209 + ((_e10111.x + (_e9235.x * (_e10111.y + (_e9235.y * _e10111.z)))) * 4i));
                    let _e10127 = ((((((vec3<f32>(_e10111) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9198) * _e9172) * 2f) - _e9172) - _e9171);
                    let _e10133 = (dot((_e10127 * inverseSqrt(max(dot(_e10127, _e10127), 0.0000000001f))), _e9213) + 1f);
                    let _e10139 = (_e10120 + 3i);
                    let _e10143 = global_6.member[_e10139][1u];
                    let _e10148 = (((_e9571 * _e9241.z) * ((0.25f * (_e10133 * _e10133)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10143).y > 0.5f)));
                    let _e10151 = global_6.member[_e10120];
                    let _e10155 = global_6.member[(_e10120 + 1i)];
                    let _e10159 = global_6.member[(_e10120 + 2i)];
                    let _e10162 = global_6.member[_e10139];
                    let _e10164 = unpack2x16float(_e10151.x);
                    let _e10166 = unpack2x16float(_e10151.y);
                    let _e10168 = unpack2x16float(_e10151.z);
                    let _e10170 = unpack2x16float(_e10151.w);
                    let _e10172 = unpack2x16float(_e10155.x);
                    let _e10174 = unpack2x16float(_e10155.y);
                    let _e10176 = unpack2x16float(_e10155.z);
                    let _e10178 = unpack2x16float(_e10155.w);
                    let _e10180 = unpack2x16float(_e10159.x);
                    let _e10182 = unpack2x16float(_e10159.y);
                    let _e10184 = unpack2x16float(_e10159.z);
                    let _e10186 = unpack2x16float(_e10159.w);
                    let _e10188 = unpack2x16float(_e10162.x);
                    let _e10244 = ((((((((((vec3<f32>(_e10164.x, _e10164.y, _e10166.x) * 0.282095f) + (vec3<f32>(_e10166.y, _e10168.x, _e10168.y) * _e9242)) + (vec3<f32>(_e10170.x, _e10170.y, _e10172.x) * _e9243)) + (vec3<f32>(_e10172.y, _e10174.x, _e10174.y) * _e9244)) + (vec3<f32>(_e10176.x, _e10176.y, _e10178.x) * _e9246)) + (vec3<f32>(_e10178.y, _e10180.x, _e10180.y) * _e9248)) + (vec3<f32>(_e10182.x, _e10182.y, _e10184.x) * _e9252)) + (vec3<f32>(_e10184.y, _e10186.x, _e10186.y) * _e9253)) + (vec3<f32>(_e10188.x, _e10188.y, unpack2x16float(_e10162.y).x) * _e9257)) * _e10148);
                    let _e10251 = min((_e9239 + vec3<i32>(1i, 1i, 1i)), _e9258);
                    let _e10260 = (_e9209 + ((_e10251.x + (_e9235.x * (_e10251.y + (_e9235.y * _e10251.z)))) * 4i));
                    let _e10267 = ((((((vec3<f32>(_e10251) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e9198) * _e9172) * 2f) - _e9172) - _e9171);
                    let _e10273 = (dot((_e10267 * inverseSqrt(max(dot(_e10267, _e10267), 0.0000000001f))), _e9213) + 1f);
                    let _e10279 = (_e10260 + 3i);
                    let _e10283 = global_6.member[_e10279][1u];
                    let _e10288 = (((_e9712 * _e9241.z) * ((0.25f * (_e10273 * _e10273)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e10283).y > 0.5f)));
                    let _e10291 = global_6.member[_e10260];
                    let _e10295 = global_6.member[(_e10260 + 1i)];
                    let _e10299 = global_6.member[(_e10260 + 2i)];
                    let _e10302 = global_6.member[_e10279];
                    let _e10304 = unpack2x16float(_e10291.x);
                    let _e10306 = unpack2x16float(_e10291.y);
                    let _e10308 = unpack2x16float(_e10291.z);
                    let _e10310 = unpack2x16float(_e10291.w);
                    let _e10312 = unpack2x16float(_e10295.x);
                    let _e10314 = unpack2x16float(_e10295.y);
                    let _e10316 = unpack2x16float(_e10295.z);
                    let _e10318 = unpack2x16float(_e10295.w);
                    let _e10320 = unpack2x16float(_e10299.x);
                    let _e10322 = unpack2x16float(_e10299.y);
                    let _e10324 = unpack2x16float(_e10299.z);
                    let _e10326 = unpack2x16float(_e10299.w);
                    let _e10328 = unpack2x16float(_e10302.x);
                    let _e10384 = ((((((((((vec3<f32>(_e10304.x, _e10304.y, _e10306.x) * 0.282095f) + (vec3<f32>(_e10306.y, _e10308.x, _e10308.y) * _e9242)) + (vec3<f32>(_e10310.x, _e10310.y, _e10312.x) * _e9243)) + (vec3<f32>(_e10312.y, _e10314.x, _e10314.y) * _e9244)) + (vec3<f32>(_e10316.x, _e10316.y, _e10318.x) * _e9246)) + (vec3<f32>(_e10318.y, _e10320.x, _e10320.y) * _e9248)) + (vec3<f32>(_e10322.x, _e10322.y, _e10324.x) * _e9252)) + (vec3<f32>(_e10324.y, _e10326.x, _e10326.y) * _e9253)) + (vec3<f32>(_e10328.x, _e10328.y, unpack2x16float(_e10302.y).x) * _e9257)) * _e10288);
                    let _e10389 = (((((((vec4<f32>(_e9399.x, _e9399.y, _e9399.z, _e9303) + vec4<f32>(_e9540.x, _e9540.y, _e9540.z, _e9444)) + vec4<f32>(_e9682.x, _e9682.y, _e9682.z, _e9586)) + vec4<f32>(_e9823.x, _e9823.y, _e9823.z, _e9727)) + vec4<f32>(_e9964.x, _e9964.y, _e9964.z, _e9868)) + vec4<f32>(_e10104.x, _e10104.y, _e10104.z, _e10008)) + vec4<f32>(_e10244.x, _e10244.y, _e10244.z, _e10148)) + vec4<f32>(_e10384.x, _e10384.y, _e10384.z, _e10288));
                    phi_31918_ = _e9134;
                    if (_e10389.w > 0.00001f) {
                        phi_31918_ = mix(_e9134, ((max(_e10389.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e10389.w)) * _e9203.z), vec3(_e9191));
                    }
                    let _e10401 = phi_31918_;
                    phi_31917_ = _e10401;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10403 = phi_31917_;
                    phi_31609_ = _e10403;
                    phi_31608_ = (_e9136 + 1i);
                }
            }
            let _e10913 = local_126;
            phi_31610_ = _e10913;
        }
        let _e10406 = phi_31610_;
        phi_31645_ = (_e10406 * _e2933);
    }
    let _e10409 = phi_31645_;
    let _e10412 = global.member_33[3u];
    phi_31646_ = _e10409;
    if (_e10412 > 0.5f) {
        phi_31646_ = (_e10409 / (vec3<f32>(1f, 1f, 1f) + _e10409));
    }
    let _e10417 = phi_31646_;
    global_36 = vec4<f32>(_e10417.x, _e10417.y, _e10417.z, (((_e539 * _e542) * _e529.w) * _e550));
    let _e10422 = global_38;
    let _e10423 = global_39;
    switch bitcast<i32>(0u) {
        default: {
            if (_e10423.w <= 0f) {
                phi_31647_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_31647_ = (((_e10423.xy / vec2(_e10423.w)) - (_e10422.xy / vec2(_e10422.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e10437 = phi_31647_;
    global_37 = _e10437;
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
