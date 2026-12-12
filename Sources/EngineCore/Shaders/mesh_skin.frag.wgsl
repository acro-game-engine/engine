// Generated from mesh_skin.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 53195c2312bdd414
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
    var phi_24374_: vec2<f32>;
    var phi_24375_: vec2<f32>;
    var phi_24376_: vec2<f32>;
    var phi_24377_: vec2<f32>;
    var phi_24378_: vec2<f32>;
    var phi_24379_: vec2<f32>;
    var phi_24380_: vec2<f32>;
    var phi_24381_: vec2<f32>;
    var phi_24382_: vec2<f32>;
    var phi_24383_: vec4<f32>;
    var phi_24384_: vec4<f32>;
    var phi_24385_: vec4<f32>;
    var phi_24556_: vec4<f32>;
    var phi_24534_: vec2<f32>;
    var phi_24507_: vec4<f32>;
    var phi_24487_: vec2<f32>;
    var phi_24462_: vec4<f32>;
    var phi_24443_: vec2<f32>;
    var phi_24424_: vec3<f32>;
    var phi_24404_: vec3<f32>;
    var phi_24386_: vec4<f32>;
    var phi_24389_: vec3<f32>;
    var phi_24387_: f32;
    var local_47: vec3<f32>;
    var phi_25424_: vec2<f32>;
    var phi_25350_: f32;
    var phi_24761_: vec3<f32>;
    var phi_24392_: vec3<f32>;
    var phi_24419_: vec3<f32>;
    var phi_25233_: vec4<f32>;
    var phi_24401_: vec3<f32>;
    var phi_24393_: vec3<f32>;
    var phi_24474_: vec2<f32>;
    var phi_24475_: vec3<f32>;
    var phi_24525_: vec3<f32>;
    var phi_24518_: vec2<f32>;
    var phi_24519_: vec3<f32>;
    var phi_24574_: vec3<f32>;
    var phi_24567_: vec2<f32>;
    var phi_24568_: vec3<f32>;
    var phi_24575_: vec3<f32>;
    var phi_24395_: vec2<f32>;
    var phi_24396_: vec3<f32>;
    var phi_24581_: vec3<f32>;
    var phi_24580_: vec3<f32>;
    var phi_24579_: vec3<f32>;
    var phi_24576_: f32;
    var phi_6280_: bool;
    var phi_24691_: vec3<f32>;
    var phi_24582_: i32;
    var phi_8567_: bool;
    var local_48: i32;
    var local_49: i32;
    var phi_24584_: f32;
    var local_50: i32;
    var local_51: i32;
    var phi_8757_: bool;
    var phi_8764_: bool;
    var phi_8771_: bool;
    var local_52: i32;
    var local_53: i32;
    var local_54: i32;
    var local_55: f32;
    var phi_24601_: vec2<f32>;
    var phi_24599_: f32;
    var phi_24598_: f32;
    var phi_24597_: i32;
    var local_56: f32;
    var local_57: f32;
    var phi_24589_: f32;
    var phi_24586_: i32;
    var phi_24595_: f32;
    var phi_24592_: i32;
    var local_58: f32;
    var phi_24596_: f32;
    var phi_24600_: f32;
    var phi_24602_: f32;
    var local_59: i32;
    var local_60: i32;
    var local_61: i32;
    var local_62: bool;
    var phi_24613_: f32;
    var phi_9243_: bool;
    var phi_9250_: bool;
    var phi_9257_: bool;
    var local_63: f32;
    var phi_24631_: vec2<f32>;
    var phi_24629_: f32;
    var phi_24628_: f32;
    var phi_24627_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_24619_: f32;
    var phi_24616_: i32;
    var phi_24625_: f32;
    var phi_24622_: i32;
    var local_66: f32;
    var phi_24626_: f32;
    var phi_24630_: f32;
    var phi_24632_: f32;
    var phi_24658_: f32;
    var phi_24655_: vec3<f32>;
    var phi_24657_: f32;
    var phi_24654_: vec3<f32>;
    var phi_24660_: vec3<f32>;
    var phi_24659_: f32;
    var local_67: f32;
    var local_68: f32;
    var phi_24720_: f32;
    var phi_24719_: f32;
    var phi_24718_: f32;
    var phi_24717_: i32;
    var phi_24727_: f32;
    var phi_24735_: f32;
    var phi_24731_: f32;
    var phi_24726_: f32;
    var phi_24722_: i32;
    var phi_26988_: f32;
    var phi_9746_: bool;
    var phi_9754_: bool;
    var local_69: f32;
    var phi_26992_: f32;
    var phi_27000_: f32;
    var phi_26999_: f32;
    var phi_26997_: f32;
    var phi_26989_: f32;
    var local_70: f32;
    var local_71: f32;
    var local_72: f32;
    var local_73: f32;
    var phi_24721_: f32;
    var phi_24740_: f32;
    var phi_25534_: f32;
    var phi_25533_: f32;
    var phi_25490_: vec3<f32>;
    var phi_25073_: vec4<f32>;
    var phi_25177_: vec4<f32>;
    var phi_25178_: vec4<f32>;
    var phi_25179_: vec4<f32>;
    var phi_25180_: f32;
    var phi_25205_: vec4<f32>;
    var phi_25217_: vec4<f32>;
    var phi_25218_: vec4<f32>;
    var phi_25219_: vec4<f32>;
    var phi_25287_: f32;
    var phi_25548_: f32;
    var phi_26248_: vec3<f32>;
    var phi_26247_: i32;
    var local_74: vec3<f32>;
    var phi_26249_: vec3<f32>;
    var phi_26264_: f32;
    var phi_26261_: vec3<f32>;
    var phi_26258_: f32;
    var phi_26257_: f32;
    var phi_26256_: i32;
    var phi_27132_: f32;
    var phi_27129_: vec3<f32>;
    var phi_27130_: f32;
    var phi_27127_: vec3<f32>;
    var phi_27118_: f32;
    var phi_27113_: f32;
    var local_75: f32;
    var local_76: f32;
    var local_77: f32;
    var local_78: f32;
    var local_79: f32;
    var local_80: f32;
    var local_81: vec3<f32>;
    var local_82: f32;
    var local_83: f32;
    var phi_26349_: f32;
    var phi_26330_: vec3<f32>;
    var phi_26321_: f32;
    var phi_26298_: bool;
    var phi_26369_: vec3<f32>;
    var phi_26370_: vec3<f32>;
    var phi_26398_: vec3<f32>;
    var phi_26399_: vec3<f32>;
    var phi_26395_: u32;
    var phi_10868_: bool;
    var phi_10875_: bool;
    var phi_10882_: bool;
    var phi_10889_: bool;
    var phi_26863_: vec2<f32>;
    var phi_26861_: f32;
    var phi_26860_: f32;
    var phi_26859_: i32;
    var local_84: f32;
    var local_85: f32;
    var phi_26851_: f32;
    var phi_26848_: i32;
    var phi_26857_: f32;
    var phi_26854_: i32;
    var local_86: f32;
    var phi_26858_: f32;
    var phi_26862_: f32;
    var phi_10961_: bool;
    var phi_26831_: i32;
    var phi_26830_: i32;
    var phi_26828_: f32;
    var phi_26847_: vec2<f32>;
    var phi_26845_: f32;
    var phi_26844_: f32;
    var phi_26843_: i32;
    var local_87: f32;
    var local_88: f32;
    var phi_26835_: f32;
    var phi_26832_: i32;
    var phi_26841_: f32;
    var phi_26838_: i32;
    var local_89: f32;
    var phi_26842_: f32;
    var phi_26846_: f32;
    var phi_26864_: f32;
    var phi_26943_: vec3<f32>;
    var phi_26397_: vec3<f32>;
    var phi_25317_: vec4<f32>;
    var phi_25331_: vec4<f32>;
    var phi_25332_: vec4<f32>;
    var phi_25333_: vec4<f32>;
    var phi_25550_: f32;
    var phi_25549_: f32;
    var phi_26149_: vec2<f32>;
    var phi_26150_: vec3<f32>;
    var phi_26151_: vec3<f32>;
    var phi_26152_: vec3<f32>;
    var phi_26156_: vec3<f32>;
    var phi_26155_: vec3<f32>;
    var phi_26154_: vec3<f32>;
    var local_90: vec3<f32>;
    var phi_12073_: bool;
    var local_91: vec3<f32>;
    var local_92: vec3<f32>;
    var local_93: vec3<f32>;
    var phi_26160_: vec2<f32>;
    var phi_26167_: f32;
    var phi_26165_: f32;
    var phi_26161_: vec3<f32>;
    var phi_26170_: vec3<f32>;
    var phi_26169_: i32;
    var local_94: vec3<f32>;
    var phi_26171_: i32;
    var phi_26172_: i32;
    var phi_26178_: i32;
    var phi_26179_: i32;
    var phi_26192_: vec3<f32>;
    var phi_26185_: vec3<f32>;
    var phi_26219_: vec3<f32>;
    var phi_26205_: vec3<f32>;
    var phi_26201_: u32;
    var phi_26218_: vec3<f32>;
    var phi_26204_: vec3<f32>;
    var phi_26202_: vec2<f32>;
    var phi_25551_: vec3<f32>;
    var phi_15960_: bool;
    var phi_25552_: f32;
    var phi_25553_: f32;
    var phi_25554_: i32;
    var phi_25560_: vec3<f32>;
    var phi_25562_: vec3<f32>;
    var phi_25564_: vec3<f32>;
    var phi_25566_: vec3<f32>;
    var phi_25565_: i32;
    var local_95: vec3<f32>;
    var phi_25567_: vec3<f32>;
    var phi_25573_: f32;
    var phi_25574_: vec3<f32>;
    var phi_16089_: bool;
    var phi_16095_: bool;
    var phi_25579_: i32;
    var phi_17780_: bool;
    var local_96: i32;
    var local_97: i32;
    var local_98: i32;
    var phi_17969_: bool;
    var phi_17976_: bool;
    var phi_17983_: bool;
    var local_99: i32;
    var local_100: i32;
    var phi_25581_: f32;
    var local_101: f32;
    var phi_25597_: vec2<f32>;
    var phi_25595_: f32;
    var phi_25594_: f32;
    var phi_25593_: i32;
    var local_102: f32;
    var local_103: f32;
    var phi_25585_: f32;
    var phi_25582_: i32;
    var phi_25591_: f32;
    var phi_25588_: i32;
    var local_104: f32;
    var phi_25592_: f32;
    var phi_25596_: f32;
    var phi_25598_: f32;
    var phi_25601_: vec3<f32>;
    var phi_25600_: vec3<f32>;
    var phi_25599_: i32;
    var local_105: mat4x4<f32>;
    var phi_18498_: bool;
    var phi_18505_: bool;
    var phi_18512_: bool;
    var local_106: i32;
    var local_107: i32;
    var local_108: mat4x4<f32>;
    var local_109: mat4x4<f32>;
    var local_110: mat4x4<f32>;
    var phi_25614_: f32;
    var local_111: f32;
    var phi_25630_: vec2<f32>;
    var phi_25628_: f32;
    var phi_25627_: f32;
    var phi_25626_: i32;
    var local_112: f32;
    var local_113: f32;
    var phi_25618_: f32;
    var phi_25615_: i32;
    var phi_25624_: f32;
    var phi_25621_: i32;
    var local_114: f32;
    var phi_25625_: f32;
    var phi_25629_: f32;
    var phi_25631_: f32;
    var phi_25654_: vec3<f32>;
    var phi_25655_: vec3<f32>;
    var phi_25757_: vec3<f32>;
    var phi_25799_: vec3<f32>;
    var phi_25758_: vec3<f32>;
    var phi_25687_: u32;
    var phi_19257_: bool;
    var phi_19264_: bool;
    var phi_19271_: bool;
    var phi_19278_: bool;
    var phi_25835_: vec2<f32>;
    var phi_25833_: f32;
    var phi_25832_: f32;
    var phi_25831_: i32;
    var local_115: f32;
    var local_116: f32;
    var phi_25823_: f32;
    var phi_25820_: i32;
    var phi_25829_: f32;
    var phi_25826_: i32;
    var local_117: f32;
    var phi_25830_: f32;
    var phi_25834_: f32;
    var phi_19350_: bool;
    var phi_25803_: i32;
    var phi_25802_: i32;
    var phi_25800_: f32;
    var phi_25819_: vec2<f32>;
    var phi_25817_: f32;
    var phi_25816_: f32;
    var phi_25815_: i32;
    var local_118: f32;
    var local_119: f32;
    var phi_25807_: f32;
    var phi_25804_: i32;
    var phi_25813_: f32;
    var phi_25810_: i32;
    var local_120: f32;
    var phi_25814_: f32;
    var phi_25818_: f32;
    var phi_25836_: f32;
    var phi_25837_: f32;
    var phi_25839_: vec3<f32>;
    var phi_25838_: i32;
    var local_121: vec3<f32>;
    var phi_25840_: vec3<f32>;
    var phi_25887_: f32;
    var phi_25888_: vec3<f32>;
    var phi_16207_: bool;
    var phi_20724_: bool;
    var phi_20731_: bool;
    var phi_20738_: bool;
    var phi_20745_: bool;
    var phi_25949_: vec2<f32>;
    var phi_25947_: f32;
    var phi_25946_: f32;
    var phi_25945_: i32;
    var local_122: f32;
    var local_123: f32;
    var phi_25937_: f32;
    var phi_25934_: i32;
    var phi_25943_: f32;
    var phi_25940_: i32;
    var local_124: f32;
    var phi_25944_: f32;
    var phi_25948_: f32;
    var phi_20817_: bool;
    var phi_25917_: i32;
    var phi_25916_: i32;
    var phi_25914_: f32;
    var phi_25933_: vec2<f32>;
    var phi_25931_: f32;
    var phi_25930_: f32;
    var phi_25929_: i32;
    var local_125: f32;
    var local_126: f32;
    var phi_25921_: f32;
    var phi_25918_: i32;
    var phi_25927_: f32;
    var phi_25924_: i32;
    var local_127: f32;
    var phi_25928_: f32;
    var phi_25932_: f32;
    var phi_25950_: f32;
    var phi_25953_: vec3<f32>;
    var phi_25952_: vec3<f32>;
    var phi_25951_: i32;
    var local_128: bool;
    var phi_21787_: bool;
    var phi_21794_: bool;
    var phi_21801_: bool;
    var phi_21808_: bool;
    var phi_25989_: vec2<f32>;
    var phi_25987_: f32;
    var phi_25986_: f32;
    var phi_25985_: i32;
    var local_129: f32;
    var local_130: f32;
    var phi_25977_: f32;
    var phi_25974_: i32;
    var phi_25983_: f32;
    var phi_25980_: i32;
    var local_131: f32;
    var phi_25984_: f32;
    var phi_25988_: f32;
    var local_132: u32;
    var phi_21880_: bool;
    var phi_25957_: i32;
    var phi_25956_: i32;
    var phi_25954_: f32;
    var phi_25973_: vec2<f32>;
    var phi_25971_: f32;
    var phi_25970_: f32;
    var phi_25969_: i32;
    var local_133: f32;
    var local_134: f32;
    var phi_25961_: f32;
    var phi_25958_: i32;
    var phi_25967_: f32;
    var phi_25964_: i32;
    var local_135: f32;
    var phi_25968_: f32;
    var phi_25972_: f32;
    var phi_25990_: f32;
    var phi_26031_: vec3<f32>;
    var phi_26032_: vec3<f32>;
    var phi_27061_: vec3<f32>;
    var phi_25768_: vec3<f32>;
    var phi_25756_: vec3<f32>;
    var phi_25723_: vec3<f32>;
    var phi_25722_: i32;
    var local_136: vec3<f32>;
    var phi_25724_: i32;
    var phi_25725_: i32;
    var phi_25731_: i32;
    var phi_25732_: i32;
    var phi_25745_: vec3<f32>;
    var phi_25738_: vec3<f32>;
    var phi_25746_: vec2<f32>;
    var phi_26576_: vec3<f32>;
    var phi_26400_: vec3<f32>;
    var phi_26558_: vec3<f32>;
    var phi_26396_: vec3<f32>;
    var phi_26551_: f32;
    var phi_26554_: f32;
    var phi_26582_: vec3<f32>;
    var phi_6800_: bool;
    var phi_26583_: f32;
    var phi_26827_: vec2<f32>;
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

    let _e418 = global_10.member_2;
    let _e420 = global_26;
    let _e424 = global_10.member_2[2u];
    let _e427 = global_10.member_3;
    let _e432 = global_10.member_3[2u];
    let _e434 = vec2<f32>((dot(_e418.xy, _e420) + _e424), (dot(_e427.xy, _e420) + _e432));
    let _e437 = global_10.member_7[0u];
    let _e438 = (_e437 > 0f);
    if _e438 {
        let _e441 = global_10.member_7[1u];
        let _e442 = global_14;
        let _e443 = global_15;
        let _e444 = global_16;
        let _e447 = global_11;
        let _e450 = normalize((transpose(mat3x3<f32>(_e442, _e443, _e444)) * normalize(_e447)));
        let _e453 = max((abs(_e450) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e454 = (_e453 * _e453);
        let _e462 = (_e454 / vec3(max(((_e454.x + _e454.y) + _e454.z), 0.00000001f)));
        let _e463 = global_13;
        let _e464 = (_e463 * _e437);
        let _e465 = dpdx(_e463);
        let _e466 = (_e465 * _e437);
        let _e467 = dpdy(_e463);
        let _e468 = (_e467 * _e437);
        let _e470 = global_10.member_7;
        let _e471 = _e470.zw;
        let _e474 = ((_e441 > 0.5f) && (_e441 < 1.5f));
        if _e474 {
            phi_24374_ = _e464.yz;
        } else {
            phi_24374_ = vec2<f32>(_e464.z, -(_e464.y));
        }
        let _e481 = phi_24374_;
        let _e482 = (_e481 + _e471);
        let _e483 = (_e441 > 1.5f);
        if _e483 {
            phi_24375_ = _e464.zx;
        } else {
            phi_24375_ = _e464.xz;
        }
        let _e487 = phi_24375_;
        let _e488 = (_e487 + _e471);
        if _e474 {
            phi_24376_ = _e464.yx;
        } else {
            phi_24376_ = vec2<f32>(_e464.x, -(_e464.y));
        }
        let _e495 = phi_24376_;
        let _e496 = (_e495 + _e471);
        if _e474 {
            phi_24377_ = _e466.yz;
        } else {
            phi_24377_ = vec2<f32>(_e466.z, -(_e466.y));
        }
        let _e503 = phi_24377_;
        if _e474 {
            phi_24378_ = _e468.yz;
        } else {
            phi_24378_ = vec2<f32>(_e468.z, -(_e468.y));
        }
        let _e510 = phi_24378_;
        let _e515 = vec4<f32>(_e503.x, _e503.y, _e510.x, _e510.y);
        if _e483 {
            phi_24379_ = _e466.zx;
        } else {
            phi_24379_ = _e466.xz;
        }
        let _e519 = phi_24379_;
        if _e483 {
            phi_24380_ = _e468.zx;
        } else {
            phi_24380_ = _e468.xz;
        }
        let _e523 = phi_24380_;
        let _e528 = vec4<f32>(_e519.x, _e519.y, _e523.x, _e523.y);
        if _e474 {
            phi_24381_ = _e466.yx;
        } else {
            phi_24381_ = vec2<f32>(_e466.x, -(_e466.y));
        }
        let _e535 = phi_24381_;
        if _e474 {
            phi_24382_ = _e468.yx;
        } else {
            phi_24382_ = vec2<f32>(_e468.x, -(_e468.y));
        }
        let _e542 = phi_24382_;
        let _e547 = vec4<f32>(_e535.x, _e535.y, _e542.x, _e542.y);
        phi_24383_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e462.x > 0f) {
            let _e552 = textureSampleGrad(global_27, global_7, _e482, _e515.xy, _e515.zw);
            phi_24383_ = (_e552 * _e462.x);
        }
        let _e555 = phi_24383_;
        phi_24384_ = _e555;
        if (_e462.y > 0f) {
            let _e560 = textureSampleGrad(global_27, global_7, _e488, _e528.xy, _e528.zw);
            phi_24384_ = (_e555 + (_e560 * _e462.y));
        }
        let _e564 = phi_24384_;
        phi_24385_ = _e564;
        if (_e462.z > 0f) {
            let _e569 = textureSampleGrad(global_27, global_7, _e496, _e547.xy, _e547.zw);
            phi_24385_ = (_e564 + (_e569 * _e462.z));
        }
        let _e573 = phi_24385_;
        phi_24556_ = _e547;
        phi_24534_ = _e496;
        phi_24507_ = _e528;
        phi_24487_ = _e488;
        phi_24462_ = _e515;
        phi_24443_ = _e482;
        phi_24424_ = _e462;
        phi_24404_ = _e450;
        phi_24386_ = _e573;
    } else {
        let _e574 = textureSample(global_27, global_7, _e434);
        phi_24556_ = vec4<f32>();
        phi_24534_ = vec2<f32>();
        phi_24507_ = vec4<f32>();
        phi_24487_ = vec2<f32>();
        phi_24462_ = vec4<f32>();
        phi_24443_ = vec2<f32>();
        phi_24424_ = vec3<f32>();
        phi_24404_ = vec3<f32>();
        phi_24386_ = _e574;
    }
    let _e576 = phi_24556_;
    let _e578 = phi_24534_;
    let _e580 = phi_24507_;
    let _e582 = phi_24487_;
    let _e584 = phi_24462_;
    let _e586 = phi_24443_;
    let _e588 = phi_24424_;
    let _e590 = phi_24404_;
    let _e592 = phi_24386_;
    let _e593 = global_28;
    let _e594 = _e593.xyz;
    let _e596 = global_10.member;
    let _e599 = _e592.xyz;
    let _e600 = ((_e594 * _e596.xyz) * _e599);
    let _e602 = global_28[3u];
    let _e605 = global_10.member[3u];
    let _e611 = global_10.member_1[0u];
    phi_24389_ = _e600;
    if (_e611 > 0.5f) {
        let _e613 = global_19;
        let _e616 = floor((_e613.xz * vec2<f32>(0.5f, 0.5f)));
        let _e620 = abs((_e616.x + _e616.y));
        phi_24389_ = (_e600 * select(0.75f, 1f, ((_e620 - (floor((_e620 / 2f)) * 2f)) < 0.5f)));
    }
    let _e629 = phi_24389_;
    let _e632 = global_10.member_3[3u];
    phi_25424_ = vec2<f32>(0f, 0f);
    phi_25350_ = 0f;
    phi_24761_ = _e629;
    if (_e632 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e637 = global_10.member_2[3u];
                let _e639 = vec4<f32>(_e637, _e632, 0f, 0f).xyy;
                let _e641 = floor((_e639 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e643 = (_e639 - (_e641 * 65536f));
                let _e645 = floor((_e643 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e647 = (_e643 - (_e645 * 256f));
                let _e659 = (_e641.y - 128f);
                let _e666 = (floor((_e659 * 0.03125f)) * 0.33333334f);
                let _e670 = global_11;
                let _e671 = normalize(_e670);
                let _e672 = global_12;
                let _e673 = _e672.xyz;
                let _e674 = dot(_e671, _e673);
                let _e680 = ((_e674 / max(length((_e673 - (_e671 * _e674))), 0.000001f)) * 25.5f);
                local_47 = ((vec3<f32>(_e647.x, _e645.x, _e641.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_137 = (vec2<f32>(_e647.y, _e645.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e680) < -2f) {
                    phi_24387_ = 0f;
                    break;
                }
                let _e683 = global_13;
                let _e684 = (_e683 * (4f * exp2(((_e659 - (floor((_e659 / 32f)) * 32f)) * 0.33333334f))));
                let _e685 = floor(_e684);
                let _e686 = (_e684 - _e685);
                let _e690 = ((_e686 * _e686) * (vec3<f32>(3f, 3f, 3f) - (_e686 * 2f)));
                let _e692 = bitcast<vec3<u32>>(vec3<i32>(_e685));
                let _e701 = ((((_e692.x * 1597334677u) ^ (_e692.y * 3812015801u)) ^ (_e692.z * 2798796415u)) * 1597334677u);
                let _e710 = bitcast<vec3<u32>>(vec3<i32>((_e685 + vec3<f32>(1f, 0f, 0f))));
                let _e719 = ((((_e710.x * 1597334677u) ^ (_e710.y * 3812015801u)) ^ (_e710.z * 2798796415u)) * 1597334677u);
                let _e730 = bitcast<vec3<u32>>(vec3<i32>((_e685 + vec3<f32>(0f, 1f, 0f))));
                let _e739 = ((((_e730.x * 1597334677u) ^ (_e730.y * 3812015801u)) ^ (_e730.z * 2798796415u)) * 1597334677u);
                let _e748 = bitcast<vec3<u32>>(vec3<i32>((_e685 + vec3<f32>(1f, 1f, 0f))));
                let _e757 = ((((_e748.x * 1597334677u) ^ (_e748.y * 3812015801u)) ^ (_e748.z * 2798796415u)) * 1597334677u);
                let _e769 = bitcast<vec3<u32>>(vec3<i32>((_e685 + vec3<f32>(0f, 0f, 1f))));
                let _e778 = ((((_e769.x * 1597334677u) ^ (_e769.y * 3812015801u)) ^ (_e769.z * 2798796415u)) * 1597334677u);
                let _e787 = bitcast<vec3<u32>>(vec3<i32>((_e685 + vec3<f32>(1f, 0f, 1f))));
                let _e796 = ((((_e787.x * 1597334677u) ^ (_e787.y * 3812015801u)) ^ (_e787.z * 2798796415u)) * 1597334677u);
                let _e806 = bitcast<vec3<u32>>(vec3<i32>((_e685 + vec3<f32>(0f, 1f, 1f))));
                let _e815 = ((((_e806.x * 1597334677u) ^ (_e806.y * 3812015801u)) ^ (_e806.z * 2798796415u)) * 1597334677u);
                let _e824 = bitcast<vec3<u32>>(vec3<i32>((_e685 + vec3<f32>(1f, 1f, 1f))));
                let _e833 = ((((_e824.x * 1597334677u) ^ (_e824.y * 3812015801u)) ^ (_e824.z * 2798796415u)) * 1597334677u);
                let _e846 = ((_e684 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e847 = floor(_e846);
                let _e848 = (_e846 - _e847);
                let _e852 = ((_e848 * _e848) * (vec3<f32>(3f, 3f, 3f) - (_e848 * 2f)));
                let _e854 = bitcast<vec3<u32>>(vec3<i32>(_e847));
                let _e863 = ((((_e854.x * 1597334677u) ^ (_e854.y * 3812015801u)) ^ (_e854.z * 2798796415u)) * 1597334677u);
                let _e872 = bitcast<vec3<u32>>(vec3<i32>((_e847 + vec3<f32>(1f, 0f, 0f))));
                let _e881 = ((((_e872.x * 1597334677u) ^ (_e872.y * 3812015801u)) ^ (_e872.z * 2798796415u)) * 1597334677u);
                let _e892 = bitcast<vec3<u32>>(vec3<i32>((_e847 + vec3<f32>(0f, 1f, 0f))));
                let _e901 = ((((_e892.x * 1597334677u) ^ (_e892.y * 3812015801u)) ^ (_e892.z * 2798796415u)) * 1597334677u);
                let _e910 = bitcast<vec3<u32>>(vec3<i32>((_e847 + vec3<f32>(1f, 1f, 0f))));
                let _e919 = ((((_e910.x * 1597334677u) ^ (_e910.y * 3812015801u)) ^ (_e910.z * 2798796415u)) * 1597334677u);
                let _e931 = bitcast<vec3<u32>>(vec3<i32>((_e847 + vec3<f32>(0f, 0f, 1f))));
                let _e940 = ((((_e931.x * 1597334677u) ^ (_e931.y * 3812015801u)) ^ (_e931.z * 2798796415u)) * 1597334677u);
                let _e949 = bitcast<vec3<u32>>(vec3<i32>((_e847 + vec3<f32>(1f, 0f, 1f))));
                let _e958 = ((((_e949.x * 1597334677u) ^ (_e949.y * 3812015801u)) ^ (_e949.z * 2798796415u)) * 1597334677u);
                let _e968 = bitcast<vec3<u32>>(vec3<i32>((_e847 + vec3<f32>(0f, 1f, 1f))));
                let _e977 = ((((_e968.x * 1597334677u) ^ (_e968.y * 3812015801u)) ^ (_e968.z * 2798796415u)) * 1597334677u);
                let _e986 = bitcast<vec3<u32>>(vec3<i32>((_e847 + vec3<f32>(1f, 1f, 1f))));
                let _e995 = ((((_e986.x * 1597334677u) ^ (_e986.y * 3812015801u)) ^ (_e986.z * 2798796415u)) * 1597334677u);
                let _e1008 = mix(0.45f, 0.05f, _e666);
                phi_24387_ = smoothstep(-(_e1008), _e1008, ((_e680 + -24.45f) + ((((mix(mix(mix((f32(((_e701 ^ (_e701 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e719 ^ (_e719 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e690.x), mix((f32(((_e739 ^ (_e739 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e757 ^ (_e757 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e690.x), _e690.y), mix(mix((f32(((_e778 ^ (_e778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e796 ^ (_e796 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e690.x), mix((f32(((_e815 ^ (_e815 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e833 ^ (_e833 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e690.x), _e690.y), _e690.z) * 0.65f) + (mix(mix(mix((f32(((_e863 ^ (_e863 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e881 ^ (_e881 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e852.x), mix((f32(((_e901 ^ (_e901 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e919 ^ (_e919 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e852.x), _e852.y), mix(mix((f32(((_e940 ^ (_e940 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e958 ^ (_e958 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e852.x), mix((f32(((_e977 ^ (_e977 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e995 ^ (_e995 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e852.x), _e852.y), _e852.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e666))));
                break;
            }
        }
        let _e1017 = phi_24387_;
        let _e1019 = local_47;
        let _e9127 = local_137;
        phi_25424_ = _e9127;
        phi_25350_ = _e1017;
        phi_24761_ = mix(_e629, ((_e594 * _e1019) * mix(vec3<f32>(1f, 1f, 1f), (_e599 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1017));
    }
    let _e1027 = phi_25424_;
    let _e1029 = phi_25350_;
    let _e1031 = phi_24761_;
    let _e1032 = global_11;
    let _e1033 = normalize(_e1032);
    let _e1036 = global_10.member_6[3u];
    let _e1037 = (_e1036 < -0.5f);
    phi_25233_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_24401_ = _e590;
    phi_24393_ = _e1033;
    if _e1037 {
        let _e1038 = textureSample(global_29, global_7, _e420);
        let _e1039 = global_12;
        let _e1040 = _e1039.xyz;
        let _e1043 = (_e1040 - (_e1033 * dot(_e1033, _e1040)));
        phi_24392_ = _e1033;
        if (dot(_e1043, _e1043) > 0.000000000001f) {
            let _e1046 = normalize(_e1043);
            let _e1049 = global_12[3u];
            phi_24392_ = normalize((((_e1046 * ((_e1038.x * 2f) - 1f)) + ((cross(_e1033, _e1046) * select(1f, -1f, (_e1049 < 0f))) * ((_e1038.y * 2f) - 1f))) + (_e1033 * ((_e1038.z * 2f) - 1f))));
        }
        let _e1069 = phi_24392_;
        phi_24419_ = _e590;
        if _e438 {
            let _e1070 = global_14;
            let _e1071 = global_15;
            let _e1072 = global_16;
            phi_24419_ = normalize((transpose(mat3x3<f32>(_e1070, _e1071, _e1072)) * _e1069));
        }
        let _e1078 = phi_24419_;
        phi_25233_ = _e1038;
        phi_24401_ = _e1078;
        phi_24393_ = _e1069;
    }
    let _e1080 = phi_25233_;
    let _e1082 = phi_24401_;
    let _e1084 = phi_24393_;
    let _e1087 = global_10.member_6[1u];
    let _e1088 = (_e1087 > 0.5f);
    if (_e1088 && _e438) {
        let _e1092 = global_10.member_7[1u];
        let _e1095 = ((_e1092 > 0.5f) && (_e1092 < 1.5f));
        let _e1097 = sign((_e1082 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24525_ = vec3<f32>(0f, 0f, 0f);
        if (_e588.x > 0f) {
            let _e1100 = vec3(_e1095);
            let _e1101 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1100);
            let _e1102 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1100);
            let _e1104 = vec3<f32>(_e1097.x, 0f, 0f);
            let _e1107 = textureSampleGrad(global_17, global_7, _e586, _e584.xy, _e584.zw);
            let _e1110 = global_10.member_6[2u];
            if (_e1110 > 0.5f) {
                if (_e1110 > 1.5f) {
                    phi_24474_ = _e1107.xw;
                } else {
                    phi_24474_ = _e1107.xy;
                }
                let _e1116 = phi_24474_;
                let _e1118 = ((_e1116 * 2f) - vec2<f32>(1f, 1f));
                phi_24475_ = vec3<f32>(_e1118.x, _e1118.y, sqrt(clamp((1f - dot(_e1118, _e1118)), 0f, 1f)));
            } else {
                phi_24475_ = ((_e1107.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1130 = phi_24475_;
            let _e1133 = global_10.member_4[2u];
            let _e1135 = (_e1130.xy * _e1133);
            let _e1140 = vec3<f32>(_e1135.x, _e1130.y, _e1130.z);
            let _e1150 = (vec3<f32>(dot(_e1082, _e1101), dot(_e1082, _e1102), dot(_e1082, _e1104)) + vec3<f32>(0f, 0f, 1f));
            let _e1151 = (vec3<f32>(_e1140.x, _e1135.y, _e1140.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1157 = (((_e1150 * dot(_e1150, _e1151)) / vec3(_e1150.z)) - _e1151);
            phi_24525_ = ((((_e1101 * _e1157.x) + (_e1102 * _e1157.y)) + (_e1104 * _e1157.z)) * _e588.x);
        }
        let _e1168 = phi_24525_;
        phi_24574_ = _e1168;
        if (_e588.y > 0f) {
            let _e1172 = vec3((_e1092 > 1.5f));
            let _e1173 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1172);
            let _e1174 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1172);
            let _e1176 = vec3<f32>(0f, _e1097.y, 0f);
            let _e1179 = textureSampleGrad(global_17, global_7, _e582, _e580.xy, _e580.zw);
            let _e1182 = global_10.member_6[2u];
            if (_e1182 > 0.5f) {
                if (_e1182 > 1.5f) {
                    phi_24518_ = _e1179.xw;
                } else {
                    phi_24518_ = _e1179.xy;
                }
                let _e1188 = phi_24518_;
                let _e1190 = ((_e1188 * 2f) - vec2<f32>(1f, 1f));
                phi_24519_ = vec3<f32>(_e1190.x, _e1190.y, sqrt(clamp((1f - dot(_e1190, _e1190)), 0f, 1f)));
            } else {
                phi_24519_ = ((_e1179.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1202 = phi_24519_;
            let _e1205 = global_10.member_4[2u];
            let _e1207 = (_e1202.xy * _e1205);
            let _e1212 = vec3<f32>(_e1207.x, _e1202.y, _e1202.z);
            let _e1222 = (vec3<f32>(dot(_e1082, _e1173), dot(_e1082, _e1174), dot(_e1082, _e1176)) + vec3<f32>(0f, 0f, 1f));
            let _e1223 = (vec3<f32>(_e1212.x, _e1207.y, _e1212.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1229 = (((_e1222 * dot(_e1222, _e1223)) / vec3(_e1222.z)) - _e1223);
            phi_24574_ = (_e1168 + ((((_e1173 * _e1229.x) + (_e1174 * _e1229.y)) + (_e1176 * _e1229.z)) * _e588.y));
        }
        let _e1241 = phi_24574_;
        phi_24575_ = _e1241;
        if (_e588.z > 0f) {
            let _e1244 = vec3(_e1095);
            let _e1245 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1244);
            let _e1246 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1244);
            let _e1248 = vec3<f32>(0f, 0f, _e1097.z);
            let _e1251 = textureSampleGrad(global_17, global_7, _e578, _e576.xy, _e576.zw);
            let _e1254 = global_10.member_6[2u];
            if (_e1254 > 0.5f) {
                if (_e1254 > 1.5f) {
                    phi_24567_ = _e1251.xw;
                } else {
                    phi_24567_ = _e1251.xy;
                }
                let _e1260 = phi_24567_;
                let _e1262 = ((_e1260 * 2f) - vec2<f32>(1f, 1f));
                phi_24568_ = vec3<f32>(_e1262.x, _e1262.y, sqrt(clamp((1f - dot(_e1262, _e1262)), 0f, 1f)));
            } else {
                phi_24568_ = ((_e1251.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1274 = phi_24568_;
            let _e1277 = global_10.member_4[2u];
            let _e1279 = (_e1274.xy * _e1277);
            let _e1284 = vec3<f32>(_e1279.x, _e1274.y, _e1274.z);
            let _e1294 = (vec3<f32>(dot(_e1082, _e1245), dot(_e1082, _e1246), dot(_e1082, _e1248)) + vec3<f32>(0f, 0f, 1f));
            let _e1295 = (vec3<f32>(_e1284.x, _e1279.y, _e1284.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1301 = (((_e1294 * dot(_e1294, _e1295)) / vec3(_e1294.z)) - _e1295);
            phi_24575_ = (_e1241 + ((((_e1245 * _e1301.x) + (_e1246 * _e1301.y)) + (_e1248 * _e1301.z)) * _e588.z));
        }
        let _e1313 = phi_24575_;
        let _e1314 = global_14;
        let _e1315 = global_15;
        let _e1316 = global_16;
        let _e1319 = cross(_e1314, _e1315);
        phi_24579_ = normalize(((mat3x3<f32>(cross(_e1315, _e1316), cross(_e1316, _e1314), _e1319) * _e1313) * select(1f, -1f, (dot(_e1319, _e1316) < 0f))));
    } else {
        phi_24580_ = _e1084;
        if _e1088 {
            let _e1327 = global_12;
            let _e1328 = _e1327.xyz;
            let _e1331 = (_e1328 - (_e1084 * dot(_e1084, _e1328)));
            phi_24581_ = _e1084;
            if (dot(_e1331, _e1331) > 0.000000000001f) {
                let _e1334 = normalize(_e1331);
                let _e1337 = global_12[3u];
                let _e1341 = textureSample(global_17, global_7, _e434);
                let _e1344 = global_10.member_6[2u];
                if (_e1344 > 0.5f) {
                    if (_e1344 > 1.5f) {
                        phi_24395_ = _e1341.xw;
                    } else {
                        phi_24395_ = _e1341.xy;
                    }
                    let _e1350 = phi_24395_;
                    let _e1352 = ((_e1350 * 2f) - vec2<f32>(1f, 1f));
                    phi_24396_ = vec3<f32>(_e1352.x, _e1352.y, sqrt(clamp((1f - dot(_e1352, _e1352)), 0f, 1f)));
                } else {
                    phi_24396_ = ((_e1341.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1364 = phi_24396_;
                let _e1367 = global_10.member_4[2u];
                let _e1369 = (_e1364.xy * _e1367);
                phi_24581_ = normalize((((_e1334 * _e1369.x) + ((cross(_e1084, _e1334) * select(1f, -1f, (_e1337 < 0f))) * _e1369.y)) + (_e1084 * _e1364.z)));
            }
            let _e1380 = phi_24581_;
            phi_24580_ = _e1380;
        }
        let _e1382 = phi_24580_;
        phi_24579_ = _e1382;
    }
    let _e1384 = phi_24579_;
    let _e1387 = global_10.member_5[3u];
    let _e1388 = (_e1387 > 0.5f);
    if _e1388 {
        let _e1391 = global_10.member_1[2u];
        phi_24576_ = clamp(_e1391, 0f, 1f);
    } else {
        phi_24576_ = 0f;
    }
    let _e1394 = phi_24576_;
    phi_6280_ = _e1388;
    if _e1388 {
        let _e1395 = global_25;
        phi_6280_ = !(_e1395);
    }
    let _e1398 = phi_6280_;
    phi_24691_ = _e1384;
    if (_e1398 && (_e1394 <= 0f)) {
        phi_24691_ = -(_e1384);
    }
    let _e1403 = phi_24691_;
    let _e1405 = global.member_4;
    let _e1407 = normalize(_e1405.xyz);
    let _e1409 = global.member_6;
    let _e1410 = _e1409.xyz;
    let _e1411 = global_19;
    let _e1412 = (_e1410 - _e1411);
    let _e1413 = normalize(_e1412);
    let _e1415 = normalize((_e1407 + _e1413));
    let _e1416 = global_25;
    let _e1418 = (_e1033 * select(-1f, 1f, _e1416));
    let _e1420 = global_30[0u];
    let _e1421 = (_e1420 > 0.5f);
    let _e1424 = global.member_5[3u];
    phi_25533_ = 1f;
    phi_25490_ = _e1031;
    if ((_e1424 > 0.5f) && _e1421) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1430 = global.member_21[0u];
                let _e1431 = i32(_e1430);
                let _e1433 = global.member_20;
                let _e1438 = global.member_20[3u];
                let _e1439 = (dot(_e1433.xyz, _e1411) + _e1438);
                phi_24582_ = 0i;
                local_67 = _e1439;
                local_68 = _e1439;
                local_69 = _e1439;
                loop {
                    let _e1441 = phi_24582_;
                    local_48 = _e1441;
                    local_49 = _e1441;
                    local_50 = _e1441;
                    local_51 = _e1441;
                    local_52 = _e1441;
                    local_53 = _e1441;
                    local_54 = _e1441;
                    local_59 = _e1441;
                    local_60 = _e1441;
                    local_61 = _e1441;
                    let _e1443 = (_e1441 < (_e1431 - 1i));
                    phi_8567_ = _e1443;
                    if _e1443 {
                        let _e1446 = global.member_16[_e1441];
                        phi_8567_ = (_e1439 > _e1446);
                    }
                    let _e1449 = phi_8567_;
                    if _e1449 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24582_ = (_e1441 + 1i);
                    }
                }
                let _e1453 = local_48;
                let _e1455 = global.member_16[_e1453];
                if (_e1439 > _e1455) {
                    phi_24660_ = vec3<f32>(1f, 1f, 1f);
                    phi_24659_ = 1f;
                    break;
                }
                let _e1457 = dot(_e1418, _e1407);
                let _e1461 = sqrt(max((1f - (_e1457 * _e1457)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1465 = global.member_25[2u];
                        let _e1466 = (_e1465 <= 0f);
                        local_55 = _e1465;
                        local_62 = _e1466;
                        local_63 = _e1465;
                        if _e1466 {
                            let _e1469 = global.member_22[2u];
                            phi_24584_ = _e1469;
                            break;
                        }
                        let _e1472 = global.member_14[0i];
                        let _e1475 = local_49;
                        let _e1477 = global.member_14[_e1475];
                        let _e1497 = global.member_25[3u];
                        phi_24584_ = max((_e1497 * (length(vec3<f32>(_e1477[0].x, _e1477[1].x, _e1477[2].x)) / length(vec3<f32>(_e1472[0].x, _e1472[1].x, _e1472[2].x)))), min(_e1497, 1f));
                        break;
                    }
                }
                let _e1502 = phi_24584_;
                let _e1505 = local_50;
                let _e1507 = global.member_18[_e1505];
                let _e1512 = (_e1411 + (_e1418 * (_e1507 * (1f + (_e1502 * _e1461)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1516 = local_51;
                        let _e1518 = global.member_14[_e1516];
                        let _e1523 = (_e1518 * vec4<f32>(_e1512.x, _e1512.y, _e1512.z, 1f));
                        let _e1525 = (_e1523.x < 0f);
                        phi_8757_ = _e1525;
                        if !(_e1525) {
                            phi_8757_ = (_e1523.x > 1f);
                        }
                        let _e1529 = phi_8757_;
                        phi_8764_ = _e1529;
                        if !(_e1529) {
                            phi_8764_ = (_e1523.y < 0f);
                        }
                        let _e1534 = phi_8764_;
                        phi_8771_ = _e1534;
                        if !(_e1534) {
                            phi_8771_ = (_e1523.y > 1f);
                        }
                        let _e1539 = phi_8771_;
                        if _e1539 {
                            phi_24602_ = 1f;
                            break;
                        }
                        let _e1541 = local_52;
                        let _e1545 = local_53;
                        let _e1551 = global.member_23;
                        let _e1552 = _e1551.xy;
                        let _e1553 = (vec2<f32>(f32((_e1541 & 1i)), f32((_e1545 >> bitcast<u32>(1i)))) * _e1552);
                        let _e1558 = local_54;
                        let _e1560 = global.member_19[_e1558];
                        let _e1561 = (min(_e1523.z, 1f) - _e1560);
                        let _e1564 = (_e1553 + (_e1523.xy * _e1552));
                        let _e1566 = global.member_22;
                        let _e1567 = _e1566.xy;
                        let _e1568 = (_e1567 * 0.5f);
                        let _e1569 = (_e1553 + _e1568);
                        let _e1571 = ((_e1553 + _e1552) - _e1568);
                        let _e1576 = vec4<f32>(_e1569.x, _e1569.y, _e1571.x, _e1571.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1579 = local_55;
                                let _e1580 = i32(_e1579);
                                if (_e1580 > 0i) {
                                    let _e1583 = global_3;
                                    let _e1587 = global.member_10[3u];
                                    let _e1595 = (fract((52.982918f * fract(dot((_e1583.xy + vec2((5.588238f * _e1587))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24601_ = vec2<f32>(cos(_e1595), sin(_e1595));
                                    phi_24599_ = 0f;
                                    phi_24598_ = 0f;
                                    phi_24597_ = 0i;
                                    loop {
                                        let _e1602 = phi_24601_;
                                        let _e1604 = phi_24599_;
                                        let _e1606 = phi_24598_;
                                        let _e1608 = phi_24597_;
                                        local_56 = _e1606;
                                        local_57 = _e1604;
                                        if (_e1608 < _e1580) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1612 = ((f32(_e1608) + 0.5f) * (1f / f32(_e1580)));
                                            let _e1616 = (1f - (0.5f * _e1612));
                                            let _e1621 = clamp((_e1564 + ((_e1602 * sqrt(_e1612)) * (_e1567 * _e1502))), _e1576.xy, _e1576.zw);
                                            let _e1626 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1621.x, _e1621.y, _e1561).xy, _e1561);
                                            phi_24601_ = vec2<f32>(((_e1602.x * -0.7373688f) - (_e1602.y * 0.6754903f)), ((_e1602.x * 0.6754903f) + (_e1602.y * -0.7373688f)));
                                            phi_24599_ = (_e1604 + _e1616);
                                            phi_24598_ = (_e1606 + (_e1616 * _e1626));
                                            phi_24597_ = (_e1608 + 1i);
                                        }
                                    }
                                    let _e1641 = local_56;
                                    let _e1643 = local_57;
                                    phi_24600_ = (_e1641 / _e1643);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1648 = global.member_22[2u];
                                        let _e1649 = i32(_e1648);
                                        if (_e1649 <= 0i) {
                                            let _e1653 = clamp(_e1564, _e1576.xy, _e1576.zw);
                                            let _e1658 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1653.x, _e1653.y, _e1561).xy, _e1561);
                                            phi_24596_ = _e1658;
                                            break;
                                        }
                                        let _e1660 = ((_e1564 / _e1567) + vec2<f32>(0.5f, 0.5f));
                                        let _e1661 = floor(_e1660);
                                        let _e1662 = (_e1660 - _e1661);
                                        let _e1664 = (_e1649 == 1i);
                                        if _e1664 {
                                            let _e1665 = (_e1662 * 2f);
                                            local_43[0i] = (vec2<f32>(3f, 3f) - _e1665);
                                            local_43[1i] = (vec2<f32>(1f, 1f) + _e1665);
                                            let _e1671 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(2f, 2f) - _e1662) / _e1671) - vec2<f32>(1f, 1f));
                                            let _e1675 = local_43[1i];
                                            local_44[1i] = ((_e1662 / _e1675) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1679 = (_e1662 * 3f);
                                            local_43[0i] = (vec2<f32>(4f, 4f) - _e1679);
                                            local_43[1i] = vec2<f32>(7f, 7f);
                                            local_43[2i] = (vec2<f32>(1f, 1f) + _e1679);
                                            let _e1687 = local_43[0i];
                                            local_44[0i] = (((vec2<f32>(3f, 3f) - (_e1662 * 2f)) / _e1687) - vec2<f32>(2f, 2f));
                                            let _e1692 = local_43[1i];
                                            local_44[1i] = ((vec2<f32>(3f, 3f) + _e1662) / _e1692);
                                            let _e1695 = local_43[2i];
                                            local_44[2i] = ((_e1662 / _e1695) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1700 = select(3i, 2i, _e1664);
                                        phi_24589_ = 0f;
                                        phi_24586_ = 0i;
                                        loop {
                                            let _e1702 = phi_24589_;
                                            let _e1704 = phi_24586_;
                                            local_58 = _e1702;
                                            if (_e1704 < _e1700) {
                                                phi_24595_ = _e1702;
                                                phi_24592_ = 0i;
                                                loop {
                                                    let _e1707 = phi_24595_;
                                                    let _e1709 = phi_24592_;
                                                    local_138 = _e1707;
                                                    if (_e1709 < _e1700) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1713 = local_44[_e1709][0u];
                                                        let _e1716 = local_44[_e1704][1u];
                                                        let _e1722 = clamp((_e1567 * ((_e1661 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1713, _e1716))), _e1576.xy, _e1576.zw);
                                                        let _e1725 = local_43[_e1709][0u];
                                                        let _e1728 = local_43[_e1704][1u];
                                                        let _e1734 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1722.x, _e1722.y, _e1561).xy, _e1561);
                                                        phi_24595_ = (_e1707 + ((_e1725 * _e1728) * _e1734));
                                                        phi_24592_ = (_e1709 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9174 = local_138;
                                                phi_24589_ = _e9174;
                                                phi_24586_ = (_e1704 + 1i);
                                            }
                                        }
                                        let _e1740 = local_58;
                                        phi_24596_ = (_e1740 * select(0.0069444445f, 0.0625f, _e1664));
                                        break;
                                    }
                                }
                                let _e1743 = phi_24596_;
                                phi_24600_ = _e1743;
                                break;
                            }
                        }
                        let _e1745 = phi_24600_;
                        phi_24602_ = _e1745;
                        break;
                    }
                }
                let _e1747 = phi_24602_;
                local_45 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1749 = local_59;
                let _e1751 = local_45[_e1749];
                let _e1754 = local_60;
                let _e1756 = global.member_17[_e1754];
                phi_24657_ = _e1747;
                phi_24654_ = _e1751;
                if (_e1439 > _e1756) {
                    let _e1760 = ((_e1439 - _e1756) / (_e1455 - _e1756));
                    let _e1762 = local_61;
                    let _e1763 = (_e1762 + 1i);
                    if (_e1763 < _e1431) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1767 = local_62;
                                if _e1767 {
                                    let _e1770 = global.member_22[2u];
                                    phi_24613_ = _e1770;
                                    break;
                                }
                                let _e1773 = global.member_14[0i];
                                let _e1776 = global.member_14[_e1763];
                                let _e1796 = global.member_25[3u];
                                phi_24613_ = max((_e1796 * (length(vec3<f32>(_e1776[0].x, _e1776[1].x, _e1776[2].x)) / length(vec3<f32>(_e1773[0].x, _e1773[1].x, _e1773[2].x)))), min(_e1796, 1f));
                                break;
                            }
                        }
                        let _e1801 = phi_24613_;
                        let _e1804 = global.member_18[_e1763];
                        let _e1809 = (_e1411 + (_e1418 * (_e1804 * (1f + (_e1801 * _e1461)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1813 = global.member_14[_e1763];
                                let _e1818 = (_e1813 * vec4<f32>(_e1809.x, _e1809.y, _e1809.z, 1f));
                                let _e1820 = (_e1818.x < 0f);
                                phi_9243_ = _e1820;
                                if !(_e1820) {
                                    phi_9243_ = (_e1818.x > 1f);
                                }
                                let _e1824 = phi_9243_;
                                phi_9250_ = _e1824;
                                if !(_e1824) {
                                    phi_9250_ = (_e1818.y < 0f);
                                }
                                let _e1829 = phi_9250_;
                                phi_9257_ = _e1829;
                                if !(_e1829) {
                                    phi_9257_ = (_e1818.y > 1f);
                                }
                                let _e1834 = phi_9257_;
                                if _e1834 {
                                    phi_24632_ = 1f;
                                    break;
                                }
                                let _e1842 = global.member_23;
                                let _e1843 = _e1842.xy;
                                let _e1844 = (vec2<f32>(f32((_e1763 & 1i)), f32((_e1763 >> bitcast<u32>(1i)))) * _e1843);
                                let _e1849 = global.member_19[_e1763];
                                let _e1850 = (min(_e1818.z, 1f) - _e1849);
                                let _e1853 = (_e1844 + (_e1818.xy * _e1843));
                                let _e1855 = global.member_22;
                                let _e1856 = _e1855.xy;
                                let _e1857 = (_e1856 * 0.5f);
                                let _e1858 = (_e1844 + _e1857);
                                let _e1860 = ((_e1844 + _e1843) - _e1857);
                                let _e1865 = vec4<f32>(_e1858.x, _e1858.y, _e1860.x, _e1860.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1868 = local_63;
                                        let _e1869 = i32(_e1868);
                                        if (_e1869 > 0i) {
                                            let _e1872 = global_3;
                                            let _e1876 = global.member_10[3u];
                                            let _e1884 = (fract((52.982918f * fract(dot((_e1872.xy + vec2((5.588238f * _e1876))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24631_ = vec2<f32>(cos(_e1884), sin(_e1884));
                                            phi_24629_ = 0f;
                                            phi_24628_ = 0f;
                                            phi_24627_ = 0i;
                                            loop {
                                                let _e1891 = phi_24631_;
                                                let _e1893 = phi_24629_;
                                                let _e1895 = phi_24628_;
                                                let _e1897 = phi_24627_;
                                                local_64 = _e1895;
                                                local_65 = _e1893;
                                                if (_e1897 < _e1869) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1901 = ((f32(_e1897) + 0.5f) * (1f / f32(_e1869)));
                                                    let _e1905 = (1f - (0.5f * _e1901));
                                                    let _e1910 = clamp((_e1853 + ((_e1891 * sqrt(_e1901)) * (_e1856 * _e1801))), _e1865.xy, _e1865.zw);
                                                    let _e1915 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1910.x, _e1910.y, _e1850).xy, _e1850);
                                                    phi_24631_ = vec2<f32>(((_e1891.x * -0.7373688f) - (_e1891.y * 0.6754903f)), ((_e1891.x * 0.6754903f) + (_e1891.y * -0.7373688f)));
                                                    phi_24629_ = (_e1893 + _e1905);
                                                    phi_24628_ = (_e1895 + (_e1905 * _e1915));
                                                    phi_24627_ = (_e1897 + 1i);
                                                }
                                            }
                                            let _e1930 = local_64;
                                            let _e1932 = local_65;
                                            phi_24630_ = (_e1930 / _e1932);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1937 = global.member_22[2u];
                                                let _e1938 = i32(_e1937);
                                                if (_e1938 <= 0i) {
                                                    let _e1942 = clamp(_e1853, _e1865.xy, _e1865.zw);
                                                    let _e1947 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1942.x, _e1942.y, _e1850).xy, _e1850);
                                                    phi_24626_ = _e1947;
                                                    break;
                                                }
                                                let _e1949 = ((_e1853 / _e1856) + vec2<f32>(0.5f, 0.5f));
                                                let _e1950 = floor(_e1949);
                                                let _e1951 = (_e1949 - _e1950);
                                                let _e1953 = (_e1938 == 1i);
                                                if _e1953 {
                                                    let _e1954 = (_e1951 * 2f);
                                                    local_41[0i] = (vec2<f32>(3f, 3f) - _e1954);
                                                    local_41[1i] = (vec2<f32>(1f, 1f) + _e1954);
                                                    let _e1960 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(2f, 2f) - _e1951) / _e1960) - vec2<f32>(1f, 1f));
                                                    let _e1964 = local_41[1i];
                                                    local_42[1i] = ((_e1951 / _e1964) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1968 = (_e1951 * 3f);
                                                    local_41[0i] = (vec2<f32>(4f, 4f) - _e1968);
                                                    local_41[1i] = vec2<f32>(7f, 7f);
                                                    local_41[2i] = (vec2<f32>(1f, 1f) + _e1968);
                                                    let _e1976 = local_41[0i];
                                                    local_42[0i] = (((vec2<f32>(3f, 3f) - (_e1951 * 2f)) / _e1976) - vec2<f32>(2f, 2f));
                                                    let _e1981 = local_41[1i];
                                                    local_42[1i] = ((vec2<f32>(3f, 3f) + _e1951) / _e1981);
                                                    let _e1984 = local_41[2i];
                                                    local_42[2i] = ((_e1951 / _e1984) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1989 = select(3i, 2i, _e1953);
                                                phi_24619_ = 0f;
                                                phi_24616_ = 0i;
                                                loop {
                                                    let _e1991 = phi_24619_;
                                                    let _e1993 = phi_24616_;
                                                    local_66 = _e1991;
                                                    if (_e1993 < _e1989) {
                                                        phi_24625_ = _e1991;
                                                        phi_24622_ = 0i;
                                                        loop {
                                                            let _e1996 = phi_24625_;
                                                            let _e1998 = phi_24622_;
                                                            local_139 = _e1996;
                                                            if (_e1998 < _e1989) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2002 = local_42[_e1998][0u];
                                                                let _e2005 = local_42[_e1993][1u];
                                                                let _e2011 = clamp((_e1856 * ((_e1950 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2002, _e2005))), _e1865.xy, _e1865.zw);
                                                                let _e2014 = local_41[_e1998][0u];
                                                                let _e2017 = local_41[_e1993][1u];
                                                                let _e2023 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2011.x, _e2011.y, _e1850).xy, _e1850);
                                                                phi_24625_ = (_e1996 + ((_e2014 * _e2017) * _e2023));
                                                                phi_24622_ = (_e1998 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9199 = local_139;
                                                        phi_24619_ = _e9199;
                                                        phi_24616_ = (_e1993 + 1i);
                                                    }
                                                }
                                                let _e2029 = local_66;
                                                phi_24626_ = (_e2029 * select(0.0069444445f, 0.0625f, _e1953));
                                                break;
                                            }
                                        }
                                        let _e2032 = phi_24626_;
                                        phi_24630_ = _e2032;
                                        break;
                                    }
                                }
                                let _e2034 = phi_24630_;
                                phi_24632_ = _e2034;
                                break;
                            }
                        }
                        let _e2036 = phi_24632_;
                        local_46 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2039 = local_46[_e1763];
                        phi_24658_ = mix(_e1747, _e2036, _e1760);
                        phi_24655_ = mix(_e1751, _e2039, vec3(_e1760));
                    } else {
                        phi_24658_ = mix(_e1747, 1f, _e1760);
                        phi_24655_ = _e1751;
                    }
                    let _e2044 = phi_24658_;
                    let _e2046 = phi_24655_;
                    phi_24657_ = _e2044;
                    phi_24654_ = _e2046;
                }
                let _e2048 = phi_24657_;
                let _e2050 = phi_24654_;
                let _e2053 = global.member_22[3u];
                phi_24660_ = select(vec3<f32>(1f, 1f, 1f), _e2050, vec3((_e2053 > 0.5f)));
                phi_24659_ = _e2048;
                break;
            }
        }
        let _e2058 = phi_24660_;
        let _e2060 = phi_24659_;
        phi_25534_ = _e2060;
        if (_e2060 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2064 = smoothstep(0f, 0.05f, dot(_e1403, _e1407));
                    let _e2067 = global.member_21[1u];
                    if ((_e2067 < 0.5f) || (_e2064 <= 0f)) {
                        phi_24740_ = 1f;
                        break;
                    }
                    let _e2073 = global.member_24[3u];
                    let _e2074 = i32(_e2073);
                    let _e2075 = global_3;
                    let _e2077 = vec2<i32>(_e2075.xy);
                    let _e2087 = i32(_e2067);
                    let _e2089 = local_67;
                    let _e2093 = local_68;
                    phi_24720_ = 0f;
                    phi_24719_ = 255f;
                    phi_24718_ = 0f;
                    phi_24717_ = -1i;
                    phi_24727_ = (0.1f * _e2093);
                    loop {
                        let _e2096 = phi_24720_;
                        let _e2098 = phi_24719_;
                        let _e2100 = phi_24718_;
                        let _e2102 = phi_24717_;
                        let _e2104 = phi_24727_;
                        local_70 = _e2100;
                        local_71 = _e2100;
                        local_72 = _e2096;
                        local_73 = _e2098;
                        if (_e2102 <= 1i) {
                            phi_24735_ = _e2100;
                            phi_24731_ = _e2096;
                            phi_24726_ = _e2104;
                            phi_24722_ = -1i;
                            phi_26988_ = _e2098;
                            loop {
                                let _e2107 = phi_24735_;
                                let _e2109 = phi_24731_;
                                let _e2111 = phi_24726_;
                                let _e2113 = phi_24722_;
                                let _e2115 = phi_26988_;
                                local_140 = _e2109;
                                local_141 = _e2115;
                                local_142 = _e2107;
                                local_143 = _e2111;
                                if (_e2113 <= 1i) {
                                    let _e2118 = ((_e2077 >> bitcast<vec2<u32>>(vec2(_e2074))) + vec2<i32>(_e2113, _e2102));
                                    let _e2120 = (_e2118.x < 0i);
                                    phi_9746_ = _e2120;
                                    if !(_e2120) {
                                        phi_9746_ = (_e2118.y < 0i);
                                    }
                                    let _e2125 = phi_9746_;
                                    phi_9754_ = _e2125;
                                    if !(_e2125) {
                                        phi_9754_ = (_e2118.x >= _e2087);
                                    }
                                    let _e2129 = phi_9754_;
                                    if _e2129 {
                                        phi_27000_ = _e2107;
                                        phi_26999_ = _e2109;
                                        phi_26997_ = _e2111;
                                        phi_26989_ = _e2115;
                                        continue;
                                    }
                                    let _e2134 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2077) / vec2(f32((1i << bitcast<u32>(_e2074))))) - vec2<f32>(_e2118)))), vec2<f32>(0f, 0f));
                                    let _e2137 = (_e2134.x * _e2134.y);
                                    let _e2143 = global_4.member[((_e2118.y * _e2087) + _e2118.x)];
                                    let _e2147 = local_69;
                                    let _e2149 = abs((bitcast<f32>((_e2143 & 4294967040u)) - _e2147));
                                    let _e2150 = (_e2149 < _e2111);
                                    phi_26992_ = _e2115;
                                    if _e2150 {
                                        phi_26992_ = f32((_e2143 & 255u));
                                    }
                                    let _e2154 = phi_26992_;
                                    let _e2155 = select(_e2111, _e2149, _e2150);
                                    if ((_e2137 <= 0f) || (_e2149 > ((0.005f * _e2089) + 0.001f))) {
                                        phi_27000_ = _e2107;
                                        phi_26999_ = _e2109;
                                        phi_26997_ = _e2155;
                                        phi_26989_ = _e2154;
                                        continue;
                                    }
                                    phi_27000_ = (_e2107 + _e2137);
                                    phi_26999_ = (_e2109 + (_e2137 * f32((_e2143 & 255u))));
                                    phi_26997_ = _e2155;
                                    phi_26989_ = _e2154;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2165 = phi_27000_;
                                    let _e2167 = phi_26999_;
                                    let _e2169 = phi_26997_;
                                    let _e2171 = phi_26989_;
                                    phi_24735_ = _e2165;
                                    phi_24731_ = _e2167;
                                    phi_24726_ = _e2169;
                                    phi_24722_ = (_e2113 + 1i);
                                    phi_26988_ = _e2171;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9217 = local_140;
                            phi_24720_ = _e9217;
                            let _e9220 = local_141;
                            phi_24719_ = _e9220;
                            let _e9223 = local_142;
                            phi_24718_ = _e9223;
                            phi_24717_ = (_e2102 + 1i);
                            let _e9227 = local_143;
                            phi_24727_ = _e9227;
                        }
                    }
                    let _e2175 = local_70;
                    if (_e2175 > 0f) {
                        let _e2178 = local_71;
                        let _e2181 = local_72;
                        phi_24721_ = (_e2181 / (255f * _e2178));
                    } else {
                        let _e2184 = local_73;
                        phi_24721_ = (_e2184 * 0.003921569f);
                    }
                    let _e2187 = phi_24721_;
                    phi_24740_ = mix(1f, _e2187, _e2064);
                    break;
                }
            }
            let _e2190 = phi_24740_;
            phi_25534_ = (_e2060 * _e2190);
        }
        let _e2193 = phi_25534_;
        phi_25533_ = _e2193;
        phi_25490_ = (_e1031 * _e2058);
    }
    let _e2196 = phi_25533_;
    let _e2198 = phi_25490_;
    let _e2200 = global.member_5;
    let _e2204 = global.member_4[3u];
    let _e2205 = (_e2200.xyz * _e2204);
    if (_e1036 > 0.5f) {
        phi_25180_ = 1f;
    } else {
        let _e2209 = global_10.member_4[3u];
        if _e438 {
            phi_25073_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e588.x > 0f) {
                let _e2214 = textureSampleGrad(global_29, global_7, _e586, _e584.xy, _e584.zw);
                phi_25073_ = (_e2214 * _e588.x);
            }
            let _e2217 = phi_25073_;
            phi_25177_ = _e2217;
            if (_e588.y > 0f) {
                let _e2222 = textureSampleGrad(global_29, global_7, _e582, _e580.xy, _e580.zw);
                phi_25177_ = (_e2217 + (_e2222 * _e588.y));
            }
            let _e2226 = phi_25177_;
            phi_25178_ = _e2226;
            if (_e588.z > 0f) {
                let _e2231 = textureSampleGrad(global_29, global_7, _e578, _e576.xy, _e576.zw);
                phi_25178_ = (_e2226 + (_e2231 * _e588.z));
            }
            let _e2235 = phi_25178_;
            phi_25179_ = _e2235;
        } else {
            let _e2236 = textureSample(global_29, global_7, _e434);
            phi_25179_ = _e2236;
        }
        let _e2238 = phi_25179_;
        phi_25180_ = (1f + (_e2209 * (_e2238.x - 1f)));
    }
    let _e2244 = phi_25180_;
    phi_25287_ = _e2244;
    if _e1037 {
        let _e2247 = global_10.member_4[3u];
        if _e438 {
            phi_25205_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e588.x > 0f) {
                let _e2252 = textureSampleGrad(global_31, global_7, _e586, _e584.xy, _e584.zw);
                phi_25205_ = (_e2252 * _e588.x);
            }
            let _e2255 = phi_25205_;
            phi_25217_ = _e2255;
            if (_e588.y > 0f) {
                let _e2260 = textureSampleGrad(global_31, global_7, _e582, _e580.xy, _e580.zw);
                phi_25217_ = (_e2255 + (_e2260 * _e588.y));
            }
            let _e2264 = phi_25217_;
            phi_25218_ = _e2264;
            if (_e588.z > 0f) {
                let _e2269 = textureSampleGrad(global_31, global_7, _e578, _e576.xy, _e576.zw);
                phi_25218_ = (_e2264 + (_e2269 * _e588.z));
            }
            let _e2273 = phi_25218_;
            phi_25219_ = _e2273;
        } else {
            let _e2274 = textureSample(global_31, global_7, _e434);
            phi_25219_ = _e2274;
        }
        let _e2276 = phi_25219_;
        phi_25287_ = ((1f + (_e2247 * (_e2276.x - 1f))) * _e1080.w);
    }
    let _e2284 = phi_25287_;
    let _e2286 = global_12[3u];
    let _e2287 = abs(_e2286);
    phi_25548_ = _e2284;
    if (_e2287 > 0f) {
        phi_25548_ = (_e2284 * min(_e2287, 1f));
    }
    let _e2292 = phi_25548_;
    if !(_e1388) {
        let _e2294 = dot(_e1403, _e1407);
        let _e2301 = global_10.member_1[3u];
        let _e2305 = global_10.member_1[2u];
        let _e2312 = global.member_29[0u];
        if (_e2312 > 0.5f) {
            let _e2315 = global.member_29;
            let _e2322 = ((_e2315.z * _e1403.x) - (_e2315.w * _e1403.z));
            let _e2326 = ((_e2315.w * _e1403.x) + (_e2315.z * _e1403.z));
            let _e2330 = (1.092548f * _e2322);
            local_40 = array<f32, 9>(0.282095f, (0.488603f * _e1403.y), (0.488603f * _e2326), (0.488603f * _e2322), (_e2330 * _e1403.y), ((1.092548f * _e1403.y) * _e2326), (0.315392f * (((3f * _e2326) * _e2326) - 1f)), (_e2330 * _e2326), (0.546274f * ((_e2322 * _e2322) - (_e1403.y * _e1403.y))));
            phi_26248_ = vec3<f32>(0f, 0f, 0f);
            phi_26247_ = 0i;
            loop {
                let _e2345 = phi_26248_;
                let _e2347 = phi_26247_;
                local_74 = _e2345;
                if (_e2347 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2351 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2347, 0i)), 0i);
                    let _e2354 = local_40[_e2347];
                    phi_26248_ = (_e2345 + (_e2351.xyz * _e2354));
                    phi_26247_ = (_e2347 + 1i);
                }
            }
            let _e2359 = local_74;
            let _e2363 = global.member_29[1u];
            phi_26249_ = (max(_e2359, vec3<f32>(0f, 0f, 0f)) * _e2363);
        } else {
            let _e2366 = global.member_9;
            let _e2369 = global.member_8;
            let _e2378 = global.member_8[3u];
            phi_26249_ = (mix(_e2366.xyz, _e2369.xyz, vec3(((_e1403.y * 0.5f) + 0.5f))) * _e2378);
        }
        let _e2381 = phi_26249_;
        let _e2387 = ((_e2198 * ((_e2381 * _e2292) + ((_e2205 * max(_e2294, 0f)) * _e2196))) + ((_e2205 * ((pow(max(dot(_e1403, _e1415), 0f), _e2301) * _e2305) * step(0f, _e2294))) * _e2196));
        switch bitcast<i32>(0u) {
            default: {
                let _e2391 = global.member_35[0u];
                if (_e2391 < 0.5f) {
                    phi_26349_ = 1f;
                    phi_26330_ = vec3<f32>(0f, 0f, 0f);
                    phi_26321_ = 1f;
                    phi_26298_ = false;
                    break;
                }
                let _e2393 = i32(_e2391);
                let _e2396 = global.member_35[1u];
                let _e2397 = i32(_e2396);
                let _e2398 = (_e2393 * _e2397);
                let _e2401 = global.member_35[3u];
                let _e2404 = global_3;
                let _e2410 = global.member_35[2u];
                let _e2414 = f32((1i << bitcast<u32>(i32(_e2410))));
                let _e2416 = (vec2<f32>(vec2<i32>(_e2404.xy)) / vec2(_e2414));
                let _e2418 = vec2<i32>(floor(_e2416));
                let _e2420 = (_e2416 - vec2<f32>(_e2418));
                let _e2421 = length(_e1412);
                let _e2424 = fwidth(_e2421);
                phi_26264_ = 0f;
                phi_26261_ = vec3<f32>(0f, 0f, 0f);
                phi_26258_ = 0f;
                phi_26257_ = 0f;
                phi_26256_ = 0i;
                loop {
                    let _e2429 = phi_26264_;
                    let _e2431 = phi_26261_;
                    let _e2433 = phi_26258_;
                    let _e2435 = phi_26257_;
                    let _e2437 = phi_26256_;
                    local_75 = _e2435;
                    local_76 = _e2435;
                    local_77 = _e2433;
                    local_78 = _e2435;
                    local_79 = _e2435;
                    local_80 = _e2435;
                    local_81 = _e2431;
                    local_82 = _e2429;
                    local_83 = _e2435;
                    if (_e2437 < 4i) {
                        let _e2442 = vec2<i32>((_e2437 & 1i), (_e2437 >> bitcast<u32>(1i)));
                        let _e2447 = min((_e2418 + _e2442), vec2<i32>((_e2393 - 1i), (_e2397 - 1i)));
                        let _e2451 = ((_e2447.y * _e2393) + _e2447.x);
                        let _e2454 = global_5.member[_e2451];
                        if (abs((bitcast<f32>((_e2454 & 4294967040u)) - _e2421)) > (((0.01f * _e2421) + 0.01f) + ((1.5f * _e2424) * _e2414))) {
                            phi_27130_ = _e2429;
                            phi_27127_ = _e2431;
                            phi_27118_ = _e2433;
                            phi_27113_ = _e2435;
                            continue;
                        }
                        let _e2462 = mix((vec2<f32>(1f, 1f) - _e2420), _e2420, vec2<f32>(_e2442));
                        let _e2466 = max((_e2462.x * _e2462.y), 0.01f);
                        phi_27132_ = _e2429;
                        phi_27129_ = _e2431;
                        if ((i32((_e2401 + 0.5f)) & 2i) != 0i) {
                            let _e2478 = global_5.member[((2i * _e2398) + _e2451)];
                            let _e2503 = global_5.member[((3i * _e2398) + _e2451)];
                            phi_27132_ = (_e2429 + (_e2466 * bitcast<f32>(_e2503)));
                            phi_27129_ = (_e2431 + ((vec3<f32>(f32((_e2478 & 511u)), f32(((_e2478 >> bitcast<u32>(9i)) & 511u)), f32(((_e2478 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2478 >> bitcast<u32>(27i))) - 24i)))) * _e2466));
                        }
                        let _e2508 = phi_27132_;
                        let _e2510 = phi_27129_;
                        phi_27130_ = _e2508;
                        phi_27127_ = _e2510;
                        phi_27118_ = (_e2433 + (_e2466 * f32((_e2454 & 255u))));
                        phi_27113_ = (_e2435 + _e2466);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2512 = phi_27130_;
                        let _e2514 = phi_27127_;
                        let _e2516 = phi_27118_;
                        let _e2518 = phi_27113_;
                        phi_26264_ = _e2512;
                        phi_26261_ = _e2514;
                        phi_26258_ = _e2516;
                        phi_26257_ = _e2518;
                        phi_26256_ = (_e2437 + 1i);
                    }
                }
                let _e2521 = local_75;
                if (_e2521 < 0.0001f) {
                    phi_26349_ = 1f;
                    phi_26330_ = vec3<f32>(0f, 0f, 0f);
                    phi_26321_ = 1f;
                    phi_26298_ = false;
                    break;
                }
                let _e2524 = local_76;
                let _e2527 = local_77;
                let _e2530 = local_78;
                let _e2532 = local_79;
                let _e2534 = local_80;
                let _e2537 = local_81;
                let _e2540 = local_82;
                let _e2542 = local_83;
                phi_26349_ = (_e2527 / (255f * _e2524));
                phi_26330_ = (_e2537 / vec3<f32>(_e2530, _e2532, _e2534));
                phi_26321_ = (_e2540 / _e2542);
                phi_26298_ = true;
                break;
            }
        }
        let _e2545 = phi_26349_;
        let _e2547 = phi_26330_;
        let _e2549 = phi_26321_;
        let _e2551 = phi_26298_;
        phi_26398_ = _e2387;
        if _e2551 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2555 = global.member_35[3u];
                    let _e2557 = i32((_e2555 + 0.5f));
                    if ((_e2557 & 1i) != 0i) {
                        phi_26369_ = max(vec3(_e2545), (((((((_e2198 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e2545) + ((_e2198 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e2545) + ((_e2198 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e2545));
                    } else {
                        phi_26369_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e2574 = phi_26369_;
                    let _e2575 = (_e2381 * _e2574);
                    if ((_e2557 & 2i) == 0i) {
                        phi_26370_ = _e2575;
                        break;
                    }
                    let _e2582 = global.member_36[1u];
                    phi_26370_ = mix(_e2575, (_e2547 + (_e2575 * _e2549)), vec3(_e2582));
                    break;
                }
            }
            let _e2586 = phi_26370_;
            phi_26398_ = (_e2387 + ((_e2198 * (_e2586 - _e2381)) * _e2292));
        }
        let _e2592 = phi_26398_;
        let _e2595 = global.member_13[3u];
        phi_26397_ = _e2592;
        if (_e2595 > 0.5f) {
            let _e2598 = global.member_11;
            let _e2603 = global.member_11[3u];
            let _e2605 = global_3;
            let _e2606 = _e2605.xy;
            let _e2608 = global.member_12;
            let _e2613 = global.member_13;
            let _e2616 = clamp(floor((_e2606 * _e2608.xy)), vec2<f32>(0f, 0f), (_e2613.xy - vec2<f32>(1f, 1f)));
            let _e2621 = global.member_12[2u];
            let _e2625 = global.member_12[3u];
            let _e2630 = global.member_13[2u];
            let _e2635 = global.member_13[1u];
            let _e2641 = global.member_13[0u];
            let _e2645 = u32(((((clamp(floor(((log2(max((dot(_e2598.xyz, _e1411) + _e2603), 0.000001f)) * _e2621) + _e2625)), 0f, (_e2630 - 1f)) * _e2635) + _e2616.y) * _e2641) + _e2616.x));
            let _e2652 = global_22.member[(_e2645 >> bitcast<u32>(2i))][(_e2645 & 3u)];
            let _e2653 = (_e2652 & 65535u);
            phi_26399_ = _e2592;
            phi_26395_ = _e2653;
            loop {
                let _e2657 = phi_26399_;
                let _e2659 = phi_26395_;
                local_147 = _e2657;
                if (_e2659 < (_e2653 + (_e2652 >> bitcast<u32>(16i)))) {
                    let _e2662 = (_e2659 / 3u);
                    let _e2669 = global_23.member[(_e2662 >> bitcast<u32>(2i))][(_e2662 & 3u)];
                    let _e2675 = ((_e2669 >> bitcast<u32>(((_e2659 - (_e2662 * 3u)) * 10u))) & 1023u);
                    let _e2678 = global_18.member[_e2675];
                    let _e2680 = (_e2678.xyz - _e1411);
                    let _e2681 = dot(_e2680, _e2680);
                    let _e2683 = (_e2681 * _e2678.w);
                    let _e2686 = clamp((1f - (_e2683 * _e2683)), 0f, 1f);
                    let _e2689 = (_e2680 * inverseSqrt(max(_e2681, 0.00000001f)));
                    let _e2692 = global_20.member[_e2675];
                    let _e2695 = global_21.member[_e2675];
                    let _e2703 = clamp(((dot(-(_e2689), _e2695.xyz) * _e2692.w) + _e2695.w), 0f, 1f);
                    let _e2710 = (_e2692.xyz * ((((_e2686 * _e2686) * _e2703) * _e2703) / max(_e2681, 0.0001f)));
                    phi_26943_ = _e2710;
                    if _e1421 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2714 = global.member_21[2u];
                                let _e2715 = u32(_e2714);
                                if (_e2675 < _e2715) {
                                    let _e2719 = global.member_26[_e2675];
                                    let _e2722 = global.member_15[_e2675];
                                    let _e2731 = (_e2719.z * max((_e2722 * vec4<f32>(_e1411.x, _e1411.y, _e1411.z, 1f)).w, 0f));
                                    let _e2734 = global.member_25[0u];
                                    let _e2740 = global.member_25[1u];
                                    let _e2743 = ((_e1411 + (_e1418 * (_e2731 * _e2734))) + (_e2689 * (_e2731 * _e2740)));
                                    let _e2748 = (_e2722 * vec4<f32>(_e2743.x, _e2743.y, _e2743.z, 1f));
                                    if (_e2748.w <= 0f) {
                                        phi_26864_ = 1f;
                                        break;
                                    }
                                    let _e2753 = (_e2748.xyz / vec3(_e2748.w));
                                    let _e2755 = (_e2753.x < 0f);
                                    phi_10868_ = _e2755;
                                    if !(_e2755) {
                                        phi_10868_ = (_e2753.x > 1f);
                                    }
                                    let _e2759 = phi_10868_;
                                    phi_10875_ = _e2759;
                                    if !(_e2759) {
                                        phi_10875_ = (_e2753.y < 0f);
                                    }
                                    let _e2764 = phi_10875_;
                                    phi_10882_ = _e2764;
                                    if !(_e2764) {
                                        phi_10882_ = (_e2753.y > 1f);
                                    }
                                    let _e2769 = phi_10882_;
                                    phi_10889_ = _e2769;
                                    if !(_e2769) {
                                        phi_10889_ = (_e2753.z > 1f);
                                    }
                                    let _e2774 = phi_10889_;
                                    if _e2774 {
                                        phi_26864_ = 1f;
                                        break;
                                    }
                                    let _e2777 = _e2719.xy;
                                    let _e2779 = global.member_23;
                                    let _e2780 = _e2779.zw;
                                    let _e2783 = global.member_25[3u];
                                    let _e2785 = (_e2777 + (_e2753.xy * _e2780));
                                    let _e2787 = global.member_22;
                                    let _e2788 = _e2787.xy;
                                    let _e2789 = (_e2788 * 0.5f);
                                    let _e2790 = (_e2777 + _e2789);
                                    let _e2792 = ((_e2777 + _e2780) - _e2789);
                                    let _e2797 = vec4<f32>(_e2790.x, _e2790.y, _e2792.x, _e2792.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2801 = global.member_25[2u];
                                            let _e2802 = i32(_e2801);
                                            if (_e2802 > 0i) {
                                                let _e2807 = global.member_10[3u];
                                                let _e2815 = (fract((52.982918f * fract(dot((_e2606 + vec2((5.588238f * _e2807))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26863_ = vec2<f32>(cos(_e2815), sin(_e2815));
                                                phi_26861_ = 0f;
                                                phi_26860_ = 0f;
                                                phi_26859_ = 0i;
                                                loop {
                                                    let _e2822 = phi_26863_;
                                                    let _e2824 = phi_26861_;
                                                    let _e2826 = phi_26860_;
                                                    let _e2828 = phi_26859_;
                                                    local_84 = _e2826;
                                                    local_85 = _e2824;
                                                    if (_e2828 < _e2802) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2832 = ((f32(_e2828) + 0.5f) * (1f / f32(_e2802)));
                                                        let _e2836 = (1f - (0.5f * _e2832));
                                                        let _e2841 = clamp((_e2785 + ((_e2822 * sqrt(_e2832)) * (_e2788 * _e2783))), _e2797.xy, _e2797.zw);
                                                        let _e2846 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2841.x, _e2841.y, _e2753.z).xy, _e2753.z);
                                                        phi_26863_ = vec2<f32>(((_e2822.x * -0.7373688f) - (_e2822.y * 0.6754903f)), ((_e2822.x * 0.6754903f) + (_e2822.y * -0.7373688f)));
                                                        phi_26861_ = (_e2824 + _e2836);
                                                        phi_26860_ = (_e2826 + (_e2836 * _e2846));
                                                        phi_26859_ = (_e2828 + 1i);
                                                    }
                                                }
                                                let _e2861 = local_84;
                                                let _e2863 = local_85;
                                                phi_26862_ = (_e2861 / _e2863);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2868 = global.member_22[2u];
                                                    let _e2869 = i32(_e2868);
                                                    if (_e2869 <= 0i) {
                                                        let _e2873 = clamp(_e2785, _e2797.xy, _e2797.zw);
                                                        let _e2878 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2873.x, _e2873.y, _e2753.z).xy, _e2753.z);
                                                        phi_26858_ = _e2878;
                                                        break;
                                                    }
                                                    let _e2880 = ((_e2785 / _e2788) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2881 = floor(_e2880);
                                                    let _e2882 = (_e2880 - _e2881);
                                                    let _e2884 = (_e2869 == 1i);
                                                    if _e2884 {
                                                        let _e2885 = (_e2882 * 2f);
                                                        local_36[0i] = (vec2<f32>(3f, 3f) - _e2885);
                                                        local_36[1i] = (vec2<f32>(1f, 1f) + _e2885);
                                                        let _e2891 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(2f, 2f) - _e2882) / _e2891) - vec2<f32>(1f, 1f));
                                                        let _e2895 = local_36[1i];
                                                        local_37[1i] = ((_e2882 / _e2895) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2899 = (_e2882 * 3f);
                                                        local_36[0i] = (vec2<f32>(4f, 4f) - _e2899);
                                                        local_36[1i] = vec2<f32>(7f, 7f);
                                                        local_36[2i] = (vec2<f32>(1f, 1f) + _e2899);
                                                        let _e2907 = local_36[0i];
                                                        local_37[0i] = (((vec2<f32>(3f, 3f) - (_e2882 * 2f)) / _e2907) - vec2<f32>(2f, 2f));
                                                        let _e2912 = local_36[1i];
                                                        local_37[1i] = ((vec2<f32>(3f, 3f) + _e2882) / _e2912);
                                                        let _e2915 = local_36[2i];
                                                        local_37[2i] = ((_e2882 / _e2915) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2920 = select(3i, 2i, _e2884);
                                                    phi_26851_ = 0f;
                                                    phi_26848_ = 0i;
                                                    loop {
                                                        let _e2922 = phi_26851_;
                                                        let _e2924 = phi_26848_;
                                                        local_86 = _e2922;
                                                        if (_e2924 < _e2920) {
                                                            phi_26857_ = _e2922;
                                                            phi_26854_ = 0i;
                                                            loop {
                                                                let _e2927 = phi_26857_;
                                                                let _e2929 = phi_26854_;
                                                                local_145 = _e2927;
                                                                if (_e2929 < _e2920) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2933 = local_37[_e2929][0u];
                                                                    let _e2936 = local_37[_e2924][1u];
                                                                    let _e2942 = clamp((_e2788 * ((_e2881 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2933, _e2936))), _e2797.xy, _e2797.zw);
                                                                    let _e2945 = local_36[_e2929][0u];
                                                                    let _e2948 = local_36[_e2924][1u];
                                                                    let _e2954 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2942.x, _e2942.y, _e2753.z).xy, _e2753.z);
                                                                    phi_26857_ = (_e2927 + ((_e2945 * _e2948) * _e2954));
                                                                    phi_26854_ = (_e2929 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9308 = local_145;
                                                            phi_26851_ = _e9308;
                                                            phi_26848_ = (_e2924 + 1i);
                                                        }
                                                    }
                                                    let _e2960 = local_86;
                                                    phi_26858_ = (_e2960 * select(0.0069444445f, 0.0625f, _e2884));
                                                    break;
                                                }
                                            }
                                            let _e2963 = phi_26858_;
                                            phi_26862_ = _e2963;
                                            break;
                                        }
                                    }
                                    let _e2965 = phi_26862_;
                                    phi_26864_ = _e2965;
                                    break;
                                }
                                let _e2966 = (_e2675 - _e2715);
                                let _e2969 = global.member_21[3u];
                                if (_e2966 >= u32(_e2969)) {
                                    phi_26864_ = 1f;
                                    break;
                                }
                                let _e2974 = global.member_27[_e2966];
                                let _e2977 = global.member_28[_e2966];
                                let _e2979 = _e2974.xyz;
                                let _e2982 = (_e2974.w * length((_e1411 - _e2979)));
                                let _e2985 = global.member_25[0u];
                                let _e2991 = global.member_25[1u];
                                let _e2995 = (((_e1411 + (_e1418 * (_e2982 * _e2985))) + (_e2689 * (_e2982 * _e2991))) - _e2979);
                                let _e2996 = abs(_e2995);
                                let _e2999 = (_e2996.x >= _e2996.y);
                                phi_10961_ = _e2999;
                                if _e2999 {
                                    phi_10961_ = (_e2996.x >= _e2996.z);
                                }
                                let _e3003 = phi_10961_;
                                if _e3003 {
                                    phi_26830_ = select(1i, 0i, (_e2995.x > 0f));
                                    phi_26828_ = _e2996.x;
                                } else {
                                    let _e3008 = (_e2996.y >= _e2996.z);
                                    if _e3008 {
                                        phi_26831_ = select(3i, 2i, (_e2995.y > 0f));
                                    } else {
                                        phi_26831_ = select(5i, 4i, (_e2995.z > 0f));
                                    }
                                    let _e3016 = phi_26831_;
                                    phi_26830_ = _e3016;
                                    phi_26828_ = select(_e2996.z, _e2996.y, _e3008);
                                }
                                let _e3019 = phi_26830_;
                                let _e3021 = phi_26828_;
                                if (_e3021 <= 0f) {
                                    phi_26864_ = 1f;
                                    break;
                                }
                                local_38 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3024 = local_38[_e3019];
                                local_39 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3027 = local_39[_e3019];
                                let _e3032 = global.member_24[2u];
                                let _e3035 = (vec2<f32>(dot(_e2995, _e3024), dot(_e2995, _e3027)) / vec2((_e3021 * _e3032)));
                                let _e3039 = (_e2977.z + (_e2977.w / _e3021));
                                if (_e3039 > 1f) {
                                    phi_26864_ = 1f;
                                    break;
                                }
                                let _e3054 = global.member_24;
                                let _e3055 = _e3054.xy;
                                let _e3057 = (_e2977.xy + (vec2<f32>(f32((_e3019 - (i32(floor((f32(_e3019) / f32(3i)))) * 3i))), f32((_e3019 / 3i))) * _e3055));
                                let _e3067 = global.member_25[3u];
                                let _e3069 = (_e3057 + (vec2<f32>((0.5f + (0.5f * _e3035.x)), (0.5f - (0.5f * _e3035.y))) * _e3055));
                                let _e3071 = global.member_22;
                                let _e3072 = _e3071.xy;
                                let _e3073 = (_e3072 * 0.5f);
                                let _e3074 = (_e3057 + _e3073);
                                let _e3076 = ((_e3057 + _e3055) - _e3073);
                                let _e3081 = vec4<f32>(_e3074.x, _e3074.y, _e3076.x, _e3076.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3085 = global.member_25[2u];
                                        let _e3086 = i32(_e3085);
                                        if (_e3086 > 0i) {
                                            let _e3091 = global.member_10[3u];
                                            let _e3099 = (fract((52.982918f * fract(dot((_e2606 + vec2((5.588238f * _e3091))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26847_ = vec2<f32>(cos(_e3099), sin(_e3099));
                                            phi_26845_ = 0f;
                                            phi_26844_ = 0f;
                                            phi_26843_ = 0i;
                                            loop {
                                                let _e3106 = phi_26847_;
                                                let _e3108 = phi_26845_;
                                                let _e3110 = phi_26844_;
                                                let _e3112 = phi_26843_;
                                                local_87 = _e3110;
                                                local_88 = _e3108;
                                                if (_e3112 < _e3086) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3116 = ((f32(_e3112) + 0.5f) * (1f / f32(_e3086)));
                                                    let _e3120 = (1f - (0.5f * _e3116));
                                                    let _e3125 = clamp((_e3069 + ((_e3106 * sqrt(_e3116)) * (_e3072 * _e3067))), _e3081.xy, _e3081.zw);
                                                    let _e3130 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3125.x, _e3125.y, _e3039).xy, _e3039);
                                                    phi_26847_ = vec2<f32>(((_e3106.x * -0.7373688f) - (_e3106.y * 0.6754903f)), ((_e3106.x * 0.6754903f) + (_e3106.y * -0.7373688f)));
                                                    phi_26845_ = (_e3108 + _e3120);
                                                    phi_26844_ = (_e3110 + (_e3120 * _e3130));
                                                    phi_26843_ = (_e3112 + 1i);
                                                }
                                            }
                                            let _e3145 = local_87;
                                            let _e3147 = local_88;
                                            phi_26846_ = (_e3145 / _e3147);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3152 = global.member_22[2u];
                                                let _e3153 = i32(_e3152);
                                                if (_e3153 <= 0i) {
                                                    let _e3157 = clamp(_e3069, _e3081.xy, _e3081.zw);
                                                    let _e3162 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3157.x, _e3157.y, _e3039).xy, _e3039);
                                                    phi_26842_ = _e3162;
                                                    break;
                                                }
                                                let _e3164 = ((_e3069 / _e3072) + vec2<f32>(0.5f, 0.5f));
                                                let _e3165 = floor(_e3164);
                                                let _e3166 = (_e3164 - _e3165);
                                                let _e3168 = (_e3153 == 1i);
                                                if _e3168 {
                                                    let _e3169 = (_e3166 * 2f);
                                                    local_34[0i] = (vec2<f32>(3f, 3f) - _e3169);
                                                    local_34[1i] = (vec2<f32>(1f, 1f) + _e3169);
                                                    let _e3175 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(2f, 2f) - _e3166) / _e3175) - vec2<f32>(1f, 1f));
                                                    let _e3179 = local_34[1i];
                                                    local_35[1i] = ((_e3166 / _e3179) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3183 = (_e3166 * 3f);
                                                    local_34[0i] = (vec2<f32>(4f, 4f) - _e3183);
                                                    local_34[1i] = vec2<f32>(7f, 7f);
                                                    local_34[2i] = (vec2<f32>(1f, 1f) + _e3183);
                                                    let _e3191 = local_34[0i];
                                                    local_35[0i] = (((vec2<f32>(3f, 3f) - (_e3166 * 2f)) / _e3191) - vec2<f32>(2f, 2f));
                                                    let _e3196 = local_34[1i];
                                                    local_35[1i] = ((vec2<f32>(3f, 3f) + _e3166) / _e3196);
                                                    let _e3199 = local_34[2i];
                                                    local_35[2i] = ((_e3166 / _e3199) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3204 = select(3i, 2i, _e3168);
                                                phi_26835_ = 0f;
                                                phi_26832_ = 0i;
                                                loop {
                                                    let _e3206 = phi_26835_;
                                                    let _e3208 = phi_26832_;
                                                    local_89 = _e3206;
                                                    if (_e3208 < _e3204) {
                                                        phi_26841_ = _e3206;
                                                        phi_26838_ = 0i;
                                                        loop {
                                                            let _e3211 = phi_26841_;
                                                            let _e3213 = phi_26838_;
                                                            local_146 = _e3211;
                                                            if (_e3213 < _e3204) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3217 = local_35[_e3213][0u];
                                                                let _e3220 = local_35[_e3208][1u];
                                                                let _e3226 = clamp((_e3072 * ((_e3165 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3217, _e3220))), _e3081.xy, _e3081.zw);
                                                                let _e3229 = local_34[_e3213][0u];
                                                                let _e3232 = local_34[_e3208][1u];
                                                                let _e3238 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3226.x, _e3226.y, _e3039).xy, _e3039);
                                                                phi_26841_ = (_e3211 + ((_e3229 * _e3232) * _e3238));
                                                                phi_26838_ = (_e3213 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9327 = local_146;
                                                        phi_26835_ = _e9327;
                                                        phi_26832_ = (_e3208 + 1i);
                                                    }
                                                }
                                                let _e3244 = local_89;
                                                phi_26842_ = (_e3244 * select(0.0069444445f, 0.0625f, _e3168));
                                                break;
                                            }
                                        }
                                        let _e3247 = phi_26842_;
                                        phi_26846_ = _e3247;
                                        break;
                                    }
                                }
                                let _e3249 = phi_26846_;
                                phi_26864_ = _e3249;
                                break;
                            }
                        }
                        let _e3251 = phi_26864_;
                        phi_26943_ = (_e2710 * _e3251);
                    }
                    let _e3254 = phi_26943_;
                    let _e3255 = dot(_e1403, _e2689);
                    local_144 = (_e2657 + (((_e2198 * max(_e3255, 0f)) * _e3254) + (_e3254 * ((pow(max(dot(_e1403, normalize((_e2689 + _e1413))), 0f), _e2301) * _e2305) * step(0f, _e3255)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9294 = local_144;
                    phi_26399_ = _e9294;
                    phi_26395_ = (_e2659 + bitcast<u32>(1i));
                }
            }
            let _e9338 = local_147;
            phi_26397_ = _e9338;
        }
        let _e3273 = phi_26397_;
        phi_26558_ = vec3<f32>(0f, 0f, 0f);
        phi_26396_ = _e3273;
    } else {
        if _e438 {
            phi_25317_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e588.x > 0f) {
                let _e3278 = textureSampleGrad(global_31, global_7, _e586, _e584.xy, _e584.zw);
                phi_25317_ = (_e3278 * _e588.x);
            }
            let _e3281 = phi_25317_;
            phi_25331_ = _e3281;
            if (_e588.y > 0f) {
                let _e3286 = textureSampleGrad(global_31, global_7, _e582, _e580.xy, _e580.zw);
                phi_25331_ = (_e3281 + (_e3286 * _e588.y));
            }
            let _e3290 = phi_25331_;
            phi_25332_ = _e3290;
            if (_e588.z > 0f) {
                let _e3295 = textureSampleGrad(global_31, global_7, _e578, _e576.xy, _e576.zw);
                phi_25332_ = (_e3290 + (_e3295 * _e588.z));
            }
            let _e3299 = phi_25332_;
            phi_25333_ = _e3299;
        } else {
            let _e3300 = textureSample(global_31, global_7, _e434);
            phi_25333_ = _e3300;
        }
        let _e3302 = phi_25333_;
        let _e3305 = global_10.member_4[0u];
        let _e3308 = clamp((_e3305 * _e3302.z), 0f, 1f);
        let _e3311 = global_10.member_4[1u];
        let _e3314 = clamp((_e3311 * _e3302.y), 0.045f, 1f);
        phi_25550_ = _e3308;
        phi_25549_ = _e3314;
        if (_e1029 > 0f) {
            phi_25550_ = mix(_e3308, _e1027.y, _e1029);
            phi_25549_ = mix(_e3314, max(_e1027.x, 0.045f), _e1029);
        }
        let _e3322 = phi_25550_;
        let _e3324 = phi_25549_;
        let _e3327 = global_24.member_1[2u];
        if (_e3327 > 0.5f) {
            let _e3330 = ((_e420 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e3331 = length(_e3330);
            let _e3334 = global_24.member_4[3u];
            let _e3337 = global_24.member_5[3u];
            let _e3338 = (_e3331 > 1f);
            if _e3338 {
                phi_26149_ = (_e3330 / vec2(_e3331));
            } else {
                phi_26149_ = _e3330;
            }
            let _e3342 = phi_26149_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e3346 = asin(min(length(_e3342), 1f));
                    let _e3348 = asin(clamp(_e3334, 0.05f, 0.95f));
                    let _e3350 = min((_e3346 / _e3348), 1f);
                    let _e3352 = (1f - (_e3350 * _e3350));
                    let _e3358 = atan2(_e3342.y, (_e3342.x + 0.000000001f));
                    let _e3359 = sin(_e3346);
                    let _e3360 = cos(_e3358);
                    let _e3362 = sin(_e3358);
                    let _e3364 = cos(_e3346);
                    let _e3365 = vec3<f32>((_e3359 * _e3360), (_e3359 * _e3362), _e3364);
                    let _e3366 = (1f + ((0.08f * _e3352) * _e3352));
                    let _e3367 = (_e3365 * _e3366);
                    local_90 = _e3367;
                    local_91 = _e3367;
                    local_92 = _e3367;
                    local_93 = _e3367;
                    if (_e3346 >= _e3348) {
                        phi_26150_ = _e3365;
                        break;
                    }
                    phi_26150_ = normalize((_e3365 + ((vec3<f32>((_e3364 * _e3360), (_e3364 * _e3362), -(_e3359)) * (((0.32f * _e3350) * _e3352) / _e3348)) / vec3(_e3366))));
                    break;
                }
            }
            let _e3382 = phi_26150_;
            phi_26151_ = _e3382;
            if _e3338 {
                phi_26151_ = vec3<f32>(_e3382.x, _e3382.y, -(_e3382.z));
            }
            let _e3389 = phi_26151_;
            let _e3390 = global_12;
            let _e3391 = _e3390.xyz;
            if (dot(_e3391, _e3391) < 0.000000000001f) {
                let _e3396 = normalize((cross(_e1418, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_26156_ = _e1418;
                phi_26155_ = _e3396;
                phi_26154_ = cross(_e3396, _e1418);
            } else {
                let _e3398 = normalize(_e3391);
                let _e3401 = (_e1418 - (_e3398 * _e3389.x));
                let _e3402 = length(_e3401);
                let _e3403 = _e3389.yz;
                let _e3407 = (_e3403 / vec2(max(length(_e3403), 0.000001f)));
                if (_e3402 > 0.000001f) {
                    phi_26152_ = (_e3401 / vec3(_e3402));
                } else {
                    phi_26152_ = _e1418;
                }
                let _e3412 = phi_26152_;
                let _e3413 = cross(_e3398, _e3412);
                phi_26156_ = ((_e3412 * _e3407.y) + (_e3413 * _e3407.x));
                phi_26155_ = ((_e3412 * _e3407.x) - (_e3413 * _e3407.y));
                phi_26154_ = _e3398;
            }
            let _e3423 = phi_26156_;
            let _e3425 = phi_26155_;
            let _e3427 = phi_26154_;
            let _e3434 = global_24.member_6[2u];
            let _e3435 = (1.08f - _e3434);
            let _e3436 = (_e3331 < 1f);
            phi_12073_ = _e3436;
            if _e3436 {
                let _e3438 = local_90;
                phi_12073_ = (_e3438.z > _e3435);
            }
            let _e3442 = phi_12073_;
            if _e3442 {
                let _e3444 = refract(-(vec3<f32>(dot(_e1413, _e3427), dot(_e1413, _e3425), dot(_e1413, _e3423))), _e3389, 0.74850297f);
                phi_26160_ = _e3330;
                if (_e3444.z < -0.001f) {
                    let _e3448 = local_91;
                    let _e3454 = local_93;
                    phi_26160_ = (_e3448.xy + (_e3444.xy * ((_e3435 - _e3454.z) / _e3444.z)));
                }
                let _e3461 = phi_26160_;
                let _e3464 = length(_e3461);
                let _e3465 = smoothstep((_e3334 - 0.035f), (_e3334 + 0.015f), _e3464);
                let _e3467 = global_24.member_4;
                let _e3468 = _e3467.xyz;
                let _e3469 = (_e3464 / _e3334);
                let _e3473 = atan2(_e3461.y, (_e3461.x + 0.000000001f));
                let _e3476 = vec2<f32>(cos(_e3473), sin(_e3473));
                let _e3477 = (_e3476 * 26f);
                let _e3481 = vec3<f32>(_e3477.x, _e3477.y, (_e3469 * 2.2f));
                let _e3482 = floor(_e3481);
                let _e3483 = (_e3481 - _e3482);
                let _e3487 = ((_e3483 * _e3483) * (vec3<f32>(3f, 3f, 3f) - (_e3483 * 2f)));
                let _e3489 = bitcast<vec3<u32>>(vec3<i32>(_e3482));
                let _e3498 = ((((_e3489.x * 1597334677u) ^ (_e3489.y * 3812015801u)) ^ (_e3489.z * 2798796415u)) * 1597334677u);
                let _e3507 = bitcast<vec3<u32>>(vec3<i32>((_e3482 + vec3<f32>(1f, 0f, 0f))));
                let _e3516 = ((((_e3507.x * 1597334677u) ^ (_e3507.y * 3812015801u)) ^ (_e3507.z * 2798796415u)) * 1597334677u);
                let _e3527 = bitcast<vec3<u32>>(vec3<i32>((_e3482 + vec3<f32>(0f, 1f, 0f))));
                let _e3536 = ((((_e3527.x * 1597334677u) ^ (_e3527.y * 3812015801u)) ^ (_e3527.z * 2798796415u)) * 1597334677u);
                let _e3545 = bitcast<vec3<u32>>(vec3<i32>((_e3482 + vec3<f32>(1f, 1f, 0f))));
                let _e3554 = ((((_e3545.x * 1597334677u) ^ (_e3545.y * 3812015801u)) ^ (_e3545.z * 2798796415u)) * 1597334677u);
                let _e3566 = bitcast<vec3<u32>>(vec3<i32>((_e3482 + vec3<f32>(0f, 0f, 1f))));
                let _e3575 = ((((_e3566.x * 1597334677u) ^ (_e3566.y * 3812015801u)) ^ (_e3566.z * 2798796415u)) * 1597334677u);
                let _e3584 = bitcast<vec3<u32>>(vec3<i32>((_e3482 + vec3<f32>(1f, 0f, 1f))));
                let _e3593 = ((((_e3584.x * 1597334677u) ^ (_e3584.y * 3812015801u)) ^ (_e3584.z * 2798796415u)) * 1597334677u);
                let _e3603 = bitcast<vec3<u32>>(vec3<i32>((_e3482 + vec3<f32>(0f, 1f, 1f))));
                let _e3612 = ((((_e3603.x * 1597334677u) ^ (_e3603.y * 3812015801u)) ^ (_e3603.z * 2798796415u)) * 1597334677u);
                let _e3621 = bitcast<vec3<u32>>(vec3<i32>((_e3482 + vec3<f32>(1f, 1f, 1f))));
                let _e3630 = ((((_e3621.x * 1597334677u) ^ (_e3621.y * 3812015801u)) ^ (_e3621.z * 2798796415u)) * 1597334677u);
                let _e3642 = (_e3476 * 61f);
                let _e3647 = vec3<f32>(_e3642.x, _e3642.y, ((_e3469 * 4f) + 7f));
                let _e3648 = floor(_e3647);
                let _e3649 = (_e3647 - _e3648);
                let _e3653 = ((_e3649 * _e3649) * (vec3<f32>(3f, 3f, 3f) - (_e3649 * 2f)));
                let _e3655 = bitcast<vec3<u32>>(vec3<i32>(_e3648));
                let _e3664 = ((((_e3655.x * 1597334677u) ^ (_e3655.y * 3812015801u)) ^ (_e3655.z * 2798796415u)) * 1597334677u);
                let _e3673 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(1f, 0f, 0f))));
                let _e3682 = ((((_e3673.x * 1597334677u) ^ (_e3673.y * 3812015801u)) ^ (_e3673.z * 2798796415u)) * 1597334677u);
                let _e3693 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(0f, 1f, 0f))));
                let _e3702 = ((((_e3693.x * 1597334677u) ^ (_e3693.y * 3812015801u)) ^ (_e3693.z * 2798796415u)) * 1597334677u);
                let _e3711 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(1f, 1f, 0f))));
                let _e3720 = ((((_e3711.x * 1597334677u) ^ (_e3711.y * 3812015801u)) ^ (_e3711.z * 2798796415u)) * 1597334677u);
                let _e3732 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(0f, 0f, 1f))));
                let _e3741 = ((((_e3732.x * 1597334677u) ^ (_e3732.y * 3812015801u)) ^ (_e3732.z * 2798796415u)) * 1597334677u);
                let _e3750 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(1f, 0f, 1f))));
                let _e3759 = ((((_e3750.x * 1597334677u) ^ (_e3750.y * 3812015801u)) ^ (_e3750.z * 2798796415u)) * 1597334677u);
                let _e3769 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(0f, 1f, 1f))));
                let _e3778 = ((((_e3769.x * 1597334677u) ^ (_e3769.y * 3812015801u)) ^ (_e3769.z * 2798796415u)) * 1597334677u);
                let _e3787 = bitcast<vec3<u32>>(vec3<i32>((_e3648 + vec3<f32>(1f, 1f, 1f))));
                let _e3796 = ((((_e3787.x * 1597334677u) ^ (_e3787.y * 3812015801u)) ^ (_e3787.z * 2798796415u)) * 1597334677u);
                let _e3809 = (_e3476 * 9f);
                let _e3814 = vec3<f32>(_e3809.x, _e3809.y, ((_e3469 * 7f) + 3f));
                let _e3815 = floor(_e3814);
                let _e3816 = (_e3814 - _e3815);
                let _e3820 = ((_e3816 * _e3816) * (vec3<f32>(3f, 3f, 3f) - (_e3816 * 2f)));
                let _e3822 = bitcast<vec3<u32>>(vec3<i32>(_e3815));
                let _e3831 = ((((_e3822.x * 1597334677u) ^ (_e3822.y * 3812015801u)) ^ (_e3822.z * 2798796415u)) * 1597334677u);
                let _e3840 = bitcast<vec3<u32>>(vec3<i32>((_e3815 + vec3<f32>(1f, 0f, 0f))));
                let _e3849 = ((((_e3840.x * 1597334677u) ^ (_e3840.y * 3812015801u)) ^ (_e3840.z * 2798796415u)) * 1597334677u);
                let _e3860 = bitcast<vec3<u32>>(vec3<i32>((_e3815 + vec3<f32>(0f, 1f, 0f))));
                let _e3869 = ((((_e3860.x * 1597334677u) ^ (_e3860.y * 3812015801u)) ^ (_e3860.z * 2798796415u)) * 1597334677u);
                let _e3878 = bitcast<vec3<u32>>(vec3<i32>((_e3815 + vec3<f32>(1f, 1f, 0f))));
                let _e3887 = ((((_e3878.x * 1597334677u) ^ (_e3878.y * 3812015801u)) ^ (_e3878.z * 2798796415u)) * 1597334677u);
                let _e3899 = bitcast<vec3<u32>>(vec3<i32>((_e3815 + vec3<f32>(0f, 0f, 1f))));
                let _e3908 = ((((_e3899.x * 1597334677u) ^ (_e3899.y * 3812015801u)) ^ (_e3899.z * 2798796415u)) * 1597334677u);
                let _e3917 = bitcast<vec3<u32>>(vec3<i32>((_e3815 + vec3<f32>(1f, 0f, 1f))));
                let _e3926 = ((((_e3917.x * 1597334677u) ^ (_e3917.y * 3812015801u)) ^ (_e3917.z * 2798796415u)) * 1597334677u);
                let _e3936 = bitcast<vec3<u32>>(vec3<i32>((_e3815 + vec3<f32>(0f, 1f, 1f))));
                let _e3945 = ((((_e3936.x * 1597334677u) ^ (_e3936.y * 3812015801u)) ^ (_e3936.z * 2798796415u)) * 1597334677u);
                let _e3954 = bitcast<vec3<u32>>(vec3<i32>((_e3815 + vec3<f32>(1f, 1f, 1f))));
                let _e3963 = ((((_e3954.x * 1597334677u) ^ (_e3954.y * 3812015801u)) ^ (_e3954.z * 2798796415u)) * 1597334677u);
                let _e3993 = global_24.member_6[0u];
                let _e4005 = global_24.member_5;
                let _e4013 = (_e3330 / vec2(max(_e3331, 0.0001f)));
                let _e4014 = (_e4013 * 6f);
                let _e4019 = vec3<f32>(_e4014.x, _e4014.y, ((_e3331 * 2.2f) + 1.7f));
                let _e4020 = floor(_e4019);
                let _e4021 = (_e4019 - _e4020);
                let _e4025 = ((_e4021 * _e4021) * (vec3<f32>(3f, 3f, 3f) - (_e4021 * 2f)));
                let _e4027 = bitcast<vec3<u32>>(vec3<i32>(_e4020));
                let _e4036 = ((((_e4027.x * 1597334677u) ^ (_e4027.y * 3812015801u)) ^ (_e4027.z * 2798796415u)) * 1597334677u);
                let _e4045 = bitcast<vec3<u32>>(vec3<i32>((_e4020 + vec3<f32>(1f, 0f, 0f))));
                let _e4054 = ((((_e4045.x * 1597334677u) ^ (_e4045.y * 3812015801u)) ^ (_e4045.z * 2798796415u)) * 1597334677u);
                let _e4065 = bitcast<vec3<u32>>(vec3<i32>((_e4020 + vec3<f32>(0f, 1f, 0f))));
                let _e4074 = ((((_e4065.x * 1597334677u) ^ (_e4065.y * 3812015801u)) ^ (_e4065.z * 2798796415u)) * 1597334677u);
                let _e4083 = bitcast<vec3<u32>>(vec3<i32>((_e4020 + vec3<f32>(1f, 1f, 0f))));
                let _e4092 = ((((_e4083.x * 1597334677u) ^ (_e4083.y * 3812015801u)) ^ (_e4083.z * 2798796415u)) * 1597334677u);
                let _e4104 = bitcast<vec3<u32>>(vec3<i32>((_e4020 + vec3<f32>(0f, 0f, 1f))));
                let _e4113 = ((((_e4104.x * 1597334677u) ^ (_e4104.y * 3812015801u)) ^ (_e4104.z * 2798796415u)) * 1597334677u);
                let _e4122 = bitcast<vec3<u32>>(vec3<i32>((_e4020 + vec3<f32>(1f, 0f, 1f))));
                let _e4131 = ((((_e4122.x * 1597334677u) ^ (_e4122.y * 3812015801u)) ^ (_e4122.z * 2798796415u)) * 1597334677u);
                let _e4141 = bitcast<vec3<u32>>(vec3<i32>((_e4020 + vec3<f32>(0f, 1f, 1f))));
                let _e4150 = ((((_e4141.x * 1597334677u) ^ (_e4141.y * 3812015801u)) ^ (_e4141.z * 2798796415u)) * 1597334677u);
                let _e4159 = bitcast<vec3<u32>>(vec3<i32>((_e4020 + vec3<f32>(1f, 1f, 1f))));
                let _e4168 = ((((_e4159.x * 1597334677u) ^ (_e4159.y * 3812015801u)) ^ (_e4159.z * 2798796415u)) * 1597334677u);
                let _e4179 = (_e4013 * 15f);
                let _e4184 = vec3<f32>(_e4179.x, _e4179.y, ((_e3331 * 5f) + 9.3f));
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
                let _e4363 = global_24.member_6[1u];
                phi_26167_ = _e3465;
                phi_26165_ = (1f - _e3465);
                phi_26161_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e3468 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e3498 ^ (_e3498 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3516 ^ (_e3516 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3487.x), mix((f32(((_e3536 ^ (_e3536 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3554 ^ (_e3554 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3487.x), _e3487.y), mix(mix((f32(((_e3575 ^ (_e3575 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3593 ^ (_e3593 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3487.x), mix((f32(((_e3612 ^ (_e3612 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3630 ^ (_e3630 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3487.x), _e3487.y), _e3487.z) * 0.65f) + (mix(mix(mix((f32(((_e3664 ^ (_e3664 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3682 ^ (_e3682 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3653.x), mix((f32(((_e3702 ^ (_e3702 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3720 ^ (_e3720 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3653.x), _e3653.y), mix(mix((f32(((_e3741 ^ (_e3741 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3759 ^ (_e3759 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3653.x), mix((f32(((_e3778 ^ (_e3778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3796 ^ (_e3796 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3653.x), _e3653.y), _e3653.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e3831 ^ (_e3831 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3849 ^ (_e3849 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3820.x), mix((f32(((_e3869 ^ (_e3869 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3887 ^ (_e3887 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3820.x), _e3820.y), mix(mix((f32(((_e3908 ^ (_e3908 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3926 ^ (_e3926 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3820.x), mix((f32(((_e3945 ^ (_e3945 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e3963 ^ (_e3963 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e3820.x), _e3820.y), _e3820.z)))), ((_e3468 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e3469 - (_e3337 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e3993 * 0.85f) * smoothstep(0.72f, 1f, _e3469)))), vec3(smoothstep((_e3337 - 0.025f), (_e3337 + 0.025f), _e3469))), (mix((_e4005.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3331)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e4036 ^ (_e4036 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4054 ^ (_e4054 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4025.x), mix((f32(((_e4074 ^ (_e4074 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4092 ^ (_e4092 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4025.x), _e4025.y), mix(mix((f32(((_e4113 ^ (_e4113 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4131 ^ (_e4131 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4025.x), mix((f32(((_e4150 ^ (_e4150 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4168 ^ (_e4168 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4025.x), _e4025.y), _e4025.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e4201 ^ (_e4201 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4219 ^ (_e4219 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4190.x), mix((f32(((_e4239 ^ (_e4239 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4257 ^ (_e4257 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4190.x), _e4190.y), mix(mix((f32(((_e4278 ^ (_e4278 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4296 ^ (_e4296 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4190.x), mix((f32(((_e4315 ^ (_e4315 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4333 ^ (_e4333 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4190.x), _e4190.y), _e4190.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3331))) * smoothstep((_e3334 + 0.08f), 0.95f, _e3331)) * _e4363) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e3993))), vec3(_e3465));
            } else {
                let _e4376 = global_24.member_5;
                let _e4384 = (_e3330 / vec2(max(_e3331, 0.0001f)));
                let _e4385 = (_e4384 * 6f);
                let _e4390 = vec3<f32>(_e4385.x, _e4385.y, ((_e3331 * 2.2f) + 1.7f));
                let _e4391 = floor(_e4390);
                let _e4392 = (_e4390 - _e4391);
                let _e4396 = ((_e4392 * _e4392) * (vec3<f32>(3f, 3f, 3f) - (_e4392 * 2f)));
                let _e4398 = bitcast<vec3<u32>>(vec3<i32>(_e4391));
                let _e4407 = ((((_e4398.x * 1597334677u) ^ (_e4398.y * 3812015801u)) ^ (_e4398.z * 2798796415u)) * 1597334677u);
                let _e4416 = bitcast<vec3<u32>>(vec3<i32>((_e4391 + vec3<f32>(1f, 0f, 0f))));
                let _e4425 = ((((_e4416.x * 1597334677u) ^ (_e4416.y * 3812015801u)) ^ (_e4416.z * 2798796415u)) * 1597334677u);
                let _e4436 = bitcast<vec3<u32>>(vec3<i32>((_e4391 + vec3<f32>(0f, 1f, 0f))));
                let _e4445 = ((((_e4436.x * 1597334677u) ^ (_e4436.y * 3812015801u)) ^ (_e4436.z * 2798796415u)) * 1597334677u);
                let _e4454 = bitcast<vec3<u32>>(vec3<i32>((_e4391 + vec3<f32>(1f, 1f, 0f))));
                let _e4463 = ((((_e4454.x * 1597334677u) ^ (_e4454.y * 3812015801u)) ^ (_e4454.z * 2798796415u)) * 1597334677u);
                let _e4475 = bitcast<vec3<u32>>(vec3<i32>((_e4391 + vec3<f32>(0f, 0f, 1f))));
                let _e4484 = ((((_e4475.x * 1597334677u) ^ (_e4475.y * 3812015801u)) ^ (_e4475.z * 2798796415u)) * 1597334677u);
                let _e4493 = bitcast<vec3<u32>>(vec3<i32>((_e4391 + vec3<f32>(1f, 0f, 1f))));
                let _e4502 = ((((_e4493.x * 1597334677u) ^ (_e4493.y * 3812015801u)) ^ (_e4493.z * 2798796415u)) * 1597334677u);
                let _e4512 = bitcast<vec3<u32>>(vec3<i32>((_e4391 + vec3<f32>(0f, 1f, 1f))));
                let _e4521 = ((((_e4512.x * 1597334677u) ^ (_e4512.y * 3812015801u)) ^ (_e4512.z * 2798796415u)) * 1597334677u);
                let _e4530 = bitcast<vec3<u32>>(vec3<i32>((_e4391 + vec3<f32>(1f, 1f, 1f))));
                let _e4539 = ((((_e4530.x * 1597334677u) ^ (_e4530.y * 3812015801u)) ^ (_e4530.z * 2798796415u)) * 1597334677u);
                let _e4550 = (_e4384 * 15f);
                let _e4555 = vec3<f32>(_e4550.x, _e4550.y, ((_e3331 * 5f) + 9.3f));
                let _e4556 = floor(_e4555);
                let _e4557 = (_e4555 - _e4556);
                let _e4561 = ((_e4557 * _e4557) * (vec3<f32>(3f, 3f, 3f) - (_e4557 * 2f)));
                let _e4563 = bitcast<vec3<u32>>(vec3<i32>(_e4556));
                let _e4572 = ((((_e4563.x * 1597334677u) ^ (_e4563.y * 3812015801u)) ^ (_e4563.z * 2798796415u)) * 1597334677u);
                let _e4581 = bitcast<vec3<u32>>(vec3<i32>((_e4556 + vec3<f32>(1f, 0f, 0f))));
                let _e4590 = ((((_e4581.x * 1597334677u) ^ (_e4581.y * 3812015801u)) ^ (_e4581.z * 2798796415u)) * 1597334677u);
                let _e4601 = bitcast<vec3<u32>>(vec3<i32>((_e4556 + vec3<f32>(0f, 1f, 0f))));
                let _e4610 = ((((_e4601.x * 1597334677u) ^ (_e4601.y * 3812015801u)) ^ (_e4601.z * 2798796415u)) * 1597334677u);
                let _e4619 = bitcast<vec3<u32>>(vec3<i32>((_e4556 + vec3<f32>(1f, 1f, 0f))));
                let _e4628 = ((((_e4619.x * 1597334677u) ^ (_e4619.y * 3812015801u)) ^ (_e4619.z * 2798796415u)) * 1597334677u);
                let _e4640 = bitcast<vec3<u32>>(vec3<i32>((_e4556 + vec3<f32>(0f, 0f, 1f))));
                let _e4649 = ((((_e4640.x * 1597334677u) ^ (_e4640.y * 3812015801u)) ^ (_e4640.z * 2798796415u)) * 1597334677u);
                let _e4658 = bitcast<vec3<u32>>(vec3<i32>((_e4556 + vec3<f32>(1f, 0f, 1f))));
                let _e4667 = ((((_e4658.x * 1597334677u) ^ (_e4658.y * 3812015801u)) ^ (_e4658.z * 2798796415u)) * 1597334677u);
                let _e4677 = bitcast<vec3<u32>>(vec3<i32>((_e4556 + vec3<f32>(0f, 1f, 1f))));
                let _e4686 = ((((_e4677.x * 1597334677u) ^ (_e4677.y * 3812015801u)) ^ (_e4677.z * 2798796415u)) * 1597334677u);
                let _e4695 = bitcast<vec3<u32>>(vec3<i32>((_e4556 + vec3<f32>(1f, 1f, 1f))));
                let _e4704 = ((((_e4695.x * 1597334677u) ^ (_e4695.y * 3812015801u)) ^ (_e4695.z * 2798796415u)) * 1597334677u);
                let _e4734 = global_24.member_6[1u];
                let _e4742 = global_24.member_6[0u];
                phi_26167_ = 1f;
                phi_26165_ = 0f;
                phi_26161_ = (mix((_e4376.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e3331)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e4407 ^ (_e4407 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4425 ^ (_e4425 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4396.x), mix((f32(((_e4445 ^ (_e4445 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4463 ^ (_e4463 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4396.x), _e4396.y), mix(mix((f32(((_e4484 ^ (_e4484 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4502 ^ (_e4502 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4396.x), mix((f32(((_e4521 ^ (_e4521 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4539 ^ (_e4539 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4396.x), _e4396.y), _e4396.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e4572 ^ (_e4572 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4590 ^ (_e4590 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4561.x), mix((f32(((_e4610 ^ (_e4610 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4628 ^ (_e4628 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4561.x), _e4561.y), mix(mix((f32(((_e4649 ^ (_e4649 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4667 ^ (_e4667 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4561.x), mix((f32(((_e4686 ^ (_e4686 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4704 ^ (_e4704 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4561.x), _e4561.y), _e4561.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e3331))) * smoothstep((_e3334 + 0.08f), 0.95f, _e3331)) * _e4734) * 1.4f), 0f, 0.8f))) * (1f - ((_e4742 * 0.35f) * (1f - smoothstep(_e3334, (_e3334 + 0.07f), _e3331)))));
            }
            let _e4751 = phi_26167_;
            let _e4753 = phi_26165_;
            let _e4755 = phi_26161_;
            let _e4772 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e3330.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e3330.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e3330.y))))), 0.2f, _e3338);
            let _e4773 = mix(1f, _e4772, 0.6f);
            let _e4774 = dot(_e1418, _e1407);
            let _e4791 = mix(_e1418, _e3423, vec3(_e4753));
            let _e4793 = reflect(-(_e1413), _e1418);
            let _e4796 = global.member_29[0u];
            let _e4797 = (_e4796 > 0.5f);
            if _e4797 {
                let _e4799 = global.member_29;
                let _e4806 = ((_e4799.z * _e4791.x) - (_e4799.w * _e4791.z));
                let _e4810 = ((_e4799.w * _e4791.x) + (_e4799.z * _e4791.z));
                let _e4814 = (1.092548f * _e4806);
                local_33 = array<f32, 9>(0.282095f, (0.488603f * _e4791.y), (0.488603f * _e4810), (0.488603f * _e4806), (_e4814 * _e4791.y), ((1.092548f * _e4791.y) * _e4810), (0.315392f * (((3f * _e4810) * _e4810) - 1f)), (_e4814 * _e4810), (0.546274f * ((_e4806 * _e4806) - (_e4791.y * _e4791.y))));
                phi_26170_ = vec3<f32>(0f, 0f, 0f);
                phi_26169_ = 0i;
                loop {
                    let _e4829 = phi_26170_;
                    let _e4831 = phi_26169_;
                    local_94 = _e4829;
                    if (_e4831 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e4835 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e4831, 0i)), 0i);
                        let _e4838 = local_33[_e4831];
                        phi_26170_ = (_e4829 + (_e4835.xyz * _e4838));
                        phi_26169_ = (_e4831 + 1i);
                    }
                }
                let _e4843 = local_94;
                let _e4847 = global.member_29[1u];
                let _e4865 = vec2<f32>(((atan2(((_e4799.z * _e4793.x) - (_e4799.w * _e4793.z)), -(((_e4799.w * _e4793.x) + (_e4799.z * _e4793.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4793.y, -1f, 1f)) * 0.31830987f));
                let _e4867 = ((_e4865 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e4868 = floor(_e4867);
                let _e4869 = (_e4867 - _e4868);
                let _e4871 = i32(_e4868.x);
                let _e4873 = i32(_e4868.y);
                phi_26171_ = _e4871;
                if (_e4871 < 0i) {
                    phi_26171_ = (_e4871 + 512i);
                }
                let _e4877 = phi_26171_;
                phi_26172_ = _e4877;
                if (_e4877 >= 512i) {
                    phi_26172_ = (_e4877 - 512i);
                }
                let _e4881 = phi_26172_;
                let _e4882 = (_e4881 + 1i);
                let _e4884 = select(_e4882, 0i, (_e4882 == 512i));
                let _e4886 = min((_e4873 + 1i), 255i);
                let _e4887 = max(_e4873, 0i);
                let _e4889 = textureLoad(global_6, vec2<i32>(_e4881, _e4887), 0i);
                let _e4892 = textureLoad(global_6, vec2<i32>(_e4884, _e4887), 0i);
                let _e4895 = textureLoad(global_6, vec2<i32>(_e4881, _e4886), 0i);
                let _e4898 = textureLoad(global_6, vec2<i32>(_e4884, _e4886), 0i);
                let _e4901 = vec3(_e4869.x);
                let _e4908 = ((_e4865 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e4909 = floor(_e4908);
                let _e4910 = (_e4908 - _e4909);
                let _e4912 = i32(_e4909.x);
                let _e4914 = i32(_e4909.y);
                phi_26178_ = _e4912;
                if (_e4912 < 0i) {
                    phi_26178_ = (_e4912 + 256i);
                }
                let _e4918 = phi_26178_;
                phi_26179_ = _e4918;
                if (_e4918 >= 256i) {
                    phi_26179_ = (_e4918 - 256i);
                }
                let _e4922 = phi_26179_;
                let _e4923 = (_e4922 + 1i);
                let _e4925 = select(_e4923, 0i, (_e4923 == 256i));
                let _e4927 = min((_e4914 + 1i), 127i);
                let _e4928 = max(_e4914, 0i);
                let _e4931 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e4922, _e4928)), 0i);
                let _e4935 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e4925, _e4928)), 0i);
                let _e4939 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e4922, _e4927)), 0i);
                let _e4943 = textureLoad(global_6, (vec2<i32>(0i, 256i) + vec2<i32>(_e4925, _e4927)), 0i);
                let _e4946 = vec3(_e4910.x);
                phi_26192_ = (mix(mix(mix(_e4889.xyz, _e4892.xyz, _e4901), mix(_e4895.xyz, _e4898.xyz, _e4901), vec3(_e4869.y)), mix(mix(_e4931.xyz, _e4935.xyz, _e4946), mix(_e4939.xyz, _e4943.xyz, _e4946), vec3(_e4910.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e4847);
                phi_26185_ = (max(_e4843, vec3<f32>(0f, 0f, 0f)) * _e4847);
            } else {
                let _e4955 = global.member_9;
                let _e4956 = _e4955.xyz;
                let _e4958 = global.member_8;
                let _e4959 = _e4958.xyz;
                let _e4967 = global.member_8[3u];
                let _e4968 = (mix(_e4956, _e4959, vec3(((_e4791.y * 0.5f) + 0.5f))) * _e4967);
                phi_26192_ = mix((mix(_e4956, _e4959, vec3(((_e4793.y * 0.5f) + 0.5f))) * _e4967), _e4968, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_26185_ = _e4968;
            }
            let _e4977 = phi_26192_;
            let _e4979 = phi_26185_;
            let _e4982 = ((((vec3(((max(((dot(_e3423, _e1407) * 0.65f) + (_e4774 * 0.35f)), 0f) * _e4753) + (max(((_e4774 + 0.3f) * 0.7692308f), 0f) * _e4751))) * _e2205) * _e2196) * _e4773) + ((_e4979 * _e2292) * _e4772));
            let _e4984 = max(dot(_e1418, _e1413), 0.0001f);
            let _e4985 = clamp(_e4774, 0f, 1f);
            let _e4993 = clamp(dot(_e1418, _e1415), 0f, 1f);
            let _e4996 = (((_e4993 * _e4993) * -0.999976f) + 1f);
            let _e5002 = sqrt((((_e4984 * _e4984) * 0.999976f) + 0.00002401f));
            let _e5018 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1413, _e1415), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e4996) * _e4996) * max(((_e4985 * _e5002) + (_e4984 * sqrt((((_e4985 * _e4985) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e4985) * _e2205) * _e2196) * _e4773);
            let _e5021 = global.member_13[3u];
            phi_26218_ = _e4982;
            phi_26204_ = _e5018;
            if (_e5021 > 0.5f) {
                let _e5024 = global.member_11;
                let _e5029 = global.member_11[3u];
                let _e5031 = global_3;
                let _e5034 = global.member_12;
                let _e5039 = global.member_13;
                let _e5042 = clamp(floor((_e5031.xy * _e5034.xy)), vec2<f32>(0f, 0f), (_e5039.xy - vec2<f32>(1f, 1f)));
                let _e5047 = global.member_12[2u];
                let _e5051 = global.member_12[3u];
                let _e5056 = global.member_13[2u];
                let _e5061 = global.member_13[1u];
                let _e5067 = global.member_13[0u];
                let _e5071 = u32(((((clamp(floor(((log2(max((dot(_e5024.xyz, _e1411) + _e5029), 0.000001f)) * _e5047) + _e5051)), 0f, (_e5056 - 1f)) * _e5061) + _e5042.y) * _e5067) + _e5042.x));
                let _e5078 = global_22.member[(_e5071 >> bitcast<u32>(2i))][(_e5071 & 3u)];
                let _e5079 = (_e5078 & 65535u);
                phi_26219_ = _e4982;
                phi_26205_ = _e5018;
                phi_26201_ = _e5079;
                loop {
                    let _e5083 = phi_26219_;
                    let _e5085 = phi_26205_;
                    let _e5087 = phi_26201_;
                    local_148 = _e5083;
                    local_149 = _e5085;
                    if (_e5087 < (_e5079 + (_e5078 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5090 = (_e5087 / 3u);
                        let _e5097 = global_23.member[(_e5090 >> bitcast<u32>(2i))][(_e5090 & 3u)];
                        let _e5103 = ((_e5097 >> bitcast<u32>(((_e5087 - (_e5090 * 3u)) * 10u))) & 1023u);
                        let _e5106 = global_18.member[_e5103];
                        let _e5108 = (_e5106.xyz - _e1411);
                        let _e5109 = dot(_e5108, _e5108);
                        let _e5111 = (_e5109 * _e5106.w);
                        let _e5114 = clamp((1f - (_e5111 * _e5111)), 0f, 1f);
                        let _e5117 = (_e5108 * inverseSqrt(max(_e5109, 0.00000001f)));
                        let _e5120 = global_20.member[_e5103];
                        let _e5123 = global_21.member[_e5103];
                        let _e5131 = clamp(((dot(-(_e5117), _e5123.xyz) * _e5120.w) + _e5123.w), 0f, 1f);
                        let _e5139 = ((_e5120.xyz * ((((_e5114 * _e5114) * _e5131) * _e5131) / max(_e5109, 0.0001f))) * _e4773);
                        let _e5140 = dot(_e1418, _e5117);
                        let _e5156 = normalize((_e5117 + _e1413));
                        let _e5157 = clamp(_e5140, 0f, 1f);
                        let _e5165 = clamp(dot(_e1418, _e5156), 0f, 1f);
                        let _e5168 = (((_e5165 * _e5165) * -0.999976f) + 1f);
                        phi_26219_ = (_e5083 + (vec3(((max(((dot(_e3423, _e5117) * 0.65f) + (_e5140 * 0.35f)), 0f) * _e4753) + (max(((_e5140 + 0.3f) * 0.7692308f), 0f) * _e4751))) * _e5139));
                        phi_26205_ = (_e5085 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1413, _e5156), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e5168) * _e5168) * max(((_e5157 * _e5002) + (_e4984 * sqrt((((_e5157 * _e5157) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e5157) * _e5139));
                        phi_26201_ = (_e5087 + bitcast<u32>(1i));
                    }
                }
                let _e9375 = local_148;
                phi_26218_ = _e9375;
                let _e9378 = local_149;
                phi_26204_ = _e9378;
            }
            let _e5189 = phi_26218_;
            let _e5191 = phi_26204_;
            if _e4797 {
                let _e5196 = textureSample(global_8, global_9, (((vec2<f32>(_e4984, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_26202_ = _e5196.xy;
            } else {
                phi_26202_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e4984))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e5206 = phi_26202_;
            let _e5211 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e5206.x) + vec3(_e5206.y));
            let _e5215 = (_e5191 + ((_e5211 * _e4977) * mix(1f, _e4772, 0.7f)));
            phi_26576_ = _e5215;
            phi_26400_ = ((((_e4755 * _e2198) * _e5189) * (vec3<f32>(1f, 1f, 1f) - _e5211)) + _e5215);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5223 = global_24.member_3[1u];
                    let _e5226 = global_24.member_3[0u];
                    if ((_e5226 <= 0f) || (_e5223 <= 0f)) {
                        phi_25551_ = _e1403;
                        break;
                    }
                    let _e5230 = global_13;
                    let _e5231 = dpdx(_e5230);
                    let _e5232 = dpdy(_e5230);
                    let _e5236 = (max(length(_e5231), length(_e5232)) * _e5223);
                    let _e5238 = (1f - smoothstep(0.25f, 0.7f, _e5236));
                    if (_e5238 <= 0f) {
                        phi_25551_ = _e1403;
                        break;
                    }
                    let _e5240 = (_e5230 * _e5223);
                    let _e5241 = floor(_e5240);
                    let _e5242 = (_e5240 - _e5241);
                    let _e5246 = ((_e5242 * _e5242) * (vec3<f32>(3f, 3f, 3f) - (_e5242 * 2f)));
                    let _e5251 = bitcast<vec3<u32>>(vec3<i32>(_e5241));
                    let _e5260 = ((((_e5251.x * 1597334677u) ^ (_e5251.y * 3812015801u)) ^ (_e5251.z * 2798796415u)) * 1597334677u);
                    let _e5265 = f32(((_e5260 ^ (_e5260 >> bitcast<u32>(16i))) & 65535u));
                    let _e5266 = (_e5265 * 0.000015259022f);
                    let _e5269 = bitcast<vec3<u32>>(vec3<i32>((_e5241 + vec3<f32>(1f, 0f, 0f))));
                    let _e5278 = ((((_e5269.x * 1597334677u) ^ (_e5269.y * 3812015801u)) ^ (_e5269.z * 2798796415u)) * 1597334677u);
                    let _e5284 = (f32(((_e5278 ^ (_e5278 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5287 = bitcast<vec3<u32>>(vec3<i32>((_e5241 + vec3<f32>(0f, 1f, 0f))));
                    let _e5296 = ((((_e5287.x * 1597334677u) ^ (_e5287.y * 3812015801u)) ^ (_e5287.z * 2798796415u)) * 1597334677u);
                    let _e5302 = (f32(((_e5296 ^ (_e5296 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5305 = bitcast<vec3<u32>>(vec3<i32>((_e5241 + vec3<f32>(1f, 1f, 0f))));
                    let _e5314 = ((((_e5305.x * 1597334677u) ^ (_e5305.y * 3812015801u)) ^ (_e5305.z * 2798796415u)) * 1597334677u);
                    let _e5320 = (f32(((_e5314 ^ (_e5314 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5323 = bitcast<vec3<u32>>(vec3<i32>((_e5241 + vec3<f32>(0f, 0f, 1f))));
                    let _e5332 = ((((_e5323.x * 1597334677u) ^ (_e5323.y * 3812015801u)) ^ (_e5323.z * 2798796415u)) * 1597334677u);
                    let _e5338 = (f32(((_e5332 ^ (_e5332 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5341 = bitcast<vec3<u32>>(vec3<i32>((_e5241 + vec3<f32>(1f, 0f, 1f))));
                    let _e5350 = ((((_e5341.x * 1597334677u) ^ (_e5341.y * 3812015801u)) ^ (_e5341.z * 2798796415u)) * 1597334677u);
                    let _e5356 = (f32(((_e5350 ^ (_e5350 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5359 = bitcast<vec3<u32>>(vec3<i32>((_e5241 + vec3<f32>(0f, 1f, 1f))));
                    let _e5368 = ((((_e5359.x * 1597334677u) ^ (_e5359.y * 3812015801u)) ^ (_e5359.z * 2798796415u)) * 1597334677u);
                    let _e5374 = (f32(((_e5368 ^ (_e5368 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5377 = bitcast<vec3<u32>>(vec3<i32>((_e5241 + vec3<f32>(1f, 1f, 1f))));
                    let _e5386 = ((((_e5377.x * 1597334677u) ^ (_e5377.y * 3812015801u)) ^ (_e5377.z * 2798796415u)) * 1597334677u);
                    let _e5393 = (_e5284 - _e5266);
                    let _e5394 = (_e5302 - _e5266);
                    let _e5395 = (_e5338 - _e5266);
                    let _e5396 = (_e5266 - _e5284);
                    let _e5398 = ((_e5396 - _e5302) + _e5320);
                    let _e5401 = (((_e5266 - _e5302) - _e5338) + _e5374);
                    let _e5403 = ((_e5396 - _e5338) + _e5356);
                    let _e5411 = ((((((((_e5265 * -0.000015259022f) + _e5284) + _e5302) - _e5320) + _e5338) - _e5356) - _e5374) + (f32(((_e5386 ^ (_e5386 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5421 = (_e5398 * _e5246.x);
                    let _e5424 = (_e5401 * _e5246.y);
                    let _e5427 = (_e5403 * _e5246.z);
                    let _e5431 = ((_e5411 * _e5246.x) * _e5246.y);
                    let _e5433 = (((((((_e5266 + (_e5393 * _e5246.x)) + (_e5394 * _e5246.y)) + (_e5395 * _e5246.z)) + (_e5421 * _e5246.y)) + (_e5424 * _e5246.z)) + (_e5427 * _e5246.x)) + (_e5431 * _e5246.z));
                    let _e5451 = (((_e5242 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e5242)) * vec3<f32>((((_e5393 + (_e5398 * _e5246.y)) + _e5427) + ((_e5411 * _e5246.y) * _e5246.z)), (((_e5394 + (_e5401 * _e5246.z)) + _e5421) + ((_e5411 * _e5246.z) * _e5246.x)), (((_e5395 + (_e5403 * _e5246.x)) + _e5424) + _e5431)));
                    let _e5456 = (1f - _e5433);
                    let _e5463 = ((_e5240 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e5464 = floor(_e5463);
                    let _e5465 = (_e5463 - _e5464);
                    let _e5469 = ((_e5465 * _e5465) * (vec3<f32>(3f, 3f, 3f) - (_e5465 * 2f)));
                    let _e5474 = bitcast<vec3<u32>>(vec3<i32>(_e5464));
                    let _e5483 = ((((_e5474.x * 1597334677u) ^ (_e5474.y * 3812015801u)) ^ (_e5474.z * 2798796415u)) * 1597334677u);
                    let _e5488 = f32(((_e5483 ^ (_e5483 >> bitcast<u32>(16i))) & 65535u));
                    let _e5489 = (_e5488 * 0.000015259022f);
                    let _e5492 = bitcast<vec3<u32>>(vec3<i32>((_e5464 + vec3<f32>(1f, 0f, 0f))));
                    let _e5501 = ((((_e5492.x * 1597334677u) ^ (_e5492.y * 3812015801u)) ^ (_e5492.z * 2798796415u)) * 1597334677u);
                    let _e5507 = (f32(((_e5501 ^ (_e5501 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5510 = bitcast<vec3<u32>>(vec3<i32>((_e5464 + vec3<f32>(0f, 1f, 0f))));
                    let _e5519 = ((((_e5510.x * 1597334677u) ^ (_e5510.y * 3812015801u)) ^ (_e5510.z * 2798796415u)) * 1597334677u);
                    let _e5525 = (f32(((_e5519 ^ (_e5519 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5528 = bitcast<vec3<u32>>(vec3<i32>((_e5464 + vec3<f32>(1f, 1f, 0f))));
                    let _e5537 = ((((_e5528.x * 1597334677u) ^ (_e5528.y * 3812015801u)) ^ (_e5528.z * 2798796415u)) * 1597334677u);
                    let _e5543 = (f32(((_e5537 ^ (_e5537 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5546 = bitcast<vec3<u32>>(vec3<i32>((_e5464 + vec3<f32>(0f, 0f, 1f))));
                    let _e5555 = ((((_e5546.x * 1597334677u) ^ (_e5546.y * 3812015801u)) ^ (_e5546.z * 2798796415u)) * 1597334677u);
                    let _e5561 = (f32(((_e5555 ^ (_e5555 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5564 = bitcast<vec3<u32>>(vec3<i32>((_e5464 + vec3<f32>(1f, 0f, 1f))));
                    let _e5573 = ((((_e5564.x * 1597334677u) ^ (_e5564.y * 3812015801u)) ^ (_e5564.z * 2798796415u)) * 1597334677u);
                    let _e5579 = (f32(((_e5573 ^ (_e5573 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5582 = bitcast<vec3<u32>>(vec3<i32>((_e5464 + vec3<f32>(0f, 1f, 1f))));
                    let _e5591 = ((((_e5582.x * 1597334677u) ^ (_e5582.y * 3812015801u)) ^ (_e5582.z * 2798796415u)) * 1597334677u);
                    let _e5597 = (f32(((_e5591 ^ (_e5591 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e5600 = bitcast<vec3<u32>>(vec3<i32>((_e5464 + vec3<f32>(1f, 1f, 1f))));
                    let _e5609 = ((((_e5600.x * 1597334677u) ^ (_e5600.y * 3812015801u)) ^ (_e5600.z * 2798796415u)) * 1597334677u);
                    let _e5619 = (_e5489 - _e5507);
                    let _e5621 = ((_e5619 - _e5525) + _e5543);
                    let _e5624 = (((_e5489 - _e5525) - _e5561) + _e5597);
                    let _e5626 = ((_e5619 - _e5561) + _e5579);
                    let _e5634 = ((((((((_e5488 * -0.000015259022f) + _e5507) + _e5525) - _e5543) + _e5561) - _e5579) - _e5597) + (f32(((_e5609 ^ (_e5609 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e5660 = (((_e5465 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e5465)) * vec3<f32>(((((_e5507 - _e5489) + (_e5621 * _e5469.y)) + (_e5626 * _e5469.z)) + ((_e5634 * _e5469.y) * _e5469.z)), ((((_e5525 - _e5489) + (_e5624 * _e5469.z)) + (_e5621 * _e5469.x)) + ((_e5634 * _e5469.z) * _e5469.x)), ((((_e5561 - _e5489) + (_e5626 * _e5469.x)) + (_e5624 * _e5469.y)) + ((_e5634 * _e5469.x) * _e5469.y))));
                    let _e5674 = (((vec4<f32>(_e5433, _e5451.x, _e5451.y, _e5451.z).yzw * (((4f * _e5456) * _e5456) * _e5456)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e5660.x, _e5660.y, _e5660.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e5236 * 2.9f))))) * ((0.25f * _e5226) * _e5238));
                    let _e5677 = dpdx(_e1411);
                    let _e5678 = dpdy(_e1411);
                    let _e5679 = cross(_e5678, _e1403);
                    let _e5681 = dot(_e5677, _e5679);
                    let _e5682 = abs(_e5681);
                    if (_e5682 < 0.00000000000000000001f) {
                        phi_25551_ = _e1403;
                        break;
                    }
                    phi_25551_ = normalize(((_e1403 * _e5682) - (((_e5679 * dot(_e5674, _e5231)) + (cross(_e1403, _e5677) * dot(_e5674, _e5232))) * sign(_e5681))));
                    break;
                }
            }
            let _e5693 = phi_25551_;
            let _e5695 = max(dot(_e5693, _e1413), 0.0001f);
            let _e5699 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2198, vec3(_e3322));
            let _e5702 = global_24.member[3u];
            let _e5704 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e5702), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e5705 = (_e5702 > 0f);
            phi_15960_ = _e5705;
            if _e5705 {
                let _e5708 = global_24.member_1[0u];
                phi_15960_ = (_e5708 > 0f);
            }
            let _e5711 = phi_15960_;
            let _e5714 = global_24.member_1[3u];
            let _e5716 = (_e5711 && (_e5714 <= 0.5f));
            if _e5711 {
                let _e5719 = global_24.member_1[1u];
                phi_25552_ = _e5719;
            } else {
                phi_25552_ = 0f;
            }
            let _e5721 = phi_25552_;
            let _e5722 = (_e5721 > 0f);
            phi_25553_ = 0f;
            if (_e5716 || _e5722) {
                let _e5724 = fwidth(_e1418);
                let _e5726 = fwidth(_e1411);
                phi_25553_ = clamp((length(_e5724) / max(length(_e5726), 0.0000001f)), 0f, 400f);
            }
            let _e5732 = phi_25553_;
            let _e5733 = max(_e5732, 2f);
            if _e5716 {
                let _e5735 = global_24.member;
                let _e5739 = global_24.member_1[0u];
                phi_25554_ = 0i;
                loop {
                    let _e5744 = phi_25554_;
                    if (_e5744 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5748 = (((_e5735.xyz * (_e5739 * 0.5f)) * _e5732) * select(1.72f, 0.52f, (_e5744 == 0i)));
                        let _e5749 = (_e5748 * 1.3556262f);
                        local_3[_e5744] = cos(_e5749);
                        local_2[_e5744] = sin(_e5749);
                        let _e5754 = (_e5748 * 2.85697f);
                        local_1[_e5744] = cos(_e5754);
                        local[_e5744] = sin(_e5754);
                        phi_25554_ = (_e5744 + 1i);
                    }
                }
            }
            if _e5716 {
                phi_25560_ = normalize(mix(_e5693, _e1418, vec3(_e5704.x)));
            } else {
                phi_25560_ = _e5693;
            }
            let _e5765 = phi_25560_;
            if _e5716 {
                phi_25562_ = normalize(mix(_e5693, _e1418, vec3((_e5704.y * 0.6f))));
            } else {
                phi_25562_ = _e5693;
            }
            let _e5772 = phi_25562_;
            if _e5716 {
                phi_25564_ = normalize(mix(_e5693, _e1418, vec3((_e5704.z * 0.4f))));
            } else {
                phi_25564_ = _e5693;
            }
            let _e5779 = phi_25564_;
            let _e5781 = dot(_e5772, _e1407);
            let _e5783 = vec3<f32>(dot(_e5765, _e1407), _e5781, dot(_e5779, _e1407));
            if _e5716 {
                let _e5784 = clamp(_e5783, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e5788 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e5784 * _e5784)), vec3<f32>(0f, 0f, 0f)));
                phi_25566_ = vec3<f32>(0f, 0f, 0f);
                phi_25565_ = 0i;
                loop {
                    let _e5790 = phi_25566_;
                    let _e5792 = phi_25565_;
                    local_95 = _e5790;
                    if (_e5792 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e5797 = local_3[_e5792];
                        let _e5800 = local_2[_e5792];
                        let _e5804 = local_3[_e5792];
                        let _e5806 = local_2[_e5792];
                        let _e5814 = local_1[_e5792];
                        let _e5817 = local[_e5792];
                        let _e5821 = local_1[_e5792];
                        let _e5823 = local[_e5792];
                        phi_25566_ = (_e5790 + ((((max(_e5784, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e5784 * _e5797) - (_e5788 * _e5800)), vec3<f32>(0f, 0f, 0f)) + max(((_e5784 * _e5804) + (_e5788 * _e5806)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e5784 * _e5814) - (_e5788 * _e5817)), vec3<f32>(0f, 0f, 0f)) + max(((_e5784 * _e5821) + (_e5788 * _e5823)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e5792 == 0i))));
                        phi_25565_ = (_e5792 + 1i);
                    }
                }
                let _e5837 = local_95;
                phi_25567_ = mix(max(_e5783, vec3<f32>(0f, 0f, 0f)), _e5837, _e5704);
            } else {
                phi_25567_ = vec3(max(_e5781, 0f));
            }
            let _e5842 = phi_25567_;
            let _e5844 = ((_e5842 * _e2205) * _e2196);
            switch bitcast<i32>(0u) {
                default: {
                    let _e5847 = clamp(dot(_e5693, _e1407), 0f, 1f);
                    if (_e5847 <= 0f) {
                        phi_25574_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e5850 = clamp(dot(_e5693, _e1415), 0f, 1f);
                    let _e5860 = global_24.member_2[0u];
                    let _e5862 = clamp((_e3324 * _e5860), 0.045f, 1f);
                    let _e5863 = (_e5862 * _e5862);
                    let _e5864 = (_e5863 * _e5863);
                    let _e5865 = (_e5850 * _e5850);
                    let _e5868 = ((_e5865 * (_e5864 - 1f)) + 1f);
                    let _e5872 = (_e5695 * _e5695);
                    let _e5873 = (1f - _e5864);
                    let _e5878 = (_e5847 * _e5847);
                    let _e5886 = ((_e5864 / ((3.1415927f * _e5868) * _e5868)) * (0.5f / max(((_e5847 * sqrt(((_e5872 * _e5873) + _e5864))) + (_e5695 * sqrt(((_e5878 * _e5873) + _e5864)))), 0.00001f)));
                    let _e5889 = global_24.member_2[3u];
                    phi_25573_ = _e5886;
                    if (_e5889 > 0.5f) {
                        let _e5893 = global_24.member_2[1u];
                        let _e5895 = clamp((_e3324 * _e5893), 0.045f, 1f);
                        let _e5896 = (_e5895 * _e5895);
                        let _e5897 = (_e5896 * _e5896);
                        let _e5900 = ((_e5865 * (_e5897 - 1f)) + 1f);
                        let _e5904 = (1f - _e5897);
                        let _e5919 = global_24.member_2[2u];
                        phi_25573_ = mix(_e5886, ((_e5897 / ((3.1415927f * _e5900) * _e5900)) * (0.5f / max(((_e5847 * sqrt(((_e5872 * _e5904) + _e5897))) + (_e5695 * sqrt(((_e5878 * _e5904) + _e5897)))), 0.00001f))), _e5919);
                    }
                    let _e5922 = phi_25573_;
                    phi_25574_ = ((_e5699 + ((vec3<f32>(1f, 1f, 1f) - _e5699) * pow((1f - clamp(dot(_e1413, _e1415), 0f, 1f)), 5f))) * ((_e5922 * 3.1415927f) * _e5847));
                    break;
                }
            }
            let _e5927 = phi_25574_;
            let _e5929 = ((_e5927 * _e2205) * _e2196);
            phi_16089_ = _e5722;
            if _e5722 {
                phi_16089_ = (dot(_e1418, _e1407) < 0.1f);
            }
            let _e5933 = phi_16089_;
            phi_16095_ = _e5933;
            if _e5933 {
                phi_16095_ = (_e2204 > 0f);
            }
            let _e5936 = phi_16095_;
            phi_25757_ = _e5844;
            if _e5936 {
                if _e1421 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e5940 = global.member_21[0u];
                            let _e5941 = i32(_e5940);
                            if ((_e1424 < 0.5f) || (_e5941 == 0i)) {
                                let _e5948 = global_24.member_1[1u];
                                let _e5951 = ((1200f / _e5733) / (0.6f + (6f * _e5948)));
                                let _e5953 = (-(_e5951) * _e5951);
                                phi_25654_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e5953 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e5953 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e5953 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e5953 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e5953 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e5953 * 0.13495277f))));
                                break;
                            }
                            let _e5978 = global.member_20;
                            let _e5983 = global.member_20[3u];
                            let _e5984 = (dot(_e5978.xyz, _e1411) + _e5983);
                            phi_25579_ = 0i;
                            loop {
                                let _e5986 = phi_25579_;
                                local_96 = _e5986;
                                local_97 = _e5986;
                                local_98 = _e5986;
                                local_99 = _e5986;
                                local_100 = _e5986;
                                local_106 = _e5986;
                                local_107 = _e5986;
                                let _e5988 = (_e5986 < (_e5941 - 1i));
                                phi_17780_ = _e5988;
                                if _e5988 {
                                    let _e5991 = global.member_16[_e5986];
                                    phi_17780_ = (_e5984 > _e5991);
                                }
                                let _e5994 = phi_17780_;
                                if _e5994 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_25579_ = (_e5986 + 1i);
                                }
                            }
                            let _e5998 = local_96;
                            let _e6000 = global.member_16[_e5998];
                            if (_e5984 > _e6000) {
                                let _e6005 = global_24.member_1[1u];
                                let _e6008 = ((1200f / _e5733) / (0.6f + (6f * _e6005)));
                                let _e6010 = (-(_e6008) * _e6008);
                                phi_25654_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6010 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6010 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6010 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6010 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6010 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6010 * 0.13495277f))));
                                break;
                            }
                            let _e6036 = local_97;
                            let _e6038 = global.member_18[_e6036];
                            let _e6042 = (_e1411 - (_e1418 * max((_e6038 * 2f), 0.004f)));
                            let _e6044 = (_e6042 + (_e1407 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e6048 = local_98;
                                    let _e6050 = global.member_14[_e6048];
                                    let _e6055 = (_e6050 * vec4<f32>(_e6044.x, _e6044.y, _e6044.z, 1f));
                                    let _e6057 = (_e6055.x < 0f);
                                    phi_17969_ = _e6057;
                                    local_105 = _e6050;
                                    local_108 = _e6050;
                                    local_109 = _e6050;
                                    local_110 = _e6050;
                                    if !(_e6057) {
                                        phi_17969_ = (_e6055.x > 1f);
                                    }
                                    let _e6061 = phi_17969_;
                                    phi_17976_ = _e6061;
                                    if !(_e6061) {
                                        phi_17976_ = (_e6055.y < 0f);
                                    }
                                    let _e6066 = phi_17976_;
                                    phi_17983_ = _e6066;
                                    if !(_e6066) {
                                        phi_17983_ = (_e6055.y > 1f);
                                    }
                                    let _e6071 = phi_17983_;
                                    if _e6071 {
                                        phi_25598_ = 1f;
                                        break;
                                    }
                                    let _e6073 = local_99;
                                    let _e6077 = local_100;
                                    let _e6083 = global.member_23;
                                    let _e6084 = _e6083.xy;
                                    let _e6085 = (vec2<f32>(f32((_e6073 & 1i)), f32((_e6077 >> bitcast<u32>(1i)))) * _e6084);
                                    let _e6087 = min(_e6055.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6091 = global.member_25[2u];
                                            local_101 = _e6091;
                                            if (_e6091 <= 0f) {
                                                let _e6095 = global.member_22[2u];
                                                phi_25581_ = _e6095;
                                                break;
                                            }
                                            let _e6098 = global.member_14[0i];
                                            let _e6118 = global.member_25[3u];
                                            phi_25581_ = max((_e6118 * (length(vec3<f32>(_e6050[0].x, _e6050[1].x, _e6050[2].x)) / length(vec3<f32>(_e6098[0].x, _e6098[1].x, _e6098[2].x)))), min(_e6118, 1f));
                                            break;
                                        }
                                    }
                                    let _e6123 = phi_25581_;
                                    let _e6126 = (_e6085 + (_e6055.xy * _e6084));
                                    let _e6128 = global.member_22;
                                    let _e6129 = _e6128.xy;
                                    let _e6130 = (_e6129 * 0.5f);
                                    let _e6131 = (_e6085 + _e6130);
                                    let _e6133 = ((_e6085 + _e6084) - _e6130);
                                    let _e6138 = vec4<f32>(_e6131.x, _e6131.y, _e6133.x, _e6133.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6141 = local_101;
                                            let _e6142 = i32(_e6141);
                                            if (_e6142 > 0i) {
                                                let _e6145 = global_3;
                                                let _e6149 = global.member_10[3u];
                                                let _e6157 = (fract((52.982918f * fract(dot((_e6145.xy + vec2((5.588238f * _e6149))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25597_ = vec2<f32>(cos(_e6157), sin(_e6157));
                                                phi_25595_ = 0f;
                                                phi_25594_ = 0f;
                                                phi_25593_ = 0i;
                                                loop {
                                                    let _e6164 = phi_25597_;
                                                    let _e6166 = phi_25595_;
                                                    let _e6168 = phi_25594_;
                                                    let _e6170 = phi_25593_;
                                                    local_102 = _e6168;
                                                    local_103 = _e6166;
                                                    if (_e6170 < _e6142) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e6174 = ((f32(_e6170) + 0.5f) * (1f / f32(_e6142)));
                                                        let _e6178 = (1f - (0.5f * _e6174));
                                                        let _e6183 = clamp((_e6126 + ((_e6164 * sqrt(_e6174)) * (_e6129 * _e6123))), _e6138.xy, _e6138.zw);
                                                        let _e6188 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6183.x, _e6183.y, _e6087).xy, _e6087);
                                                        phi_25597_ = vec2<f32>(((_e6164.x * -0.7373688f) - (_e6164.y * 0.6754903f)), ((_e6164.x * 0.6754903f) + (_e6164.y * -0.7373688f)));
                                                        phi_25595_ = (_e6166 + _e6178);
                                                        phi_25594_ = (_e6168 + (_e6178 * _e6188));
                                                        phi_25593_ = (_e6170 + 1i);
                                                    }
                                                }
                                                let _e6203 = local_102;
                                                let _e6205 = local_103;
                                                phi_25596_ = (_e6203 / _e6205);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6210 = global.member_22[2u];
                                                    let _e6211 = i32(_e6210);
                                                    if (_e6211 <= 0i) {
                                                        let _e6215 = clamp(_e6126, _e6138.xy, _e6138.zw);
                                                        let _e6220 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6215.x, _e6215.y, _e6087).xy, _e6087);
                                                        phi_25592_ = _e6220;
                                                        break;
                                                    }
                                                    let _e6222 = ((_e6126 / _e6129) + vec2<f32>(0.5f, 0.5f));
                                                    let _e6223 = floor(_e6222);
                                                    let _e6224 = (_e6222 - _e6223);
                                                    let _e6226 = (_e6211 == 1i);
                                                    if _e6226 {
                                                        let _e6227 = (_e6224 * 2f);
                                                        local_29[0i] = (vec2<f32>(3f, 3f) - _e6227);
                                                        local_29[1i] = (vec2<f32>(1f, 1f) + _e6227);
                                                        let _e6233 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(2f, 2f) - _e6224) / _e6233) - vec2<f32>(1f, 1f));
                                                        let _e6237 = local_29[1i];
                                                        local_30[1i] = ((_e6224 / _e6237) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e6241 = (_e6224 * 3f);
                                                        local_29[0i] = (vec2<f32>(4f, 4f) - _e6241);
                                                        local_29[1i] = vec2<f32>(7f, 7f);
                                                        local_29[2i] = (vec2<f32>(1f, 1f) + _e6241);
                                                        let _e6249 = local_29[0i];
                                                        local_30[0i] = (((vec2<f32>(3f, 3f) - (_e6224 * 2f)) / _e6249) - vec2<f32>(2f, 2f));
                                                        let _e6254 = local_29[1i];
                                                        local_30[1i] = ((vec2<f32>(3f, 3f) + _e6224) / _e6254);
                                                        let _e6257 = local_29[2i];
                                                        local_30[2i] = ((_e6224 / _e6257) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e6262 = select(3i, 2i, _e6226);
                                                    phi_25585_ = 0f;
                                                    phi_25582_ = 0i;
                                                    loop {
                                                        let _e6264 = phi_25585_;
                                                        let _e6266 = phi_25582_;
                                                        local_104 = _e6264;
                                                        if (_e6266 < _e6262) {
                                                            phi_25591_ = _e6264;
                                                            phi_25588_ = 0i;
                                                            loop {
                                                                let _e6269 = phi_25591_;
                                                                let _e6271 = phi_25588_;
                                                                local_150 = _e6269;
                                                                if (_e6271 < _e6262) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e6275 = local_30[_e6271][0u];
                                                                    let _e6278 = local_30[_e6266][1u];
                                                                    let _e6284 = clamp((_e6129 * ((_e6223 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6275, _e6278))), _e6138.xy, _e6138.zw);
                                                                    let _e6287 = local_29[_e6271][0u];
                                                                    let _e6290 = local_29[_e6266][1u];
                                                                    let _e6296 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6284.x, _e6284.y, _e6087).xy, _e6087);
                                                                    phi_25591_ = (_e6269 + ((_e6287 * _e6290) * _e6296));
                                                                    phi_25588_ = (_e6271 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9416 = local_150;
                                                            phi_25585_ = _e9416;
                                                            phi_25582_ = (_e6266 + 1i);
                                                        }
                                                    }
                                                    let _e6302 = local_104;
                                                    phi_25592_ = (_e6302 * select(0.0069444445f, 0.0625f, _e6226));
                                                    break;
                                                }
                                            }
                                            let _e6305 = phi_25592_;
                                            phi_25596_ = _e6305;
                                            break;
                                        }
                                    }
                                    let _e6307 = phi_25596_;
                                    phi_25598_ = _e6307;
                                    break;
                                }
                            }
                            let _e6309 = phi_25598_;
                            if (_e6309 <= 0f) {
                                phi_25654_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_25601_ = vec3<f32>(1f, 1f, 1f);
                            phi_25600_ = vec3<f32>(0f, 0f, 0f);
                            phi_25599_ = 0i;
                            loop {
                                let _e6312 = phi_25601_;
                                let _e6314 = phi_25600_;
                                let _e6316 = phi_25599_;
                                local_154 = _e6314;
                                if (_e6316 < 4i) {
                                    local_31 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e6319 = local_31[_e6316];
                                    let _e6323 = global_24.member_1[1u];
                                    let _e6326 = ((_e6319 * 1000f) / (0.6f + (6f * _e6323)));
                                    let _e6328 = (-(_e6326) * _e6326);
                                    let _e6351 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6328 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6328 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6328 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6328 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6328 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6328 * 0.13495277f))));
                                    local_32 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e6354 = local_32[_e6316];
                                    let _e6356 = (_e6042 + (_e1407 * _e6354));
                                    local_151 = _e6351;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e6363 = local_105;
                                            let _e6364 = (_e6363 * vec4<f32>(_e6356.x, _e6356.y, _e6356.z, 1f));
                                            let _e6366 = (_e6364.x < 0f);
                                            phi_18498_ = _e6366;
                                            if !(_e6366) {
                                                phi_18498_ = (_e6364.x > 1f);
                                            }
                                            let _e6370 = phi_18498_;
                                            phi_18505_ = _e6370;
                                            if !(_e6370) {
                                                phi_18505_ = (_e6364.y < 0f);
                                            }
                                            let _e6375 = phi_18505_;
                                            phi_18512_ = _e6375;
                                            if !(_e6375) {
                                                phi_18512_ = (_e6364.y > 1f);
                                            }
                                            let _e6380 = phi_18512_;
                                            if _e6380 {
                                                phi_25631_ = 1f;
                                                break;
                                            }
                                            let _e6382 = local_106;
                                            let _e6386 = local_107;
                                            let _e6392 = global.member_23;
                                            let _e6393 = _e6392.xy;
                                            let _e6394 = (vec2<f32>(f32((_e6382 & 1i)), f32((_e6386 >> bitcast<u32>(1i)))) * _e6393);
                                            let _e6396 = min(_e6364.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6400 = global.member_25[2u];
                                                    local_111 = _e6400;
                                                    if (_e6400 <= 0f) {
                                                        let _e6404 = global.member_22[2u];
                                                        phi_25614_ = _e6404;
                                                        break;
                                                    }
                                                    let _e6407 = global.member_14[0i];
                                                    let _e6409 = local_108;
                                                    let _e6413 = local_109;
                                                    let _e6417 = local_110;
                                                    let _e6433 = global.member_25[3u];
                                                    phi_25614_ = max((_e6433 * (length(vec3<f32>(_e6409[0].x, _e6413[1].x, _e6417[2].x)) / length(vec3<f32>(_e6407[0].x, _e6407[1].x, _e6407[2].x)))), min(_e6433, 1f));
                                                    break;
                                                }
                                            }
                                            let _e6438 = phi_25614_;
                                            let _e6441 = (_e6394 + (_e6364.xy * _e6393));
                                            let _e6443 = global.member_22;
                                            let _e6444 = _e6443.xy;
                                            let _e6445 = (_e6444 * 0.5f);
                                            let _e6446 = (_e6394 + _e6445);
                                            let _e6448 = ((_e6394 + _e6393) - _e6445);
                                            let _e6453 = vec4<f32>(_e6446.x, _e6446.y, _e6448.x, _e6448.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e6456 = local_111;
                                                    let _e6457 = i32(_e6456);
                                                    if (_e6457 > 0i) {
                                                        let _e6460 = global_3;
                                                        let _e6464 = global.member_10[3u];
                                                        let _e6472 = (fract((52.982918f * fract(dot((_e6460.xy + vec2((5.588238f * _e6464))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_25630_ = vec2<f32>(cos(_e6472), sin(_e6472));
                                                        phi_25628_ = 0f;
                                                        phi_25627_ = 0f;
                                                        phi_25626_ = 0i;
                                                        loop {
                                                            let _e6479 = phi_25630_;
                                                            let _e6481 = phi_25628_;
                                                            let _e6483 = phi_25627_;
                                                            let _e6485 = phi_25626_;
                                                            local_112 = _e6483;
                                                            local_113 = _e6481;
                                                            if (_e6485 < _e6457) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e6489 = ((f32(_e6485) + 0.5f) * (1f / f32(_e6457)));
                                                                let _e6493 = (1f - (0.5f * _e6489));
                                                                let _e6498 = clamp((_e6441 + ((_e6479 * sqrt(_e6489)) * (_e6444 * _e6438))), _e6453.xy, _e6453.zw);
                                                                let _e6503 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6498.x, _e6498.y, _e6396).xy, _e6396);
                                                                phi_25630_ = vec2<f32>(((_e6479.x * -0.7373688f) - (_e6479.y * 0.6754903f)), ((_e6479.x * 0.6754903f) + (_e6479.y * -0.7373688f)));
                                                                phi_25628_ = (_e6481 + _e6493);
                                                                phi_25627_ = (_e6483 + (_e6493 * _e6503));
                                                                phi_25626_ = (_e6485 + 1i);
                                                            }
                                                        }
                                                        let _e6518 = local_112;
                                                        let _e6520 = local_113;
                                                        phi_25629_ = (_e6518 / _e6520);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e6525 = global.member_22[2u];
                                                            let _e6526 = i32(_e6525);
                                                            if (_e6526 <= 0i) {
                                                                let _e6530 = clamp(_e6441, _e6453.xy, _e6453.zw);
                                                                let _e6535 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6530.x, _e6530.y, _e6396).xy, _e6396);
                                                                phi_25625_ = _e6535;
                                                                break;
                                                            }
                                                            let _e6537 = ((_e6441 / _e6444) + vec2<f32>(0.5f, 0.5f));
                                                            let _e6538 = floor(_e6537);
                                                            let _e6539 = (_e6537 - _e6538);
                                                            let _e6541 = (_e6526 == 1i);
                                                            if _e6541 {
                                                                let _e6542 = (_e6539 * 2f);
                                                                local_27[0i] = (vec2<f32>(3f, 3f) - _e6542);
                                                                local_27[1i] = (vec2<f32>(1f, 1f) + _e6542);
                                                                let _e6548 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(2f, 2f) - _e6539) / _e6548) - vec2<f32>(1f, 1f));
                                                                let _e6552 = local_27[1i];
                                                                local_28[1i] = ((_e6539 / _e6552) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e6556 = (_e6539 * 3f);
                                                                local_27[0i] = (vec2<f32>(4f, 4f) - _e6556);
                                                                local_27[1i] = vec2<f32>(7f, 7f);
                                                                local_27[2i] = (vec2<f32>(1f, 1f) + _e6556);
                                                                let _e6564 = local_27[0i];
                                                                local_28[0i] = (((vec2<f32>(3f, 3f) - (_e6539 * 2f)) / _e6564) - vec2<f32>(2f, 2f));
                                                                let _e6569 = local_27[1i];
                                                                local_28[1i] = ((vec2<f32>(3f, 3f) + _e6539) / _e6569);
                                                                let _e6572 = local_27[2i];
                                                                local_28[2i] = ((_e6539 / _e6572) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e6577 = select(3i, 2i, _e6541);
                                                            phi_25618_ = 0f;
                                                            phi_25615_ = 0i;
                                                            loop {
                                                                let _e6579 = phi_25618_;
                                                                let _e6581 = phi_25615_;
                                                                local_114 = _e6579;
                                                                if (_e6581 < _e6577) {
                                                                    phi_25624_ = _e6579;
                                                                    phi_25621_ = 0i;
                                                                    loop {
                                                                        let _e6584 = phi_25624_;
                                                                        let _e6586 = phi_25621_;
                                                                        local_153 = _e6584;
                                                                        if (_e6586 < _e6577) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e6590 = local_28[_e6586][0u];
                                                                            let _e6593 = local_28[_e6581][1u];
                                                                            let _e6599 = clamp((_e6444 * ((_e6538 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e6590, _e6593))), _e6453.xy, _e6453.zw);
                                                                            let _e6602 = local_27[_e6586][0u];
                                                                            let _e6605 = local_27[_e6581][1u];
                                                                            let _e6611 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6599.x, _e6599.y, _e6396).xy, _e6396);
                                                                            phi_25624_ = (_e6584 + ((_e6602 * _e6605) * _e6611));
                                                                            phi_25621_ = (_e6586 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9450 = local_153;
                                                                    phi_25618_ = _e9450;
                                                                    phi_25615_ = (_e6581 + 1i);
                                                                }
                                                            }
                                                            let _e6617 = local_114;
                                                            phi_25625_ = (_e6617 * select(0.0069444445f, 0.0625f, _e6541));
                                                            break;
                                                        }
                                                    }
                                                    let _e6620 = phi_25625_;
                                                    phi_25629_ = _e6620;
                                                    break;
                                                }
                                            }
                                            let _e6622 = phi_25629_;
                                            phi_25631_ = _e6622;
                                            break;
                                        }
                                    }
                                    let _e6624 = phi_25631_;
                                    local_152 = (_e6314 + ((_e6312 - _e6351) * _e6624));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e9426 = local_151;
                                    phi_25601_ = _e9426;
                                    let _e9429 = local_152;
                                    phi_25600_ = _e9429;
                                    phi_25599_ = (_e6316 + 1i);
                                }
                            }
                            let _e9460 = local_154;
                            phi_25654_ = _e9460;
                            break;
                        }
                    }
                    let _e6629 = phi_25654_;
                    phi_25655_ = _e6629;
                } else {
                    let _e6633 = global_24.member_1[1u];
                    let _e6636 = ((1200f / _e5733) / (0.6f + (6f * _e6633)));
                    let _e6638 = (-(_e6636) * _e6636);
                    phi_25655_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e6638 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e6638 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e6638 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e6638 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e6638 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e6638 * 0.13495277f))));
                }
                let _e6663 = phi_25655_;
                let _e6664 = dot(_e1418, _e1407);
                phi_25757_ = (_e5844 + ((_e6663 * _e2205) * (((smoothstep(0.1f, -0.3f, _e6664) * clamp((0.3f - _e6664), 0f, 1f)) * _e5721) * 2f)));
            }
            let _e6675 = phi_25757_;
            let _e6678 = global.member_13[3u];
            phi_25768_ = _e5929;
            phi_25756_ = _e6675;
            if (_e6678 > 0.5f) {
                let _e6681 = global.member_11;
                let _e6686 = global.member_11[3u];
                let _e6688 = global_3;
                let _e6689 = _e6688.xy;
                let _e6691 = global.member_12;
                let _e6696 = global.member_13;
                let _e6699 = clamp(floor((_e6689 * _e6691.xy)), vec2<f32>(0f, 0f), (_e6696.xy - vec2<f32>(1f, 1f)));
                let _e6704 = global.member_12[2u];
                let _e6708 = global.member_12[3u];
                let _e6713 = global.member_13[2u];
                let _e6718 = global.member_13[1u];
                let _e6724 = global.member_13[0u];
                let _e6728 = u32(((((clamp(floor(((log2(max((dot(_e6681.xyz, _e1411) + _e6686), 0.000001f)) * _e6704) + _e6708)), 0f, (_e6713 - 1f)) * _e6718) + _e6699.y) * _e6724) + _e6699.x));
                let _e6735 = global_22.member[(_e6728 >> bitcast<u32>(2i))][(_e6728 & 3u)];
                let _e6736 = (_e6735 & 65535u);
                phi_25799_ = _e5929;
                phi_25758_ = _e6675;
                phi_25687_ = _e6736;
                loop {
                    let _e6740 = phi_25799_;
                    let _e6742 = phi_25758_;
                    let _e6744 = phi_25687_;
                    local_166 = _e6740;
                    local_167 = _e6742;
                    if (_e6744 < (_e6736 + (_e6735 >> bitcast<u32>(16i)))) {
                        let _e6747 = (_e6744 / 3u);
                        let _e6754 = global_23.member[(_e6747 >> bitcast<u32>(2i))][(_e6747 & 3u)];
                        let _e6760 = ((_e6754 >> bitcast<u32>(((_e6744 - (_e6747 * 3u)) * 10u))) & 1023u);
                        let _e6763 = global_18.member[_e6760];
                        let _e6765 = (_e6763.xyz - _e1411);
                        let _e6766 = dot(_e6765, _e6765);
                        let _e6768 = (_e6766 * _e6763.w);
                        let _e6771 = clamp((1f - (_e6768 * _e6768)), 0f, 1f);
                        let _e6774 = (_e6765 * inverseSqrt(max(_e6766, 0.00000001f)));
                        let _e6777 = global_20.member[_e6760];
                        let _e6780 = global_21.member[_e6760];
                        let _e6788 = clamp(((dot(-(_e6774), _e6780.xyz) * _e6777.w) + _e6780.w), 0f, 1f);
                        let _e6795 = (_e6777.xyz * ((((_e6771 * _e6771) * _e6788) * _e6788) / max(_e6766, 0.0001f)));
                        if _e1421 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e6799 = global.member_21[2u];
                                    let _e6800 = u32(_e6799);
                                    if (_e6760 < _e6800) {
                                        let _e6804 = global.member_26[_e6760];
                                        let _e6807 = global.member_15[_e6760];
                                        let _e6816 = (_e6804.z * max((_e6807 * vec4<f32>(_e1411.x, _e1411.y, _e1411.z, 1f)).w, 0f));
                                        let _e6819 = global.member_25[0u];
                                        let _e6825 = global.member_25[1u];
                                        let _e6828 = ((_e1411 + (_e1418 * (_e6816 * _e6819))) + (_e6774 * (_e6816 * _e6825)));
                                        let _e6833 = (_e6807 * vec4<f32>(_e6828.x, _e6828.y, _e6828.z, 1f));
                                        if (_e6833.w <= 0f) {
                                            phi_25836_ = 1f;
                                            break;
                                        }
                                        let _e6838 = (_e6833.xyz / vec3(_e6833.w));
                                        let _e6840 = (_e6838.x < 0f);
                                        phi_19257_ = _e6840;
                                        if !(_e6840) {
                                            phi_19257_ = (_e6838.x > 1f);
                                        }
                                        let _e6844 = phi_19257_;
                                        phi_19264_ = _e6844;
                                        if !(_e6844) {
                                            phi_19264_ = (_e6838.y < 0f);
                                        }
                                        let _e6849 = phi_19264_;
                                        phi_19271_ = _e6849;
                                        if !(_e6849) {
                                            phi_19271_ = (_e6838.y > 1f);
                                        }
                                        let _e6854 = phi_19271_;
                                        phi_19278_ = _e6854;
                                        if !(_e6854) {
                                            phi_19278_ = (_e6838.z > 1f);
                                        }
                                        let _e6859 = phi_19278_;
                                        if _e6859 {
                                            phi_25836_ = 1f;
                                            break;
                                        }
                                        let _e6862 = _e6804.xy;
                                        let _e6864 = global.member_23;
                                        let _e6865 = _e6864.zw;
                                        let _e6868 = global.member_25[3u];
                                        let _e6870 = (_e6862 + (_e6838.xy * _e6865));
                                        let _e6872 = global.member_22;
                                        let _e6873 = _e6872.xy;
                                        let _e6874 = (_e6873 * 0.5f);
                                        let _e6875 = (_e6862 + _e6874);
                                        let _e6877 = ((_e6862 + _e6865) - _e6874);
                                        let _e6882 = vec4<f32>(_e6875.x, _e6875.y, _e6877.x, _e6877.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e6886 = global.member_25[2u];
                                                let _e6887 = i32(_e6886);
                                                if (_e6887 > 0i) {
                                                    let _e6892 = global.member_10[3u];
                                                    let _e6900 = (fract((52.982918f * fract(dot((_e6689 + vec2((5.588238f * _e6892))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_25835_ = vec2<f32>(cos(_e6900), sin(_e6900));
                                                    phi_25833_ = 0f;
                                                    phi_25832_ = 0f;
                                                    phi_25831_ = 0i;
                                                    loop {
                                                        let _e6907 = phi_25835_;
                                                        let _e6909 = phi_25833_;
                                                        let _e6911 = phi_25832_;
                                                        let _e6913 = phi_25831_;
                                                        local_115 = _e6911;
                                                        local_116 = _e6909;
                                                        if (_e6913 < _e6887) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e6917 = ((f32(_e6913) + 0.5f) * (1f / f32(_e6887)));
                                                            let _e6921 = (1f - (0.5f * _e6917));
                                                            let _e6926 = clamp((_e6870 + ((_e6907 * sqrt(_e6917)) * (_e6873 * _e6868))), _e6882.xy, _e6882.zw);
                                                            let _e6931 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6926.x, _e6926.y, _e6838.z).xy, _e6838.z);
                                                            phi_25835_ = vec2<f32>(((_e6907.x * -0.7373688f) - (_e6907.y * 0.6754903f)), ((_e6907.x * 0.6754903f) + (_e6907.y * -0.7373688f)));
                                                            phi_25833_ = (_e6909 + _e6921);
                                                            phi_25832_ = (_e6911 + (_e6921 * _e6931));
                                                            phi_25831_ = (_e6913 + 1i);
                                                        }
                                                    }
                                                    let _e6946 = local_115;
                                                    let _e6948 = local_116;
                                                    phi_25834_ = (_e6946 / _e6948);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e6953 = global.member_22[2u];
                                                        let _e6954 = i32(_e6953);
                                                        if (_e6954 <= 0i) {
                                                            let _e6958 = clamp(_e6870, _e6882.xy, _e6882.zw);
                                                            let _e6963 = textureSampleCompare(global_2, global_1, vec3<f32>(_e6958.x, _e6958.y, _e6838.z).xy, _e6838.z);
                                                            phi_25830_ = _e6963;
                                                            break;
                                                        }
                                                        let _e6965 = ((_e6870 / _e6873) + vec2<f32>(0.5f, 0.5f));
                                                        let _e6966 = floor(_e6965);
                                                        let _e6967 = (_e6965 - _e6966);
                                                        let _e6969 = (_e6954 == 1i);
                                                        if _e6969 {
                                                            let _e6970 = (_e6967 * 2f);
                                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e6970);
                                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e6970);
                                                            let _e6976 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e6967) / _e6976) - vec2<f32>(1f, 1f));
                                                            let _e6980 = local_23[1i];
                                                            local_24[1i] = ((_e6967 / _e6980) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e6984 = (_e6967 * 3f);
                                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e6984);
                                                            local_23[1i] = vec2<f32>(7f, 7f);
                                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e6984);
                                                            let _e6992 = local_23[0i];
                                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e6967 * 2f)) / _e6992) - vec2<f32>(2f, 2f));
                                                            let _e6997 = local_23[1i];
                                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e6967) / _e6997);
                                                            let _e7000 = local_23[2i];
                                                            local_24[2i] = ((_e6967 / _e7000) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e7005 = select(3i, 2i, _e6969);
                                                        phi_25823_ = 0f;
                                                        phi_25820_ = 0i;
                                                        loop {
                                                            let _e7007 = phi_25823_;
                                                            let _e7009 = phi_25820_;
                                                            local_117 = _e7007;
                                                            if (_e7009 < _e7005) {
                                                                phi_25829_ = _e7007;
                                                                phi_25826_ = 0i;
                                                                loop {
                                                                    let _e7012 = phi_25829_;
                                                                    let _e7014 = phi_25826_;
                                                                    local_157 = _e7012;
                                                                    if (_e7014 < _e7005) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e7018 = local_24[_e7014][0u];
                                                                        let _e7021 = local_24[_e7009][1u];
                                                                        let _e7027 = clamp((_e6873 * ((_e6966 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7018, _e7021))), _e6882.xy, _e6882.zw);
                                                                        let _e7030 = local_23[_e7014][0u];
                                                                        let _e7033 = local_23[_e7009][1u];
                                                                        let _e7039 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7027.x, _e7027.y, _e6838.z).xy, _e6838.z);
                                                                        phi_25829_ = (_e7012 + ((_e7030 * _e7033) * _e7039));
                                                                        phi_25826_ = (_e7014 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9482 = local_157;
                                                                phi_25823_ = _e9482;
                                                                phi_25820_ = (_e7009 + 1i);
                                                            }
                                                        }
                                                        let _e7045 = local_117;
                                                        phi_25830_ = (_e7045 * select(0.0069444445f, 0.0625f, _e6969));
                                                        break;
                                                    }
                                                }
                                                let _e7048 = phi_25830_;
                                                phi_25834_ = _e7048;
                                                break;
                                            }
                                        }
                                        let _e7050 = phi_25834_;
                                        phi_25836_ = _e7050;
                                        break;
                                    }
                                    let _e7051 = (_e6760 - _e6800);
                                    let _e7054 = global.member_21[3u];
                                    if (_e7051 >= u32(_e7054)) {
                                        phi_25836_ = 1f;
                                        break;
                                    }
                                    let _e7059 = global.member_27[_e7051];
                                    let _e7062 = global.member_28[_e7051];
                                    let _e7064 = _e7059.xyz;
                                    let _e7067 = (_e7059.w * length((_e1411 - _e7064)));
                                    let _e7070 = global.member_25[0u];
                                    let _e7076 = global.member_25[1u];
                                    let _e7080 = (((_e1411 + (_e1418 * (_e7067 * _e7070))) + (_e6774 * (_e7067 * _e7076))) - _e7064);
                                    let _e7081 = abs(_e7080);
                                    let _e7084 = (_e7081.x >= _e7081.y);
                                    phi_19350_ = _e7084;
                                    if _e7084 {
                                        phi_19350_ = (_e7081.x >= _e7081.z);
                                    }
                                    let _e7088 = phi_19350_;
                                    if _e7088 {
                                        phi_25802_ = select(1i, 0i, (_e7080.x > 0f));
                                        phi_25800_ = _e7081.x;
                                    } else {
                                        let _e7093 = (_e7081.y >= _e7081.z);
                                        if _e7093 {
                                            phi_25803_ = select(3i, 2i, (_e7080.y > 0f));
                                        } else {
                                            phi_25803_ = select(5i, 4i, (_e7080.z > 0f));
                                        }
                                        let _e7101 = phi_25803_;
                                        phi_25802_ = _e7101;
                                        phi_25800_ = select(_e7081.z, _e7081.y, _e7093);
                                    }
                                    let _e7104 = phi_25802_;
                                    let _e7106 = phi_25800_;
                                    if (_e7106 <= 0f) {
                                        phi_25836_ = 1f;
                                        break;
                                    }
                                    local_25 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e7109 = local_25[_e7104];
                                    local_26 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e7112 = local_26[_e7104];
                                    let _e7117 = global.member_24[2u];
                                    let _e7120 = (vec2<f32>(dot(_e7080, _e7109), dot(_e7080, _e7112)) / vec2((_e7106 * _e7117)));
                                    let _e7124 = (_e7062.z + (_e7062.w / _e7106));
                                    if (_e7124 > 1f) {
                                        phi_25836_ = 1f;
                                        break;
                                    }
                                    let _e7139 = global.member_24;
                                    let _e7140 = _e7139.xy;
                                    let _e7142 = (_e7062.xy + (vec2<f32>(f32((_e7104 - (i32(floor((f32(_e7104) / f32(3i)))) * 3i))), f32((_e7104 / 3i))) * _e7140));
                                    let _e7152 = global.member_25[3u];
                                    let _e7154 = (_e7142 + (vec2<f32>((0.5f + (0.5f * _e7120.x)), (0.5f - (0.5f * _e7120.y))) * _e7140));
                                    let _e7156 = global.member_22;
                                    let _e7157 = _e7156.xy;
                                    let _e7158 = (_e7157 * 0.5f);
                                    let _e7159 = (_e7142 + _e7158);
                                    let _e7161 = ((_e7142 + _e7140) - _e7158);
                                    let _e7166 = vec4<f32>(_e7159.x, _e7159.y, _e7161.x, _e7161.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7170 = global.member_25[2u];
                                            let _e7171 = i32(_e7170);
                                            if (_e7171 > 0i) {
                                                let _e7176 = global.member_10[3u];
                                                let _e7184 = (fract((52.982918f * fract(dot((_e6689 + vec2((5.588238f * _e7176))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_25819_ = vec2<f32>(cos(_e7184), sin(_e7184));
                                                phi_25817_ = 0f;
                                                phi_25816_ = 0f;
                                                phi_25815_ = 0i;
                                                loop {
                                                    let _e7191 = phi_25819_;
                                                    let _e7193 = phi_25817_;
                                                    let _e7195 = phi_25816_;
                                                    let _e7197 = phi_25815_;
                                                    local_118 = _e7195;
                                                    local_119 = _e7193;
                                                    if (_e7197 < _e7171) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7201 = ((f32(_e7197) + 0.5f) * (1f / f32(_e7171)));
                                                        let _e7205 = (1f - (0.5f * _e7201));
                                                        let _e7210 = clamp((_e7154 + ((_e7191 * sqrt(_e7201)) * (_e7157 * _e7152))), _e7166.xy, _e7166.zw);
                                                        let _e7215 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7210.x, _e7210.y, _e7124).xy, _e7124);
                                                        phi_25819_ = vec2<f32>(((_e7191.x * -0.7373688f) - (_e7191.y * 0.6754903f)), ((_e7191.x * 0.6754903f) + (_e7191.y * -0.7373688f)));
                                                        phi_25817_ = (_e7193 + _e7205);
                                                        phi_25816_ = (_e7195 + (_e7205 * _e7215));
                                                        phi_25815_ = (_e7197 + 1i);
                                                    }
                                                }
                                                let _e7230 = local_118;
                                                let _e7232 = local_119;
                                                phi_25818_ = (_e7230 / _e7232);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7237 = global.member_22[2u];
                                                    let _e7238 = i32(_e7237);
                                                    if (_e7238 <= 0i) {
                                                        let _e7242 = clamp(_e7154, _e7166.xy, _e7166.zw);
                                                        let _e7247 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7242.x, _e7242.y, _e7124).xy, _e7124);
                                                        phi_25814_ = _e7247;
                                                        break;
                                                    }
                                                    let _e7249 = ((_e7154 / _e7157) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7250 = floor(_e7249);
                                                    let _e7251 = (_e7249 - _e7250);
                                                    let _e7253 = (_e7238 == 1i);
                                                    if _e7253 {
                                                        let _e7254 = (_e7251 * 2f);
                                                        local_21[0i] = (vec2<f32>(3f, 3f) - _e7254);
                                                        local_21[1i] = (vec2<f32>(1f, 1f) + _e7254);
                                                        let _e7260 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(2f, 2f) - _e7251) / _e7260) - vec2<f32>(1f, 1f));
                                                        let _e7264 = local_21[1i];
                                                        local_22[1i] = ((_e7251 / _e7264) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7268 = (_e7251 * 3f);
                                                        local_21[0i] = (vec2<f32>(4f, 4f) - _e7268);
                                                        local_21[1i] = vec2<f32>(7f, 7f);
                                                        local_21[2i] = (vec2<f32>(1f, 1f) + _e7268);
                                                        let _e7276 = local_21[0i];
                                                        local_22[0i] = (((vec2<f32>(3f, 3f) - (_e7251 * 2f)) / _e7276) - vec2<f32>(2f, 2f));
                                                        let _e7281 = local_21[1i];
                                                        local_22[1i] = ((vec2<f32>(3f, 3f) + _e7251) / _e7281);
                                                        let _e7284 = local_21[2i];
                                                        local_22[2i] = ((_e7251 / _e7284) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7289 = select(3i, 2i, _e7253);
                                                    phi_25807_ = 0f;
                                                    phi_25804_ = 0i;
                                                    loop {
                                                        let _e7291 = phi_25807_;
                                                        let _e7293 = phi_25804_;
                                                        local_120 = _e7291;
                                                        if (_e7293 < _e7289) {
                                                            phi_25813_ = _e7291;
                                                            phi_25810_ = 0i;
                                                            loop {
                                                                let _e7296 = phi_25813_;
                                                                let _e7298 = phi_25810_;
                                                                local_158 = _e7296;
                                                                if (_e7298 < _e7289) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7302 = local_22[_e7298][0u];
                                                                    let _e7305 = local_22[_e7293][1u];
                                                                    let _e7311 = clamp((_e7157 * ((_e7250 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7302, _e7305))), _e7166.xy, _e7166.zw);
                                                                    let _e7314 = local_21[_e7298][0u];
                                                                    let _e7317 = local_21[_e7293][1u];
                                                                    let _e7323 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7311.x, _e7311.y, _e7124).xy, _e7124);
                                                                    phi_25813_ = (_e7296 + ((_e7314 * _e7317) * _e7323));
                                                                    phi_25810_ = (_e7298 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9501 = local_158;
                                                            phi_25807_ = _e9501;
                                                            phi_25804_ = (_e7293 + 1i);
                                                        }
                                                    }
                                                    let _e7329 = local_120;
                                                    phi_25814_ = (_e7329 * select(0.0069444445f, 0.0625f, _e7253));
                                                    break;
                                                }
                                            }
                                            let _e7332 = phi_25814_;
                                            phi_25818_ = _e7332;
                                            break;
                                        }
                                    }
                                    let _e7334 = phi_25818_;
                                    phi_25836_ = _e7334;
                                    break;
                                }
                            }
                            let _e7336 = phi_25836_;
                            phi_25837_ = _e7336;
                        } else {
                            phi_25837_ = 1f;
                        }
                        let _e7338 = phi_25837_;
                        let _e7340 = dot(_e5772, _e6774);
                        let _e7342 = vec3<f32>(dot(_e5765, _e6774), _e7340, dot(_e5779, _e6774));
                        if _e5716 {
                            let _e7343 = clamp(_e7342, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e7347 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e7343 * _e7343)), vec3<f32>(0f, 0f, 0f)));
                            phi_25839_ = vec3<f32>(0f, 0f, 0f);
                            phi_25838_ = 0i;
                            loop {
                                let _e7349 = phi_25839_;
                                let _e7351 = phi_25838_;
                                local_121 = _e7349;
                                if (_e7351 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7356 = local_3[_e7351];
                                    let _e7359 = local_2[_e7351];
                                    let _e7363 = local_3[_e7351];
                                    let _e7365 = local_2[_e7351];
                                    let _e7373 = local_1[_e7351];
                                    let _e7376 = local[_e7351];
                                    let _e7380 = local_1[_e7351];
                                    let _e7382 = local[_e7351];
                                    phi_25839_ = (_e7349 + ((((max(_e7343, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e7343 * _e7356) - (_e7347 * _e7359)), vec3<f32>(0f, 0f, 0f)) + max(((_e7343 * _e7363) + (_e7347 * _e7365)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e7343 * _e7373) - (_e7347 * _e7376)), vec3<f32>(0f, 0f, 0f)) + max(((_e7343 * _e7380) + (_e7347 * _e7382)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e7351 == 0i))));
                                    phi_25838_ = (_e7351 + 1i);
                                }
                            }
                            let _e7396 = local_121;
                            phi_25840_ = mix(max(_e7342, vec3<f32>(0f, 0f, 0f)), _e7396, _e5704);
                        } else {
                            phi_25840_ = vec3(max(_e7340, 0f));
                        }
                        let _e7401 = phi_25840_;
                        let _e7404 = (_e6742 + ((_e7401 * _e6795) * _e7338));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7407 = normalize((_e6774 + _e1413));
                                let _e7409 = clamp(dot(_e5693, _e6774), 0f, 1f);
                                if (_e7409 <= 0f) {
                                    phi_25888_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e7412 = clamp(dot(_e5693, _e7407), 0f, 1f);
                                let _e7422 = global_24.member_2[0u];
                                let _e7424 = clamp((_e3324 * _e7422), 0.045f, 1f);
                                let _e7425 = (_e7424 * _e7424);
                                let _e7426 = (_e7425 * _e7425);
                                let _e7427 = (_e7412 * _e7412);
                                let _e7430 = ((_e7427 * (_e7426 - 1f)) + 1f);
                                let _e7434 = (_e5695 * _e5695);
                                let _e7435 = (1f - _e7426);
                                let _e7440 = (_e7409 * _e7409);
                                let _e7448 = ((_e7426 / ((3.1415927f * _e7430) * _e7430)) * (0.5f / max(((_e7409 * sqrt(((_e7434 * _e7435) + _e7426))) + (_e5695 * sqrt(((_e7440 * _e7435) + _e7426)))), 0.00001f)));
                                let _e7451 = global_24.member_2[3u];
                                phi_25887_ = _e7448;
                                if (_e7451 > 0.5f) {
                                    let _e7455 = global_24.member_2[1u];
                                    let _e7457 = clamp((_e3324 * _e7455), 0.045f, 1f);
                                    let _e7458 = (_e7457 * _e7457);
                                    let _e7459 = (_e7458 * _e7458);
                                    let _e7462 = ((_e7427 * (_e7459 - 1f)) + 1f);
                                    let _e7466 = (1f - _e7459);
                                    let _e7481 = global_24.member_2[2u];
                                    phi_25887_ = mix(_e7448, ((_e7459 / ((3.1415927f * _e7462) * _e7462)) * (0.5f / max(((_e7409 * sqrt(((_e7434 * _e7466) + _e7459))) + (_e5695 * sqrt(((_e7440 * _e7466) + _e7459)))), 0.00001f))), _e7481);
                                }
                                let _e7484 = phi_25887_;
                                phi_25888_ = ((_e5699 + ((vec3<f32>(1f, 1f, 1f) - _e5699) * pow((1f - clamp(dot(_e1413, _e7407), 0f, 1f)), 5f))) * ((_e7484 * 3.1415927f) * _e7409));
                                break;
                            }
                        }
                        let _e7489 = phi_25888_;
                        local_155 = (_e6740 + ((_e7489 * _e6795) * _e7338));
                        phi_16207_ = _e5722;
                        if _e5722 {
                            phi_16207_ = (dot(_e1418, _e6774) < 0.1f);
                        }
                        let _e7496 = phi_16207_;
                        phi_27061_ = _e7404;
                        if _e7496 {
                            if _e1421 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7500 = global.member_21[2u];
                                        let _e7503 = global.member_21[3u];
                                        if (_e6760 >= u32((_e7500 + _e7503))) {
                                            let _e7510 = global_24.member_1[1u];
                                            let _e7513 = ((1200f / _e5733) / (0.6f + (6f * _e7510)));
                                            let _e7515 = (-(_e7513) * _e7513);
                                            phi_26031_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e7515 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e7515 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e7515 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e7515 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e7515 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e7515 * 0.13495277f))));
                                            break;
                                        }
                                        let _e7540 = (_e1411 - (_e1418 * 0.004f));
                                        let _e7542 = (_e7540 + (_e6774 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7544 = u32(_e7500);
                                                let _e7545 = (_e6760 < _e7544);
                                                local_128 = _e7545;
                                                local_132 = _e7544;
                                                if _e7545 {
                                                    let _e7548 = global.member_26[_e6760];
                                                    let _e7551 = global.member_15[_e6760];
                                                    let _e7560 = (_e7548.z * max((_e7551 * vec4<f32>(_e7542.x, _e7542.y, _e7542.z, 1f)).w, 0f));
                                                    let _e7563 = global.member_25[0u];
                                                    let _e7569 = global.member_25[1u];
                                                    let _e7572 = ((_e7542 + (_e1418 * (_e7560 * _e7563))) + (_e6774 * (_e7560 * _e7569)));
                                                    let _e7577 = (_e7551 * vec4<f32>(_e7572.x, _e7572.y, _e7572.z, 1f));
                                                    if (_e7577.w <= 0f) {
                                                        phi_25950_ = 1f;
                                                        break;
                                                    }
                                                    let _e7582 = (_e7577.xyz / vec3(_e7577.w));
                                                    let _e7584 = (_e7582.x < 0f);
                                                    phi_20724_ = _e7584;
                                                    if !(_e7584) {
                                                        phi_20724_ = (_e7582.x > 1f);
                                                    }
                                                    let _e7588 = phi_20724_;
                                                    phi_20731_ = _e7588;
                                                    if !(_e7588) {
                                                        phi_20731_ = (_e7582.y < 0f);
                                                    }
                                                    let _e7593 = phi_20731_;
                                                    phi_20738_ = _e7593;
                                                    if !(_e7593) {
                                                        phi_20738_ = (_e7582.y > 1f);
                                                    }
                                                    let _e7598 = phi_20738_;
                                                    phi_20745_ = _e7598;
                                                    if !(_e7598) {
                                                        phi_20745_ = (_e7582.z > 1f);
                                                    }
                                                    let _e7603 = phi_20745_;
                                                    if _e7603 {
                                                        phi_25950_ = 1f;
                                                        break;
                                                    }
                                                    let _e7606 = _e7548.xy;
                                                    let _e7608 = global.member_23;
                                                    let _e7609 = _e7608.zw;
                                                    let _e7612 = global.member_25[3u];
                                                    let _e7614 = (_e7606 + (_e7582.xy * _e7609));
                                                    let _e7616 = global.member_22;
                                                    let _e7617 = _e7616.xy;
                                                    let _e7618 = (_e7617 * 0.5f);
                                                    let _e7619 = (_e7606 + _e7618);
                                                    let _e7621 = ((_e7606 + _e7609) - _e7618);
                                                    let _e7626 = vec4<f32>(_e7619.x, _e7619.y, _e7621.x, _e7621.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e7630 = global.member_25[2u];
                                                            let _e7631 = i32(_e7630);
                                                            if (_e7631 > 0i) {
                                                                let _e7636 = global.member_10[3u];
                                                                let _e7644 = (fract((52.982918f * fract(dot((_e6689 + vec2((5.588238f * _e7636))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_25949_ = vec2<f32>(cos(_e7644), sin(_e7644));
                                                                phi_25947_ = 0f;
                                                                phi_25946_ = 0f;
                                                                phi_25945_ = 0i;
                                                                loop {
                                                                    let _e7651 = phi_25949_;
                                                                    let _e7653 = phi_25947_;
                                                                    let _e7655 = phi_25946_;
                                                                    let _e7657 = phi_25945_;
                                                                    local_122 = _e7655;
                                                                    local_123 = _e7653;
                                                                    if (_e7657 < _e7631) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e7661 = ((f32(_e7657) + 0.5f) * (1f / f32(_e7631)));
                                                                        let _e7665 = (1f - (0.5f * _e7661));
                                                                        let _e7670 = clamp((_e7614 + ((_e7651 * sqrt(_e7661)) * (_e7617 * _e7612))), _e7626.xy, _e7626.zw);
                                                                        let _e7675 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7670.x, _e7670.y, _e7582.z).xy, _e7582.z);
                                                                        phi_25949_ = vec2<f32>(((_e7651.x * -0.7373688f) - (_e7651.y * 0.6754903f)), ((_e7651.x * 0.6754903f) + (_e7651.y * -0.7373688f)));
                                                                        phi_25947_ = (_e7653 + _e7665);
                                                                        phi_25946_ = (_e7655 + (_e7665 * _e7675));
                                                                        phi_25945_ = (_e7657 + 1i);
                                                                    }
                                                                }
                                                                let _e7690 = local_122;
                                                                let _e7692 = local_123;
                                                                phi_25948_ = (_e7690 / _e7692);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e7697 = global.member_22[2u];
                                                                    let _e7698 = i32(_e7697);
                                                                    if (_e7698 <= 0i) {
                                                                        let _e7702 = clamp(_e7614, _e7626.xy, _e7626.zw);
                                                                        let _e7707 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7702.x, _e7702.y, _e7582.z).xy, _e7582.z);
                                                                        phi_25944_ = _e7707;
                                                                        break;
                                                                    }
                                                                    let _e7709 = ((_e7614 / _e7617) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e7710 = floor(_e7709);
                                                                    let _e7711 = (_e7709 - _e7710);
                                                                    let _e7713 = (_e7698 == 1i);
                                                                    if _e7713 {
                                                                        let _e7714 = (_e7711 * 2f);
                                                                        local_15[0i] = (vec2<f32>(3f, 3f) - _e7714);
                                                                        local_15[1i] = (vec2<f32>(1f, 1f) + _e7714);
                                                                        let _e7720 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(2f, 2f) - _e7711) / _e7720) - vec2<f32>(1f, 1f));
                                                                        let _e7724 = local_15[1i];
                                                                        local_16[1i] = ((_e7711 / _e7724) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e7728 = (_e7711 * 3f);
                                                                        local_15[0i] = (vec2<f32>(4f, 4f) - _e7728);
                                                                        local_15[1i] = vec2<f32>(7f, 7f);
                                                                        local_15[2i] = (vec2<f32>(1f, 1f) + _e7728);
                                                                        let _e7736 = local_15[0i];
                                                                        local_16[0i] = (((vec2<f32>(3f, 3f) - (_e7711 * 2f)) / _e7736) - vec2<f32>(2f, 2f));
                                                                        let _e7741 = local_15[1i];
                                                                        local_16[1i] = ((vec2<f32>(3f, 3f) + _e7711) / _e7741);
                                                                        let _e7744 = local_15[2i];
                                                                        local_16[2i] = ((_e7711 / _e7744) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e7749 = select(3i, 2i, _e7713);
                                                                    phi_25937_ = 0f;
                                                                    phi_25934_ = 0i;
                                                                    loop {
                                                                        let _e7751 = phi_25937_;
                                                                        let _e7753 = phi_25934_;
                                                                        local_124 = _e7751;
                                                                        if (_e7753 < _e7749) {
                                                                            phi_25943_ = _e7751;
                                                                            phi_25940_ = 0i;
                                                                            loop {
                                                                                let _e7756 = phi_25943_;
                                                                                let _e7758 = phi_25940_;
                                                                                local_159 = _e7756;
                                                                                if (_e7758 < _e7749) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e7762 = local_16[_e7758][0u];
                                                                                    let _e7765 = local_16[_e7753][1u];
                                                                                    let _e7771 = clamp((_e7617 * ((_e7710 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7762, _e7765))), _e7626.xy, _e7626.zw);
                                                                                    let _e7774 = local_15[_e7758][0u];
                                                                                    let _e7777 = local_15[_e7753][1u];
                                                                                    let _e7783 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7771.x, _e7771.y, _e7582.z).xy, _e7582.z);
                                                                                    phi_25943_ = (_e7756 + ((_e7774 * _e7777) * _e7783));
                                                                                    phi_25940_ = (_e7758 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9529 = local_159;
                                                                            phi_25937_ = _e9529;
                                                                            phi_25934_ = (_e7753 + 1i);
                                                                        }
                                                                    }
                                                                    let _e7789 = local_124;
                                                                    phi_25944_ = (_e7789 * select(0.0069444445f, 0.0625f, _e7713));
                                                                    break;
                                                                }
                                                            }
                                                            let _e7792 = phi_25944_;
                                                            phi_25948_ = _e7792;
                                                            break;
                                                        }
                                                    }
                                                    let _e7794 = phi_25948_;
                                                    phi_25950_ = _e7794;
                                                    break;
                                                }
                                                let _e7795 = (_e6760 - _e7544);
                                                if (_e7795 >= u32(_e7503)) {
                                                    phi_25950_ = 1f;
                                                    break;
                                                }
                                                let _e7800 = global.member_27[_e7795];
                                                let _e7803 = global.member_28[_e7795];
                                                let _e7805 = _e7800.xyz;
                                                let _e7808 = (_e7800.w * length((_e7542 - _e7805)));
                                                let _e7811 = global.member_25[0u];
                                                let _e7817 = global.member_25[1u];
                                                let _e7821 = (((_e7542 + (_e1418 * (_e7808 * _e7811))) + (_e6774 * (_e7808 * _e7817))) - _e7805);
                                                let _e7822 = abs(_e7821);
                                                let _e7825 = (_e7822.x >= _e7822.y);
                                                phi_20817_ = _e7825;
                                                if _e7825 {
                                                    phi_20817_ = (_e7822.x >= _e7822.z);
                                                }
                                                let _e7829 = phi_20817_;
                                                if _e7829 {
                                                    phi_25916_ = select(1i, 0i, (_e7821.x > 0f));
                                                    phi_25914_ = _e7822.x;
                                                } else {
                                                    let _e7834 = (_e7822.y >= _e7822.z);
                                                    if _e7834 {
                                                        phi_25917_ = select(3i, 2i, (_e7821.y > 0f));
                                                    } else {
                                                        phi_25917_ = select(5i, 4i, (_e7821.z > 0f));
                                                    }
                                                    let _e7842 = phi_25917_;
                                                    phi_25916_ = _e7842;
                                                    phi_25914_ = select(_e7822.z, _e7822.y, _e7834);
                                                }
                                                let _e7845 = phi_25916_;
                                                let _e7847 = phi_25914_;
                                                if (_e7847 <= 0f) {
                                                    phi_25950_ = 1f;
                                                    break;
                                                }
                                                local_17 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e7850 = local_17[_e7845];
                                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e7853 = local_18[_e7845];
                                                let _e7858 = global.member_24[2u];
                                                let _e7861 = (vec2<f32>(dot(_e7821, _e7850), dot(_e7821, _e7853)) / vec2((_e7847 * _e7858)));
                                                let _e7865 = (_e7803.z + (_e7803.w / _e7847));
                                                if (_e7865 > 1f) {
                                                    phi_25950_ = 1f;
                                                    break;
                                                }
                                                let _e7880 = global.member_24;
                                                let _e7881 = _e7880.xy;
                                                let _e7883 = (_e7803.xy + (vec2<f32>(f32((_e7845 - (i32(floor((f32(_e7845) / f32(3i)))) * 3i))), f32((_e7845 / 3i))) * _e7881));
                                                let _e7893 = global.member_25[3u];
                                                let _e7895 = (_e7883 + (vec2<f32>((0.5f + (0.5f * _e7861.x)), (0.5f - (0.5f * _e7861.y))) * _e7881));
                                                let _e7897 = global.member_22;
                                                let _e7898 = _e7897.xy;
                                                let _e7899 = (_e7898 * 0.5f);
                                                let _e7900 = (_e7883 + _e7899);
                                                let _e7902 = ((_e7883 + _e7881) - _e7899);
                                                let _e7907 = vec4<f32>(_e7900.x, _e7900.y, _e7902.x, _e7902.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e7911 = global.member_25[2u];
                                                        let _e7912 = i32(_e7911);
                                                        if (_e7912 > 0i) {
                                                            let _e7917 = global.member_10[3u];
                                                            let _e7925 = (fract((52.982918f * fract(dot((_e6689 + vec2((5.588238f * _e7917))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_25933_ = vec2<f32>(cos(_e7925), sin(_e7925));
                                                            phi_25931_ = 0f;
                                                            phi_25930_ = 0f;
                                                            phi_25929_ = 0i;
                                                            loop {
                                                                let _e7932 = phi_25933_;
                                                                let _e7934 = phi_25931_;
                                                                let _e7936 = phi_25930_;
                                                                let _e7938 = phi_25929_;
                                                                local_125 = _e7936;
                                                                local_126 = _e7934;
                                                                if (_e7938 < _e7912) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7942 = ((f32(_e7938) + 0.5f) * (1f / f32(_e7912)));
                                                                    let _e7946 = (1f - (0.5f * _e7942));
                                                                    let _e7951 = clamp((_e7895 + ((_e7932 * sqrt(_e7942)) * (_e7898 * _e7893))), _e7907.xy, _e7907.zw);
                                                                    let _e7956 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7951.x, _e7951.y, _e7865).xy, _e7865);
                                                                    phi_25933_ = vec2<f32>(((_e7932.x * -0.7373688f) - (_e7932.y * 0.6754903f)), ((_e7932.x * 0.6754903f) + (_e7932.y * -0.7373688f)));
                                                                    phi_25931_ = (_e7934 + _e7946);
                                                                    phi_25930_ = (_e7936 + (_e7946 * _e7956));
                                                                    phi_25929_ = (_e7938 + 1i);
                                                                }
                                                            }
                                                            let _e7971 = local_125;
                                                            let _e7973 = local_126;
                                                            phi_25932_ = (_e7971 / _e7973);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e7978 = global.member_22[2u];
                                                                let _e7979 = i32(_e7978);
                                                                if (_e7979 <= 0i) {
                                                                    let _e7983 = clamp(_e7895, _e7907.xy, _e7907.zw);
                                                                    let _e7988 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7983.x, _e7983.y, _e7865).xy, _e7865);
                                                                    phi_25928_ = _e7988;
                                                                    break;
                                                                }
                                                                let _e7990 = ((_e7895 / _e7898) + vec2<f32>(0.5f, 0.5f));
                                                                let _e7991 = floor(_e7990);
                                                                let _e7992 = (_e7990 - _e7991);
                                                                let _e7994 = (_e7979 == 1i);
                                                                if _e7994 {
                                                                    let _e7995 = (_e7992 * 2f);
                                                                    local_13[0i] = (vec2<f32>(3f, 3f) - _e7995);
                                                                    local_13[1i] = (vec2<f32>(1f, 1f) + _e7995);
                                                                    let _e8001 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(2f, 2f) - _e7992) / _e8001) - vec2<f32>(1f, 1f));
                                                                    let _e8005 = local_13[1i];
                                                                    local_14[1i] = ((_e7992 / _e8005) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e8009 = (_e7992 * 3f);
                                                                    local_13[0i] = (vec2<f32>(4f, 4f) - _e8009);
                                                                    local_13[1i] = vec2<f32>(7f, 7f);
                                                                    local_13[2i] = (vec2<f32>(1f, 1f) + _e8009);
                                                                    let _e8017 = local_13[0i];
                                                                    local_14[0i] = (((vec2<f32>(3f, 3f) - (_e7992 * 2f)) / _e8017) - vec2<f32>(2f, 2f));
                                                                    let _e8022 = local_13[1i];
                                                                    local_14[1i] = ((vec2<f32>(3f, 3f) + _e7992) / _e8022);
                                                                    let _e8025 = local_13[2i];
                                                                    local_14[2i] = ((_e7992 / _e8025) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e8030 = select(3i, 2i, _e7994);
                                                                phi_25921_ = 0f;
                                                                phi_25918_ = 0i;
                                                                loop {
                                                                    let _e8032 = phi_25921_;
                                                                    let _e8034 = phi_25918_;
                                                                    local_127 = _e8032;
                                                                    if (_e8034 < _e8030) {
                                                                        phi_25927_ = _e8032;
                                                                        phi_25924_ = 0i;
                                                                        loop {
                                                                            let _e8037 = phi_25927_;
                                                                            let _e8039 = phi_25924_;
                                                                            local_160 = _e8037;
                                                                            if (_e8039 < _e8030) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e8043 = local_14[_e8039][0u];
                                                                                let _e8046 = local_14[_e8034][1u];
                                                                                let _e8052 = clamp((_e7898 * ((_e7991 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8043, _e8046))), _e7907.xy, _e7907.zw);
                                                                                let _e8055 = local_13[_e8039][0u];
                                                                                let _e8058 = local_13[_e8034][1u];
                                                                                let _e8064 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8052.x, _e8052.y, _e7865).xy, _e7865);
                                                                                phi_25927_ = (_e8037 + ((_e8055 * _e8058) * _e8064));
                                                                                phi_25924_ = (_e8039 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e9548 = local_160;
                                                                        phi_25921_ = _e9548;
                                                                        phi_25918_ = (_e8034 + 1i);
                                                                    }
                                                                }
                                                                let _e8070 = local_127;
                                                                phi_25928_ = (_e8070 * select(0.0069444445f, 0.0625f, _e7994));
                                                                break;
                                                            }
                                                        }
                                                        let _e8073 = phi_25928_;
                                                        phi_25932_ = _e8073;
                                                        break;
                                                    }
                                                }
                                                let _e8075 = phi_25932_;
                                                phi_25950_ = _e8075;
                                                break;
                                            }
                                        }
                                        let _e8077 = phi_25950_;
                                        if (_e8077 <= 0f) {
                                            phi_26031_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_25953_ = vec3<f32>(1f, 1f, 1f);
                                        phi_25952_ = vec3<f32>(0f, 0f, 0f);
                                        phi_25951_ = 0i;
                                        loop {
                                            let _e8080 = phi_25953_;
                                            let _e8082 = phi_25952_;
                                            let _e8084 = phi_25951_;
                                            local_165 = _e8082;
                                            if (_e8084 < 4i) {
                                                local_19 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e8087 = local_19[_e8084];
                                                let _e8091 = global_24.member_1[1u];
                                                let _e8094 = ((_e8087 * 1000f) / (0.6f + (6f * _e8091)));
                                                let _e8096 = (-(_e8094) * _e8094);
                                                let _e8119 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8096 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8096 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8096 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8096 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8096 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8096 * 0.13495277f))));
                                                local_20 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e8122 = local_20[_e8084];
                                                let _e8124 = (_e7540 + (_e6774 * _e8122));
                                                local_161 = _e8119;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e8127 = local_128;
                                                        if _e8127 {
                                                            let _e8130 = global.member_26[_e6760];
                                                            let _e8133 = global.member_15[_e6760];
                                                            let _e8142 = (_e8130.z * max((_e8133 * vec4<f32>(_e8124.x, _e8124.y, _e8124.z, 1f)).w, 0f));
                                                            let _e8145 = global.member_25[0u];
                                                            let _e8151 = global.member_25[1u];
                                                            let _e8154 = ((_e8124 + (_e1418 * (_e8142 * _e8145))) + (_e6774 * (_e8142 * _e8151)));
                                                            let _e8159 = (_e8133 * vec4<f32>(_e8154.x, _e8154.y, _e8154.z, 1f));
                                                            if (_e8159.w <= 0f) {
                                                                phi_25990_ = 1f;
                                                                break;
                                                            }
                                                            let _e8164 = (_e8159.xyz / vec3(_e8159.w));
                                                            let _e8166 = (_e8164.x < 0f);
                                                            phi_21787_ = _e8166;
                                                            if !(_e8166) {
                                                                phi_21787_ = (_e8164.x > 1f);
                                                            }
                                                            let _e8170 = phi_21787_;
                                                            phi_21794_ = _e8170;
                                                            if !(_e8170) {
                                                                phi_21794_ = (_e8164.y < 0f);
                                                            }
                                                            let _e8175 = phi_21794_;
                                                            phi_21801_ = _e8175;
                                                            if !(_e8175) {
                                                                phi_21801_ = (_e8164.y > 1f);
                                                            }
                                                            let _e8180 = phi_21801_;
                                                            phi_21808_ = _e8180;
                                                            if !(_e8180) {
                                                                phi_21808_ = (_e8164.z > 1f);
                                                            }
                                                            let _e8185 = phi_21808_;
                                                            if _e8185 {
                                                                phi_25990_ = 1f;
                                                                break;
                                                            }
                                                            let _e8188 = _e8130.xy;
                                                            let _e8190 = global.member_23;
                                                            let _e8191 = _e8190.zw;
                                                            let _e8194 = global.member_25[3u];
                                                            let _e8196 = (_e8188 + (_e8164.xy * _e8191));
                                                            let _e8198 = global.member_22;
                                                            let _e8199 = _e8198.xy;
                                                            let _e8200 = (_e8199 * 0.5f);
                                                            let _e8201 = (_e8188 + _e8200);
                                                            let _e8203 = ((_e8188 + _e8191) - _e8200);
                                                            let _e8208 = vec4<f32>(_e8201.x, _e8201.y, _e8203.x, _e8203.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e8212 = global.member_25[2u];
                                                                    let _e8213 = i32(_e8212);
                                                                    if (_e8213 > 0i) {
                                                                        let _e8218 = global.member_10[3u];
                                                                        let _e8226 = (fract((52.982918f * fract(dot((_e6689 + vec2((5.588238f * _e8218))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_25989_ = vec2<f32>(cos(_e8226), sin(_e8226));
                                                                        phi_25987_ = 0f;
                                                                        phi_25986_ = 0f;
                                                                        phi_25985_ = 0i;
                                                                        loop {
                                                                            let _e8233 = phi_25989_;
                                                                            let _e8235 = phi_25987_;
                                                                            let _e8237 = phi_25986_;
                                                                            let _e8239 = phi_25985_;
                                                                            local_129 = _e8237;
                                                                            local_130 = _e8235;
                                                                            if (_e8239 < _e8213) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e8243 = ((f32(_e8239) + 0.5f) * (1f / f32(_e8213)));
                                                                                let _e8247 = (1f - (0.5f * _e8243));
                                                                                let _e8252 = clamp((_e8196 + ((_e8233 * sqrt(_e8243)) * (_e8199 * _e8194))), _e8208.xy, _e8208.zw);
                                                                                let _e8257 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8252.x, _e8252.y, _e8164.z).xy, _e8164.z);
                                                                                phi_25989_ = vec2<f32>(((_e8233.x * -0.7373688f) - (_e8233.y * 0.6754903f)), ((_e8233.x * 0.6754903f) + (_e8233.y * -0.7373688f)));
                                                                                phi_25987_ = (_e8235 + _e8247);
                                                                                phi_25986_ = (_e8237 + (_e8247 * _e8257));
                                                                                phi_25985_ = (_e8239 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8272 = local_129;
                                                                        let _e8274 = local_130;
                                                                        phi_25988_ = (_e8272 / _e8274);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e8279 = global.member_22[2u];
                                                                            let _e8280 = i32(_e8279);
                                                                            if (_e8280 <= 0i) {
                                                                                let _e8284 = clamp(_e8196, _e8208.xy, _e8208.zw);
                                                                                let _e8289 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8284.x, _e8284.y, _e8164.z).xy, _e8164.z);
                                                                                phi_25984_ = _e8289;
                                                                                break;
                                                                            }
                                                                            let _e8291 = ((_e8196 / _e8199) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e8292 = floor(_e8291);
                                                                            let _e8293 = (_e8291 - _e8292);
                                                                            let _e8295 = (_e8280 == 1i);
                                                                            if _e8295 {
                                                                                let _e8296 = (_e8293 * 2f);
                                                                                local_9[0i] = (vec2<f32>(3f, 3f) - _e8296);
                                                                                local_9[1i] = (vec2<f32>(1f, 1f) + _e8296);
                                                                                let _e8302 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(2f, 2f) - _e8293) / _e8302) - vec2<f32>(1f, 1f));
                                                                                let _e8306 = local_9[1i];
                                                                                local_10[1i] = ((_e8293 / _e8306) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e8310 = (_e8293 * 3f);
                                                                                local_9[0i] = (vec2<f32>(4f, 4f) - _e8310);
                                                                                local_9[1i] = vec2<f32>(7f, 7f);
                                                                                local_9[2i] = (vec2<f32>(1f, 1f) + _e8310);
                                                                                let _e8318 = local_9[0i];
                                                                                local_10[0i] = (((vec2<f32>(3f, 3f) - (_e8293 * 2f)) / _e8318) - vec2<f32>(2f, 2f));
                                                                                let _e8323 = local_9[1i];
                                                                                local_10[1i] = ((vec2<f32>(3f, 3f) + _e8293) / _e8323);
                                                                                let _e8326 = local_9[2i];
                                                                                local_10[2i] = ((_e8293 / _e8326) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e8331 = select(3i, 2i, _e8295);
                                                                            phi_25977_ = 0f;
                                                                            phi_25974_ = 0i;
                                                                            loop {
                                                                                let _e8333 = phi_25977_;
                                                                                let _e8335 = phi_25974_;
                                                                                local_131 = _e8333;
                                                                                if (_e8335 < _e8331) {
                                                                                    phi_25983_ = _e8333;
                                                                                    phi_25980_ = 0i;
                                                                                    loop {
                                                                                        let _e8338 = phi_25983_;
                                                                                        let _e8340 = phi_25980_;
                                                                                        local_163 = _e8338;
                                                                                        if (_e8340 < _e8331) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e8344 = local_10[_e8340][0u];
                                                                                            let _e8347 = local_10[_e8335][1u];
                                                                                            let _e8353 = clamp((_e8199 * ((_e8292 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8344, _e8347))), _e8208.xy, _e8208.zw);
                                                                                            let _e8356 = local_9[_e8340][0u];
                                                                                            let _e8359 = local_9[_e8335][1u];
                                                                                            let _e8365 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8353.x, _e8353.y, _e8164.z).xy, _e8164.z);
                                                                                            phi_25983_ = (_e8338 + ((_e8356 * _e8359) * _e8365));
                                                                                            phi_25980_ = (_e8340 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e9576 = local_163;
                                                                                    phi_25977_ = _e9576;
                                                                                    phi_25974_ = (_e8335 + 1i);
                                                                                }
                                                                            }
                                                                            let _e8371 = local_131;
                                                                            phi_25984_ = (_e8371 * select(0.0069444445f, 0.0625f, _e8295));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e8374 = phi_25984_;
                                                                    phi_25988_ = _e8374;
                                                                    break;
                                                                }
                                                            }
                                                            let _e8376 = phi_25988_;
                                                            phi_25990_ = _e8376;
                                                            break;
                                                        }
                                                        let _e8378 = local_132;
                                                        let _e8379 = (_e6760 - _e8378);
                                                        if (_e8379 >= u32(_e7503)) {
                                                            phi_25990_ = 1f;
                                                            break;
                                                        }
                                                        let _e8384 = global.member_27[_e8379];
                                                        let _e8387 = global.member_28[_e8379];
                                                        let _e8389 = _e8384.xyz;
                                                        let _e8392 = (_e8384.w * length((_e8124 - _e8389)));
                                                        let _e8395 = global.member_25[0u];
                                                        let _e8401 = global.member_25[1u];
                                                        let _e8405 = (((_e8124 + (_e1418 * (_e8392 * _e8395))) + (_e6774 * (_e8392 * _e8401))) - _e8389);
                                                        let _e8406 = abs(_e8405);
                                                        let _e8409 = (_e8406.x >= _e8406.y);
                                                        phi_21880_ = _e8409;
                                                        if _e8409 {
                                                            phi_21880_ = (_e8406.x >= _e8406.z);
                                                        }
                                                        let _e8413 = phi_21880_;
                                                        if _e8413 {
                                                            phi_25956_ = select(1i, 0i, (_e8405.x > 0f));
                                                            phi_25954_ = _e8406.x;
                                                        } else {
                                                            let _e8418 = (_e8406.y >= _e8406.z);
                                                            if _e8418 {
                                                                phi_25957_ = select(3i, 2i, (_e8405.y > 0f));
                                                            } else {
                                                                phi_25957_ = select(5i, 4i, (_e8405.z > 0f));
                                                            }
                                                            let _e8426 = phi_25957_;
                                                            phi_25956_ = _e8426;
                                                            phi_25954_ = select(_e8406.z, _e8406.y, _e8418);
                                                        }
                                                        let _e8429 = phi_25956_;
                                                        let _e8431 = phi_25954_;
                                                        if (_e8431 <= 0f) {
                                                            phi_25990_ = 1f;
                                                            break;
                                                        }
                                                        local_11 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e8434 = local_11[_e8429];
                                                        local_12 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e8437 = local_12[_e8429];
                                                        let _e8442 = global.member_24[2u];
                                                        let _e8445 = (vec2<f32>(dot(_e8405, _e8434), dot(_e8405, _e8437)) / vec2((_e8431 * _e8442)));
                                                        let _e8449 = (_e8387.z + (_e8387.w / _e8431));
                                                        if (_e8449 > 1f) {
                                                            phi_25990_ = 1f;
                                                            break;
                                                        }
                                                        let _e8464 = global.member_24;
                                                        let _e8465 = _e8464.xy;
                                                        let _e8467 = (_e8387.xy + (vec2<f32>(f32((_e8429 - (i32(floor((f32(_e8429) / f32(3i)))) * 3i))), f32((_e8429 / 3i))) * _e8465));
                                                        let _e8477 = global.member_25[3u];
                                                        let _e8479 = (_e8467 + (vec2<f32>((0.5f + (0.5f * _e8445.x)), (0.5f - (0.5f * _e8445.y))) * _e8465));
                                                        let _e8481 = global.member_22;
                                                        let _e8482 = _e8481.xy;
                                                        let _e8483 = (_e8482 * 0.5f);
                                                        let _e8484 = (_e8467 + _e8483);
                                                        let _e8486 = ((_e8467 + _e8465) - _e8483);
                                                        let _e8491 = vec4<f32>(_e8484.x, _e8484.y, _e8486.x, _e8486.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e8495 = global.member_25[2u];
                                                                let _e8496 = i32(_e8495);
                                                                if (_e8496 > 0i) {
                                                                    let _e8501 = global.member_10[3u];
                                                                    let _e8509 = (fract((52.982918f * fract(dot((_e6689 + vec2((5.588238f * _e8501))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_25973_ = vec2<f32>(cos(_e8509), sin(_e8509));
                                                                    phi_25971_ = 0f;
                                                                    phi_25970_ = 0f;
                                                                    phi_25969_ = 0i;
                                                                    loop {
                                                                        let _e8516 = phi_25973_;
                                                                        let _e8518 = phi_25971_;
                                                                        let _e8520 = phi_25970_;
                                                                        let _e8522 = phi_25969_;
                                                                        local_133 = _e8520;
                                                                        local_134 = _e8518;
                                                                        if (_e8522 < _e8496) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e8526 = ((f32(_e8522) + 0.5f) * (1f / f32(_e8496)));
                                                                            let _e8530 = (1f - (0.5f * _e8526));
                                                                            let _e8535 = clamp((_e8479 + ((_e8516 * sqrt(_e8526)) * (_e8482 * _e8477))), _e8491.xy, _e8491.zw);
                                                                            let _e8540 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8535.x, _e8535.y, _e8449).xy, _e8449);
                                                                            phi_25973_ = vec2<f32>(((_e8516.x * -0.7373688f) - (_e8516.y * 0.6754903f)), ((_e8516.x * 0.6754903f) + (_e8516.y * -0.7373688f)));
                                                                            phi_25971_ = (_e8518 + _e8530);
                                                                            phi_25970_ = (_e8520 + (_e8530 * _e8540));
                                                                            phi_25969_ = (_e8522 + 1i);
                                                                        }
                                                                    }
                                                                    let _e8555 = local_133;
                                                                    let _e8557 = local_134;
                                                                    phi_25972_ = (_e8555 / _e8557);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e8562 = global.member_22[2u];
                                                                        let _e8563 = i32(_e8562);
                                                                        if (_e8563 <= 0i) {
                                                                            let _e8567 = clamp(_e8479, _e8491.xy, _e8491.zw);
                                                                            let _e8572 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8567.x, _e8567.y, _e8449).xy, _e8449);
                                                                            phi_25968_ = _e8572;
                                                                            break;
                                                                        }
                                                                        let _e8574 = ((_e8479 / _e8482) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e8575 = floor(_e8574);
                                                                        let _e8576 = (_e8574 - _e8575);
                                                                        let _e8578 = (_e8563 == 1i);
                                                                        if _e8578 {
                                                                            let _e8579 = (_e8576 * 2f);
                                                                            local_7[0i] = (vec2<f32>(3f, 3f) - _e8579);
                                                                            local_7[1i] = (vec2<f32>(1f, 1f) + _e8579);
                                                                            let _e8585 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(2f, 2f) - _e8576) / _e8585) - vec2<f32>(1f, 1f));
                                                                            let _e8589 = local_7[1i];
                                                                            local_8[1i] = ((_e8576 / _e8589) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e8593 = (_e8576 * 3f);
                                                                            local_7[0i] = (vec2<f32>(4f, 4f) - _e8593);
                                                                            local_7[1i] = vec2<f32>(7f, 7f);
                                                                            local_7[2i] = (vec2<f32>(1f, 1f) + _e8593);
                                                                            let _e8601 = local_7[0i];
                                                                            local_8[0i] = (((vec2<f32>(3f, 3f) - (_e8576 * 2f)) / _e8601) - vec2<f32>(2f, 2f));
                                                                            let _e8606 = local_7[1i];
                                                                            local_8[1i] = ((vec2<f32>(3f, 3f) + _e8576) / _e8606);
                                                                            let _e8609 = local_7[2i];
                                                                            local_8[2i] = ((_e8576 / _e8609) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e8614 = select(3i, 2i, _e8578);
                                                                        phi_25961_ = 0f;
                                                                        phi_25958_ = 0i;
                                                                        loop {
                                                                            let _e8616 = phi_25961_;
                                                                            let _e8618 = phi_25958_;
                                                                            local_135 = _e8616;
                                                                            if (_e8618 < _e8614) {
                                                                                phi_25967_ = _e8616;
                                                                                phi_25964_ = 0i;
                                                                                loop {
                                                                                    let _e8621 = phi_25967_;
                                                                                    let _e8623 = phi_25964_;
                                                                                    local_164 = _e8621;
                                                                                    if (_e8623 < _e8614) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e8627 = local_8[_e8623][0u];
                                                                                        let _e8630 = local_8[_e8618][1u];
                                                                                        let _e8636 = clamp((_e8482 * ((_e8575 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8627, _e8630))), _e8491.xy, _e8491.zw);
                                                                                        let _e8639 = local_7[_e8623][0u];
                                                                                        let _e8642 = local_7[_e8618][1u];
                                                                                        let _e8648 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8636.x, _e8636.y, _e8449).xy, _e8449);
                                                                                        phi_25967_ = (_e8621 + ((_e8639 * _e8642) * _e8648));
                                                                                        phi_25964_ = (_e8623 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e9596 = local_164;
                                                                                phi_25961_ = _e9596;
                                                                                phi_25958_ = (_e8618 + 1i);
                                                                            }
                                                                        }
                                                                        let _e8654 = local_135;
                                                                        phi_25968_ = (_e8654 * select(0.0069444445f, 0.0625f, _e8578));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e8657 = phi_25968_;
                                                                phi_25972_ = _e8657;
                                                                break;
                                                            }
                                                        }
                                                        let _e8659 = phi_25972_;
                                                        phi_25990_ = _e8659;
                                                        break;
                                                    }
                                                }
                                                let _e8661 = phi_25990_;
                                                local_162 = (_e8082 + ((_e8080 - _e8119) * _e8661));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9558 = local_161;
                                                phi_25953_ = _e9558;
                                                let _e9561 = local_162;
                                                phi_25952_ = _e9561;
                                                phi_25951_ = (_e8084 + 1i);
                                            }
                                        }
                                        let _e9606 = local_165;
                                        phi_26031_ = _e9606;
                                        break;
                                    }
                                }
                                let _e8666 = phi_26031_;
                                phi_26032_ = _e8666;
                            } else {
                                let _e8670 = global_24.member_1[1u];
                                let _e8673 = ((1200f / _e5733) / (0.6f + (6f * _e8670)));
                                let _e8675 = (-(_e8673) * _e8673);
                                phi_26032_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8675 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8675 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8675 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8675 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8675 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8675 * 0.13495277f))));
                            }
                            let _e8700 = phi_26032_;
                            let _e8701 = dot(_e1418, _e6774);
                            phi_27061_ = (_e7404 + ((_e8700 * _e6795) * (((smoothstep(0.1f, -0.3f, _e8701) * clamp((0.3f - _e8701), 0f, 1f)) * _e5721) * 2f)));
                        }
                        let _e8712 = phi_27061_;
                        local_156 = _e8712;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e9465 = local_155;
                        phi_25799_ = _e9465;
                        let _e9468 = local_156;
                        phi_25758_ = _e9468;
                        phi_25687_ = (_e6744 + bitcast<u32>(1i));
                    }
                }
                let _e9611 = local_166;
                phi_25768_ = _e9611;
                let _e9614 = local_167;
                phi_25756_ = _e9614;
            }
            let _e8716 = phi_25768_;
            let _e8718 = phi_25756_;
            let _e8721 = global_24.member_2[0u];
            let _e8724 = global_24.member_2[1u];
            let _e8727 = global_24.member_2[2u];
            let _e8730 = clamp((_e3324 * mix(_e8721, _e8724, _e8727)), 0.045f, 1f);
            let _e8732 = reflect(-(_e1413), _e5693);
            let _e8735 = global.member_29[0u];
            let _e8736 = (_e8735 > 0.5f);
            if _e8736 {
                let _e8738 = global.member_29;
                let _e8745 = ((_e8738.z * _e5693.x) - (_e8738.w * _e5693.z));
                let _e8749 = ((_e8738.w * _e5693.x) + (_e8738.z * _e5693.z));
                let _e8753 = (1.092548f * _e8745);
                local_6 = array<f32, 9>(0.282095f, (0.488603f * _e5693.y), (0.488603f * _e8749), (0.488603f * _e8745), (_e8753 * _e5693.y), ((1.092548f * _e5693.y) * _e8749), (0.315392f * (((3f * _e8749) * _e8749) - 1f)), (_e8753 * _e8749), (0.546274f * ((_e8745 * _e8745) - (_e5693.y * _e5693.y))));
                phi_25723_ = vec3<f32>(0f, 0f, 0f);
                phi_25722_ = 0i;
                loop {
                    let _e8768 = phi_25723_;
                    let _e8770 = phi_25722_;
                    local_136 = _e8768;
                    if (_e8770 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8774 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e8770, 0i)), 0i);
                        let _e8777 = local_6[_e8770];
                        phi_25723_ = (_e8768 + (_e8774.xyz * _e8777));
                        phi_25722_ = (_e8770 + 1i);
                    }
                }
                let _e8782 = local_136;
                let _e8786 = global.member_29[1u];
                let _e8804 = vec2<f32>(((atan2(((_e8738.z * _e8732.x) - (_e8738.w * _e8732.z)), -(((_e8738.w * _e8732.x) + (_e8738.z * _e8732.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e8732.y, -1f, 1f)) * 0.31830987f));
                let _e8805 = (_e8730 * 5f);
                let _e8807 = min(i32(_e8805), 4i);
                local_4 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8809 = local_4[_e8807];
                let _e8813 = ((_e8804 * vec2<f32>(_e8809.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8814 = floor(_e8813);
                let _e8815 = (_e8813 - _e8814);
                let _e8817 = i32(_e8814.x);
                let _e8819 = i32(_e8814.y);
                phi_25724_ = _e8817;
                if (_e8817 < 0i) {
                    phi_25724_ = (_e8817 + _e8809.z);
                }
                let _e8824 = phi_25724_;
                phi_25725_ = _e8824;
                if (_e8824 >= _e8809.z) {
                    phi_25725_ = (_e8824 - _e8809.z);
                }
                let _e8829 = phi_25725_;
                let _e8830 = (_e8829 + 1i);
                let _e8832 = select(_e8830, 0i, (_e8830 == _e8809.z));
                let _e8836 = min((_e8819 + 1i), (_e8809.w - 1i));
                let _e8837 = max(_e8819, 0i);
                let _e8838 = _e8809.xy;
                let _e8841 = textureLoad(global_6, (_e8838 + vec2<i32>(_e8829, _e8837)), 0i);
                let _e8845 = textureLoad(global_6, (_e8838 + vec2<i32>(_e8832, _e8837)), 0i);
                let _e8849 = textureLoad(global_6, (_e8838 + vec2<i32>(_e8829, _e8836)), 0i);
                let _e8853 = textureLoad(global_6, (_e8838 + vec2<i32>(_e8832, _e8836)), 0i);
                let _e8856 = vec3(_e8815.x);
                local_5 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e8864 = local_5[(_e8807 + 1i)];
                let _e8868 = ((_e8804 * vec2<f32>(_e8864.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e8869 = floor(_e8868);
                let _e8870 = (_e8868 - _e8869);
                let _e8872 = i32(_e8869.x);
                let _e8874 = i32(_e8869.y);
                phi_25731_ = _e8872;
                if (_e8872 < 0i) {
                    phi_25731_ = (_e8872 + _e8864.z);
                }
                let _e8879 = phi_25731_;
                phi_25732_ = _e8879;
                if (_e8879 >= _e8864.z) {
                    phi_25732_ = (_e8879 - _e8864.z);
                }
                let _e8884 = phi_25732_;
                let _e8885 = (_e8884 + 1i);
                let _e8887 = select(_e8885, 0i, (_e8885 == _e8864.z));
                let _e8891 = min((_e8874 + 1i), (_e8864.w - 1i));
                let _e8892 = max(_e8874, 0i);
                let _e8893 = _e8864.xy;
                let _e8896 = textureLoad(global_6, (_e8893 + vec2<i32>(_e8884, _e8892)), 0i);
                let _e8900 = textureLoad(global_6, (_e8893 + vec2<i32>(_e8887, _e8892)), 0i);
                let _e8904 = textureLoad(global_6, (_e8893 + vec2<i32>(_e8884, _e8891)), 0i);
                let _e8908 = textureLoad(global_6, (_e8893 + vec2<i32>(_e8887, _e8891)), 0i);
                let _e8911 = vec3(_e8870.x);
                phi_25745_ = (mix(mix(mix(_e8841.xyz, _e8845.xyz, _e8856), mix(_e8849.xyz, _e8853.xyz, _e8856), vec3(_e8815.y)), mix(mix(_e8896.xyz, _e8900.xyz, _e8911), mix(_e8904.xyz, _e8908.xyz, _e8911), vec3(_e8870.y)), vec3((_e8805 - f32(_e8807)))) * _e8786);
                phi_25738_ = (max(_e8782, vec3<f32>(0f, 0f, 0f)) * _e8786);
            } else {
                let _e8923 = global.member_9;
                let _e8924 = _e8923.xyz;
                let _e8926 = global.member_8;
                let _e8927 = _e8926.xyz;
                let _e8935 = global.member_8[3u];
                let _e8936 = (mix(_e8924, _e8927, vec3(((_e5693.y * 0.5f) + 0.5f))) * _e8935);
                phi_25745_ = mix((mix(_e8924, _e8927, vec3(((_e8732.y * 0.5f) + 0.5f))) * _e8935), _e8936, vec3(_e8730));
                phi_25738_ = _e8936;
            }
            let _e8946 = phi_25745_;
            let _e8948 = phi_25738_;
            if _e8736 {
                let _e8953 = textureSample(global_8, global_9, (((vec2<f32>(_e5695, _e8730) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_25746_ = _e8953.xy;
            } else {
                let _e8956 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e8730) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_25746_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e8956.x * _e8956.x), exp2((-9.28f * _e5695))) * _e8956.x) + _e8956.y)) + _e8956.zw);
            }
            let _e8969 = phi_25746_;
            let _e8974 = ((_e5699 * _e8969.x) + vec3(_e8969.y));
            let _e8983 = (_e8716 + ((_e8974 * _e8946) * _e2292));
            phi_26576_ = _e8983;
            phi_26400_ = (((_e2198 * (1f - _e3322)) * ((_e8718 * (vec3<f32>(1f, 1f, 1f) - _e5699)) + (((vec3<f32>(1f, 1f, 1f) - _e8974) * _e8948) * _e2292))) + _e8983);
        }
        let _e8987 = phi_26576_;
        let _e8989 = phi_26400_;
        phi_26558_ = _e8987;
        phi_26396_ = _e8989;
    }
    let _e8991 = phi_26558_;
    let _e8993 = phi_26396_;
    let _e8996 = global_10.member_1[1u];
    let _e9000 = global_10.member_5;
    let _e9002 = textureSample(global_32, global_7, _e434);
    let _e9005 = global_30;
    let _e9011 = -(length(_e1412));
    let _e9014 = global.member_7[3u];
    let _e9020 = global.member_9[3u];
    phi_26554_ = (1f - exp((_e9011 * _e9014)));
    if (_e9020 != 0f) {
        let _e9024 = (_e9020 * (_e1411 - _e1410).y);
        if (abs(_e9024) < 0.0001f) {
            phi_26551_ = (1f - (0.5f * _e9024));
        } else {
            phi_26551_ = ((1f - exp(min(-(_e9024), 60f))) / _e9024);
        }
        let _e9035 = phi_26551_;
        let _e9039 = global.member_6[1u];
        let _e9042 = global.member_6[3u];
        phi_26554_ = (1f - exp(((_e9011 * (_e9014 * exp(min((-(_e9020) * (_e9039 - _e9042)), 30f)))) * _e9035)));
    }
    let _e9053 = phi_26554_;
    let _e9055 = global.member_7;
    let _e9058 = mix((mix(_e8993, _e2198, vec3(_e8996)) + ((_e9000.xyz * _e9002.xyz) * (vec3<f32>(1f, 1f, 1f) + _e9005.yzw))), _e9055.xyz, vec3(_e9053));
    let _e9061 = global.member_33[3u];
    phi_26582_ = _e9058;
    if (_e9061 > 0.5f) {
        phi_26582_ = (_e9058 / (vec3<f32>(1f, 1f, 1f) + _e9058));
    }
    let _e9066 = phi_26582_;
    let _e9069 = global_24.member_1[3u];
    let _e9070 = (_e9069 > 0.5f);
    phi_6800_ = _e9070;
    if _e9070 {
        phi_6800_ = (_e9061 < 0.5f);
    }
    let _e9073 = phi_6800_;
    phi_26583_ = ((_e602 * _e605) * _e592.w);
    if _e9073 {
        phi_26583_ = (-1f - max(dot((_e8991 * (1f - _e9053)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e9080 = phi_26583_;
    global_33 = vec4<f32>(_e9066.x, _e9066.y, _e9066.z, _e9080);
    let _e9085 = global_35;
    let _e9086 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e9086.w <= 0f) {
                phi_26827_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_26827_ = (((_e9086.xy / vec2(_e9086.w)) - (_e9085.xy / vec2(_e9085.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e9100 = phi_26827_;
    global_34 = _e9100;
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
