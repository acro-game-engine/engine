// Generated from mesh_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 98f47708a1809643
// glsl-fnv1a64: 2d33f3637186cf8f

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
var<private> global_29: vec4<f32>;
var<private> global_30: bool;
var<private> global_31: vec4<f32>;
@group(2) @binding(10) 
var global_32: texture_2d<f32>;
var<private> global_33: vec4<f32>;
@group(2) @binding(13) 
var global_34: texture_2d<f32>;
var<private> global_35: vec4<f32>;
var<private> global_36: vec2<f32>;
var<private> global_37: vec4<f32>;
var<private> global_38: vec4<f32>;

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
    var phi_26076_: vec2<f32>;
    var phi_26077_: vec2<f32>;
    var phi_26078_: vec2<f32>;
    var phi_26079_: vec2<f32>;
    var phi_26080_: vec2<f32>;
    var phi_26081_: vec2<f32>;
    var phi_26082_: vec2<f32>;
    var phi_26083_: vec2<f32>;
    var phi_26084_: vec2<f32>;
    var phi_26085_: vec4<f32>;
    var phi_26086_: vec4<f32>;
    var phi_26087_: vec4<f32>;
    var phi_26258_: vec4<f32>;
    var phi_26236_: vec2<f32>;
    var phi_26209_: vec4<f32>;
    var phi_26189_: vec2<f32>;
    var phi_26164_: vec4<f32>;
    var phi_26145_: vec2<f32>;
    var phi_26126_: vec3<f32>;
    var phi_26106_: vec3<f32>;
    var phi_26088_: vec4<f32>;
    var phi_26091_: vec3<f32>;
    var phi_26089_: f32;
    var local_27: vec3<f32>;
    var phi_27126_: vec2<f32>;
    var phi_27052_: f32;
    var phi_26463_: vec3<f32>;
    var phi_26094_: vec3<f32>;
    var phi_26121_: vec3<f32>;
    var phi_26935_: vec4<f32>;
    var phi_26103_: vec3<f32>;
    var phi_26095_: vec3<f32>;
    var phi_26176_: vec2<f32>;
    var phi_26177_: vec3<f32>;
    var phi_26227_: vec3<f32>;
    var phi_26220_: vec2<f32>;
    var phi_26221_: vec3<f32>;
    var phi_26276_: vec3<f32>;
    var phi_26269_: vec2<f32>;
    var phi_26270_: vec3<f32>;
    var phi_26277_: vec3<f32>;
    var phi_26097_: vec2<f32>;
    var phi_26098_: vec3<f32>;
    var phi_26283_: vec3<f32>;
    var phi_26282_: vec3<f32>;
    var phi_26281_: vec3<f32>;
    var phi_26278_: f32;
    var phi_5352_: bool;
    var phi_26393_: vec3<f32>;
    var phi_26284_: i32;
    var phi_8112_: bool;
    var local_28: i32;
    var local_29: i32;
    var phi_26286_: f32;
    var local_30: i32;
    var local_31: i32;
    var phi_8302_: bool;
    var phi_8309_: bool;
    var phi_8316_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var local_35: f32;
    var phi_26303_: vec2<f32>;
    var phi_26301_: f32;
    var phi_26300_: f32;
    var phi_26299_: i32;
    var local_36: f32;
    var local_37: f32;
    var phi_26291_: f32;
    var phi_26288_: i32;
    var phi_26297_: f32;
    var phi_26294_: i32;
    var local_38: f32;
    var phi_26298_: f32;
    var phi_26302_: f32;
    var phi_26304_: f32;
    var local_39: i32;
    var local_40: i32;
    var local_41: i32;
    var local_42: bool;
    var phi_26315_: f32;
    var phi_8788_: bool;
    var phi_8795_: bool;
    var phi_8802_: bool;
    var local_43: f32;
    var phi_26333_: vec2<f32>;
    var phi_26331_: f32;
    var phi_26330_: f32;
    var phi_26329_: i32;
    var local_44: f32;
    var local_45: f32;
    var phi_26321_: f32;
    var phi_26318_: i32;
    var phi_26327_: f32;
    var phi_26324_: i32;
    var local_46: f32;
    var phi_26328_: f32;
    var phi_26332_: f32;
    var phi_26334_: f32;
    var phi_26360_: f32;
    var phi_26357_: vec3<f32>;
    var phi_26359_: f32;
    var phi_26356_: vec3<f32>;
    var phi_26362_: vec3<f32>;
    var phi_26361_: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_26422_: f32;
    var phi_26421_: f32;
    var phi_26420_: f32;
    var phi_26419_: i32;
    var phi_26429_: f32;
    var phi_26437_: f32;
    var phi_26433_: f32;
    var phi_26428_: f32;
    var phi_26424_: i32;
    var phi_28655_: f32;
    var phi_9291_: bool;
    var phi_9299_: bool;
    var local_49: f32;
    var phi_28659_: f32;
    var phi_28667_: f32;
    var phi_28666_: f32;
    var phi_28664_: f32;
    var phi_28656_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var phi_26423_: f32;
    var phi_26442_: f32;
    var phi_27246_: f32;
    var phi_27245_: f32;
    var phi_27193_: vec3<f32>;
    var phi_26775_: vec4<f32>;
    var phi_26879_: vec4<f32>;
    var phi_26880_: vec4<f32>;
    var phi_26881_: vec4<f32>;
    var phi_26882_: f32;
    var phi_26907_: vec4<f32>;
    var phi_26919_: vec4<f32>;
    var phi_26920_: vec4<f32>;
    var phi_26921_: vec4<f32>;
    var phi_26989_: f32;
    var phi_27348_: f32;
    var phi_28157_: vec3<f32>;
    var phi_28156_: i32;
    var local_54: vec3<f32>;
    var phi_28158_: vec3<f32>;
    var phi_28168_: vec3<f32>;
    var phi_28167_: i32;
    var phi_28648_: f32;
    var phi_28725_: vec3<f32>;
    var phi_28724_: vec3<f32>;
    var local_55: vec3<f32>;
    var phi_28317_: vec3<f32>;
    var phi_28287_: vec3<f32>;
    var phi_28180_: f32;
    var phi_28177_: vec3<f32>;
    var phi_28174_: f32;
    var phi_28173_: f32;
    var phi_28172_: i32;
    var phi_28754_: f32;
    var phi_28751_: vec3<f32>;
    var phi_28752_: f32;
    var phi_28749_: vec3<f32>;
    var phi_28740_: f32;
    var phi_28735_: f32;
    var local_56: f32;
    var local_57: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: vec3<f32>;
    var local_63: f32;
    var local_64: f32;
    var phi_28265_: f32;
    var phi_28246_: vec3<f32>;
    var phi_28237_: f32;
    var phi_28214_: bool;
    var phi_28297_: vec3<f32>;
    var phi_28298_: vec3<f32>;
    var phi_28330_: vec3<f32>;
    var phi_28331_: vec3<f32>;
    var phi_28327_: u32;
    var phi_13177_: bool;
    var phi_13184_: bool;
    var phi_13191_: bool;
    var phi_13198_: bool;
    var phi_28541_: vec2<f32>;
    var phi_28539_: f32;
    var phi_28538_: f32;
    var phi_28537_: i32;
    var local_65: f32;
    var local_66: f32;
    var phi_28529_: f32;
    var phi_28526_: i32;
    var phi_28535_: f32;
    var phi_28532_: i32;
    var local_67: f32;
    var phi_28536_: f32;
    var phi_28540_: f32;
    var phi_13270_: bool;
    var phi_28509_: i32;
    var phi_28508_: i32;
    var phi_28506_: f32;
    var phi_28525_: vec2<f32>;
    var phi_28523_: f32;
    var phi_28522_: f32;
    var phi_28521_: i32;
    var local_68: f32;
    var local_69: f32;
    var phi_28513_: f32;
    var phi_28510_: i32;
    var phi_28519_: f32;
    var phi_28516_: i32;
    var local_70: f32;
    var phi_28520_: f32;
    var phi_28524_: f32;
    var phi_28542_: f32;
    var phi_28605_: vec3<f32>;
    var phi_28329_: vec3<f32>;
    var phi_27019_: vec4<f32>;
    var phi_27033_: vec4<f32>;
    var phi_27034_: vec4<f32>;
    var phi_27035_: vec4<f32>;
    var phi_27202_: f32;
    var phi_27184_: f32;
    var phi_27230_: vec3<f32>;
    var phi_27229_: vec3<f32>;
    var phi_27234_: f32;
    var phi_27233_: f32;
    var phi_27362_: vec3<f32>;
    var phi_27266_: vec3<f32>;
    var phi_27265_: i32;
    var local_71: vec3<f32>;
    var phi_27269_: i32;
    var phi_27270_: i32;
    var phi_27276_: i32;
    var phi_27277_: i32;
    var phi_27320_: vec3<f32>;
    var phi_27308_: vec2<f32>;
    var phi_27284_: vec3<f32>;
    var phi_5932_: bool;
    var phi_27304_: f32;
    var phi_27303_: vec3<f32>;
    var phi_27302_: i32;
    var local_72: vec3<f32>;
    var local_73: f32;
    var phi_27305_: vec3<f32>;
    var phi_27329_: vec3<f32>;
    var phi_27369_: vec3<f32>;
    var phi_27368_: i32;
    var phi_28151_: f32;
    var phi_28669_: vec3<f32>;
    var phi_28668_: vec3<f32>;
    var phi_27370_: vec3<f32>;
    var phi_27393_: i32;
    var phi_27394_: i32;
    var phi_27400_: i32;
    var phi_27401_: i32;
    var phi_27407_: vec3<f32>;
    var phi_27489_: vec3<f32>;
    var phi_27423_: f32;
    var phi_27422_: i32;
    var phi_27424_: f32;
    var phi_27425_: vec3<f32>;
    var phi_27426_: vec3<f32>;
    var phi_27427_: i32;
    var phi_27428_: i32;
    var phi_27434_: vec2<u32>;
    var phi_27436_: vec2<u32>;
    var phi_27439_: vec2<u32>;
    var phi_27440_: vec2<u32>;
    var phi_27441_: i32;
    var phi_27442_: i32;
    var phi_27448_: vec2<u32>;
    var phi_27450_: vec2<u32>;
    var phi_27453_: vec2<u32>;
    var phi_27454_: vec2<u32>;
    var phi_28683_: vec3<f32>;
    var phi_28682_: f32;
    var local_74: f32;
    var local_75: vec3<f32>;
    var phi_6054_: bool;
    var phi_27564_: f32;
    var phi_27563_: vec3<f32>;
    var phi_27562_: i32;
    var local_76: vec3<f32>;
    var local_77: f32;
    var phi_27565_: vec3<f32>;
    var phi_27599_: vec3<f32>;
    var phi_27598_: vec3<f32>;
    var phi_27912_: vec3<f32>;
    var phi_27857_: vec3<f32>;
    var phi_27804_: vec3<f32>;
    var phi_27717_: vec3<f32>;
    var phi_27712_: vec3<f32>;
    var phi_27710_: vec2<f32>;
    var phi_27708_: f32;
    var phi_27705_: vec3<f32>;
    var phi_27703_: vec3<f32>;
    var phi_27702_: f32;
    var phi_27701_: f32;
    var phi_27700_: i32;
    var phi_27722_: vec3<f32>;
    var phi_28706_: vec3<f32>;
    var phi_28712_: f32;
    var phi_28709_: vec3<f32>;
    var phi_28718_: vec3<f32>;
    var phi_28716_: vec3<f32>;
    var phi_28714_: vec2<f32>;
    var phi_28717_: vec3<f32>;
    var phi_28715_: vec3<f32>;
    var phi_28713_: vec2<f32>;
    var phi_28710_: f32;
    var phi_28707_: vec3<f32>;
    var phi_28703_: vec3<f32>;
    var phi_28698_: f32;
    var phi_28693_: f32;
    var local_78: f32;
    var local_79: f32;
    var local_80: f32;
    var local_81: vec3<f32>;
    var local_82: vec3<f32>;
    var local_83: vec3<f32>;
    var phi_27792_: vec3<f32>;
    var local_84: f32;
    var local_85: f32;
    var local_86: f32;
    var local_87: vec3<f32>;
    var local_88: f32;
    var local_89: f32;
    var local_90: vec2<f32>;
    var local_91: vec3<f32>;
    var phi_27713_: vec3<f32>;
    var local_92: vec2<f32>;
    var local_93: vec3<f32>;
    var phi_27718_: vec3<f32>;
    var local_94: f32;
    var local_95: f32;
    var local_96: vec2<f32>;
    var phi_27793_: f32;
    var phi_27783_: vec3<f32>;
    var phi_27774_: vec3<f32>;
    var phi_27765_: f32;
    var phi_27757_: vec3<f32>;
    var phi_27750_: vec3<f32>;
    var phi_27743_: vec2<f32>;
    var phi_27742_: bool;
    var phi_27814_: vec3<f32>;
    var phi_27815_: vec3<f32>;
    var local_97: bool;
    var phi_27884_: vec3<f32>;
    var local_98: i32;
    var phi_27885_: vec3<f32>;
    var phi_28109_: vec3<f32>;
    var phi_28108_: vec3<f32>;
    var phi_27922_: u32;
    var phi_20118_: bool;
    var phi_20125_: bool;
    var phi_20132_: bool;
    var phi_20139_: bool;
    var phi_27958_: vec2<f32>;
    var phi_27956_: f32;
    var phi_27955_: f32;
    var phi_27954_: i32;
    var local_99: f32;
    var local_100: f32;
    var phi_27946_: f32;
    var phi_27943_: i32;
    var phi_27952_: f32;
    var phi_27949_: i32;
    var local_101: f32;
    var phi_27953_: f32;
    var phi_27957_: f32;
    var phi_20211_: bool;
    var phi_27926_: i32;
    var phi_27925_: i32;
    var phi_27923_: f32;
    var phi_27942_: vec2<f32>;
    var phi_27940_: f32;
    var phi_27939_: f32;
    var phi_27938_: i32;
    var local_102: f32;
    var local_103: f32;
    var phi_27930_: f32;
    var phi_27927_: i32;
    var phi_27936_: f32;
    var phi_27933_: i32;
    var local_104: f32;
    var phi_27937_: f32;
    var phi_27941_: f32;
    var phi_27959_: f32;
    var phi_28106_: vec3<f32>;
    var phi_28332_: vec3<f32>;
    var phi_28328_: vec3<f32>;
    var phi_28431_: f32;
    var phi_28434_: f32;
    var phi_28457_: vec3<f32>;
    var phi_28456_: i32;
    var local_105: vec3<f32>;
    var phi_28458_: vec3<f32>;
    var phi_28462_: vec3<f32>;
    var phi_28461_: i32;
    var phi_28501_: f32;
    var phi_28765_: vec3<f32>;
    var phi_28764_: vec3<f32>;
    var phi_28463_: vec3<f32>;
    var phi_28498_: vec3<f32>;
    var phi_28499_: vec3<f32>;
    var phi_28500_: vec2<f32>;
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

    let _e309 = global_11.member_2;
    let _e311 = global_26;
    let _e315 = global_11.member_2[2u];
    let _e318 = global_11.member_3;
    let _e323 = global_11.member_3[2u];
    let _e325 = vec2<f32>((dot(_e309.xy, _e311) + _e315), (dot(_e318.xy, _e311) + _e323));
    let _e328 = global_11.member_7[0u];
    let _e329 = (_e328 > 0f);
    if _e329 {
        let _e332 = global_11.member_7[1u];
        let _e333 = global_15;
        let _e334 = global_16;
        let _e335 = global_17;
        let _e338 = global_12;
        let _e341 = normalize((transpose(mat3x3<f32>(_e333, _e334, _e335)) * normalize(_e338)));
        let _e344 = max((abs(_e341) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e345 = (_e344 * _e344);
        let _e353 = (_e345 / vec3(max(((_e345.x + _e345.y) + _e345.z), 0.00000001f)));
        let _e354 = global_14;
        let _e355 = (_e354 * _e328);
        let _e356 = dpdx(_e354);
        let _e357 = (_e356 * _e328);
        let _e358 = dpdy(_e354);
        let _e359 = (_e358 * _e328);
        let _e361 = global_11.member_7;
        let _e362 = _e361.zw;
        let _e365 = ((_e332 > 0.5f) && (_e332 < 1.5f));
        if _e365 {
            phi_26076_ = _e355.yz;
        } else {
            phi_26076_ = vec2<f32>(_e355.z, -(_e355.y));
        }
        let _e372 = phi_26076_;
        let _e373 = (_e372 + _e362);
        let _e374 = (_e332 > 1.5f);
        if _e374 {
            phi_26077_ = _e355.zx;
        } else {
            phi_26077_ = _e355.xz;
        }
        let _e378 = phi_26077_;
        let _e379 = (_e378 + _e362);
        if _e365 {
            phi_26078_ = _e355.yx;
        } else {
            phi_26078_ = vec2<f32>(_e355.x, -(_e355.y));
        }
        let _e386 = phi_26078_;
        let _e387 = (_e386 + _e362);
        if _e365 {
            phi_26079_ = _e357.yz;
        } else {
            phi_26079_ = vec2<f32>(_e357.z, -(_e357.y));
        }
        let _e394 = phi_26079_;
        if _e365 {
            phi_26080_ = _e359.yz;
        } else {
            phi_26080_ = vec2<f32>(_e359.z, -(_e359.y));
        }
        let _e401 = phi_26080_;
        let _e406 = vec4<f32>(_e394.x, _e394.y, _e401.x, _e401.y);
        if _e374 {
            phi_26081_ = _e357.zx;
        } else {
            phi_26081_ = _e357.xz;
        }
        let _e410 = phi_26081_;
        if _e374 {
            phi_26082_ = _e359.zx;
        } else {
            phi_26082_ = _e359.xz;
        }
        let _e414 = phi_26082_;
        let _e419 = vec4<f32>(_e410.x, _e410.y, _e414.x, _e414.y);
        if _e365 {
            phi_26083_ = _e357.yx;
        } else {
            phi_26083_ = vec2<f32>(_e357.x, -(_e357.y));
        }
        let _e426 = phi_26083_;
        if _e365 {
            phi_26084_ = _e359.yx;
        } else {
            phi_26084_ = vec2<f32>(_e359.x, -(_e359.y));
        }
        let _e433 = phi_26084_;
        let _e438 = vec4<f32>(_e426.x, _e426.y, _e433.x, _e433.y);
        phi_26085_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e353.x > 0f) {
            let _e443 = textureSampleGrad(global_27, global_8, _e373, _e406.xy, _e406.zw);
            phi_26085_ = (_e443 * _e353.x);
        }
        let _e446 = phi_26085_;
        phi_26086_ = _e446;
        if (_e353.y > 0f) {
            let _e451 = textureSampleGrad(global_27, global_8, _e379, _e419.xy, _e419.zw);
            phi_26086_ = (_e446 + (_e451 * _e353.y));
        }
        let _e455 = phi_26086_;
        phi_26087_ = _e455;
        if (_e353.z > 0f) {
            let _e460 = textureSampleGrad(global_27, global_8, _e387, _e438.xy, _e438.zw);
            phi_26087_ = (_e455 + (_e460 * _e353.z));
        }
        let _e464 = phi_26087_;
        phi_26258_ = _e438;
        phi_26236_ = _e387;
        phi_26209_ = _e419;
        phi_26189_ = _e379;
        phi_26164_ = _e406;
        phi_26145_ = _e373;
        phi_26126_ = _e353;
        phi_26106_ = _e341;
        phi_26088_ = _e464;
    } else {
        let _e465 = textureSample(global_27, global_8, _e325);
        phi_26258_ = vec4<f32>();
        phi_26236_ = vec2<f32>();
        phi_26209_ = vec4<f32>();
        phi_26189_ = vec2<f32>();
        phi_26164_ = vec4<f32>();
        phi_26145_ = vec2<f32>();
        phi_26126_ = vec3<f32>();
        phi_26106_ = vec3<f32>();
        phi_26088_ = _e465;
    }
    let _e467 = phi_26258_;
    let _e469 = phi_26236_;
    let _e471 = phi_26209_;
    let _e473 = phi_26189_;
    let _e475 = phi_26164_;
    let _e477 = phi_26145_;
    let _e479 = phi_26126_;
    let _e481 = phi_26106_;
    let _e483 = phi_26088_;
    let _e484 = global_28;
    let _e485 = _e484.xyz;
    let _e487 = global_11.member;
    let _e490 = _e483.xyz;
    let _e493 = global_28[3u];
    let _e496 = global_11.member[3u];
    let _e500 = global_29;
    let _e502 = (((_e485 * _e487.xyz) * _e490) * _e500.xyz);
    let _e504 = global_29[3u];
    let _e508 = global_11.member_1[0u];
    phi_26091_ = _e502;
    if (_e508 > 0.5f) {
        let _e510 = global_20;
        let _e513 = floor((_e510.xz * vec2<f32>(0.5f, 0.5f)));
        let _e517 = abs((_e513.x + _e513.y));
        phi_26091_ = (_e502 * select(0.75f, 1f, ((_e517 - (floor((_e517 / 2f)) * 2f)) < 0.5f)));
    }
    let _e526 = phi_26091_;
    let _e529 = global_11.member_3[3u];
    phi_27126_ = vec2<f32>(0f, 0f);
    phi_27052_ = 0f;
    phi_26463_ = _e526;
    if (_e529 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e534 = global_11.member_2[3u];
                let _e536 = vec4<f32>(_e534, _e529, 0f, 0f).xyy;
                let _e538 = floor((_e536 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e540 = (_e536 - (_e538 * 65536f));
                let _e542 = floor((_e540 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e544 = (_e540 - (_e542 * 256f));
                let _e556 = (_e538.y - 128f);
                let _e563 = (floor((_e556 * 0.03125f)) * 0.33333334f);
                let _e567 = global_12;
                let _e568 = normalize(_e567);
                let _e569 = global_13;
                let _e570 = _e569.xyz;
                let _e571 = dot(_e568, _e570);
                let _e577 = ((_e571 / max(length((_e570 - (_e568 * _e571))), 0.000001f)) * 25.5f);
                local_27 = ((vec3<f32>(_e544.x, _e542.x, _e538.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_106 = (vec2<f32>(_e544.y, _e542.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e577) < -2f) {
                    phi_26089_ = 0f;
                    break;
                }
                let _e580 = global_14;
                let _e581 = (_e580 * (4f * exp2(((_e556 - (floor((_e556 / 32f)) * 32f)) * 0.33333334f))));
                let _e582 = floor(_e581);
                let _e583 = (_e581 - _e582);
                let _e587 = ((_e583 * _e583) * (vec3<f32>(3f, 3f, 3f) - (_e583 * 2f)));
                let _e589 = bitcast<vec3<u32>>(vec3<i32>(_e582));
                let _e598 = ((((_e589.x * 1597334677u) ^ (_e589.y * 3812015801u)) ^ (_e589.z * 2798796415u)) * 1597334677u);
                let _e607 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(1f, 0f, 0f))));
                let _e616 = ((((_e607.x * 1597334677u) ^ (_e607.y * 3812015801u)) ^ (_e607.z * 2798796415u)) * 1597334677u);
                let _e627 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(0f, 1f, 0f))));
                let _e636 = ((((_e627.x * 1597334677u) ^ (_e627.y * 3812015801u)) ^ (_e627.z * 2798796415u)) * 1597334677u);
                let _e645 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(1f, 1f, 0f))));
                let _e654 = ((((_e645.x * 1597334677u) ^ (_e645.y * 3812015801u)) ^ (_e645.z * 2798796415u)) * 1597334677u);
                let _e666 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(0f, 0f, 1f))));
                let _e675 = ((((_e666.x * 1597334677u) ^ (_e666.y * 3812015801u)) ^ (_e666.z * 2798796415u)) * 1597334677u);
                let _e684 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(1f, 0f, 1f))));
                let _e693 = ((((_e684.x * 1597334677u) ^ (_e684.y * 3812015801u)) ^ (_e684.z * 2798796415u)) * 1597334677u);
                let _e703 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(0f, 1f, 1f))));
                let _e712 = ((((_e703.x * 1597334677u) ^ (_e703.y * 3812015801u)) ^ (_e703.z * 2798796415u)) * 1597334677u);
                let _e721 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(1f, 1f, 1f))));
                let _e730 = ((((_e721.x * 1597334677u) ^ (_e721.y * 3812015801u)) ^ (_e721.z * 2798796415u)) * 1597334677u);
                let _e743 = ((_e581 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e744 = floor(_e743);
                let _e745 = (_e743 - _e744);
                let _e749 = ((_e745 * _e745) * (vec3<f32>(3f, 3f, 3f) - (_e745 * 2f)));
                let _e751 = bitcast<vec3<u32>>(vec3<i32>(_e744));
                let _e760 = ((((_e751.x * 1597334677u) ^ (_e751.y * 3812015801u)) ^ (_e751.z * 2798796415u)) * 1597334677u);
                let _e769 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(1f, 0f, 0f))));
                let _e778 = ((((_e769.x * 1597334677u) ^ (_e769.y * 3812015801u)) ^ (_e769.z * 2798796415u)) * 1597334677u);
                let _e789 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(0f, 1f, 0f))));
                let _e798 = ((((_e789.x * 1597334677u) ^ (_e789.y * 3812015801u)) ^ (_e789.z * 2798796415u)) * 1597334677u);
                let _e807 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(1f, 1f, 0f))));
                let _e816 = ((((_e807.x * 1597334677u) ^ (_e807.y * 3812015801u)) ^ (_e807.z * 2798796415u)) * 1597334677u);
                let _e828 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(0f, 0f, 1f))));
                let _e837 = ((((_e828.x * 1597334677u) ^ (_e828.y * 3812015801u)) ^ (_e828.z * 2798796415u)) * 1597334677u);
                let _e846 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(1f, 0f, 1f))));
                let _e855 = ((((_e846.x * 1597334677u) ^ (_e846.y * 3812015801u)) ^ (_e846.z * 2798796415u)) * 1597334677u);
                let _e865 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(0f, 1f, 1f))));
                let _e874 = ((((_e865.x * 1597334677u) ^ (_e865.y * 3812015801u)) ^ (_e865.z * 2798796415u)) * 1597334677u);
                let _e883 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(1f, 1f, 1f))));
                let _e892 = ((((_e883.x * 1597334677u) ^ (_e883.y * 3812015801u)) ^ (_e883.z * 2798796415u)) * 1597334677u);
                let _e905 = mix(0.45f, 0.05f, _e563);
                phi_26089_ = smoothstep(-(_e905), _e905, ((_e577 + -24.45f) + ((((mix(mix(mix((f32(((_e598 ^ (_e598 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e616 ^ (_e616 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e587.x), mix((f32(((_e636 ^ (_e636 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e654 ^ (_e654 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e587.x), _e587.y), mix(mix((f32(((_e675 ^ (_e675 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e693 ^ (_e693 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e587.x), mix((f32(((_e712 ^ (_e712 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e730 ^ (_e730 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e587.x), _e587.y), _e587.z) * 0.65f) + (mix(mix(mix((f32(((_e760 ^ (_e760 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e778 ^ (_e778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e749.x), mix((f32(((_e798 ^ (_e798 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e816 ^ (_e816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e749.x), _e749.y), mix(mix((f32(((_e837 ^ (_e837 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e855 ^ (_e855 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e749.x), mix((f32(((_e874 ^ (_e874 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e892 ^ (_e892 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e749.x), _e749.y), _e749.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e563))));
                break;
            }
        }
        let _e914 = phi_26089_;
        let _e916 = local_27;
        let _e9582 = local_106;
        phi_27126_ = _e9582;
        phi_27052_ = _e914;
        phi_26463_ = mix(_e526, ((_e485 * _e916) * mix(vec3<f32>(1f, 1f, 1f), (_e490 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e914));
    }
    let _e924 = phi_27126_;
    let _e926 = phi_27052_;
    let _e928 = phi_26463_;
    let _e929 = global_12;
    let _e930 = normalize(_e929);
    let _e933 = global_11.member_6[3u];
    let _e934 = (_e933 < -0.5f);
    phi_26935_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_26103_ = _e481;
    phi_26095_ = _e930;
    if _e934 {
        let _e935 = textureSample(global_25, global_8, _e311);
        let _e936 = global_13;
        let _e937 = _e936.xyz;
        let _e940 = (_e937 - (_e930 * dot(_e930, _e937)));
        phi_26094_ = _e930;
        if (dot(_e940, _e940) > 0.000000000001f) {
            let _e943 = normalize(_e940);
            let _e946 = global_13[3u];
            phi_26094_ = normalize((((_e943 * ((_e935.x * 2f) - 1f)) + ((cross(_e930, _e943) * select(1f, -1f, (_e946 < 0f))) * ((_e935.y * 2f) - 1f))) + (_e930 * ((_e935.z * 2f) - 1f))));
        }
        let _e966 = phi_26094_;
        phi_26121_ = _e481;
        if _e329 {
            let _e967 = global_15;
            let _e968 = global_16;
            let _e969 = global_17;
            phi_26121_ = normalize((transpose(mat3x3<f32>(_e967, _e968, _e969)) * _e966));
        }
        let _e975 = phi_26121_;
        phi_26935_ = _e935;
        phi_26103_ = _e975;
        phi_26095_ = _e966;
    }
    let _e977 = phi_26935_;
    let _e979 = phi_26103_;
    let _e981 = phi_26095_;
    let _e984 = global_11.member_6[1u];
    let _e985 = (_e984 > 0.5f);
    if (_e985 && _e329) {
        let _e989 = global_11.member_7[1u];
        let _e992 = ((_e989 > 0.5f) && (_e989 < 1.5f));
        let _e994 = sign((_e979 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_26227_ = vec3<f32>(0f, 0f, 0f);
        if (_e479.x > 0f) {
            let _e997 = vec3(_e992);
            let _e998 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e997);
            let _e999 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e997);
            let _e1001 = vec3<f32>(_e994.x, 0f, 0f);
            let _e1004 = textureSampleGrad(global_18, global_8, _e477, _e475.xy, _e475.zw);
            let _e1007 = global_11.member_6[2u];
            if (_e1007 > 0.5f) {
                if (_e1007 > 1.5f) {
                    phi_26176_ = _e1004.xw;
                } else {
                    phi_26176_ = _e1004.xy;
                }
                let _e1013 = phi_26176_;
                let _e1015 = ((_e1013 * 2f) - vec2<f32>(1f, 1f));
                phi_26177_ = vec3<f32>(_e1015.x, _e1015.y, sqrt(clamp((1f - dot(_e1015, _e1015)), 0f, 1f)));
            } else {
                phi_26177_ = ((_e1004.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1027 = phi_26177_;
            let _e1030 = global_11.member_4[2u];
            let _e1032 = (_e1027.xy * _e1030);
            let _e1037 = vec3<f32>(_e1032.x, _e1027.y, _e1027.z);
            let _e1047 = (vec3<f32>(dot(_e979, _e998), dot(_e979, _e999), dot(_e979, _e1001)) + vec3<f32>(0f, 0f, 1f));
            let _e1048 = (vec3<f32>(_e1037.x, _e1032.y, _e1037.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1054 = (((_e1047 * dot(_e1047, _e1048)) / vec3(_e1047.z)) - _e1048);
            phi_26227_ = ((((_e998 * _e1054.x) + (_e999 * _e1054.y)) + (_e1001 * _e1054.z)) * _e479.x);
        }
        let _e1065 = phi_26227_;
        phi_26276_ = _e1065;
        if (_e479.y > 0f) {
            let _e1069 = vec3((_e989 > 1.5f));
            let _e1070 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1069);
            let _e1071 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1069);
            let _e1073 = vec3<f32>(0f, _e994.y, 0f);
            let _e1076 = textureSampleGrad(global_18, global_8, _e473, _e471.xy, _e471.zw);
            let _e1079 = global_11.member_6[2u];
            if (_e1079 > 0.5f) {
                if (_e1079 > 1.5f) {
                    phi_26220_ = _e1076.xw;
                } else {
                    phi_26220_ = _e1076.xy;
                }
                let _e1085 = phi_26220_;
                let _e1087 = ((_e1085 * 2f) - vec2<f32>(1f, 1f));
                phi_26221_ = vec3<f32>(_e1087.x, _e1087.y, sqrt(clamp((1f - dot(_e1087, _e1087)), 0f, 1f)));
            } else {
                phi_26221_ = ((_e1076.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1099 = phi_26221_;
            let _e1102 = global_11.member_4[2u];
            let _e1104 = (_e1099.xy * _e1102);
            let _e1109 = vec3<f32>(_e1104.x, _e1099.y, _e1099.z);
            let _e1119 = (vec3<f32>(dot(_e979, _e1070), dot(_e979, _e1071), dot(_e979, _e1073)) + vec3<f32>(0f, 0f, 1f));
            let _e1120 = (vec3<f32>(_e1109.x, _e1104.y, _e1109.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1126 = (((_e1119 * dot(_e1119, _e1120)) / vec3(_e1119.z)) - _e1120);
            phi_26276_ = (_e1065 + ((((_e1070 * _e1126.x) + (_e1071 * _e1126.y)) + (_e1073 * _e1126.z)) * _e479.y));
        }
        let _e1138 = phi_26276_;
        phi_26277_ = _e1138;
        if (_e479.z > 0f) {
            let _e1141 = vec3(_e992);
            let _e1142 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1141);
            let _e1143 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1141);
            let _e1145 = vec3<f32>(0f, 0f, _e994.z);
            let _e1148 = textureSampleGrad(global_18, global_8, _e469, _e467.xy, _e467.zw);
            let _e1151 = global_11.member_6[2u];
            if (_e1151 > 0.5f) {
                if (_e1151 > 1.5f) {
                    phi_26269_ = _e1148.xw;
                } else {
                    phi_26269_ = _e1148.xy;
                }
                let _e1157 = phi_26269_;
                let _e1159 = ((_e1157 * 2f) - vec2<f32>(1f, 1f));
                phi_26270_ = vec3<f32>(_e1159.x, _e1159.y, sqrt(clamp((1f - dot(_e1159, _e1159)), 0f, 1f)));
            } else {
                phi_26270_ = ((_e1148.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1171 = phi_26270_;
            let _e1174 = global_11.member_4[2u];
            let _e1176 = (_e1171.xy * _e1174);
            let _e1181 = vec3<f32>(_e1176.x, _e1171.y, _e1171.z);
            let _e1191 = (vec3<f32>(dot(_e979, _e1142), dot(_e979, _e1143), dot(_e979, _e1145)) + vec3<f32>(0f, 0f, 1f));
            let _e1192 = (vec3<f32>(_e1181.x, _e1176.y, _e1181.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1198 = (((_e1191 * dot(_e1191, _e1192)) / vec3(_e1191.z)) - _e1192);
            phi_26277_ = (_e1138 + ((((_e1142 * _e1198.x) + (_e1143 * _e1198.y)) + (_e1145 * _e1198.z)) * _e479.z));
        }
        let _e1210 = phi_26277_;
        let _e1211 = global_15;
        let _e1212 = global_16;
        let _e1213 = global_17;
        let _e1216 = cross(_e1211, _e1212);
        phi_26281_ = normalize(((mat3x3<f32>(cross(_e1212, _e1213), cross(_e1213, _e1211), _e1216) * _e1210) * select(1f, -1f, (dot(_e1216, _e1213) < 0f))));
    } else {
        phi_26282_ = _e981;
        if _e985 {
            let _e1224 = global_13;
            let _e1225 = _e1224.xyz;
            let _e1228 = (_e1225 - (_e981 * dot(_e981, _e1225)));
            phi_26283_ = _e981;
            if (dot(_e1228, _e1228) > 0.000000000001f) {
                let _e1231 = normalize(_e1228);
                let _e1234 = global_13[3u];
                let _e1238 = textureSample(global_18, global_8, _e325);
                let _e1241 = global_11.member_6[2u];
                if (_e1241 > 0.5f) {
                    if (_e1241 > 1.5f) {
                        phi_26097_ = _e1238.xw;
                    } else {
                        phi_26097_ = _e1238.xy;
                    }
                    let _e1247 = phi_26097_;
                    let _e1249 = ((_e1247 * 2f) - vec2<f32>(1f, 1f));
                    phi_26098_ = vec3<f32>(_e1249.x, _e1249.y, sqrt(clamp((1f - dot(_e1249, _e1249)), 0f, 1f)));
                } else {
                    phi_26098_ = ((_e1238.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1261 = phi_26098_;
                let _e1264 = global_11.member_4[2u];
                let _e1266 = (_e1261.xy * _e1264);
                phi_26283_ = normalize((((_e1231 * _e1266.x) + ((cross(_e981, _e1231) * select(1f, -1f, (_e1234 < 0f))) * _e1266.y)) + (_e981 * _e1261.z)));
            }
            let _e1277 = phi_26283_;
            phi_26282_ = _e1277;
        }
        let _e1279 = phi_26282_;
        phi_26281_ = _e1279;
    }
    let _e1281 = phi_26281_;
    let _e1284 = global_11.member_5[3u];
    let _e1285 = (_e1284 > 0.5f);
    if _e1285 {
        let _e1288 = global_11.member_1[2u];
        phi_26278_ = clamp(_e1288, 0f, 1f);
    } else {
        phi_26278_ = 0f;
    }
    let _e1291 = phi_26278_;
    phi_5352_ = _e1285;
    if _e1285 {
        let _e1292 = global_30;
        phi_5352_ = !(_e1292);
    }
    let _e1295 = phi_5352_;
    phi_26393_ = _e1281;
    if (_e1295 && (_e1291 <= 0f)) {
        phi_26393_ = -(_e1281);
    }
    let _e1300 = phi_26393_;
    let _e1302 = global.member_4;
    let _e1304 = normalize(_e1302.xyz);
    let _e1306 = global.member_6;
    let _e1307 = _e1306.xyz;
    let _e1308 = global_20;
    let _e1309 = (_e1307 - _e1308);
    let _e1310 = normalize(_e1309);
    let _e1312 = normalize((_e1304 + _e1310));
    let _e1313 = global_30;
    let _e1315 = (_e930 * select(-1f, 1f, _e1313));
    let _e1317 = global_31[0u];
    let _e1318 = (_e1317 > 0.5f);
    let _e1321 = global.member_5[3u];
    phi_27245_ = 1f;
    phi_27193_ = _e928;
    if ((_e1321 > 0.5f) && _e1318) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1327 = global.member_21[0u];
                let _e1328 = i32(_e1327);
                let _e1330 = global.member_20;
                let _e1335 = global.member_20[3u];
                let _e1336 = (dot(_e1330.xyz, _e1308) + _e1335);
                phi_26284_ = 0i;
                local_47 = _e1336;
                local_48 = _e1336;
                local_49 = _e1336;
                loop {
                    let _e1338 = phi_26284_;
                    local_28 = _e1338;
                    local_29 = _e1338;
                    local_30 = _e1338;
                    local_31 = _e1338;
                    local_32 = _e1338;
                    local_33 = _e1338;
                    local_34 = _e1338;
                    local_39 = _e1338;
                    local_40 = _e1338;
                    local_41 = _e1338;
                    let _e1340 = (_e1338 < (_e1328 - 1i));
                    phi_8112_ = _e1340;
                    if _e1340 {
                        let _e1343 = global.member_16[_e1338];
                        phi_8112_ = (_e1336 > _e1343);
                    }
                    let _e1346 = phi_8112_;
                    if _e1346 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_26284_ = (_e1338 + 1i);
                    }
                }
                let _e1350 = local_28;
                let _e1352 = global.member_16[_e1350];
                if (_e1336 > _e1352) {
                    phi_26362_ = vec3<f32>(1f, 1f, 1f);
                    phi_26361_ = 1f;
                    break;
                }
                let _e1354 = dot(_e1315, _e1304);
                let _e1358 = sqrt(max((1f - (_e1354 * _e1354)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1362 = global.member_25[2u];
                        let _e1363 = (_e1362 <= 0f);
                        local_35 = _e1362;
                        local_42 = _e1363;
                        local_43 = _e1362;
                        if _e1363 {
                            let _e1366 = global.member_22[2u];
                            phi_26286_ = _e1366;
                            break;
                        }
                        let _e1369 = global.member_14[0i];
                        let _e1372 = local_29;
                        let _e1374 = global.member_14[_e1372];
                        let _e1394 = global.member_25[3u];
                        phi_26286_ = max((_e1394 * (length(vec3<f32>(_e1374[0].x, _e1374[1].x, _e1374[2].x)) / length(vec3<f32>(_e1369[0].x, _e1369[1].x, _e1369[2].x)))), min(_e1394, 1f));
                        break;
                    }
                }
                let _e1399 = phi_26286_;
                let _e1402 = local_30;
                let _e1404 = global.member_18[_e1402];
                let _e1409 = (_e1308 + (_e1315 * (_e1404 * (1f + (_e1399 * _e1358)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1413 = local_31;
                        let _e1415 = global.member_14[_e1413];
                        let _e1420 = (_e1415 * vec4<f32>(_e1409.x, _e1409.y, _e1409.z, 1f));
                        let _e1422 = (_e1420.x < 0f);
                        phi_8302_ = _e1422;
                        if !(_e1422) {
                            phi_8302_ = (_e1420.x > 1f);
                        }
                        let _e1426 = phi_8302_;
                        phi_8309_ = _e1426;
                        if !(_e1426) {
                            phi_8309_ = (_e1420.y < 0f);
                        }
                        let _e1431 = phi_8309_;
                        phi_8316_ = _e1431;
                        if !(_e1431) {
                            phi_8316_ = (_e1420.y > 1f);
                        }
                        let _e1436 = phi_8316_;
                        if _e1436 {
                            phi_26304_ = 1f;
                            break;
                        }
                        let _e1438 = local_32;
                        let _e1442 = local_33;
                        let _e1448 = global.member_23;
                        let _e1449 = _e1448.xy;
                        let _e1450 = (vec2<f32>(f32((_e1438 & 1i)), f32((_e1442 >> bitcast<u32>(1i)))) * _e1449);
                        let _e1455 = local_34;
                        let _e1457 = global.member_19[_e1455];
                        let _e1458 = (min(_e1420.z, 1f) - _e1457);
                        let _e1461 = (_e1450 + (_e1420.xy * _e1449));
                        let _e1463 = global.member_22;
                        let _e1464 = _e1463.xy;
                        let _e1465 = (_e1464 * 0.5f);
                        let _e1466 = (_e1450 + _e1465);
                        let _e1468 = ((_e1450 + _e1449) - _e1465);
                        let _e1473 = vec4<f32>(_e1466.x, _e1466.y, _e1468.x, _e1468.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1476 = local_35;
                                let _e1477 = i32(_e1476);
                                if (_e1477 > 0i) {
                                    let _e1480 = global_3;
                                    let _e1484 = global.member_10[3u];
                                    let _e1492 = (fract((52.982918f * fract(dot((_e1480.xy + vec2((5.588238f * _e1484))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_26303_ = vec2<f32>(cos(_e1492), sin(_e1492));
                                    phi_26301_ = 0f;
                                    phi_26300_ = 0f;
                                    phi_26299_ = 0i;
                                    loop {
                                        let _e1499 = phi_26303_;
                                        let _e1501 = phi_26301_;
                                        let _e1503 = phi_26300_;
                                        let _e1505 = phi_26299_;
                                        local_36 = _e1503;
                                        local_37 = _e1501;
                                        if (_e1505 < _e1477) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1509 = ((f32(_e1505) + 0.5f) * (1f / f32(_e1477)));
                                            let _e1513 = (1f - (0.5f * _e1509));
                                            let _e1518 = clamp((_e1461 + ((_e1499 * sqrt(_e1509)) * (_e1464 * _e1399))), _e1473.xy, _e1473.zw);
                                            let _e1523 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1518.x, _e1518.y, _e1458).xy, _e1458);
                                            phi_26303_ = vec2<f32>(((_e1499.x * -0.7373688f) - (_e1499.y * 0.6754903f)), ((_e1499.x * 0.6754903f) + (_e1499.y * -0.7373688f)));
                                            phi_26301_ = (_e1501 + _e1513);
                                            phi_26300_ = (_e1503 + (_e1513 * _e1523));
                                            phi_26299_ = (_e1505 + 1i);
                                        }
                                    }
                                    let _e1538 = local_36;
                                    let _e1540 = local_37;
                                    phi_26302_ = (_e1538 / _e1540);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1545 = global.member_22[2u];
                                        let _e1546 = i32(_e1545);
                                        if (_e1546 <= 0i) {
                                            let _e1550 = clamp(_e1461, _e1473.xy, _e1473.zw);
                                            let _e1555 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1550.x, _e1550.y, _e1458).xy, _e1458);
                                            phi_26298_ = _e1555;
                                            break;
                                        }
                                        let _e1557 = ((_e1461 / _e1464) + vec2<f32>(0.5f, 0.5f));
                                        let _e1558 = floor(_e1557);
                                        let _e1559 = (_e1557 - _e1558);
                                        let _e1561 = (_e1546 == 1i);
                                        if _e1561 {
                                            let _e1562 = (_e1559 * 2f);
                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e1562);
                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e1562);
                                            let _e1568 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e1559) / _e1568) - vec2<f32>(1f, 1f));
                                            let _e1572 = local_23[1i];
                                            local_24[1i] = ((_e1559 / _e1572) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1576 = (_e1559 * 3f);
                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e1576);
                                            local_23[1i] = vec2<f32>(7f, 7f);
                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e1576);
                                            let _e1584 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e1559 * 2f)) / _e1584) - vec2<f32>(2f, 2f));
                                            let _e1589 = local_23[1i];
                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e1559) / _e1589);
                                            let _e1592 = local_23[2i];
                                            local_24[2i] = ((_e1559 / _e1592) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1597 = select(3i, 2i, _e1561);
                                        phi_26291_ = 0f;
                                        phi_26288_ = 0i;
                                        loop {
                                            let _e1599 = phi_26291_;
                                            let _e1601 = phi_26288_;
                                            local_38 = _e1599;
                                            if (_e1601 < _e1597) {
                                                phi_26297_ = _e1599;
                                                phi_26294_ = 0i;
                                                loop {
                                                    let _e1604 = phi_26297_;
                                                    let _e1606 = phi_26294_;
                                                    local_107 = _e1604;
                                                    if (_e1606 < _e1597) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1610 = local_24[_e1606][0u];
                                                        let _e1613 = local_24[_e1601][1u];
                                                        let _e1619 = clamp((_e1464 * ((_e1558 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1610, _e1613))), _e1473.xy, _e1473.zw);
                                                        let _e1622 = local_23[_e1606][0u];
                                                        let _e1625 = local_23[_e1601][1u];
                                                        let _e1631 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1619.x, _e1619.y, _e1458).xy, _e1458);
                                                        phi_26297_ = (_e1604 + ((_e1622 * _e1625) * _e1631));
                                                        phi_26294_ = (_e1606 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9629 = local_107;
                                                phi_26291_ = _e9629;
                                                phi_26288_ = (_e1601 + 1i);
                                            }
                                        }
                                        let _e1637 = local_38;
                                        phi_26298_ = (_e1637 * select(0.0069444445f, 0.0625f, _e1561));
                                        break;
                                    }
                                }
                                let _e1640 = phi_26298_;
                                phi_26302_ = _e1640;
                                break;
                            }
                        }
                        let _e1642 = phi_26302_;
                        phi_26304_ = _e1642;
                        break;
                    }
                }
                let _e1644 = phi_26304_;
                local_25 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1646 = local_39;
                let _e1648 = local_25[_e1646];
                let _e1651 = local_40;
                let _e1653 = global.member_17[_e1651];
                phi_26359_ = _e1644;
                phi_26356_ = _e1648;
                if (_e1336 > _e1653) {
                    let _e1657 = ((_e1336 - _e1653) / (_e1352 - _e1653));
                    let _e1659 = local_41;
                    let _e1660 = (_e1659 + 1i);
                    if (_e1660 < _e1328) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1664 = local_42;
                                if _e1664 {
                                    let _e1667 = global.member_22[2u];
                                    phi_26315_ = _e1667;
                                    break;
                                }
                                let _e1670 = global.member_14[0i];
                                let _e1673 = global.member_14[_e1660];
                                let _e1693 = global.member_25[3u];
                                phi_26315_ = max((_e1693 * (length(vec3<f32>(_e1673[0].x, _e1673[1].x, _e1673[2].x)) / length(vec3<f32>(_e1670[0].x, _e1670[1].x, _e1670[2].x)))), min(_e1693, 1f));
                                break;
                            }
                        }
                        let _e1698 = phi_26315_;
                        let _e1701 = global.member_18[_e1660];
                        let _e1706 = (_e1308 + (_e1315 * (_e1701 * (1f + (_e1698 * _e1358)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1710 = global.member_14[_e1660];
                                let _e1715 = (_e1710 * vec4<f32>(_e1706.x, _e1706.y, _e1706.z, 1f));
                                let _e1717 = (_e1715.x < 0f);
                                phi_8788_ = _e1717;
                                if !(_e1717) {
                                    phi_8788_ = (_e1715.x > 1f);
                                }
                                let _e1721 = phi_8788_;
                                phi_8795_ = _e1721;
                                if !(_e1721) {
                                    phi_8795_ = (_e1715.y < 0f);
                                }
                                let _e1726 = phi_8795_;
                                phi_8802_ = _e1726;
                                if !(_e1726) {
                                    phi_8802_ = (_e1715.y > 1f);
                                }
                                let _e1731 = phi_8802_;
                                if _e1731 {
                                    phi_26334_ = 1f;
                                    break;
                                }
                                let _e1739 = global.member_23;
                                let _e1740 = _e1739.xy;
                                let _e1741 = (vec2<f32>(f32((_e1660 & 1i)), f32((_e1660 >> bitcast<u32>(1i)))) * _e1740);
                                let _e1746 = global.member_19[_e1660];
                                let _e1747 = (min(_e1715.z, 1f) - _e1746);
                                let _e1750 = (_e1741 + (_e1715.xy * _e1740));
                                let _e1752 = global.member_22;
                                let _e1753 = _e1752.xy;
                                let _e1754 = (_e1753 * 0.5f);
                                let _e1755 = (_e1741 + _e1754);
                                let _e1757 = ((_e1741 + _e1740) - _e1754);
                                let _e1762 = vec4<f32>(_e1755.x, _e1755.y, _e1757.x, _e1757.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1765 = local_43;
                                        let _e1766 = i32(_e1765);
                                        if (_e1766 > 0i) {
                                            let _e1769 = global_3;
                                            let _e1773 = global.member_10[3u];
                                            let _e1781 = (fract((52.982918f * fract(dot((_e1769.xy + vec2((5.588238f * _e1773))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26333_ = vec2<f32>(cos(_e1781), sin(_e1781));
                                            phi_26331_ = 0f;
                                            phi_26330_ = 0f;
                                            phi_26329_ = 0i;
                                            loop {
                                                let _e1788 = phi_26333_;
                                                let _e1790 = phi_26331_;
                                                let _e1792 = phi_26330_;
                                                let _e1794 = phi_26329_;
                                                local_44 = _e1792;
                                                local_45 = _e1790;
                                                if (_e1794 < _e1766) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1798 = ((f32(_e1794) + 0.5f) * (1f / f32(_e1766)));
                                                    let _e1802 = (1f - (0.5f * _e1798));
                                                    let _e1807 = clamp((_e1750 + ((_e1788 * sqrt(_e1798)) * (_e1753 * _e1698))), _e1762.xy, _e1762.zw);
                                                    let _e1812 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1807.x, _e1807.y, _e1747).xy, _e1747);
                                                    phi_26333_ = vec2<f32>(((_e1788.x * -0.7373688f) - (_e1788.y * 0.6754903f)), ((_e1788.x * 0.6754903f) + (_e1788.y * -0.7373688f)));
                                                    phi_26331_ = (_e1790 + _e1802);
                                                    phi_26330_ = (_e1792 + (_e1802 * _e1812));
                                                    phi_26329_ = (_e1794 + 1i);
                                                }
                                            }
                                            let _e1827 = local_44;
                                            let _e1829 = local_45;
                                            phi_26332_ = (_e1827 / _e1829);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1834 = global.member_22[2u];
                                                let _e1835 = i32(_e1834);
                                                if (_e1835 <= 0i) {
                                                    let _e1839 = clamp(_e1750, _e1762.xy, _e1762.zw);
                                                    let _e1844 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1839.x, _e1839.y, _e1747).xy, _e1747);
                                                    phi_26328_ = _e1844;
                                                    break;
                                                }
                                                let _e1846 = ((_e1750 / _e1753) + vec2<f32>(0.5f, 0.5f));
                                                let _e1847 = floor(_e1846);
                                                let _e1848 = (_e1846 - _e1847);
                                                let _e1850 = (_e1835 == 1i);
                                                if _e1850 {
                                                    let _e1851 = (_e1848 * 2f);
                                                    local_21[0i] = (vec2<f32>(3f, 3f) - _e1851);
                                                    local_21[1i] = (vec2<f32>(1f, 1f) + _e1851);
                                                    let _e1857 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(2f, 2f) - _e1848) / _e1857) - vec2<f32>(1f, 1f));
                                                    let _e1861 = local_21[1i];
                                                    local_22[1i] = ((_e1848 / _e1861) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1865 = (_e1848 * 3f);
                                                    local_21[0i] = (vec2<f32>(4f, 4f) - _e1865);
                                                    local_21[1i] = vec2<f32>(7f, 7f);
                                                    local_21[2i] = (vec2<f32>(1f, 1f) + _e1865);
                                                    let _e1873 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(3f, 3f) - (_e1848 * 2f)) / _e1873) - vec2<f32>(2f, 2f));
                                                    let _e1878 = local_21[1i];
                                                    local_22[1i] = ((vec2<f32>(3f, 3f) + _e1848) / _e1878);
                                                    let _e1881 = local_21[2i];
                                                    local_22[2i] = ((_e1848 / _e1881) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1886 = select(3i, 2i, _e1850);
                                                phi_26321_ = 0f;
                                                phi_26318_ = 0i;
                                                loop {
                                                    let _e1888 = phi_26321_;
                                                    let _e1890 = phi_26318_;
                                                    local_46 = _e1888;
                                                    if (_e1890 < _e1886) {
                                                        phi_26327_ = _e1888;
                                                        phi_26324_ = 0i;
                                                        loop {
                                                            let _e1893 = phi_26327_;
                                                            let _e1895 = phi_26324_;
                                                            local_108 = _e1893;
                                                            if (_e1895 < _e1886) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1899 = local_22[_e1895][0u];
                                                                let _e1902 = local_22[_e1890][1u];
                                                                let _e1908 = clamp((_e1753 * ((_e1847 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1899, _e1902))), _e1762.xy, _e1762.zw);
                                                                let _e1911 = local_21[_e1895][0u];
                                                                let _e1914 = local_21[_e1890][1u];
                                                                let _e1920 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1908.x, _e1908.y, _e1747).xy, _e1747);
                                                                phi_26327_ = (_e1893 + ((_e1911 * _e1914) * _e1920));
                                                                phi_26324_ = (_e1895 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9654 = local_108;
                                                        phi_26321_ = _e9654;
                                                        phi_26318_ = (_e1890 + 1i);
                                                    }
                                                }
                                                let _e1926 = local_46;
                                                phi_26328_ = (_e1926 * select(0.0069444445f, 0.0625f, _e1850));
                                                break;
                                            }
                                        }
                                        let _e1929 = phi_26328_;
                                        phi_26332_ = _e1929;
                                        break;
                                    }
                                }
                                let _e1931 = phi_26332_;
                                phi_26334_ = _e1931;
                                break;
                            }
                        }
                        let _e1933 = phi_26334_;
                        local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1936 = local_26[_e1660];
                        phi_26360_ = mix(_e1644, _e1933, _e1657);
                        phi_26357_ = mix(_e1648, _e1936, vec3(_e1657));
                    } else {
                        phi_26360_ = mix(_e1644, 1f, _e1657);
                        phi_26357_ = _e1648;
                    }
                    let _e1941 = phi_26360_;
                    let _e1943 = phi_26357_;
                    phi_26359_ = _e1941;
                    phi_26356_ = _e1943;
                }
                let _e1945 = phi_26359_;
                let _e1947 = phi_26356_;
                let _e1950 = global.member_22[3u];
                phi_26362_ = select(vec3<f32>(1f, 1f, 1f), _e1947, vec3((_e1950 > 0.5f)));
                phi_26361_ = _e1945;
                break;
            }
        }
        let _e1955 = phi_26362_;
        let _e1957 = phi_26361_;
        phi_27246_ = _e1957;
        if (_e1957 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1961 = smoothstep(0f, 0.05f, dot(_e1300, _e1304));
                    let _e1964 = global.member_21[1u];
                    if ((_e1964 < 0.5f) || (_e1961 <= 0f)) {
                        phi_26442_ = 1f;
                        break;
                    }
                    let _e1970 = global.member_24[3u];
                    let _e1971 = i32(_e1970);
                    let _e1972 = global_3;
                    let _e1974 = vec2<i32>(_e1972.xy);
                    let _e1984 = i32(_e1964);
                    let _e1986 = local_47;
                    let _e1990 = local_48;
                    phi_26422_ = 0f;
                    phi_26421_ = 255f;
                    phi_26420_ = 0f;
                    phi_26419_ = -1i;
                    phi_26429_ = (0.1f * _e1990);
                    loop {
                        let _e1993 = phi_26422_;
                        let _e1995 = phi_26421_;
                        let _e1997 = phi_26420_;
                        let _e1999 = phi_26419_;
                        let _e2001 = phi_26429_;
                        local_50 = _e1997;
                        local_51 = _e1997;
                        local_52 = _e1993;
                        local_53 = _e1995;
                        if (_e1999 <= 1i) {
                            phi_26437_ = _e1997;
                            phi_26433_ = _e1993;
                            phi_26428_ = _e2001;
                            phi_26424_ = -1i;
                            phi_28655_ = _e1995;
                            loop {
                                let _e2004 = phi_26437_;
                                let _e2006 = phi_26433_;
                                let _e2008 = phi_26428_;
                                let _e2010 = phi_26424_;
                                let _e2012 = phi_28655_;
                                local_109 = _e2006;
                                local_110 = _e2012;
                                local_111 = _e2004;
                                local_112 = _e2008;
                                if (_e2010 <= 1i) {
                                    let _e2015 = ((_e1974 >> bitcast<vec2<u32>>(vec2(_e1971))) + vec2<i32>(_e2010, _e1999));
                                    let _e2017 = (_e2015.x < 0i);
                                    phi_9291_ = _e2017;
                                    if !(_e2017) {
                                        phi_9291_ = (_e2015.y < 0i);
                                    }
                                    let _e2022 = phi_9291_;
                                    phi_9299_ = _e2022;
                                    if !(_e2022) {
                                        phi_9299_ = (_e2015.x >= _e1984);
                                    }
                                    let _e2026 = phi_9299_;
                                    if _e2026 {
                                        phi_28667_ = _e2004;
                                        phi_28666_ = _e2006;
                                        phi_28664_ = _e2008;
                                        phi_28656_ = _e2012;
                                        continue;
                                    }
                                    let _e2031 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1974) / vec2(f32((1i << bitcast<u32>(_e1971))))) - vec2<f32>(_e2015)))), vec2<f32>(0f, 0f));
                                    let _e2034 = (_e2031.x * _e2031.y);
                                    let _e2040 = global_4.member[((_e2015.y * _e1984) + _e2015.x)];
                                    let _e2044 = local_49;
                                    let _e2046 = abs((bitcast<f32>((_e2040 & 4294967040u)) - _e2044));
                                    let _e2047 = (_e2046 < _e2008);
                                    phi_28659_ = _e2012;
                                    if _e2047 {
                                        phi_28659_ = f32((_e2040 & 255u));
                                    }
                                    let _e2051 = phi_28659_;
                                    let _e2052 = select(_e2008, _e2046, _e2047);
                                    if ((_e2034 <= 0f) || (_e2046 > ((0.005f * _e1986) + 0.001f))) {
                                        phi_28667_ = _e2004;
                                        phi_28666_ = _e2006;
                                        phi_28664_ = _e2052;
                                        phi_28656_ = _e2051;
                                        continue;
                                    }
                                    phi_28667_ = (_e2004 + _e2034);
                                    phi_28666_ = (_e2006 + (_e2034 * f32((_e2040 & 255u))));
                                    phi_28664_ = _e2052;
                                    phi_28656_ = _e2051;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2062 = phi_28667_;
                                    let _e2064 = phi_28666_;
                                    let _e2066 = phi_28664_;
                                    let _e2068 = phi_28656_;
                                    phi_26437_ = _e2062;
                                    phi_26433_ = _e2064;
                                    phi_26428_ = _e2066;
                                    phi_26424_ = (_e2010 + 1i);
                                    phi_28655_ = _e2068;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9672 = local_109;
                            phi_26422_ = _e9672;
                            let _e9675 = local_110;
                            phi_26421_ = _e9675;
                            let _e9678 = local_111;
                            phi_26420_ = _e9678;
                            phi_26419_ = (_e1999 + 1i);
                            let _e9682 = local_112;
                            phi_26429_ = _e9682;
                        }
                    }
                    let _e2072 = local_50;
                    if (_e2072 > 0f) {
                        let _e2075 = local_51;
                        let _e2078 = local_52;
                        phi_26423_ = (_e2078 / (255f * _e2075));
                    } else {
                        let _e2081 = local_53;
                        phi_26423_ = (_e2081 * 0.003921569f);
                    }
                    let _e2084 = phi_26423_;
                    phi_26442_ = mix(1f, _e2084, _e1961);
                    break;
                }
            }
            let _e2087 = phi_26442_;
            phi_27246_ = (_e1957 * _e2087);
        }
        let _e2090 = phi_27246_;
        phi_27245_ = _e2090;
        phi_27193_ = (_e928 * _e1955);
    }
    let _e2093 = phi_27245_;
    let _e2095 = phi_27193_;
    let _e2097 = global.member_5;
    let _e2101 = global.member_4[3u];
    let _e2102 = (_e2097.xyz * _e2101);
    let _e2103 = (_e933 > 0.5f);
    if _e2103 {
        phi_26882_ = 1f;
    } else {
        let _e2106 = global_11.member_4[3u];
        if _e329 {
            phi_26775_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e479.x > 0f) {
                let _e2111 = textureSampleGrad(global_25, global_8, _e477, _e475.xy, _e475.zw);
                phi_26775_ = (_e2111 * _e479.x);
            }
            let _e2114 = phi_26775_;
            phi_26879_ = _e2114;
            if (_e479.y > 0f) {
                let _e2119 = textureSampleGrad(global_25, global_8, _e473, _e471.xy, _e471.zw);
                phi_26879_ = (_e2114 + (_e2119 * _e479.y));
            }
            let _e2123 = phi_26879_;
            phi_26880_ = _e2123;
            if (_e479.z > 0f) {
                let _e2128 = textureSampleGrad(global_25, global_8, _e469, _e467.xy, _e467.zw);
                phi_26880_ = (_e2123 + (_e2128 * _e479.z));
            }
            let _e2132 = phi_26880_;
            phi_26881_ = _e2132;
        } else {
            let _e2133 = textureSample(global_25, global_8, _e325);
            phi_26881_ = _e2133;
        }
        let _e2135 = phi_26881_;
        phi_26882_ = (1f + (_e2106 * (_e2135.x - 1f)));
    }
    let _e2141 = phi_26882_;
    phi_26989_ = _e2141;
    if _e934 {
        let _e2144 = global_11.member_4[3u];
        if _e329 {
            phi_26907_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e479.x > 0f) {
                let _e2149 = textureSampleGrad(global_32, global_8, _e477, _e475.xy, _e475.zw);
                phi_26907_ = (_e2149 * _e479.x);
            }
            let _e2152 = phi_26907_;
            phi_26919_ = _e2152;
            if (_e479.y > 0f) {
                let _e2157 = textureSampleGrad(global_32, global_8, _e473, _e471.xy, _e471.zw);
                phi_26919_ = (_e2152 + (_e2157 * _e479.y));
            }
            let _e2161 = phi_26919_;
            phi_26920_ = _e2161;
            if (_e479.z > 0f) {
                let _e2166 = textureSampleGrad(global_32, global_8, _e469, _e467.xy, _e467.zw);
                phi_26920_ = (_e2161 + (_e2166 * _e479.z));
            }
            let _e2170 = phi_26920_;
            phi_26921_ = _e2170;
        } else {
            let _e2171 = textureSample(global_32, global_8, _e325);
            phi_26921_ = _e2171;
        }
        let _e2173 = phi_26921_;
        phi_26989_ = ((1f + (_e2144 * (_e2173.x - 1f))) * _e977.w);
    }
    let _e2181 = phi_26989_;
    let _e2183 = global_13[3u];
    let _e2184 = abs(_e2183);
    phi_27348_ = _e2181;
    if (_e2184 > 0f) {
        phi_27348_ = (_e2181 * min(_e2184, 1f));
    }
    let _e2189 = phi_27348_;
    if !(_e1285) {
        let _e2191 = dot(_e1300, _e1304);
        let _e2198 = global_11.member_1[3u];
        let _e2202 = global_11.member_1[2u];
        let _e2209 = global.member_29[0u];
        if (_e2209 > 0.5f) {
            let _e2212 = global.member_29;
            let _e2219 = ((_e2212.z * _e1300.x) - (_e2212.w * _e1300.z));
            let _e2223 = ((_e2212.w * _e1300.x) + (_e2212.z * _e1300.z));
            let _e2227 = (1.092548f * _e2219);
            local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1300.y), (0.488603f * _e2223), (0.488603f * _e2219), (_e2227 * _e1300.y), ((1.092548f * _e1300.y) * _e2223), (0.315392f * (((3f * _e2223) * _e2223) - 1f)), (_e2227 * _e2223), (0.546274f * ((_e2219 * _e2219) - (_e1300.y * _e1300.y))));
            phi_28157_ = vec3<f32>(0f, 0f, 0f);
            phi_28156_ = 0i;
            loop {
                let _e2242 = phi_28157_;
                let _e2244 = phi_28156_;
                local_54 = _e2242;
                if (_e2244 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2248 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e2244, 0i)), 0i);
                    let _e2251 = local_20[_e2244];
                    phi_28157_ = (_e2242 + (_e2248.xyz * _e2251));
                    phi_28156_ = (_e2244 + 1i);
                }
            }
            let _e2256 = local_54;
            let _e2260 = global.member_29[1u];
            phi_28158_ = (max(_e2256, vec3<f32>(0f, 0f, 0f)) * _e2260);
        } else {
            let _e2263 = global.member_9;
            let _e2266 = global.member_8;
            let _e2275 = global.member_8[3u];
            phi_28158_ = (mix(_e2263.xyz, _e2266.xyz, vec3(((_e1300.y * 0.5f) + 0.5f))) * _e2275);
        }
        let _e2278 = phi_28158_;
        let _e2284 = ((_e2095 * ((_e2278 * _e2189) + ((_e2102 * max(_e2191, 0f)) * _e2093))) + ((_e2102 * ((pow(max(dot(_e1300, _e1312), 0f), _e2198) * _e2202) * step(0f, _e2191))) * _e2093));
        let _e2287 = global.member_34[1u];
        phi_28317_ = _e2284;
        phi_28287_ = _e2278;
        if (_e2287 > 0.5f) {
            let _e2292 = global.member_34[0u];
            phi_28168_ = _e2278;
            phi_28167_ = 0i;
            loop {
                let _e2295 = phi_28168_;
                let _e2297 = phi_28167_;
                local_55 = _e2295;
                local_113 = _e2295;
                if (_e2297 < i32(_e2287)) {
                    let _e2300 = (8i * (i32(_e2292) + _e2297));
                    let _e2304 = global_6.member[(_e2300 + 3i)];
                    let _e2305 = bitcast<vec4<f32>>(_e2304);
                    let _e2308 = global_6.member[_e2300];
                    let _e2309 = bitcast<vec4<f32>>(_e2308);
                    let _e2313 = global_6.member[(_e2300 + 1i)];
                    let _e2314 = bitcast<vec4<f32>>(_e2313);
                    let _e2318 = global_6.member[(_e2300 + 2i)];
                    let _e2319 = bitcast<vec4<f32>>(_e2318);
                    let _e2320 = _e2309.xyz;
                    let _e2324 = _e2314.xyz;
                    let _e2328 = _e2319.xyz;
                    let _e2332 = vec3<f32>((dot(_e2320, _e1308) + _e2309.w), (dot(_e2324, _e1308) + _e2314.w), (dot(_e2328, _e1308) + _e2319.w));
                    let _e2333 = _e2305.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2337 = (_e2333 - abs(_e2332));
                            let _e2342 = min(_e2337.x, min(_e2337.y, _e2337.z));
                            if (_e2342 <= 0f) {
                                phi_28648_ = 0f;
                                break;
                            }
                            if (_e2305.w <= 0f) {
                                phi_28648_ = 1f;
                                break;
                            }
                            let _e2346 = min((_e2342 / _e2305.w), 1f);
                            phi_28648_ = ((_e2346 * _e2346) * (3f - (2f * _e2346)));
                            break;
                        }
                    }
                    let _e2352 = phi_28648_;
                    if (_e2352 <= 0f) {
                        phi_28724_ = _e2295;
                        continue;
                    }
                    let _e2357 = global_6.member[(_e2300 + 4i)];
                    let _e2359 = bitcast<vec4<f32>>(_e2357).xyz;
                    let _e2363 = global_6.member[(_e2300 + 5i)];
                    let _e2364 = bitcast<vec4<f32>>(_e2363);
                    let _e2369 = global_6.member[(_e2300 + 6i)][0u];
                    let _e2370 = bitcast<i32>(_e2369);
                    let _e2371 = dot(_e2320, _e1300);
                    let _e2372 = dot(_e2324, _e1300);
                    let _e2373 = dot(_e2328, _e1300);
                    let _e2374 = vec3<f32>(_e2371, _e2372, _e2373);
                    let _e2380 = ((_e1308 + (_e1300 * _e2364.x)) + (_e1310 * _e2364.y));
                    let _e2395 = clamp(((((vec3<f32>((dot(_e2320, _e2380) + _e2309.w), (dot(_e2324, _e2380) + _e2314.w), (dot(_e2328, _e2380) + _e2319.w)) + _e2333) / max((_e2333 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2359) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2359 - vec3<f32>(1f, 1f, 1f)));
                    let _e2396 = vec3<i32>(_e2359);
                    let _e2400 = min(vec3<i32>(_e2395), max((_e2396 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2402 = (_e2395 - vec3<f32>(_e2400));
                    let _e2403 = (0.488603f * _e2372);
                    let _e2404 = (0.488603f * _e2373);
                    let _e2405 = (0.488603f * _e2371);
                    let _e2406 = (1.092548f * _e2371);
                    let _e2407 = (_e2406 * _e2372);
                    let _e2409 = ((1.092548f * _e2372) * _e2373);
                    let _e2413 = (0.315392f * (((3f * _e2373) * _e2373) - 1f));
                    let _e2414 = (_e2406 * _e2373);
                    let _e2418 = (0.546274f * ((_e2371 * _e2371) - (_e2372 * _e2372)));
                    let _e2419 = (_e2396 - vec3<i32>(1i, 1i, 1i));
                    let _e2420 = min(_e2400, _e2419);
                    let _e2431 = (_e2370 + ((_e2420.x + (_e2396.x * (_e2420.y + (_e2396.y * _e2420.z)))) * 4i));
                    let _e2432 = (vec3<f32>(1f, 1f, 1f) - _e2402);
                    let _e2439 = ((((((vec3<f32>(_e2420) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2359) * _e2333) * 2f) - _e2333) - _e2332);
                    let _e2445 = (dot((_e2439 * inverseSqrt(max(dot(_e2439, _e2439), 0.0000000001f))), _e2374) + 1f);
                    let _e2448 = (_e2432.x * _e2432.y);
                    let _e2455 = (_e2431 + 3i);
                    let _e2459 = global_6.member[_e2455][1u];
                    let _e2464 = (((_e2448 * _e2432.z) * ((0.25f * (_e2445 * _e2445)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2459).y > 0.5f)));
                    let _e2467 = global_6.member[_e2431];
                    let _e2471 = global_6.member[(_e2431 + 1i)];
                    let _e2475 = global_6.member[(_e2431 + 2i)];
                    let _e2478 = global_6.member[_e2455];
                    let _e2480 = unpack2x16float(_e2467.x);
                    let _e2482 = unpack2x16float(_e2467.y);
                    let _e2484 = unpack2x16float(_e2467.z);
                    let _e2486 = unpack2x16float(_e2467.w);
                    let _e2488 = unpack2x16float(_e2471.x);
                    let _e2490 = unpack2x16float(_e2471.y);
                    let _e2492 = unpack2x16float(_e2471.z);
                    let _e2494 = unpack2x16float(_e2471.w);
                    let _e2496 = unpack2x16float(_e2475.x);
                    let _e2498 = unpack2x16float(_e2475.y);
                    let _e2500 = unpack2x16float(_e2475.z);
                    let _e2502 = unpack2x16float(_e2475.w);
                    let _e2504 = unpack2x16float(_e2478.x);
                    let _e2560 = ((((((((((vec3<f32>(_e2480.x, _e2480.y, _e2482.x) * 0.282095f) + (vec3<f32>(_e2482.y, _e2484.x, _e2484.y) * _e2403)) + (vec3<f32>(_e2486.x, _e2486.y, _e2488.x) * _e2404)) + (vec3<f32>(_e2488.y, _e2490.x, _e2490.y) * _e2405)) + (vec3<f32>(_e2492.x, _e2492.y, _e2494.x) * _e2407)) + (vec3<f32>(_e2494.y, _e2496.x, _e2496.y) * _e2409)) + (vec3<f32>(_e2498.x, _e2498.y, _e2500.x) * _e2413)) + (vec3<f32>(_e2500.y, _e2502.x, _e2502.y) * _e2414)) + (vec3<f32>(_e2504.x, _e2504.y, unpack2x16float(_e2478.y).x) * _e2418)) * _e2464);
                    let _e2566 = min((_e2400 + vec3<i32>(1i, 0i, 0i)), _e2419);
                    let _e2575 = (_e2370 + ((_e2566.x + (_e2396.x * (_e2566.y + (_e2396.y * _e2566.z)))) * 4i));
                    let _e2582 = ((((((vec3<f32>(_e2566) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2359) * _e2333) * 2f) - _e2333) - _e2332);
                    let _e2588 = (dot((_e2582 * inverseSqrt(max(dot(_e2582, _e2582), 0.0000000001f))), _e2374) + 1f);
                    let _e2590 = (_e2402.x * _e2432.y);
                    let _e2596 = (_e2575 + 3i);
                    let _e2600 = global_6.member[_e2596][1u];
                    let _e2605 = (((_e2590 * _e2432.z) * ((0.25f * (_e2588 * _e2588)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2600).y > 0.5f)));
                    let _e2608 = global_6.member[_e2575];
                    let _e2612 = global_6.member[(_e2575 + 1i)];
                    let _e2616 = global_6.member[(_e2575 + 2i)];
                    let _e2619 = global_6.member[_e2596];
                    let _e2621 = unpack2x16float(_e2608.x);
                    let _e2623 = unpack2x16float(_e2608.y);
                    let _e2625 = unpack2x16float(_e2608.z);
                    let _e2627 = unpack2x16float(_e2608.w);
                    let _e2629 = unpack2x16float(_e2612.x);
                    let _e2631 = unpack2x16float(_e2612.y);
                    let _e2633 = unpack2x16float(_e2612.z);
                    let _e2635 = unpack2x16float(_e2612.w);
                    let _e2637 = unpack2x16float(_e2616.x);
                    let _e2639 = unpack2x16float(_e2616.y);
                    let _e2641 = unpack2x16float(_e2616.z);
                    let _e2643 = unpack2x16float(_e2616.w);
                    let _e2645 = unpack2x16float(_e2619.x);
                    let _e2701 = ((((((((((vec3<f32>(_e2621.x, _e2621.y, _e2623.x) * 0.282095f) + (vec3<f32>(_e2623.y, _e2625.x, _e2625.y) * _e2403)) + (vec3<f32>(_e2627.x, _e2627.y, _e2629.x) * _e2404)) + (vec3<f32>(_e2629.y, _e2631.x, _e2631.y) * _e2405)) + (vec3<f32>(_e2633.x, _e2633.y, _e2635.x) * _e2407)) + (vec3<f32>(_e2635.y, _e2637.x, _e2637.y) * _e2409)) + (vec3<f32>(_e2639.x, _e2639.y, _e2641.x) * _e2413)) + (vec3<f32>(_e2641.y, _e2643.x, _e2643.y) * _e2414)) + (vec3<f32>(_e2645.x, _e2645.y, unpack2x16float(_e2619.y).x) * _e2418)) * _e2605);
                    let _e2708 = min((_e2400 + vec3<i32>(0i, 1i, 0i)), _e2419);
                    let _e2717 = (_e2370 + ((_e2708.x + (_e2396.x * (_e2708.y + (_e2396.y * _e2708.z)))) * 4i));
                    let _e2724 = ((((((vec3<f32>(_e2708) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2359) * _e2333) * 2f) - _e2333) - _e2332);
                    let _e2730 = (dot((_e2724 * inverseSqrt(max(dot(_e2724, _e2724), 0.0000000001f))), _e2374) + 1f);
                    let _e2732 = (_e2432.x * _e2402.y);
                    let _e2738 = (_e2717 + 3i);
                    let _e2742 = global_6.member[_e2738][1u];
                    let _e2747 = (((_e2732 * _e2432.z) * ((0.25f * (_e2730 * _e2730)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2742).y > 0.5f)));
                    let _e2750 = global_6.member[_e2717];
                    let _e2754 = global_6.member[(_e2717 + 1i)];
                    let _e2758 = global_6.member[(_e2717 + 2i)];
                    let _e2761 = global_6.member[_e2738];
                    let _e2763 = unpack2x16float(_e2750.x);
                    let _e2765 = unpack2x16float(_e2750.y);
                    let _e2767 = unpack2x16float(_e2750.z);
                    let _e2769 = unpack2x16float(_e2750.w);
                    let _e2771 = unpack2x16float(_e2754.x);
                    let _e2773 = unpack2x16float(_e2754.y);
                    let _e2775 = unpack2x16float(_e2754.z);
                    let _e2777 = unpack2x16float(_e2754.w);
                    let _e2779 = unpack2x16float(_e2758.x);
                    let _e2781 = unpack2x16float(_e2758.y);
                    let _e2783 = unpack2x16float(_e2758.z);
                    let _e2785 = unpack2x16float(_e2758.w);
                    let _e2787 = unpack2x16float(_e2761.x);
                    let _e2843 = ((((((((((vec3<f32>(_e2763.x, _e2763.y, _e2765.x) * 0.282095f) + (vec3<f32>(_e2765.y, _e2767.x, _e2767.y) * _e2403)) + (vec3<f32>(_e2769.x, _e2769.y, _e2771.x) * _e2404)) + (vec3<f32>(_e2771.y, _e2773.x, _e2773.y) * _e2405)) + (vec3<f32>(_e2775.x, _e2775.y, _e2777.x) * _e2407)) + (vec3<f32>(_e2777.y, _e2779.x, _e2779.y) * _e2409)) + (vec3<f32>(_e2781.x, _e2781.y, _e2783.x) * _e2413)) + (vec3<f32>(_e2783.y, _e2785.x, _e2785.y) * _e2414)) + (vec3<f32>(_e2787.x, _e2787.y, unpack2x16float(_e2761.y).x) * _e2418)) * _e2747);
                    let _e2850 = min((_e2400 + vec3<i32>(1i, 1i, 0i)), _e2419);
                    let _e2859 = (_e2370 + ((_e2850.x + (_e2396.x * (_e2850.y + (_e2396.y * _e2850.z)))) * 4i));
                    let _e2866 = ((((((vec3<f32>(_e2850) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2359) * _e2333) * 2f) - _e2333) - _e2332);
                    let _e2872 = (dot((_e2866 * inverseSqrt(max(dot(_e2866, _e2866), 0.0000000001f))), _e2374) + 1f);
                    let _e2873 = (_e2402.x * _e2402.y);
                    let _e2879 = (_e2859 + 3i);
                    let _e2883 = global_6.member[_e2879][1u];
                    let _e2888 = (((_e2873 * _e2432.z) * ((0.25f * (_e2872 * _e2872)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2883).y > 0.5f)));
                    let _e2891 = global_6.member[_e2859];
                    let _e2895 = global_6.member[(_e2859 + 1i)];
                    let _e2899 = global_6.member[(_e2859 + 2i)];
                    let _e2902 = global_6.member[_e2879];
                    let _e2904 = unpack2x16float(_e2891.x);
                    let _e2906 = unpack2x16float(_e2891.y);
                    let _e2908 = unpack2x16float(_e2891.z);
                    let _e2910 = unpack2x16float(_e2891.w);
                    let _e2912 = unpack2x16float(_e2895.x);
                    let _e2914 = unpack2x16float(_e2895.y);
                    let _e2916 = unpack2x16float(_e2895.z);
                    let _e2918 = unpack2x16float(_e2895.w);
                    let _e2920 = unpack2x16float(_e2899.x);
                    let _e2922 = unpack2x16float(_e2899.y);
                    let _e2924 = unpack2x16float(_e2899.z);
                    let _e2926 = unpack2x16float(_e2899.w);
                    let _e2928 = unpack2x16float(_e2902.x);
                    let _e2984 = ((((((((((vec3<f32>(_e2904.x, _e2904.y, _e2906.x) * 0.282095f) + (vec3<f32>(_e2906.y, _e2908.x, _e2908.y) * _e2403)) + (vec3<f32>(_e2910.x, _e2910.y, _e2912.x) * _e2404)) + (vec3<f32>(_e2912.y, _e2914.x, _e2914.y) * _e2405)) + (vec3<f32>(_e2916.x, _e2916.y, _e2918.x) * _e2407)) + (vec3<f32>(_e2918.y, _e2920.x, _e2920.y) * _e2409)) + (vec3<f32>(_e2922.x, _e2922.y, _e2924.x) * _e2413)) + (vec3<f32>(_e2924.y, _e2926.x, _e2926.y) * _e2414)) + (vec3<f32>(_e2928.x, _e2928.y, unpack2x16float(_e2902.y).x) * _e2418)) * _e2888);
                    let _e2991 = min((_e2400 + vec3<i32>(0i, 0i, 1i)), _e2419);
                    let _e3000 = (_e2370 + ((_e2991.x + (_e2396.x * (_e2991.y + (_e2396.y * _e2991.z)))) * 4i));
                    let _e3007 = ((((((vec3<f32>(_e2991) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2359) * _e2333) * 2f) - _e2333) - _e2332);
                    let _e3013 = (dot((_e3007 * inverseSqrt(max(dot(_e3007, _e3007), 0.0000000001f))), _e2374) + 1f);
                    let _e3020 = (_e3000 + 3i);
                    let _e3024 = global_6.member[_e3020][1u];
                    let _e3029 = (((_e2448 * _e2402.z) * ((0.25f * (_e3013 * _e3013)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3024).y > 0.5f)));
                    let _e3032 = global_6.member[_e3000];
                    let _e3036 = global_6.member[(_e3000 + 1i)];
                    let _e3040 = global_6.member[(_e3000 + 2i)];
                    let _e3043 = global_6.member[_e3020];
                    let _e3045 = unpack2x16float(_e3032.x);
                    let _e3047 = unpack2x16float(_e3032.y);
                    let _e3049 = unpack2x16float(_e3032.z);
                    let _e3051 = unpack2x16float(_e3032.w);
                    let _e3053 = unpack2x16float(_e3036.x);
                    let _e3055 = unpack2x16float(_e3036.y);
                    let _e3057 = unpack2x16float(_e3036.z);
                    let _e3059 = unpack2x16float(_e3036.w);
                    let _e3061 = unpack2x16float(_e3040.x);
                    let _e3063 = unpack2x16float(_e3040.y);
                    let _e3065 = unpack2x16float(_e3040.z);
                    let _e3067 = unpack2x16float(_e3040.w);
                    let _e3069 = unpack2x16float(_e3043.x);
                    let _e3125 = ((((((((((vec3<f32>(_e3045.x, _e3045.y, _e3047.x) * 0.282095f) + (vec3<f32>(_e3047.y, _e3049.x, _e3049.y) * _e2403)) + (vec3<f32>(_e3051.x, _e3051.y, _e3053.x) * _e2404)) + (vec3<f32>(_e3053.y, _e3055.x, _e3055.y) * _e2405)) + (vec3<f32>(_e3057.x, _e3057.y, _e3059.x) * _e2407)) + (vec3<f32>(_e3059.y, _e3061.x, _e3061.y) * _e2409)) + (vec3<f32>(_e3063.x, _e3063.y, _e3065.x) * _e2413)) + (vec3<f32>(_e3065.y, _e3067.x, _e3067.y) * _e2414)) + (vec3<f32>(_e3069.x, _e3069.y, unpack2x16float(_e3043.y).x) * _e2418)) * _e3029);
                    let _e3132 = min((_e2400 + vec3<i32>(1i, 0i, 1i)), _e2419);
                    let _e3141 = (_e2370 + ((_e3132.x + (_e2396.x * (_e3132.y + (_e2396.y * _e3132.z)))) * 4i));
                    let _e3148 = ((((((vec3<f32>(_e3132) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2359) * _e2333) * 2f) - _e2333) - _e2332);
                    let _e3154 = (dot((_e3148 * inverseSqrt(max(dot(_e3148, _e3148), 0.0000000001f))), _e2374) + 1f);
                    let _e3160 = (_e3141 + 3i);
                    let _e3164 = global_6.member[_e3160][1u];
                    let _e3169 = (((_e2590 * _e2402.z) * ((0.25f * (_e3154 * _e3154)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3164).y > 0.5f)));
                    let _e3172 = global_6.member[_e3141];
                    let _e3176 = global_6.member[(_e3141 + 1i)];
                    let _e3180 = global_6.member[(_e3141 + 2i)];
                    let _e3183 = global_6.member[_e3160];
                    let _e3185 = unpack2x16float(_e3172.x);
                    let _e3187 = unpack2x16float(_e3172.y);
                    let _e3189 = unpack2x16float(_e3172.z);
                    let _e3191 = unpack2x16float(_e3172.w);
                    let _e3193 = unpack2x16float(_e3176.x);
                    let _e3195 = unpack2x16float(_e3176.y);
                    let _e3197 = unpack2x16float(_e3176.z);
                    let _e3199 = unpack2x16float(_e3176.w);
                    let _e3201 = unpack2x16float(_e3180.x);
                    let _e3203 = unpack2x16float(_e3180.y);
                    let _e3205 = unpack2x16float(_e3180.z);
                    let _e3207 = unpack2x16float(_e3180.w);
                    let _e3209 = unpack2x16float(_e3183.x);
                    let _e3265 = ((((((((((vec3<f32>(_e3185.x, _e3185.y, _e3187.x) * 0.282095f) + (vec3<f32>(_e3187.y, _e3189.x, _e3189.y) * _e2403)) + (vec3<f32>(_e3191.x, _e3191.y, _e3193.x) * _e2404)) + (vec3<f32>(_e3193.y, _e3195.x, _e3195.y) * _e2405)) + (vec3<f32>(_e3197.x, _e3197.y, _e3199.x) * _e2407)) + (vec3<f32>(_e3199.y, _e3201.x, _e3201.y) * _e2409)) + (vec3<f32>(_e3203.x, _e3203.y, _e3205.x) * _e2413)) + (vec3<f32>(_e3205.y, _e3207.x, _e3207.y) * _e2414)) + (vec3<f32>(_e3209.x, _e3209.y, unpack2x16float(_e3183.y).x) * _e2418)) * _e3169);
                    let _e3272 = min((_e2400 + vec3<i32>(0i, 1i, 1i)), _e2419);
                    let _e3281 = (_e2370 + ((_e3272.x + (_e2396.x * (_e3272.y + (_e2396.y * _e3272.z)))) * 4i));
                    let _e3288 = ((((((vec3<f32>(_e3272) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2359) * _e2333) * 2f) - _e2333) - _e2332);
                    let _e3294 = (dot((_e3288 * inverseSqrt(max(dot(_e3288, _e3288), 0.0000000001f))), _e2374) + 1f);
                    let _e3300 = (_e3281 + 3i);
                    let _e3304 = global_6.member[_e3300][1u];
                    let _e3309 = (((_e2732 * _e2402.z) * ((0.25f * (_e3294 * _e3294)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3304).y > 0.5f)));
                    let _e3312 = global_6.member[_e3281];
                    let _e3316 = global_6.member[(_e3281 + 1i)];
                    let _e3320 = global_6.member[(_e3281 + 2i)];
                    let _e3323 = global_6.member[_e3300];
                    let _e3325 = unpack2x16float(_e3312.x);
                    let _e3327 = unpack2x16float(_e3312.y);
                    let _e3329 = unpack2x16float(_e3312.z);
                    let _e3331 = unpack2x16float(_e3312.w);
                    let _e3333 = unpack2x16float(_e3316.x);
                    let _e3335 = unpack2x16float(_e3316.y);
                    let _e3337 = unpack2x16float(_e3316.z);
                    let _e3339 = unpack2x16float(_e3316.w);
                    let _e3341 = unpack2x16float(_e3320.x);
                    let _e3343 = unpack2x16float(_e3320.y);
                    let _e3345 = unpack2x16float(_e3320.z);
                    let _e3347 = unpack2x16float(_e3320.w);
                    let _e3349 = unpack2x16float(_e3323.x);
                    let _e3405 = ((((((((((vec3<f32>(_e3325.x, _e3325.y, _e3327.x) * 0.282095f) + (vec3<f32>(_e3327.y, _e3329.x, _e3329.y) * _e2403)) + (vec3<f32>(_e3331.x, _e3331.y, _e3333.x) * _e2404)) + (vec3<f32>(_e3333.y, _e3335.x, _e3335.y) * _e2405)) + (vec3<f32>(_e3337.x, _e3337.y, _e3339.x) * _e2407)) + (vec3<f32>(_e3339.y, _e3341.x, _e3341.y) * _e2409)) + (vec3<f32>(_e3343.x, _e3343.y, _e3345.x) * _e2413)) + (vec3<f32>(_e3345.y, _e3347.x, _e3347.y) * _e2414)) + (vec3<f32>(_e3349.x, _e3349.y, unpack2x16float(_e3323.y).x) * _e2418)) * _e3309);
                    let _e3412 = min((_e2400 + vec3<i32>(1i, 1i, 1i)), _e2419);
                    let _e3421 = (_e2370 + ((_e3412.x + (_e2396.x * (_e3412.y + (_e2396.y * _e3412.z)))) * 4i));
                    let _e3428 = ((((((vec3<f32>(_e3412) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2359) * _e2333) * 2f) - _e2333) - _e2332);
                    let _e3434 = (dot((_e3428 * inverseSqrt(max(dot(_e3428, _e3428), 0.0000000001f))), _e2374) + 1f);
                    let _e3440 = (_e3421 + 3i);
                    let _e3444 = global_6.member[_e3440][1u];
                    let _e3449 = (((_e2873 * _e2402.z) * ((0.25f * (_e3434 * _e3434)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3444).y > 0.5f)));
                    let _e3452 = global_6.member[_e3421];
                    let _e3456 = global_6.member[(_e3421 + 1i)];
                    let _e3460 = global_6.member[(_e3421 + 2i)];
                    let _e3463 = global_6.member[_e3440];
                    let _e3465 = unpack2x16float(_e3452.x);
                    let _e3467 = unpack2x16float(_e3452.y);
                    let _e3469 = unpack2x16float(_e3452.z);
                    let _e3471 = unpack2x16float(_e3452.w);
                    let _e3473 = unpack2x16float(_e3456.x);
                    let _e3475 = unpack2x16float(_e3456.y);
                    let _e3477 = unpack2x16float(_e3456.z);
                    let _e3479 = unpack2x16float(_e3456.w);
                    let _e3481 = unpack2x16float(_e3460.x);
                    let _e3483 = unpack2x16float(_e3460.y);
                    let _e3485 = unpack2x16float(_e3460.z);
                    let _e3487 = unpack2x16float(_e3460.w);
                    let _e3489 = unpack2x16float(_e3463.x);
                    let _e3545 = ((((((((((vec3<f32>(_e3465.x, _e3465.y, _e3467.x) * 0.282095f) + (vec3<f32>(_e3467.y, _e3469.x, _e3469.y) * _e2403)) + (vec3<f32>(_e3471.x, _e3471.y, _e3473.x) * _e2404)) + (vec3<f32>(_e3473.y, _e3475.x, _e3475.y) * _e2405)) + (vec3<f32>(_e3477.x, _e3477.y, _e3479.x) * _e2407)) + (vec3<f32>(_e3479.y, _e3481.x, _e3481.y) * _e2409)) + (vec3<f32>(_e3483.x, _e3483.y, _e3485.x) * _e2413)) + (vec3<f32>(_e3485.y, _e3487.x, _e3487.y) * _e2414)) + (vec3<f32>(_e3489.x, _e3489.y, unpack2x16float(_e3463.y).x) * _e2418)) * _e3449);
                    let _e3550 = (((((((vec4<f32>(_e2560.x, _e2560.y, _e2560.z, _e2464) + vec4<f32>(_e2701.x, _e2701.y, _e2701.z, _e2605)) + vec4<f32>(_e2843.x, _e2843.y, _e2843.z, _e2747)) + vec4<f32>(_e2984.x, _e2984.y, _e2984.z, _e2888)) + vec4<f32>(_e3125.x, _e3125.y, _e3125.z, _e3029)) + vec4<f32>(_e3265.x, _e3265.y, _e3265.z, _e3169)) + vec4<f32>(_e3405.x, _e3405.y, _e3405.z, _e3309)) + vec4<f32>(_e3545.x, _e3545.y, _e3545.z, _e3449));
                    phi_28725_ = _e2295;
                    if (_e3550.w > 0.00001f) {
                        phi_28725_ = mix(_e2295, ((max(_e3550.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3550.w)) * _e2364.z), vec3(_e2352));
                    }
                    let _e3562 = phi_28725_;
                    phi_28724_ = _e3562;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3564 = phi_28724_;
                    phi_28168_ = _e3564;
                    phi_28167_ = (_e2297 + 1i);
                }
            }
            let _e3567 = local_55;
            phi_28317_ = (_e2284 + ((_e2095 * (_e3567 - _e2278)) * _e2189));
            let _e9729 = local_113;
            phi_28287_ = _e9729;
        }
        let _e3573 = phi_28317_;
        let _e3575 = phi_28287_;
        switch bitcast<i32>(0u) {
            default: {
                let _e3579 = global.member_35[0u];
                if (_e3579 < 0.5f) {
                    phi_28265_ = 1f;
                    phi_28246_ = vec3<f32>(0f, 0f, 0f);
                    phi_28237_ = 1f;
                    phi_28214_ = false;
                    break;
                }
                let _e3581 = i32(_e3579);
                let _e3584 = global.member_35[1u];
                let _e3585 = i32(_e3584);
                let _e3586 = (_e3581 * _e3585);
                let _e3589 = global.member_35[3u];
                let _e3592 = global_3;
                let _e3598 = global.member_35[2u];
                let _e3602 = f32((1i << bitcast<u32>(i32(_e3598))));
                let _e3604 = (vec2<f32>(vec2<i32>(_e3592.xy)) / vec2(_e3602));
                let _e3606 = vec2<i32>(floor(_e3604));
                let _e3608 = (_e3604 - vec2<f32>(_e3606));
                let _e3609 = length(_e1309);
                let _e3612 = fwidth(_e3609);
                phi_28180_ = 0f;
                phi_28177_ = vec3<f32>(0f, 0f, 0f);
                phi_28174_ = 0f;
                phi_28173_ = 0f;
                phi_28172_ = 0i;
                loop {
                    let _e3617 = phi_28180_;
                    let _e3619 = phi_28177_;
                    let _e3621 = phi_28174_;
                    let _e3623 = phi_28173_;
                    let _e3625 = phi_28172_;
                    local_56 = _e3623;
                    local_57 = _e3623;
                    local_58 = _e3621;
                    local_59 = _e3623;
                    local_60 = _e3623;
                    local_61 = _e3623;
                    local_62 = _e3619;
                    local_63 = _e3617;
                    local_64 = _e3623;
                    if (_e3625 < 4i) {
                        let _e3630 = vec2<i32>((_e3625 & 1i), (_e3625 >> bitcast<u32>(1i)));
                        let _e3635 = min((_e3606 + _e3630), vec2<i32>((_e3581 - 1i), (_e3585 - 1i)));
                        let _e3639 = ((_e3635.y * _e3581) + _e3635.x);
                        let _e3642 = global_5.member[_e3639];
                        if (abs((bitcast<f32>((_e3642 & 4294967040u)) - _e3609)) > (((0.01f * _e3609) + 0.01f) + ((1.5f * _e3612) * _e3602))) {
                            phi_28752_ = _e3617;
                            phi_28749_ = _e3619;
                            phi_28740_ = _e3621;
                            phi_28735_ = _e3623;
                            continue;
                        }
                        let _e3650 = mix((vec2<f32>(1f, 1f) - _e3608), _e3608, vec2<f32>(_e3630));
                        let _e3654 = max((_e3650.x * _e3650.y), 0.01f);
                        phi_28754_ = _e3617;
                        phi_28751_ = _e3619;
                        if ((i32((_e3589 + 0.5f)) & 2i) != 0i) {
                            let _e3666 = global_5.member[((2i * _e3586) + _e3639)];
                            let _e3691 = global_5.member[((3i * _e3586) + _e3639)];
                            phi_28754_ = (_e3617 + (_e3654 * bitcast<f32>(_e3691)));
                            phi_28751_ = (_e3619 + ((vec3<f32>(f32((_e3666 & 511u)), f32(((_e3666 >> bitcast<u32>(9i)) & 511u)), f32(((_e3666 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3666 >> bitcast<u32>(27i))) - 24i)))) * _e3654));
                        }
                        let _e3696 = phi_28754_;
                        let _e3698 = phi_28751_;
                        phi_28752_ = _e3696;
                        phi_28749_ = _e3698;
                        phi_28740_ = (_e3621 + (_e3654 * f32((_e3642 & 255u))));
                        phi_28735_ = (_e3623 + _e3654);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3700 = phi_28752_;
                        let _e3702 = phi_28749_;
                        let _e3704 = phi_28740_;
                        let _e3706 = phi_28735_;
                        phi_28180_ = _e3700;
                        phi_28177_ = _e3702;
                        phi_28174_ = _e3704;
                        phi_28173_ = _e3706;
                        phi_28172_ = (_e3625 + 1i);
                    }
                }
                let _e3709 = local_56;
                if (_e3709 < 0.0001f) {
                    phi_28265_ = 1f;
                    phi_28246_ = vec3<f32>(0f, 0f, 0f);
                    phi_28237_ = 1f;
                    phi_28214_ = false;
                    break;
                }
                let _e3712 = local_57;
                let _e3715 = local_58;
                let _e3718 = local_59;
                let _e3720 = local_60;
                let _e3722 = local_61;
                let _e3725 = local_62;
                let _e3728 = local_63;
                let _e3730 = local_64;
                phi_28265_ = (_e3715 / (255f * _e3712));
                phi_28246_ = (_e3725 / vec3<f32>(_e3718, _e3720, _e3722));
                phi_28237_ = (_e3728 / _e3730);
                phi_28214_ = true;
                break;
            }
        }
        let _e3733 = phi_28265_;
        let _e3735 = phi_28246_;
        let _e3737 = phi_28237_;
        let _e3739 = phi_28214_;
        phi_28330_ = _e3573;
        if _e3739 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3743 = global.member_35[3u];
                    let _e3745 = i32((_e3743 + 0.5f));
                    if ((_e3745 & 1i) != 0i) {
                        phi_28297_ = max(vec3(_e3733), (((((((_e2095 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3733) + ((_e2095 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3733) + ((_e2095 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3733));
                    } else {
                        phi_28297_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e3762 = phi_28297_;
                    let _e3763 = (_e3575 * _e3762);
                    if ((_e3745 & 2i) == 0i) {
                        phi_28298_ = _e3763;
                        break;
                    }
                    let _e3770 = global.member_36[1u];
                    phi_28298_ = mix(_e3763, (_e3735 + (_e3763 * _e3737)), vec3(_e3770));
                    break;
                }
            }
            let _e3774 = phi_28298_;
            phi_28330_ = (_e3573 + ((_e2095 * (_e3774 - _e3575)) * _e2189));
        }
        let _e3780 = phi_28330_;
        let _e3783 = global.member_13[3u];
        phi_28329_ = _e3780;
        if (_e3783 > 0.5f) {
            let _e3786 = global.member_11;
            let _e3791 = global.member_11[3u];
            let _e3793 = global_3;
            let _e3794 = _e3793.xy;
            let _e3796 = global.member_12;
            let _e3801 = global.member_13;
            let _e3804 = clamp(floor((_e3794 * _e3796.xy)), vec2<f32>(0f, 0f), (_e3801.xy - vec2<f32>(1f, 1f)));
            let _e3809 = global.member_12[2u];
            let _e3813 = global.member_12[3u];
            let _e3818 = global.member_13[2u];
            let _e3823 = global.member_13[1u];
            let _e3829 = global.member_13[0u];
            let _e3833 = u32(((((clamp(floor(((log2(max((dot(_e3786.xyz, _e1308) + _e3791), 0.000001f)) * _e3809) + _e3813)), 0f, (_e3818 - 1f)) * _e3823) + _e3804.y) * _e3829) + _e3804.x));
            let _e3840 = global_23.member[(_e3833 >> bitcast<u32>(2i))][(_e3833 & 3u)];
            let _e3841 = (_e3840 & 65535u);
            phi_28331_ = _e3780;
            phi_28327_ = _e3841;
            loop {
                let _e3845 = phi_28331_;
                let _e3847 = phi_28327_;
                local_117 = _e3845;
                if (_e3847 < (_e3841 + (_e3840 >> bitcast<u32>(16i)))) {
                    let _e3850 = (_e3847 / 3u);
                    let _e3857 = global_24.member[(_e3850 >> bitcast<u32>(2i))][(_e3850 & 3u)];
                    let _e3863 = ((_e3857 >> bitcast<u32>(((_e3847 - (_e3850 * 3u)) * 10u))) & 1023u);
                    let _e3866 = global_19.member[_e3863];
                    let _e3868 = (_e3866.xyz - _e1308);
                    let _e3869 = dot(_e3868, _e3868);
                    let _e3871 = (_e3869 * _e3866.w);
                    let _e3874 = clamp((1f - (_e3871 * _e3871)), 0f, 1f);
                    let _e3877 = (_e3868 * inverseSqrt(max(_e3869, 0.00000001f)));
                    let _e3880 = global_21.member[_e3863];
                    let _e3883 = global_22.member[_e3863];
                    let _e3891 = clamp(((dot(-(_e3877), _e3883.xyz) * _e3880.w) + _e3883.w), 0f, 1f);
                    let _e3898 = (_e3880.xyz * ((((_e3874 * _e3874) * _e3891) * _e3891) / max(_e3869, 0.0001f)));
                    phi_28605_ = _e3898;
                    if _e1318 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3902 = global.member_21[2u];
                                let _e3903 = u32(_e3902);
                                if (_e3863 < _e3903) {
                                    let _e3907 = global.member_26[_e3863];
                                    let _e3910 = global.member_15[_e3863];
                                    let _e3919 = (_e3907.z * max((_e3910 * vec4<f32>(_e1308.x, _e1308.y, _e1308.z, 1f)).w, 0f));
                                    let _e3922 = global.member_25[0u];
                                    let _e3928 = global.member_25[1u];
                                    let _e3931 = ((_e1308 + (_e1315 * (_e3919 * _e3922))) + (_e3877 * (_e3919 * _e3928)));
                                    let _e3936 = (_e3910 * vec4<f32>(_e3931.x, _e3931.y, _e3931.z, 1f));
                                    if (_e3936.w <= 0f) {
                                        phi_28542_ = 1f;
                                        break;
                                    }
                                    let _e3941 = (_e3936.xyz / vec3(_e3936.w));
                                    let _e3943 = (_e3941.x < 0f);
                                    phi_13177_ = _e3943;
                                    if !(_e3943) {
                                        phi_13177_ = (_e3941.x > 1f);
                                    }
                                    let _e3947 = phi_13177_;
                                    phi_13184_ = _e3947;
                                    if !(_e3947) {
                                        phi_13184_ = (_e3941.y < 0f);
                                    }
                                    let _e3952 = phi_13184_;
                                    phi_13191_ = _e3952;
                                    if !(_e3952) {
                                        phi_13191_ = (_e3941.y > 1f);
                                    }
                                    let _e3957 = phi_13191_;
                                    phi_13198_ = _e3957;
                                    if !(_e3957) {
                                        phi_13198_ = (_e3941.z > 1f);
                                    }
                                    let _e3962 = phi_13198_;
                                    if _e3962 {
                                        phi_28542_ = 1f;
                                        break;
                                    }
                                    let _e3965 = _e3907.xy;
                                    let _e3967 = global.member_23;
                                    let _e3968 = _e3967.zw;
                                    let _e3971 = global.member_25[3u];
                                    let _e3973 = (_e3965 + (_e3941.xy * _e3968));
                                    let _e3975 = global.member_22;
                                    let _e3976 = _e3975.xy;
                                    let _e3977 = (_e3976 * 0.5f);
                                    let _e3978 = (_e3965 + _e3977);
                                    let _e3980 = ((_e3965 + _e3968) - _e3977);
                                    let _e3985 = vec4<f32>(_e3978.x, _e3978.y, _e3980.x, _e3980.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3989 = global.member_25[2u];
                                            let _e3990 = i32(_e3989);
                                            if (_e3990 > 0i) {
                                                let _e3995 = global.member_10[3u];
                                                let _e4003 = (fract((52.982918f * fract(dot((_e3794 + vec2((5.588238f * _e3995))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_28541_ = vec2<f32>(cos(_e4003), sin(_e4003));
                                                phi_28539_ = 0f;
                                                phi_28538_ = 0f;
                                                phi_28537_ = 0i;
                                                loop {
                                                    let _e4010 = phi_28541_;
                                                    let _e4012 = phi_28539_;
                                                    let _e4014 = phi_28538_;
                                                    let _e4016 = phi_28537_;
                                                    local_65 = _e4014;
                                                    local_66 = _e4012;
                                                    if (_e4016 < _e3990) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4020 = ((f32(_e4016) + 0.5f) * (1f / f32(_e3990)));
                                                        let _e4024 = (1f - (0.5f * _e4020));
                                                        let _e4029 = clamp((_e3973 + ((_e4010 * sqrt(_e4020)) * (_e3976 * _e3971))), _e3985.xy, _e3985.zw);
                                                        let _e4034 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4029.x, _e4029.y, _e3941.z).xy, _e3941.z);
                                                        phi_28541_ = vec2<f32>(((_e4010.x * -0.7373688f) - (_e4010.y * 0.6754903f)), ((_e4010.x * 0.6754903f) + (_e4010.y * -0.7373688f)));
                                                        phi_28539_ = (_e4012 + _e4024);
                                                        phi_28538_ = (_e4014 + (_e4024 * _e4034));
                                                        phi_28537_ = (_e4016 + 1i);
                                                    }
                                                }
                                                let _e4049 = local_65;
                                                let _e4051 = local_66;
                                                phi_28540_ = (_e4049 / _e4051);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4056 = global.member_22[2u];
                                                    let _e4057 = i32(_e4056);
                                                    if (_e4057 <= 0i) {
                                                        let _e4061 = clamp(_e3973, _e3985.xy, _e3985.zw);
                                                        let _e4066 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4061.x, _e4061.y, _e3941.z).xy, _e3941.z);
                                                        phi_28536_ = _e4066;
                                                        break;
                                                    }
                                                    let _e4068 = ((_e3973 / _e3976) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4069 = floor(_e4068);
                                                    let _e4070 = (_e4068 - _e4069);
                                                    let _e4072 = (_e4057 == 1i);
                                                    if _e4072 {
                                                        let _e4073 = (_e4070 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4073);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4073);
                                                        let _e4079 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4070) / _e4079) - vec2<f32>(1f, 1f));
                                                        let _e4083 = local_16[1i];
                                                        local_17[1i] = ((_e4070 / _e4083) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4087 = (_e4070 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4087);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4087);
                                                        let _e4095 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4070 * 2f)) / _e4095) - vec2<f32>(2f, 2f));
                                                        let _e4100 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4070) / _e4100);
                                                        let _e4103 = local_16[2i];
                                                        local_17[2i] = ((_e4070 / _e4103) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4108 = select(3i, 2i, _e4072);
                                                    phi_28529_ = 0f;
                                                    phi_28526_ = 0i;
                                                    loop {
                                                        let _e4110 = phi_28529_;
                                                        let _e4112 = phi_28526_;
                                                        local_67 = _e4110;
                                                        if (_e4112 < _e4108) {
                                                            phi_28535_ = _e4110;
                                                            phi_28532_ = 0i;
                                                            loop {
                                                                let _e4115 = phi_28535_;
                                                                let _e4117 = phi_28532_;
                                                                local_115 = _e4115;
                                                                if (_e4117 < _e4108) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4121 = local_17[_e4117][0u];
                                                                    let _e4124 = local_17[_e4112][1u];
                                                                    let _e4130 = clamp((_e3976 * ((_e4069 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4121, _e4124))), _e3985.xy, _e3985.zw);
                                                                    let _e4133 = local_16[_e4117][0u];
                                                                    let _e4136 = local_16[_e4112][1u];
                                                                    let _e4142 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4130.x, _e4130.y, _e3941.z).xy, _e3941.z);
                                                                    phi_28535_ = (_e4115 + ((_e4133 * _e4136) * _e4142));
                                                                    phi_28532_ = (_e4117 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9773 = local_115;
                                                            phi_28529_ = _e9773;
                                                            phi_28526_ = (_e4112 + 1i);
                                                        }
                                                    }
                                                    let _e4148 = local_67;
                                                    phi_28536_ = (_e4148 * select(0.0069444445f, 0.0625f, _e4072));
                                                    break;
                                                }
                                            }
                                            let _e4151 = phi_28536_;
                                            phi_28540_ = _e4151;
                                            break;
                                        }
                                    }
                                    let _e4153 = phi_28540_;
                                    phi_28542_ = _e4153;
                                    break;
                                }
                                let _e4154 = (_e3863 - _e3903);
                                let _e4157 = global.member_21[3u];
                                if (_e4154 >= u32(_e4157)) {
                                    phi_28542_ = 1f;
                                    break;
                                }
                                let _e4162 = global.member_27[_e4154];
                                let _e4165 = global.member_28[_e4154];
                                let _e4167 = _e4162.xyz;
                                let _e4170 = (_e4162.w * length((_e1308 - _e4167)));
                                let _e4173 = global.member_25[0u];
                                let _e4179 = global.member_25[1u];
                                let _e4183 = (((_e1308 + (_e1315 * (_e4170 * _e4173))) + (_e3877 * (_e4170 * _e4179))) - _e4167);
                                let _e4184 = abs(_e4183);
                                let _e4187 = (_e4184.x >= _e4184.y);
                                phi_13270_ = _e4187;
                                if _e4187 {
                                    phi_13270_ = (_e4184.x >= _e4184.z);
                                }
                                let _e4191 = phi_13270_;
                                if _e4191 {
                                    phi_28508_ = select(1i, 0i, (_e4183.x > 0f));
                                    phi_28506_ = _e4184.x;
                                } else {
                                    let _e4196 = (_e4184.y >= _e4184.z);
                                    if _e4196 {
                                        phi_28509_ = select(3i, 2i, (_e4183.y > 0f));
                                    } else {
                                        phi_28509_ = select(5i, 4i, (_e4183.z > 0f));
                                    }
                                    let _e4204 = phi_28509_;
                                    phi_28508_ = _e4204;
                                    phi_28506_ = select(_e4184.z, _e4184.y, _e4196);
                                }
                                let _e4207 = phi_28508_;
                                let _e4209 = phi_28506_;
                                if (_e4209 <= 0f) {
                                    phi_28542_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4212 = local_18[_e4207];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4215 = local_19[_e4207];
                                let _e4220 = global.member_24[2u];
                                let _e4223 = (vec2<f32>(dot(_e4183, _e4212), dot(_e4183, _e4215)) / vec2((_e4209 * _e4220)));
                                let _e4227 = (_e4165.z + (_e4165.w / _e4209));
                                if (_e4227 > 1f) {
                                    phi_28542_ = 1f;
                                    break;
                                }
                                let _e4242 = global.member_24;
                                let _e4243 = _e4242.xy;
                                let _e4245 = (_e4165.xy + (vec2<f32>(f32((_e4207 - (i32(floor((f32(_e4207) / f32(3i)))) * 3i))), f32((_e4207 / 3i))) * _e4243));
                                let _e4255 = global.member_25[3u];
                                let _e4257 = (_e4245 + (vec2<f32>((0.5f + (0.5f * _e4223.x)), (0.5f - (0.5f * _e4223.y))) * _e4243));
                                let _e4259 = global.member_22;
                                let _e4260 = _e4259.xy;
                                let _e4261 = (_e4260 * 0.5f);
                                let _e4262 = (_e4245 + _e4261);
                                let _e4264 = ((_e4245 + _e4243) - _e4261);
                                let _e4269 = vec4<f32>(_e4262.x, _e4262.y, _e4264.x, _e4264.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4273 = global.member_25[2u];
                                        let _e4274 = i32(_e4273);
                                        if (_e4274 > 0i) {
                                            let _e4279 = global.member_10[3u];
                                            let _e4287 = (fract((52.982918f * fract(dot((_e3794 + vec2((5.588238f * _e4279))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28525_ = vec2<f32>(cos(_e4287), sin(_e4287));
                                            phi_28523_ = 0f;
                                            phi_28522_ = 0f;
                                            phi_28521_ = 0i;
                                            loop {
                                                let _e4294 = phi_28525_;
                                                let _e4296 = phi_28523_;
                                                let _e4298 = phi_28522_;
                                                let _e4300 = phi_28521_;
                                                local_68 = _e4298;
                                                local_69 = _e4296;
                                                if (_e4300 < _e4274) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4304 = ((f32(_e4300) + 0.5f) * (1f / f32(_e4274)));
                                                    let _e4308 = (1f - (0.5f * _e4304));
                                                    let _e4313 = clamp((_e4257 + ((_e4294 * sqrt(_e4304)) * (_e4260 * _e4255))), _e4269.xy, _e4269.zw);
                                                    let _e4318 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4313.x, _e4313.y, _e4227).xy, _e4227);
                                                    phi_28525_ = vec2<f32>(((_e4294.x * -0.7373688f) - (_e4294.y * 0.6754903f)), ((_e4294.x * 0.6754903f) + (_e4294.y * -0.7373688f)));
                                                    phi_28523_ = (_e4296 + _e4308);
                                                    phi_28522_ = (_e4298 + (_e4308 * _e4318));
                                                    phi_28521_ = (_e4300 + 1i);
                                                }
                                            }
                                            let _e4333 = local_68;
                                            let _e4335 = local_69;
                                            phi_28524_ = (_e4333 / _e4335);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4340 = global.member_22[2u];
                                                let _e4341 = i32(_e4340);
                                                if (_e4341 <= 0i) {
                                                    let _e4345 = clamp(_e4257, _e4269.xy, _e4269.zw);
                                                    let _e4350 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4345.x, _e4345.y, _e4227).xy, _e4227);
                                                    phi_28520_ = _e4350;
                                                    break;
                                                }
                                                let _e4352 = ((_e4257 / _e4260) + vec2<f32>(0.5f, 0.5f));
                                                let _e4353 = floor(_e4352);
                                                let _e4354 = (_e4352 - _e4353);
                                                let _e4356 = (_e4341 == 1i);
                                                if _e4356 {
                                                    let _e4357 = (_e4354 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4357);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4357);
                                                    let _e4363 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4354) / _e4363) - vec2<f32>(1f, 1f));
                                                    let _e4367 = local_14[1i];
                                                    local_15[1i] = ((_e4354 / _e4367) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4371 = (_e4354 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4371);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4371);
                                                    let _e4379 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4354 * 2f)) / _e4379) - vec2<f32>(2f, 2f));
                                                    let _e4384 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4354) / _e4384);
                                                    let _e4387 = local_14[2i];
                                                    local_15[2i] = ((_e4354 / _e4387) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4392 = select(3i, 2i, _e4356);
                                                phi_28513_ = 0f;
                                                phi_28510_ = 0i;
                                                loop {
                                                    let _e4394 = phi_28513_;
                                                    let _e4396 = phi_28510_;
                                                    local_70 = _e4394;
                                                    if (_e4396 < _e4392) {
                                                        phi_28519_ = _e4394;
                                                        phi_28516_ = 0i;
                                                        loop {
                                                            let _e4399 = phi_28519_;
                                                            let _e4401 = phi_28516_;
                                                            local_116 = _e4399;
                                                            if (_e4401 < _e4392) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4405 = local_15[_e4401][0u];
                                                                let _e4408 = local_15[_e4396][1u];
                                                                let _e4414 = clamp((_e4260 * ((_e4353 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4405, _e4408))), _e4269.xy, _e4269.zw);
                                                                let _e4417 = local_14[_e4401][0u];
                                                                let _e4420 = local_14[_e4396][1u];
                                                                let _e4426 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4414.x, _e4414.y, _e4227).xy, _e4227);
                                                                phi_28519_ = (_e4399 + ((_e4417 * _e4420) * _e4426));
                                                                phi_28516_ = (_e4401 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9792 = local_116;
                                                        phi_28513_ = _e9792;
                                                        phi_28510_ = (_e4396 + 1i);
                                                    }
                                                }
                                                let _e4432 = local_70;
                                                phi_28520_ = (_e4432 * select(0.0069444445f, 0.0625f, _e4356));
                                                break;
                                            }
                                        }
                                        let _e4435 = phi_28520_;
                                        phi_28524_ = _e4435;
                                        break;
                                    }
                                }
                                let _e4437 = phi_28524_;
                                phi_28542_ = _e4437;
                                break;
                            }
                        }
                        let _e4439 = phi_28542_;
                        phi_28605_ = (_e3898 * _e4439);
                    }
                    let _e4442 = phi_28605_;
                    let _e4443 = dot(_e1300, _e3877);
                    local_114 = (_e3845 + (((_e2095 * max(_e4443, 0f)) * _e4442) + (_e4442 * ((pow(max(dot(_e1300, normalize((_e3877 + _e1310))), 0f), _e2198) * _e2202) * step(0f, _e4443)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9759 = local_114;
                    phi_28331_ = _e9759;
                    phi_28327_ = (_e3847 + bitcast<u32>(1i));
                }
            }
            let _e9803 = local_117;
            phi_28329_ = _e9803;
        }
        let _e4461 = phi_28329_;
        phi_28328_ = _e4461;
    } else {
        if _e329 {
            phi_27019_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e479.x > 0f) {
                let _e4466 = textureSampleGrad(global_32, global_8, _e477, _e475.xy, _e475.zw);
                phi_27019_ = (_e4466 * _e479.x);
            }
            let _e4469 = phi_27019_;
            phi_27033_ = _e4469;
            if (_e479.y > 0f) {
                let _e4474 = textureSampleGrad(global_32, global_8, _e473, _e471.xy, _e471.zw);
                phi_27033_ = (_e4469 + (_e4474 * _e479.y));
            }
            let _e4478 = phi_27033_;
            phi_27034_ = _e4478;
            if (_e479.z > 0f) {
                let _e4483 = textureSampleGrad(global_32, global_8, _e469, _e467.xy, _e467.zw);
                phi_27034_ = (_e4478 + (_e4483 * _e479.z));
            }
            let _e4487 = phi_27034_;
            phi_27035_ = _e4487;
        } else {
            let _e4488 = textureSample(global_32, global_8, _e325);
            phi_27035_ = _e4488;
        }
        let _e4490 = phi_27035_;
        let _e4493 = global_11.member_4[0u];
        let _e4497 = global_33[1u];
        let _e4499 = clamp(((_e4493 * _e4490.z) * _e4497), 0f, 1f);
        let _e4502 = global_11.member_4[1u];
        let _e4506 = global_33[0u];
        let _e4508 = clamp(((_e4502 * _e4490.y) * _e4506), 0.045f, 1f);
        phi_27202_ = _e4499;
        phi_27184_ = _e4508;
        if (_e926 > 0f) {
            phi_27202_ = mix(_e4499, _e924.y, _e926);
            phi_27184_ = mix(_e4508, max(_e924.x, 0.045f), _e926);
        }
        let _e4516 = phi_27202_;
        let _e4518 = phi_27184_;
        let _e4519 = (_e4518 * _e4518);
        let _e4521 = (_e2095 * (1f - _e4516));
        let _e4523 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2095, vec3(_e4516));
        let _e4524 = (_e1291 > 0f);
        phi_27229_ = _e1300;
        if _e4524 {
            let _e4525 = dpdx(_e1308);
            let _e4526 = dpdy(_e1308);
            let _e4527 = cross(_e4525, _e4526);
            phi_27230_ = _e1300;
            if (dot(_e4527, _e4527) > 0.00000000000000000001f) {
                phi_27230_ = normalize(((normalize(_e4527) * select(1f, -1f, (dot(_e4527, _e1310) < 0f))) + (_e1300 - _e930)));
            }
            let _e4539 = phi_27230_;
            phi_27229_ = _e4539;
        }
        let _e4541 = phi_27229_;
        let _e4543 = max(dot(_e4541, _e1310), 0.0001f);
        let _e4546 = dot(_e4541, _e1304);
        let _e4547 = clamp(_e4546, 0f, 1f);
        let _e4549 = clamp(dot(_e4541, _e1312), 0f, 1f);
        let _e4551 = clamp(dot(_e1310, _e1312), 0f, 1f);
        phi_27234_ = _e4543;
        phi_27233_ = _e4551;
        if _e4524 {
            phi_27234_ = max(_e4543, 0.5f);
            phi_27233_ = max(_e4551, 0.5f);
        }
        let _e4555 = phi_27234_;
        let _e4557 = phi_27233_;
        let _e4560 = (vec3<f32>(1f, 1f, 1f) - _e4523);
        let _e4562 = (_e4523 + (_e4560 * pow((1f - _e4557), 5f)));
        let _e4563 = (_e4519 * _e4519);
        let _e4565 = (_e4563 - 1f);
        let _e4567 = (((_e4549 * _e4549) * _e4565) + 1f);
        let _e4572 = (1f - _e4563);
        let _e4575 = sqrt((((_e4555 * _e4555) * _e4572) + _e4563));
        let _e4594 = ((((((vec3<f32>(1f, 1f, 1f) - _e4562) * _e4521) * clamp(dot(_e1300, _e1304), 0f, 1f)) + (((_e4562 * ((_e4563 / ((3.1415927f * _e4567) * _e4567)) * (0.5f / max(((_e4547 * _e4575) + (_e4555 * sqrt((((_e4547 * _e4547) * _e4572) + _e4563)))), 0.00001f)))) * 3.1415927f) * _e4547)) * _e2102) * _e2093);
        phi_27362_ = _e4594;
        if _e4524 {
            phi_27362_ = (_e4594 + (((((_e4521 * _e2102) * _e2093) * _e1291) * clamp(-(_e4546), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1310), _e1304), 0f, 1f), 3f)))));
        }
        let _e4610 = phi_27362_;
        let _e4613 = global.member_29[0u];
        let _e4614 = (_e4613 > 0.5f);
        if _e4614 {
            let _e4619 = textureSample(global_9, global_10, (((vec2<f32>(_e4555, _e4518) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4622 = global.member_29;
            let _e4629 = ((_e4622.z * _e1300.x) - (_e4622.w * _e1300.z));
            let _e4633 = ((_e4622.w * _e1300.x) + (_e4622.z * _e1300.z));
            let _e4637 = (1.092548f * _e4629);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1300.y), (0.488603f * _e4633), (0.488603f * _e4629), (_e4637 * _e1300.y), ((1.092548f * _e1300.y) * _e4633), (0.315392f * (((3f * _e4633) * _e4633) - 1f)), (_e4637 * _e4633), (0.546274f * ((_e4629 * _e4629) - (_e1300.y * _e1300.y))));
            phi_27266_ = vec3<f32>(0f, 0f, 0f);
            phi_27265_ = 0i;
            loop {
                let _e4652 = phi_27266_;
                let _e4654 = phi_27265_;
                local_71 = _e4652;
                if (_e4654 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4658 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e4654, 0i)), 0i);
                    let _e4661 = local_13[_e4654];
                    phi_27266_ = (_e4652 + (_e4658.xyz * _e4661));
                    phi_27265_ = (_e4654 + 1i);
                }
            }
            let _e4666 = local_71;
            let _e4670 = global.member_29[1u];
            let _e4673 = reflect(-(_e1310), _e4541);
            let _e4690 = vec2<f32>(((atan2(((_e4622.z * _e4673.x) - (_e4622.w * _e4673.z)), -(((_e4622.w * _e4673.x) + (_e4622.z * _e4673.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4673.y, -1f, 1f)) * 0.31830987f));
            let _e4691 = (_e4518 * 5f);
            let _e4693 = min(i32(_e4691), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4695 = local_11[_e4693];
            let _e4699 = ((_e4690 * vec2<f32>(_e4695.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4700 = floor(_e4699);
            let _e4701 = (_e4699 - _e4700);
            let _e4703 = i32(_e4700.x);
            let _e4705 = i32(_e4700.y);
            phi_27269_ = _e4703;
            if (_e4703 < 0i) {
                phi_27269_ = (_e4703 + _e4695.z);
            }
            let _e4710 = phi_27269_;
            phi_27270_ = _e4710;
            if (_e4710 >= _e4695.z) {
                phi_27270_ = (_e4710 - _e4695.z);
            }
            let _e4715 = phi_27270_;
            let _e4716 = (_e4715 + 1i);
            let _e4718 = select(_e4716, 0i, (_e4716 == _e4695.z));
            let _e4722 = min((_e4705 + 1i), (_e4695.w - 1i));
            let _e4723 = max(_e4705, 0i);
            let _e4724 = _e4695.xy;
            let _e4727 = textureLoad(global_7, (_e4724 + vec2<i32>(_e4715, _e4723)), 0i);
            let _e4731 = textureLoad(global_7, (_e4724 + vec2<i32>(_e4718, _e4723)), 0i);
            let _e4735 = textureLoad(global_7, (_e4724 + vec2<i32>(_e4715, _e4722)), 0i);
            let _e4739 = textureLoad(global_7, (_e4724 + vec2<i32>(_e4718, _e4722)), 0i);
            let _e4742 = vec3(_e4701.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4750 = local_12[(_e4693 + 1i)];
            let _e4754 = ((_e4690 * vec2<f32>(_e4750.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4755 = floor(_e4754);
            let _e4756 = (_e4754 - _e4755);
            let _e4758 = i32(_e4755.x);
            let _e4760 = i32(_e4755.y);
            phi_27276_ = _e4758;
            if (_e4758 < 0i) {
                phi_27276_ = (_e4758 + _e4750.z);
            }
            let _e4765 = phi_27276_;
            phi_27277_ = _e4765;
            if (_e4765 >= _e4750.z) {
                phi_27277_ = (_e4765 - _e4750.z);
            }
            let _e4770 = phi_27277_;
            let _e4771 = (_e4770 + 1i);
            let _e4773 = select(_e4771, 0i, (_e4771 == _e4750.z));
            let _e4777 = min((_e4760 + 1i), (_e4750.w - 1i));
            let _e4778 = max(_e4760, 0i);
            let _e4779 = _e4750.xy;
            let _e4782 = textureLoad(global_7, (_e4779 + vec2<i32>(_e4770, _e4778)), 0i);
            let _e4786 = textureLoad(global_7, (_e4779 + vec2<i32>(_e4773, _e4778)), 0i);
            let _e4790 = textureLoad(global_7, (_e4779 + vec2<i32>(_e4770, _e4777)), 0i);
            let _e4794 = textureLoad(global_7, (_e4779 + vec2<i32>(_e4773, _e4777)), 0i);
            let _e4797 = vec3(_e4756.x);
            phi_27320_ = (max(_e4666, vec3<f32>(0f, 0f, 0f)) * _e4670);
            phi_27308_ = _e4619.xy;
            phi_27284_ = (mix(mix(mix(_e4727.xyz, _e4731.xyz, _e4742), mix(_e4735.xyz, _e4739.xyz, _e4742), vec3(_e4701.y)), mix(mix(_e4782.xyz, _e4786.xyz, _e4797), mix(_e4790.xyz, _e4794.xyz, _e4797), vec3(_e4756.y)), vec3((_e4691 - f32(_e4693)))) * _e4670);
        } else {
            let _e4809 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4518) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4822 = global.member_9;
            let _e4823 = _e4822.xyz;
            let _e4825 = global.member_8;
            let _e4826 = _e4825.xyz;
            let _e4834 = global.member_8[3u];
            let _e4835 = (mix(_e4823, _e4826, vec3(((_e1300.y * 0.5f) + 0.5f))) * _e4834);
            phi_27320_ = _e4835;
            phi_27308_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4809.x * _e4809.x), exp2((-9.28f * _e4555))) * _e4809.x) + _e4809.y)) + _e4809.zw);
            phi_27284_ = mix((mix(_e4823, _e4826, vec3(((reflect(-(_e1310), _e4541).y * 0.5f) + 0.5f))) * _e4834), _e4835, vec3(_e4518));
        }
        let _e4847 = phi_27320_;
        let _e4849 = phi_27308_;
        let _e4851 = phi_27284_;
        phi_5932_ = _e2103;
        if _e2103 {
            let _e4854 = global.member_33[2u];
            phi_5932_ = (_e4854 > 0.5f);
        }
        let _e4857 = phi_5932_;
        phi_27329_ = _e4851;
        if _e4857 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4860 = global.member_31;
                    let _e4861 = _e4860.xyz;
                    let _e4864 = global.member_33[0u];
                    let _e4869 = global.member_31[3u];
                    let _e4878 = global.member_32[1u];
                    let _e4884 = global.member_32[0u];
                    let _e4887 = (((_e4884 * (1f - smoothstep((_e4864 * 0.5f), _e4864, abs((dot(_e4861, _e1308) - _e4869))))) * smoothstep(0.5f, 0.9f, dot(_e1315, _e4861))) * (1f - smoothstep((_e4878 * 0.5f), _e4878, _e4518)));
                    if (_e4887 <= 0f) {
                        phi_27305_ = _e4851;
                        break;
                    }
                    let _e4894 = global.member_32[3u];
                    let _e4896 = (_e1308 + ((_e1300 - (_e4861 * dot(_e1300, _e4861))) * _e4894));
                    let _e4898 = global.member_30;
                    let _e4903 = (_e4898 * vec4<f32>(_e4896.x, _e4896.y, _e4896.z, 1f));
                    let _e4915 = global.member_32[2u];
                    phi_27304_ = 0f;
                    phi_27303_ = vec3<f32>(0f, 0f, 0f);
                    phi_27302_ = 0i;
                    loop {
                        let _e4918 = phi_27304_;
                        let _e4920 = phi_27303_;
                        let _e4922 = phi_27302_;
                        local_72 = _e4920;
                        local_73 = _e4918;
                        if (_e4922 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4924 = f32(_e4922);
                            let _e4929 = (_e4924 * 2.3999631f);
                            let _e4933 = global.member_33[1u];
                            let _e4938 = ((((vec2<f32>(_e4903.x, -(_e4903.y)) / vec2(_e4903.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4929) * _e4933), sin(_e4929)) * (sqrt(((_e4924 + 0.5f) * 0.083333336f)) * (_e4915 * _e4518))));
                            let _e4940 = min(_e4938, (vec2<f32>(1f, 1f) - _e4938));
                            let _e4944 = smoothstep(0f, 0.04f, min(_e4940.x, _e4940.y));
                            let _e4946 = textureSampleLevel(global_25, global_8, clamp(_e4938, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4947 = _e4946.xyz;
                            phi_27304_ = (_e4918 + (_e4946.w * _e4944));
                            phi_27303_ = (_e4920 + ((_e4947 / (vec3<f32>(1f, 1f, 1f) - min(_e4947, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4944));
                            phi_27302_ = (_e4922 + 1i);
                        }
                    }
                    let _e4958 = local_72;
                    let _e4961 = local_73;
                    phi_27305_ = mix(_e4851, ((_e4958 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4851 * (1f - (_e4961 * 0.083333336f)))), vec3(_e4887));
                    break;
                }
            }
            let _e4969 = phi_27305_;
            phi_27329_ = _e4969;
        }
        let _e4971 = phi_27329_;
        let _e4976 = ((_e4523 * _e4849.x) + vec3(_e4849.y));
        let _e4978 = ((vec3<f32>(1f, 1f, 1f) - _e4976) * _e4521);
        let _e4983 = (_e4610 + (((_e4978 * _e4847) + (_e4976 * _e4971)) * _e2189));
        let _e4986 = global.member_34[0u];
        let _e4989 = global.member_34[1u];
        phi_27912_ = _e4983;
        phi_27857_ = _e4971;
        phi_27804_ = _e4847;
        if ((_e4986 + _e4989) > 0.5f) {
            if (_e4989 > 0.5f) {
                phi_27369_ = _e4847;
                phi_27368_ = 0i;
                loop {
                    let _e4996 = phi_27369_;
                    let _e4998 = phi_27368_;
                    local_118 = _e4996;
                    if (_e4998 < i32(_e4989)) {
                        let _e5001 = (8i * (i32(_e4986) + _e4998));
                        let _e5005 = global_6.member[(_e5001 + 3i)];
                        let _e5006 = bitcast<vec4<f32>>(_e5005);
                        let _e5009 = global_6.member[_e5001];
                        let _e5010 = bitcast<vec4<f32>>(_e5009);
                        let _e5014 = global_6.member[(_e5001 + 1i)];
                        let _e5015 = bitcast<vec4<f32>>(_e5014);
                        let _e5019 = global_6.member[(_e5001 + 2i)];
                        let _e5020 = bitcast<vec4<f32>>(_e5019);
                        let _e5021 = _e5010.xyz;
                        let _e5025 = _e5015.xyz;
                        let _e5029 = _e5020.xyz;
                        let _e5033 = vec3<f32>((dot(_e5021, _e1308) + _e5010.w), (dot(_e5025, _e1308) + _e5015.w), (dot(_e5029, _e1308) + _e5020.w));
                        let _e5034 = _e5006.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5038 = (_e5034 - abs(_e5033));
                                let _e5043 = min(_e5038.x, min(_e5038.y, _e5038.z));
                                if (_e5043 <= 0f) {
                                    phi_28151_ = 0f;
                                    break;
                                }
                                if (_e5006.w <= 0f) {
                                    phi_28151_ = 1f;
                                    break;
                                }
                                let _e5047 = min((_e5043 / _e5006.w), 1f);
                                phi_28151_ = ((_e5047 * _e5047) * (3f - (2f * _e5047)));
                                break;
                            }
                        }
                        let _e5053 = phi_28151_;
                        if (_e5053 <= 0f) {
                            phi_28668_ = _e4996;
                            continue;
                        }
                        let _e5058 = global_6.member[(_e5001 + 4i)];
                        let _e5060 = bitcast<vec4<f32>>(_e5058).xyz;
                        let _e5064 = global_6.member[(_e5001 + 5i)];
                        let _e5065 = bitcast<vec4<f32>>(_e5064);
                        let _e5070 = global_6.member[(_e5001 + 6i)][0u];
                        let _e5071 = bitcast<i32>(_e5070);
                        let _e5072 = dot(_e5021, _e1300);
                        let _e5073 = dot(_e5025, _e1300);
                        let _e5074 = dot(_e5029, _e1300);
                        let _e5075 = vec3<f32>(_e5072, _e5073, _e5074);
                        let _e5081 = ((_e1308 + (_e1300 * _e5065.x)) + (_e1310 * _e5065.y));
                        let _e5096 = clamp(((((vec3<f32>((dot(_e5021, _e5081) + _e5010.w), (dot(_e5025, _e5081) + _e5015.w), (dot(_e5029, _e5081) + _e5020.w)) + _e5034) / max((_e5034 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5060) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5060 - vec3<f32>(1f, 1f, 1f)));
                        let _e5097 = vec3<i32>(_e5060);
                        let _e5101 = min(vec3<i32>(_e5096), max((_e5097 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5103 = (_e5096 - vec3<f32>(_e5101));
                        let _e5104 = (0.488603f * _e5073);
                        let _e5105 = (0.488603f * _e5074);
                        let _e5106 = (0.488603f * _e5072);
                        let _e5107 = (1.092548f * _e5072);
                        let _e5108 = (_e5107 * _e5073);
                        let _e5110 = ((1.092548f * _e5073) * _e5074);
                        let _e5114 = (0.315392f * (((3f * _e5074) * _e5074) - 1f));
                        let _e5115 = (_e5107 * _e5074);
                        let _e5119 = (0.546274f * ((_e5072 * _e5072) - (_e5073 * _e5073)));
                        let _e5120 = (_e5097 - vec3<i32>(1i, 1i, 1i));
                        let _e5121 = min(_e5101, _e5120);
                        let _e5132 = (_e5071 + ((_e5121.x + (_e5097.x * (_e5121.y + (_e5097.y * _e5121.z)))) * 4i));
                        let _e5133 = (vec3<f32>(1f, 1f, 1f) - _e5103);
                        let _e5140 = ((((((vec3<f32>(_e5121) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5060) * _e5034) * 2f) - _e5034) - _e5033);
                        let _e5146 = (dot((_e5140 * inverseSqrt(max(dot(_e5140, _e5140), 0.0000000001f))), _e5075) + 1f);
                        let _e5149 = (_e5133.x * _e5133.y);
                        let _e5156 = (_e5132 + 3i);
                        let _e5160 = global_6.member[_e5156][1u];
                        let _e5165 = (((_e5149 * _e5133.z) * ((0.25f * (_e5146 * _e5146)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5160).y > 0.5f)));
                        let _e5168 = global_6.member[_e5132];
                        let _e5172 = global_6.member[(_e5132 + 1i)];
                        let _e5176 = global_6.member[(_e5132 + 2i)];
                        let _e5179 = global_6.member[_e5156];
                        let _e5181 = unpack2x16float(_e5168.x);
                        let _e5183 = unpack2x16float(_e5168.y);
                        let _e5185 = unpack2x16float(_e5168.z);
                        let _e5187 = unpack2x16float(_e5168.w);
                        let _e5189 = unpack2x16float(_e5172.x);
                        let _e5191 = unpack2x16float(_e5172.y);
                        let _e5193 = unpack2x16float(_e5172.z);
                        let _e5195 = unpack2x16float(_e5172.w);
                        let _e5197 = unpack2x16float(_e5176.x);
                        let _e5199 = unpack2x16float(_e5176.y);
                        let _e5201 = unpack2x16float(_e5176.z);
                        let _e5203 = unpack2x16float(_e5176.w);
                        let _e5205 = unpack2x16float(_e5179.x);
                        let _e5261 = ((((((((((vec3<f32>(_e5181.x, _e5181.y, _e5183.x) * 0.282095f) + (vec3<f32>(_e5183.y, _e5185.x, _e5185.y) * _e5104)) + (vec3<f32>(_e5187.x, _e5187.y, _e5189.x) * _e5105)) + (vec3<f32>(_e5189.y, _e5191.x, _e5191.y) * _e5106)) + (vec3<f32>(_e5193.x, _e5193.y, _e5195.x) * _e5108)) + (vec3<f32>(_e5195.y, _e5197.x, _e5197.y) * _e5110)) + (vec3<f32>(_e5199.x, _e5199.y, _e5201.x) * _e5114)) + (vec3<f32>(_e5201.y, _e5203.x, _e5203.y) * _e5115)) + (vec3<f32>(_e5205.x, _e5205.y, unpack2x16float(_e5179.y).x) * _e5119)) * _e5165);
                        let _e5267 = min((_e5101 + vec3<i32>(1i, 0i, 0i)), _e5120);
                        let _e5276 = (_e5071 + ((_e5267.x + (_e5097.x * (_e5267.y + (_e5097.y * _e5267.z)))) * 4i));
                        let _e5283 = ((((((vec3<f32>(_e5267) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5060) * _e5034) * 2f) - _e5034) - _e5033);
                        let _e5289 = (dot((_e5283 * inverseSqrt(max(dot(_e5283, _e5283), 0.0000000001f))), _e5075) + 1f);
                        let _e5291 = (_e5103.x * _e5133.y);
                        let _e5297 = (_e5276 + 3i);
                        let _e5301 = global_6.member[_e5297][1u];
                        let _e5306 = (((_e5291 * _e5133.z) * ((0.25f * (_e5289 * _e5289)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5301).y > 0.5f)));
                        let _e5309 = global_6.member[_e5276];
                        let _e5313 = global_6.member[(_e5276 + 1i)];
                        let _e5317 = global_6.member[(_e5276 + 2i)];
                        let _e5320 = global_6.member[_e5297];
                        let _e5322 = unpack2x16float(_e5309.x);
                        let _e5324 = unpack2x16float(_e5309.y);
                        let _e5326 = unpack2x16float(_e5309.z);
                        let _e5328 = unpack2x16float(_e5309.w);
                        let _e5330 = unpack2x16float(_e5313.x);
                        let _e5332 = unpack2x16float(_e5313.y);
                        let _e5334 = unpack2x16float(_e5313.z);
                        let _e5336 = unpack2x16float(_e5313.w);
                        let _e5338 = unpack2x16float(_e5317.x);
                        let _e5340 = unpack2x16float(_e5317.y);
                        let _e5342 = unpack2x16float(_e5317.z);
                        let _e5344 = unpack2x16float(_e5317.w);
                        let _e5346 = unpack2x16float(_e5320.x);
                        let _e5402 = ((((((((((vec3<f32>(_e5322.x, _e5322.y, _e5324.x) * 0.282095f) + (vec3<f32>(_e5324.y, _e5326.x, _e5326.y) * _e5104)) + (vec3<f32>(_e5328.x, _e5328.y, _e5330.x) * _e5105)) + (vec3<f32>(_e5330.y, _e5332.x, _e5332.y) * _e5106)) + (vec3<f32>(_e5334.x, _e5334.y, _e5336.x) * _e5108)) + (vec3<f32>(_e5336.y, _e5338.x, _e5338.y) * _e5110)) + (vec3<f32>(_e5340.x, _e5340.y, _e5342.x) * _e5114)) + (vec3<f32>(_e5342.y, _e5344.x, _e5344.y) * _e5115)) + (vec3<f32>(_e5346.x, _e5346.y, unpack2x16float(_e5320.y).x) * _e5119)) * _e5306);
                        let _e5409 = min((_e5101 + vec3<i32>(0i, 1i, 0i)), _e5120);
                        let _e5418 = (_e5071 + ((_e5409.x + (_e5097.x * (_e5409.y + (_e5097.y * _e5409.z)))) * 4i));
                        let _e5425 = ((((((vec3<f32>(_e5409) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5060) * _e5034) * 2f) - _e5034) - _e5033);
                        let _e5431 = (dot((_e5425 * inverseSqrt(max(dot(_e5425, _e5425), 0.0000000001f))), _e5075) + 1f);
                        let _e5433 = (_e5133.x * _e5103.y);
                        let _e5439 = (_e5418 + 3i);
                        let _e5443 = global_6.member[_e5439][1u];
                        let _e5448 = (((_e5433 * _e5133.z) * ((0.25f * (_e5431 * _e5431)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5443).y > 0.5f)));
                        let _e5451 = global_6.member[_e5418];
                        let _e5455 = global_6.member[(_e5418 + 1i)];
                        let _e5459 = global_6.member[(_e5418 + 2i)];
                        let _e5462 = global_6.member[_e5439];
                        let _e5464 = unpack2x16float(_e5451.x);
                        let _e5466 = unpack2x16float(_e5451.y);
                        let _e5468 = unpack2x16float(_e5451.z);
                        let _e5470 = unpack2x16float(_e5451.w);
                        let _e5472 = unpack2x16float(_e5455.x);
                        let _e5474 = unpack2x16float(_e5455.y);
                        let _e5476 = unpack2x16float(_e5455.z);
                        let _e5478 = unpack2x16float(_e5455.w);
                        let _e5480 = unpack2x16float(_e5459.x);
                        let _e5482 = unpack2x16float(_e5459.y);
                        let _e5484 = unpack2x16float(_e5459.z);
                        let _e5486 = unpack2x16float(_e5459.w);
                        let _e5488 = unpack2x16float(_e5462.x);
                        let _e5544 = ((((((((((vec3<f32>(_e5464.x, _e5464.y, _e5466.x) * 0.282095f) + (vec3<f32>(_e5466.y, _e5468.x, _e5468.y) * _e5104)) + (vec3<f32>(_e5470.x, _e5470.y, _e5472.x) * _e5105)) + (vec3<f32>(_e5472.y, _e5474.x, _e5474.y) * _e5106)) + (vec3<f32>(_e5476.x, _e5476.y, _e5478.x) * _e5108)) + (vec3<f32>(_e5478.y, _e5480.x, _e5480.y) * _e5110)) + (vec3<f32>(_e5482.x, _e5482.y, _e5484.x) * _e5114)) + (vec3<f32>(_e5484.y, _e5486.x, _e5486.y) * _e5115)) + (vec3<f32>(_e5488.x, _e5488.y, unpack2x16float(_e5462.y).x) * _e5119)) * _e5448);
                        let _e5551 = min((_e5101 + vec3<i32>(1i, 1i, 0i)), _e5120);
                        let _e5560 = (_e5071 + ((_e5551.x + (_e5097.x * (_e5551.y + (_e5097.y * _e5551.z)))) * 4i));
                        let _e5567 = ((((((vec3<f32>(_e5551) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5060) * _e5034) * 2f) - _e5034) - _e5033);
                        let _e5573 = (dot((_e5567 * inverseSqrt(max(dot(_e5567, _e5567), 0.0000000001f))), _e5075) + 1f);
                        let _e5574 = (_e5103.x * _e5103.y);
                        let _e5580 = (_e5560 + 3i);
                        let _e5584 = global_6.member[_e5580][1u];
                        let _e5589 = (((_e5574 * _e5133.z) * ((0.25f * (_e5573 * _e5573)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5584).y > 0.5f)));
                        let _e5592 = global_6.member[_e5560];
                        let _e5596 = global_6.member[(_e5560 + 1i)];
                        let _e5600 = global_6.member[(_e5560 + 2i)];
                        let _e5603 = global_6.member[_e5580];
                        let _e5605 = unpack2x16float(_e5592.x);
                        let _e5607 = unpack2x16float(_e5592.y);
                        let _e5609 = unpack2x16float(_e5592.z);
                        let _e5611 = unpack2x16float(_e5592.w);
                        let _e5613 = unpack2x16float(_e5596.x);
                        let _e5615 = unpack2x16float(_e5596.y);
                        let _e5617 = unpack2x16float(_e5596.z);
                        let _e5619 = unpack2x16float(_e5596.w);
                        let _e5621 = unpack2x16float(_e5600.x);
                        let _e5623 = unpack2x16float(_e5600.y);
                        let _e5625 = unpack2x16float(_e5600.z);
                        let _e5627 = unpack2x16float(_e5600.w);
                        let _e5629 = unpack2x16float(_e5603.x);
                        let _e5685 = ((((((((((vec3<f32>(_e5605.x, _e5605.y, _e5607.x) * 0.282095f) + (vec3<f32>(_e5607.y, _e5609.x, _e5609.y) * _e5104)) + (vec3<f32>(_e5611.x, _e5611.y, _e5613.x) * _e5105)) + (vec3<f32>(_e5613.y, _e5615.x, _e5615.y) * _e5106)) + (vec3<f32>(_e5617.x, _e5617.y, _e5619.x) * _e5108)) + (vec3<f32>(_e5619.y, _e5621.x, _e5621.y) * _e5110)) + (vec3<f32>(_e5623.x, _e5623.y, _e5625.x) * _e5114)) + (vec3<f32>(_e5625.y, _e5627.x, _e5627.y) * _e5115)) + (vec3<f32>(_e5629.x, _e5629.y, unpack2x16float(_e5603.y).x) * _e5119)) * _e5589);
                        let _e5692 = min((_e5101 + vec3<i32>(0i, 0i, 1i)), _e5120);
                        let _e5701 = (_e5071 + ((_e5692.x + (_e5097.x * (_e5692.y + (_e5097.y * _e5692.z)))) * 4i));
                        let _e5708 = ((((((vec3<f32>(_e5692) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5060) * _e5034) * 2f) - _e5034) - _e5033);
                        let _e5714 = (dot((_e5708 * inverseSqrt(max(dot(_e5708, _e5708), 0.0000000001f))), _e5075) + 1f);
                        let _e5721 = (_e5701 + 3i);
                        let _e5725 = global_6.member[_e5721][1u];
                        let _e5730 = (((_e5149 * _e5103.z) * ((0.25f * (_e5714 * _e5714)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5725).y > 0.5f)));
                        let _e5733 = global_6.member[_e5701];
                        let _e5737 = global_6.member[(_e5701 + 1i)];
                        let _e5741 = global_6.member[(_e5701 + 2i)];
                        let _e5744 = global_6.member[_e5721];
                        let _e5746 = unpack2x16float(_e5733.x);
                        let _e5748 = unpack2x16float(_e5733.y);
                        let _e5750 = unpack2x16float(_e5733.z);
                        let _e5752 = unpack2x16float(_e5733.w);
                        let _e5754 = unpack2x16float(_e5737.x);
                        let _e5756 = unpack2x16float(_e5737.y);
                        let _e5758 = unpack2x16float(_e5737.z);
                        let _e5760 = unpack2x16float(_e5737.w);
                        let _e5762 = unpack2x16float(_e5741.x);
                        let _e5764 = unpack2x16float(_e5741.y);
                        let _e5766 = unpack2x16float(_e5741.z);
                        let _e5768 = unpack2x16float(_e5741.w);
                        let _e5770 = unpack2x16float(_e5744.x);
                        let _e5826 = ((((((((((vec3<f32>(_e5746.x, _e5746.y, _e5748.x) * 0.282095f) + (vec3<f32>(_e5748.y, _e5750.x, _e5750.y) * _e5104)) + (vec3<f32>(_e5752.x, _e5752.y, _e5754.x) * _e5105)) + (vec3<f32>(_e5754.y, _e5756.x, _e5756.y) * _e5106)) + (vec3<f32>(_e5758.x, _e5758.y, _e5760.x) * _e5108)) + (vec3<f32>(_e5760.y, _e5762.x, _e5762.y) * _e5110)) + (vec3<f32>(_e5764.x, _e5764.y, _e5766.x) * _e5114)) + (vec3<f32>(_e5766.y, _e5768.x, _e5768.y) * _e5115)) + (vec3<f32>(_e5770.x, _e5770.y, unpack2x16float(_e5744.y).x) * _e5119)) * _e5730);
                        let _e5833 = min((_e5101 + vec3<i32>(1i, 0i, 1i)), _e5120);
                        let _e5842 = (_e5071 + ((_e5833.x + (_e5097.x * (_e5833.y + (_e5097.y * _e5833.z)))) * 4i));
                        let _e5849 = ((((((vec3<f32>(_e5833) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5060) * _e5034) * 2f) - _e5034) - _e5033);
                        let _e5855 = (dot((_e5849 * inverseSqrt(max(dot(_e5849, _e5849), 0.0000000001f))), _e5075) + 1f);
                        let _e5861 = (_e5842 + 3i);
                        let _e5865 = global_6.member[_e5861][1u];
                        let _e5870 = (((_e5291 * _e5103.z) * ((0.25f * (_e5855 * _e5855)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5865).y > 0.5f)));
                        let _e5873 = global_6.member[_e5842];
                        let _e5877 = global_6.member[(_e5842 + 1i)];
                        let _e5881 = global_6.member[(_e5842 + 2i)];
                        let _e5884 = global_6.member[_e5861];
                        let _e5886 = unpack2x16float(_e5873.x);
                        let _e5888 = unpack2x16float(_e5873.y);
                        let _e5890 = unpack2x16float(_e5873.z);
                        let _e5892 = unpack2x16float(_e5873.w);
                        let _e5894 = unpack2x16float(_e5877.x);
                        let _e5896 = unpack2x16float(_e5877.y);
                        let _e5898 = unpack2x16float(_e5877.z);
                        let _e5900 = unpack2x16float(_e5877.w);
                        let _e5902 = unpack2x16float(_e5881.x);
                        let _e5904 = unpack2x16float(_e5881.y);
                        let _e5906 = unpack2x16float(_e5881.z);
                        let _e5908 = unpack2x16float(_e5881.w);
                        let _e5910 = unpack2x16float(_e5884.x);
                        let _e5966 = ((((((((((vec3<f32>(_e5886.x, _e5886.y, _e5888.x) * 0.282095f) + (vec3<f32>(_e5888.y, _e5890.x, _e5890.y) * _e5104)) + (vec3<f32>(_e5892.x, _e5892.y, _e5894.x) * _e5105)) + (vec3<f32>(_e5894.y, _e5896.x, _e5896.y) * _e5106)) + (vec3<f32>(_e5898.x, _e5898.y, _e5900.x) * _e5108)) + (vec3<f32>(_e5900.y, _e5902.x, _e5902.y) * _e5110)) + (vec3<f32>(_e5904.x, _e5904.y, _e5906.x) * _e5114)) + (vec3<f32>(_e5906.y, _e5908.x, _e5908.y) * _e5115)) + (vec3<f32>(_e5910.x, _e5910.y, unpack2x16float(_e5884.y).x) * _e5119)) * _e5870);
                        let _e5973 = min((_e5101 + vec3<i32>(0i, 1i, 1i)), _e5120);
                        let _e5982 = (_e5071 + ((_e5973.x + (_e5097.x * (_e5973.y + (_e5097.y * _e5973.z)))) * 4i));
                        let _e5989 = ((((((vec3<f32>(_e5973) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5060) * _e5034) * 2f) - _e5034) - _e5033);
                        let _e5995 = (dot((_e5989 * inverseSqrt(max(dot(_e5989, _e5989), 0.0000000001f))), _e5075) + 1f);
                        let _e6001 = (_e5982 + 3i);
                        let _e6005 = global_6.member[_e6001][1u];
                        let _e6010 = (((_e5433 * _e5103.z) * ((0.25f * (_e5995 * _e5995)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6005).y > 0.5f)));
                        let _e6013 = global_6.member[_e5982];
                        let _e6017 = global_6.member[(_e5982 + 1i)];
                        let _e6021 = global_6.member[(_e5982 + 2i)];
                        let _e6024 = global_6.member[_e6001];
                        let _e6026 = unpack2x16float(_e6013.x);
                        let _e6028 = unpack2x16float(_e6013.y);
                        let _e6030 = unpack2x16float(_e6013.z);
                        let _e6032 = unpack2x16float(_e6013.w);
                        let _e6034 = unpack2x16float(_e6017.x);
                        let _e6036 = unpack2x16float(_e6017.y);
                        let _e6038 = unpack2x16float(_e6017.z);
                        let _e6040 = unpack2x16float(_e6017.w);
                        let _e6042 = unpack2x16float(_e6021.x);
                        let _e6044 = unpack2x16float(_e6021.y);
                        let _e6046 = unpack2x16float(_e6021.z);
                        let _e6048 = unpack2x16float(_e6021.w);
                        let _e6050 = unpack2x16float(_e6024.x);
                        let _e6106 = ((((((((((vec3<f32>(_e6026.x, _e6026.y, _e6028.x) * 0.282095f) + (vec3<f32>(_e6028.y, _e6030.x, _e6030.y) * _e5104)) + (vec3<f32>(_e6032.x, _e6032.y, _e6034.x) * _e5105)) + (vec3<f32>(_e6034.y, _e6036.x, _e6036.y) * _e5106)) + (vec3<f32>(_e6038.x, _e6038.y, _e6040.x) * _e5108)) + (vec3<f32>(_e6040.y, _e6042.x, _e6042.y) * _e5110)) + (vec3<f32>(_e6044.x, _e6044.y, _e6046.x) * _e5114)) + (vec3<f32>(_e6046.y, _e6048.x, _e6048.y) * _e5115)) + (vec3<f32>(_e6050.x, _e6050.y, unpack2x16float(_e6024.y).x) * _e5119)) * _e6010);
                        let _e6113 = min((_e5101 + vec3<i32>(1i, 1i, 1i)), _e5120);
                        let _e6122 = (_e5071 + ((_e6113.x + (_e5097.x * (_e6113.y + (_e5097.y * _e6113.z)))) * 4i));
                        let _e6129 = ((((((vec3<f32>(_e6113) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5060) * _e5034) * 2f) - _e5034) - _e5033);
                        let _e6135 = (dot((_e6129 * inverseSqrt(max(dot(_e6129, _e6129), 0.0000000001f))), _e5075) + 1f);
                        let _e6141 = (_e6122 + 3i);
                        let _e6145 = global_6.member[_e6141][1u];
                        let _e6150 = (((_e5574 * _e5103.z) * ((0.25f * (_e6135 * _e6135)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6145).y > 0.5f)));
                        let _e6153 = global_6.member[_e6122];
                        let _e6157 = global_6.member[(_e6122 + 1i)];
                        let _e6161 = global_6.member[(_e6122 + 2i)];
                        let _e6164 = global_6.member[_e6141];
                        let _e6166 = unpack2x16float(_e6153.x);
                        let _e6168 = unpack2x16float(_e6153.y);
                        let _e6170 = unpack2x16float(_e6153.z);
                        let _e6172 = unpack2x16float(_e6153.w);
                        let _e6174 = unpack2x16float(_e6157.x);
                        let _e6176 = unpack2x16float(_e6157.y);
                        let _e6178 = unpack2x16float(_e6157.z);
                        let _e6180 = unpack2x16float(_e6157.w);
                        let _e6182 = unpack2x16float(_e6161.x);
                        let _e6184 = unpack2x16float(_e6161.y);
                        let _e6186 = unpack2x16float(_e6161.z);
                        let _e6188 = unpack2x16float(_e6161.w);
                        let _e6190 = unpack2x16float(_e6164.x);
                        let _e6246 = ((((((((((vec3<f32>(_e6166.x, _e6166.y, _e6168.x) * 0.282095f) + (vec3<f32>(_e6168.y, _e6170.x, _e6170.y) * _e5104)) + (vec3<f32>(_e6172.x, _e6172.y, _e6174.x) * _e5105)) + (vec3<f32>(_e6174.y, _e6176.x, _e6176.y) * _e5106)) + (vec3<f32>(_e6178.x, _e6178.y, _e6180.x) * _e5108)) + (vec3<f32>(_e6180.y, _e6182.x, _e6182.y) * _e5110)) + (vec3<f32>(_e6184.x, _e6184.y, _e6186.x) * _e5114)) + (vec3<f32>(_e6186.y, _e6188.x, _e6188.y) * _e5115)) + (vec3<f32>(_e6190.x, _e6190.y, unpack2x16float(_e6164.y).x) * _e5119)) * _e6150);
                        let _e6251 = (((((((vec4<f32>(_e5261.x, _e5261.y, _e5261.z, _e5165) + vec4<f32>(_e5402.x, _e5402.y, _e5402.z, _e5306)) + vec4<f32>(_e5544.x, _e5544.y, _e5544.z, _e5448)) + vec4<f32>(_e5685.x, _e5685.y, _e5685.z, _e5589)) + vec4<f32>(_e5826.x, _e5826.y, _e5826.z, _e5730)) + vec4<f32>(_e5966.x, _e5966.y, _e5966.z, _e5870)) + vec4<f32>(_e6106.x, _e6106.y, _e6106.z, _e6010)) + vec4<f32>(_e6246.x, _e6246.y, _e6246.z, _e6150));
                        phi_28669_ = _e4996;
                        if (_e6251.w > 0.00001f) {
                            phi_28669_ = mix(_e4996, ((max(_e6251.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6251.w)) * _e5065.z), vec3(_e5053));
                        }
                        let _e6263 = phi_28669_;
                        phi_28668_ = _e6263;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6265 = phi_28668_;
                        phi_27369_ = _e6265;
                        phi_27368_ = (_e4998 + 1i);
                    }
                }
                let _e9840 = local_118;
                phi_27370_ = _e9840;
            } else {
                phi_27370_ = _e4847;
            }
            let _e6268 = phi_27370_;
            phi_27598_ = _e4971;
            if (_e4986 > 0.5f) {
                if _e4614 {
                    let _e6271 = reflect(-(_e1310), _e4541);
                    let _e6273 = global.member_29;
                    let _e6292 = vec2<f32>(((atan2(((_e6273.z * _e6271.x) - (_e6273.w * _e6271.z)), -(((_e6273.w * _e6271.x) + (_e6273.z * _e6271.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6271.y, -1f, 1f)) * 0.31830987f));
                    let _e6293 = (_e4518 * 5f);
                    let _e6295 = min(i32(_e6293), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6297 = local_9[_e6295];
                    let _e6301 = ((_e6292 * vec2<f32>(_e6297.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6302 = floor(_e6301);
                    let _e6303 = (_e6301 - _e6302);
                    let _e6305 = i32(_e6302.x);
                    let _e6307 = i32(_e6302.y);
                    phi_27393_ = _e6305;
                    if (_e6305 < 0i) {
                        phi_27393_ = (_e6305 + _e6297.z);
                    }
                    let _e6312 = phi_27393_;
                    phi_27394_ = _e6312;
                    if (_e6312 >= _e6297.z) {
                        phi_27394_ = (_e6312 - _e6297.z);
                    }
                    let _e6317 = phi_27394_;
                    let _e6318 = (_e6317 + 1i);
                    let _e6320 = select(_e6318, 0i, (_e6318 == _e6297.z));
                    let _e6324 = min((_e6307 + 1i), (_e6297.w - 1i));
                    let _e6325 = max(_e6307, 0i);
                    let _e6326 = _e6297.xy;
                    let _e6329 = textureLoad(global_7, (_e6326 + vec2<i32>(_e6317, _e6325)), 0i);
                    let _e6333 = textureLoad(global_7, (_e6326 + vec2<i32>(_e6320, _e6325)), 0i);
                    let _e6337 = textureLoad(global_7, (_e6326 + vec2<i32>(_e6317, _e6324)), 0i);
                    let _e6341 = textureLoad(global_7, (_e6326 + vec2<i32>(_e6320, _e6324)), 0i);
                    let _e6344 = vec3(_e6303.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6352 = local_10[(_e6295 + 1i)];
                    let _e6356 = ((_e6292 * vec2<f32>(_e6352.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6357 = floor(_e6356);
                    let _e6358 = (_e6356 - _e6357);
                    let _e6360 = i32(_e6357.x);
                    let _e6362 = i32(_e6357.y);
                    phi_27400_ = _e6360;
                    if (_e6360 < 0i) {
                        phi_27400_ = (_e6360 + _e6352.z);
                    }
                    let _e6367 = phi_27400_;
                    phi_27401_ = _e6367;
                    if (_e6367 >= _e6352.z) {
                        phi_27401_ = (_e6367 - _e6352.z);
                    }
                    let _e6372 = phi_27401_;
                    let _e6373 = (_e6372 + 1i);
                    let _e6375 = select(_e6373, 0i, (_e6373 == _e6352.z));
                    let _e6379 = min((_e6362 + 1i), (_e6352.w - 1i));
                    let _e6380 = max(_e6362, 0i);
                    let _e6381 = _e6352.xy;
                    let _e6384 = textureLoad(global_7, (_e6381 + vec2<i32>(_e6372, _e6380)), 0i);
                    let _e6388 = textureLoad(global_7, (_e6381 + vec2<i32>(_e6375, _e6380)), 0i);
                    let _e6392 = textureLoad(global_7, (_e6381 + vec2<i32>(_e6372, _e6379)), 0i);
                    let _e6396 = textureLoad(global_7, (_e6381 + vec2<i32>(_e6375, _e6379)), 0i);
                    let _e6399 = vec3(_e6358.x);
                    let _e6411 = global.member_29[1u];
                    phi_27407_ = (mix(mix(mix(_e6329.xyz, _e6333.xyz, _e6344), mix(_e6337.xyz, _e6341.xyz, _e6344), vec3(_e6303.y)), mix(mix(_e6384.xyz, _e6388.xyz, _e6399), mix(_e6392.xyz, _e6396.xyz, _e6399), vec3(_e6358.y)), vec3((_e6293 - f32(_e6295)))) * _e6411);
                } else {
                    let _e6416 = global.member_9;
                    let _e6419 = global.member_8;
                    let _e6428 = global.member_8[3u];
                    phi_27407_ = mix((mix(_e6416.xyz, _e6419.xyz, vec3(((reflect(-(_e1310), _e4541).y * 0.5f) + 0.5f))) * _e6428), _e4847, vec3(_e4518));
                }
                let _e6433 = phi_27407_;
                let _e6435 = reflect(-(_e1310), _e4541);
                phi_27489_ = vec3<f32>(0f, 0f, 0f);
                phi_27423_ = 0f;
                phi_27422_ = 0i;
                loop {
                    let _e6438 = phi_27489_;
                    let _e6440 = phi_27423_;
                    let _e6442 = phi_27422_;
                    local_74 = _e6440;
                    local_75 = _e6438;
                    if (_e6442 < i32(_e4986)) {
                        if (_e6440 > 0.999f) {
                            break;
                        }
                        let _e6445 = (_e6442 * 8i);
                        let _e6448 = global_6.member[_e6445];
                        let _e6449 = bitcast<vec4<f32>>(_e6448);
                        let _e6453 = global_6.member[(_e6445 + 1i)];
                        let _e6454 = bitcast<vec4<f32>>(_e6453);
                        let _e6458 = global_6.member[(_e6445 + 2i)];
                        let _e6459 = bitcast<vec4<f32>>(_e6458);
                        let _e6460 = _e6449.xyz;
                        let _e6464 = _e6454.xyz;
                        let _e6468 = _e6459.xyz;
                        let _e6472 = vec3<f32>((dot(_e6460, _e1308) + _e6449.w), (dot(_e6464, _e1308) + _e6454.w), (dot(_e6468, _e1308) + _e6459.w));
                        let _e6476 = global_6.member[(_e6445 + 3i)];
                        let _e6477 = bitcast<vec4<f32>>(_e6476);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6482 = (_e6477.xyz - abs(_e6472));
                                let _e6487 = min(_e6482.x, min(_e6482.y, _e6482.z));
                                if (_e6487 <= 0f) {
                                    phi_27424_ = 0f;
                                    break;
                                }
                                if (_e6477.w <= 0f) {
                                    phi_27424_ = 1f;
                                    break;
                                }
                                let _e6491 = min((_e6487 / _e6477.w), 1f);
                                phi_27424_ = ((_e6491 * _e6491) * (3f - (2f * _e6491)));
                                break;
                            }
                        }
                        let _e6497 = phi_27424_;
                        if (_e6497 <= 0f) {
                            phi_28683_ = _e6438;
                            phi_28682_ = _e6440;
                            continue;
                        }
                        let _e6502 = global_6.member[(_e6445 + 4i)];
                        let _e6503 = bitcast<vec4<f32>>(_e6502);
                        let _e6507 = global_6.member[(_e6445 + 5i)];
                        let _e6508 = bitcast<vec4<f32>>(_e6507);
                        let _e6512 = vec3<f32>(dot(_e6460, _e6435), dot(_e6464, _e6435), dot(_e6468, _e6435));
                        if (_e6503.w > 0.5f) {
                            let _e6515 = _e6503.xyz;
                            let _e6517 = -(_e6515);
                            let _e6518 = clamp(_e6472, _e6517, _e6515);
                            let _e6522 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6512));
                            let _e6526 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6517, _e6515, step(vec3<f32>(0f, 0f, 0f), _e6512)) - _e6518) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6512, _e6522)), _e6522);
                            let _e6535 = ((_e6518 + (_e6512 * max(min(_e6526.x, min(_e6526.y, _e6526.z)), 0f))) - _e6508.xyz);
                            if (dot(_e6535, _e6535) > 0.000000000001f) {
                                phi_27425_ = normalize(_e6535);
                            } else {
                                phi_27425_ = _e6512;
                            }
                            let _e6540 = phi_27425_;
                            phi_27426_ = _e6540;
                        } else {
                            phi_27426_ = _e6512;
                        }
                        let _e6542 = phi_27426_;
                        let _e6547 = global_6.member[(_e6445 + 6i)][0u];
                        let _e6548 = bitcast<i32>(_e6547);
                        let _e6559 = vec2<f32>(((atan2(_e6542.x, -(_e6542.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6542.y, -1f, 1f)) * 0.31830987f));
                        let _e6560 = (_e4518 * 5f);
                        let _e6562 = min(i32(_e6560), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6564 = local_8[_e6562];
                        let _e6566 = (_e6548 + _e6564.x);
                        let _e6570 = ((_e6559 * vec2<f32>(_e6564.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6571 = floor(_e6570);
                        let _e6572 = (_e6570 - _e6571);
                        let _e6574 = i32(_e6571.x);
                        let _e6576 = i32(_e6571.y);
                        phi_27427_ = _e6574;
                        if (_e6574 < 0i) {
                            phi_27427_ = (_e6574 + _e6564.y);
                        }
                        let _e6581 = phi_27427_;
                        phi_27428_ = _e6581;
                        if (_e6581 >= _e6564.y) {
                            phi_27428_ = (_e6581 - _e6564.y);
                        }
                        let _e6586 = phi_27428_;
                        let _e6587 = (_e6586 + 1i);
                        let _e6589 = select(_e6587, 0i, (_e6587 == _e6564.y));
                        let _e6596 = (_e6566 + (max(_e6576, 0i) * _e6564.y));
                        let _e6597 = (_e6596 + _e6586);
                        let _e6602 = global_6.member[(_e6597 >> bitcast<u32>(1i))];
                        if ((_e6597 & 1i) == 0i) {
                            phi_27434_ = _e6602.xy;
                        } else {
                            phi_27434_ = _e6602.zw;
                        }
                        let _e6608 = phi_27434_;
                        let _e6610 = unpack2x16float(_e6608.x);
                        let _e6617 = (_e6596 + _e6589);
                        let _e6622 = global_6.member[(_e6617 >> bitcast<u32>(1i))];
                        if ((_e6617 & 1i) == 0i) {
                            phi_27436_ = _e6622.xy;
                        } else {
                            phi_27436_ = _e6622.zw;
                        }
                        let _e6628 = phi_27436_;
                        let _e6630 = unpack2x16float(_e6628.x);
                        let _e6638 = (_e6566 + (min((_e6576 + 1i), (_e6564.z - 1i)) * _e6564.y));
                        let _e6639 = (_e6638 + _e6586);
                        let _e6644 = global_6.member[(_e6639 >> bitcast<u32>(1i))];
                        if ((_e6639 & 1i) == 0i) {
                            phi_27439_ = _e6644.xy;
                        } else {
                            phi_27439_ = _e6644.zw;
                        }
                        let _e6650 = phi_27439_;
                        let _e6652 = unpack2x16float(_e6650.x);
                        let _e6659 = (_e6638 + _e6589);
                        let _e6664 = global_6.member[(_e6659 >> bitcast<u32>(1i))];
                        if ((_e6659 & 1i) == 0i) {
                            phi_27440_ = _e6664.xy;
                        } else {
                            phi_27440_ = _e6664.zw;
                        }
                        let _e6670 = phi_27440_;
                        let _e6672 = unpack2x16float(_e6670.x);
                        let _e6680 = vec3(_e6572.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6688 = local_7[(_e6562 + 1i)];
                        let _e6690 = (_e6548 + _e6688.x);
                        let _e6694 = ((_e6559 * vec2<f32>(_e6688.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6695 = floor(_e6694);
                        let _e6696 = (_e6694 - _e6695);
                        let _e6698 = i32(_e6695.x);
                        let _e6700 = i32(_e6695.y);
                        phi_27441_ = _e6698;
                        if (_e6698 < 0i) {
                            phi_27441_ = (_e6698 + _e6688.y);
                        }
                        let _e6705 = phi_27441_;
                        phi_27442_ = _e6705;
                        if (_e6705 >= _e6688.y) {
                            phi_27442_ = (_e6705 - _e6688.y);
                        }
                        let _e6710 = phi_27442_;
                        let _e6711 = (_e6710 + 1i);
                        let _e6713 = select(_e6711, 0i, (_e6711 == _e6688.y));
                        let _e6720 = (_e6690 + (max(_e6700, 0i) * _e6688.y));
                        let _e6721 = (_e6720 + _e6710);
                        let _e6726 = global_6.member[(_e6721 >> bitcast<u32>(1i))];
                        if ((_e6721 & 1i) == 0i) {
                            phi_27448_ = _e6726.xy;
                        } else {
                            phi_27448_ = _e6726.zw;
                        }
                        let _e6732 = phi_27448_;
                        let _e6734 = unpack2x16float(_e6732.x);
                        let _e6741 = (_e6720 + _e6713);
                        let _e6746 = global_6.member[(_e6741 >> bitcast<u32>(1i))];
                        if ((_e6741 & 1i) == 0i) {
                            phi_27450_ = _e6746.xy;
                        } else {
                            phi_27450_ = _e6746.zw;
                        }
                        let _e6752 = phi_27450_;
                        let _e6754 = unpack2x16float(_e6752.x);
                        let _e6762 = (_e6690 + (min((_e6700 + 1i), (_e6688.z - 1i)) * _e6688.y));
                        let _e6763 = (_e6762 + _e6710);
                        let _e6768 = global_6.member[(_e6763 >> bitcast<u32>(1i))];
                        if ((_e6763 & 1i) == 0i) {
                            phi_27453_ = _e6768.xy;
                        } else {
                            phi_27453_ = _e6768.zw;
                        }
                        let _e6774 = phi_27453_;
                        let _e6776 = unpack2x16float(_e6774.x);
                        let _e6783 = (_e6762 + _e6713);
                        let _e6788 = global_6.member[(_e6783 >> bitcast<u32>(1i))];
                        if ((_e6783 & 1i) == 0i) {
                            phi_27454_ = _e6788.xy;
                        } else {
                            phi_27454_ = _e6788.zw;
                        }
                        let _e6794 = phi_27454_;
                        let _e6796 = unpack2x16float(_e6794.x);
                        let _e6804 = vec3(_e6696.x);
                        let _e6817 = (_e6497 * (1f - _e6440));
                        phi_28683_ = (_e6438 + ((mix(mix(mix(vec3<f32>(_e6610.x, _e6610.y, unpack2x16float(_e6608.y).x), vec3<f32>(_e6630.x, _e6630.y, unpack2x16float(_e6628.y).x), _e6680), mix(vec3<f32>(_e6652.x, _e6652.y, unpack2x16float(_e6650.y).x), vec3<f32>(_e6672.x, _e6672.y, unpack2x16float(_e6670.y).x), _e6680), vec3(_e6572.y)), mix(mix(vec3<f32>(_e6734.x, _e6734.y, unpack2x16float(_e6732.y).x), vec3<f32>(_e6754.x, _e6754.y, unpack2x16float(_e6752.y).x), _e6804), mix(vec3<f32>(_e6776.x, _e6776.y, unpack2x16float(_e6774.y).x), vec3<f32>(_e6796.x, _e6796.y, unpack2x16float(_e6794.y).x), _e6804), vec3(_e6696.y)), vec3((_e6560 - f32(_e6562)))) * _e6508.w) * _e6817));
                        phi_28682_ = (_e6440 + _e6817);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6822 = phi_28683_;
                        let _e6824 = phi_28682_;
                        phi_27489_ = _e6822;
                        phi_27423_ = _e6824;
                        phi_27422_ = (_e6442 + 1i);
                    }
                }
                let _e6827 = local_74;
                let _e6831 = local_75;
                let _e6832 = (_e6831 + (_e6433 * (1f - _e6827)));
                phi_6054_ = _e2103;
                if _e2103 {
                    let _e6835 = global.member_33[2u];
                    phi_6054_ = (_e6835 > 0.5f);
                }
                let _e6838 = phi_6054_;
                phi_27599_ = _e6832;
                if _e6838 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6841 = global.member_31;
                            let _e6842 = _e6841.xyz;
                            let _e6845 = global.member_33[0u];
                            let _e6850 = global.member_31[3u];
                            let _e6859 = global.member_32[1u];
                            let _e6865 = global.member_32[0u];
                            let _e6868 = (((_e6865 * (1f - smoothstep((_e6845 * 0.5f), _e6845, abs((dot(_e6842, _e1308) - _e6850))))) * smoothstep(0.5f, 0.9f, dot(_e1315, _e6842))) * (1f - smoothstep((_e6859 * 0.5f), _e6859, _e4518)));
                            if (_e6868 <= 0f) {
                                phi_27565_ = _e6832;
                                break;
                            }
                            let _e6875 = global.member_32[3u];
                            let _e6877 = (_e1308 + ((_e1300 - (_e6842 * dot(_e1300, _e6842))) * _e6875));
                            let _e6879 = global.member_30;
                            let _e6884 = (_e6879 * vec4<f32>(_e6877.x, _e6877.y, _e6877.z, 1f));
                            let _e6896 = global.member_32[2u];
                            phi_27564_ = 0f;
                            phi_27563_ = vec3<f32>(0f, 0f, 0f);
                            phi_27562_ = 0i;
                            loop {
                                let _e6899 = phi_27564_;
                                let _e6901 = phi_27563_;
                                let _e6903 = phi_27562_;
                                local_76 = _e6901;
                                local_77 = _e6899;
                                if (_e6903 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6905 = f32(_e6903);
                                    let _e6910 = (_e6905 * 2.3999631f);
                                    let _e6914 = global.member_33[1u];
                                    let _e6919 = ((((vec2<f32>(_e6884.x, -(_e6884.y)) / vec2(_e6884.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6910) * _e6914), sin(_e6910)) * (sqrt(((_e6905 + 0.5f) * 0.083333336f)) * (_e6896 * _e4518))));
                                    let _e6921 = min(_e6919, (vec2<f32>(1f, 1f) - _e6919));
                                    let _e6925 = smoothstep(0f, 0.04f, min(_e6921.x, _e6921.y));
                                    let _e6927 = textureSampleLevel(global_25, global_8, clamp(_e6919, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6928 = _e6927.xyz;
                                    phi_27564_ = (_e6899 + (_e6927.w * _e6925));
                                    phi_27563_ = (_e6901 + ((_e6928 / (vec3<f32>(1f, 1f, 1f) - min(_e6928, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6925));
                                    phi_27562_ = (_e6903 + 1i);
                                }
                            }
                            let _e6939 = local_76;
                            let _e6942 = local_77;
                            phi_27565_ = mix(_e6832, ((_e6939 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6832 * (1f - (_e6942 * 0.083333336f)))), vec3(_e6868));
                            break;
                        }
                    }
                    let _e6950 = phi_27565_;
                    phi_27599_ = _e6950;
                }
                let _e6952 = phi_27599_;
                phi_27598_ = _e6952;
            }
            let _e6954 = phi_27598_;
            phi_27912_ = (_e4983 + (((_e4978 * (_e6268 - _e4847)) + (_e4976 * (_e6954 - _e4971))) * _e2189));
            phi_27857_ = _e6954;
            phi_27804_ = _e6268;
        }
        let _e6963 = phi_27912_;
        let _e6965 = phi_27857_;
        let _e6967 = phi_27804_;
        switch bitcast<i32>(0u) {
            default: {
                let _e6971 = global.member_35[0u];
                if (_e6971 < 0.5f) {
                    phi_27793_ = 1f;
                    phi_27783_ = vec3<f32>(0f, 1f, 0f);
                    phi_27774_ = vec3<f32>(0f, 0f, 0f);
                    phi_27765_ = 1f;
                    phi_27757_ = vec3<f32>(0f, 0f, 0f);
                    phi_27750_ = vec3<f32>(0f, 0f, 0f);
                    phi_27743_ = vec2<f32>(0f, 0f);
                    phi_27742_ = false;
                    break;
                }
                let _e6973 = i32(_e6971);
                let _e6976 = global.member_35[1u];
                let _e6977 = i32(_e6976);
                let _e6978 = (_e6973 * _e6977);
                let _e6981 = global.member_35[3u];
                let _e6983 = i32((_e6981 + 0.5f));
                let _e6984 = global_3;
                let _e6990 = global.member_35[2u];
                let _e6994 = f32((1i << bitcast<u32>(i32(_e6990))));
                let _e6996 = (vec2<f32>(vec2<i32>(_e6984.xy)) / vec2(_e6994));
                let _e6998 = vec2<i32>(floor(_e6996));
                let _e7000 = (_e6996 - vec2<f32>(_e6998));
                let _e7001 = length(_e1309);
                let _e7004 = fwidth(_e7001);
                phi_27717_ = vec3<f32>(0f, 0f, 0f);
                phi_27712_ = vec3<f32>(0f, 0f, 0f);
                phi_27710_ = vec2<f32>(0f, 0f);
                phi_27708_ = 0f;
                phi_27705_ = vec3<f32>(0f, 0f, 0f);
                phi_27703_ = vec3<f32>(0f, 0f, 0f);
                phi_27702_ = 0f;
                phi_27701_ = 0f;
                phi_27700_ = 0i;
                loop {
                    let _e7009 = phi_27717_;
                    let _e7011 = phi_27712_;
                    let _e7013 = phi_27710_;
                    let _e7015 = phi_27708_;
                    let _e7017 = phi_27705_;
                    let _e7019 = phi_27703_;
                    let _e7021 = phi_27702_;
                    let _e7023 = phi_27701_;
                    let _e7025 = phi_27700_;
                    local_78 = _e7023;
                    local_79 = _e7023;
                    local_80 = _e7021;
                    local_81 = _e7019;
                    local_82 = _e7019;
                    local_83 = _e7019;
                    local_84 = _e7023;
                    local_85 = _e7023;
                    local_86 = _e7023;
                    local_87 = _e7017;
                    local_88 = _e7015;
                    local_89 = _e7023;
                    local_90 = _e7013;
                    local_91 = _e7011;
                    local_92 = _e7013;
                    local_93 = _e7009;
                    local_94 = _e7023;
                    local_95 = _e7023;
                    local_96 = _e7013;
                    if (_e7025 < 4i) {
                        let _e7030 = vec2<i32>((_e7025 & 1i), (_e7025 >> bitcast<u32>(1i)));
                        let _e7035 = min((_e6998 + _e7030), vec2<i32>((_e6973 - 1i), (_e6977 - 1i)));
                        let _e7039 = ((_e7035.y * _e6973) + _e7035.x);
                        let _e7042 = global_5.member[_e7039];
                        if (abs((bitcast<f32>((_e7042 & 4294967040u)) - _e7001)) > (((0.01f * _e7001) + 0.01f) + ((1.5f * _e7004) * _e6994))) {
                            phi_28717_ = _e7009;
                            phi_28715_ = _e7011;
                            phi_28713_ = _e7013;
                            phi_28710_ = _e7015;
                            phi_28707_ = _e7017;
                            phi_28703_ = _e7019;
                            phi_28698_ = _e7021;
                            phi_28693_ = _e7023;
                            continue;
                        }
                        let _e7050 = mix((vec2<f32>(1f, 1f) - _e7000), _e7000, vec2<f32>(_e7030));
                        let _e7054 = max((_e7050.x * _e7050.y), 0.01f);
                        phi_28706_ = _e7019;
                        if ((_e6983 & 1i) != 0i) {
                            let _e7065 = global_5.member[(_e6978 + _e7039)];
                            let _e7066 = unpack2x16snorm(_e7065);
                            let _e7072 = ((1f - abs(_e7066.x)) - abs(_e7066.y));
                            let _e7073 = vec3<f32>(_e7066.x, _e7066.y, _e7072);
                            phi_27722_ = _e7073;
                            if (_e7072 < 0f) {
                                let _e7083 = ((vec2<f32>(1f, 1f) - abs(_e7073.yx)) * vec2<f32>(select(-1f, 1f, (_e7066.x >= 0f)), select(-1f, 1f, (_e7066.y >= 0f))));
                                let _e7088 = vec3<f32>(_e7083.x, _e7073.y, _e7073.z);
                                phi_27722_ = vec3<f32>(_e7088.x, _e7083.y, _e7088.z);
                            }
                            let _e7095 = phi_27722_;
                            phi_28706_ = (_e7019 + (normalize(_e7095) * _e7054));
                        }
                        let _e7100 = phi_28706_;
                        phi_28712_ = _e7015;
                        phi_28709_ = _e7017;
                        if ((_e6983 & 2i) != 0i) {
                            let _e7107 = global_5.member[((2i * _e6978) + _e7039)];
                            let _e7132 = global_5.member[((3i * _e6978) + _e7039)];
                            phi_28712_ = (_e7015 + (_e7054 * bitcast<f32>(_e7132)));
                            phi_28709_ = (_e7017 + ((vec3<f32>(f32((_e7107 & 511u)), f32(((_e7107 >> bitcast<u32>(9i)) & 511u)), f32(((_e7107 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7107 >> bitcast<u32>(27i))) - 24i)))) * _e7054));
                        }
                        let _e7137 = phi_28712_;
                        let _e7139 = phi_28709_;
                        phi_28718_ = _e7009;
                        phi_28716_ = _e7011;
                        phi_28714_ = _e7013;
                        if ((_e6983 & 4i) != 0i) {
                            let _e7146 = global_5.member[((5i * _e6978) + _e7039)];
                            let _e7147 = unpack2x16float(_e7146);
                            let _e7154 = global_5.member[((4i * _e6978) + _e7039)];
                            let _e7181 = global_5.member[((6i * _e6978) + _e7039)];
                            phi_28718_ = (_e7009 + ((vec3<f32>(f32((_e7181 & 511u)), f32(((_e7181 >> bitcast<u32>(9i)) & 511u)), f32(((_e7181 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7181 >> bitcast<u32>(27i))) - 24i)))) * (_e7054 * _e7147.y)));
                            phi_28716_ = (_e7011 + ((vec3<f32>(f32((_e7154 & 511u)), f32(((_e7154 >> bitcast<u32>(9i)) & 511u)), f32(((_e7154 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7154 >> bitcast<u32>(27i))) - 24i)))) * (_e7054 * _e7147.x)));
                            phi_28714_ = (_e7013 + (_e7147 * _e7054));
                        }
                        let _e7205 = phi_28718_;
                        let _e7207 = phi_28716_;
                        let _e7209 = phi_28714_;
                        phi_28717_ = _e7205;
                        phi_28715_ = _e7207;
                        phi_28713_ = _e7209;
                        phi_28710_ = _e7137;
                        phi_28707_ = _e7139;
                        phi_28703_ = _e7100;
                        phi_28698_ = (_e7021 + (_e7054 * f32((_e7042 & 255u))));
                        phi_28693_ = (_e7023 + _e7054);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7211 = phi_28717_;
                        let _e7213 = phi_28715_;
                        let _e7215 = phi_28713_;
                        let _e7217 = phi_28710_;
                        let _e7219 = phi_28707_;
                        let _e7221 = phi_28703_;
                        let _e7223 = phi_28698_;
                        let _e7225 = phi_28693_;
                        phi_27717_ = _e7211;
                        phi_27712_ = _e7213;
                        phi_27710_ = _e7215;
                        phi_27708_ = _e7217;
                        phi_27705_ = _e7219;
                        phi_27703_ = _e7221;
                        phi_27702_ = _e7223;
                        phi_27701_ = _e7225;
                        phi_27700_ = (_e7025 + 1i);
                    }
                }
                let _e7228 = local_78;
                if (_e7228 < 0.0001f) {
                    phi_27793_ = 1f;
                    phi_27783_ = vec3<f32>(0f, 1f, 0f);
                    phi_27774_ = vec3<f32>(0f, 0f, 0f);
                    phi_27765_ = 1f;
                    phi_27757_ = vec3<f32>(0f, 0f, 0f);
                    phi_27750_ = vec3<f32>(0f, 0f, 0f);
                    phi_27743_ = vec2<f32>(0f, 0f);
                    phi_27742_ = false;
                    break;
                }
                let _e7231 = local_79;
                let _e7234 = local_80;
                let _e7237 = local_81;
                let _e7239 = local_82;
                phi_27792_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e7237, _e7239) > 0.00000001f) {
                    let _e7243 = local_83;
                    phi_27792_ = normalize(_e7243);
                }
                let _e7246 = phi_27792_;
                let _e7248 = local_84;
                let _e7250 = local_85;
                let _e7252 = local_86;
                let _e7255 = local_87;
                let _e7258 = local_88;
                let _e7260 = local_89;
                let _e7263 = local_90;
                if (_e7263.x > 0.00001f) {
                    let _e7268 = local_91;
                    phi_27713_ = (_e7268 / vec3(_e7263.x));
                } else {
                    phi_27713_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e7271 = phi_27713_;
                let _e7273 = local_92;
                if (_e7273.y > 0.00001f) {
                    let _e7278 = local_93;
                    phi_27718_ = (_e7278 / vec3(_e7273.y));
                } else {
                    phi_27718_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e7281 = phi_27718_;
                let _e7283 = local_94;
                let _e7285 = local_95;
                let _e7288 = local_96;
                phi_27793_ = (_e7234 / (255f * _e7231));
                phi_27783_ = _e7246;
                phi_27774_ = (_e7255 / vec3<f32>(_e7248, _e7250, _e7252));
                phi_27765_ = (_e7258 / _e7260);
                phi_27757_ = _e7271;
                phi_27750_ = _e7281;
                phi_27743_ = (_e7288 / vec2<f32>(_e7283, _e7285));
                phi_27742_ = true;
                break;
            }
        }
        let _e7291 = phi_27793_;
        let _e7293 = phi_27783_;
        let _e7295 = phi_27774_;
        let _e7297 = phi_27765_;
        let _e7299 = phi_27757_;
        let _e7301 = phi_27750_;
        let _e7303 = phi_27743_;
        let _e7305 = phi_27742_;
        phi_28109_ = _e6963;
        if _e7305 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e7309 = global.member_35[3u];
                    let _e7311 = i32((_e7309 + 0.5f));
                    let _e7313 = ((_e7311 & 1i) != 0i);
                    local_97 = _e7313;
                    local_98 = _e7311;
                    if _e7313 {
                        phi_27814_ = max(vec3(_e7291), (((((((_e4521 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e7291) + ((_e4521 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e7291) + ((_e4521 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e7291));
                    } else {
                        phi_27814_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e7328 = phi_27814_;
                    let _e7329 = (_e6967 * _e7328);
                    if ((_e7311 & 2i) == 0i) {
                        phi_27815_ = _e7329;
                        break;
                    }
                    let _e7336 = global.member_36[1u];
                    phi_27815_ = mix(_e7329, (_e7295 + (_e7329 * _e7297)), vec3(_e7336));
                    break;
                }
            }
            let _e7340 = phi_27815_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e7345 = local_97;
                    phi_27884_ = _e6965;
                    if _e7345 {
                        let _e7348 = sqrt(clamp((1f - _e7291), 0f, 1f));
                        phi_27884_ = (_e6965 * smoothstep(((_e7348 - 0.2f) - _e4518), _e7348, dot(_e7293, reflect(-(_e1310), _e4541))));
                    }
                    let _e7355 = phi_27884_;
                    let _e7357 = local_98;
                    if ((_e7357 & 4i) == 0i) {
                        phi_27885_ = _e7355;
                        break;
                    }
                    let _e7362 = global.member_36[3u];
                    let _e7363 = max(_e7362, 0.01f);
                    let _e7366 = clamp((_e4518 / (0.5f * _e7363)), 0f, 1f);
                    let _e7378 = global.member_36[2u];
                    phi_27885_ = mix(_e7355, mix(_e7299, _e7301, vec3(_e7366)), vec3(clamp(((mix(_e7303.x, _e7303.y, _e7366) * (1f - smoothstep((0.6f * _e7363), _e7363, _e4518))) * _e7378), 0f, 1f)));
                    break;
                }
            }
            let _e7384 = phi_27885_;
            phi_28109_ = (_e6963 + (((_e4978 * (_e7340 - _e6967)) + (_e4976 * (_e7384 - _e6965))) * _e2189));
        }
        let _e7393 = phi_28109_;
        let _e7396 = global.member_13[3u];
        phi_28332_ = _e7393;
        if (_e7396 > 0.5f) {
            let _e7399 = global.member_11;
            let _e7404 = global.member_11[3u];
            let _e7406 = global_3;
            let _e7407 = _e7406.xy;
            let _e7409 = global.member_12;
            let _e7414 = global.member_13;
            let _e7417 = clamp(floor((_e7407 * _e7409.xy)), vec2<f32>(0f, 0f), (_e7414.xy - vec2<f32>(1f, 1f)));
            let _e7422 = global.member_12[2u];
            let _e7426 = global.member_12[3u];
            let _e7431 = global.member_13[2u];
            let _e7436 = global.member_13[1u];
            let _e7442 = global.member_13[0u];
            let _e7446 = u32(((((clamp(floor(((log2(max((dot(_e7399.xyz, _e1308) + _e7404), 0.000001f)) * _e7422) + _e7426)), 0f, (_e7431 - 1f)) * _e7436) + _e7417.y) * _e7442) + _e7417.x));
            let _e7453 = global_23.member[(_e7446 >> bitcast<u32>(2i))][(_e7446 & 3u)];
            let _e7454 = (_e7453 & 65535u);
            phi_28108_ = _e7393;
            phi_27922_ = _e7454;
            loop {
                let _e7458 = phi_28108_;
                let _e7460 = phi_27922_;
                local_122 = _e7458;
                if (_e7460 < (_e7454 + (_e7453 >> bitcast<u32>(16i)))) {
                    let _e7463 = (_e7460 / 3u);
                    let _e7470 = global_24.member[(_e7463 >> bitcast<u32>(2i))][(_e7463 & 3u)];
                    let _e7476 = ((_e7470 >> bitcast<u32>(((_e7460 - (_e7463 * 3u)) * 10u))) & 1023u);
                    let _e7479 = global_19.member[_e7476];
                    let _e7481 = (_e7479.xyz - _e1308);
                    let _e7482 = dot(_e7481, _e7481);
                    let _e7484 = (_e7482 * _e7479.w);
                    let _e7487 = clamp((1f - (_e7484 * _e7484)), 0f, 1f);
                    let _e7490 = (_e7481 * inverseSqrt(max(_e7482, 0.00000001f)));
                    let _e7493 = global_21.member[_e7476];
                    let _e7496 = global_22.member[_e7476];
                    let _e7504 = clamp(((dot(-(_e7490), _e7496.xyz) * _e7493.w) + _e7496.w), 0f, 1f);
                    let _e7511 = (_e7493.xyz * ((((_e7487 * _e7487) * _e7504) * _e7504) / max(_e7482, 0.0001f)));
                    phi_28106_ = _e7511;
                    if _e1318 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7515 = global.member_21[2u];
                                let _e7516 = u32(_e7515);
                                if (_e7476 < _e7516) {
                                    let _e7520 = global.member_26[_e7476];
                                    let _e7523 = global.member_15[_e7476];
                                    let _e7532 = (_e7520.z * max((_e7523 * vec4<f32>(_e1308.x, _e1308.y, _e1308.z, 1f)).w, 0f));
                                    let _e7535 = global.member_25[0u];
                                    let _e7541 = global.member_25[1u];
                                    let _e7544 = ((_e1308 + (_e1315 * (_e7532 * _e7535))) + (_e7490 * (_e7532 * _e7541)));
                                    let _e7549 = (_e7523 * vec4<f32>(_e7544.x, _e7544.y, _e7544.z, 1f));
                                    if (_e7549.w <= 0f) {
                                        phi_27959_ = 1f;
                                        break;
                                    }
                                    let _e7554 = (_e7549.xyz / vec3(_e7549.w));
                                    let _e7556 = (_e7554.x < 0f);
                                    phi_20118_ = _e7556;
                                    if !(_e7556) {
                                        phi_20118_ = (_e7554.x > 1f);
                                    }
                                    let _e7560 = phi_20118_;
                                    phi_20125_ = _e7560;
                                    if !(_e7560) {
                                        phi_20125_ = (_e7554.y < 0f);
                                    }
                                    let _e7565 = phi_20125_;
                                    phi_20132_ = _e7565;
                                    if !(_e7565) {
                                        phi_20132_ = (_e7554.y > 1f);
                                    }
                                    let _e7570 = phi_20132_;
                                    phi_20139_ = _e7570;
                                    if !(_e7570) {
                                        phi_20139_ = (_e7554.z > 1f);
                                    }
                                    let _e7575 = phi_20139_;
                                    if _e7575 {
                                        phi_27959_ = 1f;
                                        break;
                                    }
                                    let _e7578 = _e7520.xy;
                                    let _e7580 = global.member_23;
                                    let _e7581 = _e7580.zw;
                                    let _e7584 = global.member_25[3u];
                                    let _e7586 = (_e7578 + (_e7554.xy * _e7581));
                                    let _e7588 = global.member_22;
                                    let _e7589 = _e7588.xy;
                                    let _e7590 = (_e7589 * 0.5f);
                                    let _e7591 = (_e7578 + _e7590);
                                    let _e7593 = ((_e7578 + _e7581) - _e7590);
                                    let _e7598 = vec4<f32>(_e7591.x, _e7591.y, _e7593.x, _e7593.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7602 = global.member_25[2u];
                                            let _e7603 = i32(_e7602);
                                            if (_e7603 > 0i) {
                                                let _e7608 = global.member_10[3u];
                                                let _e7616 = (fract((52.982918f * fract(dot((_e7407 + vec2((5.588238f * _e7608))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_27958_ = vec2<f32>(cos(_e7616), sin(_e7616));
                                                phi_27956_ = 0f;
                                                phi_27955_ = 0f;
                                                phi_27954_ = 0i;
                                                loop {
                                                    let _e7623 = phi_27958_;
                                                    let _e7625 = phi_27956_;
                                                    let _e7627 = phi_27955_;
                                                    let _e7629 = phi_27954_;
                                                    local_99 = _e7627;
                                                    local_100 = _e7625;
                                                    if (_e7629 < _e7603) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7633 = ((f32(_e7629) + 0.5f) * (1f / f32(_e7603)));
                                                        let _e7637 = (1f - (0.5f * _e7633));
                                                        let _e7642 = clamp((_e7586 + ((_e7623 * sqrt(_e7633)) * (_e7589 * _e7584))), _e7598.xy, _e7598.zw);
                                                        let _e7647 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7642.x, _e7642.y, _e7554.z).xy, _e7554.z);
                                                        phi_27958_ = vec2<f32>(((_e7623.x * -0.7373688f) - (_e7623.y * 0.6754903f)), ((_e7623.x * 0.6754903f) + (_e7623.y * -0.7373688f)));
                                                        phi_27956_ = (_e7625 + _e7637);
                                                        phi_27955_ = (_e7627 + (_e7637 * _e7647));
                                                        phi_27954_ = (_e7629 + 1i);
                                                    }
                                                }
                                                let _e7662 = local_99;
                                                let _e7664 = local_100;
                                                phi_27957_ = (_e7662 / _e7664);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7669 = global.member_22[2u];
                                                    let _e7670 = i32(_e7669);
                                                    if (_e7670 <= 0i) {
                                                        let _e7674 = clamp(_e7586, _e7598.xy, _e7598.zw);
                                                        let _e7679 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7674.x, _e7674.y, _e7554.z).xy, _e7554.z);
                                                        phi_27953_ = _e7679;
                                                        break;
                                                    }
                                                    let _e7681 = ((_e7586 / _e7589) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7682 = floor(_e7681);
                                                    let _e7683 = (_e7681 - _e7682);
                                                    let _e7685 = (_e7670 == 1i);
                                                    if _e7685 {
                                                        let _e7686 = (_e7683 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7686);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7686);
                                                        let _e7692 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7683) / _e7692) - vec2<f32>(1f, 1f));
                                                        let _e7696 = local_3[1i];
                                                        local_4[1i] = ((_e7683 / _e7696) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7700 = (_e7683 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7700);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7700);
                                                        let _e7708 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7683 * 2f)) / _e7708) - vec2<f32>(2f, 2f));
                                                        let _e7713 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7683) / _e7713);
                                                        let _e7716 = local_3[2i];
                                                        local_4[2i] = ((_e7683 / _e7716) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7721 = select(3i, 2i, _e7685);
                                                    phi_27946_ = 0f;
                                                    phi_27943_ = 0i;
                                                    loop {
                                                        let _e7723 = phi_27946_;
                                                        let _e7725 = phi_27943_;
                                                        local_101 = _e7723;
                                                        if (_e7725 < _e7721) {
                                                            phi_27952_ = _e7723;
                                                            phi_27949_ = 0i;
                                                            loop {
                                                                let _e7728 = phi_27952_;
                                                                let _e7730 = phi_27949_;
                                                                local_120 = _e7728;
                                                                if (_e7730 < _e7721) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7734 = local_4[_e7730][0u];
                                                                    let _e7737 = local_4[_e7725][1u];
                                                                    let _e7743 = clamp((_e7589 * ((_e7682 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7734, _e7737))), _e7598.xy, _e7598.zw);
                                                                    let _e7746 = local_3[_e7730][0u];
                                                                    let _e7749 = local_3[_e7725][1u];
                                                                    let _e7755 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7743.x, _e7743.y, _e7554.z).xy, _e7554.z);
                                                                    phi_27952_ = (_e7728 + ((_e7746 * _e7749) * _e7755));
                                                                    phi_27949_ = (_e7730 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9957 = local_120;
                                                            phi_27946_ = _e9957;
                                                            phi_27943_ = (_e7725 + 1i);
                                                        }
                                                    }
                                                    let _e7761 = local_101;
                                                    phi_27953_ = (_e7761 * select(0.0069444445f, 0.0625f, _e7685));
                                                    break;
                                                }
                                            }
                                            let _e7764 = phi_27953_;
                                            phi_27957_ = _e7764;
                                            break;
                                        }
                                    }
                                    let _e7766 = phi_27957_;
                                    phi_27959_ = _e7766;
                                    break;
                                }
                                let _e7767 = (_e7476 - _e7516);
                                let _e7770 = global.member_21[3u];
                                if (_e7767 >= u32(_e7770)) {
                                    phi_27959_ = 1f;
                                    break;
                                }
                                let _e7775 = global.member_27[_e7767];
                                let _e7778 = global.member_28[_e7767];
                                let _e7780 = _e7775.xyz;
                                let _e7783 = (_e7775.w * length((_e1308 - _e7780)));
                                let _e7786 = global.member_25[0u];
                                let _e7792 = global.member_25[1u];
                                let _e7796 = (((_e1308 + (_e1315 * (_e7783 * _e7786))) + (_e7490 * (_e7783 * _e7792))) - _e7780);
                                let _e7797 = abs(_e7796);
                                let _e7800 = (_e7797.x >= _e7797.y);
                                phi_20211_ = _e7800;
                                if _e7800 {
                                    phi_20211_ = (_e7797.x >= _e7797.z);
                                }
                                let _e7804 = phi_20211_;
                                if _e7804 {
                                    phi_27925_ = select(1i, 0i, (_e7796.x > 0f));
                                    phi_27923_ = _e7797.x;
                                } else {
                                    let _e7809 = (_e7797.y >= _e7797.z);
                                    if _e7809 {
                                        phi_27926_ = select(3i, 2i, (_e7796.y > 0f));
                                    } else {
                                        phi_27926_ = select(5i, 4i, (_e7796.z > 0f));
                                    }
                                    let _e7817 = phi_27926_;
                                    phi_27925_ = _e7817;
                                    phi_27923_ = select(_e7797.z, _e7797.y, _e7809);
                                }
                                let _e7820 = phi_27925_;
                                let _e7822 = phi_27923_;
                                if (_e7822 <= 0f) {
                                    phi_27959_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7825 = local_5[_e7820];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7828 = local_6[_e7820];
                                let _e7833 = global.member_24[2u];
                                let _e7836 = (vec2<f32>(dot(_e7796, _e7825), dot(_e7796, _e7828)) / vec2((_e7822 * _e7833)));
                                let _e7840 = (_e7778.z + (_e7778.w / _e7822));
                                if (_e7840 > 1f) {
                                    phi_27959_ = 1f;
                                    break;
                                }
                                let _e7855 = global.member_24;
                                let _e7856 = _e7855.xy;
                                let _e7858 = (_e7778.xy + (vec2<f32>(f32((_e7820 - (i32(floor((f32(_e7820) / f32(3i)))) * 3i))), f32((_e7820 / 3i))) * _e7856));
                                let _e7868 = global.member_25[3u];
                                let _e7870 = (_e7858 + (vec2<f32>((0.5f + (0.5f * _e7836.x)), (0.5f - (0.5f * _e7836.y))) * _e7856));
                                let _e7872 = global.member_22;
                                let _e7873 = _e7872.xy;
                                let _e7874 = (_e7873 * 0.5f);
                                let _e7875 = (_e7858 + _e7874);
                                let _e7877 = ((_e7858 + _e7856) - _e7874);
                                let _e7882 = vec4<f32>(_e7875.x, _e7875.y, _e7877.x, _e7877.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7886 = global.member_25[2u];
                                        let _e7887 = i32(_e7886);
                                        if (_e7887 > 0i) {
                                            let _e7892 = global.member_10[3u];
                                            let _e7900 = (fract((52.982918f * fract(dot((_e7407 + vec2((5.588238f * _e7892))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_27942_ = vec2<f32>(cos(_e7900), sin(_e7900));
                                            phi_27940_ = 0f;
                                            phi_27939_ = 0f;
                                            phi_27938_ = 0i;
                                            loop {
                                                let _e7907 = phi_27942_;
                                                let _e7909 = phi_27940_;
                                                let _e7911 = phi_27939_;
                                                let _e7913 = phi_27938_;
                                                local_102 = _e7911;
                                                local_103 = _e7909;
                                                if (_e7913 < _e7887) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7917 = ((f32(_e7913) + 0.5f) * (1f / f32(_e7887)));
                                                    let _e7921 = (1f - (0.5f * _e7917));
                                                    let _e7926 = clamp((_e7870 + ((_e7907 * sqrt(_e7917)) * (_e7873 * _e7868))), _e7882.xy, _e7882.zw);
                                                    let _e7931 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7926.x, _e7926.y, _e7840).xy, _e7840);
                                                    phi_27942_ = vec2<f32>(((_e7907.x * -0.7373688f) - (_e7907.y * 0.6754903f)), ((_e7907.x * 0.6754903f) + (_e7907.y * -0.7373688f)));
                                                    phi_27940_ = (_e7909 + _e7921);
                                                    phi_27939_ = (_e7911 + (_e7921 * _e7931));
                                                    phi_27938_ = (_e7913 + 1i);
                                                }
                                            }
                                            let _e7946 = local_102;
                                            let _e7948 = local_103;
                                            phi_27941_ = (_e7946 / _e7948);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7953 = global.member_22[2u];
                                                let _e7954 = i32(_e7953);
                                                if (_e7954 <= 0i) {
                                                    let _e7958 = clamp(_e7870, _e7882.xy, _e7882.zw);
                                                    let _e7963 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7958.x, _e7958.y, _e7840).xy, _e7840);
                                                    phi_27937_ = _e7963;
                                                    break;
                                                }
                                                let _e7965 = ((_e7870 / _e7873) + vec2<f32>(0.5f, 0.5f));
                                                let _e7966 = floor(_e7965);
                                                let _e7967 = (_e7965 - _e7966);
                                                let _e7969 = (_e7954 == 1i);
                                                if _e7969 {
                                                    let _e7970 = (_e7967 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7970);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7970);
                                                    let _e7976 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7967) / _e7976) - vec2<f32>(1f, 1f));
                                                    let _e7980 = local_1[1i];
                                                    local_2[1i] = ((_e7967 / _e7980) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7984 = (_e7967 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7984);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7984);
                                                    let _e7992 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7967 * 2f)) / _e7992) - vec2<f32>(2f, 2f));
                                                    let _e7997 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7967) / _e7997);
                                                    let _e8000 = local_1[2i];
                                                    local_2[2i] = ((_e7967 / _e8000) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8005 = select(3i, 2i, _e7969);
                                                phi_27930_ = 0f;
                                                phi_27927_ = 0i;
                                                loop {
                                                    let _e8007 = phi_27930_;
                                                    let _e8009 = phi_27927_;
                                                    local_104 = _e8007;
                                                    if (_e8009 < _e8005) {
                                                        phi_27936_ = _e8007;
                                                        phi_27933_ = 0i;
                                                        loop {
                                                            let _e8012 = phi_27936_;
                                                            let _e8014 = phi_27933_;
                                                            local_121 = _e8012;
                                                            if (_e8014 < _e8005) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8018 = local_2[_e8014][0u];
                                                                let _e8021 = local_2[_e8009][1u];
                                                                let _e8027 = clamp((_e7873 * ((_e7966 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8018, _e8021))), _e7882.xy, _e7882.zw);
                                                                let _e8030 = local_1[_e8014][0u];
                                                                let _e8033 = local_1[_e8009][1u];
                                                                let _e8039 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8027.x, _e8027.y, _e7840).xy, _e7840);
                                                                phi_27936_ = (_e8012 + ((_e8030 * _e8033) * _e8039));
                                                                phi_27933_ = (_e8014 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9976 = local_121;
                                                        phi_27930_ = _e9976;
                                                        phi_27927_ = (_e8009 + 1i);
                                                    }
                                                }
                                                let _e8045 = local_104;
                                                phi_27937_ = (_e8045 * select(0.0069444445f, 0.0625f, _e7969));
                                                break;
                                            }
                                        }
                                        let _e8048 = phi_27937_;
                                        phi_27941_ = _e8048;
                                        break;
                                    }
                                }
                                let _e8050 = phi_27941_;
                                phi_27959_ = _e8050;
                                break;
                            }
                        }
                        let _e8052 = phi_27959_;
                        phi_28106_ = (_e7511 * _e8052);
                    }
                    let _e8055 = phi_28106_;
                    let _e8057 = normalize((_e7490 + _e1310));
                    let _e8059 = clamp(dot(_e1300, _e7490), 0f, 1f);
                    let _e8061 = clamp(dot(_e1300, _e8057), 0f, 1f);
                    let _e8067 = (_e4523 + (_e4560 * pow((1f - clamp(dot(_e1310, _e8057), 0f, 1f)), 5f)));
                    let _e8070 = (((_e8061 * _e8061) * _e4565) + 1f);
                    local_119 = (_e7458 + (((((vec3<f32>(1f, 1f, 1f) - _e8067) * _e4521) + ((_e8067 * ((_e4563 / ((3.1415927f * _e8070) * _e8070)) * (0.5f / max(((_e8059 * _e4575) + (_e4555 * sqrt((((_e8059 * _e8059) * _e4572) + _e4563)))), 0.00001f)))) * 3.1415927f)) * _e8059) * _e8055));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9943 = local_119;
                    phi_28108_ = _e9943;
                    phi_27922_ = (_e7460 + bitcast<u32>(1i));
                }
            }
            let _e9987 = local_122;
            phi_28332_ = _e9987;
        }
        let _e8095 = phi_28332_;
        phi_28328_ = _e8095;
    }
    let _e8097 = phi_28328_;
    let _e8100 = global_11.member_1[1u];
    let _e8104 = global_11.member_5;
    let _e8106 = textureSample(global_34, global_8, _e325);
    let _e8109 = global_31;
    let _e8114 = global_33[2u];
    let _e8118 = -(length(_e1309));
    let _e8121 = global.member_7[3u];
    let _e8127 = global.member_9[3u];
    phi_28434_ = (1f - exp((_e8118 * _e8121)));
    if (_e8127 != 0f) {
        let _e8131 = (_e8127 * (_e1308 - _e1307).y);
        if (abs(_e8131) < 0.0001f) {
            phi_28431_ = (1f - (0.5f * _e8131));
        } else {
            phi_28431_ = ((1f - exp(min(-(_e8131), 60f))) / _e8131);
        }
        let _e8142 = phi_28431_;
        let _e8146 = global.member_6[1u];
        let _e8149 = global.member_6[3u];
        phi_28434_ = (1f - exp(((_e8118 * (_e8121 * exp(min((-(_e8127) * (_e8146 - _e8149)), 30f)))) * _e8142)));
    }
    let _e8160 = phi_28434_;
    let _e8162 = global.member_7;
    let _e8168 = global.member_34[2u];
    phi_28498_ = mix((mix(_e8097, _e2095, vec3(_e8100)) + (((_e8104.xyz * _e8106.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8109.yzw)) * _e8114)), _e8162.xyz, vec3(_e8160));
    if (_e8168 > 0.5f) {
        let _e8172 = global.member_29[0u];
        if (_e8172 > 0.5f) {
            let _e8175 = global.member_29;
            let _e8182 = ((_e8175.z * _e1300.x) - (_e8175.w * _e1300.z));
            let _e8186 = ((_e8175.w * _e1300.x) + (_e8175.z * _e1300.z));
            let _e8190 = (1.092548f * _e8182);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1300.y), (0.488603f * _e8186), (0.488603f * _e8182), (_e8190 * _e1300.y), ((1.092548f * _e1300.y) * _e8186), (0.315392f * (((3f * _e8186) * _e8186) - 1f)), (_e8190 * _e8186), (0.546274f * ((_e8182 * _e8182) - (_e1300.y * _e1300.y))));
            phi_28457_ = vec3<f32>(0f, 0f, 0f);
            phi_28456_ = 0i;
            loop {
                let _e8205 = phi_28457_;
                let _e8207 = phi_28456_;
                local_105 = _e8205;
                if (_e8207 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8211 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e8207, 0i)), 0i);
                    let _e8214 = local[_e8207];
                    phi_28457_ = (_e8205 + (_e8211.xyz * _e8214));
                    phi_28456_ = (_e8207 + 1i);
                }
            }
            let _e8219 = local_105;
            let _e8223 = global.member_29[1u];
            phi_28458_ = (max(_e8219, vec3<f32>(0f, 0f, 0f)) * _e8223);
        } else {
            let _e8226 = global.member_9;
            let _e8229 = global.member_8;
            let _e8238 = global.member_8[3u];
            phi_28458_ = (mix(_e8226.xyz, _e8229.xyz, vec3(((_e1300.y * 0.5f) + 0.5f))) * _e8238);
        }
        let _e8241 = phi_28458_;
        let _e8244 = global.member_34[1u];
        phi_28463_ = _e8241;
        if (_e8244 > 0.5f) {
            let _e8249 = global.member_34[0u];
            phi_28462_ = _e8241;
            phi_28461_ = 0i;
            loop {
                let _e8252 = phi_28462_;
                let _e8254 = phi_28461_;
                local_123 = _e8252;
                if (_e8254 < i32(_e8244)) {
                    let _e8257 = (8i * (i32(_e8249) + _e8254));
                    let _e8261 = global_6.member[(_e8257 + 3i)];
                    let _e8262 = bitcast<vec4<f32>>(_e8261);
                    let _e8265 = global_6.member[_e8257];
                    let _e8266 = bitcast<vec4<f32>>(_e8265);
                    let _e8270 = global_6.member[(_e8257 + 1i)];
                    let _e8271 = bitcast<vec4<f32>>(_e8270);
                    let _e8275 = global_6.member[(_e8257 + 2i)];
                    let _e8276 = bitcast<vec4<f32>>(_e8275);
                    let _e8277 = _e8266.xyz;
                    let _e8281 = _e8271.xyz;
                    let _e8285 = _e8276.xyz;
                    let _e8289 = vec3<f32>((dot(_e8277, _e1308) + _e8266.w), (dot(_e8281, _e1308) + _e8271.w), (dot(_e8285, _e1308) + _e8276.w));
                    let _e8290 = _e8262.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8294 = (_e8290 - abs(_e8289));
                            let _e8299 = min(_e8294.x, min(_e8294.y, _e8294.z));
                            if (_e8299 <= 0f) {
                                phi_28501_ = 0f;
                                break;
                            }
                            if (_e8262.w <= 0f) {
                                phi_28501_ = 1f;
                                break;
                            }
                            let _e8303 = min((_e8299 / _e8262.w), 1f);
                            phi_28501_ = ((_e8303 * _e8303) * (3f - (2f * _e8303)));
                            break;
                        }
                    }
                    let _e8309 = phi_28501_;
                    if (_e8309 <= 0f) {
                        phi_28764_ = _e8252;
                        continue;
                    }
                    let _e8314 = global_6.member[(_e8257 + 4i)];
                    let _e8316 = bitcast<vec4<f32>>(_e8314).xyz;
                    let _e8320 = global_6.member[(_e8257 + 5i)];
                    let _e8321 = bitcast<vec4<f32>>(_e8320);
                    let _e8326 = global_6.member[(_e8257 + 6i)][0u];
                    let _e8327 = bitcast<i32>(_e8326);
                    let _e8328 = dot(_e8277, _e1300);
                    let _e8329 = dot(_e8281, _e1300);
                    let _e8330 = dot(_e8285, _e1300);
                    let _e8331 = vec3<f32>(_e8328, _e8329, _e8330);
                    let _e8337 = ((_e1308 + (_e1300 * _e8321.x)) + (_e1310 * _e8321.y));
                    let _e8352 = clamp(((((vec3<f32>((dot(_e8277, _e8337) + _e8266.w), (dot(_e8281, _e8337) + _e8271.w), (dot(_e8285, _e8337) + _e8276.w)) + _e8290) / max((_e8290 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e8316) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e8316 - vec3<f32>(1f, 1f, 1f)));
                    let _e8353 = vec3<i32>(_e8316);
                    let _e8357 = min(vec3<i32>(_e8352), max((_e8353 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e8359 = (_e8352 - vec3<f32>(_e8357));
                    let _e8360 = (0.488603f * _e8329);
                    let _e8361 = (0.488603f * _e8330);
                    let _e8362 = (0.488603f * _e8328);
                    let _e8363 = (1.092548f * _e8328);
                    let _e8364 = (_e8363 * _e8329);
                    let _e8366 = ((1.092548f * _e8329) * _e8330);
                    let _e8370 = (0.315392f * (((3f * _e8330) * _e8330) - 1f));
                    let _e8371 = (_e8363 * _e8330);
                    let _e8375 = (0.546274f * ((_e8328 * _e8328) - (_e8329 * _e8329)));
                    let _e8376 = (_e8353 - vec3<i32>(1i, 1i, 1i));
                    let _e8377 = min(_e8357, _e8376);
                    let _e8388 = (_e8327 + ((_e8377.x + (_e8353.x * (_e8377.y + (_e8353.y * _e8377.z)))) * 4i));
                    let _e8389 = (vec3<f32>(1f, 1f, 1f) - _e8359);
                    let _e8396 = ((((((vec3<f32>(_e8377) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8316) * _e8290) * 2f) - _e8290) - _e8289);
                    let _e8402 = (dot((_e8396 * inverseSqrt(max(dot(_e8396, _e8396), 0.0000000001f))), _e8331) + 1f);
                    let _e8405 = (_e8389.x * _e8389.y);
                    let _e8412 = (_e8388 + 3i);
                    let _e8416 = global_6.member[_e8412][1u];
                    let _e8421 = (((_e8405 * _e8389.z) * ((0.25f * (_e8402 * _e8402)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8416).y > 0.5f)));
                    let _e8424 = global_6.member[_e8388];
                    let _e8428 = global_6.member[(_e8388 + 1i)];
                    let _e8432 = global_6.member[(_e8388 + 2i)];
                    let _e8435 = global_6.member[_e8412];
                    let _e8437 = unpack2x16float(_e8424.x);
                    let _e8439 = unpack2x16float(_e8424.y);
                    let _e8441 = unpack2x16float(_e8424.z);
                    let _e8443 = unpack2x16float(_e8424.w);
                    let _e8445 = unpack2x16float(_e8428.x);
                    let _e8447 = unpack2x16float(_e8428.y);
                    let _e8449 = unpack2x16float(_e8428.z);
                    let _e8451 = unpack2x16float(_e8428.w);
                    let _e8453 = unpack2x16float(_e8432.x);
                    let _e8455 = unpack2x16float(_e8432.y);
                    let _e8457 = unpack2x16float(_e8432.z);
                    let _e8459 = unpack2x16float(_e8432.w);
                    let _e8461 = unpack2x16float(_e8435.x);
                    let _e8517 = ((((((((((vec3<f32>(_e8437.x, _e8437.y, _e8439.x) * 0.282095f) + (vec3<f32>(_e8439.y, _e8441.x, _e8441.y) * _e8360)) + (vec3<f32>(_e8443.x, _e8443.y, _e8445.x) * _e8361)) + (vec3<f32>(_e8445.y, _e8447.x, _e8447.y) * _e8362)) + (vec3<f32>(_e8449.x, _e8449.y, _e8451.x) * _e8364)) + (vec3<f32>(_e8451.y, _e8453.x, _e8453.y) * _e8366)) + (vec3<f32>(_e8455.x, _e8455.y, _e8457.x) * _e8370)) + (vec3<f32>(_e8457.y, _e8459.x, _e8459.y) * _e8371)) + (vec3<f32>(_e8461.x, _e8461.y, unpack2x16float(_e8435.y).x) * _e8375)) * _e8421);
                    let _e8523 = min((_e8357 + vec3<i32>(1i, 0i, 0i)), _e8376);
                    let _e8532 = (_e8327 + ((_e8523.x + (_e8353.x * (_e8523.y + (_e8353.y * _e8523.z)))) * 4i));
                    let _e8539 = ((((((vec3<f32>(_e8523) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8316) * _e8290) * 2f) - _e8290) - _e8289);
                    let _e8545 = (dot((_e8539 * inverseSqrt(max(dot(_e8539, _e8539), 0.0000000001f))), _e8331) + 1f);
                    let _e8547 = (_e8359.x * _e8389.y);
                    let _e8553 = (_e8532 + 3i);
                    let _e8557 = global_6.member[_e8553][1u];
                    let _e8562 = (((_e8547 * _e8389.z) * ((0.25f * (_e8545 * _e8545)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8557).y > 0.5f)));
                    let _e8565 = global_6.member[_e8532];
                    let _e8569 = global_6.member[(_e8532 + 1i)];
                    let _e8573 = global_6.member[(_e8532 + 2i)];
                    let _e8576 = global_6.member[_e8553];
                    let _e8578 = unpack2x16float(_e8565.x);
                    let _e8580 = unpack2x16float(_e8565.y);
                    let _e8582 = unpack2x16float(_e8565.z);
                    let _e8584 = unpack2x16float(_e8565.w);
                    let _e8586 = unpack2x16float(_e8569.x);
                    let _e8588 = unpack2x16float(_e8569.y);
                    let _e8590 = unpack2x16float(_e8569.z);
                    let _e8592 = unpack2x16float(_e8569.w);
                    let _e8594 = unpack2x16float(_e8573.x);
                    let _e8596 = unpack2x16float(_e8573.y);
                    let _e8598 = unpack2x16float(_e8573.z);
                    let _e8600 = unpack2x16float(_e8573.w);
                    let _e8602 = unpack2x16float(_e8576.x);
                    let _e8658 = ((((((((((vec3<f32>(_e8578.x, _e8578.y, _e8580.x) * 0.282095f) + (vec3<f32>(_e8580.y, _e8582.x, _e8582.y) * _e8360)) + (vec3<f32>(_e8584.x, _e8584.y, _e8586.x) * _e8361)) + (vec3<f32>(_e8586.y, _e8588.x, _e8588.y) * _e8362)) + (vec3<f32>(_e8590.x, _e8590.y, _e8592.x) * _e8364)) + (vec3<f32>(_e8592.y, _e8594.x, _e8594.y) * _e8366)) + (vec3<f32>(_e8596.x, _e8596.y, _e8598.x) * _e8370)) + (vec3<f32>(_e8598.y, _e8600.x, _e8600.y) * _e8371)) + (vec3<f32>(_e8602.x, _e8602.y, unpack2x16float(_e8576.y).x) * _e8375)) * _e8562);
                    let _e8665 = min((_e8357 + vec3<i32>(0i, 1i, 0i)), _e8376);
                    let _e8674 = (_e8327 + ((_e8665.x + (_e8353.x * (_e8665.y + (_e8353.y * _e8665.z)))) * 4i));
                    let _e8681 = ((((((vec3<f32>(_e8665) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8316) * _e8290) * 2f) - _e8290) - _e8289);
                    let _e8687 = (dot((_e8681 * inverseSqrt(max(dot(_e8681, _e8681), 0.0000000001f))), _e8331) + 1f);
                    let _e8689 = (_e8389.x * _e8359.y);
                    let _e8695 = (_e8674 + 3i);
                    let _e8699 = global_6.member[_e8695][1u];
                    let _e8704 = (((_e8689 * _e8389.z) * ((0.25f * (_e8687 * _e8687)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8699).y > 0.5f)));
                    let _e8707 = global_6.member[_e8674];
                    let _e8711 = global_6.member[(_e8674 + 1i)];
                    let _e8715 = global_6.member[(_e8674 + 2i)];
                    let _e8718 = global_6.member[_e8695];
                    let _e8720 = unpack2x16float(_e8707.x);
                    let _e8722 = unpack2x16float(_e8707.y);
                    let _e8724 = unpack2x16float(_e8707.z);
                    let _e8726 = unpack2x16float(_e8707.w);
                    let _e8728 = unpack2x16float(_e8711.x);
                    let _e8730 = unpack2x16float(_e8711.y);
                    let _e8732 = unpack2x16float(_e8711.z);
                    let _e8734 = unpack2x16float(_e8711.w);
                    let _e8736 = unpack2x16float(_e8715.x);
                    let _e8738 = unpack2x16float(_e8715.y);
                    let _e8740 = unpack2x16float(_e8715.z);
                    let _e8742 = unpack2x16float(_e8715.w);
                    let _e8744 = unpack2x16float(_e8718.x);
                    let _e8800 = ((((((((((vec3<f32>(_e8720.x, _e8720.y, _e8722.x) * 0.282095f) + (vec3<f32>(_e8722.y, _e8724.x, _e8724.y) * _e8360)) + (vec3<f32>(_e8726.x, _e8726.y, _e8728.x) * _e8361)) + (vec3<f32>(_e8728.y, _e8730.x, _e8730.y) * _e8362)) + (vec3<f32>(_e8732.x, _e8732.y, _e8734.x) * _e8364)) + (vec3<f32>(_e8734.y, _e8736.x, _e8736.y) * _e8366)) + (vec3<f32>(_e8738.x, _e8738.y, _e8740.x) * _e8370)) + (vec3<f32>(_e8740.y, _e8742.x, _e8742.y) * _e8371)) + (vec3<f32>(_e8744.x, _e8744.y, unpack2x16float(_e8718.y).x) * _e8375)) * _e8704);
                    let _e8807 = min((_e8357 + vec3<i32>(1i, 1i, 0i)), _e8376);
                    let _e8816 = (_e8327 + ((_e8807.x + (_e8353.x * (_e8807.y + (_e8353.y * _e8807.z)))) * 4i));
                    let _e8823 = ((((((vec3<f32>(_e8807) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8316) * _e8290) * 2f) - _e8290) - _e8289);
                    let _e8829 = (dot((_e8823 * inverseSqrt(max(dot(_e8823, _e8823), 0.0000000001f))), _e8331) + 1f);
                    let _e8830 = (_e8359.x * _e8359.y);
                    let _e8836 = (_e8816 + 3i);
                    let _e8840 = global_6.member[_e8836][1u];
                    let _e8845 = (((_e8830 * _e8389.z) * ((0.25f * (_e8829 * _e8829)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8840).y > 0.5f)));
                    let _e8848 = global_6.member[_e8816];
                    let _e8852 = global_6.member[(_e8816 + 1i)];
                    let _e8856 = global_6.member[(_e8816 + 2i)];
                    let _e8859 = global_6.member[_e8836];
                    let _e8861 = unpack2x16float(_e8848.x);
                    let _e8863 = unpack2x16float(_e8848.y);
                    let _e8865 = unpack2x16float(_e8848.z);
                    let _e8867 = unpack2x16float(_e8848.w);
                    let _e8869 = unpack2x16float(_e8852.x);
                    let _e8871 = unpack2x16float(_e8852.y);
                    let _e8873 = unpack2x16float(_e8852.z);
                    let _e8875 = unpack2x16float(_e8852.w);
                    let _e8877 = unpack2x16float(_e8856.x);
                    let _e8879 = unpack2x16float(_e8856.y);
                    let _e8881 = unpack2x16float(_e8856.z);
                    let _e8883 = unpack2x16float(_e8856.w);
                    let _e8885 = unpack2x16float(_e8859.x);
                    let _e8941 = ((((((((((vec3<f32>(_e8861.x, _e8861.y, _e8863.x) * 0.282095f) + (vec3<f32>(_e8863.y, _e8865.x, _e8865.y) * _e8360)) + (vec3<f32>(_e8867.x, _e8867.y, _e8869.x) * _e8361)) + (vec3<f32>(_e8869.y, _e8871.x, _e8871.y) * _e8362)) + (vec3<f32>(_e8873.x, _e8873.y, _e8875.x) * _e8364)) + (vec3<f32>(_e8875.y, _e8877.x, _e8877.y) * _e8366)) + (vec3<f32>(_e8879.x, _e8879.y, _e8881.x) * _e8370)) + (vec3<f32>(_e8881.y, _e8883.x, _e8883.y) * _e8371)) + (vec3<f32>(_e8885.x, _e8885.y, unpack2x16float(_e8859.y).x) * _e8375)) * _e8845);
                    let _e8948 = min((_e8357 + vec3<i32>(0i, 0i, 1i)), _e8376);
                    let _e8957 = (_e8327 + ((_e8948.x + (_e8353.x * (_e8948.y + (_e8353.y * _e8948.z)))) * 4i));
                    let _e8964 = ((((((vec3<f32>(_e8948) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8316) * _e8290) * 2f) - _e8290) - _e8289);
                    let _e8970 = (dot((_e8964 * inverseSqrt(max(dot(_e8964, _e8964), 0.0000000001f))), _e8331) + 1f);
                    let _e8977 = (_e8957 + 3i);
                    let _e8981 = global_6.member[_e8977][1u];
                    let _e8986 = (((_e8405 * _e8359.z) * ((0.25f * (_e8970 * _e8970)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8981).y > 0.5f)));
                    let _e8989 = global_6.member[_e8957];
                    let _e8993 = global_6.member[(_e8957 + 1i)];
                    let _e8997 = global_6.member[(_e8957 + 2i)];
                    let _e9000 = global_6.member[_e8977];
                    let _e9002 = unpack2x16float(_e8989.x);
                    let _e9004 = unpack2x16float(_e8989.y);
                    let _e9006 = unpack2x16float(_e8989.z);
                    let _e9008 = unpack2x16float(_e8989.w);
                    let _e9010 = unpack2x16float(_e8993.x);
                    let _e9012 = unpack2x16float(_e8993.y);
                    let _e9014 = unpack2x16float(_e8993.z);
                    let _e9016 = unpack2x16float(_e8993.w);
                    let _e9018 = unpack2x16float(_e8997.x);
                    let _e9020 = unpack2x16float(_e8997.y);
                    let _e9022 = unpack2x16float(_e8997.z);
                    let _e9024 = unpack2x16float(_e8997.w);
                    let _e9026 = unpack2x16float(_e9000.x);
                    let _e9082 = ((((((((((vec3<f32>(_e9002.x, _e9002.y, _e9004.x) * 0.282095f) + (vec3<f32>(_e9004.y, _e9006.x, _e9006.y) * _e8360)) + (vec3<f32>(_e9008.x, _e9008.y, _e9010.x) * _e8361)) + (vec3<f32>(_e9010.y, _e9012.x, _e9012.y) * _e8362)) + (vec3<f32>(_e9014.x, _e9014.y, _e9016.x) * _e8364)) + (vec3<f32>(_e9016.y, _e9018.x, _e9018.y) * _e8366)) + (vec3<f32>(_e9020.x, _e9020.y, _e9022.x) * _e8370)) + (vec3<f32>(_e9022.y, _e9024.x, _e9024.y) * _e8371)) + (vec3<f32>(_e9026.x, _e9026.y, unpack2x16float(_e9000.y).x) * _e8375)) * _e8986);
                    let _e9089 = min((_e8357 + vec3<i32>(1i, 0i, 1i)), _e8376);
                    let _e9098 = (_e8327 + ((_e9089.x + (_e8353.x * (_e9089.y + (_e8353.y * _e9089.z)))) * 4i));
                    let _e9105 = ((((((vec3<f32>(_e9089) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8316) * _e8290) * 2f) - _e8290) - _e8289);
                    let _e9111 = (dot((_e9105 * inverseSqrt(max(dot(_e9105, _e9105), 0.0000000001f))), _e8331) + 1f);
                    let _e9117 = (_e9098 + 3i);
                    let _e9121 = global_6.member[_e9117][1u];
                    let _e9126 = (((_e8547 * _e8359.z) * ((0.25f * (_e9111 * _e9111)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9121).y > 0.5f)));
                    let _e9129 = global_6.member[_e9098];
                    let _e9133 = global_6.member[(_e9098 + 1i)];
                    let _e9137 = global_6.member[(_e9098 + 2i)];
                    let _e9140 = global_6.member[_e9117];
                    let _e9142 = unpack2x16float(_e9129.x);
                    let _e9144 = unpack2x16float(_e9129.y);
                    let _e9146 = unpack2x16float(_e9129.z);
                    let _e9148 = unpack2x16float(_e9129.w);
                    let _e9150 = unpack2x16float(_e9133.x);
                    let _e9152 = unpack2x16float(_e9133.y);
                    let _e9154 = unpack2x16float(_e9133.z);
                    let _e9156 = unpack2x16float(_e9133.w);
                    let _e9158 = unpack2x16float(_e9137.x);
                    let _e9160 = unpack2x16float(_e9137.y);
                    let _e9162 = unpack2x16float(_e9137.z);
                    let _e9164 = unpack2x16float(_e9137.w);
                    let _e9166 = unpack2x16float(_e9140.x);
                    let _e9222 = ((((((((((vec3<f32>(_e9142.x, _e9142.y, _e9144.x) * 0.282095f) + (vec3<f32>(_e9144.y, _e9146.x, _e9146.y) * _e8360)) + (vec3<f32>(_e9148.x, _e9148.y, _e9150.x) * _e8361)) + (vec3<f32>(_e9150.y, _e9152.x, _e9152.y) * _e8362)) + (vec3<f32>(_e9154.x, _e9154.y, _e9156.x) * _e8364)) + (vec3<f32>(_e9156.y, _e9158.x, _e9158.y) * _e8366)) + (vec3<f32>(_e9160.x, _e9160.y, _e9162.x) * _e8370)) + (vec3<f32>(_e9162.y, _e9164.x, _e9164.y) * _e8371)) + (vec3<f32>(_e9166.x, _e9166.y, unpack2x16float(_e9140.y).x) * _e8375)) * _e9126);
                    let _e9229 = min((_e8357 + vec3<i32>(0i, 1i, 1i)), _e8376);
                    let _e9238 = (_e8327 + ((_e9229.x + (_e8353.x * (_e9229.y + (_e8353.y * _e9229.z)))) * 4i));
                    let _e9245 = ((((((vec3<f32>(_e9229) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8316) * _e8290) * 2f) - _e8290) - _e8289);
                    let _e9251 = (dot((_e9245 * inverseSqrt(max(dot(_e9245, _e9245), 0.0000000001f))), _e8331) + 1f);
                    let _e9257 = (_e9238 + 3i);
                    let _e9261 = global_6.member[_e9257][1u];
                    let _e9266 = (((_e8689 * _e8359.z) * ((0.25f * (_e9251 * _e9251)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9261).y > 0.5f)));
                    let _e9269 = global_6.member[_e9238];
                    let _e9273 = global_6.member[(_e9238 + 1i)];
                    let _e9277 = global_6.member[(_e9238 + 2i)];
                    let _e9280 = global_6.member[_e9257];
                    let _e9282 = unpack2x16float(_e9269.x);
                    let _e9284 = unpack2x16float(_e9269.y);
                    let _e9286 = unpack2x16float(_e9269.z);
                    let _e9288 = unpack2x16float(_e9269.w);
                    let _e9290 = unpack2x16float(_e9273.x);
                    let _e9292 = unpack2x16float(_e9273.y);
                    let _e9294 = unpack2x16float(_e9273.z);
                    let _e9296 = unpack2x16float(_e9273.w);
                    let _e9298 = unpack2x16float(_e9277.x);
                    let _e9300 = unpack2x16float(_e9277.y);
                    let _e9302 = unpack2x16float(_e9277.z);
                    let _e9304 = unpack2x16float(_e9277.w);
                    let _e9306 = unpack2x16float(_e9280.x);
                    let _e9362 = ((((((((((vec3<f32>(_e9282.x, _e9282.y, _e9284.x) * 0.282095f) + (vec3<f32>(_e9284.y, _e9286.x, _e9286.y) * _e8360)) + (vec3<f32>(_e9288.x, _e9288.y, _e9290.x) * _e8361)) + (vec3<f32>(_e9290.y, _e9292.x, _e9292.y) * _e8362)) + (vec3<f32>(_e9294.x, _e9294.y, _e9296.x) * _e8364)) + (vec3<f32>(_e9296.y, _e9298.x, _e9298.y) * _e8366)) + (vec3<f32>(_e9300.x, _e9300.y, _e9302.x) * _e8370)) + (vec3<f32>(_e9302.y, _e9304.x, _e9304.y) * _e8371)) + (vec3<f32>(_e9306.x, _e9306.y, unpack2x16float(_e9280.y).x) * _e8375)) * _e9266);
                    let _e9369 = min((_e8357 + vec3<i32>(1i, 1i, 1i)), _e8376);
                    let _e9378 = (_e8327 + ((_e9369.x + (_e8353.x * (_e9369.y + (_e8353.y * _e9369.z)))) * 4i));
                    let _e9385 = ((((((vec3<f32>(_e9369) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8316) * _e8290) * 2f) - _e8290) - _e8289);
                    let _e9391 = (dot((_e9385 * inverseSqrt(max(dot(_e9385, _e9385), 0.0000000001f))), _e8331) + 1f);
                    let _e9397 = (_e9378 + 3i);
                    let _e9401 = global_6.member[_e9397][1u];
                    let _e9406 = (((_e8830 * _e8359.z) * ((0.25f * (_e9391 * _e9391)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9401).y > 0.5f)));
                    let _e9409 = global_6.member[_e9378];
                    let _e9413 = global_6.member[(_e9378 + 1i)];
                    let _e9417 = global_6.member[(_e9378 + 2i)];
                    let _e9420 = global_6.member[_e9397];
                    let _e9422 = unpack2x16float(_e9409.x);
                    let _e9424 = unpack2x16float(_e9409.y);
                    let _e9426 = unpack2x16float(_e9409.z);
                    let _e9428 = unpack2x16float(_e9409.w);
                    let _e9430 = unpack2x16float(_e9413.x);
                    let _e9432 = unpack2x16float(_e9413.y);
                    let _e9434 = unpack2x16float(_e9413.z);
                    let _e9436 = unpack2x16float(_e9413.w);
                    let _e9438 = unpack2x16float(_e9417.x);
                    let _e9440 = unpack2x16float(_e9417.y);
                    let _e9442 = unpack2x16float(_e9417.z);
                    let _e9444 = unpack2x16float(_e9417.w);
                    let _e9446 = unpack2x16float(_e9420.x);
                    let _e9502 = ((((((((((vec3<f32>(_e9422.x, _e9422.y, _e9424.x) * 0.282095f) + (vec3<f32>(_e9424.y, _e9426.x, _e9426.y) * _e8360)) + (vec3<f32>(_e9428.x, _e9428.y, _e9430.x) * _e8361)) + (vec3<f32>(_e9430.y, _e9432.x, _e9432.y) * _e8362)) + (vec3<f32>(_e9434.x, _e9434.y, _e9436.x) * _e8364)) + (vec3<f32>(_e9436.y, _e9438.x, _e9438.y) * _e8366)) + (vec3<f32>(_e9440.x, _e9440.y, _e9442.x) * _e8370)) + (vec3<f32>(_e9442.y, _e9444.x, _e9444.y) * _e8371)) + (vec3<f32>(_e9446.x, _e9446.y, unpack2x16float(_e9420.y).x) * _e8375)) * _e9406);
                    let _e9507 = (((((((vec4<f32>(_e8517.x, _e8517.y, _e8517.z, _e8421) + vec4<f32>(_e8658.x, _e8658.y, _e8658.z, _e8562)) + vec4<f32>(_e8800.x, _e8800.y, _e8800.z, _e8704)) + vec4<f32>(_e8941.x, _e8941.y, _e8941.z, _e8845)) + vec4<f32>(_e9082.x, _e9082.y, _e9082.z, _e8986)) + vec4<f32>(_e9222.x, _e9222.y, _e9222.z, _e9126)) + vec4<f32>(_e9362.x, _e9362.y, _e9362.z, _e9266)) + vec4<f32>(_e9502.x, _e9502.y, _e9502.z, _e9406));
                    phi_28765_ = _e8252;
                    if (_e9507.w > 0.00001f) {
                        phi_28765_ = mix(_e8252, ((max(_e9507.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e9507.w)) * _e8321.z), vec3(_e8309));
                    }
                    let _e9519 = phi_28765_;
                    phi_28764_ = _e9519;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9521 = phi_28764_;
                    phi_28462_ = _e9521;
                    phi_28461_ = (_e8254 + 1i);
                }
            }
            let _e10002 = local_123;
            phi_28463_ = _e10002;
        }
        let _e9524 = phi_28463_;
        phi_28498_ = (_e9524 * _e2189);
    }
    let _e9527 = phi_28498_;
    let _e9530 = global.member_33[3u];
    phi_28499_ = _e9527;
    if (_e9530 > 0.5f) {
        phi_28499_ = (_e9527 / (vec3<f32>(1f, 1f, 1f) + _e9527));
    }
    let _e9535 = phi_28499_;
    global_35 = vec4<f32>(_e9535.x, _e9535.y, _e9535.z, (((_e493 * _e496) * _e483.w) * _e504));
    let _e9540 = global_37;
    let _e9541 = global_38;
    switch bitcast<i32>(0u) {
        default: {
            if (_e9541.w <= 0f) {
                phi_28500_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_28500_ = (((_e9541.xy / vec2(_e9541.w)) - (_e9540.xy / vec2(_e9540.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e9555 = phi_28500_;
    global_36 = _e9555;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @location(9) param_10: vec4<f32>, @builtin(front_facing) param_11: bool, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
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
    global_31 = param_12;
    global_33 = param_13;
    global_37 = param_14;
    global_38 = param_15;
    function_();
    let _e34 = global_35;
    let _e35 = global_36;
    return FragmentOutput(_e34, _e35);
}
