// Generated from mesh_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 2a2b36336b3852a4
// glsl-fnv1a64: cb0126831d9ecb2b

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
    var phi_26057_: vec2<f32>;
    var phi_26058_: vec2<f32>;
    var phi_26059_: vec2<f32>;
    var phi_26060_: vec2<f32>;
    var phi_26061_: vec2<f32>;
    var phi_26062_: vec2<f32>;
    var phi_26063_: vec2<f32>;
    var phi_26064_: vec2<f32>;
    var phi_26065_: vec2<f32>;
    var phi_26066_: vec4<f32>;
    var phi_26067_: vec4<f32>;
    var phi_26068_: vec4<f32>;
    var phi_26239_: vec4<f32>;
    var phi_26217_: vec2<f32>;
    var phi_26190_: vec4<f32>;
    var phi_26170_: vec2<f32>;
    var phi_26145_: vec4<f32>;
    var phi_26126_: vec2<f32>;
    var phi_26107_: vec3<f32>;
    var phi_26087_: vec3<f32>;
    var phi_26069_: vec4<f32>;
    var phi_26072_: vec3<f32>;
    var phi_26070_: f32;
    var local_27: vec3<f32>;
    var phi_27107_: vec2<f32>;
    var phi_27033_: f32;
    var phi_26444_: vec3<f32>;
    var phi_26075_: vec3<f32>;
    var phi_26102_: vec3<f32>;
    var phi_26916_: vec4<f32>;
    var phi_26084_: vec3<f32>;
    var phi_26076_: vec3<f32>;
    var phi_26157_: vec2<f32>;
    var phi_26158_: vec3<f32>;
    var phi_26208_: vec3<f32>;
    var phi_26201_: vec2<f32>;
    var phi_26202_: vec3<f32>;
    var phi_26257_: vec3<f32>;
    var phi_26250_: vec2<f32>;
    var phi_26251_: vec3<f32>;
    var phi_26258_: vec3<f32>;
    var phi_26078_: vec2<f32>;
    var phi_26079_: vec3<f32>;
    var phi_26264_: vec3<f32>;
    var phi_26263_: vec3<f32>;
    var phi_26262_: vec3<f32>;
    var phi_26259_: f32;
    var phi_5343_: bool;
    var phi_26374_: vec3<f32>;
    var phi_26265_: i32;
    var phi_8093_: bool;
    var local_28: i32;
    var local_29: i32;
    var phi_26267_: f32;
    var local_30: i32;
    var local_31: i32;
    var phi_8283_: bool;
    var phi_8290_: bool;
    var phi_8297_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var local_35: f32;
    var phi_26284_: vec2<f32>;
    var phi_26282_: f32;
    var phi_26281_: f32;
    var phi_26280_: i32;
    var local_36: f32;
    var local_37: f32;
    var phi_26272_: f32;
    var phi_26269_: i32;
    var phi_26278_: f32;
    var phi_26275_: i32;
    var local_38: f32;
    var phi_26279_: f32;
    var phi_26283_: f32;
    var phi_26285_: f32;
    var local_39: i32;
    var local_40: i32;
    var local_41: i32;
    var local_42: bool;
    var phi_26296_: f32;
    var phi_8769_: bool;
    var phi_8776_: bool;
    var phi_8783_: bool;
    var local_43: f32;
    var phi_26314_: vec2<f32>;
    var phi_26312_: f32;
    var phi_26311_: f32;
    var phi_26310_: i32;
    var local_44: f32;
    var local_45: f32;
    var phi_26302_: f32;
    var phi_26299_: i32;
    var phi_26308_: f32;
    var phi_26305_: i32;
    var local_46: f32;
    var phi_26309_: f32;
    var phi_26313_: f32;
    var phi_26315_: f32;
    var phi_26341_: f32;
    var phi_26338_: vec3<f32>;
    var phi_26340_: f32;
    var phi_26337_: vec3<f32>;
    var phi_26343_: vec3<f32>;
    var phi_26342_: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_26403_: f32;
    var phi_26402_: f32;
    var phi_26401_: f32;
    var phi_26400_: i32;
    var phi_26410_: f32;
    var phi_26418_: f32;
    var phi_26414_: f32;
    var phi_26409_: f32;
    var phi_26405_: i32;
    var phi_28636_: f32;
    var phi_9272_: bool;
    var phi_9280_: bool;
    var local_49: f32;
    var phi_28640_: f32;
    var phi_28648_: f32;
    var phi_28647_: f32;
    var phi_28645_: f32;
    var phi_28637_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var phi_26404_: f32;
    var phi_26423_: f32;
    var phi_27227_: f32;
    var phi_27226_: f32;
    var phi_27174_: vec3<f32>;
    var phi_26756_: vec4<f32>;
    var phi_26860_: vec4<f32>;
    var phi_26861_: vec4<f32>;
    var phi_26862_: vec4<f32>;
    var phi_26863_: f32;
    var phi_26888_: vec4<f32>;
    var phi_26900_: vec4<f32>;
    var phi_26901_: vec4<f32>;
    var phi_26902_: vec4<f32>;
    var phi_26970_: f32;
    var phi_27329_: f32;
    var phi_28138_: vec3<f32>;
    var phi_28137_: i32;
    var local_54: vec3<f32>;
    var phi_28139_: vec3<f32>;
    var phi_28149_: vec3<f32>;
    var phi_28148_: i32;
    var phi_28629_: f32;
    var phi_28706_: vec3<f32>;
    var phi_28705_: vec3<f32>;
    var local_55: vec3<f32>;
    var phi_28298_: vec3<f32>;
    var phi_28268_: vec3<f32>;
    var phi_28161_: f32;
    var phi_28158_: vec3<f32>;
    var phi_28155_: f32;
    var phi_28154_: f32;
    var phi_28153_: i32;
    var phi_28735_: f32;
    var phi_28732_: vec3<f32>;
    var phi_28733_: f32;
    var phi_28730_: vec3<f32>;
    var phi_28721_: f32;
    var phi_28716_: f32;
    var local_56: f32;
    var local_57: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: vec3<f32>;
    var local_63: f32;
    var local_64: f32;
    var phi_28246_: f32;
    var phi_28227_: vec3<f32>;
    var phi_28218_: f32;
    var phi_28195_: bool;
    var phi_28278_: vec3<f32>;
    var phi_28279_: vec3<f32>;
    var phi_28311_: vec3<f32>;
    var phi_28312_: vec3<f32>;
    var phi_28308_: u32;
    var phi_13158_: bool;
    var phi_13165_: bool;
    var phi_13172_: bool;
    var phi_13179_: bool;
    var phi_28522_: vec2<f32>;
    var phi_28520_: f32;
    var phi_28519_: f32;
    var phi_28518_: i32;
    var local_65: f32;
    var local_66: f32;
    var phi_28510_: f32;
    var phi_28507_: i32;
    var phi_28516_: f32;
    var phi_28513_: i32;
    var local_67: f32;
    var phi_28517_: f32;
    var phi_28521_: f32;
    var phi_13251_: bool;
    var phi_28490_: i32;
    var phi_28489_: i32;
    var phi_28487_: f32;
    var phi_28506_: vec2<f32>;
    var phi_28504_: f32;
    var phi_28503_: f32;
    var phi_28502_: i32;
    var local_68: f32;
    var local_69: f32;
    var phi_28494_: f32;
    var phi_28491_: i32;
    var phi_28500_: f32;
    var phi_28497_: i32;
    var local_70: f32;
    var phi_28501_: f32;
    var phi_28505_: f32;
    var phi_28523_: f32;
    var phi_28586_: vec3<f32>;
    var phi_28310_: vec3<f32>;
    var phi_27000_: vec4<f32>;
    var phi_27014_: vec4<f32>;
    var phi_27015_: vec4<f32>;
    var phi_27016_: vec4<f32>;
    var phi_27183_: f32;
    var phi_27165_: f32;
    var phi_27211_: vec3<f32>;
    var phi_27210_: vec3<f32>;
    var phi_27215_: f32;
    var phi_27214_: f32;
    var phi_27343_: vec3<f32>;
    var phi_27247_: vec3<f32>;
    var phi_27246_: i32;
    var local_71: vec3<f32>;
    var phi_27250_: i32;
    var phi_27251_: i32;
    var phi_27257_: i32;
    var phi_27258_: i32;
    var phi_27301_: vec3<f32>;
    var phi_27289_: vec2<f32>;
    var phi_27265_: vec3<f32>;
    var phi_5916_: bool;
    var phi_27285_: f32;
    var phi_27284_: vec3<f32>;
    var phi_27283_: i32;
    var local_72: vec3<f32>;
    var local_73: f32;
    var phi_27286_: vec3<f32>;
    var phi_27310_: vec3<f32>;
    var phi_27350_: vec3<f32>;
    var phi_27349_: i32;
    var phi_28132_: f32;
    var phi_28650_: vec3<f32>;
    var phi_28649_: vec3<f32>;
    var phi_27351_: vec3<f32>;
    var phi_27374_: i32;
    var phi_27375_: i32;
    var phi_27381_: i32;
    var phi_27382_: i32;
    var phi_27388_: vec3<f32>;
    var phi_27470_: vec3<f32>;
    var phi_27404_: f32;
    var phi_27403_: i32;
    var phi_27405_: f32;
    var phi_27406_: vec3<f32>;
    var phi_27407_: vec3<f32>;
    var phi_27408_: i32;
    var phi_27409_: i32;
    var phi_27415_: vec2<u32>;
    var phi_27417_: vec2<u32>;
    var phi_27420_: vec2<u32>;
    var phi_27421_: vec2<u32>;
    var phi_27422_: i32;
    var phi_27423_: i32;
    var phi_27429_: vec2<u32>;
    var phi_27431_: vec2<u32>;
    var phi_27434_: vec2<u32>;
    var phi_27435_: vec2<u32>;
    var phi_28664_: vec3<f32>;
    var phi_28663_: f32;
    var local_74: f32;
    var local_75: vec3<f32>;
    var phi_6038_: bool;
    var phi_27545_: f32;
    var phi_27544_: vec3<f32>;
    var phi_27543_: i32;
    var local_76: vec3<f32>;
    var local_77: f32;
    var phi_27546_: vec3<f32>;
    var phi_27580_: vec3<f32>;
    var phi_27579_: vec3<f32>;
    var phi_27893_: vec3<f32>;
    var phi_27838_: vec3<f32>;
    var phi_27785_: vec3<f32>;
    var phi_27698_: vec3<f32>;
    var phi_27693_: vec3<f32>;
    var phi_27691_: vec2<f32>;
    var phi_27689_: f32;
    var phi_27686_: vec3<f32>;
    var phi_27684_: vec3<f32>;
    var phi_27683_: f32;
    var phi_27682_: f32;
    var phi_27681_: i32;
    var phi_27703_: vec3<f32>;
    var phi_28687_: vec3<f32>;
    var phi_28693_: f32;
    var phi_28690_: vec3<f32>;
    var phi_28699_: vec3<f32>;
    var phi_28697_: vec3<f32>;
    var phi_28695_: vec2<f32>;
    var phi_28698_: vec3<f32>;
    var phi_28696_: vec3<f32>;
    var phi_28694_: vec2<f32>;
    var phi_28691_: f32;
    var phi_28688_: vec3<f32>;
    var phi_28684_: vec3<f32>;
    var phi_28679_: f32;
    var phi_28674_: f32;
    var local_78: f32;
    var local_79: f32;
    var local_80: f32;
    var local_81: vec3<f32>;
    var local_82: vec3<f32>;
    var local_83: vec3<f32>;
    var phi_27773_: vec3<f32>;
    var local_84: f32;
    var local_85: f32;
    var local_86: f32;
    var local_87: vec3<f32>;
    var local_88: f32;
    var local_89: f32;
    var local_90: vec2<f32>;
    var local_91: vec3<f32>;
    var phi_27694_: vec3<f32>;
    var local_92: vec2<f32>;
    var local_93: vec3<f32>;
    var phi_27699_: vec3<f32>;
    var local_94: f32;
    var local_95: f32;
    var local_96: vec2<f32>;
    var phi_27774_: f32;
    var phi_27764_: vec3<f32>;
    var phi_27755_: vec3<f32>;
    var phi_27746_: f32;
    var phi_27738_: vec3<f32>;
    var phi_27731_: vec3<f32>;
    var phi_27724_: vec2<f32>;
    var phi_27723_: bool;
    var phi_27795_: vec3<f32>;
    var phi_27796_: vec3<f32>;
    var local_97: bool;
    var phi_27865_: vec3<f32>;
    var local_98: i32;
    var phi_27866_: vec3<f32>;
    var phi_28090_: vec3<f32>;
    var phi_28089_: vec3<f32>;
    var phi_27903_: u32;
    var phi_20099_: bool;
    var phi_20106_: bool;
    var phi_20113_: bool;
    var phi_20120_: bool;
    var phi_27939_: vec2<f32>;
    var phi_27937_: f32;
    var phi_27936_: f32;
    var phi_27935_: i32;
    var local_99: f32;
    var local_100: f32;
    var phi_27927_: f32;
    var phi_27924_: i32;
    var phi_27933_: f32;
    var phi_27930_: i32;
    var local_101: f32;
    var phi_27934_: f32;
    var phi_27938_: f32;
    var phi_20192_: bool;
    var phi_27907_: i32;
    var phi_27906_: i32;
    var phi_27904_: f32;
    var phi_27923_: vec2<f32>;
    var phi_27921_: f32;
    var phi_27920_: f32;
    var phi_27919_: i32;
    var local_102: f32;
    var local_103: f32;
    var phi_27911_: f32;
    var phi_27908_: i32;
    var phi_27917_: f32;
    var phi_27914_: i32;
    var local_104: f32;
    var phi_27918_: f32;
    var phi_27922_: f32;
    var phi_27940_: f32;
    var phi_28087_: vec3<f32>;
    var phi_28313_: vec3<f32>;
    var phi_28309_: vec3<f32>;
    var phi_28412_: f32;
    var phi_28415_: f32;
    var phi_28438_: vec3<f32>;
    var phi_28437_: i32;
    var local_105: vec3<f32>;
    var phi_28439_: vec3<f32>;
    var phi_28443_: vec3<f32>;
    var phi_28442_: i32;
    var phi_28482_: f32;
    var phi_28746_: vec3<f32>;
    var phi_28745_: vec3<f32>;
    var phi_28444_: vec3<f32>;
    var phi_28479_: vec3<f32>;
    var phi_28480_: vec3<f32>;
    var phi_28481_: vec2<f32>;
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
            phi_26057_ = _e353.yz;
        } else {
            phi_26057_ = vec2<f32>(_e353.z, -(_e353.y));
        }
        let _e370 = phi_26057_;
        let _e371 = (_e370 + _e360);
        let _e372 = (_e330 > 1.5f);
        if _e372 {
            phi_26058_ = _e353.zx;
        } else {
            phi_26058_ = _e353.xz;
        }
        let _e376 = phi_26058_;
        let _e377 = (_e376 + _e360);
        if _e363 {
            phi_26059_ = _e353.yx;
        } else {
            phi_26059_ = vec2<f32>(_e353.x, -(_e353.y));
        }
        let _e384 = phi_26059_;
        let _e385 = (_e384 + _e360);
        if _e363 {
            phi_26060_ = _e355.yz;
        } else {
            phi_26060_ = vec2<f32>(_e355.z, -(_e355.y));
        }
        let _e392 = phi_26060_;
        if _e363 {
            phi_26061_ = _e357.yz;
        } else {
            phi_26061_ = vec2<f32>(_e357.z, -(_e357.y));
        }
        let _e399 = phi_26061_;
        let _e404 = vec4<f32>(_e392.x, _e392.y, _e399.x, _e399.y);
        if _e372 {
            phi_26062_ = _e355.zx;
        } else {
            phi_26062_ = _e355.xz;
        }
        let _e408 = phi_26062_;
        if _e372 {
            phi_26063_ = _e357.zx;
        } else {
            phi_26063_ = _e357.xz;
        }
        let _e412 = phi_26063_;
        let _e417 = vec4<f32>(_e408.x, _e408.y, _e412.x, _e412.y);
        if _e363 {
            phi_26064_ = _e355.yx;
        } else {
            phi_26064_ = vec2<f32>(_e355.x, -(_e355.y));
        }
        let _e424 = phi_26064_;
        if _e363 {
            phi_26065_ = _e357.yx;
        } else {
            phi_26065_ = vec2<f32>(_e357.x, -(_e357.y));
        }
        let _e431 = phi_26065_;
        let _e436 = vec4<f32>(_e424.x, _e424.y, _e431.x, _e431.y);
        phi_26066_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e351.x > 0f) {
            let _e441 = textureSampleGrad(global_27, global_8, _e371, _e404.xy, _e404.zw);
            phi_26066_ = (_e441 * _e351.x);
        }
        let _e444 = phi_26066_;
        phi_26067_ = _e444;
        if (_e351.y > 0f) {
            let _e449 = textureSampleGrad(global_27, global_8, _e377, _e417.xy, _e417.zw);
            phi_26067_ = (_e444 + (_e449 * _e351.y));
        }
        let _e453 = phi_26067_;
        phi_26068_ = _e453;
        if (_e351.z > 0f) {
            let _e458 = textureSampleGrad(global_27, global_8, _e385, _e436.xy, _e436.zw);
            phi_26068_ = (_e453 + (_e458 * _e351.z));
        }
        let _e462 = phi_26068_;
        phi_26239_ = _e436;
        phi_26217_ = _e385;
        phi_26190_ = _e417;
        phi_26170_ = _e377;
        phi_26145_ = _e404;
        phi_26126_ = _e371;
        phi_26107_ = _e351;
        phi_26087_ = _e339;
        phi_26069_ = _e462;
    } else {
        let _e463 = textureSample(global_27, global_8, _e323);
        phi_26239_ = vec4<f32>();
        phi_26217_ = vec2<f32>();
        phi_26190_ = vec4<f32>();
        phi_26170_ = vec2<f32>();
        phi_26145_ = vec4<f32>();
        phi_26126_ = vec2<f32>();
        phi_26107_ = vec3<f32>();
        phi_26087_ = vec3<f32>();
        phi_26069_ = _e463;
    }
    let _e465 = phi_26239_;
    let _e467 = phi_26217_;
    let _e469 = phi_26190_;
    let _e471 = phi_26170_;
    let _e473 = phi_26145_;
    let _e475 = phi_26126_;
    let _e477 = phi_26107_;
    let _e479 = phi_26087_;
    let _e481 = phi_26069_;
    let _e482 = global_28;
    let _e483 = _e482.xyz;
    let _e485 = global_11.member;
    let _e488 = _e481.xyz;
    let _e489 = ((_e483 * _e485.xyz) * _e488);
    let _e491 = global_28[3u];
    let _e494 = global_11.member[3u];
    let _e500 = global_11.member_1[0u];
    phi_26072_ = _e489;
    if (_e500 > 0.5f) {
        let _e502 = global_20;
        let _e505 = floor((_e502.xz * vec2<f32>(0.5f, 0.5f)));
        let _e509 = abs((_e505.x + _e505.y));
        phi_26072_ = (_e489 * select(0.75f, 1f, ((_e509 - (floor((_e509 / 2f)) * 2f)) < 0.5f)));
    }
    let _e518 = phi_26072_;
    let _e521 = global_11.member_3[3u];
    phi_27107_ = vec2<f32>(0f, 0f);
    phi_27033_ = 0f;
    phi_26444_ = _e518;
    if (_e521 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e526 = global_11.member_2[3u];
                let _e528 = vec4<f32>(_e526, _e521, 0f, 0f).xyy;
                let _e530 = floor((_e528 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e532 = (_e528 - (_e530 * 65536f));
                let _e534 = floor((_e532 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e536 = (_e532 - (_e534 * 256f));
                let _e548 = (_e530.y - 128f);
                let _e555 = (floor((_e548 * 0.03125f)) * 0.33333334f);
                let _e559 = global_12;
                let _e560 = normalize(_e559);
                let _e561 = global_13;
                let _e562 = _e561.xyz;
                let _e563 = dot(_e560, _e562);
                let _e569 = ((_e563 / max(length((_e562 - (_e560 * _e563))), 0.000001f)) * 25.5f);
                local_27 = ((vec3<f32>(_e536.x, _e534.x, _e530.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_106 = (vec2<f32>(_e536.y, _e534.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e569) < -2f) {
                    phi_26070_ = 0f;
                    break;
                }
                let _e572 = global_14;
                let _e573 = (_e572 * (4f * exp2(((_e548 - (floor((_e548 / 32f)) * 32f)) * 0.33333334f))));
                let _e574 = floor(_e573);
                let _e575 = (_e573 - _e574);
                let _e579 = ((_e575 * _e575) * (vec3<f32>(3f, 3f, 3f) - (_e575 * 2f)));
                let _e581 = bitcast<vec3<u32>>(vec3<i32>(_e574));
                let _e590 = ((((_e581.x * 1597334677u) ^ (_e581.y * 3812015801u)) ^ (_e581.z * 2798796415u)) * 1597334677u);
                let _e599 = bitcast<vec3<u32>>(vec3<i32>((_e574 + vec3<f32>(1f, 0f, 0f))));
                let _e608 = ((((_e599.x * 1597334677u) ^ (_e599.y * 3812015801u)) ^ (_e599.z * 2798796415u)) * 1597334677u);
                let _e619 = bitcast<vec3<u32>>(vec3<i32>((_e574 + vec3<f32>(0f, 1f, 0f))));
                let _e628 = ((((_e619.x * 1597334677u) ^ (_e619.y * 3812015801u)) ^ (_e619.z * 2798796415u)) * 1597334677u);
                let _e637 = bitcast<vec3<u32>>(vec3<i32>((_e574 + vec3<f32>(1f, 1f, 0f))));
                let _e646 = ((((_e637.x * 1597334677u) ^ (_e637.y * 3812015801u)) ^ (_e637.z * 2798796415u)) * 1597334677u);
                let _e658 = bitcast<vec3<u32>>(vec3<i32>((_e574 + vec3<f32>(0f, 0f, 1f))));
                let _e667 = ((((_e658.x * 1597334677u) ^ (_e658.y * 3812015801u)) ^ (_e658.z * 2798796415u)) * 1597334677u);
                let _e676 = bitcast<vec3<u32>>(vec3<i32>((_e574 + vec3<f32>(1f, 0f, 1f))));
                let _e685 = ((((_e676.x * 1597334677u) ^ (_e676.y * 3812015801u)) ^ (_e676.z * 2798796415u)) * 1597334677u);
                let _e695 = bitcast<vec3<u32>>(vec3<i32>((_e574 + vec3<f32>(0f, 1f, 1f))));
                let _e704 = ((((_e695.x * 1597334677u) ^ (_e695.y * 3812015801u)) ^ (_e695.z * 2798796415u)) * 1597334677u);
                let _e713 = bitcast<vec3<u32>>(vec3<i32>((_e574 + vec3<f32>(1f, 1f, 1f))));
                let _e722 = ((((_e713.x * 1597334677u) ^ (_e713.y * 3812015801u)) ^ (_e713.z * 2798796415u)) * 1597334677u);
                let _e735 = ((_e573 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e736 = floor(_e735);
                let _e737 = (_e735 - _e736);
                let _e741 = ((_e737 * _e737) * (vec3<f32>(3f, 3f, 3f) - (_e737 * 2f)));
                let _e743 = bitcast<vec3<u32>>(vec3<i32>(_e736));
                let _e752 = ((((_e743.x * 1597334677u) ^ (_e743.y * 3812015801u)) ^ (_e743.z * 2798796415u)) * 1597334677u);
                let _e761 = bitcast<vec3<u32>>(vec3<i32>((_e736 + vec3<f32>(1f, 0f, 0f))));
                let _e770 = ((((_e761.x * 1597334677u) ^ (_e761.y * 3812015801u)) ^ (_e761.z * 2798796415u)) * 1597334677u);
                let _e781 = bitcast<vec3<u32>>(vec3<i32>((_e736 + vec3<f32>(0f, 1f, 0f))));
                let _e790 = ((((_e781.x * 1597334677u) ^ (_e781.y * 3812015801u)) ^ (_e781.z * 2798796415u)) * 1597334677u);
                let _e799 = bitcast<vec3<u32>>(vec3<i32>((_e736 + vec3<f32>(1f, 1f, 0f))));
                let _e808 = ((((_e799.x * 1597334677u) ^ (_e799.y * 3812015801u)) ^ (_e799.z * 2798796415u)) * 1597334677u);
                let _e820 = bitcast<vec3<u32>>(vec3<i32>((_e736 + vec3<f32>(0f, 0f, 1f))));
                let _e829 = ((((_e820.x * 1597334677u) ^ (_e820.y * 3812015801u)) ^ (_e820.z * 2798796415u)) * 1597334677u);
                let _e838 = bitcast<vec3<u32>>(vec3<i32>((_e736 + vec3<f32>(1f, 0f, 1f))));
                let _e847 = ((((_e838.x * 1597334677u) ^ (_e838.y * 3812015801u)) ^ (_e838.z * 2798796415u)) * 1597334677u);
                let _e857 = bitcast<vec3<u32>>(vec3<i32>((_e736 + vec3<f32>(0f, 1f, 1f))));
                let _e866 = ((((_e857.x * 1597334677u) ^ (_e857.y * 3812015801u)) ^ (_e857.z * 2798796415u)) * 1597334677u);
                let _e875 = bitcast<vec3<u32>>(vec3<i32>((_e736 + vec3<f32>(1f, 1f, 1f))));
                let _e884 = ((((_e875.x * 1597334677u) ^ (_e875.y * 3812015801u)) ^ (_e875.z * 2798796415u)) * 1597334677u);
                let _e897 = mix(0.45f, 0.05f, _e555);
                phi_26070_ = smoothstep(-(_e897), _e897, ((_e569 + -24.45f) + ((((mix(mix(mix((f32(((_e590 ^ (_e590 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e608 ^ (_e608 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e579.x), mix((f32(((_e628 ^ (_e628 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e646 ^ (_e646 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e579.x), _e579.y), mix(mix((f32(((_e667 ^ (_e667 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e685 ^ (_e685 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e579.x), mix((f32(((_e704 ^ (_e704 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e722 ^ (_e722 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e579.x), _e579.y), _e579.z) * 0.65f) + (mix(mix(mix((f32(((_e752 ^ (_e752 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e770 ^ (_e770 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e741.x), mix((f32(((_e790 ^ (_e790 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e808 ^ (_e808 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e741.x), _e741.y), mix(mix((f32(((_e829 ^ (_e829 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e847 ^ (_e847 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e741.x), mix((f32(((_e866 ^ (_e866 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e884 ^ (_e884 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e741.x), _e741.y), _e741.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e555))));
                break;
            }
        }
        let _e906 = phi_26070_;
        let _e908 = local_27;
        let _e9565 = local_106;
        phi_27107_ = _e9565;
        phi_27033_ = _e906;
        phi_26444_ = mix(_e518, ((_e483 * _e908) * mix(vec3<f32>(1f, 1f, 1f), (_e488 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e906));
    }
    let _e916 = phi_27107_;
    let _e918 = phi_27033_;
    let _e920 = phi_26444_;
    let _e921 = global_12;
    let _e922 = normalize(_e921);
    let _e925 = global_11.member_6[3u];
    let _e926 = (_e925 < -0.5f);
    phi_26916_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_26084_ = _e479;
    phi_26076_ = _e922;
    if _e926 {
        let _e927 = textureSample(global_25, global_8, _e309);
        let _e928 = global_13;
        let _e929 = _e928.xyz;
        let _e932 = (_e929 - (_e922 * dot(_e922, _e929)));
        phi_26075_ = _e922;
        if (dot(_e932, _e932) > 0.000000000001f) {
            let _e935 = normalize(_e932);
            let _e938 = global_13[3u];
            phi_26075_ = normalize((((_e935 * ((_e927.x * 2f) - 1f)) + ((cross(_e922, _e935) * select(1f, -1f, (_e938 < 0f))) * ((_e927.y * 2f) - 1f))) + (_e922 * ((_e927.z * 2f) - 1f))));
        }
        let _e958 = phi_26075_;
        phi_26102_ = _e479;
        if _e327 {
            let _e959 = global_15;
            let _e960 = global_16;
            let _e961 = global_17;
            phi_26102_ = normalize((transpose(mat3x3<f32>(_e959, _e960, _e961)) * _e958));
        }
        let _e967 = phi_26102_;
        phi_26916_ = _e927;
        phi_26084_ = _e967;
        phi_26076_ = _e958;
    }
    let _e969 = phi_26916_;
    let _e971 = phi_26084_;
    let _e973 = phi_26076_;
    let _e976 = global_11.member_6[1u];
    let _e977 = (_e976 > 0.5f);
    if (_e977 && _e327) {
        let _e981 = global_11.member_7[1u];
        let _e984 = ((_e981 > 0.5f) && (_e981 < 1.5f));
        let _e986 = sign((_e971 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_26208_ = vec3<f32>(0f, 0f, 0f);
        if (_e477.x > 0f) {
            let _e989 = vec3(_e984);
            let _e990 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e989);
            let _e991 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e989);
            let _e993 = vec3<f32>(_e986.x, 0f, 0f);
            let _e996 = textureSampleGrad(global_18, global_8, _e475, _e473.xy, _e473.zw);
            let _e999 = global_11.member_6[2u];
            if (_e999 > 0.5f) {
                if (_e999 > 1.5f) {
                    phi_26157_ = _e996.xw;
                } else {
                    phi_26157_ = _e996.xy;
                }
                let _e1005 = phi_26157_;
                let _e1007 = ((_e1005 * 2f) - vec2<f32>(1f, 1f));
                phi_26158_ = vec3<f32>(_e1007.x, _e1007.y, sqrt(clamp((1f - dot(_e1007, _e1007)), 0f, 1f)));
            } else {
                phi_26158_ = ((_e996.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1019 = phi_26158_;
            let _e1022 = global_11.member_4[2u];
            let _e1024 = (_e1019.xy * _e1022);
            let _e1029 = vec3<f32>(_e1024.x, _e1019.y, _e1019.z);
            let _e1039 = (vec3<f32>(dot(_e971, _e990), dot(_e971, _e991), dot(_e971, _e993)) + vec3<f32>(0f, 0f, 1f));
            let _e1040 = (vec3<f32>(_e1029.x, _e1024.y, _e1029.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1046 = (((_e1039 * dot(_e1039, _e1040)) / vec3(_e1039.z)) - _e1040);
            phi_26208_ = ((((_e990 * _e1046.x) + (_e991 * _e1046.y)) + (_e993 * _e1046.z)) * _e477.x);
        }
        let _e1057 = phi_26208_;
        phi_26257_ = _e1057;
        if (_e477.y > 0f) {
            let _e1061 = vec3((_e981 > 1.5f));
            let _e1062 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1061);
            let _e1063 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1061);
            let _e1065 = vec3<f32>(0f, _e986.y, 0f);
            let _e1068 = textureSampleGrad(global_18, global_8, _e471, _e469.xy, _e469.zw);
            let _e1071 = global_11.member_6[2u];
            if (_e1071 > 0.5f) {
                if (_e1071 > 1.5f) {
                    phi_26201_ = _e1068.xw;
                } else {
                    phi_26201_ = _e1068.xy;
                }
                let _e1077 = phi_26201_;
                let _e1079 = ((_e1077 * 2f) - vec2<f32>(1f, 1f));
                phi_26202_ = vec3<f32>(_e1079.x, _e1079.y, sqrt(clamp((1f - dot(_e1079, _e1079)), 0f, 1f)));
            } else {
                phi_26202_ = ((_e1068.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1091 = phi_26202_;
            let _e1094 = global_11.member_4[2u];
            let _e1096 = (_e1091.xy * _e1094);
            let _e1101 = vec3<f32>(_e1096.x, _e1091.y, _e1091.z);
            let _e1111 = (vec3<f32>(dot(_e971, _e1062), dot(_e971, _e1063), dot(_e971, _e1065)) + vec3<f32>(0f, 0f, 1f));
            let _e1112 = (vec3<f32>(_e1101.x, _e1096.y, _e1101.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1118 = (((_e1111 * dot(_e1111, _e1112)) / vec3(_e1111.z)) - _e1112);
            phi_26257_ = (_e1057 + ((((_e1062 * _e1118.x) + (_e1063 * _e1118.y)) + (_e1065 * _e1118.z)) * _e477.y));
        }
        let _e1130 = phi_26257_;
        phi_26258_ = _e1130;
        if (_e477.z > 0f) {
            let _e1133 = vec3(_e984);
            let _e1134 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1133);
            let _e1135 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1133);
            let _e1137 = vec3<f32>(0f, 0f, _e986.z);
            let _e1140 = textureSampleGrad(global_18, global_8, _e467, _e465.xy, _e465.zw);
            let _e1143 = global_11.member_6[2u];
            if (_e1143 > 0.5f) {
                if (_e1143 > 1.5f) {
                    phi_26250_ = _e1140.xw;
                } else {
                    phi_26250_ = _e1140.xy;
                }
                let _e1149 = phi_26250_;
                let _e1151 = ((_e1149 * 2f) - vec2<f32>(1f, 1f));
                phi_26251_ = vec3<f32>(_e1151.x, _e1151.y, sqrt(clamp((1f - dot(_e1151, _e1151)), 0f, 1f)));
            } else {
                phi_26251_ = ((_e1140.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1163 = phi_26251_;
            let _e1166 = global_11.member_4[2u];
            let _e1168 = (_e1163.xy * _e1166);
            let _e1173 = vec3<f32>(_e1168.x, _e1163.y, _e1163.z);
            let _e1183 = (vec3<f32>(dot(_e971, _e1134), dot(_e971, _e1135), dot(_e971, _e1137)) + vec3<f32>(0f, 0f, 1f));
            let _e1184 = (vec3<f32>(_e1173.x, _e1168.y, _e1173.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1190 = (((_e1183 * dot(_e1183, _e1184)) / vec3(_e1183.z)) - _e1184);
            phi_26258_ = (_e1130 + ((((_e1134 * _e1190.x) + (_e1135 * _e1190.y)) + (_e1137 * _e1190.z)) * _e477.z));
        }
        let _e1202 = phi_26258_;
        let _e1203 = global_15;
        let _e1204 = global_16;
        let _e1205 = global_17;
        let _e1208 = cross(_e1203, _e1204);
        phi_26262_ = normalize(((mat3x3<f32>(cross(_e1204, _e1205), cross(_e1205, _e1203), _e1208) * _e1202) * select(1f, -1f, (dot(_e1208, _e1205) < 0f))));
    } else {
        phi_26263_ = _e973;
        if _e977 {
            let _e1216 = global_13;
            let _e1217 = _e1216.xyz;
            let _e1220 = (_e1217 - (_e973 * dot(_e973, _e1217)));
            phi_26264_ = _e973;
            if (dot(_e1220, _e1220) > 0.000000000001f) {
                let _e1223 = normalize(_e1220);
                let _e1226 = global_13[3u];
                let _e1230 = textureSample(global_18, global_8, _e323);
                let _e1233 = global_11.member_6[2u];
                if (_e1233 > 0.5f) {
                    if (_e1233 > 1.5f) {
                        phi_26078_ = _e1230.xw;
                    } else {
                        phi_26078_ = _e1230.xy;
                    }
                    let _e1239 = phi_26078_;
                    let _e1241 = ((_e1239 * 2f) - vec2<f32>(1f, 1f));
                    phi_26079_ = vec3<f32>(_e1241.x, _e1241.y, sqrt(clamp((1f - dot(_e1241, _e1241)), 0f, 1f)));
                } else {
                    phi_26079_ = ((_e1230.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1253 = phi_26079_;
                let _e1256 = global_11.member_4[2u];
                let _e1258 = (_e1253.xy * _e1256);
                phi_26264_ = normalize((((_e1223 * _e1258.x) + ((cross(_e973, _e1223) * select(1f, -1f, (_e1226 < 0f))) * _e1258.y)) + (_e973 * _e1253.z)));
            }
            let _e1269 = phi_26264_;
            phi_26263_ = _e1269;
        }
        let _e1271 = phi_26263_;
        phi_26262_ = _e1271;
    }
    let _e1273 = phi_26262_;
    let _e1276 = global_11.member_5[3u];
    let _e1277 = (_e1276 > 0.5f);
    if _e1277 {
        let _e1280 = global_11.member_1[2u];
        phi_26259_ = clamp(_e1280, 0f, 1f);
    } else {
        phi_26259_ = 0f;
    }
    let _e1283 = phi_26259_;
    phi_5343_ = _e1277;
    if _e1277 {
        let _e1284 = global_29;
        phi_5343_ = !(_e1284);
    }
    let _e1287 = phi_5343_;
    phi_26374_ = _e1273;
    if (_e1287 && (_e1283 <= 0f)) {
        phi_26374_ = -(_e1273);
    }
    let _e1292 = phi_26374_;
    let _e1294 = global.member_4;
    let _e1296 = normalize(_e1294.xyz);
    let _e1298 = global.member_6;
    let _e1299 = _e1298.xyz;
    let _e1300 = global_20;
    let _e1301 = (_e1299 - _e1300);
    let _e1302 = normalize(_e1301);
    let _e1304 = normalize((_e1296 + _e1302));
    let _e1305 = global_29;
    let _e1307 = (_e922 * select(-1f, 1f, _e1305));
    let _e1309 = global_30[0u];
    let _e1310 = (_e1309 > 0.5f);
    let _e1313 = global.member_5[3u];
    phi_27226_ = 1f;
    phi_27174_ = _e920;
    if ((_e1313 > 0.5f) && _e1310) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1319 = global.member_21[0u];
                let _e1320 = i32(_e1319);
                let _e1322 = global.member_20;
                let _e1327 = global.member_20[3u];
                let _e1328 = (dot(_e1322.xyz, _e1300) + _e1327);
                phi_26265_ = 0i;
                local_47 = _e1328;
                local_48 = _e1328;
                local_49 = _e1328;
                loop {
                    let _e1330 = phi_26265_;
                    local_28 = _e1330;
                    local_29 = _e1330;
                    local_30 = _e1330;
                    local_31 = _e1330;
                    local_32 = _e1330;
                    local_33 = _e1330;
                    local_34 = _e1330;
                    local_39 = _e1330;
                    local_40 = _e1330;
                    local_41 = _e1330;
                    let _e1332 = (_e1330 < (_e1320 - 1i));
                    phi_8093_ = _e1332;
                    if _e1332 {
                        let _e1335 = global.member_16[_e1330];
                        phi_8093_ = (_e1328 > _e1335);
                    }
                    let _e1338 = phi_8093_;
                    if _e1338 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_26265_ = (_e1330 + 1i);
                    }
                }
                let _e1342 = local_28;
                let _e1344 = global.member_16[_e1342];
                if (_e1328 > _e1344) {
                    phi_26343_ = vec3<f32>(1f, 1f, 1f);
                    phi_26342_ = 1f;
                    break;
                }
                let _e1346 = dot(_e1307, _e1296);
                let _e1350 = sqrt(max((1f - (_e1346 * _e1346)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1354 = global.member_25[2u];
                        let _e1355 = (_e1354 <= 0f);
                        local_35 = _e1354;
                        local_42 = _e1355;
                        local_43 = _e1354;
                        if _e1355 {
                            let _e1358 = global.member_22[2u];
                            phi_26267_ = _e1358;
                            break;
                        }
                        let _e1361 = global.member_14[0i];
                        let _e1364 = local_29;
                        let _e1366 = global.member_14[_e1364];
                        let _e1386 = global.member_25[3u];
                        phi_26267_ = max((_e1386 * (length(vec3<f32>(_e1366[0].x, _e1366[1].x, _e1366[2].x)) / length(vec3<f32>(_e1361[0].x, _e1361[1].x, _e1361[2].x)))), min(_e1386, 1f));
                        break;
                    }
                }
                let _e1391 = phi_26267_;
                let _e1394 = local_30;
                let _e1396 = global.member_18[_e1394];
                let _e1401 = (_e1300 + (_e1307 * (_e1396 * (1f + (_e1391 * _e1350)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1405 = local_31;
                        let _e1407 = global.member_14[_e1405];
                        let _e1412 = (_e1407 * vec4<f32>(_e1401.x, _e1401.y, _e1401.z, 1f));
                        let _e1414 = (_e1412.x < 0f);
                        phi_8283_ = _e1414;
                        if !(_e1414) {
                            phi_8283_ = (_e1412.x > 1f);
                        }
                        let _e1418 = phi_8283_;
                        phi_8290_ = _e1418;
                        if !(_e1418) {
                            phi_8290_ = (_e1412.y < 0f);
                        }
                        let _e1423 = phi_8290_;
                        phi_8297_ = _e1423;
                        if !(_e1423) {
                            phi_8297_ = (_e1412.y > 1f);
                        }
                        let _e1428 = phi_8297_;
                        if _e1428 {
                            phi_26285_ = 1f;
                            break;
                        }
                        let _e1430 = local_32;
                        let _e1434 = local_33;
                        let _e1440 = global.member_23;
                        let _e1441 = _e1440.xy;
                        let _e1442 = (vec2<f32>(f32((_e1430 & 1i)), f32((_e1434 >> bitcast<u32>(1i)))) * _e1441);
                        let _e1447 = local_34;
                        let _e1449 = global.member_19[_e1447];
                        let _e1450 = (min(_e1412.z, 1f) - _e1449);
                        let _e1453 = (_e1442 + (_e1412.xy * _e1441));
                        let _e1455 = global.member_22;
                        let _e1456 = _e1455.xy;
                        let _e1457 = (_e1456 * 0.5f);
                        let _e1458 = (_e1442 + _e1457);
                        let _e1460 = ((_e1442 + _e1441) - _e1457);
                        let _e1465 = vec4<f32>(_e1458.x, _e1458.y, _e1460.x, _e1460.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1468 = local_35;
                                let _e1469 = i32(_e1468);
                                if (_e1469 > 0i) {
                                    let _e1472 = global_3;
                                    let _e1476 = global.member_10[3u];
                                    let _e1484 = (fract((52.982918f * fract(dot((_e1472.xy + vec2((5.588238f * _e1476))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_26284_ = vec2<f32>(cos(_e1484), sin(_e1484));
                                    phi_26282_ = 0f;
                                    phi_26281_ = 0f;
                                    phi_26280_ = 0i;
                                    loop {
                                        let _e1491 = phi_26284_;
                                        let _e1493 = phi_26282_;
                                        let _e1495 = phi_26281_;
                                        let _e1497 = phi_26280_;
                                        local_36 = _e1495;
                                        local_37 = _e1493;
                                        if (_e1497 < _e1469) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1501 = ((f32(_e1497) + 0.5f) * (1f / f32(_e1469)));
                                            let _e1505 = (1f - (0.5f * _e1501));
                                            let _e1510 = clamp((_e1453 + ((_e1491 * sqrt(_e1501)) * (_e1456 * _e1391))), _e1465.xy, _e1465.zw);
                                            let _e1515 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1510.x, _e1510.y, _e1450).xy, _e1450);
                                            phi_26284_ = vec2<f32>(((_e1491.x * -0.7373688f) - (_e1491.y * 0.6754903f)), ((_e1491.x * 0.6754903f) + (_e1491.y * -0.7373688f)));
                                            phi_26282_ = (_e1493 + _e1505);
                                            phi_26281_ = (_e1495 + (_e1505 * _e1515));
                                            phi_26280_ = (_e1497 + 1i);
                                        }
                                    }
                                    let _e1530 = local_36;
                                    let _e1532 = local_37;
                                    phi_26283_ = (_e1530 / _e1532);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1537 = global.member_22[2u];
                                        let _e1538 = i32(_e1537);
                                        if (_e1538 <= 0i) {
                                            let _e1542 = clamp(_e1453, _e1465.xy, _e1465.zw);
                                            let _e1547 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1542.x, _e1542.y, _e1450).xy, _e1450);
                                            phi_26279_ = _e1547;
                                            break;
                                        }
                                        let _e1549 = ((_e1453 / _e1456) + vec2<f32>(0.5f, 0.5f));
                                        let _e1550 = floor(_e1549);
                                        let _e1551 = (_e1549 - _e1550);
                                        let _e1553 = (_e1538 == 1i);
                                        if _e1553 {
                                            let _e1554 = (_e1551 * 2f);
                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e1554);
                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e1554);
                                            let _e1560 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e1551) / _e1560) - vec2<f32>(1f, 1f));
                                            let _e1564 = local_23[1i];
                                            local_24[1i] = ((_e1551 / _e1564) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1568 = (_e1551 * 3f);
                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e1568);
                                            local_23[1i] = vec2<f32>(7f, 7f);
                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e1568);
                                            let _e1576 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e1551 * 2f)) / _e1576) - vec2<f32>(2f, 2f));
                                            let _e1581 = local_23[1i];
                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e1551) / _e1581);
                                            let _e1584 = local_23[2i];
                                            local_24[2i] = ((_e1551 / _e1584) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1589 = select(3i, 2i, _e1553);
                                        phi_26272_ = 0f;
                                        phi_26269_ = 0i;
                                        loop {
                                            let _e1591 = phi_26272_;
                                            let _e1593 = phi_26269_;
                                            local_38 = _e1591;
                                            if (_e1593 < _e1589) {
                                                phi_26278_ = _e1591;
                                                phi_26275_ = 0i;
                                                loop {
                                                    let _e1596 = phi_26278_;
                                                    let _e1598 = phi_26275_;
                                                    local_107 = _e1596;
                                                    if (_e1598 < _e1589) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1602 = local_24[_e1598][0u];
                                                        let _e1605 = local_24[_e1593][1u];
                                                        let _e1611 = clamp((_e1456 * ((_e1550 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1602, _e1605))), _e1465.xy, _e1465.zw);
                                                        let _e1614 = local_23[_e1598][0u];
                                                        let _e1617 = local_23[_e1593][1u];
                                                        let _e1623 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1611.x, _e1611.y, _e1450).xy, _e1450);
                                                        phi_26278_ = (_e1596 + ((_e1614 * _e1617) * _e1623));
                                                        phi_26275_ = (_e1598 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9612 = local_107;
                                                phi_26272_ = _e9612;
                                                phi_26269_ = (_e1593 + 1i);
                                            }
                                        }
                                        let _e1629 = local_38;
                                        phi_26279_ = (_e1629 * select(0.0069444445f, 0.0625f, _e1553));
                                        break;
                                    }
                                }
                                let _e1632 = phi_26279_;
                                phi_26283_ = _e1632;
                                break;
                            }
                        }
                        let _e1634 = phi_26283_;
                        phi_26285_ = _e1634;
                        break;
                    }
                }
                let _e1636 = phi_26285_;
                local_25 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1638 = local_39;
                let _e1640 = local_25[_e1638];
                let _e1643 = local_40;
                let _e1645 = global.member_17[_e1643];
                phi_26340_ = _e1636;
                phi_26337_ = _e1640;
                if (_e1328 > _e1645) {
                    let _e1649 = ((_e1328 - _e1645) / (_e1344 - _e1645));
                    let _e1651 = local_41;
                    let _e1652 = (_e1651 + 1i);
                    if (_e1652 < _e1320) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1656 = local_42;
                                if _e1656 {
                                    let _e1659 = global.member_22[2u];
                                    phi_26296_ = _e1659;
                                    break;
                                }
                                let _e1662 = global.member_14[0i];
                                let _e1665 = global.member_14[_e1652];
                                let _e1685 = global.member_25[3u];
                                phi_26296_ = max((_e1685 * (length(vec3<f32>(_e1665[0].x, _e1665[1].x, _e1665[2].x)) / length(vec3<f32>(_e1662[0].x, _e1662[1].x, _e1662[2].x)))), min(_e1685, 1f));
                                break;
                            }
                        }
                        let _e1690 = phi_26296_;
                        let _e1693 = global.member_18[_e1652];
                        let _e1698 = (_e1300 + (_e1307 * (_e1693 * (1f + (_e1690 * _e1350)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1702 = global.member_14[_e1652];
                                let _e1707 = (_e1702 * vec4<f32>(_e1698.x, _e1698.y, _e1698.z, 1f));
                                let _e1709 = (_e1707.x < 0f);
                                phi_8769_ = _e1709;
                                if !(_e1709) {
                                    phi_8769_ = (_e1707.x > 1f);
                                }
                                let _e1713 = phi_8769_;
                                phi_8776_ = _e1713;
                                if !(_e1713) {
                                    phi_8776_ = (_e1707.y < 0f);
                                }
                                let _e1718 = phi_8776_;
                                phi_8783_ = _e1718;
                                if !(_e1718) {
                                    phi_8783_ = (_e1707.y > 1f);
                                }
                                let _e1723 = phi_8783_;
                                if _e1723 {
                                    phi_26315_ = 1f;
                                    break;
                                }
                                let _e1731 = global.member_23;
                                let _e1732 = _e1731.xy;
                                let _e1733 = (vec2<f32>(f32((_e1652 & 1i)), f32((_e1652 >> bitcast<u32>(1i)))) * _e1732);
                                let _e1738 = global.member_19[_e1652];
                                let _e1739 = (min(_e1707.z, 1f) - _e1738);
                                let _e1742 = (_e1733 + (_e1707.xy * _e1732));
                                let _e1744 = global.member_22;
                                let _e1745 = _e1744.xy;
                                let _e1746 = (_e1745 * 0.5f);
                                let _e1747 = (_e1733 + _e1746);
                                let _e1749 = ((_e1733 + _e1732) - _e1746);
                                let _e1754 = vec4<f32>(_e1747.x, _e1747.y, _e1749.x, _e1749.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1757 = local_43;
                                        let _e1758 = i32(_e1757);
                                        if (_e1758 > 0i) {
                                            let _e1761 = global_3;
                                            let _e1765 = global.member_10[3u];
                                            let _e1773 = (fract((52.982918f * fract(dot((_e1761.xy + vec2((5.588238f * _e1765))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26314_ = vec2<f32>(cos(_e1773), sin(_e1773));
                                            phi_26312_ = 0f;
                                            phi_26311_ = 0f;
                                            phi_26310_ = 0i;
                                            loop {
                                                let _e1780 = phi_26314_;
                                                let _e1782 = phi_26312_;
                                                let _e1784 = phi_26311_;
                                                let _e1786 = phi_26310_;
                                                local_44 = _e1784;
                                                local_45 = _e1782;
                                                if (_e1786 < _e1758) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1790 = ((f32(_e1786) + 0.5f) * (1f / f32(_e1758)));
                                                    let _e1794 = (1f - (0.5f * _e1790));
                                                    let _e1799 = clamp((_e1742 + ((_e1780 * sqrt(_e1790)) * (_e1745 * _e1690))), _e1754.xy, _e1754.zw);
                                                    let _e1804 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1799.x, _e1799.y, _e1739).xy, _e1739);
                                                    phi_26314_ = vec2<f32>(((_e1780.x * -0.7373688f) - (_e1780.y * 0.6754903f)), ((_e1780.x * 0.6754903f) + (_e1780.y * -0.7373688f)));
                                                    phi_26312_ = (_e1782 + _e1794);
                                                    phi_26311_ = (_e1784 + (_e1794 * _e1804));
                                                    phi_26310_ = (_e1786 + 1i);
                                                }
                                            }
                                            let _e1819 = local_44;
                                            let _e1821 = local_45;
                                            phi_26313_ = (_e1819 / _e1821);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1826 = global.member_22[2u];
                                                let _e1827 = i32(_e1826);
                                                if (_e1827 <= 0i) {
                                                    let _e1831 = clamp(_e1742, _e1754.xy, _e1754.zw);
                                                    let _e1836 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1831.x, _e1831.y, _e1739).xy, _e1739);
                                                    phi_26309_ = _e1836;
                                                    break;
                                                }
                                                let _e1838 = ((_e1742 / _e1745) + vec2<f32>(0.5f, 0.5f));
                                                let _e1839 = floor(_e1838);
                                                let _e1840 = (_e1838 - _e1839);
                                                let _e1842 = (_e1827 == 1i);
                                                if _e1842 {
                                                    let _e1843 = (_e1840 * 2f);
                                                    local_21[0i] = (vec2<f32>(3f, 3f) - _e1843);
                                                    local_21[1i] = (vec2<f32>(1f, 1f) + _e1843);
                                                    let _e1849 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(2f, 2f) - _e1840) / _e1849) - vec2<f32>(1f, 1f));
                                                    let _e1853 = local_21[1i];
                                                    local_22[1i] = ((_e1840 / _e1853) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1857 = (_e1840 * 3f);
                                                    local_21[0i] = (vec2<f32>(4f, 4f) - _e1857);
                                                    local_21[1i] = vec2<f32>(7f, 7f);
                                                    local_21[2i] = (vec2<f32>(1f, 1f) + _e1857);
                                                    let _e1865 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(3f, 3f) - (_e1840 * 2f)) / _e1865) - vec2<f32>(2f, 2f));
                                                    let _e1870 = local_21[1i];
                                                    local_22[1i] = ((vec2<f32>(3f, 3f) + _e1840) / _e1870);
                                                    let _e1873 = local_21[2i];
                                                    local_22[2i] = ((_e1840 / _e1873) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1878 = select(3i, 2i, _e1842);
                                                phi_26302_ = 0f;
                                                phi_26299_ = 0i;
                                                loop {
                                                    let _e1880 = phi_26302_;
                                                    let _e1882 = phi_26299_;
                                                    local_46 = _e1880;
                                                    if (_e1882 < _e1878) {
                                                        phi_26308_ = _e1880;
                                                        phi_26305_ = 0i;
                                                        loop {
                                                            let _e1885 = phi_26308_;
                                                            let _e1887 = phi_26305_;
                                                            local_108 = _e1885;
                                                            if (_e1887 < _e1878) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1891 = local_22[_e1887][0u];
                                                                let _e1894 = local_22[_e1882][1u];
                                                                let _e1900 = clamp((_e1745 * ((_e1839 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1891, _e1894))), _e1754.xy, _e1754.zw);
                                                                let _e1903 = local_21[_e1887][0u];
                                                                let _e1906 = local_21[_e1882][1u];
                                                                let _e1912 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1900.x, _e1900.y, _e1739).xy, _e1739);
                                                                phi_26308_ = (_e1885 + ((_e1903 * _e1906) * _e1912));
                                                                phi_26305_ = (_e1887 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9637 = local_108;
                                                        phi_26302_ = _e9637;
                                                        phi_26299_ = (_e1882 + 1i);
                                                    }
                                                }
                                                let _e1918 = local_46;
                                                phi_26309_ = (_e1918 * select(0.0069444445f, 0.0625f, _e1842));
                                                break;
                                            }
                                        }
                                        let _e1921 = phi_26309_;
                                        phi_26313_ = _e1921;
                                        break;
                                    }
                                }
                                let _e1923 = phi_26313_;
                                phi_26315_ = _e1923;
                                break;
                            }
                        }
                        let _e1925 = phi_26315_;
                        local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1928 = local_26[_e1652];
                        phi_26341_ = mix(_e1636, _e1925, _e1649);
                        phi_26338_ = mix(_e1640, _e1928, vec3(_e1649));
                    } else {
                        phi_26341_ = mix(_e1636, 1f, _e1649);
                        phi_26338_ = _e1640;
                    }
                    let _e1933 = phi_26341_;
                    let _e1935 = phi_26338_;
                    phi_26340_ = _e1933;
                    phi_26337_ = _e1935;
                }
                let _e1937 = phi_26340_;
                let _e1939 = phi_26337_;
                let _e1942 = global.member_22[3u];
                phi_26343_ = select(vec3<f32>(1f, 1f, 1f), _e1939, vec3((_e1942 > 0.5f)));
                phi_26342_ = _e1937;
                break;
            }
        }
        let _e1947 = phi_26343_;
        let _e1949 = phi_26342_;
        phi_27227_ = _e1949;
        if (_e1949 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1953 = smoothstep(0f, 0.05f, dot(_e1292, _e1296));
                    let _e1956 = global.member_21[1u];
                    if ((_e1956 < 0.5f) || (_e1953 <= 0f)) {
                        phi_26423_ = 1f;
                        break;
                    }
                    let _e1962 = global.member_24[3u];
                    let _e1963 = i32(_e1962);
                    let _e1964 = global_3;
                    let _e1966 = vec2<i32>(_e1964.xy);
                    let _e1976 = i32(_e1956);
                    let _e1978 = local_47;
                    let _e1982 = local_48;
                    phi_26403_ = 0f;
                    phi_26402_ = 255f;
                    phi_26401_ = 0f;
                    phi_26400_ = -1i;
                    phi_26410_ = (0.1f * _e1982);
                    loop {
                        let _e1985 = phi_26403_;
                        let _e1987 = phi_26402_;
                        let _e1989 = phi_26401_;
                        let _e1991 = phi_26400_;
                        let _e1993 = phi_26410_;
                        local_50 = _e1989;
                        local_51 = _e1989;
                        local_52 = _e1985;
                        local_53 = _e1987;
                        if (_e1991 <= 1i) {
                            phi_26418_ = _e1989;
                            phi_26414_ = _e1985;
                            phi_26409_ = _e1993;
                            phi_26405_ = -1i;
                            phi_28636_ = _e1987;
                            loop {
                                let _e1996 = phi_26418_;
                                let _e1998 = phi_26414_;
                                let _e2000 = phi_26409_;
                                let _e2002 = phi_26405_;
                                let _e2004 = phi_28636_;
                                local_109 = _e1998;
                                local_110 = _e2004;
                                local_111 = _e1996;
                                local_112 = _e2000;
                                if (_e2002 <= 1i) {
                                    let _e2007 = ((_e1966 >> bitcast<vec2<u32>>(vec2(_e1963))) + vec2<i32>(_e2002, _e1991));
                                    let _e2009 = (_e2007.x < 0i);
                                    phi_9272_ = _e2009;
                                    if !(_e2009) {
                                        phi_9272_ = (_e2007.y < 0i);
                                    }
                                    let _e2014 = phi_9272_;
                                    phi_9280_ = _e2014;
                                    if !(_e2014) {
                                        phi_9280_ = (_e2007.x >= _e1976);
                                    }
                                    let _e2018 = phi_9280_;
                                    if _e2018 {
                                        phi_28648_ = _e1996;
                                        phi_28647_ = _e1998;
                                        phi_28645_ = _e2000;
                                        phi_28637_ = _e2004;
                                        continue;
                                    }
                                    let _e2023 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1966) / vec2(f32((1i << bitcast<u32>(_e1963))))) - vec2<f32>(_e2007)))), vec2<f32>(0f, 0f));
                                    let _e2026 = (_e2023.x * _e2023.y);
                                    let _e2032 = global_4.member[((_e2007.y * _e1976) + _e2007.x)];
                                    let _e2036 = local_49;
                                    let _e2038 = abs((bitcast<f32>((_e2032 & 4294967040u)) - _e2036));
                                    let _e2039 = (_e2038 < _e2000);
                                    phi_28640_ = _e2004;
                                    if _e2039 {
                                        phi_28640_ = f32((_e2032 & 255u));
                                    }
                                    let _e2043 = phi_28640_;
                                    let _e2044 = select(_e2000, _e2038, _e2039);
                                    if ((_e2026 <= 0f) || (_e2038 > ((0.005f * _e1978) + 0.001f))) {
                                        phi_28648_ = _e1996;
                                        phi_28647_ = _e1998;
                                        phi_28645_ = _e2044;
                                        phi_28637_ = _e2043;
                                        continue;
                                    }
                                    phi_28648_ = (_e1996 + _e2026);
                                    phi_28647_ = (_e1998 + (_e2026 * f32((_e2032 & 255u))));
                                    phi_28645_ = _e2044;
                                    phi_28637_ = _e2043;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2054 = phi_28648_;
                                    let _e2056 = phi_28647_;
                                    let _e2058 = phi_28645_;
                                    let _e2060 = phi_28637_;
                                    phi_26418_ = _e2054;
                                    phi_26414_ = _e2056;
                                    phi_26409_ = _e2058;
                                    phi_26405_ = (_e2002 + 1i);
                                    phi_28636_ = _e2060;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9655 = local_109;
                            phi_26403_ = _e9655;
                            let _e9658 = local_110;
                            phi_26402_ = _e9658;
                            let _e9661 = local_111;
                            phi_26401_ = _e9661;
                            phi_26400_ = (_e1991 + 1i);
                            let _e9665 = local_112;
                            phi_26410_ = _e9665;
                        }
                    }
                    let _e2064 = local_50;
                    if (_e2064 > 0f) {
                        let _e2067 = local_51;
                        let _e2070 = local_52;
                        phi_26404_ = (_e2070 / (255f * _e2067));
                    } else {
                        let _e2073 = local_53;
                        phi_26404_ = (_e2073 * 0.003921569f);
                    }
                    let _e2076 = phi_26404_;
                    phi_26423_ = mix(1f, _e2076, _e1953);
                    break;
                }
            }
            let _e2079 = phi_26423_;
            phi_27227_ = (_e1949 * _e2079);
        }
        let _e2082 = phi_27227_;
        phi_27226_ = _e2082;
        phi_27174_ = (_e920 * _e1947);
    }
    let _e2085 = phi_27226_;
    let _e2087 = phi_27174_;
    let _e2089 = global.member_5;
    let _e2093 = global.member_4[3u];
    let _e2094 = (_e2089.xyz * _e2093);
    let _e2095 = (_e925 > 0.5f);
    if _e2095 {
        phi_26863_ = 1f;
    } else {
        let _e2098 = global_11.member_4[3u];
        if _e327 {
            phi_26756_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e477.x > 0f) {
                let _e2103 = textureSampleGrad(global_25, global_8, _e475, _e473.xy, _e473.zw);
                phi_26756_ = (_e2103 * _e477.x);
            }
            let _e2106 = phi_26756_;
            phi_26860_ = _e2106;
            if (_e477.y > 0f) {
                let _e2111 = textureSampleGrad(global_25, global_8, _e471, _e469.xy, _e469.zw);
                phi_26860_ = (_e2106 + (_e2111 * _e477.y));
            }
            let _e2115 = phi_26860_;
            phi_26861_ = _e2115;
            if (_e477.z > 0f) {
                let _e2120 = textureSampleGrad(global_25, global_8, _e467, _e465.xy, _e465.zw);
                phi_26861_ = (_e2115 + (_e2120 * _e477.z));
            }
            let _e2124 = phi_26861_;
            phi_26862_ = _e2124;
        } else {
            let _e2125 = textureSample(global_25, global_8, _e323);
            phi_26862_ = _e2125;
        }
        let _e2127 = phi_26862_;
        phi_26863_ = (1f + (_e2098 * (_e2127.x - 1f)));
    }
    let _e2133 = phi_26863_;
    phi_26970_ = _e2133;
    if _e926 {
        let _e2136 = global_11.member_4[3u];
        if _e327 {
            phi_26888_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e477.x > 0f) {
                let _e2141 = textureSampleGrad(global_31, global_8, _e475, _e473.xy, _e473.zw);
                phi_26888_ = (_e2141 * _e477.x);
            }
            let _e2144 = phi_26888_;
            phi_26900_ = _e2144;
            if (_e477.y > 0f) {
                let _e2149 = textureSampleGrad(global_31, global_8, _e471, _e469.xy, _e469.zw);
                phi_26900_ = (_e2144 + (_e2149 * _e477.y));
            }
            let _e2153 = phi_26900_;
            phi_26901_ = _e2153;
            if (_e477.z > 0f) {
                let _e2158 = textureSampleGrad(global_31, global_8, _e467, _e465.xy, _e465.zw);
                phi_26901_ = (_e2153 + (_e2158 * _e477.z));
            }
            let _e2162 = phi_26901_;
            phi_26902_ = _e2162;
        } else {
            let _e2163 = textureSample(global_31, global_8, _e323);
            phi_26902_ = _e2163;
        }
        let _e2165 = phi_26902_;
        phi_26970_ = ((1f + (_e2136 * (_e2165.x - 1f))) * _e969.w);
    }
    let _e2173 = phi_26970_;
    let _e2175 = global_13[3u];
    let _e2176 = abs(_e2175);
    phi_27329_ = _e2173;
    if (_e2176 > 0f) {
        phi_27329_ = (_e2173 * min(_e2176, 1f));
    }
    let _e2181 = phi_27329_;
    if !(_e1277) {
        let _e2183 = dot(_e1292, _e1296);
        let _e2190 = global_11.member_1[3u];
        let _e2194 = global_11.member_1[2u];
        let _e2201 = global.member_29[0u];
        if (_e2201 > 0.5f) {
            let _e2204 = global.member_29;
            let _e2211 = ((_e2204.z * _e1292.x) - (_e2204.w * _e1292.z));
            let _e2215 = ((_e2204.w * _e1292.x) + (_e2204.z * _e1292.z));
            let _e2219 = (1.092548f * _e2211);
            local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1292.y), (0.488603f * _e2215), (0.488603f * _e2211), (_e2219 * _e1292.y), ((1.092548f * _e1292.y) * _e2215), (0.315392f * (((3f * _e2215) * _e2215) - 1f)), (_e2219 * _e2215), (0.546274f * ((_e2211 * _e2211) - (_e1292.y * _e1292.y))));
            phi_28138_ = vec3<f32>(0f, 0f, 0f);
            phi_28137_ = 0i;
            loop {
                let _e2234 = phi_28138_;
                let _e2236 = phi_28137_;
                local_54 = _e2234;
                if (_e2236 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2240 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e2236, 0i)), 0i);
                    let _e2243 = local_20[_e2236];
                    phi_28138_ = (_e2234 + (_e2240.xyz * _e2243));
                    phi_28137_ = (_e2236 + 1i);
                }
            }
            let _e2248 = local_54;
            let _e2252 = global.member_29[1u];
            phi_28139_ = (max(_e2248, vec3<f32>(0f, 0f, 0f)) * _e2252);
        } else {
            let _e2255 = global.member_9;
            let _e2258 = global.member_8;
            let _e2267 = global.member_8[3u];
            phi_28139_ = (mix(_e2255.xyz, _e2258.xyz, vec3(((_e1292.y * 0.5f) + 0.5f))) * _e2267);
        }
        let _e2270 = phi_28139_;
        let _e2276 = ((_e2087 * ((_e2270 * _e2181) + ((_e2094 * max(_e2183, 0f)) * _e2085))) + ((_e2094 * ((pow(max(dot(_e1292, _e1304), 0f), _e2190) * _e2194) * step(0f, _e2183))) * _e2085));
        let _e2279 = global.member_34[1u];
        phi_28298_ = _e2276;
        phi_28268_ = _e2270;
        if (_e2279 > 0.5f) {
            let _e2284 = global.member_34[0u];
            phi_28149_ = _e2270;
            phi_28148_ = 0i;
            loop {
                let _e2287 = phi_28149_;
                let _e2289 = phi_28148_;
                local_55 = _e2287;
                local_113 = _e2287;
                if (_e2289 < i32(_e2279)) {
                    let _e2292 = (8i * (i32(_e2284) + _e2289));
                    let _e2296 = global_6.member[(_e2292 + 3i)];
                    let _e2297 = bitcast<vec4<f32>>(_e2296);
                    let _e2300 = global_6.member[_e2292];
                    let _e2301 = bitcast<vec4<f32>>(_e2300);
                    let _e2305 = global_6.member[(_e2292 + 1i)];
                    let _e2306 = bitcast<vec4<f32>>(_e2305);
                    let _e2310 = global_6.member[(_e2292 + 2i)];
                    let _e2311 = bitcast<vec4<f32>>(_e2310);
                    let _e2312 = _e2301.xyz;
                    let _e2316 = _e2306.xyz;
                    let _e2320 = _e2311.xyz;
                    let _e2324 = vec3<f32>((dot(_e2312, _e1300) + _e2301.w), (dot(_e2316, _e1300) + _e2306.w), (dot(_e2320, _e1300) + _e2311.w));
                    let _e2325 = _e2297.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2329 = (_e2325 - abs(_e2324));
                            let _e2334 = min(_e2329.x, min(_e2329.y, _e2329.z));
                            if (_e2334 <= 0f) {
                                phi_28629_ = 0f;
                                break;
                            }
                            if (_e2297.w <= 0f) {
                                phi_28629_ = 1f;
                                break;
                            }
                            let _e2338 = min((_e2334 / _e2297.w), 1f);
                            phi_28629_ = ((_e2338 * _e2338) * (3f - (2f * _e2338)));
                            break;
                        }
                    }
                    let _e2344 = phi_28629_;
                    if (_e2344 <= 0f) {
                        phi_28705_ = _e2287;
                        continue;
                    }
                    let _e2349 = global_6.member[(_e2292 + 4i)];
                    let _e2351 = bitcast<vec4<f32>>(_e2349).xyz;
                    let _e2355 = global_6.member[(_e2292 + 5i)];
                    let _e2356 = bitcast<vec4<f32>>(_e2355);
                    let _e2361 = global_6.member[(_e2292 + 6i)][0u];
                    let _e2362 = bitcast<i32>(_e2361);
                    let _e2363 = dot(_e2312, _e1292);
                    let _e2364 = dot(_e2316, _e1292);
                    let _e2365 = dot(_e2320, _e1292);
                    let _e2366 = vec3<f32>(_e2363, _e2364, _e2365);
                    let _e2372 = ((_e1300 + (_e1292 * _e2356.x)) + (_e1302 * _e2356.y));
                    let _e2387 = clamp(((((vec3<f32>((dot(_e2312, _e2372) + _e2301.w), (dot(_e2316, _e2372) + _e2306.w), (dot(_e2320, _e2372) + _e2311.w)) + _e2325) / max((_e2325 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2351) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2351 - vec3<f32>(1f, 1f, 1f)));
                    let _e2388 = vec3<i32>(_e2351);
                    let _e2392 = min(vec3<i32>(_e2387), max((_e2388 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2394 = (_e2387 - vec3<f32>(_e2392));
                    let _e2395 = (0.488603f * _e2364);
                    let _e2396 = (0.488603f * _e2365);
                    let _e2397 = (0.488603f * _e2363);
                    let _e2398 = (1.092548f * _e2363);
                    let _e2399 = (_e2398 * _e2364);
                    let _e2401 = ((1.092548f * _e2364) * _e2365);
                    let _e2405 = (0.315392f * (((3f * _e2365) * _e2365) - 1f));
                    let _e2406 = (_e2398 * _e2365);
                    let _e2410 = (0.546274f * ((_e2363 * _e2363) - (_e2364 * _e2364)));
                    let _e2411 = (_e2388 - vec3<i32>(1i, 1i, 1i));
                    let _e2412 = min(_e2392, _e2411);
                    let _e2423 = (_e2362 + ((_e2412.x + (_e2388.x * (_e2412.y + (_e2388.y * _e2412.z)))) * 4i));
                    let _e2424 = (vec3<f32>(1f, 1f, 1f) - _e2394);
                    let _e2431 = ((((((vec3<f32>(_e2412) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2351) * _e2325) * 2f) - _e2325) - _e2324);
                    let _e2437 = (dot((_e2431 * inverseSqrt(max(dot(_e2431, _e2431), 0.0000000001f))), _e2366) + 1f);
                    let _e2440 = (_e2424.x * _e2424.y);
                    let _e2447 = (_e2423 + 3i);
                    let _e2451 = global_6.member[_e2447][1u];
                    let _e2456 = (((_e2440 * _e2424.z) * ((0.25f * (_e2437 * _e2437)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2451).y > 0.5f)));
                    let _e2459 = global_6.member[_e2423];
                    let _e2463 = global_6.member[(_e2423 + 1i)];
                    let _e2467 = global_6.member[(_e2423 + 2i)];
                    let _e2470 = global_6.member[_e2447];
                    let _e2472 = unpack2x16float(_e2459.x);
                    let _e2474 = unpack2x16float(_e2459.y);
                    let _e2476 = unpack2x16float(_e2459.z);
                    let _e2478 = unpack2x16float(_e2459.w);
                    let _e2480 = unpack2x16float(_e2463.x);
                    let _e2482 = unpack2x16float(_e2463.y);
                    let _e2484 = unpack2x16float(_e2463.z);
                    let _e2486 = unpack2x16float(_e2463.w);
                    let _e2488 = unpack2x16float(_e2467.x);
                    let _e2490 = unpack2x16float(_e2467.y);
                    let _e2492 = unpack2x16float(_e2467.z);
                    let _e2494 = unpack2x16float(_e2467.w);
                    let _e2496 = unpack2x16float(_e2470.x);
                    let _e2552 = ((((((((((vec3<f32>(_e2472.x, _e2472.y, _e2474.x) * 0.282095f) + (vec3<f32>(_e2474.y, _e2476.x, _e2476.y) * _e2395)) + (vec3<f32>(_e2478.x, _e2478.y, _e2480.x) * _e2396)) + (vec3<f32>(_e2480.y, _e2482.x, _e2482.y) * _e2397)) + (vec3<f32>(_e2484.x, _e2484.y, _e2486.x) * _e2399)) + (vec3<f32>(_e2486.y, _e2488.x, _e2488.y) * _e2401)) + (vec3<f32>(_e2490.x, _e2490.y, _e2492.x) * _e2405)) + (vec3<f32>(_e2492.y, _e2494.x, _e2494.y) * _e2406)) + (vec3<f32>(_e2496.x, _e2496.y, unpack2x16float(_e2470.y).x) * _e2410)) * _e2456);
                    let _e2558 = min((_e2392 + vec3<i32>(1i, 0i, 0i)), _e2411);
                    let _e2567 = (_e2362 + ((_e2558.x + (_e2388.x * (_e2558.y + (_e2388.y * _e2558.z)))) * 4i));
                    let _e2574 = ((((((vec3<f32>(_e2558) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2351) * _e2325) * 2f) - _e2325) - _e2324);
                    let _e2580 = (dot((_e2574 * inverseSqrt(max(dot(_e2574, _e2574), 0.0000000001f))), _e2366) + 1f);
                    let _e2582 = (_e2394.x * _e2424.y);
                    let _e2588 = (_e2567 + 3i);
                    let _e2592 = global_6.member[_e2588][1u];
                    let _e2597 = (((_e2582 * _e2424.z) * ((0.25f * (_e2580 * _e2580)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2592).y > 0.5f)));
                    let _e2600 = global_6.member[_e2567];
                    let _e2604 = global_6.member[(_e2567 + 1i)];
                    let _e2608 = global_6.member[(_e2567 + 2i)];
                    let _e2611 = global_6.member[_e2588];
                    let _e2613 = unpack2x16float(_e2600.x);
                    let _e2615 = unpack2x16float(_e2600.y);
                    let _e2617 = unpack2x16float(_e2600.z);
                    let _e2619 = unpack2x16float(_e2600.w);
                    let _e2621 = unpack2x16float(_e2604.x);
                    let _e2623 = unpack2x16float(_e2604.y);
                    let _e2625 = unpack2x16float(_e2604.z);
                    let _e2627 = unpack2x16float(_e2604.w);
                    let _e2629 = unpack2x16float(_e2608.x);
                    let _e2631 = unpack2x16float(_e2608.y);
                    let _e2633 = unpack2x16float(_e2608.z);
                    let _e2635 = unpack2x16float(_e2608.w);
                    let _e2637 = unpack2x16float(_e2611.x);
                    let _e2693 = ((((((((((vec3<f32>(_e2613.x, _e2613.y, _e2615.x) * 0.282095f) + (vec3<f32>(_e2615.y, _e2617.x, _e2617.y) * _e2395)) + (vec3<f32>(_e2619.x, _e2619.y, _e2621.x) * _e2396)) + (vec3<f32>(_e2621.y, _e2623.x, _e2623.y) * _e2397)) + (vec3<f32>(_e2625.x, _e2625.y, _e2627.x) * _e2399)) + (vec3<f32>(_e2627.y, _e2629.x, _e2629.y) * _e2401)) + (vec3<f32>(_e2631.x, _e2631.y, _e2633.x) * _e2405)) + (vec3<f32>(_e2633.y, _e2635.x, _e2635.y) * _e2406)) + (vec3<f32>(_e2637.x, _e2637.y, unpack2x16float(_e2611.y).x) * _e2410)) * _e2597);
                    let _e2700 = min((_e2392 + vec3<i32>(0i, 1i, 0i)), _e2411);
                    let _e2709 = (_e2362 + ((_e2700.x + (_e2388.x * (_e2700.y + (_e2388.y * _e2700.z)))) * 4i));
                    let _e2716 = ((((((vec3<f32>(_e2700) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2351) * _e2325) * 2f) - _e2325) - _e2324);
                    let _e2722 = (dot((_e2716 * inverseSqrt(max(dot(_e2716, _e2716), 0.0000000001f))), _e2366) + 1f);
                    let _e2724 = (_e2424.x * _e2394.y);
                    let _e2730 = (_e2709 + 3i);
                    let _e2734 = global_6.member[_e2730][1u];
                    let _e2739 = (((_e2724 * _e2424.z) * ((0.25f * (_e2722 * _e2722)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2734).y > 0.5f)));
                    let _e2742 = global_6.member[_e2709];
                    let _e2746 = global_6.member[(_e2709 + 1i)];
                    let _e2750 = global_6.member[(_e2709 + 2i)];
                    let _e2753 = global_6.member[_e2730];
                    let _e2755 = unpack2x16float(_e2742.x);
                    let _e2757 = unpack2x16float(_e2742.y);
                    let _e2759 = unpack2x16float(_e2742.z);
                    let _e2761 = unpack2x16float(_e2742.w);
                    let _e2763 = unpack2x16float(_e2746.x);
                    let _e2765 = unpack2x16float(_e2746.y);
                    let _e2767 = unpack2x16float(_e2746.z);
                    let _e2769 = unpack2x16float(_e2746.w);
                    let _e2771 = unpack2x16float(_e2750.x);
                    let _e2773 = unpack2x16float(_e2750.y);
                    let _e2775 = unpack2x16float(_e2750.z);
                    let _e2777 = unpack2x16float(_e2750.w);
                    let _e2779 = unpack2x16float(_e2753.x);
                    let _e2835 = ((((((((((vec3<f32>(_e2755.x, _e2755.y, _e2757.x) * 0.282095f) + (vec3<f32>(_e2757.y, _e2759.x, _e2759.y) * _e2395)) + (vec3<f32>(_e2761.x, _e2761.y, _e2763.x) * _e2396)) + (vec3<f32>(_e2763.y, _e2765.x, _e2765.y) * _e2397)) + (vec3<f32>(_e2767.x, _e2767.y, _e2769.x) * _e2399)) + (vec3<f32>(_e2769.y, _e2771.x, _e2771.y) * _e2401)) + (vec3<f32>(_e2773.x, _e2773.y, _e2775.x) * _e2405)) + (vec3<f32>(_e2775.y, _e2777.x, _e2777.y) * _e2406)) + (vec3<f32>(_e2779.x, _e2779.y, unpack2x16float(_e2753.y).x) * _e2410)) * _e2739);
                    let _e2842 = min((_e2392 + vec3<i32>(1i, 1i, 0i)), _e2411);
                    let _e2851 = (_e2362 + ((_e2842.x + (_e2388.x * (_e2842.y + (_e2388.y * _e2842.z)))) * 4i));
                    let _e2858 = ((((((vec3<f32>(_e2842) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2351) * _e2325) * 2f) - _e2325) - _e2324);
                    let _e2864 = (dot((_e2858 * inverseSqrt(max(dot(_e2858, _e2858), 0.0000000001f))), _e2366) + 1f);
                    let _e2865 = (_e2394.x * _e2394.y);
                    let _e2871 = (_e2851 + 3i);
                    let _e2875 = global_6.member[_e2871][1u];
                    let _e2880 = (((_e2865 * _e2424.z) * ((0.25f * (_e2864 * _e2864)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2875).y > 0.5f)));
                    let _e2883 = global_6.member[_e2851];
                    let _e2887 = global_6.member[(_e2851 + 1i)];
                    let _e2891 = global_6.member[(_e2851 + 2i)];
                    let _e2894 = global_6.member[_e2871];
                    let _e2896 = unpack2x16float(_e2883.x);
                    let _e2898 = unpack2x16float(_e2883.y);
                    let _e2900 = unpack2x16float(_e2883.z);
                    let _e2902 = unpack2x16float(_e2883.w);
                    let _e2904 = unpack2x16float(_e2887.x);
                    let _e2906 = unpack2x16float(_e2887.y);
                    let _e2908 = unpack2x16float(_e2887.z);
                    let _e2910 = unpack2x16float(_e2887.w);
                    let _e2912 = unpack2x16float(_e2891.x);
                    let _e2914 = unpack2x16float(_e2891.y);
                    let _e2916 = unpack2x16float(_e2891.z);
                    let _e2918 = unpack2x16float(_e2891.w);
                    let _e2920 = unpack2x16float(_e2894.x);
                    let _e2976 = ((((((((((vec3<f32>(_e2896.x, _e2896.y, _e2898.x) * 0.282095f) + (vec3<f32>(_e2898.y, _e2900.x, _e2900.y) * _e2395)) + (vec3<f32>(_e2902.x, _e2902.y, _e2904.x) * _e2396)) + (vec3<f32>(_e2904.y, _e2906.x, _e2906.y) * _e2397)) + (vec3<f32>(_e2908.x, _e2908.y, _e2910.x) * _e2399)) + (vec3<f32>(_e2910.y, _e2912.x, _e2912.y) * _e2401)) + (vec3<f32>(_e2914.x, _e2914.y, _e2916.x) * _e2405)) + (vec3<f32>(_e2916.y, _e2918.x, _e2918.y) * _e2406)) + (vec3<f32>(_e2920.x, _e2920.y, unpack2x16float(_e2894.y).x) * _e2410)) * _e2880);
                    let _e2983 = min((_e2392 + vec3<i32>(0i, 0i, 1i)), _e2411);
                    let _e2992 = (_e2362 + ((_e2983.x + (_e2388.x * (_e2983.y + (_e2388.y * _e2983.z)))) * 4i));
                    let _e2999 = ((((((vec3<f32>(_e2983) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2351) * _e2325) * 2f) - _e2325) - _e2324);
                    let _e3005 = (dot((_e2999 * inverseSqrt(max(dot(_e2999, _e2999), 0.0000000001f))), _e2366) + 1f);
                    let _e3012 = (_e2992 + 3i);
                    let _e3016 = global_6.member[_e3012][1u];
                    let _e3021 = (((_e2440 * _e2394.z) * ((0.25f * (_e3005 * _e3005)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3016).y > 0.5f)));
                    let _e3024 = global_6.member[_e2992];
                    let _e3028 = global_6.member[(_e2992 + 1i)];
                    let _e3032 = global_6.member[(_e2992 + 2i)];
                    let _e3035 = global_6.member[_e3012];
                    let _e3037 = unpack2x16float(_e3024.x);
                    let _e3039 = unpack2x16float(_e3024.y);
                    let _e3041 = unpack2x16float(_e3024.z);
                    let _e3043 = unpack2x16float(_e3024.w);
                    let _e3045 = unpack2x16float(_e3028.x);
                    let _e3047 = unpack2x16float(_e3028.y);
                    let _e3049 = unpack2x16float(_e3028.z);
                    let _e3051 = unpack2x16float(_e3028.w);
                    let _e3053 = unpack2x16float(_e3032.x);
                    let _e3055 = unpack2x16float(_e3032.y);
                    let _e3057 = unpack2x16float(_e3032.z);
                    let _e3059 = unpack2x16float(_e3032.w);
                    let _e3061 = unpack2x16float(_e3035.x);
                    let _e3117 = ((((((((((vec3<f32>(_e3037.x, _e3037.y, _e3039.x) * 0.282095f) + (vec3<f32>(_e3039.y, _e3041.x, _e3041.y) * _e2395)) + (vec3<f32>(_e3043.x, _e3043.y, _e3045.x) * _e2396)) + (vec3<f32>(_e3045.y, _e3047.x, _e3047.y) * _e2397)) + (vec3<f32>(_e3049.x, _e3049.y, _e3051.x) * _e2399)) + (vec3<f32>(_e3051.y, _e3053.x, _e3053.y) * _e2401)) + (vec3<f32>(_e3055.x, _e3055.y, _e3057.x) * _e2405)) + (vec3<f32>(_e3057.y, _e3059.x, _e3059.y) * _e2406)) + (vec3<f32>(_e3061.x, _e3061.y, unpack2x16float(_e3035.y).x) * _e2410)) * _e3021);
                    let _e3124 = min((_e2392 + vec3<i32>(1i, 0i, 1i)), _e2411);
                    let _e3133 = (_e2362 + ((_e3124.x + (_e2388.x * (_e3124.y + (_e2388.y * _e3124.z)))) * 4i));
                    let _e3140 = ((((((vec3<f32>(_e3124) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2351) * _e2325) * 2f) - _e2325) - _e2324);
                    let _e3146 = (dot((_e3140 * inverseSqrt(max(dot(_e3140, _e3140), 0.0000000001f))), _e2366) + 1f);
                    let _e3152 = (_e3133 + 3i);
                    let _e3156 = global_6.member[_e3152][1u];
                    let _e3161 = (((_e2582 * _e2394.z) * ((0.25f * (_e3146 * _e3146)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3156).y > 0.5f)));
                    let _e3164 = global_6.member[_e3133];
                    let _e3168 = global_6.member[(_e3133 + 1i)];
                    let _e3172 = global_6.member[(_e3133 + 2i)];
                    let _e3175 = global_6.member[_e3152];
                    let _e3177 = unpack2x16float(_e3164.x);
                    let _e3179 = unpack2x16float(_e3164.y);
                    let _e3181 = unpack2x16float(_e3164.z);
                    let _e3183 = unpack2x16float(_e3164.w);
                    let _e3185 = unpack2x16float(_e3168.x);
                    let _e3187 = unpack2x16float(_e3168.y);
                    let _e3189 = unpack2x16float(_e3168.z);
                    let _e3191 = unpack2x16float(_e3168.w);
                    let _e3193 = unpack2x16float(_e3172.x);
                    let _e3195 = unpack2x16float(_e3172.y);
                    let _e3197 = unpack2x16float(_e3172.z);
                    let _e3199 = unpack2x16float(_e3172.w);
                    let _e3201 = unpack2x16float(_e3175.x);
                    let _e3257 = ((((((((((vec3<f32>(_e3177.x, _e3177.y, _e3179.x) * 0.282095f) + (vec3<f32>(_e3179.y, _e3181.x, _e3181.y) * _e2395)) + (vec3<f32>(_e3183.x, _e3183.y, _e3185.x) * _e2396)) + (vec3<f32>(_e3185.y, _e3187.x, _e3187.y) * _e2397)) + (vec3<f32>(_e3189.x, _e3189.y, _e3191.x) * _e2399)) + (vec3<f32>(_e3191.y, _e3193.x, _e3193.y) * _e2401)) + (vec3<f32>(_e3195.x, _e3195.y, _e3197.x) * _e2405)) + (vec3<f32>(_e3197.y, _e3199.x, _e3199.y) * _e2406)) + (vec3<f32>(_e3201.x, _e3201.y, unpack2x16float(_e3175.y).x) * _e2410)) * _e3161);
                    let _e3264 = min((_e2392 + vec3<i32>(0i, 1i, 1i)), _e2411);
                    let _e3273 = (_e2362 + ((_e3264.x + (_e2388.x * (_e3264.y + (_e2388.y * _e3264.z)))) * 4i));
                    let _e3280 = ((((((vec3<f32>(_e3264) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2351) * _e2325) * 2f) - _e2325) - _e2324);
                    let _e3286 = (dot((_e3280 * inverseSqrt(max(dot(_e3280, _e3280), 0.0000000001f))), _e2366) + 1f);
                    let _e3292 = (_e3273 + 3i);
                    let _e3296 = global_6.member[_e3292][1u];
                    let _e3301 = (((_e2724 * _e2394.z) * ((0.25f * (_e3286 * _e3286)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3296).y > 0.5f)));
                    let _e3304 = global_6.member[_e3273];
                    let _e3308 = global_6.member[(_e3273 + 1i)];
                    let _e3312 = global_6.member[(_e3273 + 2i)];
                    let _e3315 = global_6.member[_e3292];
                    let _e3317 = unpack2x16float(_e3304.x);
                    let _e3319 = unpack2x16float(_e3304.y);
                    let _e3321 = unpack2x16float(_e3304.z);
                    let _e3323 = unpack2x16float(_e3304.w);
                    let _e3325 = unpack2x16float(_e3308.x);
                    let _e3327 = unpack2x16float(_e3308.y);
                    let _e3329 = unpack2x16float(_e3308.z);
                    let _e3331 = unpack2x16float(_e3308.w);
                    let _e3333 = unpack2x16float(_e3312.x);
                    let _e3335 = unpack2x16float(_e3312.y);
                    let _e3337 = unpack2x16float(_e3312.z);
                    let _e3339 = unpack2x16float(_e3312.w);
                    let _e3341 = unpack2x16float(_e3315.x);
                    let _e3397 = ((((((((((vec3<f32>(_e3317.x, _e3317.y, _e3319.x) * 0.282095f) + (vec3<f32>(_e3319.y, _e3321.x, _e3321.y) * _e2395)) + (vec3<f32>(_e3323.x, _e3323.y, _e3325.x) * _e2396)) + (vec3<f32>(_e3325.y, _e3327.x, _e3327.y) * _e2397)) + (vec3<f32>(_e3329.x, _e3329.y, _e3331.x) * _e2399)) + (vec3<f32>(_e3331.y, _e3333.x, _e3333.y) * _e2401)) + (vec3<f32>(_e3335.x, _e3335.y, _e3337.x) * _e2405)) + (vec3<f32>(_e3337.y, _e3339.x, _e3339.y) * _e2406)) + (vec3<f32>(_e3341.x, _e3341.y, unpack2x16float(_e3315.y).x) * _e2410)) * _e3301);
                    let _e3404 = min((_e2392 + vec3<i32>(1i, 1i, 1i)), _e2411);
                    let _e3413 = (_e2362 + ((_e3404.x + (_e2388.x * (_e3404.y + (_e2388.y * _e3404.z)))) * 4i));
                    let _e3420 = ((((((vec3<f32>(_e3404) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2351) * _e2325) * 2f) - _e2325) - _e2324);
                    let _e3426 = (dot((_e3420 * inverseSqrt(max(dot(_e3420, _e3420), 0.0000000001f))), _e2366) + 1f);
                    let _e3432 = (_e3413 + 3i);
                    let _e3436 = global_6.member[_e3432][1u];
                    let _e3441 = (((_e2865 * _e2394.z) * ((0.25f * (_e3426 * _e3426)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3436).y > 0.5f)));
                    let _e3444 = global_6.member[_e3413];
                    let _e3448 = global_6.member[(_e3413 + 1i)];
                    let _e3452 = global_6.member[(_e3413 + 2i)];
                    let _e3455 = global_6.member[_e3432];
                    let _e3457 = unpack2x16float(_e3444.x);
                    let _e3459 = unpack2x16float(_e3444.y);
                    let _e3461 = unpack2x16float(_e3444.z);
                    let _e3463 = unpack2x16float(_e3444.w);
                    let _e3465 = unpack2x16float(_e3448.x);
                    let _e3467 = unpack2x16float(_e3448.y);
                    let _e3469 = unpack2x16float(_e3448.z);
                    let _e3471 = unpack2x16float(_e3448.w);
                    let _e3473 = unpack2x16float(_e3452.x);
                    let _e3475 = unpack2x16float(_e3452.y);
                    let _e3477 = unpack2x16float(_e3452.z);
                    let _e3479 = unpack2x16float(_e3452.w);
                    let _e3481 = unpack2x16float(_e3455.x);
                    let _e3537 = ((((((((((vec3<f32>(_e3457.x, _e3457.y, _e3459.x) * 0.282095f) + (vec3<f32>(_e3459.y, _e3461.x, _e3461.y) * _e2395)) + (vec3<f32>(_e3463.x, _e3463.y, _e3465.x) * _e2396)) + (vec3<f32>(_e3465.y, _e3467.x, _e3467.y) * _e2397)) + (vec3<f32>(_e3469.x, _e3469.y, _e3471.x) * _e2399)) + (vec3<f32>(_e3471.y, _e3473.x, _e3473.y) * _e2401)) + (vec3<f32>(_e3475.x, _e3475.y, _e3477.x) * _e2405)) + (vec3<f32>(_e3477.y, _e3479.x, _e3479.y) * _e2406)) + (vec3<f32>(_e3481.x, _e3481.y, unpack2x16float(_e3455.y).x) * _e2410)) * _e3441);
                    let _e3542 = (((((((vec4<f32>(_e2552.x, _e2552.y, _e2552.z, _e2456) + vec4<f32>(_e2693.x, _e2693.y, _e2693.z, _e2597)) + vec4<f32>(_e2835.x, _e2835.y, _e2835.z, _e2739)) + vec4<f32>(_e2976.x, _e2976.y, _e2976.z, _e2880)) + vec4<f32>(_e3117.x, _e3117.y, _e3117.z, _e3021)) + vec4<f32>(_e3257.x, _e3257.y, _e3257.z, _e3161)) + vec4<f32>(_e3397.x, _e3397.y, _e3397.z, _e3301)) + vec4<f32>(_e3537.x, _e3537.y, _e3537.z, _e3441));
                    phi_28706_ = _e2287;
                    if (_e3542.w > 0.00001f) {
                        phi_28706_ = mix(_e2287, ((max(_e3542.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3542.w)) * _e2356.z), vec3(_e2344));
                    }
                    let _e3554 = phi_28706_;
                    phi_28705_ = _e3554;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3556 = phi_28705_;
                    phi_28149_ = _e3556;
                    phi_28148_ = (_e2289 + 1i);
                }
            }
            let _e3559 = local_55;
            phi_28298_ = (_e2276 + ((_e2087 * (_e3559 - _e2270)) * _e2181));
            let _e9712 = local_113;
            phi_28268_ = _e9712;
        }
        let _e3565 = phi_28298_;
        let _e3567 = phi_28268_;
        switch bitcast<i32>(0u) {
            default: {
                let _e3571 = global.member_35[0u];
                if (_e3571 < 0.5f) {
                    phi_28246_ = 1f;
                    phi_28227_ = vec3<f32>(0f, 0f, 0f);
                    phi_28218_ = 1f;
                    phi_28195_ = false;
                    break;
                }
                let _e3573 = i32(_e3571);
                let _e3576 = global.member_35[1u];
                let _e3577 = i32(_e3576);
                let _e3578 = (_e3573 * _e3577);
                let _e3581 = global.member_35[3u];
                let _e3584 = global_3;
                let _e3590 = global.member_35[2u];
                let _e3594 = f32((1i << bitcast<u32>(i32(_e3590))));
                let _e3596 = (vec2<f32>(vec2<i32>(_e3584.xy)) / vec2(_e3594));
                let _e3598 = vec2<i32>(floor(_e3596));
                let _e3600 = (_e3596 - vec2<f32>(_e3598));
                let _e3601 = length(_e1301);
                let _e3604 = fwidth(_e3601);
                phi_28161_ = 0f;
                phi_28158_ = vec3<f32>(0f, 0f, 0f);
                phi_28155_ = 0f;
                phi_28154_ = 0f;
                phi_28153_ = 0i;
                loop {
                    let _e3609 = phi_28161_;
                    let _e3611 = phi_28158_;
                    let _e3613 = phi_28155_;
                    let _e3615 = phi_28154_;
                    let _e3617 = phi_28153_;
                    local_56 = _e3615;
                    local_57 = _e3615;
                    local_58 = _e3613;
                    local_59 = _e3615;
                    local_60 = _e3615;
                    local_61 = _e3615;
                    local_62 = _e3611;
                    local_63 = _e3609;
                    local_64 = _e3615;
                    if (_e3617 < 4i) {
                        let _e3622 = vec2<i32>((_e3617 & 1i), (_e3617 >> bitcast<u32>(1i)));
                        let _e3627 = min((_e3598 + _e3622), vec2<i32>((_e3573 - 1i), (_e3577 - 1i)));
                        let _e3631 = ((_e3627.y * _e3573) + _e3627.x);
                        let _e3634 = global_5.member[_e3631];
                        if (abs((bitcast<f32>((_e3634 & 4294967040u)) - _e3601)) > (((0.01f * _e3601) + 0.01f) + ((1.5f * _e3604) * _e3594))) {
                            phi_28733_ = _e3609;
                            phi_28730_ = _e3611;
                            phi_28721_ = _e3613;
                            phi_28716_ = _e3615;
                            continue;
                        }
                        let _e3642 = mix((vec2<f32>(1f, 1f) - _e3600), _e3600, vec2<f32>(_e3622));
                        let _e3646 = max((_e3642.x * _e3642.y), 0.01f);
                        phi_28735_ = _e3609;
                        phi_28732_ = _e3611;
                        if ((i32((_e3581 + 0.5f)) & 2i) != 0i) {
                            let _e3658 = global_5.member[((2i * _e3578) + _e3631)];
                            let _e3683 = global_5.member[((3i * _e3578) + _e3631)];
                            phi_28735_ = (_e3609 + (_e3646 * bitcast<f32>(_e3683)));
                            phi_28732_ = (_e3611 + ((vec3<f32>(f32((_e3658 & 511u)), f32(((_e3658 >> bitcast<u32>(9i)) & 511u)), f32(((_e3658 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3658 >> bitcast<u32>(27i))) - 24i)))) * _e3646));
                        }
                        let _e3688 = phi_28735_;
                        let _e3690 = phi_28732_;
                        phi_28733_ = _e3688;
                        phi_28730_ = _e3690;
                        phi_28721_ = (_e3613 + (_e3646 * f32((_e3634 & 255u))));
                        phi_28716_ = (_e3615 + _e3646);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3692 = phi_28733_;
                        let _e3694 = phi_28730_;
                        let _e3696 = phi_28721_;
                        let _e3698 = phi_28716_;
                        phi_28161_ = _e3692;
                        phi_28158_ = _e3694;
                        phi_28155_ = _e3696;
                        phi_28154_ = _e3698;
                        phi_28153_ = (_e3617 + 1i);
                    }
                }
                let _e3701 = local_56;
                if (_e3701 < 0.0001f) {
                    phi_28246_ = 1f;
                    phi_28227_ = vec3<f32>(0f, 0f, 0f);
                    phi_28218_ = 1f;
                    phi_28195_ = false;
                    break;
                }
                let _e3704 = local_57;
                let _e3707 = local_58;
                let _e3710 = local_59;
                let _e3712 = local_60;
                let _e3714 = local_61;
                let _e3717 = local_62;
                let _e3720 = local_63;
                let _e3722 = local_64;
                phi_28246_ = (_e3707 / (255f * _e3704));
                phi_28227_ = (_e3717 / vec3<f32>(_e3710, _e3712, _e3714));
                phi_28218_ = (_e3720 / _e3722);
                phi_28195_ = true;
                break;
            }
        }
        let _e3725 = phi_28246_;
        let _e3727 = phi_28227_;
        let _e3729 = phi_28218_;
        let _e3731 = phi_28195_;
        phi_28311_ = _e3565;
        if _e3731 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3735 = global.member_35[3u];
                    let _e3737 = i32((_e3735 + 0.5f));
                    if ((_e3737 & 1i) != 0i) {
                        phi_28278_ = max(vec3(_e3725), (((((((_e2087 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3725) + ((_e2087 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3725) + ((_e2087 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3725));
                    } else {
                        phi_28278_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e3754 = phi_28278_;
                    let _e3755 = (_e3567 * _e3754);
                    if ((_e3737 & 2i) == 0i) {
                        phi_28279_ = _e3755;
                        break;
                    }
                    let _e3762 = global.member_36[1u];
                    phi_28279_ = mix(_e3755, (_e3727 + (_e3755 * _e3729)), vec3(_e3762));
                    break;
                }
            }
            let _e3766 = phi_28279_;
            phi_28311_ = (_e3565 + ((_e2087 * (_e3766 - _e3567)) * _e2181));
        }
        let _e3772 = phi_28311_;
        let _e3775 = global.member_13[3u];
        phi_28310_ = _e3772;
        if (_e3775 > 0.5f) {
            let _e3778 = global.member_11;
            let _e3783 = global.member_11[3u];
            let _e3785 = global_3;
            let _e3786 = _e3785.xy;
            let _e3788 = global.member_12;
            let _e3793 = global.member_13;
            let _e3796 = clamp(floor((_e3786 * _e3788.xy)), vec2<f32>(0f, 0f), (_e3793.xy - vec2<f32>(1f, 1f)));
            let _e3801 = global.member_12[2u];
            let _e3805 = global.member_12[3u];
            let _e3810 = global.member_13[2u];
            let _e3815 = global.member_13[1u];
            let _e3821 = global.member_13[0u];
            let _e3825 = u32(((((clamp(floor(((log2(max((dot(_e3778.xyz, _e1300) + _e3783), 0.000001f)) * _e3801) + _e3805)), 0f, (_e3810 - 1f)) * _e3815) + _e3796.y) * _e3821) + _e3796.x));
            let _e3832 = global_23.member[(_e3825 >> bitcast<u32>(2i))][(_e3825 & 3u)];
            let _e3833 = (_e3832 & 65535u);
            phi_28312_ = _e3772;
            phi_28308_ = _e3833;
            loop {
                let _e3837 = phi_28312_;
                let _e3839 = phi_28308_;
                local_117 = _e3837;
                if (_e3839 < (_e3833 + (_e3832 >> bitcast<u32>(16i)))) {
                    let _e3842 = (_e3839 / 3u);
                    let _e3849 = global_24.member[(_e3842 >> bitcast<u32>(2i))][(_e3842 & 3u)];
                    let _e3855 = ((_e3849 >> bitcast<u32>(((_e3839 - (_e3842 * 3u)) * 10u))) & 1023u);
                    let _e3858 = global_19.member[_e3855];
                    let _e3860 = (_e3858.xyz - _e1300);
                    let _e3861 = dot(_e3860, _e3860);
                    let _e3863 = (_e3861 * _e3858.w);
                    let _e3866 = clamp((1f - (_e3863 * _e3863)), 0f, 1f);
                    let _e3869 = (_e3860 * inverseSqrt(max(_e3861, 0.00000001f)));
                    let _e3872 = global_21.member[_e3855];
                    let _e3875 = global_22.member[_e3855];
                    let _e3883 = clamp(((dot(-(_e3869), _e3875.xyz) * _e3872.w) + _e3875.w), 0f, 1f);
                    let _e3890 = (_e3872.xyz * ((((_e3866 * _e3866) * _e3883) * _e3883) / max(_e3861, 0.0001f)));
                    phi_28586_ = _e3890;
                    if _e1310 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3894 = global.member_21[2u];
                                let _e3895 = u32(_e3894);
                                if (_e3855 < _e3895) {
                                    let _e3899 = global.member_26[_e3855];
                                    let _e3902 = global.member_15[_e3855];
                                    let _e3911 = (_e3899.z * max((_e3902 * vec4<f32>(_e1300.x, _e1300.y, _e1300.z, 1f)).w, 0f));
                                    let _e3914 = global.member_25[0u];
                                    let _e3920 = global.member_25[1u];
                                    let _e3923 = ((_e1300 + (_e1307 * (_e3911 * _e3914))) + (_e3869 * (_e3911 * _e3920)));
                                    let _e3928 = (_e3902 * vec4<f32>(_e3923.x, _e3923.y, _e3923.z, 1f));
                                    if (_e3928.w <= 0f) {
                                        phi_28523_ = 1f;
                                        break;
                                    }
                                    let _e3933 = (_e3928.xyz / vec3(_e3928.w));
                                    let _e3935 = (_e3933.x < 0f);
                                    phi_13158_ = _e3935;
                                    if !(_e3935) {
                                        phi_13158_ = (_e3933.x > 1f);
                                    }
                                    let _e3939 = phi_13158_;
                                    phi_13165_ = _e3939;
                                    if !(_e3939) {
                                        phi_13165_ = (_e3933.y < 0f);
                                    }
                                    let _e3944 = phi_13165_;
                                    phi_13172_ = _e3944;
                                    if !(_e3944) {
                                        phi_13172_ = (_e3933.y > 1f);
                                    }
                                    let _e3949 = phi_13172_;
                                    phi_13179_ = _e3949;
                                    if !(_e3949) {
                                        phi_13179_ = (_e3933.z > 1f);
                                    }
                                    let _e3954 = phi_13179_;
                                    if _e3954 {
                                        phi_28523_ = 1f;
                                        break;
                                    }
                                    let _e3957 = _e3899.xy;
                                    let _e3959 = global.member_23;
                                    let _e3960 = _e3959.zw;
                                    let _e3963 = global.member_25[3u];
                                    let _e3965 = (_e3957 + (_e3933.xy * _e3960));
                                    let _e3967 = global.member_22;
                                    let _e3968 = _e3967.xy;
                                    let _e3969 = (_e3968 * 0.5f);
                                    let _e3970 = (_e3957 + _e3969);
                                    let _e3972 = ((_e3957 + _e3960) - _e3969);
                                    let _e3977 = vec4<f32>(_e3970.x, _e3970.y, _e3972.x, _e3972.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3981 = global.member_25[2u];
                                            let _e3982 = i32(_e3981);
                                            if (_e3982 > 0i) {
                                                let _e3987 = global.member_10[3u];
                                                let _e3995 = (fract((52.982918f * fract(dot((_e3786 + vec2((5.588238f * _e3987))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_28522_ = vec2<f32>(cos(_e3995), sin(_e3995));
                                                phi_28520_ = 0f;
                                                phi_28519_ = 0f;
                                                phi_28518_ = 0i;
                                                loop {
                                                    let _e4002 = phi_28522_;
                                                    let _e4004 = phi_28520_;
                                                    let _e4006 = phi_28519_;
                                                    let _e4008 = phi_28518_;
                                                    local_65 = _e4006;
                                                    local_66 = _e4004;
                                                    if (_e4008 < _e3982) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4012 = ((f32(_e4008) + 0.5f) * (1f / f32(_e3982)));
                                                        let _e4016 = (1f - (0.5f * _e4012));
                                                        let _e4021 = clamp((_e3965 + ((_e4002 * sqrt(_e4012)) * (_e3968 * _e3963))), _e3977.xy, _e3977.zw);
                                                        let _e4026 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4021.x, _e4021.y, _e3933.z).xy, _e3933.z);
                                                        phi_28522_ = vec2<f32>(((_e4002.x * -0.7373688f) - (_e4002.y * 0.6754903f)), ((_e4002.x * 0.6754903f) + (_e4002.y * -0.7373688f)));
                                                        phi_28520_ = (_e4004 + _e4016);
                                                        phi_28519_ = (_e4006 + (_e4016 * _e4026));
                                                        phi_28518_ = (_e4008 + 1i);
                                                    }
                                                }
                                                let _e4041 = local_65;
                                                let _e4043 = local_66;
                                                phi_28521_ = (_e4041 / _e4043);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4048 = global.member_22[2u];
                                                    let _e4049 = i32(_e4048);
                                                    if (_e4049 <= 0i) {
                                                        let _e4053 = clamp(_e3965, _e3977.xy, _e3977.zw);
                                                        let _e4058 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4053.x, _e4053.y, _e3933.z).xy, _e3933.z);
                                                        phi_28517_ = _e4058;
                                                        break;
                                                    }
                                                    let _e4060 = ((_e3965 / _e3968) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4061 = floor(_e4060);
                                                    let _e4062 = (_e4060 - _e4061);
                                                    let _e4064 = (_e4049 == 1i);
                                                    if _e4064 {
                                                        let _e4065 = (_e4062 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4065);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4065);
                                                        let _e4071 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4062) / _e4071) - vec2<f32>(1f, 1f));
                                                        let _e4075 = local_16[1i];
                                                        local_17[1i] = ((_e4062 / _e4075) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4079 = (_e4062 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4079);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4079);
                                                        let _e4087 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4062 * 2f)) / _e4087) - vec2<f32>(2f, 2f));
                                                        let _e4092 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4062) / _e4092);
                                                        let _e4095 = local_16[2i];
                                                        local_17[2i] = ((_e4062 / _e4095) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4100 = select(3i, 2i, _e4064);
                                                    phi_28510_ = 0f;
                                                    phi_28507_ = 0i;
                                                    loop {
                                                        let _e4102 = phi_28510_;
                                                        let _e4104 = phi_28507_;
                                                        local_67 = _e4102;
                                                        if (_e4104 < _e4100) {
                                                            phi_28516_ = _e4102;
                                                            phi_28513_ = 0i;
                                                            loop {
                                                                let _e4107 = phi_28516_;
                                                                let _e4109 = phi_28513_;
                                                                local_115 = _e4107;
                                                                if (_e4109 < _e4100) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4113 = local_17[_e4109][0u];
                                                                    let _e4116 = local_17[_e4104][1u];
                                                                    let _e4122 = clamp((_e3968 * ((_e4061 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4113, _e4116))), _e3977.xy, _e3977.zw);
                                                                    let _e4125 = local_16[_e4109][0u];
                                                                    let _e4128 = local_16[_e4104][1u];
                                                                    let _e4134 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4122.x, _e4122.y, _e3933.z).xy, _e3933.z);
                                                                    phi_28516_ = (_e4107 + ((_e4125 * _e4128) * _e4134));
                                                                    phi_28513_ = (_e4109 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9756 = local_115;
                                                            phi_28510_ = _e9756;
                                                            phi_28507_ = (_e4104 + 1i);
                                                        }
                                                    }
                                                    let _e4140 = local_67;
                                                    phi_28517_ = (_e4140 * select(0.0069444445f, 0.0625f, _e4064));
                                                    break;
                                                }
                                            }
                                            let _e4143 = phi_28517_;
                                            phi_28521_ = _e4143;
                                            break;
                                        }
                                    }
                                    let _e4145 = phi_28521_;
                                    phi_28523_ = _e4145;
                                    break;
                                }
                                let _e4146 = (_e3855 - _e3895);
                                let _e4149 = global.member_21[3u];
                                if (_e4146 >= u32(_e4149)) {
                                    phi_28523_ = 1f;
                                    break;
                                }
                                let _e4154 = global.member_27[_e4146];
                                let _e4157 = global.member_28[_e4146];
                                let _e4159 = _e4154.xyz;
                                let _e4162 = (_e4154.w * length((_e1300 - _e4159)));
                                let _e4165 = global.member_25[0u];
                                let _e4171 = global.member_25[1u];
                                let _e4175 = (((_e1300 + (_e1307 * (_e4162 * _e4165))) + (_e3869 * (_e4162 * _e4171))) - _e4159);
                                let _e4176 = abs(_e4175);
                                let _e4179 = (_e4176.x >= _e4176.y);
                                phi_13251_ = _e4179;
                                if _e4179 {
                                    phi_13251_ = (_e4176.x >= _e4176.z);
                                }
                                let _e4183 = phi_13251_;
                                if _e4183 {
                                    phi_28489_ = select(1i, 0i, (_e4175.x > 0f));
                                    phi_28487_ = _e4176.x;
                                } else {
                                    let _e4188 = (_e4176.y >= _e4176.z);
                                    if _e4188 {
                                        phi_28490_ = select(3i, 2i, (_e4175.y > 0f));
                                    } else {
                                        phi_28490_ = select(5i, 4i, (_e4175.z > 0f));
                                    }
                                    let _e4196 = phi_28490_;
                                    phi_28489_ = _e4196;
                                    phi_28487_ = select(_e4176.z, _e4176.y, _e4188);
                                }
                                let _e4199 = phi_28489_;
                                let _e4201 = phi_28487_;
                                if (_e4201 <= 0f) {
                                    phi_28523_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4204 = local_18[_e4199];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4207 = local_19[_e4199];
                                let _e4212 = global.member_24[2u];
                                let _e4215 = (vec2<f32>(dot(_e4175, _e4204), dot(_e4175, _e4207)) / vec2((_e4201 * _e4212)));
                                let _e4219 = (_e4157.z + (_e4157.w / _e4201));
                                if (_e4219 > 1f) {
                                    phi_28523_ = 1f;
                                    break;
                                }
                                let _e4234 = global.member_24;
                                let _e4235 = _e4234.xy;
                                let _e4237 = (_e4157.xy + (vec2<f32>(f32((_e4199 - (i32(floor((f32(_e4199) / f32(3i)))) * 3i))), f32((_e4199 / 3i))) * _e4235));
                                let _e4247 = global.member_25[3u];
                                let _e4249 = (_e4237 + (vec2<f32>((0.5f + (0.5f * _e4215.x)), (0.5f - (0.5f * _e4215.y))) * _e4235));
                                let _e4251 = global.member_22;
                                let _e4252 = _e4251.xy;
                                let _e4253 = (_e4252 * 0.5f);
                                let _e4254 = (_e4237 + _e4253);
                                let _e4256 = ((_e4237 + _e4235) - _e4253);
                                let _e4261 = vec4<f32>(_e4254.x, _e4254.y, _e4256.x, _e4256.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4265 = global.member_25[2u];
                                        let _e4266 = i32(_e4265);
                                        if (_e4266 > 0i) {
                                            let _e4271 = global.member_10[3u];
                                            let _e4279 = (fract((52.982918f * fract(dot((_e3786 + vec2((5.588238f * _e4271))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28506_ = vec2<f32>(cos(_e4279), sin(_e4279));
                                            phi_28504_ = 0f;
                                            phi_28503_ = 0f;
                                            phi_28502_ = 0i;
                                            loop {
                                                let _e4286 = phi_28506_;
                                                let _e4288 = phi_28504_;
                                                let _e4290 = phi_28503_;
                                                let _e4292 = phi_28502_;
                                                local_68 = _e4290;
                                                local_69 = _e4288;
                                                if (_e4292 < _e4266) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4296 = ((f32(_e4292) + 0.5f) * (1f / f32(_e4266)));
                                                    let _e4300 = (1f - (0.5f * _e4296));
                                                    let _e4305 = clamp((_e4249 + ((_e4286 * sqrt(_e4296)) * (_e4252 * _e4247))), _e4261.xy, _e4261.zw);
                                                    let _e4310 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4305.x, _e4305.y, _e4219).xy, _e4219);
                                                    phi_28506_ = vec2<f32>(((_e4286.x * -0.7373688f) - (_e4286.y * 0.6754903f)), ((_e4286.x * 0.6754903f) + (_e4286.y * -0.7373688f)));
                                                    phi_28504_ = (_e4288 + _e4300);
                                                    phi_28503_ = (_e4290 + (_e4300 * _e4310));
                                                    phi_28502_ = (_e4292 + 1i);
                                                }
                                            }
                                            let _e4325 = local_68;
                                            let _e4327 = local_69;
                                            phi_28505_ = (_e4325 / _e4327);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4332 = global.member_22[2u];
                                                let _e4333 = i32(_e4332);
                                                if (_e4333 <= 0i) {
                                                    let _e4337 = clamp(_e4249, _e4261.xy, _e4261.zw);
                                                    let _e4342 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4337.x, _e4337.y, _e4219).xy, _e4219);
                                                    phi_28501_ = _e4342;
                                                    break;
                                                }
                                                let _e4344 = ((_e4249 / _e4252) + vec2<f32>(0.5f, 0.5f));
                                                let _e4345 = floor(_e4344);
                                                let _e4346 = (_e4344 - _e4345);
                                                let _e4348 = (_e4333 == 1i);
                                                if _e4348 {
                                                    let _e4349 = (_e4346 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4349);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4349);
                                                    let _e4355 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4346) / _e4355) - vec2<f32>(1f, 1f));
                                                    let _e4359 = local_14[1i];
                                                    local_15[1i] = ((_e4346 / _e4359) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4363 = (_e4346 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4363);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4363);
                                                    let _e4371 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4346 * 2f)) / _e4371) - vec2<f32>(2f, 2f));
                                                    let _e4376 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4346) / _e4376);
                                                    let _e4379 = local_14[2i];
                                                    local_15[2i] = ((_e4346 / _e4379) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4384 = select(3i, 2i, _e4348);
                                                phi_28494_ = 0f;
                                                phi_28491_ = 0i;
                                                loop {
                                                    let _e4386 = phi_28494_;
                                                    let _e4388 = phi_28491_;
                                                    local_70 = _e4386;
                                                    if (_e4388 < _e4384) {
                                                        phi_28500_ = _e4386;
                                                        phi_28497_ = 0i;
                                                        loop {
                                                            let _e4391 = phi_28500_;
                                                            let _e4393 = phi_28497_;
                                                            local_116 = _e4391;
                                                            if (_e4393 < _e4384) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4397 = local_15[_e4393][0u];
                                                                let _e4400 = local_15[_e4388][1u];
                                                                let _e4406 = clamp((_e4252 * ((_e4345 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4397, _e4400))), _e4261.xy, _e4261.zw);
                                                                let _e4409 = local_14[_e4393][0u];
                                                                let _e4412 = local_14[_e4388][1u];
                                                                let _e4418 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4406.x, _e4406.y, _e4219).xy, _e4219);
                                                                phi_28500_ = (_e4391 + ((_e4409 * _e4412) * _e4418));
                                                                phi_28497_ = (_e4393 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9775 = local_116;
                                                        phi_28494_ = _e9775;
                                                        phi_28491_ = (_e4388 + 1i);
                                                    }
                                                }
                                                let _e4424 = local_70;
                                                phi_28501_ = (_e4424 * select(0.0069444445f, 0.0625f, _e4348));
                                                break;
                                            }
                                        }
                                        let _e4427 = phi_28501_;
                                        phi_28505_ = _e4427;
                                        break;
                                    }
                                }
                                let _e4429 = phi_28505_;
                                phi_28523_ = _e4429;
                                break;
                            }
                        }
                        let _e4431 = phi_28523_;
                        phi_28586_ = (_e3890 * _e4431);
                    }
                    let _e4434 = phi_28586_;
                    let _e4435 = dot(_e1292, _e3869);
                    local_114 = (_e3837 + (((_e2087 * max(_e4435, 0f)) * _e4434) + (_e4434 * ((pow(max(dot(_e1292, normalize((_e3869 + _e1302))), 0f), _e2190) * _e2194) * step(0f, _e4435)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9742 = local_114;
                    phi_28312_ = _e9742;
                    phi_28308_ = (_e3839 + bitcast<u32>(1i));
                }
            }
            let _e9786 = local_117;
            phi_28310_ = _e9786;
        }
        let _e4453 = phi_28310_;
        phi_28309_ = _e4453;
    } else {
        if _e327 {
            phi_27000_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e477.x > 0f) {
                let _e4458 = textureSampleGrad(global_31, global_8, _e475, _e473.xy, _e473.zw);
                phi_27000_ = (_e4458 * _e477.x);
            }
            let _e4461 = phi_27000_;
            phi_27014_ = _e4461;
            if (_e477.y > 0f) {
                let _e4466 = textureSampleGrad(global_31, global_8, _e471, _e469.xy, _e469.zw);
                phi_27014_ = (_e4461 + (_e4466 * _e477.y));
            }
            let _e4470 = phi_27014_;
            phi_27015_ = _e4470;
            if (_e477.z > 0f) {
                let _e4475 = textureSampleGrad(global_31, global_8, _e467, _e465.xy, _e465.zw);
                phi_27015_ = (_e4470 + (_e4475 * _e477.z));
            }
            let _e4479 = phi_27015_;
            phi_27016_ = _e4479;
        } else {
            let _e4480 = textureSample(global_31, global_8, _e323);
            phi_27016_ = _e4480;
        }
        let _e4482 = phi_27016_;
        let _e4485 = global_11.member_4[0u];
        let _e4488 = clamp((_e4485 * _e4482.z), 0f, 1f);
        let _e4491 = global_11.member_4[1u];
        let _e4494 = clamp((_e4491 * _e4482.y), 0.045f, 1f);
        phi_27183_ = _e4488;
        phi_27165_ = _e4494;
        if (_e918 > 0f) {
            phi_27183_ = mix(_e4488, _e916.y, _e918);
            phi_27165_ = mix(_e4494, max(_e916.x, 0.045f), _e918);
        }
        let _e4502 = phi_27183_;
        let _e4504 = phi_27165_;
        let _e4505 = (_e4504 * _e4504);
        let _e4507 = (_e2087 * (1f - _e4502));
        let _e4509 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2087, vec3(_e4502));
        let _e4510 = (_e1283 > 0f);
        phi_27210_ = _e1292;
        if _e4510 {
            let _e4511 = dpdx(_e1300);
            let _e4512 = dpdy(_e1300);
            let _e4513 = cross(_e4511, _e4512);
            phi_27211_ = _e1292;
            if (dot(_e4513, _e4513) > 0.00000000000000000001f) {
                phi_27211_ = normalize(((normalize(_e4513) * select(1f, -1f, (dot(_e4513, _e1302) < 0f))) + (_e1292 - _e922)));
            }
            let _e4525 = phi_27211_;
            phi_27210_ = _e4525;
        }
        let _e4527 = phi_27210_;
        let _e4529 = max(dot(_e4527, _e1302), 0.0001f);
        let _e4532 = dot(_e4527, _e1296);
        let _e4533 = clamp(_e4532, 0f, 1f);
        let _e4535 = clamp(dot(_e4527, _e1304), 0f, 1f);
        let _e4537 = clamp(dot(_e1302, _e1304), 0f, 1f);
        phi_27215_ = _e4529;
        phi_27214_ = _e4537;
        if _e4510 {
            phi_27215_ = max(_e4529, 0.5f);
            phi_27214_ = max(_e4537, 0.5f);
        }
        let _e4541 = phi_27215_;
        let _e4543 = phi_27214_;
        let _e4546 = (vec3<f32>(1f, 1f, 1f) - _e4509);
        let _e4548 = (_e4509 + (_e4546 * pow((1f - _e4543), 5f)));
        let _e4549 = (_e4505 * _e4505);
        let _e4551 = (_e4549 - 1f);
        let _e4553 = (((_e4535 * _e4535) * _e4551) + 1f);
        let _e4558 = (1f - _e4549);
        let _e4561 = sqrt((((_e4541 * _e4541) * _e4558) + _e4549));
        let _e4580 = ((((((vec3<f32>(1f, 1f, 1f) - _e4548) * _e4507) * clamp(dot(_e1292, _e1296), 0f, 1f)) + (((_e4548 * ((_e4549 / ((3.1415927f * _e4553) * _e4553)) * (0.5f / max(((_e4533 * _e4561) + (_e4541 * sqrt((((_e4533 * _e4533) * _e4558) + _e4549)))), 0.00001f)))) * 3.1415927f) * _e4533)) * _e2094) * _e2085);
        phi_27343_ = _e4580;
        if _e4510 {
            phi_27343_ = (_e4580 + (((((_e4507 * _e2094) * _e2085) * _e1283) * clamp(-(_e4532), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1302), _e1296), 0f, 1f), 3f)))));
        }
        let _e4596 = phi_27343_;
        let _e4599 = global.member_29[0u];
        let _e4600 = (_e4599 > 0.5f);
        if _e4600 {
            let _e4605 = textureSample(global_9, global_10, (((vec2<f32>(_e4541, _e4504) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4608 = global.member_29;
            let _e4615 = ((_e4608.z * _e1292.x) - (_e4608.w * _e1292.z));
            let _e4619 = ((_e4608.w * _e1292.x) + (_e4608.z * _e1292.z));
            let _e4623 = (1.092548f * _e4615);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1292.y), (0.488603f * _e4619), (0.488603f * _e4615), (_e4623 * _e1292.y), ((1.092548f * _e1292.y) * _e4619), (0.315392f * (((3f * _e4619) * _e4619) - 1f)), (_e4623 * _e4619), (0.546274f * ((_e4615 * _e4615) - (_e1292.y * _e1292.y))));
            phi_27247_ = vec3<f32>(0f, 0f, 0f);
            phi_27246_ = 0i;
            loop {
                let _e4638 = phi_27247_;
                let _e4640 = phi_27246_;
                local_71 = _e4638;
                if (_e4640 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4644 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e4640, 0i)), 0i);
                    let _e4647 = local_13[_e4640];
                    phi_27247_ = (_e4638 + (_e4644.xyz * _e4647));
                    phi_27246_ = (_e4640 + 1i);
                }
            }
            let _e4652 = local_71;
            let _e4656 = global.member_29[1u];
            let _e4659 = reflect(-(_e1302), _e4527);
            let _e4676 = vec2<f32>(((atan2(((_e4608.z * _e4659.x) - (_e4608.w * _e4659.z)), -(((_e4608.w * _e4659.x) + (_e4608.z * _e4659.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4659.y, -1f, 1f)) * 0.31830987f));
            let _e4677 = (_e4504 * 5f);
            let _e4679 = min(i32(_e4677), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4681 = local_11[_e4679];
            let _e4685 = ((_e4676 * vec2<f32>(_e4681.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4686 = floor(_e4685);
            let _e4687 = (_e4685 - _e4686);
            let _e4689 = i32(_e4686.x);
            let _e4691 = i32(_e4686.y);
            phi_27250_ = _e4689;
            if (_e4689 < 0i) {
                phi_27250_ = (_e4689 + _e4681.z);
            }
            let _e4696 = phi_27250_;
            phi_27251_ = _e4696;
            if (_e4696 >= _e4681.z) {
                phi_27251_ = (_e4696 - _e4681.z);
            }
            let _e4701 = phi_27251_;
            let _e4702 = (_e4701 + 1i);
            let _e4704 = select(_e4702, 0i, (_e4702 == _e4681.z));
            let _e4708 = min((_e4691 + 1i), (_e4681.w - 1i));
            let _e4709 = max(_e4691, 0i);
            let _e4710 = _e4681.xy;
            let _e4713 = textureLoad(global_7, (_e4710 + vec2<i32>(_e4701, _e4709)), 0i);
            let _e4717 = textureLoad(global_7, (_e4710 + vec2<i32>(_e4704, _e4709)), 0i);
            let _e4721 = textureLoad(global_7, (_e4710 + vec2<i32>(_e4701, _e4708)), 0i);
            let _e4725 = textureLoad(global_7, (_e4710 + vec2<i32>(_e4704, _e4708)), 0i);
            let _e4728 = vec3(_e4687.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4736 = local_12[(_e4679 + 1i)];
            let _e4740 = ((_e4676 * vec2<f32>(_e4736.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4741 = floor(_e4740);
            let _e4742 = (_e4740 - _e4741);
            let _e4744 = i32(_e4741.x);
            let _e4746 = i32(_e4741.y);
            phi_27257_ = _e4744;
            if (_e4744 < 0i) {
                phi_27257_ = (_e4744 + _e4736.z);
            }
            let _e4751 = phi_27257_;
            phi_27258_ = _e4751;
            if (_e4751 >= _e4736.z) {
                phi_27258_ = (_e4751 - _e4736.z);
            }
            let _e4756 = phi_27258_;
            let _e4757 = (_e4756 + 1i);
            let _e4759 = select(_e4757, 0i, (_e4757 == _e4736.z));
            let _e4763 = min((_e4746 + 1i), (_e4736.w - 1i));
            let _e4764 = max(_e4746, 0i);
            let _e4765 = _e4736.xy;
            let _e4768 = textureLoad(global_7, (_e4765 + vec2<i32>(_e4756, _e4764)), 0i);
            let _e4772 = textureLoad(global_7, (_e4765 + vec2<i32>(_e4759, _e4764)), 0i);
            let _e4776 = textureLoad(global_7, (_e4765 + vec2<i32>(_e4756, _e4763)), 0i);
            let _e4780 = textureLoad(global_7, (_e4765 + vec2<i32>(_e4759, _e4763)), 0i);
            let _e4783 = vec3(_e4742.x);
            phi_27301_ = (max(_e4652, vec3<f32>(0f, 0f, 0f)) * _e4656);
            phi_27289_ = _e4605.xy;
            phi_27265_ = (mix(mix(mix(_e4713.xyz, _e4717.xyz, _e4728), mix(_e4721.xyz, _e4725.xyz, _e4728), vec3(_e4687.y)), mix(mix(_e4768.xyz, _e4772.xyz, _e4783), mix(_e4776.xyz, _e4780.xyz, _e4783), vec3(_e4742.y)), vec3((_e4677 - f32(_e4679)))) * _e4656);
        } else {
            let _e4795 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4504) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4808 = global.member_9;
            let _e4809 = _e4808.xyz;
            let _e4811 = global.member_8;
            let _e4812 = _e4811.xyz;
            let _e4820 = global.member_8[3u];
            let _e4821 = (mix(_e4809, _e4812, vec3(((_e1292.y * 0.5f) + 0.5f))) * _e4820);
            phi_27301_ = _e4821;
            phi_27289_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4795.x * _e4795.x), exp2((-9.28f * _e4541))) * _e4795.x) + _e4795.y)) + _e4795.zw);
            phi_27265_ = mix((mix(_e4809, _e4812, vec3(((reflect(-(_e1302), _e4527).y * 0.5f) + 0.5f))) * _e4820), _e4821, vec3(_e4504));
        }
        let _e4833 = phi_27301_;
        let _e4835 = phi_27289_;
        let _e4837 = phi_27265_;
        phi_5916_ = _e2095;
        if _e2095 {
            let _e4840 = global.member_33[2u];
            phi_5916_ = (_e4840 > 0.5f);
        }
        let _e4843 = phi_5916_;
        phi_27310_ = _e4837;
        if _e4843 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4846 = global.member_31;
                    let _e4847 = _e4846.xyz;
                    let _e4850 = global.member_33[0u];
                    let _e4855 = global.member_31[3u];
                    let _e4864 = global.member_32[1u];
                    let _e4870 = global.member_32[0u];
                    let _e4873 = (((_e4870 * (1f - smoothstep((_e4850 * 0.5f), _e4850, abs((dot(_e4847, _e1300) - _e4855))))) * smoothstep(0.5f, 0.9f, dot(_e1307, _e4847))) * (1f - smoothstep((_e4864 * 0.5f), _e4864, _e4504)));
                    if (_e4873 <= 0f) {
                        phi_27286_ = _e4837;
                        break;
                    }
                    let _e4880 = global.member_32[3u];
                    let _e4882 = (_e1300 + ((_e1292 - (_e4847 * dot(_e1292, _e4847))) * _e4880));
                    let _e4884 = global.member_30;
                    let _e4889 = (_e4884 * vec4<f32>(_e4882.x, _e4882.y, _e4882.z, 1f));
                    let _e4901 = global.member_32[2u];
                    phi_27285_ = 0f;
                    phi_27284_ = vec3<f32>(0f, 0f, 0f);
                    phi_27283_ = 0i;
                    loop {
                        let _e4904 = phi_27285_;
                        let _e4906 = phi_27284_;
                        let _e4908 = phi_27283_;
                        local_72 = _e4906;
                        local_73 = _e4904;
                        if (_e4908 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4910 = f32(_e4908);
                            let _e4915 = (_e4910 * 2.3999631f);
                            let _e4919 = global.member_33[1u];
                            let _e4924 = ((((vec2<f32>(_e4889.x, -(_e4889.y)) / vec2(_e4889.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4915) * _e4919), sin(_e4915)) * (sqrt(((_e4910 + 0.5f) * 0.083333336f)) * (_e4901 * _e4504))));
                            let _e4926 = min(_e4924, (vec2<f32>(1f, 1f) - _e4924));
                            let _e4930 = smoothstep(0f, 0.04f, min(_e4926.x, _e4926.y));
                            let _e4932 = textureSampleLevel(global_25, global_8, clamp(_e4924, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4933 = _e4932.xyz;
                            phi_27285_ = (_e4904 + (_e4932.w * _e4930));
                            phi_27284_ = (_e4906 + ((_e4933 / (vec3<f32>(1f, 1f, 1f) - min(_e4933, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4930));
                            phi_27283_ = (_e4908 + 1i);
                        }
                    }
                    let _e4944 = local_72;
                    let _e4947 = local_73;
                    phi_27286_ = mix(_e4837, ((_e4944 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4837 * (1f - (_e4947 * 0.083333336f)))), vec3(_e4873));
                    break;
                }
            }
            let _e4955 = phi_27286_;
            phi_27310_ = _e4955;
        }
        let _e4957 = phi_27310_;
        let _e4962 = ((_e4509 * _e4835.x) + vec3(_e4835.y));
        let _e4964 = ((vec3<f32>(1f, 1f, 1f) - _e4962) * _e4507);
        let _e4969 = (_e4596 + (((_e4964 * _e4833) + (_e4962 * _e4957)) * _e2181));
        let _e4972 = global.member_34[0u];
        let _e4975 = global.member_34[1u];
        phi_27893_ = _e4969;
        phi_27838_ = _e4957;
        phi_27785_ = _e4833;
        if ((_e4972 + _e4975) > 0.5f) {
            if (_e4975 > 0.5f) {
                phi_27350_ = _e4833;
                phi_27349_ = 0i;
                loop {
                    let _e4982 = phi_27350_;
                    let _e4984 = phi_27349_;
                    local_118 = _e4982;
                    if (_e4984 < i32(_e4975)) {
                        let _e4987 = (8i * (i32(_e4972) + _e4984));
                        let _e4991 = global_6.member[(_e4987 + 3i)];
                        let _e4992 = bitcast<vec4<f32>>(_e4991);
                        let _e4995 = global_6.member[_e4987];
                        let _e4996 = bitcast<vec4<f32>>(_e4995);
                        let _e5000 = global_6.member[(_e4987 + 1i)];
                        let _e5001 = bitcast<vec4<f32>>(_e5000);
                        let _e5005 = global_6.member[(_e4987 + 2i)];
                        let _e5006 = bitcast<vec4<f32>>(_e5005);
                        let _e5007 = _e4996.xyz;
                        let _e5011 = _e5001.xyz;
                        let _e5015 = _e5006.xyz;
                        let _e5019 = vec3<f32>((dot(_e5007, _e1300) + _e4996.w), (dot(_e5011, _e1300) + _e5001.w), (dot(_e5015, _e1300) + _e5006.w));
                        let _e5020 = _e4992.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5024 = (_e5020 - abs(_e5019));
                                let _e5029 = min(_e5024.x, min(_e5024.y, _e5024.z));
                                if (_e5029 <= 0f) {
                                    phi_28132_ = 0f;
                                    break;
                                }
                                if (_e4992.w <= 0f) {
                                    phi_28132_ = 1f;
                                    break;
                                }
                                let _e5033 = min((_e5029 / _e4992.w), 1f);
                                phi_28132_ = ((_e5033 * _e5033) * (3f - (2f * _e5033)));
                                break;
                            }
                        }
                        let _e5039 = phi_28132_;
                        if (_e5039 <= 0f) {
                            phi_28649_ = _e4982;
                            continue;
                        }
                        let _e5044 = global_6.member[(_e4987 + 4i)];
                        let _e5046 = bitcast<vec4<f32>>(_e5044).xyz;
                        let _e5050 = global_6.member[(_e4987 + 5i)];
                        let _e5051 = bitcast<vec4<f32>>(_e5050);
                        let _e5056 = global_6.member[(_e4987 + 6i)][0u];
                        let _e5057 = bitcast<i32>(_e5056);
                        let _e5058 = dot(_e5007, _e1292);
                        let _e5059 = dot(_e5011, _e1292);
                        let _e5060 = dot(_e5015, _e1292);
                        let _e5061 = vec3<f32>(_e5058, _e5059, _e5060);
                        let _e5067 = ((_e1300 + (_e1292 * _e5051.x)) + (_e1302 * _e5051.y));
                        let _e5082 = clamp(((((vec3<f32>((dot(_e5007, _e5067) + _e4996.w), (dot(_e5011, _e5067) + _e5001.w), (dot(_e5015, _e5067) + _e5006.w)) + _e5020) / max((_e5020 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5046) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5046 - vec3<f32>(1f, 1f, 1f)));
                        let _e5083 = vec3<i32>(_e5046);
                        let _e5087 = min(vec3<i32>(_e5082), max((_e5083 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5089 = (_e5082 - vec3<f32>(_e5087));
                        let _e5090 = (0.488603f * _e5059);
                        let _e5091 = (0.488603f * _e5060);
                        let _e5092 = (0.488603f * _e5058);
                        let _e5093 = (1.092548f * _e5058);
                        let _e5094 = (_e5093 * _e5059);
                        let _e5096 = ((1.092548f * _e5059) * _e5060);
                        let _e5100 = (0.315392f * (((3f * _e5060) * _e5060) - 1f));
                        let _e5101 = (_e5093 * _e5060);
                        let _e5105 = (0.546274f * ((_e5058 * _e5058) - (_e5059 * _e5059)));
                        let _e5106 = (_e5083 - vec3<i32>(1i, 1i, 1i));
                        let _e5107 = min(_e5087, _e5106);
                        let _e5118 = (_e5057 + ((_e5107.x + (_e5083.x * (_e5107.y + (_e5083.y * _e5107.z)))) * 4i));
                        let _e5119 = (vec3<f32>(1f, 1f, 1f) - _e5089);
                        let _e5126 = ((((((vec3<f32>(_e5107) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5046) * _e5020) * 2f) - _e5020) - _e5019);
                        let _e5132 = (dot((_e5126 * inverseSqrt(max(dot(_e5126, _e5126), 0.0000000001f))), _e5061) + 1f);
                        let _e5135 = (_e5119.x * _e5119.y);
                        let _e5142 = (_e5118 + 3i);
                        let _e5146 = global_6.member[_e5142][1u];
                        let _e5151 = (((_e5135 * _e5119.z) * ((0.25f * (_e5132 * _e5132)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5146).y > 0.5f)));
                        let _e5154 = global_6.member[_e5118];
                        let _e5158 = global_6.member[(_e5118 + 1i)];
                        let _e5162 = global_6.member[(_e5118 + 2i)];
                        let _e5165 = global_6.member[_e5142];
                        let _e5167 = unpack2x16float(_e5154.x);
                        let _e5169 = unpack2x16float(_e5154.y);
                        let _e5171 = unpack2x16float(_e5154.z);
                        let _e5173 = unpack2x16float(_e5154.w);
                        let _e5175 = unpack2x16float(_e5158.x);
                        let _e5177 = unpack2x16float(_e5158.y);
                        let _e5179 = unpack2x16float(_e5158.z);
                        let _e5181 = unpack2x16float(_e5158.w);
                        let _e5183 = unpack2x16float(_e5162.x);
                        let _e5185 = unpack2x16float(_e5162.y);
                        let _e5187 = unpack2x16float(_e5162.z);
                        let _e5189 = unpack2x16float(_e5162.w);
                        let _e5191 = unpack2x16float(_e5165.x);
                        let _e5247 = ((((((((((vec3<f32>(_e5167.x, _e5167.y, _e5169.x) * 0.282095f) + (vec3<f32>(_e5169.y, _e5171.x, _e5171.y) * _e5090)) + (vec3<f32>(_e5173.x, _e5173.y, _e5175.x) * _e5091)) + (vec3<f32>(_e5175.y, _e5177.x, _e5177.y) * _e5092)) + (vec3<f32>(_e5179.x, _e5179.y, _e5181.x) * _e5094)) + (vec3<f32>(_e5181.y, _e5183.x, _e5183.y) * _e5096)) + (vec3<f32>(_e5185.x, _e5185.y, _e5187.x) * _e5100)) + (vec3<f32>(_e5187.y, _e5189.x, _e5189.y) * _e5101)) + (vec3<f32>(_e5191.x, _e5191.y, unpack2x16float(_e5165.y).x) * _e5105)) * _e5151);
                        let _e5253 = min((_e5087 + vec3<i32>(1i, 0i, 0i)), _e5106);
                        let _e5262 = (_e5057 + ((_e5253.x + (_e5083.x * (_e5253.y + (_e5083.y * _e5253.z)))) * 4i));
                        let _e5269 = ((((((vec3<f32>(_e5253) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5046) * _e5020) * 2f) - _e5020) - _e5019);
                        let _e5275 = (dot((_e5269 * inverseSqrt(max(dot(_e5269, _e5269), 0.0000000001f))), _e5061) + 1f);
                        let _e5277 = (_e5089.x * _e5119.y);
                        let _e5283 = (_e5262 + 3i);
                        let _e5287 = global_6.member[_e5283][1u];
                        let _e5292 = (((_e5277 * _e5119.z) * ((0.25f * (_e5275 * _e5275)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5287).y > 0.5f)));
                        let _e5295 = global_6.member[_e5262];
                        let _e5299 = global_6.member[(_e5262 + 1i)];
                        let _e5303 = global_6.member[(_e5262 + 2i)];
                        let _e5306 = global_6.member[_e5283];
                        let _e5308 = unpack2x16float(_e5295.x);
                        let _e5310 = unpack2x16float(_e5295.y);
                        let _e5312 = unpack2x16float(_e5295.z);
                        let _e5314 = unpack2x16float(_e5295.w);
                        let _e5316 = unpack2x16float(_e5299.x);
                        let _e5318 = unpack2x16float(_e5299.y);
                        let _e5320 = unpack2x16float(_e5299.z);
                        let _e5322 = unpack2x16float(_e5299.w);
                        let _e5324 = unpack2x16float(_e5303.x);
                        let _e5326 = unpack2x16float(_e5303.y);
                        let _e5328 = unpack2x16float(_e5303.z);
                        let _e5330 = unpack2x16float(_e5303.w);
                        let _e5332 = unpack2x16float(_e5306.x);
                        let _e5388 = ((((((((((vec3<f32>(_e5308.x, _e5308.y, _e5310.x) * 0.282095f) + (vec3<f32>(_e5310.y, _e5312.x, _e5312.y) * _e5090)) + (vec3<f32>(_e5314.x, _e5314.y, _e5316.x) * _e5091)) + (vec3<f32>(_e5316.y, _e5318.x, _e5318.y) * _e5092)) + (vec3<f32>(_e5320.x, _e5320.y, _e5322.x) * _e5094)) + (vec3<f32>(_e5322.y, _e5324.x, _e5324.y) * _e5096)) + (vec3<f32>(_e5326.x, _e5326.y, _e5328.x) * _e5100)) + (vec3<f32>(_e5328.y, _e5330.x, _e5330.y) * _e5101)) + (vec3<f32>(_e5332.x, _e5332.y, unpack2x16float(_e5306.y).x) * _e5105)) * _e5292);
                        let _e5395 = min((_e5087 + vec3<i32>(0i, 1i, 0i)), _e5106);
                        let _e5404 = (_e5057 + ((_e5395.x + (_e5083.x * (_e5395.y + (_e5083.y * _e5395.z)))) * 4i));
                        let _e5411 = ((((((vec3<f32>(_e5395) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5046) * _e5020) * 2f) - _e5020) - _e5019);
                        let _e5417 = (dot((_e5411 * inverseSqrt(max(dot(_e5411, _e5411), 0.0000000001f))), _e5061) + 1f);
                        let _e5419 = (_e5119.x * _e5089.y);
                        let _e5425 = (_e5404 + 3i);
                        let _e5429 = global_6.member[_e5425][1u];
                        let _e5434 = (((_e5419 * _e5119.z) * ((0.25f * (_e5417 * _e5417)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5429).y > 0.5f)));
                        let _e5437 = global_6.member[_e5404];
                        let _e5441 = global_6.member[(_e5404 + 1i)];
                        let _e5445 = global_6.member[(_e5404 + 2i)];
                        let _e5448 = global_6.member[_e5425];
                        let _e5450 = unpack2x16float(_e5437.x);
                        let _e5452 = unpack2x16float(_e5437.y);
                        let _e5454 = unpack2x16float(_e5437.z);
                        let _e5456 = unpack2x16float(_e5437.w);
                        let _e5458 = unpack2x16float(_e5441.x);
                        let _e5460 = unpack2x16float(_e5441.y);
                        let _e5462 = unpack2x16float(_e5441.z);
                        let _e5464 = unpack2x16float(_e5441.w);
                        let _e5466 = unpack2x16float(_e5445.x);
                        let _e5468 = unpack2x16float(_e5445.y);
                        let _e5470 = unpack2x16float(_e5445.z);
                        let _e5472 = unpack2x16float(_e5445.w);
                        let _e5474 = unpack2x16float(_e5448.x);
                        let _e5530 = ((((((((((vec3<f32>(_e5450.x, _e5450.y, _e5452.x) * 0.282095f) + (vec3<f32>(_e5452.y, _e5454.x, _e5454.y) * _e5090)) + (vec3<f32>(_e5456.x, _e5456.y, _e5458.x) * _e5091)) + (vec3<f32>(_e5458.y, _e5460.x, _e5460.y) * _e5092)) + (vec3<f32>(_e5462.x, _e5462.y, _e5464.x) * _e5094)) + (vec3<f32>(_e5464.y, _e5466.x, _e5466.y) * _e5096)) + (vec3<f32>(_e5468.x, _e5468.y, _e5470.x) * _e5100)) + (vec3<f32>(_e5470.y, _e5472.x, _e5472.y) * _e5101)) + (vec3<f32>(_e5474.x, _e5474.y, unpack2x16float(_e5448.y).x) * _e5105)) * _e5434);
                        let _e5537 = min((_e5087 + vec3<i32>(1i, 1i, 0i)), _e5106);
                        let _e5546 = (_e5057 + ((_e5537.x + (_e5083.x * (_e5537.y + (_e5083.y * _e5537.z)))) * 4i));
                        let _e5553 = ((((((vec3<f32>(_e5537) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5046) * _e5020) * 2f) - _e5020) - _e5019);
                        let _e5559 = (dot((_e5553 * inverseSqrt(max(dot(_e5553, _e5553), 0.0000000001f))), _e5061) + 1f);
                        let _e5560 = (_e5089.x * _e5089.y);
                        let _e5566 = (_e5546 + 3i);
                        let _e5570 = global_6.member[_e5566][1u];
                        let _e5575 = (((_e5560 * _e5119.z) * ((0.25f * (_e5559 * _e5559)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5570).y > 0.5f)));
                        let _e5578 = global_6.member[_e5546];
                        let _e5582 = global_6.member[(_e5546 + 1i)];
                        let _e5586 = global_6.member[(_e5546 + 2i)];
                        let _e5589 = global_6.member[_e5566];
                        let _e5591 = unpack2x16float(_e5578.x);
                        let _e5593 = unpack2x16float(_e5578.y);
                        let _e5595 = unpack2x16float(_e5578.z);
                        let _e5597 = unpack2x16float(_e5578.w);
                        let _e5599 = unpack2x16float(_e5582.x);
                        let _e5601 = unpack2x16float(_e5582.y);
                        let _e5603 = unpack2x16float(_e5582.z);
                        let _e5605 = unpack2x16float(_e5582.w);
                        let _e5607 = unpack2x16float(_e5586.x);
                        let _e5609 = unpack2x16float(_e5586.y);
                        let _e5611 = unpack2x16float(_e5586.z);
                        let _e5613 = unpack2x16float(_e5586.w);
                        let _e5615 = unpack2x16float(_e5589.x);
                        let _e5671 = ((((((((((vec3<f32>(_e5591.x, _e5591.y, _e5593.x) * 0.282095f) + (vec3<f32>(_e5593.y, _e5595.x, _e5595.y) * _e5090)) + (vec3<f32>(_e5597.x, _e5597.y, _e5599.x) * _e5091)) + (vec3<f32>(_e5599.y, _e5601.x, _e5601.y) * _e5092)) + (vec3<f32>(_e5603.x, _e5603.y, _e5605.x) * _e5094)) + (vec3<f32>(_e5605.y, _e5607.x, _e5607.y) * _e5096)) + (vec3<f32>(_e5609.x, _e5609.y, _e5611.x) * _e5100)) + (vec3<f32>(_e5611.y, _e5613.x, _e5613.y) * _e5101)) + (vec3<f32>(_e5615.x, _e5615.y, unpack2x16float(_e5589.y).x) * _e5105)) * _e5575);
                        let _e5678 = min((_e5087 + vec3<i32>(0i, 0i, 1i)), _e5106);
                        let _e5687 = (_e5057 + ((_e5678.x + (_e5083.x * (_e5678.y + (_e5083.y * _e5678.z)))) * 4i));
                        let _e5694 = ((((((vec3<f32>(_e5678) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5046) * _e5020) * 2f) - _e5020) - _e5019);
                        let _e5700 = (dot((_e5694 * inverseSqrt(max(dot(_e5694, _e5694), 0.0000000001f))), _e5061) + 1f);
                        let _e5707 = (_e5687 + 3i);
                        let _e5711 = global_6.member[_e5707][1u];
                        let _e5716 = (((_e5135 * _e5089.z) * ((0.25f * (_e5700 * _e5700)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5711).y > 0.5f)));
                        let _e5719 = global_6.member[_e5687];
                        let _e5723 = global_6.member[(_e5687 + 1i)];
                        let _e5727 = global_6.member[(_e5687 + 2i)];
                        let _e5730 = global_6.member[_e5707];
                        let _e5732 = unpack2x16float(_e5719.x);
                        let _e5734 = unpack2x16float(_e5719.y);
                        let _e5736 = unpack2x16float(_e5719.z);
                        let _e5738 = unpack2x16float(_e5719.w);
                        let _e5740 = unpack2x16float(_e5723.x);
                        let _e5742 = unpack2x16float(_e5723.y);
                        let _e5744 = unpack2x16float(_e5723.z);
                        let _e5746 = unpack2x16float(_e5723.w);
                        let _e5748 = unpack2x16float(_e5727.x);
                        let _e5750 = unpack2x16float(_e5727.y);
                        let _e5752 = unpack2x16float(_e5727.z);
                        let _e5754 = unpack2x16float(_e5727.w);
                        let _e5756 = unpack2x16float(_e5730.x);
                        let _e5812 = ((((((((((vec3<f32>(_e5732.x, _e5732.y, _e5734.x) * 0.282095f) + (vec3<f32>(_e5734.y, _e5736.x, _e5736.y) * _e5090)) + (vec3<f32>(_e5738.x, _e5738.y, _e5740.x) * _e5091)) + (vec3<f32>(_e5740.y, _e5742.x, _e5742.y) * _e5092)) + (vec3<f32>(_e5744.x, _e5744.y, _e5746.x) * _e5094)) + (vec3<f32>(_e5746.y, _e5748.x, _e5748.y) * _e5096)) + (vec3<f32>(_e5750.x, _e5750.y, _e5752.x) * _e5100)) + (vec3<f32>(_e5752.y, _e5754.x, _e5754.y) * _e5101)) + (vec3<f32>(_e5756.x, _e5756.y, unpack2x16float(_e5730.y).x) * _e5105)) * _e5716);
                        let _e5819 = min((_e5087 + vec3<i32>(1i, 0i, 1i)), _e5106);
                        let _e5828 = (_e5057 + ((_e5819.x + (_e5083.x * (_e5819.y + (_e5083.y * _e5819.z)))) * 4i));
                        let _e5835 = ((((((vec3<f32>(_e5819) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5046) * _e5020) * 2f) - _e5020) - _e5019);
                        let _e5841 = (dot((_e5835 * inverseSqrt(max(dot(_e5835, _e5835), 0.0000000001f))), _e5061) + 1f);
                        let _e5847 = (_e5828 + 3i);
                        let _e5851 = global_6.member[_e5847][1u];
                        let _e5856 = (((_e5277 * _e5089.z) * ((0.25f * (_e5841 * _e5841)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5851).y > 0.5f)));
                        let _e5859 = global_6.member[_e5828];
                        let _e5863 = global_6.member[(_e5828 + 1i)];
                        let _e5867 = global_6.member[(_e5828 + 2i)];
                        let _e5870 = global_6.member[_e5847];
                        let _e5872 = unpack2x16float(_e5859.x);
                        let _e5874 = unpack2x16float(_e5859.y);
                        let _e5876 = unpack2x16float(_e5859.z);
                        let _e5878 = unpack2x16float(_e5859.w);
                        let _e5880 = unpack2x16float(_e5863.x);
                        let _e5882 = unpack2x16float(_e5863.y);
                        let _e5884 = unpack2x16float(_e5863.z);
                        let _e5886 = unpack2x16float(_e5863.w);
                        let _e5888 = unpack2x16float(_e5867.x);
                        let _e5890 = unpack2x16float(_e5867.y);
                        let _e5892 = unpack2x16float(_e5867.z);
                        let _e5894 = unpack2x16float(_e5867.w);
                        let _e5896 = unpack2x16float(_e5870.x);
                        let _e5952 = ((((((((((vec3<f32>(_e5872.x, _e5872.y, _e5874.x) * 0.282095f) + (vec3<f32>(_e5874.y, _e5876.x, _e5876.y) * _e5090)) + (vec3<f32>(_e5878.x, _e5878.y, _e5880.x) * _e5091)) + (vec3<f32>(_e5880.y, _e5882.x, _e5882.y) * _e5092)) + (vec3<f32>(_e5884.x, _e5884.y, _e5886.x) * _e5094)) + (vec3<f32>(_e5886.y, _e5888.x, _e5888.y) * _e5096)) + (vec3<f32>(_e5890.x, _e5890.y, _e5892.x) * _e5100)) + (vec3<f32>(_e5892.y, _e5894.x, _e5894.y) * _e5101)) + (vec3<f32>(_e5896.x, _e5896.y, unpack2x16float(_e5870.y).x) * _e5105)) * _e5856);
                        let _e5959 = min((_e5087 + vec3<i32>(0i, 1i, 1i)), _e5106);
                        let _e5968 = (_e5057 + ((_e5959.x + (_e5083.x * (_e5959.y + (_e5083.y * _e5959.z)))) * 4i));
                        let _e5975 = ((((((vec3<f32>(_e5959) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5046) * _e5020) * 2f) - _e5020) - _e5019);
                        let _e5981 = (dot((_e5975 * inverseSqrt(max(dot(_e5975, _e5975), 0.0000000001f))), _e5061) + 1f);
                        let _e5987 = (_e5968 + 3i);
                        let _e5991 = global_6.member[_e5987][1u];
                        let _e5996 = (((_e5419 * _e5089.z) * ((0.25f * (_e5981 * _e5981)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5991).y > 0.5f)));
                        let _e5999 = global_6.member[_e5968];
                        let _e6003 = global_6.member[(_e5968 + 1i)];
                        let _e6007 = global_6.member[(_e5968 + 2i)];
                        let _e6010 = global_6.member[_e5987];
                        let _e6012 = unpack2x16float(_e5999.x);
                        let _e6014 = unpack2x16float(_e5999.y);
                        let _e6016 = unpack2x16float(_e5999.z);
                        let _e6018 = unpack2x16float(_e5999.w);
                        let _e6020 = unpack2x16float(_e6003.x);
                        let _e6022 = unpack2x16float(_e6003.y);
                        let _e6024 = unpack2x16float(_e6003.z);
                        let _e6026 = unpack2x16float(_e6003.w);
                        let _e6028 = unpack2x16float(_e6007.x);
                        let _e6030 = unpack2x16float(_e6007.y);
                        let _e6032 = unpack2x16float(_e6007.z);
                        let _e6034 = unpack2x16float(_e6007.w);
                        let _e6036 = unpack2x16float(_e6010.x);
                        let _e6092 = ((((((((((vec3<f32>(_e6012.x, _e6012.y, _e6014.x) * 0.282095f) + (vec3<f32>(_e6014.y, _e6016.x, _e6016.y) * _e5090)) + (vec3<f32>(_e6018.x, _e6018.y, _e6020.x) * _e5091)) + (vec3<f32>(_e6020.y, _e6022.x, _e6022.y) * _e5092)) + (vec3<f32>(_e6024.x, _e6024.y, _e6026.x) * _e5094)) + (vec3<f32>(_e6026.y, _e6028.x, _e6028.y) * _e5096)) + (vec3<f32>(_e6030.x, _e6030.y, _e6032.x) * _e5100)) + (vec3<f32>(_e6032.y, _e6034.x, _e6034.y) * _e5101)) + (vec3<f32>(_e6036.x, _e6036.y, unpack2x16float(_e6010.y).x) * _e5105)) * _e5996);
                        let _e6099 = min((_e5087 + vec3<i32>(1i, 1i, 1i)), _e5106);
                        let _e6108 = (_e5057 + ((_e6099.x + (_e5083.x * (_e6099.y + (_e5083.y * _e6099.z)))) * 4i));
                        let _e6115 = ((((((vec3<f32>(_e6099) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5046) * _e5020) * 2f) - _e5020) - _e5019);
                        let _e6121 = (dot((_e6115 * inverseSqrt(max(dot(_e6115, _e6115), 0.0000000001f))), _e5061) + 1f);
                        let _e6127 = (_e6108 + 3i);
                        let _e6131 = global_6.member[_e6127][1u];
                        let _e6136 = (((_e5560 * _e5089.z) * ((0.25f * (_e6121 * _e6121)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6131).y > 0.5f)));
                        let _e6139 = global_6.member[_e6108];
                        let _e6143 = global_6.member[(_e6108 + 1i)];
                        let _e6147 = global_6.member[(_e6108 + 2i)];
                        let _e6150 = global_6.member[_e6127];
                        let _e6152 = unpack2x16float(_e6139.x);
                        let _e6154 = unpack2x16float(_e6139.y);
                        let _e6156 = unpack2x16float(_e6139.z);
                        let _e6158 = unpack2x16float(_e6139.w);
                        let _e6160 = unpack2x16float(_e6143.x);
                        let _e6162 = unpack2x16float(_e6143.y);
                        let _e6164 = unpack2x16float(_e6143.z);
                        let _e6166 = unpack2x16float(_e6143.w);
                        let _e6168 = unpack2x16float(_e6147.x);
                        let _e6170 = unpack2x16float(_e6147.y);
                        let _e6172 = unpack2x16float(_e6147.z);
                        let _e6174 = unpack2x16float(_e6147.w);
                        let _e6176 = unpack2x16float(_e6150.x);
                        let _e6232 = ((((((((((vec3<f32>(_e6152.x, _e6152.y, _e6154.x) * 0.282095f) + (vec3<f32>(_e6154.y, _e6156.x, _e6156.y) * _e5090)) + (vec3<f32>(_e6158.x, _e6158.y, _e6160.x) * _e5091)) + (vec3<f32>(_e6160.y, _e6162.x, _e6162.y) * _e5092)) + (vec3<f32>(_e6164.x, _e6164.y, _e6166.x) * _e5094)) + (vec3<f32>(_e6166.y, _e6168.x, _e6168.y) * _e5096)) + (vec3<f32>(_e6170.x, _e6170.y, _e6172.x) * _e5100)) + (vec3<f32>(_e6172.y, _e6174.x, _e6174.y) * _e5101)) + (vec3<f32>(_e6176.x, _e6176.y, unpack2x16float(_e6150.y).x) * _e5105)) * _e6136);
                        let _e6237 = (((((((vec4<f32>(_e5247.x, _e5247.y, _e5247.z, _e5151) + vec4<f32>(_e5388.x, _e5388.y, _e5388.z, _e5292)) + vec4<f32>(_e5530.x, _e5530.y, _e5530.z, _e5434)) + vec4<f32>(_e5671.x, _e5671.y, _e5671.z, _e5575)) + vec4<f32>(_e5812.x, _e5812.y, _e5812.z, _e5716)) + vec4<f32>(_e5952.x, _e5952.y, _e5952.z, _e5856)) + vec4<f32>(_e6092.x, _e6092.y, _e6092.z, _e5996)) + vec4<f32>(_e6232.x, _e6232.y, _e6232.z, _e6136));
                        phi_28650_ = _e4982;
                        if (_e6237.w > 0.00001f) {
                            phi_28650_ = mix(_e4982, ((max(_e6237.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6237.w)) * _e5051.z), vec3(_e5039));
                        }
                        let _e6249 = phi_28650_;
                        phi_28649_ = _e6249;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6251 = phi_28649_;
                        phi_27350_ = _e6251;
                        phi_27349_ = (_e4984 + 1i);
                    }
                }
                let _e9823 = local_118;
                phi_27351_ = _e9823;
            } else {
                phi_27351_ = _e4833;
            }
            let _e6254 = phi_27351_;
            phi_27579_ = _e4957;
            if (_e4972 > 0.5f) {
                if _e4600 {
                    let _e6257 = reflect(-(_e1302), _e4527);
                    let _e6259 = global.member_29;
                    let _e6278 = vec2<f32>(((atan2(((_e6259.z * _e6257.x) - (_e6259.w * _e6257.z)), -(((_e6259.w * _e6257.x) + (_e6259.z * _e6257.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6257.y, -1f, 1f)) * 0.31830987f));
                    let _e6279 = (_e4504 * 5f);
                    let _e6281 = min(i32(_e6279), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6283 = local_9[_e6281];
                    let _e6287 = ((_e6278 * vec2<f32>(_e6283.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6288 = floor(_e6287);
                    let _e6289 = (_e6287 - _e6288);
                    let _e6291 = i32(_e6288.x);
                    let _e6293 = i32(_e6288.y);
                    phi_27374_ = _e6291;
                    if (_e6291 < 0i) {
                        phi_27374_ = (_e6291 + _e6283.z);
                    }
                    let _e6298 = phi_27374_;
                    phi_27375_ = _e6298;
                    if (_e6298 >= _e6283.z) {
                        phi_27375_ = (_e6298 - _e6283.z);
                    }
                    let _e6303 = phi_27375_;
                    let _e6304 = (_e6303 + 1i);
                    let _e6306 = select(_e6304, 0i, (_e6304 == _e6283.z));
                    let _e6310 = min((_e6293 + 1i), (_e6283.w - 1i));
                    let _e6311 = max(_e6293, 0i);
                    let _e6312 = _e6283.xy;
                    let _e6315 = textureLoad(global_7, (_e6312 + vec2<i32>(_e6303, _e6311)), 0i);
                    let _e6319 = textureLoad(global_7, (_e6312 + vec2<i32>(_e6306, _e6311)), 0i);
                    let _e6323 = textureLoad(global_7, (_e6312 + vec2<i32>(_e6303, _e6310)), 0i);
                    let _e6327 = textureLoad(global_7, (_e6312 + vec2<i32>(_e6306, _e6310)), 0i);
                    let _e6330 = vec3(_e6289.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6338 = local_10[(_e6281 + 1i)];
                    let _e6342 = ((_e6278 * vec2<f32>(_e6338.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6343 = floor(_e6342);
                    let _e6344 = (_e6342 - _e6343);
                    let _e6346 = i32(_e6343.x);
                    let _e6348 = i32(_e6343.y);
                    phi_27381_ = _e6346;
                    if (_e6346 < 0i) {
                        phi_27381_ = (_e6346 + _e6338.z);
                    }
                    let _e6353 = phi_27381_;
                    phi_27382_ = _e6353;
                    if (_e6353 >= _e6338.z) {
                        phi_27382_ = (_e6353 - _e6338.z);
                    }
                    let _e6358 = phi_27382_;
                    let _e6359 = (_e6358 + 1i);
                    let _e6361 = select(_e6359, 0i, (_e6359 == _e6338.z));
                    let _e6365 = min((_e6348 + 1i), (_e6338.w - 1i));
                    let _e6366 = max(_e6348, 0i);
                    let _e6367 = _e6338.xy;
                    let _e6370 = textureLoad(global_7, (_e6367 + vec2<i32>(_e6358, _e6366)), 0i);
                    let _e6374 = textureLoad(global_7, (_e6367 + vec2<i32>(_e6361, _e6366)), 0i);
                    let _e6378 = textureLoad(global_7, (_e6367 + vec2<i32>(_e6358, _e6365)), 0i);
                    let _e6382 = textureLoad(global_7, (_e6367 + vec2<i32>(_e6361, _e6365)), 0i);
                    let _e6385 = vec3(_e6344.x);
                    let _e6397 = global.member_29[1u];
                    phi_27388_ = (mix(mix(mix(_e6315.xyz, _e6319.xyz, _e6330), mix(_e6323.xyz, _e6327.xyz, _e6330), vec3(_e6289.y)), mix(mix(_e6370.xyz, _e6374.xyz, _e6385), mix(_e6378.xyz, _e6382.xyz, _e6385), vec3(_e6344.y)), vec3((_e6279 - f32(_e6281)))) * _e6397);
                } else {
                    let _e6402 = global.member_9;
                    let _e6405 = global.member_8;
                    let _e6414 = global.member_8[3u];
                    phi_27388_ = mix((mix(_e6402.xyz, _e6405.xyz, vec3(((reflect(-(_e1302), _e4527).y * 0.5f) + 0.5f))) * _e6414), _e4833, vec3(_e4504));
                }
                let _e6419 = phi_27388_;
                let _e6421 = reflect(-(_e1302), _e4527);
                phi_27470_ = vec3<f32>(0f, 0f, 0f);
                phi_27404_ = 0f;
                phi_27403_ = 0i;
                loop {
                    let _e6424 = phi_27470_;
                    let _e6426 = phi_27404_;
                    let _e6428 = phi_27403_;
                    local_74 = _e6426;
                    local_75 = _e6424;
                    if (_e6428 < i32(_e4972)) {
                        if (_e6426 > 0.999f) {
                            break;
                        }
                        let _e6431 = (_e6428 * 8i);
                        let _e6434 = global_6.member[_e6431];
                        let _e6435 = bitcast<vec4<f32>>(_e6434);
                        let _e6439 = global_6.member[(_e6431 + 1i)];
                        let _e6440 = bitcast<vec4<f32>>(_e6439);
                        let _e6444 = global_6.member[(_e6431 + 2i)];
                        let _e6445 = bitcast<vec4<f32>>(_e6444);
                        let _e6446 = _e6435.xyz;
                        let _e6450 = _e6440.xyz;
                        let _e6454 = _e6445.xyz;
                        let _e6458 = vec3<f32>((dot(_e6446, _e1300) + _e6435.w), (dot(_e6450, _e1300) + _e6440.w), (dot(_e6454, _e1300) + _e6445.w));
                        let _e6462 = global_6.member[(_e6431 + 3i)];
                        let _e6463 = bitcast<vec4<f32>>(_e6462);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6468 = (_e6463.xyz - abs(_e6458));
                                let _e6473 = min(_e6468.x, min(_e6468.y, _e6468.z));
                                if (_e6473 <= 0f) {
                                    phi_27405_ = 0f;
                                    break;
                                }
                                if (_e6463.w <= 0f) {
                                    phi_27405_ = 1f;
                                    break;
                                }
                                let _e6477 = min((_e6473 / _e6463.w), 1f);
                                phi_27405_ = ((_e6477 * _e6477) * (3f - (2f * _e6477)));
                                break;
                            }
                        }
                        let _e6483 = phi_27405_;
                        if (_e6483 <= 0f) {
                            phi_28664_ = _e6424;
                            phi_28663_ = _e6426;
                            continue;
                        }
                        let _e6488 = global_6.member[(_e6431 + 4i)];
                        let _e6489 = bitcast<vec4<f32>>(_e6488);
                        let _e6493 = global_6.member[(_e6431 + 5i)];
                        let _e6494 = bitcast<vec4<f32>>(_e6493);
                        let _e6498 = vec3<f32>(dot(_e6446, _e6421), dot(_e6450, _e6421), dot(_e6454, _e6421));
                        if (_e6489.w > 0.5f) {
                            let _e6501 = _e6489.xyz;
                            let _e6503 = -(_e6501);
                            let _e6504 = clamp(_e6458, _e6503, _e6501);
                            let _e6508 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6498));
                            let _e6512 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6503, _e6501, step(vec3<f32>(0f, 0f, 0f), _e6498)) - _e6504) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6498, _e6508)), _e6508);
                            let _e6521 = ((_e6504 + (_e6498 * max(min(_e6512.x, min(_e6512.y, _e6512.z)), 0f))) - _e6494.xyz);
                            if (dot(_e6521, _e6521) > 0.000000000001f) {
                                phi_27406_ = normalize(_e6521);
                            } else {
                                phi_27406_ = _e6498;
                            }
                            let _e6526 = phi_27406_;
                            phi_27407_ = _e6526;
                        } else {
                            phi_27407_ = _e6498;
                        }
                        let _e6528 = phi_27407_;
                        let _e6533 = global_6.member[(_e6431 + 6i)][0u];
                        let _e6534 = bitcast<i32>(_e6533);
                        let _e6545 = vec2<f32>(((atan2(_e6528.x, -(_e6528.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6528.y, -1f, 1f)) * 0.31830987f));
                        let _e6546 = (_e4504 * 5f);
                        let _e6548 = min(i32(_e6546), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6550 = local_8[_e6548];
                        let _e6552 = (_e6534 + _e6550.x);
                        let _e6556 = ((_e6545 * vec2<f32>(_e6550.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6557 = floor(_e6556);
                        let _e6558 = (_e6556 - _e6557);
                        let _e6560 = i32(_e6557.x);
                        let _e6562 = i32(_e6557.y);
                        phi_27408_ = _e6560;
                        if (_e6560 < 0i) {
                            phi_27408_ = (_e6560 + _e6550.y);
                        }
                        let _e6567 = phi_27408_;
                        phi_27409_ = _e6567;
                        if (_e6567 >= _e6550.y) {
                            phi_27409_ = (_e6567 - _e6550.y);
                        }
                        let _e6572 = phi_27409_;
                        let _e6573 = (_e6572 + 1i);
                        let _e6575 = select(_e6573, 0i, (_e6573 == _e6550.y));
                        let _e6582 = (_e6552 + (max(_e6562, 0i) * _e6550.y));
                        let _e6583 = (_e6582 + _e6572);
                        let _e6588 = global_6.member[(_e6583 >> bitcast<u32>(1i))];
                        if ((_e6583 & 1i) == 0i) {
                            phi_27415_ = _e6588.xy;
                        } else {
                            phi_27415_ = _e6588.zw;
                        }
                        let _e6594 = phi_27415_;
                        let _e6596 = unpack2x16float(_e6594.x);
                        let _e6603 = (_e6582 + _e6575);
                        let _e6608 = global_6.member[(_e6603 >> bitcast<u32>(1i))];
                        if ((_e6603 & 1i) == 0i) {
                            phi_27417_ = _e6608.xy;
                        } else {
                            phi_27417_ = _e6608.zw;
                        }
                        let _e6614 = phi_27417_;
                        let _e6616 = unpack2x16float(_e6614.x);
                        let _e6624 = (_e6552 + (min((_e6562 + 1i), (_e6550.z - 1i)) * _e6550.y));
                        let _e6625 = (_e6624 + _e6572);
                        let _e6630 = global_6.member[(_e6625 >> bitcast<u32>(1i))];
                        if ((_e6625 & 1i) == 0i) {
                            phi_27420_ = _e6630.xy;
                        } else {
                            phi_27420_ = _e6630.zw;
                        }
                        let _e6636 = phi_27420_;
                        let _e6638 = unpack2x16float(_e6636.x);
                        let _e6645 = (_e6624 + _e6575);
                        let _e6650 = global_6.member[(_e6645 >> bitcast<u32>(1i))];
                        if ((_e6645 & 1i) == 0i) {
                            phi_27421_ = _e6650.xy;
                        } else {
                            phi_27421_ = _e6650.zw;
                        }
                        let _e6656 = phi_27421_;
                        let _e6658 = unpack2x16float(_e6656.x);
                        let _e6666 = vec3(_e6558.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6674 = local_7[(_e6548 + 1i)];
                        let _e6676 = (_e6534 + _e6674.x);
                        let _e6680 = ((_e6545 * vec2<f32>(_e6674.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6681 = floor(_e6680);
                        let _e6682 = (_e6680 - _e6681);
                        let _e6684 = i32(_e6681.x);
                        let _e6686 = i32(_e6681.y);
                        phi_27422_ = _e6684;
                        if (_e6684 < 0i) {
                            phi_27422_ = (_e6684 + _e6674.y);
                        }
                        let _e6691 = phi_27422_;
                        phi_27423_ = _e6691;
                        if (_e6691 >= _e6674.y) {
                            phi_27423_ = (_e6691 - _e6674.y);
                        }
                        let _e6696 = phi_27423_;
                        let _e6697 = (_e6696 + 1i);
                        let _e6699 = select(_e6697, 0i, (_e6697 == _e6674.y));
                        let _e6706 = (_e6676 + (max(_e6686, 0i) * _e6674.y));
                        let _e6707 = (_e6706 + _e6696);
                        let _e6712 = global_6.member[(_e6707 >> bitcast<u32>(1i))];
                        if ((_e6707 & 1i) == 0i) {
                            phi_27429_ = _e6712.xy;
                        } else {
                            phi_27429_ = _e6712.zw;
                        }
                        let _e6718 = phi_27429_;
                        let _e6720 = unpack2x16float(_e6718.x);
                        let _e6727 = (_e6706 + _e6699);
                        let _e6732 = global_6.member[(_e6727 >> bitcast<u32>(1i))];
                        if ((_e6727 & 1i) == 0i) {
                            phi_27431_ = _e6732.xy;
                        } else {
                            phi_27431_ = _e6732.zw;
                        }
                        let _e6738 = phi_27431_;
                        let _e6740 = unpack2x16float(_e6738.x);
                        let _e6748 = (_e6676 + (min((_e6686 + 1i), (_e6674.z - 1i)) * _e6674.y));
                        let _e6749 = (_e6748 + _e6696);
                        let _e6754 = global_6.member[(_e6749 >> bitcast<u32>(1i))];
                        if ((_e6749 & 1i) == 0i) {
                            phi_27434_ = _e6754.xy;
                        } else {
                            phi_27434_ = _e6754.zw;
                        }
                        let _e6760 = phi_27434_;
                        let _e6762 = unpack2x16float(_e6760.x);
                        let _e6769 = (_e6748 + _e6699);
                        let _e6774 = global_6.member[(_e6769 >> bitcast<u32>(1i))];
                        if ((_e6769 & 1i) == 0i) {
                            phi_27435_ = _e6774.xy;
                        } else {
                            phi_27435_ = _e6774.zw;
                        }
                        let _e6780 = phi_27435_;
                        let _e6782 = unpack2x16float(_e6780.x);
                        let _e6790 = vec3(_e6682.x);
                        let _e6803 = (_e6483 * (1f - _e6426));
                        phi_28664_ = (_e6424 + ((mix(mix(mix(vec3<f32>(_e6596.x, _e6596.y, unpack2x16float(_e6594.y).x), vec3<f32>(_e6616.x, _e6616.y, unpack2x16float(_e6614.y).x), _e6666), mix(vec3<f32>(_e6638.x, _e6638.y, unpack2x16float(_e6636.y).x), vec3<f32>(_e6658.x, _e6658.y, unpack2x16float(_e6656.y).x), _e6666), vec3(_e6558.y)), mix(mix(vec3<f32>(_e6720.x, _e6720.y, unpack2x16float(_e6718.y).x), vec3<f32>(_e6740.x, _e6740.y, unpack2x16float(_e6738.y).x), _e6790), mix(vec3<f32>(_e6762.x, _e6762.y, unpack2x16float(_e6760.y).x), vec3<f32>(_e6782.x, _e6782.y, unpack2x16float(_e6780.y).x), _e6790), vec3(_e6682.y)), vec3((_e6546 - f32(_e6548)))) * _e6494.w) * _e6803));
                        phi_28663_ = (_e6426 + _e6803);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6808 = phi_28664_;
                        let _e6810 = phi_28663_;
                        phi_27470_ = _e6808;
                        phi_27404_ = _e6810;
                        phi_27403_ = (_e6428 + 1i);
                    }
                }
                let _e6813 = local_74;
                let _e6817 = local_75;
                let _e6818 = (_e6817 + (_e6419 * (1f - _e6813)));
                phi_6038_ = _e2095;
                if _e2095 {
                    let _e6821 = global.member_33[2u];
                    phi_6038_ = (_e6821 > 0.5f);
                }
                let _e6824 = phi_6038_;
                phi_27580_ = _e6818;
                if _e6824 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6827 = global.member_31;
                            let _e6828 = _e6827.xyz;
                            let _e6831 = global.member_33[0u];
                            let _e6836 = global.member_31[3u];
                            let _e6845 = global.member_32[1u];
                            let _e6851 = global.member_32[0u];
                            let _e6854 = (((_e6851 * (1f - smoothstep((_e6831 * 0.5f), _e6831, abs((dot(_e6828, _e1300) - _e6836))))) * smoothstep(0.5f, 0.9f, dot(_e1307, _e6828))) * (1f - smoothstep((_e6845 * 0.5f), _e6845, _e4504)));
                            if (_e6854 <= 0f) {
                                phi_27546_ = _e6818;
                                break;
                            }
                            let _e6861 = global.member_32[3u];
                            let _e6863 = (_e1300 + ((_e1292 - (_e6828 * dot(_e1292, _e6828))) * _e6861));
                            let _e6865 = global.member_30;
                            let _e6870 = (_e6865 * vec4<f32>(_e6863.x, _e6863.y, _e6863.z, 1f));
                            let _e6882 = global.member_32[2u];
                            phi_27545_ = 0f;
                            phi_27544_ = vec3<f32>(0f, 0f, 0f);
                            phi_27543_ = 0i;
                            loop {
                                let _e6885 = phi_27545_;
                                let _e6887 = phi_27544_;
                                let _e6889 = phi_27543_;
                                local_76 = _e6887;
                                local_77 = _e6885;
                                if (_e6889 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6891 = f32(_e6889);
                                    let _e6896 = (_e6891 * 2.3999631f);
                                    let _e6900 = global.member_33[1u];
                                    let _e6905 = ((((vec2<f32>(_e6870.x, -(_e6870.y)) / vec2(_e6870.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6896) * _e6900), sin(_e6896)) * (sqrt(((_e6891 + 0.5f) * 0.083333336f)) * (_e6882 * _e4504))));
                                    let _e6907 = min(_e6905, (vec2<f32>(1f, 1f) - _e6905));
                                    let _e6911 = smoothstep(0f, 0.04f, min(_e6907.x, _e6907.y));
                                    let _e6913 = textureSampleLevel(global_25, global_8, clamp(_e6905, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6914 = _e6913.xyz;
                                    phi_27545_ = (_e6885 + (_e6913.w * _e6911));
                                    phi_27544_ = (_e6887 + ((_e6914 / (vec3<f32>(1f, 1f, 1f) - min(_e6914, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6911));
                                    phi_27543_ = (_e6889 + 1i);
                                }
                            }
                            let _e6925 = local_76;
                            let _e6928 = local_77;
                            phi_27546_ = mix(_e6818, ((_e6925 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6818 * (1f - (_e6928 * 0.083333336f)))), vec3(_e6854));
                            break;
                        }
                    }
                    let _e6936 = phi_27546_;
                    phi_27580_ = _e6936;
                }
                let _e6938 = phi_27580_;
                phi_27579_ = _e6938;
            }
            let _e6940 = phi_27579_;
            phi_27893_ = (_e4969 + (((_e4964 * (_e6254 - _e4833)) + (_e4962 * (_e6940 - _e4957))) * _e2181));
            phi_27838_ = _e6940;
            phi_27785_ = _e6254;
        }
        let _e6949 = phi_27893_;
        let _e6951 = phi_27838_;
        let _e6953 = phi_27785_;
        switch bitcast<i32>(0u) {
            default: {
                let _e6957 = global.member_35[0u];
                if (_e6957 < 0.5f) {
                    phi_27774_ = 1f;
                    phi_27764_ = vec3<f32>(0f, 1f, 0f);
                    phi_27755_ = vec3<f32>(0f, 0f, 0f);
                    phi_27746_ = 1f;
                    phi_27738_ = vec3<f32>(0f, 0f, 0f);
                    phi_27731_ = vec3<f32>(0f, 0f, 0f);
                    phi_27724_ = vec2<f32>(0f, 0f);
                    phi_27723_ = false;
                    break;
                }
                let _e6959 = i32(_e6957);
                let _e6962 = global.member_35[1u];
                let _e6963 = i32(_e6962);
                let _e6964 = (_e6959 * _e6963);
                let _e6967 = global.member_35[3u];
                let _e6969 = i32((_e6967 + 0.5f));
                let _e6970 = global_3;
                let _e6976 = global.member_35[2u];
                let _e6980 = f32((1i << bitcast<u32>(i32(_e6976))));
                let _e6982 = (vec2<f32>(vec2<i32>(_e6970.xy)) / vec2(_e6980));
                let _e6984 = vec2<i32>(floor(_e6982));
                let _e6986 = (_e6982 - vec2<f32>(_e6984));
                let _e6987 = length(_e1301);
                let _e6990 = fwidth(_e6987);
                phi_27698_ = vec3<f32>(0f, 0f, 0f);
                phi_27693_ = vec3<f32>(0f, 0f, 0f);
                phi_27691_ = vec2<f32>(0f, 0f);
                phi_27689_ = 0f;
                phi_27686_ = vec3<f32>(0f, 0f, 0f);
                phi_27684_ = vec3<f32>(0f, 0f, 0f);
                phi_27683_ = 0f;
                phi_27682_ = 0f;
                phi_27681_ = 0i;
                loop {
                    let _e6995 = phi_27698_;
                    let _e6997 = phi_27693_;
                    let _e6999 = phi_27691_;
                    let _e7001 = phi_27689_;
                    let _e7003 = phi_27686_;
                    let _e7005 = phi_27684_;
                    let _e7007 = phi_27683_;
                    let _e7009 = phi_27682_;
                    let _e7011 = phi_27681_;
                    local_78 = _e7009;
                    local_79 = _e7009;
                    local_80 = _e7007;
                    local_81 = _e7005;
                    local_82 = _e7005;
                    local_83 = _e7005;
                    local_84 = _e7009;
                    local_85 = _e7009;
                    local_86 = _e7009;
                    local_87 = _e7003;
                    local_88 = _e7001;
                    local_89 = _e7009;
                    local_90 = _e6999;
                    local_91 = _e6997;
                    local_92 = _e6999;
                    local_93 = _e6995;
                    local_94 = _e7009;
                    local_95 = _e7009;
                    local_96 = _e6999;
                    if (_e7011 < 4i) {
                        let _e7016 = vec2<i32>((_e7011 & 1i), (_e7011 >> bitcast<u32>(1i)));
                        let _e7021 = min((_e6984 + _e7016), vec2<i32>((_e6959 - 1i), (_e6963 - 1i)));
                        let _e7025 = ((_e7021.y * _e6959) + _e7021.x);
                        let _e7028 = global_5.member[_e7025];
                        if (abs((bitcast<f32>((_e7028 & 4294967040u)) - _e6987)) > (((0.01f * _e6987) + 0.01f) + ((1.5f * _e6990) * _e6980))) {
                            phi_28698_ = _e6995;
                            phi_28696_ = _e6997;
                            phi_28694_ = _e6999;
                            phi_28691_ = _e7001;
                            phi_28688_ = _e7003;
                            phi_28684_ = _e7005;
                            phi_28679_ = _e7007;
                            phi_28674_ = _e7009;
                            continue;
                        }
                        let _e7036 = mix((vec2<f32>(1f, 1f) - _e6986), _e6986, vec2<f32>(_e7016));
                        let _e7040 = max((_e7036.x * _e7036.y), 0.01f);
                        phi_28687_ = _e7005;
                        if ((_e6969 & 1i) != 0i) {
                            let _e7051 = global_5.member[(_e6964 + _e7025)];
                            let _e7052 = unpack2x16snorm(_e7051);
                            let _e7058 = ((1f - abs(_e7052.x)) - abs(_e7052.y));
                            let _e7059 = vec3<f32>(_e7052.x, _e7052.y, _e7058);
                            phi_27703_ = _e7059;
                            if (_e7058 < 0f) {
                                let _e7069 = ((vec2<f32>(1f, 1f) - abs(_e7059.yx)) * vec2<f32>(select(-1f, 1f, (_e7052.x >= 0f)), select(-1f, 1f, (_e7052.y >= 0f))));
                                let _e7074 = vec3<f32>(_e7069.x, _e7059.y, _e7059.z);
                                phi_27703_ = vec3<f32>(_e7074.x, _e7069.y, _e7074.z);
                            }
                            let _e7081 = phi_27703_;
                            phi_28687_ = (_e7005 + (normalize(_e7081) * _e7040));
                        }
                        let _e7086 = phi_28687_;
                        phi_28693_ = _e7001;
                        phi_28690_ = _e7003;
                        if ((_e6969 & 2i) != 0i) {
                            let _e7093 = global_5.member[((2i * _e6964) + _e7025)];
                            let _e7118 = global_5.member[((3i * _e6964) + _e7025)];
                            phi_28693_ = (_e7001 + (_e7040 * bitcast<f32>(_e7118)));
                            phi_28690_ = (_e7003 + ((vec3<f32>(f32((_e7093 & 511u)), f32(((_e7093 >> bitcast<u32>(9i)) & 511u)), f32(((_e7093 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7093 >> bitcast<u32>(27i))) - 24i)))) * _e7040));
                        }
                        let _e7123 = phi_28693_;
                        let _e7125 = phi_28690_;
                        phi_28699_ = _e6995;
                        phi_28697_ = _e6997;
                        phi_28695_ = _e6999;
                        if ((_e6969 & 4i) != 0i) {
                            let _e7132 = global_5.member[((5i * _e6964) + _e7025)];
                            let _e7133 = unpack2x16float(_e7132);
                            let _e7140 = global_5.member[((4i * _e6964) + _e7025)];
                            let _e7167 = global_5.member[((6i * _e6964) + _e7025)];
                            phi_28699_ = (_e6995 + ((vec3<f32>(f32((_e7167 & 511u)), f32(((_e7167 >> bitcast<u32>(9i)) & 511u)), f32(((_e7167 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7167 >> bitcast<u32>(27i))) - 24i)))) * (_e7040 * _e7133.y)));
                            phi_28697_ = (_e6997 + ((vec3<f32>(f32((_e7140 & 511u)), f32(((_e7140 >> bitcast<u32>(9i)) & 511u)), f32(((_e7140 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7140 >> bitcast<u32>(27i))) - 24i)))) * (_e7040 * _e7133.x)));
                            phi_28695_ = (_e6999 + (_e7133 * _e7040));
                        }
                        let _e7191 = phi_28699_;
                        let _e7193 = phi_28697_;
                        let _e7195 = phi_28695_;
                        phi_28698_ = _e7191;
                        phi_28696_ = _e7193;
                        phi_28694_ = _e7195;
                        phi_28691_ = _e7123;
                        phi_28688_ = _e7125;
                        phi_28684_ = _e7086;
                        phi_28679_ = (_e7007 + (_e7040 * f32((_e7028 & 255u))));
                        phi_28674_ = (_e7009 + _e7040);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7197 = phi_28698_;
                        let _e7199 = phi_28696_;
                        let _e7201 = phi_28694_;
                        let _e7203 = phi_28691_;
                        let _e7205 = phi_28688_;
                        let _e7207 = phi_28684_;
                        let _e7209 = phi_28679_;
                        let _e7211 = phi_28674_;
                        phi_27698_ = _e7197;
                        phi_27693_ = _e7199;
                        phi_27691_ = _e7201;
                        phi_27689_ = _e7203;
                        phi_27686_ = _e7205;
                        phi_27684_ = _e7207;
                        phi_27683_ = _e7209;
                        phi_27682_ = _e7211;
                        phi_27681_ = (_e7011 + 1i);
                    }
                }
                let _e7214 = local_78;
                if (_e7214 < 0.0001f) {
                    phi_27774_ = 1f;
                    phi_27764_ = vec3<f32>(0f, 1f, 0f);
                    phi_27755_ = vec3<f32>(0f, 0f, 0f);
                    phi_27746_ = 1f;
                    phi_27738_ = vec3<f32>(0f, 0f, 0f);
                    phi_27731_ = vec3<f32>(0f, 0f, 0f);
                    phi_27724_ = vec2<f32>(0f, 0f);
                    phi_27723_ = false;
                    break;
                }
                let _e7217 = local_79;
                let _e7220 = local_80;
                let _e7223 = local_81;
                let _e7225 = local_82;
                phi_27773_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e7223, _e7225) > 0.00000001f) {
                    let _e7229 = local_83;
                    phi_27773_ = normalize(_e7229);
                }
                let _e7232 = phi_27773_;
                let _e7234 = local_84;
                let _e7236 = local_85;
                let _e7238 = local_86;
                let _e7241 = local_87;
                let _e7244 = local_88;
                let _e7246 = local_89;
                let _e7249 = local_90;
                if (_e7249.x > 0.00001f) {
                    let _e7254 = local_91;
                    phi_27694_ = (_e7254 / vec3(_e7249.x));
                } else {
                    phi_27694_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e7257 = phi_27694_;
                let _e7259 = local_92;
                if (_e7259.y > 0.00001f) {
                    let _e7264 = local_93;
                    phi_27699_ = (_e7264 / vec3(_e7259.y));
                } else {
                    phi_27699_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e7267 = phi_27699_;
                let _e7269 = local_94;
                let _e7271 = local_95;
                let _e7274 = local_96;
                phi_27774_ = (_e7220 / (255f * _e7217));
                phi_27764_ = _e7232;
                phi_27755_ = (_e7241 / vec3<f32>(_e7234, _e7236, _e7238));
                phi_27746_ = (_e7244 / _e7246);
                phi_27738_ = _e7257;
                phi_27731_ = _e7267;
                phi_27724_ = (_e7274 / vec2<f32>(_e7269, _e7271));
                phi_27723_ = true;
                break;
            }
        }
        let _e7277 = phi_27774_;
        let _e7279 = phi_27764_;
        let _e7281 = phi_27755_;
        let _e7283 = phi_27746_;
        let _e7285 = phi_27738_;
        let _e7287 = phi_27731_;
        let _e7289 = phi_27724_;
        let _e7291 = phi_27723_;
        phi_28090_ = _e6949;
        if _e7291 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e7295 = global.member_35[3u];
                    let _e7297 = i32((_e7295 + 0.5f));
                    let _e7299 = ((_e7297 & 1i) != 0i);
                    local_97 = _e7299;
                    local_98 = _e7297;
                    if _e7299 {
                        phi_27795_ = max(vec3(_e7277), (((((((_e4507 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e7277) + ((_e4507 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e7277) + ((_e4507 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e7277));
                    } else {
                        phi_27795_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e7314 = phi_27795_;
                    let _e7315 = (_e6953 * _e7314);
                    if ((_e7297 & 2i) == 0i) {
                        phi_27796_ = _e7315;
                        break;
                    }
                    let _e7322 = global.member_36[1u];
                    phi_27796_ = mix(_e7315, (_e7281 + (_e7315 * _e7283)), vec3(_e7322));
                    break;
                }
            }
            let _e7326 = phi_27796_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e7331 = local_97;
                    phi_27865_ = _e6951;
                    if _e7331 {
                        let _e7334 = sqrt(clamp((1f - _e7277), 0f, 1f));
                        phi_27865_ = (_e6951 * smoothstep(((_e7334 - 0.2f) - _e4504), _e7334, dot(_e7279, reflect(-(_e1302), _e4527))));
                    }
                    let _e7341 = phi_27865_;
                    let _e7343 = local_98;
                    if ((_e7343 & 4i) == 0i) {
                        phi_27866_ = _e7341;
                        break;
                    }
                    let _e7348 = global.member_36[3u];
                    let _e7349 = max(_e7348, 0.01f);
                    let _e7352 = clamp((_e4504 / (0.5f * _e7349)), 0f, 1f);
                    let _e7364 = global.member_36[2u];
                    phi_27866_ = mix(_e7341, mix(_e7285, _e7287, vec3(_e7352)), vec3(clamp(((mix(_e7289.x, _e7289.y, _e7352) * (1f - smoothstep((0.6f * _e7349), _e7349, _e4504))) * _e7364), 0f, 1f)));
                    break;
                }
            }
            let _e7370 = phi_27866_;
            phi_28090_ = (_e6949 + (((_e4964 * (_e7326 - _e6953)) + (_e4962 * (_e7370 - _e6951))) * _e2181));
        }
        let _e7379 = phi_28090_;
        let _e7382 = global.member_13[3u];
        phi_28313_ = _e7379;
        if (_e7382 > 0.5f) {
            let _e7385 = global.member_11;
            let _e7390 = global.member_11[3u];
            let _e7392 = global_3;
            let _e7393 = _e7392.xy;
            let _e7395 = global.member_12;
            let _e7400 = global.member_13;
            let _e7403 = clamp(floor((_e7393 * _e7395.xy)), vec2<f32>(0f, 0f), (_e7400.xy - vec2<f32>(1f, 1f)));
            let _e7408 = global.member_12[2u];
            let _e7412 = global.member_12[3u];
            let _e7417 = global.member_13[2u];
            let _e7422 = global.member_13[1u];
            let _e7428 = global.member_13[0u];
            let _e7432 = u32(((((clamp(floor(((log2(max((dot(_e7385.xyz, _e1300) + _e7390), 0.000001f)) * _e7408) + _e7412)), 0f, (_e7417 - 1f)) * _e7422) + _e7403.y) * _e7428) + _e7403.x));
            let _e7439 = global_23.member[(_e7432 >> bitcast<u32>(2i))][(_e7432 & 3u)];
            let _e7440 = (_e7439 & 65535u);
            phi_28089_ = _e7379;
            phi_27903_ = _e7440;
            loop {
                let _e7444 = phi_28089_;
                let _e7446 = phi_27903_;
                local_122 = _e7444;
                if (_e7446 < (_e7440 + (_e7439 >> bitcast<u32>(16i)))) {
                    let _e7449 = (_e7446 / 3u);
                    let _e7456 = global_24.member[(_e7449 >> bitcast<u32>(2i))][(_e7449 & 3u)];
                    let _e7462 = ((_e7456 >> bitcast<u32>(((_e7446 - (_e7449 * 3u)) * 10u))) & 1023u);
                    let _e7465 = global_19.member[_e7462];
                    let _e7467 = (_e7465.xyz - _e1300);
                    let _e7468 = dot(_e7467, _e7467);
                    let _e7470 = (_e7468 * _e7465.w);
                    let _e7473 = clamp((1f - (_e7470 * _e7470)), 0f, 1f);
                    let _e7476 = (_e7467 * inverseSqrt(max(_e7468, 0.00000001f)));
                    let _e7479 = global_21.member[_e7462];
                    let _e7482 = global_22.member[_e7462];
                    let _e7490 = clamp(((dot(-(_e7476), _e7482.xyz) * _e7479.w) + _e7482.w), 0f, 1f);
                    let _e7497 = (_e7479.xyz * ((((_e7473 * _e7473) * _e7490) * _e7490) / max(_e7468, 0.0001f)));
                    phi_28087_ = _e7497;
                    if _e1310 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7501 = global.member_21[2u];
                                let _e7502 = u32(_e7501);
                                if (_e7462 < _e7502) {
                                    let _e7506 = global.member_26[_e7462];
                                    let _e7509 = global.member_15[_e7462];
                                    let _e7518 = (_e7506.z * max((_e7509 * vec4<f32>(_e1300.x, _e1300.y, _e1300.z, 1f)).w, 0f));
                                    let _e7521 = global.member_25[0u];
                                    let _e7527 = global.member_25[1u];
                                    let _e7530 = ((_e1300 + (_e1307 * (_e7518 * _e7521))) + (_e7476 * (_e7518 * _e7527)));
                                    let _e7535 = (_e7509 * vec4<f32>(_e7530.x, _e7530.y, _e7530.z, 1f));
                                    if (_e7535.w <= 0f) {
                                        phi_27940_ = 1f;
                                        break;
                                    }
                                    let _e7540 = (_e7535.xyz / vec3(_e7535.w));
                                    let _e7542 = (_e7540.x < 0f);
                                    phi_20099_ = _e7542;
                                    if !(_e7542) {
                                        phi_20099_ = (_e7540.x > 1f);
                                    }
                                    let _e7546 = phi_20099_;
                                    phi_20106_ = _e7546;
                                    if !(_e7546) {
                                        phi_20106_ = (_e7540.y < 0f);
                                    }
                                    let _e7551 = phi_20106_;
                                    phi_20113_ = _e7551;
                                    if !(_e7551) {
                                        phi_20113_ = (_e7540.y > 1f);
                                    }
                                    let _e7556 = phi_20113_;
                                    phi_20120_ = _e7556;
                                    if !(_e7556) {
                                        phi_20120_ = (_e7540.z > 1f);
                                    }
                                    let _e7561 = phi_20120_;
                                    if _e7561 {
                                        phi_27940_ = 1f;
                                        break;
                                    }
                                    let _e7564 = _e7506.xy;
                                    let _e7566 = global.member_23;
                                    let _e7567 = _e7566.zw;
                                    let _e7570 = global.member_25[3u];
                                    let _e7572 = (_e7564 + (_e7540.xy * _e7567));
                                    let _e7574 = global.member_22;
                                    let _e7575 = _e7574.xy;
                                    let _e7576 = (_e7575 * 0.5f);
                                    let _e7577 = (_e7564 + _e7576);
                                    let _e7579 = ((_e7564 + _e7567) - _e7576);
                                    let _e7584 = vec4<f32>(_e7577.x, _e7577.y, _e7579.x, _e7579.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7588 = global.member_25[2u];
                                            let _e7589 = i32(_e7588);
                                            if (_e7589 > 0i) {
                                                let _e7594 = global.member_10[3u];
                                                let _e7602 = (fract((52.982918f * fract(dot((_e7393 + vec2((5.588238f * _e7594))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_27939_ = vec2<f32>(cos(_e7602), sin(_e7602));
                                                phi_27937_ = 0f;
                                                phi_27936_ = 0f;
                                                phi_27935_ = 0i;
                                                loop {
                                                    let _e7609 = phi_27939_;
                                                    let _e7611 = phi_27937_;
                                                    let _e7613 = phi_27936_;
                                                    let _e7615 = phi_27935_;
                                                    local_99 = _e7613;
                                                    local_100 = _e7611;
                                                    if (_e7615 < _e7589) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7619 = ((f32(_e7615) + 0.5f) * (1f / f32(_e7589)));
                                                        let _e7623 = (1f - (0.5f * _e7619));
                                                        let _e7628 = clamp((_e7572 + ((_e7609 * sqrt(_e7619)) * (_e7575 * _e7570))), _e7584.xy, _e7584.zw);
                                                        let _e7633 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7628.x, _e7628.y, _e7540.z).xy, _e7540.z);
                                                        phi_27939_ = vec2<f32>(((_e7609.x * -0.7373688f) - (_e7609.y * 0.6754903f)), ((_e7609.x * 0.6754903f) + (_e7609.y * -0.7373688f)));
                                                        phi_27937_ = (_e7611 + _e7623);
                                                        phi_27936_ = (_e7613 + (_e7623 * _e7633));
                                                        phi_27935_ = (_e7615 + 1i);
                                                    }
                                                }
                                                let _e7648 = local_99;
                                                let _e7650 = local_100;
                                                phi_27938_ = (_e7648 / _e7650);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7655 = global.member_22[2u];
                                                    let _e7656 = i32(_e7655);
                                                    if (_e7656 <= 0i) {
                                                        let _e7660 = clamp(_e7572, _e7584.xy, _e7584.zw);
                                                        let _e7665 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7660.x, _e7660.y, _e7540.z).xy, _e7540.z);
                                                        phi_27934_ = _e7665;
                                                        break;
                                                    }
                                                    let _e7667 = ((_e7572 / _e7575) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7668 = floor(_e7667);
                                                    let _e7669 = (_e7667 - _e7668);
                                                    let _e7671 = (_e7656 == 1i);
                                                    if _e7671 {
                                                        let _e7672 = (_e7669 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7672);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7672);
                                                        let _e7678 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7669) / _e7678) - vec2<f32>(1f, 1f));
                                                        let _e7682 = local_3[1i];
                                                        local_4[1i] = ((_e7669 / _e7682) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7686 = (_e7669 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7686);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7686);
                                                        let _e7694 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7669 * 2f)) / _e7694) - vec2<f32>(2f, 2f));
                                                        let _e7699 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7669) / _e7699);
                                                        let _e7702 = local_3[2i];
                                                        local_4[2i] = ((_e7669 / _e7702) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7707 = select(3i, 2i, _e7671);
                                                    phi_27927_ = 0f;
                                                    phi_27924_ = 0i;
                                                    loop {
                                                        let _e7709 = phi_27927_;
                                                        let _e7711 = phi_27924_;
                                                        local_101 = _e7709;
                                                        if (_e7711 < _e7707) {
                                                            phi_27933_ = _e7709;
                                                            phi_27930_ = 0i;
                                                            loop {
                                                                let _e7714 = phi_27933_;
                                                                let _e7716 = phi_27930_;
                                                                local_120 = _e7714;
                                                                if (_e7716 < _e7707) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7720 = local_4[_e7716][0u];
                                                                    let _e7723 = local_4[_e7711][1u];
                                                                    let _e7729 = clamp((_e7575 * ((_e7668 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7720, _e7723))), _e7584.xy, _e7584.zw);
                                                                    let _e7732 = local_3[_e7716][0u];
                                                                    let _e7735 = local_3[_e7711][1u];
                                                                    let _e7741 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7729.x, _e7729.y, _e7540.z).xy, _e7540.z);
                                                                    phi_27933_ = (_e7714 + ((_e7732 * _e7735) * _e7741));
                                                                    phi_27930_ = (_e7716 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9940 = local_120;
                                                            phi_27927_ = _e9940;
                                                            phi_27924_ = (_e7711 + 1i);
                                                        }
                                                    }
                                                    let _e7747 = local_101;
                                                    phi_27934_ = (_e7747 * select(0.0069444445f, 0.0625f, _e7671));
                                                    break;
                                                }
                                            }
                                            let _e7750 = phi_27934_;
                                            phi_27938_ = _e7750;
                                            break;
                                        }
                                    }
                                    let _e7752 = phi_27938_;
                                    phi_27940_ = _e7752;
                                    break;
                                }
                                let _e7753 = (_e7462 - _e7502);
                                let _e7756 = global.member_21[3u];
                                if (_e7753 >= u32(_e7756)) {
                                    phi_27940_ = 1f;
                                    break;
                                }
                                let _e7761 = global.member_27[_e7753];
                                let _e7764 = global.member_28[_e7753];
                                let _e7766 = _e7761.xyz;
                                let _e7769 = (_e7761.w * length((_e1300 - _e7766)));
                                let _e7772 = global.member_25[0u];
                                let _e7778 = global.member_25[1u];
                                let _e7782 = (((_e1300 + (_e1307 * (_e7769 * _e7772))) + (_e7476 * (_e7769 * _e7778))) - _e7766);
                                let _e7783 = abs(_e7782);
                                let _e7786 = (_e7783.x >= _e7783.y);
                                phi_20192_ = _e7786;
                                if _e7786 {
                                    phi_20192_ = (_e7783.x >= _e7783.z);
                                }
                                let _e7790 = phi_20192_;
                                if _e7790 {
                                    phi_27906_ = select(1i, 0i, (_e7782.x > 0f));
                                    phi_27904_ = _e7783.x;
                                } else {
                                    let _e7795 = (_e7783.y >= _e7783.z);
                                    if _e7795 {
                                        phi_27907_ = select(3i, 2i, (_e7782.y > 0f));
                                    } else {
                                        phi_27907_ = select(5i, 4i, (_e7782.z > 0f));
                                    }
                                    let _e7803 = phi_27907_;
                                    phi_27906_ = _e7803;
                                    phi_27904_ = select(_e7783.z, _e7783.y, _e7795);
                                }
                                let _e7806 = phi_27906_;
                                let _e7808 = phi_27904_;
                                if (_e7808 <= 0f) {
                                    phi_27940_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7811 = local_5[_e7806];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7814 = local_6[_e7806];
                                let _e7819 = global.member_24[2u];
                                let _e7822 = (vec2<f32>(dot(_e7782, _e7811), dot(_e7782, _e7814)) / vec2((_e7808 * _e7819)));
                                let _e7826 = (_e7764.z + (_e7764.w / _e7808));
                                if (_e7826 > 1f) {
                                    phi_27940_ = 1f;
                                    break;
                                }
                                let _e7841 = global.member_24;
                                let _e7842 = _e7841.xy;
                                let _e7844 = (_e7764.xy + (vec2<f32>(f32((_e7806 - (i32(floor((f32(_e7806) / f32(3i)))) * 3i))), f32((_e7806 / 3i))) * _e7842));
                                let _e7854 = global.member_25[3u];
                                let _e7856 = (_e7844 + (vec2<f32>((0.5f + (0.5f * _e7822.x)), (0.5f - (0.5f * _e7822.y))) * _e7842));
                                let _e7858 = global.member_22;
                                let _e7859 = _e7858.xy;
                                let _e7860 = (_e7859 * 0.5f);
                                let _e7861 = (_e7844 + _e7860);
                                let _e7863 = ((_e7844 + _e7842) - _e7860);
                                let _e7868 = vec4<f32>(_e7861.x, _e7861.y, _e7863.x, _e7863.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7872 = global.member_25[2u];
                                        let _e7873 = i32(_e7872);
                                        if (_e7873 > 0i) {
                                            let _e7878 = global.member_10[3u];
                                            let _e7886 = (fract((52.982918f * fract(dot((_e7393 + vec2((5.588238f * _e7878))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_27923_ = vec2<f32>(cos(_e7886), sin(_e7886));
                                            phi_27921_ = 0f;
                                            phi_27920_ = 0f;
                                            phi_27919_ = 0i;
                                            loop {
                                                let _e7893 = phi_27923_;
                                                let _e7895 = phi_27921_;
                                                let _e7897 = phi_27920_;
                                                let _e7899 = phi_27919_;
                                                local_102 = _e7897;
                                                local_103 = _e7895;
                                                if (_e7899 < _e7873) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7903 = ((f32(_e7899) + 0.5f) * (1f / f32(_e7873)));
                                                    let _e7907 = (1f - (0.5f * _e7903));
                                                    let _e7912 = clamp((_e7856 + ((_e7893 * sqrt(_e7903)) * (_e7859 * _e7854))), _e7868.xy, _e7868.zw);
                                                    let _e7917 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7912.x, _e7912.y, _e7826).xy, _e7826);
                                                    phi_27923_ = vec2<f32>(((_e7893.x * -0.7373688f) - (_e7893.y * 0.6754903f)), ((_e7893.x * 0.6754903f) + (_e7893.y * -0.7373688f)));
                                                    phi_27921_ = (_e7895 + _e7907);
                                                    phi_27920_ = (_e7897 + (_e7907 * _e7917));
                                                    phi_27919_ = (_e7899 + 1i);
                                                }
                                            }
                                            let _e7932 = local_102;
                                            let _e7934 = local_103;
                                            phi_27922_ = (_e7932 / _e7934);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7939 = global.member_22[2u];
                                                let _e7940 = i32(_e7939);
                                                if (_e7940 <= 0i) {
                                                    let _e7944 = clamp(_e7856, _e7868.xy, _e7868.zw);
                                                    let _e7949 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7944.x, _e7944.y, _e7826).xy, _e7826);
                                                    phi_27918_ = _e7949;
                                                    break;
                                                }
                                                let _e7951 = ((_e7856 / _e7859) + vec2<f32>(0.5f, 0.5f));
                                                let _e7952 = floor(_e7951);
                                                let _e7953 = (_e7951 - _e7952);
                                                let _e7955 = (_e7940 == 1i);
                                                if _e7955 {
                                                    let _e7956 = (_e7953 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7956);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7956);
                                                    let _e7962 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7953) / _e7962) - vec2<f32>(1f, 1f));
                                                    let _e7966 = local_1[1i];
                                                    local_2[1i] = ((_e7953 / _e7966) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7970 = (_e7953 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7970);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7970);
                                                    let _e7978 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7953 * 2f)) / _e7978) - vec2<f32>(2f, 2f));
                                                    let _e7983 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7953) / _e7983);
                                                    let _e7986 = local_1[2i];
                                                    local_2[2i] = ((_e7953 / _e7986) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7991 = select(3i, 2i, _e7955);
                                                phi_27911_ = 0f;
                                                phi_27908_ = 0i;
                                                loop {
                                                    let _e7993 = phi_27911_;
                                                    let _e7995 = phi_27908_;
                                                    local_104 = _e7993;
                                                    if (_e7995 < _e7991) {
                                                        phi_27917_ = _e7993;
                                                        phi_27914_ = 0i;
                                                        loop {
                                                            let _e7998 = phi_27917_;
                                                            let _e8000 = phi_27914_;
                                                            local_121 = _e7998;
                                                            if (_e8000 < _e7991) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8004 = local_2[_e8000][0u];
                                                                let _e8007 = local_2[_e7995][1u];
                                                                let _e8013 = clamp((_e7859 * ((_e7952 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8004, _e8007))), _e7868.xy, _e7868.zw);
                                                                let _e8016 = local_1[_e8000][0u];
                                                                let _e8019 = local_1[_e7995][1u];
                                                                let _e8025 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8013.x, _e8013.y, _e7826).xy, _e7826);
                                                                phi_27917_ = (_e7998 + ((_e8016 * _e8019) * _e8025));
                                                                phi_27914_ = (_e8000 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9959 = local_121;
                                                        phi_27911_ = _e9959;
                                                        phi_27908_ = (_e7995 + 1i);
                                                    }
                                                }
                                                let _e8031 = local_104;
                                                phi_27918_ = (_e8031 * select(0.0069444445f, 0.0625f, _e7955));
                                                break;
                                            }
                                        }
                                        let _e8034 = phi_27918_;
                                        phi_27922_ = _e8034;
                                        break;
                                    }
                                }
                                let _e8036 = phi_27922_;
                                phi_27940_ = _e8036;
                                break;
                            }
                        }
                        let _e8038 = phi_27940_;
                        phi_28087_ = (_e7497 * _e8038);
                    }
                    let _e8041 = phi_28087_;
                    let _e8043 = normalize((_e7476 + _e1302));
                    let _e8045 = clamp(dot(_e1292, _e7476), 0f, 1f);
                    let _e8047 = clamp(dot(_e1292, _e8043), 0f, 1f);
                    let _e8053 = (_e4509 + (_e4546 * pow((1f - clamp(dot(_e1302, _e8043), 0f, 1f)), 5f)));
                    let _e8056 = (((_e8047 * _e8047) * _e4551) + 1f);
                    local_119 = (_e7444 + (((((vec3<f32>(1f, 1f, 1f) - _e8053) * _e4507) + ((_e8053 * ((_e4549 / ((3.1415927f * _e8056) * _e8056)) * (0.5f / max(((_e8045 * _e4561) + (_e4541 * sqrt((((_e8045 * _e8045) * _e4558) + _e4549)))), 0.00001f)))) * 3.1415927f)) * _e8045) * _e8041));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9926 = local_119;
                    phi_28089_ = _e9926;
                    phi_27903_ = (_e7446 + bitcast<u32>(1i));
                }
            }
            let _e9970 = local_122;
            phi_28313_ = _e9970;
        }
        let _e8081 = phi_28313_;
        phi_28309_ = _e8081;
    }
    let _e8083 = phi_28309_;
    let _e8086 = global_11.member_1[1u];
    let _e8090 = global_11.member_5;
    let _e8092 = textureSample(global_32, global_8, _e323);
    let _e8095 = global_30;
    let _e8101 = -(length(_e1301));
    let _e8104 = global.member_7[3u];
    let _e8110 = global.member_9[3u];
    phi_28415_ = (1f - exp((_e8101 * _e8104)));
    if (_e8110 != 0f) {
        let _e8114 = (_e8110 * (_e1300 - _e1299).y);
        if (abs(_e8114) < 0.0001f) {
            phi_28412_ = (1f - (0.5f * _e8114));
        } else {
            phi_28412_ = ((1f - exp(min(-(_e8114), 60f))) / _e8114);
        }
        let _e8125 = phi_28412_;
        let _e8129 = global.member_6[1u];
        let _e8132 = global.member_6[3u];
        phi_28415_ = (1f - exp(((_e8101 * (_e8104 * exp(min((-(_e8110) * (_e8129 - _e8132)), 30f)))) * _e8125)));
    }
    let _e8143 = phi_28415_;
    let _e8145 = global.member_7;
    let _e8151 = global.member_34[2u];
    phi_28479_ = mix((mix(_e8083, _e2087, vec3(_e8086)) + ((_e8090.xyz * _e8092.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8095.yzw))), _e8145.xyz, vec3(_e8143));
    if (_e8151 > 0.5f) {
        let _e8155 = global.member_29[0u];
        if (_e8155 > 0.5f) {
            let _e8158 = global.member_29;
            let _e8165 = ((_e8158.z * _e1292.x) - (_e8158.w * _e1292.z));
            let _e8169 = ((_e8158.w * _e1292.x) + (_e8158.z * _e1292.z));
            let _e8173 = (1.092548f * _e8165);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1292.y), (0.488603f * _e8169), (0.488603f * _e8165), (_e8173 * _e1292.y), ((1.092548f * _e1292.y) * _e8169), (0.315392f * (((3f * _e8169) * _e8169) - 1f)), (_e8173 * _e8169), (0.546274f * ((_e8165 * _e8165) - (_e1292.y * _e1292.y))));
            phi_28438_ = vec3<f32>(0f, 0f, 0f);
            phi_28437_ = 0i;
            loop {
                let _e8188 = phi_28438_;
                let _e8190 = phi_28437_;
                local_105 = _e8188;
                if (_e8190 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8194 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e8190, 0i)), 0i);
                    let _e8197 = local[_e8190];
                    phi_28438_ = (_e8188 + (_e8194.xyz * _e8197));
                    phi_28437_ = (_e8190 + 1i);
                }
            }
            let _e8202 = local_105;
            let _e8206 = global.member_29[1u];
            phi_28439_ = (max(_e8202, vec3<f32>(0f, 0f, 0f)) * _e8206);
        } else {
            let _e8209 = global.member_9;
            let _e8212 = global.member_8;
            let _e8221 = global.member_8[3u];
            phi_28439_ = (mix(_e8209.xyz, _e8212.xyz, vec3(((_e1292.y * 0.5f) + 0.5f))) * _e8221);
        }
        let _e8224 = phi_28439_;
        let _e8227 = global.member_34[1u];
        phi_28444_ = _e8224;
        if (_e8227 > 0.5f) {
            let _e8232 = global.member_34[0u];
            phi_28443_ = _e8224;
            phi_28442_ = 0i;
            loop {
                let _e8235 = phi_28443_;
                let _e8237 = phi_28442_;
                local_123 = _e8235;
                if (_e8237 < i32(_e8227)) {
                    let _e8240 = (8i * (i32(_e8232) + _e8237));
                    let _e8244 = global_6.member[(_e8240 + 3i)];
                    let _e8245 = bitcast<vec4<f32>>(_e8244);
                    let _e8248 = global_6.member[_e8240];
                    let _e8249 = bitcast<vec4<f32>>(_e8248);
                    let _e8253 = global_6.member[(_e8240 + 1i)];
                    let _e8254 = bitcast<vec4<f32>>(_e8253);
                    let _e8258 = global_6.member[(_e8240 + 2i)];
                    let _e8259 = bitcast<vec4<f32>>(_e8258);
                    let _e8260 = _e8249.xyz;
                    let _e8264 = _e8254.xyz;
                    let _e8268 = _e8259.xyz;
                    let _e8272 = vec3<f32>((dot(_e8260, _e1300) + _e8249.w), (dot(_e8264, _e1300) + _e8254.w), (dot(_e8268, _e1300) + _e8259.w));
                    let _e8273 = _e8245.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8277 = (_e8273 - abs(_e8272));
                            let _e8282 = min(_e8277.x, min(_e8277.y, _e8277.z));
                            if (_e8282 <= 0f) {
                                phi_28482_ = 0f;
                                break;
                            }
                            if (_e8245.w <= 0f) {
                                phi_28482_ = 1f;
                                break;
                            }
                            let _e8286 = min((_e8282 / _e8245.w), 1f);
                            phi_28482_ = ((_e8286 * _e8286) * (3f - (2f * _e8286)));
                            break;
                        }
                    }
                    let _e8292 = phi_28482_;
                    if (_e8292 <= 0f) {
                        phi_28745_ = _e8235;
                        continue;
                    }
                    let _e8297 = global_6.member[(_e8240 + 4i)];
                    let _e8299 = bitcast<vec4<f32>>(_e8297).xyz;
                    let _e8303 = global_6.member[(_e8240 + 5i)];
                    let _e8304 = bitcast<vec4<f32>>(_e8303);
                    let _e8309 = global_6.member[(_e8240 + 6i)][0u];
                    let _e8310 = bitcast<i32>(_e8309);
                    let _e8311 = dot(_e8260, _e1292);
                    let _e8312 = dot(_e8264, _e1292);
                    let _e8313 = dot(_e8268, _e1292);
                    let _e8314 = vec3<f32>(_e8311, _e8312, _e8313);
                    let _e8320 = ((_e1300 + (_e1292 * _e8304.x)) + (_e1302 * _e8304.y));
                    let _e8335 = clamp(((((vec3<f32>((dot(_e8260, _e8320) + _e8249.w), (dot(_e8264, _e8320) + _e8254.w), (dot(_e8268, _e8320) + _e8259.w)) + _e8273) / max((_e8273 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e8299) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e8299 - vec3<f32>(1f, 1f, 1f)));
                    let _e8336 = vec3<i32>(_e8299);
                    let _e8340 = min(vec3<i32>(_e8335), max((_e8336 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e8342 = (_e8335 - vec3<f32>(_e8340));
                    let _e8343 = (0.488603f * _e8312);
                    let _e8344 = (0.488603f * _e8313);
                    let _e8345 = (0.488603f * _e8311);
                    let _e8346 = (1.092548f * _e8311);
                    let _e8347 = (_e8346 * _e8312);
                    let _e8349 = ((1.092548f * _e8312) * _e8313);
                    let _e8353 = (0.315392f * (((3f * _e8313) * _e8313) - 1f));
                    let _e8354 = (_e8346 * _e8313);
                    let _e8358 = (0.546274f * ((_e8311 * _e8311) - (_e8312 * _e8312)));
                    let _e8359 = (_e8336 - vec3<i32>(1i, 1i, 1i));
                    let _e8360 = min(_e8340, _e8359);
                    let _e8371 = (_e8310 + ((_e8360.x + (_e8336.x * (_e8360.y + (_e8336.y * _e8360.z)))) * 4i));
                    let _e8372 = (vec3<f32>(1f, 1f, 1f) - _e8342);
                    let _e8379 = ((((((vec3<f32>(_e8360) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8299) * _e8273) * 2f) - _e8273) - _e8272);
                    let _e8385 = (dot((_e8379 * inverseSqrt(max(dot(_e8379, _e8379), 0.0000000001f))), _e8314) + 1f);
                    let _e8388 = (_e8372.x * _e8372.y);
                    let _e8395 = (_e8371 + 3i);
                    let _e8399 = global_6.member[_e8395][1u];
                    let _e8404 = (((_e8388 * _e8372.z) * ((0.25f * (_e8385 * _e8385)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8399).y > 0.5f)));
                    let _e8407 = global_6.member[_e8371];
                    let _e8411 = global_6.member[(_e8371 + 1i)];
                    let _e8415 = global_6.member[(_e8371 + 2i)];
                    let _e8418 = global_6.member[_e8395];
                    let _e8420 = unpack2x16float(_e8407.x);
                    let _e8422 = unpack2x16float(_e8407.y);
                    let _e8424 = unpack2x16float(_e8407.z);
                    let _e8426 = unpack2x16float(_e8407.w);
                    let _e8428 = unpack2x16float(_e8411.x);
                    let _e8430 = unpack2x16float(_e8411.y);
                    let _e8432 = unpack2x16float(_e8411.z);
                    let _e8434 = unpack2x16float(_e8411.w);
                    let _e8436 = unpack2x16float(_e8415.x);
                    let _e8438 = unpack2x16float(_e8415.y);
                    let _e8440 = unpack2x16float(_e8415.z);
                    let _e8442 = unpack2x16float(_e8415.w);
                    let _e8444 = unpack2x16float(_e8418.x);
                    let _e8500 = ((((((((((vec3<f32>(_e8420.x, _e8420.y, _e8422.x) * 0.282095f) + (vec3<f32>(_e8422.y, _e8424.x, _e8424.y) * _e8343)) + (vec3<f32>(_e8426.x, _e8426.y, _e8428.x) * _e8344)) + (vec3<f32>(_e8428.y, _e8430.x, _e8430.y) * _e8345)) + (vec3<f32>(_e8432.x, _e8432.y, _e8434.x) * _e8347)) + (vec3<f32>(_e8434.y, _e8436.x, _e8436.y) * _e8349)) + (vec3<f32>(_e8438.x, _e8438.y, _e8440.x) * _e8353)) + (vec3<f32>(_e8440.y, _e8442.x, _e8442.y) * _e8354)) + (vec3<f32>(_e8444.x, _e8444.y, unpack2x16float(_e8418.y).x) * _e8358)) * _e8404);
                    let _e8506 = min((_e8340 + vec3<i32>(1i, 0i, 0i)), _e8359);
                    let _e8515 = (_e8310 + ((_e8506.x + (_e8336.x * (_e8506.y + (_e8336.y * _e8506.z)))) * 4i));
                    let _e8522 = ((((((vec3<f32>(_e8506) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8299) * _e8273) * 2f) - _e8273) - _e8272);
                    let _e8528 = (dot((_e8522 * inverseSqrt(max(dot(_e8522, _e8522), 0.0000000001f))), _e8314) + 1f);
                    let _e8530 = (_e8342.x * _e8372.y);
                    let _e8536 = (_e8515 + 3i);
                    let _e8540 = global_6.member[_e8536][1u];
                    let _e8545 = (((_e8530 * _e8372.z) * ((0.25f * (_e8528 * _e8528)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8540).y > 0.5f)));
                    let _e8548 = global_6.member[_e8515];
                    let _e8552 = global_6.member[(_e8515 + 1i)];
                    let _e8556 = global_6.member[(_e8515 + 2i)];
                    let _e8559 = global_6.member[_e8536];
                    let _e8561 = unpack2x16float(_e8548.x);
                    let _e8563 = unpack2x16float(_e8548.y);
                    let _e8565 = unpack2x16float(_e8548.z);
                    let _e8567 = unpack2x16float(_e8548.w);
                    let _e8569 = unpack2x16float(_e8552.x);
                    let _e8571 = unpack2x16float(_e8552.y);
                    let _e8573 = unpack2x16float(_e8552.z);
                    let _e8575 = unpack2x16float(_e8552.w);
                    let _e8577 = unpack2x16float(_e8556.x);
                    let _e8579 = unpack2x16float(_e8556.y);
                    let _e8581 = unpack2x16float(_e8556.z);
                    let _e8583 = unpack2x16float(_e8556.w);
                    let _e8585 = unpack2x16float(_e8559.x);
                    let _e8641 = ((((((((((vec3<f32>(_e8561.x, _e8561.y, _e8563.x) * 0.282095f) + (vec3<f32>(_e8563.y, _e8565.x, _e8565.y) * _e8343)) + (vec3<f32>(_e8567.x, _e8567.y, _e8569.x) * _e8344)) + (vec3<f32>(_e8569.y, _e8571.x, _e8571.y) * _e8345)) + (vec3<f32>(_e8573.x, _e8573.y, _e8575.x) * _e8347)) + (vec3<f32>(_e8575.y, _e8577.x, _e8577.y) * _e8349)) + (vec3<f32>(_e8579.x, _e8579.y, _e8581.x) * _e8353)) + (vec3<f32>(_e8581.y, _e8583.x, _e8583.y) * _e8354)) + (vec3<f32>(_e8585.x, _e8585.y, unpack2x16float(_e8559.y).x) * _e8358)) * _e8545);
                    let _e8648 = min((_e8340 + vec3<i32>(0i, 1i, 0i)), _e8359);
                    let _e8657 = (_e8310 + ((_e8648.x + (_e8336.x * (_e8648.y + (_e8336.y * _e8648.z)))) * 4i));
                    let _e8664 = ((((((vec3<f32>(_e8648) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8299) * _e8273) * 2f) - _e8273) - _e8272);
                    let _e8670 = (dot((_e8664 * inverseSqrt(max(dot(_e8664, _e8664), 0.0000000001f))), _e8314) + 1f);
                    let _e8672 = (_e8372.x * _e8342.y);
                    let _e8678 = (_e8657 + 3i);
                    let _e8682 = global_6.member[_e8678][1u];
                    let _e8687 = (((_e8672 * _e8372.z) * ((0.25f * (_e8670 * _e8670)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8682).y > 0.5f)));
                    let _e8690 = global_6.member[_e8657];
                    let _e8694 = global_6.member[(_e8657 + 1i)];
                    let _e8698 = global_6.member[(_e8657 + 2i)];
                    let _e8701 = global_6.member[_e8678];
                    let _e8703 = unpack2x16float(_e8690.x);
                    let _e8705 = unpack2x16float(_e8690.y);
                    let _e8707 = unpack2x16float(_e8690.z);
                    let _e8709 = unpack2x16float(_e8690.w);
                    let _e8711 = unpack2x16float(_e8694.x);
                    let _e8713 = unpack2x16float(_e8694.y);
                    let _e8715 = unpack2x16float(_e8694.z);
                    let _e8717 = unpack2x16float(_e8694.w);
                    let _e8719 = unpack2x16float(_e8698.x);
                    let _e8721 = unpack2x16float(_e8698.y);
                    let _e8723 = unpack2x16float(_e8698.z);
                    let _e8725 = unpack2x16float(_e8698.w);
                    let _e8727 = unpack2x16float(_e8701.x);
                    let _e8783 = ((((((((((vec3<f32>(_e8703.x, _e8703.y, _e8705.x) * 0.282095f) + (vec3<f32>(_e8705.y, _e8707.x, _e8707.y) * _e8343)) + (vec3<f32>(_e8709.x, _e8709.y, _e8711.x) * _e8344)) + (vec3<f32>(_e8711.y, _e8713.x, _e8713.y) * _e8345)) + (vec3<f32>(_e8715.x, _e8715.y, _e8717.x) * _e8347)) + (vec3<f32>(_e8717.y, _e8719.x, _e8719.y) * _e8349)) + (vec3<f32>(_e8721.x, _e8721.y, _e8723.x) * _e8353)) + (vec3<f32>(_e8723.y, _e8725.x, _e8725.y) * _e8354)) + (vec3<f32>(_e8727.x, _e8727.y, unpack2x16float(_e8701.y).x) * _e8358)) * _e8687);
                    let _e8790 = min((_e8340 + vec3<i32>(1i, 1i, 0i)), _e8359);
                    let _e8799 = (_e8310 + ((_e8790.x + (_e8336.x * (_e8790.y + (_e8336.y * _e8790.z)))) * 4i));
                    let _e8806 = ((((((vec3<f32>(_e8790) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8299) * _e8273) * 2f) - _e8273) - _e8272);
                    let _e8812 = (dot((_e8806 * inverseSqrt(max(dot(_e8806, _e8806), 0.0000000001f))), _e8314) + 1f);
                    let _e8813 = (_e8342.x * _e8342.y);
                    let _e8819 = (_e8799 + 3i);
                    let _e8823 = global_6.member[_e8819][1u];
                    let _e8828 = (((_e8813 * _e8372.z) * ((0.25f * (_e8812 * _e8812)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8823).y > 0.5f)));
                    let _e8831 = global_6.member[_e8799];
                    let _e8835 = global_6.member[(_e8799 + 1i)];
                    let _e8839 = global_6.member[(_e8799 + 2i)];
                    let _e8842 = global_6.member[_e8819];
                    let _e8844 = unpack2x16float(_e8831.x);
                    let _e8846 = unpack2x16float(_e8831.y);
                    let _e8848 = unpack2x16float(_e8831.z);
                    let _e8850 = unpack2x16float(_e8831.w);
                    let _e8852 = unpack2x16float(_e8835.x);
                    let _e8854 = unpack2x16float(_e8835.y);
                    let _e8856 = unpack2x16float(_e8835.z);
                    let _e8858 = unpack2x16float(_e8835.w);
                    let _e8860 = unpack2x16float(_e8839.x);
                    let _e8862 = unpack2x16float(_e8839.y);
                    let _e8864 = unpack2x16float(_e8839.z);
                    let _e8866 = unpack2x16float(_e8839.w);
                    let _e8868 = unpack2x16float(_e8842.x);
                    let _e8924 = ((((((((((vec3<f32>(_e8844.x, _e8844.y, _e8846.x) * 0.282095f) + (vec3<f32>(_e8846.y, _e8848.x, _e8848.y) * _e8343)) + (vec3<f32>(_e8850.x, _e8850.y, _e8852.x) * _e8344)) + (vec3<f32>(_e8852.y, _e8854.x, _e8854.y) * _e8345)) + (vec3<f32>(_e8856.x, _e8856.y, _e8858.x) * _e8347)) + (vec3<f32>(_e8858.y, _e8860.x, _e8860.y) * _e8349)) + (vec3<f32>(_e8862.x, _e8862.y, _e8864.x) * _e8353)) + (vec3<f32>(_e8864.y, _e8866.x, _e8866.y) * _e8354)) + (vec3<f32>(_e8868.x, _e8868.y, unpack2x16float(_e8842.y).x) * _e8358)) * _e8828);
                    let _e8931 = min((_e8340 + vec3<i32>(0i, 0i, 1i)), _e8359);
                    let _e8940 = (_e8310 + ((_e8931.x + (_e8336.x * (_e8931.y + (_e8336.y * _e8931.z)))) * 4i));
                    let _e8947 = ((((((vec3<f32>(_e8931) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8299) * _e8273) * 2f) - _e8273) - _e8272);
                    let _e8953 = (dot((_e8947 * inverseSqrt(max(dot(_e8947, _e8947), 0.0000000001f))), _e8314) + 1f);
                    let _e8960 = (_e8940 + 3i);
                    let _e8964 = global_6.member[_e8960][1u];
                    let _e8969 = (((_e8388 * _e8342.z) * ((0.25f * (_e8953 * _e8953)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8964).y > 0.5f)));
                    let _e8972 = global_6.member[_e8940];
                    let _e8976 = global_6.member[(_e8940 + 1i)];
                    let _e8980 = global_6.member[(_e8940 + 2i)];
                    let _e8983 = global_6.member[_e8960];
                    let _e8985 = unpack2x16float(_e8972.x);
                    let _e8987 = unpack2x16float(_e8972.y);
                    let _e8989 = unpack2x16float(_e8972.z);
                    let _e8991 = unpack2x16float(_e8972.w);
                    let _e8993 = unpack2x16float(_e8976.x);
                    let _e8995 = unpack2x16float(_e8976.y);
                    let _e8997 = unpack2x16float(_e8976.z);
                    let _e8999 = unpack2x16float(_e8976.w);
                    let _e9001 = unpack2x16float(_e8980.x);
                    let _e9003 = unpack2x16float(_e8980.y);
                    let _e9005 = unpack2x16float(_e8980.z);
                    let _e9007 = unpack2x16float(_e8980.w);
                    let _e9009 = unpack2x16float(_e8983.x);
                    let _e9065 = ((((((((((vec3<f32>(_e8985.x, _e8985.y, _e8987.x) * 0.282095f) + (vec3<f32>(_e8987.y, _e8989.x, _e8989.y) * _e8343)) + (vec3<f32>(_e8991.x, _e8991.y, _e8993.x) * _e8344)) + (vec3<f32>(_e8993.y, _e8995.x, _e8995.y) * _e8345)) + (vec3<f32>(_e8997.x, _e8997.y, _e8999.x) * _e8347)) + (vec3<f32>(_e8999.y, _e9001.x, _e9001.y) * _e8349)) + (vec3<f32>(_e9003.x, _e9003.y, _e9005.x) * _e8353)) + (vec3<f32>(_e9005.y, _e9007.x, _e9007.y) * _e8354)) + (vec3<f32>(_e9009.x, _e9009.y, unpack2x16float(_e8983.y).x) * _e8358)) * _e8969);
                    let _e9072 = min((_e8340 + vec3<i32>(1i, 0i, 1i)), _e8359);
                    let _e9081 = (_e8310 + ((_e9072.x + (_e8336.x * (_e9072.y + (_e8336.y * _e9072.z)))) * 4i));
                    let _e9088 = ((((((vec3<f32>(_e9072) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8299) * _e8273) * 2f) - _e8273) - _e8272);
                    let _e9094 = (dot((_e9088 * inverseSqrt(max(dot(_e9088, _e9088), 0.0000000001f))), _e8314) + 1f);
                    let _e9100 = (_e9081 + 3i);
                    let _e9104 = global_6.member[_e9100][1u];
                    let _e9109 = (((_e8530 * _e8342.z) * ((0.25f * (_e9094 * _e9094)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9104).y > 0.5f)));
                    let _e9112 = global_6.member[_e9081];
                    let _e9116 = global_6.member[(_e9081 + 1i)];
                    let _e9120 = global_6.member[(_e9081 + 2i)];
                    let _e9123 = global_6.member[_e9100];
                    let _e9125 = unpack2x16float(_e9112.x);
                    let _e9127 = unpack2x16float(_e9112.y);
                    let _e9129 = unpack2x16float(_e9112.z);
                    let _e9131 = unpack2x16float(_e9112.w);
                    let _e9133 = unpack2x16float(_e9116.x);
                    let _e9135 = unpack2x16float(_e9116.y);
                    let _e9137 = unpack2x16float(_e9116.z);
                    let _e9139 = unpack2x16float(_e9116.w);
                    let _e9141 = unpack2x16float(_e9120.x);
                    let _e9143 = unpack2x16float(_e9120.y);
                    let _e9145 = unpack2x16float(_e9120.z);
                    let _e9147 = unpack2x16float(_e9120.w);
                    let _e9149 = unpack2x16float(_e9123.x);
                    let _e9205 = ((((((((((vec3<f32>(_e9125.x, _e9125.y, _e9127.x) * 0.282095f) + (vec3<f32>(_e9127.y, _e9129.x, _e9129.y) * _e8343)) + (vec3<f32>(_e9131.x, _e9131.y, _e9133.x) * _e8344)) + (vec3<f32>(_e9133.y, _e9135.x, _e9135.y) * _e8345)) + (vec3<f32>(_e9137.x, _e9137.y, _e9139.x) * _e8347)) + (vec3<f32>(_e9139.y, _e9141.x, _e9141.y) * _e8349)) + (vec3<f32>(_e9143.x, _e9143.y, _e9145.x) * _e8353)) + (vec3<f32>(_e9145.y, _e9147.x, _e9147.y) * _e8354)) + (vec3<f32>(_e9149.x, _e9149.y, unpack2x16float(_e9123.y).x) * _e8358)) * _e9109);
                    let _e9212 = min((_e8340 + vec3<i32>(0i, 1i, 1i)), _e8359);
                    let _e9221 = (_e8310 + ((_e9212.x + (_e8336.x * (_e9212.y + (_e8336.y * _e9212.z)))) * 4i));
                    let _e9228 = ((((((vec3<f32>(_e9212) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8299) * _e8273) * 2f) - _e8273) - _e8272);
                    let _e9234 = (dot((_e9228 * inverseSqrt(max(dot(_e9228, _e9228), 0.0000000001f))), _e8314) + 1f);
                    let _e9240 = (_e9221 + 3i);
                    let _e9244 = global_6.member[_e9240][1u];
                    let _e9249 = (((_e8672 * _e8342.z) * ((0.25f * (_e9234 * _e9234)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9244).y > 0.5f)));
                    let _e9252 = global_6.member[_e9221];
                    let _e9256 = global_6.member[(_e9221 + 1i)];
                    let _e9260 = global_6.member[(_e9221 + 2i)];
                    let _e9263 = global_6.member[_e9240];
                    let _e9265 = unpack2x16float(_e9252.x);
                    let _e9267 = unpack2x16float(_e9252.y);
                    let _e9269 = unpack2x16float(_e9252.z);
                    let _e9271 = unpack2x16float(_e9252.w);
                    let _e9273 = unpack2x16float(_e9256.x);
                    let _e9275 = unpack2x16float(_e9256.y);
                    let _e9277 = unpack2x16float(_e9256.z);
                    let _e9279 = unpack2x16float(_e9256.w);
                    let _e9281 = unpack2x16float(_e9260.x);
                    let _e9283 = unpack2x16float(_e9260.y);
                    let _e9285 = unpack2x16float(_e9260.z);
                    let _e9287 = unpack2x16float(_e9260.w);
                    let _e9289 = unpack2x16float(_e9263.x);
                    let _e9345 = ((((((((((vec3<f32>(_e9265.x, _e9265.y, _e9267.x) * 0.282095f) + (vec3<f32>(_e9267.y, _e9269.x, _e9269.y) * _e8343)) + (vec3<f32>(_e9271.x, _e9271.y, _e9273.x) * _e8344)) + (vec3<f32>(_e9273.y, _e9275.x, _e9275.y) * _e8345)) + (vec3<f32>(_e9277.x, _e9277.y, _e9279.x) * _e8347)) + (vec3<f32>(_e9279.y, _e9281.x, _e9281.y) * _e8349)) + (vec3<f32>(_e9283.x, _e9283.y, _e9285.x) * _e8353)) + (vec3<f32>(_e9285.y, _e9287.x, _e9287.y) * _e8354)) + (vec3<f32>(_e9289.x, _e9289.y, unpack2x16float(_e9263.y).x) * _e8358)) * _e9249);
                    let _e9352 = min((_e8340 + vec3<i32>(1i, 1i, 1i)), _e8359);
                    let _e9361 = (_e8310 + ((_e9352.x + (_e8336.x * (_e9352.y + (_e8336.y * _e9352.z)))) * 4i));
                    let _e9368 = ((((((vec3<f32>(_e9352) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8299) * _e8273) * 2f) - _e8273) - _e8272);
                    let _e9374 = (dot((_e9368 * inverseSqrt(max(dot(_e9368, _e9368), 0.0000000001f))), _e8314) + 1f);
                    let _e9380 = (_e9361 + 3i);
                    let _e9384 = global_6.member[_e9380][1u];
                    let _e9389 = (((_e8813 * _e8342.z) * ((0.25f * (_e9374 * _e9374)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9384).y > 0.5f)));
                    let _e9392 = global_6.member[_e9361];
                    let _e9396 = global_6.member[(_e9361 + 1i)];
                    let _e9400 = global_6.member[(_e9361 + 2i)];
                    let _e9403 = global_6.member[_e9380];
                    let _e9405 = unpack2x16float(_e9392.x);
                    let _e9407 = unpack2x16float(_e9392.y);
                    let _e9409 = unpack2x16float(_e9392.z);
                    let _e9411 = unpack2x16float(_e9392.w);
                    let _e9413 = unpack2x16float(_e9396.x);
                    let _e9415 = unpack2x16float(_e9396.y);
                    let _e9417 = unpack2x16float(_e9396.z);
                    let _e9419 = unpack2x16float(_e9396.w);
                    let _e9421 = unpack2x16float(_e9400.x);
                    let _e9423 = unpack2x16float(_e9400.y);
                    let _e9425 = unpack2x16float(_e9400.z);
                    let _e9427 = unpack2x16float(_e9400.w);
                    let _e9429 = unpack2x16float(_e9403.x);
                    let _e9485 = ((((((((((vec3<f32>(_e9405.x, _e9405.y, _e9407.x) * 0.282095f) + (vec3<f32>(_e9407.y, _e9409.x, _e9409.y) * _e8343)) + (vec3<f32>(_e9411.x, _e9411.y, _e9413.x) * _e8344)) + (vec3<f32>(_e9413.y, _e9415.x, _e9415.y) * _e8345)) + (vec3<f32>(_e9417.x, _e9417.y, _e9419.x) * _e8347)) + (vec3<f32>(_e9419.y, _e9421.x, _e9421.y) * _e8349)) + (vec3<f32>(_e9423.x, _e9423.y, _e9425.x) * _e8353)) + (vec3<f32>(_e9425.y, _e9427.x, _e9427.y) * _e8354)) + (vec3<f32>(_e9429.x, _e9429.y, unpack2x16float(_e9403.y).x) * _e8358)) * _e9389);
                    let _e9490 = (((((((vec4<f32>(_e8500.x, _e8500.y, _e8500.z, _e8404) + vec4<f32>(_e8641.x, _e8641.y, _e8641.z, _e8545)) + vec4<f32>(_e8783.x, _e8783.y, _e8783.z, _e8687)) + vec4<f32>(_e8924.x, _e8924.y, _e8924.z, _e8828)) + vec4<f32>(_e9065.x, _e9065.y, _e9065.z, _e8969)) + vec4<f32>(_e9205.x, _e9205.y, _e9205.z, _e9109)) + vec4<f32>(_e9345.x, _e9345.y, _e9345.z, _e9249)) + vec4<f32>(_e9485.x, _e9485.y, _e9485.z, _e9389));
                    phi_28746_ = _e8235;
                    if (_e9490.w > 0.00001f) {
                        phi_28746_ = mix(_e8235, ((max(_e9490.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e9490.w)) * _e8304.z), vec3(_e8292));
                    }
                    let _e9502 = phi_28746_;
                    phi_28745_ = _e9502;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9504 = phi_28745_;
                    phi_28443_ = _e9504;
                    phi_28442_ = (_e8237 + 1i);
                }
            }
            let _e9985 = local_123;
            phi_28444_ = _e9985;
        }
        let _e9507 = phi_28444_;
        phi_28479_ = (_e9507 * _e2181);
    }
    let _e9510 = phi_28479_;
    let _e9513 = global.member_33[3u];
    phi_28480_ = _e9510;
    if (_e9513 > 0.5f) {
        phi_28480_ = (_e9510 / (vec3<f32>(1f, 1f, 1f) + _e9510));
    }
    let _e9518 = phi_28480_;
    global_33 = vec4<f32>(_e9518.x, _e9518.y, _e9518.z, ((_e491 * _e494) * _e481.w));
    let _e9523 = global_35;
    let _e9524 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e9524.w <= 0f) {
                phi_28481_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_28481_ = (((_e9524.xy / vec2(_e9524.w)) - (_e9523.xy / vec2(_e9523.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e9538 = phi_28481_;
    global_34 = _e9538;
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
