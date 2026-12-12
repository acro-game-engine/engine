// Generated from mesh_paint_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 40aa56a5e33bb1ea
// glsl-fnv1a64: f3a42055fb35704b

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
    var phi_26090_: vec2<f32>;
    var phi_26091_: vec2<f32>;
    var phi_26092_: vec2<f32>;
    var phi_26093_: vec2<f32>;
    var phi_26094_: vec2<f32>;
    var phi_26095_: vec2<f32>;
    var phi_26096_: vec2<f32>;
    var phi_26097_: vec2<f32>;
    var phi_26098_: vec2<f32>;
    var phi_26099_: vec4<f32>;
    var phi_26100_: vec4<f32>;
    var phi_26101_: vec4<f32>;
    var phi_26272_: vec4<f32>;
    var phi_26250_: vec2<f32>;
    var phi_26223_: vec4<f32>;
    var phi_26203_: vec2<f32>;
    var phi_26178_: vec4<f32>;
    var phi_26159_: vec2<f32>;
    var phi_26140_: vec3<f32>;
    var phi_26120_: vec3<f32>;
    var phi_26102_: vec4<f32>;
    var phi_26105_: vec3<f32>;
    var phi_26103_: f32;
    var local_27: vec3<f32>;
    var phi_27140_: vec2<f32>;
    var phi_27066_: f32;
    var phi_26477_: vec3<f32>;
    var phi_26108_: vec3<f32>;
    var phi_26135_: vec3<f32>;
    var phi_26949_: vec4<f32>;
    var phi_26117_: vec3<f32>;
    var phi_26109_: vec3<f32>;
    var phi_26190_: vec2<f32>;
    var phi_26191_: vec3<f32>;
    var phi_26241_: vec3<f32>;
    var phi_26234_: vec2<f32>;
    var phi_26235_: vec3<f32>;
    var phi_26290_: vec3<f32>;
    var phi_26283_: vec2<f32>;
    var phi_26284_: vec3<f32>;
    var phi_26291_: vec3<f32>;
    var phi_26111_: vec2<f32>;
    var phi_26112_: vec3<f32>;
    var phi_26297_: vec3<f32>;
    var phi_26296_: vec3<f32>;
    var phi_26295_: vec3<f32>;
    var phi_26292_: f32;
    var phi_5365_: bool;
    var phi_26407_: vec3<f32>;
    var phi_26298_: i32;
    var phi_8125_: bool;
    var local_28: i32;
    var local_29: i32;
    var phi_26300_: f32;
    var local_30: i32;
    var local_31: i32;
    var phi_8315_: bool;
    var phi_8322_: bool;
    var phi_8329_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var local_35: f32;
    var phi_26317_: vec2<f32>;
    var phi_26315_: f32;
    var phi_26314_: f32;
    var phi_26313_: i32;
    var local_36: f32;
    var local_37: f32;
    var phi_26305_: f32;
    var phi_26302_: i32;
    var phi_26311_: f32;
    var phi_26308_: i32;
    var local_38: f32;
    var phi_26312_: f32;
    var phi_26316_: f32;
    var phi_26318_: f32;
    var local_39: i32;
    var local_40: i32;
    var local_41: i32;
    var local_42: bool;
    var phi_26329_: f32;
    var phi_8801_: bool;
    var phi_8808_: bool;
    var phi_8815_: bool;
    var local_43: f32;
    var phi_26347_: vec2<f32>;
    var phi_26345_: f32;
    var phi_26344_: f32;
    var phi_26343_: i32;
    var local_44: f32;
    var local_45: f32;
    var phi_26335_: f32;
    var phi_26332_: i32;
    var phi_26341_: f32;
    var phi_26338_: i32;
    var local_46: f32;
    var phi_26342_: f32;
    var phi_26346_: f32;
    var phi_26348_: f32;
    var phi_26374_: f32;
    var phi_26371_: vec3<f32>;
    var phi_26373_: f32;
    var phi_26370_: vec3<f32>;
    var phi_26376_: vec3<f32>;
    var phi_26375_: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_26436_: f32;
    var phi_26435_: f32;
    var phi_26434_: f32;
    var phi_26433_: i32;
    var phi_26443_: f32;
    var phi_26451_: f32;
    var phi_26447_: f32;
    var phi_26442_: f32;
    var phi_26438_: i32;
    var phi_28866_: f32;
    var phi_9304_: bool;
    var phi_9312_: bool;
    var local_49: f32;
    var phi_28870_: f32;
    var phi_28878_: f32;
    var phi_28877_: f32;
    var phi_28875_: f32;
    var phi_28867_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var phi_26437_: f32;
    var phi_26456_: f32;
    var phi_27260_: f32;
    var phi_27259_: f32;
    var phi_27207_: vec3<f32>;
    var phi_26789_: vec4<f32>;
    var phi_26893_: vec4<f32>;
    var phi_26894_: vec4<f32>;
    var phi_26895_: vec4<f32>;
    var phi_26896_: f32;
    var phi_26921_: vec4<f32>;
    var phi_26933_: vec4<f32>;
    var phi_26934_: vec4<f32>;
    var phi_26935_: vec4<f32>;
    var phi_27003_: f32;
    var phi_27362_: f32;
    var phi_28171_: vec3<f32>;
    var phi_28170_: i32;
    var local_54: vec3<f32>;
    var phi_28172_: vec3<f32>;
    var phi_28182_: vec3<f32>;
    var phi_28181_: i32;
    var phi_28859_: f32;
    var phi_28936_: vec3<f32>;
    var phi_28935_: vec3<f32>;
    var local_55: vec3<f32>;
    var phi_28331_: vec3<f32>;
    var phi_28301_: vec3<f32>;
    var phi_28194_: f32;
    var phi_28191_: vec3<f32>;
    var phi_28188_: f32;
    var phi_28187_: f32;
    var phi_28186_: i32;
    var phi_28965_: f32;
    var phi_28962_: vec3<f32>;
    var phi_28963_: f32;
    var phi_28960_: vec3<f32>;
    var phi_28951_: f32;
    var phi_28946_: f32;
    var local_56: f32;
    var local_57: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: vec3<f32>;
    var local_63: f32;
    var local_64: f32;
    var phi_28279_: f32;
    var phi_28260_: vec3<f32>;
    var phi_28251_: f32;
    var phi_28228_: bool;
    var phi_28311_: vec3<f32>;
    var phi_28312_: vec3<f32>;
    var phi_28344_: vec3<f32>;
    var phi_28345_: vec3<f32>;
    var phi_28341_: u32;
    var phi_13190_: bool;
    var phi_13197_: bool;
    var phi_13204_: bool;
    var phi_13211_: bool;
    var phi_28752_: vec2<f32>;
    var phi_28750_: f32;
    var phi_28749_: f32;
    var phi_28748_: i32;
    var local_65: f32;
    var local_66: f32;
    var phi_28740_: f32;
    var phi_28737_: i32;
    var phi_28746_: f32;
    var phi_28743_: i32;
    var local_67: f32;
    var phi_28747_: f32;
    var phi_28751_: f32;
    var phi_13283_: bool;
    var phi_28720_: i32;
    var phi_28719_: i32;
    var phi_28717_: f32;
    var phi_28736_: vec2<f32>;
    var phi_28734_: f32;
    var phi_28733_: f32;
    var phi_28732_: i32;
    var local_68: f32;
    var local_69: f32;
    var phi_28724_: f32;
    var phi_28721_: i32;
    var phi_28730_: f32;
    var phi_28727_: i32;
    var local_70: f32;
    var phi_28731_: f32;
    var phi_28735_: f32;
    var phi_28753_: f32;
    var phi_28816_: vec3<f32>;
    var phi_28343_: vec3<f32>;
    var phi_27033_: vec4<f32>;
    var phi_27047_: vec4<f32>;
    var phi_27048_: vec4<f32>;
    var phi_27049_: vec4<f32>;
    var phi_27216_: f32;
    var phi_27198_: f32;
    var phi_27244_: vec3<f32>;
    var phi_27243_: vec3<f32>;
    var phi_27248_: f32;
    var phi_27247_: f32;
    var phi_27376_: vec3<f32>;
    var phi_27280_: vec3<f32>;
    var phi_27279_: i32;
    var local_71: vec3<f32>;
    var phi_27283_: i32;
    var phi_27284_: i32;
    var phi_27290_: i32;
    var phi_27291_: i32;
    var phi_27334_: vec3<f32>;
    var phi_27322_: vec2<f32>;
    var phi_27298_: vec3<f32>;
    var phi_5945_: bool;
    var phi_27318_: f32;
    var phi_27317_: vec3<f32>;
    var phi_27316_: i32;
    var local_72: vec3<f32>;
    var local_73: f32;
    var phi_27319_: vec3<f32>;
    var phi_27343_: vec3<f32>;
    var phi_27383_: vec3<f32>;
    var phi_27382_: i32;
    var phi_28165_: f32;
    var phi_28880_: vec3<f32>;
    var phi_28879_: vec3<f32>;
    var phi_27384_: vec3<f32>;
    var phi_27407_: i32;
    var phi_27408_: i32;
    var phi_27414_: i32;
    var phi_27415_: i32;
    var phi_27421_: vec3<f32>;
    var phi_27503_: vec3<f32>;
    var phi_27437_: f32;
    var phi_27436_: i32;
    var phi_27438_: f32;
    var phi_27439_: vec3<f32>;
    var phi_27440_: vec3<f32>;
    var phi_27441_: i32;
    var phi_27442_: i32;
    var phi_27448_: vec2<u32>;
    var phi_27450_: vec2<u32>;
    var phi_27453_: vec2<u32>;
    var phi_27454_: vec2<u32>;
    var phi_27455_: i32;
    var phi_27456_: i32;
    var phi_27462_: vec2<u32>;
    var phi_27464_: vec2<u32>;
    var phi_27467_: vec2<u32>;
    var phi_27468_: vec2<u32>;
    var phi_28894_: vec3<f32>;
    var phi_28893_: f32;
    var local_74: f32;
    var local_75: vec3<f32>;
    var phi_6067_: bool;
    var phi_27578_: f32;
    var phi_27577_: vec3<f32>;
    var phi_27576_: i32;
    var local_76: vec3<f32>;
    var local_77: f32;
    var phi_27579_: vec3<f32>;
    var phi_27613_: vec3<f32>;
    var phi_27612_: vec3<f32>;
    var phi_27926_: vec3<f32>;
    var phi_27871_: vec3<f32>;
    var phi_27818_: vec3<f32>;
    var phi_27731_: vec3<f32>;
    var phi_27726_: vec3<f32>;
    var phi_27724_: vec2<f32>;
    var phi_27722_: f32;
    var phi_27719_: vec3<f32>;
    var phi_27717_: vec3<f32>;
    var phi_27716_: f32;
    var phi_27715_: f32;
    var phi_27714_: i32;
    var phi_27736_: vec3<f32>;
    var phi_28917_: vec3<f32>;
    var phi_28923_: f32;
    var phi_28920_: vec3<f32>;
    var phi_28929_: vec3<f32>;
    var phi_28927_: vec3<f32>;
    var phi_28925_: vec2<f32>;
    var phi_28928_: vec3<f32>;
    var phi_28926_: vec3<f32>;
    var phi_28924_: vec2<f32>;
    var phi_28921_: f32;
    var phi_28918_: vec3<f32>;
    var phi_28914_: vec3<f32>;
    var phi_28909_: f32;
    var phi_28904_: f32;
    var local_78: f32;
    var local_79: f32;
    var local_80: f32;
    var local_81: vec3<f32>;
    var local_82: vec3<f32>;
    var local_83: vec3<f32>;
    var phi_27806_: vec3<f32>;
    var local_84: f32;
    var local_85: f32;
    var local_86: f32;
    var local_87: vec3<f32>;
    var local_88: f32;
    var local_89: f32;
    var local_90: vec2<f32>;
    var local_91: vec3<f32>;
    var phi_27727_: vec3<f32>;
    var local_92: vec2<f32>;
    var local_93: vec3<f32>;
    var phi_27732_: vec3<f32>;
    var local_94: f32;
    var local_95: f32;
    var local_96: vec2<f32>;
    var phi_27807_: f32;
    var phi_27797_: vec3<f32>;
    var phi_27788_: vec3<f32>;
    var phi_27779_: f32;
    var phi_27771_: vec3<f32>;
    var phi_27764_: vec3<f32>;
    var phi_27757_: vec2<f32>;
    var phi_27756_: bool;
    var phi_27828_: vec3<f32>;
    var phi_27829_: vec3<f32>;
    var local_97: bool;
    var phi_27898_: vec3<f32>;
    var local_98: i32;
    var phi_27899_: vec3<f32>;
    var phi_28123_: vec3<f32>;
    var phi_28122_: vec3<f32>;
    var phi_27936_: u32;
    var phi_20131_: bool;
    var phi_20138_: bool;
    var phi_20145_: bool;
    var phi_20152_: bool;
    var phi_27972_: vec2<f32>;
    var phi_27970_: f32;
    var phi_27969_: f32;
    var phi_27968_: i32;
    var local_99: f32;
    var local_100: f32;
    var phi_27960_: f32;
    var phi_27957_: i32;
    var phi_27966_: f32;
    var phi_27963_: i32;
    var local_101: f32;
    var phi_27967_: f32;
    var phi_27971_: f32;
    var phi_20224_: bool;
    var phi_27940_: i32;
    var phi_27939_: i32;
    var phi_27937_: f32;
    var phi_27956_: vec2<f32>;
    var phi_27954_: f32;
    var phi_27953_: f32;
    var phi_27952_: i32;
    var local_102: f32;
    var local_103: f32;
    var phi_27944_: f32;
    var phi_27941_: i32;
    var phi_27950_: f32;
    var phi_27947_: i32;
    var local_104: f32;
    var phi_27951_: f32;
    var phi_27955_: f32;
    var phi_27973_: f32;
    var phi_28120_: vec3<f32>;
    var phi_28346_: vec3<f32>;
    var phi_28342_: vec3<f32>;
    var phi_28445_: f32;
    var phi_28448_: f32;
    var phi_28471_: vec3<f32>;
    var phi_28470_: i32;
    var local_105: vec3<f32>;
    var phi_28472_: vec3<f32>;
    var phi_28476_: vec3<f32>;
    var phi_28475_: i32;
    var phi_28712_: f32;
    var phi_28976_: vec3<f32>;
    var phi_28975_: vec3<f32>;
    var phi_28477_: vec3<f32>;
    var phi_28512_: vec3<f32>;
    var phi_28513_: vec3<f32>;
    var phi_28711_: vec2<f32>;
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
            phi_26090_ = _e355.yz;
        } else {
            phi_26090_ = vec2<f32>(_e355.z, -(_e355.y));
        }
        let _e372 = phi_26090_;
        let _e373 = (_e372 + _e362);
        let _e374 = (_e332 > 1.5f);
        if _e374 {
            phi_26091_ = _e355.zx;
        } else {
            phi_26091_ = _e355.xz;
        }
        let _e378 = phi_26091_;
        let _e379 = (_e378 + _e362);
        if _e365 {
            phi_26092_ = _e355.yx;
        } else {
            phi_26092_ = vec2<f32>(_e355.x, -(_e355.y));
        }
        let _e386 = phi_26092_;
        let _e387 = (_e386 + _e362);
        if _e365 {
            phi_26093_ = _e357.yz;
        } else {
            phi_26093_ = vec2<f32>(_e357.z, -(_e357.y));
        }
        let _e394 = phi_26093_;
        if _e365 {
            phi_26094_ = _e359.yz;
        } else {
            phi_26094_ = vec2<f32>(_e359.z, -(_e359.y));
        }
        let _e401 = phi_26094_;
        let _e406 = vec4<f32>(_e394.x, _e394.y, _e401.x, _e401.y);
        if _e374 {
            phi_26095_ = _e357.zx;
        } else {
            phi_26095_ = _e357.xz;
        }
        let _e410 = phi_26095_;
        if _e374 {
            phi_26096_ = _e359.zx;
        } else {
            phi_26096_ = _e359.xz;
        }
        let _e414 = phi_26096_;
        let _e419 = vec4<f32>(_e410.x, _e410.y, _e414.x, _e414.y);
        if _e365 {
            phi_26097_ = _e357.yx;
        } else {
            phi_26097_ = vec2<f32>(_e357.x, -(_e357.y));
        }
        let _e426 = phi_26097_;
        if _e365 {
            phi_26098_ = _e359.yx;
        } else {
            phi_26098_ = vec2<f32>(_e359.x, -(_e359.y));
        }
        let _e433 = phi_26098_;
        let _e438 = vec4<f32>(_e426.x, _e426.y, _e433.x, _e433.y);
        phi_26099_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e353.x > 0f) {
            let _e443 = textureSampleGrad(global_27, global_8, _e373, _e406.xy, _e406.zw);
            phi_26099_ = (_e443 * _e353.x);
        }
        let _e446 = phi_26099_;
        phi_26100_ = _e446;
        if (_e353.y > 0f) {
            let _e451 = textureSampleGrad(global_27, global_8, _e379, _e419.xy, _e419.zw);
            phi_26100_ = (_e446 + (_e451 * _e353.y));
        }
        let _e455 = phi_26100_;
        phi_26101_ = _e455;
        if (_e353.z > 0f) {
            let _e460 = textureSampleGrad(global_27, global_8, _e387, _e438.xy, _e438.zw);
            phi_26101_ = (_e455 + (_e460 * _e353.z));
        }
        let _e464 = phi_26101_;
        phi_26272_ = _e438;
        phi_26250_ = _e387;
        phi_26223_ = _e419;
        phi_26203_ = _e379;
        phi_26178_ = _e406;
        phi_26159_ = _e373;
        phi_26140_ = _e353;
        phi_26120_ = _e341;
        phi_26102_ = _e464;
    } else {
        let _e465 = textureSample(global_27, global_8, _e325);
        phi_26272_ = vec4<f32>();
        phi_26250_ = vec2<f32>();
        phi_26223_ = vec4<f32>();
        phi_26203_ = vec2<f32>();
        phi_26178_ = vec4<f32>();
        phi_26159_ = vec2<f32>();
        phi_26140_ = vec3<f32>();
        phi_26120_ = vec3<f32>();
        phi_26102_ = _e465;
    }
    let _e467 = phi_26272_;
    let _e469 = phi_26250_;
    let _e471 = phi_26223_;
    let _e473 = phi_26203_;
    let _e475 = phi_26178_;
    let _e477 = phi_26159_;
    let _e479 = phi_26140_;
    let _e481 = phi_26120_;
    let _e483 = phi_26102_;
    let _e484 = global_28;
    let _e485 = _e484.xyz;
    let _e487 = global_11.member;
    let _e490 = _e483.xyz;
    let _e494 = global_11.member[3u];
    let _e499 = global_11.member_6[0u];
    if ((_e494 * _e483.w) < _e499) {
        discard;
    }
    let _e502 = global_28[3u];
    let _e503 = global_29;
    let _e505 = (((_e485 * _e487.xyz) * _e490) * _e503.xyz);
    let _e507 = global_29[3u];
    let _e511 = global_11.member_1[0u];
    phi_26105_ = _e505;
    if (_e511 > 0.5f) {
        let _e513 = global_20;
        let _e516 = floor((_e513.xz * vec2<f32>(0.5f, 0.5f)));
        let _e520 = abs((_e516.x + _e516.y));
        phi_26105_ = (_e505 * select(0.75f, 1f, ((_e520 - (floor((_e520 / 2f)) * 2f)) < 0.5f)));
    }
    let _e529 = phi_26105_;
    let _e532 = global_11.member_3[3u];
    phi_27140_ = vec2<f32>(0f, 0f);
    phi_27066_ = 0f;
    phi_26477_ = _e529;
    if (_e532 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e537 = global_11.member_2[3u];
                let _e539 = vec4<f32>(_e537, _e532, 0f, 0f).xyy;
                let _e541 = floor((_e539 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e543 = (_e539 - (_e541 * 65536f));
                let _e545 = floor((_e543 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e547 = (_e543 - (_e545 * 256f));
                let _e559 = (_e541.y - 128f);
                let _e566 = (floor((_e559 * 0.03125f)) * 0.33333334f);
                let _e570 = global_12;
                let _e571 = normalize(_e570);
                let _e572 = global_13;
                let _e573 = _e572.xyz;
                let _e574 = dot(_e571, _e573);
                let _e580 = ((_e574 / max(length((_e573 - (_e571 * _e574))), 0.000001f)) * 25.5f);
                local_27 = ((vec3<f32>(_e547.x, _e545.x, _e541.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_106 = (vec2<f32>(_e547.y, _e545.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e580) < -2f) {
                    phi_26103_ = 0f;
                    break;
                }
                let _e583 = global_14;
                let _e584 = (_e583 * (4f * exp2(((_e559 - (floor((_e559 / 32f)) * 32f)) * 0.33333334f))));
                let _e585 = floor(_e584);
                let _e586 = (_e584 - _e585);
                let _e590 = ((_e586 * _e586) * (vec3<f32>(3f, 3f, 3f) - (_e586 * 2f)));
                let _e592 = bitcast<vec3<u32>>(vec3<i32>(_e585));
                let _e601 = ((((_e592.x * 1597334677u) ^ (_e592.y * 3812015801u)) ^ (_e592.z * 2798796415u)) * 1597334677u);
                let _e610 = bitcast<vec3<u32>>(vec3<i32>((_e585 + vec3<f32>(1f, 0f, 0f))));
                let _e619 = ((((_e610.x * 1597334677u) ^ (_e610.y * 3812015801u)) ^ (_e610.z * 2798796415u)) * 1597334677u);
                let _e630 = bitcast<vec3<u32>>(vec3<i32>((_e585 + vec3<f32>(0f, 1f, 0f))));
                let _e639 = ((((_e630.x * 1597334677u) ^ (_e630.y * 3812015801u)) ^ (_e630.z * 2798796415u)) * 1597334677u);
                let _e648 = bitcast<vec3<u32>>(vec3<i32>((_e585 + vec3<f32>(1f, 1f, 0f))));
                let _e657 = ((((_e648.x * 1597334677u) ^ (_e648.y * 3812015801u)) ^ (_e648.z * 2798796415u)) * 1597334677u);
                let _e669 = bitcast<vec3<u32>>(vec3<i32>((_e585 + vec3<f32>(0f, 0f, 1f))));
                let _e678 = ((((_e669.x * 1597334677u) ^ (_e669.y * 3812015801u)) ^ (_e669.z * 2798796415u)) * 1597334677u);
                let _e687 = bitcast<vec3<u32>>(vec3<i32>((_e585 + vec3<f32>(1f, 0f, 1f))));
                let _e696 = ((((_e687.x * 1597334677u) ^ (_e687.y * 3812015801u)) ^ (_e687.z * 2798796415u)) * 1597334677u);
                let _e706 = bitcast<vec3<u32>>(vec3<i32>((_e585 + vec3<f32>(0f, 1f, 1f))));
                let _e715 = ((((_e706.x * 1597334677u) ^ (_e706.y * 3812015801u)) ^ (_e706.z * 2798796415u)) * 1597334677u);
                let _e724 = bitcast<vec3<u32>>(vec3<i32>((_e585 + vec3<f32>(1f, 1f, 1f))));
                let _e733 = ((((_e724.x * 1597334677u) ^ (_e724.y * 3812015801u)) ^ (_e724.z * 2798796415u)) * 1597334677u);
                let _e746 = ((_e584 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e747 = floor(_e746);
                let _e748 = (_e746 - _e747);
                let _e752 = ((_e748 * _e748) * (vec3<f32>(3f, 3f, 3f) - (_e748 * 2f)));
                let _e754 = bitcast<vec3<u32>>(vec3<i32>(_e747));
                let _e763 = ((((_e754.x * 1597334677u) ^ (_e754.y * 3812015801u)) ^ (_e754.z * 2798796415u)) * 1597334677u);
                let _e772 = bitcast<vec3<u32>>(vec3<i32>((_e747 + vec3<f32>(1f, 0f, 0f))));
                let _e781 = ((((_e772.x * 1597334677u) ^ (_e772.y * 3812015801u)) ^ (_e772.z * 2798796415u)) * 1597334677u);
                let _e792 = bitcast<vec3<u32>>(vec3<i32>((_e747 + vec3<f32>(0f, 1f, 0f))));
                let _e801 = ((((_e792.x * 1597334677u) ^ (_e792.y * 3812015801u)) ^ (_e792.z * 2798796415u)) * 1597334677u);
                let _e810 = bitcast<vec3<u32>>(vec3<i32>((_e747 + vec3<f32>(1f, 1f, 0f))));
                let _e819 = ((((_e810.x * 1597334677u) ^ (_e810.y * 3812015801u)) ^ (_e810.z * 2798796415u)) * 1597334677u);
                let _e831 = bitcast<vec3<u32>>(vec3<i32>((_e747 + vec3<f32>(0f, 0f, 1f))));
                let _e840 = ((((_e831.x * 1597334677u) ^ (_e831.y * 3812015801u)) ^ (_e831.z * 2798796415u)) * 1597334677u);
                let _e849 = bitcast<vec3<u32>>(vec3<i32>((_e747 + vec3<f32>(1f, 0f, 1f))));
                let _e858 = ((((_e849.x * 1597334677u) ^ (_e849.y * 3812015801u)) ^ (_e849.z * 2798796415u)) * 1597334677u);
                let _e868 = bitcast<vec3<u32>>(vec3<i32>((_e747 + vec3<f32>(0f, 1f, 1f))));
                let _e877 = ((((_e868.x * 1597334677u) ^ (_e868.y * 3812015801u)) ^ (_e868.z * 2798796415u)) * 1597334677u);
                let _e886 = bitcast<vec3<u32>>(vec3<i32>((_e747 + vec3<f32>(1f, 1f, 1f))));
                let _e895 = ((((_e886.x * 1597334677u) ^ (_e886.y * 3812015801u)) ^ (_e886.z * 2798796415u)) * 1597334677u);
                let _e908 = mix(0.45f, 0.05f, _e566);
                phi_26103_ = smoothstep(-(_e908), _e908, ((_e580 + -24.45f) + ((((mix(mix(mix((f32(((_e601 ^ (_e601 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e619 ^ (_e619 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e590.x), mix((f32(((_e639 ^ (_e639 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e657 ^ (_e657 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e590.x), _e590.y), mix(mix((f32(((_e678 ^ (_e678 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e696 ^ (_e696 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e590.x), mix((f32(((_e715 ^ (_e715 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e733 ^ (_e733 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e590.x), _e590.y), _e590.z) * 0.65f) + (mix(mix(mix((f32(((_e763 ^ (_e763 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e781 ^ (_e781 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e752.x), mix((f32(((_e801 ^ (_e801 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e819 ^ (_e819 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e752.x), _e752.y), mix(mix((f32(((_e840 ^ (_e840 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e858 ^ (_e858 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e752.x), mix((f32(((_e877 ^ (_e877 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e895 ^ (_e895 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e752.x), _e752.y), _e752.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e566))));
                break;
            }
        }
        let _e917 = phi_26103_;
        let _e919 = local_27;
        let _e9585 = local_106;
        phi_27140_ = _e9585;
        phi_27066_ = _e917;
        phi_26477_ = mix(_e529, ((_e485 * _e919) * mix(vec3<f32>(1f, 1f, 1f), (_e490 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e917));
    }
    let _e927 = phi_27140_;
    let _e929 = phi_27066_;
    let _e931 = phi_26477_;
    let _e932 = global_12;
    let _e933 = normalize(_e932);
    let _e936 = global_11.member_6[3u];
    let _e937 = (_e936 < -0.5f);
    phi_26949_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_26117_ = _e481;
    phi_26109_ = _e933;
    if _e937 {
        let _e938 = textureSample(global_25, global_8, _e311);
        let _e939 = global_13;
        let _e940 = _e939.xyz;
        let _e943 = (_e940 - (_e933 * dot(_e933, _e940)));
        phi_26108_ = _e933;
        if (dot(_e943, _e943) > 0.000000000001f) {
            let _e946 = normalize(_e943);
            let _e949 = global_13[3u];
            phi_26108_ = normalize((((_e946 * ((_e938.x * 2f) - 1f)) + ((cross(_e933, _e946) * select(1f, -1f, (_e949 < 0f))) * ((_e938.y * 2f) - 1f))) + (_e933 * ((_e938.z * 2f) - 1f))));
        }
        let _e969 = phi_26108_;
        phi_26135_ = _e481;
        if _e329 {
            let _e970 = global_15;
            let _e971 = global_16;
            let _e972 = global_17;
            phi_26135_ = normalize((transpose(mat3x3<f32>(_e970, _e971, _e972)) * _e969));
        }
        let _e978 = phi_26135_;
        phi_26949_ = _e938;
        phi_26117_ = _e978;
        phi_26109_ = _e969;
    }
    let _e980 = phi_26949_;
    let _e982 = phi_26117_;
    let _e984 = phi_26109_;
    let _e987 = global_11.member_6[1u];
    let _e988 = (_e987 > 0.5f);
    if (_e988 && _e329) {
        let _e992 = global_11.member_7[1u];
        let _e995 = ((_e992 > 0.5f) && (_e992 < 1.5f));
        let _e997 = sign((_e982 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_26241_ = vec3<f32>(0f, 0f, 0f);
        if (_e479.x > 0f) {
            let _e1000 = vec3(_e995);
            let _e1001 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1000);
            let _e1002 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1000);
            let _e1004 = vec3<f32>(_e997.x, 0f, 0f);
            let _e1007 = textureSampleGrad(global_18, global_8, _e477, _e475.xy, _e475.zw);
            let _e1010 = global_11.member_6[2u];
            if (_e1010 > 0.5f) {
                if (_e1010 > 1.5f) {
                    phi_26190_ = _e1007.xw;
                } else {
                    phi_26190_ = _e1007.xy;
                }
                let _e1016 = phi_26190_;
                let _e1018 = ((_e1016 * 2f) - vec2<f32>(1f, 1f));
                phi_26191_ = vec3<f32>(_e1018.x, _e1018.y, sqrt(clamp((1f - dot(_e1018, _e1018)), 0f, 1f)));
            } else {
                phi_26191_ = ((_e1007.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1030 = phi_26191_;
            let _e1033 = global_11.member_4[2u];
            let _e1035 = (_e1030.xy * _e1033);
            let _e1040 = vec3<f32>(_e1035.x, _e1030.y, _e1030.z);
            let _e1050 = (vec3<f32>(dot(_e982, _e1001), dot(_e982, _e1002), dot(_e982, _e1004)) + vec3<f32>(0f, 0f, 1f));
            let _e1051 = (vec3<f32>(_e1040.x, _e1035.y, _e1040.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1057 = (((_e1050 * dot(_e1050, _e1051)) / vec3(_e1050.z)) - _e1051);
            phi_26241_ = ((((_e1001 * _e1057.x) + (_e1002 * _e1057.y)) + (_e1004 * _e1057.z)) * _e479.x);
        }
        let _e1068 = phi_26241_;
        phi_26290_ = _e1068;
        if (_e479.y > 0f) {
            let _e1072 = vec3((_e992 > 1.5f));
            let _e1073 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1072);
            let _e1074 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1072);
            let _e1076 = vec3<f32>(0f, _e997.y, 0f);
            let _e1079 = textureSampleGrad(global_18, global_8, _e473, _e471.xy, _e471.zw);
            let _e1082 = global_11.member_6[2u];
            if (_e1082 > 0.5f) {
                if (_e1082 > 1.5f) {
                    phi_26234_ = _e1079.xw;
                } else {
                    phi_26234_ = _e1079.xy;
                }
                let _e1088 = phi_26234_;
                let _e1090 = ((_e1088 * 2f) - vec2<f32>(1f, 1f));
                phi_26235_ = vec3<f32>(_e1090.x, _e1090.y, sqrt(clamp((1f - dot(_e1090, _e1090)), 0f, 1f)));
            } else {
                phi_26235_ = ((_e1079.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1102 = phi_26235_;
            let _e1105 = global_11.member_4[2u];
            let _e1107 = (_e1102.xy * _e1105);
            let _e1112 = vec3<f32>(_e1107.x, _e1102.y, _e1102.z);
            let _e1122 = (vec3<f32>(dot(_e982, _e1073), dot(_e982, _e1074), dot(_e982, _e1076)) + vec3<f32>(0f, 0f, 1f));
            let _e1123 = (vec3<f32>(_e1112.x, _e1107.y, _e1112.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1129 = (((_e1122 * dot(_e1122, _e1123)) / vec3(_e1122.z)) - _e1123);
            phi_26290_ = (_e1068 + ((((_e1073 * _e1129.x) + (_e1074 * _e1129.y)) + (_e1076 * _e1129.z)) * _e479.y));
        }
        let _e1141 = phi_26290_;
        phi_26291_ = _e1141;
        if (_e479.z > 0f) {
            let _e1144 = vec3(_e995);
            let _e1145 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1144);
            let _e1146 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1144);
            let _e1148 = vec3<f32>(0f, 0f, _e997.z);
            let _e1151 = textureSampleGrad(global_18, global_8, _e469, _e467.xy, _e467.zw);
            let _e1154 = global_11.member_6[2u];
            if (_e1154 > 0.5f) {
                if (_e1154 > 1.5f) {
                    phi_26283_ = _e1151.xw;
                } else {
                    phi_26283_ = _e1151.xy;
                }
                let _e1160 = phi_26283_;
                let _e1162 = ((_e1160 * 2f) - vec2<f32>(1f, 1f));
                phi_26284_ = vec3<f32>(_e1162.x, _e1162.y, sqrt(clamp((1f - dot(_e1162, _e1162)), 0f, 1f)));
            } else {
                phi_26284_ = ((_e1151.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1174 = phi_26284_;
            let _e1177 = global_11.member_4[2u];
            let _e1179 = (_e1174.xy * _e1177);
            let _e1184 = vec3<f32>(_e1179.x, _e1174.y, _e1174.z);
            let _e1194 = (vec3<f32>(dot(_e982, _e1145), dot(_e982, _e1146), dot(_e982, _e1148)) + vec3<f32>(0f, 0f, 1f));
            let _e1195 = (vec3<f32>(_e1184.x, _e1179.y, _e1184.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1201 = (((_e1194 * dot(_e1194, _e1195)) / vec3(_e1194.z)) - _e1195);
            phi_26291_ = (_e1141 + ((((_e1145 * _e1201.x) + (_e1146 * _e1201.y)) + (_e1148 * _e1201.z)) * _e479.z));
        }
        let _e1213 = phi_26291_;
        let _e1214 = global_15;
        let _e1215 = global_16;
        let _e1216 = global_17;
        let _e1219 = cross(_e1214, _e1215);
        phi_26295_ = normalize(((mat3x3<f32>(cross(_e1215, _e1216), cross(_e1216, _e1214), _e1219) * _e1213) * select(1f, -1f, (dot(_e1219, _e1216) < 0f))));
    } else {
        phi_26296_ = _e984;
        if _e988 {
            let _e1227 = global_13;
            let _e1228 = _e1227.xyz;
            let _e1231 = (_e1228 - (_e984 * dot(_e984, _e1228)));
            phi_26297_ = _e984;
            if (dot(_e1231, _e1231) > 0.000000000001f) {
                let _e1234 = normalize(_e1231);
                let _e1237 = global_13[3u];
                let _e1241 = textureSample(global_18, global_8, _e325);
                let _e1244 = global_11.member_6[2u];
                if (_e1244 > 0.5f) {
                    if (_e1244 > 1.5f) {
                        phi_26111_ = _e1241.xw;
                    } else {
                        phi_26111_ = _e1241.xy;
                    }
                    let _e1250 = phi_26111_;
                    let _e1252 = ((_e1250 * 2f) - vec2<f32>(1f, 1f));
                    phi_26112_ = vec3<f32>(_e1252.x, _e1252.y, sqrt(clamp((1f - dot(_e1252, _e1252)), 0f, 1f)));
                } else {
                    phi_26112_ = ((_e1241.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1264 = phi_26112_;
                let _e1267 = global_11.member_4[2u];
                let _e1269 = (_e1264.xy * _e1267);
                phi_26297_ = normalize((((_e1234 * _e1269.x) + ((cross(_e984, _e1234) * select(1f, -1f, (_e1237 < 0f))) * _e1269.y)) + (_e984 * _e1264.z)));
            }
            let _e1280 = phi_26297_;
            phi_26296_ = _e1280;
        }
        let _e1282 = phi_26296_;
        phi_26295_ = _e1282;
    }
    let _e1284 = phi_26295_;
    let _e1287 = global_11.member_5[3u];
    let _e1288 = (_e1287 > 0.5f);
    if _e1288 {
        let _e1291 = global_11.member_1[2u];
        phi_26292_ = clamp(_e1291, 0f, 1f);
    } else {
        phi_26292_ = 0f;
    }
    let _e1294 = phi_26292_;
    phi_5365_ = _e1288;
    if _e1288 {
        let _e1295 = global_30;
        phi_5365_ = !(_e1295);
    }
    let _e1298 = phi_5365_;
    phi_26407_ = _e1284;
    if (_e1298 && (_e1294 <= 0f)) {
        phi_26407_ = -(_e1284);
    }
    let _e1303 = phi_26407_;
    let _e1305 = global.member_4;
    let _e1307 = normalize(_e1305.xyz);
    let _e1309 = global.member_6;
    let _e1310 = _e1309.xyz;
    let _e1311 = global_20;
    let _e1312 = (_e1310 - _e1311);
    let _e1313 = normalize(_e1312);
    let _e1315 = normalize((_e1307 + _e1313));
    let _e1316 = global_30;
    let _e1318 = (_e933 * select(-1f, 1f, _e1316));
    let _e1320 = global_31[0u];
    let _e1321 = (_e1320 > 0.5f);
    let _e1324 = global.member_5[3u];
    phi_27259_ = 1f;
    phi_27207_ = _e931;
    if ((_e1324 > 0.5f) && _e1321) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1330 = global.member_21[0u];
                let _e1331 = i32(_e1330);
                let _e1333 = global.member_20;
                let _e1338 = global.member_20[3u];
                let _e1339 = (dot(_e1333.xyz, _e1311) + _e1338);
                phi_26298_ = 0i;
                local_47 = _e1339;
                local_48 = _e1339;
                local_49 = _e1339;
                loop {
                    let _e1341 = phi_26298_;
                    local_28 = _e1341;
                    local_29 = _e1341;
                    local_30 = _e1341;
                    local_31 = _e1341;
                    local_32 = _e1341;
                    local_33 = _e1341;
                    local_34 = _e1341;
                    local_39 = _e1341;
                    local_40 = _e1341;
                    local_41 = _e1341;
                    let _e1343 = (_e1341 < (_e1331 - 1i));
                    phi_8125_ = _e1343;
                    if _e1343 {
                        let _e1346 = global.member_16[_e1341];
                        phi_8125_ = (_e1339 > _e1346);
                    }
                    let _e1349 = phi_8125_;
                    if _e1349 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_26298_ = (_e1341 + 1i);
                    }
                }
                let _e1353 = local_28;
                let _e1355 = global.member_16[_e1353];
                if (_e1339 > _e1355) {
                    phi_26376_ = vec3<f32>(1f, 1f, 1f);
                    phi_26375_ = 1f;
                    break;
                }
                let _e1357 = dot(_e1318, _e1307);
                let _e1361 = sqrt(max((1f - (_e1357 * _e1357)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1365 = global.member_25[2u];
                        let _e1366 = (_e1365 <= 0f);
                        local_35 = _e1365;
                        local_42 = _e1366;
                        local_43 = _e1365;
                        if _e1366 {
                            let _e1369 = global.member_22[2u];
                            phi_26300_ = _e1369;
                            break;
                        }
                        let _e1372 = global.member_14[0i];
                        let _e1375 = local_29;
                        let _e1377 = global.member_14[_e1375];
                        let _e1397 = global.member_25[3u];
                        phi_26300_ = max((_e1397 * (length(vec3<f32>(_e1377[0].x, _e1377[1].x, _e1377[2].x)) / length(vec3<f32>(_e1372[0].x, _e1372[1].x, _e1372[2].x)))), min(_e1397, 1f));
                        break;
                    }
                }
                let _e1402 = phi_26300_;
                let _e1405 = local_30;
                let _e1407 = global.member_18[_e1405];
                let _e1412 = (_e1311 + (_e1318 * (_e1407 * (1f + (_e1402 * _e1361)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1416 = local_31;
                        let _e1418 = global.member_14[_e1416];
                        let _e1423 = (_e1418 * vec4<f32>(_e1412.x, _e1412.y, _e1412.z, 1f));
                        let _e1425 = (_e1423.x < 0f);
                        phi_8315_ = _e1425;
                        if !(_e1425) {
                            phi_8315_ = (_e1423.x > 1f);
                        }
                        let _e1429 = phi_8315_;
                        phi_8322_ = _e1429;
                        if !(_e1429) {
                            phi_8322_ = (_e1423.y < 0f);
                        }
                        let _e1434 = phi_8322_;
                        phi_8329_ = _e1434;
                        if !(_e1434) {
                            phi_8329_ = (_e1423.y > 1f);
                        }
                        let _e1439 = phi_8329_;
                        if _e1439 {
                            phi_26318_ = 1f;
                            break;
                        }
                        let _e1441 = local_32;
                        let _e1445 = local_33;
                        let _e1451 = global.member_23;
                        let _e1452 = _e1451.xy;
                        let _e1453 = (vec2<f32>(f32((_e1441 & 1i)), f32((_e1445 >> bitcast<u32>(1i)))) * _e1452);
                        let _e1458 = local_34;
                        let _e1460 = global.member_19[_e1458];
                        let _e1461 = (min(_e1423.z, 1f) - _e1460);
                        let _e1464 = (_e1453 + (_e1423.xy * _e1452));
                        let _e1466 = global.member_22;
                        let _e1467 = _e1466.xy;
                        let _e1468 = (_e1467 * 0.5f);
                        let _e1469 = (_e1453 + _e1468);
                        let _e1471 = ((_e1453 + _e1452) - _e1468);
                        let _e1476 = vec4<f32>(_e1469.x, _e1469.y, _e1471.x, _e1471.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1479 = local_35;
                                let _e1480 = i32(_e1479);
                                if (_e1480 > 0i) {
                                    let _e1483 = global_3;
                                    let _e1487 = global.member_10[3u];
                                    let _e1495 = (fract((52.982918f * fract(dot((_e1483.xy + vec2((5.588238f * _e1487))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_26317_ = vec2<f32>(cos(_e1495), sin(_e1495));
                                    phi_26315_ = 0f;
                                    phi_26314_ = 0f;
                                    phi_26313_ = 0i;
                                    loop {
                                        let _e1502 = phi_26317_;
                                        let _e1504 = phi_26315_;
                                        let _e1506 = phi_26314_;
                                        let _e1508 = phi_26313_;
                                        local_36 = _e1506;
                                        local_37 = _e1504;
                                        if (_e1508 < _e1480) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1512 = ((f32(_e1508) + 0.5f) * (1f / f32(_e1480)));
                                            let _e1516 = (1f - (0.5f * _e1512));
                                            let _e1521 = clamp((_e1464 + ((_e1502 * sqrt(_e1512)) * (_e1467 * _e1402))), _e1476.xy, _e1476.zw);
                                            let _e1526 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1521.x, _e1521.y, _e1461).xy, _e1461);
                                            phi_26317_ = vec2<f32>(((_e1502.x * -0.7373688f) - (_e1502.y * 0.6754903f)), ((_e1502.x * 0.6754903f) + (_e1502.y * -0.7373688f)));
                                            phi_26315_ = (_e1504 + _e1516);
                                            phi_26314_ = (_e1506 + (_e1516 * _e1526));
                                            phi_26313_ = (_e1508 + 1i);
                                        }
                                    }
                                    let _e1541 = local_36;
                                    let _e1543 = local_37;
                                    phi_26316_ = (_e1541 / _e1543);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1548 = global.member_22[2u];
                                        let _e1549 = i32(_e1548);
                                        if (_e1549 <= 0i) {
                                            let _e1553 = clamp(_e1464, _e1476.xy, _e1476.zw);
                                            let _e1558 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1553.x, _e1553.y, _e1461).xy, _e1461);
                                            phi_26312_ = _e1558;
                                            break;
                                        }
                                        let _e1560 = ((_e1464 / _e1467) + vec2<f32>(0.5f, 0.5f));
                                        let _e1561 = floor(_e1560);
                                        let _e1562 = (_e1560 - _e1561);
                                        let _e1564 = (_e1549 == 1i);
                                        if _e1564 {
                                            let _e1565 = (_e1562 * 2f);
                                            local_23[0i] = (vec2<f32>(3f, 3f) - _e1565);
                                            local_23[1i] = (vec2<f32>(1f, 1f) + _e1565);
                                            let _e1571 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(2f, 2f) - _e1562) / _e1571) - vec2<f32>(1f, 1f));
                                            let _e1575 = local_23[1i];
                                            local_24[1i] = ((_e1562 / _e1575) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1579 = (_e1562 * 3f);
                                            local_23[0i] = (vec2<f32>(4f, 4f) - _e1579);
                                            local_23[1i] = vec2<f32>(7f, 7f);
                                            local_23[2i] = (vec2<f32>(1f, 1f) + _e1579);
                                            let _e1587 = local_23[0i];
                                            local_24[0i] = (((vec2<f32>(3f, 3f) - (_e1562 * 2f)) / _e1587) - vec2<f32>(2f, 2f));
                                            let _e1592 = local_23[1i];
                                            local_24[1i] = ((vec2<f32>(3f, 3f) + _e1562) / _e1592);
                                            let _e1595 = local_23[2i];
                                            local_24[2i] = ((_e1562 / _e1595) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1600 = select(3i, 2i, _e1564);
                                        phi_26305_ = 0f;
                                        phi_26302_ = 0i;
                                        loop {
                                            let _e1602 = phi_26305_;
                                            let _e1604 = phi_26302_;
                                            local_38 = _e1602;
                                            if (_e1604 < _e1600) {
                                                phi_26311_ = _e1602;
                                                phi_26308_ = 0i;
                                                loop {
                                                    let _e1607 = phi_26311_;
                                                    let _e1609 = phi_26308_;
                                                    local_107 = _e1607;
                                                    if (_e1609 < _e1600) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1613 = local_24[_e1609][0u];
                                                        let _e1616 = local_24[_e1604][1u];
                                                        let _e1622 = clamp((_e1467 * ((_e1561 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1613, _e1616))), _e1476.xy, _e1476.zw);
                                                        let _e1625 = local_23[_e1609][0u];
                                                        let _e1628 = local_23[_e1604][1u];
                                                        let _e1634 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1622.x, _e1622.y, _e1461).xy, _e1461);
                                                        phi_26311_ = (_e1607 + ((_e1625 * _e1628) * _e1634));
                                                        phi_26308_ = (_e1609 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9632 = local_107;
                                                phi_26305_ = _e9632;
                                                phi_26302_ = (_e1604 + 1i);
                                            }
                                        }
                                        let _e1640 = local_38;
                                        phi_26312_ = (_e1640 * select(0.0069444445f, 0.0625f, _e1564));
                                        break;
                                    }
                                }
                                let _e1643 = phi_26312_;
                                phi_26316_ = _e1643;
                                break;
                            }
                        }
                        let _e1645 = phi_26316_;
                        phi_26318_ = _e1645;
                        break;
                    }
                }
                let _e1647 = phi_26318_;
                local_25 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1649 = local_39;
                let _e1651 = local_25[_e1649];
                let _e1654 = local_40;
                let _e1656 = global.member_17[_e1654];
                phi_26373_ = _e1647;
                phi_26370_ = _e1651;
                if (_e1339 > _e1656) {
                    let _e1660 = ((_e1339 - _e1656) / (_e1355 - _e1656));
                    let _e1662 = local_41;
                    let _e1663 = (_e1662 + 1i);
                    if (_e1663 < _e1331) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1667 = local_42;
                                if _e1667 {
                                    let _e1670 = global.member_22[2u];
                                    phi_26329_ = _e1670;
                                    break;
                                }
                                let _e1673 = global.member_14[0i];
                                let _e1676 = global.member_14[_e1663];
                                let _e1696 = global.member_25[3u];
                                phi_26329_ = max((_e1696 * (length(vec3<f32>(_e1676[0].x, _e1676[1].x, _e1676[2].x)) / length(vec3<f32>(_e1673[0].x, _e1673[1].x, _e1673[2].x)))), min(_e1696, 1f));
                                break;
                            }
                        }
                        let _e1701 = phi_26329_;
                        let _e1704 = global.member_18[_e1663];
                        let _e1709 = (_e1311 + (_e1318 * (_e1704 * (1f + (_e1701 * _e1361)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1713 = global.member_14[_e1663];
                                let _e1718 = (_e1713 * vec4<f32>(_e1709.x, _e1709.y, _e1709.z, 1f));
                                let _e1720 = (_e1718.x < 0f);
                                phi_8801_ = _e1720;
                                if !(_e1720) {
                                    phi_8801_ = (_e1718.x > 1f);
                                }
                                let _e1724 = phi_8801_;
                                phi_8808_ = _e1724;
                                if !(_e1724) {
                                    phi_8808_ = (_e1718.y < 0f);
                                }
                                let _e1729 = phi_8808_;
                                phi_8815_ = _e1729;
                                if !(_e1729) {
                                    phi_8815_ = (_e1718.y > 1f);
                                }
                                let _e1734 = phi_8815_;
                                if _e1734 {
                                    phi_26348_ = 1f;
                                    break;
                                }
                                let _e1742 = global.member_23;
                                let _e1743 = _e1742.xy;
                                let _e1744 = (vec2<f32>(f32((_e1663 & 1i)), f32((_e1663 >> bitcast<u32>(1i)))) * _e1743);
                                let _e1749 = global.member_19[_e1663];
                                let _e1750 = (min(_e1718.z, 1f) - _e1749);
                                let _e1753 = (_e1744 + (_e1718.xy * _e1743));
                                let _e1755 = global.member_22;
                                let _e1756 = _e1755.xy;
                                let _e1757 = (_e1756 * 0.5f);
                                let _e1758 = (_e1744 + _e1757);
                                let _e1760 = ((_e1744 + _e1743) - _e1757);
                                let _e1765 = vec4<f32>(_e1758.x, _e1758.y, _e1760.x, _e1760.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1768 = local_43;
                                        let _e1769 = i32(_e1768);
                                        if (_e1769 > 0i) {
                                            let _e1772 = global_3;
                                            let _e1776 = global.member_10[3u];
                                            let _e1784 = (fract((52.982918f * fract(dot((_e1772.xy + vec2((5.588238f * _e1776))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26347_ = vec2<f32>(cos(_e1784), sin(_e1784));
                                            phi_26345_ = 0f;
                                            phi_26344_ = 0f;
                                            phi_26343_ = 0i;
                                            loop {
                                                let _e1791 = phi_26347_;
                                                let _e1793 = phi_26345_;
                                                let _e1795 = phi_26344_;
                                                let _e1797 = phi_26343_;
                                                local_44 = _e1795;
                                                local_45 = _e1793;
                                                if (_e1797 < _e1769) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1801 = ((f32(_e1797) + 0.5f) * (1f / f32(_e1769)));
                                                    let _e1805 = (1f - (0.5f * _e1801));
                                                    let _e1810 = clamp((_e1753 + ((_e1791 * sqrt(_e1801)) * (_e1756 * _e1701))), _e1765.xy, _e1765.zw);
                                                    let _e1815 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1810.x, _e1810.y, _e1750).xy, _e1750);
                                                    phi_26347_ = vec2<f32>(((_e1791.x * -0.7373688f) - (_e1791.y * 0.6754903f)), ((_e1791.x * 0.6754903f) + (_e1791.y * -0.7373688f)));
                                                    phi_26345_ = (_e1793 + _e1805);
                                                    phi_26344_ = (_e1795 + (_e1805 * _e1815));
                                                    phi_26343_ = (_e1797 + 1i);
                                                }
                                            }
                                            let _e1830 = local_44;
                                            let _e1832 = local_45;
                                            phi_26346_ = (_e1830 / _e1832);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1837 = global.member_22[2u];
                                                let _e1838 = i32(_e1837);
                                                if (_e1838 <= 0i) {
                                                    let _e1842 = clamp(_e1753, _e1765.xy, _e1765.zw);
                                                    let _e1847 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1842.x, _e1842.y, _e1750).xy, _e1750);
                                                    phi_26342_ = _e1847;
                                                    break;
                                                }
                                                let _e1849 = ((_e1753 / _e1756) + vec2<f32>(0.5f, 0.5f));
                                                let _e1850 = floor(_e1849);
                                                let _e1851 = (_e1849 - _e1850);
                                                let _e1853 = (_e1838 == 1i);
                                                if _e1853 {
                                                    let _e1854 = (_e1851 * 2f);
                                                    local_21[0i] = (vec2<f32>(3f, 3f) - _e1854);
                                                    local_21[1i] = (vec2<f32>(1f, 1f) + _e1854);
                                                    let _e1860 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(2f, 2f) - _e1851) / _e1860) - vec2<f32>(1f, 1f));
                                                    let _e1864 = local_21[1i];
                                                    local_22[1i] = ((_e1851 / _e1864) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1868 = (_e1851 * 3f);
                                                    local_21[0i] = (vec2<f32>(4f, 4f) - _e1868);
                                                    local_21[1i] = vec2<f32>(7f, 7f);
                                                    local_21[2i] = (vec2<f32>(1f, 1f) + _e1868);
                                                    let _e1876 = local_21[0i];
                                                    local_22[0i] = (((vec2<f32>(3f, 3f) - (_e1851 * 2f)) / _e1876) - vec2<f32>(2f, 2f));
                                                    let _e1881 = local_21[1i];
                                                    local_22[1i] = ((vec2<f32>(3f, 3f) + _e1851) / _e1881);
                                                    let _e1884 = local_21[2i];
                                                    local_22[2i] = ((_e1851 / _e1884) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1889 = select(3i, 2i, _e1853);
                                                phi_26335_ = 0f;
                                                phi_26332_ = 0i;
                                                loop {
                                                    let _e1891 = phi_26335_;
                                                    let _e1893 = phi_26332_;
                                                    local_46 = _e1891;
                                                    if (_e1893 < _e1889) {
                                                        phi_26341_ = _e1891;
                                                        phi_26338_ = 0i;
                                                        loop {
                                                            let _e1896 = phi_26341_;
                                                            let _e1898 = phi_26338_;
                                                            local_108 = _e1896;
                                                            if (_e1898 < _e1889) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1902 = local_22[_e1898][0u];
                                                                let _e1905 = local_22[_e1893][1u];
                                                                let _e1911 = clamp((_e1756 * ((_e1850 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1902, _e1905))), _e1765.xy, _e1765.zw);
                                                                let _e1914 = local_21[_e1898][0u];
                                                                let _e1917 = local_21[_e1893][1u];
                                                                let _e1923 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1911.x, _e1911.y, _e1750).xy, _e1750);
                                                                phi_26341_ = (_e1896 + ((_e1914 * _e1917) * _e1923));
                                                                phi_26338_ = (_e1898 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9657 = local_108;
                                                        phi_26335_ = _e9657;
                                                        phi_26332_ = (_e1893 + 1i);
                                                    }
                                                }
                                                let _e1929 = local_46;
                                                phi_26342_ = (_e1929 * select(0.0069444445f, 0.0625f, _e1853));
                                                break;
                                            }
                                        }
                                        let _e1932 = phi_26342_;
                                        phi_26346_ = _e1932;
                                        break;
                                    }
                                }
                                let _e1934 = phi_26346_;
                                phi_26348_ = _e1934;
                                break;
                            }
                        }
                        let _e1936 = phi_26348_;
                        local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1939 = local_26[_e1663];
                        phi_26374_ = mix(_e1647, _e1936, _e1660);
                        phi_26371_ = mix(_e1651, _e1939, vec3(_e1660));
                    } else {
                        phi_26374_ = mix(_e1647, 1f, _e1660);
                        phi_26371_ = _e1651;
                    }
                    let _e1944 = phi_26374_;
                    let _e1946 = phi_26371_;
                    phi_26373_ = _e1944;
                    phi_26370_ = _e1946;
                }
                let _e1948 = phi_26373_;
                let _e1950 = phi_26370_;
                let _e1953 = global.member_22[3u];
                phi_26376_ = select(vec3<f32>(1f, 1f, 1f), _e1950, vec3((_e1953 > 0.5f)));
                phi_26375_ = _e1948;
                break;
            }
        }
        let _e1958 = phi_26376_;
        let _e1960 = phi_26375_;
        phi_27260_ = _e1960;
        if (_e1960 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1964 = smoothstep(0f, 0.05f, dot(_e1303, _e1307));
                    let _e1967 = global.member_21[1u];
                    if ((_e1967 < 0.5f) || (_e1964 <= 0f)) {
                        phi_26456_ = 1f;
                        break;
                    }
                    let _e1973 = global.member_24[3u];
                    let _e1974 = i32(_e1973);
                    let _e1975 = global_3;
                    let _e1977 = vec2<i32>(_e1975.xy);
                    let _e1987 = i32(_e1967);
                    let _e1989 = local_47;
                    let _e1993 = local_48;
                    phi_26436_ = 0f;
                    phi_26435_ = 255f;
                    phi_26434_ = 0f;
                    phi_26433_ = -1i;
                    phi_26443_ = (0.1f * _e1993);
                    loop {
                        let _e1996 = phi_26436_;
                        let _e1998 = phi_26435_;
                        let _e2000 = phi_26434_;
                        let _e2002 = phi_26433_;
                        let _e2004 = phi_26443_;
                        local_50 = _e2000;
                        local_51 = _e2000;
                        local_52 = _e1996;
                        local_53 = _e1998;
                        if (_e2002 <= 1i) {
                            phi_26451_ = _e2000;
                            phi_26447_ = _e1996;
                            phi_26442_ = _e2004;
                            phi_26438_ = -1i;
                            phi_28866_ = _e1998;
                            loop {
                                let _e2007 = phi_26451_;
                                let _e2009 = phi_26447_;
                                let _e2011 = phi_26442_;
                                let _e2013 = phi_26438_;
                                let _e2015 = phi_28866_;
                                local_109 = _e2009;
                                local_110 = _e2015;
                                local_111 = _e2007;
                                local_112 = _e2011;
                                if (_e2013 <= 1i) {
                                    let _e2018 = ((_e1977 >> bitcast<vec2<u32>>(vec2(_e1974))) + vec2<i32>(_e2013, _e2002));
                                    let _e2020 = (_e2018.x < 0i);
                                    phi_9304_ = _e2020;
                                    if !(_e2020) {
                                        phi_9304_ = (_e2018.y < 0i);
                                    }
                                    let _e2025 = phi_9304_;
                                    phi_9312_ = _e2025;
                                    if !(_e2025) {
                                        phi_9312_ = (_e2018.x >= _e1987);
                                    }
                                    let _e2029 = phi_9312_;
                                    if _e2029 {
                                        phi_28878_ = _e2007;
                                        phi_28877_ = _e2009;
                                        phi_28875_ = _e2011;
                                        phi_28867_ = _e2015;
                                        continue;
                                    }
                                    let _e2034 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1977) / vec2(f32((1i << bitcast<u32>(_e1974))))) - vec2<f32>(_e2018)))), vec2<f32>(0f, 0f));
                                    let _e2037 = (_e2034.x * _e2034.y);
                                    let _e2043 = global_4.member[((_e2018.y * _e1987) + _e2018.x)];
                                    let _e2047 = local_49;
                                    let _e2049 = abs((bitcast<f32>((_e2043 & 4294967040u)) - _e2047));
                                    let _e2050 = (_e2049 < _e2011);
                                    phi_28870_ = _e2015;
                                    if _e2050 {
                                        phi_28870_ = f32((_e2043 & 255u));
                                    }
                                    let _e2054 = phi_28870_;
                                    let _e2055 = select(_e2011, _e2049, _e2050);
                                    if ((_e2037 <= 0f) || (_e2049 > ((0.005f * _e1989) + 0.001f))) {
                                        phi_28878_ = _e2007;
                                        phi_28877_ = _e2009;
                                        phi_28875_ = _e2055;
                                        phi_28867_ = _e2054;
                                        continue;
                                    }
                                    phi_28878_ = (_e2007 + _e2037);
                                    phi_28877_ = (_e2009 + (_e2037 * f32((_e2043 & 255u))));
                                    phi_28875_ = _e2055;
                                    phi_28867_ = _e2054;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2065 = phi_28878_;
                                    let _e2067 = phi_28877_;
                                    let _e2069 = phi_28875_;
                                    let _e2071 = phi_28867_;
                                    phi_26451_ = _e2065;
                                    phi_26447_ = _e2067;
                                    phi_26442_ = _e2069;
                                    phi_26438_ = (_e2013 + 1i);
                                    phi_28866_ = _e2071;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9675 = local_109;
                            phi_26436_ = _e9675;
                            let _e9678 = local_110;
                            phi_26435_ = _e9678;
                            let _e9681 = local_111;
                            phi_26434_ = _e9681;
                            phi_26433_ = (_e2002 + 1i);
                            let _e9685 = local_112;
                            phi_26443_ = _e9685;
                        }
                    }
                    let _e2075 = local_50;
                    if (_e2075 > 0f) {
                        let _e2078 = local_51;
                        let _e2081 = local_52;
                        phi_26437_ = (_e2081 / (255f * _e2078));
                    } else {
                        let _e2084 = local_53;
                        phi_26437_ = (_e2084 * 0.003921569f);
                    }
                    let _e2087 = phi_26437_;
                    phi_26456_ = mix(1f, _e2087, _e1964);
                    break;
                }
            }
            let _e2090 = phi_26456_;
            phi_27260_ = (_e1960 * _e2090);
        }
        let _e2093 = phi_27260_;
        phi_27259_ = _e2093;
        phi_27207_ = (_e931 * _e1958);
    }
    let _e2096 = phi_27259_;
    let _e2098 = phi_27207_;
    let _e2100 = global.member_5;
    let _e2104 = global.member_4[3u];
    let _e2105 = (_e2100.xyz * _e2104);
    let _e2106 = (_e936 > 0.5f);
    if _e2106 {
        phi_26896_ = 1f;
    } else {
        let _e2109 = global_11.member_4[3u];
        if _e329 {
            phi_26789_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e479.x > 0f) {
                let _e2114 = textureSampleGrad(global_25, global_8, _e477, _e475.xy, _e475.zw);
                phi_26789_ = (_e2114 * _e479.x);
            }
            let _e2117 = phi_26789_;
            phi_26893_ = _e2117;
            if (_e479.y > 0f) {
                let _e2122 = textureSampleGrad(global_25, global_8, _e473, _e471.xy, _e471.zw);
                phi_26893_ = (_e2117 + (_e2122 * _e479.y));
            }
            let _e2126 = phi_26893_;
            phi_26894_ = _e2126;
            if (_e479.z > 0f) {
                let _e2131 = textureSampleGrad(global_25, global_8, _e469, _e467.xy, _e467.zw);
                phi_26894_ = (_e2126 + (_e2131 * _e479.z));
            }
            let _e2135 = phi_26894_;
            phi_26895_ = _e2135;
        } else {
            let _e2136 = textureSample(global_25, global_8, _e325);
            phi_26895_ = _e2136;
        }
        let _e2138 = phi_26895_;
        phi_26896_ = (1f + (_e2109 * (_e2138.x - 1f)));
    }
    let _e2144 = phi_26896_;
    phi_27003_ = _e2144;
    if _e937 {
        let _e2147 = global_11.member_4[3u];
        if _e329 {
            phi_26921_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e479.x > 0f) {
                let _e2152 = textureSampleGrad(global_32, global_8, _e477, _e475.xy, _e475.zw);
                phi_26921_ = (_e2152 * _e479.x);
            }
            let _e2155 = phi_26921_;
            phi_26933_ = _e2155;
            if (_e479.y > 0f) {
                let _e2160 = textureSampleGrad(global_32, global_8, _e473, _e471.xy, _e471.zw);
                phi_26933_ = (_e2155 + (_e2160 * _e479.y));
            }
            let _e2164 = phi_26933_;
            phi_26934_ = _e2164;
            if (_e479.z > 0f) {
                let _e2169 = textureSampleGrad(global_32, global_8, _e469, _e467.xy, _e467.zw);
                phi_26934_ = (_e2164 + (_e2169 * _e479.z));
            }
            let _e2173 = phi_26934_;
            phi_26935_ = _e2173;
        } else {
            let _e2174 = textureSample(global_32, global_8, _e325);
            phi_26935_ = _e2174;
        }
        let _e2176 = phi_26935_;
        phi_27003_ = ((1f + (_e2147 * (_e2176.x - 1f))) * _e980.w);
    }
    let _e2184 = phi_27003_;
    let _e2186 = global_13[3u];
    let _e2187 = abs(_e2186);
    phi_27362_ = _e2184;
    if (_e2187 > 0f) {
        phi_27362_ = (_e2184 * min(_e2187, 1f));
    }
    let _e2192 = phi_27362_;
    if !(_e1288) {
        let _e2194 = dot(_e1303, _e1307);
        let _e2201 = global_11.member_1[3u];
        let _e2205 = global_11.member_1[2u];
        let _e2212 = global.member_29[0u];
        if (_e2212 > 0.5f) {
            let _e2215 = global.member_29;
            let _e2222 = ((_e2215.z * _e1303.x) - (_e2215.w * _e1303.z));
            let _e2226 = ((_e2215.w * _e1303.x) + (_e2215.z * _e1303.z));
            let _e2230 = (1.092548f * _e2222);
            local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1303.y), (0.488603f * _e2226), (0.488603f * _e2222), (_e2230 * _e1303.y), ((1.092548f * _e1303.y) * _e2226), (0.315392f * (((3f * _e2226) * _e2226) - 1f)), (_e2230 * _e2226), (0.546274f * ((_e2222 * _e2222) - (_e1303.y * _e1303.y))));
            phi_28171_ = vec3<f32>(0f, 0f, 0f);
            phi_28170_ = 0i;
            loop {
                let _e2245 = phi_28171_;
                let _e2247 = phi_28170_;
                local_54 = _e2245;
                if (_e2247 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2251 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e2247, 0i)), 0i);
                    let _e2254 = local_20[_e2247];
                    phi_28171_ = (_e2245 + (_e2251.xyz * _e2254));
                    phi_28170_ = (_e2247 + 1i);
                }
            }
            let _e2259 = local_54;
            let _e2263 = global.member_29[1u];
            phi_28172_ = (max(_e2259, vec3<f32>(0f, 0f, 0f)) * _e2263);
        } else {
            let _e2266 = global.member_9;
            let _e2269 = global.member_8;
            let _e2278 = global.member_8[3u];
            phi_28172_ = (mix(_e2266.xyz, _e2269.xyz, vec3(((_e1303.y * 0.5f) + 0.5f))) * _e2278);
        }
        let _e2281 = phi_28172_;
        let _e2287 = ((_e2098 * ((_e2281 * _e2192) + ((_e2105 * max(_e2194, 0f)) * _e2096))) + ((_e2105 * ((pow(max(dot(_e1303, _e1315), 0f), _e2201) * _e2205) * step(0f, _e2194))) * _e2096));
        let _e2290 = global.member_34[1u];
        phi_28331_ = _e2287;
        phi_28301_ = _e2281;
        if (_e2290 > 0.5f) {
            let _e2295 = global.member_34[0u];
            phi_28182_ = _e2281;
            phi_28181_ = 0i;
            loop {
                let _e2298 = phi_28182_;
                let _e2300 = phi_28181_;
                local_55 = _e2298;
                local_113 = _e2298;
                if (_e2300 < i32(_e2290)) {
                    let _e2303 = (8i * (i32(_e2295) + _e2300));
                    let _e2307 = global_6.member[(_e2303 + 3i)];
                    let _e2308 = bitcast<vec4<f32>>(_e2307);
                    let _e2311 = global_6.member[_e2303];
                    let _e2312 = bitcast<vec4<f32>>(_e2311);
                    let _e2316 = global_6.member[(_e2303 + 1i)];
                    let _e2317 = bitcast<vec4<f32>>(_e2316);
                    let _e2321 = global_6.member[(_e2303 + 2i)];
                    let _e2322 = bitcast<vec4<f32>>(_e2321);
                    let _e2323 = _e2312.xyz;
                    let _e2327 = _e2317.xyz;
                    let _e2331 = _e2322.xyz;
                    let _e2335 = vec3<f32>((dot(_e2323, _e1311) + _e2312.w), (dot(_e2327, _e1311) + _e2317.w), (dot(_e2331, _e1311) + _e2322.w));
                    let _e2336 = _e2308.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2340 = (_e2336 - abs(_e2335));
                            let _e2345 = min(_e2340.x, min(_e2340.y, _e2340.z));
                            if (_e2345 <= 0f) {
                                phi_28859_ = 0f;
                                break;
                            }
                            if (_e2308.w <= 0f) {
                                phi_28859_ = 1f;
                                break;
                            }
                            let _e2349 = min((_e2345 / _e2308.w), 1f);
                            phi_28859_ = ((_e2349 * _e2349) * (3f - (2f * _e2349)));
                            break;
                        }
                    }
                    let _e2355 = phi_28859_;
                    if (_e2355 <= 0f) {
                        phi_28935_ = _e2298;
                        continue;
                    }
                    let _e2360 = global_6.member[(_e2303 + 4i)];
                    let _e2362 = bitcast<vec4<f32>>(_e2360).xyz;
                    let _e2366 = global_6.member[(_e2303 + 5i)];
                    let _e2367 = bitcast<vec4<f32>>(_e2366);
                    let _e2372 = global_6.member[(_e2303 + 6i)][0u];
                    let _e2373 = bitcast<i32>(_e2372);
                    let _e2374 = dot(_e2323, _e1303);
                    let _e2375 = dot(_e2327, _e1303);
                    let _e2376 = dot(_e2331, _e1303);
                    let _e2377 = vec3<f32>(_e2374, _e2375, _e2376);
                    let _e2383 = ((_e1311 + (_e1303 * _e2367.x)) + (_e1313 * _e2367.y));
                    let _e2398 = clamp(((((vec3<f32>((dot(_e2323, _e2383) + _e2312.w), (dot(_e2327, _e2383) + _e2317.w), (dot(_e2331, _e2383) + _e2322.w)) + _e2336) / max((_e2336 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2362) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2362 - vec3<f32>(1f, 1f, 1f)));
                    let _e2399 = vec3<i32>(_e2362);
                    let _e2403 = min(vec3<i32>(_e2398), max((_e2399 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2405 = (_e2398 - vec3<f32>(_e2403));
                    let _e2406 = (0.488603f * _e2375);
                    let _e2407 = (0.488603f * _e2376);
                    let _e2408 = (0.488603f * _e2374);
                    let _e2409 = (1.092548f * _e2374);
                    let _e2410 = (_e2409 * _e2375);
                    let _e2412 = ((1.092548f * _e2375) * _e2376);
                    let _e2416 = (0.315392f * (((3f * _e2376) * _e2376) - 1f));
                    let _e2417 = (_e2409 * _e2376);
                    let _e2421 = (0.546274f * ((_e2374 * _e2374) - (_e2375 * _e2375)));
                    let _e2422 = (_e2399 - vec3<i32>(1i, 1i, 1i));
                    let _e2423 = min(_e2403, _e2422);
                    let _e2434 = (_e2373 + ((_e2423.x + (_e2399.x * (_e2423.y + (_e2399.y * _e2423.z)))) * 4i));
                    let _e2435 = (vec3<f32>(1f, 1f, 1f) - _e2405);
                    let _e2442 = ((((((vec3<f32>(_e2423) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2362) * _e2336) * 2f) - _e2336) - _e2335);
                    let _e2448 = (dot((_e2442 * inverseSqrt(max(dot(_e2442, _e2442), 0.0000000001f))), _e2377) + 1f);
                    let _e2451 = (_e2435.x * _e2435.y);
                    let _e2458 = (_e2434 + 3i);
                    let _e2462 = global_6.member[_e2458][1u];
                    let _e2467 = (((_e2451 * _e2435.z) * ((0.25f * (_e2448 * _e2448)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2462).y > 0.5f)));
                    let _e2470 = global_6.member[_e2434];
                    let _e2474 = global_6.member[(_e2434 + 1i)];
                    let _e2478 = global_6.member[(_e2434 + 2i)];
                    let _e2481 = global_6.member[_e2458];
                    let _e2483 = unpack2x16float(_e2470.x);
                    let _e2485 = unpack2x16float(_e2470.y);
                    let _e2487 = unpack2x16float(_e2470.z);
                    let _e2489 = unpack2x16float(_e2470.w);
                    let _e2491 = unpack2x16float(_e2474.x);
                    let _e2493 = unpack2x16float(_e2474.y);
                    let _e2495 = unpack2x16float(_e2474.z);
                    let _e2497 = unpack2x16float(_e2474.w);
                    let _e2499 = unpack2x16float(_e2478.x);
                    let _e2501 = unpack2x16float(_e2478.y);
                    let _e2503 = unpack2x16float(_e2478.z);
                    let _e2505 = unpack2x16float(_e2478.w);
                    let _e2507 = unpack2x16float(_e2481.x);
                    let _e2563 = ((((((((((vec3<f32>(_e2483.x, _e2483.y, _e2485.x) * 0.282095f) + (vec3<f32>(_e2485.y, _e2487.x, _e2487.y) * _e2406)) + (vec3<f32>(_e2489.x, _e2489.y, _e2491.x) * _e2407)) + (vec3<f32>(_e2491.y, _e2493.x, _e2493.y) * _e2408)) + (vec3<f32>(_e2495.x, _e2495.y, _e2497.x) * _e2410)) + (vec3<f32>(_e2497.y, _e2499.x, _e2499.y) * _e2412)) + (vec3<f32>(_e2501.x, _e2501.y, _e2503.x) * _e2416)) + (vec3<f32>(_e2503.y, _e2505.x, _e2505.y) * _e2417)) + (vec3<f32>(_e2507.x, _e2507.y, unpack2x16float(_e2481.y).x) * _e2421)) * _e2467);
                    let _e2569 = min((_e2403 + vec3<i32>(1i, 0i, 0i)), _e2422);
                    let _e2578 = (_e2373 + ((_e2569.x + (_e2399.x * (_e2569.y + (_e2399.y * _e2569.z)))) * 4i));
                    let _e2585 = ((((((vec3<f32>(_e2569) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2362) * _e2336) * 2f) - _e2336) - _e2335);
                    let _e2591 = (dot((_e2585 * inverseSqrt(max(dot(_e2585, _e2585), 0.0000000001f))), _e2377) + 1f);
                    let _e2593 = (_e2405.x * _e2435.y);
                    let _e2599 = (_e2578 + 3i);
                    let _e2603 = global_6.member[_e2599][1u];
                    let _e2608 = (((_e2593 * _e2435.z) * ((0.25f * (_e2591 * _e2591)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2603).y > 0.5f)));
                    let _e2611 = global_6.member[_e2578];
                    let _e2615 = global_6.member[(_e2578 + 1i)];
                    let _e2619 = global_6.member[(_e2578 + 2i)];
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
                    let _e2704 = ((((((((((vec3<f32>(_e2624.x, _e2624.y, _e2626.x) * 0.282095f) + (vec3<f32>(_e2626.y, _e2628.x, _e2628.y) * _e2406)) + (vec3<f32>(_e2630.x, _e2630.y, _e2632.x) * _e2407)) + (vec3<f32>(_e2632.y, _e2634.x, _e2634.y) * _e2408)) + (vec3<f32>(_e2636.x, _e2636.y, _e2638.x) * _e2410)) + (vec3<f32>(_e2638.y, _e2640.x, _e2640.y) * _e2412)) + (vec3<f32>(_e2642.x, _e2642.y, _e2644.x) * _e2416)) + (vec3<f32>(_e2644.y, _e2646.x, _e2646.y) * _e2417)) + (vec3<f32>(_e2648.x, _e2648.y, unpack2x16float(_e2622.y).x) * _e2421)) * _e2608);
                    let _e2711 = min((_e2403 + vec3<i32>(0i, 1i, 0i)), _e2422);
                    let _e2720 = (_e2373 + ((_e2711.x + (_e2399.x * (_e2711.y + (_e2399.y * _e2711.z)))) * 4i));
                    let _e2727 = ((((((vec3<f32>(_e2711) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2362) * _e2336) * 2f) - _e2336) - _e2335);
                    let _e2733 = (dot((_e2727 * inverseSqrt(max(dot(_e2727, _e2727), 0.0000000001f))), _e2377) + 1f);
                    let _e2735 = (_e2435.x * _e2405.y);
                    let _e2741 = (_e2720 + 3i);
                    let _e2745 = global_6.member[_e2741][1u];
                    let _e2750 = (((_e2735 * _e2435.z) * ((0.25f * (_e2733 * _e2733)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2745).y > 0.5f)));
                    let _e2753 = global_6.member[_e2720];
                    let _e2757 = global_6.member[(_e2720 + 1i)];
                    let _e2761 = global_6.member[(_e2720 + 2i)];
                    let _e2764 = global_6.member[_e2741];
                    let _e2766 = unpack2x16float(_e2753.x);
                    let _e2768 = unpack2x16float(_e2753.y);
                    let _e2770 = unpack2x16float(_e2753.z);
                    let _e2772 = unpack2x16float(_e2753.w);
                    let _e2774 = unpack2x16float(_e2757.x);
                    let _e2776 = unpack2x16float(_e2757.y);
                    let _e2778 = unpack2x16float(_e2757.z);
                    let _e2780 = unpack2x16float(_e2757.w);
                    let _e2782 = unpack2x16float(_e2761.x);
                    let _e2784 = unpack2x16float(_e2761.y);
                    let _e2786 = unpack2x16float(_e2761.z);
                    let _e2788 = unpack2x16float(_e2761.w);
                    let _e2790 = unpack2x16float(_e2764.x);
                    let _e2846 = ((((((((((vec3<f32>(_e2766.x, _e2766.y, _e2768.x) * 0.282095f) + (vec3<f32>(_e2768.y, _e2770.x, _e2770.y) * _e2406)) + (vec3<f32>(_e2772.x, _e2772.y, _e2774.x) * _e2407)) + (vec3<f32>(_e2774.y, _e2776.x, _e2776.y) * _e2408)) + (vec3<f32>(_e2778.x, _e2778.y, _e2780.x) * _e2410)) + (vec3<f32>(_e2780.y, _e2782.x, _e2782.y) * _e2412)) + (vec3<f32>(_e2784.x, _e2784.y, _e2786.x) * _e2416)) + (vec3<f32>(_e2786.y, _e2788.x, _e2788.y) * _e2417)) + (vec3<f32>(_e2790.x, _e2790.y, unpack2x16float(_e2764.y).x) * _e2421)) * _e2750);
                    let _e2853 = min((_e2403 + vec3<i32>(1i, 1i, 0i)), _e2422);
                    let _e2862 = (_e2373 + ((_e2853.x + (_e2399.x * (_e2853.y + (_e2399.y * _e2853.z)))) * 4i));
                    let _e2869 = ((((((vec3<f32>(_e2853) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2362) * _e2336) * 2f) - _e2336) - _e2335);
                    let _e2875 = (dot((_e2869 * inverseSqrt(max(dot(_e2869, _e2869), 0.0000000001f))), _e2377) + 1f);
                    let _e2876 = (_e2405.x * _e2405.y);
                    let _e2882 = (_e2862 + 3i);
                    let _e2886 = global_6.member[_e2882][1u];
                    let _e2891 = (((_e2876 * _e2435.z) * ((0.25f * (_e2875 * _e2875)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2886).y > 0.5f)));
                    let _e2894 = global_6.member[_e2862];
                    let _e2898 = global_6.member[(_e2862 + 1i)];
                    let _e2902 = global_6.member[(_e2862 + 2i)];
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
                    let _e2987 = ((((((((((vec3<f32>(_e2907.x, _e2907.y, _e2909.x) * 0.282095f) + (vec3<f32>(_e2909.y, _e2911.x, _e2911.y) * _e2406)) + (vec3<f32>(_e2913.x, _e2913.y, _e2915.x) * _e2407)) + (vec3<f32>(_e2915.y, _e2917.x, _e2917.y) * _e2408)) + (vec3<f32>(_e2919.x, _e2919.y, _e2921.x) * _e2410)) + (vec3<f32>(_e2921.y, _e2923.x, _e2923.y) * _e2412)) + (vec3<f32>(_e2925.x, _e2925.y, _e2927.x) * _e2416)) + (vec3<f32>(_e2927.y, _e2929.x, _e2929.y) * _e2417)) + (vec3<f32>(_e2931.x, _e2931.y, unpack2x16float(_e2905.y).x) * _e2421)) * _e2891);
                    let _e2994 = min((_e2403 + vec3<i32>(0i, 0i, 1i)), _e2422);
                    let _e3003 = (_e2373 + ((_e2994.x + (_e2399.x * (_e2994.y + (_e2399.y * _e2994.z)))) * 4i));
                    let _e3010 = ((((((vec3<f32>(_e2994) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2362) * _e2336) * 2f) - _e2336) - _e2335);
                    let _e3016 = (dot((_e3010 * inverseSqrt(max(dot(_e3010, _e3010), 0.0000000001f))), _e2377) + 1f);
                    let _e3023 = (_e3003 + 3i);
                    let _e3027 = global_6.member[_e3023][1u];
                    let _e3032 = (((_e2451 * _e2405.z) * ((0.25f * (_e3016 * _e3016)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3027).y > 0.5f)));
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
                    let _e3128 = ((((((((((vec3<f32>(_e3048.x, _e3048.y, _e3050.x) * 0.282095f) + (vec3<f32>(_e3050.y, _e3052.x, _e3052.y) * _e2406)) + (vec3<f32>(_e3054.x, _e3054.y, _e3056.x) * _e2407)) + (vec3<f32>(_e3056.y, _e3058.x, _e3058.y) * _e2408)) + (vec3<f32>(_e3060.x, _e3060.y, _e3062.x) * _e2410)) + (vec3<f32>(_e3062.y, _e3064.x, _e3064.y) * _e2412)) + (vec3<f32>(_e3066.x, _e3066.y, _e3068.x) * _e2416)) + (vec3<f32>(_e3068.y, _e3070.x, _e3070.y) * _e2417)) + (vec3<f32>(_e3072.x, _e3072.y, unpack2x16float(_e3046.y).x) * _e2421)) * _e3032);
                    let _e3135 = min((_e2403 + vec3<i32>(1i, 0i, 1i)), _e2422);
                    let _e3144 = (_e2373 + ((_e3135.x + (_e2399.x * (_e3135.y + (_e2399.y * _e3135.z)))) * 4i));
                    let _e3151 = ((((((vec3<f32>(_e3135) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2362) * _e2336) * 2f) - _e2336) - _e2335);
                    let _e3157 = (dot((_e3151 * inverseSqrt(max(dot(_e3151, _e3151), 0.0000000001f))), _e2377) + 1f);
                    let _e3163 = (_e3144 + 3i);
                    let _e3167 = global_6.member[_e3163][1u];
                    let _e3172 = (((_e2593 * _e2405.z) * ((0.25f * (_e3157 * _e3157)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3167).y > 0.5f)));
                    let _e3175 = global_6.member[_e3144];
                    let _e3179 = global_6.member[(_e3144 + 1i)];
                    let _e3183 = global_6.member[(_e3144 + 2i)];
                    let _e3186 = global_6.member[_e3163];
                    let _e3188 = unpack2x16float(_e3175.x);
                    let _e3190 = unpack2x16float(_e3175.y);
                    let _e3192 = unpack2x16float(_e3175.z);
                    let _e3194 = unpack2x16float(_e3175.w);
                    let _e3196 = unpack2x16float(_e3179.x);
                    let _e3198 = unpack2x16float(_e3179.y);
                    let _e3200 = unpack2x16float(_e3179.z);
                    let _e3202 = unpack2x16float(_e3179.w);
                    let _e3204 = unpack2x16float(_e3183.x);
                    let _e3206 = unpack2x16float(_e3183.y);
                    let _e3208 = unpack2x16float(_e3183.z);
                    let _e3210 = unpack2x16float(_e3183.w);
                    let _e3212 = unpack2x16float(_e3186.x);
                    let _e3268 = ((((((((((vec3<f32>(_e3188.x, _e3188.y, _e3190.x) * 0.282095f) + (vec3<f32>(_e3190.y, _e3192.x, _e3192.y) * _e2406)) + (vec3<f32>(_e3194.x, _e3194.y, _e3196.x) * _e2407)) + (vec3<f32>(_e3196.y, _e3198.x, _e3198.y) * _e2408)) + (vec3<f32>(_e3200.x, _e3200.y, _e3202.x) * _e2410)) + (vec3<f32>(_e3202.y, _e3204.x, _e3204.y) * _e2412)) + (vec3<f32>(_e3206.x, _e3206.y, _e3208.x) * _e2416)) + (vec3<f32>(_e3208.y, _e3210.x, _e3210.y) * _e2417)) + (vec3<f32>(_e3212.x, _e3212.y, unpack2x16float(_e3186.y).x) * _e2421)) * _e3172);
                    let _e3275 = min((_e2403 + vec3<i32>(0i, 1i, 1i)), _e2422);
                    let _e3284 = (_e2373 + ((_e3275.x + (_e2399.x * (_e3275.y + (_e2399.y * _e3275.z)))) * 4i));
                    let _e3291 = ((((((vec3<f32>(_e3275) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2362) * _e2336) * 2f) - _e2336) - _e2335);
                    let _e3297 = (dot((_e3291 * inverseSqrt(max(dot(_e3291, _e3291), 0.0000000001f))), _e2377) + 1f);
                    let _e3303 = (_e3284 + 3i);
                    let _e3307 = global_6.member[_e3303][1u];
                    let _e3312 = (((_e2735 * _e2405.z) * ((0.25f * (_e3297 * _e3297)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3307).y > 0.5f)));
                    let _e3315 = global_6.member[_e3284];
                    let _e3319 = global_6.member[(_e3284 + 1i)];
                    let _e3323 = global_6.member[(_e3284 + 2i)];
                    let _e3326 = global_6.member[_e3303];
                    let _e3328 = unpack2x16float(_e3315.x);
                    let _e3330 = unpack2x16float(_e3315.y);
                    let _e3332 = unpack2x16float(_e3315.z);
                    let _e3334 = unpack2x16float(_e3315.w);
                    let _e3336 = unpack2x16float(_e3319.x);
                    let _e3338 = unpack2x16float(_e3319.y);
                    let _e3340 = unpack2x16float(_e3319.z);
                    let _e3342 = unpack2x16float(_e3319.w);
                    let _e3344 = unpack2x16float(_e3323.x);
                    let _e3346 = unpack2x16float(_e3323.y);
                    let _e3348 = unpack2x16float(_e3323.z);
                    let _e3350 = unpack2x16float(_e3323.w);
                    let _e3352 = unpack2x16float(_e3326.x);
                    let _e3408 = ((((((((((vec3<f32>(_e3328.x, _e3328.y, _e3330.x) * 0.282095f) + (vec3<f32>(_e3330.y, _e3332.x, _e3332.y) * _e2406)) + (vec3<f32>(_e3334.x, _e3334.y, _e3336.x) * _e2407)) + (vec3<f32>(_e3336.y, _e3338.x, _e3338.y) * _e2408)) + (vec3<f32>(_e3340.x, _e3340.y, _e3342.x) * _e2410)) + (vec3<f32>(_e3342.y, _e3344.x, _e3344.y) * _e2412)) + (vec3<f32>(_e3346.x, _e3346.y, _e3348.x) * _e2416)) + (vec3<f32>(_e3348.y, _e3350.x, _e3350.y) * _e2417)) + (vec3<f32>(_e3352.x, _e3352.y, unpack2x16float(_e3326.y).x) * _e2421)) * _e3312);
                    let _e3415 = min((_e2403 + vec3<i32>(1i, 1i, 1i)), _e2422);
                    let _e3424 = (_e2373 + ((_e3415.x + (_e2399.x * (_e3415.y + (_e2399.y * _e3415.z)))) * 4i));
                    let _e3431 = ((((((vec3<f32>(_e3415) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2362) * _e2336) * 2f) - _e2336) - _e2335);
                    let _e3437 = (dot((_e3431 * inverseSqrt(max(dot(_e3431, _e3431), 0.0000000001f))), _e2377) + 1f);
                    let _e3443 = (_e3424 + 3i);
                    let _e3447 = global_6.member[_e3443][1u];
                    let _e3452 = (((_e2876 * _e2405.z) * ((0.25f * (_e3437 * _e3437)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3447).y > 0.5f)));
                    let _e3455 = global_6.member[_e3424];
                    let _e3459 = global_6.member[(_e3424 + 1i)];
                    let _e3463 = global_6.member[(_e3424 + 2i)];
                    let _e3466 = global_6.member[_e3443];
                    let _e3468 = unpack2x16float(_e3455.x);
                    let _e3470 = unpack2x16float(_e3455.y);
                    let _e3472 = unpack2x16float(_e3455.z);
                    let _e3474 = unpack2x16float(_e3455.w);
                    let _e3476 = unpack2x16float(_e3459.x);
                    let _e3478 = unpack2x16float(_e3459.y);
                    let _e3480 = unpack2x16float(_e3459.z);
                    let _e3482 = unpack2x16float(_e3459.w);
                    let _e3484 = unpack2x16float(_e3463.x);
                    let _e3486 = unpack2x16float(_e3463.y);
                    let _e3488 = unpack2x16float(_e3463.z);
                    let _e3490 = unpack2x16float(_e3463.w);
                    let _e3492 = unpack2x16float(_e3466.x);
                    let _e3548 = ((((((((((vec3<f32>(_e3468.x, _e3468.y, _e3470.x) * 0.282095f) + (vec3<f32>(_e3470.y, _e3472.x, _e3472.y) * _e2406)) + (vec3<f32>(_e3474.x, _e3474.y, _e3476.x) * _e2407)) + (vec3<f32>(_e3476.y, _e3478.x, _e3478.y) * _e2408)) + (vec3<f32>(_e3480.x, _e3480.y, _e3482.x) * _e2410)) + (vec3<f32>(_e3482.y, _e3484.x, _e3484.y) * _e2412)) + (vec3<f32>(_e3486.x, _e3486.y, _e3488.x) * _e2416)) + (vec3<f32>(_e3488.y, _e3490.x, _e3490.y) * _e2417)) + (vec3<f32>(_e3492.x, _e3492.y, unpack2x16float(_e3466.y).x) * _e2421)) * _e3452);
                    let _e3553 = (((((((vec4<f32>(_e2563.x, _e2563.y, _e2563.z, _e2467) + vec4<f32>(_e2704.x, _e2704.y, _e2704.z, _e2608)) + vec4<f32>(_e2846.x, _e2846.y, _e2846.z, _e2750)) + vec4<f32>(_e2987.x, _e2987.y, _e2987.z, _e2891)) + vec4<f32>(_e3128.x, _e3128.y, _e3128.z, _e3032)) + vec4<f32>(_e3268.x, _e3268.y, _e3268.z, _e3172)) + vec4<f32>(_e3408.x, _e3408.y, _e3408.z, _e3312)) + vec4<f32>(_e3548.x, _e3548.y, _e3548.z, _e3452));
                    phi_28936_ = _e2298;
                    if (_e3553.w > 0.00001f) {
                        phi_28936_ = mix(_e2298, ((max(_e3553.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3553.w)) * _e2367.z), vec3(_e2355));
                    }
                    let _e3565 = phi_28936_;
                    phi_28935_ = _e3565;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3567 = phi_28935_;
                    phi_28182_ = _e3567;
                    phi_28181_ = (_e2300 + 1i);
                }
            }
            let _e3570 = local_55;
            phi_28331_ = (_e2287 + ((_e2098 * (_e3570 - _e2281)) * _e2192));
            let _e9732 = local_113;
            phi_28301_ = _e9732;
        }
        let _e3576 = phi_28331_;
        let _e3578 = phi_28301_;
        switch bitcast<i32>(0u) {
            default: {
                let _e3582 = global.member_35[0u];
                if (_e3582 < 0.5f) {
                    phi_28279_ = 1f;
                    phi_28260_ = vec3<f32>(0f, 0f, 0f);
                    phi_28251_ = 1f;
                    phi_28228_ = false;
                    break;
                }
                let _e3584 = i32(_e3582);
                let _e3587 = global.member_35[1u];
                let _e3588 = i32(_e3587);
                let _e3589 = (_e3584 * _e3588);
                let _e3592 = global.member_35[3u];
                let _e3595 = global_3;
                let _e3601 = global.member_35[2u];
                let _e3605 = f32((1i << bitcast<u32>(i32(_e3601))));
                let _e3607 = (vec2<f32>(vec2<i32>(_e3595.xy)) / vec2(_e3605));
                let _e3609 = vec2<i32>(floor(_e3607));
                let _e3611 = (_e3607 - vec2<f32>(_e3609));
                let _e3612 = length(_e1312);
                let _e3615 = fwidth(_e3612);
                phi_28194_ = 0f;
                phi_28191_ = vec3<f32>(0f, 0f, 0f);
                phi_28188_ = 0f;
                phi_28187_ = 0f;
                phi_28186_ = 0i;
                loop {
                    let _e3620 = phi_28194_;
                    let _e3622 = phi_28191_;
                    let _e3624 = phi_28188_;
                    let _e3626 = phi_28187_;
                    let _e3628 = phi_28186_;
                    local_56 = _e3626;
                    local_57 = _e3626;
                    local_58 = _e3624;
                    local_59 = _e3626;
                    local_60 = _e3626;
                    local_61 = _e3626;
                    local_62 = _e3622;
                    local_63 = _e3620;
                    local_64 = _e3626;
                    if (_e3628 < 4i) {
                        let _e3633 = vec2<i32>((_e3628 & 1i), (_e3628 >> bitcast<u32>(1i)));
                        let _e3638 = min((_e3609 + _e3633), vec2<i32>((_e3584 - 1i), (_e3588 - 1i)));
                        let _e3642 = ((_e3638.y * _e3584) + _e3638.x);
                        let _e3645 = global_5.member[_e3642];
                        if (abs((bitcast<f32>((_e3645 & 4294967040u)) - _e3612)) > (((0.01f * _e3612) + 0.01f) + ((1.5f * _e3615) * _e3605))) {
                            phi_28963_ = _e3620;
                            phi_28960_ = _e3622;
                            phi_28951_ = _e3624;
                            phi_28946_ = _e3626;
                            continue;
                        }
                        let _e3653 = mix((vec2<f32>(1f, 1f) - _e3611), _e3611, vec2<f32>(_e3633));
                        let _e3657 = max((_e3653.x * _e3653.y), 0.01f);
                        phi_28965_ = _e3620;
                        phi_28962_ = _e3622;
                        if ((i32((_e3592 + 0.5f)) & 2i) != 0i) {
                            let _e3669 = global_5.member[((2i * _e3589) + _e3642)];
                            let _e3694 = global_5.member[((3i * _e3589) + _e3642)];
                            phi_28965_ = (_e3620 + (_e3657 * bitcast<f32>(_e3694)));
                            phi_28962_ = (_e3622 + ((vec3<f32>(f32((_e3669 & 511u)), f32(((_e3669 >> bitcast<u32>(9i)) & 511u)), f32(((_e3669 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3669 >> bitcast<u32>(27i))) - 24i)))) * _e3657));
                        }
                        let _e3699 = phi_28965_;
                        let _e3701 = phi_28962_;
                        phi_28963_ = _e3699;
                        phi_28960_ = _e3701;
                        phi_28951_ = (_e3624 + (_e3657 * f32((_e3645 & 255u))));
                        phi_28946_ = (_e3626 + _e3657);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3703 = phi_28963_;
                        let _e3705 = phi_28960_;
                        let _e3707 = phi_28951_;
                        let _e3709 = phi_28946_;
                        phi_28194_ = _e3703;
                        phi_28191_ = _e3705;
                        phi_28188_ = _e3707;
                        phi_28187_ = _e3709;
                        phi_28186_ = (_e3628 + 1i);
                    }
                }
                let _e3712 = local_56;
                if (_e3712 < 0.0001f) {
                    phi_28279_ = 1f;
                    phi_28260_ = vec3<f32>(0f, 0f, 0f);
                    phi_28251_ = 1f;
                    phi_28228_ = false;
                    break;
                }
                let _e3715 = local_57;
                let _e3718 = local_58;
                let _e3721 = local_59;
                let _e3723 = local_60;
                let _e3725 = local_61;
                let _e3728 = local_62;
                let _e3731 = local_63;
                let _e3733 = local_64;
                phi_28279_ = (_e3718 / (255f * _e3715));
                phi_28260_ = (_e3728 / vec3<f32>(_e3721, _e3723, _e3725));
                phi_28251_ = (_e3731 / _e3733);
                phi_28228_ = true;
                break;
            }
        }
        let _e3736 = phi_28279_;
        let _e3738 = phi_28260_;
        let _e3740 = phi_28251_;
        let _e3742 = phi_28228_;
        phi_28344_ = _e3576;
        if _e3742 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3746 = global.member_35[3u];
                    let _e3748 = i32((_e3746 + 0.5f));
                    if ((_e3748 & 1i) != 0i) {
                        phi_28311_ = max(vec3(_e3736), (((((((_e2098 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3736) + ((_e2098 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3736) + ((_e2098 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3736));
                    } else {
                        phi_28311_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e3765 = phi_28311_;
                    let _e3766 = (_e3578 * _e3765);
                    if ((_e3748 & 2i) == 0i) {
                        phi_28312_ = _e3766;
                        break;
                    }
                    let _e3773 = global.member_36[1u];
                    phi_28312_ = mix(_e3766, (_e3738 + (_e3766 * _e3740)), vec3(_e3773));
                    break;
                }
            }
            let _e3777 = phi_28312_;
            phi_28344_ = (_e3576 + ((_e2098 * (_e3777 - _e3578)) * _e2192));
        }
        let _e3783 = phi_28344_;
        let _e3786 = global.member_13[3u];
        phi_28343_ = _e3783;
        if (_e3786 > 0.5f) {
            let _e3789 = global.member_11;
            let _e3794 = global.member_11[3u];
            let _e3796 = global_3;
            let _e3797 = _e3796.xy;
            let _e3799 = global.member_12;
            let _e3804 = global.member_13;
            let _e3807 = clamp(floor((_e3797 * _e3799.xy)), vec2<f32>(0f, 0f), (_e3804.xy - vec2<f32>(1f, 1f)));
            let _e3812 = global.member_12[2u];
            let _e3816 = global.member_12[3u];
            let _e3821 = global.member_13[2u];
            let _e3826 = global.member_13[1u];
            let _e3832 = global.member_13[0u];
            let _e3836 = u32(((((clamp(floor(((log2(max((dot(_e3789.xyz, _e1311) + _e3794), 0.000001f)) * _e3812) + _e3816)), 0f, (_e3821 - 1f)) * _e3826) + _e3807.y) * _e3832) + _e3807.x));
            let _e3843 = global_23.member[(_e3836 >> bitcast<u32>(2i))][(_e3836 & 3u)];
            let _e3844 = (_e3843 & 65535u);
            phi_28345_ = _e3783;
            phi_28341_ = _e3844;
            loop {
                let _e3848 = phi_28345_;
                let _e3850 = phi_28341_;
                local_117 = _e3848;
                if (_e3850 < (_e3844 + (_e3843 >> bitcast<u32>(16i)))) {
                    let _e3853 = (_e3850 / 3u);
                    let _e3860 = global_24.member[(_e3853 >> bitcast<u32>(2i))][(_e3853 & 3u)];
                    let _e3866 = ((_e3860 >> bitcast<u32>(((_e3850 - (_e3853 * 3u)) * 10u))) & 1023u);
                    let _e3869 = global_19.member[_e3866];
                    let _e3871 = (_e3869.xyz - _e1311);
                    let _e3872 = dot(_e3871, _e3871);
                    let _e3874 = (_e3872 * _e3869.w);
                    let _e3877 = clamp((1f - (_e3874 * _e3874)), 0f, 1f);
                    let _e3880 = (_e3871 * inverseSqrt(max(_e3872, 0.00000001f)));
                    let _e3883 = global_21.member[_e3866];
                    let _e3886 = global_22.member[_e3866];
                    let _e3894 = clamp(((dot(-(_e3880), _e3886.xyz) * _e3883.w) + _e3886.w), 0f, 1f);
                    let _e3901 = (_e3883.xyz * ((((_e3877 * _e3877) * _e3894) * _e3894) / max(_e3872, 0.0001f)));
                    phi_28816_ = _e3901;
                    if _e1321 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3905 = global.member_21[2u];
                                let _e3906 = u32(_e3905);
                                if (_e3866 < _e3906) {
                                    let _e3910 = global.member_26[_e3866];
                                    let _e3913 = global.member_15[_e3866];
                                    let _e3922 = (_e3910.z * max((_e3913 * vec4<f32>(_e1311.x, _e1311.y, _e1311.z, 1f)).w, 0f));
                                    let _e3925 = global.member_25[0u];
                                    let _e3931 = global.member_25[1u];
                                    let _e3934 = ((_e1311 + (_e1318 * (_e3922 * _e3925))) + (_e3880 * (_e3922 * _e3931)));
                                    let _e3939 = (_e3913 * vec4<f32>(_e3934.x, _e3934.y, _e3934.z, 1f));
                                    if (_e3939.w <= 0f) {
                                        phi_28753_ = 1f;
                                        break;
                                    }
                                    let _e3944 = (_e3939.xyz / vec3(_e3939.w));
                                    let _e3946 = (_e3944.x < 0f);
                                    phi_13190_ = _e3946;
                                    if !(_e3946) {
                                        phi_13190_ = (_e3944.x > 1f);
                                    }
                                    let _e3950 = phi_13190_;
                                    phi_13197_ = _e3950;
                                    if !(_e3950) {
                                        phi_13197_ = (_e3944.y < 0f);
                                    }
                                    let _e3955 = phi_13197_;
                                    phi_13204_ = _e3955;
                                    if !(_e3955) {
                                        phi_13204_ = (_e3944.y > 1f);
                                    }
                                    let _e3960 = phi_13204_;
                                    phi_13211_ = _e3960;
                                    if !(_e3960) {
                                        phi_13211_ = (_e3944.z > 1f);
                                    }
                                    let _e3965 = phi_13211_;
                                    if _e3965 {
                                        phi_28753_ = 1f;
                                        break;
                                    }
                                    let _e3968 = _e3910.xy;
                                    let _e3970 = global.member_23;
                                    let _e3971 = _e3970.zw;
                                    let _e3974 = global.member_25[3u];
                                    let _e3976 = (_e3968 + (_e3944.xy * _e3971));
                                    let _e3978 = global.member_22;
                                    let _e3979 = _e3978.xy;
                                    let _e3980 = (_e3979 * 0.5f);
                                    let _e3981 = (_e3968 + _e3980);
                                    let _e3983 = ((_e3968 + _e3971) - _e3980);
                                    let _e3988 = vec4<f32>(_e3981.x, _e3981.y, _e3983.x, _e3983.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3992 = global.member_25[2u];
                                            let _e3993 = i32(_e3992);
                                            if (_e3993 > 0i) {
                                                let _e3998 = global.member_10[3u];
                                                let _e4006 = (fract((52.982918f * fract(dot((_e3797 + vec2((5.588238f * _e3998))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_28752_ = vec2<f32>(cos(_e4006), sin(_e4006));
                                                phi_28750_ = 0f;
                                                phi_28749_ = 0f;
                                                phi_28748_ = 0i;
                                                loop {
                                                    let _e4013 = phi_28752_;
                                                    let _e4015 = phi_28750_;
                                                    let _e4017 = phi_28749_;
                                                    let _e4019 = phi_28748_;
                                                    local_65 = _e4017;
                                                    local_66 = _e4015;
                                                    if (_e4019 < _e3993) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4023 = ((f32(_e4019) + 0.5f) * (1f / f32(_e3993)));
                                                        let _e4027 = (1f - (0.5f * _e4023));
                                                        let _e4032 = clamp((_e3976 + ((_e4013 * sqrt(_e4023)) * (_e3979 * _e3974))), _e3988.xy, _e3988.zw);
                                                        let _e4037 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4032.x, _e4032.y, _e3944.z).xy, _e3944.z);
                                                        phi_28752_ = vec2<f32>(((_e4013.x * -0.7373688f) - (_e4013.y * 0.6754903f)), ((_e4013.x * 0.6754903f) + (_e4013.y * -0.7373688f)));
                                                        phi_28750_ = (_e4015 + _e4027);
                                                        phi_28749_ = (_e4017 + (_e4027 * _e4037));
                                                        phi_28748_ = (_e4019 + 1i);
                                                    }
                                                }
                                                let _e4052 = local_65;
                                                let _e4054 = local_66;
                                                phi_28751_ = (_e4052 / _e4054);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4059 = global.member_22[2u];
                                                    let _e4060 = i32(_e4059);
                                                    if (_e4060 <= 0i) {
                                                        let _e4064 = clamp(_e3976, _e3988.xy, _e3988.zw);
                                                        let _e4069 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4064.x, _e4064.y, _e3944.z).xy, _e3944.z);
                                                        phi_28747_ = _e4069;
                                                        break;
                                                    }
                                                    let _e4071 = ((_e3976 / _e3979) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4072 = floor(_e4071);
                                                    let _e4073 = (_e4071 - _e4072);
                                                    let _e4075 = (_e4060 == 1i);
                                                    if _e4075 {
                                                        let _e4076 = (_e4073 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4076);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4076);
                                                        let _e4082 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4073) / _e4082) - vec2<f32>(1f, 1f));
                                                        let _e4086 = local_16[1i];
                                                        local_17[1i] = ((_e4073 / _e4086) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4090 = (_e4073 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4090);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4090);
                                                        let _e4098 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4073 * 2f)) / _e4098) - vec2<f32>(2f, 2f));
                                                        let _e4103 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4073) / _e4103);
                                                        let _e4106 = local_16[2i];
                                                        local_17[2i] = ((_e4073 / _e4106) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4111 = select(3i, 2i, _e4075);
                                                    phi_28740_ = 0f;
                                                    phi_28737_ = 0i;
                                                    loop {
                                                        let _e4113 = phi_28740_;
                                                        let _e4115 = phi_28737_;
                                                        local_67 = _e4113;
                                                        if (_e4115 < _e4111) {
                                                            phi_28746_ = _e4113;
                                                            phi_28743_ = 0i;
                                                            loop {
                                                                let _e4118 = phi_28746_;
                                                                let _e4120 = phi_28743_;
                                                                local_115 = _e4118;
                                                                if (_e4120 < _e4111) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4124 = local_17[_e4120][0u];
                                                                    let _e4127 = local_17[_e4115][1u];
                                                                    let _e4133 = clamp((_e3979 * ((_e4072 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4124, _e4127))), _e3988.xy, _e3988.zw);
                                                                    let _e4136 = local_16[_e4120][0u];
                                                                    let _e4139 = local_16[_e4115][1u];
                                                                    let _e4145 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4133.x, _e4133.y, _e3944.z).xy, _e3944.z);
                                                                    phi_28746_ = (_e4118 + ((_e4136 * _e4139) * _e4145));
                                                                    phi_28743_ = (_e4120 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9776 = local_115;
                                                            phi_28740_ = _e9776;
                                                            phi_28737_ = (_e4115 + 1i);
                                                        }
                                                    }
                                                    let _e4151 = local_67;
                                                    phi_28747_ = (_e4151 * select(0.0069444445f, 0.0625f, _e4075));
                                                    break;
                                                }
                                            }
                                            let _e4154 = phi_28747_;
                                            phi_28751_ = _e4154;
                                            break;
                                        }
                                    }
                                    let _e4156 = phi_28751_;
                                    phi_28753_ = _e4156;
                                    break;
                                }
                                let _e4157 = (_e3866 - _e3906);
                                let _e4160 = global.member_21[3u];
                                if (_e4157 >= u32(_e4160)) {
                                    phi_28753_ = 1f;
                                    break;
                                }
                                let _e4165 = global.member_27[_e4157];
                                let _e4168 = global.member_28[_e4157];
                                let _e4170 = _e4165.xyz;
                                let _e4173 = (_e4165.w * length((_e1311 - _e4170)));
                                let _e4176 = global.member_25[0u];
                                let _e4182 = global.member_25[1u];
                                let _e4186 = (((_e1311 + (_e1318 * (_e4173 * _e4176))) + (_e3880 * (_e4173 * _e4182))) - _e4170);
                                let _e4187 = abs(_e4186);
                                let _e4190 = (_e4187.x >= _e4187.y);
                                phi_13283_ = _e4190;
                                if _e4190 {
                                    phi_13283_ = (_e4187.x >= _e4187.z);
                                }
                                let _e4194 = phi_13283_;
                                if _e4194 {
                                    phi_28719_ = select(1i, 0i, (_e4186.x > 0f));
                                    phi_28717_ = _e4187.x;
                                } else {
                                    let _e4199 = (_e4187.y >= _e4187.z);
                                    if _e4199 {
                                        phi_28720_ = select(3i, 2i, (_e4186.y > 0f));
                                    } else {
                                        phi_28720_ = select(5i, 4i, (_e4186.z > 0f));
                                    }
                                    let _e4207 = phi_28720_;
                                    phi_28719_ = _e4207;
                                    phi_28717_ = select(_e4187.z, _e4187.y, _e4199);
                                }
                                let _e4210 = phi_28719_;
                                let _e4212 = phi_28717_;
                                if (_e4212 <= 0f) {
                                    phi_28753_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4215 = local_18[_e4210];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4218 = local_19[_e4210];
                                let _e4223 = global.member_24[2u];
                                let _e4226 = (vec2<f32>(dot(_e4186, _e4215), dot(_e4186, _e4218)) / vec2((_e4212 * _e4223)));
                                let _e4230 = (_e4168.z + (_e4168.w / _e4212));
                                if (_e4230 > 1f) {
                                    phi_28753_ = 1f;
                                    break;
                                }
                                let _e4245 = global.member_24;
                                let _e4246 = _e4245.xy;
                                let _e4248 = (_e4168.xy + (vec2<f32>(f32((_e4210 - (i32(floor((f32(_e4210) / f32(3i)))) * 3i))), f32((_e4210 / 3i))) * _e4246));
                                let _e4258 = global.member_25[3u];
                                let _e4260 = (_e4248 + (vec2<f32>((0.5f + (0.5f * _e4226.x)), (0.5f - (0.5f * _e4226.y))) * _e4246));
                                let _e4262 = global.member_22;
                                let _e4263 = _e4262.xy;
                                let _e4264 = (_e4263 * 0.5f);
                                let _e4265 = (_e4248 + _e4264);
                                let _e4267 = ((_e4248 + _e4246) - _e4264);
                                let _e4272 = vec4<f32>(_e4265.x, _e4265.y, _e4267.x, _e4267.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4276 = global.member_25[2u];
                                        let _e4277 = i32(_e4276);
                                        if (_e4277 > 0i) {
                                            let _e4282 = global.member_10[3u];
                                            let _e4290 = (fract((52.982918f * fract(dot((_e3797 + vec2((5.588238f * _e4282))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28736_ = vec2<f32>(cos(_e4290), sin(_e4290));
                                            phi_28734_ = 0f;
                                            phi_28733_ = 0f;
                                            phi_28732_ = 0i;
                                            loop {
                                                let _e4297 = phi_28736_;
                                                let _e4299 = phi_28734_;
                                                let _e4301 = phi_28733_;
                                                let _e4303 = phi_28732_;
                                                local_68 = _e4301;
                                                local_69 = _e4299;
                                                if (_e4303 < _e4277) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4307 = ((f32(_e4303) + 0.5f) * (1f / f32(_e4277)));
                                                    let _e4311 = (1f - (0.5f * _e4307));
                                                    let _e4316 = clamp((_e4260 + ((_e4297 * sqrt(_e4307)) * (_e4263 * _e4258))), _e4272.xy, _e4272.zw);
                                                    let _e4321 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4316.x, _e4316.y, _e4230).xy, _e4230);
                                                    phi_28736_ = vec2<f32>(((_e4297.x * -0.7373688f) - (_e4297.y * 0.6754903f)), ((_e4297.x * 0.6754903f) + (_e4297.y * -0.7373688f)));
                                                    phi_28734_ = (_e4299 + _e4311);
                                                    phi_28733_ = (_e4301 + (_e4311 * _e4321));
                                                    phi_28732_ = (_e4303 + 1i);
                                                }
                                            }
                                            let _e4336 = local_68;
                                            let _e4338 = local_69;
                                            phi_28735_ = (_e4336 / _e4338);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4343 = global.member_22[2u];
                                                let _e4344 = i32(_e4343);
                                                if (_e4344 <= 0i) {
                                                    let _e4348 = clamp(_e4260, _e4272.xy, _e4272.zw);
                                                    let _e4353 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4348.x, _e4348.y, _e4230).xy, _e4230);
                                                    phi_28731_ = _e4353;
                                                    break;
                                                }
                                                let _e4355 = ((_e4260 / _e4263) + vec2<f32>(0.5f, 0.5f));
                                                let _e4356 = floor(_e4355);
                                                let _e4357 = (_e4355 - _e4356);
                                                let _e4359 = (_e4344 == 1i);
                                                if _e4359 {
                                                    let _e4360 = (_e4357 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4360);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4360);
                                                    let _e4366 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4357) / _e4366) - vec2<f32>(1f, 1f));
                                                    let _e4370 = local_14[1i];
                                                    local_15[1i] = ((_e4357 / _e4370) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4374 = (_e4357 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4374);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4374);
                                                    let _e4382 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4357 * 2f)) / _e4382) - vec2<f32>(2f, 2f));
                                                    let _e4387 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4357) / _e4387);
                                                    let _e4390 = local_14[2i];
                                                    local_15[2i] = ((_e4357 / _e4390) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4395 = select(3i, 2i, _e4359);
                                                phi_28724_ = 0f;
                                                phi_28721_ = 0i;
                                                loop {
                                                    let _e4397 = phi_28724_;
                                                    let _e4399 = phi_28721_;
                                                    local_70 = _e4397;
                                                    if (_e4399 < _e4395) {
                                                        phi_28730_ = _e4397;
                                                        phi_28727_ = 0i;
                                                        loop {
                                                            let _e4402 = phi_28730_;
                                                            let _e4404 = phi_28727_;
                                                            local_116 = _e4402;
                                                            if (_e4404 < _e4395) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4408 = local_15[_e4404][0u];
                                                                let _e4411 = local_15[_e4399][1u];
                                                                let _e4417 = clamp((_e4263 * ((_e4356 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4408, _e4411))), _e4272.xy, _e4272.zw);
                                                                let _e4420 = local_14[_e4404][0u];
                                                                let _e4423 = local_14[_e4399][1u];
                                                                let _e4429 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4417.x, _e4417.y, _e4230).xy, _e4230);
                                                                phi_28730_ = (_e4402 + ((_e4420 * _e4423) * _e4429));
                                                                phi_28727_ = (_e4404 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9795 = local_116;
                                                        phi_28724_ = _e9795;
                                                        phi_28721_ = (_e4399 + 1i);
                                                    }
                                                }
                                                let _e4435 = local_70;
                                                phi_28731_ = (_e4435 * select(0.0069444445f, 0.0625f, _e4359));
                                                break;
                                            }
                                        }
                                        let _e4438 = phi_28731_;
                                        phi_28735_ = _e4438;
                                        break;
                                    }
                                }
                                let _e4440 = phi_28735_;
                                phi_28753_ = _e4440;
                                break;
                            }
                        }
                        let _e4442 = phi_28753_;
                        phi_28816_ = (_e3901 * _e4442);
                    }
                    let _e4445 = phi_28816_;
                    let _e4446 = dot(_e1303, _e3880);
                    local_114 = (_e3848 + (((_e2098 * max(_e4446, 0f)) * _e4445) + (_e4445 * ((pow(max(dot(_e1303, normalize((_e3880 + _e1313))), 0f), _e2201) * _e2205) * step(0f, _e4446)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9762 = local_114;
                    phi_28345_ = _e9762;
                    phi_28341_ = (_e3850 + bitcast<u32>(1i));
                }
            }
            let _e9806 = local_117;
            phi_28343_ = _e9806;
        }
        let _e4464 = phi_28343_;
        phi_28342_ = _e4464;
    } else {
        if _e329 {
            phi_27033_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e479.x > 0f) {
                let _e4469 = textureSampleGrad(global_32, global_8, _e477, _e475.xy, _e475.zw);
                phi_27033_ = (_e4469 * _e479.x);
            }
            let _e4472 = phi_27033_;
            phi_27047_ = _e4472;
            if (_e479.y > 0f) {
                let _e4477 = textureSampleGrad(global_32, global_8, _e473, _e471.xy, _e471.zw);
                phi_27047_ = (_e4472 + (_e4477 * _e479.y));
            }
            let _e4481 = phi_27047_;
            phi_27048_ = _e4481;
            if (_e479.z > 0f) {
                let _e4486 = textureSampleGrad(global_32, global_8, _e469, _e467.xy, _e467.zw);
                phi_27048_ = (_e4481 + (_e4486 * _e479.z));
            }
            let _e4490 = phi_27048_;
            phi_27049_ = _e4490;
        } else {
            let _e4491 = textureSample(global_32, global_8, _e325);
            phi_27049_ = _e4491;
        }
        let _e4493 = phi_27049_;
        let _e4496 = global_11.member_4[0u];
        let _e4500 = global_33[1u];
        let _e4502 = clamp(((_e4496 * _e4493.z) * _e4500), 0f, 1f);
        let _e4505 = global_11.member_4[1u];
        let _e4509 = global_33[0u];
        let _e4511 = clamp(((_e4505 * _e4493.y) * _e4509), 0.045f, 1f);
        phi_27216_ = _e4502;
        phi_27198_ = _e4511;
        if (_e929 > 0f) {
            phi_27216_ = mix(_e4502, _e927.y, _e929);
            phi_27198_ = mix(_e4511, max(_e927.x, 0.045f), _e929);
        }
        let _e4519 = phi_27216_;
        let _e4521 = phi_27198_;
        let _e4522 = (_e4521 * _e4521);
        let _e4524 = (_e2098 * (1f - _e4519));
        let _e4526 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2098, vec3(_e4519));
        let _e4527 = (_e1294 > 0f);
        phi_27243_ = _e1303;
        if _e4527 {
            let _e4528 = dpdx(_e1311);
            let _e4529 = dpdy(_e1311);
            let _e4530 = cross(_e4528, _e4529);
            phi_27244_ = _e1303;
            if (dot(_e4530, _e4530) > 0.00000000000000000001f) {
                phi_27244_ = normalize(((normalize(_e4530) * select(1f, -1f, (dot(_e4530, _e1313) < 0f))) + (_e1303 - _e933)));
            }
            let _e4542 = phi_27244_;
            phi_27243_ = _e4542;
        }
        let _e4544 = phi_27243_;
        let _e4546 = max(dot(_e4544, _e1313), 0.0001f);
        let _e4549 = dot(_e4544, _e1307);
        let _e4550 = clamp(_e4549, 0f, 1f);
        let _e4552 = clamp(dot(_e4544, _e1315), 0f, 1f);
        let _e4554 = clamp(dot(_e1313, _e1315), 0f, 1f);
        phi_27248_ = _e4546;
        phi_27247_ = _e4554;
        if _e4527 {
            phi_27248_ = max(_e4546, 0.5f);
            phi_27247_ = max(_e4554, 0.5f);
        }
        let _e4558 = phi_27248_;
        let _e4560 = phi_27247_;
        let _e4563 = (vec3<f32>(1f, 1f, 1f) - _e4526);
        let _e4565 = (_e4526 + (_e4563 * pow((1f - _e4560), 5f)));
        let _e4566 = (_e4522 * _e4522);
        let _e4568 = (_e4566 - 1f);
        let _e4570 = (((_e4552 * _e4552) * _e4568) + 1f);
        let _e4575 = (1f - _e4566);
        let _e4578 = sqrt((((_e4558 * _e4558) * _e4575) + _e4566));
        let _e4597 = ((((((vec3<f32>(1f, 1f, 1f) - _e4565) * _e4524) * clamp(dot(_e1303, _e1307), 0f, 1f)) + (((_e4565 * ((_e4566 / ((3.1415927f * _e4570) * _e4570)) * (0.5f / max(((_e4550 * _e4578) + (_e4558 * sqrt((((_e4550 * _e4550) * _e4575) + _e4566)))), 0.00001f)))) * 3.1415927f) * _e4550)) * _e2105) * _e2096);
        phi_27376_ = _e4597;
        if _e4527 {
            phi_27376_ = (_e4597 + (((((_e4524 * _e2105) * _e2096) * _e1294) * clamp(-(_e4549), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1313), _e1307), 0f, 1f), 3f)))));
        }
        let _e4613 = phi_27376_;
        let _e4616 = global.member_29[0u];
        let _e4617 = (_e4616 > 0.5f);
        if _e4617 {
            let _e4622 = textureSample(global_9, global_10, (((vec2<f32>(_e4558, _e4521) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4625 = global.member_29;
            let _e4632 = ((_e4625.z * _e1303.x) - (_e4625.w * _e1303.z));
            let _e4636 = ((_e4625.w * _e1303.x) + (_e4625.z * _e1303.z));
            let _e4640 = (1.092548f * _e4632);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1303.y), (0.488603f * _e4636), (0.488603f * _e4632), (_e4640 * _e1303.y), ((1.092548f * _e1303.y) * _e4636), (0.315392f * (((3f * _e4636) * _e4636) - 1f)), (_e4640 * _e4636), (0.546274f * ((_e4632 * _e4632) - (_e1303.y * _e1303.y))));
            phi_27280_ = vec3<f32>(0f, 0f, 0f);
            phi_27279_ = 0i;
            loop {
                let _e4655 = phi_27280_;
                let _e4657 = phi_27279_;
                local_71 = _e4655;
                if (_e4657 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4661 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e4657, 0i)), 0i);
                    let _e4664 = local_13[_e4657];
                    phi_27280_ = (_e4655 + (_e4661.xyz * _e4664));
                    phi_27279_ = (_e4657 + 1i);
                }
            }
            let _e4669 = local_71;
            let _e4673 = global.member_29[1u];
            let _e4676 = reflect(-(_e1313), _e4544);
            let _e4693 = vec2<f32>(((atan2(((_e4625.z * _e4676.x) - (_e4625.w * _e4676.z)), -(((_e4625.w * _e4676.x) + (_e4625.z * _e4676.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4676.y, -1f, 1f)) * 0.31830987f));
            let _e4694 = (_e4521 * 5f);
            let _e4696 = min(i32(_e4694), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4698 = local_11[_e4696];
            let _e4702 = ((_e4693 * vec2<f32>(_e4698.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4703 = floor(_e4702);
            let _e4704 = (_e4702 - _e4703);
            let _e4706 = i32(_e4703.x);
            let _e4708 = i32(_e4703.y);
            phi_27283_ = _e4706;
            if (_e4706 < 0i) {
                phi_27283_ = (_e4706 + _e4698.z);
            }
            let _e4713 = phi_27283_;
            phi_27284_ = _e4713;
            if (_e4713 >= _e4698.z) {
                phi_27284_ = (_e4713 - _e4698.z);
            }
            let _e4718 = phi_27284_;
            let _e4719 = (_e4718 + 1i);
            let _e4721 = select(_e4719, 0i, (_e4719 == _e4698.z));
            let _e4725 = min((_e4708 + 1i), (_e4698.w - 1i));
            let _e4726 = max(_e4708, 0i);
            let _e4727 = _e4698.xy;
            let _e4730 = textureLoad(global_7, (_e4727 + vec2<i32>(_e4718, _e4726)), 0i);
            let _e4734 = textureLoad(global_7, (_e4727 + vec2<i32>(_e4721, _e4726)), 0i);
            let _e4738 = textureLoad(global_7, (_e4727 + vec2<i32>(_e4718, _e4725)), 0i);
            let _e4742 = textureLoad(global_7, (_e4727 + vec2<i32>(_e4721, _e4725)), 0i);
            let _e4745 = vec3(_e4704.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4753 = local_12[(_e4696 + 1i)];
            let _e4757 = ((_e4693 * vec2<f32>(_e4753.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4758 = floor(_e4757);
            let _e4759 = (_e4757 - _e4758);
            let _e4761 = i32(_e4758.x);
            let _e4763 = i32(_e4758.y);
            phi_27290_ = _e4761;
            if (_e4761 < 0i) {
                phi_27290_ = (_e4761 + _e4753.z);
            }
            let _e4768 = phi_27290_;
            phi_27291_ = _e4768;
            if (_e4768 >= _e4753.z) {
                phi_27291_ = (_e4768 - _e4753.z);
            }
            let _e4773 = phi_27291_;
            let _e4774 = (_e4773 + 1i);
            let _e4776 = select(_e4774, 0i, (_e4774 == _e4753.z));
            let _e4780 = min((_e4763 + 1i), (_e4753.w - 1i));
            let _e4781 = max(_e4763, 0i);
            let _e4782 = _e4753.xy;
            let _e4785 = textureLoad(global_7, (_e4782 + vec2<i32>(_e4773, _e4781)), 0i);
            let _e4789 = textureLoad(global_7, (_e4782 + vec2<i32>(_e4776, _e4781)), 0i);
            let _e4793 = textureLoad(global_7, (_e4782 + vec2<i32>(_e4773, _e4780)), 0i);
            let _e4797 = textureLoad(global_7, (_e4782 + vec2<i32>(_e4776, _e4780)), 0i);
            let _e4800 = vec3(_e4759.x);
            phi_27334_ = (max(_e4669, vec3<f32>(0f, 0f, 0f)) * _e4673);
            phi_27322_ = _e4622.xy;
            phi_27298_ = (mix(mix(mix(_e4730.xyz, _e4734.xyz, _e4745), mix(_e4738.xyz, _e4742.xyz, _e4745), vec3(_e4704.y)), mix(mix(_e4785.xyz, _e4789.xyz, _e4800), mix(_e4793.xyz, _e4797.xyz, _e4800), vec3(_e4759.y)), vec3((_e4694 - f32(_e4696)))) * _e4673);
        } else {
            let _e4812 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4521) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4825 = global.member_9;
            let _e4826 = _e4825.xyz;
            let _e4828 = global.member_8;
            let _e4829 = _e4828.xyz;
            let _e4837 = global.member_8[3u];
            let _e4838 = (mix(_e4826, _e4829, vec3(((_e1303.y * 0.5f) + 0.5f))) * _e4837);
            phi_27334_ = _e4838;
            phi_27322_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4812.x * _e4812.x), exp2((-9.28f * _e4558))) * _e4812.x) + _e4812.y)) + _e4812.zw);
            phi_27298_ = mix((mix(_e4826, _e4829, vec3(((reflect(-(_e1313), _e4544).y * 0.5f) + 0.5f))) * _e4837), _e4838, vec3(_e4521));
        }
        let _e4850 = phi_27334_;
        let _e4852 = phi_27322_;
        let _e4854 = phi_27298_;
        phi_5945_ = _e2106;
        if _e2106 {
            let _e4857 = global.member_33[2u];
            phi_5945_ = (_e4857 > 0.5f);
        }
        let _e4860 = phi_5945_;
        phi_27343_ = _e4854;
        if _e4860 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4863 = global.member_31;
                    let _e4864 = _e4863.xyz;
                    let _e4867 = global.member_33[0u];
                    let _e4872 = global.member_31[3u];
                    let _e4881 = global.member_32[1u];
                    let _e4887 = global.member_32[0u];
                    let _e4890 = (((_e4887 * (1f - smoothstep((_e4867 * 0.5f), _e4867, abs((dot(_e4864, _e1311) - _e4872))))) * smoothstep(0.5f, 0.9f, dot(_e1318, _e4864))) * (1f - smoothstep((_e4881 * 0.5f), _e4881, _e4521)));
                    if (_e4890 <= 0f) {
                        phi_27319_ = _e4854;
                        break;
                    }
                    let _e4897 = global.member_32[3u];
                    let _e4899 = (_e1311 + ((_e1303 - (_e4864 * dot(_e1303, _e4864))) * _e4897));
                    let _e4901 = global.member_30;
                    let _e4906 = (_e4901 * vec4<f32>(_e4899.x, _e4899.y, _e4899.z, 1f));
                    let _e4918 = global.member_32[2u];
                    phi_27318_ = 0f;
                    phi_27317_ = vec3<f32>(0f, 0f, 0f);
                    phi_27316_ = 0i;
                    loop {
                        let _e4921 = phi_27318_;
                        let _e4923 = phi_27317_;
                        let _e4925 = phi_27316_;
                        local_72 = _e4923;
                        local_73 = _e4921;
                        if (_e4925 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4927 = f32(_e4925);
                            let _e4932 = (_e4927 * 2.3999631f);
                            let _e4936 = global.member_33[1u];
                            let _e4941 = ((((vec2<f32>(_e4906.x, -(_e4906.y)) / vec2(_e4906.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4932) * _e4936), sin(_e4932)) * (sqrt(((_e4927 + 0.5f) * 0.083333336f)) * (_e4918 * _e4521))));
                            let _e4943 = min(_e4941, (vec2<f32>(1f, 1f) - _e4941));
                            let _e4947 = smoothstep(0f, 0.04f, min(_e4943.x, _e4943.y));
                            let _e4949 = textureSampleLevel(global_25, global_8, clamp(_e4941, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4950 = _e4949.xyz;
                            phi_27318_ = (_e4921 + (_e4949.w * _e4947));
                            phi_27317_ = (_e4923 + ((_e4950 / (vec3<f32>(1f, 1f, 1f) - min(_e4950, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4947));
                            phi_27316_ = (_e4925 + 1i);
                        }
                    }
                    let _e4961 = local_72;
                    let _e4964 = local_73;
                    phi_27319_ = mix(_e4854, ((_e4961 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4854 * (1f - (_e4964 * 0.083333336f)))), vec3(_e4890));
                    break;
                }
            }
            let _e4972 = phi_27319_;
            phi_27343_ = _e4972;
        }
        let _e4974 = phi_27343_;
        let _e4979 = ((_e4526 * _e4852.x) + vec3(_e4852.y));
        let _e4981 = ((vec3<f32>(1f, 1f, 1f) - _e4979) * _e4524);
        let _e4986 = (_e4613 + (((_e4981 * _e4850) + (_e4979 * _e4974)) * _e2192));
        let _e4989 = global.member_34[0u];
        let _e4992 = global.member_34[1u];
        phi_27926_ = _e4986;
        phi_27871_ = _e4974;
        phi_27818_ = _e4850;
        if ((_e4989 + _e4992) > 0.5f) {
            if (_e4992 > 0.5f) {
                phi_27383_ = _e4850;
                phi_27382_ = 0i;
                loop {
                    let _e4999 = phi_27383_;
                    let _e5001 = phi_27382_;
                    local_118 = _e4999;
                    if (_e5001 < i32(_e4992)) {
                        let _e5004 = (8i * (i32(_e4989) + _e5001));
                        let _e5008 = global_6.member[(_e5004 + 3i)];
                        let _e5009 = bitcast<vec4<f32>>(_e5008);
                        let _e5012 = global_6.member[_e5004];
                        let _e5013 = bitcast<vec4<f32>>(_e5012);
                        let _e5017 = global_6.member[(_e5004 + 1i)];
                        let _e5018 = bitcast<vec4<f32>>(_e5017);
                        let _e5022 = global_6.member[(_e5004 + 2i)];
                        let _e5023 = bitcast<vec4<f32>>(_e5022);
                        let _e5024 = _e5013.xyz;
                        let _e5028 = _e5018.xyz;
                        let _e5032 = _e5023.xyz;
                        let _e5036 = vec3<f32>((dot(_e5024, _e1311) + _e5013.w), (dot(_e5028, _e1311) + _e5018.w), (dot(_e5032, _e1311) + _e5023.w));
                        let _e5037 = _e5009.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5041 = (_e5037 - abs(_e5036));
                                let _e5046 = min(_e5041.x, min(_e5041.y, _e5041.z));
                                if (_e5046 <= 0f) {
                                    phi_28165_ = 0f;
                                    break;
                                }
                                if (_e5009.w <= 0f) {
                                    phi_28165_ = 1f;
                                    break;
                                }
                                let _e5050 = min((_e5046 / _e5009.w), 1f);
                                phi_28165_ = ((_e5050 * _e5050) * (3f - (2f * _e5050)));
                                break;
                            }
                        }
                        let _e5056 = phi_28165_;
                        if (_e5056 <= 0f) {
                            phi_28879_ = _e4999;
                            continue;
                        }
                        let _e5061 = global_6.member[(_e5004 + 4i)];
                        let _e5063 = bitcast<vec4<f32>>(_e5061).xyz;
                        let _e5067 = global_6.member[(_e5004 + 5i)];
                        let _e5068 = bitcast<vec4<f32>>(_e5067);
                        let _e5073 = global_6.member[(_e5004 + 6i)][0u];
                        let _e5074 = bitcast<i32>(_e5073);
                        let _e5075 = dot(_e5024, _e1303);
                        let _e5076 = dot(_e5028, _e1303);
                        let _e5077 = dot(_e5032, _e1303);
                        let _e5078 = vec3<f32>(_e5075, _e5076, _e5077);
                        let _e5084 = ((_e1311 + (_e1303 * _e5068.x)) + (_e1313 * _e5068.y));
                        let _e5099 = clamp(((((vec3<f32>((dot(_e5024, _e5084) + _e5013.w), (dot(_e5028, _e5084) + _e5018.w), (dot(_e5032, _e5084) + _e5023.w)) + _e5037) / max((_e5037 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5063) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5063 - vec3<f32>(1f, 1f, 1f)));
                        let _e5100 = vec3<i32>(_e5063);
                        let _e5104 = min(vec3<i32>(_e5099), max((_e5100 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5106 = (_e5099 - vec3<f32>(_e5104));
                        let _e5107 = (0.488603f * _e5076);
                        let _e5108 = (0.488603f * _e5077);
                        let _e5109 = (0.488603f * _e5075);
                        let _e5110 = (1.092548f * _e5075);
                        let _e5111 = (_e5110 * _e5076);
                        let _e5113 = ((1.092548f * _e5076) * _e5077);
                        let _e5117 = (0.315392f * (((3f * _e5077) * _e5077) - 1f));
                        let _e5118 = (_e5110 * _e5077);
                        let _e5122 = (0.546274f * ((_e5075 * _e5075) - (_e5076 * _e5076)));
                        let _e5123 = (_e5100 - vec3<i32>(1i, 1i, 1i));
                        let _e5124 = min(_e5104, _e5123);
                        let _e5135 = (_e5074 + ((_e5124.x + (_e5100.x * (_e5124.y + (_e5100.y * _e5124.z)))) * 4i));
                        let _e5136 = (vec3<f32>(1f, 1f, 1f) - _e5106);
                        let _e5143 = ((((((vec3<f32>(_e5124) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5063) * _e5037) * 2f) - _e5037) - _e5036);
                        let _e5149 = (dot((_e5143 * inverseSqrt(max(dot(_e5143, _e5143), 0.0000000001f))), _e5078) + 1f);
                        let _e5152 = (_e5136.x * _e5136.y);
                        let _e5159 = (_e5135 + 3i);
                        let _e5163 = global_6.member[_e5159][1u];
                        let _e5168 = (((_e5152 * _e5136.z) * ((0.25f * (_e5149 * _e5149)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5163).y > 0.5f)));
                        let _e5171 = global_6.member[_e5135];
                        let _e5175 = global_6.member[(_e5135 + 1i)];
                        let _e5179 = global_6.member[(_e5135 + 2i)];
                        let _e5182 = global_6.member[_e5159];
                        let _e5184 = unpack2x16float(_e5171.x);
                        let _e5186 = unpack2x16float(_e5171.y);
                        let _e5188 = unpack2x16float(_e5171.z);
                        let _e5190 = unpack2x16float(_e5171.w);
                        let _e5192 = unpack2x16float(_e5175.x);
                        let _e5194 = unpack2x16float(_e5175.y);
                        let _e5196 = unpack2x16float(_e5175.z);
                        let _e5198 = unpack2x16float(_e5175.w);
                        let _e5200 = unpack2x16float(_e5179.x);
                        let _e5202 = unpack2x16float(_e5179.y);
                        let _e5204 = unpack2x16float(_e5179.z);
                        let _e5206 = unpack2x16float(_e5179.w);
                        let _e5208 = unpack2x16float(_e5182.x);
                        let _e5264 = ((((((((((vec3<f32>(_e5184.x, _e5184.y, _e5186.x) * 0.282095f) + (vec3<f32>(_e5186.y, _e5188.x, _e5188.y) * _e5107)) + (vec3<f32>(_e5190.x, _e5190.y, _e5192.x) * _e5108)) + (vec3<f32>(_e5192.y, _e5194.x, _e5194.y) * _e5109)) + (vec3<f32>(_e5196.x, _e5196.y, _e5198.x) * _e5111)) + (vec3<f32>(_e5198.y, _e5200.x, _e5200.y) * _e5113)) + (vec3<f32>(_e5202.x, _e5202.y, _e5204.x) * _e5117)) + (vec3<f32>(_e5204.y, _e5206.x, _e5206.y) * _e5118)) + (vec3<f32>(_e5208.x, _e5208.y, unpack2x16float(_e5182.y).x) * _e5122)) * _e5168);
                        let _e5270 = min((_e5104 + vec3<i32>(1i, 0i, 0i)), _e5123);
                        let _e5279 = (_e5074 + ((_e5270.x + (_e5100.x * (_e5270.y + (_e5100.y * _e5270.z)))) * 4i));
                        let _e5286 = ((((((vec3<f32>(_e5270) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5063) * _e5037) * 2f) - _e5037) - _e5036);
                        let _e5292 = (dot((_e5286 * inverseSqrt(max(dot(_e5286, _e5286), 0.0000000001f))), _e5078) + 1f);
                        let _e5294 = (_e5106.x * _e5136.y);
                        let _e5300 = (_e5279 + 3i);
                        let _e5304 = global_6.member[_e5300][1u];
                        let _e5309 = (((_e5294 * _e5136.z) * ((0.25f * (_e5292 * _e5292)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5304).y > 0.5f)));
                        let _e5312 = global_6.member[_e5279];
                        let _e5316 = global_6.member[(_e5279 + 1i)];
                        let _e5320 = global_6.member[(_e5279 + 2i)];
                        let _e5323 = global_6.member[_e5300];
                        let _e5325 = unpack2x16float(_e5312.x);
                        let _e5327 = unpack2x16float(_e5312.y);
                        let _e5329 = unpack2x16float(_e5312.z);
                        let _e5331 = unpack2x16float(_e5312.w);
                        let _e5333 = unpack2x16float(_e5316.x);
                        let _e5335 = unpack2x16float(_e5316.y);
                        let _e5337 = unpack2x16float(_e5316.z);
                        let _e5339 = unpack2x16float(_e5316.w);
                        let _e5341 = unpack2x16float(_e5320.x);
                        let _e5343 = unpack2x16float(_e5320.y);
                        let _e5345 = unpack2x16float(_e5320.z);
                        let _e5347 = unpack2x16float(_e5320.w);
                        let _e5349 = unpack2x16float(_e5323.x);
                        let _e5405 = ((((((((((vec3<f32>(_e5325.x, _e5325.y, _e5327.x) * 0.282095f) + (vec3<f32>(_e5327.y, _e5329.x, _e5329.y) * _e5107)) + (vec3<f32>(_e5331.x, _e5331.y, _e5333.x) * _e5108)) + (vec3<f32>(_e5333.y, _e5335.x, _e5335.y) * _e5109)) + (vec3<f32>(_e5337.x, _e5337.y, _e5339.x) * _e5111)) + (vec3<f32>(_e5339.y, _e5341.x, _e5341.y) * _e5113)) + (vec3<f32>(_e5343.x, _e5343.y, _e5345.x) * _e5117)) + (vec3<f32>(_e5345.y, _e5347.x, _e5347.y) * _e5118)) + (vec3<f32>(_e5349.x, _e5349.y, unpack2x16float(_e5323.y).x) * _e5122)) * _e5309);
                        let _e5412 = min((_e5104 + vec3<i32>(0i, 1i, 0i)), _e5123);
                        let _e5421 = (_e5074 + ((_e5412.x + (_e5100.x * (_e5412.y + (_e5100.y * _e5412.z)))) * 4i));
                        let _e5428 = ((((((vec3<f32>(_e5412) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5063) * _e5037) * 2f) - _e5037) - _e5036);
                        let _e5434 = (dot((_e5428 * inverseSqrt(max(dot(_e5428, _e5428), 0.0000000001f))), _e5078) + 1f);
                        let _e5436 = (_e5136.x * _e5106.y);
                        let _e5442 = (_e5421 + 3i);
                        let _e5446 = global_6.member[_e5442][1u];
                        let _e5451 = (((_e5436 * _e5136.z) * ((0.25f * (_e5434 * _e5434)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5446).y > 0.5f)));
                        let _e5454 = global_6.member[_e5421];
                        let _e5458 = global_6.member[(_e5421 + 1i)];
                        let _e5462 = global_6.member[(_e5421 + 2i)];
                        let _e5465 = global_6.member[_e5442];
                        let _e5467 = unpack2x16float(_e5454.x);
                        let _e5469 = unpack2x16float(_e5454.y);
                        let _e5471 = unpack2x16float(_e5454.z);
                        let _e5473 = unpack2x16float(_e5454.w);
                        let _e5475 = unpack2x16float(_e5458.x);
                        let _e5477 = unpack2x16float(_e5458.y);
                        let _e5479 = unpack2x16float(_e5458.z);
                        let _e5481 = unpack2x16float(_e5458.w);
                        let _e5483 = unpack2x16float(_e5462.x);
                        let _e5485 = unpack2x16float(_e5462.y);
                        let _e5487 = unpack2x16float(_e5462.z);
                        let _e5489 = unpack2x16float(_e5462.w);
                        let _e5491 = unpack2x16float(_e5465.x);
                        let _e5547 = ((((((((((vec3<f32>(_e5467.x, _e5467.y, _e5469.x) * 0.282095f) + (vec3<f32>(_e5469.y, _e5471.x, _e5471.y) * _e5107)) + (vec3<f32>(_e5473.x, _e5473.y, _e5475.x) * _e5108)) + (vec3<f32>(_e5475.y, _e5477.x, _e5477.y) * _e5109)) + (vec3<f32>(_e5479.x, _e5479.y, _e5481.x) * _e5111)) + (vec3<f32>(_e5481.y, _e5483.x, _e5483.y) * _e5113)) + (vec3<f32>(_e5485.x, _e5485.y, _e5487.x) * _e5117)) + (vec3<f32>(_e5487.y, _e5489.x, _e5489.y) * _e5118)) + (vec3<f32>(_e5491.x, _e5491.y, unpack2x16float(_e5465.y).x) * _e5122)) * _e5451);
                        let _e5554 = min((_e5104 + vec3<i32>(1i, 1i, 0i)), _e5123);
                        let _e5563 = (_e5074 + ((_e5554.x + (_e5100.x * (_e5554.y + (_e5100.y * _e5554.z)))) * 4i));
                        let _e5570 = ((((((vec3<f32>(_e5554) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5063) * _e5037) * 2f) - _e5037) - _e5036);
                        let _e5576 = (dot((_e5570 * inverseSqrt(max(dot(_e5570, _e5570), 0.0000000001f))), _e5078) + 1f);
                        let _e5577 = (_e5106.x * _e5106.y);
                        let _e5583 = (_e5563 + 3i);
                        let _e5587 = global_6.member[_e5583][1u];
                        let _e5592 = (((_e5577 * _e5136.z) * ((0.25f * (_e5576 * _e5576)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5587).y > 0.5f)));
                        let _e5595 = global_6.member[_e5563];
                        let _e5599 = global_6.member[(_e5563 + 1i)];
                        let _e5603 = global_6.member[(_e5563 + 2i)];
                        let _e5606 = global_6.member[_e5583];
                        let _e5608 = unpack2x16float(_e5595.x);
                        let _e5610 = unpack2x16float(_e5595.y);
                        let _e5612 = unpack2x16float(_e5595.z);
                        let _e5614 = unpack2x16float(_e5595.w);
                        let _e5616 = unpack2x16float(_e5599.x);
                        let _e5618 = unpack2x16float(_e5599.y);
                        let _e5620 = unpack2x16float(_e5599.z);
                        let _e5622 = unpack2x16float(_e5599.w);
                        let _e5624 = unpack2x16float(_e5603.x);
                        let _e5626 = unpack2x16float(_e5603.y);
                        let _e5628 = unpack2x16float(_e5603.z);
                        let _e5630 = unpack2x16float(_e5603.w);
                        let _e5632 = unpack2x16float(_e5606.x);
                        let _e5688 = ((((((((((vec3<f32>(_e5608.x, _e5608.y, _e5610.x) * 0.282095f) + (vec3<f32>(_e5610.y, _e5612.x, _e5612.y) * _e5107)) + (vec3<f32>(_e5614.x, _e5614.y, _e5616.x) * _e5108)) + (vec3<f32>(_e5616.y, _e5618.x, _e5618.y) * _e5109)) + (vec3<f32>(_e5620.x, _e5620.y, _e5622.x) * _e5111)) + (vec3<f32>(_e5622.y, _e5624.x, _e5624.y) * _e5113)) + (vec3<f32>(_e5626.x, _e5626.y, _e5628.x) * _e5117)) + (vec3<f32>(_e5628.y, _e5630.x, _e5630.y) * _e5118)) + (vec3<f32>(_e5632.x, _e5632.y, unpack2x16float(_e5606.y).x) * _e5122)) * _e5592);
                        let _e5695 = min((_e5104 + vec3<i32>(0i, 0i, 1i)), _e5123);
                        let _e5704 = (_e5074 + ((_e5695.x + (_e5100.x * (_e5695.y + (_e5100.y * _e5695.z)))) * 4i));
                        let _e5711 = ((((((vec3<f32>(_e5695) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5063) * _e5037) * 2f) - _e5037) - _e5036);
                        let _e5717 = (dot((_e5711 * inverseSqrt(max(dot(_e5711, _e5711), 0.0000000001f))), _e5078) + 1f);
                        let _e5724 = (_e5704 + 3i);
                        let _e5728 = global_6.member[_e5724][1u];
                        let _e5733 = (((_e5152 * _e5106.z) * ((0.25f * (_e5717 * _e5717)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5728).y > 0.5f)));
                        let _e5736 = global_6.member[_e5704];
                        let _e5740 = global_6.member[(_e5704 + 1i)];
                        let _e5744 = global_6.member[(_e5704 + 2i)];
                        let _e5747 = global_6.member[_e5724];
                        let _e5749 = unpack2x16float(_e5736.x);
                        let _e5751 = unpack2x16float(_e5736.y);
                        let _e5753 = unpack2x16float(_e5736.z);
                        let _e5755 = unpack2x16float(_e5736.w);
                        let _e5757 = unpack2x16float(_e5740.x);
                        let _e5759 = unpack2x16float(_e5740.y);
                        let _e5761 = unpack2x16float(_e5740.z);
                        let _e5763 = unpack2x16float(_e5740.w);
                        let _e5765 = unpack2x16float(_e5744.x);
                        let _e5767 = unpack2x16float(_e5744.y);
                        let _e5769 = unpack2x16float(_e5744.z);
                        let _e5771 = unpack2x16float(_e5744.w);
                        let _e5773 = unpack2x16float(_e5747.x);
                        let _e5829 = ((((((((((vec3<f32>(_e5749.x, _e5749.y, _e5751.x) * 0.282095f) + (vec3<f32>(_e5751.y, _e5753.x, _e5753.y) * _e5107)) + (vec3<f32>(_e5755.x, _e5755.y, _e5757.x) * _e5108)) + (vec3<f32>(_e5757.y, _e5759.x, _e5759.y) * _e5109)) + (vec3<f32>(_e5761.x, _e5761.y, _e5763.x) * _e5111)) + (vec3<f32>(_e5763.y, _e5765.x, _e5765.y) * _e5113)) + (vec3<f32>(_e5767.x, _e5767.y, _e5769.x) * _e5117)) + (vec3<f32>(_e5769.y, _e5771.x, _e5771.y) * _e5118)) + (vec3<f32>(_e5773.x, _e5773.y, unpack2x16float(_e5747.y).x) * _e5122)) * _e5733);
                        let _e5836 = min((_e5104 + vec3<i32>(1i, 0i, 1i)), _e5123);
                        let _e5845 = (_e5074 + ((_e5836.x + (_e5100.x * (_e5836.y + (_e5100.y * _e5836.z)))) * 4i));
                        let _e5852 = ((((((vec3<f32>(_e5836) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5063) * _e5037) * 2f) - _e5037) - _e5036);
                        let _e5858 = (dot((_e5852 * inverseSqrt(max(dot(_e5852, _e5852), 0.0000000001f))), _e5078) + 1f);
                        let _e5864 = (_e5845 + 3i);
                        let _e5868 = global_6.member[_e5864][1u];
                        let _e5873 = (((_e5294 * _e5106.z) * ((0.25f * (_e5858 * _e5858)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5868).y > 0.5f)));
                        let _e5876 = global_6.member[_e5845];
                        let _e5880 = global_6.member[(_e5845 + 1i)];
                        let _e5884 = global_6.member[(_e5845 + 2i)];
                        let _e5887 = global_6.member[_e5864];
                        let _e5889 = unpack2x16float(_e5876.x);
                        let _e5891 = unpack2x16float(_e5876.y);
                        let _e5893 = unpack2x16float(_e5876.z);
                        let _e5895 = unpack2x16float(_e5876.w);
                        let _e5897 = unpack2x16float(_e5880.x);
                        let _e5899 = unpack2x16float(_e5880.y);
                        let _e5901 = unpack2x16float(_e5880.z);
                        let _e5903 = unpack2x16float(_e5880.w);
                        let _e5905 = unpack2x16float(_e5884.x);
                        let _e5907 = unpack2x16float(_e5884.y);
                        let _e5909 = unpack2x16float(_e5884.z);
                        let _e5911 = unpack2x16float(_e5884.w);
                        let _e5913 = unpack2x16float(_e5887.x);
                        let _e5969 = ((((((((((vec3<f32>(_e5889.x, _e5889.y, _e5891.x) * 0.282095f) + (vec3<f32>(_e5891.y, _e5893.x, _e5893.y) * _e5107)) + (vec3<f32>(_e5895.x, _e5895.y, _e5897.x) * _e5108)) + (vec3<f32>(_e5897.y, _e5899.x, _e5899.y) * _e5109)) + (vec3<f32>(_e5901.x, _e5901.y, _e5903.x) * _e5111)) + (vec3<f32>(_e5903.y, _e5905.x, _e5905.y) * _e5113)) + (vec3<f32>(_e5907.x, _e5907.y, _e5909.x) * _e5117)) + (vec3<f32>(_e5909.y, _e5911.x, _e5911.y) * _e5118)) + (vec3<f32>(_e5913.x, _e5913.y, unpack2x16float(_e5887.y).x) * _e5122)) * _e5873);
                        let _e5976 = min((_e5104 + vec3<i32>(0i, 1i, 1i)), _e5123);
                        let _e5985 = (_e5074 + ((_e5976.x + (_e5100.x * (_e5976.y + (_e5100.y * _e5976.z)))) * 4i));
                        let _e5992 = ((((((vec3<f32>(_e5976) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5063) * _e5037) * 2f) - _e5037) - _e5036);
                        let _e5998 = (dot((_e5992 * inverseSqrt(max(dot(_e5992, _e5992), 0.0000000001f))), _e5078) + 1f);
                        let _e6004 = (_e5985 + 3i);
                        let _e6008 = global_6.member[_e6004][1u];
                        let _e6013 = (((_e5436 * _e5106.z) * ((0.25f * (_e5998 * _e5998)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6008).y > 0.5f)));
                        let _e6016 = global_6.member[_e5985];
                        let _e6020 = global_6.member[(_e5985 + 1i)];
                        let _e6024 = global_6.member[(_e5985 + 2i)];
                        let _e6027 = global_6.member[_e6004];
                        let _e6029 = unpack2x16float(_e6016.x);
                        let _e6031 = unpack2x16float(_e6016.y);
                        let _e6033 = unpack2x16float(_e6016.z);
                        let _e6035 = unpack2x16float(_e6016.w);
                        let _e6037 = unpack2x16float(_e6020.x);
                        let _e6039 = unpack2x16float(_e6020.y);
                        let _e6041 = unpack2x16float(_e6020.z);
                        let _e6043 = unpack2x16float(_e6020.w);
                        let _e6045 = unpack2x16float(_e6024.x);
                        let _e6047 = unpack2x16float(_e6024.y);
                        let _e6049 = unpack2x16float(_e6024.z);
                        let _e6051 = unpack2x16float(_e6024.w);
                        let _e6053 = unpack2x16float(_e6027.x);
                        let _e6109 = ((((((((((vec3<f32>(_e6029.x, _e6029.y, _e6031.x) * 0.282095f) + (vec3<f32>(_e6031.y, _e6033.x, _e6033.y) * _e5107)) + (vec3<f32>(_e6035.x, _e6035.y, _e6037.x) * _e5108)) + (vec3<f32>(_e6037.y, _e6039.x, _e6039.y) * _e5109)) + (vec3<f32>(_e6041.x, _e6041.y, _e6043.x) * _e5111)) + (vec3<f32>(_e6043.y, _e6045.x, _e6045.y) * _e5113)) + (vec3<f32>(_e6047.x, _e6047.y, _e6049.x) * _e5117)) + (vec3<f32>(_e6049.y, _e6051.x, _e6051.y) * _e5118)) + (vec3<f32>(_e6053.x, _e6053.y, unpack2x16float(_e6027.y).x) * _e5122)) * _e6013);
                        let _e6116 = min((_e5104 + vec3<i32>(1i, 1i, 1i)), _e5123);
                        let _e6125 = (_e5074 + ((_e6116.x + (_e5100.x * (_e6116.y + (_e5100.y * _e6116.z)))) * 4i));
                        let _e6132 = ((((((vec3<f32>(_e6116) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5063) * _e5037) * 2f) - _e5037) - _e5036);
                        let _e6138 = (dot((_e6132 * inverseSqrt(max(dot(_e6132, _e6132), 0.0000000001f))), _e5078) + 1f);
                        let _e6144 = (_e6125 + 3i);
                        let _e6148 = global_6.member[_e6144][1u];
                        let _e6153 = (((_e5577 * _e5106.z) * ((0.25f * (_e6138 * _e6138)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6148).y > 0.5f)));
                        let _e6156 = global_6.member[_e6125];
                        let _e6160 = global_6.member[(_e6125 + 1i)];
                        let _e6164 = global_6.member[(_e6125 + 2i)];
                        let _e6167 = global_6.member[_e6144];
                        let _e6169 = unpack2x16float(_e6156.x);
                        let _e6171 = unpack2x16float(_e6156.y);
                        let _e6173 = unpack2x16float(_e6156.z);
                        let _e6175 = unpack2x16float(_e6156.w);
                        let _e6177 = unpack2x16float(_e6160.x);
                        let _e6179 = unpack2x16float(_e6160.y);
                        let _e6181 = unpack2x16float(_e6160.z);
                        let _e6183 = unpack2x16float(_e6160.w);
                        let _e6185 = unpack2x16float(_e6164.x);
                        let _e6187 = unpack2x16float(_e6164.y);
                        let _e6189 = unpack2x16float(_e6164.z);
                        let _e6191 = unpack2x16float(_e6164.w);
                        let _e6193 = unpack2x16float(_e6167.x);
                        let _e6249 = ((((((((((vec3<f32>(_e6169.x, _e6169.y, _e6171.x) * 0.282095f) + (vec3<f32>(_e6171.y, _e6173.x, _e6173.y) * _e5107)) + (vec3<f32>(_e6175.x, _e6175.y, _e6177.x) * _e5108)) + (vec3<f32>(_e6177.y, _e6179.x, _e6179.y) * _e5109)) + (vec3<f32>(_e6181.x, _e6181.y, _e6183.x) * _e5111)) + (vec3<f32>(_e6183.y, _e6185.x, _e6185.y) * _e5113)) + (vec3<f32>(_e6187.x, _e6187.y, _e6189.x) * _e5117)) + (vec3<f32>(_e6189.y, _e6191.x, _e6191.y) * _e5118)) + (vec3<f32>(_e6193.x, _e6193.y, unpack2x16float(_e6167.y).x) * _e5122)) * _e6153);
                        let _e6254 = (((((((vec4<f32>(_e5264.x, _e5264.y, _e5264.z, _e5168) + vec4<f32>(_e5405.x, _e5405.y, _e5405.z, _e5309)) + vec4<f32>(_e5547.x, _e5547.y, _e5547.z, _e5451)) + vec4<f32>(_e5688.x, _e5688.y, _e5688.z, _e5592)) + vec4<f32>(_e5829.x, _e5829.y, _e5829.z, _e5733)) + vec4<f32>(_e5969.x, _e5969.y, _e5969.z, _e5873)) + vec4<f32>(_e6109.x, _e6109.y, _e6109.z, _e6013)) + vec4<f32>(_e6249.x, _e6249.y, _e6249.z, _e6153));
                        phi_28880_ = _e4999;
                        if (_e6254.w > 0.00001f) {
                            phi_28880_ = mix(_e4999, ((max(_e6254.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6254.w)) * _e5068.z), vec3(_e5056));
                        }
                        let _e6266 = phi_28880_;
                        phi_28879_ = _e6266;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6268 = phi_28879_;
                        phi_27383_ = _e6268;
                        phi_27382_ = (_e5001 + 1i);
                    }
                }
                let _e9843 = local_118;
                phi_27384_ = _e9843;
            } else {
                phi_27384_ = _e4850;
            }
            let _e6271 = phi_27384_;
            phi_27612_ = _e4974;
            if (_e4989 > 0.5f) {
                if _e4617 {
                    let _e6274 = reflect(-(_e1313), _e4544);
                    let _e6276 = global.member_29;
                    let _e6295 = vec2<f32>(((atan2(((_e6276.z * _e6274.x) - (_e6276.w * _e6274.z)), -(((_e6276.w * _e6274.x) + (_e6276.z * _e6274.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6274.y, -1f, 1f)) * 0.31830987f));
                    let _e6296 = (_e4521 * 5f);
                    let _e6298 = min(i32(_e6296), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6300 = local_9[_e6298];
                    let _e6304 = ((_e6295 * vec2<f32>(_e6300.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6305 = floor(_e6304);
                    let _e6306 = (_e6304 - _e6305);
                    let _e6308 = i32(_e6305.x);
                    let _e6310 = i32(_e6305.y);
                    phi_27407_ = _e6308;
                    if (_e6308 < 0i) {
                        phi_27407_ = (_e6308 + _e6300.z);
                    }
                    let _e6315 = phi_27407_;
                    phi_27408_ = _e6315;
                    if (_e6315 >= _e6300.z) {
                        phi_27408_ = (_e6315 - _e6300.z);
                    }
                    let _e6320 = phi_27408_;
                    let _e6321 = (_e6320 + 1i);
                    let _e6323 = select(_e6321, 0i, (_e6321 == _e6300.z));
                    let _e6327 = min((_e6310 + 1i), (_e6300.w - 1i));
                    let _e6328 = max(_e6310, 0i);
                    let _e6329 = _e6300.xy;
                    let _e6332 = textureLoad(global_7, (_e6329 + vec2<i32>(_e6320, _e6328)), 0i);
                    let _e6336 = textureLoad(global_7, (_e6329 + vec2<i32>(_e6323, _e6328)), 0i);
                    let _e6340 = textureLoad(global_7, (_e6329 + vec2<i32>(_e6320, _e6327)), 0i);
                    let _e6344 = textureLoad(global_7, (_e6329 + vec2<i32>(_e6323, _e6327)), 0i);
                    let _e6347 = vec3(_e6306.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6355 = local_10[(_e6298 + 1i)];
                    let _e6359 = ((_e6295 * vec2<f32>(_e6355.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6360 = floor(_e6359);
                    let _e6361 = (_e6359 - _e6360);
                    let _e6363 = i32(_e6360.x);
                    let _e6365 = i32(_e6360.y);
                    phi_27414_ = _e6363;
                    if (_e6363 < 0i) {
                        phi_27414_ = (_e6363 + _e6355.z);
                    }
                    let _e6370 = phi_27414_;
                    phi_27415_ = _e6370;
                    if (_e6370 >= _e6355.z) {
                        phi_27415_ = (_e6370 - _e6355.z);
                    }
                    let _e6375 = phi_27415_;
                    let _e6376 = (_e6375 + 1i);
                    let _e6378 = select(_e6376, 0i, (_e6376 == _e6355.z));
                    let _e6382 = min((_e6365 + 1i), (_e6355.w - 1i));
                    let _e6383 = max(_e6365, 0i);
                    let _e6384 = _e6355.xy;
                    let _e6387 = textureLoad(global_7, (_e6384 + vec2<i32>(_e6375, _e6383)), 0i);
                    let _e6391 = textureLoad(global_7, (_e6384 + vec2<i32>(_e6378, _e6383)), 0i);
                    let _e6395 = textureLoad(global_7, (_e6384 + vec2<i32>(_e6375, _e6382)), 0i);
                    let _e6399 = textureLoad(global_7, (_e6384 + vec2<i32>(_e6378, _e6382)), 0i);
                    let _e6402 = vec3(_e6361.x);
                    let _e6414 = global.member_29[1u];
                    phi_27421_ = (mix(mix(mix(_e6332.xyz, _e6336.xyz, _e6347), mix(_e6340.xyz, _e6344.xyz, _e6347), vec3(_e6306.y)), mix(mix(_e6387.xyz, _e6391.xyz, _e6402), mix(_e6395.xyz, _e6399.xyz, _e6402), vec3(_e6361.y)), vec3((_e6296 - f32(_e6298)))) * _e6414);
                } else {
                    let _e6419 = global.member_9;
                    let _e6422 = global.member_8;
                    let _e6431 = global.member_8[3u];
                    phi_27421_ = mix((mix(_e6419.xyz, _e6422.xyz, vec3(((reflect(-(_e1313), _e4544).y * 0.5f) + 0.5f))) * _e6431), _e4850, vec3(_e4521));
                }
                let _e6436 = phi_27421_;
                let _e6438 = reflect(-(_e1313), _e4544);
                phi_27503_ = vec3<f32>(0f, 0f, 0f);
                phi_27437_ = 0f;
                phi_27436_ = 0i;
                loop {
                    let _e6441 = phi_27503_;
                    let _e6443 = phi_27437_;
                    let _e6445 = phi_27436_;
                    local_74 = _e6443;
                    local_75 = _e6441;
                    if (_e6445 < i32(_e4989)) {
                        if (_e6443 > 0.999f) {
                            break;
                        }
                        let _e6448 = (_e6445 * 8i);
                        let _e6451 = global_6.member[_e6448];
                        let _e6452 = bitcast<vec4<f32>>(_e6451);
                        let _e6456 = global_6.member[(_e6448 + 1i)];
                        let _e6457 = bitcast<vec4<f32>>(_e6456);
                        let _e6461 = global_6.member[(_e6448 + 2i)];
                        let _e6462 = bitcast<vec4<f32>>(_e6461);
                        let _e6463 = _e6452.xyz;
                        let _e6467 = _e6457.xyz;
                        let _e6471 = _e6462.xyz;
                        let _e6475 = vec3<f32>((dot(_e6463, _e1311) + _e6452.w), (dot(_e6467, _e1311) + _e6457.w), (dot(_e6471, _e1311) + _e6462.w));
                        let _e6479 = global_6.member[(_e6448 + 3i)];
                        let _e6480 = bitcast<vec4<f32>>(_e6479);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6485 = (_e6480.xyz - abs(_e6475));
                                let _e6490 = min(_e6485.x, min(_e6485.y, _e6485.z));
                                if (_e6490 <= 0f) {
                                    phi_27438_ = 0f;
                                    break;
                                }
                                if (_e6480.w <= 0f) {
                                    phi_27438_ = 1f;
                                    break;
                                }
                                let _e6494 = min((_e6490 / _e6480.w), 1f);
                                phi_27438_ = ((_e6494 * _e6494) * (3f - (2f * _e6494)));
                                break;
                            }
                        }
                        let _e6500 = phi_27438_;
                        if (_e6500 <= 0f) {
                            phi_28894_ = _e6441;
                            phi_28893_ = _e6443;
                            continue;
                        }
                        let _e6505 = global_6.member[(_e6448 + 4i)];
                        let _e6506 = bitcast<vec4<f32>>(_e6505);
                        let _e6510 = global_6.member[(_e6448 + 5i)];
                        let _e6511 = bitcast<vec4<f32>>(_e6510);
                        let _e6515 = vec3<f32>(dot(_e6463, _e6438), dot(_e6467, _e6438), dot(_e6471, _e6438));
                        if (_e6506.w > 0.5f) {
                            let _e6518 = _e6506.xyz;
                            let _e6520 = -(_e6518);
                            let _e6521 = clamp(_e6475, _e6520, _e6518);
                            let _e6525 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6515));
                            let _e6529 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6520, _e6518, step(vec3<f32>(0f, 0f, 0f), _e6515)) - _e6521) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6515, _e6525)), _e6525);
                            let _e6538 = ((_e6521 + (_e6515 * max(min(_e6529.x, min(_e6529.y, _e6529.z)), 0f))) - _e6511.xyz);
                            if (dot(_e6538, _e6538) > 0.000000000001f) {
                                phi_27439_ = normalize(_e6538);
                            } else {
                                phi_27439_ = _e6515;
                            }
                            let _e6543 = phi_27439_;
                            phi_27440_ = _e6543;
                        } else {
                            phi_27440_ = _e6515;
                        }
                        let _e6545 = phi_27440_;
                        let _e6550 = global_6.member[(_e6448 + 6i)][0u];
                        let _e6551 = bitcast<i32>(_e6550);
                        let _e6562 = vec2<f32>(((atan2(_e6545.x, -(_e6545.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6545.y, -1f, 1f)) * 0.31830987f));
                        let _e6563 = (_e4521 * 5f);
                        let _e6565 = min(i32(_e6563), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6567 = local_8[_e6565];
                        let _e6569 = (_e6551 + _e6567.x);
                        let _e6573 = ((_e6562 * vec2<f32>(_e6567.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6574 = floor(_e6573);
                        let _e6575 = (_e6573 - _e6574);
                        let _e6577 = i32(_e6574.x);
                        let _e6579 = i32(_e6574.y);
                        phi_27441_ = _e6577;
                        if (_e6577 < 0i) {
                            phi_27441_ = (_e6577 + _e6567.y);
                        }
                        let _e6584 = phi_27441_;
                        phi_27442_ = _e6584;
                        if (_e6584 >= _e6567.y) {
                            phi_27442_ = (_e6584 - _e6567.y);
                        }
                        let _e6589 = phi_27442_;
                        let _e6590 = (_e6589 + 1i);
                        let _e6592 = select(_e6590, 0i, (_e6590 == _e6567.y));
                        let _e6599 = (_e6569 + (max(_e6579, 0i) * _e6567.y));
                        let _e6600 = (_e6599 + _e6589);
                        let _e6605 = global_6.member[(_e6600 >> bitcast<u32>(1i))];
                        if ((_e6600 & 1i) == 0i) {
                            phi_27448_ = _e6605.xy;
                        } else {
                            phi_27448_ = _e6605.zw;
                        }
                        let _e6611 = phi_27448_;
                        let _e6613 = unpack2x16float(_e6611.x);
                        let _e6620 = (_e6599 + _e6592);
                        let _e6625 = global_6.member[(_e6620 >> bitcast<u32>(1i))];
                        if ((_e6620 & 1i) == 0i) {
                            phi_27450_ = _e6625.xy;
                        } else {
                            phi_27450_ = _e6625.zw;
                        }
                        let _e6631 = phi_27450_;
                        let _e6633 = unpack2x16float(_e6631.x);
                        let _e6641 = (_e6569 + (min((_e6579 + 1i), (_e6567.z - 1i)) * _e6567.y));
                        let _e6642 = (_e6641 + _e6589);
                        let _e6647 = global_6.member[(_e6642 >> bitcast<u32>(1i))];
                        if ((_e6642 & 1i) == 0i) {
                            phi_27453_ = _e6647.xy;
                        } else {
                            phi_27453_ = _e6647.zw;
                        }
                        let _e6653 = phi_27453_;
                        let _e6655 = unpack2x16float(_e6653.x);
                        let _e6662 = (_e6641 + _e6592);
                        let _e6667 = global_6.member[(_e6662 >> bitcast<u32>(1i))];
                        if ((_e6662 & 1i) == 0i) {
                            phi_27454_ = _e6667.xy;
                        } else {
                            phi_27454_ = _e6667.zw;
                        }
                        let _e6673 = phi_27454_;
                        let _e6675 = unpack2x16float(_e6673.x);
                        let _e6683 = vec3(_e6575.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6691 = local_7[(_e6565 + 1i)];
                        let _e6693 = (_e6551 + _e6691.x);
                        let _e6697 = ((_e6562 * vec2<f32>(_e6691.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6698 = floor(_e6697);
                        let _e6699 = (_e6697 - _e6698);
                        let _e6701 = i32(_e6698.x);
                        let _e6703 = i32(_e6698.y);
                        phi_27455_ = _e6701;
                        if (_e6701 < 0i) {
                            phi_27455_ = (_e6701 + _e6691.y);
                        }
                        let _e6708 = phi_27455_;
                        phi_27456_ = _e6708;
                        if (_e6708 >= _e6691.y) {
                            phi_27456_ = (_e6708 - _e6691.y);
                        }
                        let _e6713 = phi_27456_;
                        let _e6714 = (_e6713 + 1i);
                        let _e6716 = select(_e6714, 0i, (_e6714 == _e6691.y));
                        let _e6723 = (_e6693 + (max(_e6703, 0i) * _e6691.y));
                        let _e6724 = (_e6723 + _e6713);
                        let _e6729 = global_6.member[(_e6724 >> bitcast<u32>(1i))];
                        if ((_e6724 & 1i) == 0i) {
                            phi_27462_ = _e6729.xy;
                        } else {
                            phi_27462_ = _e6729.zw;
                        }
                        let _e6735 = phi_27462_;
                        let _e6737 = unpack2x16float(_e6735.x);
                        let _e6744 = (_e6723 + _e6716);
                        let _e6749 = global_6.member[(_e6744 >> bitcast<u32>(1i))];
                        if ((_e6744 & 1i) == 0i) {
                            phi_27464_ = _e6749.xy;
                        } else {
                            phi_27464_ = _e6749.zw;
                        }
                        let _e6755 = phi_27464_;
                        let _e6757 = unpack2x16float(_e6755.x);
                        let _e6765 = (_e6693 + (min((_e6703 + 1i), (_e6691.z - 1i)) * _e6691.y));
                        let _e6766 = (_e6765 + _e6713);
                        let _e6771 = global_6.member[(_e6766 >> bitcast<u32>(1i))];
                        if ((_e6766 & 1i) == 0i) {
                            phi_27467_ = _e6771.xy;
                        } else {
                            phi_27467_ = _e6771.zw;
                        }
                        let _e6777 = phi_27467_;
                        let _e6779 = unpack2x16float(_e6777.x);
                        let _e6786 = (_e6765 + _e6716);
                        let _e6791 = global_6.member[(_e6786 >> bitcast<u32>(1i))];
                        if ((_e6786 & 1i) == 0i) {
                            phi_27468_ = _e6791.xy;
                        } else {
                            phi_27468_ = _e6791.zw;
                        }
                        let _e6797 = phi_27468_;
                        let _e6799 = unpack2x16float(_e6797.x);
                        let _e6807 = vec3(_e6699.x);
                        let _e6820 = (_e6500 * (1f - _e6443));
                        phi_28894_ = (_e6441 + ((mix(mix(mix(vec3<f32>(_e6613.x, _e6613.y, unpack2x16float(_e6611.y).x), vec3<f32>(_e6633.x, _e6633.y, unpack2x16float(_e6631.y).x), _e6683), mix(vec3<f32>(_e6655.x, _e6655.y, unpack2x16float(_e6653.y).x), vec3<f32>(_e6675.x, _e6675.y, unpack2x16float(_e6673.y).x), _e6683), vec3(_e6575.y)), mix(mix(vec3<f32>(_e6737.x, _e6737.y, unpack2x16float(_e6735.y).x), vec3<f32>(_e6757.x, _e6757.y, unpack2x16float(_e6755.y).x), _e6807), mix(vec3<f32>(_e6779.x, _e6779.y, unpack2x16float(_e6777.y).x), vec3<f32>(_e6799.x, _e6799.y, unpack2x16float(_e6797.y).x), _e6807), vec3(_e6699.y)), vec3((_e6563 - f32(_e6565)))) * _e6511.w) * _e6820));
                        phi_28893_ = (_e6443 + _e6820);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6825 = phi_28894_;
                        let _e6827 = phi_28893_;
                        phi_27503_ = _e6825;
                        phi_27437_ = _e6827;
                        phi_27436_ = (_e6445 + 1i);
                    }
                }
                let _e6830 = local_74;
                let _e6834 = local_75;
                let _e6835 = (_e6834 + (_e6436 * (1f - _e6830)));
                phi_6067_ = _e2106;
                if _e2106 {
                    let _e6838 = global.member_33[2u];
                    phi_6067_ = (_e6838 > 0.5f);
                }
                let _e6841 = phi_6067_;
                phi_27613_ = _e6835;
                if _e6841 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6844 = global.member_31;
                            let _e6845 = _e6844.xyz;
                            let _e6848 = global.member_33[0u];
                            let _e6853 = global.member_31[3u];
                            let _e6862 = global.member_32[1u];
                            let _e6868 = global.member_32[0u];
                            let _e6871 = (((_e6868 * (1f - smoothstep((_e6848 * 0.5f), _e6848, abs((dot(_e6845, _e1311) - _e6853))))) * smoothstep(0.5f, 0.9f, dot(_e1318, _e6845))) * (1f - smoothstep((_e6862 * 0.5f), _e6862, _e4521)));
                            if (_e6871 <= 0f) {
                                phi_27579_ = _e6835;
                                break;
                            }
                            let _e6878 = global.member_32[3u];
                            let _e6880 = (_e1311 + ((_e1303 - (_e6845 * dot(_e1303, _e6845))) * _e6878));
                            let _e6882 = global.member_30;
                            let _e6887 = (_e6882 * vec4<f32>(_e6880.x, _e6880.y, _e6880.z, 1f));
                            let _e6899 = global.member_32[2u];
                            phi_27578_ = 0f;
                            phi_27577_ = vec3<f32>(0f, 0f, 0f);
                            phi_27576_ = 0i;
                            loop {
                                let _e6902 = phi_27578_;
                                let _e6904 = phi_27577_;
                                let _e6906 = phi_27576_;
                                local_76 = _e6904;
                                local_77 = _e6902;
                                if (_e6906 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6908 = f32(_e6906);
                                    let _e6913 = (_e6908 * 2.3999631f);
                                    let _e6917 = global.member_33[1u];
                                    let _e6922 = ((((vec2<f32>(_e6887.x, -(_e6887.y)) / vec2(_e6887.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6913) * _e6917), sin(_e6913)) * (sqrt(((_e6908 + 0.5f) * 0.083333336f)) * (_e6899 * _e4521))));
                                    let _e6924 = min(_e6922, (vec2<f32>(1f, 1f) - _e6922));
                                    let _e6928 = smoothstep(0f, 0.04f, min(_e6924.x, _e6924.y));
                                    let _e6930 = textureSampleLevel(global_25, global_8, clamp(_e6922, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6931 = _e6930.xyz;
                                    phi_27578_ = (_e6902 + (_e6930.w * _e6928));
                                    phi_27577_ = (_e6904 + ((_e6931 / (vec3<f32>(1f, 1f, 1f) - min(_e6931, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6928));
                                    phi_27576_ = (_e6906 + 1i);
                                }
                            }
                            let _e6942 = local_76;
                            let _e6945 = local_77;
                            phi_27579_ = mix(_e6835, ((_e6942 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6835 * (1f - (_e6945 * 0.083333336f)))), vec3(_e6871));
                            break;
                        }
                    }
                    let _e6953 = phi_27579_;
                    phi_27613_ = _e6953;
                }
                let _e6955 = phi_27613_;
                phi_27612_ = _e6955;
            }
            let _e6957 = phi_27612_;
            phi_27926_ = (_e4986 + (((_e4981 * (_e6271 - _e4850)) + (_e4979 * (_e6957 - _e4974))) * _e2192));
            phi_27871_ = _e6957;
            phi_27818_ = _e6271;
        }
        let _e6966 = phi_27926_;
        let _e6968 = phi_27871_;
        let _e6970 = phi_27818_;
        switch bitcast<i32>(0u) {
            default: {
                let _e6974 = global.member_35[0u];
                if (_e6974 < 0.5f) {
                    phi_27807_ = 1f;
                    phi_27797_ = vec3<f32>(0f, 1f, 0f);
                    phi_27788_ = vec3<f32>(0f, 0f, 0f);
                    phi_27779_ = 1f;
                    phi_27771_ = vec3<f32>(0f, 0f, 0f);
                    phi_27764_ = vec3<f32>(0f, 0f, 0f);
                    phi_27757_ = vec2<f32>(0f, 0f);
                    phi_27756_ = false;
                    break;
                }
                let _e6976 = i32(_e6974);
                let _e6979 = global.member_35[1u];
                let _e6980 = i32(_e6979);
                let _e6981 = (_e6976 * _e6980);
                let _e6984 = global.member_35[3u];
                let _e6986 = i32((_e6984 + 0.5f));
                let _e6987 = global_3;
                let _e6993 = global.member_35[2u];
                let _e6997 = f32((1i << bitcast<u32>(i32(_e6993))));
                let _e6999 = (vec2<f32>(vec2<i32>(_e6987.xy)) / vec2(_e6997));
                let _e7001 = vec2<i32>(floor(_e6999));
                let _e7003 = (_e6999 - vec2<f32>(_e7001));
                let _e7004 = length(_e1312);
                let _e7007 = fwidth(_e7004);
                phi_27731_ = vec3<f32>(0f, 0f, 0f);
                phi_27726_ = vec3<f32>(0f, 0f, 0f);
                phi_27724_ = vec2<f32>(0f, 0f);
                phi_27722_ = 0f;
                phi_27719_ = vec3<f32>(0f, 0f, 0f);
                phi_27717_ = vec3<f32>(0f, 0f, 0f);
                phi_27716_ = 0f;
                phi_27715_ = 0f;
                phi_27714_ = 0i;
                loop {
                    let _e7012 = phi_27731_;
                    let _e7014 = phi_27726_;
                    let _e7016 = phi_27724_;
                    let _e7018 = phi_27722_;
                    let _e7020 = phi_27719_;
                    let _e7022 = phi_27717_;
                    let _e7024 = phi_27716_;
                    let _e7026 = phi_27715_;
                    let _e7028 = phi_27714_;
                    local_78 = _e7026;
                    local_79 = _e7026;
                    local_80 = _e7024;
                    local_81 = _e7022;
                    local_82 = _e7022;
                    local_83 = _e7022;
                    local_84 = _e7026;
                    local_85 = _e7026;
                    local_86 = _e7026;
                    local_87 = _e7020;
                    local_88 = _e7018;
                    local_89 = _e7026;
                    local_90 = _e7016;
                    local_91 = _e7014;
                    local_92 = _e7016;
                    local_93 = _e7012;
                    local_94 = _e7026;
                    local_95 = _e7026;
                    local_96 = _e7016;
                    if (_e7028 < 4i) {
                        let _e7033 = vec2<i32>((_e7028 & 1i), (_e7028 >> bitcast<u32>(1i)));
                        let _e7038 = min((_e7001 + _e7033), vec2<i32>((_e6976 - 1i), (_e6980 - 1i)));
                        let _e7042 = ((_e7038.y * _e6976) + _e7038.x);
                        let _e7045 = global_5.member[_e7042];
                        if (abs((bitcast<f32>((_e7045 & 4294967040u)) - _e7004)) > (((0.01f * _e7004) + 0.01f) + ((1.5f * _e7007) * _e6997))) {
                            phi_28928_ = _e7012;
                            phi_28926_ = _e7014;
                            phi_28924_ = _e7016;
                            phi_28921_ = _e7018;
                            phi_28918_ = _e7020;
                            phi_28914_ = _e7022;
                            phi_28909_ = _e7024;
                            phi_28904_ = _e7026;
                            continue;
                        }
                        let _e7053 = mix((vec2<f32>(1f, 1f) - _e7003), _e7003, vec2<f32>(_e7033));
                        let _e7057 = max((_e7053.x * _e7053.y), 0.01f);
                        phi_28917_ = _e7022;
                        if ((_e6986 & 1i) != 0i) {
                            let _e7068 = global_5.member[(_e6981 + _e7042)];
                            let _e7069 = unpack2x16snorm(_e7068);
                            let _e7075 = ((1f - abs(_e7069.x)) - abs(_e7069.y));
                            let _e7076 = vec3<f32>(_e7069.x, _e7069.y, _e7075);
                            phi_27736_ = _e7076;
                            if (_e7075 < 0f) {
                                let _e7086 = ((vec2<f32>(1f, 1f) - abs(_e7076.yx)) * vec2<f32>(select(-1f, 1f, (_e7069.x >= 0f)), select(-1f, 1f, (_e7069.y >= 0f))));
                                let _e7091 = vec3<f32>(_e7086.x, _e7076.y, _e7076.z);
                                phi_27736_ = vec3<f32>(_e7091.x, _e7086.y, _e7091.z);
                            }
                            let _e7098 = phi_27736_;
                            phi_28917_ = (_e7022 + (normalize(_e7098) * _e7057));
                        }
                        let _e7103 = phi_28917_;
                        phi_28923_ = _e7018;
                        phi_28920_ = _e7020;
                        if ((_e6986 & 2i) != 0i) {
                            let _e7110 = global_5.member[((2i * _e6981) + _e7042)];
                            let _e7135 = global_5.member[((3i * _e6981) + _e7042)];
                            phi_28923_ = (_e7018 + (_e7057 * bitcast<f32>(_e7135)));
                            phi_28920_ = (_e7020 + ((vec3<f32>(f32((_e7110 & 511u)), f32(((_e7110 >> bitcast<u32>(9i)) & 511u)), f32(((_e7110 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7110 >> bitcast<u32>(27i))) - 24i)))) * _e7057));
                        }
                        let _e7140 = phi_28923_;
                        let _e7142 = phi_28920_;
                        phi_28929_ = _e7012;
                        phi_28927_ = _e7014;
                        phi_28925_ = _e7016;
                        if ((_e6986 & 4i) != 0i) {
                            let _e7149 = global_5.member[((5i * _e6981) + _e7042)];
                            let _e7150 = unpack2x16float(_e7149);
                            let _e7157 = global_5.member[((4i * _e6981) + _e7042)];
                            let _e7184 = global_5.member[((6i * _e6981) + _e7042)];
                            phi_28929_ = (_e7012 + ((vec3<f32>(f32((_e7184 & 511u)), f32(((_e7184 >> bitcast<u32>(9i)) & 511u)), f32(((_e7184 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7184 >> bitcast<u32>(27i))) - 24i)))) * (_e7057 * _e7150.y)));
                            phi_28927_ = (_e7014 + ((vec3<f32>(f32((_e7157 & 511u)), f32(((_e7157 >> bitcast<u32>(9i)) & 511u)), f32(((_e7157 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e7157 >> bitcast<u32>(27i))) - 24i)))) * (_e7057 * _e7150.x)));
                            phi_28925_ = (_e7016 + (_e7150 * _e7057));
                        }
                        let _e7208 = phi_28929_;
                        let _e7210 = phi_28927_;
                        let _e7212 = phi_28925_;
                        phi_28928_ = _e7208;
                        phi_28926_ = _e7210;
                        phi_28924_ = _e7212;
                        phi_28921_ = _e7140;
                        phi_28918_ = _e7142;
                        phi_28914_ = _e7103;
                        phi_28909_ = (_e7024 + (_e7057 * f32((_e7045 & 255u))));
                        phi_28904_ = (_e7026 + _e7057);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7214 = phi_28928_;
                        let _e7216 = phi_28926_;
                        let _e7218 = phi_28924_;
                        let _e7220 = phi_28921_;
                        let _e7222 = phi_28918_;
                        let _e7224 = phi_28914_;
                        let _e7226 = phi_28909_;
                        let _e7228 = phi_28904_;
                        phi_27731_ = _e7214;
                        phi_27726_ = _e7216;
                        phi_27724_ = _e7218;
                        phi_27722_ = _e7220;
                        phi_27719_ = _e7222;
                        phi_27717_ = _e7224;
                        phi_27716_ = _e7226;
                        phi_27715_ = _e7228;
                        phi_27714_ = (_e7028 + 1i);
                    }
                }
                let _e7231 = local_78;
                if (_e7231 < 0.0001f) {
                    phi_27807_ = 1f;
                    phi_27797_ = vec3<f32>(0f, 1f, 0f);
                    phi_27788_ = vec3<f32>(0f, 0f, 0f);
                    phi_27779_ = 1f;
                    phi_27771_ = vec3<f32>(0f, 0f, 0f);
                    phi_27764_ = vec3<f32>(0f, 0f, 0f);
                    phi_27757_ = vec2<f32>(0f, 0f);
                    phi_27756_ = false;
                    break;
                }
                let _e7234 = local_79;
                let _e7237 = local_80;
                let _e7240 = local_81;
                let _e7242 = local_82;
                phi_27806_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e7240, _e7242) > 0.00000001f) {
                    let _e7246 = local_83;
                    phi_27806_ = normalize(_e7246);
                }
                let _e7249 = phi_27806_;
                let _e7251 = local_84;
                let _e7253 = local_85;
                let _e7255 = local_86;
                let _e7258 = local_87;
                let _e7261 = local_88;
                let _e7263 = local_89;
                let _e7266 = local_90;
                if (_e7266.x > 0.00001f) {
                    let _e7271 = local_91;
                    phi_27727_ = (_e7271 / vec3(_e7266.x));
                } else {
                    phi_27727_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e7274 = phi_27727_;
                let _e7276 = local_92;
                if (_e7276.y > 0.00001f) {
                    let _e7281 = local_93;
                    phi_27732_ = (_e7281 / vec3(_e7276.y));
                } else {
                    phi_27732_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e7284 = phi_27732_;
                let _e7286 = local_94;
                let _e7288 = local_95;
                let _e7291 = local_96;
                phi_27807_ = (_e7237 / (255f * _e7234));
                phi_27797_ = _e7249;
                phi_27788_ = (_e7258 / vec3<f32>(_e7251, _e7253, _e7255));
                phi_27779_ = (_e7261 / _e7263);
                phi_27771_ = _e7274;
                phi_27764_ = _e7284;
                phi_27757_ = (_e7291 / vec2<f32>(_e7286, _e7288));
                phi_27756_ = true;
                break;
            }
        }
        let _e7294 = phi_27807_;
        let _e7296 = phi_27797_;
        let _e7298 = phi_27788_;
        let _e7300 = phi_27779_;
        let _e7302 = phi_27771_;
        let _e7304 = phi_27764_;
        let _e7306 = phi_27757_;
        let _e7308 = phi_27756_;
        phi_28123_ = _e6966;
        if _e7308 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e7312 = global.member_35[3u];
                    let _e7314 = i32((_e7312 + 0.5f));
                    let _e7316 = ((_e7314 & 1i) != 0i);
                    local_97 = _e7316;
                    local_98 = _e7314;
                    if _e7316 {
                        phi_27828_ = max(vec3(_e7294), (((((((_e4524 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e7294) + ((_e4524 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e7294) + ((_e4524 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e7294));
                    } else {
                        phi_27828_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e7331 = phi_27828_;
                    let _e7332 = (_e6970 * _e7331);
                    if ((_e7314 & 2i) == 0i) {
                        phi_27829_ = _e7332;
                        break;
                    }
                    let _e7339 = global.member_36[1u];
                    phi_27829_ = mix(_e7332, (_e7298 + (_e7332 * _e7300)), vec3(_e7339));
                    break;
                }
            }
            let _e7343 = phi_27829_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e7348 = local_97;
                    phi_27898_ = _e6968;
                    if _e7348 {
                        let _e7351 = sqrt(clamp((1f - _e7294), 0f, 1f));
                        phi_27898_ = (_e6968 * smoothstep(((_e7351 - 0.2f) - _e4521), _e7351, dot(_e7296, reflect(-(_e1313), _e4544))));
                    }
                    let _e7358 = phi_27898_;
                    let _e7360 = local_98;
                    if ((_e7360 & 4i) == 0i) {
                        phi_27899_ = _e7358;
                        break;
                    }
                    let _e7365 = global.member_36[3u];
                    let _e7366 = max(_e7365, 0.01f);
                    let _e7369 = clamp((_e4521 / (0.5f * _e7366)), 0f, 1f);
                    let _e7381 = global.member_36[2u];
                    phi_27899_ = mix(_e7358, mix(_e7302, _e7304, vec3(_e7369)), vec3(clamp(((mix(_e7306.x, _e7306.y, _e7369) * (1f - smoothstep((0.6f * _e7366), _e7366, _e4521))) * _e7381), 0f, 1f)));
                    break;
                }
            }
            let _e7387 = phi_27899_;
            phi_28123_ = (_e6966 + (((_e4981 * (_e7343 - _e6970)) + (_e4979 * (_e7387 - _e6968))) * _e2192));
        }
        let _e7396 = phi_28123_;
        let _e7399 = global.member_13[3u];
        phi_28346_ = _e7396;
        if (_e7399 > 0.5f) {
            let _e7402 = global.member_11;
            let _e7407 = global.member_11[3u];
            let _e7409 = global_3;
            let _e7410 = _e7409.xy;
            let _e7412 = global.member_12;
            let _e7417 = global.member_13;
            let _e7420 = clamp(floor((_e7410 * _e7412.xy)), vec2<f32>(0f, 0f), (_e7417.xy - vec2<f32>(1f, 1f)));
            let _e7425 = global.member_12[2u];
            let _e7429 = global.member_12[3u];
            let _e7434 = global.member_13[2u];
            let _e7439 = global.member_13[1u];
            let _e7445 = global.member_13[0u];
            let _e7449 = u32(((((clamp(floor(((log2(max((dot(_e7402.xyz, _e1311) + _e7407), 0.000001f)) * _e7425) + _e7429)), 0f, (_e7434 - 1f)) * _e7439) + _e7420.y) * _e7445) + _e7420.x));
            let _e7456 = global_23.member[(_e7449 >> bitcast<u32>(2i))][(_e7449 & 3u)];
            let _e7457 = (_e7456 & 65535u);
            phi_28122_ = _e7396;
            phi_27936_ = _e7457;
            loop {
                let _e7461 = phi_28122_;
                let _e7463 = phi_27936_;
                local_122 = _e7461;
                if (_e7463 < (_e7457 + (_e7456 >> bitcast<u32>(16i)))) {
                    let _e7466 = (_e7463 / 3u);
                    let _e7473 = global_24.member[(_e7466 >> bitcast<u32>(2i))][(_e7466 & 3u)];
                    let _e7479 = ((_e7473 >> bitcast<u32>(((_e7463 - (_e7466 * 3u)) * 10u))) & 1023u);
                    let _e7482 = global_19.member[_e7479];
                    let _e7484 = (_e7482.xyz - _e1311);
                    let _e7485 = dot(_e7484, _e7484);
                    let _e7487 = (_e7485 * _e7482.w);
                    let _e7490 = clamp((1f - (_e7487 * _e7487)), 0f, 1f);
                    let _e7493 = (_e7484 * inverseSqrt(max(_e7485, 0.00000001f)));
                    let _e7496 = global_21.member[_e7479];
                    let _e7499 = global_22.member[_e7479];
                    let _e7507 = clamp(((dot(-(_e7493), _e7499.xyz) * _e7496.w) + _e7499.w), 0f, 1f);
                    let _e7514 = (_e7496.xyz * ((((_e7490 * _e7490) * _e7507) * _e7507) / max(_e7485, 0.0001f)));
                    phi_28120_ = _e7514;
                    if _e1321 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7518 = global.member_21[2u];
                                let _e7519 = u32(_e7518);
                                if (_e7479 < _e7519) {
                                    let _e7523 = global.member_26[_e7479];
                                    let _e7526 = global.member_15[_e7479];
                                    let _e7535 = (_e7523.z * max((_e7526 * vec4<f32>(_e1311.x, _e1311.y, _e1311.z, 1f)).w, 0f));
                                    let _e7538 = global.member_25[0u];
                                    let _e7544 = global.member_25[1u];
                                    let _e7547 = ((_e1311 + (_e1318 * (_e7535 * _e7538))) + (_e7493 * (_e7535 * _e7544)));
                                    let _e7552 = (_e7526 * vec4<f32>(_e7547.x, _e7547.y, _e7547.z, 1f));
                                    if (_e7552.w <= 0f) {
                                        phi_27973_ = 1f;
                                        break;
                                    }
                                    let _e7557 = (_e7552.xyz / vec3(_e7552.w));
                                    let _e7559 = (_e7557.x < 0f);
                                    phi_20131_ = _e7559;
                                    if !(_e7559) {
                                        phi_20131_ = (_e7557.x > 1f);
                                    }
                                    let _e7563 = phi_20131_;
                                    phi_20138_ = _e7563;
                                    if !(_e7563) {
                                        phi_20138_ = (_e7557.y < 0f);
                                    }
                                    let _e7568 = phi_20138_;
                                    phi_20145_ = _e7568;
                                    if !(_e7568) {
                                        phi_20145_ = (_e7557.y > 1f);
                                    }
                                    let _e7573 = phi_20145_;
                                    phi_20152_ = _e7573;
                                    if !(_e7573) {
                                        phi_20152_ = (_e7557.z > 1f);
                                    }
                                    let _e7578 = phi_20152_;
                                    if _e7578 {
                                        phi_27973_ = 1f;
                                        break;
                                    }
                                    let _e7581 = _e7523.xy;
                                    let _e7583 = global.member_23;
                                    let _e7584 = _e7583.zw;
                                    let _e7587 = global.member_25[3u];
                                    let _e7589 = (_e7581 + (_e7557.xy * _e7584));
                                    let _e7591 = global.member_22;
                                    let _e7592 = _e7591.xy;
                                    let _e7593 = (_e7592 * 0.5f);
                                    let _e7594 = (_e7581 + _e7593);
                                    let _e7596 = ((_e7581 + _e7584) - _e7593);
                                    let _e7601 = vec4<f32>(_e7594.x, _e7594.y, _e7596.x, _e7596.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7605 = global.member_25[2u];
                                            let _e7606 = i32(_e7605);
                                            if (_e7606 > 0i) {
                                                let _e7611 = global.member_10[3u];
                                                let _e7619 = (fract((52.982918f * fract(dot((_e7410 + vec2((5.588238f * _e7611))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_27972_ = vec2<f32>(cos(_e7619), sin(_e7619));
                                                phi_27970_ = 0f;
                                                phi_27969_ = 0f;
                                                phi_27968_ = 0i;
                                                loop {
                                                    let _e7626 = phi_27972_;
                                                    let _e7628 = phi_27970_;
                                                    let _e7630 = phi_27969_;
                                                    let _e7632 = phi_27968_;
                                                    local_99 = _e7630;
                                                    local_100 = _e7628;
                                                    if (_e7632 < _e7606) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7636 = ((f32(_e7632) + 0.5f) * (1f / f32(_e7606)));
                                                        let _e7640 = (1f - (0.5f * _e7636));
                                                        let _e7645 = clamp((_e7589 + ((_e7626 * sqrt(_e7636)) * (_e7592 * _e7587))), _e7601.xy, _e7601.zw);
                                                        let _e7650 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7645.x, _e7645.y, _e7557.z).xy, _e7557.z);
                                                        phi_27972_ = vec2<f32>(((_e7626.x * -0.7373688f) - (_e7626.y * 0.6754903f)), ((_e7626.x * 0.6754903f) + (_e7626.y * -0.7373688f)));
                                                        phi_27970_ = (_e7628 + _e7640);
                                                        phi_27969_ = (_e7630 + (_e7640 * _e7650));
                                                        phi_27968_ = (_e7632 + 1i);
                                                    }
                                                }
                                                let _e7665 = local_99;
                                                let _e7667 = local_100;
                                                phi_27971_ = (_e7665 / _e7667);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7672 = global.member_22[2u];
                                                    let _e7673 = i32(_e7672);
                                                    if (_e7673 <= 0i) {
                                                        let _e7677 = clamp(_e7589, _e7601.xy, _e7601.zw);
                                                        let _e7682 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7677.x, _e7677.y, _e7557.z).xy, _e7557.z);
                                                        phi_27967_ = _e7682;
                                                        break;
                                                    }
                                                    let _e7684 = ((_e7589 / _e7592) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7685 = floor(_e7684);
                                                    let _e7686 = (_e7684 - _e7685);
                                                    let _e7688 = (_e7673 == 1i);
                                                    if _e7688 {
                                                        let _e7689 = (_e7686 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7689);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7689);
                                                        let _e7695 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7686) / _e7695) - vec2<f32>(1f, 1f));
                                                        let _e7699 = local_3[1i];
                                                        local_4[1i] = ((_e7686 / _e7699) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7703 = (_e7686 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7703);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7703);
                                                        let _e7711 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7686 * 2f)) / _e7711) - vec2<f32>(2f, 2f));
                                                        let _e7716 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7686) / _e7716);
                                                        let _e7719 = local_3[2i];
                                                        local_4[2i] = ((_e7686 / _e7719) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7724 = select(3i, 2i, _e7688);
                                                    phi_27960_ = 0f;
                                                    phi_27957_ = 0i;
                                                    loop {
                                                        let _e7726 = phi_27960_;
                                                        let _e7728 = phi_27957_;
                                                        local_101 = _e7726;
                                                        if (_e7728 < _e7724) {
                                                            phi_27966_ = _e7726;
                                                            phi_27963_ = 0i;
                                                            loop {
                                                                let _e7731 = phi_27966_;
                                                                let _e7733 = phi_27963_;
                                                                local_120 = _e7731;
                                                                if (_e7733 < _e7724) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7737 = local_4[_e7733][0u];
                                                                    let _e7740 = local_4[_e7728][1u];
                                                                    let _e7746 = clamp((_e7592 * ((_e7685 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7737, _e7740))), _e7601.xy, _e7601.zw);
                                                                    let _e7749 = local_3[_e7733][0u];
                                                                    let _e7752 = local_3[_e7728][1u];
                                                                    let _e7758 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7746.x, _e7746.y, _e7557.z).xy, _e7557.z);
                                                                    phi_27966_ = (_e7731 + ((_e7749 * _e7752) * _e7758));
                                                                    phi_27963_ = (_e7733 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9960 = local_120;
                                                            phi_27960_ = _e9960;
                                                            phi_27957_ = (_e7728 + 1i);
                                                        }
                                                    }
                                                    let _e7764 = local_101;
                                                    phi_27967_ = (_e7764 * select(0.0069444445f, 0.0625f, _e7688));
                                                    break;
                                                }
                                            }
                                            let _e7767 = phi_27967_;
                                            phi_27971_ = _e7767;
                                            break;
                                        }
                                    }
                                    let _e7769 = phi_27971_;
                                    phi_27973_ = _e7769;
                                    break;
                                }
                                let _e7770 = (_e7479 - _e7519);
                                let _e7773 = global.member_21[3u];
                                if (_e7770 >= u32(_e7773)) {
                                    phi_27973_ = 1f;
                                    break;
                                }
                                let _e7778 = global.member_27[_e7770];
                                let _e7781 = global.member_28[_e7770];
                                let _e7783 = _e7778.xyz;
                                let _e7786 = (_e7778.w * length((_e1311 - _e7783)));
                                let _e7789 = global.member_25[0u];
                                let _e7795 = global.member_25[1u];
                                let _e7799 = (((_e1311 + (_e1318 * (_e7786 * _e7789))) + (_e7493 * (_e7786 * _e7795))) - _e7783);
                                let _e7800 = abs(_e7799);
                                let _e7803 = (_e7800.x >= _e7800.y);
                                phi_20224_ = _e7803;
                                if _e7803 {
                                    phi_20224_ = (_e7800.x >= _e7800.z);
                                }
                                let _e7807 = phi_20224_;
                                if _e7807 {
                                    phi_27939_ = select(1i, 0i, (_e7799.x > 0f));
                                    phi_27937_ = _e7800.x;
                                } else {
                                    let _e7812 = (_e7800.y >= _e7800.z);
                                    if _e7812 {
                                        phi_27940_ = select(3i, 2i, (_e7799.y > 0f));
                                    } else {
                                        phi_27940_ = select(5i, 4i, (_e7799.z > 0f));
                                    }
                                    let _e7820 = phi_27940_;
                                    phi_27939_ = _e7820;
                                    phi_27937_ = select(_e7800.z, _e7800.y, _e7812);
                                }
                                let _e7823 = phi_27939_;
                                let _e7825 = phi_27937_;
                                if (_e7825 <= 0f) {
                                    phi_27973_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7828 = local_5[_e7823];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7831 = local_6[_e7823];
                                let _e7836 = global.member_24[2u];
                                let _e7839 = (vec2<f32>(dot(_e7799, _e7828), dot(_e7799, _e7831)) / vec2((_e7825 * _e7836)));
                                let _e7843 = (_e7781.z + (_e7781.w / _e7825));
                                if (_e7843 > 1f) {
                                    phi_27973_ = 1f;
                                    break;
                                }
                                let _e7858 = global.member_24;
                                let _e7859 = _e7858.xy;
                                let _e7861 = (_e7781.xy + (vec2<f32>(f32((_e7823 - (i32(floor((f32(_e7823) / f32(3i)))) * 3i))), f32((_e7823 / 3i))) * _e7859));
                                let _e7871 = global.member_25[3u];
                                let _e7873 = (_e7861 + (vec2<f32>((0.5f + (0.5f * _e7839.x)), (0.5f - (0.5f * _e7839.y))) * _e7859));
                                let _e7875 = global.member_22;
                                let _e7876 = _e7875.xy;
                                let _e7877 = (_e7876 * 0.5f);
                                let _e7878 = (_e7861 + _e7877);
                                let _e7880 = ((_e7861 + _e7859) - _e7877);
                                let _e7885 = vec4<f32>(_e7878.x, _e7878.y, _e7880.x, _e7880.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7889 = global.member_25[2u];
                                        let _e7890 = i32(_e7889);
                                        if (_e7890 > 0i) {
                                            let _e7895 = global.member_10[3u];
                                            let _e7903 = (fract((52.982918f * fract(dot((_e7410 + vec2((5.588238f * _e7895))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_27956_ = vec2<f32>(cos(_e7903), sin(_e7903));
                                            phi_27954_ = 0f;
                                            phi_27953_ = 0f;
                                            phi_27952_ = 0i;
                                            loop {
                                                let _e7910 = phi_27956_;
                                                let _e7912 = phi_27954_;
                                                let _e7914 = phi_27953_;
                                                let _e7916 = phi_27952_;
                                                local_102 = _e7914;
                                                local_103 = _e7912;
                                                if (_e7916 < _e7890) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7920 = ((f32(_e7916) + 0.5f) * (1f / f32(_e7890)));
                                                    let _e7924 = (1f - (0.5f * _e7920));
                                                    let _e7929 = clamp((_e7873 + ((_e7910 * sqrt(_e7920)) * (_e7876 * _e7871))), _e7885.xy, _e7885.zw);
                                                    let _e7934 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7929.x, _e7929.y, _e7843).xy, _e7843);
                                                    phi_27956_ = vec2<f32>(((_e7910.x * -0.7373688f) - (_e7910.y * 0.6754903f)), ((_e7910.x * 0.6754903f) + (_e7910.y * -0.7373688f)));
                                                    phi_27954_ = (_e7912 + _e7924);
                                                    phi_27953_ = (_e7914 + (_e7924 * _e7934));
                                                    phi_27952_ = (_e7916 + 1i);
                                                }
                                            }
                                            let _e7949 = local_102;
                                            let _e7951 = local_103;
                                            phi_27955_ = (_e7949 / _e7951);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7956 = global.member_22[2u];
                                                let _e7957 = i32(_e7956);
                                                if (_e7957 <= 0i) {
                                                    let _e7961 = clamp(_e7873, _e7885.xy, _e7885.zw);
                                                    let _e7966 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7961.x, _e7961.y, _e7843).xy, _e7843);
                                                    phi_27951_ = _e7966;
                                                    break;
                                                }
                                                let _e7968 = ((_e7873 / _e7876) + vec2<f32>(0.5f, 0.5f));
                                                let _e7969 = floor(_e7968);
                                                let _e7970 = (_e7968 - _e7969);
                                                let _e7972 = (_e7957 == 1i);
                                                if _e7972 {
                                                    let _e7973 = (_e7970 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7973);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7973);
                                                    let _e7979 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7970) / _e7979) - vec2<f32>(1f, 1f));
                                                    let _e7983 = local_1[1i];
                                                    local_2[1i] = ((_e7970 / _e7983) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7987 = (_e7970 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7987);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7987);
                                                    let _e7995 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7970 * 2f)) / _e7995) - vec2<f32>(2f, 2f));
                                                    let _e8000 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7970) / _e8000);
                                                    let _e8003 = local_1[2i];
                                                    local_2[2i] = ((_e7970 / _e8003) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8008 = select(3i, 2i, _e7972);
                                                phi_27944_ = 0f;
                                                phi_27941_ = 0i;
                                                loop {
                                                    let _e8010 = phi_27944_;
                                                    let _e8012 = phi_27941_;
                                                    local_104 = _e8010;
                                                    if (_e8012 < _e8008) {
                                                        phi_27950_ = _e8010;
                                                        phi_27947_ = 0i;
                                                        loop {
                                                            let _e8015 = phi_27950_;
                                                            let _e8017 = phi_27947_;
                                                            local_121 = _e8015;
                                                            if (_e8017 < _e8008) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8021 = local_2[_e8017][0u];
                                                                let _e8024 = local_2[_e8012][1u];
                                                                let _e8030 = clamp((_e7876 * ((_e7969 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8021, _e8024))), _e7885.xy, _e7885.zw);
                                                                let _e8033 = local_1[_e8017][0u];
                                                                let _e8036 = local_1[_e8012][1u];
                                                                let _e8042 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8030.x, _e8030.y, _e7843).xy, _e7843);
                                                                phi_27950_ = (_e8015 + ((_e8033 * _e8036) * _e8042));
                                                                phi_27947_ = (_e8017 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9979 = local_121;
                                                        phi_27944_ = _e9979;
                                                        phi_27941_ = (_e8012 + 1i);
                                                    }
                                                }
                                                let _e8048 = local_104;
                                                phi_27951_ = (_e8048 * select(0.0069444445f, 0.0625f, _e7972));
                                                break;
                                            }
                                        }
                                        let _e8051 = phi_27951_;
                                        phi_27955_ = _e8051;
                                        break;
                                    }
                                }
                                let _e8053 = phi_27955_;
                                phi_27973_ = _e8053;
                                break;
                            }
                        }
                        let _e8055 = phi_27973_;
                        phi_28120_ = (_e7514 * _e8055);
                    }
                    let _e8058 = phi_28120_;
                    let _e8060 = normalize((_e7493 + _e1313));
                    let _e8062 = clamp(dot(_e1303, _e7493), 0f, 1f);
                    let _e8064 = clamp(dot(_e1303, _e8060), 0f, 1f);
                    let _e8070 = (_e4526 + (_e4563 * pow((1f - clamp(dot(_e1313, _e8060), 0f, 1f)), 5f)));
                    let _e8073 = (((_e8064 * _e8064) * _e4568) + 1f);
                    local_119 = (_e7461 + (((((vec3<f32>(1f, 1f, 1f) - _e8070) * _e4524) + ((_e8070 * ((_e4566 / ((3.1415927f * _e8073) * _e8073)) * (0.5f / max(((_e8062 * _e4578) + (_e4558 * sqrt((((_e8062 * _e8062) * _e4575) + _e4566)))), 0.00001f)))) * 3.1415927f)) * _e8062) * _e8058));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9946 = local_119;
                    phi_28122_ = _e9946;
                    phi_27936_ = (_e7463 + bitcast<u32>(1i));
                }
            }
            let _e9990 = local_122;
            phi_28346_ = _e9990;
        }
        let _e8098 = phi_28346_;
        phi_28342_ = _e8098;
    }
    let _e8100 = phi_28342_;
    let _e8103 = global_11.member_1[1u];
    let _e8107 = global_11.member_5;
    let _e8109 = textureSample(global_34, global_8, _e325);
    let _e8112 = global_31;
    let _e8117 = global_33[2u];
    let _e8121 = -(length(_e1312));
    let _e8124 = global.member_7[3u];
    let _e8130 = global.member_9[3u];
    phi_28448_ = (1f - exp((_e8121 * _e8124)));
    if (_e8130 != 0f) {
        let _e8134 = (_e8130 * (_e1311 - _e1310).y);
        if (abs(_e8134) < 0.0001f) {
            phi_28445_ = (1f - (0.5f * _e8134));
        } else {
            phi_28445_ = ((1f - exp(min(-(_e8134), 60f))) / _e8134);
        }
        let _e8145 = phi_28445_;
        let _e8149 = global.member_6[1u];
        let _e8152 = global.member_6[3u];
        phi_28448_ = (1f - exp(((_e8121 * (_e8124 * exp(min((-(_e8130) * (_e8149 - _e8152)), 30f)))) * _e8145)));
    }
    let _e8163 = phi_28448_;
    let _e8165 = global.member_7;
    let _e8171 = global.member_34[2u];
    phi_28512_ = mix((mix(_e8100, _e2098, vec3(_e8103)) + (((_e8107.xyz * _e8109.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8112.yzw)) * _e8117)), _e8165.xyz, vec3(_e8163));
    if (_e8171 > 0.5f) {
        let _e8175 = global.member_29[0u];
        if (_e8175 > 0.5f) {
            let _e8178 = global.member_29;
            let _e8185 = ((_e8178.z * _e1303.x) - (_e8178.w * _e1303.z));
            let _e8189 = ((_e8178.w * _e1303.x) + (_e8178.z * _e1303.z));
            let _e8193 = (1.092548f * _e8185);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1303.y), (0.488603f * _e8189), (0.488603f * _e8185), (_e8193 * _e1303.y), ((1.092548f * _e1303.y) * _e8189), (0.315392f * (((3f * _e8189) * _e8189) - 1f)), (_e8193 * _e8189), (0.546274f * ((_e8185 * _e8185) - (_e1303.y * _e1303.y))));
            phi_28471_ = vec3<f32>(0f, 0f, 0f);
            phi_28470_ = 0i;
            loop {
                let _e8208 = phi_28471_;
                let _e8210 = phi_28470_;
                local_105 = _e8208;
                if (_e8210 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8214 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e8210, 0i)), 0i);
                    let _e8217 = local[_e8210];
                    phi_28471_ = (_e8208 + (_e8214.xyz * _e8217));
                    phi_28470_ = (_e8210 + 1i);
                }
            }
            let _e8222 = local_105;
            let _e8226 = global.member_29[1u];
            phi_28472_ = (max(_e8222, vec3<f32>(0f, 0f, 0f)) * _e8226);
        } else {
            let _e8229 = global.member_9;
            let _e8232 = global.member_8;
            let _e8241 = global.member_8[3u];
            phi_28472_ = (mix(_e8229.xyz, _e8232.xyz, vec3(((_e1303.y * 0.5f) + 0.5f))) * _e8241);
        }
        let _e8244 = phi_28472_;
        let _e8247 = global.member_34[1u];
        phi_28477_ = _e8244;
        if (_e8247 > 0.5f) {
            let _e8252 = global.member_34[0u];
            phi_28476_ = _e8244;
            phi_28475_ = 0i;
            loop {
                let _e8255 = phi_28476_;
                let _e8257 = phi_28475_;
                local_123 = _e8255;
                if (_e8257 < i32(_e8247)) {
                    let _e8260 = (8i * (i32(_e8252) + _e8257));
                    let _e8264 = global_6.member[(_e8260 + 3i)];
                    let _e8265 = bitcast<vec4<f32>>(_e8264);
                    let _e8268 = global_6.member[_e8260];
                    let _e8269 = bitcast<vec4<f32>>(_e8268);
                    let _e8273 = global_6.member[(_e8260 + 1i)];
                    let _e8274 = bitcast<vec4<f32>>(_e8273);
                    let _e8278 = global_6.member[(_e8260 + 2i)];
                    let _e8279 = bitcast<vec4<f32>>(_e8278);
                    let _e8280 = _e8269.xyz;
                    let _e8284 = _e8274.xyz;
                    let _e8288 = _e8279.xyz;
                    let _e8292 = vec3<f32>((dot(_e8280, _e1311) + _e8269.w), (dot(_e8284, _e1311) + _e8274.w), (dot(_e8288, _e1311) + _e8279.w));
                    let _e8293 = _e8265.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8297 = (_e8293 - abs(_e8292));
                            let _e8302 = min(_e8297.x, min(_e8297.y, _e8297.z));
                            if (_e8302 <= 0f) {
                                phi_28712_ = 0f;
                                break;
                            }
                            if (_e8265.w <= 0f) {
                                phi_28712_ = 1f;
                                break;
                            }
                            let _e8306 = min((_e8302 / _e8265.w), 1f);
                            phi_28712_ = ((_e8306 * _e8306) * (3f - (2f * _e8306)));
                            break;
                        }
                    }
                    let _e8312 = phi_28712_;
                    if (_e8312 <= 0f) {
                        phi_28975_ = _e8255;
                        continue;
                    }
                    let _e8317 = global_6.member[(_e8260 + 4i)];
                    let _e8319 = bitcast<vec4<f32>>(_e8317).xyz;
                    let _e8323 = global_6.member[(_e8260 + 5i)];
                    let _e8324 = bitcast<vec4<f32>>(_e8323);
                    let _e8329 = global_6.member[(_e8260 + 6i)][0u];
                    let _e8330 = bitcast<i32>(_e8329);
                    let _e8331 = dot(_e8280, _e1303);
                    let _e8332 = dot(_e8284, _e1303);
                    let _e8333 = dot(_e8288, _e1303);
                    let _e8334 = vec3<f32>(_e8331, _e8332, _e8333);
                    let _e8340 = ((_e1311 + (_e1303 * _e8324.x)) + (_e1313 * _e8324.y));
                    let _e8355 = clamp(((((vec3<f32>((dot(_e8280, _e8340) + _e8269.w), (dot(_e8284, _e8340) + _e8274.w), (dot(_e8288, _e8340) + _e8279.w)) + _e8293) / max((_e8293 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e8319) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e8319 - vec3<f32>(1f, 1f, 1f)));
                    let _e8356 = vec3<i32>(_e8319);
                    let _e8360 = min(vec3<i32>(_e8355), max((_e8356 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e8362 = (_e8355 - vec3<f32>(_e8360));
                    let _e8363 = (0.488603f * _e8332);
                    let _e8364 = (0.488603f * _e8333);
                    let _e8365 = (0.488603f * _e8331);
                    let _e8366 = (1.092548f * _e8331);
                    let _e8367 = (_e8366 * _e8332);
                    let _e8369 = ((1.092548f * _e8332) * _e8333);
                    let _e8373 = (0.315392f * (((3f * _e8333) * _e8333) - 1f));
                    let _e8374 = (_e8366 * _e8333);
                    let _e8378 = (0.546274f * ((_e8331 * _e8331) - (_e8332 * _e8332)));
                    let _e8379 = (_e8356 - vec3<i32>(1i, 1i, 1i));
                    let _e8380 = min(_e8360, _e8379);
                    let _e8391 = (_e8330 + ((_e8380.x + (_e8356.x * (_e8380.y + (_e8356.y * _e8380.z)))) * 4i));
                    let _e8392 = (vec3<f32>(1f, 1f, 1f) - _e8362);
                    let _e8399 = ((((((vec3<f32>(_e8380) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8319) * _e8293) * 2f) - _e8293) - _e8292);
                    let _e8405 = (dot((_e8399 * inverseSqrt(max(dot(_e8399, _e8399), 0.0000000001f))), _e8334) + 1f);
                    let _e8408 = (_e8392.x * _e8392.y);
                    let _e8415 = (_e8391 + 3i);
                    let _e8419 = global_6.member[_e8415][1u];
                    let _e8424 = (((_e8408 * _e8392.z) * ((0.25f * (_e8405 * _e8405)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8419).y > 0.5f)));
                    let _e8427 = global_6.member[_e8391];
                    let _e8431 = global_6.member[(_e8391 + 1i)];
                    let _e8435 = global_6.member[(_e8391 + 2i)];
                    let _e8438 = global_6.member[_e8415];
                    let _e8440 = unpack2x16float(_e8427.x);
                    let _e8442 = unpack2x16float(_e8427.y);
                    let _e8444 = unpack2x16float(_e8427.z);
                    let _e8446 = unpack2x16float(_e8427.w);
                    let _e8448 = unpack2x16float(_e8431.x);
                    let _e8450 = unpack2x16float(_e8431.y);
                    let _e8452 = unpack2x16float(_e8431.z);
                    let _e8454 = unpack2x16float(_e8431.w);
                    let _e8456 = unpack2x16float(_e8435.x);
                    let _e8458 = unpack2x16float(_e8435.y);
                    let _e8460 = unpack2x16float(_e8435.z);
                    let _e8462 = unpack2x16float(_e8435.w);
                    let _e8464 = unpack2x16float(_e8438.x);
                    let _e8520 = ((((((((((vec3<f32>(_e8440.x, _e8440.y, _e8442.x) * 0.282095f) + (vec3<f32>(_e8442.y, _e8444.x, _e8444.y) * _e8363)) + (vec3<f32>(_e8446.x, _e8446.y, _e8448.x) * _e8364)) + (vec3<f32>(_e8448.y, _e8450.x, _e8450.y) * _e8365)) + (vec3<f32>(_e8452.x, _e8452.y, _e8454.x) * _e8367)) + (vec3<f32>(_e8454.y, _e8456.x, _e8456.y) * _e8369)) + (vec3<f32>(_e8458.x, _e8458.y, _e8460.x) * _e8373)) + (vec3<f32>(_e8460.y, _e8462.x, _e8462.y) * _e8374)) + (vec3<f32>(_e8464.x, _e8464.y, unpack2x16float(_e8438.y).x) * _e8378)) * _e8424);
                    let _e8526 = min((_e8360 + vec3<i32>(1i, 0i, 0i)), _e8379);
                    let _e8535 = (_e8330 + ((_e8526.x + (_e8356.x * (_e8526.y + (_e8356.y * _e8526.z)))) * 4i));
                    let _e8542 = ((((((vec3<f32>(_e8526) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8319) * _e8293) * 2f) - _e8293) - _e8292);
                    let _e8548 = (dot((_e8542 * inverseSqrt(max(dot(_e8542, _e8542), 0.0000000001f))), _e8334) + 1f);
                    let _e8550 = (_e8362.x * _e8392.y);
                    let _e8556 = (_e8535 + 3i);
                    let _e8560 = global_6.member[_e8556][1u];
                    let _e8565 = (((_e8550 * _e8392.z) * ((0.25f * (_e8548 * _e8548)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8560).y > 0.5f)));
                    let _e8568 = global_6.member[_e8535];
                    let _e8572 = global_6.member[(_e8535 + 1i)];
                    let _e8576 = global_6.member[(_e8535 + 2i)];
                    let _e8579 = global_6.member[_e8556];
                    let _e8581 = unpack2x16float(_e8568.x);
                    let _e8583 = unpack2x16float(_e8568.y);
                    let _e8585 = unpack2x16float(_e8568.z);
                    let _e8587 = unpack2x16float(_e8568.w);
                    let _e8589 = unpack2x16float(_e8572.x);
                    let _e8591 = unpack2x16float(_e8572.y);
                    let _e8593 = unpack2x16float(_e8572.z);
                    let _e8595 = unpack2x16float(_e8572.w);
                    let _e8597 = unpack2x16float(_e8576.x);
                    let _e8599 = unpack2x16float(_e8576.y);
                    let _e8601 = unpack2x16float(_e8576.z);
                    let _e8603 = unpack2x16float(_e8576.w);
                    let _e8605 = unpack2x16float(_e8579.x);
                    let _e8661 = ((((((((((vec3<f32>(_e8581.x, _e8581.y, _e8583.x) * 0.282095f) + (vec3<f32>(_e8583.y, _e8585.x, _e8585.y) * _e8363)) + (vec3<f32>(_e8587.x, _e8587.y, _e8589.x) * _e8364)) + (vec3<f32>(_e8589.y, _e8591.x, _e8591.y) * _e8365)) + (vec3<f32>(_e8593.x, _e8593.y, _e8595.x) * _e8367)) + (vec3<f32>(_e8595.y, _e8597.x, _e8597.y) * _e8369)) + (vec3<f32>(_e8599.x, _e8599.y, _e8601.x) * _e8373)) + (vec3<f32>(_e8601.y, _e8603.x, _e8603.y) * _e8374)) + (vec3<f32>(_e8605.x, _e8605.y, unpack2x16float(_e8579.y).x) * _e8378)) * _e8565);
                    let _e8668 = min((_e8360 + vec3<i32>(0i, 1i, 0i)), _e8379);
                    let _e8677 = (_e8330 + ((_e8668.x + (_e8356.x * (_e8668.y + (_e8356.y * _e8668.z)))) * 4i));
                    let _e8684 = ((((((vec3<f32>(_e8668) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8319) * _e8293) * 2f) - _e8293) - _e8292);
                    let _e8690 = (dot((_e8684 * inverseSqrt(max(dot(_e8684, _e8684), 0.0000000001f))), _e8334) + 1f);
                    let _e8692 = (_e8392.x * _e8362.y);
                    let _e8698 = (_e8677 + 3i);
                    let _e8702 = global_6.member[_e8698][1u];
                    let _e8707 = (((_e8692 * _e8392.z) * ((0.25f * (_e8690 * _e8690)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8702).y > 0.5f)));
                    let _e8710 = global_6.member[_e8677];
                    let _e8714 = global_6.member[(_e8677 + 1i)];
                    let _e8718 = global_6.member[(_e8677 + 2i)];
                    let _e8721 = global_6.member[_e8698];
                    let _e8723 = unpack2x16float(_e8710.x);
                    let _e8725 = unpack2x16float(_e8710.y);
                    let _e8727 = unpack2x16float(_e8710.z);
                    let _e8729 = unpack2x16float(_e8710.w);
                    let _e8731 = unpack2x16float(_e8714.x);
                    let _e8733 = unpack2x16float(_e8714.y);
                    let _e8735 = unpack2x16float(_e8714.z);
                    let _e8737 = unpack2x16float(_e8714.w);
                    let _e8739 = unpack2x16float(_e8718.x);
                    let _e8741 = unpack2x16float(_e8718.y);
                    let _e8743 = unpack2x16float(_e8718.z);
                    let _e8745 = unpack2x16float(_e8718.w);
                    let _e8747 = unpack2x16float(_e8721.x);
                    let _e8803 = ((((((((((vec3<f32>(_e8723.x, _e8723.y, _e8725.x) * 0.282095f) + (vec3<f32>(_e8725.y, _e8727.x, _e8727.y) * _e8363)) + (vec3<f32>(_e8729.x, _e8729.y, _e8731.x) * _e8364)) + (vec3<f32>(_e8731.y, _e8733.x, _e8733.y) * _e8365)) + (vec3<f32>(_e8735.x, _e8735.y, _e8737.x) * _e8367)) + (vec3<f32>(_e8737.y, _e8739.x, _e8739.y) * _e8369)) + (vec3<f32>(_e8741.x, _e8741.y, _e8743.x) * _e8373)) + (vec3<f32>(_e8743.y, _e8745.x, _e8745.y) * _e8374)) + (vec3<f32>(_e8747.x, _e8747.y, unpack2x16float(_e8721.y).x) * _e8378)) * _e8707);
                    let _e8810 = min((_e8360 + vec3<i32>(1i, 1i, 0i)), _e8379);
                    let _e8819 = (_e8330 + ((_e8810.x + (_e8356.x * (_e8810.y + (_e8356.y * _e8810.z)))) * 4i));
                    let _e8826 = ((((((vec3<f32>(_e8810) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8319) * _e8293) * 2f) - _e8293) - _e8292);
                    let _e8832 = (dot((_e8826 * inverseSqrt(max(dot(_e8826, _e8826), 0.0000000001f))), _e8334) + 1f);
                    let _e8833 = (_e8362.x * _e8362.y);
                    let _e8839 = (_e8819 + 3i);
                    let _e8843 = global_6.member[_e8839][1u];
                    let _e8848 = (((_e8833 * _e8392.z) * ((0.25f * (_e8832 * _e8832)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8843).y > 0.5f)));
                    let _e8851 = global_6.member[_e8819];
                    let _e8855 = global_6.member[(_e8819 + 1i)];
                    let _e8859 = global_6.member[(_e8819 + 2i)];
                    let _e8862 = global_6.member[_e8839];
                    let _e8864 = unpack2x16float(_e8851.x);
                    let _e8866 = unpack2x16float(_e8851.y);
                    let _e8868 = unpack2x16float(_e8851.z);
                    let _e8870 = unpack2x16float(_e8851.w);
                    let _e8872 = unpack2x16float(_e8855.x);
                    let _e8874 = unpack2x16float(_e8855.y);
                    let _e8876 = unpack2x16float(_e8855.z);
                    let _e8878 = unpack2x16float(_e8855.w);
                    let _e8880 = unpack2x16float(_e8859.x);
                    let _e8882 = unpack2x16float(_e8859.y);
                    let _e8884 = unpack2x16float(_e8859.z);
                    let _e8886 = unpack2x16float(_e8859.w);
                    let _e8888 = unpack2x16float(_e8862.x);
                    let _e8944 = ((((((((((vec3<f32>(_e8864.x, _e8864.y, _e8866.x) * 0.282095f) + (vec3<f32>(_e8866.y, _e8868.x, _e8868.y) * _e8363)) + (vec3<f32>(_e8870.x, _e8870.y, _e8872.x) * _e8364)) + (vec3<f32>(_e8872.y, _e8874.x, _e8874.y) * _e8365)) + (vec3<f32>(_e8876.x, _e8876.y, _e8878.x) * _e8367)) + (vec3<f32>(_e8878.y, _e8880.x, _e8880.y) * _e8369)) + (vec3<f32>(_e8882.x, _e8882.y, _e8884.x) * _e8373)) + (vec3<f32>(_e8884.y, _e8886.x, _e8886.y) * _e8374)) + (vec3<f32>(_e8888.x, _e8888.y, unpack2x16float(_e8862.y).x) * _e8378)) * _e8848);
                    let _e8951 = min((_e8360 + vec3<i32>(0i, 0i, 1i)), _e8379);
                    let _e8960 = (_e8330 + ((_e8951.x + (_e8356.x * (_e8951.y + (_e8356.y * _e8951.z)))) * 4i));
                    let _e8967 = ((((((vec3<f32>(_e8951) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8319) * _e8293) * 2f) - _e8293) - _e8292);
                    let _e8973 = (dot((_e8967 * inverseSqrt(max(dot(_e8967, _e8967), 0.0000000001f))), _e8334) + 1f);
                    let _e8980 = (_e8960 + 3i);
                    let _e8984 = global_6.member[_e8980][1u];
                    let _e8989 = (((_e8408 * _e8362.z) * ((0.25f * (_e8973 * _e8973)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8984).y > 0.5f)));
                    let _e8992 = global_6.member[_e8960];
                    let _e8996 = global_6.member[(_e8960 + 1i)];
                    let _e9000 = global_6.member[(_e8960 + 2i)];
                    let _e9003 = global_6.member[_e8980];
                    let _e9005 = unpack2x16float(_e8992.x);
                    let _e9007 = unpack2x16float(_e8992.y);
                    let _e9009 = unpack2x16float(_e8992.z);
                    let _e9011 = unpack2x16float(_e8992.w);
                    let _e9013 = unpack2x16float(_e8996.x);
                    let _e9015 = unpack2x16float(_e8996.y);
                    let _e9017 = unpack2x16float(_e8996.z);
                    let _e9019 = unpack2x16float(_e8996.w);
                    let _e9021 = unpack2x16float(_e9000.x);
                    let _e9023 = unpack2x16float(_e9000.y);
                    let _e9025 = unpack2x16float(_e9000.z);
                    let _e9027 = unpack2x16float(_e9000.w);
                    let _e9029 = unpack2x16float(_e9003.x);
                    let _e9085 = ((((((((((vec3<f32>(_e9005.x, _e9005.y, _e9007.x) * 0.282095f) + (vec3<f32>(_e9007.y, _e9009.x, _e9009.y) * _e8363)) + (vec3<f32>(_e9011.x, _e9011.y, _e9013.x) * _e8364)) + (vec3<f32>(_e9013.y, _e9015.x, _e9015.y) * _e8365)) + (vec3<f32>(_e9017.x, _e9017.y, _e9019.x) * _e8367)) + (vec3<f32>(_e9019.y, _e9021.x, _e9021.y) * _e8369)) + (vec3<f32>(_e9023.x, _e9023.y, _e9025.x) * _e8373)) + (vec3<f32>(_e9025.y, _e9027.x, _e9027.y) * _e8374)) + (vec3<f32>(_e9029.x, _e9029.y, unpack2x16float(_e9003.y).x) * _e8378)) * _e8989);
                    let _e9092 = min((_e8360 + vec3<i32>(1i, 0i, 1i)), _e8379);
                    let _e9101 = (_e8330 + ((_e9092.x + (_e8356.x * (_e9092.y + (_e8356.y * _e9092.z)))) * 4i));
                    let _e9108 = ((((((vec3<f32>(_e9092) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8319) * _e8293) * 2f) - _e8293) - _e8292);
                    let _e9114 = (dot((_e9108 * inverseSqrt(max(dot(_e9108, _e9108), 0.0000000001f))), _e8334) + 1f);
                    let _e9120 = (_e9101 + 3i);
                    let _e9124 = global_6.member[_e9120][1u];
                    let _e9129 = (((_e8550 * _e8362.z) * ((0.25f * (_e9114 * _e9114)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9124).y > 0.5f)));
                    let _e9132 = global_6.member[_e9101];
                    let _e9136 = global_6.member[(_e9101 + 1i)];
                    let _e9140 = global_6.member[(_e9101 + 2i)];
                    let _e9143 = global_6.member[_e9120];
                    let _e9145 = unpack2x16float(_e9132.x);
                    let _e9147 = unpack2x16float(_e9132.y);
                    let _e9149 = unpack2x16float(_e9132.z);
                    let _e9151 = unpack2x16float(_e9132.w);
                    let _e9153 = unpack2x16float(_e9136.x);
                    let _e9155 = unpack2x16float(_e9136.y);
                    let _e9157 = unpack2x16float(_e9136.z);
                    let _e9159 = unpack2x16float(_e9136.w);
                    let _e9161 = unpack2x16float(_e9140.x);
                    let _e9163 = unpack2x16float(_e9140.y);
                    let _e9165 = unpack2x16float(_e9140.z);
                    let _e9167 = unpack2x16float(_e9140.w);
                    let _e9169 = unpack2x16float(_e9143.x);
                    let _e9225 = ((((((((((vec3<f32>(_e9145.x, _e9145.y, _e9147.x) * 0.282095f) + (vec3<f32>(_e9147.y, _e9149.x, _e9149.y) * _e8363)) + (vec3<f32>(_e9151.x, _e9151.y, _e9153.x) * _e8364)) + (vec3<f32>(_e9153.y, _e9155.x, _e9155.y) * _e8365)) + (vec3<f32>(_e9157.x, _e9157.y, _e9159.x) * _e8367)) + (vec3<f32>(_e9159.y, _e9161.x, _e9161.y) * _e8369)) + (vec3<f32>(_e9163.x, _e9163.y, _e9165.x) * _e8373)) + (vec3<f32>(_e9165.y, _e9167.x, _e9167.y) * _e8374)) + (vec3<f32>(_e9169.x, _e9169.y, unpack2x16float(_e9143.y).x) * _e8378)) * _e9129);
                    let _e9232 = min((_e8360 + vec3<i32>(0i, 1i, 1i)), _e8379);
                    let _e9241 = (_e8330 + ((_e9232.x + (_e8356.x * (_e9232.y + (_e8356.y * _e9232.z)))) * 4i));
                    let _e9248 = ((((((vec3<f32>(_e9232) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8319) * _e8293) * 2f) - _e8293) - _e8292);
                    let _e9254 = (dot((_e9248 * inverseSqrt(max(dot(_e9248, _e9248), 0.0000000001f))), _e8334) + 1f);
                    let _e9260 = (_e9241 + 3i);
                    let _e9264 = global_6.member[_e9260][1u];
                    let _e9269 = (((_e8692 * _e8362.z) * ((0.25f * (_e9254 * _e9254)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9264).y > 0.5f)));
                    let _e9272 = global_6.member[_e9241];
                    let _e9276 = global_6.member[(_e9241 + 1i)];
                    let _e9280 = global_6.member[(_e9241 + 2i)];
                    let _e9283 = global_6.member[_e9260];
                    let _e9285 = unpack2x16float(_e9272.x);
                    let _e9287 = unpack2x16float(_e9272.y);
                    let _e9289 = unpack2x16float(_e9272.z);
                    let _e9291 = unpack2x16float(_e9272.w);
                    let _e9293 = unpack2x16float(_e9276.x);
                    let _e9295 = unpack2x16float(_e9276.y);
                    let _e9297 = unpack2x16float(_e9276.z);
                    let _e9299 = unpack2x16float(_e9276.w);
                    let _e9301 = unpack2x16float(_e9280.x);
                    let _e9303 = unpack2x16float(_e9280.y);
                    let _e9305 = unpack2x16float(_e9280.z);
                    let _e9307 = unpack2x16float(_e9280.w);
                    let _e9309 = unpack2x16float(_e9283.x);
                    let _e9365 = ((((((((((vec3<f32>(_e9285.x, _e9285.y, _e9287.x) * 0.282095f) + (vec3<f32>(_e9287.y, _e9289.x, _e9289.y) * _e8363)) + (vec3<f32>(_e9291.x, _e9291.y, _e9293.x) * _e8364)) + (vec3<f32>(_e9293.y, _e9295.x, _e9295.y) * _e8365)) + (vec3<f32>(_e9297.x, _e9297.y, _e9299.x) * _e8367)) + (vec3<f32>(_e9299.y, _e9301.x, _e9301.y) * _e8369)) + (vec3<f32>(_e9303.x, _e9303.y, _e9305.x) * _e8373)) + (vec3<f32>(_e9305.y, _e9307.x, _e9307.y) * _e8374)) + (vec3<f32>(_e9309.x, _e9309.y, unpack2x16float(_e9283.y).x) * _e8378)) * _e9269);
                    let _e9372 = min((_e8360 + vec3<i32>(1i, 1i, 1i)), _e8379);
                    let _e9381 = (_e8330 + ((_e9372.x + (_e8356.x * (_e9372.y + (_e8356.y * _e9372.z)))) * 4i));
                    let _e9388 = ((((((vec3<f32>(_e9372) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8319) * _e8293) * 2f) - _e8293) - _e8292);
                    let _e9394 = (dot((_e9388 * inverseSqrt(max(dot(_e9388, _e9388), 0.0000000001f))), _e8334) + 1f);
                    let _e9400 = (_e9381 + 3i);
                    let _e9404 = global_6.member[_e9400][1u];
                    let _e9409 = (((_e8833 * _e8362.z) * ((0.25f * (_e9394 * _e9394)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9404).y > 0.5f)));
                    let _e9412 = global_6.member[_e9381];
                    let _e9416 = global_6.member[(_e9381 + 1i)];
                    let _e9420 = global_6.member[(_e9381 + 2i)];
                    let _e9423 = global_6.member[_e9400];
                    let _e9425 = unpack2x16float(_e9412.x);
                    let _e9427 = unpack2x16float(_e9412.y);
                    let _e9429 = unpack2x16float(_e9412.z);
                    let _e9431 = unpack2x16float(_e9412.w);
                    let _e9433 = unpack2x16float(_e9416.x);
                    let _e9435 = unpack2x16float(_e9416.y);
                    let _e9437 = unpack2x16float(_e9416.z);
                    let _e9439 = unpack2x16float(_e9416.w);
                    let _e9441 = unpack2x16float(_e9420.x);
                    let _e9443 = unpack2x16float(_e9420.y);
                    let _e9445 = unpack2x16float(_e9420.z);
                    let _e9447 = unpack2x16float(_e9420.w);
                    let _e9449 = unpack2x16float(_e9423.x);
                    let _e9505 = ((((((((((vec3<f32>(_e9425.x, _e9425.y, _e9427.x) * 0.282095f) + (vec3<f32>(_e9427.y, _e9429.x, _e9429.y) * _e8363)) + (vec3<f32>(_e9431.x, _e9431.y, _e9433.x) * _e8364)) + (vec3<f32>(_e9433.y, _e9435.x, _e9435.y) * _e8365)) + (vec3<f32>(_e9437.x, _e9437.y, _e9439.x) * _e8367)) + (vec3<f32>(_e9439.y, _e9441.x, _e9441.y) * _e8369)) + (vec3<f32>(_e9443.x, _e9443.y, _e9445.x) * _e8373)) + (vec3<f32>(_e9445.y, _e9447.x, _e9447.y) * _e8374)) + (vec3<f32>(_e9449.x, _e9449.y, unpack2x16float(_e9423.y).x) * _e8378)) * _e9409);
                    let _e9510 = (((((((vec4<f32>(_e8520.x, _e8520.y, _e8520.z, _e8424) + vec4<f32>(_e8661.x, _e8661.y, _e8661.z, _e8565)) + vec4<f32>(_e8803.x, _e8803.y, _e8803.z, _e8707)) + vec4<f32>(_e8944.x, _e8944.y, _e8944.z, _e8848)) + vec4<f32>(_e9085.x, _e9085.y, _e9085.z, _e8989)) + vec4<f32>(_e9225.x, _e9225.y, _e9225.z, _e9129)) + vec4<f32>(_e9365.x, _e9365.y, _e9365.z, _e9269)) + vec4<f32>(_e9505.x, _e9505.y, _e9505.z, _e9409));
                    phi_28976_ = _e8255;
                    if (_e9510.w > 0.00001f) {
                        phi_28976_ = mix(_e8255, ((max(_e9510.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e9510.w)) * _e8324.z), vec3(_e8312));
                    }
                    let _e9522 = phi_28976_;
                    phi_28975_ = _e9522;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9524 = phi_28975_;
                    phi_28476_ = _e9524;
                    phi_28475_ = (_e8257 + 1i);
                }
            }
            let _e10005 = local_123;
            phi_28477_ = _e10005;
        }
        let _e9527 = phi_28477_;
        phi_28512_ = (_e9527 * _e2192);
    }
    let _e9530 = phi_28512_;
    let _e9533 = global.member_33[3u];
    phi_28513_ = _e9530;
    if (_e9533 > 0.5f) {
        phi_28513_ = (_e9530 / (vec3<f32>(1f, 1f, 1f) + _e9530));
    }
    let _e9538 = phi_28513_;
    global_35 = vec4<f32>(_e9538.x, _e9538.y, _e9538.z, (_e502 * _e507));
    let _e9543 = global_37;
    let _e9544 = global_38;
    switch bitcast<i32>(0u) {
        default: {
            if (_e9544.w <= 0f) {
                phi_28711_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_28711_ = (((_e9544.xy / vec2(_e9544.w)) - (_e9543.xy / vec2(_e9543.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e9558 = phi_28711_;
    global_36 = _e9558;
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
