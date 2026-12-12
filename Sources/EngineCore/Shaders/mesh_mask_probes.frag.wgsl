// Generated from mesh_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 7ce193ed38acf9ca
// glsl-fnv1a64: 3f9e411b55f032e3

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
@group(2) @binding(12) 
var global_25: texture_2d<f32>;
var<private> global_26: vec2<f32>;
@group(2) @binding(9) 
var global_27: texture_2d<f32>;
var<private> global_28: vec4<f32>;
var<private> global_29: bool;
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
    var phi_26071_: vec2<f32>;
    var phi_26072_: vec2<f32>;
    var phi_26073_: vec2<f32>;
    var phi_26074_: vec2<f32>;
    var phi_26075_: vec2<f32>;
    var phi_26076_: vec2<f32>;
    var phi_26077_: vec2<f32>;
    var phi_26078_: vec2<f32>;
    var phi_26079_: vec2<f32>;
    var phi_26080_: vec4<f32>;
    var phi_26081_: vec4<f32>;
    var phi_26082_: vec4<f32>;
    var phi_26253_: vec4<f32>;
    var phi_26231_: vec2<f32>;
    var phi_26204_: vec4<f32>;
    var phi_26184_: vec2<f32>;
    var phi_26159_: vec4<f32>;
    var phi_26140_: vec2<f32>;
    var phi_26121_: vec3<f32>;
    var phi_26101_: vec3<f32>;
    var phi_26083_: vec4<f32>;
    var phi_26086_: vec3<f32>;
    var phi_26084_: f32;
    var local_27: vec3<f32>;
    var phi_27121_: vec2<f32>;
    var phi_27047_: f32;
    var phi_26458_: vec3<f32>;
    var phi_26089_: vec3<f32>;
    var phi_26116_: vec3<f32>;
    var phi_26930_: vec4<f32>;
    var phi_26098_: vec3<f32>;
    var phi_26090_: vec3<f32>;
    var phi_26171_: vec2<f32>;
    var phi_26172_: vec3<f32>;
    var phi_26222_: vec3<f32>;
    var phi_26215_: vec2<f32>;
    var phi_26216_: vec3<f32>;
    var phi_26271_: vec3<f32>;
    var phi_26264_: vec2<f32>;
    var phi_26265_: vec3<f32>;
    var phi_26272_: vec3<f32>;
    var phi_26092_: vec2<f32>;
    var phi_26093_: vec3<f32>;
    var phi_26278_: vec3<f32>;
    var phi_26277_: vec3<f32>;
    var phi_26276_: vec3<f32>;
    var phi_26273_: f32;
    var phi_5356_: bool;
    var phi_26388_: vec3<f32>;
    var phi_26279_: i32;
    var phi_8106_: bool;
    var local_28: i32;
    var local_29: i32;
    var phi_26281_: f32;
    var local_30: i32;
    var local_31: i32;
    var phi_8296_: bool;
    var phi_8303_: bool;
    var phi_8310_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var local_35: f32;
    var phi_26298_: vec2<f32>;
    var phi_26296_: f32;
    var phi_26295_: f32;
    var phi_26294_: i32;
    var local_36: f32;
    var local_37: f32;
    var phi_26286_: f32;
    var phi_26283_: i32;
    var phi_26292_: f32;
    var phi_26289_: i32;
    var local_38: f32;
    var phi_26293_: f32;
    var phi_26297_: f32;
    var phi_26299_: f32;
    var local_39: i32;
    var local_40: i32;
    var local_41: i32;
    var local_42: bool;
    var phi_26310_: f32;
    var phi_8782_: bool;
    var phi_8789_: bool;
    var phi_8796_: bool;
    var local_43: f32;
    var phi_26328_: vec2<f32>;
    var phi_26326_: f32;
    var phi_26325_: f32;
    var phi_26324_: i32;
    var local_44: f32;
    var local_45: f32;
    var phi_26316_: f32;
    var phi_26313_: i32;
    var phi_26322_: f32;
    var phi_26319_: i32;
    var local_46: f32;
    var phi_26323_: f32;
    var phi_26327_: f32;
    var phi_26329_: f32;
    var phi_26355_: f32;
    var phi_26352_: vec3<f32>;
    var phi_26354_: f32;
    var phi_26351_: vec3<f32>;
    var phi_26357_: vec3<f32>;
    var phi_26356_: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_26417_: f32;
    var phi_26416_: f32;
    var phi_26415_: f32;
    var phi_26414_: i32;
    var phi_26424_: f32;
    var phi_26432_: f32;
    var phi_26428_: f32;
    var phi_26423_: f32;
    var phi_26419_: i32;
    var phi_28847_: f32;
    var phi_9285_: bool;
    var phi_9293_: bool;
    var local_49: f32;
    var phi_28851_: f32;
    var phi_28859_: f32;
    var phi_28858_: f32;
    var phi_28856_: f32;
    var phi_28848_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var phi_26418_: f32;
    var phi_26437_: f32;
    var phi_27241_: f32;
    var phi_27240_: f32;
    var phi_27188_: vec3<f32>;
    var phi_26770_: vec4<f32>;
    var phi_26874_: vec4<f32>;
    var phi_26875_: vec4<f32>;
    var phi_26876_: vec4<f32>;
    var phi_26877_: f32;
    var phi_26902_: vec4<f32>;
    var phi_26914_: vec4<f32>;
    var phi_26915_: vec4<f32>;
    var phi_26916_: vec4<f32>;
    var phi_26984_: f32;
    var phi_27343_: f32;
    var phi_28152_: vec3<f32>;
    var phi_28151_: i32;
    var local_54: vec3<f32>;
    var phi_28153_: vec3<f32>;
    var phi_28163_: vec3<f32>;
    var phi_28162_: i32;
    var phi_28840_: f32;
    var phi_28917_: vec3<f32>;
    var phi_28916_: vec3<f32>;
    var local_55: vec3<f32>;
    var phi_28312_: vec3<f32>;
    var phi_28282_: vec3<f32>;
    var phi_28175_: f32;
    var phi_28172_: vec3<f32>;
    var phi_28169_: f32;
    var phi_28168_: f32;
    var phi_28167_: i32;
    var phi_28946_: f32;
    var phi_28943_: vec3<f32>;
    var phi_28944_: f32;
    var phi_28941_: vec3<f32>;
    var phi_28932_: f32;
    var phi_28927_: f32;
    var local_56: f32;
    var local_57: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: vec3<f32>;
    var local_63: f32;
    var local_64: f32;
    var phi_28260_: f32;
    var phi_28241_: vec3<f32>;
    var phi_28232_: f32;
    var phi_28209_: bool;
    var phi_28292_: vec3<f32>;
    var phi_28293_: vec3<f32>;
    var phi_28325_: vec3<f32>;
    var phi_28326_: vec3<f32>;
    var phi_28322_: u32;
    var phi_13171_: bool;
    var phi_13178_: bool;
    var phi_13185_: bool;
    var phi_13192_: bool;
    var phi_28733_: vec2<f32>;
    var phi_28731_: f32;
    var phi_28730_: f32;
    var phi_28729_: i32;
    var local_65: f32;
    var local_66: f32;
    var phi_28721_: f32;
    var phi_28718_: i32;
    var phi_28727_: f32;
    var phi_28724_: i32;
    var local_67: f32;
    var phi_28728_: f32;
    var phi_28732_: f32;
    var phi_13264_: bool;
    var phi_28701_: i32;
    var phi_28700_: i32;
    var phi_28698_: f32;
    var phi_28717_: vec2<f32>;
    var phi_28715_: f32;
    var phi_28714_: f32;
    var phi_28713_: i32;
    var local_68: f32;
    var local_69: f32;
    var phi_28705_: f32;
    var phi_28702_: i32;
    var phi_28711_: f32;
    var phi_28708_: i32;
    var local_70: f32;
    var phi_28712_: f32;
    var phi_28716_: f32;
    var phi_28734_: f32;
    var phi_28797_: vec3<f32>;
    var phi_28324_: vec3<f32>;
    var phi_27014_: vec4<f32>;
    var phi_27028_: vec4<f32>;
    var phi_27029_: vec4<f32>;
    var phi_27030_: vec4<f32>;
    var phi_27197_: f32;
    var phi_27179_: f32;
    var phi_27225_: vec3<f32>;
    var phi_27224_: vec3<f32>;
    var phi_27229_: f32;
    var phi_27228_: f32;
    var phi_27357_: vec3<f32>;
    var phi_27261_: vec3<f32>;
    var phi_27260_: i32;
    var local_71: vec3<f32>;
    var phi_27264_: i32;
    var phi_27265_: i32;
    var phi_27271_: i32;
    var phi_27272_: i32;
    var phi_27315_: vec3<f32>;
    var phi_27303_: vec2<f32>;
    var phi_27279_: vec3<f32>;
    var phi_5929_: bool;
    var phi_27299_: f32;
    var phi_27298_: vec3<f32>;
    var phi_27297_: i32;
    var local_72: vec3<f32>;
    var local_73: f32;
    var phi_27300_: vec3<f32>;
    var phi_27324_: vec3<f32>;
    var phi_27364_: vec3<f32>;
    var phi_27363_: i32;
    var phi_28146_: f32;
    var phi_28861_: vec3<f32>;
    var phi_28860_: vec3<f32>;
    var phi_27365_: vec3<f32>;
    var phi_27388_: i32;
    var phi_27389_: i32;
    var phi_27395_: i32;
    var phi_27396_: i32;
    var phi_27402_: vec3<f32>;
    var phi_27484_: vec3<f32>;
    var phi_27418_: f32;
    var phi_27417_: i32;
    var phi_27419_: f32;
    var phi_27420_: vec3<f32>;
    var phi_27421_: vec3<f32>;
    var phi_27422_: i32;
    var phi_27423_: i32;
    var phi_27429_: vec2<u32>;
    var phi_27431_: vec2<u32>;
    var phi_27434_: vec2<u32>;
    var phi_27435_: vec2<u32>;
    var phi_27436_: i32;
    var phi_27437_: i32;
    var phi_27443_: vec2<u32>;
    var phi_27445_: vec2<u32>;
    var phi_27448_: vec2<u32>;
    var phi_27449_: vec2<u32>;
    var phi_28875_: vec3<f32>;
    var phi_28874_: f32;
    var local_74: f32;
    var local_75: vec3<f32>;
    var phi_6051_: bool;
    var phi_27559_: f32;
    var phi_27558_: vec3<f32>;
    var phi_27557_: i32;
    var local_76: vec3<f32>;
    var local_77: f32;
    var phi_27560_: vec3<f32>;
    var phi_27594_: vec3<f32>;
    var phi_27593_: vec3<f32>;
    var phi_27907_: vec3<f32>;
    var phi_27852_: vec3<f32>;
    var phi_27799_: vec3<f32>;
    var phi_27712_: vec3<f32>;
    var phi_27707_: vec3<f32>;
    var phi_27705_: vec2<f32>;
    var phi_27703_: f32;
    var phi_27700_: vec3<f32>;
    var phi_27698_: vec3<f32>;
    var phi_27697_: f32;
    var phi_27696_: f32;
    var phi_27695_: i32;
    var phi_27717_: vec3<f32>;
    var phi_28898_: vec3<f32>;
    var phi_28904_: f32;
    var phi_28901_: vec3<f32>;
    var phi_28910_: vec3<f32>;
    var phi_28908_: vec3<f32>;
    var phi_28906_: vec2<f32>;
    var phi_28909_: vec3<f32>;
    var phi_28907_: vec3<f32>;
    var phi_28905_: vec2<f32>;
    var phi_28902_: f32;
    var phi_28899_: vec3<f32>;
    var phi_28895_: vec3<f32>;
    var phi_28890_: f32;
    var phi_28885_: f32;
    var local_78: f32;
    var local_79: f32;
    var local_80: f32;
    var local_81: vec3<f32>;
    var local_82: vec3<f32>;
    var local_83: vec3<f32>;
    var phi_27787_: vec3<f32>;
    var local_84: f32;
    var local_85: f32;
    var local_86: f32;
    var local_87: vec3<f32>;
    var local_88: f32;
    var local_89: f32;
    var local_90: vec2<f32>;
    var local_91: vec3<f32>;
    var phi_27708_: vec3<f32>;
    var local_92: vec2<f32>;
    var local_93: vec3<f32>;
    var phi_27713_: vec3<f32>;
    var local_94: f32;
    var local_95: f32;
    var local_96: vec2<f32>;
    var phi_27788_: f32;
    var phi_27778_: vec3<f32>;
    var phi_27769_: vec3<f32>;
    var phi_27760_: f32;
    var phi_27752_: vec3<f32>;
    var phi_27745_: vec3<f32>;
    var phi_27738_: vec2<f32>;
    var phi_27737_: bool;
    var phi_27809_: vec3<f32>;
    var phi_27810_: vec3<f32>;
    var local_97: bool;
    var phi_27879_: vec3<f32>;
    var local_98: i32;
    var phi_27880_: vec3<f32>;
    var phi_28104_: vec3<f32>;
    var phi_28103_: vec3<f32>;
    var phi_27917_: u32;
    var phi_20112_: bool;
    var phi_20119_: bool;
    var phi_20126_: bool;
    var phi_20133_: bool;
    var phi_27953_: vec2<f32>;
    var phi_27951_: f32;
    var phi_27950_: f32;
    var phi_27949_: i32;
    var local_99: f32;
    var local_100: f32;
    var phi_27941_: f32;
    var phi_27938_: i32;
    var phi_27947_: f32;
    var phi_27944_: i32;
    var local_101: f32;
    var phi_27948_: f32;
    var phi_27952_: f32;
    var phi_20205_: bool;
    var phi_27921_: i32;
    var phi_27920_: i32;
    var phi_27918_: f32;
    var phi_27937_: vec2<f32>;
    var phi_27935_: f32;
    var phi_27934_: f32;
    var phi_27933_: i32;
    var local_102: f32;
    var local_103: f32;
    var phi_27925_: f32;
    var phi_27922_: i32;
    var phi_27931_: f32;
    var phi_27928_: i32;
    var local_104: f32;
    var phi_27932_: f32;
    var phi_27936_: f32;
    var phi_27954_: f32;
    var phi_28101_: vec3<f32>;
    var phi_28327_: vec3<f32>;
    var phi_28323_: vec3<f32>;
    var phi_28426_: f32;
    var phi_28429_: f32;
    var phi_28452_: vec3<f32>;
    var phi_28451_: i32;
    var local_105: vec3<f32>;
    var phi_28453_: vec3<f32>;
    var phi_28457_: vec3<f32>;
    var phi_28456_: i32;
    var phi_28693_: f32;
    var phi_28957_: vec3<f32>;
    var phi_28956_: vec3<f32>;
    var phi_28458_: vec3<f32>;
    var phi_28493_: vec3<f32>;
    var phi_28494_: vec3<f32>;
    var phi_28692_: vec2<f32>;
    var local_106: vec2<f32>;
    var local_107: f32;
    var local_108: f32;
    var local_109: f32;
    var local_110: f32;
    var local_111: f32;
    var local_112: f32;
    var local_113: vec3<f32>;
    var local_114: vec3<f32>;
    var local_115: f32;
    var local_116: f32;
    var local_117: vec3<f32>;
    var local_118: vec3<f32>;
    var local_119: vec3<f32>;
    var local_120: f32;
    var local_121: f32;
    var local_122: vec3<f32>;
    var local_123: vec3<f32>;

    let _e307 = global_11.member_2;
    let _e309 = global_26;
    let _e313 = global_11.member_2[2u];
    let _e316 = global_11.member_3;
    let _e321 = global_11.member_3[2u];
    let _e323 = vec2<f32>((dot(_e307.xy, _e309) + _e313), (dot(_e316.xy, _e309) + _e321));
    let _e326 = global_11.member_7[0u];
    let _e327 = (_e326 > 0f);
    if _e327 {
        let _e330 = global_11.member_7[1u];
        let _e331 = global_15;
        let _e332 = global_16;
        let _e333 = global_17;
        let _e336 = global_12;
        let _e339 = normalize((transpose(mat3x3<f32>(_e331, _e332, _e333)) * normalize(_e336)));
        let _e342 = max((abs(_e339) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e343 = (_e342 * _e342);
        let _e351 = (_e343 / vec3(max(((_e343.x + _e343.y) + _e343.z), 0.00000001f)));
        let _e352 = global_14;
        let _e353 = (_e352 * _e326);
        let _e354 = dpdx(_e352);
        let _e355 = (_e354 * _e326);
        let _e356 = dpdy(_e352);
        let _e357 = (_e356 * _e326);
        let _e359 = global_11.member_7;
        let _e360 = _e359.zw;
        let _e363 = ((_e330 > 0.5f) && (_e330 < 1.5f));
        if _e363 {
            phi_26071_ = _e353.yz;
        } else {
            phi_26071_ = vec2<f32>(_e353.z, -(_e353.y));
        }
        let _e370 = phi_26071_;
        let _e371 = (_e370 + _e360);
        let _e372 = (_e330 > 1.5f);
        if _e372 {
            phi_26072_ = _e353.zx;
        } else {
            phi_26072_ = _e353.xz;
        }
        let _e376 = phi_26072_;
        let _e377 = (_e376 + _e360);
        if _e363 {
            phi_26073_ = _e353.yx;
        } else {
            phi_26073_ = vec2<f32>(_e353.x, -(_e353.y));
        }
        let _e384 = phi_26073_;
        let _e385 = (_e384 + _e360);
        if _e363 {
            phi_26074_ = _e355.yz;
        } else {
            phi_26074_ = vec2<f32>(_e355.z, -(_e355.y));
        }
        let _e392 = phi_26074_;
        if _e363 {
            phi_26075_ = _e357.yz;
        } else {
            phi_26075_ = vec2<f32>(_e357.z, -(_e357.y));
        }
        let _e399 = phi_26075_;
        let _e404 = vec4<f32>(_e392.x, _e392.y, _e399.x, _e399.y);
        if _e372 {
            phi_26076_ = _e355.zx;
        } else {
            phi_26076_ = _e355.xz;
        }
        let _e408 = phi_26076_;
        if _e372 {
            phi_26077_ = _e357.zx;
        } else {
            phi_26077_ = _e357.xz;
        }
        let _e412 = phi_26077_;
        let _e417 = vec4<f32>(_e408.x, _e408.y, _e412.x, _e412.y);
        if _e363 {
            phi_26078_ = _e355.yx;
        } else {
            phi_26078_ = vec2<f32>(_e355.x, -(_e355.y));
        }
        let _e424 = phi_26078_;
        if _e363 {
            phi_26079_ = _e357.yx;
        } else {
            phi_26079_ = vec2<f32>(_e357.x, -(_e357.y));
        }
        let _e431 = phi_26079_;
        let _e436 = vec4<f32>(_e424.x, _e424.y, _e431.x, _e431.y);
        phi_26080_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e351.x > 0f) {
            let _e441 = textureSampleGrad(global_27, global_8, _e371, _e404.xy, _e404.zw);
            phi_26080_ = (_e441 * _e351.x);
        }
        let _e444 = phi_26080_;
        phi_26081_ = _e444;
        if (_e351.y > 0f) {
            let _e449 = textureSampleGrad(global_27, global_8, _e377, _e417.xy, _e417.zw);
            phi_26081_ = (_e444 + (_e449 * _e351.y));
        }
        let _e453 = phi_26081_;
        phi_26082_ = _e453;
        if (_e351.z > 0f) {
            let _e458 = textureSampleGrad(global_27, global_8, _e385, _e436.xy, _e436.zw);
            phi_26082_ = (_e453 + (_e458 * _e351.z));
        }
        let _e462 = phi_26082_;
        phi_26253_ = _e436;
        phi_26231_ = _e385;
        phi_26204_ = _e417;
        phi_26184_ = _e377;
        phi_26159_ = _e404;
        phi_26140_ = _e371;
        phi_26121_ = _e351;
        phi_26101_ = _e339;
        phi_26083_ = _e462;
    } else {
        let _e463 = textureSample(global_27, global_8, _e323);
        phi_26253_ = vec4<f32>();
        phi_26231_ = vec2<f32>();
        phi_26204_ = vec4<f32>();
        phi_26184_ = vec2<f32>();
        phi_26159_ = vec4<f32>();
        phi_26140_ = vec2<f32>();
        phi_26121_ = vec3<f32>();
        phi_26101_ = vec3<f32>();
        phi_26083_ = _e463;
    }
    let _e465 = phi_26253_;
    let _e467 = phi_26231_;
    let _e469 = phi_26204_;
    let _e471 = phi_26184_;
    let _e473 = phi_26159_;
    let _e475 = phi_26140_;
    let _e477 = phi_26121_;
    let _e479 = phi_26101_;
    let _e481 = phi_26083_;
    let _e482 = global_28;
    let _e483 = _e482.xyz;
    let _e485 = global_11.member;
    let _e488 = _e481.xyz;
    let _e489 = ((_e483 * _e485.xyz) * _e488);
    let _e492 = global_11.member[3u];
    let _e497 = global_11.member_6[0u];
    if ((_e492 * _e481.w) < _e497) {
        discard;
    }
    let _e500 = global_28[3u];
    let _e503 = global_11.member_1[0u];
    phi_26086_ = _e489;
    if (_e503 > 0.5f) {
        let _e505 = global_20;
        let _e508 = floor((_e505.xz * vec2<f32>(0.5f, 0.5f)));
        let _e512 = abs((_e508.x + _e508.y));
        phi_26086_ = (_e489 * select(0.75f, 1f, ((_e512 - (floor((_e512 / 2f)) * 2f)) < 0.5f)));
    }
    let _e521 = phi_26086_;
    let _e524 = global_11.member_3[3u];
    phi_27121_ = vec2<f32>(0f, 0f);
    phi_27047_ = 0f;
    phi_26458_ = _e521;
    if (_e524 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e529 = global_11.member_2[3u];
                let _e531 = vec4<f32>(_e529, _e524, 0f, 0f).xyy;
                let _e533 = floor((_e531 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e535 = (_e531 - (_e533 * 65536f));
                let _e537 = floor((_e535 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e539 = (_e535 - (_e537 * 256f));
                let _e551 = (_e533.y - 128f);
                let _e558 = (floor((_e551 * 0.03125f)) * 0.33333334f);
                let _e562 = global_12;
                let _e563 = normalize(_e562);
                let _e564 = global_13;
                let _e565 = _e564.xyz;
                let _e566 = dot(_e563, _e565);
                let _e572 = ((_e566 / max(length((_e565 - (_e563 * _e566))), 0.000001f)) * 25.5f);
                local_27 = ((vec3<f32>(_e539.x, _e537.x, _e533.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_106 = (vec2<f32>(_e539.y, _e537.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e572) < -2f) {
                    phi_26084_ = 0f;
                    break;
                }
                let _e575 = global_14;
                let _e576 = (_e575 * (4f * exp2(((_e551 - (floor((_e551 / 32f)) * 32f)) * 0.33333334f))));
                let _e577 = floor(_e576);
                let _e578 = (_e576 - _e577);
                let _e582 = ((_e578 * _e578) * (vec3<f32>(3f, 3f, 3f) - (_e578 * 2f)));
                let _e584 = bitcast<vec3<u32>>(vec3<i32>(_e577));
                let _e593 = ((((_e584.x * 1597334677u) ^ (_e584.y * 3812015801u)) ^ (_e584.z * 2798796415u)) * 1597334677u);
                let _e602 = bitcast<vec3<u32>>(vec3<i32>((_e577 + vec3<f32>(1f, 0f, 0f))));
                let _e611 = ((((_e602.x * 1597334677u) ^ (_e602.y * 3812015801u)) ^ (_e602.z * 2798796415u)) * 1597334677u);
                let _e622 = bitcast<vec3<u32>>(vec3<i32>((_e577 + vec3<f32>(0f, 1f, 0f))));
                let _e631 = ((((_e622.x * 1597334677u) ^ (_e622.y * 3812015801u)) ^ (_e622.z * 2798796415u)) * 1597334677u);
                let _e640 = bitcast<vec3<u32>>(vec3<i32>((_e577 + vec3<f32>(1f, 1f, 0f))));
                let _e649 = ((((_e640.x * 1597334677u) ^ (_e640.y * 3812015801u)) ^ (_e640.z * 2798796415u)) * 1597334677u);
                let _e661 = bitcast<vec3<u32>>(vec3<i32>((_e577 + vec3<f32>(0f, 0f, 1f))));
                let _e670 = ((((_e661.x * 1597334677u) ^ (_e661.y * 3812015801u)) ^ (_e661.z * 2798796415u)) * 1597334677u);
                let _e679 = bitcast<vec3<u32>>(vec3<i32>((_e577 + vec3<f32>(1f, 0f, 1f))));
                let _e688 = ((((_e679.x * 1597334677u) ^ (_e679.y * 3812015801u)) ^ (_e679.z * 2798796415u)) * 1597334677u);
                let _e698 = bitcast<vec3<u32>>(vec3<i32>((_e577 + vec3<f32>(0f, 1f, 1f))));
                let _e707 = ((((_e698.x * 1597334677u) ^ (_e698.y * 3812015801u)) ^ (_e698.z * 2798796415u)) * 1597334677u);
                let _e716 = bitcast<vec3<u32>>(vec3<i32>((_e577 + vec3<f32>(1f, 1f, 1f))));
                let _e725 = ((((_e716.x * 1597334677u) ^ (_e716.y * 3812015801u)) ^ (_e716.z * 2798796415u)) * 1597334677u);
                let _e738 = ((_e576 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e739 = floor(_e738);
                let _e740 = (_e738 - _e739);
                let _e744 = ((_e740 * _e740) * (vec3<f32>(3f, 3f, 3f) - (_e740 * 2f)));
                let _e746 = bitcast<vec3<u32>>(vec3<i32>(_e739));
                let _e755 = ((((_e746.x * 1597334677u) ^ (_e746.y * 3812015801u)) ^ (_e746.z * 2798796415u)) * 1597334677u);
                let _e764 = bitcast<vec3<u32>>(vec3<i32>((_e739 + vec3<f32>(1f, 0f, 0f))));
                let _e773 = ((((_e764.x * 1597334677u) ^ (_e764.y * 3812015801u)) ^ (_e764.z * 2798796415u)) * 1597334677u);
                let _e784 = bitcast<vec3<u32>>(vec3<i32>((_e739 + vec3<f32>(0f, 1f, 0f))));
                let _e793 = ((((_e784.x * 1597334677u) ^ (_e784.y * 3812015801u)) ^ (_e784.z * 2798796415u)) * 1597334677u);
                let _e802 = bitcast<vec3<u32>>(vec3<i32>((_e739 + vec3<f32>(1f, 1f, 0f))));
                let _e811 = ((((_e802.x * 1597334677u) ^ (_e802.y * 3812015801u)) ^ (_e802.z * 2798796415u)) * 1597334677u);
                let _e823 = bitcast<vec3<u32>>(vec3<i32>((_e739 + vec3<f32>(0f, 0f, 1f))));
                let _e832 = ((((_e823.x * 1597334677u) ^ (_e823.y * 3812015801u)) ^ (_e823.z * 2798796415u)) * 1597334677u);
                let _e841 = bitcast<vec3<u32>>(vec3<i32>((_e739 + vec3<f32>(1f, 0f, 1f))));
                let _e850 = ((((_e841.x * 1597334677u) ^ (_e841.y * 3812015801u)) ^ (_e841.z * 2798796415u)) * 1597334677u);
                let _e860 = bitcast<vec3<u32>>(vec3<i32>((_e739 + vec3<f32>(0f, 1f, 1f))));
                let _e869 = ((((_e860.x * 1597334677u) ^ (_e860.y * 3812015801u)) ^ (_e860.z * 2798796415u)) * 1597334677u);
                let _e878 = bitcast<vec3<u32>>(vec3<i32>((_e739 + vec3<f32>(1f, 1f, 1f))));
                let _e887 = ((((_e878.x * 1597334677u) ^ (_e878.y * 3812015801u)) ^ (_e878.z * 2798796415u)) * 1597334677u);
                let _e900 = mix(0.45f, 0.05f, _e558);
                phi_26084_ = smoothstep(-(_e900), _e900, ((_e572 + -24.45f) + ((((mix(mix(mix((f32(((_e593 ^ (_e593 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e611 ^ (_e611 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e582.x), mix((f32(((_e631 ^ (_e631 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e649 ^ (_e649 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e582.x), _e582.y), mix(mix((f32(((_e670 ^ (_e670 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e688 ^ (_e688 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e582.x), mix((f32(((_e707 ^ (_e707 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e725 ^ (_e725 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e582.x), _e582.y), _e582.z) * 0.65f) + (mix(mix(mix((f32(((_e755 ^ (_e755 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e773 ^ (_e773 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e744.x), mix((f32(((_e793 ^ (_e793 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e811 ^ (_e811 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e744.x), _e744.y), mix(mix((f32(((_e832 ^ (_e832 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e850 ^ (_e850 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e744.x), mix((f32(((_e869 ^ (_e869 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e887 ^ (_e887 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e744.x), _e744.y), _e744.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e558))));
                break;
            }
        }
        let _e909 = phi_26084_;
        let _e911 = local_27;
        let _e9568 = local_106;
        phi_27121_ = _e9568;
        phi_27047_ = _e909;
        phi_26458_ = mix(_e521, ((_e483 * _e911) * mix(vec3<f32>(1f, 1f, 1f), (_e488 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e909));
    }
    let _e919 = phi_27121_;
    let _e921 = phi_27047_;
    let _e923 = phi_26458_;
    let _e924 = global_12;
    let _e925 = normalize(_e924);
    let _e928 = global_11.member_6[3u];
    let _e929 = (_e928 < -0.5f);
    phi_26930_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_26098_ = _e479;
    phi_26090_ = _e925;
    if _e929 {
        let _e930 = textureSample(global_25, global_8, _e309);
        let _e931 = global_13;
        let _e932 = _e931.xyz;
        let _e935 = (_e932 - (_e925 * dot(_e925, _e932)));
        phi_26089_ = _e925;
        if (dot(_e935, _e935) > 0.000000000001f) {
            let _e938 = normalize(_e935);
            let _e941 = global_13[3u];
            phi_26089_ = normalize((((_e938 * ((_e930.x * 2f) - 1f)) + ((cross(_e925, _e938) * select(1f, -1f, (_e941 < 0f))) * ((_e930.y * 2f) - 1f))) + (_e925 * ((_e930.z * 2f) - 1f))));
        }
        let _e961 = phi_26089_;
        phi_26116_ = _e479;
        if _e327 {
            let _e962 = global_15;
            let _e963 = global_16;
            let _e964 = global_17;
            phi_26116_ = normalize((transpose(mat3x3<f32>(_e962, _e963, _e964)) * _e961));
        }
        let _e970 = phi_26116_;
        phi_26930_ = _e930;
        phi_26098_ = _e970;
        phi_26090_ = _e961;
    }
    let _e972 = phi_26930_;
    let _e974 = phi_26098_;
    let _e976 = phi_26090_;
    let _e979 = global_11.member_6[1u];
    let _e980 = (_e979 > 0.5f);
    if (_e980 && _e327) {
        let _e984 = global_11.member_7[1u];
        let _e987 = ((_e984 > 0.5f) && (_e984 < 1.5f));
        let _e989 = sign((_e974 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_26222_ = vec3<f32>(0f, 0f, 0f);
        if (_e477.x > 0f) {
            let _e992 = vec3(_e987);
            let _e993 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e992);
            let _e994 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e992);
            let _e996 = vec3<f32>(_e989.x, 0f, 0f);
            let _e999 = textureSampleGrad(global_18, global_8, _e475, _e473.xy, _e473.zw);
            let _e1002 = global_11.member_6[2u];
            if (_e1002 > 0.5f) {
                if (_e1002 > 1.5f) {
                    phi_26171_ = _e999.xw;
                } else {
                    phi_26171_ = _e999.xy;
                }
                let _e1008 = phi_26171_;
                let _e1010 = ((_e1008 * 2f) - vec2<f32>(1f, 1f));
                phi_26172_ = vec3<f32>(_e1010.x, _e1010.y, sqrt(clamp((1f - dot(_e1010, _e1010)), 0f, 1f)));
            } else {
                phi_26172_ = ((_e999.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1022 = phi_26172_;
            let _e1025 = global_11.member_4[2u];
            let _e1027 = (_e1022.xy * _e1025);
            let _e1032 = vec3<f32>(_e1027.x, _e1022.y, _e1022.z);
            let _e1042 = (vec3<f32>(dot(_e974, _e993), dot(_e974, _e994), dot(_e974, _e996)) + vec3<f32>(0f, 0f, 1f));
            let _e1043 = (vec3<f32>(_e1032.x, _e1027.y, _e1032.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1049 = (((_e1042 * dot(_e1042, _e1043)) / vec3(_e1042.z)) - _e1043);
            phi_26222_ = ((((_e993 * _e1049.x) + (_e994 * _e1049.y)) + (_e996 * _e1049.z)) * _e477.x);
        }
        let _e1060 = phi_26222_;
        phi_26271_ = _e1060;
        if (_e477.y > 0f) {
            let _e1064 = vec3((_e984 > 1.5f));
            let _e1065 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1064);
            let _e1066 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1064);
            let _e1068 = vec3<f32>(0f, _e989.y, 0f);
            let _e1071 = textureSampleGrad(global_18, global_8, _e471, _e469.xy, _e469.zw);
            let _e1074 = global_11.member_6[2u];
            if (_e1074 > 0.5f) {
                if (_e1074 > 1.5f) {
                    phi_26215_ = _e1071.xw;
                } else {
                    phi_26215_ = _e1071.xy;
                }
                let _e1080 = phi_26215_;
                let _e1082 = ((_e1080 * 2f) - vec2<f32>(1f, 1f));
                phi_26216_ = vec3<f32>(_e1082.x, _e1082.y, sqrt(clamp((1f - dot(_e1082, _e1082)), 0f, 1f)));
            } else {
                phi_26216_ = ((_e1071.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1094 = phi_26216_;
            let _e1097 = global_11.member_4[2u];
            let _e1099 = (_e1094.xy * _e1097);
            let _e1104 = vec3<f32>(_e1099.x, _e1094.y, _e1094.z);
            let _e1114 = (vec3<f32>(dot(_e974, _e1065), dot(_e974, _e1066), dot(_e974, _e1068)) + vec3<f32>(0f, 0f, 1f));
            let _e1115 = (vec3<f32>(_e1104.x, _e1099.y, _e1104.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1121 = (((_e1114 * dot(_e1114, _e1115)) / vec3(_e1114.z)) - _e1115);
            phi_26271_ = (_e1060 + ((((_e1065 * _e1121.x) + (_e1066 * _e1121.y)) + (_e1068 * _e1121.z)) * _e477.y));
        }
        let _e1133 = phi_26271_;
        phi_26272_ = _e1133;
        if (_e477.z > 0f) {
            let _e1136 = vec3(_e987);
            let _e1137 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1136);
            let _e1138 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1136);
            let _e1140 = vec3<f32>(0f, 0f, _e989.z);
            let _e1143 = textureSampleGrad(global_18, global_8, _e467, _e465.xy, _e465.zw);
            let _e1146 = global_11.member_6[2u];
            if (_e1146 > 0.5f) {
                if (_e1146 > 1.5f) {
                    phi_26264_ = _e1143.xw;
                } else {
                    phi_26264_ = _e1143.xy;
                }
                let _e1152 = phi_26264_;
                let _e1154 = ((_e1152 * 2f) - vec2<f32>(1f, 1f));
                phi_26265_ = vec3<f32>(_e1154.x, _e1154.y, sqrt(clamp((1f - dot(_e1154, _e1154)), 0f, 1f)));
            } else {
                phi_26265_ = ((_e1143.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1166 = phi_26265_;
            let _e1169 = global_11.member_4[2u];
            let _e1171 = (_e1166.xy * _e1169);
            let _e1176 = vec3<f32>(_e1171.x, _e1166.y, _e1166.z);
            let _e1186 = (vec3<f32>(dot(_e974, _e1137), dot(_e974, _e1138), dot(_e974, _e1140)) + vec3<f32>(0f, 0f, 1f));
            let _e1187 = (vec3<f32>(_e1176.x, _e1171.y, _e1176.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1193 = (((_e1186 * dot(_e1186, _e1187)) / vec3(_e1186.z)) - _e1187);
            phi_26272_ = (_e1133 + ((((_e1137 * _e1193.x) + (_e1138 * _e1193.y)) + (_e1140 * _e1193.z)) * _e477.z));
        }
        let _e1205 = phi_26272_;
        let _e1206 = global_15;
        let _e1207 = global_16;
        let _e1208 = global_17;
        let _e1211 = cross(_e1206, _e1207);
        phi_26276_ = normalize(((mat3x3<f32>(cross(_e1207, _e1208), cross(_e1208, _e1206), _e1211) * _e1205) * select(1f, -1f, (dot(_e1211, _e1208) < 0f))));
    } else {
        phi_26277_ = _e976;
        if _e980 {
            let _e1219 = global_13;
            let _e1220 = _e1219.xyz;
            let _e1223 = (_e1220 - (_e976 * dot(_e976, _e1220)));
            phi_26278_ = _e976;
            if (dot(_e1223, _e1223) > 0.000000000001f) {
                let _e1226 = normalize(_e1223);
                let _e1229 = global_13[3u];
                let _e1233 = textureSample(global_18, global_8, _e323);
                let _e1236 = global_11.member_6[2u];
                if (_e1236 > 0.5f) {
                    if (_e1236 > 1.5f) {
                        phi_26092_ = _e1233.xw;
                    } else {
                        phi_26092_ = _e1233.xy;
                    }
                    let _e1242 = phi_26092_;
                    let _e1244 = ((_e1242 * 2f) - vec2<f32>(1f, 1f));
                    phi_26093_ = vec3<f32>(_e1244.x, _e1244.y, sqrt(clamp((1f - dot(_e1244, _e1244)), 0f, 1f)));
                } else {
                    phi_26093_ = ((_e1233.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1256 = phi_26093_;
                let _e1259 = global_11.member_4[2u];
                let _e1261 = (_e1256.xy * _e1259);
                phi_26278_ = normalize((((_e1226 * _e1261.x) + ((cross(_e976, _e1226) * select(1f, -1f, (_e1229 < 0f))) * _e1261.y)) + (_e976 * _e1256.z)));
            }
            let _e1272 = phi_26278_;
            phi_26277_ = _e1272;
        }
        let _e1274 = phi_26277_;
        phi_26276_ = _e1274;
    }
    let _e1276 = phi_26276_;
    let _e1279 = global_11.member_5[3u];
    let _e1280 = (_e1279 > 0.5f);
    if _e1280 {
        let _e1283 = global_11.member_1[2u];
        phi_26273_ = clamp(_e1283, 0f, 1f);
    } else {
        phi_26273_ = 0f;
    }
    let _e1286 = phi_26273_;
    phi_5356_ = _e1280;
    if _e1280 {
        let _e1287 = global_29;
        phi_5356_ = !(_e1287);
    }
    let _e1290 = phi_5356_;
    phi_26388_ = _e1276;
    if (_e1290 && (_e1286 <= 0f)) {
        phi_26388_ = -(_e1276);
    }
    let _e1295 = phi_26388_;
    let _e1297 = global.member_4;
    let _e1299 = normalize(_e1297.xyz);
    let _e1301 = global.member_6;
    let _e1302 = _e1301.xyz;
    let _e1303 = global_20;
    let _e1304 = (_e1302 - _e1303);
    let _e1305 = normalize(_e1304);
    let _e1307 = normalize((_e1299 + _e1305));
    let _e1308 = global_29;
    let _e1310 = (_e925 * select(-1f, 1f, _e1308));
    let _e1312 = global_30[0u];
    let _e1313 = (_e1312 > 0.5f);
    let _e1316 = global.member_5[3u];
    phi_27240_ = 1f;
    phi_27188_ = _e923;
    if ((_e1316 > 0.5f) && _e1313) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1322 = global.member_21[0u];
                let _e1323 = i32(_e1322);
                let _e1325 = global.member_20;
                let _e1330 = global.member_20[3u];
                let _e1331 = (dot(_e1325.xyz, _e1303) + _e1330);
                phi_26279_ = 0i;
                local_47 = _e1331;
                local_48 = _e1331;
                local_49 = _e1331;
                loop {
                    let _e1333 = phi_26279_;
                    local_28 = _e1333;
                    local_29 = _e1333;
                    local_30 = _e1333;
                    local_31 = _e1333;
                    local_32 = _e1333;
                    local_33 = _e1333;
                    local_34 = _e1333;
                    local_39 = _e1333;
                    local_40 = _e1333;
                    local_41 = _e1333;
                    let _e1335 = (_e1333 < (_e1323 - 1i));
                    phi_8106_ = _e1335;
                    if _e1335 {
                        let _e1338 = global.member_16[_e1333];
                        phi_8106_ = (_e1331 > _e1338);
                    }
                    let _e1341 = phi_8106_;
                    if _e1341 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_26279_ = (_e1333 + 1i);
                    }
                }
                let _e1345 = local_28;
                let _e1347 = global.member_16[_e1345];
                if (_e1331 > _e1347) {
                    phi_26357_ = vec3<f32>(1f, 1f, 1f);
                    phi_26356_ = 1f;
                    break;
                }
                let _e1349 = dot(_e1310, _e1299);
                let _e1353 = sqrt(max((1f - (_e1349 * _e1349)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1357 = global.member_25[2u];
                        let _e1358 = (_e1357 <= 0f);
                        local_35 = _e1357;
                        local_42 = _e1358;
                        local_43 = _e1357;
                        if _e1358 {
                            let _e1361 = global.member_22[2u];
                            phi_26281_ = _e1361;
                            break;
                        }
                        let _e1364 = global.member_14[0i];
                        let _e1367 = local_29;
                        let _e1369 = global.member_14[_e1367];
                        let _e1389 = global.member_25[3u];
                        phi_26281_ = max((_e1389 * (length(vec3<f32>(_e1369[0].x, _e1369[1].x, _e1369[2].x)) / length(vec3<f32>(_e1364[0].x, _e1364[1].x, _e1364[2].x)))), min(_e1389, 1f));
                        break;
                    }
                }
                let _e1394 = phi_26281_;
                let _e1397 = local_30;
                let _e1399 = global.member_18[_e1397];
                let _e1404 = (_e1303 + (_e1310 * (_e1399 * (1f + (_e1394 * _e1353)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1408 = local_31;
                        let _e1410 = global.member_14[_e1408];
                        let _e1415 = (_e1410 * vec4<f32>(_e1404.x, _e1404.y, _e1404.z, 1f));
                        let _e1417 = (_e1415.x < 0f);
                        phi_8296_ = _e1417;
                        if !(_e1417) {
                            phi_8296_ = (_e1415.x > 1f);
                        }
                        let _e1421 = phi_8296_;
                        phi_8303_ = _e1421;
                        if !(_e1421) {
                            phi_8303_ = (_e1415.y < 0f);
                        }
                        let _e1426 = phi_8303_;
                        phi_8310_ = _e1426;
                        if !(_e1426) {
                            phi_8310_ = (_e1415.y > 1f);
                        }
                        let _e1431 = phi_8310_;
                        if _e1431 {
                            phi_26299_ = 1f;
                            break;
                        }
                        let _e1433 = local_32;
                        let _e1437 = local_33;
                        let _e1443 = global.member_23;
                        let _e1444 = _e1443.xy;
                        let _e1445 = (vec2<f32>(f32((_e1433 & 1i)), f32((_e1437 >> bitcast<u32>(1i)))) * _e1444);
                        let _e1450 = local_34;
                        let _e1452 = global.member_19[_e1450];
                        let _e1453 = (min(_e1415.z, 1f) - _e1452);
                        let _e1456 = (_e1445 + (_e1415.xy * _e1444));
                        let _e1458 = global.member_22;
                        let _e1459 = _e1458.xy;
                        let _e1460 = (_e1459 * 0.5f);
                        let _e1461 = (_e1445 + _e1460);
                        let _e1463 = ((_e1445 + _e1444) - _e1460);
                        let _e1468 = vec4<f32>(_e1461.x, _e1461.y, _e1463.x, _e1463.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1471 = local_35;
                                let _e1472 = i32(_e1471);
                                if (_e1472 > 0i) {
                                    let _e1475 = global_3;
                                    let _e1479 = global.member_10[3u];
                                    let _e1487 = (fract((52.982918f * fract(dot((_e1475.xy + vec2((5.588238f * _e1479))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_26298_ = vec2<f32>(cos(_e1487), sin(_e1487));
                                    phi_26296_ = 0f;
                                    phi_26295_ = 0f;
                                    phi_26294_ = 0i;
                                    loop {
                                        let _e1494 = phi_26298_;
                                        let _e1496 = phi_26296_;
                                        let _e1498 = phi_26295_;
                                        let _e1500 = phi_26294_;
                                        local_36 = _e1498;
                                        local_37 = _e1496;
                                        if (_e1500 < _e1472) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1504 = ((f32(_e1500) + 0.5f) * (1f / f32(_e1472)));
                                            let _e1508 = (1f - (0.5f * _e1504));
                                            let _e1513 = clamp((_e1456 + ((_e1494 * sqrt(_e1504)) * (_e1459 * _e1394))), _e1468.xy, _e1468.zw);
                                            let _e1518 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1513.x, _e1513.y, _e1453).xy, _e1453);
                                            phi_26298_ = vec2<f32>(((_e1494.x * -0.7373688f) - (_e1494.y * 0.6754903f)), ((_e1494.x * 0.6754903f) + (_e1494.y * -0.7373688f)));
                                            phi_26296_ = (_e1496 + _e1508);
                                            phi_26295_ = (_e1498 + (_e1508 * _e1518));
                                            phi_26294_ = (_e1500 + 1i);
                                        }
                                    }
                                    let _e1533 = local_36;
                                    let _e1535 = local_37;
                                    phi_26297_ = (_e1533 / _e1535);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1540 = global.member_22[2u];
                                        let _e1541 = i32(_e1540);
                                        if (_e1541 <= 0i) {
                                            let _e1545 = clamp(_e1456, _e1468.xy, _e1468.zw);
                                            let _e1550 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1545.x, _e1545.y, _e1453).xy, _e1453);
                                            phi_26293_ = _e1550;
                                            break;
                                        }
                                        let _e1552 = ((_e1456 / _e1459) + vec2<f32>(0.5f, 0.5f));
                                        let _e1553 = floor(_e1552);
                                        let _e1554 = (_e1552 - _e1553);
                                        let _e1556 = (_e1541 == 1i);
                                        if _e1556 {
                                            let _e1557 = (_e1554 * 2f);
                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e1557);
                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e1557);
                                            let _e1563 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e1554) / _e1563) - vec2<f32>(1f, 1f));
                                            let _e1567 = local_23[1i];
                                            local_24[1i] = ((_e1554 / _e1567) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1571 = (_e1554 * 3f);
                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e1571);
                                            local_23[1i] = vec2<f32>(7f, 7f);
                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e1571);
                                            let _e1579 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e1554 * 2f)) / _e1579) - vec2<f32>(2f, 2f));
                                            let _e1584 = local_23[1i];
                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e1554) / _e1584);
                                            let _e1587 = local_23[2i];
                                            local_24[2i] = ((_e1554 / _e1587) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1592 = select(3i, 2i, _e1556);
                                        phi_26286_ = 0f;
                                        phi_26283_ = 0i;
                                        loop {
                                            let _e1594 = phi_26286_;
                                            let _e1596 = phi_26283_;
                                            local_38 = _e1594;
                                            if (_e1596 < _e1592) {
                                                phi_26292_ = _e1594;
                                                phi_26289_ = 0i;
                                                loop {
                                                    let _e1599 = phi_26292_;
                                                    let _e1601 = phi_26289_;
                                                    local_107 = _e1599;
                                                    if (_e1601 < _e1592) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1605 = local_24[_e1601][0u];
                                                        let _e1608 = local_24[_e1596][1u];
                                                        let _e1614 = clamp((_e1459 * ((_e1553 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1605, _e1608))), _e1468.xy, _e1468.zw);
                                                        let _e1617 = local_23[_e1601][0u];
                                                        let _e1620 = local_23[_e1596][1u];
                                                        let _e1626 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1614.x, _e1614.y, _e1453).xy, _e1453);
                                                        phi_26292_ = (_e1599 + ((_e1617 * _e1620) * _e1626));
                                                        phi_26289_ = (_e1601 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9615 = local_107;
                                                phi_26286_ = _e9615;
                                                phi_26283_ = (_e1596 + 1i);
                                            }
                                        }
                                        let _e1632 = local_38;
                                        phi_26293_ = (_e1632 * select(0.0069444445f, 0.0625f, _e1556));
                                        break;
                                    }
                                }
                                let _e1635 = phi_26293_;
                                phi_26297_ = _e1635;
                                break;
                            }
                        }
                        let _e1637 = phi_26297_;
                        phi_26299_ = _e1637;
                        break;
                    }
                }
                let _e1639 = phi_26299_;
                local_25 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1641 = local_39;
                let _e1643 = local_25[_e1641];
                let _e1646 = local_40;
                let _e1648 = global.member_17[_e1646];
                phi_26354_ = _e1639;
                phi_26351_ = _e1643;
                if (_e1331 > _e1648) {
                    let _e1652 = ((_e1331 - _e1648) / (_e1347 - _e1648));
                    let _e1654 = local_41;
                    let _e1655 = (_e1654 + 1i);
                    if (_e1655 < _e1323) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1659 = local_42;
                                if _e1659 {
                                    let _e1662 = global.member_22[2u];
                                    phi_26310_ = _e1662;
                                    break;
                                }
                                let _e1665 = global.member_14[0i];
                                let _e1668 = global.member_14[_e1655];
                                let _e1688 = global.member_25[3u];
                                phi_26310_ = max((_e1688 * (length(vec3<f32>(_e1668[0].x, _e1668[1].x, _e1668[2].x)) / length(vec3<f32>(_e1665[0].x, _e1665[1].x, _e1665[2].x)))), min(_e1688, 1f));
                                break;
                            }
                        }
                        let _e1693 = phi_26310_;
                        let _e1696 = global.member_18[_e1655];
                        let _e1701 = (_e1303 + (_e1310 * (_e1696 * (1f + (_e1693 * _e1353)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1705 = global.member_14[_e1655];
                                let _e1710 = (_e1705 * vec4<f32>(_e1701.x, _e1701.y, _e1701.z, 1f));
                                let _e1712 = (_e1710.x < 0f);
                                phi_8782_ = _e1712;
                                if !(_e1712) {
                                    phi_8782_ = (_e1710.x > 1f);
                                }
                                let _e1716 = phi_8782_;
                                phi_8789_ = _e1716;
                                if !(_e1716) {
                                    phi_8789_ = (_e1710.y < 0f);
                                }
                                let _e1721 = phi_8789_;
                                phi_8796_ = _e1721;
                                if !(_e1721) {
                                    phi_8796_ = (_e1710.y > 1f);
                                }
                                let _e1726 = phi_8796_;
                                if _e1726 {
                                    phi_26329_ = 1f;
                                    break;
                                }
                                let _e1734 = global.member_23;
                                let _e1735 = _e1734.xy;
                                let _e1736 = (vec2<f32>(f32((_e1655 & 1i)), f32((_e1655 >> bitcast<u32>(1i)))) * _e1735);
                                let _e1741 = global.member_19[_e1655];
                                let _e1742 = (min(_e1710.z, 1f) - _e1741);
                                let _e1745 = (_e1736 + (_e1710.xy * _e1735));
                                let _e1747 = global.member_22;
                                let _e1748 = _e1747.xy;
                                let _e1749 = (_e1748 * 0.5f);
                                let _e1750 = (_e1736 + _e1749);
                                let _e1752 = ((_e1736 + _e1735) - _e1749);
                                let _e1757 = vec4<f32>(_e1750.x, _e1750.y, _e1752.x, _e1752.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1760 = local_43;
                                        let _e1761 = i32(_e1760);
                                        if (_e1761 > 0i) {
                                            let _e1764 = global_3;
                                            let _e1768 = global.member_10[3u];
                                            let _e1776 = (fract((52.982918f * fract(dot((_e1764.xy + vec2((5.588238f * _e1768))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26328_ = vec2<f32>(cos(_e1776), sin(_e1776));
                                            phi_26326_ = 0f;
                                            phi_26325_ = 0f;
                                            phi_26324_ = 0i;
                                            loop {
                                                let _e1783 = phi_26328_;
                                                let _e1785 = phi_26326_;
                                                let _e1787 = phi_26325_;
                                                let _e1789 = phi_26324_;
                                                local_44 = _e1787;
                                                local_45 = _e1785;
                                                if (_e1789 < _e1761) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1793 = ((f32(_e1789) + 0.5f) * (1f / f32(_e1761)));
                                                    let _e1797 = (1f - (0.5f * _e1793));
                                                    let _e1802 = clamp((_e1745 + ((_e1783 * sqrt(_e1793)) * (_e1748 * _e1693))), _e1757.xy, _e1757.zw);
                                                    let _e1807 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1802.x, _e1802.y, _e1742).xy, _e1742);
                                                    phi_26328_ = vec2<f32>(((_e1783.x * -0.7373688f) - (_e1783.y * 0.6754903f)), ((_e1783.x * 0.6754903f) + (_e1783.y * -0.7373688f)));
                                                    phi_26326_ = (_e1785 + _e1797);
                                                    phi_26325_ = (_e1787 + (_e1797 * _e1807));
                                                    phi_26324_ = (_e1789 + 1i);
                                                }
                                            }
                                            let _e1822 = local_44;
                                            let _e1824 = local_45;
                                            phi_26327_ = (_e1822 / _e1824);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1829 = global.member_22[2u];
                                                let _e1830 = i32(_e1829);
                                                if (_e1830 <= 0i) {
                                                    let _e1834 = clamp(_e1745, _e1757.xy, _e1757.zw);
                                                    let _e1839 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1834.x, _e1834.y, _e1742).xy, _e1742);
                                                    phi_26323_ = _e1839;
                                                    break;
                                                }
                                                let _e1841 = ((_e1745 / _e1748) + vec2<f32>(0.5f, 0.5f));
                                                let _e1842 = floor(_e1841);
                                                let _e1843 = (_e1841 - _e1842);
                                                let _e1845 = (_e1830 == 1i);
                                                if _e1845 {
                                                    let _e1846 = (_e1843 * 2f);
                                                    local_21[0i] = (vec2<f32>(3f, 3f) - _e1846);
                                                    local_21[1i] = (vec2<f32>(1f, 1f) + _e1846);
                                                    let _e1852 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(2f, 2f) - _e1843) / _e1852) - vec2<f32>(1f, 1f));
                                                    let _e1856 = local_21[1i];
                                                    local_22[1i] = ((_e1843 / _e1856) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1860 = (_e1843 * 3f);
                                                    local_21[0i] = (vec2<f32>(4f, 4f) - _e1860);
                                                    local_21[1i] = vec2<f32>(7f, 7f);
                                                    local_21[2i] = (vec2<f32>(1f, 1f) + _e1860);
                                                    let _e1868 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(3f, 3f) - (_e1843 * 2f)) / _e1868) - vec2<f32>(2f, 2f));
                                                    let _e1873 = local_21[1i];
                                                    local_22[1i] = ((vec2<f32>(3f, 3f) + _e1843) / _e1873);
                                                    let _e1876 = local_21[2i];
                                                    local_22[2i] = ((_e1843 / _e1876) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1881 = select(3i, 2i, _e1845);
                                                phi_26316_ = 0f;
                                                phi_26313_ = 0i;
                                                loop {
                                                    let _e1883 = phi_26316_;
                                                    let _e1885 = phi_26313_;
                                                    local_46 = _e1883;
                                                    if (_e1885 < _e1881) {
                                                        phi_26322_ = _e1883;
                                                        phi_26319_ = 0i;
                                                        loop {
                                                            let _e1888 = phi_26322_;
                                                            let _e1890 = phi_26319_;
                                                            local_108 = _e1888;
                                                            if (_e1890 < _e1881) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1894 = local_22[_e1890][0u];
                                                                let _e1897 = local_22[_e1885][1u];
                                                                let _e1903 = clamp((_e1748 * ((_e1842 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1894, _e1897))), _e1757.xy, _e1757.zw);
                                                                let _e1906 = local_21[_e1890][0u];
                                                                let _e1909 = local_21[_e1885][1u];
                                                                let _e1915 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1903.x, _e1903.y, _e1742).xy, _e1742);
                                                                phi_26322_ = (_e1888 + ((_e1906 * _e1909) * _e1915));
                                                                phi_26319_ = (_e1890 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9640 = local_108;
                                                        phi_26316_ = _e9640;
                                                        phi_26313_ = (_e1885 + 1i);
                                                    }
                                                }
                                                let _e1921 = local_46;
                                                phi_26323_ = (_e1921 * select(0.0069444445f, 0.0625f, _e1845));
                                                break;
                                            }
                                        }
                                        let _e1924 = phi_26323_;
                                        phi_26327_ = _e1924;
                                        break;
                                    }
                                }
                                let _e1926 = phi_26327_;
                                phi_26329_ = _e1926;
                                break;
                            }
                        }
                        let _e1928 = phi_26329_;
                        local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1931 = local_26[_e1655];
                        phi_26355_ = mix(_e1639, _e1928, _e1652);
                        phi_26352_ = mix(_e1643, _e1931, vec3(_e1652));
                    } else {
                        phi_26355_ = mix(_e1639, 1f, _e1652);
                        phi_26352_ = _e1643;
                    }
                    let _e1936 = phi_26355_;
                    let _e1938 = phi_26352_;
                    phi_26354_ = _e1936;
                    phi_26351_ = _e1938;
                }
                let _e1940 = phi_26354_;
                let _e1942 = phi_26351_;
                let _e1945 = global.member_22[3u];
                phi_26357_ = select(vec3<f32>(1f, 1f, 1f), _e1942, vec3((_e1945 > 0.5f)));
                phi_26356_ = _e1940;
                break;
            }
        }
        let _e1950 = phi_26357_;
        let _e1952 = phi_26356_;
        phi_27241_ = _e1952;
        if (_e1952 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1956 = smoothstep(0f, 0.05f, dot(_e1295, _e1299));
                    let _e1959 = global.member_21[1u];
                    if ((_e1959 < 0.5f) || (_e1956 <= 0f)) {
                        phi_26437_ = 1f;
                        break;
                    }
                    let _e1965 = global.member_24[3u];
                    let _e1966 = i32(_e1965);
                    let _e1967 = global_3;
                    let _e1969 = vec2<i32>(_e1967.xy);
                    let _e1979 = i32(_e1959);
                    let _e1981 = local_47;
                    let _e1985 = local_48;
                    phi_26417_ = 0f;
                    phi_26416_ = 255f;
                    phi_26415_ = 0f;
                    phi_26414_ = -1i;
                    phi_26424_ = (0.1f * _e1985);
                    loop {
                        let _e1988 = phi_26417_;
                        let _e1990 = phi_26416_;
                        let _e1992 = phi_26415_;
                        let _e1994 = phi_26414_;
                        let _e1996 = phi_26424_;
                        local_50 = _e1992;
                        local_51 = _e1992;
                        local_52 = _e1988;
                        local_53 = _e1990;
                        if (_e1994 <= 1i) {
                            phi_26432_ = _e1992;
                            phi_26428_ = _e1988;
                            phi_26423_ = _e1996;
                            phi_26419_ = -1i;
                            phi_28847_ = _e1990;
                            loop {
                                let _e1999 = phi_26432_;
                                let _e2001 = phi_26428_;
                                let _e2003 = phi_26423_;
                                let _e2005 = phi_26419_;
                                let _e2007 = phi_28847_;
                                local_109 = _e2001;
                                local_110 = _e2007;
                                local_111 = _e1999;
                                local_112 = _e2003;
                                if (_e2005 <= 1i) {
                                    let _e2010 = ((_e1969 >> bitcast<vec2<u32>>(vec2(_e1966))) + vec2<i32>(_e2005, _e1994));
                                    let _e2012 = (_e2010.x < 0i);
                                    phi_9285_ = _e2012;
                                    if !(_e2012) {
                                        phi_9285_ = (_e2010.y < 0i);
                                    }
                                    let _e2017 = phi_9285_;
                                    phi_9293_ = _e2017;
                                    if !(_e2017) {
                                        phi_9293_ = (_e2010.x >= _e1979);
                                    }
                                    let _e2021 = phi_9293_;
                                    if _e2021 {
                                        phi_28859_ = _e1999;
                                        phi_28858_ = _e2001;
                                        phi_28856_ = _e2003;
                                        phi_28848_ = _e2007;
                                        continue;
                                    }
                                    let _e2026 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1969) / vec2(f32((1i << bitcast<u32>(_e1966))))) - vec2<f32>(_e2010)))), vec2<f32>(0f, 0f));
                                    let _e2029 = (_e2026.x * _e2026.y);
                                    let _e2035 = global_4.member[((_e2010.y * _e1979) + _e2010.x)];
                                    let _e2039 = local_49;
                                    let _e2041 = abs((bitcast<f32>((_e2035 & 4294967040u)) - _e2039));
                                    let _e2042 = (_e2041 < _e2003);
                                    phi_28851_ = _e2007;
                                    if _e2042 {
                                        phi_28851_ = f32((_e2035 & 255u));
                                    }
                                    let _e2046 = phi_28851_;
                                    let _e2047 = select(_e2003, _e2041, _e2042);
                                    if ((_e2029 <= 0f) || (_e2041 > ((0.005f * _e1981) + 0.001f))) {
                                        phi_28859_ = _e1999;
                                        phi_28858_ = _e2001;
                                        phi_28856_ = _e2047;
                                        phi_28848_ = _e2046;
                                        continue;
                                    }
                                    phi_28859_ = (_e1999 + _e2029);
                                    phi_28858_ = (_e2001 + (_e2029 * f32((_e2035 & 255u))));
                                    phi_28856_ = _e2047;
                                    phi_28848_ = _e2046;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2057 = phi_28859_;
                                    let _e2059 = phi_28858_;
                                    let _e2061 = phi_28856_;
                                    let _e2063 = phi_28848_;
                                    phi_26432_ = _e2057;
                                    phi_26428_ = _e2059;
                                    phi_26423_ = _e2061;
                                    phi_26419_ = (_e2005 + 1i);
                                    phi_28847_ = _e2063;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9658 = local_109;
                            phi_26417_ = _e9658;
                            let _e9661 = local_110;
                            phi_26416_ = _e9661;
                            let _e9664 = local_111;
                            phi_26415_ = _e9664;
                            phi_26414_ = (_e1994 + 1i);
                            let _e9668 = local_112;
                            phi_26424_ = _e9668;
                        }
                    }
                    let _e2067 = local_50;
                    if (_e2067 > 0f) {
                        let _e2070 = local_51;
                        let _e2073 = local_52;
                        phi_26418_ = (_e2073 / (255f * _e2070));
                    } else {
                        let _e2076 = local_53;
                        phi_26418_ = (_e2076 * 0.003921569f);
                    }
                    let _e2079 = phi_26418_;
                    phi_26437_ = mix(1f, _e2079, _e1956);
                    break;
                }
            }
            let _e2082 = phi_26437_;
            phi_27241_ = (_e1952 * _e2082);
        }
        let _e2085 = phi_27241_;
        phi_27240_ = _e2085;
        phi_27188_ = (_e923 * _e1950);
    }
    let _e2088 = phi_27240_;
    let _e2090 = phi_27188_;
    let _e2092 = global.member_5;
    let _e2096 = global.member_4[3u];
    let _e2097 = (_e2092.xyz * _e2096);
    let _e2098 = (_e928 > 0.5f);
    if _e2098 {
        phi_26877_ = 1f;
    } else {
        let _e2101 = global_11.member_4[3u];
        if _e327 {
            phi_26770_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e477.x > 0f) {
                let _e2106 = textureSampleGrad(global_25, global_8, _e475, _e473.xy, _e473.zw);
                phi_26770_ = (_e2106 * _e477.x);
            }
            let _e2109 = phi_26770_;
            phi_26874_ = _e2109;
            if (_e477.y > 0f) {
                let _e2114 = textureSampleGrad(global_25, global_8, _e471, _e469.xy, _e469.zw);
                phi_26874_ = (_e2109 + (_e2114 * _e477.y));
            }
            let _e2118 = phi_26874_;
            phi_26875_ = _e2118;
            if (_e477.z > 0f) {
                let _e2123 = textureSampleGrad(global_25, global_8, _e467, _e465.xy, _e465.zw);
                phi_26875_ = (_e2118 + (_e2123 * _e477.z));
            }
            let _e2127 = phi_26875_;
            phi_26876_ = _e2127;
        } else {
            let _e2128 = textureSample(global_25, global_8, _e323);
            phi_26876_ = _e2128;
        }
        let _e2130 = phi_26876_;
        phi_26877_ = (1f + (_e2101 * (_e2130.x - 1f)));
    }
    let _e2136 = phi_26877_;
    phi_26984_ = _e2136;
    if _e929 {
        let _e2139 = global_11.member_4[3u];
        if _e327 {
            phi_26902_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e477.x > 0f) {
                let _e2144 = textureSampleGrad(global_31, global_8, _e475, _e473.xy, _e473.zw);
                phi_26902_ = (_e2144 * _e477.x);
            }
            let _e2147 = phi_26902_;
            phi_26914_ = _e2147;
            if (_e477.y > 0f) {
                let _e2152 = textureSampleGrad(global_31, global_8, _e471, _e469.xy, _e469.zw);
                phi_26914_ = (_e2147 + (_e2152 * _e477.y));
            }
            let _e2156 = phi_26914_;
            phi_26915_ = _e2156;
            if (_e477.z > 0f) {
                let _e2161 = textureSampleGrad(global_31, global_8, _e467, _e465.xy, _e465.zw);
                phi_26915_ = (_e2156 + (_e2161 * _e477.z));
            }
            let _e2165 = phi_26915_;
            phi_26916_ = _e2165;
        } else {
            let _e2166 = textureSample(global_31, global_8, _e323);
            phi_26916_ = _e2166;
        }
        let _e2168 = phi_26916_;
        phi_26984_ = ((1f + (_e2139 * (_e2168.x - 1f))) * _e972.w);
    }
    let _e2176 = phi_26984_;
    let _e2178 = global_13[3u];
    let _e2179 = abs(_e2178);
    phi_27343_ = _e2176;
    if (_e2179 > 0f) {
        phi_27343_ = (_e2176 * min(_e2179, 1f));
    }
    let _e2184 = phi_27343_;
    if !(_e1280) {
        let _e2186 = dot(_e1295, _e1299);
        let _e2193 = global_11.member_1[3u];
        let _e2197 = global_11.member_1[2u];
        let _e2204 = global.member_29[0u];
        if (_e2204 > 0.5f) {
            let _e2207 = global.member_29;
            let _e2214 = ((_e2207.z * _e1295.x) - (_e2207.w * _e1295.z));
            let _e2218 = ((_e2207.w * _e1295.x) + (_e2207.z * _e1295.z));
            let _e2222 = (1.092548f * _e2214);
            local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1295.y), (0.488603f * _e2218), (0.488603f * _e2214), (_e2222 * _e1295.y), ((1.092548f * _e1295.y) * _e2218), (0.315392f * (((3f * _e2218) * _e2218) - 1f)), (_e2222 * _e2218), (0.546274f * ((_e2214 * _e2214) - (_e1295.y * _e1295.y))));
            phi_28152_ = vec3<f32>(0f, 0f, 0f);
            phi_28151_ = 0i;
            loop {
                let _e2237 = phi_28152_;
                let _e2239 = phi_28151_;
                local_54 = _e2237;
                if (_e2239 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2243 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e2239, 0i)), 0i);
                    let _e2246 = local_20[_e2239];
                    phi_28152_ = (_e2237 + (_e2243.xyz * _e2246));
                    phi_28151_ = (_e2239 + 1i);
                }
            }
            let _e2251 = local_54;
            let _e2255 = global.member_29[1u];
            phi_28153_ = (max(_e2251, vec3<f32>(0f, 0f, 0f)) * _e2255);
        } else {
            let _e2258 = global.member_9;
            let _e2261 = global.member_8;
            let _e2270 = global.member_8[3u];
            phi_28153_ = (mix(_e2258.xyz, _e2261.xyz, vec3(((_e1295.y * 0.5f) + 0.5f))) * _e2270);
        }
        let _e2273 = phi_28153_;
        let _e2279 = ((_e2090 * ((_e2273 * _e2184) + ((_e2097 * max(_e2186, 0f)) * _e2088))) + ((_e2097 * ((pow(max(dot(_e1295, _e1307), 0f), _e2193) * _e2197) * step(0f, _e2186))) * _e2088));
        let _e2282 = global.member_34[1u];
        phi_28312_ = _e2279;
        phi_28282_ = _e2273;
        if (_e2282 > 0.5f) {
            let _e2287 = global.member_34[0u];
            phi_28163_ = _e2273;
            phi_28162_ = 0i;
            loop {
                let _e2290 = phi_28163_;
                let _e2292 = phi_28162_;
                local_55 = _e2290;
                local_113 = _e2290;
                if (_e2292 < i32(_e2282)) {
                    let _e2295 = (8i * (i32(_e2287) + _e2292));
                    let _e2299 = global_6.member[(_e2295 + 3i)];
                    let _e2300 = bitcast<vec4<f32>>(_e2299);
                    let _e2303 = global_6.member[_e2295];
                    let _e2304 = bitcast<vec4<f32>>(_e2303);
                    let _e2308 = global_6.member[(_e2295 + 1i)];
                    let _e2309 = bitcast<vec4<f32>>(_e2308);
                    let _e2313 = global_6.member[(_e2295 + 2i)];
                    let _e2314 = bitcast<vec4<f32>>(_e2313);
                    let _e2315 = _e2304.xyz;
                    let _e2319 = _e2309.xyz;
                    let _e2323 = _e2314.xyz;
                    let _e2327 = vec3<f32>((dot(_e2315, _e1303) + _e2304.w), (dot(_e2319, _e1303) + _e2309.w), (dot(_e2323, _e1303) + _e2314.w));
                    let _e2328 = _e2300.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2332 = (_e2328 - abs(_e2327));
                            let _e2337 = min(_e2332.x, min(_e2332.y, _e2332.z));
                            if (_e2337 <= 0f) {
                                phi_28840_ = 0f;
                                break;
                            }
                            if (_e2300.w <= 0f) {
                                phi_28840_ = 1f;
                                break;
                            }
                            let _e2341 = min((_e2337 / _e2300.w), 1f);
                            phi_28840_ = ((_e2341 * _e2341) * (3f - (2f * _e2341)));
                            break;
                        }
                    }
                    let _e2347 = phi_28840_;
                    if (_e2347 <= 0f) {
                        phi_28916_ = _e2290;
                        continue;
                    }
                    let _e2352 = global_6.member[(_e2295 + 4i)];
                    let _e2354 = bitcast<vec4<f32>>(_e2352).xyz;
                    let _e2358 = global_6.member[(_e2295 + 5i)];
                    let _e2359 = bitcast<vec4<f32>>(_e2358);
                    let _e2364 = global_6.member[(_e2295 + 6i)][0u];
                    let _e2365 = bitcast<i32>(_e2364);
                    let _e2366 = dot(_e2315, _e1295);
                    let _e2367 = dot(_e2319, _e1295);
                    let _e2368 = dot(_e2323, _e1295);
                    let _e2369 = vec3<f32>(_e2366, _e2367, _e2368);
                    let _e2375 = ((_e1303 + (_e1295 * _e2359.x)) + (_e1305 * _e2359.y));
                    let _e2390 = clamp(((((vec3<f32>((dot(_e2315, _e2375) + _e2304.w), (dot(_e2319, _e2375) + _e2309.w), (dot(_e2323, _e2375) + _e2314.w)) + _e2328) / max((_e2328 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2354) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2354 - vec3<f32>(1f, 1f, 1f)));
                    let _e2391 = vec3<i32>(_e2354);
                    let _e2395 = min(vec3<i32>(_e2390), max((_e2391 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2397 = (_e2390 - vec3<f32>(_e2395));
                    let _e2398 = (0.488603f * _e2367);
                    let _e2399 = (0.488603f * _e2368);
                    let _e2400 = (0.488603f * _e2366);
                    let _e2401 = (1.092548f * _e2366);
                    let _e2402 = (_e2401 * _e2367);
                    let _e2404 = ((1.092548f * _e2367) * _e2368);
                    let _e2408 = (0.315392f * (((3f * _e2368) * _e2368) - 1f));
                    let _e2409 = (_e2401 * _e2368);
                    let _e2413 = (0.546274f * ((_e2366 * _e2366) - (_e2367 * _e2367)));
                    let _e2414 = (_e2391 - vec3<i32>(1i, 1i, 1i));
                    let _e2415 = min(_e2395, _e2414);
                    let _e2426 = (_e2365 + ((_e2415.x + (_e2391.x * (_e2415.y + (_e2391.y * _e2415.z)))) * 4i));
                    let _e2427 = (vec3<f32>(1f, 1f, 1f) - _e2397);
                    let _e2434 = ((((((vec3<f32>(_e2415) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2354) * _e2328) * 2f) - _e2328) - _e2327);
                    let _e2440 = (dot((_e2434 * inverseSqrt(max(dot(_e2434, _e2434), 0.0000000001f))), _e2369) + 1f);
                    let _e2443 = (_e2427.x * _e2427.y);
                    let _e2450 = (_e2426 + 3i);
                    let _e2454 = global_6.member[_e2450][1u];
                    let _e2459 = (((_e2443 * _e2427.z) * ((0.25f * (_e2440 * _e2440)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2454).y > 0.5f)));
                    let _e2462 = global_6.member[_e2426];
                    let _e2466 = global_6.member[(_e2426 + 1i)];
                    let _e2470 = global_6.member[(_e2426 + 2i)];
                    let _e2473 = global_6.member[_e2450];
                    let _e2475 = unpack2x16float(_e2462.x);
                    let _e2477 = unpack2x16float(_e2462.y);
                    let _e2479 = unpack2x16float(_e2462.z);
                    let _e2481 = unpack2x16float(_e2462.w);
                    let _e2483 = unpack2x16float(_e2466.x);
                    let _e2485 = unpack2x16float(_e2466.y);
                    let _e2487 = unpack2x16float(_e2466.z);
                    let _e2489 = unpack2x16float(_e2466.w);
                    let _e2491 = unpack2x16float(_e2470.x);
                    let _e2493 = unpack2x16float(_e2470.y);
                    let _e2495 = unpack2x16float(_e2470.z);
                    let _e2497 = unpack2x16float(_e2470.w);
                    let _e2499 = unpack2x16float(_e2473.x);
                    let _e2555 = ((((((((((vec3<f32>(_e2475.x, _e2475.y, _e2477.x) * 0.282095f) + (vec3<f32>(_e2477.y, _e2479.x, _e2479.y) * _e2398)) + (vec3<f32>(_e2481.x, _e2481.y, _e2483.x) * _e2399)) + (vec3<f32>(_e2483.y, _e2485.x, _e2485.y) * _e2400)) + (vec3<f32>(_e2487.x, _e2487.y, _e2489.x) * _e2402)) + (vec3<f32>(_e2489.y, _e2491.x, _e2491.y) * _e2404)) + (vec3<f32>(_e2493.x, _e2493.y, _e2495.x) * _e2408)) + (vec3<f32>(_e2495.y, _e2497.x, _e2497.y) * _e2409)) + (vec3<f32>(_e2499.x, _e2499.y, unpack2x16float(_e2473.y).x) * _e2413)) * _e2459);
                    let _e2561 = min((_e2395 + vec3<i32>(1i, 0i, 0i)), _e2414);
                    let _e2570 = (_e2365 + ((_e2561.x + (_e2391.x * (_e2561.y + (_e2391.y * _e2561.z)))) * 4i));
                    let _e2577 = ((((((vec3<f32>(_e2561) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2354) * _e2328) * 2f) - _e2328) - _e2327);
                    let _e2583 = (dot((_e2577 * inverseSqrt(max(dot(_e2577, _e2577), 0.0000000001f))), _e2369) + 1f);
                    let _e2585 = (_e2397.x * _e2427.y);
                    let _e2591 = (_e2570 + 3i);
                    let _e2595 = global_6.member[_e2591][1u];
                    let _e2600 = (((_e2585 * _e2427.z) * ((0.25f * (_e2583 * _e2583)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2595).y > 0.5f)));
                    let _e2603 = global_6.member[_e2570];
                    let _e2607 = global_6.member[(_e2570 + 1i)];
                    let _e2611 = global_6.member[(_e2570 + 2i)];
                    let _e2614 = global_6.member[_e2591];
                    let _e2616 = unpack2x16float(_e2603.x);
                    let _e2618 = unpack2x16float(_e2603.y);
                    let _e2620 = unpack2x16float(_e2603.z);
                    let _e2622 = unpack2x16float(_e2603.w);
                    let _e2624 = unpack2x16float(_e2607.x);
                    let _e2626 = unpack2x16float(_e2607.y);
                    let _e2628 = unpack2x16float(_e2607.z);
                    let _e2630 = unpack2x16float(_e2607.w);
                    let _e2632 = unpack2x16float(_e2611.x);
                    let _e2634 = unpack2x16float(_e2611.y);
                    let _e2636 = unpack2x16float(_e2611.z);
                    let _e2638 = unpack2x16float(_e2611.w);
                    let _e2640 = unpack2x16float(_e2614.x);
                    let _e2696 = ((((((((((vec3<f32>(_e2616.x, _e2616.y, _e2618.x) * 0.282095f) + (vec3<f32>(_e2618.y, _e2620.x, _e2620.y) * _e2398)) + (vec3<f32>(_e2622.x, _e2622.y, _e2624.x) * _e2399)) + (vec3<f32>(_e2624.y, _e2626.x, _e2626.y) * _e2400)) + (vec3<f32>(_e2628.x, _e2628.y, _e2630.x) * _e2402)) + (vec3<f32>(_e2630.y, _e2632.x, _e2632.y) * _e2404)) + (vec3<f32>(_e2634.x, _e2634.y, _e2636.x) * _e2408)) + (vec3<f32>(_e2636.y, _e2638.x, _e2638.y) * _e2409)) + (vec3<f32>(_e2640.x, _e2640.y, unpack2x16float(_e2614.y).x) * _e2413)) * _e2600);
                    let _e2703 = min((_e2395 + vec3<i32>(0i, 1i, 0i)), _e2414);
                    let _e2712 = (_e2365 + ((_e2703.x + (_e2391.x * (_e2703.y + (_e2391.y * _e2703.z)))) * 4i));
                    let _e2719 = ((((((vec3<f32>(_e2703) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2354) * _e2328) * 2f) - _e2328) - _e2327);
                    let _e2725 = (dot((_e2719 * inverseSqrt(max(dot(_e2719, _e2719), 0.0000000001f))), _e2369) + 1f);
                    let _e2727 = (_e2427.x * _e2397.y);
                    let _e2733 = (_e2712 + 3i);
                    let _e2737 = global_6.member[_e2733][1u];
                    let _e2742 = (((_e2727 * _e2427.z) * ((0.25f * (_e2725 * _e2725)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2737).y > 0.5f)));
                    let _e2745 = global_6.member[_e2712];
                    let _e2749 = global_6.member[(_e2712 + 1i)];
                    let _e2753 = global_6.member[(_e2712 + 2i)];
                    let _e2756 = global_6.member[_e2733];
                    let _e2758 = unpack2x16float(_e2745.x);
                    let _e2760 = unpack2x16float(_e2745.y);
                    let _e2762 = unpack2x16float(_e2745.z);
                    let _e2764 = unpack2x16float(_e2745.w);
                    let _e2766 = unpack2x16float(_e2749.x);
                    let _e2768 = unpack2x16float(_e2749.y);
                    let _e2770 = unpack2x16float(_e2749.z);
                    let _e2772 = unpack2x16float(_e2749.w);
                    let _e2774 = unpack2x16float(_e2753.x);
                    let _e2776 = unpack2x16float(_e2753.y);
                    let _e2778 = unpack2x16float(_e2753.z);
                    let _e2780 = unpack2x16float(_e2753.w);
                    let _e2782 = unpack2x16float(_e2756.x);
                    let _e2838 = ((((((((((vec3<f32>(_e2758.x, _e2758.y, _e2760.x) * 0.282095f) + (vec3<f32>(_e2760.y, _e2762.x, _e2762.y) * _e2398)) + (vec3<f32>(_e2764.x, _e2764.y, _e2766.x) * _e2399)) + (vec3<f32>(_e2766.y, _e2768.x, _e2768.y) * _e2400)) + (vec3<f32>(_e2770.x, _e2770.y, _e2772.x) * _e2402)) + (vec3<f32>(_e2772.y, _e2774.x, _e2774.y) * _e2404)) + (vec3<f32>(_e2776.x, _e2776.y, _e2778.x) * _e2408)) + (vec3<f32>(_e2778.y, _e2780.x, _e2780.y) * _e2409)) + (vec3<f32>(_e2782.x, _e2782.y, unpack2x16float(_e2756.y).x) * _e2413)) * _e2742);
                    let _e2845 = min((_e2395 + vec3<i32>(1i, 1i, 0i)), _e2414);
                    let _e2854 = (_e2365 + ((_e2845.x + (_e2391.x * (_e2845.y + (_e2391.y * _e2845.z)))) * 4i));
                    let _e2861 = ((((((vec3<f32>(_e2845) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2354) * _e2328) * 2f) - _e2328) - _e2327);
                    let _e2867 = (dot((_e2861 * inverseSqrt(max(dot(_e2861, _e2861), 0.0000000001f))), _e2369) + 1f);
                    let _e2868 = (_e2397.x * _e2397.y);
                    let _e2874 = (_e2854 + 3i);
                    let _e2878 = global_6.member[_e2874][1u];
                    let _e2883 = (((_e2868 * _e2427.z) * ((0.25f * (_e2867 * _e2867)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2878).y > 0.5f)));
                    let _e2886 = global_6.member[_e2854];
                    let _e2890 = global_6.member[(_e2854 + 1i)];
                    let _e2894 = global_6.member[(_e2854 + 2i)];
                    let _e2897 = global_6.member[_e2874];
                    let _e2899 = unpack2x16float(_e2886.x);
                    let _e2901 = unpack2x16float(_e2886.y);
                    let _e2903 = unpack2x16float(_e2886.z);
                    let _e2905 = unpack2x16float(_e2886.w);
                    let _e2907 = unpack2x16float(_e2890.x);
                    let _e2909 = unpack2x16float(_e2890.y);
                    let _e2911 = unpack2x16float(_e2890.z);
                    let _e2913 = unpack2x16float(_e2890.w);
                    let _e2915 = unpack2x16float(_e2894.x);
                    let _e2917 = unpack2x16float(_e2894.y);
                    let _e2919 = unpack2x16float(_e2894.z);
                    let _e2921 = unpack2x16float(_e2894.w);
                    let _e2923 = unpack2x16float(_e2897.x);
                    let _e2979 = ((((((((((vec3<f32>(_e2899.x, _e2899.y, _e2901.x) * 0.282095f) + (vec3<f32>(_e2901.y, _e2903.x, _e2903.y) * _e2398)) + (vec3<f32>(_e2905.x, _e2905.y, _e2907.x) * _e2399)) + (vec3<f32>(_e2907.y, _e2909.x, _e2909.y) * _e2400)) + (vec3<f32>(_e2911.x, _e2911.y, _e2913.x) * _e2402)) + (vec3<f32>(_e2913.y, _e2915.x, _e2915.y) * _e2404)) + (vec3<f32>(_e2917.x, _e2917.y, _e2919.x) * _e2408)) + (vec3<f32>(_e2919.y, _e2921.x, _e2921.y) * _e2409)) + (vec3<f32>(_e2923.x, _e2923.y, unpack2x16float(_e2897.y).x) * _e2413)) * _e2883);
                    let _e2986 = min((_e2395 + vec3<i32>(0i, 0i, 1i)), _e2414);
                    let _e2995 = (_e2365 + ((_e2986.x + (_e2391.x * (_e2986.y + (_e2391.y * _e2986.z)))) * 4i));
                    let _e3002 = ((((((vec3<f32>(_e2986) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2354) * _e2328) * 2f) - _e2328) - _e2327);
                    let _e3008 = (dot((_e3002 * inverseSqrt(max(dot(_e3002, _e3002), 0.0000000001f))), _e2369) + 1f);
                    let _e3015 = (_e2995 + 3i);
                    let _e3019 = global_6.member[_e3015][1u];
                    let _e3024 = (((_e2443 * _e2397.z) * ((0.25f * (_e3008 * _e3008)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3019).y > 0.5f)));
                    let _e3027 = global_6.member[_e2995];
                    let _e3031 = global_6.member[(_e2995 + 1i)];
                    let _e3035 = global_6.member[(_e2995 + 2i)];
                    let _e3038 = global_6.member[_e3015];
                    let _e3040 = unpack2x16float(_e3027.x);
                    let _e3042 = unpack2x16float(_e3027.y);
                    let _e3044 = unpack2x16float(_e3027.z);
                    let _e3046 = unpack2x16float(_e3027.w);
                    let _e3048 = unpack2x16float(_e3031.x);
                    let _e3050 = unpack2x16float(_e3031.y);
                    let _e3052 = unpack2x16float(_e3031.z);
                    let _e3054 = unpack2x16float(_e3031.w);
                    let _e3056 = unpack2x16float(_e3035.x);
                    let _e3058 = unpack2x16float(_e3035.y);
                    let _e3060 = unpack2x16float(_e3035.z);
                    let _e3062 = unpack2x16float(_e3035.w);
                    let _e3064 = unpack2x16float(_e3038.x);
                    let _e3120 = ((((((((((vec3<f32>(_e3040.x, _e3040.y, _e3042.x) * 0.282095f) + (vec3<f32>(_e3042.y, _e3044.x, _e3044.y) * _e2398)) + (vec3<f32>(_e3046.x, _e3046.y, _e3048.x) * _e2399)) + (vec3<f32>(_e3048.y, _e3050.x, _e3050.y) * _e2400)) + (vec3<f32>(_e3052.x, _e3052.y, _e3054.x) * _e2402)) + (vec3<f32>(_e3054.y, _e3056.x, _e3056.y) * _e2404)) + (vec3<f32>(_e3058.x, _e3058.y, _e3060.x) * _e2408)) + (vec3<f32>(_e3060.y, _e3062.x, _e3062.y) * _e2409)) + (vec3<f32>(_e3064.x, _e3064.y, unpack2x16float(_e3038.y).x) * _e2413)) * _e3024);
                    let _e3127 = min((_e2395 + vec3<i32>(1i, 0i, 1i)), _e2414);
                    let _e3136 = (_e2365 + ((_e3127.x + (_e2391.x * (_e3127.y + (_e2391.y * _e3127.z)))) * 4i));
                    let _e3143 = ((((((vec3<f32>(_e3127) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2354) * _e2328) * 2f) - _e2328) - _e2327);
                    let _e3149 = (dot((_e3143 * inverseSqrt(max(dot(_e3143, _e3143), 0.0000000001f))), _e2369) + 1f);
                    let _e3155 = (_e3136 + 3i);
                    let _e3159 = global_6.member[_e3155][1u];
                    let _e3164 = (((_e2585 * _e2397.z) * ((0.25f * (_e3149 * _e3149)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3159).y > 0.5f)));
                    let _e3167 = global_6.member[_e3136];
                    let _e3171 = global_6.member[(_e3136 + 1i)];
                    let _e3175 = global_6.member[(_e3136 + 2i)];
                    let _e3178 = global_6.member[_e3155];
                    let _e3180 = unpack2x16float(_e3167.x);
                    let _e3182 = unpack2x16float(_e3167.y);
                    let _e3184 = unpack2x16float(_e3167.z);
                    let _e3186 = unpack2x16float(_e3167.w);
                    let _e3188 = unpack2x16float(_e3171.x);
                    let _e3190 = unpack2x16float(_e3171.y);
                    let _e3192 = unpack2x16float(_e3171.z);
                    let _e3194 = unpack2x16float(_e3171.w);
                    let _e3196 = unpack2x16float(_e3175.x);
                    let _e3198 = unpack2x16float(_e3175.y);
                    let _e3200 = unpack2x16float(_e3175.z);
                    let _e3202 = unpack2x16float(_e3175.w);
                    let _e3204 = unpack2x16float(_e3178.x);
                    let _e3260 = ((((((((((vec3<f32>(_e3180.x, _e3180.y, _e3182.x) * 0.282095f) + (vec3<f32>(_e3182.y, _e3184.x, _e3184.y) * _e2398)) + (vec3<f32>(_e3186.x, _e3186.y, _e3188.x) * _e2399)) + (vec3<f32>(_e3188.y, _e3190.x, _e3190.y) * _e2400)) + (vec3<f32>(_e3192.x, _e3192.y, _e3194.x) * _e2402)) + (vec3<f32>(_e3194.y, _e3196.x, _e3196.y) * _e2404)) + (vec3<f32>(_e3198.x, _e3198.y, _e3200.x) * _e2408)) + (vec3<f32>(_e3200.y, _e3202.x, _e3202.y) * _e2409)) + (vec3<f32>(_e3204.x, _e3204.y, unpack2x16float(_e3178.y).x) * _e2413)) * _e3164);
                    let _e3267 = min((_e2395 + vec3<i32>(0i, 1i, 1i)), _e2414);
                    let _e3276 = (_e2365 + ((_e3267.x + (_e2391.x * (_e3267.y + (_e2391.y * _e3267.z)))) * 4i));
                    let _e3283 = ((((((vec3<f32>(_e3267) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2354) * _e2328) * 2f) - _e2328) - _e2327);
                    let _e3289 = (dot((_e3283 * inverseSqrt(max(dot(_e3283, _e3283), 0.0000000001f))), _e2369) + 1f);
                    let _e3295 = (_e3276 + 3i);
                    let _e3299 = global_6.member[_e3295][1u];
                    let _e3304 = (((_e2727 * _e2397.z) * ((0.25f * (_e3289 * _e3289)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3299).y > 0.5f)));
                    let _e3307 = global_6.member[_e3276];
                    let _e3311 = global_6.member[(_e3276 + 1i)];
                    let _e3315 = global_6.member[(_e3276 + 2i)];
                    let _e3318 = global_6.member[_e3295];
                    let _e3320 = unpack2x16float(_e3307.x);
                    let _e3322 = unpack2x16float(_e3307.y);
                    let _e3324 = unpack2x16float(_e3307.z);
                    let _e3326 = unpack2x16float(_e3307.w);
                    let _e3328 = unpack2x16float(_e3311.x);
                    let _e3330 = unpack2x16float(_e3311.y);
                    let _e3332 = unpack2x16float(_e3311.z);
                    let _e3334 = unpack2x16float(_e3311.w);
                    let _e3336 = unpack2x16float(_e3315.x);
                    let _e3338 = unpack2x16float(_e3315.y);
                    let _e3340 = unpack2x16float(_e3315.z);
                    let _e3342 = unpack2x16float(_e3315.w);
                    let _e3344 = unpack2x16float(_e3318.x);
                    let _e3400 = ((((((((((vec3<f32>(_e3320.x, _e3320.y, _e3322.x) * 0.282095f) + (vec3<f32>(_e3322.y, _e3324.x, _e3324.y) * _e2398)) + (vec3<f32>(_e3326.x, _e3326.y, _e3328.x) * _e2399)) + (vec3<f32>(_e3328.y, _e3330.x, _e3330.y) * _e2400)) + (vec3<f32>(_e3332.x, _e3332.y, _e3334.x) * _e2402)) + (vec3<f32>(_e3334.y, _e3336.x, _e3336.y) * _e2404)) + (vec3<f32>(_e3338.x, _e3338.y, _e3340.x) * _e2408)) + (vec3<f32>(_e3340.y, _e3342.x, _e3342.y) * _e2409)) + (vec3<f32>(_e3344.x, _e3344.y, unpack2x16float(_e3318.y).x) * _e2413)) * _e3304);
                    let _e3407 = min((_e2395 + vec3<i32>(1i, 1i, 1i)), _e2414);
                    let _e3416 = (_e2365 + ((_e3407.x + (_e2391.x * (_e3407.y + (_e2391.y * _e3407.z)))) * 4i));
                    let _e3423 = ((((((vec3<f32>(_e3407) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2354) * _e2328) * 2f) - _e2328) - _e2327);
                    let _e3429 = (dot((_e3423 * inverseSqrt(max(dot(_e3423, _e3423), 0.0000000001f))), _e2369) + 1f);
                    let _e3435 = (_e3416 + 3i);
                    let _e3439 = global_6.member[_e3435][1u];
                    let _e3444 = (((_e2868 * _e2397.z) * ((0.25f * (_e3429 * _e3429)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3439).y > 0.5f)));
                    let _e3447 = global_6.member[_e3416];
                    let _e3451 = global_6.member[(_e3416 + 1i)];
                    let _e3455 = global_6.member[(_e3416 + 2i)];
                    let _e3458 = global_6.member[_e3435];
                    let _e3460 = unpack2x16float(_e3447.x);
                    let _e3462 = unpack2x16float(_e3447.y);
                    let _e3464 = unpack2x16float(_e3447.z);
                    let _e3466 = unpack2x16float(_e3447.w);
                    let _e3468 = unpack2x16float(_e3451.x);
                    let _e3470 = unpack2x16float(_e3451.y);
                    let _e3472 = unpack2x16float(_e3451.z);
                    let _e3474 = unpack2x16float(_e3451.w);
                    let _e3476 = unpack2x16float(_e3455.x);
                    let _e3478 = unpack2x16float(_e3455.y);
                    let _e3480 = unpack2x16float(_e3455.z);
                    let _e3482 = unpack2x16float(_e3455.w);
                    let _e3484 = unpack2x16float(_e3458.x);
                    let _e3540 = ((((((((((vec3<f32>(_e3460.x, _e3460.y, _e3462.x) * 0.282095f) + (vec3<f32>(_e3462.y, _e3464.x, _e3464.y) * _e2398)) + (vec3<f32>(_e3466.x, _e3466.y, _e3468.x) * _e2399)) + (vec3<f32>(_e3468.y, _e3470.x, _e3470.y) * _e2400)) + (vec3<f32>(_e3472.x, _e3472.y, _e3474.x) * _e2402)) + (vec3<f32>(_e3474.y, _e3476.x, _e3476.y) * _e2404)) + (vec3<f32>(_e3478.x, _e3478.y, _e3480.x) * _e2408)) + (vec3<f32>(_e3480.y, _e3482.x, _e3482.y) * _e2409)) + (vec3<f32>(_e3484.x, _e3484.y, unpack2x16float(_e3458.y).x) * _e2413)) * _e3444);
                    let _e3545 = (((((((vec4<f32>(_e2555.x, _e2555.y, _e2555.z, _e2459) + vec4<f32>(_e2696.x, _e2696.y, _e2696.z, _e2600)) + vec4<f32>(_e2838.x, _e2838.y, _e2838.z, _e2742)) + vec4<f32>(_e2979.x, _e2979.y, _e2979.z, _e2883)) + vec4<f32>(_e3120.x, _e3120.y, _e3120.z, _e3024)) + vec4<f32>(_e3260.x, _e3260.y, _e3260.z, _e3164)) + vec4<f32>(_e3400.x, _e3400.y, _e3400.z, _e3304)) + vec4<f32>(_e3540.x, _e3540.y, _e3540.z, _e3444));
                    phi_28917_ = _e2290;
                    if (_e3545.w > 0.00001f) {
                        phi_28917_ = mix(_e2290, ((max(_e3545.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3545.w)) * _e2359.z), vec3(_e2347));
                    }
                    let _e3557 = phi_28917_;
                    phi_28916_ = _e3557;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3559 = phi_28916_;
                    phi_28163_ = _e3559;
                    phi_28162_ = (_e2292 + 1i);
                }
            }
            let _e3562 = local_55;
            phi_28312_ = (_e2279 + ((_e2090 * (_e3562 - _e2273)) * _e2184));
            let _e9715 = local_113;
            phi_28282_ = _e9715;
        }
        let _e3568 = phi_28312_;
        let _e3570 = phi_28282_;
        switch bitcast<i32>(0u) {
            default: {
                let _e3574 = global.member_35[0u];
                if (_e3574 < 0.5f) {
                    phi_28260_ = 1f;
                    phi_28241_ = vec3<f32>(0f, 0f, 0f);
                    phi_28232_ = 1f;
                    phi_28209_ = false;
                    break;
                }
                let _e3576 = i32(_e3574);
                let _e3579 = global.member_35[1u];
                let _e3580 = i32(_e3579);
                let _e3581 = (_e3576 * _e3580);
                let _e3584 = global.member_35[3u];
                let _e3587 = global_3;
                let _e3593 = global.member_35[2u];
                let _e3597 = f32((1i << bitcast<u32>(i32(_e3593))));
                let _e3599 = (vec2<f32>(vec2<i32>(_e3587.xy)) / vec2(_e3597));
                let _e3601 = vec2<i32>(floor(_e3599));
                let _e3603 = (_e3599 - vec2<f32>(_e3601));
                let _e3604 = length(_e1304);
                let _e3607 = fwidth(_e3604);
                phi_28175_ = 0f;
                phi_28172_ = vec3<f32>(0f, 0f, 0f);
                phi_28169_ = 0f;
                phi_28168_ = 0f;
                phi_28167_ = 0i;
                loop {
                    let _e3612 = phi_28175_;
                    let _e3614 = phi_28172_;
                    let _e3616 = phi_28169_;
                    let _e3618 = phi_28168_;
                    let _e3620 = phi_28167_;
                    local_56 = _e3618;
                    local_57 = _e3618;
                    local_58 = _e3616;
                    local_59 = _e3618;
                    local_60 = _e3618;
                    local_61 = _e3618;
                    local_62 = _e3614;
                    local_63 = _e3612;
                    local_64 = _e3618;
                    if (_e3620 < 4i) {
                        let _e3625 = vec2<i32>((_e3620 & 1i), (_e3620 >> bitcast<u32>(1i)));
                        let _e3630 = min((_e3601 + _e3625), vec2<i32>((_e3576 - 1i), (_e3580 - 1i)));
                        let _e3634 = ((_e3630.y * _e3576) + _e3630.x);
                        let _e3637 = global_5.member[_e3634];
                        if (abs((bitcast<f32>((_e3637 & 4294967040u)) - _e3604)) > (((0.01f * _e3604) + 0.01f) + ((1.5f * _e3607) * _e3597))) {
                            phi_28944_ = _e3612;
                            phi_28941_ = _e3614;
                            phi_28932_ = _e3616;
                            phi_28927_ = _e3618;
                            continue;
                        }
                        let _e3645 = mix((vec2<f32>(1f, 1f) - _e3603), _e3603, vec2<f32>(_e3625));
                        let _e3649 = max((_e3645.x * _e3645.y), 0.01f);
                        phi_28946_ = _e3612;
                        phi_28943_ = _e3614;
                        if ((i32((_e3584 + 0.5f)) & 2i) != 0i) {
                            let _e3661 = global_5.member[((2i * _e3581) + _e3634)];
                            let _e3686 = global_5.member[((3i * _e3581) + _e3634)];
                            phi_28946_ = (_e3612 + (_e3649 * bitcast<f32>(_e3686)));
                            phi_28943_ = (_e3614 + ((vec3<f32>(f32((_e3661 & 511u)), f32(((_e3661 >> bitcast<u32>(9i)) & 511u)), f32(((_e3661 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3661 >> bitcast<u32>(27i))) - 24i)))) * _e3649));
                        }
                        let _e3691 = phi_28946_;
                        let _e3693 = phi_28943_;
                        phi_28944_ = _e3691;
                        phi_28941_ = _e3693;
                        phi_28932_ = (_e3616 + (_e3649 * f32((_e3637 & 255u))));
                        phi_28927_ = (_e3618 + _e3649);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3695 = phi_28944_;
                        let _e3697 = phi_28941_;
                        let _e3699 = phi_28932_;
                        let _e3701 = phi_28927_;
                        phi_28175_ = _e3695;
                        phi_28172_ = _e3697;
                        phi_28169_ = _e3699;
                        phi_28168_ = _e3701;
                        phi_28167_ = (_e3620 + 1i);
                    }
                }
                let _e3704 = local_56;
                if (_e3704 < 0.0001f) {
                    phi_28260_ = 1f;
                    phi_28241_ = vec3<f32>(0f, 0f, 0f);
                    phi_28232_ = 1f;
                    phi_28209_ = false;
                    break;
                }
                let _e3707 = local_57;
                let _e3710 = local_58;
                let _e3713 = local_59;
                let _e3715 = local_60;
                let _e3717 = local_61;
                let _e3720 = local_62;
                let _e3723 = local_63;
                let _e3725 = local_64;
                phi_28260_ = (_e3710 / (255f * _e3707));
                phi_28241_ = (_e3720 / vec3<f32>(_e3713, _e3715, _e3717));
                phi_28232_ = (_e3723 / _e3725);
                phi_28209_ = true;
                break;
            }
        }
        let _e3728 = phi_28260_;
        let _e3730 = phi_28241_;
        let _e3732 = phi_28232_;
        let _e3734 = phi_28209_;
        phi_28325_ = _e3568;
        if _e3734 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3738 = global.member_35[3u];
                    let _e3740 = i32((_e3738 + 0.5f));
                    if ((_e3740 & 1i) != 0i) {
                        phi_28292_ = max(vec3(_e3728), (((((((_e2090 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3728) + ((_e2090 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3728) + ((_e2090 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3728));
                    } else {
                        phi_28292_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e3757 = phi_28292_;
                    let _e3758 = (_e3570 * _e3757);
                    if ((_e3740 & 2i) == 0i) {
                        phi_28293_ = _e3758;
                        break;
                    }
                    let _e3765 = global.member_36[1u];
                    phi_28293_ = mix(_e3758, (_e3730 + (_e3758 * _e3732)), vec3(_e3765));
                    break;
                }
            }
            let _e3769 = phi_28293_;
            phi_28325_ = (_e3568 + ((_e2090 * (_e3769 - _e3570)) * _e2184));
        }
        let _e3775 = phi_28325_;
        let _e3778 = global.member_13[3u];
        phi_28324_ = _e3775;
        if (_e3778 > 0.5f) {
            let _e3781 = global.member_11;
            let _e3786 = global.member_11[3u];
            let _e3788 = global_3;
            let _e3789 = _e3788.xy;
            let _e3791 = global.member_12;
            let _e3796 = global.member_13;
            let _e3799 = clamp(floor((_e3789 * _e3791.xy)), vec2<f32>(0f, 0f), (_e3796.xy - vec2<f32>(1f, 1f)));
            let _e3804 = global.member_12[2u];
            let _e3808 = global.member_12[3u];
            let _e3813 = global.member_13[2u];
            let _e3818 = global.member_13[1u];
            let _e3824 = global.member_13[0u];
            let _e3828 = u32(((((clamp(floor(((log2(max((dot(_e3781.xyz, _e1303) + _e3786), 0.000001f)) * _e3804) + _e3808)), 0f, (_e3813 - 1f)) * _e3818) + _e3799.y) * _e3824) + _e3799.x));
            let _e3835 = global_23.member[(_e3828 >> bitcast<u32>(2i))][(_e3828 & 3u)];
            let _e3836 = (_e3835 & 65535u);
            phi_28326_ = _e3775;
            phi_28322_ = _e3836;
            loop {
                let _e3840 = phi_28326_;
                let _e3842 = phi_28322_;
                local_117 = _e3840;
                if (_e3842 < (_e3836 + (_e3835 >> bitcast<u32>(16i)))) {
                    let _e3845 = (_e3842 / 3u);
                    let _e3852 = global_24.member[(_e3845 >> bitcast<u32>(2i))][(_e3845 & 3u)];
                    let _e3858 = ((_e3852 >> bitcast<u32>(((_e3842 - (_e3845 * 3u)) * 10u))) & 1023u);
                    let _e3861 = global_19.member[_e3858];
                    let _e3863 = (_e3861.xyz - _e1303);
                    let _e3864 = dot(_e3863, _e3863);
                    let _e3866 = (_e3864 * _e3861.w);
                    let _e3869 = clamp((1f - (_e3866 * _e3866)), 0f, 1f);
                    let _e3872 = (_e3863 * inverseSqrt(max(_e3864, 0.00000001f)));
                    let _e3875 = global_21.member[_e3858];
                    let _e3878 = global_22.member[_e3858];
                    let _e3886 = clamp(((dot(-(_e3872), _e3878.xyz) * _e3875.w) + _e3878.w), 0f, 1f);
                    let _e3893 = (_e3875.xyz * ((((_e3869 * _e3869) * _e3886) * _e3886) / max(_e3864, 0.0001f)));
                    phi_28797_ = _e3893;
                    if _e1313 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3897 = global.member_21[2u];
                                let _e3898 = u32(_e3897);
                                if (_e3858 < _e3898) {
                                    let _e3902 = global.member_26[_e3858];
                                    let _e3905 = global.member_15[_e3858];
                                    let _e3914 = (_e3902.z * max((_e3905 * vec4<f32>(_e1303.x, _e1303.y, _e1303.z, 1f)).w, 0f));
                                    let _e3917 = global.member_25[0u];
                                    let _e3923 = global.member_25[1u];
                                    let _e3926 = ((_e1303 + (_e1310 * (_e3914 * _e3917))) + (_e3872 * (_e3914 * _e3923)));
                                    let _e3931 = (_e3905 * vec4<f32>(_e3926.x, _e3926.y, _e3926.z, 1f));
                                    if (_e3931.w <= 0f) {
                                        phi_28734_ = 1f;
                                        break;
                                    }
                                    let _e3936 = (_e3931.xyz / vec3(_e3931.w));
                                    let _e3938 = (_e3936.x < 0f);
                                    phi_13171_ = _e3938;
                                    if !(_e3938) {
                                        phi_13171_ = (_e3936.x > 1f);
                                    }
                                    let _e3942 = phi_13171_;
                                    phi_13178_ = _e3942;
                                    if !(_e3942) {
                                        phi_13178_ = (_e3936.y < 0f);
                                    }
                                    let _e3947 = phi_13178_;
                                    phi_13185_ = _e3947;
                                    if !(_e3947) {
                                        phi_13185_ = (_e3936.y > 1f);
                                    }
                                    let _e3952 = phi_13185_;
                                    phi_13192_ = _e3952;
                                    if !(_e3952) {
                                        phi_13192_ = (_e3936.z > 1f);
                                    }
                                    let _e3957 = phi_13192_;
                                    if _e3957 {
                                        phi_28734_ = 1f;
                                        break;
                                    }
                                    let _e3960 = _e3902.xy;
                                    let _e3962 = global.member_23;
                                    let _e3963 = _e3962.zw;
                                    let _e3966 = global.member_25[3u];
                                    let _e3968 = (_e3960 + (_e3936.xy * _e3963));
                                    let _e3970 = global.member_22;
                                    let _e3971 = _e3970.xy;
                                    let _e3972 = (_e3971 * 0.5f);
                                    let _e3973 = (_e3960 + _e3972);
                                    let _e3975 = ((_e3960 + _e3963) - _e3972);
                                    let _e3980 = vec4<f32>(_e3973.x, _e3973.y, _e3975.x, _e3975.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3984 = global.member_25[2u];
                                            let _e3985 = i32(_e3984);
                                            if (_e3985 > 0i) {
                                                let _e3990 = global.member_10[3u];
                                                let _e3998 = (fract((52.982918f * fract(dot((_e3789 + vec2((5.588238f * _e3990))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_28733_ = vec2<f32>(cos(_e3998), sin(_e3998));
                                                phi_28731_ = 0f;
                                                phi_28730_ = 0f;
                                                phi_28729_ = 0i;
                                                loop {
                                                    let _e4005 = phi_28733_;
                                                    let _e4007 = phi_28731_;
                                                    let _e4009 = phi_28730_;
                                                    let _e4011 = phi_28729_;
                                                    local_65 = _e4009;
                                                    local_66 = _e4007;
                                                    if (_e4011 < _e3985) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4015 = ((f32(_e4011) + 0.5f) * (1f / f32(_e3985)));
                                                        let _e4019 = (1f - (0.5f * _e4015));
                                                        let _e4024 = clamp((_e3968 + ((_e4005 * sqrt(_e4015)) * (_e3971 * _e3966))), _e3980.xy, _e3980.zw);
                                                        let _e4029 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4024.x, _e4024.y, _e3936.z).xy, _e3936.z);
                                                        phi_28733_ = vec2<f32>(((_e4005.x * -0.7373688f) - (_e4005.y * 0.6754903f)), ((_e4005.x * 0.6754903f) + (_e4005.y * -0.7373688f)));
                                                        phi_28731_ = (_e4007 + _e4019);
                                                        phi_28730_ = (_e4009 + (_e4019 * _e4029));
                                                        phi_28729_ = (_e4011 + 1i);
                                                    }
                                                }
                                                let _e4044 = local_65;
                                                let _e4046 = local_66;
                                                phi_28732_ = (_e4044 / _e4046);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4051 = global.member_22[2u];
                                                    let _e4052 = i32(_e4051);
                                                    if (_e4052 <= 0i) {
                                                        let _e4056 = clamp(_e3968, _e3980.xy, _e3980.zw);
                                                        let _e4061 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4056.x, _e4056.y, _e3936.z).xy, _e3936.z);
                                                        phi_28728_ = _e4061;
                                                        break;
                                                    }
                                                    let _e4063 = ((_e3968 / _e3971) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4064 = floor(_e4063);
                                                    let _e4065 = (_e4063 - _e4064);
                                                    let _e4067 = (_e4052 == 1i);
                                                    if _e4067 {
                                                        let _e4068 = (_e4065 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4068);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4068);
                                                        let _e4074 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4065) / _e4074) - vec2<f32>(1f, 1f));
                                                        let _e4078 = local_16[1i];
                                                        local_17[1i] = ((_e4065 / _e4078) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4082 = (_e4065 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4082);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4082);
                                                        let _e4090 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4065 * 2f)) / _e4090) - vec2<f32>(2f, 2f));
                                                        let _e4095 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4065) / _e4095);
                                                        let _e4098 = local_16[2i];
                                                        local_17[2i] = ((_e4065 / _e4098) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4103 = select(3i, 2i, _e4067);
                                                    phi_28721_ = 0f;
                                                    phi_28718_ = 0i;
                                                    loop {
                                                        let _e4105 = phi_28721_;
                                                        let _e4107 = phi_28718_;
                                                        local_67 = _e4105;
                                                        if (_e4107 < _e4103) {
                                                            phi_28727_ = _e4105;
                                                            phi_28724_ = 0i;
                                                            loop {
                                                                let _e4110 = phi_28727_;
                                                                let _e4112 = phi_28724_;
                                                                local_115 = _e4110;
                                                                if (_e4112 < _e4103) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4116 = local_17[_e4112][0u];
                                                                    let _e4119 = local_17[_e4107][1u];
                                                                    let _e4125 = clamp((_e3971 * ((_e4064 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4116, _e4119))), _e3980.xy, _e3980.zw);
                                                                    let _e4128 = local_16[_e4112][0u];
                                                                    let _e4131 = local_16[_e4107][1u];
                                                                    let _e4137 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4125.x, _e4125.y, _e3936.z).xy, _e3936.z);
                                                                    phi_28727_ = (_e4110 + ((_e4128 * _e4131) * _e4137));
                                                                    phi_28724_ = (_e4112 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9759 = local_115;
                                                            phi_28721_ = _e9759;
                                                            phi_28718_ = (_e4107 + 1i);
                                                        }
                                                    }
                                                    let _e4143 = local_67;
                                                    phi_28728_ = (_e4143 * select(0.0069444445f, 0.0625f, _e4067));
                                                    break;
                                                }
                                            }
                                            let _e4146 = phi_28728_;
                                            phi_28732_ = _e4146;
                                            break;
                                        }
                                    }
                                    let _e4148 = phi_28732_;
                                    phi_28734_ = _e4148;
                                    break;
                                }
                                let _e4149 = (_e3858 - _e3898);
                                let _e4152 = global.member_21[3u];
                                if (_e4149 >= u32(_e4152)) {
                                    phi_28734_ = 1f;
                                    break;
                                }
                                let _e4157 = global.member_27[_e4149];
                                let _e4160 = global.member_28[_e4149];
                                let _e4162 = _e4157.xyz;
                                let _e4165 = (_e4157.w * length((_e1303 - _e4162)));
                                let _e4168 = global.member_25[0u];
                                let _e4174 = global.member_25[1u];
                                let _e4178 = (((_e1303 + (_e1310 * (_e4165 * _e4168))) + (_e3872 * (_e4165 * _e4174))) - _e4162);
                                let _e4179 = abs(_e4178);
                                let _e4182 = (_e4179.x >= _e4179.y);
                                phi_13264_ = _e4182;
                                if _e4182 {
                                    phi_13264_ = (_e4179.x >= _e4179.z);
                                }
                                let _e4186 = phi_13264_;
                                if _e4186 {
                                    phi_28700_ = select(1i, 0i, (_e4178.x > 0f));
                                    phi_28698_ = _e4179.x;
                                } else {
                                    let _e4191 = (_e4179.y >= _e4179.z);
                                    if _e4191 {
                                        phi_28701_ = select(3i, 2i, (_e4178.y > 0f));
                                    } else {
                                        phi_28701_ = select(5i, 4i, (_e4178.z > 0f));
                                    }
                                    let _e4199 = phi_28701_;
                                    phi_28700_ = _e4199;
                                    phi_28698_ = select(_e4179.z, _e4179.y, _e4191);
                                }
                                let _e4202 = phi_28700_;
                                let _e4204 = phi_28698_;
                                if (_e4204 <= 0f) {
                                    phi_28734_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4207 = local_18[_e4202];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4210 = local_19[_e4202];
                                let _e4215 = global.member_24[2u];
                                let _e4218 = (vec2<f32>(dot(_e4178, _e4207), dot(_e4178, _e4210)) / vec2((_e4204 * _e4215)));
                                let _e4222 = (_e4160.z + (_e4160.w / _e4204));
                                if (_e4222 > 1f) {
                                    phi_28734_ = 1f;
                                    break;
                                }
                                let _e4237 = global.member_24;
                                let _e4238 = _e4237.xy;
                                let _e4240 = (_e4160.xy + (vec2<f32>(f32((_e4202 - (i32(floor((f32(_e4202) / f32(3i)))) * 3i))), f32((_e4202 / 3i))) * _e4238));
                                let _e4250 = global.member_25[3u];
                                let _e4252 = (_e4240 + (vec2<f32>((0.5f + (0.5f * _e4218.x)), (0.5f - (0.5f * _e4218.y))) * _e4238));
                                let _e4254 = global.member_22;
                                let _e4255 = _e4254.xy;
                                let _e4256 = (_e4255 * 0.5f);
                                let _e4257 = (_e4240 + _e4256);
                                let _e4259 = ((_e4240 + _e4238) - _e4256);
                                let _e4264 = vec4<f32>(_e4257.x, _e4257.y, _e4259.x, _e4259.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4268 = global.member_25[2u];
                                        let _e4269 = i32(_e4268);
                                        if (_e4269 > 0i) {
                                            let _e4274 = global.member_10[3u];
                                            let _e4282 = (fract((52.982918f * fract(dot((_e3789 + vec2((5.588238f * _e4274))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28717_ = vec2<f32>(cos(_e4282), sin(_e4282));
                                            phi_28715_ = 0f;
                                            phi_28714_ = 0f;
                                            phi_28713_ = 0i;
                                            loop {
                                                let _e4289 = phi_28717_;
                                                let _e4291 = phi_28715_;
                                                let _e4293 = phi_28714_;
                                                let _e4295 = phi_28713_;
                                                local_68 = _e4293;
                                                local_69 = _e4291;
                                                if (_e4295 < _e4269) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4299 = ((f32(_e4295) + 0.5f) * (1f / f32(_e4269)));
                                                    let _e4303 = (1f - (0.5f * _e4299));
                                                    let _e4308 = clamp((_e4252 + ((_e4289 * sqrt(_e4299)) * (_e4255 * _e4250))), _e4264.xy, _e4264.zw);
                                                    let _e4313 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4308.x, _e4308.y, _e4222).xy, _e4222);
                                                    phi_28717_ = vec2<f32>(((_e4289.x * -0.7373688f) - (_e4289.y * 0.6754903f)), ((_e4289.x * 0.6754903f) + (_e4289.y * -0.7373688f)));
                                                    phi_28715_ = (_e4291 + _e4303);
                                                    phi_28714_ = (_e4293 + (_e4303 * _e4313));
                                                    phi_28713_ = (_e4295 + 1i);
                                                }
                                            }
                                            let _e4328 = local_68;
                                            let _e4330 = local_69;
                                            phi_28716_ = (_e4328 / _e4330);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4335 = global.member_22[2u];
                                                let _e4336 = i32(_e4335);
                                                if (_e4336 <= 0i) {
                                                    let _e4340 = clamp(_e4252, _e4264.xy, _e4264.zw);
                                                    let _e4345 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4340.x, _e4340.y, _e4222).xy, _e4222);
                                                    phi_28712_ = _e4345;
                                                    break;
                                                }
                                                let _e4347 = ((_e4252 / _e4255) + vec2<f32>(0.5f, 0.5f));
                                                let _e4348 = floor(_e4347);
                                                let _e4349 = (_e4347 - _e4348);
                                                let _e4351 = (_e4336 == 1i);
                                                if _e4351 {
                                                    let _e4352 = (_e4349 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4352);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4352);
                                                    let _e4358 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4349) / _e4358) - vec2<f32>(1f, 1f));
                                                    let _e4362 = local_14[1i];
                                                    local_15[1i] = ((_e4349 / _e4362) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4366 = (_e4349 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4366);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4366);
                                                    let _e4374 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4349 * 2f)) / _e4374) - vec2<f32>(2f, 2f));
                                                    let _e4379 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4349) / _e4379);
                                                    let _e4382 = local_14[2i];
                                                    local_15[2i] = ((_e4349 / _e4382) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4387 = select(3i, 2i, _e4351);
                                                phi_28705_ = 0f;
                                                phi_28702_ = 0i;
                                                loop {
                                                    let _e4389 = phi_28705_;
                                                    let _e4391 = phi_28702_;
                                                    local_70 = _e4389;
                                                    if (_e4391 < _e4387) {
                                                        phi_28711_ = _e4389;
                                                        phi_28708_ = 0i;
                                                        loop {
                                                            let _e4394 = phi_28711_;
                                                            let _e4396 = phi_28708_;
                                                            local_116 = _e4394;
                                                            if (_e4396 < _e4387) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4400 = local_15[_e4396][0u];
                                                                let _e4403 = local_15[_e4391][1u];
                                                                let _e4409 = clamp((_e4255 * ((_e4348 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4400, _e4403))), _e4264.xy, _e4264.zw);
                                                                let _e4412 = local_14[_e4396][0u];
                                                                let _e4415 = local_14[_e4391][1u];
                                                                let _e4421 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4409.x, _e4409.y, _e4222).xy, _e4222);
                                                                phi_28711_ = (_e4394 + ((_e4412 * _e4415) * _e4421));
                                                                phi_28708_ = (_e4396 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9778 = local_116;
                                                        phi_28705_ = _e9778;
                                                        phi_28702_ = (_e4391 + 1i);
                                                    }
                                                }
                                                let _e4427 = local_70;
                                                phi_28712_ = (_e4427 * select(0.0069444445f, 0.0625f, _e4351));
                                                break;
                                            }
                                        }
                                        let _e4430 = phi_28712_;
                                        phi_28716_ = _e4430;
                                        break;
                                    }
                                }
                                let _e4432 = phi_28716_;
                                phi_28734_ = _e4432;
                                break;
                            }
                        }
                        let _e4434 = phi_28734_;
                        phi_28797_ = (_e3893 * _e4434);
                    }
                    let _e4437 = phi_28797_;
                    let _e4438 = dot(_e1295, _e3872);
                    local_114 = (_e3840 + (((_e2090 * max(_e4438, 0f)) * _e4437) + (_e4437 * ((pow(max(dot(_e1295, normalize((_e3872 + _e1305))), 0f), _e2193) * _e2197) * step(0f, _e4438)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9745 = local_114;
                    phi_28326_ = _e9745;
                    phi_28322_ = (_e3842 + bitcast<u32>(1i));
                }
            }
            let _e9789 = local_117;
            phi_28324_ = _e9789;
        }
        let _e4456 = phi_28324_;
        phi_28323_ = _e4456;
    } else {
        if _e327 {
            phi_27014_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e477.x > 0f) {
                let _e4461 = textureSampleGrad(global_31, global_8, _e475, _e473.xy, _e473.zw);
                phi_27014_ = (_e4461 * _e477.x);
            }
            let _e4464 = phi_27014_;
            phi_27028_ = _e4464;
            if (_e477.y > 0f) {
                let _e4469 = textureSampleGrad(global_31, global_8, _e471, _e469.xy, _e469.zw);
                phi_27028_ = (_e4464 + (_e4469 * _e477.y));
            }
            let _e4473 = phi_27028_;
            phi_27029_ = _e4473;
            if (_e477.z > 0f) {
                let _e4478 = textureSampleGrad(global_31, global_8, _e467, _e465.xy, _e465.zw);
                phi_27029_ = (_e4473 + (_e4478 * _e477.z));
            }
            let _e4482 = phi_27029_;
            phi_27030_ = _e4482;
        } else {
            let _e4483 = textureSample(global_31, global_8, _e323);
            phi_27030_ = _e4483;
        }
        let _e4485 = phi_27030_;
        let _e4488 = global_11.member_4[0u];
        let _e4491 = clamp((_e4488 * _e4485.z), 0f, 1f);
        let _e4494 = global_11.member_4[1u];
        let _e4497 = clamp((_e4494 * _e4485.y), 0.045f, 1f);
        phi_27197_ = _e4491;
        phi_27179_ = _e4497;
        if (_e921 > 0f) {
            phi_27197_ = mix(_e4491, _e919.y, _e921);
            phi_27179_ = mix(_e4497, max(_e919.x, 0.045f), _e921);
        }
        let _e4505 = phi_27197_;
        let _e4507 = phi_27179_;
        let _e4508 = (_e4507 * _e4507);
        let _e4510 = (_e2090 * (1f - _e4505));
        let _e4512 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2090, vec3(_e4505));
        let _e4513 = (_e1286 > 0f);
        phi_27224_ = _e1295;
        if _e4513 {
            let _e4514 = dpdx(_e1303);
            let _e4515 = dpdy(_e1303);
            let _e4516 = cross(_e4514, _e4515);
            phi_27225_ = _e1295;
            if (dot(_e4516, _e4516) > 0.00000000000000000001f) {
                phi_27225_ = normalize(((normalize(_e4516) * select(1f, -1f, (dot(_e4516, _e1305) < 0f))) + (_e1295 - _e925)));
            }
            let _e4528 = phi_27225_;
            phi_27224_ = _e4528;
        }
        let _e4530 = phi_27224_;
        let _e4532 = max(dot(_e4530, _e1305), 0.0001f);
        let _e4535 = dot(_e4530, _e1299);
        let _e4536 = clamp(_e4535, 0f, 1f);
        let _e4538 = clamp(dot(_e4530, _e1307), 0f, 1f);
        let _e4540 = clamp(dot(_e1305, _e1307), 0f, 1f);
        phi_27229_ = _e4532;
        phi_27228_ = _e4540;
        if _e4513 {
            phi_27229_ = max(_e4532, 0.5f);
            phi_27228_ = max(_e4540, 0.5f);
        }
        let _e4544 = phi_27229_;
        let _e4546 = phi_27228_;
        let _e4549 = (vec3<f32>(1f, 1f, 1f) - _e4512);
        let _e4551 = (_e4512 + (_e4549 * pow((1f - _e4546), 5f)));
        let _e4552 = (_e4508 * _e4508);
        let _e4554 = (_e4552 - 1f);
        let _e4556 = (((_e4538 * _e4538) * _e4554) + 1f);
        let _e4561 = (1f - _e4552);
        let _e4564 = sqrt((((_e4544 * _e4544) * _e4561) + _e4552));
        let _e4583 = ((((((vec3<f32>(1f, 1f, 1f) - _e4551) * _e4510) * clamp(dot(_e1295, _e1299), 0f, 1f)) + (((_e4551 * ((_e4552 / ((3.1415927f * _e4556) * _e4556)) * (0.5f / max(((_e4536 * _e4564) + (_e4544 * sqrt((((_e4536 * _e4536) * _e4561) + _e4552)))), 0.00001f)))) * 3.1415927f) * _e4536)) * _e2097) * _e2088);
        phi_27357_ = _e4583;
        if _e4513 {
            phi_27357_ = (_e4583 + (((((_e4510 * _e2097) * _e2088) * _e1286) * clamp(-(_e4535), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1305), _e1299), 0f, 1f), 3f)))));
        }
        let _e4599 = phi_27357_;
        let _e4602 = global.member_29[0u];
        let _e4603 = (_e4602 > 0.5f);
        if _e4603 {
            let _e4608 = textureSample(global_9, global_10, (((vec2<f32>(_e4544, _e4507) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4611 = global.member_29;
            let _e4618 = ((_e4611.z * _e1295.x) - (_e4611.w * _e1295.z));
            let _e4622 = ((_e4611.w * _e1295.x) + (_e4611.z * _e1295.z));
            let _e4626 = (1.092548f * _e4618);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1295.y), (0.488603f * _e4622), (0.488603f * _e4618), (_e4626 * _e1295.y), ((1.092548f * _e1295.y) * _e4622), (0.315392f * (((3f * _e4622) * _e4622) - 1f)), (_e4626 * _e4622), (0.546274f * ((_e4618 * _e4618) - (_e1295.y * _e1295.y))));
            phi_27261_ = vec3<f32>(0f, 0f, 0f);
            phi_27260_ = 0i;
            loop {
                let _e4641 = phi_27261_;
                let _e4643 = phi_27260_;
                local_71 = _e4641;
                if (_e4643 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4647 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e4643, 0i)), 0i);
                    let _e4650 = local_13[_e4643];
                    phi_27261_ = (_e4641 + (_e4647.xyz * _e4650));
                    phi_27260_ = (_e4643 + 1i);
                }
            }
            let _e4655 = local_71;
            let _e4659 = global.member_29[1u];
            let _e4662 = reflect(-(_e1305), _e4530);
            let _e4679 = vec2<f32>(((atan2(((_e4611.z * _e4662.x) - (_e4611.w * _e4662.z)), -(((_e4611.w * _e4662.x) + (_e4611.z * _e4662.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4662.y, -1f, 1f)) * 0.31830987f));
            let _e4680 = (_e4507 * 5f);
            let _e4682 = min(i32(_e4680), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4684 = local_11[_e4682];
            let _e4688 = ((_e4679 * vec2<f32>(_e4684.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4689 = floor(_e4688);
            let _e4690 = (_e4688 - _e4689);
            let _e4692 = i32(_e4689.x);
            let _e4694 = i32(_e4689.y);
            phi_27264_ = _e4692;
            if (_e4692 < 0i) {
                phi_27264_ = (_e4692 + _e4684.z);
            }
            let _e4699 = phi_27264_;
            phi_27265_ = _e4699;
            if (_e4699 >= _e4684.z) {
                phi_27265_ = (_e4699 - _e4684.z);
            }
            let _e4704 = phi_27265_;
            let _e4705 = (_e4704 + 1i);
            let _e4707 = select(_e4705, 0i, (_e4705 == _e4684.z));
            let _e4711 = min((_e4694 + 1i), (_e4684.w - 1i));
            let _e4712 = max(_e4694, 0i);
            let _e4713 = _e4684.xy;
            let _e4716 = textureLoad(global_7, (_e4713 + vec2<i32>(_e4704, _e4712)), 0i);
            let _e4720 = textureLoad(global_7, (_e4713 + vec2<i32>(_e4707, _e4712)), 0i);
            let _e4724 = textureLoad(global_7, (_e4713 + vec2<i32>(_e4704, _e4711)), 0i);
            let _e4728 = textureLoad(global_7, (_e4713 + vec2<i32>(_e4707, _e4711)), 0i);
            let _e4731 = vec3(_e4690.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4739 = local_12[(_e4682 + 1i)];
            let _e4743 = ((_e4679 * vec2<f32>(_e4739.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4744 = floor(_e4743);
            let _e4745 = (_e4743 - _e4744);
            let _e4747 = i32(_e4744.x);
            let _e4749 = i32(_e4744.y);
            phi_27271_ = _e4747;
            if (_e4747 < 0i) {
                phi_27271_ = (_e4747 + _e4739.z);
            }
            let _e4754 = phi_27271_;
            phi_27272_ = _e4754;
            if (_e4754 >= _e4739.z) {
                phi_27272_ = (_e4754 - _e4739.z);
            }
            let _e4759 = phi_27272_;
            let _e4760 = (_e4759 + 1i);
            let _e4762 = select(_e4760, 0i, (_e4760 == _e4739.z));
            let _e4766 = min((_e4749 + 1i), (_e4739.w - 1i));
            let _e4767 = max(_e4749, 0i);
            let _e4768 = _e4739.xy;
            let _e4771 = textureLoad(global_7, (_e4768 + vec2<i32>(_e4759, _e4767)), 0i);
            let _e4775 = textureLoad(global_7, (_e4768 + vec2<i32>(_e4762, _e4767)), 0i);
            let _e4779 = textureLoad(global_7, (_e4768 + vec2<i32>(_e4759, _e4766)), 0i);
            let _e4783 = textureLoad(global_7, (_e4768 + vec2<i32>(_e4762, _e4766)), 0i);
            let _e4786 = vec3(_e4745.x);
            phi_27315_ = (max(_e4655, vec3<f32>(0f, 0f, 0f)) * _e4659);
            phi_27303_ = _e4608.xy;
            phi_27279_ = (mix(mix(mix(_e4716.xyz, _e4720.xyz, _e4731), mix(_e4724.xyz, _e4728.xyz, _e4731), vec3(_e4690.y)), mix(mix(_e4771.xyz, _e4775.xyz, _e4786), mix(_e4779.xyz, _e4783.xyz, _e4786), vec3(_e4745.y)), vec3((_e4680 - f32(_e4682)))) * _e4659);
        } else {
            let _e4798 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4507) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4811 = global.member_9;
            let _e4812 = _e4811.xyz;
            let _e4814 = global.member_8;
            let _e4815 = _e4814.xyz;
            let _e4823 = global.member_8[3u];
            let _e4824 = (mix(_e4812, _e4815, vec3(((_e1295.y * 0.5f) + 0.5f))) * _e4823);
            phi_27315_ = _e4824;
            phi_27303_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4798.x * _e4798.x), exp2((-9.28f * _e4544))) * _e4798.x) + _e4798.y)) + _e4798.zw);
            phi_27279_ = mix((mix(_e4812, _e4815, vec3(((reflect(-(_e1305), _e4530).y * 0.5f) + 0.5f))) * _e4823), _e4824, vec3(_e4507));
        }
        let _e4836 = phi_27315_;
        let _e4838 = phi_27303_;
        let _e4840 = phi_27279_;
        phi_5929_ = _e2098;
        if _e2098 {
            let _e4843 = global.member_33[2u];
            phi_5929_ = (_e4843 > 0.5f);
        }
        let _e4846 = phi_5929_;
        phi_27324_ = _e4840;
        if _e4846 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4849 = global.member_31;
                    let _e4850 = _e4849.xyz;
                    let _e4853 = global.member_33[0u];
                    let _e4858 = global.member_31[3u];
                    let _e4867 = global.member_32[1u];
                    let _e4873 = global.member_32[0u];
                    let _e4876 = (((_e4873 * (1f - smoothstep((_e4853 * 0.5f), _e4853, abs((dot(_e4850, _e1303) - _e4858))))) * smoothstep(0.5f, 0.9f, dot(_e1310, _e4850))) * (1f - smoothstep((_e4867 * 0.5f), _e4867, _e4507)));
                    if (_e4876 <= 0f) {
                        phi_27300_ = _e4840;
                        break;
                    }
                    let _e4883 = global.member_32[3u];
                    let _e4885 = (_e1303 + ((_e1295 - (_e4850 * dot(_e1295, _e4850))) * _e4883));
                    let _e4887 = global.member_30;
                    let _e4892 = (_e4887 * vec4<f32>(_e4885.x, _e4885.y, _e4885.z, 1f));
                    let _e4904 = global.member_32[2u];
                    phi_27299_ = 0f;
                    phi_27298_ = vec3<f32>(0f, 0f, 0f);
                    phi_27297_ = 0i;
                    loop {
                        let _e4907 = phi_27299_;
                        let _e4909 = phi_27298_;
                        let _e4911 = phi_27297_;
                        local_72 = _e4909;
                        local_73 = _e4907;
                        if (_e4911 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4913 = f32(_e4911);
                            let _e4918 = (_e4913 * 2.3999631f);
                            let _e4922 = global.member_33[1u];
                            let _e4927 = ((((vec2<f32>(_e4892.x, -(_e4892.y)) / vec2(_e4892.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4918) * _e4922), sin(_e4918)) * (sqrt(((_e4913 + 0.5f) * 0.083333336f)) * (_e4904 * _e4507))));
                            let _e4929 = min(_e4927, (vec2<f32>(1f, 1f) - _e4927));
                            let _e4933 = smoothstep(0f, 0.04f, min(_e4929.x, _e4929.y));
                            let _e4935 = textureSampleLevel(global_25, global_8, clamp(_e4927, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4936 = _e4935.xyz;
                            phi_27299_ = (_e4907 + (_e4935.w * _e4933));
                            phi_27298_ = (_e4909 + ((_e4936 / (vec3<f32>(1f, 1f, 1f) - min(_e4936, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4933));
                            phi_27297_ = (_e4911 + 1i);
                        }
                    }
                    let _e4947 = local_72;
                    let _e4950 = local_73;
                    phi_27300_ = mix(_e4840, ((_e4947 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4840 * (1f - (_e4950 * 0.083333336f)))), vec3(_e4876));
                    break;
                }
            }
            let _e4958 = phi_27300_;
            phi_27324_ = _e4958;
        }
        let _e4960 = phi_27324_;
        let _e4965 = ((_e4512 * _e4838.x) + vec3(_e4838.y));
        let _e4967 = ((vec3<f32>(1f, 1f, 1f) - _e4965) * _e4510);
        let _e4972 = (_e4599 + (((_e4967 * _e4836) + (_e4965 * _e4960)) * _e2184));
        let _e4975 = global.member_34[0u];
        let _e4978 = global.member_34[1u];
        phi_27907_ = _e4972;
        phi_27852_ = _e4960;
        phi_27799_ = _e4836;
        if ((_e4975 + _e4978) > 0.5f) {
            if (_e4978 > 0.5f) {
                phi_27364_ = _e4836;
                phi_27363_ = 0i;
                loop {
                    let _e4985 = phi_27364_;
                    let _e4987 = phi_27363_;
                    local_118 = _e4985;
                    if (_e4987 < i32(_e4978)) {
                        let _e4990 = (8i * (i32(_e4975) + _e4987));
                        let _e4994 = global_6.member[(_e4990 + 3i)];
                        let _e4995 = bitcast<vec4<f32>>(_e4994);
                        let _e4998 = global_6.member[_e4990];
                        let _e4999 = bitcast<vec4<f32>>(_e4998);
                        let _e5003 = global_6.member[(_e4990 + 1i)];
                        let _e5004 = bitcast<vec4<f32>>(_e5003);
                        let _e5008 = global_6.member[(_e4990 + 2i)];
                        let _e5009 = bitcast<vec4<f32>>(_e5008);
                        let _e5010 = _e4999.xyz;
                        let _e5014 = _e5004.xyz;
                        let _e5018 = _e5009.xyz;
                        let _e5022 = vec3<f32>((dot(_e5010, _e1303) + _e4999.w), (dot(_e5014, _e1303) + _e5004.w), (dot(_e5018, _e1303) + _e5009.w));
                        let _e5023 = _e4995.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5027 = (_e5023 - abs(_e5022));
                                let _e5032 = min(_e5027.x, min(_e5027.y, _e5027.z));
                                if (_e5032 <= 0f) {
                                    phi_28146_ = 0f;
                                    break;
                                }
                                if (_e4995.w <= 0f) {
                                    phi_28146_ = 1f;
                                    break;
                                }
                                let _e5036 = min((_e5032 / _e4995.w), 1f);
                                phi_28146_ = ((_e5036 * _e5036) * (3f - (2f * _e5036)));
                                break;
                            }
                        }
                        let _e5042 = phi_28146_;
                        if (_e5042 <= 0f) {
                            phi_28860_ = _e4985;
                            continue;
                        }
                        let _e5047 = global_6.member[(_e4990 + 4i)];
                        let _e5049 = bitcast<vec4<f32>>(_e5047).xyz;
                        let _e5053 = global_6.member[(_e4990 + 5i)];
                        let _e5054 = bitcast<vec4<f32>>(_e5053);
                        let _e5059 = global_6.member[(_e4990 + 6i)][0u];
                        let _e5060 = bitcast<i32>(_e5059);
                        let _e5061 = dot(_e5010, _e1295);
                        let _e5062 = dot(_e5014, _e1295);
                        let _e5063 = dot(_e5018, _e1295);
                        let _e5064 = vec3<f32>(_e5061, _e5062, _e5063);
                        let _e5070 = ((_e1303 + (_e1295 * _e5054.x)) + (_e1305 * _e5054.y));
                        let _e5085 = clamp(((((vec3<f32>((dot(_e5010, _e5070) + _e4999.w), (dot(_e5014, _e5070) + _e5004.w), (dot(_e5018, _e5070) + _e5009.w)) + _e5023) / max((_e5023 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5049) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5049 - vec3<f32>(1f, 1f, 1f)));
                        let _e5086 = vec3<i32>(_e5049);
                        let _e5090 = min(vec3<i32>(_e5085), max((_e5086 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5092 = (_e5085 - vec3<f32>(_e5090));
                        let _e5093 = (0.488603f * _e5062);
                        let _e5094 = (0.488603f * _e5063);
                        let _e5095 = (0.488603f * _e5061);
                        let _e5096 = (1.092548f * _e5061);
                        let _e5097 = (_e5096 * _e5062);
                        let _e5099 = ((1.092548f * _e5062) * _e5063);
                        let _e5103 = (0.315392f * (((3f * _e5063) * _e5063) - 1f));
                        let _e5104 = (_e5096 * _e5063);
                        let _e5108 = (0.546274f * ((_e5061 * _e5061) - (_e5062 * _e5062)));
                        let _e5109 = (_e5086 - vec3<i32>(1i, 1i, 1i));
                        let _e5110 = min(_e5090, _e5109);
                        let _e5121 = (_e5060 + ((_e5110.x + (_e5086.x * (_e5110.y + (_e5086.y * _e5110.z)))) * 4i));
                        let _e5122 = (vec3<f32>(1f, 1f, 1f) - _e5092);
                        let _e5129 = ((((((vec3<f32>(_e5110) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5049) * _e5023) * 2f) - _e5023) - _e5022);
                        let _e5135 = (dot((_e5129 * inverseSqrt(max(dot(_e5129, _e5129), 0.0000000001f))), _e5064) + 1f);
                        let _e5138 = (_e5122.x * _e5122.y);
                        let _e5145 = (_e5121 + 3i);
                        let _e5149 = global_6.member[_e5145][1u];
                        let _e5154 = (((_e5138 * _e5122.z) * ((0.25f * (_e5135 * _e5135)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5149).y > 0.5f)));
                        let _e5157 = global_6.member[_e5121];
                        let _e5161 = global_6.member[(_e5121 + 1i)];
                        let _e5165 = global_6.member[(_e5121 + 2i)];
                        let _e5168 = global_6.member[_e5145];
                        let _e5170 = unpack2x16float(_e5157.x);
                        let _e5172 = unpack2x16float(_e5157.y);
                        let _e5174 = unpack2x16float(_e5157.z);
                        let _e5176 = unpack2x16float(_e5157.w);
                        let _e5178 = unpack2x16float(_e5161.x);
                        let _e5180 = unpack2x16float(_e5161.y);
                        let _e5182 = unpack2x16float(_e5161.z);
                        let _e5184 = unpack2x16float(_e5161.w);
                        let _e5186 = unpack2x16float(_e5165.x);
                        let _e5188 = unpack2x16float(_e5165.y);
                        let _e5190 = unpack2x16float(_e5165.z);
                        let _e5192 = unpack2x16float(_e5165.w);
                        let _e5194 = unpack2x16float(_e5168.x);
                        let _e5250 = ((((((((((vec3<f32>(_e5170.x, _e5170.y, _e5172.x) * 0.282095f) + (vec3<f32>(_e5172.y, _e5174.x, _e5174.y) * _e5093)) + (vec3<f32>(_e5176.x, _e5176.y, _e5178.x) * _e5094)) + (vec3<f32>(_e5178.y, _e5180.x, _e5180.y) * _e5095)) + (vec3<f32>(_e5182.x, _e5182.y, _e5184.x) * _e5097)) + (vec3<f32>(_e5184.y, _e5186.x, _e5186.y) * _e5099)) + (vec3<f32>(_e5188.x, _e5188.y, _e5190.x) * _e5103)) + (vec3<f32>(_e5190.y, _e5192.x, _e5192.y) * _e5104)) + (vec3<f32>(_e5194.x, _e5194.y, unpack2x16float(_e5168.y).x) * _e5108)) * _e5154);
                        let _e5256 = min((_e5090 + vec3<i32>(1i, 0i, 0i)), _e5109);
                        let _e5265 = (_e5060 + ((_e5256.x + (_e5086.x * (_e5256.y + (_e5086.y * _e5256.z)))) * 4i));
                        let _e5272 = ((((((vec3<f32>(_e5256) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5049) * _e5023) * 2f) - _e5023) - _e5022);
                        let _e5278 = (dot((_e5272 * inverseSqrt(max(dot(_e5272, _e5272), 0.0000000001f))), _e5064) + 1f);
                        let _e5280 = (_e5092.x * _e5122.y);
                        let _e5286 = (_e5265 + 3i);
                        let _e5290 = global_6.member[_e5286][1u];
                        let _e5295 = (((_e5280 * _e5122.z) * ((0.25f * (_e5278 * _e5278)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5290).y > 0.5f)));
                        let _e5298 = global_6.member[_e5265];
                        let _e5302 = global_6.member[(_e5265 + 1i)];
                        let _e5306 = global_6.member[(_e5265 + 2i)];
                        let _e5309 = global_6.member[_e5286];
                        let _e5311 = unpack2x16float(_e5298.x);
                        let _e5313 = unpack2x16float(_e5298.y);
                        let _e5315 = unpack2x16float(_e5298.z);
                        let _e5317 = unpack2x16float(_e5298.w);
                        let _e5319 = unpack2x16float(_e5302.x);
                        let _e5321 = unpack2x16float(_e5302.y);
                        let _e5323 = unpack2x16float(_e5302.z);
                        let _e5325 = unpack2x16float(_e5302.w);
                        let _e5327 = unpack2x16float(_e5306.x);
                        let _e5329 = unpack2x16float(_e5306.y);
                        let _e5331 = unpack2x16float(_e5306.z);
                        let _e5333 = unpack2x16float(_e5306.w);
                        let _e5335 = unpack2x16float(_e5309.x);
                        let _e5391 = ((((((((((vec3<f32>(_e5311.x, _e5311.y, _e5313.x) * 0.282095f) + (vec3<f32>(_e5313.y, _e5315.x, _e5315.y) * _e5093)) + (vec3<f32>(_e5317.x, _e5317.y, _e5319.x) * _e5094)) + (vec3<f32>(_e5319.y, _e5321.x, _e5321.y) * _e5095)) + (vec3<f32>(_e5323.x, _e5323.y, _e5325.x) * _e5097)) + (vec3<f32>(_e5325.y, _e5327.x, _e5327.y) * _e5099)) + (vec3<f32>(_e5329.x, _e5329.y, _e5331.x) * _e5103)) + (vec3<f32>(_e5331.y, _e5333.x, _e5333.y) * _e5104)) + (vec3<f32>(_e5335.x, _e5335.y, unpack2x16float(_e5309.y).x) * _e5108)) * _e5295);
                        let _e5398 = min((_e5090 + vec3<i32>(0i, 1i, 0i)), _e5109);
                        let _e5407 = (_e5060 + ((_e5398.x + (_e5086.x * (_e5398.y + (_e5086.y * _e5398.z)))) * 4i));
                        let _e5414 = ((((((vec3<f32>(_e5398) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5049) * _e5023) * 2f) - _e5023) - _e5022);
                        let _e5420 = (dot((_e5414 * inverseSqrt(max(dot(_e5414, _e5414), 0.0000000001f))), _e5064) + 1f);
                        let _e5422 = (_e5122.x * _e5092.y);
                        let _e5428 = (_e5407 + 3i);
                        let _e5432 = global_6.member[_e5428][1u];
                        let _e5437 = (((_e5422 * _e5122.z) * ((0.25f * (_e5420 * _e5420)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5432).y > 0.5f)));
                        let _e5440 = global_6.member[_e5407];
                        let _e5444 = global_6.member[(_e5407 + 1i)];
                        let _e5448 = global_6.member[(_e5407 + 2i)];
                        let _e5451 = global_6.member[_e5428];
                        let _e5453 = unpack2x16float(_e5440.x);
                        let _e5455 = unpack2x16float(_e5440.y);
                        let _e5457 = unpack2x16float(_e5440.z);
                        let _e5459 = unpack2x16float(_e5440.w);
                        let _e5461 = unpack2x16float(_e5444.x);
                        let _e5463 = unpack2x16float(_e5444.y);
                        let _e5465 = unpack2x16float(_e5444.z);
                        let _e5467 = unpack2x16float(_e5444.w);
                        let _e5469 = unpack2x16float(_e5448.x);
                        let _e5471 = unpack2x16float(_e5448.y);
                        let _e5473 = unpack2x16float(_e5448.z);
                        let _e5475 = unpack2x16float(_e5448.w);
                        let _e5477 = unpack2x16float(_e5451.x);
                        let _e5533 = ((((((((((vec3<f32>(_e5453.x, _e5453.y, _e5455.x) * 0.282095f) + (vec3<f32>(_e5455.y, _e5457.x, _e5457.y) * _e5093)) + (vec3<f32>(_e5459.x, _e5459.y, _e5461.x) * _e5094)) + (vec3<f32>(_e5461.y, _e5463.x, _e5463.y) * _e5095)) + (vec3<f32>(_e5465.x, _e5465.y, _e5467.x) * _e5097)) + (vec3<f32>(_e5467.y, _e5469.x, _e5469.y) * _e5099)) + (vec3<f32>(_e5471.x, _e5471.y, _e5473.x) * _e5103)) + (vec3<f32>(_e5473.y, _e5475.x, _e5475.y) * _e5104)) + (vec3<f32>(_e5477.x, _e5477.y, unpack2x16float(_e5451.y).x) * _e5108)) * _e5437);
                        let _e5540 = min((_e5090 + vec3<i32>(1i, 1i, 0i)), _e5109);
                        let _e5549 = (_e5060 + ((_e5540.x + (_e5086.x * (_e5540.y + (_e5086.y * _e5540.z)))) * 4i));
                        let _e5556 = ((((((vec3<f32>(_e5540) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5049) * _e5023) * 2f) - _e5023) - _e5022);
                        let _e5562 = (dot((_e5556 * inverseSqrt(max(dot(_e5556, _e5556), 0.0000000001f))), _e5064) + 1f);
                        let _e5563 = (_e5092.x * _e5092.y);
                        let _e5569 = (_e5549 + 3i);
                        let _e5573 = global_6.member[_e5569][1u];
                        let _e5578 = (((_e5563 * _e5122.z) * ((0.25f * (_e5562 * _e5562)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5573).y > 0.5f)));
                        let _e5581 = global_6.member[_e5549];
                        let _e5585 = global_6.member[(_e5549 + 1i)];
                        let _e5589 = global_6.member[(_e5549 + 2i)];
                        let _e5592 = global_6.member[_e5569];
                        let _e5594 = unpack2x16float(_e5581.x);
                        let _e5596 = unpack2x16float(_e5581.y);
                        let _e5598 = unpack2x16float(_e5581.z);
                        let _e5600 = unpack2x16float(_e5581.w);
                        let _e5602 = unpack2x16float(_e5585.x);
                        let _e5604 = unpack2x16float(_e5585.y);
                        let _e5606 = unpack2x16float(_e5585.z);
                        let _e5608 = unpack2x16float(_e5585.w);
                        let _e5610 = unpack2x16float(_e5589.x);
                        let _e5612 = unpack2x16float(_e5589.y);
                        let _e5614 = unpack2x16float(_e5589.z);
                        let _e5616 = unpack2x16float(_e5589.w);
                        let _e5618 = unpack2x16float(_e5592.x);
                        let _e5674 = ((((((((((vec3<f32>(_e5594.x, _e5594.y, _e5596.x) * 0.282095f) + (vec3<f32>(_e5596.y, _e5598.x, _e5598.y) * _e5093)) + (vec3<f32>(_e5600.x, _e5600.y, _e5602.x) * _e5094)) + (vec3<f32>(_e5602.y, _e5604.x, _e5604.y) * _e5095)) + (vec3<f32>(_e5606.x, _e5606.y, _e5608.x) * _e5097)) + (vec3<f32>(_e5608.y, _e5610.x, _e5610.y) * _e5099)) + (vec3<f32>(_e5612.x, _e5612.y, _e5614.x) * _e5103)) + (vec3<f32>(_e5614.y, _e5616.x, _e5616.y) * _e5104)) + (vec3<f32>(_e5618.x, _e5618.y, unpack2x16float(_e5592.y).x) * _e5108)) * _e5578);
                        let _e5681 = min((_e5090 + vec3<i32>(0i, 0i, 1i)), _e5109);
                        let _e5690 = (_e5060 + ((_e5681.x + (_e5086.x * (_e5681.y + (_e5086.y * _e5681.z)))) * 4i));
                        let _e5697 = ((((((vec3<f32>(_e5681) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5049) * _e5023) * 2f) - _e5023) - _e5022);
                        let _e5703 = (dot((_e5697 * inverseSqrt(max(dot(_e5697, _e5697), 0.0000000001f))), _e5064) + 1f);
                        let _e5710 = (_e5690 + 3i);
                        let _e5714 = global_6.member[_e5710][1u];
                        let _e5719 = (((_e5138 * _e5092.z) * ((0.25f * (_e5703 * _e5703)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5714).y > 0.5f)));
                        let _e5722 = global_6.member[_e5690];
                        let _e5726 = global_6.member[(_e5690 + 1i)];
                        let _e5730 = global_6.member[(_e5690 + 2i)];
                        let _e5733 = global_6.member[_e5710];
                        let _e5735 = unpack2x16float(_e5722.x);
                        let _e5737 = unpack2x16float(_e5722.y);
                        let _e5739 = unpack2x16float(_e5722.z);
                        let _e5741 = unpack2x16float(_e5722.w);
                        let _e5743 = unpack2x16float(_e5726.x);
                        let _e5745 = unpack2x16float(_e5726.y);
                        let _e5747 = unpack2x16float(_e5726.z);
                        let _e5749 = unpack2x16float(_e5726.w);
                        let _e5751 = unpack2x16float(_e5730.x);
                        let _e5753 = unpack2x16float(_e5730.y);
                        let _e5755 = unpack2x16float(_e5730.z);
                        let _e5757 = unpack2x16float(_e5730.w);
                        let _e5759 = unpack2x16float(_e5733.x);
                        let _e5815 = ((((((((((vec3<f32>(_e5735.x, _e5735.y, _e5737.x) * 0.282095f) + (vec3<f32>(_e5737.y, _e5739.x, _e5739.y) * _e5093)) + (vec3<f32>(_e5741.x, _e5741.y, _e5743.x) * _e5094)) + (vec3<f32>(_e5743.y, _e5745.x, _e5745.y) * _e5095)) + (vec3<f32>(_e5747.x, _e5747.y, _e5749.x) * _e5097)) + (vec3<f32>(_e5749.y, _e5751.x, _e5751.y) * _e5099)) + (vec3<f32>(_e5753.x, _e5753.y, _e5755.x) * _e5103)) + (vec3<f32>(_e5755.y, _e5757.x, _e5757.y) * _e5104)) + (vec3<f32>(_e5759.x, _e5759.y, unpack2x16float(_e5733.y).x) * _e5108)) * _e5719);
                        let _e5822 = min((_e5090 + vec3<i32>(1i, 0i, 1i)), _e5109);
                        let _e5831 = (_e5060 + ((_e5822.x + (_e5086.x * (_e5822.y + (_e5086.y * _e5822.z)))) * 4i));
                        let _e5838 = ((((((vec3<f32>(_e5822) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5049) * _e5023) * 2f) - _e5023) - _e5022);
                        let _e5844 = (dot((_e5838 * inverseSqrt(max(dot(_e5838, _e5838), 0.0000000001f))), _e5064) + 1f);
                        let _e5850 = (_e5831 + 3i);
                        let _e5854 = global_6.member[_e5850][1u];
                        let _e5859 = (((_e5280 * _e5092.z) * ((0.25f * (_e5844 * _e5844)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5854).y > 0.5f)));
                        let _e5862 = global_6.member[_e5831];
                        let _e5866 = global_6.member[(_e5831 + 1i)];
                        let _e5870 = global_6.member[(_e5831 + 2i)];
                        let _e5873 = global_6.member[_e5850];
                        let _e5875 = unpack2x16float(_e5862.x);
                        let _e5877 = unpack2x16float(_e5862.y);
                        let _e5879 = unpack2x16float(_e5862.z);
                        let _e5881 = unpack2x16float(_e5862.w);
                        let _e5883 = unpack2x16float(_e5866.x);
                        let _e5885 = unpack2x16float(_e5866.y);
                        let _e5887 = unpack2x16float(_e5866.z);
                        let _e5889 = unpack2x16float(_e5866.w);
                        let _e5891 = unpack2x16float(_e5870.x);
                        let _e5893 = unpack2x16float(_e5870.y);
                        let _e5895 = unpack2x16float(_e5870.z);
                        let _e5897 = unpack2x16float(_e5870.w);
                        let _e5899 = unpack2x16float(_e5873.x);
                        let _e5955 = ((((((((((vec3<f32>(_e5875.x, _e5875.y, _e5877.x) * 0.282095f) + (vec3<f32>(_e5877.y, _e5879.x, _e5879.y) * _e5093)) + (vec3<f32>(_e5881.x, _e5881.y, _e5883.x) * _e5094)) + (vec3<f32>(_e5883.y, _e5885.x, _e5885.y) * _e5095)) + (vec3<f32>(_e5887.x, _e5887.y, _e5889.x) * _e5097)) + (vec3<f32>(_e5889.y, _e5891.x, _e5891.y) * _e5099)) + (vec3<f32>(_e5893.x, _e5893.y, _e5895.x) * _e5103)) + (vec3<f32>(_e5895.y, _e5897.x, _e5897.y) * _e5104)) + (vec3<f32>(_e5899.x, _e5899.y, unpack2x16float(_e5873.y).x) * _e5108)) * _e5859);
                        let _e5962 = min((_e5090 + vec3<i32>(0i, 1i, 1i)), _e5109);
                        let _e5971 = (_e5060 + ((_e5962.x + (_e5086.x * (_e5962.y + (_e5086.y * _e5962.z)))) * 4i));
                        let _e5978 = ((((((vec3<f32>(_e5962) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5049) * _e5023) * 2f) - _e5023) - _e5022);
                        let _e5984 = (dot((_e5978 * inverseSqrt(max(dot(_e5978, _e5978), 0.0000000001f))), _e5064) + 1f);
                        let _e5990 = (_e5971 + 3i);
                        let _e5994 = global_6.member[_e5990][1u];
                        let _e5999 = (((_e5422 * _e5092.z) * ((0.25f * (_e5984 * _e5984)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5994).y > 0.5f)));
                        let _e6002 = global_6.member[_e5971];
                        let _e6006 = global_6.member[(_e5971 + 1i)];
                        let _e6010 = global_6.member[(_e5971 + 2i)];
                        let _e6013 = global_6.member[_e5990];
                        let _e6015 = unpack2x16float(_e6002.x);
                        let _e6017 = unpack2x16float(_e6002.y);
                        let _e6019 = unpack2x16float(_e6002.z);
                        let _e6021 = unpack2x16float(_e6002.w);
                        let _e6023 = unpack2x16float(_e6006.x);
                        let _e6025 = unpack2x16float(_e6006.y);
                        let _e6027 = unpack2x16float(_e6006.z);
                        let _e6029 = unpack2x16float(_e6006.w);
                        let _e6031 = unpack2x16float(_e6010.x);
                        let _e6033 = unpack2x16float(_e6010.y);
                        let _e6035 = unpack2x16float(_e6010.z);
                        let _e6037 = unpack2x16float(_e6010.w);
                        let _e6039 = unpack2x16float(_e6013.x);
                        let _e6095 = ((((((((((vec3<f32>(_e6015.x, _e6015.y, _e6017.x) * 0.282095f) + (vec3<f32>(_e6017.y, _e6019.x, _e6019.y) * _e5093)) + (vec3<f32>(_e6021.x, _e6021.y, _e6023.x) * _e5094)) + (vec3<f32>(_e6023.y, _e6025.x, _e6025.y) * _e5095)) + (vec3<f32>(_e6027.x, _e6027.y, _e6029.x) * _e5097)) + (vec3<f32>(_e6029.y, _e6031.x, _e6031.y) * _e5099)) + (vec3<f32>(_e6033.x, _e6033.y, _e6035.x) * _e5103)) + (vec3<f32>(_e6035.y, _e6037.x, _e6037.y) * _e5104)) + (vec3<f32>(_e6039.x, _e6039.y, unpack2x16float(_e6013.y).x) * _e5108)) * _e5999);
                        let _e6102 = min((_e5090 + vec3<i32>(1i, 1i, 1i)), _e5109);
                        let _e6111 = (_e5060 + ((_e6102.x + (_e5086.x * (_e6102.y + (_e5086.y * _e6102.z)))) * 4i));
                        let _e6118 = ((((((vec3<f32>(_e6102) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5049) * _e5023) * 2f) - _e5023) - _e5022);
                        let _e6124 = (dot((_e6118 * inverseSqrt(max(dot(_e6118, _e6118), 0.0000000001f))), _e5064) + 1f);
                        let _e6130 = (_e6111 + 3i);
                        let _e6134 = global_6.member[_e6130][1u];
                        let _e6139 = (((_e5563 * _e5092.z) * ((0.25f * (_e6124 * _e6124)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6134).y > 0.5f)));
                        let _e6142 = global_6.member[_e6111];
                        let _e6146 = global_6.member[(_e6111 + 1i)];
                        let _e6150 = global_6.member[(_e6111 + 2i)];
                        let _e6153 = global_6.member[_e6130];
                        let _e6155 = unpack2x16float(_e6142.x);
                        let _e6157 = unpack2x16float(_e6142.y);
                        let _e6159 = unpack2x16float(_e6142.z);
                        let _e6161 = unpack2x16float(_e6142.w);
                        let _e6163 = unpack2x16float(_e6146.x);
                        let _e6165 = unpack2x16float(_e6146.y);
                        let _e6167 = unpack2x16float(_e6146.z);
                        let _e6169 = unpack2x16float(_e6146.w);
                        let _e6171 = unpack2x16float(_e6150.x);
                        let _e6173 = unpack2x16float(_e6150.y);
                        let _e6175 = unpack2x16float(_e6150.z);
                        let _e6177 = unpack2x16float(_e6150.w);
                        let _e6179 = unpack2x16float(_e6153.x);
                        let _e6235 = ((((((((((vec3<f32>(_e6155.x, _e6155.y, _e6157.x) * 0.282095f) + (vec3<f32>(_e6157.y, _e6159.x, _e6159.y) * _e5093)) + (vec3<f32>(_e6161.x, _e6161.y, _e6163.x) * _e5094)) + (vec3<f32>(_e6163.y, _e6165.x, _e6165.y) * _e5095)) + (vec3<f32>(_e6167.x, _e6167.y, _e6169.x) * _e5097)) + (vec3<f32>(_e6169.y, _e6171.x, _e6171.y) * _e5099)) + (vec3<f32>(_e6173.x, _e6173.y, _e6175.x) * _e5103)) + (vec3<f32>(_e6175.y, _e6177.x, _e6177.y) * _e5104)) + (vec3<f32>(_e6179.x, _e6179.y, unpack2x16float(_e6153.y).x) * _e5108)) * _e6139);
                        let _e6240 = (((((((vec4<f32>(_e5250.x, _e5250.y, _e5250.z, _e5154) + vec4<f32>(_e5391.x, _e5391.y, _e5391.z, _e5295)) + vec4<f32>(_e5533.x, _e5533.y, _e5533.z, _e5437)) + vec4<f32>(_e5674.x, _e5674.y, _e5674.z, _e5578)) + vec4<f32>(_e5815.x, _e5815.y, _e5815.z, _e5719)) + vec4<f32>(_e5955.x, _e5955.y, _e5955.z, _e5859)) + vec4<f32>(_e6095.x, _e6095.y, _e6095.z, _e5999)) + vec4<f32>(_e6235.x, _e6235.y, _e6235.z, _e6139));
                        phi_28861_ = _e4985;
                        if (_e6240.w > 0.00001f) {
                            phi_28861_ = mix(_e4985, ((max(_e6240.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6240.w)) * _e5054.z), vec3(_e5042));
                        }
                        let _e6252 = phi_28861_;
                        phi_28860_ = _e6252;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6254 = phi_28860_;
                        phi_27364_ = _e6254;
                        phi_27363_ = (_e4987 + 1i);
                    }
                }
                let _e9826 = local_118;
                phi_27365_ = _e9826;
            } else {
                phi_27365_ = _e4836;
            }
            let _e6257 = phi_27365_;
            phi_27593_ = _e4960;
            if (_e4975 > 0.5f) {
                if _e4603 {
                    let _e6260 = reflect(-(_e1305), _e4530);
                    let _e6262 = global.member_29;
                    let _e6281 = vec2<f32>(((atan2(((_e6262.z * _e6260.x) - (_e6262.w * _e6260.z)), -(((_e6262.w * _e6260.x) + (_e6262.z * _e6260.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6260.y, -1f, 1f)) * 0.31830987f));
                    let _e6282 = (_e4507 * 5f);
                    let _e6284 = min(i32(_e6282), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6286 = local_9[_e6284];
                    let _e6290 = ((_e6281 * vec2<f32>(_e6286.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6291 = floor(_e6290);
                    let _e6292 = (_e6290 - _e6291);
                    let _e6294 = i32(_e6291.x);
                    let _e6296 = i32(_e6291.y);
                    phi_27388_ = _e6294;
                    if (_e6294 < 0i) {
                        phi_27388_ = (_e6294 + _e6286.z);
                    }
                    let _e6301 = phi_27388_;
                    phi_27389_ = _e6301;
                    if (_e6301 >= _e6286.z) {
                        phi_27389_ = (_e6301 - _e6286.z);
                    }
                    let _e6306 = phi_27389_;
                    let _e6307 = (_e6306 + 1i);
                    let _e6309 = select(_e6307, 0i, (_e6307 == _e6286.z));
                    let _e6313 = min((_e6296 + 1i), (_e6286.w - 1i));
                    let _e6314 = max(_e6296, 0i);
                    let _e6315 = _e6286.xy;
                    let _e6318 = textureLoad(global_7, (_e6315 + vec2<i32>(_e6306, _e6314)), 0i);
                    let _e6322 = textureLoad(global_7, (_e6315 + vec2<i32>(_e6309, _e6314)), 0i);
                    let _e6326 = textureLoad(global_7, (_e6315 + vec2<i32>(_e6306, _e6313)), 0i);
                    let _e6330 = textureLoad(global_7, (_e6315 + vec2<i32>(_e6309, _e6313)), 0i);
                    let _e6333 = vec3(_e6292.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6341 = local_10[(_e6284 + 1i)];
                    let _e6345 = ((_e6281 * vec2<f32>(_e6341.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6346 = floor(_e6345);
                    let _e6347 = (_e6345 - _e6346);
                    let _e6349 = i32(_e6346.x);
                    let _e6351 = i32(_e6346.y);
                    phi_27395_ = _e6349;
                    if (_e6349 < 0i) {
                        phi_27395_ = (_e6349 + _e6341.z);
                    }
                    let _e6356 = phi_27395_;
                    phi_27396_ = _e6356;
                    if (_e6356 >= _e6341.z) {
                        phi_27396_ = (_e6356 - _e6341.z);
                    }
                    let _e6361 = phi_27396_;
                    let _e6362 = (_e6361 + 1i);
                    let _e6364 = select(_e6362, 0i, (_e6362 == _e6341.z));
                    let _e6368 = min((_e6351 + 1i), (_e6341.w - 1i));
                    let _e6369 = max(_e6351, 0i);
                    let _e6370 = _e6341.xy;
                    let _e6373 = textureLoad(global_7, (_e6370 + vec2<i32>(_e6361, _e6369)), 0i);
                    let _e6377 = textureLoad(global_7, (_e6370 + vec2<i32>(_e6364, _e6369)), 0i);
                    let _e6381 = textureLoad(global_7, (_e6370 + vec2<i32>(_e6361, _e6368)), 0i);
                    let _e6385 = textureLoad(global_7, (_e6370 + vec2<i32>(_e6364, _e6368)), 0i);
                    let _e6388 = vec3(_e6347.x);
                    let _e6400 = global.member_29[1u];
                    phi_27402_ = (mix(mix(mix(_e6318.xyz, _e6322.xyz, _e6333), mix(_e6326.xyz, _e6330.xyz, _e6333), vec3(_e6292.y)), mix(mix(_e6373.xyz, _e6377.xyz, _e6388), mix(_e6381.xyz, _e6385.xyz, _e6388), vec3(_e6347.y)), vec3((_e6282 - f32(_e6284)))) * _e6400);
                } else {
                    let _e6405 = global.member_9;
                    let _e6408 = global.member_8;
                    let _e6417 = global.member_8[3u];
                    phi_27402_ = mix((mix(_e6405.xyz, _e6408.xyz, vec3(((reflect(-(_e1305), _e4530).y * 0.5f) + 0.5f))) * _e6417), _e4836, vec3(_e4507));
                }
                let _e6422 = phi_27402_;
                let _e6424 = reflect(-(_e1305), _e4530);
                phi_27484_ = vec3<f32>(0f, 0f, 0f);
                phi_27418_ = 0f;
                phi_27417_ = 0i;
                loop {
                    let _e6427 = phi_27484_;
                    let _e6429 = phi_27418_;
                    let _e6431 = phi_27417_;
                    local_74 = _e6429;
                    local_75 = _e6427;
                    if (_e6431 < i32(_e4975)) {
                        if (_e6429 > 0.999f) {
                            break;
                        }
                        let _e6434 = (_e6431 * 8i);
                        let _e6437 = global_6.member[_e6434];
                        let _e6438 = bitcast<vec4<f32>>(_e6437);
                        let _e6442 = global_6.member[(_e6434 + 1i)];
                        let _e6443 = bitcast<vec4<f32>>(_e6442);
                        let _e6447 = global_6.member[(_e6434 + 2i)];
                        let _e6448 = bitcast<vec4<f32>>(_e6447);
                        let _e6449 = _e6438.xyz;
                        let _e6453 = _e6443.xyz;
                        let _e6457 = _e6448.xyz;
                        let _e6461 = vec3<f32>((dot(_e6449, _e1303) + _e6438.w), (dot(_e6453, _e1303) + _e6443.w), (dot(_e6457, _e1303) + _e6448.w));
                        let _e6465 = global_6.member[(_e6434 + 3i)];
                        let _e6466 = bitcast<vec4<f32>>(_e6465);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6471 = (_e6466.xyz - abs(_e6461));
                                let _e6476 = min(_e6471.x, min(_e6471.y, _e6471.z));
                                if (_e6476 <= 0f) {
                                    phi_27419_ = 0f;
                                    break;
                                }
                                if (_e6466.w <= 0f) {
                                    phi_27419_ = 1f;
                                    break;
                                }
                                let _e6480 = min((_e6476 / _e6466.w), 1f);
                                phi_27419_ = ((_e6480 * _e6480) * (3f - (2f * _e6480)));
                                break;
                            }
                        }
                        let _e6486 = phi_27419_;
                        if (_e6486 <= 0f) {
                            phi_28875_ = _e6427;
                            phi_28874_ = _e6429;
                            continue;
                        }
                        let _e6491 = global_6.member[(_e6434 + 4i)];
                        let _e6492 = bitcast<vec4<f32>>(_e6491);
                        let _e6496 = global_6.member[(_e6434 + 5i)];
                        let _e6497 = bitcast<vec4<f32>>(_e6496);
                        let _e6501 = vec3<f32>(dot(_e6449, _e6424), dot(_e6453, _e6424), dot(_e6457, _e6424));
                        if (_e6492.w > 0.5f) {
                            let _e6504 = _e6492.xyz;
                            let _e6506 = -(_e6504);
                            let _e6507 = clamp(_e6461, _e6506, _e6504);
                            let _e6511 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6501));
                            let _e6515 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6506, _e6504, step(vec3<f32>(0f, 0f, 0f), _e6501)) - _e6507) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6501, _e6511)), _e6511);
                            let _e6524 = ((_e6507 + (_e6501 * max(min(_e6515.x, min(_e6515.y, _e6515.z)), 0f))) - _e6497.xyz);
                            if (dot(_e6524, _e6524) > 0.000000000001f) {
                                phi_27420_ = normalize(_e6524);
                            } else {
                                phi_27420_ = _e6501;
                            }
                            let _e6529 = phi_27420_;
                            phi_27421_ = _e6529;
                        } else {
                            phi_27421_ = _e6501;
                        }
                        let _e6531 = phi_27421_;
                        let _e6536 = global_6.member[(_e6434 + 6i)][0u];
                        let _e6537 = bitcast<i32>(_e6536);
                        let _e6548 = vec2<f32>(((atan2(_e6531.x, -(_e6531.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6531.y, -1f, 1f)) * 0.31830987f));
                        let _e6549 = (_e4507 * 5f);
                        let _e6551 = min(i32(_e6549), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6553 = local_8[_e6551];
                        let _e6555 = (_e6537 + _e6553.x);
                        let _e6559 = ((_e6548 * vec2<f32>(_e6553.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6560 = floor(_e6559);
                        let _e6561 = (_e6559 - _e6560);
                        let _e6563 = i32(_e6560.x);
                        let _e6565 = i32(_e6560.y);
                        phi_27422_ = _e6563;
                        if (_e6563 < 0i) {
                            phi_27422_ = (_e6563 + _e6553.y);
                        }
                        let _e6570 = phi_27422_;
                        phi_27423_ = _e6570;
                        if (_e6570 >= _e6553.y) {
                            phi_27423_ = (_e6570 - _e6553.y);
                        }
                        let _e6575 = phi_27423_;
                        let _e6576 = (_e6575 + 1i);
                        let _e6578 = select(_e6576, 0i, (_e6576 == _e6553.y));
                        let _e6585 = (_e6555 + (max(_e6565, 0i) * _e6553.y));
                        let _e6586 = (_e6585 + _e6575);
                        let _e6591 = global_6.member[(_e6586 >> bitcast<u32>(1i))];
                        if ((_e6586 & 1i) == 0i) {
                            phi_27429_ = _e6591.xy;
                        } else {
                            phi_27429_ = _e6591.zw;
                        }
                        let _e6597 = phi_27429_;
                        let _e6599 = unpack2x16float(_e6597.x);
                        let _e6606 = (_e6585 + _e6578);
                        let _e6611 = global_6.member[(_e6606 >> bitcast<u32>(1i))];
                        if ((_e6606 & 1i) == 0i) {
                            phi_27431_ = _e6611.xy;
                        } else {
                            phi_27431_ = _e6611.zw;
                        }
                        let _e6617 = phi_27431_;
                        let _e6619 = unpack2x16float(_e6617.x);
                        let _e6627 = (_e6555 + (min((_e6565 + 1i), (_e6553.z - 1i)) * _e6553.y));
                        let _e6628 = (_e6627 + _e6575);
                        let _e6633 = global_6.member[(_e6628 >> bitcast<u32>(1i))];
                        if ((_e6628 & 1i) == 0i) {
                            phi_27434_ = _e6633.xy;
                        } else {
                            phi_27434_ = _e6633.zw;
                        }
                        let _e6639 = phi_27434_;
                        let _e6641 = unpack2x16float(_e6639.x);
                        let _e6648 = (_e6627 + _e6578);
                        let _e6653 = global_6.member[(_e6648 >> bitcast<u32>(1i))];
                        if ((_e6648 & 1i) == 0i) {
                            phi_27435_ = _e6653.xy;
                        } else {
                            phi_27435_ = _e6653.zw;
                        }
                        let _e6659 = phi_27435_;
                        let _e6661 = unpack2x16float(_e6659.x);
                        let _e6669 = vec3(_e6561.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6677 = local_7[(_e6551 + 1i)];
                        let _e6679 = (_e6537 + _e6677.x);
                        let _e6683 = ((_e6548 * vec2<f32>(_e6677.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6684 = floor(_e6683);
                        let _e6685 = (_e6683 - _e6684);
                        let _e6687 = i32(_e6684.x);
                        let _e6689 = i32(_e6684.y);
                        phi_27436_ = _e6687;
                        if (_e6687 < 0i) {
                            phi_27436_ = (_e6687 + _e6677.y);
                        }
                        let _e6694 = phi_27436_;
                        phi_27437_ = _e6694;
                        if (_e6694 >= _e6677.y) {
                            phi_27437_ = (_e6694 - _e6677.y);
                        }
                        let _e6699 = phi_27437_;
                        let _e6700 = (_e6699 + 1i);
                        let _e6702 = select(_e6700, 0i, (_e6700 == _e6677.y));
                        let _e6709 = (_e6679 + (max(_e6689, 0i) * _e6677.y));
                        let _e6710 = (_e6709 + _e6699);
                        let _e6715 = global_6.member[(_e6710 >> bitcast<u32>(1i))];
                        if ((_e6710 & 1i) == 0i) {
                            phi_27443_ = _e6715.xy;
                        } else {
                            phi_27443_ = _e6715.zw;
                        }
                        let _e6721 = phi_27443_;
                        let _e6723 = unpack2x16float(_e6721.x);
                        let _e6730 = (_e6709 + _e6702);
                        let _e6735 = global_6.member[(_e6730 >> bitcast<u32>(1i))];
                        if ((_e6730 & 1i) == 0i) {
                            phi_27445_ = _e6735.xy;
                        } else {
                            phi_27445_ = _e6735.zw;
                        }
                        let _e6741 = phi_27445_;
                        let _e6743 = unpack2x16float(_e6741.x);
                        let _e6751 = (_e6679 + (min((_e6689 + 1i), (_e6677.z - 1i)) * _e6677.y));
                        let _e6752 = (_e6751 + _e6699);
                        let _e6757 = global_6.member[(_e6752 >> bitcast<u32>(1i))];
                        if ((_e6752 & 1i) == 0i) {
                            phi_27448_ = _e6757.xy;
                        } else {
                            phi_27448_ = _e6757.zw;
                        }
                        let _e6763 = phi_27448_;
                        let _e6765 = unpack2x16float(_e6763.x);
                        let _e6772 = (_e6751 + _e6702);
                        let _e6777 = global_6.member[(_e6772 >> bitcast<u32>(1i))];
                        if ((_e6772 & 1i) == 0i) {
                            phi_27449_ = _e6777.xy;
                        } else {
                            phi_27449_ = _e6777.zw;
                        }
                        let _e6783 = phi_27449_;
                        let _e6785 = unpack2x16float(_e6783.x);
                        let _e6793 = vec3(_e6685.x);
                        let _e6806 = (_e6486 * (1f - _e6429));
                        phi_28875_ = (_e6427 + ((mix(mix(mix(vec3<f32>(_e6599.x, _e6599.y, unpack2x16float(_e6597.y).x), vec3<f32>(_e6619.x, _e6619.y, unpack2x16float(_e6617.y).x), _e6669), mix(vec3<f32>(_e6641.x, _e6641.y, unpack2x16float(_e6639.y).x), vec3<f32>(_e6661.x, _e6661.y, unpack2x16float(_e6659.y).x), _e6669), vec3(_e6561.y)), mix(mix(vec3<f32>(_e6723.x, _e6723.y, unpack2x16float(_e6721.y).x), vec3<f32>(_e6743.x, _e6743.y, unpack2x16float(_e6741.y).x), _e6793), mix(vec3<f32>(_e6765.x, _e6765.y, unpack2x16float(_e6763.y).x), vec3<f32>(_e6785.x, _e6785.y, unpack2x16float(_e6783.y).x), _e6793), vec3(_e6685.y)), vec3((_e6549 - f32(_e6551)))) * _e6497.w) * _e6806));
                        phi_28874_ = (_e6429 + _e6806);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6811 = phi_28875_;
                        let _e6813 = phi_28874_;
                        phi_27484_ = _e6811;
                        phi_27418_ = _e6813;
                        phi_27417_ = (_e6431 + 1i);
                    }
                }
                let _e6816 = local_74;
                let _e6820 = local_75;
                let _e6821 = (_e6820 + (_e6422 * (1f - _e6816)));
                phi_6051_ = _e2098;
                if _e2098 {
                    let _e6824 = global.member_33[2u];
                    phi_6051_ = (_e6824 > 0.5f);
                }
                let _e6827 = phi_6051_;
                phi_27594_ = _e6821;
                if _e6827 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6830 = global.member_31;
                            let _e6831 = _e6830.xyz;
                            let _e6834 = global.member_33[0u];
                            let _e6839 = global.member_31[3u];
                            let _e6848 = global.member_32[1u];
                            let _e6854 = global.member_32[0u];
                            let _e6857 = (((_e6854 * (1f - smoothstep((_e6834 * 0.5f), _e6834, abs((dot(_e6831, _e1303) - _e6839))))) * smoothstep(0.5f, 0.9f, dot(_e1310, _e6831))) * (1f - smoothstep((_e6848 * 0.5f), _e6848, _e4507)));
                            if (_e6857 <= 0f) {
                                phi_27560_ = _e6821;
                                break;
                            }
                            let _e6864 = global.member_32[3u];
                            let _e6866 = (_e1303 + ((_e1295 - (_e6831 * dot(_e1295, _e6831))) * _e6864));
                            let _e6868 = global.member_30;
                            let _e6873 = (_e6868 * vec4<f32>(_e6866.x, _e6866.y, _e6866.z, 1f));
                            let _e6885 = global.member_32[2u];
                            phi_27559_ = 0f;
                            phi_27558_ = vec3<f32>(0f, 0f, 0f);
                            phi_27557_ = 0i;
                            loop {
                                let _e6888 = phi_27559_;
                                let _e6890 = phi_27558_;
                                let _e6892 = phi_27557_;
                                local_76 = _e6890;
                                local_77 = _e6888;
                                if (_e6892 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6894 = f32(_e6892);
                                    let _e6899 = (_e6894 * 2.3999631f);
                                    let _e6903 = global.member_33[1u];
                                    let _e6908 = ((((vec2<f32>(_e6873.x, -(_e6873.y)) / vec2(_e6873.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6899) * _e6903), sin(_e6899)) * (sqrt(((_e6894 + 0.5f) * 0.083333336f)) * (_e6885 * _e4507))));
                                    let _e6910 = min(_e6908, (vec2<f32>(1f, 1f) - _e6908));
                                    let _e6914 = smoothstep(0f, 0.04f, min(_e6910.x, _e6910.y));
                                    let _e6916 = textureSampleLevel(global_25, global_8, clamp(_e6908, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6917 = _e6916.xyz;
                                    phi_27559_ = (_e6888 + (_e6916.w * _e6914));
                                    phi_27558_ = (_e6890 + ((_e6917 / (vec3<f32>(1f, 1f, 1f) - min(_e6917, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6914));
                                    phi_27557_ = (_e6892 + 1i);
                                }
                            }
                            let _e6928 = local_76;
                            let _e6931 = local_77;
                            phi_27560_ = mix(_e6821, ((_e6928 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6821 * (1f - (_e6931 * 0.083333336f)))), vec3(_e6857));
                            break;
                        }
                    }
                    let _e6939 = phi_27560_;
                    phi_27594_ = _e6939;
                }
                let _e6941 = phi_27594_;
                phi_27593_ = _e6941;
            }
            let _e6943 = phi_27593_;
            phi_27907_ = (_e4972 + (((_e4967 * (_e6257 - _e4836)) + (_e4965 * (_e6943 - _e4960))) * _e2184));
            phi_27852_ = _e6943;
            phi_27799_ = _e6257;
        }
        let _e6952 = phi_27907_;
        let _e6954 = phi_27852_;
        let _e6956 = phi_27799_;
        switch bitcast<i32>(0u) {
            default: {
                let _e6960 = global.member_35[0u];
                if (_e6960 < 0.5f) {
                    phi_27788_ = 1f;
                    phi_27778_ = vec3<f32>(0f, 1f, 0f);
                    phi_27769_ = vec3<f32>(0f, 0f, 0f);
                    phi_27760_ = 1f;
                    phi_27752_ = vec3<f32>(0f, 0f, 0f);
                    phi_27745_ = vec3<f32>(0f, 0f, 0f);
                    phi_27738_ = vec2<f32>(0f, 0f);
                    phi_27737_ = false;
                    break;
                }
                let _e6962 = i32(_e6960);
                let _e6965 = global.member_35[1u];
                let _e6966 = i32(_e6965);
                let _e6967 = (_e6962 * _e6966);
                let _e6970 = global.member_35[3u];
                let _e6972 = i32((_e6970 + 0.5f));
                let _e6973 = global_3;
                let _e6979 = global.member_35[2u];
                let _e6983 = f32((1i << bitcast<u32>(i32(_e6979))));
                let _e6985 = (vec2<f32>(vec2<i32>(_e6973.xy)) / vec2(_e6983));
                let _e6987 = vec2<i32>(floor(_e6985));
                let _e6989 = (_e6985 - vec2<f32>(_e6987));
                let _e6990 = length(_e1304);
                let _e6993 = fwidth(_e6990);
                phi_27712_ = vec3<f32>(0f, 0f, 0f);
                phi_27707_ = vec3<f32>(0f, 0f, 0f);
                phi_27705_ = vec2<f32>(0f, 0f);
                phi_27703_ = 0f;
                phi_27700_ = vec3<f32>(0f, 0f, 0f);
                phi_27698_ = vec3<f32>(0f, 0f, 0f);
                phi_27697_ = 0f;
                phi_27696_ = 0f;
                phi_27695_ = 0i;
                loop {
                    let _e6998 = phi_27712_;
                    let _e7000 = phi_27707_;
                    let _e7002 = phi_27705_;
                    let _e7004 = phi_27703_;
                    let _e7006 = phi_27700_;
                    let _e7008 = phi_27698_;
                    let _e7010 = phi_27697_;
                    let _e7012 = phi_27696_;
                    let _e7014 = phi_27695_;
                    local_78 = _e7012;
                    local_79 = _e7012;
                    local_80 = _e7010;
                    local_81 = _e7008;
                    local_82 = _e7008;
                    local_83 = _e7008;
                    local_84 = _e7012;
                    local_85 = _e7012;
                    local_86 = _e7012;
                    local_87 = _e7006;
                    local_88 = _e7004;
                    local_89 = _e7012;
                    local_90 = _e7002;
                    local_91 = _e7000;
                    local_92 = _e7002;
                    local_93 = _e6998;
                    local_94 = _e7012;
                    local_95 = _e7012;
                    local_96 = _e7002;
                    if (_e7014 < 4i) {
                        let _e7019 = vec2<i32>((_e7014 & 1i), (_e7014 >> bitcast<u32>(1i)));
                        let _e7024 = min((_e6987 + _e7019), vec2<i32>((_e6962 - 1i), (_e6966 - 1i)));
                        let _e7028 = ((_e7024.y * _e6962) + _e7024.x);
                        let _e7031 = global_5.member[_e7028];
                        if (abs((bitcast<f32>((_e7031 & 4294967040u)) - _e6990)) > (((0.01f * _e6990) + 0.01f) + ((1.5f * _e6993) * _e6983))) {
                            phi_28909_ = _e6998;
                            phi_28907_ = _e7000;
                            phi_28905_ = _e7002;
                            phi_28902_ = _e7004;
                            phi_28899_ = _e7006;
                            phi_28895_ = _e7008;
                            phi_28890_ = _e7010;
                            phi_28885_ = _e7012;
                            continue;
                        }
                        let _e7039 = mix((vec2<f32>(1f, 1f) - _e6989), _e6989, vec2<f32>(_e7019));
                        let _e7043 = max((_e7039.x * _e7039.y), 0.01f);
                        phi_28898_ = _e7008;
                        if ((_e6972 & 1i) != 0i) {
                            let _e7054 = global_5.member[(_e6967 + _e7028)];
                            let _e7055 = unpack2x16snorm(_e7054);
                            let _e7061 = ((1f - abs(_e7055.x)) - abs(_e7055.y));
                            let _e7062 = vec3<f32>(_e7055.x, _e7055.y, _e7061);
                            phi_27717_ = _e7062;
                            if (_e7061 < 0f) {
                                let _e7072 = ((vec2<f32>(1f, 1f) - abs(_e7062.yx)) * vec2<f32>(select(-1f, 1f, (_e7055.x >= 0f)), select(-1f, 1f, (_e7055.y >= 0f))));
                                let _e7077 = vec3<f32>(_e7072.x, _e7062.y, _e7062.z);
                                phi_27717_ = vec3<f32>(_e7077.x, _e7072.y, _e7077.z);
                            }
                            let _e7084 = phi_27717_;
                            phi_28898_ = (_e7008 + (normalize(_e7084) * _e7043));
                        }
                        let _e7089 = phi_28898_;
                        phi_28904_ = _e7004;
                        phi_28901_ = _e7006;
                        if ((_e6972 & 2i) != 0i) {
                            let _e7096 = global_5.member[((2i * _e6967) + _e7028)];
                            let _e7121 = global_5.member[((3i * _e6967) + _e7028)];
                            phi_28904_ = (_e7004 + (_e7043 * bitcast<f32>(_e7121)));
                            phi_28901_ = (_e7006 + ((vec3<f32>(f32((_e7096 & 511u)), f32(((_e7096 >> bitcast<u32>(9i)) & 511u)), f32(((_e7096 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7096 >> bitcast<u32>(27i))) - 24i)))) * _e7043));
                        }
                        let _e7126 = phi_28904_;
                        let _e7128 = phi_28901_;
                        phi_28910_ = _e6998;
                        phi_28908_ = _e7000;
                        phi_28906_ = _e7002;
                        if ((_e6972 & 4i) != 0i) {
                            let _e7135 = global_5.member[((5i * _e6967) + _e7028)];
                            let _e7136 = unpack2x16float(_e7135);
                            let _e7143 = global_5.member[((4i * _e6967) + _e7028)];
                            let _e7170 = global_5.member[((6i * _e6967) + _e7028)];
                            phi_28910_ = (_e6998 + ((vec3<f32>(f32((_e7170 & 511u)), f32(((_e7170 >> bitcast<u32>(9i)) & 511u)), f32(((_e7170 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7170 >> bitcast<u32>(27i))) - 24i)))) * (_e7043 * _e7136.y)));
                            phi_28908_ = (_e7000 + ((vec3<f32>(f32((_e7143 & 511u)), f32(((_e7143 >> bitcast<u32>(9i)) & 511u)), f32(((_e7143 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7143 >> bitcast<u32>(27i))) - 24i)))) * (_e7043 * _e7136.x)));
                            phi_28906_ = (_e7002 + (_e7136 * _e7043));
                        }
                        let _e7194 = phi_28910_;
                        let _e7196 = phi_28908_;
                        let _e7198 = phi_28906_;
                        phi_28909_ = _e7194;
                        phi_28907_ = _e7196;
                        phi_28905_ = _e7198;
                        phi_28902_ = _e7126;
                        phi_28899_ = _e7128;
                        phi_28895_ = _e7089;
                        phi_28890_ = (_e7010 + (_e7043 * f32((_e7031 & 255u))));
                        phi_28885_ = (_e7012 + _e7043);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7200 = phi_28909_;
                        let _e7202 = phi_28907_;
                        let _e7204 = phi_28905_;
                        let _e7206 = phi_28902_;
                        let _e7208 = phi_28899_;
                        let _e7210 = phi_28895_;
                        let _e7212 = phi_28890_;
                        let _e7214 = phi_28885_;
                        phi_27712_ = _e7200;
                        phi_27707_ = _e7202;
                        phi_27705_ = _e7204;
                        phi_27703_ = _e7206;
                        phi_27700_ = _e7208;
                        phi_27698_ = _e7210;
                        phi_27697_ = _e7212;
                        phi_27696_ = _e7214;
                        phi_27695_ = (_e7014 + 1i);
                    }
                }
                let _e7217 = local_78;
                if (_e7217 < 0.0001f) {
                    phi_27788_ = 1f;
                    phi_27778_ = vec3<f32>(0f, 1f, 0f);
                    phi_27769_ = vec3<f32>(0f, 0f, 0f);
                    phi_27760_ = 1f;
                    phi_27752_ = vec3<f32>(0f, 0f, 0f);
                    phi_27745_ = vec3<f32>(0f, 0f, 0f);
                    phi_27738_ = vec2<f32>(0f, 0f);
                    phi_27737_ = false;
                    break;
                }
                let _e7220 = local_79;
                let _e7223 = local_80;
                let _e7226 = local_81;
                let _e7228 = local_82;
                phi_27787_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e7226, _e7228) > 0.00000001f) {
                    let _e7232 = local_83;
                    phi_27787_ = normalize(_e7232);
                }
                let _e7235 = phi_27787_;
                let _e7237 = local_84;
                let _e7239 = local_85;
                let _e7241 = local_86;
                let _e7244 = local_87;
                let _e7247 = local_88;
                let _e7249 = local_89;
                let _e7252 = local_90;
                if (_e7252.x > 0.00001f) {
                    let _e7257 = local_91;
                    phi_27708_ = (_e7257 / vec3(_e7252.x));
                } else {
                    phi_27708_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e7260 = phi_27708_;
                let _e7262 = local_92;
                if (_e7262.y > 0.00001f) {
                    let _e7267 = local_93;
                    phi_27713_ = (_e7267 / vec3(_e7262.y));
                } else {
                    phi_27713_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e7270 = phi_27713_;
                let _e7272 = local_94;
                let _e7274 = local_95;
                let _e7277 = local_96;
                phi_27788_ = (_e7223 / (255f * _e7220));
                phi_27778_ = _e7235;
                phi_27769_ = (_e7244 / vec3<f32>(_e7237, _e7239, _e7241));
                phi_27760_ = (_e7247 / _e7249);
                phi_27752_ = _e7260;
                phi_27745_ = _e7270;
                phi_27738_ = (_e7277 / vec2<f32>(_e7272, _e7274));
                phi_27737_ = true;
                break;
            }
        }
        let _e7280 = phi_27788_;
        let _e7282 = phi_27778_;
        let _e7284 = phi_27769_;
        let _e7286 = phi_27760_;
        let _e7288 = phi_27752_;
        let _e7290 = phi_27745_;
        let _e7292 = phi_27738_;
        let _e7294 = phi_27737_;
        phi_28104_ = _e6952;
        if _e7294 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e7298 = global.member_35[3u];
                    let _e7300 = i32((_e7298 + 0.5f));
                    let _e7302 = ((_e7300 & 1i) != 0i);
                    local_97 = _e7302;
                    local_98 = _e7300;
                    if _e7302 {
                        phi_27809_ = max(vec3(_e7280), (((((((_e4510 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e7280) + ((_e4510 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e7280) + ((_e4510 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e7280));
                    } else {
                        phi_27809_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e7317 = phi_27809_;
                    let _e7318 = (_e6956 * _e7317);
                    if ((_e7300 & 2i) == 0i) {
                        phi_27810_ = _e7318;
                        break;
                    }
                    let _e7325 = global.member_36[1u];
                    phi_27810_ = mix(_e7318, (_e7284 + (_e7318 * _e7286)), vec3(_e7325));
                    break;
                }
            }
            let _e7329 = phi_27810_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e7334 = local_97;
                    phi_27879_ = _e6954;
                    if _e7334 {
                        let _e7337 = sqrt(clamp((1f - _e7280), 0f, 1f));
                        phi_27879_ = (_e6954 * smoothstep(((_e7337 - 0.2f) - _e4507), _e7337, dot(_e7282, reflect(-(_e1305), _e4530))));
                    }
                    let _e7344 = phi_27879_;
                    let _e7346 = local_98;
                    if ((_e7346 & 4i) == 0i) {
                        phi_27880_ = _e7344;
                        break;
                    }
                    let _e7351 = global.member_36[3u];
                    let _e7352 = max(_e7351, 0.01f);
                    let _e7355 = clamp((_e4507 / (0.5f * _e7352)), 0f, 1f);
                    let _e7367 = global.member_36[2u];
                    phi_27880_ = mix(_e7344, mix(_e7288, _e7290, vec3(_e7355)), vec3(clamp(((mix(_e7292.x, _e7292.y, _e7355) * (1f - smoothstep((0.6f * _e7352), _e7352, _e4507))) * _e7367), 0f, 1f)));
                    break;
                }
            }
            let _e7373 = phi_27880_;
            phi_28104_ = (_e6952 + (((_e4967 * (_e7329 - _e6956)) + (_e4965 * (_e7373 - _e6954))) * _e2184));
        }
        let _e7382 = phi_28104_;
        let _e7385 = global.member_13[3u];
        phi_28327_ = _e7382;
        if (_e7385 > 0.5f) {
            let _e7388 = global.member_11;
            let _e7393 = global.member_11[3u];
            let _e7395 = global_3;
            let _e7396 = _e7395.xy;
            let _e7398 = global.member_12;
            let _e7403 = global.member_13;
            let _e7406 = clamp(floor((_e7396 * _e7398.xy)), vec2<f32>(0f, 0f), (_e7403.xy - vec2<f32>(1f, 1f)));
            let _e7411 = global.member_12[2u];
            let _e7415 = global.member_12[3u];
            let _e7420 = global.member_13[2u];
            let _e7425 = global.member_13[1u];
            let _e7431 = global.member_13[0u];
            let _e7435 = u32(((((clamp(floor(((log2(max((dot(_e7388.xyz, _e1303) + _e7393), 0.000001f)) * _e7411) + _e7415)), 0f, (_e7420 - 1f)) * _e7425) + _e7406.y) * _e7431) + _e7406.x));
            let _e7442 = global_23.member[(_e7435 >> bitcast<u32>(2i))][(_e7435 & 3u)];
            let _e7443 = (_e7442 & 65535u);
            phi_28103_ = _e7382;
            phi_27917_ = _e7443;
            loop {
                let _e7447 = phi_28103_;
                let _e7449 = phi_27917_;
                local_122 = _e7447;
                if (_e7449 < (_e7443 + (_e7442 >> bitcast<u32>(16i)))) {
                    let _e7452 = (_e7449 / 3u);
                    let _e7459 = global_24.member[(_e7452 >> bitcast<u32>(2i))][(_e7452 & 3u)];
                    let _e7465 = ((_e7459 >> bitcast<u32>(((_e7449 - (_e7452 * 3u)) * 10u))) & 1023u);
                    let _e7468 = global_19.member[_e7465];
                    let _e7470 = (_e7468.xyz - _e1303);
                    let _e7471 = dot(_e7470, _e7470);
                    let _e7473 = (_e7471 * _e7468.w);
                    let _e7476 = clamp((1f - (_e7473 * _e7473)), 0f, 1f);
                    let _e7479 = (_e7470 * inverseSqrt(max(_e7471, 0.00000001f)));
                    let _e7482 = global_21.member[_e7465];
                    let _e7485 = global_22.member[_e7465];
                    let _e7493 = clamp(((dot(-(_e7479), _e7485.xyz) * _e7482.w) + _e7485.w), 0f, 1f);
                    let _e7500 = (_e7482.xyz * ((((_e7476 * _e7476) * _e7493) * _e7493) / max(_e7471, 0.0001f)));
                    phi_28101_ = _e7500;
                    if _e1313 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7504 = global.member_21[2u];
                                let _e7505 = u32(_e7504);
                                if (_e7465 < _e7505) {
                                    let _e7509 = global.member_26[_e7465];
                                    let _e7512 = global.member_15[_e7465];
                                    let _e7521 = (_e7509.z * max((_e7512 * vec4<f32>(_e1303.x, _e1303.y, _e1303.z, 1f)).w, 0f));
                                    let _e7524 = global.member_25[0u];
                                    let _e7530 = global.member_25[1u];
                                    let _e7533 = ((_e1303 + (_e1310 * (_e7521 * _e7524))) + (_e7479 * (_e7521 * _e7530)));
                                    let _e7538 = (_e7512 * vec4<f32>(_e7533.x, _e7533.y, _e7533.z, 1f));
                                    if (_e7538.w <= 0f) {
                                        phi_27954_ = 1f;
                                        break;
                                    }
                                    let _e7543 = (_e7538.xyz / vec3(_e7538.w));
                                    let _e7545 = (_e7543.x < 0f);
                                    phi_20112_ = _e7545;
                                    if !(_e7545) {
                                        phi_20112_ = (_e7543.x > 1f);
                                    }
                                    let _e7549 = phi_20112_;
                                    phi_20119_ = _e7549;
                                    if !(_e7549) {
                                        phi_20119_ = (_e7543.y < 0f);
                                    }
                                    let _e7554 = phi_20119_;
                                    phi_20126_ = _e7554;
                                    if !(_e7554) {
                                        phi_20126_ = (_e7543.y > 1f);
                                    }
                                    let _e7559 = phi_20126_;
                                    phi_20133_ = _e7559;
                                    if !(_e7559) {
                                        phi_20133_ = (_e7543.z > 1f);
                                    }
                                    let _e7564 = phi_20133_;
                                    if _e7564 {
                                        phi_27954_ = 1f;
                                        break;
                                    }
                                    let _e7567 = _e7509.xy;
                                    let _e7569 = global.member_23;
                                    let _e7570 = _e7569.zw;
                                    let _e7573 = global.member_25[3u];
                                    let _e7575 = (_e7567 + (_e7543.xy * _e7570));
                                    let _e7577 = global.member_22;
                                    let _e7578 = _e7577.xy;
                                    let _e7579 = (_e7578 * 0.5f);
                                    let _e7580 = (_e7567 + _e7579);
                                    let _e7582 = ((_e7567 + _e7570) - _e7579);
                                    let _e7587 = vec4<f32>(_e7580.x, _e7580.y, _e7582.x, _e7582.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7591 = global.member_25[2u];
                                            let _e7592 = i32(_e7591);
                                            if (_e7592 > 0i) {
                                                let _e7597 = global.member_10[3u];
                                                let _e7605 = (fract((52.982918f * fract(dot((_e7396 + vec2((5.588238f * _e7597))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_27953_ = vec2<f32>(cos(_e7605), sin(_e7605));
                                                phi_27951_ = 0f;
                                                phi_27950_ = 0f;
                                                phi_27949_ = 0i;
                                                loop {
                                                    let _e7612 = phi_27953_;
                                                    let _e7614 = phi_27951_;
                                                    let _e7616 = phi_27950_;
                                                    let _e7618 = phi_27949_;
                                                    local_99 = _e7616;
                                                    local_100 = _e7614;
                                                    if (_e7618 < _e7592) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7622 = ((f32(_e7618) + 0.5f) * (1f / f32(_e7592)));
                                                        let _e7626 = (1f - (0.5f * _e7622));
                                                        let _e7631 = clamp((_e7575 + ((_e7612 * sqrt(_e7622)) * (_e7578 * _e7573))), _e7587.xy, _e7587.zw);
                                                        let _e7636 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7631.x, _e7631.y, _e7543.z).xy, _e7543.z);
                                                        phi_27953_ = vec2<f32>(((_e7612.x * -0.7373688f) - (_e7612.y * 0.6754903f)), ((_e7612.x * 0.6754903f) + (_e7612.y * -0.7373688f)));
                                                        phi_27951_ = (_e7614 + _e7626);
                                                        phi_27950_ = (_e7616 + (_e7626 * _e7636));
                                                        phi_27949_ = (_e7618 + 1i);
                                                    }
                                                }
                                                let _e7651 = local_99;
                                                let _e7653 = local_100;
                                                phi_27952_ = (_e7651 / _e7653);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7658 = global.member_22[2u];
                                                    let _e7659 = i32(_e7658);
                                                    if (_e7659 <= 0i) {
                                                        let _e7663 = clamp(_e7575, _e7587.xy, _e7587.zw);
                                                        let _e7668 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7663.x, _e7663.y, _e7543.z).xy, _e7543.z);
                                                        phi_27948_ = _e7668;
                                                        break;
                                                    }
                                                    let _e7670 = ((_e7575 / _e7578) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7671 = floor(_e7670);
                                                    let _e7672 = (_e7670 - _e7671);
                                                    let _e7674 = (_e7659 == 1i);
                                                    if _e7674 {
                                                        let _e7675 = (_e7672 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7675);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7675);
                                                        let _e7681 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7672) / _e7681) - vec2<f32>(1f, 1f));
                                                        let _e7685 = local_3[1i];
                                                        local_4[1i] = ((_e7672 / _e7685) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7689 = (_e7672 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7689);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7689);
                                                        let _e7697 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7672 * 2f)) / _e7697) - vec2<f32>(2f, 2f));
                                                        let _e7702 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7672) / _e7702);
                                                        let _e7705 = local_3[2i];
                                                        local_4[2i] = ((_e7672 / _e7705) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7710 = select(3i, 2i, _e7674);
                                                    phi_27941_ = 0f;
                                                    phi_27938_ = 0i;
                                                    loop {
                                                        let _e7712 = phi_27941_;
                                                        let _e7714 = phi_27938_;
                                                        local_101 = _e7712;
                                                        if (_e7714 < _e7710) {
                                                            phi_27947_ = _e7712;
                                                            phi_27944_ = 0i;
                                                            loop {
                                                                let _e7717 = phi_27947_;
                                                                let _e7719 = phi_27944_;
                                                                local_120 = _e7717;
                                                                if (_e7719 < _e7710) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7723 = local_4[_e7719][0u];
                                                                    let _e7726 = local_4[_e7714][1u];
                                                                    let _e7732 = clamp((_e7578 * ((_e7671 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7723, _e7726))), _e7587.xy, _e7587.zw);
                                                                    let _e7735 = local_3[_e7719][0u];
                                                                    let _e7738 = local_3[_e7714][1u];
                                                                    let _e7744 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7732.x, _e7732.y, _e7543.z).xy, _e7543.z);
                                                                    phi_27947_ = (_e7717 + ((_e7735 * _e7738) * _e7744));
                                                                    phi_27944_ = (_e7719 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9943 = local_120;
                                                            phi_27941_ = _e9943;
                                                            phi_27938_ = (_e7714 + 1i);
                                                        }
                                                    }
                                                    let _e7750 = local_101;
                                                    phi_27948_ = (_e7750 * select(0.0069444445f, 0.0625f, _e7674));
                                                    break;
                                                }
                                            }
                                            let _e7753 = phi_27948_;
                                            phi_27952_ = _e7753;
                                            break;
                                        }
                                    }
                                    let _e7755 = phi_27952_;
                                    phi_27954_ = _e7755;
                                    break;
                                }
                                let _e7756 = (_e7465 - _e7505);
                                let _e7759 = global.member_21[3u];
                                if (_e7756 >= u32(_e7759)) {
                                    phi_27954_ = 1f;
                                    break;
                                }
                                let _e7764 = global.member_27[_e7756];
                                let _e7767 = global.member_28[_e7756];
                                let _e7769 = _e7764.xyz;
                                let _e7772 = (_e7764.w * length((_e1303 - _e7769)));
                                let _e7775 = global.member_25[0u];
                                let _e7781 = global.member_25[1u];
                                let _e7785 = (((_e1303 + (_e1310 * (_e7772 * _e7775))) + (_e7479 * (_e7772 * _e7781))) - _e7769);
                                let _e7786 = abs(_e7785);
                                let _e7789 = (_e7786.x >= _e7786.y);
                                phi_20205_ = _e7789;
                                if _e7789 {
                                    phi_20205_ = (_e7786.x >= _e7786.z);
                                }
                                let _e7793 = phi_20205_;
                                if _e7793 {
                                    phi_27920_ = select(1i, 0i, (_e7785.x > 0f));
                                    phi_27918_ = _e7786.x;
                                } else {
                                    let _e7798 = (_e7786.y >= _e7786.z);
                                    if _e7798 {
                                        phi_27921_ = select(3i, 2i, (_e7785.y > 0f));
                                    } else {
                                        phi_27921_ = select(5i, 4i, (_e7785.z > 0f));
                                    }
                                    let _e7806 = phi_27921_;
                                    phi_27920_ = _e7806;
                                    phi_27918_ = select(_e7786.z, _e7786.y, _e7798);
                                }
                                let _e7809 = phi_27920_;
                                let _e7811 = phi_27918_;
                                if (_e7811 <= 0f) {
                                    phi_27954_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7814 = local_5[_e7809];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7817 = local_6[_e7809];
                                let _e7822 = global.member_24[2u];
                                let _e7825 = (vec2<f32>(dot(_e7785, _e7814), dot(_e7785, _e7817)) / vec2((_e7811 * _e7822)));
                                let _e7829 = (_e7767.z + (_e7767.w / _e7811));
                                if (_e7829 > 1f) {
                                    phi_27954_ = 1f;
                                    break;
                                }
                                let _e7844 = global.member_24;
                                let _e7845 = _e7844.xy;
                                let _e7847 = (_e7767.xy + (vec2<f32>(f32((_e7809 - (i32(floor((f32(_e7809) / f32(3i)))) * 3i))), f32((_e7809 / 3i))) * _e7845));
                                let _e7857 = global.member_25[3u];
                                let _e7859 = (_e7847 + (vec2<f32>((0.5f + (0.5f * _e7825.x)), (0.5f - (0.5f * _e7825.y))) * _e7845));
                                let _e7861 = global.member_22;
                                let _e7862 = _e7861.xy;
                                let _e7863 = (_e7862 * 0.5f);
                                let _e7864 = (_e7847 + _e7863);
                                let _e7866 = ((_e7847 + _e7845) - _e7863);
                                let _e7871 = vec4<f32>(_e7864.x, _e7864.y, _e7866.x, _e7866.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7875 = global.member_25[2u];
                                        let _e7876 = i32(_e7875);
                                        if (_e7876 > 0i) {
                                            let _e7881 = global.member_10[3u];
                                            let _e7889 = (fract((52.982918f * fract(dot((_e7396 + vec2((5.588238f * _e7881))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_27937_ = vec2<f32>(cos(_e7889), sin(_e7889));
                                            phi_27935_ = 0f;
                                            phi_27934_ = 0f;
                                            phi_27933_ = 0i;
                                            loop {
                                                let _e7896 = phi_27937_;
                                                let _e7898 = phi_27935_;
                                                let _e7900 = phi_27934_;
                                                let _e7902 = phi_27933_;
                                                local_102 = _e7900;
                                                local_103 = _e7898;
                                                if (_e7902 < _e7876) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7906 = ((f32(_e7902) + 0.5f) * (1f / f32(_e7876)));
                                                    let _e7910 = (1f - (0.5f * _e7906));
                                                    let _e7915 = clamp((_e7859 + ((_e7896 * sqrt(_e7906)) * (_e7862 * _e7857))), _e7871.xy, _e7871.zw);
                                                    let _e7920 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7915.x, _e7915.y, _e7829).xy, _e7829);
                                                    phi_27937_ = vec2<f32>(((_e7896.x * -0.7373688f) - (_e7896.y * 0.6754903f)), ((_e7896.x * 0.6754903f) + (_e7896.y * -0.7373688f)));
                                                    phi_27935_ = (_e7898 + _e7910);
                                                    phi_27934_ = (_e7900 + (_e7910 * _e7920));
                                                    phi_27933_ = (_e7902 + 1i);
                                                }
                                            }
                                            let _e7935 = local_102;
                                            let _e7937 = local_103;
                                            phi_27936_ = (_e7935 / _e7937);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7942 = global.member_22[2u];
                                                let _e7943 = i32(_e7942);
                                                if (_e7943 <= 0i) {
                                                    let _e7947 = clamp(_e7859, _e7871.xy, _e7871.zw);
                                                    let _e7952 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7947.x, _e7947.y, _e7829).xy, _e7829);
                                                    phi_27932_ = _e7952;
                                                    break;
                                                }
                                                let _e7954 = ((_e7859 / _e7862) + vec2<f32>(0.5f, 0.5f));
                                                let _e7955 = floor(_e7954);
                                                let _e7956 = (_e7954 - _e7955);
                                                let _e7958 = (_e7943 == 1i);
                                                if _e7958 {
                                                    let _e7959 = (_e7956 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7959);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7959);
                                                    let _e7965 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7956) / _e7965) - vec2<f32>(1f, 1f));
                                                    let _e7969 = local_1[1i];
                                                    local_2[1i] = ((_e7956 / _e7969) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7973 = (_e7956 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7973);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7973);
                                                    let _e7981 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7956 * 2f)) / _e7981) - vec2<f32>(2f, 2f));
                                                    let _e7986 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7956) / _e7986);
                                                    let _e7989 = local_1[2i];
                                                    local_2[2i] = ((_e7956 / _e7989) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7994 = select(3i, 2i, _e7958);
                                                phi_27925_ = 0f;
                                                phi_27922_ = 0i;
                                                loop {
                                                    let _e7996 = phi_27925_;
                                                    let _e7998 = phi_27922_;
                                                    local_104 = _e7996;
                                                    if (_e7998 < _e7994) {
                                                        phi_27931_ = _e7996;
                                                        phi_27928_ = 0i;
                                                        loop {
                                                            let _e8001 = phi_27931_;
                                                            let _e8003 = phi_27928_;
                                                            local_121 = _e8001;
                                                            if (_e8003 < _e7994) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8007 = local_2[_e8003][0u];
                                                                let _e8010 = local_2[_e7998][1u];
                                                                let _e8016 = clamp((_e7862 * ((_e7955 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8007, _e8010))), _e7871.xy, _e7871.zw);
                                                                let _e8019 = local_1[_e8003][0u];
                                                                let _e8022 = local_1[_e7998][1u];
                                                                let _e8028 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8016.x, _e8016.y, _e7829).xy, _e7829);
                                                                phi_27931_ = (_e8001 + ((_e8019 * _e8022) * _e8028));
                                                                phi_27928_ = (_e8003 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9962 = local_121;
                                                        phi_27925_ = _e9962;
                                                        phi_27922_ = (_e7998 + 1i);
                                                    }
                                                }
                                                let _e8034 = local_104;
                                                phi_27932_ = (_e8034 * select(0.0069444445f, 0.0625f, _e7958));
                                                break;
                                            }
                                        }
                                        let _e8037 = phi_27932_;
                                        phi_27936_ = _e8037;
                                        break;
                                    }
                                }
                                let _e8039 = phi_27936_;
                                phi_27954_ = _e8039;
                                break;
                            }
                        }
                        let _e8041 = phi_27954_;
                        phi_28101_ = (_e7500 * _e8041);
                    }
                    let _e8044 = phi_28101_;
                    let _e8046 = normalize((_e7479 + _e1305));
                    let _e8048 = clamp(dot(_e1295, _e7479), 0f, 1f);
                    let _e8050 = clamp(dot(_e1295, _e8046), 0f, 1f);
                    let _e8056 = (_e4512 + (_e4549 * pow((1f - clamp(dot(_e1305, _e8046), 0f, 1f)), 5f)));
                    let _e8059 = (((_e8050 * _e8050) * _e4554) + 1f);
                    local_119 = (_e7447 + (((((vec3<f32>(1f, 1f, 1f) - _e8056) * _e4510) + ((_e8056 * ((_e4552 / ((3.1415927f * _e8059) * _e8059)) * (0.5f / max(((_e8048 * _e4564) + (_e4544 * sqrt((((_e8048 * _e8048) * _e4561) + _e4552)))), 0.00001f)))) * 3.1415927f)) * _e8048) * _e8044));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9929 = local_119;
                    phi_28103_ = _e9929;
                    phi_27917_ = (_e7449 + bitcast<u32>(1i));
                }
            }
            let _e9973 = local_122;
            phi_28327_ = _e9973;
        }
        let _e8084 = phi_28327_;
        phi_28323_ = _e8084;
    }
    let _e8086 = phi_28323_;
    let _e8089 = global_11.member_1[1u];
    let _e8093 = global_11.member_5;
    let _e8095 = textureSample(global_32, global_8, _e323);
    let _e8098 = global_30;
    let _e8104 = -(length(_e1304));
    let _e8107 = global.member_7[3u];
    let _e8113 = global.member_9[3u];
    phi_28429_ = (1f - exp((_e8104 * _e8107)));
    if (_e8113 != 0f) {
        let _e8117 = (_e8113 * (_e1303 - _e1302).y);
        if (abs(_e8117) < 0.0001f) {
            phi_28426_ = (1f - (0.5f * _e8117));
        } else {
            phi_28426_ = ((1f - exp(min(-(_e8117), 60f))) / _e8117);
        }
        let _e8128 = phi_28426_;
        let _e8132 = global.member_6[1u];
        let _e8135 = global.member_6[3u];
        phi_28429_ = (1f - exp(((_e8104 * (_e8107 * exp(min((-(_e8113) * (_e8132 - _e8135)), 30f)))) * _e8128)));
    }
    let _e8146 = phi_28429_;
    let _e8148 = global.member_7;
    let _e8154 = global.member_34[2u];
    phi_28493_ = mix((mix(_e8086, _e2090, vec3(_e8089)) + ((_e8093.xyz * _e8095.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8098.yzw))), _e8148.xyz, vec3(_e8146));
    if (_e8154 > 0.5f) {
        let _e8158 = global.member_29[0u];
        if (_e8158 > 0.5f) {
            let _e8161 = global.member_29;
            let _e8168 = ((_e8161.z * _e1295.x) - (_e8161.w * _e1295.z));
            let _e8172 = ((_e8161.w * _e1295.x) + (_e8161.z * _e1295.z));
            let _e8176 = (1.092548f * _e8168);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1295.y), (0.488603f * _e8172), (0.488603f * _e8168), (_e8176 * _e1295.y), ((1.092548f * _e1295.y) * _e8172), (0.315392f * (((3f * _e8172) * _e8172) - 1f)), (_e8176 * _e8172), (0.546274f * ((_e8168 * _e8168) - (_e1295.y * _e1295.y))));
            phi_28452_ = vec3<f32>(0f, 0f, 0f);
            phi_28451_ = 0i;
            loop {
                let _e8191 = phi_28452_;
                let _e8193 = phi_28451_;
                local_105 = _e8191;
                if (_e8193 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8197 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e8193, 0i)), 0i);
                    let _e8200 = local[_e8193];
                    phi_28452_ = (_e8191 + (_e8197.xyz * _e8200));
                    phi_28451_ = (_e8193 + 1i);
                }
            }
            let _e8205 = local_105;
            let _e8209 = global.member_29[1u];
            phi_28453_ = (max(_e8205, vec3<f32>(0f, 0f, 0f)) * _e8209);
        } else {
            let _e8212 = global.member_9;
            let _e8215 = global.member_8;
            let _e8224 = global.member_8[3u];
            phi_28453_ = (mix(_e8212.xyz, _e8215.xyz, vec3(((_e1295.y * 0.5f) + 0.5f))) * _e8224);
        }
        let _e8227 = phi_28453_;
        let _e8230 = global.member_34[1u];
        phi_28458_ = _e8227;
        if (_e8230 > 0.5f) {
            let _e8235 = global.member_34[0u];
            phi_28457_ = _e8227;
            phi_28456_ = 0i;
            loop {
                let _e8238 = phi_28457_;
                let _e8240 = phi_28456_;
                local_123 = _e8238;
                if (_e8240 < i32(_e8230)) {
                    let _e8243 = (8i * (i32(_e8235) + _e8240));
                    let _e8247 = global_6.member[(_e8243 + 3i)];
                    let _e8248 = bitcast<vec4<f32>>(_e8247);
                    let _e8251 = global_6.member[_e8243];
                    let _e8252 = bitcast<vec4<f32>>(_e8251);
                    let _e8256 = global_6.member[(_e8243 + 1i)];
                    let _e8257 = bitcast<vec4<f32>>(_e8256);
                    let _e8261 = global_6.member[(_e8243 + 2i)];
                    let _e8262 = bitcast<vec4<f32>>(_e8261);
                    let _e8263 = _e8252.xyz;
                    let _e8267 = _e8257.xyz;
                    let _e8271 = _e8262.xyz;
                    let _e8275 = vec3<f32>((dot(_e8263, _e1303) + _e8252.w), (dot(_e8267, _e1303) + _e8257.w), (dot(_e8271, _e1303) + _e8262.w));
                    let _e8276 = _e8248.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8280 = (_e8276 - abs(_e8275));
                            let _e8285 = min(_e8280.x, min(_e8280.y, _e8280.z));
                            if (_e8285 <= 0f) {
                                phi_28693_ = 0f;
                                break;
                            }
                            if (_e8248.w <= 0f) {
                                phi_28693_ = 1f;
                                break;
                            }
                            let _e8289 = min((_e8285 / _e8248.w), 1f);
                            phi_28693_ = ((_e8289 * _e8289) * (3f - (2f * _e8289)));
                            break;
                        }
                    }
                    let _e8295 = phi_28693_;
                    if (_e8295 <= 0f) {
                        phi_28956_ = _e8238;
                        continue;
                    }
                    let _e8300 = global_6.member[(_e8243 + 4i)];
                    let _e8302 = bitcast<vec4<f32>>(_e8300).xyz;
                    let _e8306 = global_6.member[(_e8243 + 5i)];
                    let _e8307 = bitcast<vec4<f32>>(_e8306);
                    let _e8312 = global_6.member[(_e8243 + 6i)][0u];
                    let _e8313 = bitcast<i32>(_e8312);
                    let _e8314 = dot(_e8263, _e1295);
                    let _e8315 = dot(_e8267, _e1295);
                    let _e8316 = dot(_e8271, _e1295);
                    let _e8317 = vec3<f32>(_e8314, _e8315, _e8316);
                    let _e8323 = ((_e1303 + (_e1295 * _e8307.x)) + (_e1305 * _e8307.y));
                    let _e8338 = clamp(((((vec3<f32>((dot(_e8263, _e8323) + _e8252.w), (dot(_e8267, _e8323) + _e8257.w), (dot(_e8271, _e8323) + _e8262.w)) + _e8276) / max((_e8276 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e8302) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e8302 - vec3<f32>(1f, 1f, 1f)));
                    let _e8339 = vec3<i32>(_e8302);
                    let _e8343 = min(vec3<i32>(_e8338), max((_e8339 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e8345 = (_e8338 - vec3<f32>(_e8343));
                    let _e8346 = (0.488603f * _e8315);
                    let _e8347 = (0.488603f * _e8316);
                    let _e8348 = (0.488603f * _e8314);
                    let _e8349 = (1.092548f * _e8314);
                    let _e8350 = (_e8349 * _e8315);
                    let _e8352 = ((1.092548f * _e8315) * _e8316);
                    let _e8356 = (0.315392f * (((3f * _e8316) * _e8316) - 1f));
                    let _e8357 = (_e8349 * _e8316);
                    let _e8361 = (0.546274f * ((_e8314 * _e8314) - (_e8315 * _e8315)));
                    let _e8362 = (_e8339 - vec3<i32>(1i, 1i, 1i));
                    let _e8363 = min(_e8343, _e8362);
                    let _e8374 = (_e8313 + ((_e8363.x + (_e8339.x * (_e8363.y + (_e8339.y * _e8363.z)))) * 4i));
                    let _e8375 = (vec3<f32>(1f, 1f, 1f) - _e8345);
                    let _e8382 = ((((((vec3<f32>(_e8363) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8302) * _e8276) * 2f) - _e8276) - _e8275);
                    let _e8388 = (dot((_e8382 * inverseSqrt(max(dot(_e8382, _e8382), 0.0000000001f))), _e8317) + 1f);
                    let _e8391 = (_e8375.x * _e8375.y);
                    let _e8398 = (_e8374 + 3i);
                    let _e8402 = global_6.member[_e8398][1u];
                    let _e8407 = (((_e8391 * _e8375.z) * ((0.25f * (_e8388 * _e8388)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8402).y > 0.5f)));
                    let _e8410 = global_6.member[_e8374];
                    let _e8414 = global_6.member[(_e8374 + 1i)];
                    let _e8418 = global_6.member[(_e8374 + 2i)];
                    let _e8421 = global_6.member[_e8398];
                    let _e8423 = unpack2x16float(_e8410.x);
                    let _e8425 = unpack2x16float(_e8410.y);
                    let _e8427 = unpack2x16float(_e8410.z);
                    let _e8429 = unpack2x16float(_e8410.w);
                    let _e8431 = unpack2x16float(_e8414.x);
                    let _e8433 = unpack2x16float(_e8414.y);
                    let _e8435 = unpack2x16float(_e8414.z);
                    let _e8437 = unpack2x16float(_e8414.w);
                    let _e8439 = unpack2x16float(_e8418.x);
                    let _e8441 = unpack2x16float(_e8418.y);
                    let _e8443 = unpack2x16float(_e8418.z);
                    let _e8445 = unpack2x16float(_e8418.w);
                    let _e8447 = unpack2x16float(_e8421.x);
                    let _e8503 = ((((((((((vec3<f32>(_e8423.x, _e8423.y, _e8425.x) * 0.282095f) + (vec3<f32>(_e8425.y, _e8427.x, _e8427.y) * _e8346)) + (vec3<f32>(_e8429.x, _e8429.y, _e8431.x) * _e8347)) + (vec3<f32>(_e8431.y, _e8433.x, _e8433.y) * _e8348)) + (vec3<f32>(_e8435.x, _e8435.y, _e8437.x) * _e8350)) + (vec3<f32>(_e8437.y, _e8439.x, _e8439.y) * _e8352)) + (vec3<f32>(_e8441.x, _e8441.y, _e8443.x) * _e8356)) + (vec3<f32>(_e8443.y, _e8445.x, _e8445.y) * _e8357)) + (vec3<f32>(_e8447.x, _e8447.y, unpack2x16float(_e8421.y).x) * _e8361)) * _e8407);
                    let _e8509 = min((_e8343 + vec3<i32>(1i, 0i, 0i)), _e8362);
                    let _e8518 = (_e8313 + ((_e8509.x + (_e8339.x * (_e8509.y + (_e8339.y * _e8509.z)))) * 4i));
                    let _e8525 = ((((((vec3<f32>(_e8509) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8302) * _e8276) * 2f) - _e8276) - _e8275);
                    let _e8531 = (dot((_e8525 * inverseSqrt(max(dot(_e8525, _e8525), 0.0000000001f))), _e8317) + 1f);
                    let _e8533 = (_e8345.x * _e8375.y);
                    let _e8539 = (_e8518 + 3i);
                    let _e8543 = global_6.member[_e8539][1u];
                    let _e8548 = (((_e8533 * _e8375.z) * ((0.25f * (_e8531 * _e8531)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8543).y > 0.5f)));
                    let _e8551 = global_6.member[_e8518];
                    let _e8555 = global_6.member[(_e8518 + 1i)];
                    let _e8559 = global_6.member[(_e8518 + 2i)];
                    let _e8562 = global_6.member[_e8539];
                    let _e8564 = unpack2x16float(_e8551.x);
                    let _e8566 = unpack2x16float(_e8551.y);
                    let _e8568 = unpack2x16float(_e8551.z);
                    let _e8570 = unpack2x16float(_e8551.w);
                    let _e8572 = unpack2x16float(_e8555.x);
                    let _e8574 = unpack2x16float(_e8555.y);
                    let _e8576 = unpack2x16float(_e8555.z);
                    let _e8578 = unpack2x16float(_e8555.w);
                    let _e8580 = unpack2x16float(_e8559.x);
                    let _e8582 = unpack2x16float(_e8559.y);
                    let _e8584 = unpack2x16float(_e8559.z);
                    let _e8586 = unpack2x16float(_e8559.w);
                    let _e8588 = unpack2x16float(_e8562.x);
                    let _e8644 = ((((((((((vec3<f32>(_e8564.x, _e8564.y, _e8566.x) * 0.282095f) + (vec3<f32>(_e8566.y, _e8568.x, _e8568.y) * _e8346)) + (vec3<f32>(_e8570.x, _e8570.y, _e8572.x) * _e8347)) + (vec3<f32>(_e8572.y, _e8574.x, _e8574.y) * _e8348)) + (vec3<f32>(_e8576.x, _e8576.y, _e8578.x) * _e8350)) + (vec3<f32>(_e8578.y, _e8580.x, _e8580.y) * _e8352)) + (vec3<f32>(_e8582.x, _e8582.y, _e8584.x) * _e8356)) + (vec3<f32>(_e8584.y, _e8586.x, _e8586.y) * _e8357)) + (vec3<f32>(_e8588.x, _e8588.y, unpack2x16float(_e8562.y).x) * _e8361)) * _e8548);
                    let _e8651 = min((_e8343 + vec3<i32>(0i, 1i, 0i)), _e8362);
                    let _e8660 = (_e8313 + ((_e8651.x + (_e8339.x * (_e8651.y + (_e8339.y * _e8651.z)))) * 4i));
                    let _e8667 = ((((((vec3<f32>(_e8651) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8302) * _e8276) * 2f) - _e8276) - _e8275);
                    let _e8673 = (dot((_e8667 * inverseSqrt(max(dot(_e8667, _e8667), 0.0000000001f))), _e8317) + 1f);
                    let _e8675 = (_e8375.x * _e8345.y);
                    let _e8681 = (_e8660 + 3i);
                    let _e8685 = global_6.member[_e8681][1u];
                    let _e8690 = (((_e8675 * _e8375.z) * ((0.25f * (_e8673 * _e8673)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8685).y > 0.5f)));
                    let _e8693 = global_6.member[_e8660];
                    let _e8697 = global_6.member[(_e8660 + 1i)];
                    let _e8701 = global_6.member[(_e8660 + 2i)];
                    let _e8704 = global_6.member[_e8681];
                    let _e8706 = unpack2x16float(_e8693.x);
                    let _e8708 = unpack2x16float(_e8693.y);
                    let _e8710 = unpack2x16float(_e8693.z);
                    let _e8712 = unpack2x16float(_e8693.w);
                    let _e8714 = unpack2x16float(_e8697.x);
                    let _e8716 = unpack2x16float(_e8697.y);
                    let _e8718 = unpack2x16float(_e8697.z);
                    let _e8720 = unpack2x16float(_e8697.w);
                    let _e8722 = unpack2x16float(_e8701.x);
                    let _e8724 = unpack2x16float(_e8701.y);
                    let _e8726 = unpack2x16float(_e8701.z);
                    let _e8728 = unpack2x16float(_e8701.w);
                    let _e8730 = unpack2x16float(_e8704.x);
                    let _e8786 = ((((((((((vec3<f32>(_e8706.x, _e8706.y, _e8708.x) * 0.282095f) + (vec3<f32>(_e8708.y, _e8710.x, _e8710.y) * _e8346)) + (vec3<f32>(_e8712.x, _e8712.y, _e8714.x) * _e8347)) + (vec3<f32>(_e8714.y, _e8716.x, _e8716.y) * _e8348)) + (vec3<f32>(_e8718.x, _e8718.y, _e8720.x) * _e8350)) + (vec3<f32>(_e8720.y, _e8722.x, _e8722.y) * _e8352)) + (vec3<f32>(_e8724.x, _e8724.y, _e8726.x) * _e8356)) + (vec3<f32>(_e8726.y, _e8728.x, _e8728.y) * _e8357)) + (vec3<f32>(_e8730.x, _e8730.y, unpack2x16float(_e8704.y).x) * _e8361)) * _e8690);
                    let _e8793 = min((_e8343 + vec3<i32>(1i, 1i, 0i)), _e8362);
                    let _e8802 = (_e8313 + ((_e8793.x + (_e8339.x * (_e8793.y + (_e8339.y * _e8793.z)))) * 4i));
                    let _e8809 = ((((((vec3<f32>(_e8793) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8302) * _e8276) * 2f) - _e8276) - _e8275);
                    let _e8815 = (dot((_e8809 * inverseSqrt(max(dot(_e8809, _e8809), 0.0000000001f))), _e8317) + 1f);
                    let _e8816 = (_e8345.x * _e8345.y);
                    let _e8822 = (_e8802 + 3i);
                    let _e8826 = global_6.member[_e8822][1u];
                    let _e8831 = (((_e8816 * _e8375.z) * ((0.25f * (_e8815 * _e8815)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8826).y > 0.5f)));
                    let _e8834 = global_6.member[_e8802];
                    let _e8838 = global_6.member[(_e8802 + 1i)];
                    let _e8842 = global_6.member[(_e8802 + 2i)];
                    let _e8845 = global_6.member[_e8822];
                    let _e8847 = unpack2x16float(_e8834.x);
                    let _e8849 = unpack2x16float(_e8834.y);
                    let _e8851 = unpack2x16float(_e8834.z);
                    let _e8853 = unpack2x16float(_e8834.w);
                    let _e8855 = unpack2x16float(_e8838.x);
                    let _e8857 = unpack2x16float(_e8838.y);
                    let _e8859 = unpack2x16float(_e8838.z);
                    let _e8861 = unpack2x16float(_e8838.w);
                    let _e8863 = unpack2x16float(_e8842.x);
                    let _e8865 = unpack2x16float(_e8842.y);
                    let _e8867 = unpack2x16float(_e8842.z);
                    let _e8869 = unpack2x16float(_e8842.w);
                    let _e8871 = unpack2x16float(_e8845.x);
                    let _e8927 = ((((((((((vec3<f32>(_e8847.x, _e8847.y, _e8849.x) * 0.282095f) + (vec3<f32>(_e8849.y, _e8851.x, _e8851.y) * _e8346)) + (vec3<f32>(_e8853.x, _e8853.y, _e8855.x) * _e8347)) + (vec3<f32>(_e8855.y, _e8857.x, _e8857.y) * _e8348)) + (vec3<f32>(_e8859.x, _e8859.y, _e8861.x) * _e8350)) + (vec3<f32>(_e8861.y, _e8863.x, _e8863.y) * _e8352)) + (vec3<f32>(_e8865.x, _e8865.y, _e8867.x) * _e8356)) + (vec3<f32>(_e8867.y, _e8869.x, _e8869.y) * _e8357)) + (vec3<f32>(_e8871.x, _e8871.y, unpack2x16float(_e8845.y).x) * _e8361)) * _e8831);
                    let _e8934 = min((_e8343 + vec3<i32>(0i, 0i, 1i)), _e8362);
                    let _e8943 = (_e8313 + ((_e8934.x + (_e8339.x * (_e8934.y + (_e8339.y * _e8934.z)))) * 4i));
                    let _e8950 = ((((((vec3<f32>(_e8934) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8302) * _e8276) * 2f) - _e8276) - _e8275);
                    let _e8956 = (dot((_e8950 * inverseSqrt(max(dot(_e8950, _e8950), 0.0000000001f))), _e8317) + 1f);
                    let _e8963 = (_e8943 + 3i);
                    let _e8967 = global_6.member[_e8963][1u];
                    let _e8972 = (((_e8391 * _e8345.z) * ((0.25f * (_e8956 * _e8956)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8967).y > 0.5f)));
                    let _e8975 = global_6.member[_e8943];
                    let _e8979 = global_6.member[(_e8943 + 1i)];
                    let _e8983 = global_6.member[(_e8943 + 2i)];
                    let _e8986 = global_6.member[_e8963];
                    let _e8988 = unpack2x16float(_e8975.x);
                    let _e8990 = unpack2x16float(_e8975.y);
                    let _e8992 = unpack2x16float(_e8975.z);
                    let _e8994 = unpack2x16float(_e8975.w);
                    let _e8996 = unpack2x16float(_e8979.x);
                    let _e8998 = unpack2x16float(_e8979.y);
                    let _e9000 = unpack2x16float(_e8979.z);
                    let _e9002 = unpack2x16float(_e8979.w);
                    let _e9004 = unpack2x16float(_e8983.x);
                    let _e9006 = unpack2x16float(_e8983.y);
                    let _e9008 = unpack2x16float(_e8983.z);
                    let _e9010 = unpack2x16float(_e8983.w);
                    let _e9012 = unpack2x16float(_e8986.x);
                    let _e9068 = ((((((((((vec3<f32>(_e8988.x, _e8988.y, _e8990.x) * 0.282095f) + (vec3<f32>(_e8990.y, _e8992.x, _e8992.y) * _e8346)) + (vec3<f32>(_e8994.x, _e8994.y, _e8996.x) * _e8347)) + (vec3<f32>(_e8996.y, _e8998.x, _e8998.y) * _e8348)) + (vec3<f32>(_e9000.x, _e9000.y, _e9002.x) * _e8350)) + (vec3<f32>(_e9002.y, _e9004.x, _e9004.y) * _e8352)) + (vec3<f32>(_e9006.x, _e9006.y, _e9008.x) * _e8356)) + (vec3<f32>(_e9008.y, _e9010.x, _e9010.y) * _e8357)) + (vec3<f32>(_e9012.x, _e9012.y, unpack2x16float(_e8986.y).x) * _e8361)) * _e8972);
                    let _e9075 = min((_e8343 + vec3<i32>(1i, 0i, 1i)), _e8362);
                    let _e9084 = (_e8313 + ((_e9075.x + (_e8339.x * (_e9075.y + (_e8339.y * _e9075.z)))) * 4i));
                    let _e9091 = ((((((vec3<f32>(_e9075) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8302) * _e8276) * 2f) - _e8276) - _e8275);
                    let _e9097 = (dot((_e9091 * inverseSqrt(max(dot(_e9091, _e9091), 0.0000000001f))), _e8317) + 1f);
                    let _e9103 = (_e9084 + 3i);
                    let _e9107 = global_6.member[_e9103][1u];
                    let _e9112 = (((_e8533 * _e8345.z) * ((0.25f * (_e9097 * _e9097)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9107).y > 0.5f)));
                    let _e9115 = global_6.member[_e9084];
                    let _e9119 = global_6.member[(_e9084 + 1i)];
                    let _e9123 = global_6.member[(_e9084 + 2i)];
                    let _e9126 = global_6.member[_e9103];
                    let _e9128 = unpack2x16float(_e9115.x);
                    let _e9130 = unpack2x16float(_e9115.y);
                    let _e9132 = unpack2x16float(_e9115.z);
                    let _e9134 = unpack2x16float(_e9115.w);
                    let _e9136 = unpack2x16float(_e9119.x);
                    let _e9138 = unpack2x16float(_e9119.y);
                    let _e9140 = unpack2x16float(_e9119.z);
                    let _e9142 = unpack2x16float(_e9119.w);
                    let _e9144 = unpack2x16float(_e9123.x);
                    let _e9146 = unpack2x16float(_e9123.y);
                    let _e9148 = unpack2x16float(_e9123.z);
                    let _e9150 = unpack2x16float(_e9123.w);
                    let _e9152 = unpack2x16float(_e9126.x);
                    let _e9208 = ((((((((((vec3<f32>(_e9128.x, _e9128.y, _e9130.x) * 0.282095f) + (vec3<f32>(_e9130.y, _e9132.x, _e9132.y) * _e8346)) + (vec3<f32>(_e9134.x, _e9134.y, _e9136.x) * _e8347)) + (vec3<f32>(_e9136.y, _e9138.x, _e9138.y) * _e8348)) + (vec3<f32>(_e9140.x, _e9140.y, _e9142.x) * _e8350)) + (vec3<f32>(_e9142.y, _e9144.x, _e9144.y) * _e8352)) + (vec3<f32>(_e9146.x, _e9146.y, _e9148.x) * _e8356)) + (vec3<f32>(_e9148.y, _e9150.x, _e9150.y) * _e8357)) + (vec3<f32>(_e9152.x, _e9152.y, unpack2x16float(_e9126.y).x) * _e8361)) * _e9112);
                    let _e9215 = min((_e8343 + vec3<i32>(0i, 1i, 1i)), _e8362);
                    let _e9224 = (_e8313 + ((_e9215.x + (_e8339.x * (_e9215.y + (_e8339.y * _e9215.z)))) * 4i));
                    let _e9231 = ((((((vec3<f32>(_e9215) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8302) * _e8276) * 2f) - _e8276) - _e8275);
                    let _e9237 = (dot((_e9231 * inverseSqrt(max(dot(_e9231, _e9231), 0.0000000001f))), _e8317) + 1f);
                    let _e9243 = (_e9224 + 3i);
                    let _e9247 = global_6.member[_e9243][1u];
                    let _e9252 = (((_e8675 * _e8345.z) * ((0.25f * (_e9237 * _e9237)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9247).y > 0.5f)));
                    let _e9255 = global_6.member[_e9224];
                    let _e9259 = global_6.member[(_e9224 + 1i)];
                    let _e9263 = global_6.member[(_e9224 + 2i)];
                    let _e9266 = global_6.member[_e9243];
                    let _e9268 = unpack2x16float(_e9255.x);
                    let _e9270 = unpack2x16float(_e9255.y);
                    let _e9272 = unpack2x16float(_e9255.z);
                    let _e9274 = unpack2x16float(_e9255.w);
                    let _e9276 = unpack2x16float(_e9259.x);
                    let _e9278 = unpack2x16float(_e9259.y);
                    let _e9280 = unpack2x16float(_e9259.z);
                    let _e9282 = unpack2x16float(_e9259.w);
                    let _e9284 = unpack2x16float(_e9263.x);
                    let _e9286 = unpack2x16float(_e9263.y);
                    let _e9288 = unpack2x16float(_e9263.z);
                    let _e9290 = unpack2x16float(_e9263.w);
                    let _e9292 = unpack2x16float(_e9266.x);
                    let _e9348 = ((((((((((vec3<f32>(_e9268.x, _e9268.y, _e9270.x) * 0.282095f) + (vec3<f32>(_e9270.y, _e9272.x, _e9272.y) * _e8346)) + (vec3<f32>(_e9274.x, _e9274.y, _e9276.x) * _e8347)) + (vec3<f32>(_e9276.y, _e9278.x, _e9278.y) * _e8348)) + (vec3<f32>(_e9280.x, _e9280.y, _e9282.x) * _e8350)) + (vec3<f32>(_e9282.y, _e9284.x, _e9284.y) * _e8352)) + (vec3<f32>(_e9286.x, _e9286.y, _e9288.x) * _e8356)) + (vec3<f32>(_e9288.y, _e9290.x, _e9290.y) * _e8357)) + (vec3<f32>(_e9292.x, _e9292.y, unpack2x16float(_e9266.y).x) * _e8361)) * _e9252);
                    let _e9355 = min((_e8343 + vec3<i32>(1i, 1i, 1i)), _e8362);
                    let _e9364 = (_e8313 + ((_e9355.x + (_e8339.x * (_e9355.y + (_e8339.y * _e9355.z)))) * 4i));
                    let _e9371 = ((((((vec3<f32>(_e9355) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8302) * _e8276) * 2f) - _e8276) - _e8275);
                    let _e9377 = (dot((_e9371 * inverseSqrt(max(dot(_e9371, _e9371), 0.0000000001f))), _e8317) + 1f);
                    let _e9383 = (_e9364 + 3i);
                    let _e9387 = global_6.member[_e9383][1u];
                    let _e9392 = (((_e8816 * _e8345.z) * ((0.25f * (_e9377 * _e9377)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9387).y > 0.5f)));
                    let _e9395 = global_6.member[_e9364];
                    let _e9399 = global_6.member[(_e9364 + 1i)];
                    let _e9403 = global_6.member[(_e9364 + 2i)];
                    let _e9406 = global_6.member[_e9383];
                    let _e9408 = unpack2x16float(_e9395.x);
                    let _e9410 = unpack2x16float(_e9395.y);
                    let _e9412 = unpack2x16float(_e9395.z);
                    let _e9414 = unpack2x16float(_e9395.w);
                    let _e9416 = unpack2x16float(_e9399.x);
                    let _e9418 = unpack2x16float(_e9399.y);
                    let _e9420 = unpack2x16float(_e9399.z);
                    let _e9422 = unpack2x16float(_e9399.w);
                    let _e9424 = unpack2x16float(_e9403.x);
                    let _e9426 = unpack2x16float(_e9403.y);
                    let _e9428 = unpack2x16float(_e9403.z);
                    let _e9430 = unpack2x16float(_e9403.w);
                    let _e9432 = unpack2x16float(_e9406.x);
                    let _e9488 = ((((((((((vec3<f32>(_e9408.x, _e9408.y, _e9410.x) * 0.282095f) + (vec3<f32>(_e9410.y, _e9412.x, _e9412.y) * _e8346)) + (vec3<f32>(_e9414.x, _e9414.y, _e9416.x) * _e8347)) + (vec3<f32>(_e9416.y, _e9418.x, _e9418.y) * _e8348)) + (vec3<f32>(_e9420.x, _e9420.y, _e9422.x) * _e8350)) + (vec3<f32>(_e9422.y, _e9424.x, _e9424.y) * _e8352)) + (vec3<f32>(_e9426.x, _e9426.y, _e9428.x) * _e8356)) + (vec3<f32>(_e9428.y, _e9430.x, _e9430.y) * _e8357)) + (vec3<f32>(_e9432.x, _e9432.y, unpack2x16float(_e9406.y).x) * _e8361)) * _e9392);
                    let _e9493 = (((((((vec4<f32>(_e8503.x, _e8503.y, _e8503.z, _e8407) + vec4<f32>(_e8644.x, _e8644.y, _e8644.z, _e8548)) + vec4<f32>(_e8786.x, _e8786.y, _e8786.z, _e8690)) + vec4<f32>(_e8927.x, _e8927.y, _e8927.z, _e8831)) + vec4<f32>(_e9068.x, _e9068.y, _e9068.z, _e8972)) + vec4<f32>(_e9208.x, _e9208.y, _e9208.z, _e9112)) + vec4<f32>(_e9348.x, _e9348.y, _e9348.z, _e9252)) + vec4<f32>(_e9488.x, _e9488.y, _e9488.z, _e9392));
                    phi_28957_ = _e8238;
                    if (_e9493.w > 0.00001f) {
                        phi_28957_ = mix(_e8238, ((max(_e9493.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e9493.w)) * _e8307.z), vec3(_e8295));
                    }
                    let _e9505 = phi_28957_;
                    phi_28956_ = _e9505;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9507 = phi_28956_;
                    phi_28457_ = _e9507;
                    phi_28456_ = (_e8240 + 1i);
                }
            }
            let _e9988 = local_123;
            phi_28458_ = _e9988;
        }
        let _e9510 = phi_28458_;
        phi_28493_ = (_e9510 * _e2184);
    }
    let _e9513 = phi_28493_;
    let _e9516 = global.member_33[3u];
    phi_28494_ = _e9513;
    if (_e9516 > 0.5f) {
        phi_28494_ = (_e9513 / (vec3<f32>(1f, 1f, 1f) + _e9513));
    }
    let _e9521 = phi_28494_;
    global_33 = vec4<f32>(_e9521.x, _e9521.y, _e9521.z, _e500);
    let _e9526 = global_35;
    let _e9527 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e9527.w <= 0f) {
                phi_28692_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_28692_ = (((_e9527.xy / vec2(_e9527.w)) - (_e9526.xy / vec2(_e9526.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e9541 = phi_28692_;
    global_34 = _e9541;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @builtin(front_facing) param_10: bool, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_12 = param_1;
    global_13 = param_2;
    global_14 = param_3;
    global_15 = param_4;
    global_16 = param_5;
    global_17 = param_6;
    global_20 = param_7;
    global_26 = param_8;
    global_28 = param_9;
    global_29 = param_10;
    global_30 = param_11;
    global_35 = param_12;
    global_36 = param_13;
    function_();
    let _e30 = global_33;
    let _e31 = global_34;
    return FragmentOutput(_e30, _e31);
}
